"""Text layout, paper-fit scaling and the robot-frame transform."""

from __future__ import annotations

from dataclasses import dataclass, replace
from typing import List, Sequence, Tuple

from .font import GLYPHS, WIDTHS, Stroke, supported_characters


@dataclass(frozen=True)
class Config:
    """All tunable values. Every number is an example: verify it on your own cell."""

    text: str = ""

    # Coordinates relative to the paper User Frame, in millimetres.
    start_x_mm: float = 250.0
    start_y_mm: float = 150.0
    letter_height_mm: float = 12.0
    character_spacing_mm: float = 6.0
    word_spacing_mm: float = 14.0
    line_spacing_multiplier: float = 1.60

    # Pen levels in the user frame. Z_DRAW touches the paper, Z_SAFE is clear
    # of it. Swap the values if the tool Z axis points the other way.
    z_draw_mm: float = 75.0
    z_safe_mm: float = 85.0

    # FANUC-related settings.
    uframe_num: int = 1
    utool_num: int = 1
    travel_speed_mm_sec: int = 100
    writing_speed_mm_sec: int = 20
    w_deg: float = 180.0
    p_deg: float = 0.0
    r_deg: float = 0.0

    # Mirror Y around the start line so that text reads correctly in the
    # frame used by the example cell. Set to False if your frame is not mirrored.
    flip_y: bool = True

    # Workspace / paper safety envelope in the user frame. Every generated
    # point is checked against it. Set it to your real paper and fixture.
    min_x_mm: float = 0.0
    max_x_mm: float = 400.0
    min_y_mm: float = 0.0
    max_y_mm: float = 300.0
    min_z_mm: float = 0.0
    max_z_mm: float = 150.0


def transform_stroke(
    stroke: Sequence[Tuple[float, float]],
    origin_x: float,
    origin_y: float,
    letter_height: float,
) -> Stroke:
    """Scale a glyph stroke by the letter height and move it to its origin."""
    return [
        (origin_x + x * letter_height, origin_y + y * letter_height)
        for x, y in stroke
    ]


def layout_text(config: Config) -> List[Stroke]:
    """Lay the text out as strokes in millimetres (y grows with each line)."""
    cursor_x = config.start_x_mm
    cursor_y = config.start_y_mm
    line_start_x = config.start_x_mm
    strokes: List[Stroke] = []

    for character in config.text:
        if character == "\n":
            cursor_x = line_start_x
            cursor_y += config.letter_height_mm * config.line_spacing_multiplier
            continue

        if character == " ":
            cursor_x += config.word_spacing_mm
            continue

        if character == "\t":
            cursor_x += config.word_spacing_mm * 4
            continue

        if character not in GLYPHS:
            raise ValueError(
                f"Unsupported character: {character!r}\n"
                f"Supported characters:\n{supported_characters()}"
            )

        for stroke in GLYPHS[character]:
            strokes.append(
                transform_stroke(
                    stroke,
                    origin_x=cursor_x,
                    origin_y=cursor_y,
                    letter_height=config.letter_height_mm,
                )
            )

        cursor_x += WIDTHS[character] * config.letter_height_mm
        cursor_x += config.character_spacing_mm

    return strokes


def robot_strokes(config: Config) -> List[Stroke]:
    """Strokes in the robot user frame: the layout, mirrored in Y if requested."""
    strokes = layout_text(config)
    if not config.flip_y:
        return strokes
    return [
        [(x, 2 * config.start_y_mm - y) for x, y in stroke]
        for stroke in strokes
    ]


def stroke_bounds(strokes: Sequence[Stroke]) -> Tuple[float, float, float, float]:
    """Return min_x, max_x, min_y, max_y for all generated strokes."""
    all_points = [point for stroke in strokes for point in stroke]
    if not all_points:
        raise ValueError("The input text does not contain drawable characters.")

    return (
        min(x for x, _ in all_points),
        max(x for x, _ in all_points),
        min(y for _, y in all_points),
        max(y for _, y in all_points),
    )


def fits_paper(strokes: Sequence[Stroke], config: Config) -> bool:
    """True if every stroke point lies inside the configured X/Y envelope."""
    min_x, max_x, min_y, max_y = stroke_bounds(strokes)
    return (
        config.min_x_mm <= min_x
        and max_x <= config.max_x_mm
        and config.min_y_mm <= min_y
        and max_y <= config.max_y_mm
    )


def _fits(config: Config) -> bool:
    return fits_paper(robot_strokes(config), config)


def fit_text_to_paper(config: Config, minimum_height_mm: float = 3.0) -> Config:
    """
    Reduce letter height and spacing until all text fits inside the configured
    paper-frame safety envelope. It never enlarges text beyond the requested
    height.
    """
    original_height = config.letter_height_mm
    original_character_spacing = config.character_spacing_mm
    original_word_spacing = config.word_spacing_mm

    def scaled_config(height: float) -> Config:
        ratio = height / original_height
        return replace(
            config,
            letter_height_mm=height,
            character_spacing_mm=original_character_spacing * ratio,
            word_spacing_mm=original_word_spacing * ratio,
        )

    if _fits(config):
        return config

    if not _fits(scaled_config(minimum_height_mm)):
        raise ValueError(
            "The text cannot fit inside the configured paper area, even at "
            f"{minimum_height_mm:.1f} mm letter height. Use fewer characters, "
            "more line breaks, or increase the paper limits."
        )

    low = minimum_height_mm
    high = original_height

    # Binary search for the largest height that fits.
    for _ in range(50):
        middle = (low + high) / 2.0
        if _fits(scaled_config(middle)):
            low = middle
        else:
            high = middle

    return scaled_config(low * 0.999)
