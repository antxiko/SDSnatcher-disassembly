#!/usr/bin/env python3
"""Los modulos de CODIGO de los discos: de donde salen, cuanto se lee y donde se ejecutan.

Cada uno medido ejecutando el juego (tools/sds_run.py: la lectura que lo trae y el codigo que
corre desde esos bytes, s.sigue_origen()). Lo que no esta aqui es dato (tools/directorio.py).

GRUPO: que esta en memoria a la vez. None = siempre (el controlador de sonido del banco 8 del
cartucho, que cargan tanto el titulo como el motor). "titulo" = nucleo 0x0200 + programa 0x2000;
"juego" = motor 0x0200 + fichero 0 en 0x8000. El arranque y la proteccion van solos.

Uso: modulos.py lista
     modulos.py org <nombre>
     modulos.py corta          escribe work/<nombre>.bin
"""
import os
import sys

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
SECTOR = 512

# nombre: (disco, primer sector, sectores, org, grupo, quien lo carga y que es)
MODULOS = {
    "arranque": (1, 0x000, 1, 0xC000, "arranque",
                 "sector 0 del disco 1: el MSX lo lee en 0xC000 y llama 0xC01E (MSX-DOS)"),
    "proteccion": (1, 0x59A, 2, 0xC200, "arranque",
                   "arranque 0xC02B: 2 sectores en 0xC200; lee el sector protegido 0x0E"),
    "nucleo": (1, 0x570, 15, 0x0200, "titulo",
               "arranque 0xC0B5: nucleo del titulo (0x0200-0x1FFF): disco, VDP, texto, interrupcion"),
    "titulo": (1, 0x490, 36, 0x2000, "titulo",
               "arranque 0xC061: presentacion, menu, nombre, prologo; salta a 0x2000"),
    "sonido": (1, 0x080, 14, 0x4400, None,
               "titulo 0x2265 / motor 0x0387: 14 sectores al banco 8 del cartucho +0x400 (corre en 0x4400)"),
    "motor": (1, 0x1E1, 31, 0x0200, "juego",
              "titulo, desde su copia en 0xDB00 (call 0xF37D en 0xDB10): el motor de la partida en 0x0200-0x41FF"),
    "partida": (1, 0x058, 23, 0x8000, "juego",
                "fichero 0x00 (x23 en 0x8000) por el lector de ficheros del motor (0x06A8 -> 0x081B)"),
}


def disco(n):
    return open(os.path.join(RAIZ, "work", "sds%d.dsk" % n), "rb").read()


def bytes_de(nombre, ds=None):
    dsk, sec, n, org, g, _ = MODULOS[nombre]
    d = (ds or {}).get(dsk) or disco(dsk)
    return d[sec * SECTOR:(sec + n) * SECTOR]


def main():
    if sys.argv[1] == "lista":
        for n, (dsk, sec, k, org, g, q) in MODULOS.items():
            print("%-10s d%d %03X x%-3d %04X %-9s %s" % (n, dsk, sec, k, org, g, q))
    elif sys.argv[1] == "org":
        print("0x%04X" % MODULOS[sys.argv[2]][3])
    elif sys.argv[1] == "corta":
        os.makedirs(os.path.join(RAIZ, "work"), exist_ok=True)
        ds = {n: disco(n) for n in (1, 2, 3)}
        for n in MODULOS:
            open(os.path.join(RAIZ, "work", n + ".bin"), "wb").write(bytes_de(n, ds))


if __name__ == "__main__":
    main()
