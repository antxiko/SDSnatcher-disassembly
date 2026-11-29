#!/usr/bin/env python3
"""Trazado cruzado: cada modulo llama a los otros por direccion absoluta.

Traza cada modulo de tools/modulos.py con z80trace (entradas de src/comun.entries +
src/<m>.entries + las que le dan los otros), mira sus llamadas y saltos fuera de el
y, si caen dentro de otro modulo que este EN MEMORIA A LA VEZ, las apunta como
entradas de ese otro (work/<m>.todas.entries). Repite hasta que no sale ninguna nueva.

Dos modulos se ven si uno es fijo (grupo None: cargador y motor) o si son del mismo
grupo. Los saltos de un modulo a otro de distinto grupo solo cuentan si estan en
ASIGNADAS (el banco o la carga estan comprobados en el codigo). Los destinos que no
caen en ningun modulo visible se listan al final: son los que faltan por situar.

Uso: cruce.py            (deja work/<m>.trace.json y work/<m>.blocks de cada modulo)
"""
import json
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, NO_VE, VE_TAMBIEN, largo   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
os.chdir(RAIZ)

# modulo destino -> {(modulo que llama, direccion de la llamada)}: comprobado en el codigo, para
# los saltos entre grupos distintos (p. ej. el arranque salta al titulo).
ASIGNADAS = {
    "proteccion": {("arranque", 0xC036)},          # call 0xC200 tras leer 0x59A x2 en 0xC200
    "titulo": {("arranque", 0xC053)},              # jp 0x2000 tras leer 0x490 x36 en 0x2000
    "motor": {("carga_motor", 0xDB1D)},
    # nucleo 0x027F/0x0308: call 0x0800 (cartucho en las paginas 1 y 2) y bancos 8-11 (0x0285 / 0x0831)
    # antes de llamar 0x4406 (cada cuadro) y 0x4403 (pedir un sonido): es el controlador del banco 8
    "sonido": {("nucleo", 0x029A), ("nucleo", 0x030F),
               # titulo 0x223A/0x2298: cartucho en las paginas 1 y 2 y bancos 8-11, tras leer el controlador
               ("titulo", 0x229B),
               # motor 0x03BD tras leerlo (0x9E x16) y bancos; 0x04A4 tras bancos 8-11 (0x0491); 0x115B igual
               ("motor", 0x03BD), ("motor", 0x04A4), ("motor", 0x115B)},            # jp 0x0200 tras leer 0x1E1 x31 en 0x0200
    # motor 0x3692 (estado 8), 0x3698 (estado 9) y 0x274E (con la pausa puesta): el combate, con los bancos 14-15
    # en la pagina 1 (0x36F0)
    "pagina1_d1": {("motor", 0x3692), ("motor", 0x3698), ("motor", 0x274E)},
    "final_a": {("carga_d3", 0xD00F)},             # jp 0x2000 tras leer d3 0x530 x40 en 0x2000
    "final_b": {("carga_d3", 0xD01B)},             # jp 0x2000 tras leer d3 0x558 x24 en 0x2000
}


def duenos_de(m, desde, a):
    """Los modulos donde cae el destino `a` de la llamada de `m` en `desde`: los que
    estan en memoria con `m` (fijos o de su grupo) o los comprobados en ASIGNADAS."""
    g = MODULOS[m][4]
    asignados = [m2 for m2, s2 in ASIGNADAS.items() if (m, desde) in s2]
    r = []
    for m2, v2 in MODULOS.items():
        org2, g2 = v2[3], v2[4]
        if m2 == m or not org2 <= a < org2 + largo(m2):
            continue
        if m2 in NO_VE.get(g, ()):
            continue      # del grupo visto, pero no en memoria a la vez
        if asignados and m2 not in asignados:
            continue      # la llamada tiene dueno comprobado: solo va a el
        if (g2 is not None and g != g2 and g2 not in VE_TAMBIEN.get(g, ())) and                 (m, desde) not in ASIGNADAS.get(m2, ()):
            continue
        r.append(m2)
    return r


def lee_entradas(p):
    s = set()
    if os.path.exists(p):
        for ln in open(p):
            ln = ln.split("#")[0].strip()
            if ln and not ln.startswith("!"):
                s.add(int(ln.split()[0], 0))
    return s


def traza(m, extra):
    org = MODULOS[m][3]
    ent = "work/%s.todas.entries" % m
    with open(ent, "w") as f:
        f.write(open("src/comun.entries").read() + "\n")
        if os.path.exists("src/%s.entries" % m):
            f.write(open("src/%s.entries" % m).read() + "\n")
        if os.path.exists("src/%s.vistas" % m):          # lo que se ejecuto en tools/sds_run.py
            f.write("".join("~0x%s   # vista\n" % x for x in open("src/%s.vistas" % m).read().split()))
        for a in sorted(extra):
            f.write("0x%04X   # cruce\n" % a)
    subprocess.run([sys.executable, "tools/z80trace.py", "work/%s.bin" % m, hex(org), ent, "work/" + m,
                    "src/%s.nocode" % m], check=True, stdout=subprocess.DEVNULL)
    return json.load(open("work/%s.trace.json" % m))["externos"]


def main():
    subprocess.run([sys.executable, "tools/modulos.py", "corta"], check=True)
    extra = {m: set() for m in MODULOS}
    vuelta = 0
    while True:
        vuelta += 1
        nuevos = 0
        externos = {m: traza(m, extra[m]) for m in MODULOS}
        sinsitio = {}
        for m, ex in externos.items():
            for desde, a in ex:
                hecho = False
                for m2 in duenos_de(m, desde, a):
                    hecho = True
                    if a not in extra[m2]:
                        extra[m2].add(a)
                        nuevos += 1
                if not hecho and a >= 0x4000:
                    sinsitio.setdefault(a, []).append("%s@%04X" % (m, desde))
        print("vuelta %d: %d entradas nuevas" % (vuelta, nuevos))
        if not nuevos:
            break
    tot_c = tot = 0
    for m in MODULOS:
        r = json.load(open("work/%s.trace.json" % m))["report"]
        tot_c += r["code_bytes"]
        tot += r["code_bytes"] + r["data_bytes"]
        print("%-4s codigo %5d de %5d (%5.1f %%), ciegos %d" % (m, r["code_bytes"], r["code_bytes"] + r["data_bytes"],
                                                             100 * r["coverage"], r["blind_jumps"]))
    print("total codigo %d de %d" % (tot_c, tot))
    subprocess.run([sys.executable, "tools/externos.py"], check=True)
    print("destinos sin modulo:")
    for a in sorted(sinsitio):
        print("  %04X <- %s" % (a, " ".join(sinsitio[a][:6])))


if __name__ == "__main__":
    main()
