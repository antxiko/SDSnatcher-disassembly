#!/usr/bin/env python3
"""LOS OBJETOS (docs/THE-ITEMS.md y docs/es/LOS-OBJETOS.md) con sus iconos.

Todo sale del sector 0x7F del disco 1 (el titulo 0x22F3 lo deja en la VRAM 0x06A00 y el motor 0x358E lo copia a
0xD700; las direcciones 0xC0xx de los listados son ese sector):
  +0x00  palabra por objeto: el sitio de su icono en la pagina 3 de la VRAM (byte bajo = y, alto = x)
  +0x52  palabra por objeto: el precio (motor 0x3544)
  +0x98  palabra por arma: el precio de 10 balas (motor 0x354E; armeria 0x6CF2)
  +0xB0  palabra por objeto: lo que se puede llevar (motor 0x3549)
  +0xF6  byte por arma: el RANK que pide la armeria (ev3F 0x619C)
  +0x102 los nombres (letra del juego: 0x5A = A, 0xFB = guion, 0xFE espacio; 0xFF separa)
Y del codigo: las balas con que viene cada arma (ev3F 0x696B) y las partes que toca su disparo, ancho x alto
(combate 0x8EC4 armas_tamano). Los iconos se recortan de la VRAM de la foto work/rec_libre.pkl (jugando), donde
el juego tiene cargada la pagina 3: armas de 24 x 16 puntos, lo demas de 16 x 16.

Uso: python tools/objetos_web.py
"""
import os
import pickle
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import directorio as D                  # noqa: E402
import modulos as Mo                    # noqa: E402

ARMAS, OPCIONES, DROGAS, PRUEBAS = range(0, 12), range(12, 22), range(22, 25), range(25, 35)


def org(m):
    return dict(Mo.MODULOS)[m][3]


def nombres(s):
    out, cur = [], ""
    for x in s[0x102:]:
        if x == 0xFF:
            out.append(cur.strip())
            cur = ""
            if len(out) == 25:
                break
        elif 0x5A <= x <= 0x73:
            cur += chr(65 + x - 0x5A)
        elif x == 0xFB:
            cur += "-"
        elif x == 0xFE:
            cur += " "
    return out


def datos():
    s = D.sector(D.disco(1), 0x7F)
    w = lambda o: s[o] | s[o + 1] << 8                          # noqa: E731
    c = Mo.bytes_de("combate")
    e = Mo.bytes_de("ev3F")
    out = []
    ns = nombres(s)
    for n in range(35):
        d = {"n": n, "nombre": ns[n] if n < len(ns) else None, "y": s[2 * n], "x": s[2 * n + 1],
             "precio": w(0x52 + 2 * n), "maximo": w(0xB0 + 2 * n)}
        if n in ARMAS:
            d.update(rank=s[0xF6 + n], balas_precio=w(0x98 + 2 * n), balas=e[0x696B - org("ev3F") + n],
                     partes=(c[0x8EC4 - org("combate") + 2 * n], c[0x8EC4 - org("combate") + 2 * n + 1]))
        out.append(d)
    return out


def iconos(dirsal):
    os.makedirs(dirsal, exist_ok=True)
    with open(os.path.join(RAIZ, "work", "rec_libre.pkl"), "rb") as f:
        v = pickle.load(f).vdp
    pag = v.pagina(3, 256)
    for d in datos():
        ancho = 24 if d["n"] in ARMAS else 16
        im = pag.crop((d["x"], d["y"], d["x"] + ancho, d["y"] + 16))
        im.resize((ancho * 2, 32), 0).save(os.path.join(dirsal, "objeto_%02X.png" % d["n"]))


TXT = {
    "es": dict(titulo="Los objetos", armas="Las armas", opciones="Las opciones", drogas="Las drogas",
               pruebas="Las pruebas", prueba="prueba 0x%02X",
               c_armas=["", "Arma", "Precio", "RANK", "Balas al comprarla", "10 balas", "M&aacute;ximo",
                        "Partes que toca"],
               c_otros=["", "Objeto", "Precio", "M&aacute;ximo"], sin="no se vende"),
    "en": dict(titulo="The items", armas="The guns", opciones="The options", drogas="The drugs",
               pruebas="The evidence", prueba="evidence 0x%02X",
               c_armas=["", "Gun", "Price", "RANK", "Bullets when bought", "10 bullets", "Maximum",
                        "Parts it hits"],
               c_otros=["", "Item", "Price", "Maximum"], sin="not sold"),
}

INTRO = {
    "es": """# Los objetos

Gillian lleva 35 objetos posibles, numerados 0x00-0x22, cada uno con 8 bytes en 0xC3A0 + n x 8 (+0 si lo tiene,
+1/+2 su cuenta: balas o unidades, +3/+4 los usos del arma y +6 su manejo, que sube con la curva 3 del combate):
**12 armas** (GUN, tres casillas en 0xC150), **10 opciones** (OPTION, tres casillas en 0xC155), **3 drogas** y
**10 pruebas**. Todo lo que dicen las tablas de abajo est&aacute; en el **sector 0x7F del disco 1**: los nombres,
los precios, lo que se puede llevar, el RANK que pide cada arma y el precio de las balas; el juego lo deja en la
VRAM y lo copia a la RAM cada vez que mira un valor (motor 0x358E). Los iconos son los de la p&aacute;gina 3 de la
VRAM, en el sitio que dice ese mismo sector.

La **armer&iacute;a** (acontecimiento 0x3F) vende las armas 0x01-0x0B y las 10 opciones y solo deja comprar un arma
con el RANK que pide, y tiene un recargo: con la variable 0x11A0 puesta, cada precio sube 20, o 25 con la 0x1125
(ev3F 0x63CA). La **tienda** (0x92) cura y vende drogas, balas y objetos. El BLASTER, el arma 0x00,
no se vende: es la de partida.
""",
    "en": """# The items

Gillian can carry 35 items, numbered 0x00-0x22, each with 8 bytes at 0xC3A0 + n x 8 (+0 whether he has it,
+1/+2 its count: bullets or units, +3/+4 the gun's uses and +6 its handling, which rises along combat curve 3):
**12 guns** (GUN, three slots at 0xC150), **10 options** (OPTION, three slots at 0xC155), **3 drugs** and **10
pieces of evidence**. Everything in the tables below is in **sector 0x7F of disk 1**: the names, the prices, what
can be carried, the RANK each gun asks for and the price of bullets; the game leaves it in the VRAM and copies it
to RAM every time it looks a value up (motor 0x358E). The icons are those on page 3 of the VRAM, at the place
that same sector gives.

The **armoury** (event 0x3F) sells guns 0x01-0x0B and the 10 options and only lets a gun be bought with the RANK
it asks for, and it has a surcharge: with variable 0x11A0 set, every price goes up by 20, or by 25 with 0x1125
(ev3F 0x63CA). The **shop** (0x92) heals and sells drugs, bullets and items. The BLASTER, gun 0x00, is not sold: it
is the starting one.
""",
}


def main():
    dirimg = os.path.join(RAIZ, "docs", "imagenes", "objetos")
    iconos(dirimg)
    ds = datos()
    for idioma, ruta, pre in (("en", "docs/THE-ITEMS.md", ""), ("es", "docs/es/LOS-OBJETOS.md", "../")):
        t = TXT[idioma]
        mil = (lambda v: f"{v:,}".replace(",", ".")) if idioma == "es" else (lambda v: f"{v:,}")
        img = lambda d: "![%s](%simagenes/objetos/objeto_%02X.png)" % (d["nombre"] or "", pre, d["n"])  # noqa: E731
        out = [INTRO[idioma], "## " + t["armas"], "| " + " | ".join(t["c_armas"]) + " |",
               "|" + "---|" * len(t["c_armas"])]
        for d in ds:
            if d["n"] in ARMAS:
                out.append("| %s | 0x%02X %s | %s | %d | %d | %d | %d | %d x %d |" % (
                    img(d), d["n"], d["nombre"], t["sin"] if d["n"] == 0 else mil(d["precio"]), d["rank"],
                    d["balas"], d["balas_precio"], d["maximo"], d["partes"][0], d["partes"][1]))
        for clave, rango in (("opciones", OPCIONES), ("drogas", DROGAS), ("pruebas", PRUEBAS)):
            out += ["", "## " + t[clave], "| " + " | ".join(t["c_otros"]) + " |", "|" + "---|" * len(t["c_otros"])]
            for d in ds:
                if d["n"] in rango:
                    nom = d["nombre"] or t["prueba"] % d["n"]
                    out.append("| %s | 0x%02X %s | %s | %d |" % (img(d), d["n"], nom,
                                                                 mil(d["precio"]) if d["precio"] else "-",
                                                                 d["maximo"]))
        with open(os.path.join(RAIZ, ruta), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(out) + "\n")
        print(ruta)
    return 0


if __name__ == "__main__":
    sys.exit(main())
