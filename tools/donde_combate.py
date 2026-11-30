"""Donde se lucha con cada tabla de enemigos: area (lista 0xA3E2), sala (el fichero 0xAE00 del area), parte
(lista de la sala; su grupo -> listas_parte 0xA42A con grupo - 1), 0xC1C9 (bits 0-5 del 5o byte del modo, partida
0x9A1A) y la paleta de la sala (0xC343: mapas_web.partes)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import directorio as D          # noqa: E402
import formatos as F            # noqa: E402
import mapas_web as M           # noqa: E402
import modulos as Mo            # noqa: E402

_P = Mo.bytes_de("partida")
_ORG = dict(Mo.MODULOS)["partida"][3] if not isinstance(Mo.MODULOS, dict) else Mo.MODULOS["partida"][3]


def w(a):
    return _P[a - _ORG] | _P[a - _ORG + 1] << 8


def lista_d9(p):
    """La lista del sector 5 (en 0xD900) que empieza en p: (disco, [ficheros])."""
    s5 = D.sector(D.disco(1), 5)
    i = p - 0xD900
    dk = s5[i]
    out = []
    i += 1
    while s5[i] != 0xFF:
        out.append(s5[i])
        i += 1
    return dk, out


def areas():
    out = {}
    for i in range(27):
        p = w(0xA3E2 + 2 * i)
        if p >= 0xD900:
            out[i] = lista_d9(p)
    return out


def partes_lista():
    out = {}
    for i in range(30):
        p = w(0xA42A + 2 * i)
        if p >= 0xD900:
            out[i + 1] = lista_d9(p)
    return out


TABLAS = {(n, k): [f[0] for f in fichas] for n, k, sec, c, b, fichas in F.tablas_enemigos()}


def modos_sala(b):
    """[(indice de parte, grupo, c1c9, paleta 32 bytes)] de la sala b."""
    p = F.w16(b, 0) - 0xAE00
    modos = [b[i:i + 5] for i in range(0x18, p, 5)]
    fin = min(x - 0xAE00 for x in (F.w16(b, o) for o in range(2, 0x18, 2)) if x > 0xAE00 + p)
    lista = F.w16(b, 0x16) - 0xAE00
    out = []
    for j, i in enumerate(range(p, fin - 4, 5)):
        modo = b[i]
        pal = modos[modo][4] >> 6 & 3
        out.append((j, modos[modo][0] & 0x1F, modos[modo][4] & 0x3F,
                    bytes(M.PALETA_FIJA + b[lista + 8 * pal:lista + 8 * pal + 8] + M.COLOR_15)))
    return out


def lugares():
    """{(disco, tabla): [(area, parte, grupo de parte, c1c9, paleta, ficheros a cargar [(disco, k)])]}"""
    ps = partes_lista()
    out = {}
    for a, (dk, fl) in areas().items():
        salas = [k for k in fl if D.ficheros(D.disco(dk))[k][3] == 0xAE00 and M.es_sala(M.fichero(dk, k))]
        if not salas:
            continue
        b = M.fichero(dk, salas[0])
        t_area = [k for k in fl if (dk, k) in TABLAS]
        for j, g, c, pal in modos_sala(b):
            carga = [(dk, k) for k in fl]
            tabla = (dk, t_area[0]) if t_area else None
            if g and g in ps:
                pdk, pfl = ps[g]
                carga += [(pdk, k) for k in pfl]
                tp = [k for k in pfl if (pdk, k) in TABLAS]
                if tp:
                    tabla = (pdk, tp[0])
            if tabla:
                out.setdefault(tabla, []).append((a, j, g, c, pal, carga))
    return out


if __name__ == "__main__":
    L = lugares()
    for t in sorted(TABLAS):
        v = L.get(t, [])
        cs = sorted({(x[3], x[4].hex()) for x in v})
        print("d%d:%02X %-16s" % (t[0], t[1], " ".join("%02X" % e for e in TABLAS[t])),
              "areas", sorted({x[0] for x in v}), "c1c9", sorted({c for c, _ in cs}), "paletas", len({p for _, p in cs}))
