import csv
import re
import xml.etree.ElementTree as ET

import pytest

from fanuc_writer.export import (
    build_robot_points,
    export_csv,
    export_svg,
    program_name,
    render_ls,
    validate_xyz,
)
from fanuc_writer.layout import Config, layout_text, robot_strokes


def make(text="HELLO", **kwargs):
    config = Config(text=text, **kwargs)
    strokes = robot_strokes(config)
    points = build_robot_points(strokes, config)
    return config, strokes, points


# --- workspace limits -------------------------------------------------------

def test_validate_accepts_point_inside_envelope():
    validate_xyz(100.0, 100.0, 80.0, Config())


@pytest.mark.parametrize(
    "xyz, axis",
    [
        ((-1.0, 100.0, 80.0), "X"),
        ((1000.0, 100.0, 80.0), "X"),
        ((100.0, -1.0, 80.0), "Y"),
        ((100.0, 1000.0, 80.0), "Y"),
        ((100.0, 100.0, -50.0), "Z"),
        ((100.0, 100.0, 5000.0), "Z"),
    ],
)
def test_validate_rejects_point_outside_envelope(xyz, axis):
    with pytest.raises(ValueError, match=f"{axis} out of bounds"):
        validate_xyz(*xyz, Config())


@pytest.mark.parametrize("bad", [float("nan"), float("inf")])
def test_validate_rejects_non_finite(bad):
    with pytest.raises(ValueError, match="Non-finite"):
        validate_xyz(bad, 0.0, 80.0, Config())


def test_build_points_rejects_stroke_outside_workspace():
    config = Config(text="HELLO", start_x_mm=395.0, max_x_mm=400.0)
    with pytest.raises(ValueError, match="X out of bounds"):
        build_robot_points(robot_strokes(config), config)


def test_pen_height_above_workspace_is_rejected():
    config = Config(text="HI", z_safe_mm=500.0)
    with pytest.raises(ValueError, match="Z out of bounds"):
        build_robot_points(robot_strokes(config), config)


# --- point sequence ---------------------------------------------------------

def test_each_stroke_is_travel_down_draw_up():
    _, strokes, points = make("HI")
    kinds = [p.motion_type for p in points]
    assert kinds[:2] == ["TRAVEL", "PEN_DOWN"]
    assert kinds[-1] == "PEN_UP"
    assert kinds.count("TRAVEL") == len(strokes)
    assert kinds.count("PEN_DOWN") == len(strokes)
    assert kinds.count("PEN_UP") == len(strokes)
    assert [p.number for p in points] == list(range(1, len(points) + 1))


def test_pen_levels_use_configured_z():
    config, _, points = make("HI", z_draw_mm=75.0, z_safe_mm=85.0)
    for p in points:
        expected = 75.0 if p.motion_type in {"PEN_DOWN", "DRAW"} else 85.0
        assert p.z == expected


# --- .LS output -------------------------------------------------------------

def test_ls_has_all_required_sections_in_order():
    config, _, points = make("HELLO")
    ls = render_ls("HELLO", points, config)
    positions = [ls.index(tag) for tag in ("/PROG", "/ATTR", "/APPL", "/MN", "/POS", "/END")]
    assert positions == sorted(positions)
    assert ls.startswith("/PROG  HELLO\n")
    assert ls.rstrip().endswith("/END")


def test_ls_has_one_motion_line_and_one_position_per_point():
    config, _, points = make("HELLO")
    ls = render_ls("HELLO", points, config)
    motion = re.findall(r"^\s+\d+:\s+L P\[(\d+)\] (\d+)mm/sec (FINE|CNT10) ;$", ls, re.M)
    positions = re.findall(r"^P\[(\d+)\]\{$", ls, re.M)
    assert len(motion) == len(points) == len(positions)
    assert [m[0] for m in motion] == [str(i) for i in range(1, len(points) + 1)]


def test_ls_line_numbers_are_sequential():
    config, _, points = make("HI")
    ls = render_ls("HI", points, config)
    mn = ls.split("/MN\n")[1].split("/POS")[0]
    numbers = [int(m) for m in re.findall(r"^\s+(\d+):", mn, re.M)]
    assert numbers == list(range(1, len(numbers) + 1))


def test_ls_header_has_no_identifying_fields():
    config, _, points = make("HI")
    ls = render_ls("HI", points, config)
    assert "OWNER       = MNEDITOR;" in ls
    assert "Auto Generated" in ls
    assert "FILE_NAME   = ;" in ls


def test_ls_uses_configured_frames():
    config, _, points = make("HI", uframe_num=3, utool_num=4)
    ls = render_ls("HI", points, config)
    assert "UFRAME_NUM=3 ;" in ls and "UTOOL_NUM=4 ;" in ls
    assert "UF : 3, UT : 4," in ls


def test_ls_output_is_deterministic():
    a = render_ls("HELLO", make("HELLO")[2], make("HELLO")[0])
    b = render_ls("HELLO", make("HELLO")[2], make("HELLO")[0])
    assert a == b


# --- program names ----------------------------------------------------------

@pytest.mark.parametrize(
    "text, expected",
    [
        ("HELLO", "HELLO"),
        ("hello", "HELLO"),
        ("Furkan Şahin", "FURKANSA"),
        ("çğıöşü ÇĞİÖŞÜ", "CGIOSUCG"),
        ("A VERY LONG PROGRAM NAME", "AVERYLON"),
        ("", "TEXT"),
        ("   ", "TEXT"),
        ("!!!", "TEXT"),
        ("Hi, you!", "HIYOU"),
    ],
)
def test_program_name_rules(text, expected):
    assert program_name(text) == expected


def test_program_name_never_exceeds_eight_characters():
    for text in ("x" * 50, "İĞÜŞÖÇ" * 5, "1234567890"):
        assert len(program_name(text)) <= 8


# --- CSV / SVG --------------------------------------------------------------

def test_csv_roundtrip(tmp_path):
    _, _, points = make("HI")
    path = tmp_path / "p.csv"
    export_csv(points, path)
    rows = list(csv.DictReader(path.open(encoding="utf-8")))
    assert len(rows) == len(points)
    assert rows[0].keys() >= {"point_number", "motion_type", "x_mm", "y_mm", "z_mm"}
    assert float(rows[0]["x_mm"]) == pytest.approx(points[0].x, abs=1e-3)


def test_svg_is_valid_xml_with_one_polyline_per_stroke(tmp_path):
    config = Config(text="HELLO")
    strokes = layout_text(config)
    path = tmp_path / "p.svg"
    export_svg(strokes, config, path)
    root = ET.parse(path).getroot()
    polylines = [e for e in root.iter() if e.tag.endswith("polyline")]
    assert len(polylines) == len(strokes)


def test_svg_without_strokes_raises(tmp_path):
    with pytest.raises(ValueError, match="No strokes"):
        export_svg([], Config(), tmp_path / "x.svg")
