"""El directorio de los sectores 1-6 (tools/directorio.py) frente a lo medido ejecutando el juego."""
import collections
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools"))
import directorio as D   # noqa: E402


class Directorio(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.d = {n: D.disco(n) for n in (1, 2, 3)}
        cls.f = D.ficheros(cls.d[1])

    def test_igual_en_los_tres_discos(self):
        for s in range(1, 7):
            self.assertEqual(D.sector(self.d[1], s), D.sector(self.d[2], s))
            self.assertEqual(D.sector(self.d[1], s), D.sector(self.d[3], s))

    def test_lecturas_medidas(self):
        """Lecturas vistas en tools/sds_run.py al empezar la partida (sector, cuantos, destino)."""
        medidas = [(0x344, 16, 0x8000), (0x354, 12, 0x8000), (0x190, 16, 0x8000), (0x58, 23, 0x8000),
                   (0x204, 17, 0x8000)]
        tabla = {(v[1], v[2], v[3]) for v in self.f.values()}
        for m in medidas:
            self.assertIn(m, tabla)
        par = {(p[1], p[2], p[3], p[4]) for p in D.parejas(self.d[1])}
        self.assertIn((0xC0, 2, 0x11C, 8), par)
        self.assertIn((0x70, 2, 0x72, 8), par)

    def test_grupos_sin_solapes(self):
        en = collections.defaultdict(set)
        for dsk, fs in D.grupos(self.d[1]):
            for x in fs:
                en[x].add(dsk)
        for n in (1, 2, 3):
            ocupado = collections.Counter()
            for k, ds in en.items():
                if n in ds and k in self.f:
                    _, sec, c = self.f[k][:3]
                    ocupado.update(range(sec, sec + c))
            self.assertEqual([s for s, v in ocupado.items() if v > 1], [])


if __name__ == "__main__":
    unittest.main()
