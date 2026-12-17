"""Put our screenshot beside a reference so a critic judges pictures, not promises.
    python side_by_side.py ours.png reference.png out.png
Rows: the pictures / in grey (is the light and dark planned?) / blurred (what does the eye
land on?) / the 8 main colors. Needs: pip install pillow"""
import sys
from PIL import Image, ImageDraw, ImageFilter, ImageOps

W, H = 640, 360


def colors(im):
    q = im.resize((160, 90)).quantize(8)
    pal = q.getpalette()
    return [(n, tuple(pal[i * 3:i * 3 + 3])) for n, i in sorted(q.getcolors(), reverse=True)]


def main(ours, ref, out):
    sheet = Image.new("RGB", (W * 2 + 30, H * 3 + 150), "white")
    d = ImageDraw.Draw(sheet)
    for k, (f, tag) in enumerate(((ours, "OURS"), (ref, "REFERENCE"))):
        im = ImageOps.fit(Image.open(f).convert("RGB"), (W, H))
        x = 10 + k * (W + 10)
        d.text((x, 6), tag, fill="black")
        g = ImageOps.grayscale(im)
        for r, v in enumerate((im, g.convert("RGB"), im.filter(ImageFilter.GaussianBlur(18)))):
            sheet.paste(v, (x, 24 + r * (H + 8)))
        px, total = x, W * H * 1.0
        cs = colors(im); s = sum(n for n, _ in cs)
        for n, c in cs:
            w = int(W * n / s); d.rectangle([px, H * 3 + 60, px + w, H * 3 + 120], fill=c); px += w
        h = g.histogram(); t = sum(h)
        dark, light = sum(h[:64]) / t, sum(h[192:]) / t
        d.text((x, H * 3 + 126), f"dark {dark:.0%}  mid {1 - dark - light:.0%}  light {light:.0%}", fill="black")
        print(tag, f"dark {dark:.0%} mid {1 - dark - light:.0%} light {light:.0%}")
    sheet.save(out); print("saved", out)


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
