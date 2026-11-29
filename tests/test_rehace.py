"""tools/rehace.py: los tres .dmk salen de los listados con su sha1, y un byte cambiado se nota."""
import hashlib
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools"))
import rehace   # noqa: E402

RAIZ = os.path.join(os.path.dirname(__file__), "..")


class Rehace(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        """Los .out.bin salen de make verify: si faltan (clon limpio), se hace."""
        if not os.path.exists(os.path.join(RAIZ, "work", "final_b.out.bin")):
            import subprocess
            subprocess.run(["C:/msys64/usr/bin/make.exe", "-C", RAIZ, "verify"], check=True)

    def test_sha1_de_los_tres(self):
        buenos = rehace.sha1s()
        for n in (1, 2, 3):
            dsk, _ = rehace.dsk_rehecho(n)
            self.assertEqual(hashlib.sha1(rehace.dmk_rehecho(n, dsk)).hexdigest(), buenos["sds%d.dmk" % n])

    def test_un_byte_cambiado_cambia_el_sha1(self):
        """El byte 0x0200 del motor (disco 1, sector 0x1E1) cambiado: el .dmk ya no cuadra (el CRC se rehace)."""
        dsk, _ = rehace.dsk_rehecho(1)
        o = 0x1E1 * 512
        malo = dsk[:o] + bytes([dsk[o] ^ 0xFF]) + dsk[o + 1:]
        self.assertNotEqual(hashlib.sha1(rehace.dmk_rehecho(1, malo)).hexdigest(), rehace.sha1s()["sds1.dmk"])


if __name__ == "__main__":
    unittest.main()
