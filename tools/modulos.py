#!/usr/bin/env python3
"""Los modulos de CODIGO de los discos: de donde salen, cuanto se lee y donde se ejecutan.

Cada uno medido ejecutando el juego (tools/sds_run.py: la lectura que lo trae y el codigo que
corre desde esos bytes, s.sigue_origen()). Lo que no esta aqui es dato (tools/directorio.py).

GRUPO: que esta en memoria a la vez. None = siempre (el controlador de sonido del banco 8 del
cartucho, que cargan tanto el titulo como el motor). "titulo" = nucleo 0x0200 + programa 0x2000;
"juego" = motor 0x0200 + fichero 0 en 0x8000; "combate" = el motor con pagina1_d1 y el combate en 0x8000. El arranque y la proteccion van solos.

Uso: modulos.py lista
     modulos.py nombres        los nombres en una linea (para el Makefile)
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
    "carga_motor": (1, 0x491, 1, 0xDB00, "titulo",
                    "titulo 0x2377-0x2382: copia sus bytes 0x2385-0x23A3 a 0xDB00 y salta; lee el motor encima del nucleo",
                    0x185, 0x1F),
    "pagina1_d1": (1, 0x020, 32, 0x4000, "combate",
                   "fichero 0x01 del disco 1 (x32, al cartucho, bancos 14-15, y de ahi a la pagina 1): el codigo del combate; "
                   "el motor llama 0x4003/0x4000 en los estados 8 y 9 y 0x401E con la pausa puesta"),
    "combate": (1, 0x040, 23, 0x8000, "combate",
                "titulo 0x23E9: 0x40 x23 del disco 1 a 0x8000 y de ahi a la VRAM (0x8000-0x8FFF a 0x0F000, 0x9000-0xAFFF "
                "a 0x28000); el motor 0x1024 lo cambia por la RAM 0x8000-0xB7FF al entrar en combate (0x36F4) y al "
                "salir (0x3703): la parte del combate que va en la pagina 2"),
    "ev92": (2, 0x020, 8, 0x6000, "juego",
             "fichero 0x92 del disco 2 (banderas 0x0C, destino 0x6000: banco 13): codigo de un acontecimiento; el motor "
             "pone los bancos 12-13 en la pagina 1 y salta a 0x6000/0x6004 (0x02C6 y vecinas)"),
    "ev3F": (1, 0x1D0, 8, 0x6000, "juego", "fichero 0x3F del disco 1 (grupo del disco 1): codigo en el banco 13 (0x6000)"),
    "ev74": (2, 0x010, 8, 0x6000, "juego", "fichero 0x74 del disco 2 (grupo del disco 2): codigo en el banco 13 (0x6000)"),
    "ev75": (2, 0x028, 2, 0x6000, "juego", "fichero 0x75 del disco 2 (grupo del disco 2): codigo en el banco 13 (0x6000)"),
    "ev8A": (1, 0x07A, 4, 0x6000, "juego", "fichero 0x8A del disco 1 (grupo del disco 1): codigo en el banco 13 (0x6000)"),
    "ev91": (2, 0x018, 8, 0x6000, "juego", "fichero 0x91 del disco 2 (sin grupo): codigo en el banco 13 (0x6000)"),
    "partidas": (1, 0x00B, 3, 0xD000, "juego",
                 "sectores 0x0B-0x0D (iguales en los tres discos): el motor 0x3494 los lee en 0xD000; llama 0xD000/0xD003"),
    "carga_d3": (3, 0x010, 1, 0xD000, "juego",
                 "sector 0x10 del disco 3: el motor 0x3B7D pide el disco 3 y lo lee en 0xD000; carga uno de los dos finales"),
    "final_a": (3, 0x530, 40, 0x2000, "final_a",
                "disco 3, 0x530 x40 en 0x2000 (carga_d3 0xD01E, entrada 0xD000), con el nucleo en 0x0200: una escena con conversacion que al acabar vuelve a la partida (no es un final)"),
    "final_b": (3, 0x558, 24, 0x2000, "final_b",
                "disco 3, 0x558 x24 en 0x2000 (carga_d3 0xD032, entrada 0xD003), con el nucleo en 0x0200"),
    # las salas (tools/formatos.py salas(): destino 0xAE00 y cabecera de sala) y las tablas de enemigos (todas llevan
    # codigo: la palabra 5 de cada ficha y los sucesos, tools/formatos.py); cada una es su propio grupo: no hay dos a la vez
    "sala_d1_30": (1, 0x1D8, 4, 0xAE00, "sala_d1_30", "fichero 0x30 del disco 1: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d1_31": (1, 0x1DC, 4, 0xAE00, "sala_d1_31", "fichero 0x31 del disco 1: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d1_33": (1, 0x254, 5, 0xAE00, "sala_d1_33", "fichero 0x33 del disco 1: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d1_34": (1, 0x018, 4, 0xAE00, "sala_d1_34", "fichero 0x34 del disco 1: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d1_3B": (1, 0x014, 4, 0xAE00, "sala_d1_3B", "fichero 0x3B del disco 1: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d1_46": (1, 0x01C, 4, 0xAE00, "sala_d1_46", "fichero 0x46 del disco 1: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d1_8E": (1, 0x22C, 4, 0xAE00, "sala_d1_8E", "fichero 0x8E del disco 1: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_35": (2, 0x1D0, 4, 0xAE00, "sala_d2_35", "fichero 0x35 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_36": (2, 0x1D4, 4, 0xAE00, "sala_d2_36", "fichero 0x36 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_37": (2, 0x205, 5, 0xAE00, "sala_d2_37", "fichero 0x37 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_38": (2, 0x1EC, 4, 0xAE00, "sala_d2_38", "fichero 0x38 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_39": (2, 0x20A, 5, 0xAE00, "sala_d2_39", "fichero 0x39 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_3A": (2, 0x200, 5, 0xAE00, "sala_d2_3A", "fichero 0x3A del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_43": (2, 0x1DF, 5, 0xAE00, "sala_d2_43", "fichero 0x43 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_49": (2, 0x1E4, 5, 0xAE00, "sala_d2_49", "fichero 0x49 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d2_B9": (2, 0x1FC, 4, 0xAE00, "sala_d2_B9", "fichero 0xB9 del disco 2: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_4D": (3, 0x160, 4, 0xAE00, "sala_d3_4D", "fichero 0x4D del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_4E": (3, 0x16C, 4, 0xAE00, "sala_d3_4E", "fichero 0x4E del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_54": (3, 0x164, 4, 0xAE00, "sala_d3_54", "fichero 0x54 del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_5C": (3, 0x178, 5, 0xAE00, "sala_d3_5C", "fichero 0x5C del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_62": (3, 0x168, 4, 0xAE00, "sala_d3_62", "fichero 0x62 del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_66": (3, 0x3BB, 5, 0xAE00, "sala_d3_66", "fichero 0x66 del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_71": (3, 0x174, 4, 0xAE00, "sala_d3_71", "fichero 0x71 del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_79": (3, 0x170, 4, 0xAE00, "sala_d3_79", "fichero 0x79 del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_7B": (3, 0x31C, 4, 0xAE00, "sala_d3_7B", "fichero 0x7B del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "sala_d3_D8": (3, 0x41C, 4, 0xAE00, "sala_d3_D8", "fichero 0xD8 del disco 3: sala (destino 0xAE00, banderas 0x40)"),
    "enem_d1_1E": (1, 0x340, 4, 0xAE00, "enem_d1_1E", "fichero 0x1E del disco 1: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d1_51": (1, 0x2CC, 4, 0xAE00, "enem_d1_51", "fichero 0x51 del disco 1: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d1_58": (1, 0x2D4, 4, 0xAE00, "enem_d1_58", "fichero 0x58 del disco 1: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d1_5F": (1, 0x396, 4, 0xAE00, "enem_d1_5F", "fichero 0x5F del disco 1: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d1_67": (1, 0x392, 4, 0xAE00, "enem_d1_67", "fichero 0x67 del disco 1: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d1_90": (1, 0x2D0, 4, 0xAE00, "enem_d1_90", "fichero 0x90 del disco 1: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_68": (2, 0x3C0, 4, 0xAE00, "enem_d2_68", "fichero 0x68 del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_96": (2, 0x340, 4, 0xAE00, "enem_d2_96", "fichero 0x96 del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_99": (2, 0x33C, 4, 0xAE00, "enem_d2_99", "fichero 0x99 del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_9B": (2, 0x3C4, 4, 0xAE00, "enem_d2_9B", "fichero 0x9B del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_9C": (2, 0x2CA, 4, 0xAE00, "enem_d2_9C", "fichero 0x9C del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_9F": (2, 0x37C, 4, 0xAE00, "enem_d2_9F", "fichero 0x9F del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_A2": (2, 0x240, 4, 0xAE00, "enem_d2_A2", "fichero 0xA2 del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_A5": (2, 0x244, 4, 0xAE00, "enem_d2_A5", "fichero 0xA5 del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_A8": (2, 0x3A4, 4, 0xAE00, "enem_d2_A8", "fichero 0xA8 del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_AC": (2, 0x3BC, 4, 0xAE00, "enem_d2_AC", "fichero 0xAC del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_AF": (2, 0x353, 4, 0xAE00, "enem_d2_AF", "fichero 0xAF del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d2_B2": (2, 0x1D8, 5, 0xAE00, "enem_d2_B2", "fichero 0xB2 del disco 2: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d3_BD": (3, 0x360, 5, 0xAE00, "enem_d3_BD", "fichero 0xBD del disco 3: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d3_C3": (3, 0x365, 5, 0xAE00, "enem_d3_C3", "fichero 0xC3 del disco 3: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d3_C4": (3, 0x36A, 4, 0xAE00, "enem_d3_C4", "fichero 0xC4 del disco 3: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d3_CA": (3, 0x36E, 5, 0xAE00, "enem_d3_CA", "fichero 0xCA del disco 3: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d3_CB": (3, 0x373, 5, 0xAE00, "enem_d3_CB", "fichero 0xCB del disco 3: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d3_CC": (3, 0x378, 5, 0xAE00, "enem_d3_CC", "fichero 0xCC del disco 3: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
    "enem_d3_D2": (3, 0x2AB, 5, 0xAE00, "enem_d3_D2", "fichero 0xD2 del disco 3: tabla de enemigos con codigo (descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),
}
# el mismo modulo, identico byte a byte, en otro sitio (disco, primer sector): medido comparando los discos
COPIAS = {
    "proteccion": [(2, 0x59A), (3, 0x59A)],
    "nucleo": [(3, 0x570)],
    "partida": [(2, 0x058), (3, 0x058)],
    "partidas": [(2, 0x00B), (3, 0x00B)],
}

# grupos que ademas ven a otro (el nucleo esta con el titulo y con los dos programas del disco 3)
VE_TAMBIEN = {"final_a": {"titulo"}, "final_b": {"titulo"}, "juego": set(), "combate": {"juego"}}
# una sala esta con la partida; una tabla de enemigos, dentro del combate (0xAE00-0xB7FF de la pagina 2)
for _m in list(MODULOS):
    if _m.startswith("sala_"):
        VE_TAMBIEN[_m] = {"juego"}
    elif _m.startswith("enem_"):
        VE_TAMBIEN[_m] = {"combate", "juego"}
# y modulos de un grupo visto que NO estan a la vez: en combate la pagina 2 es el combate (0x1024 aparta la partida a
# la VRAM) y la pagina 1, los bancos 14-15 (pagina1_d1), no los 12-13 de los acontecimientos
NO_VE = {"combate": {"partida", "ev92", "ev3F", "ev74", "ev75", "ev8A", "ev91", "partidas", "carga_d3", "sonido"}}
for _m in list(MODULOS):
    if _m.startswith("enem_"):
        NO_VE[_m] = NO_VE["combate"]


def situacion(m):
    """(disco, primer byte en el disco, largo en bytes) del modulo m."""
    v = MODULOS[m]
    desde, largo = (v[6], v[7]) if len(v) > 6 else (0, v[2] * SECTOR)
    return v[0], v[1] * SECTOR + desde, largo


def largo(m):
    return situacion(m)[2]


def disco(n):
    return open(os.path.join(RAIZ, "work", "sds%d.dsk" % n), "rb").read()


def bytes_de(nombre, ds=None):
    dsk, o, n = situacion(nombre)
    d = (ds or {}).get(dsk) or disco(dsk)
    return d[o:o + n]


def main():
    if sys.argv[1] == "lista":
        for n, v in MODULOS.items():
            dsk, o, k = situacion(n)
            print("%-11s d%d %05X %05X %04X %-9s %s" % (n, dsk, o, k, v[3], v[4], v[5]))
    elif sys.argv[1] == "nombres":
        print(" ".join(MODULOS))
    elif sys.argv[1] == "org":
        print("0x%04X" % MODULOS[sys.argv[2]][3])
    elif sys.argv[1] == "corta":
        os.makedirs(os.path.join(RAIZ, "work"), exist_ok=True)
        ds = {n: disco(n) for n in (1, 2, 3)}
        for n in MODULOS:
            open(os.path.join(RAIZ, "work", n + ".bin"), "wb").write(bytes_de(n, ds))


if __name__ == "__main__":
    main()
