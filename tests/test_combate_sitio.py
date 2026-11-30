"""Donde se lucha con cada tabla de enemigos (tools/donde_combate.py) y la paleta del combate (pagina1_d1 0x42A5):
colores 11-14 de la tabla 0x5234 por 0xC1C9. Cotejo openMSX 2026-11-30 (work/paso8/omsx/combate.tcl, Sony HB-F900,
area 0): 0xC1C9 = 8 y la paleta del VDP en los colores 11-14 = 22 02 24 04 07 03 12 02."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import donde_combate as DC  # noqa: E402
import modulos as Mo  # noqa: E402

OPENMSX_C1C9_8 = bytes.fromhex("2202240407031202")


class ElSitio(unittest.TestCase):
    def test_todas_las_tablas_tienen_sitio(self):
        L = DC.lugares()
        self.assertEqual(sorted(DC.TABLAS), sorted(L))
        self.assertEqual(len(L), 25)

    def test_c1c9_por_tabla(self):
        L = DC.lugares()
        self.assertEqual({x[3] for x in L[(1, 0x1E)]}, {8, 9})     # area 0: openMSX dio 8
        self.assertEqual({x[3] for x in L[(3, 0xD2)]}, {23})       # los jefes del final
        self.assertEqual({x[0] for x in L[(1, 0x90)]}, {0x17})     # la tabla que no iba en ningun grupo


class LaPaleta(unittest.TestCase):
    def test_entrada_8_como_openmsx(self):
        m = Mo.MODULOS
        org = (m["pagina1_d1"] if isinstance(m, dict) else dict(m)["pagina1_d1"])[3]
        b = Mo.bytes_de("pagina1_d1")
        self.assertEqual(bytes(b[0x5234 - org + 8 * 8:0x5234 - org + 8 * 9]), OPENMSX_C1C9_8)
        self.assertEqual(bytes(b[0x5234 - org:0x5234 - org + 8])[2:4], bytes((0x00, 0x04)))   # la 0: color 12 verde


if __name__ == "__main__":
    unittest.main()
