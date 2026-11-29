#!/usr/bin/env python3
"""El recorrido fijo desde el arranque hasta jugar, con la sombra de origen puesta (tools/sds_run.py).

Pasos (las teclas salen del codigo, no a tientas):
  1. 5000 cuadros de presentacion; espacio -> menu (最初から始める / ロードして始める).
  2. espacio (empezar) -> nombre; el cursor es 0xC819, indice de una rejilla de 10 columnas
     (derecha +1, abajo +10): END = 65 = abajo x6 + derecha x5; espacio.
  3. prologo y partida: espacio cada 500 cuadros, 32 veces.
Deja work/rec_<paso>.pkl de cada etapa.

  python tools/recorrido.py
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sds_run as R   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def guarda(s, nombre):
    s.guarda(os.path.join(RAIZ, "work", "rec_%s.pkl" % nombre))
    print(nombre, "cuadro", s.cuadros, "lecturas", len(s.lecturas), flush=True)


def main():
    s = R.Sds()
    s.sigue_origen()
    s.arranca()
    s.cuadro(5000)
    s.pulsa(*R.ESPACIO, cuadros=6, despues=400)
    guarda(s, "menu")
    s.pulsa(*R.ESPACIO, cuadros=6, despues=1500)
    for _ in range(6):
        s.pulsa(*R.ABAJO, cuadros=4, despues=10)
    for _ in range(5):
        s.pulsa(*R.DERECHA, cuadros=4, despues=10)
    assert s.mem[0xC819] == 65, s.mem[0xC819]
    s.pulsa(*R.ESPACIO, cuadros=6, despues=2500)
    guarda(s, "prologo")
    for k in range(32):
        s.pulsa(*R.ESPACIO, cuadros=6, despues=500)
    guarda(s, "partida")


if __name__ == "__main__":
    main()
