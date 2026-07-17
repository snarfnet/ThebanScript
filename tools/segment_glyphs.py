#!/usr/bin/env python3
"""Segment the Agrippa Theban table into individual glyph images.

Strategy: the Latin label letters below each glyph are cleanly separated, so we
use their column centers to define cut boundaries for the glyph row above.
"""
import cv2
import numpy as np
import os

REF = "C:/Users/Windows/ThebanScript/tools/ref"
img = cv2.imread(os.path.join(REF, "table_full.png"), 0)
_, bw = cv2.threshold(img, 128, 255, cv2.THRESH_BINARY_INV)  # ink=255

# Bands found previously (horizontal projection)
GLYPH_R1 = (637, 925)
LABEL_R1 = (1050, 1163)
GLYPH_R2 = (1306, 1669)
LABEL_R2 = (1718, 1850)

LABELS_R1 = list("ABCDEFGHIKLM")            # 12
LABELS_R2 = list("NOPQRSTVXYZ") + ["END"]   # 12

os.makedirs(os.path.join(REF, "glyphs"), exist_ok=True)


def label_centers(band):
    sub = bw[band[0]:band[1], :]
    col = sub.sum(axis=0)
    thr = col.max() * 0.05
    on = col > thr
    segs = []
    s = None
    for i, v in enumerate(on):
        if v and s is None:
            s = i
        elif not v and s is not None:
            segs.append((s, i))
            s = None
    if s is not None:
        segs.append((s, len(on)))
    # merge tiny gaps within a single label letter
    merged = []
    for seg in segs:
        if merged and seg[0] - merged[-1][1] < 25:
            merged[-1] = (merged[-1][0], seg[1])
        else:
            merged.append(list(seg))
    merged = [m for m in merged if (m[1] - m[0]) > 15]
    centers = [ (m[0] + m[1]) // 2 for m in merged ]
    return centers, merged


def cut_bounds(centers, width):
    bounds = []
    for i, c in enumerate(centers):
        left = 0 if i == 0 else (centers[i-1] + c) // 2
        right = width if i == len(centers) - 1 else (c + centers[i+1]) // 2
        bounds.append((left, right))
    return bounds


def crop_glyph(band, left, right):
    pad = 6
    sub = bw[band[0]:band[1], left:right]
    ys, xs = np.where(sub > 0)
    if len(xs) == 0:
        return None
    x0, x1 = xs.min(), xs.max()
    y0, y1 = ys.min(), ys.max()
    gx0 = left + x0 - pad
    gx1 = left + x1 + pad
    gy0 = band[0] + y0 - pad
    gy1 = band[0] + y1 + pad
    return img[max(gy0,0):gy1, max(gx0,0):gx1]


W = img.shape[1]
for band, labelband, labels in [
    (GLYPH_R1, LABEL_R1, LABELS_R1),
    (GLYPH_R2, LABEL_R2, LABELS_R2),
]:
    centers, merged = label_centers(labelband)
    print(f"labels found: {len(centers)} (expected {len(labels)}) -> {merged}")
    bounds = cut_bounds(centers, W)
    for i, (l, r) in enumerate(bounds):
        if i >= len(labels):
            break
        cell = crop_glyph(band, l, r)
        if cell is None:
            print("empty", labels[i])
            continue
        cv2.imwrite(os.path.join(REF, "glyphs", f"{labels[i]}.png"), cell)
print("done")
