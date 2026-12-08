"""Robot point generation and file export (.LS, SVG preview, CSV, snippet)."""

from __future__ import annotations

import csv
import math
import re
from dataclasses import dataclass
from pathlib import Path
from typing import List, Sequence

from .font import Stroke
from .layout import Config

# FANUC program names are limited to 8 characters here, to stay safe on older
# controllers. Newer controllers allow longer names.
MAX_PROGRAM_NAME = 8
DEFAULT_PROGRAM_NAME = "TEXT"

# Fixed placeholder timestamp so that the same input always gives the same file.
LS_TIMESTAMP = "DATE 26-01-01  TIME 00:00:00"

_TURKISH_TO_ASCII = str.maketrans("ÇĞİÖŞÜçğıöşü", "CGIOSUcgiosu")


@dataclass
class RobotPoint:
    number: int
    x: float
    y: float
    z: float
    motion_type: str
    speed_mm_sec: int
    comment: str


def validate_xyz(x: float, y: float, z: float, config: Config) -> None:
    """Raise ValueError if a point is non-finite or outside the workspace envelope."""
    if not all(math.isfinite(value) for value in (x, y, z)):
        raise ValueError(f"Non-finite coordinate: {(x, y, z)}")
    if not (config.min_x_mm <= x <= config.max_x_mm):
        raise ValueError(f"X out of bounds: {x:.3f} mm")
    if not (config.min_y_mm <= y <= config.max_y_mm):
        raise ValueError(f"Y out of bounds: {y:.3f} mm")
    if not (config.min_z_mm <= z <= config.max_z_mm):
        raise ValueError(f"Z out of bounds: {z:.3f} mm")


def build_robot_points(strokes: Sequence[Stroke], config: Config) -> List[RobotPoint]:
    """Turn strokes into an ordered point list: travel, pen down, draw, pen up."""
    points: List[RobotPoint] = []
    point_number = 1

    def add_point(
        x: float,
        y: float,
        z: float,
        motion_type: str,
        speed: int,
        comment: str,
    ) -> None:
        nonlocal point_number
        validate_xyz(x, y, z, config)
        points.append(
            RobotPoint(
                number=point_number,
                x=x,
                y=y,
                z=z,
                motion_type=motion_type,
                speed_mm_sec=speed,
                comment=comment,
            )
        )
        point_number += 1

    for stroke_index, stroke in enumerate(strokes, start=1):
        if not stroke:
            continue

        first_x, first_y = stroke[0]
        add_point(
            first_x,
            first_y,
            config.z_safe_mm,
            "TRAVEL",
            config.travel_speed_mm_sec,
            f"Stroke {stroke_index}: move above start",
        )
        add_point(
            first_x,
            first_y,
            config.z_draw_mm,
            "PEN_DOWN",
            config.writing_speed_mm_sec,
            f"Stroke {stroke_index}: pen down",
        )

        for vertex_index, (x, y) in enumerate(stroke[1:], start=2):
            add_point(
                x,
                y,
                config.z_draw_mm,
                "DRAW",
                config.writing_speed_mm_sec,
                f"Stroke {stroke_index}: vertex {vertex_index}",
            )

        last_x, last_y = stroke[-1]
        add_point(
            last_x,
            last_y,
            config.z_safe_mm,
            "PEN_UP",
            config.travel_speed_mm_sec,
            f"Stroke {stroke_index}: pen up",
        )

    return points


def program_name(text: str) -> str:
    """Derive a FANUC-safe program name: ASCII letters/digits/underscore, max 8 chars."""
    ascii_text = text.translate(_TURKISH_TO_ASCII).upper()
    safe = re.sub(r"[^A-Z0-9_]", "", ascii_text)
    return safe[:MAX_PROGRAM_NAME] or DEFAULT_PROGRAM_NAME


def _termination(point: RobotPoint) -> str:
    return "FINE" if point.motion_type in {"PEN_DOWN", "PEN_UP"} else "CNT10"


def _format_position(point: RobotPoint, config: Config) -> str:
    return (
        f"P[{point.number}]{{\n"
        f"   GP1:\n"
        f"    UF : {config.uframe_num}, UT : {config.utool_num},        "
        f"CONFIG : 'N U T, 0, 0, 0',\n"
        f"    X = {point.x:9.3f} mm, Y = {point.y:9.3f} mm, Z = {point.z:9.3f} mm,\n"
        f"    W = {config.w_deg:9.3f} deg, P = {config.p_deg:9.3f} deg, "
        f"R = {config.r_deg:9.3f} deg\n"
        f"}};"
    )


def render_ls(name: str, points: Sequence[RobotPoint], config: Config) -> str:
    """Render the complete .LS program text (/PROG, /ATTR, /APPL, /MN, /POS, /END)."""
    header = f"""/PROG  {name}
/ATTR
OWNER       = MNEDITOR;
COMMENT     = "Auto Generated";
PROG_SIZE   = 0;
CREATE      = {LS_TIMESTAMP};
MODIFIED    = {LS_TIMESTAMP};
FILE_NAME   = ;
VERSION     = 0;
LINE_COUNT  = 0;
MEMORY_SIZE = 0;
PROTECT     = READ_WRITE;
TCD:  STACK_SIZE    = 0,
      TASK_PRIORITY = 50,
      TIME_SLICE    = 0,
      BUSY_LAMP_OFF = 0,
      ABORT_REQUEST = 0,
      PAUSE_REQUEST = 0;
DEFAULT_GROUP = 1,*,*,*,*;
CONTROL_CODE  = 00000000 00000000;
/APPL
/MN
      1:  ! AUTOMATIC TEXT ;
      2:  UFRAME_NUM={config.uframe_num} ;
      3:  UTOOL_NUM={config.utool_num} ;"""

    motion_lines: List[str] = []
    line_number = 4
    for point in points:
        motion_lines.append(f"      {line_number}:  ! {point.comment} ;")
        motion_lines.append(
            f"      {line_number + 1}:  L P[{point.number}] "
            f"{point.speed_mm_sec}mm/sec {_termination(point)} ;"
        )
        line_number += 2

    position_lines = [_format_position(point, config) for point in points]

    return (
        header
        + "\n"
        + "\n".join(motion_lines)
        + "\n/POS\n"
        + "\n".join(position_lines)
        + "\n/END\n"
    )


def export_ls(
    name: str,
    points: Sequence[RobotPoint],
    config: Config,
    output_path: Path,
) -> None:
    output_path.write_text(render_ls(name, points, config), encoding="utf-8")


def export_csv(points: Sequence[RobotPoint], output_path: Path) -> None:
    with output_path.open("w", newline="", encoding="utf-8") as file:
        writer = csv.writer(file)
        writer.writerow(
            [
                "point_number",
                "motion_type",
                "x_mm",
                "y_mm",
                "z_mm",
                "speed_mm_sec",
                "comment",
            ]
        )
        for point in points:
            writer.writerow(
                [
                    point.number,
                    point.motion_type,
                    f"{point.x:.3f}",
                    f"{point.y:.3f}",
                    f"{point.z:.3f}",
                    point.speed_mm_sec,
                    point.comment,
                ]
            )


def export_svg(strokes: Sequence[Stroke], config: Config, output_path: Path) -> None:
    all_points = [point for stroke in strokes for point in stroke]
    if not all_points:
        raise ValueError("No strokes to preview.")

    min_x = min(x for x, _ in all_points) - 10
    max_x = max(x for x, _ in all_points) + 10
    min_y = min(y for _, y in all_points) - 10
    max_y = max(y for _, y in all_points) + 10
    width = max(max_x - min_x, 1)
    height = max(max_y - min_y, 1)

    svg_lines = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        (
            f'<svg xmlns="http://www.w3.org/2000/svg" '
            f'viewBox="{min_x:.2f} {min_y:.2f} {width:.2f} {height:.2f}" '
            f'width="{width * 3:.0f}" height="{height * 3:.0f}">'
        ),
        '<rect x="-2000" y="-2000" width="5000" height="5000" fill="white"/>',
        '<g fill="none" stroke="black" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round">',
    ]

    for stroke in strokes:
        points_text = " ".join(f"{x:.3f},{y:.3f}" for x, y in stroke)
        svg_lines.append(f'<polyline points="{points_text}"/>')

    svg_lines.extend(
        [
            "</g>",
            (
                f'<text x="{min_x + 2:.2f}" y="{max_y - 2:.2f}" '
                f'font-size="4" fill="gray">'
                "Robot path preview"
                "</text>"
            ),
            "</svg>",
        ]
    )
    output_path.write_text("\n".join(svg_lines) + "\n", encoding="utf-8")


def export_fanuc_snippet(
    points: Sequence[RobotPoint],
    config: Config,
    output_path: Path,
) -> None:
    """Write a controller-independent motion snippet (not a complete .LS file)."""
    lines: List[str] = [
        "! FANUC WRITING MOTION SNIPPET ;",
        "! VERIFY EVERY POINT IN ROBOGUIDE BEFORE REAL EXECUTION ;",
        f"UFRAME_NUM={config.uframe_num} ;",
        f"UTOOL_NUM={config.utool_num} ;",
        "",
    ]

    for point in points:
        lines.append(f"! {point.comment} ;")
        lines.append(
            f"L P[{point.number}] {point.speed_mm_sec}mm/sec {_termination(point)} ;"
        )

    lines.extend(["", "/POS"])
    lines.extend(_format_position(point, config) for point in points)

    lines.extend(
        [
            "",
            "! Replace CONFIG and controller-specific sections using an LS file ;",
            "! exported from your exact FANUC controller or ROBOGUIDE cell ;",
        ]
    )
    output_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
