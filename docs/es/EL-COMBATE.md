# El combate

Al empezar un combate, la partida cambia de pantalla: el **c&oacute;digo del combate** (0x8000-0xB7FF)
estaba aparcado en la VRAM y el motor lo intercambia con la RAM (motor 0x1024), y la tabla de enemigos de la zona
pasa de la VRAM 0x19E00 a 0xAE00. Es un combate **por turnos**: el jugador elige ATTACK, METAL, DRUG, OPTION o
ESCAPE, y el enemigo est&aacute; hecho de **16 partes** que encajan los golpes por separado (32 bytes cada una en
la ficha del enemigo, en 0xC800 o 0xCA40: hasta dos enemigos a la vez).

## Las cuentas: un int&eacute;rprete de coma flotante

Las cuentas del combate no son c&oacute;digo Z80 suelto: el combate lleva un **peque&ntilde;o int&eacute;rprete**
(combate 0x9475 `cuenta`). Cada `call cuenta` va seguido de una orden de 2 bytes con cuatro nibbles: el registro
destino, los dos operandos y la operaci&oacute;n. Hay **16 registros de coma flotante** en 0xD6A0 (4 bytes: una
mantisa de 16 bits con signo y un exponente) y 9 operaciones: 0 suma, 1 resta, 2 copia, 3 multiplica, 4 divide,
5 aplica una funci&oacute;n, 6 compara, 7 lee 3 bytes de la memoria y 8 los escribe. El combate tiene
70 de estas &oacute;rdenes.

La operaci&oacute;n 5 aplica una de las **16 funciones** de la tabla 0x988A: no son f&oacute;rmulas sino
**curvas de puntos** (x, y en 1/256) que el combate interpola en recta entre punto y punto (0x985E); antes del
primero vale su y, y pasado el &uacute;ltimo, la y del &uacute;ltimo. Diez se usan; la 0, la 1 y la 4 son la
misma curva, y la 0, 1, 4, 10, 12 y 13 no las pide ninguna orden. Encima de cada una, la rutina que la usa:

![Las 16 curvas del combate](../imagenes/combate/curvas_es.png)

- **El uso del arma** (curva 3, combate 0x8778 `arma_uso`): cada disparo suma un uso al arma (sin pasar de
  65.535) y su porcentaje de manejo es la curva 3 de usos / 256, por 100.
- **El acierto** (curvas 11, 14 y 15, 0x8871 `acierto_calcula`, 0x8957 `acierto_cuenta`, 0x890D
  `acierto_por_tabla`): entran la fuerza (STR) del que dispara, su arma y la diferencia con las dos primeras
  palabras de la ficha del enemigo.
- **El da&ntilde;o a las partes** (curvas 2 y 6, 0x8BB0 `dano_todas`, 0x8DA8): se reparte por las 16 partes.
- **La defensa** (curva 2, 0x93B6 `defensa_cuenta`): con la DEF, (+15) / 16.
- **La velocidad** (curvas 5 y 9, 0x8F3E `velocidad_suma`, 0x8FA4 `velocidad_c`): el primer byte del arma m&aacute;s
  SPD.

El **azar** del combate (0x9443) mezcla el registro R del Z80 con una cuenta y con **bytes del propio programa**:
lee un byte del cartucho en 0x4000 + (A + cuenta) y lo gira.

## Los niveles

Gillian tiene cuatro niveles que suben por separado: el **RANK** (que da la vida m&aacute;xima), **STR**
(fuerza), **DEF** (defensa) y **SPD** (velocidad), en 0xCE80-0xCE8B con su experiencia. Las tablas son el sector
0x7E del disco 1: el t&iacute;tulo lo deja en la VRAM y el motor lo copia a 0xD700 cada vez que mira un valor
(0x3589). La experiencia que pide el nivel siguiente es **la misma tabla para los cuatro**. Con el RANK 1, vida
16, STR 4, DEF 2 y SPD 4: lo que ense&ntilde;a la pantalla del combate al empezar.

| Nivel | Vida (RANK) | Experiencia para el siguiente | STR | DEF | SPD |
|---|---|---|---|---|---|
| 1 | 16 | 40 | 4 | 2 | 4 |
| 2 | 24 | 88 | 6 | 3 | 6 |
| 3 | 32 | 152 | 7 | 4 | 7 |
| 4 | 40 | 232 | 9 | 5 | 9 |
| 5 | 48 | 328 | 10 | 6 | 10 |
| 6 | 54 | 440 | 12 | 7 | 12 |
| 7 | 60 | 568 | 13 | 8 | 13 |
| 8 | 66 | 712 | 15 | 9 | 15 |
| 9 | 72 | 872 | 16 | 10 | 16 |
| 10 | 78 | 1.048 | 18 | 11 | 18 |
| 11 | 84 | 1.240 | 20 | 12 | 20 |
| 12 | 90 | 1.448 | 21 | 13 | 21 |
| 13 | 96 | 1.672 | 23 | 14 | 23 |
| 14 | 102 | 1.912 | 25 | 15 | 25 |
| 15 | 108 | 2.168 | 26 | 16 | 26 |
| 16 | 114 | 2.440 | 28 | 17 | 28 |
| 17 | 120 | 2.728 | 30 | 18 | 30 |
| 18 | 126 | 3.032 | 32 | 19 | 32 |
| 19 | 132 | 3.352 | 34 | 20 | 34 |
| 20 | 137 | 3.688 | 36 | 21 | 36 |
| 21 | 142 | 4.040 | 38 | 22 | 38 |
| 22 | 147 | 4.408 | 40 | 23 | 40 |
| 23 | 152 | 4.792 | 42 | 24 | 42 |
| 24 | 157 | 5.192 | 44 | 25 | 44 |
| 25 | 161 | 5.608 | 46 | 26 | 46 |
| 26 | 165 | 6.040 | 48 | 27 | 48 |
| 27 | 169 | 6.488 | 50 | 28 | 50 |
| 28 | 173 | 6.952 | 52 | 29 | 52 |
| 29 | 177 | 7.432 | 54 | 30 | 54 |
| 30 | 181 | 7.928 | 56 | 31 | 56 |
| 31 | 184 | 8.440 | 59 | 33 | 59 |
| 32 | 187 | 8.968 | 61 | 34 | 61 |
| 33 | 190 | 9.512 | 64 | 35 | 64 |
| 34 | 193 | 10.072 | 66 | 36 | 66 |
| 35 | 196 | 10.648 | 69 | 38 | 69 |
| 36 | 199 | 11.240 | 71 | 39 | 71 |
| 37 | 202 | 11.848 | 74 | 40 | 74 |
| 38 | 205 | 12.472 | 76 | 41 | 76 |
| 39 | 208 | 13.112 | 79 | 43 | 79 |
| 40 | 211 | 13.768 | 81 | 44 | 81 |
| 41 | 214 | 14.440 | 84 | 45 | 84 |
| 42 | 217 | 15.128 | 87 | 47 | 87 |
| 43 | 219 | 15.832 | 89 | 48 | 89 |
| 44 | 221 | 16.552 | 92 | 49 | 92 |
| 45 | 223 | 17.288 | 95 | 51 | 95 |
| 46 | 225 | 18.040 | 97 | 52 | 97 |
| 47 | 227 | 18.808 | 100 | 53 | 100 |
| 48 | 229 | 19.592 | 103 | 55 | 103 |
| 49 | 231 | 20.392 | 105 | 56 | 105 |
| 50 | 233 | 21.208 | 108 | 57 | 108 |
| 51 | 235 | 22.040 | 111 | 59 | 111 |
| 52 | 237 | 22.888 | 114 | 60 | 114 |
| 53 | 239 | 23.752 | 117 | 62 | 117 |
| 54 | 241 | 24.632 | 120 | 63 | 120 |
| 55 | 243 | 25.528 | 123 | 65 | 123 |
| 56 | 245 | 26.440 | 126 | 66 | 126 |
| 57 | 247 | 27.368 | 129 | 68 | 129 |
| 58 | 249 | 28.312 | 132 | 69 | 132 |
| 59 | 250 | 29.272 | 135 | 71 | 135 |
| 60 | 251 | 30.248 | 138 | 72 | 138 |
| 61 | 252 | 31.240 | 141 | 74 | 141 |
| 62 | 253 | 32.248 | 144 | 75 | 144 |
| 63 | 254 | 33.272 | 147 | 77 | 147 |
