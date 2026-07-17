#!/usr/bin/env python3
"""
Build Theban.ttf from per-letter SVG path data.

Input:  tools/glyph_paths.json  -> { "A": "<svg path d>", ... "Z": ... }
        Paths are authored on a 1000x1000 viewBox, y-DOWN (standard SVG),
        with the glyph body roughly within y = 100..900.
Output: ThebanScript/Resources/Theban.ttf

The font's family / PostScript name is "Theban" so SwiftUI can reference it via
.font(.custom("Theban", size:)).

If glyph_paths.json is missing or a letter is absent, a placeholder glyph is
generated so the pipeline always produces a valid, buildable font.
"""
import json
import os
import string

from fontTools.fontBuilder import FontBuilder
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.pens.boundsPen import ControlBoundsPen
from fontTools.pens.transformPen import TransformPen
from fontTools.pens.recordingPen import RecordingPen
from fontTools.pens.cu2quPen import Cu2QuPen
from fontTools.svgLib.path import parse_path
from fontTools.misc.transform import Transform

UPM = 1000
ASCENT = 800          # SVG y=0 (top) maps to this font y
DESCENT = -200
SIDE_BEARING = 80

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
OUT = os.path.join(ROOT, "ThebanScript", "Resources", "Theban.ttf")
PATHS_JSON = os.path.join(HERE, "glyph_paths.json")

LETTERS = list(string.ascii_uppercase)


def load_paths():
    if os.path.exists(PATHS_JSON):
        with open(PATHS_JSON, "r", encoding="utf-8") as f:
            return json.load(f)
    return {}


def placeholder_path(letter):
    """A simple distinct placeholder: a rounded box with a diagonal stroke.
    Enough to prove the pipeline; replaced by authentic Theban glyphs."""
    idx = LETTERS.index(letter)
    # vary the diagonal so glyphs are visually distinct
    x = 150 + (idx % 5) * 20
    return (
        f"M200,150 L800,150 L800,850 L200,850 Z "
        f"M{x},250 L{1000 - x},750"
    )


def flip_transform():
    # SVG (y-down) -> font (y-up): font_y = ASCENT - svg_y
    return Transform(1, 0, 0, -1, 0, ASCENT)


def build_glyph(pen_paths):
    """Return (ttGlyph, advanceWidth, lsb) for one letter's SVG path."""
    # First record the transformed outline to measure bounds.
    rec = RecordingPen()
    tpen = TransformPen(rec, flip_transform())
    parse_path(pen_paths, tpen)

    bounds = ControlBoundsPen(None)
    rec.replay(bounds)
    if bounds.bounds is None:
        xMin = 0
        xMax = 400
    else:
        xMin, _, xMax, _ = bounds.bounds

    # Shift so left side bearing = SIDE_BEARING, converting cubics -> quadratics.
    shift = SIDE_BEARING - xMin
    glyph_pen = TTGlyphPen(None)
    quad_pen = Cu2QuPen(glyph_pen, max_err=1.0, reverse_direction=False)
    shift_pen = TransformPen(quad_pen, Transform(1, 0, 0, 1, shift, 0))
    rec.replay(shift_pen)

    width = (xMax - xMin) + 2 * SIDE_BEARING
    return glyph_pen.glyph(), int(round(width)), SIDE_BEARING


def main():
    paths = load_paths()

    glyph_order = [".notdef", "space"] + LETTERS
    glyphs = {}
    advances = {}

    # .notdef
    p = TTGlyphPen(None)
    glyphs[".notdef"] = p.glyph()
    advances[".notdef"] = (600, 0)

    # space
    p = TTGlyphPen(None)
    glyphs["space"] = p.glyph()
    advances["space"] = (300, 0)

    used_placeholder = []
    for L in LETTERS:
        d = paths.get(L)
        if not d:
            d = placeholder_path(L)
            used_placeholder.append(L)
        g, adv, lsb = build_glyph(d)
        glyphs[L] = g
        advances[L] = (adv, lsb)

    # cmap: map A-Z, a-z (lowercase reuse uppercase glyph), and space
    cmap = {ord(" "): "space"}
    for L in LETTERS:
        cmap[ord(L)] = L
        cmap[ord(L.lower())] = L

    fb = FontBuilder(UPM, isTTF=True)
    fb.setupGlyphOrder(glyph_order)
    fb.setupCharacterMap(cmap)
    fb.setupGlyf(glyphs)

    metrics = {name: advances.get(name, (600, 0)) for name in glyph_order}
    fb.setupHorizontalMetrics(metrics)
    fb.setupHorizontalHeader(ascent=ASCENT, descent=DESCENT)

    name_strings = dict(
        familyName="Theban",
        styleName="Regular",
        fullName="Theban Regular",
        psName="Theban-Regular",
        version="Version 1.0",
        copyright="Theban Script app. Glyphs based on public-domain historical forms.",
    )
    fb.setupNameTable(name_strings)
    fb.setupOS2(sTypoAscender=ASCENT, sTypoDescender=DESCENT, usWinAscent=ASCENT, usWinDescent=abs(DESCENT))
    fb.setupPost()

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    fb.save(OUT)

    print(f"Wrote {OUT}")
    if used_placeholder:
        print(f"Placeholder glyphs used for: {' '.join(used_placeholder)}")
        print("Provide authentic paths in tools/glyph_paths.json to replace them.")
    else:
        print("All 26 glyphs built from glyph_paths.json.")


if __name__ == "__main__":
    main()
