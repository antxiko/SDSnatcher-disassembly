#!/usr/bin/env python3
"""Secuencias de instrucciones que se repiten igual por todo un programa y siempre hacen lo mismo: se explican una
vez aqui y se comentan en cada sitio donde aparecen (si la linea no tiene comentario a mano).

Cada modismo: una lista de instrucciones (regex sobre el texto del listado, seguidas, sin etiquetas en medio) y el
comentario de cada una (None = sin comentario). Escribe una seccion automatica en src/<m>.notes.

  python tools/modismos.py [modulo ...]
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- modismos.py: secuencias que se repiten (no editar a mano) ---"
MARCA_F = "# --- fin de modismos.py ---"
MARCA_V = "# --- variables.py:"

# (grupos donde vale, [(regex, comentario), ...])
MODISMOS = [
    # el motor de texto del nucleo: 0xCA10 (texto_estado) distinto de 0 mientras se escribe
    (("titulo",), [(r"ld a,\(0ca10h\)", None), (r"(or|and) a", "el texto aun se escribe?"),
                   (r"ret nz", "si: nada este cuadro")]),
    # los subestados: cuenta de cuadros 0xC807 que baja
    (("titulo",), [(r"ld hl,0c807h", None), (r"dec \(hl\)", "un cuadro menos de espera"),
                   (r"ret nz", "aun no")]),
    # el subestado de 0xC801 y su tabla
    (("titulo",), [(r"ld a,\(0c801h\)", None), (r"call 00333h", "salta segun el subestado (tabla de detras)")]),
    (("titulo",), [(r"ld a,\(0c800h\)", None), (r"call 00333h", "salta segun el estado (tabla de detras)")]),
    # parar la interrupcion propia mientras se usa el disco (0x38 = ret) y volver a ponerla (0x38 = jp)
    (("titulo", "juego"), [(r"ld a,0c9h", "0x38 = ret: la interrupcion no hace nada..."),
                           (r"ld \(00038h\),a", "...mientras se usa el disco")]),
    (("titulo", "juego"), [(r"ld a,0c3h", "0x38 = jp: la interrupcion otra vez"), (r"ld \(00038h\),a", None)]),
    # controlador de sonido: un registro del SCC+ que cambio respecto de lo escrito (marca su bit y lo apunta)
    (("juego",), [(r"inc de", "el registro siguiente"), (r"inc hl", None),
                  (r"ld a,\((de|bc)\)", "lo escrito antes"), (r"res [0-7],\(ix\+00[01]h\)", "sin cambio..."),
                  (r"cp \(hl\)", "igual que lo nuevo?"), (r"jp z,.*", None),
                  (r"set [0-7],\(ix\+00[01]h\)", "...cambio: se escribira"), (r"ld a,\(hl\)", "el nuevo"),
                  (r"ld \((de|bc)\),a", "apuntado")]),
    # guardar y recuperar registros alrededor de una llamada
    (("titulo", "juego"), [(r"push hl", "HL, DE y BC se guardan"), (r"push de", None), (r"push bc", None),
                           (r"call .*", None), (r"pop bc", "de vuelta"), (r"pop de", None), (r"pop hl", None)]),
]


def main():
    from variables import grupo
    for m in (sys.argv[1:] or list(MODULOS)):
        g = grupo(m)
        p = os.path.join(RAIZ, "src", m + ".notes")
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if MARCA_I in txt:
            i = txt.index(MARCA_I)
            f = txt.index(MARCA_F, i) + len(MARCA_F)
            txt = txt[:i] + txt[f:].lstrip("\n")
        ya = {int(l.split()[1], 0) for l in txt.split(MARCA_V)[0].splitlines()
              if l.startswith("C ") and len(l.split()) > 2}
        lineas = []
        for ln in open(os.path.join(RAIZ, "src", "sds_%s.asm" % m), encoding="utf-8"):
            if re.match(r"^[A-Za-z_][A-Za-z_0-9]*:", ln):
                lineas.append(None)
                continue
            mm = re.match(r"^\t(\S[^;]*?)\s*;([0-9a-f]{4})", ln)
            if mm:
                lineas.append((int(mm.group(2), 16), re.sub(r"\s+", " ", mm.group(1).strip())))
        nuevas = {}
        for grupos, seq in MODISMOS:
            if g not in grupos:
                continue
            for k in range(len(lineas) - len(seq) + 1):
                trozo = lineas[k:k + len(seq)]
                if any(x is None for x in trozo):
                    continue
                if all(re.fullmatch(rx, x[1]) for (rx, _), x in zip(seq, trozo)):
                    for (rx, c), x in zip(seq, trozo):
                        if c and x[0] not in ya and x[0] not in nuevas:
                            nuevas[x[0]] = c
        bloque = MARCA_I + "\n" + "".join("C 0x%04X %s\n" % (a, c) for a, c in sorted(nuevas.items())) + MARCA_F + "\n"
        if MARCA_V in txt:
            i = txt.index(MARCA_V)
            txt = txt[:i] + bloque + txt[i:]
        else:
            txt = txt.rstrip("\n") + "\n" + bloque
        tmp = p + ".tmp"
        open(tmp, "w", encoding="utf-8", newline="\n").write(txt)
        os.replace(tmp, p)
        print("%-11s %4d modismos comentados" % (m, len(nuevas)))


if __name__ == "__main__":
    main()
