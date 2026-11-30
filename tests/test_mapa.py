"""El mapa de los discos (tools/mapa.py): todo sector con contenido tiene dueno salvo los restos ya listados."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools"))
import mapa   # noqa: E402

# restos sin lector conocido (POR MEDIR que nadie los lee; ver .forja/handoff.md)
RESTOS = {1: [(0x00F, 1), (0x057, 1), (0x404, 1), (0x42A, 6), (0x43F, 1), (0x459, 23), (0x588, 17)],
          2: [], 3: []}    # el 0x59C de los discos 2 y 3 es el fichero 09 (lista de disco 0, 2026-11-30)


class Mapa(unittest.TestCase):
    def test_sin_dueno_solo_los_restos(self):
        ds, duen = mapa.mapa()
        for n in ds:
            sin = [(i, k) for i, k, q in mapa.tramos(duen[n]) if q == "?"]
            self.assertEqual(sin, RESTOS[n], "disco %d" % n)

    def test_modulos_en_su_sitio(self):
        ds, duen = mapa.mapa()
        self.assertEqual(duen[1][0x570], "modulo nucleo")
        self.assertEqual(duen[3][0x570], "modulo nucleo (copia)")
        self.assertEqual(duen[1][0x1E1], "modulo motor")
        self.assertEqual(duen[1][0x0E], "sector protegido")


if __name__ == "__main__":
    unittest.main()
