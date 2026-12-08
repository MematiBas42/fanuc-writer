"""Command-line interface: ``python -m fanuc_writer "HELLO"``."""

from __future__ import annotations

import argparse
import sys
from dataclasses import replace
from pathlib import Path
from typing import List, Optional, Sequence

from .export import (
    build_robot_points,
    export_csv,
    export_fanuc_snippet,
    export_ls,
    export_svg,
    program_name,
)
from .font import supported_characters
from .layout import Config, fit_text_to_paper, layout_text, robot_strokes


def read_multiline_text() -> str:
    """
    Read text interactively. Enter creates a new writing line.
    Type END alone on a line to finish.
    """
    print()
    print("Enter the text to write.")
    print("Press Enter for a new line.")
    print("When finished, type END alone on a new line:")
    print()

    lines: List[str] = []

    while True:
        try:
            line = input()
        except EOFError:
            break

        if line.strip() == "END":
            break

        lines.append(line)

    result = "\n".join(lines)

    if not result.strip():
        raise ValueError("No text was entered.")

    return result


def build_parser() -> argparse.ArgumentParser:
    defaults = Config()
    parser = argparse.ArgumentParser(
        prog="fanuc_writer",
        description=(
            "Convert text into a single-stroke robot path and write a FANUC "
            ".LS program, an SVG preview and a CSV point list."
        ),
    )
    parser.add_argument(
        "text",
        nargs="*",
        help=(
            "Text to write. When omitted, the program asks for multiline "
            "input. Use \\n for line breaks."
        ),
    )
    parser.add_argument(
        "--height",
        type=float,
        default=defaults.letter_height_mm,
        help="Requested letter height in mm (default: %(default)s). Auto-fit may reduce it.",
    )
    parser.add_argument("--start-x", type=float, default=defaults.start_x_mm,
                        help="Start X in the user frame, mm (default: %(default)s).")
    parser.add_argument("--start-y", type=float, default=defaults.start_y_mm,
                        help="Start Y in the user frame, mm (default: %(default)s).")
    parser.add_argument("--max-x", type=float, default=defaults.max_x_mm,
                        help="Maximum allowed X, mm (default: %(default)s).")
    parser.add_argument("--max-y", type=float, default=defaults.max_y_mm,
                        help="Maximum allowed Y, mm (default: %(default)s).")
    parser.add_argument("--z-draw", type=float, default=defaults.z_draw_mm,
                        help="Z of the pen on the paper, mm (default: %(default)s).")
    parser.add_argument("--z-safe", type=float, default=defaults.z_safe_mm,
                        help="Z of the pen lifted clear of the paper, mm (default: %(default)s).")
    parser.add_argument("--uframe", type=int, default=defaults.uframe_num,
                        help="User frame number (default: %(default)s).")
    parser.add_argument("--utool", type=int, default=defaults.utool_num,
                        help="User tool number (default: %(default)s).")
    parser.add_argument("--no-flip-y", action="store_true",
                        help="Do not mirror Y around the start line.")
    parser.add_argument("--keep-case", action="store_true",
                        help="Keep lowercase letters instead of upper-casing the text.")
    parser.add_argument("--no-auto-fit", action="store_true",
                        help="Disable automatic reduction of letter size.")
    parser.add_argument("--name",
                        help="Program name (default: derived from the text, max 8 characters).")
    parser.add_argument("--output-dir", type=Path, default=Path.cwd(),
                        help="Output directory (default: current directory).")
    parser.add_argument("--snippet", action="store_true",
                        help="Also write <NAME>_snippet.txt, a controller-independent motion snippet.")
    parser.add_argument("--show-supported", action="store_true",
                        help="Print all supported characters and exit.")
    return parser


def run(args: argparse.Namespace) -> int:
    if args.show_supported:
        print(supported_characters())
        return 0

    if args.height <= 0:
        raise ValueError("--height must be greater than zero.")
    if args.max_x <= args.start_x:
        raise ValueError("--max-x must be greater than --start-x.")
    if args.max_y <= args.start_y:
        raise ValueError("--max-y must be greater than --start-y.")

    if args.text:
        raw_text = " ".join(args.text)
        input_text = raw_text.replace("\\n", "\n").replace("\\t", "\t")
    else:
        input_text = read_multiline_text()

    name = args.name or program_name(input_text)
    drawn_text = input_text if args.keep_case else input_text.upper()

    requested = Config(
        text=drawn_text,
        letter_height_mm=args.height,
        start_x_mm=args.start_x,
        start_y_mm=args.start_y,
        max_x_mm=args.max_x,
        max_y_mm=args.max_y,
        z_draw_mm=args.z_draw,
        z_safe_mm=args.z_safe,
        uframe_num=args.uframe,
        utool_num=args.utool,
        flip_y=not args.no_flip_y,
    )
    config = requested if args.no_auto_fit else fit_text_to_paper(requested)

    # Points are generated (and bounds-checked) before anything is written.
    strokes = robot_strokes(config)
    points = build_robot_points(strokes, config)
    preview_strokes = layout_text(config)

    output_dir = args.output_dir.resolve()
    output_dir.mkdir(parents=True, exist_ok=True)
    ls_path = output_dir / f"{name}.ls"
    svg_path = output_dir / f"{name}_preview.svg"
    csv_path = output_dir / f"{name}_points.csv"

    export_ls(name, points, config, ls_path)
    export_svg(preview_strokes, config, svg_path)
    export_csv(points, csv_path)

    print(f"Wrote {ls_path.name}: {len(points)} points, {len(strokes)} strokes")
    print(f"Lines: {config.text.count(chr(10)) + 1}")
    print(f"Used letter height: {config.letter_height_mm:.2f} mm")
    if config.letter_height_mm < requested.letter_height_mm - 0.01:
        print(f"Auto-fit: text was reduced from {requested.letter_height_mm:.2f} mm.")
    print(f"LS: {ls_path}")
    print(f"Preview: {svg_path}")
    print(f"CSV: {csv_path}")
    if args.snippet:
        snippet_path = output_dir / f"{name}_snippet.txt"
        export_fanuc_snippet(points, config, snippet_path)
        print(f"Snippet: {snippet_path}")
    print()
    print("Open the SVG preview and simulate the .LS in ROBOGUIDE before any real run.")
    return 0


def main(argv: Optional[Sequence[str]] = None) -> int:
    args = build_parser().parse_args(argv)
    try:
        return run(args)
    except ValueError as error:
        print(f"Error: {error}", file=sys.stderr)
        return 1
