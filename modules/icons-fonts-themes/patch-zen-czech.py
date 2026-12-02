"""Add the missing Czech precomposed glyphs to Zen Maru Gothic.

Zen Maru Gothic has Latin-1 but no Latin Extended-A caron letters. Pango then
falls back to another font for the caron, which looks out of place next to the
rounded base letters. This uses Zen's own circumflex mark, flipped vertically,
as the caron so the base and the accent stay in the same typeface.
"""

import sys

from fontTools.misc.transform import Transform
from fontTools.pens.transformPen import TransformPen
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.ttLib import TTFont

# Precomposed Czech letters that use a caron over the listed base glyph.
CARON = {
    0x011B: ("e", "ecaron"),
    0x0161: ("s", "scaron"),
    0x010D: ("c", "ccaron"),
    0x0159: ("r", "rcaron"),
    0x017E: ("z", "zcaron"),
    0x010F: ("d", "dcaron"),
    0x0165: ("t", "tcaron"),
    0x0148: ("n", "ncaron"),
    0x011A: ("E", "Ecaron"),
    0x0160: ("S", "Scaron"),
    0x010C: ("C", "Ccaron"),
    0x0158: ("R", "Rcaron"),
    0x017D: ("Z", "Zcaron"),
    0x010E: ("D", "Dcaron"),
    0x0164: ("T", "Tcaron"),
    0x0147: ("N", "Ncaron"),
}
# Czech letters that use a ring above.
RING = {
    0x016F: ("u", "uring"),
    0x016E: ("U", "Uring"),
}
CARON_CP = 0x030C
RING_CP = 0x030A
CIRCUMFLEX_CP = 0x0302


def patch(src, dst):
    font = TTFont(src)
    cmap = font.getBestCmap()
    glyf = font["glyf"]
    hmtx = font["hmtx"]
    order = list(font.getGlyphOrder())

    circumflex = glyf[cmap[CIRCUMFLEX_CP]]
    cx_min, cy_min, cx_max, cy_max = (
        circumflex.xMin,
        circumflex.yMin,
        circumflex.xMax,
        circumflex.yMax,
    )
    center_y = (cy_min + cy_max) / 2.0
    accent_center_x = (cx_min + cx_max) / 2.0

    ring = glyf[cmap[RING_CP]]
    rx_min, ry_min, rx_max, ry_max = ring.xMin, ring.yMin, ring.xMax, ring.yMax
    ring_center_x = (rx_min + rx_max) / 2.0

    def new_simple(name, advance, draw):
        pen = TTGlyphPen(glyf)
        draw(pen)
        glyph = pen.glyph()
        glyf[name] = glyph
        glyph.recalcBounds(glyf)
        hmtx[name] = (advance, glyph.xMin)
        order.append(name)

    def compose(name, base_name, cp, accent, accent_center, accent_bottom, uppercase):
        base = glyf[base_name]
        advance = hmtx[base_name][0]
        gap = 49.0 if uppercase else 37.0
        dx = (base.xMin + base.xMax) / 2.0 - accent_center
        dy = base.yMax + gap - accent_bottom

        def draw(pen, base=base, accent=accent, dx=dx, dy=dy):
            base.draw(pen, glyf)
            if accent is circumflex:
                transform = Transform(1, 0, 0, -1, dx, 2 * center_y + dy)
            else:
                transform = Transform(1, 0, 0, 1, dx, dy)
            accent.draw(TransformPen(pen, transform), glyf)

        new_simple(name, advance, draw)
        for table in font["cmap"].tables:
            if table.isUnicode():
                table.cmap[cp] = name

    for cp, (base_name, name) in CARON.items():
        uppercase = base_name.isupper()
        compose(name, base_name, cp, circumflex, accent_center_x, cy_min, uppercase)

    for cp, (base_name, name) in RING.items():
        uppercase = base_name.isupper()
        compose(name, base_name, cp, ring, ring_center_x, ry_min, uppercase)

    # Add the combining caron so decomposed text also stays in this font.
    def draw_caron(pen):
        transform = Transform(1, 0, 0, -1, 0, 2 * center_y)
        circumflex.draw(TransformPen(pen, transform), glyf)

    new_simple("uni030C", 0, draw_caron)
    for table in font["cmap"].tables:
        if table.isUnicode():
            table.cmap[CARON_CP] = "uni030C"

    font.setGlyphOrder(order)
    font["maxp"].numGlyphs = len(order)
    font["hhea"].numberOfHMetrics = len(hmtx.metrics)
    font.save(dst)


if __name__ == "__main__":
    patch(sys.argv[1], sys.argv[2])
