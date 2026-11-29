"""El arranque desde los .dmk: sector 0, la proteccion (0xC22D) y la carga de 0x0200 y 0x2000."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools"))
import dmk       # noqa: E402
import sds_run   # noqa: E402

RAIZ = os.path.join(os.path.dirname(__file__), "..")


class Proteccion(unittest.TestCase):
    def test_sector_protegido(self):
        """Pista 0 cara 1 R=6 del disco 1: CRC de datos mal, 'HPR-0006' en +0xF0 y suma 0x0A."""
        im = dmk.lee(os.path.join(RAIZ, "disk", "sds1.dmk"))
        s = [x for x in im["sectores"] if x[0] == 0 and x[1] == 1 and x[4] == 6]
        self.assertEqual(len(s), 1)
        d = s[0][7]
        self.assertFalse(s[0][9])
        self.assertEqual(d[0xF0:0xF8], b"HPR-0006")
        self.assertEqual(sum(d) & 0xFF, 0x0A)

    def test_solo_una_pista_rara(self):
        im = dmk.lee(os.path.join(RAIZ, "disk", "sds1.dmk"))
        malos = [x for x in im["sectores"] if not x[9] and x[6]]
        self.assertEqual([(x[0], x[1], x[4]) for x in malos], [(0, 1, 6)])


class Arranque(unittest.TestCase):
    def test_hasta_0x2000(self):
        """El sector 0 lee 0xC200, la proteccion pasa (0xC4CA = 0xFF) y salta a 0x2000."""
        s = sds_run.Sds()
        s.arranca()
        s.corre(hasta=0x2000, tope=5_000_000)
        self.assertEqual(s.mem[0xC4CA], 0xFF)
        lee = [(l[2], l[3], l[4]) for l in s.lecturas]
        self.assertEqual(lee, [(0x59A, 2, 0xC200), (0x0E, 1, 0xC2CA), (0x570, 15, 0x0200),
                               (0x490, 36, 0x2000)])

    def test_copia_sin_error_no_pasa(self):
        """Con el sector 0x0E bien leido (una copia), el gestor no se llama y 0xC4CA queda a 0."""
        s = sds_run.Sds()
        d, _ = s.D[1][0x0E]
        s.D[1][0x0E] = (d, True)
        s.arranca()
        s.corre(hasta=0xC210, tope=5_000_000)
        self.assertEqual(s.mem[0xC4CA], 0)


if __name__ == "__main__":
    unittest.main()
