# Los enemigos

Cada enemigo tiene su n&uacute;mero (la variable 0xCE56 lo pide) y su ficha en una de las 25 **tablas de
enemigos** de los discos (descompresor 6, a la VRAM 0x19E00, y de ah&iacute; a 0xAE00 al entrar en el combate).
Cada GIF es **un turno jugado por el c&oacute;digo del combate** en `tools/sds_run.py` (`tools/enemigos_web.py`):
la partida entra en el combate con ese enemigo, Gillian elige ATTACK y el BLASTER, lleva la mira al centro del
enemigo y dispara, y el enemigo responde; 6 segundos desde que empieza el combate.

Lo forzado: la partida de la que se parte es de antes de tener arma, as&iacute; que se le da el BLASTER con 200
balas como hace el juego al d&aacute;rselo (sds_partida 0xA621). Gillian est&aacute; en el **nivel 1** (vida 16, STR
4, DEF 2, SPD 4): contra casi todos el tiro no les quita vida, y muchos lo dejan a 0 en ese turno. Las cifras son
las del registro del enemigo (0xC820: vida, SPD, ACC, DEF, STR) al empezar el combate, las mismas que el panel ENE.
Sin GIF: el **0x35** (su tabla, el fichero 0x90 del disco 1, no va en ning&uacute;n grupo) y los **0x45, 0x46 y
0x47** (de la tabla 0xD2 del disco 3), con los que el combate no empieza desde esta partida.

## Disco 1

|  | Enemigo | Vida | STR | DEF | SPD | ACC | En el turno |
|---|---|---|---|---|---|---|---|
| ![0x01](../imagenes/enemigos/enemigo_01.gif) | 0x01 | 10 | 3 | 2 | 4 | 4 | vida 10 &rarr; 7; Gillian 16 &rarr; 16 |
| ![0x02](../imagenes/enemigos/enemigo_02.gif) | 0x02 | 19 | 5 | 3 | 6 | 6 | vida 19 &rarr; 18; Gillian 16 &rarr; 13 |
| ![0x03](../imagenes/enemigos/enemigo_03.gif) | 0x03 | 14 | 10 | 2 | 8 | 14 | vida 14 &rarr; 14; Gillian 16 &rarr; 8 |
| ![0x04](../imagenes/enemigos/enemigo_04.gif) | 0x04 | 20 | 6 | 4 | 16 | 14 | vida 20 &rarr; 20; Gillian 16 &rarr; 16 |
| ![0x05](../imagenes/enemigos/enemigo_05.gif) | 0x05 | 27 | 12 | 6 | 15 | 14 | vida 27 &rarr; 27; Gillian 16 &rarr; 5 |
| ![0x06](../imagenes/enemigos/enemigo_06.gif) | 0x06 | 28 | 13 | 6 | 14 | 12 | vida 28 &rarr; 28; Gillian 16 &rarr; 5 |
| ![0x07](../imagenes/enemigos/enemigo_07.gif) | 0x07 | 34 | 18 | 5 | 16 | 17 | vida 34 &rarr; 34; Gillian 16 &rarr; 0 |
| ![0x08](../imagenes/enemigos/enemigo_08.gif) | 0x08 | 36 | 19 | 6 | 20 | 21 | vida 36 &rarr; 36; Gillian 16 &rarr; 0 |
| ![0x09](../imagenes/enemigos/enemigo_09.gif) | 0x09 | 60 | 40 | 11 | 24 | 16 | vida 60 &rarr; 60; Gillian 16 &rarr; 0 |
| ![0x20](../imagenes/enemigos/enemigo_20.gif) | 0x20 | 166 | 88 | 41 | 89 | 105 | vida 166 &rarr; 166; Gillian 16 &rarr; 16 |
| ![0x21](../imagenes/enemigos/enemigo_21.gif) | 0x21 | 120 | 107 | 42 | 100 | 188 | vida 120 &rarr; 120; Gillian 16 &rarr; 0 |
| ![0x2F](../imagenes/enemigos/enemigo_2F.gif) | 0x2F | 205 | 126 | 73 | 98 | 90 | vida 205 &rarr; 205; Gillian 16 &rarr; 0 |
| ![0x30](../imagenes/enemigos/enemigo_30.gif) | 0x30 | 205 | 84 | 62 | 112 | 143 | vida 205 &rarr; 205; Gillian 16 &rarr; 0 |

## Disco 2

|  | Enemigo | Vida | STR | DEF | SPD | ACC | En el turno |
|---|---|---|---|---|---|---|---|
| ![0x0A](../imagenes/enemigos/enemigo_0A.gif) | 0x0A | 80 | 15 | 8 | 34 | 36 | vida 80 &rarr; 80; Gillian 16 &rarr; 16 |
| ![0x0B](../imagenes/enemigos/enemigo_0B.gif) | 0x0B | 125 | 44 | 15 | 42 | 34 | vida 125 &rarr; 125; Gillian 16 &rarr; 16 |
| ![0x0C](../imagenes/enemigos/enemigo_0C.gif) | 0x0C | 188 | 37 | 37 | 62 | 77 | Gillian no llega a disparar |
| ![0x0D](../imagenes/enemigos/enemigo_0D.gif) | 0x0D | 29 | 12 | 6 | 24 | 14 | vida 29 &rarr; 29; Gillian 16 &rarr; 6 |
| ![0x0E](../imagenes/enemigos/enemigo_0E.gif) | 0x0E | 22 | 12 | 6 | 26 | 42 | vida 22 &rarr; 22; Gillian 16 &rarr; 6 |
| ![0x0F](../imagenes/enemigos/enemigo_0F.gif) | 0x0F | 42 | 33 | 8 | 24 | 21 | vida 42 &rarr; 42; Gillian 16 &rarr; 0 |
| ![0x10](../imagenes/enemigos/enemigo_10.gif) | 0x10 | 80 | 15 | 8 | 34 | 36 | vida 80 &rarr; 80; Gillian 16 &rarr; 3 |
| ![0x11](../imagenes/enemigos/enemigo_11.gif) | 0x11 | 69 | 20 | 10 | 36 | 34 | vida 69 &rarr; 69; Gillian 16 &rarr; 0 |
| ![0x12](../imagenes/enemigos/enemigo_12.gif) | 0x12 | 109 | 32 | 18 | 40 | 28 | vida 109 &rarr; 109; Gillian 16 &rarr; 16 |
| ![0x13](../imagenes/enemigos/enemigo_13.gif) | 0x13 | 197 | 64 | 124 | 164 | 255 | vida 197 &rarr; 197; Gillian 16 &rarr; 16 |
| ![0x14](../imagenes/enemigos/enemigo_14.gif) | 0x14 | 80 | 48 | 24 | 34 | 30 | Gillian no llega a disparar |
| ![0x15](../imagenes/enemigos/enemigo_15.gif) | 0x15 | 82 | 50 | 30 | 42 | 22 | Gillian no llega a disparar |
| ![0x16](../imagenes/enemigos/enemigo_16.gif) | 0x16 | 93 | 27 | 22 | 46 | 44 | vida 93 &rarr; 93; Gillian 16 &rarr; 0 |
| ![0x17](../imagenes/enemigos/enemigo_17.gif) | 0x17 | 115 | 40 | 33 | 63 | 46 | vida 115 &rarr; 115; Gillian 16 &rarr; 16 |
| ![0x18](../imagenes/enemigos/enemigo_18.gif) | 0x18 | 124 | 84 | 36 | 48 | 38 | vida 124 &rarr; 124; Gillian 16 &rarr; 16 |
| ![0x19](../imagenes/enemigos/enemigo_19.gif) | 0x19 | 120 | 67 | 19 | 68 | 36 | vida 120 &rarr; 120; Gillian 16 &rarr; 0 |
| ![0x1A](../imagenes/enemigos/enemigo_1A.gif) | 0x1A | 148 | 58 | 34 | 72 | 24 | vida 148 &rarr; 148; Gillian 16 &rarr; 0 |
| ![0x1B](../imagenes/enemigos/enemigo_1B.gif) | 0x1B | 129 | 90 | 35 | 60 | 82 | vida 129 &rarr; 129; Gillian 16 &rarr; 0 |
| ![0x1C](../imagenes/enemigos/enemigo_1C.gif) | 0x1C | 188 | 37 | 37 | 62 | 77 | Gillian no llega a disparar |
| ![0x1D](../imagenes/enemigos/enemigo_1D.gif) | 0x1D | 145 | 38 | 39 | 68 | 104 | Gillian no llega a disparar |
| ![0x1E](../imagenes/enemigos/enemigo_1E.gif) | 0x1E | 171 | 40 | 41 | 76 | 95 | vida 171 &rarr; 171; Gillian 16 &rarr; 0 |
| ![0x1F](../imagenes/enemigos/enemigo_1F.gif) | 0x1F | 153 | 103 | 45 | 56 | 101 | vida 153 &rarr; 153; Gillian 16 &rarr; 0 |
| ![0x28](../imagenes/enemigos/enemigo_28.gif) | 0x28 | 72 | 43 | 10 | 40 | 46 | vida 72 &rarr; 72; Gillian 16 &rarr; 16 |
| ![0x29](../imagenes/enemigos/enemigo_29.gif) | 0x29 | 88 | 17 | 15 | 48 | 34 | vida 88 &rarr; 88; Gillian 16 &rarr; 16 |
| ![0x2A](../imagenes/enemigos/enemigo_2A.gif) | 0x2A | 12 | 7 | 0 | 0 | 255 | vida 12 &rarr; 0; Gillian 16 &rarr; 16 |
| ![0x2B](../imagenes/enemigos/enemigo_2B.gif) | 0x2B | 110 | 62 | 26 | 56 | 75 | Gillian no llega a disparar |
| ![0x2C](../imagenes/enemigos/enemigo_2C.gif) | 0x2C | 162 | 108 | 19 | 52 | 54 | Gillian no llega a disparar |
| ![0x2D](../imagenes/enemigos/enemigo_2D.gif) | 0x2D | 162 | 46 | 56 | 102 | 56 | vida 162 &rarr; 162; Gillian 16 &rarr; 0 |
| ![0x2E](../imagenes/enemigos/enemigo_2E.gif) | 0x2E | 189 | 76 | 47 | 86 | 81 | vida 189 &rarr; 189; Gillian 16 &rarr; 16 |
| ![0x31](../imagenes/enemigos/enemigo_31.gif) | 0x31 | 145 | 38 | 39 | 68 | 104 | Gillian no llega a disparar |
| ![0x33](../imagenes/enemigos/enemigo_33.gif) | 0x33 | 82 | 42 | 30 | 44 | 66 | vida 82 &rarr; 82; Gillian 16 &rarr; 16 |
| ![0x34](../imagenes/enemigos/enemigo_34.gif) | 0x34 | 248 | 39 | 144 | 87 | 84 | Gillian no llega a disparar |
| ![0x36](../imagenes/enemigos/enemigo_36.gif) | 0x36 | 60 | 13 | 9 | 24 | 16 | vida 60 &rarr; 60; Gillian 16 &rarr; 5 |
| ![0x37](../imagenes/enemigos/enemigo_37.gif) | 0x37 | 52 | 12 | 10 | 33 | 28 | vida 52 &rarr; 52; Gillian 16 &rarr; 6 |
| ![0x3A](../imagenes/enemigos/enemigo_3A.gif) | 0x3A | 186 | 148 | 46 | 0 | 96 | vida 186 &rarr; 186; Gillian 16 &rarr; 0 |
| ![0x44](../imagenes/enemigos/enemigo_44.gif) | 0x44 | 197 | 64 | 124 | 164 | 255 | vida 197 &rarr; 197; Gillian 16 &rarr; 16 |

## Disco 3

|  | Enemigo | Vida | STR | DEF | SPD | ACC | En el turno |
|---|---|---|---|---|---|---|---|
| ![0x22](../imagenes/enemigos/enemigo_22.gif) | 0x22 | 147 | 123 | 76 | 96 | 64 | vida 147 &rarr; 147; Gillian 16 &rarr; 0 |
| ![0x23](../imagenes/enemigos/enemigo_23.gif) | 0x23 | 213 | 74 | 46 | 116 | 75 | vida 213 &rarr; 213; Gillian 16 &rarr; 0 |
| ![0x24](../imagenes/enemigos/enemigo_24.gif) | 0x24 | 198 | 110 | 69 | 122 | 70 | vida 198 &rarr; 198; Gillian 16 &rarr; 0 |
| ![0x25](../imagenes/enemigos/enemigo_25.gif) | 0x25 | 221 | 112 | 71 | 110 | 80 | vida 221 &rarr; 221; Gillian 16 &rarr; 16 |
| ![0x26](../imagenes/enemigos/enemigo_26.gif) | 0x26 | 192 | 96 | 51 | 134 | 107 | vida 192 &rarr; 192; Gillian 16 &rarr; 0 |
| ![0x27](../imagenes/enemigos/enemigo_27.gif) | 0x27 | 240 | 127 | 220 | 133 | 120 | Gillian no llega a disparar |
| ![0x38](../imagenes/enemigos/enemigo_38.gif) | 0x38 | 183 | 90 | 96 | 112 | 100 | vida 183 &rarr; 183; Gillian 16 &rarr; 0 |
| ![0x39](../imagenes/enemigos/enemigo_39.gif) | 0x39 | 215 | 90 | 80 | 116 | 67 | vida 215 &rarr; 215; Gillian 16 &rarr; 0 |
| ![0x3B](../imagenes/enemigos/enemigo_3B.gif) | 0x3B | 190 | 0 | 56 | 87 | 81 | Gillian no llega a disparar |
| ![0x3C](../imagenes/enemigos/enemigo_3C.gif) | 0x3C | 184 | 108 | 96 | 0 | 100 | Gillian no llega a disparar |
| ![0x3D](../imagenes/enemigos/enemigo_3D.gif) | 0x3D | 175 | 86 | 45 | 112 | 147 | Gillian no llega a disparar |
| ![0x3E](../imagenes/enemigos/enemigo_3E.gif) | 0x3E | 175 | 86 | 45 | 112 | 147 | Gillian no llega a disparar |
| ![0x3F](../imagenes/enemigos/enemigo_3F.gif) | 0x3F | 230 | 196 | 99 | 124 | 109 | Gillian no llega a disparar |
| ![0x40](../imagenes/enemigos/enemigo_40.gif) | 0x40 | 192 | 140 | 118 | 122 | 74 | vida 192 &rarr; 192; Gillian 16 &rarr; 16 |
| ![0x41](../imagenes/enemigos/enemigo_41.gif) | 0x41 | 229 | 196 | 84 | 128 | 75 | vida 229 &rarr; 229; Gillian 16 &rarr; 0 |
| ![0x42](../imagenes/enemigos/enemigo_42.gif) | 0x42 | 230 | 117 | 84 | 132 | 111 | Gillian no llega a disparar |
| ![0x43](../imagenes/enemigos/enemigo_43.gif) | 0x43 | 230 | 117 | 84 | 136 | 111 | Gillian no llega a disparar |
