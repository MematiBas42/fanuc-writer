import string

import pytest

from fanuc_writer.font import GLYPHS, WIDTHS, supported_characters

TURKISH = "ÇĞİÖŞÜçğıöşü"
PUNCTUATION = ".,:;!?-_+=/\\()'\"#%&"
REQUIRED = (
    string.ascii_uppercase
    + string.ascii_lowercase
    + string.digits
    + PUNCTUATION
    + TURKISH
)


@pytest.mark.parametrize("char", list(REQUIRED))
def test_glyph_defined(char):
    assert char in GLYPHS, f"missing glyph for {char!r}"
    assert char in WIDTHS, f"missing width for {char!r}"


def test_supported_characters_lists_every_glyph():
    listed = set(supported_characters())
    assert listed == set(GLYPHS)
    assert len(supported_characters()) == len(listed), "duplicates in listing"


@pytest.mark.parametrize("char", sorted(GLYPHS))
def test_glyph_geometry_is_sane(char):
    strokes = GLYPHS[char]
    assert strokes, "glyph has no strokes"
    width = WIDTHS[char]
    assert 0.1 < width < 1.5
    for stroke in strokes:
        assert len(stroke) >= 2, "a stroke needs at least two points"
        for x, y in stroke:
            assert -0.1 <= x <= width + 0.2, (char, x, width)
            # accents reach above the cap line, descenders below the baseline
            assert -0.3 <= y <= 1.35, (char, y)


def test_turkish_letters_extend_their_base_glyph():
    pairs = {"Ç": "C", "ç": "c", "Ğ": "G", "ğ": "g", "İ": "I", "Ö": "O",
             "ö": "o", "Ş": "S", "ş": "s", "Ü": "U", "ü": "u"}
    for composed, base in pairs.items():
        assert len(GLYPHS[composed]) > len(GLYPHS[base]), composed
        assert GLYPHS[composed][: len(GLYPHS[base])] == GLYPHS[base]


def test_composed_glyphs_are_copies():
    # Mutating a composed glyph must not touch the base glyph.
    before = [list(s) for s in GLYPHS["C"]]
    GLYPHS["Ç"][0][0] = (9.0, 9.0)
    try:
        assert GLYPHS["C"] == before
    finally:
        GLYPHS["Ç"][0][0] = before[0][0]
