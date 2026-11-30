#!/usr/bin/env python3
"""El directorio de cada disco: sectores 1-4 (ficheros), 5 (grupos de carga) y 6 (parejas por sala).

Medido en el motor (disco 1, sectores 0x1E1-0x1FF, en 0x0200):
- 0x072B: el fichero N esta en el sector 1 + (N >> 6), entrada (N & 0x3F) * 8 (0x06A8-0x06BE).
- Entrada de 8 bytes (0x06CD-0x0756): +0 banderas, +1/+2 sector, +3 cuantos, +4/+5 destino, +6 como se
  descomprime (0 = nada; 0x0756: dec a / ret m), +7 cero.
  Banderas: bit 2 puesto = al cartucho por la direccion virtual (0x06F6 call nz,0x0830); sin el, lectura directa
  con el DTA en el destino (0x06F2 call z,0x0741 -> 0x081B); bits 3 y 5 suman 4 y 2 al banco (0x0714, como
  0x091A-0x0928 del nucleo); bit 6 con 0xDD08 fuerza 3 sectores; bit 7 con 0xDD08 no se lee.
- Sector 5: grupos de carga, cada uno "disco, fichero, fichero, ..., 0xFF" (0x0689).
- Sector 6: 8 bytes por entrada "disco, sector A (2), cuantos A, sector B (2), cuantos B, 0".

  python tools/directorio.py            # tabla de los tres discos y cobertura de sectores
"""
import os
import sys

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
SECTOR = 512


def disco(n):
    return open(os.path.join(RAIZ, "work", "sds%d.dsk" % n), "rb").read()


def sector(d, i):
    return d[i * SECTOR:(i + 1) * SECTOR]


def ficheros(d):
    """{numero: (banderas, sector, cuantos, destino, descompresor, resto)} sin las entradas vacias."""
    r = {}
    for n in range(256):
        e = sector(d, 1 + (n >> 6))[(n & 0x3F) * 8:(n & 0x3F) * 8 + 8]
        fl, sec, k, dest, dz, z = e[0], e[1] | e[2] << 8, e[3], e[4] | e[5] << 8, e[6], e[7]
        if k == 0 and sec == 0:
            continue
        r[n] = (fl, sec, k, dest, dz, z)
    return r


def grupos(d):
    s = sector(d, 5)
    out, i = [], 0
    # disco 0 = cualquiera (motor 0x064E): no es el final; el final es el relleno de ceros (0x00 0x00)
    while i < SECTOR - 1 and not (s[i] == 0 and s[i + 1] == 0):
        j = s.index(0xFF, i)
        out.append((s[i], list(s[i + 1:j])))
        i = j + 1
    return out


def parejas(d):
    s = sector(d, 6)
    out = []
    for i in range(0, SECTOR, 8):
        e = s[i:i + 8]
        if not any(e):
            continue
        out.append((e[0], e[1] | e[2] << 8, e[3], e[4] | e[5] << 8, e[6], e[7]))
    return out


if __name__ == "__main__":
    for n in (1, 2, 3):
        d = disco(n)
        f = ficheros(d)
        usado = set()
        print("== disco %d: %d ficheros, %d grupos, %d parejas" % (n, len(f), len(grupos(d)), len(parejas(d))))
        for k, (fl, sec, c, dest, dz, z) in sorted(f.items()):
            print("  %02X fl=%02X sec=%03X x%-3d -> %04X dz=%d %s" % (k, fl, sec, c, dest, dz, "" if not z else "z=%02X" % z))
            if fl & 0x40 == 0 or True:
                usado.update(range(sec, sec + c))
        for p in parejas(d):
            usado.update(range(p[1], p[1] + p[2]))
            usado.update(range(p[3], p[3] + p[4]))
        llenos = [i for i in range(1440) if len(set(sector(d, i))) > 1]
        fuera = [i for i in llenos if i not in usado]
        print("  sectores con contenido %d, en el directorio %d, fuera %d" % (len(llenos), len([i for i in llenos if i in usado]), len(fuera)))
        runs, i = [], 0
        while i < len(fuera):
            j = i
            while j + 1 < len(fuera) and fuera[j + 1] == fuera[j] + 1:
                j += 1
            runs.append("%X+%d" % (fuera[i], j - i + 1))
            i = j + 1
        print("  fuera:", " ".join(runs))
