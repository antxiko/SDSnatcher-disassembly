#!/usr/bin/env python3
"""La pagina de LOS MAPAS (docs/THE-MAPS.md y docs/es/LOS-MAPAS.md) con los PNG de tools/mapas_web.py.

Uso: python tools/mapas_pagina.py     (despues de tools/mapas_web.py)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import mapas_web as W                   # noqa: E402

DIRIMG = os.path.join(W.RAIZ, "docs", "imagenes", "mapas")

# lo que se ve en cada mapa (mirado en las imagenes; no son nombres del juego)
QUE_SE_VE = {
    (1, 0x10, 0x30): ("una calle con el edificio de JUNKER y un pasillo",
                      "a street with the JUNKER building and a corridor"),
    (1, 0x13, 0x31): ("una nave con maquinaria", "a hall with machinery"),
    (1, 0x15, 0x32): ("un laberinto de pasillos", "a maze of corridors"),
    (1, 0x17, 0x34): ("dos salas", "two rooms"),
    (1, 0x19, 0x33): ("cinco salas peque&ntilde;as", "five small rooms"),
    (1, 0x2E, 0x3B): ("una sala y una fachada con fuente", "a room and a front with a fountain"),
    (1, 0x44, 0x46): ("una cueva", "a cave"),
    (1, 0x8C, 0x8E): ("un almac&eacute;n y sus pasillos", "a warehouse and its corridors"),
    (2, 0x1B, 0x35): ("la ciudad: aparcamientos, un cine, tiendas y un bar",
                      "the city: car parks, a cinema, shops and a bar"),
    (2, 0x25, 0x36): ("un local con escenario", "a club with a stage"),
    (2, 0x27, 0x38): ("un laberinto de pasillos", "a maze of corridors"),
    (2, 0x29, 0x3A): ("otro barrio de la ciudad y tres interiores", "another district of the city and three interiors"),
    (2, 0x2C, 0x37): ("oficinas", "offices"),
    (2, 0x3C, 0x39): ("un laboratorio con c&aacute;psulas y una calle", "a laboratory with capsules and a street"),
    (2, 0x40, 0x43): ("una cueva y un poblado", "a cave and a settlement"),
    (2, 0x47, 0x49): ("pasillos naranjas", "orange corridors"),
    (2, 0x47, 0xB9): ("el mismo mapa con otra sala: otras partes", "the same map with another room: other parts"),
    (3, 0x4A, 0x4D): ("un parque con un r&iacute;o", "a park with a river"),
    (3, 0x4A, 0x4E): ("el mismo mapa con otra hoja: un castillo", "the same map with another sheet: a castle"),
    (3, 0x52, 0x54): ("un pasillo y dos salas", "a corridor and two rooms"),
    (3, 0x5A, 0x5C): ("una f&aacute;brica", "a factory"),
    (3, 0x5A, 0x71): ("la f&aacute;brica con otra sala", "the factory with another room"),
    (3, 0x60, 0x62): ("tres suelos de cristal, cada uno con su paleta, y un almac&eacute;n",
                      "three glass floors, each with its palette, and a warehouse"),
    (3, 0x63, 0x66): ("una planta con agua y tuber&iacute;as", "a plant with water and pipes"),
}

INTRO = {
    "es": """# Los mapas

Cada zona de SD Snatcher es un **mapa de 128 x 128 bloques** (un fichero con el descompresor 1, que la partida
deja en 0x4000) y cada bloque es un recuadro de **8 x 8 puntos** de la **hoja de bloques**: la p&aacute;gina 2 de
la VRAM (SCREEN 5, 16 colores), adonde la carga un gr&aacute;fico de la zona. La partida pinta la pantalla
copiando los bloques con la orden HMMM del VDP (partida 0x82F5): el bloque A est&aacute; en la hoja en
x = (A y 0x1F) x 8, y = (A y 0xE0) / 4 (motor 0x332C).

La sala (el fichero que va a 0xAE00) parte el mapa en **partes**: 5 bytes cada una, con el modo y sus
l&iacute;mites (partida 0x99B4). El modo elige la paleta -11 colores fijos de la partida (0x9A85), 4 de la sala y
el 15- y puede pedir **su propio grupo de ficheros** al entrar (partida 0xA418): as&iacute; los interiores traen
otra hoja de bloques. Lo que no cae en ninguna parte no se ve nunca, y aqu&iacute; queda en negro. Los actores
(personas, coches, puertas que se abren) no est&aacute;n en el mapa: los pone la partida encima.

Estos mapas se pintan **desde los discos** con esas reglas (tools/mapas_web.py), y est&aacute;n **cotejados con
el juego en marcha** (tests/test_mapas.py): en una partida en la zona del disco 1 con el mapa 0x19, la hoja de la
VRAM es igual byte a byte a la del disco, la paleta del VDP es la calculada y, de los 540 bloques de la pantalla,
536 son iguales punto a punto; los otros 4 son los que tapa Gillian. Hay {zonas} combinaciones de mapa, hoja y
sala en {mapas} mapas: un mismo mapa puede ir con otra hoja u otra sala.
""",
    "en": """# The maps

Every zone of SD Snatcher is a **map of 128 x 128 blocks** (a file with decompressor 1, which the game leaves at
0x4000) and every block is an **8 x 8 dot** square of the **block sheet**: page 2 of the VRAM (SCREEN 5, 16
colours), where a graphic of the zone loads it. The game draws the screen by copying blocks with the VDP's HMMM
command (partida 0x82F5): block A is on the sheet at x = (A and 0x1F) x 8, y = (A and 0xE0) / 4 (motor 0x332C).

The room (the file that goes to 0xAE00) splits the map into **parts**: 5 bytes each, with the mode and its
limits (partida 0x99B4). The mode chooses the palette -11 fixed colours from the game (0x9A85), 4 from the room
and number 15- and can ask for **its own group of files** on entering (partida 0xA418): that is how interiors
bring another block sheet. What falls in no part is never seen, and it is left black here. The actors (people,
cars, doors that open) are not in the map: the game puts them on top.

These maps are painted **from the disks** with those rules (tools/mapas_web.py), and they are **checked against
the running game** (tests/test_mapas.py): in a game in the zone of disk 1 with map 0x19, the sheet in the VRAM
is the same byte for byte as the one on the disk, the VDP palette is the computed one and, of the 540 blocks on
the screen, 536 are the same dot for dot; the other 4 are the ones Gillian covers. There are {zonas} combinations
of map, sheet and room in {mapas} maps: the same map can go with another sheet or another room.
""",
}

FICHA = {
    "es": "Disco %d, mapa 0x%02X con la hoja 0x%02X y la sala 0x%02X: %s. %d x %d bloques, %d partes%s.",
    "en": "Disk %d, map 0x%02X with sheet 0x%02X and room 0x%02X: %s. %d x %d blocks, %d parts%s.",
}
CON_GRUPOS = {"es": ", %d de ellas con su propio grupo", "en": ", %d of them with their own group"}
SUELTO = {"es": " El mapa no va en ning&uacute;n grupo: su hoja y su sala son los ficheros de al lado (0x8D y "
                "0x8E), una suposici&oacute;n sin cotejar.",
          "en": " The map is in no group: its sheet and room are the next files (0x8D and 0x8E), an unchecked "
                "assumption."}


def main():
    from PIL import Image
    zs = W.zonas()
    for idioma, ruta, pre in (("en", "docs/THE-MAPS.md", ""), ("es", "docs/es/LOS-MAPAS.md", "../")):
        out = [INTRO[idioma].format(zonas=len(zs), mapas=len({(n, k) for n, k, h, s in zs}))]
        for d in (1, 2, 3):
            out.append("## " + ("Disco %d" if idioma == "es" else "Disk %d") % d)
            for n, k, h, s in zs:
                if n != d:
                    continue
                ps = W.partes(W.fichero(n, s))
                con = sum(1 for p in ps if p[5])
                nombre = "zona_d%d_%02X_%02X.png" % (n, k, s)
                ancho, alto = Image.open(os.path.join(DIRIMG, nombre)).size
                que = QUE_SE_VE[(n, k, s)][0 if idioma == "es" else 1]
                txt = FICHA[idioma] % (n, k, h, s, que, ancho // 8, alto // 8, len(ps),
                                       CON_GRUPOS[idioma] % con if con else "")
                if (n, k) in W.SUELTOS:
                    txt += SUELTO[idioma]
                out.append(txt + "\n\n![%s](%simagenes/mapas/%s)" % (que, pre, nombre))
        with open(os.path.join(W.RAIZ, ruta), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n\n".join(out) + "\n")
        print(ruta)
    return 0


if __name__ == "__main__":
    sys.exit(main())
