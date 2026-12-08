# fanuc-writer

Dependency-free Python tool that turns typed text (incl. Turkish letters) into a single-stroke vector path and a FANUC `.LS` robot program, with SVG preview and CSV output.

![Preview of the path generated for "HELLO"](examples/hello_preview.svg)

## Why

A pen-writing demo for a FANUC LR Mate 200iD, built during a manufacturing internship. One input string goes in; a robot program that writes it with a pen comes out.

## Features

- Characters: A–Z, a–z, 0–9, common punctuation, and the Turkish letters Ç Ğ İ Ö Ş Ü ç ğ ı ö ş ü.
- Single-stroke vector font (no outlines, so the pen follows each stroke once).
- Automatic scaling: text is shrunk, never enlarged, until it fits the configured paper area.
- Pen-up / pen-down levels (example: Z 85 mm up, Z 75 mm down).
- Workspace limit checks on every generated point; out-of-range text is an error, not a file.
- Outputs: `.LS` program, `.svg` preview, `.csv` point list.
- Standard library only. Python 3.8+ (developed and tested on 3.14).
- Same input gives byte-identical output (fixed header timestamp).

## Quick start

```sh
git clone <this repository>
cd fanuc-writer
python make_ls.py "HELLO"
# or: python -m fanuc_writer "HELLO"    (with PYTHONPATH=src, or after `pip install .`)
```

This writes three files to the current directory:

```
HELLO.ls             FANUC program
HELLO_preview.svg    what the robot will draw
HELLO_points.csv     every point: number, motion type, X/Y/Z, speed
```

- The program name is derived from the text: Turkish letters are simplified to ASCII (`Ş` → `S`), spaces and punctuation are dropped, the result is upper-cased and cut to 8 characters. Override it with `--name`.
- Text is upper-cased by default. Use `--keep-case` for lowercase glyphs.
- Use `\n` in the text for line breaks, or run without arguments to type several lines (finish with `END`).
- `python make_ls.py --help` lists all options; `--show-supported` prints the character set.

Ready-made output is in [`examples/`](examples/): `HELLO.ls`, `FURKAN.ls` and their previews.

## Configure your cell

All numbers are examples. **Check them against your own cell before use.**

From the command line:

```sh
python make_ls.py "HELLO" --start-x 250 --start-y 150 --height 12 \
    --z-draw 75 --z-safe 85 --uframe 1 --utool 1 --max-x 400 --max-y 300
```

From Python:

```python
from fanuc_writer import Config, build_robot_points, fit_text_to_paper, program_name, render_ls, robot_strokes

config = fit_text_to_paper(Config(
    text="HELLO",
    start_x_mm=250.0, start_y_mm=150.0,   # start of the text in the user frame
    letter_height_mm=12.0,
    z_draw_mm=75.0, z_safe_mm=85.0,       # pen on paper / pen lifted
    uframe_num=1, utool_num=1,
    max_x_mm=400.0, max_y_mm=300.0,       # workspace envelope
))
points = build_robot_points(robot_strokes(config), config)
open("HELLO.ls", "w", encoding="utf-8").write(render_ls(program_name("HELLO"), points, config))
```

Z levels, frame numbers and the workspace envelope are described in [docs/robot-cell.md](docs/robot-cell.md). The generated `CONFIG` string and wrist angles (W/P/R) are fixed placeholders; compare them with a program exported from your own controller.

## Safety

This tool generates robot motion. Before the first real run:

1. Simulate the program (for example in ROBOGUIDE).
2. Run at low override with the pen held clear of the table.
3. Keep the e-stop in reach.

Provided as-is, with no warranty (see the license).

## Verification

The path was checked in ROBOGUIDE together with a robotics engineer, then run on a FANUC LR Mate 200iD. Other cells, frames and tools have not been tested.

The test suite (`python -m pytest -q`) covers font coverage, scaling, workspace limits, `.LS` structure and determinism. It does not replace a simulation of your own cell.

## Trademarks

FANUC, ROBOGUIDE and LR Mate are trademarks of FANUC Corporation. This project is not affiliated with or endorsed by FANUC.

## License

MIT. See [LICENSE](LICENSE).
