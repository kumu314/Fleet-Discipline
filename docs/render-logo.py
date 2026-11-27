#!/usr/bin/env python3
# Render logo-512.png and social-preview.png (1280x640) for Fleet-Discipline.
# Pure Pillow drawing — mirrors docs/assets/logo.svg (formation + gate + verdict seal).
# Usage: python docs/render-logo.py   (outputs into docs/assets/)
import math
from PIL import Image, ImageDraw, ImageFont

OUT = __file__.rsplit("docs", 1)[0] + "docs/assets/"

BG = (16, 22, 35)          # #101623
GLOW = (29, 42, 69)        # #1d2a45
GOLD = (232, 184, 75)      # #e8b84b
GOLD_HI = (240, 199, 94)   # #f0c75e
LINE = (42, 56, 84)        # #2a3854
BAR = (30, 42, 68)         # #1e2a44
SEAL_BG = (23, 52, 37)     # #173425
SEAL = (47, 163, 107)      # #2fa36b
CHECK = (67, 193, 126)     # #43c17e
TXT = (238, 242, 250)
SUB = (143, 163, 200)      # #8fa3c8


def font(size, bold=True):
    for name in (["segoeuib.ttf", "arialbd.ttf"] if bold else ["segoeui.ttf", "arial.ttf"]):
        try:
            return ImageFont.truetype("C:/Windows/Fonts/" + name, size)
        except OSError:
            continue
    return ImageFont.load_default()


def glow_bg(img, rect, center, radius):
    """approximate radial glow with concentric alpha layers"""
    layer = Image.new("RGBA", img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    cx, cy = center
    steps = 48
    for i in range(steps, 0, -1):
        r = radius * i / steps
        a = int(255 * (1 - i / steps) * 0.85)
        d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=GLOW + (a,))
    img.alpha_composite(layer)


def draw_mark(img, ox, oy, s):
    """draw the badge mark into a square of size s at offset (ox, oy)"""
    d = ImageDraw.Draw(img)
    r = int(s * 0.19)
    d.rounded_rectangle([ox, oy, ox + s, oy + s], radius=r, fill=BG + (255,), outline=(38, 51, 79), width=max(2, s // 170))
    glow_bg(img, None, (ox + s * 0.5, oy + s * 0.36), s * 0.62)

    lw = max(3, s // 100)
    ax_top = (ox + s * 0.5, oy + s * 0.20)
    ax_bot = (ox + s * 0.5, oy + s * 0.46)
    d.line([ax_top, ax_bot], fill=LINE + (255,), width=lw)
    d.line([(ox + s * 0.465, oy + s * 0.29), (ox + s * 0.383, oy + s * 0.38)], fill=LINE + (255,), width=lw)
    d.line([(ox + s * 0.535, oy + s * 0.29), (ox + s * 0.617, oy + s * 0.38)], fill=LINE + (255,), width=lw)

    # chevron formation: center solid gold, wings outlined
    ccx, ccy, cr = ox + s * 0.5, oy + s * 0.254, s * 0.058
    for i in range(18, 0, -1):
        rr = cr * i / 18
        col = tuple(int(GOLD_HI[k] + (GOLD[k] - GOLD_HI[k]) * (1 - i / 18)) for k in range(3))
        d.ellipse([ccx - rr, ccy - rr, ccx + rr, ccy + rr], fill=col + (255,))
    for wx in (0.352, 0.648):
        wcx, wcy, wr = ox + s * wx, oy + s * 0.422, s * 0.047
        d.ellipse([wcx - wr, wcy - wr, wcx + wr, wcy + wr], outline=GOLD + (255,), width=max(3, s // 78))

    # gate bar
    d.rounded_rectangle([ox + s * 0.23, oy + s * 0.585, ox + s * 0.77, oy + s * 0.616],
                        radius=int(s * 0.016), fill=BAR + (255,), outline=LINE + (255,), width=max(2, s // 256))

    # verdict seal
    scx, scy, sr = ox + s * 0.5, oy + s * 0.715, s * 0.09
    d.ellipse([scx - sr, scy - sr, scx + sr, scy + sr], fill=SEAL_BG + (255,), outline=SEAL + (255,), width=max(4, s // 64))
    d.line([(scx - sr * 0.42, scy + 0), (scx - sr * 0.12, scy + sr * 0.34)], fill=CHECK + (255,), width=max(5, s // 52))
    d.line([(scx - sr * 0.12, scy + sr * 0.34), (scx + sr * 0.48, scy - sr * 0.36)], fill=CHECK + (255,), width=max(5, s // 52))


def main():
    # logo-512
    img = Image.new("RGBA", (512, 512), (0, 0, 0, 0))
    draw_mark(img, 0, 0, 512)
    img.save(OUT + "logo-512.png")

    # social preview 1280x640
    sp = Image.new("RGBA", (1280, 640), BG + (255,))
    glow_bg(sp, None, (640, 240), 620)
    d = ImageDraw.Draw(sp)
    d.rounded_rectangle([8, 8, 1272, 632], radius=28, outline=(38, 51, 79), width=3)

    draw_mark(sp, 66, 132, 376)

    t = font(86)
    d.text((510, 176), "Fleet-Discipline", font=t, fill=TXT + (255,))
    d.text((514, 292), "Agent discipline & verification skills,", font=font(34), fill=SUB + (255,))
    d.text((514, 338), "distilled from real multi-agent production.", font=font(34), fill=SUB + (255,))
    d.text((514, 412), "Every rule traces to an incident that actually happened.", font=font(30, bold=False), fill=(180, 195, 220) + (255,))

    d.text((514, 524), "ProofDeck  ·  Agent-Evals  ·  Fleet-Discipline", font=font(26), fill=GOLD + (255,))
    sp.convert("RGB").save(OUT + "social-preview.png", "PNG")
    print("OK: logo-512.png + social-preview.png ->", OUT)


if __name__ == "__main__":
    main()
