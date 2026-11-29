# Los objetos

Gillian lleva 35 objetos posibles, numerados 0x00-0x22, cada uno con 8 bytes en 0xC3A0 + n x 8 (+0 si lo tiene,
+1/+2 su cuenta: balas o unidades, +3/+4 los usos del arma y +6 su manejo, que sube con la curva 3 del combate):
**12 armas** (GUN, tres casillas en 0xC150), **10 opciones** (OPTION, tres casillas en 0xC155), **3 drogas** y
**10 pruebas**. Todo lo que dicen las tablas de abajo est&aacute; en el **sector 0x7F del disco 1**: los nombres,
los precios, lo que se puede llevar, el RANK que pide cada arma y el precio de las balas; el juego lo deja en la
VRAM y lo copia a la RAM cada vez que mira un valor (motor 0x358E). Los iconos son los de la p&aacute;gina 3 de la
VRAM, en el sitio que dice ese mismo sector.

La **armer&iacute;a** (acontecimiento 0x3F) vende las armas 0x01-0x0B y las 10 opciones y solo deja comprar un arma
con el RANK que pide, y tiene un recargo: con la variable 0x11A0 puesta, cada precio sube 20, o 25 con la 0x1125
(ev3F 0x63CA). La **tienda** (0x92) cura y vende drogas, balas y objetos. El BLASTER, el arma 0x00,
no se vende: es la de partida.

## Las armas
|  | Arma | Precio | RANK | Balas al comprarla | 10 balas | M&aacute;ximo | Partes que toca |
|---|---|---|---|---|---|---|---|
| ![BLASTER](../imagenes/objetos/objeto_00.png) | 0x00 BLASTER | no se vende | 0 | 100 | 5 | 999 | 1 x 1 |
| ![STINGRAY](../imagenes/objetos/objeto_01.png) | 0x01 STINGRAY | 1.000 | 1 | 90 | 10 | 999 | 1 x 1 |
| ![F-BALL](../imagenes/objetos/objeto_02.png) | 0x02 F-BALL | 2.000 | 3 | 85 | 15 | 999 | 1 x 1 |
| ![K-SPRINT](../imagenes/objetos/objeto_03.png) | 0x03 K-SPRINT | 3.000 | 6 | 80 | 20 | 999 | 1 x 1 |
| ![S-STORM](../imagenes/objetos/objeto_04.png) | 0x04 S-STORM | 4.000 | 10 | 75 | 25 | 999 | 2 x 2 |
| ![B-HAWK](../imagenes/objetos/objeto_05.png) | 0x05 B-HAWK | 5.000 | 14 | 70 | 30 | 999 | 1 x 1 |
| ![G-HOUND](../imagenes/objetos/objeto_06.png) | 0x06 G-HOUND | 6.500 | 18 | 65 | 35 | 999 | 2 x 2 |
| ![I-CEPTER](../imagenes/objetos/objeto_07.png) | 0x07 I-CEPTER | 8.000 | 21 | 60 | 40 | 999 | 2 x 2 |
| ![S-GRADE](../imagenes/objetos/objeto_08.png) | 0x08 S-GRADE | 10.000 | 24 | 55 | 50 | 999 | 2 x 3 |
| ![M-MAXIM](../imagenes/objetos/objeto_09.png) | 0x09 M-MAXIM | 12.000 | 26 | 50 | 60 | 999 | 3 x 2 |
| ![N-POINT](../imagenes/objetos/objeto_0A.png) | 0x0A N-POINT | 15.000 | 28 | 45 | 70 | 999 | 1 x 1 |
| ![EXPRESS](../imagenes/objetos/objeto_0B.png) | 0x0B EXPRESS | 15.000 | 30 | 40 | 80 | 999 | 3 x 3 |

## Las opciones
|  | Objeto | Precio | M&aacute;ximo |
|---|---|---|---|
| ![S-BOMB](../imagenes/objetos/objeto_0C.png) | 0x0C S-BOMB | 100 | 99 |
| ![D-BALL](../imagenes/objetos/objeto_0D.png) | 0x0D D-BALL | 500 | 50 |
| ![RANCHER](../imagenes/objetos/objeto_0E.png) | 0x0E RANCHER | 900 | 20 |
| ![T-BASTER](../imagenes/objetos/objeto_0F.png) | 0x0F T-BASTER | 5 | 50 |
| ![G-MINE](../imagenes/objetos/objeto_10.png) | 0x10 G-MINE | 10 | 50 |
| ![COMET](../imagenes/objetos/objeto_11.png) | 0x11 COMET | 20 | 50 |
| ![CHAFF](../imagenes/objetos/objeto_12.png) | 0x12 CHAFF | 30 | 30 |
| ![MILKYWAY](../imagenes/objetos/objeto_13.png) | 0x13 MILKYWAY | 50 | 30 |
| ![C-KILLER](../imagenes/objetos/objeto_14.png) | 0x14 C-KILLER | 50 | 50 |
| ![FLAIR](../imagenes/objetos/objeto_15.png) | 0x15 FLAIR | 25 | 50 |

## Las drogas
|  | Objeto | Precio | M&aacute;ximo |
|---|---|---|---|
| ![JUNKERS](../imagenes/objetos/objeto_16.png) | 0x16 JUNKERS | 50 | 99 |
| ![NEWTRIZ](../imagenes/objetos/objeto_17.png) | 0x17 NEWTRIZ | 50 | 99 |
| ![JYRO](../imagenes/objetos/objeto_18.png) | 0x18 JYRO | 50 | 99 |

## Las pruebas
|  | Objeto | Precio | M&aacute;ximo |
|---|---|---|---|
| ![](../imagenes/objetos/objeto_19.png) | 0x19 prueba 0x19 | - | 1 |
| ![](../imagenes/objetos/objeto_1A.png) | 0x1A prueba 0x1A | 500 | 1 |
| ![](../imagenes/objetos/objeto_1B.png) | 0x1B prueba 0x1B | - | 1 |
| ![](../imagenes/objetos/objeto_1C.png) | 0x1C prueba 0x1C | 200 | 1 |
| ![](../imagenes/objetos/objeto_1D.png) | 0x1D prueba 0x1D | - | 1 |
| ![](../imagenes/objetos/objeto_1E.png) | 0x1E prueba 0x1E | 65.535 | 1 |
| ![](../imagenes/objetos/objeto_1F.png) | 0x1F prueba 0x1F | - | 1 |
| ![](../imagenes/objetos/objeto_20.png) | 0x20 prueba 0x20 | - | 1 |
| ![](../imagenes/objetos/objeto_21.png) | 0x21 prueba 0x21 | - | 1 |
| ![](../imagenes/objetos/objeto_22.png) | 0x22 prueba 0x22 | - | 1 |
