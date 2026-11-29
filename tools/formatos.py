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
            if dest != 0xAE00 or not (duen[n][sec].startswith("fichero %02X" % k) or
                                      duen[n][sec] == "modulo " + nombre_sala(n, k)):
                continue
            b = ds[n][sec * 512:(sec + c) * 512]
            if w16(b, 2) == 0xB400:
                r.append((n, k, sec, c, b))
    return r


# palabras de la tabla de rutinas que no son codigo (medido leyendo el codigo de la sala)
NO_RUTINA = {
    # sala d3 f62: la palabra 0 apunta a los 7 bytes del actor suelto que pasa 0xB01D (ld hl,0xB011 / call 0x022A)
    0xB011: bytes.fromhex("497200 0102ff00".replace(" ", "")),
}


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
    rut = [None if v in NO_RUTINA and b[v - 0xAE00:v - 0xAE00 + 7] == NO_RUTINA[v] else v for v in rut]
    return w16(b, 0x14), t, rut


# las palabras de la cabecera de la sala: (desplazamiento, nombre, que es y quien lo lee, bytes por elemento)
CABECERA_SALA = [
    (0x00, "partes", "las partes de la sala: modo y limites (partida 0x99B4 parte_prepara)", 5),
    (0x02, "actores", "la lista de actores (partida 0x9460 entrada_n): 12 bytes, 0xFF separa las partes; "
                      "0xB400-0xB7FF va en la partida guardada (partidas 0xD12B)", 12),
    (0x04, "cambios_fijos", "los cambios del mapa que siempre corren: cuantos y 6 bytes cada uno (partida 0xA473)", 6),
    (0x06, "salidas", "las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00 salidas_mira)", 10),
    (0x08, "cambios", "los cambios del mapa por numero: 6 bytes (partida 0x96F1 cambio_entrada)", 6),
    (0x0A, "zonas", "las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho; partida 0x8A6B zonas_mira)", 6),
    (0x0C, "guiones", "la lista de guiones: la palabra 0 es la tabla de rutinas, las demas los guiones de actor "
                      "(partida 0x9AC6 guion_llama, 0x9ADA guion_actor)", 2),
    (0x0E, "tramos", "los tramos: 4 bytes (fila desde, hasta, columna desde, hasta; partida 0x955F tramo_busca)", 4),
    (0x10, "cuadros", "los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)", 2),
    (0x12, "clases", "las clases de actor: 6 bytes (partida 0x8FB7 clase)", 6),
    (0x14, "rutina", "la rutina de la sala (partida 0xA4B5: jp (hl))", 0),
    (0x16, "paletas", "las paletas de las partes: 8 bytes por parte (partida 0x9A59 parte_paleta)", 8),
]


def tabla_punteros(b, t, org=0xAE00):
    """Las palabras de la tabla t que apuntan dentro del fichero y mas alla de la propia palabra (la tabla acaba donde
    empieza lo primero que apunta)."""
    fin, r, o = org + len(b), [], t
    while o + 1 < fin and (not r or o < min(r)):
        v = w16(b, o - org)
        if not (o < v < fin):
            break
        r.append(v)
        o += 2
    return r


def refs_de_codigo(asm, org, fin):
    """{direccion: (donde, instruccion)} de las constantes de 16 bits del listado que caen en [org, fin)."""
    import re
    r, ant = {}, None
    for ln in open(asm, encoding="utf-8"):
        mm = re.match(r"^\t((?:ld|call|jp|cp)\s[^;]*?\b0?([0-9a-f]{4})h[^;]*?)\s*;([0-9a-f]{4})", ln)
        if mm and ant is not None and mm.group(1).startswith(("call", "jp")):
            que = PASA_A.get(int(mm.group(2), 16))          # a quien se lo pasa la instruccion siguiente
            if que:
                r[ant] = (r[ant][0], r[ant][1] + "; " + que)
        if re.match(r"^\t\S", ln):
            ant = None
        if mm:
            a = int(mm.group(2), 16)
            if org <= a < fin and not mm.group(1).startswith(("call", "jp")):
                r.setdefault(a, (int(mm.group(3), 16), re.sub(r"\s+", " ", mm.group(1).strip())))
                ant = a
    return r


# las rutinas a las que la sala pasa datos en HL: que son esos datos
PASA_A = {
    0x0218: "se lo pasa a 0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la sala, a 0xC208",
    0x022A: "se lo pasa a 0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes",
    0x8057: "se lo pasa a 0x8057 (partida 0xA316 suelto_junto): un actor suelto junto al jugador",
}


def sala_bloques(b, codigo=(), refs=None):
    """Los bloques de una sala: {inicio: (nombre, descripcion)} desde la cabecera y sus tablas (los guiones y los
    cuadros) y lo que nombra su codigo (refs, de refs_de_codigo), sin los tramos de codigo (codigo = [(desde,
    hasta)] del trazado). Cada bloque llega hasta el siguiente."""
    refs = refs or {}
    org, fin = 0xAE00, 0xAE00 + len(b)
    bl = {org: ("cabecera", "la cabecera de la sala: 12 palabras (CABECERA_SALA)"),
          org + 0x18: ("modos", "los modos de las partes: 5 bytes por modo (partida 0x99E0 parte_modo, lista fija 0xAE18)")}

    def pon(a, nombre, que):
        if org <= a < fin and not any(x <= a < y for x, y in codigo):
            if a not in bl:
                bl[a] = (nombre, que)
            elif que not in bl[a][1] and not bl[a][0].startswith(("rutinas", "cabecera", "modos")):
                import re                                                # el mismo sitio con otro uso: si es del
                igual = re.sub(r"\d+", "", nombre) == re.sub(r"\d+", "", bl[a][0])   # mismo tipo, solo su nombre
                bl[a] = (bl[a][0], bl[a][1] + "; tambien " + (nombre if igual else que))

    for off, nombre, que, n in CABECERA_SALA:
        a = w16(b, off)
        if a and nombre != "rutina":
            pon(a, nombre, que)
    for off, nombre, prim in ((0x08, "cambio", 0), (0x04, "cambio_fijo", 1)):
        # 6 bytes por cambio (partida 0x9764-0x976D): +0 la esquina, +2 la lista de cuadros (0x975A), +4 los datos
        # (alto, ancho y alto x ancho bloques por cuadro: 0x9733, 0x9746); los cambios fijos llevan delante cuantos
        t = w16(b, off)
        if not (org <= t < fin):
            continue
        cuantos = b[t - org] if prim else None
        o, i, tope = t + prim, 0, fin
        while o + 6 <= tope and (cuantos is None or i < cuantos):
            l2, d4 = w16(b, o + 2 - org), w16(b, o + 4 - org)
            if not (o < l2 < fin and o < d4 < fin):
                break
            pon(l2, "%s_%d_lista" % (nombre, i + 1), "la lista de cuadros del %s %d (partida 0x975A)" % (nombre, i + 1))
            pon(d4, "%s_%d_datos" % (nombre, i + 1), "alto, ancho y los cuadros (alto x ancho bloques cada uno) del "
                "%s %d (partida 0x9733, 0x9746)" % (nombre, i + 1))
            tope = min(tope, l2, d4)
            o, i = o + 6, i + 1
    g = w16(b, 0x0C)
    pon(w16(b, g - org), "rutinas", "la tabla de rutinas de la sala (primera palabra de la lista de guiones)")
    gs, t = tabla_punteros(b, g + 2), w16(b, g - org)
    if t > g:                            # la tabla de rutinas va detras de la de guiones: alli acaba esta
        gs = gs[:max(0, (t - g - 2) // 2)]
    for i, v in enumerate(gs, 1):
        pon(v, "guion_%d" % i, "el guion de actor %d (partida 0x9ADA guion_actor)" % i)
    for a, (desde, ins) in sorted(refs.items()):
        pon(a, "dato_%04X" % a, "lo nombra el codigo de la sala: %s en 0x%04X" % (ins, desde))
    c = w16(b, 0x10)
    if not any(x <= c < y for x, y in codigo):
        for i, v in enumerate(tabla_punteros(b, c), 1):
            pon(v, "cuadro_%d" % i, "las piezas del cuadro %d (partida 0x9CE8 cuadro_de)" % i)
    for x, y in codigo:                 # detras de cada tramo de codigo empieza otro bloque (o el mismo de antes)
        if y < fin and y not in bl:
            bl[y] = ("suelto_%04X" % y, "detras del codigo y sin puntero que lo nombre")
    return dict(sorted(bl.items()))


def tablas_enemigos():
    """[(disco, fichero, sector, sectores, bytes, fichas)] de las tablas de enemigos (descompresor 6); fichas =
    [(numero, DE, BC, HL)] hasta el 0 (combate 0x8333)."""
    import mapa
    ds, duen = mapa.mapa()
    f = D.ficheros(ds[1])
    r = []
    for n in (1, 2, 3):
        for k, (fl, sec, c, dest, z, _) in sorted(f.items()):
            if z != 6 or not (duen[n][sec].startswith("fichero %02X" % k) or
                              duen[n][sec] == "modulo " + nombre_enemigos(n, k)):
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


MARCA_NI = "# --- formatos.py notas: bloques de datos (no editar a mano) ---"
MARCA_NF = "# --- fin de formatos.py notas ---"
TAMANO = {nombre: n for off, nombre, que, n in CABECERA_SALA}


def notas_sala(m, b):
    """Las notas D de los bloques de datos de la sala m (bytes b): uno por bloque de sala_bloques(), sin el codigo."""
    import json
    raiz = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
    j = json.load(open(os.path.join(raiz, "work", m + ".trace.json")))
    cod = [(x, y) for k, x, y in j["blocks"] if k == "c"]
    fin = 0xAE00 + len(b)
    refs = refs_de_codigo(os.path.join(raiz, "src", "sds_%s.asm" % m), 0xAE00, fin)
    bl = sala_bloques(b, cod, refs)
    tablas = {s + 3 for s, _ in j.get("tablas", [])}       # la tabla tras el call al despachador (la nombra mkasm)
    ks = list(bl) + [fin]
    out = []
    for i, a in enumerate(ks[:-1]):
        e = ks[i + 1]
        for x, y in cod:
            if a < x < e:
                e = x
        if e <= a or a in tablas:
            continue
        nombre, que = bl[a]
        seg = b[a - 0xAE00:e - 0xAE00]
        n = TAMANO.get(nombre) or (5 if nombre == "modos" else 0)
        if nombre.endswith("_lista") and 0 in seg and seg.index(0) + 1 < len(seg):
            k = seg.index(0) + 1                    # la lista acaba en su 0; lo de detras, aparte
            out.append("D 0x%04X 0x%04X %s  %s; %d cuadros y el 0 final" % (a, a + k, nombre, que, k - 1))
            a, seg = a + k, seg[k:]
            nombre, que = "suelto_%04X" % a, "detras de una lista de cuadros y sin puntero que lo nombre"
        if nombre.startswith("suelto") and any(seg) and ("lista de cuadros" in que or seg.startswith(bytes(b"" * 3))):
            z = len(seg.rstrip(bytes(1)))
            if 0 in seg[:z + 1] and z < len(seg):
                z += 1                              # el 0 final de la ultima lista
            k = seg[:z].count(0) + (1 if seg[z - 1] else 0)
            if 0 in seg[:z]:
                out.append("D 0x%04X 0x%04X listas_%04X  %d listas de cuadros mas (cada una hasta su 0) que ningun cambio "
                           "de esta sala apunta: la biblioteca de listas va copiada en casi todas las salas" % (a, a + z, a, k))
            else:
                out.append("D 0x%04X 0x%04X listas_%04X  el principio de una lista de cuadros de la biblioteca: el cambio "
                           "de esta sala apunta a su cola, en 0x%04X" % (a, a + z, a, a + z))
            a, seg = a + z, seg[z:]
            if not seg:
                continue
        if nombre.startswith("suelto") and not any(seg):
            nombre, que = "relleno_%04X" % a, "ceros hasta 0x%04X" % e
        elif n and nombre not in ("guiones", "cuadros"):
            r = len(seg) % n
            que += "; %d bytes = %d x %d%s" % (len(seg), len(seg) // n, n,
                                               " + 0xFF (el final)" if r == 1 and seg[-1] == 0xFF else
                                               " + %d (%s)" % (r, seg[-r:].hex(" ")) if r else "")
        out.append("D 0x%04X 0x%04X %s  %s" % (a, e, nombre if not nombre[-1].isdigit() or "_" in nombre
                                                 else nombre, que))
    return out


LISTA_ENEMIGO = [
    (0, "partes", "las partes: cuantas y 8 bytes cada una (combate 0x8224 enemigo_carga, 0x82DC parte_lee)"),
    (1, "lista1", "la palabra 1 de su lista (combate 0x903D)"),
    (2, "lista2", "la palabra 2 de su lista: su primer byte (combate 0x89C7 ficha_byte_2, 0x90B9)"),
    (3, "lista3", "la palabra 3 de su lista: un byte por arma (combate 0x88D0)"),
    (4, "lista4", "la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes cada uno, palabra y 2 mas "
                  "(pagina1_d1 0x7FCA ficha_4)"),
]
DIBUJO = [
    (0, "dib0", "la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)"),
    (1, "dib1", "la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)"),
    (2, "dib2", "la tabla 2 del dibujo: una lista por +0B del enemigo (pagina1_d1 0x49D0)"),
    (3, "dib3", "la tabla 3 del dibujo: una lista por +0C del enemigo - 1 (pagina1_d1 0x48FB, 0x49E5)"),
    (4, "dib4", "la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)"),
]


def enemigos_bloques(b, fichas, codigo=(), refs=None):
    """Los bloques de una tabla de enemigos: {inicio: (nombre, descripcion)}."""
    org, fin = 0xAE00, 0xAE00 + len(b)
    bl = {org: ("fichas", "las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus sucesos, HL = su dibujo) "
                          "hasta un 0 (combate 0x8333 ficha_enemigo); %d fichas" % len(fichas))}

    def pon(a, nombre, que):
        if org <= a < fin and a not in bl and not any(x <= a < y for x, y in codigo):
            bl[a] = (nombre, que)

    for num, de, bc, hl in fichas:
        e = "e%02X_" % num
        pon(de, e + "lista", "la lista del enemigo 0x%02X: 6 palabras (combate 0x8320 ficha_palabra); la 5 es una "
                             "rutina (pagina1_d1 0x7FA4)" % num)
        if org <= de < fin - 12:
            for i, nombre, que in LISTA_ENEMIGO:
                pon(w16(b, de - org + 2 * i), e + nombre, que)
        if bc:
            pon(bc, e + "sucesos", "los sucesos del enemigo 0x%02X: byte y rutina, 3 bytes cada uno, hasta 0xFF "
                                   "(pagina1_d1 0x7F83 ficha_bc)" % num)
        pon(hl, e + "dibujo", "el dibujo del enemigo 0x%02X: 5 palabras (a 0xD6A0), +0E y +0F banderas (pagina1_d1 "
                              "0x4938, 0x4930), +10 el color (0xD685), desde +1C tablas de alto x ancho "
                              "(0x4922 ficha_mas)" % num)
        if org <= hl < fin - 10:
            for i, nombre, que in DIBUJO:
                v = w16(b, hl - org + 2 * i)
                pon(v, e + nombre, que)
                if i in (2, 3):
                    for k, v2 in enumerate(tabla_punteros(b, v), 1):
                        pon(v2, e + nombre + "_%d" % k, "la lista %d de la %s, hasta 0xFF" % (k, nombre))
    for a, (desde, ins) in sorted((refs or {}).items()):
        pon(a, "dato_%04X" % a, "lo nombra el codigo de la tabla: %s en 0x%04X" % (ins, desde))
    for x, y in codigo:
        if y < fin and y not in bl:
            bl[y] = ("suelto_%04X" % y, "detras del codigo y sin puntero que lo nombre")
    return dict(sorted(bl.items()))


def notas_enemigos(m, b, fichas):
    import json
    raiz = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
    j = json.load(open(os.path.join(raiz, "work", m + ".trace.json")))
    cod = [(x, y) for k, x, y in j["blocks"] if k == "c"]
    fin = 0xAE00 + len(b)
    refs = refs_de_codigo(os.path.join(raiz, "src", "sds_%s.asm" % m), 0xAE00, fin)
    bl = enemigos_bloques(b, fichas, cod, refs)
    tablas = {s + 3 for s, _ in j.get("tablas", [])}
    ks, out = list(bl) + [fin], []
    for i, a in enumerate(ks[:-1]):
        e = ks[i + 1]
        for x, y in cod:
            if a < x < e:
                e = x
        if e <= a or a in tablas:
            continue
        nombre, que = bl[a]
        seg = b[a - 0xAE00:e - 0xAE00]
        if nombre.startswith("suelto") and not any(seg):
            nombre, que = "relleno_%04X" % a, "ceros hasta 0x%04X" % e
        elif nombre.startswith("suelto") and es_sucesos(b, a):
            ev = sucesos(b, a)
            k = 3 * len(ev) + 1
            out.append("D 0x%04X 0x%04X sucesos_sin_ficha_%04X  una lista de sucesos (%s, hasta 0xFF) que ninguna ficha "
                       "apunta (BC = 0 en todas): su rutina no la llama nadie" % (a, a + k, a, ", ".join(
                           "%d -> 0x%04X" % x for x in ev)))
            a, seg = a + k, seg[k:]
            if not seg:
                continue
            nombre, que = "suelto_%04X" % a, "detras de una lista de sucesos y sin puntero que lo nombre"
        out.append("D 0x%04X 0x%04X %s  %s" % (a, e, nombre, que))
    return out + rutinas_enemigos(m, b, fichas)


def rutinas_enemigos(m, b, fichas):
    """Las notas L de las rutinas de una tabla de enemigos (nombre por quien la llama) y "nada" en las que son un ret."""
    org, out, hechas = 0xAE00, [], set()

    def pon(a, nombre, que):
        if org <= a < org + len(b) and a not in hechas:
            hechas.add(a)
            out.append("L 0x%04X %s  %s" % (a, nombre, que))
            if b[a - org] == 0xC9:
                out.append("C 0x%04X nada: la rutina esta vacia" % a)

    for num, de, bc, hl in fichas:
        if bc:
            for ev, a in sucesos(b, bc):
                pon(a, "e%02X_suceso_%d" % (num, ev), "El suceso %d del enemigo 0x%02X (pagina1_d1 0x7F83 ficha_bc, "
                    "lista 0x%04X)" % (ev, num, bc))
        if not org <= de < org + len(b) - 12:
            continue
        w4 = w16(b, de - org + 8)
        if org <= w4 < org + len(b):
            for i in range(b[w4 - org] & 15):
                mask, r = w16(b, w4 - org + 1 + 4 * i), w16(b, w4 - org + 3 + 4 * i)
                pon(r, "e%02X_parte_%d" % (num, i), "Al enemigo 0x%02X le dan en una parte de la mascara 0x%04X (bit 15 la "
                    "parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el "
                    "enemigo (pagina1_d1 0x7FCA, combate 0x8000)" % (num, mask))
        pon(w16(b, de - org + 10), "e%02X_herido" % num, "La palabra 5 del enemigo 0x%02X: corre cuando su suma +20 baja "
            "de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo" % num)
    return out


def es_sucesos(b, a):
    """Si en a hay una lista de sucesos (byte, direccion dentro de la tabla) hasta 0xFF."""
    o, n = a - 0xAE00, 0
    while o < len(b) and b[o] != 0xFF:
        if o + 3 > len(b) or not 0xAE00 <= w16(b, o + 1) < 0xAE00 + len(b):
            return False
        o, n = o + 3, n + 1
    return n > 0 and o < len(b)


def rutinas_sala(b):
    """Las notas L de las rutinas de una sala (nombre por quien la llama) y "nada" en las que son un ret."""
    org, out, hechas = 0xAE00, [], set()
    r14, t, rut = sala_rutinas(b)

    def pon(a, nombre, que):
        if a in hechas:
            return
        hechas.add(a)
        out.append("L 0x%04X %s  %s" % (a, nombre, que))
        if b[a - org] == 0xC9:
            out.append("C 0x%04X nada: la rutina esta vacia" % a)

    pon(r14, "sala_gancho", "La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de "
        "bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y "
        "en el area 15 (0x8B9D)")
    for i, v in [(i, v) for i, v in enumerate(rut) if v]:
        pon(v, "sala_orden_%d" % i, "La rutina %d de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E "
            "guion_llama con A = %d; la tabla 0x%04X)" % (i, i, t))
    return out


def notas():
    """Escribe las notas D de todas las salas en src/<modulo>.notes (seccion propia al principio)."""
    raiz = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src")
    for n, k, sec, c, b in salas():
        m = nombre_sala(n, k)
        ls = notas_sala(m, b) + rutinas_sala(b)
        escribe_seccion(os.path.join(raiz, m + ".notes"), ls, MARCA_NI, MARCA_NF)
        print("%-12s %3d bloques" % (m, len(ls)))
    for n, k, sec, c, b, fichas in tablas_enemigos():
        m = nombre_enemigos(n, k)
        ls = notas_enemigos(m, b, fichas)
        escribe_seccion(os.path.join(raiz, m + ".notes"), ls, MARCA_NI, MARCA_NF)
        print("%-12s %3d bloques" % (m, len(ls)))


MARCA_EI = "# --- formatos.py entradas: generado (no editar a mano) ---"
MARCA_EF = "# --- fin de formatos.py entradas ---"


def escribe_seccion(p, lineas, mi, mf):
    """Pone las lineas entre las marcas mi/mf de p (al principio la primera vez) sin tocar lo demas."""
    txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
    if mi in txt:
        txt = txt[:txt.index(mi)] + txt[txt.index(mf) + len(mf):].lstrip("\n")
    sec = mi + "\n" + "\n".join(lineas) + "\n" + mf + "\n"
    open(p, "w", encoding="utf-8", newline="\n").write(sec + txt)


def entradas():
    """Las entradas de codigo de las salas y de las tablas de enemigos con codigo, en una seccion de
    src/<modulo>.entries (lo demas del fichero, a mano o de tools/tablas_call.py, se queda)."""
    raiz = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src")
    for n, k, sec, c, b in salas():
        r14, t, rut = sala_rutinas(b)
        ls = ["0x%04X   # 0xAE14 (partida 0xA4B5)" % r14]
        ls += ["0x%04X   # rutina %d de la tabla 0x%04X (partida 0x9AC6)" % (v, i, t) for i, v in enumerate(rut) if v]
        escribe_seccion(os.path.join(raiz, nombre_sala(n, k) + ".entries"), ls, MARCA_EI, MARCA_EF)
    for n, k, sec, c, b, fichas in tablas_enemigos():
        ls = ["0x%04X   # enemigo 0x%02X, suceso %d (lista 0x%04X, pagina1_d1 0x7F83)" % (a, num, ev, bc)
              for num, de, bc, hl in fichas if bc for ev, a in sucesos(b, bc)]
        for num, de, bc, hl in fichas:            # la palabra 5 de la lista DE: una rutina (pagina1_d1 0x7FA4 ficha_5)
            if 0xAE00 <= de < 0xAE00 + len(b) - 12:
                r5 = w16(b, de - 0xAE00 + 10)
                if 0xAE00 <= r5 < 0xAE00 + len(b):
                    ls.append("0x%04X   # enemigo 0x%02X, palabra 5 de su lista (pagina1_d1 0x7FA4 ficha_5: jp (hl))" % (r5, num))
                w4 = w16(b, de - 0xAE00 + 8)           # palabra 4: cuantas (nibble bajo) y (mascara, rutina)
                if 0xAE00 <= w4 < 0xAE00 + len(b):
                    o = w4 - 0xAE00
                    for i in range(b[o] & 15):
                        r = w16(b, o + 3 + 4 * i)
                        if 0xAE00 <= r < 0xAE00 + len(b):
                            ls.append("0x%04X   # enemigo 0x%02X, rutina %d de la palabra 4 (mascara de partes; "
                                      "pagina1_d1 0x7FCA, combate 0x801C: jp (hl))" % (r, num, i))
        if ls:
            escribe_seccion(os.path.join(raiz, nombre_enemigos(n, k) + ".entries"), ls, MARCA_EI, MARCA_EF)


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


CURVAS, CURVAS_FIN = 0x988A, 0x9A5C        # combate: la tabla de 16 (+1) palabras y los puntos detras


def curvas():
    """Las curvas del combate (combate 0x97D1 funcion, orden 5 del interprete 0x9525): [(direccion, [(x, y)])] con
    x e y en 1/256 con signo; la x 0x8000 acaba. 16 por la tabla 0x988A (la orden 5 da el numero en un nibble,
    0x94A2) y una 17 (0x9A10) que solo nombra la palabra de detras de la tabla."""
    b = open(os.path.join(D.RAIZ, "work", "combate.bin"), "rb").read()
    org = 0x8000

    def pal(a):
        v = b[a - org] | b[a - org + 1] << 8
        return v - 0x10000 if v & 0x8000 else v
    out = []
    for i in range(17):
        a = pal(CURVAS + 2 * i) & 0xFFFF
        p, pts = a, []
        while pal(p) != -0x8000:
            pts.append((pal(p), pal(p + 2)))
            p += 4
        out.append((a, pts))
    return out


def curva_valor(pts, x):
    """El valor como combate 0x97E5 curva_busca + 0x985E interpola (en 1/256): antes del primer punto, su y; pasado
    el ultimo, la y del ultimo; entre dos, la recta."""
    if x < pts[0][0]:
        return pts[0][1]
    for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
        if x0 <= x < x1:
            return y0 if y0 == y1 else y0 + (y1 - y0) * (x - x0) / (x1 - x0)
    return pts[-1][1]


PREMIOS, PARADAS = 0x6605, 0x6805           # ev74 (la tragaperras, en 0x6000)


def premios():
    """ev74 0x65E1: el premio por moneda de las tres figuras de en medio = el byte 0x6605 + f1 x 64 + f2 x 8 + f3.
    Devuelve (tabla de 512, tres iguales [8], dos iguales [8]) con la regla sacada de la propia tabla: tres figuras
    iguales pagan trio[f], dos iguales pareja[f] y ninguna igual, 0."""
    b = open(os.path.join(D.RAIZ, "work", "ev74.bin"), "rb").read()
    t = b[PREMIOS - 0x6000:PREMIOS - 0x6000 + 512]
    trio = [t[f * 73] for f in range(8)]
    pareja = [t[f * 64 + f * 8 + (f + 1) % 8] for f in range(8)]
    return t, trio, pareja


def premio_regla(trio, pareja, f1, f2, f3):
    if f1 == f2 == f3:
        return trio[f1]
    for a, b_ in ((f1, f2), (f1, f3), (f2, f3)):
        if a == b_:
            return pareja[a]
    return 0


def paradas():
    """ev74 0x6805: las 16 jugadas amanadas (ev74 0x64D1): las tres figuras de parada de cada una."""
    b = open(os.path.join(D.RAIZ, "work", "ev74.bin"), "rb").read()
    return [tuple(b[PARADAS - 0x6000 + 3 * i:PARADAS - 0x6000 + 3 * i + 3]) for i in range(16)]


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
    elif len(sys.argv) > 1 and sys.argv[1] == "notas":
        notas()
    elif len(sys.argv) > 1 and sys.argv[1] == "modulos":
        for n, k, sec, c, b in salas():
            m = nombre_sala(n, k)
            print('    "%s": (%d, 0x%03X, %d, 0xAE00, "%s", "fichero 0x%02X del disco %d: sala (destino 0xAE00, banderas 0x40)"),'
                  % (m, n, sec, c, m, k, n))
        for n, k, sec, c, b, fichas in tablas_enemigos():
            if fichas:                            # todas: la palabra 5 de cada ficha es una rutina
                m = nombre_enemigos(n, k)
                print('    "%s": (%d, 0x%03X, %d, 0xAE00, "%s", "fichero 0x%02X del disco %d: tabla de enemigos con codigo '
                      '(descompresor 6: a la VRAM 0x19E00, en el combate 0xAE00)"),' % (m, n, sec, c, m, k, n))
    elif len(sys.argv) > 1 and sys.argv[1] == "curvas":
        for i, (a, pts) in enumerate(curvas()):
            print("  %2d 0x%04X %s" % (i, a, " ".join("(%g, %g)" % (x / 256, y / 256) for x, y in pts)))
    elif len(sys.argv) > 1 and sys.argv[1] == "premios":
        t, trio, pareja = premios()
        print("tres iguales:", trio, " dos iguales:", pareja)
        print("amanadas:", " ".join("%d%d%d" % p for p in paradas()))
    elif len(sys.argv) > 1 and sys.argv[1] == "mapas":
        for n, k, filas, fin, s in mapas():
            print("  d%d f%02X  fin %5d  bloques distintos %3d  detras: %s"
                  % (n, k, fin, len(set(b"".join(filas))), s))
    else:
        resumen()
