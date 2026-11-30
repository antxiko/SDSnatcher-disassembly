#!/usr/bin/env python3
"""El dueno de cada sector de los tres discos.

Fuentes, por orden (la primera que reclama un sector se lo queda):
  1. lo fijo: sector 0 (arranque), 1-4 (directorio de ficheros), 5 (grupos), 6 (parejas por sala) y el sector
     protegido 0x0E del disco 1;
  2. los modulos de codigo (tools/modulos.py) y sus copias identicas (COPIAS);
  3. las lecturas con sector y cuenta fijos en el codigo (tools/lecturas_fijas.py);
  4. los ficheros del directorio en el disco que dice su grupo (sector 5) y las parejas por sala (sector 6);
  5. los ficheros sin grupo, en los discos donde su sitio tiene contenido y nadie lo reclamo ("sin grupo":
     falta el codigo que los pide).
Lo que tiene contenido y no reclama nadie sale como "?".

  python tools/mapa.py            resumen por disco y lo que queda sin dueno
  python tools/mapa.py 2          sectores del disco 2, tramo a tramo
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import directorio as D                                     # noqa: E402
from lecturas_fijas import fijas                           # noqa: E402
from modulos import COPIAS, MODULOS, situacion            # noqa: E402

SECTORES = 1440


def vacio(d, i):
    return len(set(D.sector(d, i))) == 1


def mapa():
    ds = {n: D.disco(n) for n in (1, 2, 3)}
    duen = {n: [None] * SECTORES for n in ds}

    def pon(n, desde, cuantos, quien):
        for i in range(desde, min(desde + cuantos, SECTORES)):
            if duen[n][i] is None:
                duen[n][i] = quien

    for n in ds:
        pon(n, 0, 1, "arranque" if n == 1 else "sector 0 (aviso: no arranca)")
        pon(n, 1, 4, "directorio: ficheros")
        pon(n, 5, 1, "directorio: grupos")
        pon(n, 6, 1, "directorio: parejas por sala")
    pon(1, 0x0E, 1, "sector protegido")
    for m in MODULOS:
        d, o, k = situacion(m)
        if o % 512 == 0:
            pon(d, o // 512, (k + 511) // 512, "modulo " + m)
        for d2, s2 in COPIAS.get(m, ()):
            pon(d2, s2, (k + 511) // 512, "modulo " + m + " (copia)")
    lect = collections.defaultdict(list)
    for m, a, s, k in fijas():
        lect[(MODULOS[m][0] if m != "motor" else None, s, k)].append("%s@%04X" % (m, a))
    for (d, s, k), quien in lect.items():
        for n in ([d] if d else ds):
            if any(not vacio(ds[n], i) for i in range(s, s + k)):
                pon(n, s, k, "lectura fija " + " ".join(quien))
    f = D.ficheros(ds[1])
    en = collections.defaultdict(set)
    for dsk, fs in D.grupos(ds[1]):
        for x in fs:
            en[x].add(dsk)
    for k, (fl, sec, c, dest, dz, z) in f.items():
        for n in sorted(en.get(k, ())):
            for n2 in ([n] if n else [x for x in ds if x != 4 and not vacio(ds[x], sec)]):   # disco 0: cualquiera
                pon(n2, sec, c, "fichero %02X" % k)
    for i, (dsk, sa, na, sb, nb, z) in enumerate(D.parejas(ds[1])):
        for n in ([dsk] if dsk in ds else list(ds)):       # disco 0: el que este metido
            pon(n, sa, na, "sala %02X: parte A" % i)
            pon(n, sb, nb, "sala %02X: parte B" % i)
    for k, (fl, sec, c, dest, dz, z) in f.items():
        if k in en:
            continue
        for n in ds:
            libres = [i for i in range(sec, sec + c) if duen[n][i] is None and not vacio(ds[n], i)]
            if libres:
                pon(n, sec, c, "fichero %02X sin grupo" % k)
    for n in ds:
        for i in range(SECTORES):
            if duen[n][i] is None:
                duen[n][i] = "vacio" if vacio(ds[n], i) else "?"
    return ds, duen


def tramos(lista):
    out, i = [], 0
    while i < len(lista):
        j = i
        while j + 1 < len(lista) and lista[j + 1] == lista[i]:
            j += 1
        out.append((i, j - i + 1, lista[i]))
        i = j + 1
    return out


if __name__ == "__main__":
    ds, duen = mapa()
    if len(sys.argv) > 1:
        n = int(sys.argv[1])
        for i, k, q in tramos(duen[n]):
            print("  %03X x%-4d %s" % (i, k, q))
    else:
        for n in ds:
            c = collections.Counter(q.split(" ")[0] if not q.startswith("fichero") else
                                    ("fichero sin grupo" if "sin grupo" in q else "fichero") for q in duen[n])
            print("disco %d:" % n, dict(c))
            print("  sin dueno:", " ".join("%03X+%d" % (i, k) for i, k, q in tramos(duen[n]) if q == "?"))
