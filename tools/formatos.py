#!/usr/bin/env python3
"""LOS FORMATOS DE LOS DATOS, byte a byte, escritos a partir del codigo que los lee.

Cada fichero del directorio (tools/directorio.py) lleva en +6 su descompresor; el motor salta por la tabla
de 0x075E (motor 0x0756: dec a / ret m) con el fichero ya leido en 0x8000:
  0 nada (el fichero se queda donde lo dejo la lectura)
  1 motor 0x08B3: RLE a la RAM, de 0x8000 a 0x4000 (pagina 1 en RAM)                  -> rle()
  2 motor 0x08BE: GRAFICO a la VRAM (motor 0x25BC = nucleo 0x0A30)                     -> grafico()
  6 motor 0x08C5: 0xA00 bytes de 0x8000 tal cual a la VRAM 0x39E00
  (3 y 4: 0x1A29 y 0x1A6D; 5: ret)

RLE (motor 0x08DA a la RAM, 0x2645 a la VRAM; nucleo 0x0AB9): un byte de control c
  0x00       fin
  0x01-0x7F  el byte siguiente, c veces
  0x80       la palabra siguiente es el destino nuevo (en el RLE por filas, y un byte mas: el ancho nuevo)
  0x81-0xFF  c & 0x7F bytes tal cual
  Por filas (motor 0x2678): al escribir "ancho" bytes baja a la fila siguiente (+128, una linea de SCREEN 5).

GRAFICO (motor 0x25BC): +0 0x80 (si no, no hace nada), +1 tipo; desde +2 la cabecera de 6 bytes
(motor 0x260F): +0 y, +1 x, +2 pagina de la VRAM (0xFAF6: con y da (pagina * 256 + y) * 128 + x / 2),
+3 alto en lineas (solo lo usa el tipo 2), +4 modo, +5 sin uso.
  tipo 1: 8 bytes mas sin leer y RLE seguido desde el destino (datos en +16)
  tipo 2: 8 bytes mas y alto * 128 bytes tal cual (datos en +16)
  otro (0 y 3 en los discos): 32 bytes mas = la PALETA de 16 colores (0RRR0BBB, 00000GGG; la deja ahi para
     quien la ponga) y RLE desde +40; con modo 0 seguido, si no por filas de modo / 2 bytes.
COTEJO: los 114 graficos de los tres discos (los ficheros con descompresor 2 en el disco que los pide,
tools/mapa.py) empiezan por 0x80 y su RLE acaba dentro del fichero; lo que sobra detras es relleno o el
resto de otra imagen (sus 64 primeros bytes estan en otro sector del disco) (sobra()).

MAPA DE ZONA (descompresor 1, 21 ficheros): RLE que llena justo 0x4000-0x7FFF: 128 x 128 bloques, una fila
de 128 bytes detras de otra (partida 0x9692 al_mapa escribe en DE + 0x4000 con paso 128). COTEJO: los 21
dan 16384 bytes y acaban dentro del fichero (5 con el resto de otro detras).

TABLA DE ENEMIGOS (descompresor 6, 25 ficheros): 0xA00 bytes a la VRAM 0x19E00, que es donde esta aparcada
la RAM 0xAE00-0xB7FF del combate (motor 0x1024 cambia_combate). Empieza con fichas de 7 bytes hasta un 0
(combate 0x8333 ficha_enemigo): numero, DE = lista de palabras del combate (palabra 0: cuantas partes y 8
bytes cada una, 0x8224; 1, 2 y 3: 0x903D, 0x90BE, 0x88D2), BC, HL = el dibujo (pagina1_d1 0x488F
enemigo_dibujo_prepara). MEDIDO (combate de work/rec_lucha.pkl, tabla d1 f1E): se leen la ficha 1 y su dibujo.

MUSICA (banderas 0x04, destino 0xA000 en el cartucho, 8 KB): ordenes de 0xD0-0xFE; en el paso de la musica.

Uso: formatos.py resumen            graficos por tipo y lo que sobra detras de cada uno
     formatos.py mapas              los mapas de zona (descompresor 1)
     formatos.py png DIR            cada grafico a DIR/d<disco>_f<fichero>.png (con su paleta si la lleva)
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import directorio as D                                     # noqa: E402


def rle(b, p, mem, dst, ancho=None):
    """Descomprime el RLE de b desde p en mem (dict direccion -> byte) desde dst; devuelve donde acaba (tras el 0).
    Con ancho: por filas de ancho bytes y 128 de paso (motor 0x2678)."""
    fila, col = dst, 0
    while True:
        c = b[p]
        p += 1
        if c == 0:
            return p
        if c == 0x80:
            dst = b[p] | b[p + 1] << 8
            p += 2
            if ancho is not None:
                ancho = b[p]
                p += 1
            fila, col = dst, 0
            continue
        if c & 0x80:
            datos = b[p:p + (c & 0x7F)]
            p += c & 0x7F
        else:
            datos = bytes([b[p]]) * c
            p += 1
        for x in datos:
            mem[dst] = x
            dst += 1
            if ancho is not None:
                col += 1
                if col == ancho:
                    fila, col = fila + 128, 0
                    dst = fila
    # no llega


def cabecera(b):
    y, x, pag, alto, modo = b[2], b[3], b[4], b[5], b[6]
    return {"tipo": b[1], "y": y, "x": x, "pagina": pag, "alto": alto, "modo": modo,
            "vram": (pag * 256 + y) * 128 + x // 2}


def grafico(b):
    """(cabecera, fin, vram {direccion: byte}, paleta o None) de un fichero grafico (descompresor 2)."""
    if b[0] != 0x80:
        raise ValueError("no empieza por 0x80")
    h = cabecera(b)
    vram, dst = {}, h["vram"]
    if h["tipo"] == 2:
        n = h["alto"] * 128
        for i in range(n):
            vram[dst + i] = b[16 + i]
        return h, 16 + n, vram, None
    if h["tipo"] == 1:
        return h, rle(b, 16, vram, dst), vram, None
    pal = paleta(b[8:40])
    if h["modo"] == 0:
        return h, rle(b, 40, vram, dst), vram, pal
    return h, rle(b, 40, vram, dst, h["modo"] >> 1), vram, pal


def paleta(b):
    """16 colores del V9938 (0RRR0BBB, 00000GGG) en RGB de 8 bits."""
    return [((b[2 * i] >> 4 & 7) * 255 // 7, (b[2 * i + 1] & 7) * 255 // 7, (b[2 * i] & 7) * 255 // 7)
            for i in range(16)]


def ficheros_de(dz):
    """[(disco, fichero, bytes)] de los ficheros con el descompresor dz en el disco que los pide (tools/mapa.py)."""
    import mapa
    ds, duen = mapa.mapa()
    f = D.ficheros(ds[1])
    r = []
    for n in (1, 2, 3):
        for k, (fl, sec, c, dest, z, _) in sorted(f.items()):
            if z == dz and duen[n][sec].startswith("fichero %02X" % k):
                r.append((n, k, ds[n][sec * 512:(sec + c) * 512], duen[n][sec]))
    return r, ds


def sobra(cola, ds):
    """Que es lo que queda detras del final: relleno de un byte, resto igual a otro sector, o nada."""
    if not cola:
        return "nada"
    if len(set(cola)) == 1:
        return "relleno %02X" % cola[0]
    for n in (1, 2, 3):
        i = ds[n].find(cola[:64])
        while i >= 0:
            return "resto: sus 64 primeros bytes estan en d%d sector %X" % (n, i // 512)
    return "?"


def graficos():
    fs, ds = ficheros_de(2)
    out = []
    for n, k, b, q in fs:
        if b[0] != 0x80:
            out.append((n, k, None, None, None, None, "no es un grafico (%s: dueno supuesto)" % q))
            continue
        h, fin, v, pal = grafico(b)
        cola = b[fin:]
        out.append((n, k, h, fin, v, pal, sobra(cola, ds) if len(cola) >= 512 else "%d bytes" % len(cola)))
    return out


def mapa_zona(b):
    """(128 filas de 128 bloques, fin) de un fichero con descompresor 1."""
    m = {}
    fin = rle(b, 0, m, 0x4000)
    if sorted(m) != list(range(0x4000, 0x8000)):
        raise ValueError("no llena 0x4000-0x7FFF")
    d = bytes(m[0x4000 + i] for i in range(0x4000))
    return [d[i:i + 128] for i in range(0, 0x4000, 128)], fin


def mapas():
    fs, ds = ficheros_de(1)
    out = []
    for n, k, b, q in fs:
        filas, fin = mapa_zona(b)
        cola = b[fin:]
        out.append((n, k, filas, fin, sobra(cola, ds) if len(cola) >= 512 else "%d bytes" % len(cola)))
    return out


def w16(b, o):
    return b[o] | b[o + 1] << 8


def salas():
    """[(disco, fichero, sector, sectores, bytes)] de las salas: ficheros con destino 0xAE00 en el disco que los pide y
    cabecera de sala (+2 = 0xB400). El d2 f79 tiene destino 0xAE00 pero no es una sala (es musica: mapa.py le da
    dueno "sin grupo" por suposicion)."""
    import mapa
    ds, duen = mapa.mapa()
    f = D.ficheros(ds[1])
    r = []
    for n in (1, 2, 3):
        for k, (fl, sec, c, dest, z, _) in sorted(f.items()):
            if dest != 0xAE00 or not duen[n][sec].startswith("fichero %02X" % k):
                continue
            b = ds[n][sec * 512:(sec + c) * 512]
            if w16(b, 2) == 0xB400:
                r.append((n, k, sec, c, b))
    return r


def sala_rutinas(b):
    """Las entradas de codigo de una sala: la rutina de 0xAE14 (partida 0xA4B5) y la tabla de rutinas, primera palabra
    de la lista de guiones (0xAE0C) (partida 0x9AC6 guion_llama). Las rutinas van detras de su tabla: la tabla acaba
    en la primera palabra que no apunta mas alla (la que apunta a la propia tabla, o a la tabla vacia)."""
    fin = 0xAE00 + len(b)
    t = w16(b, w16(b, 0x0C) - 0xAE00)
    rut, o = [], t
    while o + 1 < fin:
        v = w16(b, o - 0xAE00)
        if not (o < v < fin):
            break
        rut.append(v)
        o += 2
    return w16(b, 0x14), t, rut


def tablas_enemigos():
    """[(disco, fichero, sector, sectores, bytes, fichas)] de las tablas de enemigos (descompresor 6); fichas =
    [(numero, DE, BC, HL)] hasta el 0 (combate 0x8333)."""
    import mapa
    ds, duen = mapa.mapa()
    f = D.ficheros(ds[1])
    r = []
    for n in (1, 2, 3):
        for k, (fl, sec, c, dest, z, _) in sorted(f.items()):
            if z != 6 or not duen[n][sec].startswith("fichero %02X" % k):
                continue
            b = ds[n][sec * 512:(sec + c) * 512]
            fichas, o = [], 0
            while b[o]:
                fichas.append((b[o], w16(b, o + 1), w16(b, o + 3), w16(b, o + 5)))
                o += 7
            r.append((n, k, sec, c, b, fichas))
    return r


def sucesos(b, bc):
    """La lista de sucesos de una ficha (BC; pagina1_d1 0x7F83 ficha_bc): (byte, direccion del codigo) hasta 0xFF."""
    r, o = [], bc - 0xAE00
    while b[o] != 0xFF:
        r.append((b[o], w16(b, o + 1)))
        o += 3
    return r


def nombre_sala(n, k):
    return "sala_d%d_%02X" % (n, k)


def nombre_enemigos(n, k):
    return "enem_d%d_%02X" % (n, k)


def entradas():
    """Escribe src/<modulo>.entries de las salas y de las tablas de enemigos con codigo (lo de a mano va aparte, en
    src/<modulo>.entries.mano si hiciera falta)."""
    raiz = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src")
    for n, k, sec, c, b in salas():
        r14, t, rut = sala_rutinas(b)
        with open(os.path.join(raiz, nombre_sala(n, k) + ".entries"), "w", encoding="utf-8", newline="\n") as fh:
            fh.write("# generado por tools/formatos.py entradas: la rutina de 0xAE14 y la tabla de rutinas 0x%04X\n" % t)
            fh.write("0x%04X   # 0xAE14 (partida 0xA4B5)\n" % r14)
            for i, v in enumerate(rut):
                fh.write("0x%04X   # rutina %d de la tabla 0x%04X (partida 0x9AC6)\n" % (v, i, t))
    for n, k, sec, c, b, fichas in tablas_enemigos():
        ls = [(num, bc, s) for num, de, bc, hl in fichas if bc for s in sucesos(b, bc)]
        if not ls:
            continue
        with open(os.path.join(raiz, nombre_enemigos(n, k) + ".entries"), "w", encoding="utf-8", newline="\n") as fh:
            fh.write("# generado por tools/formatos.py entradas: los sucesos de las fichas (pagina1_d1 0x7F83)\n")
            for num, bc, (ev, a) in ls:
                fh.write("0x%04X   # enemigo 0x%02X, suceso %d (lista 0x%04X)\n" % (a, num, ev, bc))


def resumen():
    gs = graficos()
    c = collections.Counter(h["tipo"] for n, k, h, *_ in gs if h)
    print("graficos: %d (tipos %s)" % (sum(c.values()), dict(sorted(c.items()))))
    for n, k, h, fin, v, pal, s in gs:
        if h is None:
            print("  d%d f%02X %s" % (n, k, s))
        else:
            print("  d%d f%02X tipo %d y=%3d x=%3d pag %d alto %3d modo %3d  fin %5d  detras: %s"
                  % (n, k, h["tipo"], h["y"], h["x"], h["pagina"], h["alto"], h["modo"], fin, s))


def png(dirsal):
    from PIL import Image
    gris = [(i * 17,) * 3 for i in range(16)]
    os.makedirs(dirsal, exist_ok=True)
    for n, k, h, fin, v, pal, s in graficos():
        if h is None:
            continue
        p = pal or gris
        y0, y1 = min(v) // 128, max(v) // 128 + 1
        im = Image.new("RGB", (256, y1 - y0))
        for a, x in v.items():
            im.putpixel(((a % 128) * 2, a // 128 - y0), p[x >> 4])
            im.putpixel(((a % 128) * 2 + 1, a // 128 - y0), p[x & 15])
        im.save(os.path.join(dirsal, "d%d_f%02X.png" % (n, k)))


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "png":
        png(sys.argv[2])
    elif len(sys.argv) > 1 and sys.argv[1] == "entradas":
        entradas()
    elif len(sys.argv) > 1 and sys.argv[1] == "modulos":
        for n, k, sec, c, b in salas():
            m = nombre_sala(n, k)
            print('    "%s": (%d, 0x%03X, %d, 0xAE00, "%s", "fichero 0x%02X del disco %d: sala (destino 0xAE00, banderas 0x40)"),'
                  % (m, n, sec, c, m, k, n))
        for n, k, sec, c, b, fichas in tablas_enemigos():
            if any(x[2] for x in fichas):
                m = nombre_enemigos(n, k)
                print('    "%s": (%d, 0x%03X, %d, 0xAE00, "%s", "fichero 0x%02X del disco %d: tabla de enemigos con codigo '
                      '(descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),' % (m, n, sec, c, m, k, n))
    elif len(sys.argv) > 1 and sys.argv[1] == "mapas":
        for n, k, filas, fin, s in mapas():
            print("  d%d f%02X  fin %5d  bloques distintos %3d  detras: %s"
                  % (n, k, fin, len(set(b"".join(filas))), s))
    else:
        resumen()
