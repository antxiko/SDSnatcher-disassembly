# The combat

When a fight starts, the game changes screen: the **combat code** (0x8000-0xB7FF) was parked in the
VRAM and the engine swaps it with the RAM (motor 0x1024), and the zone's enemy table goes from VRAM 0x19E00 to
0xAE00. It is a **turn-based** fight: the player chooses ATTACK, METAL, DRUG, OPTION or ESCAPE, and the enemy is
made of **16 parts** that take the hits separately (32 bytes each in the enemy record, at 0xC800 or 0xCA40: up to
two enemies at once).

## The sums: a floating-point interpreter

The combat's arithmetic is not loose Z80 code: the combat carries a **small interpreter** (combat 0x9475
`cuenta`). Every `call cuenta` is followed by a 2-byte order with four nibbles: the destination register, the two
operands and the operation. There are **16 floating-point registers** at 0xD6A0 (4 bytes: a signed 16-bit
mantissa and an exponent) and 9 operations: 0 add, 1 subtract, 2 copy, 3 multiply, 4 divide, 5 apply a function,
6 compare, 7 read 3 bytes from memory and 8 write them. The combat has 70 of these orders.

Operation 5 applies one of the **16 functions** of table 0x988A: they are not formulas but **curves of points**
(x, y in 1/256) that the combat interpolates in a straight line between points (0x985E); before the first one
it is its y, and past the last one, the last y. Ten are used; 0, 1 and 4 are the same curve, and 0, 1, 4, 10, 12
and 13 are asked for by no order. Above each one, the routine that uses it:

![The 16 combat curves](imagenes/combate/curvas_en.png)

- **Gun use** (curve 3, combat 0x8778 `arma_uso`): every shot adds a use to the gun (up to 65,535) and its
  handling percentage is curve 3 of uses / 256, times 100.
- **Hitting** (curves 11, 14 and 15, 0x8871 `acierto_calcula`, 0x8957 `acierto_cuenta`, 0x890D
  `acierto_por_tabla`): the strength (STR) of the shooter, the gun and the difference with the first two words of
  the enemy record go in.
- **Damage to the parts** (curves 2 and 6, 0x8BB0 `dano_todas`, 0x8DA8): it is spread over the 16 parts.
- **Defence** (curve 2, 0x93B6 `defensa_cuenta`): with DEF, (+15) / 16.
- **Speed** (curves 5 and 9, 0x8F3E `velocidad_suma`, 0x8FA4 `velocidad_c`): the gun's first byte plus SPD.

The combat's **randomness** (0x9443) mixes the Z80's R register with a counter and with **bytes of the program
itself**: it reads a byte of the cartridge at 0x4000 + (A + counter) and rotates it.

## The levels

Gillian has four levels that rise separately: the **RANK** (which gives the maximum life), **STR** (strength),
**DEF** (defence) and **SPD** (speed), at 0xCE80-0xCE8B with their experience. The tables are sector 0x7E of disk
1: the title leaves it in the VRAM and the engine copies it to 0xD700 every time it looks a value up (0x3589).
The experience the next level asks for is **the same table for all four**. At RANK 1, life 16, STR 4, DEF 2 and
SPD 4: what the combat screen shows at the start.

| Level | Life (RANK) | Experience for the next | STR | DEF | SPD |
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
| 10 | 78 | 1,048 | 18 | 11 | 18 |
| 11 | 84 | 1,240 | 20 | 12 | 20 |
| 12 | 90 | 1,448 | 21 | 13 | 21 |
| 13 | 96 | 1,672 | 23 | 14 | 23 |
| 14 | 102 | 1,912 | 25 | 15 | 25 |
| 15 | 108 | 2,168 | 26 | 16 | 26 |
| 16 | 114 | 2,440 | 28 | 17 | 28 |
| 17 | 120 | 2,728 | 30 | 18 | 30 |
| 18 | 126 | 3,032 | 32 | 19 | 32 |
| 19 | 132 | 3,352 | 34 | 20 | 34 |
| 20 | 137 | 3,688 | 36 | 21 | 36 |
| 21 | 142 | 4,040 | 38 | 22 | 38 |
| 22 | 147 | 4,408 | 40 | 23 | 40 |
| 23 | 152 | 4,792 | 42 | 24 | 42 |
| 24 | 157 | 5,192 | 44 | 25 | 44 |
| 25 | 161 | 5,608 | 46 | 26 | 46 |
| 26 | 165 | 6,040 | 48 | 27 | 48 |
| 27 | 169 | 6,488 | 50 | 28 | 50 |
| 28 | 173 | 6,952 | 52 | 29 | 52 |
| 29 | 177 | 7,432 | 54 | 30 | 54 |
| 30 | 181 | 7,928 | 56 | 31 | 56 |
| 31 | 184 | 8,440 | 59 | 33 | 59 |
| 32 | 187 | 8,968 | 61 | 34 | 61 |
| 33 | 190 | 9,512 | 64 | 35 | 64 |
| 34 | 193 | 10,072 | 66 | 36 | 66 |
| 35 | 196 | 10,648 | 69 | 38 | 69 |
| 36 | 199 | 11,240 | 71 | 39 | 71 |
| 37 | 202 | 11,848 | 74 | 40 | 74 |
| 38 | 205 | 12,472 | 76 | 41 | 76 |
| 39 | 208 | 13,112 | 79 | 43 | 79 |
| 40 | 211 | 13,768 | 81 | 44 | 81 |
| 41 | 214 | 14,440 | 84 | 45 | 84 |
| 42 | 217 | 15,128 | 87 | 47 | 87 |
| 43 | 219 | 15,832 | 89 | 48 | 89 |
| 44 | 221 | 16,552 | 92 | 49 | 92 |
| 45 | 223 | 17,288 | 95 | 51 | 95 |
| 46 | 225 | 18,040 | 97 | 52 | 97 |
| 47 | 227 | 18,808 | 100 | 53 | 100 |
| 48 | 229 | 19,592 | 103 | 55 | 103 |
| 49 | 231 | 20,392 | 105 | 56 | 105 |
| 50 | 233 | 21,208 | 108 | 57 | 108 |
| 51 | 235 | 22,040 | 111 | 59 | 111 |
| 52 | 237 | 22,888 | 114 | 60 | 114 |
| 53 | 239 | 23,752 | 117 | 62 | 117 |
| 54 | 241 | 24,632 | 120 | 63 | 120 |
| 55 | 243 | 25,528 | 123 | 65 | 123 |
| 56 | 245 | 26,440 | 126 | 66 | 126 |
| 57 | 247 | 27,368 | 129 | 68 | 129 |
| 58 | 249 | 28,312 | 132 | 69 | 132 |
| 59 | 250 | 29,272 | 135 | 71 | 135 |
| 60 | 251 | 30,248 | 138 | 72 | 138 |
| 61 | 252 | 31,240 | 141 | 74 | 141 |
| 62 | 253 | 32,248 | 144 | 75 | 144 |
| 63 | 254 | 33,272 | 147 | 77 | 147 |
