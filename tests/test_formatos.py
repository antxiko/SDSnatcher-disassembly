"""Los formatos de tools/formatos.py contra los discos."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402


class ElRLE(unittest.TestCase):
    def test_bajo_repite_alto_copia(self):
        m = {}
        fin = F.rle(bytes([3, 0xAA, 0x82, 1, 2, 0x80, 0x10, 0, 1, 7, 0]), 0, m, 0)
        self.assertEqual(fin, 11)
        self.assertEqual(m, {0: 0xAA, 1: 0xAA, 2: 0xAA, 3: 1, 4: 2, 0x10: 7})

    def test_por_filas(self):
        m = {}
        F.rle(bytes([4, 5, 0]), 0, m, 0, ancho=2)
        self.assertEqual(sorted(m), [0, 1, 128, 129])


class LosGraficos(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        if not os.path.exists(os.path.join(RAIZ, "work", "sds1.dsk")):
            raise unittest.SkipTest("sin work/sds1.dsk (make discos)")
        cls.gs = F.graficos()

    def test_114_graficos_que_acaban_dentro(self):
        buenos = [g for g in self.gs if g[2]]
        self.assertEqual(len(buenos), 114)
        for n, k, h, fin, v, pal, s in buenos:
            self.assertFalse(s == "?", "d%d f%02X" % (n, k))

    def test_tipos(self):
        import collections
        c = collections.Counter(g[2]["tipo"] for g in self.gs if g[2])
        self.assertEqual(c, {1: 95, 3: 18, 2: 1})

    def test_retratos_con_paleta(self):
        g = [x for x in self.gs if (x[0], x[1]) == (1, 2)][0]
        self.assertEqual(g[2]["vram"], (2 * 256 + 88) * 128)
        self.assertIsNotNone(g[5])


class LosMapas(unittest.TestCase):
    def test_21_mapas_de_128_por_128(self):
        if not os.path.exists(os.path.join(RAIZ, "work", "sds1.dsk")):
            self.skipTest("sin work/sds1.dsk (make discos)")
        ms = F.mapas()
        self.assertEqual(len(ms), 21)
        for n, k, filas, fin, s in ms:
            self.assertEqual((len(filas), len(filas[0])), (128, 128))
            self.assertNotEqual(s, "?", "d%d f%02X" % (n, k))


if __name__ == "__main__":
    unittest.main()
