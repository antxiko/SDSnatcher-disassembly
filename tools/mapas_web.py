#!/usr/bin/env python3
"""LOS MAPAS de las zonas, pintados desde los discos como los pinta la partida.

Lo que hace el motor (partida, modulo comentado):
- El mapa de la zona (fichero con descompresor 1) son 128 x 128 bloques en 0x4000 (partida 0x8272
  punto_del_mapa: 0x4000 + fila * 128 + columna).
- Cada bloque es un recuadro de 8 x 8 puntos de la HOJA DE BLOQUES, la pagina 2 de la VRAM (SCREEN 5, 4 bits por
  punto), que la partida copia con HMMM (0x82F5 pinta_bloque): el bloque A esta en x = (A y 0x1F) * 8,
  y = (A y 0xE0) / 4 (motor 0x332C bloque_a_punto). La hoja es el grafico (descompresor 2) del grupo del mapa que
  va a la pagina 2, fila 0.
- Una parte puede pedir SU grupo de ficheros al entrar (bits 0-4 del primer byte del modo -> 0xC327; partida
  0xA418 carga_parte con la tabla 0xA42A): los interiores traen su propia hoja. Las partes sin grupo se pintan con
  la hoja de la zona.
- La sala (fichero en 0xAE00 del mismo grupo) parte el mapa en PARTES (cabecera +0x00, 5 bytes: modo, fila desde,
  fila hasta, columna desde, columna hasta; 0xFF = -1 y los limites no entran; partida 0x99B4 parte_prepara). El
  modo es una entrada de 5 bytes de la tabla +0x18 y su ultimo byte, bits 6-7, elige la paleta (0x99E0
  parte_modo): 11 colores fijos (partida 0x9A85), 4 de la lista de la sala ((0xAE16) + paleta * 8) y el 15 fijo
  (0x9A55 parte_paleta).

Se pinta cada parte con su paleta; lo que no cae en ninguna parte no se ve en el juego y queda negro.
Uso: python tools/mapas_web.py [DIR]    (por defecto docs/imagenes/mapas)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import directorio as D                  # noqa: E402
import formatos as F                    # noqa: E402

import modulos as Mo                    # noqa: E402

_P = Mo.bytes_de("partida")
_ORG = Mo.MODULOS["partida"][3] if isinstance(Mo.MODULOS, dict) else dict(Mo.MODULOS)["partida"][3]
PALETA_FIJA = _P[0x9A85 - _ORG:0x9A85 - _ORG + 22]       # partida 0x9A85 paleta_fija: los colores 0-10
COLOR_15 = _P[0x9A9B - _ORG:0x9A9B - _ORG + 2]           # partida 0x9A9B: el 15
# mapas que no estan en ningun grupo: su hoja y su sala, los ficheros de al lado (SUPOSICION, ver cotejo)
SUELTOS = {(1, 0x8C): (0x8D, 0x8E)}


def fichero(n, k):
    f = D.ficheros(D.disco(n))[k]
    return b"".join(D.sector(D.disco(n), f[1] + i) for i in range(f[2]))


def es_sala(b):
    return len(b) > 4 and F.w16(b, 2) == 0xB400


def es_hoja(b):
    if b[0] != 0x80:
        return False
    h = F.cabecera(b)
    return h["pagina"] == 2 and h["y"] == 0


def zonas():
    """[(disco, mapa, hoja, sala)] por grupo: el mismo mapa puede ir en dos grupos con otra hoja y otra sala (d3:4A
    con 4B y 4D, o con 4C y 4E). Si el grupo no trae hoja, la del fichero siguiente (d2:1B: su 1C va solo en otro
    grupo); si no trae sala, la de otro grupo del mismo mapa; los que no estan en ningun grupo, SUELTOS."""
    grupos = D.grupos(D.disco(1))
    out = []
    for n, k, filas, fin, cola in F.mapas():
        ternas = []
        f = D.ficheros(D.disco(n))
        for dk, fl in grupos:
            if dk != n or k not in fl:
                continue
            hojas = [x for x in fl if x != k and x in f and f[x][4] == 2 and es_hoja(fichero(n, x))]
            salas = [x for x in fl if x in f and f[x][3] == 0xAE00 and es_sala(fichero(n, x))]
            if not hojas and es_hoja(fichero(n, k + 1)):
                hojas = [k + 1]
            if len(hojas) != 1 or len(salas) > 1:
                raise ValueError("d%d:%02X: hojas %s salas %s" % (n, k, hojas, salas))
            ternas.append([hojas[0], salas[0] if salas else None])
        if not ternas and (n, k) in SUELTOS:
            ternas = [list(SUELTOS[(n, k)])]
        conocidas = [s for h, s in ternas if s is not None]
        for h, s in ternas:
            if s is None and conocidas:
                s = conocidas[0]
            if (n, k, h, s) not in out:
                out.append((n, k, h, s))
    return out


def partes(b):
    """[(paleta (16 colores RGB), fila0, fila1, col0, col1, grupo de la parte o 0)] de la sala b (limites incluidos)."""
    p = F.w16(b, 0) - 0xAE00
    modos = [b[i:i + 5] for i in range(0x18, p, 5)]
    fin = min(x - 0xAE00 for x in (F.w16(b, o) for o in range(2, 0x18, 2)) if x > 0xAE00 + p)
    lista = F.w16(b, 0x16) - 0xAE00
    out = []
    for i in range(p, fin - 4, 5):
        modo, f0, f1, c0, c1 = b[i:i + 5]
        pal = modos[modo][4] >> 6 & 3
        grupo = modos[modo][0] & 0x1F                      # partida 0x99F3: a 0xC327, carga_parte 0xA418
        colores = PALETA_FIJA + b[lista + 8 * pal:lista + 8 * pal + 8] + COLOR_15
        s = lambda v: -1 if v == 0xFF else v                 # noqa: E731
        out.append((F.paleta(colores), s(f0) + 1, s(f1) - 1, s(c0) + 1, s(c1) - 1, grupo))
    return out


def hoja_de_parte(g):
    """(disco, fichero) de la hoja de bloques del grupo que carga la parte g (1-30): la lista g - 1 de la tabla
    partida 0xA42A apunta a la copia del sector 5 en 0xD900 ("disco, ficheros..., 0xFF"). None si no trae hoja."""
    s5 = D.sector(D.disco(1), 5)
    o = 0xA42A - _ORG + 2 * (g - 1)
    q = (_P[o] | _P[o + 1] << 8) - 0xD900
    dk, fl = s5[q], s5[q + 1:s5.index(0xFF, q + 1)]
    f = D.ficheros(D.disco(dk))
    hs = [x for x in fl if x in f and f[x][4] == 2 and es_hoja(fichero(dk, x))]
    return (dk, hs[0]) if hs else None


def hoja_puntos(b):
    """{(x, y): color} de la hoja de bloques (pagina 2, filas 0-63)."""
    h, fin, vram, pal = F.grafico(b)
    base = 2 * 0x8000
    out = {}
    for y in range(64):
        for xb in range(128):
            v = vram.get(base + y * 128 + xb, 0)
            out[(2 * xb, y)] = v >> 4
            out[(2 * xb + 1, y)] = v & 15
    return out


def pinta(n, k, hoja, sala):
    from PIL import Image
    filas = F.mapa_zona(fichero(n, k))[0]
    pts = hoja_puntos(fichero(n, hoja))
    ps = partes(fichero(n, sala))
    hojas = {}
    for p in ps:
        h = hoja_de_parte(p[5]) if p[5] else None
        hojas[p[5]] = hoja_puntos(fichero(*h)) if h else pts
    f0 = max(0, min(p[1] for p in ps))
    f1 = min(127, max(p[2] for p in ps))
    c0 = max(0, min(p[3] for p in ps))
    c1 = min(127, max(p[4] for p in ps))
    im = Image.new("RGB", ((c1 - c0 + 1) * 8, (f1 - f0 + 1) * 8))
    px = im.load()
    for pal, a0, a1, b0, b1, g in ps:
        hp = hojas[g]
        for fila in range(max(a0, f0), min(a1, f1) + 1):
            for col in range(max(b0, c0), min(b1, c1) + 1):
                bl = filas[fila][col]
                bx, by = (bl & 0x1F) * 8, (bl & 0xE0) // 4
                for y in range(8):
                    for x in range(8):
                        px[(col - c0) * 8 + x, (fila - f0) * 8 + y] = pal[hp[(bx + x, by + y)]]
    return im, (f0, f1, c0, c1)


def main(dirsal):
    os.makedirs(dirsal, exist_ok=True)
    for n, k, hoja, sala in zonas():
        if sala is None:
            print("d%d:%02X: sin sala" % (n, k))
            continue
        im, caja = pinta(n, k, hoja, sala)
        ruta = os.path.join(dirsal, "zona_d%d_%02X_%02X.png" % (n, k, sala))
        im.save(ruta, optimize=True)
        print(ruta, im.size, "hoja %02X sala %02X" % (hoja, sala), "filas %d-%d columnas %d-%d" % caja)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(RAIZ, "docs", "imagenes", "mapas")))
