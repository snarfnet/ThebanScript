# Task: Generate Theban alphabet glyph outlines as SVG paths

Create the file `tools/glyph_paths.json` in this repository.

## What is needed
The Theban alphabet (also called the "Witches' Alphabet"), as published in
Heinrich Cornelius Agrippa's *Three Books of Occult Philosophy* (1533) and
Trithemius's *Polygraphia* (1518). These letterforms are in the public domain.

Produce one glyph outline for each Latin letter A–Z (26 glyphs), faithful to the
historical Theban letterforms (curvy, looped strokes with small terminal balls/feet).

## Strict output format
- Output ONLY the file `tools/glyph_paths.json`.
- JSON object mapping each uppercase letter to one SVG path `d` string:
  `{ "A": "M...Z", "B": "...", ... , "Z": "..." }`
- Each path is authored on a **1000 x 1000 viewBox**, standard SVG coordinates
  (y-DOWN: y=0 top, y=1000 bottom).
- Glyph body must fit roughly within **y = 100..900** and **x = 100..900**.
- Represent each stroke as a **filled, closed outline** (NOT a single open stroke):
  take the pen stroke of width ~60–90 units and express it as closed subpaths so a
  font rasterizer fills it solidly. Use `Z` to close every subpath.
- Paths must be parseable by fontTools `svgLib.path.parse_path` (standard commands
  M L H V C S Q T A Z, absolute or relative).
- Do not include `<svg>`, `<path>` tags, comments, or any prose — just the JSON.

## Context (how it will be used)
`tools/build_font.py` reads this JSON and builds `ThebanScript/Resources/Theban.ttf`,
flipping Y to font space (font_y = 800 - svg_y) and mapping A–Z (and lowercase) to
these glyphs. So design with y-down; the build handles the flip.

Faithfulness to the historical Theban shapes matters more than decoration.
