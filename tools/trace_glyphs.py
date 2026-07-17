#!/usr/bin/env python3
"""Trace the segmented authentic Theban glyph PNGs into SVG path data.

Each glyph PNG (tools/ref/glyphs/{name}.png) is a black-ink shape on white.
We threshold to a filled mask, extract outer + hole contours with cv2, simplify
them, then emit a filled closed SVG path normalized to a 1000x1000 y-down
viewBox with the glyph body scaled into roughly y=100..900 and centered.

The historical Agrippa table has 24 marks (A-Z minus J/U/W, plus END). We map:
    J -> I,  U -> V,  W -> V
to complete the modern A-Z set that the font/app expects.

Output: tools/glyph_paths.json  { "A": "M...Z ...", ..., "Z": "..." }
"""
import cv2
import numpy as np
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
GDIR = os.path.join(HERE, "ref", "glyphs")
OUT = os.path.join(HERE, "glyph_paths.json")

VIEW = 1000.0
MARGIN = 120.0          # target glyph body within [MARGIN, VIEW-MARGIN]
BODY = VIEW - 2 * MARGIN
EPS_FRAC = 0.004        # contour simplification as fraction of arc length
MIN_AREA_FRAC = 0.002   # drop specks smaller than this fraction of glyph area

# Historical table names -> which source glyph fills each modern letter.
SOURCE = {
    "A": "A", "B": "B", "C": "C", "D": "D", "E": "E", "F": "F", "G": "G",
    "H": "H", "I": "I", "J": "I", "K": "K", "L": "L", "M": "M", "N": "N",
    "O": "O", "P": "P", "Q": "Q", "R": "R", "S": "S", "T": "T", "U": "V",
    "V": "V", "W": "V", "X": "X", "Y": "Y", "Z": "Z",
}


def load_mask(name):
    img = cv2.imread(os.path.join(GDIR, f"{name}.png"), cv2.IMREAD_GRAYSCALE)
    # ink (dark) -> 255
    _, bw = cv2.threshold(img, 128, 255, cv2.THRESH_BINARY_INV)
    # close tiny pixel gaps so strokes are continuous
    k = np.ones((3, 3), np.uint8)
    bw = cv2.morphologyEx(bw, cv2.MORPH_CLOSE, k, iterations=1)
    # upscale + blur + re-threshold to smooth the pixel staircase before tracing
    up = cv2.resize(bw, None, fx=4, fy=4, interpolation=cv2.INTER_CUBIC)
    up = cv2.GaussianBlur(up, (0, 0), sigmaX=4)
    _, bw = cv2.threshold(up, 128, 255, cv2.THRESH_BINARY)
    return bw


def contours_for(name):
    bw = load_mask(name)
    cnts, hier = cv2.findContours(bw, cv2.RETR_CCOMP, cv2.CHAIN_APPROX_SIMPLE)
    if not cnts:
        return [], (0, 0, bw.shape[1], bw.shape[0])
    total = float(bw.shape[0] * bw.shape[1])
    kept = []
    for i, c in enumerate(cnts):
        area = cv2.contourArea(c)
        if area < MIN_AREA_FRAC * total:
            continue
        is_hole = hier[0][i][3] != -1
        peri = cv2.arcLength(c, True)
        approx = cv2.approxPolyDP(c, EPS_FRAC * peri, True)
        if len(approx) < 3:
            continue
        kept.append((approx.reshape(-1, 2).astype(float), is_hole))
    # overall bounding box across all outer points
    xs, ys = [], []
    for pts, hole in kept:
        if not hole:
            xs.extend(pts[:, 0])
            ys.extend(pts[:, 1])
    if not xs:
        for pts, hole in kept:
            xs.extend(pts[:, 0])
            ys.extend(pts[:, 1])
    bbox = (min(xs), min(ys), max(xs), max(ys))
    return kept, bbox


def to_path(name):
    kept, (x0, y0, x1, y1) = contours_for(name)
    if not kept:
        return None
    w = max(x1 - x0, 1.0)
    h = max(y1 - y0, 1.0)
    scale = BODY / max(w, h)
    # center the scaled glyph in the viewBox
    ox = (VIEW - w * scale) / 2.0
    oy = (VIEW - h * scale) / 2.0

    def tx(px, py):
        X = ox + (px - x0) * scale
        Y = oy + (py - y0) * scale
        return round(X, 1), round(Y, 1)

    subpaths = []
    for pts, hole in kept:
        # outer contours CW, holes CCW (opposite winding) so fill has holes
        pts_o = pts.copy()
        signed = cv2.contourArea(pts_o.astype(np.float32), oriented=True)
        want_ccw = hole
        is_ccw = signed > 0
        if want_ccw != is_ccw:
            pts_o = pts_o[::-1]
        d = []
        for j, (px, py) in enumerate(pts_o):
            X, Y = tx(px, py)
            d.append(f"{'M' if j == 0 else 'L'}{X} {Y}")
        d.append("Z")
        subpaths.append(" ".join(d))
    return " ".join(subpaths)


def main():
    cache = {}
    result = {}
    for letter, src in SOURCE.items():
        if src not in cache:
            cache[src] = to_path(src)
        p = cache[src]
        if p is None:
            print(f"WARN: no contour for source {src} (letter {letter})")
            continue
        result[letter] = p
    with open(OUT, "w", encoding="utf-8") as f:
        json.dump(result, f, ensure_ascii=False)
    print(f"Wrote {OUT} with {len(result)} glyphs")
    print("Sources missing:", sorted(set(SOURCE.values()) - set(k for k in cache if cache[k])))


if __name__ == "__main__":
    main()
