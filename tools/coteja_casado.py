#!/usr/bin/env python3
"""Contraste del casado de las musicas (musicas.casado(), por la firma de los canales) con los guiones de las salas:
la orden 0x35 (carga_grupo, motor 0x05CA) lleva el puntero a un grupo "disco, ficheros..., 0xFF"; si en el grupo
va un fichero de musica (banderas 0x04, destino 0xA000) y despues el guion pide una musica (0x38/0x39) cuyos canales
estan en el banco 11, el casado tiene que ser uno de los ficheros cargados antes por ese camino del guion. Se siguen las ramas (si 0x08,
entonces 0x10, si_no 0x11, fin_si 0x04; y las cuentas 0x09-0x0D con sus casos 0x12 hasta fin_cuenta 0x05): cada rama parte de lo cargado antes del si y tras fin_si vale la union
(el guion 0x431A de la sala 07 carga en la rama "entonces" y pide las musicas en la "si_no").

Uso: python tools/coteja_casado.py        (exit 1 si alguno no cuadra)
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import directorio as D                           # noqa: E402
import guiones as G                              # noqa: E402
import musicas as M                              # noqa: E402


def pares():
    """{(sala, guion, musica): (ficheros de musica cargados antes en el guion, casado)}."""
    canon = {n: ns[0] for b, ns in M.ficheros_musica().items() for n in ns}
    cas = M.casado()
    fich = {k: D.ficheros(D.disco(k)) for k in (1, 2, 3)}
    out = {}
    for n in G.salas():
        m = G.memoria(n)
        for p in G.tabla(n):
            try:
                t = G.tokens(m, p)
            except ValueError:
                continue
            grupo, pila = set(), []                # pila: (lo de antes del si, union de las ramas acabadas)
            for i, (a, k, v) in enumerate(t[:-1]):
                if k == "O" and v in (0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D):
                    pila.append((set(grupo), set()))
                elif k == "O" and v in (0x10, 0x11, 0x12) and pila:
                    pila[-1][1].update(grupo)
                    grupo = set(pila[-1][0])
                elif k == "O" and v in (0x04, 0x05) and pila:
                    antes, ramas = pila.pop()
                    grupo = antes | ramas | grupo
                if k != "O" or t[i + 1][1] != "A":
                    continue
                x = t[i + 1][2]
                if v == 0x35:
                    dk, fl = m[x], list(m[x + 1:m.index(0xFF, x + 1)])
                    if dk not in fich:
                        continue
                    grupo |= {canon["d%d:%02X" % (dk, f)] for f in fl
                             if f in fich[dk] and fich[dk][f][0] & 4 and fich[dk][f][3] == 0xA000}
                elif v in (0x38, 0x39) and grupo and cas.get(x):
                    out[(n, p, x)] = (sorted(grupo), cas[x])
    return out


if __name__ == "__main__":
    r = pares()
    malas = [(k, v) for k, v in r.items() if v[1] not in v[0]]
    for (n, p, x), (g, c) in malas:
        print("sala %02X guion %04X: musica %02X casada con %s, el grupo trae %s" % (n, p, x, c, g))
    print("%d pares guion-musica, %d cuadran, %d distintas musicas" % (len(r), len(r) - len(malas),
                                                                         len({k[2] for k in r})))
    sys.exit(1 if malas else 0)
