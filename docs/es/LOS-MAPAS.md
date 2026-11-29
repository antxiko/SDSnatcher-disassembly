# Los mapas

Cada zona de SD Snatcher es un **mapa de 128 x 128 bloques** (un fichero con el descompresor 1, que la partida
deja en 0x4000) y cada bloque es un recuadro de **8 x 8 puntos** de la **hoja de bloques**: la p&aacute;gina 2 de
la VRAM (SCREEN 5, 16 colores), adonde la carga un gr&aacute;fico de la zona. La partida pinta la pantalla
copiando los bloques con la orden HMMM del VDP (partida 0x82F5): el bloque A est&aacute; en la hoja en
x = (A y 0x1F) x 8, y = (A y 0xE0) / 4 (motor 0x332C).

La sala (el fichero que va a 0xAE00) parte el mapa en **partes**: 5 bytes cada una, con el modo y sus
l&iacute;mites (partida 0x99B4). El modo elige la paleta -11 colores fijos de la partida (0x9A85), 4 de la sala y
el 15- y puede pedir **su propio grupo de ficheros** al entrar (partida 0xA418): as&iacute; los interiores traen
otra hoja de bloques. Lo que no cae en ninguna parte no se ve nunca, y aqu&iacute; queda en negro. Los actores
(personas, coches, puertas que se abren) no est&aacute;n en el mapa: los pone la partida encima.

Estos mapas se pintan **desde los discos** con esas reglas (tools/mapas_web.py), y est&aacute;n **cotejados con
el juego en marcha** (tests/test_mapas.py): en una partida en la zona del disco 1 con el mapa 0x19, la hoja de la
VRAM es igual byte a byte a la del disco, la paleta del VDP es la calculada y, de los 540 bloques de la pantalla,
536 son iguales punto a punto; los otros 4 son los que tapa Gillian. Hay 24 combinaciones de mapa, hoja y
sala en 21 mapas: un mismo mapa puede ir con otra hoja u otra sala.


## Disco 1

Disco 1, mapa 0x10 con la hoja 0x11 y la sala 0x30: una calle con el edificio de JUNKER y un pasillo. 128 x 54 bloques, 3 partes.

![una calle con el edificio de JUNKER y un pasillo](../imagenes/mapas/zona_d1_10_30.png)

Disco 1, mapa 0x13 con la hoja 0x14 y la sala 0x31: una nave con maquinaria. 64 x 36 bloques, 1 partes.

![una nave con maquinaria](../imagenes/mapas/zona_d1_13_31.png)

Disco 1, mapa 0x15 con la hoja 0x16 y la sala 0x32: un laberinto de pasillos. 128 x 90 bloques, 2 partes, 2 de ellas con su propio grupo.

![un laberinto de pasillos](../imagenes/mapas/zona_d1_15_32.png)

Disco 1, mapa 0x17 con la hoja 0x18 y la sala 0x34: dos salas. 60 x 18 bloques, 2 partes.

![dos salas](../imagenes/mapas/zona_d1_17_34.png)

Disco 1, mapa 0x19 con la hoja 0x1A y la sala 0x33: cinco salas peque&ntilde;as. 120 x 36 bloques, 5 partes.

![cinco salas peque&ntilde;as](../imagenes/mapas/zona_d1_19_33.png)

Disco 1, mapa 0x2E con la hoja 0x2F y la sala 0x3B: una sala y una fachada con fuente. 60 x 18 bloques, 2 partes.

![una sala y una fachada con fuente](../imagenes/mapas/zona_d1_2E_3B.png)

Disco 1, mapa 0x44 con la hoja 0x45 y la sala 0x46: una cueva. 128 x 114 bloques, 6 partes, 6 de ellas con su propio grupo.

![una cueva](../imagenes/mapas/zona_d1_44_46.png)

Disco 1, mapa 0x8C con la hoja 0x8D y la sala 0x8E: un almac&eacute;n y sus pasillos. 128 x 70 bloques, 4 partes. El mapa no va en ning&uacute;n grupo: su hoja y su sala son los ficheros de al lado (0x8D y 0x8E), una suposici&oacute;n sin cotejar.

![un almac&eacute;n y sus pasillos](../imagenes/mapas/zona_d1_8C_8E.png)

## Disco 2

Disco 2, mapa 0x1B con la hoja 0x1C y la sala 0x35: la ciudad: aparcamientos, un cine, tiendas y un bar. 126 x 126 bloques, 6 partes, 6 de ellas con su propio grupo.

![la ciudad: aparcamientos, un cine, tiendas y un bar](../imagenes/mapas/zona_d2_1B_35.png)

Disco 2, mapa 0x25 con la hoja 0x23 y la sala 0x36: un local con escenario. 41 x 26 bloques, 1 partes.

![un local con escenario](../imagenes/mapas/zona_d2_25_36.png)

Disco 2, mapa 0x27 con la hoja 0x26 y la sala 0x38: un laberinto de pasillos. 126 x 128 bloques, 2 partes.

![un laberinto de pasillos](../imagenes/mapas/zona_d2_27_38.png)

Disco 2, mapa 0x29 con la hoja 0x2A y la sala 0x3A: otro barrio de la ciudad y tres interiores. 102 x 84 bloques, 4 partes, 4 de ellas con su propio grupo.

![otro barrio de la ciudad y tres interiores](../imagenes/mapas/zona_d2_29_3A.png)

Disco 2, mapa 0x2C con la hoja 0x2D y la sala 0x37: oficinas. 128 x 120 bloques, 4 partes, 4 de ellas con su propio grupo.

![oficinas](../imagenes/mapas/zona_d2_2C_37.png)

Disco 2, mapa 0x3C con la hoja 0x3D y la sala 0x39: un laboratorio con c&aacute;psulas y una calle. 128 x 120 bloques, 7 partes, 7 de ellas con su propio grupo.

![un laboratorio con c&aacute;psulas y una calle](../imagenes/mapas/zona_d2_3C_39.png)

Disco 2, mapa 0x40 con la hoja 0x41 y la sala 0x43: una cueva y un poblado. 128 x 128 bloques, 9 partes, 9 de ellas con su propio grupo.

![una cueva y un poblado](../imagenes/mapas/zona_d2_40_43.png)

Disco 2, mapa 0x47 con la hoja 0x48 y la sala 0x49: pasillos naranjas. 80 x 80 bloques, 2 partes.

![pasillos naranjas](../imagenes/mapas/zona_d2_47_49.png)

Disco 2, mapa 0x47 con la hoja 0x48 y la sala 0xB9: el mismo mapa con otra sala: otras partes. 128 x 128 bloques, 8 partes.

![el mismo mapa con otra sala: otras partes](../imagenes/mapas/zona_d2_47_B9.png)

## Disco 3

Disco 3, mapa 0x4A con la hoja 0x4B y la sala 0x4D: un parque con un r&iacute;o. 128 x 76 bloques, 1 partes.

![un parque con un r&iacute;o](../imagenes/mapas/zona_d3_4A_4D.png)

Disco 3, mapa 0x4A con la hoja 0x4C y la sala 0x4E: el mismo mapa con otra hoja: un castillo. 110 x 52 bloques, 2 partes.

![el mismo mapa con otra hoja: un castillo](../imagenes/mapas/zona_d3_4A_4E.png)

Disco 3, mapa 0x52 con la hoja 0x53 y la sala 0x54: un pasillo y dos salas. 91 x 54 bloques, 3 partes.

![un pasillo y dos salas](../imagenes/mapas/zona_d3_52_54.png)

Disco 3, mapa 0x5A con la hoja 0x5B y la sala 0x5C: una f&aacute;brica. 126 x 120 bloques, 2 partes, 2 de ellas con su propio grupo.

![una f&aacute;brica](../imagenes/mapas/zona_d3_5A_5C.png)

Disco 3, mapa 0x5A con la hoja 0x5B y la sala 0x71: la f&aacute;brica con otra sala. 96 x 66 bloques, 1 partes.

![la f&aacute;brica con otra sala](../imagenes/mapas/zona_d3_5A_71.png)

Disco 3, mapa 0x60 con la hoja 0x61 y la sala 0x62: tres suelos de cristal, cada uno con su paleta, y un almac&eacute;n. 128 x 106 bloques, 6 partes.

![tres suelos de cristal, cada uno con su paleta, y un almac&eacute;n](../imagenes/mapas/zona_d3_60_62.png)

Disco 3, mapa 0x63 con la hoja 0x64 y la sala 0x66: una planta con agua y tuber&iacute;as. 128 x 120 bloques, 10 partes, 10 de ellas con su propio grupo.

![una planta con agua y tuber&iacute;as](../imagenes/mapas/zona_d3_63_66.png)
