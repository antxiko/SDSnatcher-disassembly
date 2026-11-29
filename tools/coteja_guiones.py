"""Cotejo dinamico de tools/guiones.py: corre el juego desde una instantanea y apunta cada orden de guion
(HL al entrar en 0x127C orden_guion) y cada texto (DE en 0x1AB4) con la sala cargada (0xC0C2)."""
import sys, time, json, collections
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__))); import sds_run as R
foto, pulsos, espera = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
s = R.carga(foto)
ordenes, textos = collections.Counter(), collections.Counter()
orig = R.Sds._paso
def paso(self, con_int=True):
    pc = self.pc
    if pc == 0x127C:
        hl = (self.h << 8) | self.l
        ordenes[(self.mem[0xC0C2], hl, self.mem[hl], self.mem[hl + 1])] += 1
    elif pc == 0x1AB4:
        de = (self.d << 8) | self.e
        textos[(self.mem[0xC0C2], de)] += 1
    orig(self, con_int)
R.Sds._paso = paso
t = time.time()
for k in range(pulsos):
    s.pulsa(*R.ESPACIO, cuadros=6, despues=espera)
print('cuadros', s.cuadros, 'segundos', int(time.time() - t), file=sys.stderr)
json.dump({'ordenes': [list(k) + [n] for k, n in ordenes.items()], 'textos': [list(k) + [n] for k, n in textos.items()]},
          open(sys.argv[4], 'w'))
print(len(ordenes), 'ordenes distintas,', len(textos), 'textos', file=sys.stderr)
