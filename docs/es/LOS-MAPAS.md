# Los mapas

Cada &aacute;rea de SD Snatcher es un **mapa de 128 x 128 bloques** (un fichero con el descompresor 1, que la
partida deja en 0x4000) y cada bloque es un recuadro de **8 x 8 puntos** de la **hoja de bloques**: la p&aacute;gina
2 de la VRAM (SCREEN 5, 16 colores). La partida pinta la pantalla copiando los bloques con la orden HMMM del VDP
(partida 0x82F5): el bloque A est&aacute; en la hoja en x = (A y 0x1F) x 8, y = (A y 0xE0) / 4 (motor 0x332C).

Al entrar en un &aacute;rea (la variable 0xC1A2) la partida carga su lista de ficheros (0xA3D6, tabla 0xA3E2): el
mapa, la hoja, la sala (el fichero que va a 0xAE00) y lo dem&aacute;s. La sala parte el mapa en **partes**: 5 bytes
cada una, con el modo y sus l&iacute;mites (partida 0x99B4). El modo elige la paleta -11 colores fijos de la partida
(0x9A85), 4 de la sala y el 15- y puede pedir **su propia lista de ficheros** al entrar (partida 0xA418): as&iacute;
los interiores traen otra hoja. Lo que no cae en ninguna parte no se ve nunca, y aqu&iacute; queda en negro. Los
actores (personas, coches, puertas que se abren) no est&aacute;n en el mapa: los pone la partida encima.

**Cotejado con el juego.** Debajo de cada mapa est&aacute; la pantalla que pinta el juego en cada parte: el juego
corriendo en `tools/sds_run.py`, llevado a esa &aacute;rea como lo hace una salida de sala (partida 0x9778: 0xC1BB = 1,
0xC1BD = la entrada de llegada, 0xC1BE = el &aacute;rea), por una entrada de cada parte (`tools/fotos_zonas.py`). En
las 87 partes fotografiadas, la hoja de bloques de la VRAM es igual byte a byte a la que se usa aqu&iacute; para
pintar esa parte y la paleta del VDP es la misma. La sala *n* de [los textos](LOS-TEXTOS.html) es la del &aacute;rea
*n* (0xC0C2 = 0xC1A2 en todas las fotos). Las &aacute;reas 0x10 y 0x16 no tienen lista (su puntero es 0).


## &Aacute;rea 0x00

Disco 1. Mapa 0x10, hoja 0x11, sala 0x30: 128 x 54 bloques, 3 partes. Textos: [sala 0x00](LOS-TEXTOS-1.html#sala-00).

![zona_d1_10_30.png](../imagenes/mapas/zona_d1_10_30.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a00_e00.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure></div>

## &Aacute;rea 0x01

Disco 1. Mapa 0x13, hoja 0x14, sala 0x31: 64 x 36 bloques, 1 parte. Textos: [sala 0x01](LOS-TEXTOS-1.html#sala-01).

![zona_d1_13_31.png](../imagenes/mapas/zona_d1_13_31.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a01_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure></div>

## &Aacute;rea 0x02

Disco 1. Mapa 0x15, hoja 0x16, sala 0x32: 128 x 90 bloques, 2 partes, 2 con su propia lista. Textos: [sala 0x02](LOS-TEXTOS-1.html#sala-02).

![zona_d1_15_32.png](../imagenes/mapas/zona_d1_15_32.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a02_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a02_e02.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x03

Disco 1. Mapa 0x19, hoja 0x1A, sala 0x33: 120 x 36 bloques, 5 partes. Textos: [sala 0x03](LOS-TEXTOS-1.html#sala-03).

![zona_d1_19_33.png](../imagenes/mapas/zona_d1_19_33.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a03_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a03_e02.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a03_e06.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a03_e08.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a03_e09.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure></div>

## &Aacute;rea 0x04

Disco 1. Mapa 0x17, hoja 0x18, sala 0x34: 60 x 18 bloques, 2 partes. Textos: [sala 0x04](LOS-TEXTOS-1.html#sala-04).

![zona_d1_17_34.png](../imagenes/mapas/zona_d1_17_34.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a04_e02.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a04_e00.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x05

Disco 2. Mapa 0x1B, hoja 0x1C, sala 0x35: 126 x 126 bloques, 6 partes, 6 con su propia lista. Textos: [sala 0x05](LOS-TEXTOS-2.html#sala-05).

![zona_d2_1B_35.png](../imagenes/mapas/zona_d2_1B_35.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a05_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a05_e05.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a05_e06.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a05_e07.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a05_e08.png" alt="parte 5" width="256"><figcaption>parte 5</figcaption></figure></div>

## &Aacute;rea 0x06

Disco 2. Mapa 0x25, hoja 0x23, sala 0x36: 41 x 26 bloques, 1 parte. Textos: [sala 0x06](LOS-TEXTOS-2.html#sala-06).

![zona_d2_25_36.png](../imagenes/mapas/zona_d2_25_36.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a06_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure></div>

## &Aacute;rea 0x07

Disco 2. Mapa 0x2C, hoja 0x2D, sala 0x37: 128 x 120 bloques, 4 partes, 4 con su propia lista. Textos: [sala 0x07](LOS-TEXTOS-2.html#sala-07).

![zona_d2_2C_37.png](../imagenes/mapas/zona_d2_2C_37.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a07_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a07_e04.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a07_e09.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a07_e0C.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure></div>

## &Aacute;rea 0x08

Disco 2. Mapa 0x27, hoja 0x26, sala 0x38: 126 x 128 bloques, 2 partes. Textos: [sala 0x08](LOS-TEXTOS-2.html#sala-08).

![zona_d2_27_38.png](../imagenes/mapas/zona_d2_27_38.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a08_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a08_e04.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x09

Disco 2. Mapa 0x3C, hoja 0x3D, sala 0x39: 128 x 120 bloques, 7 partes, 7 con su propia lista. Textos: [sala 0x09](LOS-TEXTOS-2.html#sala-09).

![zona_d2_3C_39.png](../imagenes/mapas/zona_d2_3C_39.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a09_e03.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a09_e06.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a09_e07.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a09_e0A.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a09_e0C.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a09_e00.png" alt="parte 5" width="256"><figcaption>parte 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a09_e09.png" alt="parte 6" width="256"><figcaption>parte 6</figcaption></figure></div>

## &Aacute;rea 0x0A

Disco 2. Mapa 0x29, hoja 0x2A, sala 0x3A: 102 x 84 bloques, 4 partes, 4 con su propia lista. Textos: [sala 0x0A](LOS-TEXTOS-2.html#sala-0a).

![zona_d2_29_3A.png](../imagenes/mapas/zona_d2_29_3A.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0A_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0A_e03.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0A_e04.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0A_e06.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure></div>

## &Aacute;rea 0x0B

Disco 1. Mapa 0x2E, hoja 0x2F, sala 0x3B: 60 x 18 bloques, 2 partes. Textos: [sala 0x0B](LOS-TEXTOS-1.html#sala-0b).

![zona_d1_2E_3B.png](../imagenes/mapas/zona_d1_2E_3B.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0B_e00.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x0C

Disco 2. Mapa 0x40, hoja 0x41, sala 0x43: 128 x 128 bloques, 9 partes, 9 con su propia lista. Textos: [sala 0x0C](LOS-TEXTOS-2.html#sala-0c).

![zona_d2_40_43.png](../imagenes/mapas/zona_d2_40_43.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e03.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e07.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e0E.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e10.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e12.png" alt="parte 5" width="256"><figcaption>parte 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e13.png" alt="parte 6" width="256"><figcaption>parte 6</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e14.png" alt="parte 7" width="256"><figcaption>parte 7</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0C_e15.png" alt="parte 8" width="256"><figcaption>parte 8</figcaption></figure></div>

## &Aacute;rea 0x0D

Disco 1. Mapa 0x44, hoja 0x45, sala 0x46: 128 x 114 bloques, 6 partes, 6 con su propia lista. Textos: [sala 0x0D](LOS-TEXTOS-1.html#sala-0d).

![zona_d1_44_46.png](../imagenes/mapas/zona_d1_44_46.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0D_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0D_e01.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0D_e05.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0D_e07.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0D_e08.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0D_e03.png" alt="parte 5" width="256"><figcaption>parte 5</figcaption></figure></div>

## &Aacute;rea 0x0E

Disco 2. Mapa 0x47, hoja 0x48, sala 0x49: 80 x 80 bloques, 2 partes. Textos: [sala 0x0E](LOS-TEXTOS-2.html#sala-0e).

![zona_d2_47_49.png](../imagenes/mapas/zona_d2_47_49.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0E_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0E_e03.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x0F

Disco 3. Mapa 0x4A, hoja 0x4B, sala 0x4D: 128 x 76 bloques, 1 parte. Textos: [sala 0x0F](LOS-TEXTOS-3.html#sala-0f).

![zona_d3_4A_4D.png](../imagenes/mapas/zona_d3_4A_4D.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a0F_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure></div>

## &Aacute;rea 0x11

Disco 3. Mapa 0x52, hoja 0x53, sala 0x54: 91 x 54 bloques, 3 partes. Textos: [sala 0x11](LOS-TEXTOS-3.html#sala-11).

![zona_d3_52_54.png](../imagenes/mapas/zona_d3_52_54.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a11_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure></div>

## &Aacute;rea 0x12

Disco 3. Mapa 0x77, hoja 0x78, sala 0x79: 92 x 70 bloques, 2 partes. Textos: [sala 0x10](LOS-TEXTOS-3.html#sala-10).

![zona_d3_77_79.png](../imagenes/mapas/zona_d3_77_79.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a12_e00.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x13

Disco 3. Mapa 0x5A, hoja 0x5B, sala 0x5C: 126 x 120 bloques, 2 partes, 2 con su propia lista. Textos: [sala 0x13](LOS-TEXTOS-3.html#sala-13).

![zona_d3_5A_5C.png](../imagenes/mapas/zona_d3_5A_5C.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a13_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a13_e02.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x14

Disco 3. Mapa 0x60, hoja 0x61, sala 0x62: 128 x 106 bloques, 6 partes. Textos: [sala 0x14](LOS-TEXTOS-3.html#sala-14).

![zona_d3_60_62.png](../imagenes/mapas/zona_d3_60_62.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a14_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a14_e04.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a14_e0B.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a14_e10.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a14_e12.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a14_e14.png" alt="parte 5" width="256"><figcaption>parte 5</figcaption></figure></div>

## &Aacute;rea 0x15

Disco 3. Mapa 0x63, hoja 0x64, sala 0x66: 128 x 120 bloques, 10 partes, 10 con su propia lista. Textos: [sala 0x15](LOS-TEXTOS-3.html#sala-15).

![zona_d3_63_66.png](../imagenes/mapas/zona_d3_63_66.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e02.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e05.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e14.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e08.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e0D.png" alt="parte 5" width="256"><figcaption>parte 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e10.png" alt="parte 6" width="256"><figcaption>parte 6</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e12.png" alt="parte 7" width="256"><figcaption>parte 7</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a15_e01.png" alt="parte 8" width="256"><figcaption>parte 8</figcaption></figure></div>

## &Aacute;rea 0x17

Disco 1. Mapa 0x8C, hoja 0x8D, sala 0x8E: 128 x 70 bloques, 4 partes. Textos: [sala 0x17](LOS-TEXTOS-1.html#sala-17).

![zona_d1_8C_8E.png](../imagenes/mapas/zona_d1_8C_8E.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a17_e05.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a17_e02.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a17_e00.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a17_e04.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure></div>

## &Aacute;rea 0x18

Disco 2. Mapa 0x47, hoja 0x48, sala 0xB9: 128 x 128 bloques, 8 partes. Textos: [sala 0x18](LOS-TEXTOS-2.html#sala-18).

![zona_d2_47_B9.png](../imagenes/mapas/zona_d2_47_B9.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e02.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e05.png" alt="parte 2" width="256"><figcaption>parte 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e07.png" alt="parte 3" width="256"><figcaption>parte 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e0C.png" alt="parte 4" width="256"><figcaption>parte 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e0E.png" alt="parte 5" width="256"><figcaption>parte 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e09.png" alt="parte 6" width="256"><figcaption>parte 6</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a18_e0A.png" alt="parte 7" width="256"><figcaption>parte 7</figcaption></figure></div>

## &Aacute;rea 0x19

Disco 3. Mapa 0x4A, hoja 0x4C, sala 0x4E: 110 x 52 bloques, 2 partes. Textos: [sala 0x19](LOS-TEXTOS-3.html#sala-19).

![zona_d3_4A_4E.png](../imagenes/mapas/zona_d3_4A_4E.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a19_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a19_e03.png" alt="parte 1" width="256"><figcaption>parte 1</figcaption></figure></div>

## &Aacute;rea 0x1A

Disco 3. Mapa 0x5A, hoja 0x5B, sala 0x71: 96 x 66 bloques, 1 parte. Textos: [sala 0x1A](LOS-TEXTOS-3.html#sala-1a).

![zona_d3_5A_71.png](../imagenes/mapas/zona_d3_5A_71.png)

Lo que pinta el juego al entrar en cada parte:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="../imagenes/mapas/juego/a1A_e00.png" alt="parte 0" width="256"><figcaption>parte 0</figcaption></figure></div>
