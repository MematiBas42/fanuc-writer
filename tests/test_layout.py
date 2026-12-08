import pytest

from fanuc_writer.layout import (
    Config,
    fit_text_to_paper,
    fits_paper,
    layout_text,
    robot_strokes,
    stroke_bounds,
)


def paper_config(text, **kwargs):
    base = dict(
        text=text,
        start_x_mm=20.0,
        start_y_mm=20.0,
        letter_height_mm=30.0,
        character_spacing_mm=4.0,
        word_spacing_mm=14.0,
        min_x_mm=0.0,
        max_x_mm=297.0,
        min_y_mm=0.0,
        max_y_mm=210.0,
        flip_y=False,
    )
    base.update(kwargs)
    return Config(**base)


def test_long_text_is_scaled_down_to_fit_paper():
    requested = paper_config("HELLO WORLD FROM A ROBOT")
    assert not fits_paper(robot_strokes(requested), requested)
    fitted = fit_text_to_paper(requested)
    assert fitted.letter_height_mm < requested.letter_height_mm
    strokes = robot_strokes(fitted)
    assert fits_paper(strokes, fitted)
    min_x, max_x, min_y, max_y = stroke_bounds(strokes)
    assert fitted.min_x_mm <= min_x and max_x <= fitted.max_x_mm
    assert fitted.min_y_mm <= min_y and max_y <= fitted.max_y_mm


def test_spacing_scales_with_letter_height():
    requested = paper_config("HELLO WORLD FROM A ROBOT")
    fitted = fit_text_to_paper(requested)
    ratio = fitted.letter_height_mm / requested.letter_height_mm
    assert fitted.character_spacing_mm == pytest.approx(requested.character_spacing_mm * ratio)
    assert fitted.word_spacing_mm == pytest.approx(requested.word_spacing_mm * ratio)


def test_short_text_is_not_enlarged_or_changed():
    requested = paper_config("HI", letter_height_mm=10.0)
    assert fit_text_to_paper(requested) == requested


def test_text_that_cannot_fit_raises():
    config = paper_config("X" * 400)
    with pytest.raises(ValueError, match="cannot fit"):
        fit_text_to_paper(config)


def test_unsupported_character_raises():
    with pytest.raises(ValueError, match="Unsupported character"):
        layout_text(paper_config("HELLO \u4e16"))


def test_newline_moves_to_next_line():
    config = paper_config("A\nA")
    strokes = layout_text(config)
    first_line_y = min(y for stroke in strokes[:2] for _, y in stroke)
    second_line_y = min(y for stroke in strokes[2:] for _, y in stroke)
    assert second_line_y - first_line_y == pytest.approx(30.0 * 1.60)


def test_layout_is_deterministic():
    config = paper_config("Çok güzel ŞİŞE")
    assert layout_text(config) == layout_text(config)


def test_flip_y_mirrors_around_start_line():
    plain = paper_config("A", flip_y=False, start_y_mm=100.0, max_y_mm=300.0)
    flipped = paper_config("A", flip_y=True, start_y_mm=100.0, max_y_mm=300.0)
    for a, b in zip(robot_strokes(plain), robot_strokes(flipped)):
        for (xa, ya), (xb, yb) in zip(a, b):
            assert xa == pytest.approx(xb)
            assert yb == pytest.approx(200.0 - ya)


def test_empty_text_has_no_bounds():
    with pytest.raises(ValueError, match="drawable"):
        stroke_bounds([])
