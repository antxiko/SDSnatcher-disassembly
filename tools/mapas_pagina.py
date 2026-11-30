#!/usr/bin/env python3
"""La pagina de LOS MAPAS (docs/THE-MAPS.md y docs/es/LOS-MAPAS.md): una seccion por AREA del juego (la lista de
ficheros de partida 0xA3E2), con el mapa entero pintado desde los discos (tools/mapas_web.py) y, debajo, la pantalla
que pinta el propio juego al entrar en cada parte (tools/fotos_zonas.py, en sds_run). Cotejo de las dos cosas:
work/paso8/coteja_zonas.py (hoja de bloques de la VRAM y paleta del VDP de cada parte = las del mapa).

Uso: python tools/mapas_pagina.py [FOTOS]   (FOTOS = el directorio de tools/fotos_zonas.py, con fotos.json)
"""
import json
import os
import shutil
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import donde_combate as DC              # noqa: E402
import mapas_web as W                   # noqa: E402

DIRIMG = os.path.join(W.RAIZ, "docs", "imagenes", "mapas")

INTRO = {
    "es": """# Los mapas

Cada &aacute;rea de SD Snatcher es un **mapa de 128 x 128 bloques** (un fichero con el descompresor 1, que la
partida deja en 0x4000) y cada bloque es un recuadro de **8 x 8 puntos** de la **hoja de bloques**: la p&aacute;gina
2 de la VRAM (SCREEN 5, 16 colores). La partida pinta la pantalla copiando los bloques con la orden HMMM del VDP
(partida 0x82F5): el bloque A est&aacute; en la hoja en x = (A y 0x1F) x 8, y = (A y 0xE0) / 4 (motor 0x332C).

Al entrar en un &aacute;rea (la variable 0xC1A2) la partida carga su lista de ficheros (0xA3D6, tabla 0xA3E2): el
mapa, la hoja, la sala (el fichero que va a 0xAE00) y lo dem&aacute;s. La sala parte el mapa en **partes**: 5 bytes
cada una, con el modo y sus l&iacute;mites (partida 0x99B4). El modo elige la paleta -11 colores fijos de la partida
(0x9A85), 4 de la sala y el 15- y puede pedir **su propia lista de ficheros** al entrar (partida 0xA418): as&iacute;
los interiores traen otra hoja. Lo que no cae en ninguna parte no se ve nunca, y aqu&iacute; queda en negro. Los
actores (personas, coches, puertas que se abren) no est&aacute;n en el mapa: los pone la partida encima.

**Cotejado con el juego.** Debajo de cada mapa est&aacute; la pantalla que pinta el juego en cada parte: el juego
corriendo en `tools/sds_run.py`, llevado a esa &aacute;rea como lo hace una salida de sala (partida 0x9778: 0xC1BB = 1,
0xC1BD = la entrada de llegada, 0xC1BE = el &aacute;rea), por una entrada de cada parte (`tools/fotos_zonas.py`). En
las {fotos} partes fotografiadas, la hoja de bloques de la VRAM es igual byte a byte a la que se usa aqu&iacute; para
pintar esa parte y la paleta del VDP es la misma. La sala *n* de [los textos](LOS-TEXTOS.html) es la del &aacute;rea
*n* (0xC0C2 = 0xC1A2 en todas las fotos). Las &aacute;reas 0x10 y 0x16 no tienen lista (su puntero es 0).
""",
    "en": """# The maps

Every area of SD Snatcher is a **map of 128 x 128 blocks** (a file with decompressor 1, which the game leaves at
0x4000) and every block is an **8 x 8 dot** square of the **block sheet**: page 2 of the VRAM (SCREEN 5, 16
colours). The game draws the screen by copying blocks with the VDP's HMMM command (partida 0x82F5): block A is on
the sheet at x = (A and 0x1F) x 8, y = (A and 0xE0) / 4 (motor 0x332C).

On entering an area (variable 0xC1A2) the game loads its file list (0xA3D6, table 0xA3E2): the map, the sheet, the
room (the file that goes to 0xAE00) and the rest. The room splits the map into **parts**: 5 bytes each, with the
mode and its limits (partida 0x99B4). The mode chooses the palette -11 fixed colours from the game (0x9A85), 4 from
the room and number 15- and can ask for **its own file list** on entering (partida 0xA418): that is how interiors
bring another sheet. What falls in no part is never seen, and it is left black here. The actors (people, cars,
doors that open) are not in the map: the game puts them on top.

**Checked against the game.** Under every map is the screen the game draws in each part: the game running in
`tools/sds_run.py`, taken to that area as a room exit does it (partida 0x9778: 0xC1BB = 1, 0xC1BD = the arrival
entrance, 0xC1BE = the area), through one entrance of every part (`tools/fotos_zonas.py`). In the {fotos} parts
photographed, the block sheet in the VRAM is the same byte for byte as the one used here to paint that part, and
the VDP palette is the same. Room *n* of [the texts](THE-TEXTS.html) is the one of area *n* (0xC0C2 = 0xC1A2 in
every photo). Areas 0x10 and 0x16 have no list (their pointer is 0).
""",
}

FICHA = {
    "es": "Disco %d. Mapa 0x%02X, hoja 0x%02X, sala 0x%02X: %d x %d bloques, %s%s. Textos: [sala 0x%02X](LOS-TEXTOS-%d.html#sala-%02x).",
    "en": "Disk %d. Map 0x%02X, sheet 0x%02X, room 0x%02X: %d x %d blocks, %s%s. Texts: [room 0x%02X](THE-TEXTS-%d.html#room-%02x).",
}
CON_GRUPOS = {"es": ", %d con su propia lista", "en": ", %d with their own list"}
FOTOS = {"es": "Lo que pinta el juego al entrar en cada parte:", "en": "What the game draws on entering each part:"}
PARTES = {"es": lambda n: "1 parte" if n == 1 else "%d partes" % n,
          "en": lambda n: "1 part" if n == 1 else "%d parts" % n}
PIE = {"es": "parte %d", "en": "part %d"}


def zona_de_area(a):
    dk, fl = DC.areas()[a]
    f = DC.D.ficheros(DC.D.disco(dk))
    sala = [k for k in fl if f[k][3] == 0xAE00 and W.es_sala(W.fichero(dk, k))]
    zs = [z for z in W.zonas() if z[0] == dk and sala and z[3] == sala[0]]
    return zs[0] if zs else None


def textos_disco(a):
    import guiones as G
    return G.pareja(a)[0] or 1


def main(dirfotos=None):
    """Con dirfotos (el de tools/fotos_zonas.py) copia sus fotos a docs/; sin el, usa tests/fotos_zonas.json y las
    fotos que ya estan en docs/imagenes/mapas/juego."""
    from PIL import Image
    ruta_json = os.path.join(dirfotos, "fotos.json") if dirfotos else os.path.join(W.RAIZ, "tests", "fotos_zonas.json")
    fotos = json.load(open(ruta_json))
    os.makedirs(os.path.join(DIRIMG, "juego"), exist_ok=True)
    buenas = {}
    for nombre, v in sorted(fotos.items()):
        if v["C1A0"] != 2 or v["C1A2"] != v["area"]:
            continue
        buenas.setdefault(v["area"], {}).setdefault(v["C1A3"], nombre)
    for a, ps in buenas.items():
        for j, nombre in ps.items():
            if not dirfotos:
                continue
            im = Image.open(os.path.join(dirfotos, nombre + ".png")).convert("RGB")
            im.save(os.path.join(DIRIMG, "juego", nombre + ".png"), optimize=True)
    for idioma, ruta, pre in (("en", "docs/THE-MAPS.md", ""), ("es", "docs/es/LOS-MAPAS.md", "../")):
        out = [INTRO[idioma].format(fotos=sum(len(p) for p in buenas.values()))]
        for a in sorted(DC.areas()):
            z = zona_de_area(a)
            if not z:
                continue
            n, k, h, s = z
            ps = W.partes(W.fichero(n, s))
            con = sum(1 for p in ps if p[5])
            nombre = "zona_d%d_%02X_%02X.png" % (n, k, s)
            ancho, alto = Image.open(os.path.join(DIRIMG, nombre)).size
            import guiones as G
            ta = G.repetidas().get(a, a)            # 0x12 = 0x10: la misma pareja del sector 6
            td = textos_disco(ta)
            out.append("## " + ("&Aacute;rea 0x%02X" if idioma == "es" else "Area 0x%02X") % a)
            out.append(FICHA[idioma] % (n, k, h, s, ancho // 8, alto // 8, PARTES[idioma](len(ps)),
                                        CON_GRUPOS[idioma] % con if con else "", ta, td, ta))
            out.append("![%s](%simagenes/mapas/%s)" % (nombre, pre, nombre))
            if a in buenas:
                celdas = ['<figure style="display:inline-block;margin:0 8px 8px 0"><img src="%simagenes/mapas/juego/%s.png" '
                          'alt="%s" width="256"><figcaption>%s</figcaption></figure>' % (pre, f, PIE[idioma] % j, PIE[idioma] % j)
                          for j, f in sorted(buenas[a].items())]
                out.append(FOTOS[idioma] + "\n\n<div>" + "".join(celdas) + "</div>")
        with open(os.path.join(W.RAIZ, ruta), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n\n".join(out) + "\n")
        print(ruta, len(out))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else None))
