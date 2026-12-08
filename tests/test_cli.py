import subprocess
import sys
from pathlib import Path

import pytest

from fanuc_writer.cli import main

ROOT = Path(__file__).resolve().parents[1]


def test_main_writes_three_files(tmp_path, capsys):
    code = main(["HELLO", "--output-dir", str(tmp_path)])
    assert code == 0
    assert (tmp_path / "HELLO.ls").is_file()
    assert (tmp_path / "HELLO_preview.svg").is_file()
    assert (tmp_path / "HELLO_points.csv").is_file()
    assert "HELLO.ls" in capsys.readouterr().out


def test_same_input_gives_identical_files(tmp_path):
    a, b = tmp_path / "a", tmp_path / "b"
    assert main(["Furkan Şahin", "--output-dir", str(a)]) == 0
    assert main(["Furkan Şahin", "--output-dir", str(b)]) == 0
    names = sorted(p.name for p in a.iterdir())
    assert names == sorted(p.name for p in b.iterdir())
    for name in names:
        assert (a / name).read_bytes() == (b / name).read_bytes()


def test_turkish_name_gets_ascii_program_name(tmp_path):
    assert main(["ÇİĞŞÖÜ", "--output-dir", str(tmp_path)]) == 0
    assert (tmp_path / "CIGSOU.ls").is_file()


def test_literal_backslash_n_makes_two_lines(tmp_path):
    assert main(["AB\\nCD", "--output-dir", str(tmp_path), "--name", "TWO"]) == 0
    assert (tmp_path / "TWO.ls").is_file()


def test_text_is_uppercased_by_default_and_case_kept_on_request(tmp_path):
    up, keep = tmp_path / "up", tmp_path / "keep"
    main(["abc", "--output-dir", str(up), "--name", "T"])
    main(["abc", "--output-dir", str(keep), "--name", "T", "--keep-case"])
    assert (up / "T.ls").read_bytes() != (keep / "T.ls").read_bytes()


def test_out_of_workspace_start_is_an_error(tmp_path, capsys):
    code = main(["HELLO", "--output-dir", str(tmp_path), "--start-x", "390",
                 "--no-auto-fit"])
    assert code == 1
    assert "out of bounds" in capsys.readouterr().err
    assert not list(tmp_path.glob("*.ls"))


def test_auto_fit_shrinks_text_instead_of_failing(tmp_path, capsys):
    code = main(["A LONG LINE OF TEXT THAT IS TOO WIDE", "--output-dir", str(tmp_path),
                 "--name", "LONG", "--start-x", "50"])
    assert code == 0
    assert "Auto-fit" in capsys.readouterr().out


def test_invalid_numbers_are_rejected(tmp_path, capsys):
    assert main(["HI", "--output-dir", str(tmp_path), "--height", "0"]) == 1
    assert main(["HI", "--output-dir", str(tmp_path), "--max-x", "10"]) == 1


def test_unsupported_character_is_an_error(tmp_path, capsys):
    assert main(["HI \u4e16", "--output-dir", str(tmp_path)]) == 1
    assert "Unsupported character" in capsys.readouterr().err


def test_show_supported(capsys):
    assert main(["--show-supported"]) == 0
    out = capsys.readouterr().out
    assert "ÇçĞğİıÖöŞşÜü" in out


def test_make_ls_script_runs_from_a_checkout(tmp_path):
    result = subprocess.run(
        [sys.executable, str(ROOT / "make_ls.py"), "HELLO", "--output-dir", str(tmp_path)],
        capture_output=True, text=True, cwd=tmp_path,
    )
    assert result.returncode == 0, result.stderr
    assert (tmp_path / "HELLO.ls").is_file()


def test_module_entry_point_runs(tmp_path):
    result = subprocess.run(
        [sys.executable, "-m", "fanuc_writer", "HELLO", "--output-dir", str(tmp_path)],
        capture_output=True, text=True, cwd=tmp_path,
        env={"PYTHONPATH": str(ROOT / "src"), "PATH": ""},
    )
    assert result.returncode == 0, result.stderr
    assert (tmp_path / "HELLO.ls").is_file()
