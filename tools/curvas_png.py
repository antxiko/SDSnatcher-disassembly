#!/usr/bin/env python3
"""Las 16 curvas del interprete del combate (formatos.curvas, tabla combate 0x988A) dibujadas en paneles, con la
rutina que usa cada una (las ordenes "r = funcion N de r" de los listados de combate y pagina1_d1).

Uso: python tools/curvas_png.py SALIDA.png es|en
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F                    # noqa: E402

TINTA, GRIS, REJILLA, FONDO, LINEA = (40, 40, 40), (120, 120, 120), (225, 225, 225), (255, 255, 255), (42, 111, 219)
LEJOS = 20                              # puntos con x mayor (112, 112: "mas alla") no entran en el eje


def usos():
    """{curva: [rutina]} de los listados."""
    out = {}
    for m in ("combate", "pagina1_d1"):
        lab = None
        for ln in open(os.path.join(RAIZ, "src", "sds_%s.asm" % m), encoding="utf-8"):
            if re.match(r"^[A-Za-z]\w*:", ln) and not ln.startswith(("DATA_", "L_")):
                lab = ln.split(":")[0]
            k = re.search(r"call cuenta\s+;([0-9a-f]{4})\s+; r\d+ = funcion (\d+) de r\d+", ln)
            if k:
                out.setdefault(int(k.group(2)), [])
                if lab not in out[int(k.group(2))]:
                    out[int(k.group(2))].append(lab)
    return out


def main(ruta, idioma):
    from PIL import Image, ImageDraw
    cs = F.curvas()[:16]
    us = usos()
    pw, ph, m = 300, 190, 34
    im = Image.new("RGB", (4 * pw, 4 * ph), FONDO)
    d = ImageDraw.Draw(im)
    for i, (dir_, pts) in enumerate(cs):
        ox, oy = (i % 4) * pw, (i // 4) * ph
        dentro = [p for p in pts if p[0] <= LEJOS * 256] or pts
        xs = [p[0] / 256 for p in dentro]
        ys = [p[1] / 256 for p in dentro]
        x0, x1 = min(xs), max(xs)
        y0, y1 = min(0, min(ys)), max(ys)
        if x1 == x0:
            x1 = x0 + 1
        if y1 == y0:
            y1 = y0 + 1
        gx0, gx1, gy0, gy1 = ox + m, ox + pw - 12, oy + 30, oy + ph - 26

        def X(v):
            return gx0 + (v - x0) / (x1 - x0) * (gx1 - gx0)

        def Y(v):
            return gy1 - (v - y0) / (y1 - y0) * (gy1 - gy0)
        for k in range(5):
            yy = gy0 + k * (gy1 - gy0) / 4
            d.line([(gx0, yy), (gx1, yy)], fill=REJILLA)
        d.line([(gx0, gy1), (gx1, gy1)], fill=GRIS)
        if x0 < 0 < x1:
            d.line([(X(0), gy0), (X(0), gy1)], fill=REJILLA)
        d.line([(X(x), Y(y)) for x, y in zip(xs, ys)], fill=LINEA, width=2)
        for x, y in zip(xs, ys):
            d.ellipse([X(x) - 2, Y(y) - 2, X(x) + 2, Y(y) + 2], fill=LINEA)
        txt_x = ("%g" % x0, "%g" % x1)
        d.text((gx0, gy1 + 4), txt_x[0], fill=GRIS)
        d.text((gx1 - 6 * len(txt_x[1]), gy1 + 4), txt_x[1], fill=GRIS)
        d.text((ox + 4, gy0 - 4), "%g" % y1, fill=GRIS)
        d.text((ox + 4, gy1 - 8), "%g" % y0, fill=GRIS)
        uso = ", ".join(us.get(i, [])) or ("sin uso en el codigo" if idioma == "es" else "not used by the code")
        d.text((ox + 6, oy + 4), ("curva %d (0x%04X)" if idioma == "es" else "curve %d (0x%04X)") % (i, dir_),
               fill=TINTA)
        d.text((ox + 6, oy + 16), uso[:46], fill=GRIS)
        if len(dentro) < len(pts):
            d.text((gx1 - 60, gy0 - 14), "+ (112, 112)", fill=GRIS)
    im.save(ruta, optimize=True)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2]))
