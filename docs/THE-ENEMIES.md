# The enemies

Every enemy has its number (variable 0xCE56 asks for it) and its record in one of the 25 **enemy tables** on the
disks (decompressor 6, to VRAM 0x19E00, and from there to 0xAE00 on entering the combat). Every GIF is **one turn
played by the combat code** in `tools/sds_run.py` (`tools/enemigos_web.py`): the game enters the combat with that
enemy, Gillian picks ATTACK and the BLASTER, brings the sight to the middle of the enemy and fires, and the enemy
answers; 6 seconds from the start of the combat.

What is forced: the saved state it starts from is from before getting a gun, so Gillian is given the BLASTER with
200 bullets as the game does when it hands it over (sds_partida 0xA621). Gillian is at **level 1** (life 16, STR
4, DEF 2, SPD 4): against almost all of them the shot takes no life off, and many bring him down to 0 in that turn.
The figures are those of the enemy's record (0xC820: life, SPD, ACC, DEF, STR) when the combat starts, the same as
the ENE panel. Every enemy is shown **in its place**: the area and the part of the room where its table is loaded
(`tools/donde_combate.py`), with what the game has in VRAM then (the file list of the area, partida 0xA3D6, and that of the
part, 0xA418) and with the colours of that part: the combat sets colours 0-10 and 15 fixed and 11-14 from table 0x5234
(pagina1_d1 0x42A5) by variable 0xC1C9, which each part of the room sets (partida 0x9A1A). Checked against openMSX.
What does not come from the code: the pictures of 0x2A, 0x2B and 0x2C (table 0xA5 of disk 2) come from files that are in
no list (0xA6, 0xA7 and 0x7C of disk 2) and were picked by looking at the picture. 0x2A starts with life 0 and 0x2B and
0x2C end at once: they are script combats. **0x45, 0x46 and 0x47** are the final bosses (table 0xD2 of disk 3), each with
its own background.

## Disk 1

|  | Enemy | Where | Life | STR | DEF | SPD | ACC | In the turn |
|---|---|---|---|---|---|---|---|---|
| ![0x01](imagenes/enemigos/enemigo_01.gif) | 0x01 | area 0x00, part 0 | 10 | 3 | 2 | 4 | 4 | life 10 &rarr; 10; Gillian 16 &rarr; 16 |
| ![0x02](imagenes/enemigos/enemigo_02.gif) | 0x02 | area 0x00, part 0 | 19 | 5 | 3 | 6 | 6 | life 19 &rarr; 18; Gillian 16 &rarr; 16 |
| ![0x03](imagenes/enemigos/enemigo_03.gif) | 0x03 | area 0x02, part 0 | 14 | 10 | 2 | 8 | 14 | life 14 &rarr; 14; Gillian 16 &rarr; 16 |
| ![0x04](imagenes/enemigos/enemigo_04.gif) | 0x04 | area 0x02, part 0 | 20 | 6 | 4 | 16 | 14 | life 20 &rarr; 19; Gillian 16 &rarr; 16 |
| ![0x05](imagenes/enemigos/enemigo_05.gif) | 0x05 | area 0x02, part 0 | 27 | 12 | 6 | 15 | 14 | life 27 &rarr; 27; Gillian 16 &rarr; 6 |
| ![0x06](imagenes/enemigos/enemigo_06.gif) | 0x06 | area 0x00, part 0 | 28 | 13 | 6 | 14 | 12 | life 28 &rarr; 28; Gillian 16 &rarr; 5 |
| ![0x07](imagenes/enemigos/enemigo_07.gif) | 0x07 | area 0x00, part 0 | 34 | 18 | 5 | 16 | 17 | Gillian does not get to fire |
| ![0x08](imagenes/enemigos/enemigo_08.gif) | 0x08 | area 0x00, part 0 | 36 | 19 | 6 | 20 | 21 | life 36 &rarr; 36; Gillian 16 &rarr; 0 |
| ![0x09](imagenes/enemigos/enemigo_09.gif) | 0x09 | area 0x02, part 1 | 60 | 40 | 11 | 24 | 16 | life 60 &rarr; 60; Gillian 16 &rarr; 16 |
| ![0x20](imagenes/enemigos/enemigo_20.gif) | 0x20 | area 0x0D, part 2 | 166 | 88 | 41 | 89 | 105 | life 166 &rarr; 166; Gillian 16 &rarr; 0 |
| ![0x21](imagenes/enemigos/enemigo_21.gif) | 0x21 | area 0x0D, part 2 | 120 | 107 | 42 | 100 | 188 | life 120 &rarr; 120; Gillian 16 &rarr; 0 |
| ![0x2F](imagenes/enemigos/enemigo_2F.gif) | 0x2F | area 0x0D, part 0 | 205 | 126 | 73 | 98 | 90 | life 205 &rarr; 205; Gillian 16 &rarr; 16 |
| ![0x30](imagenes/enemigos/enemigo_30.gif) | 0x30 | area 0x0D, part 0 | 205 | 84 | 62 | 112 | 143 | life 205 &rarr; 205; Gillian 16 &rarr; 0 |
| ![0x35](imagenes/enemigos/enemigo_35.gif) | 0x35 | area 0x17, part 0 | 24 | 7 | 3 | 6 | 10 | life 24 &rarr; 23; Gillian 16 &rarr; 11 |

## Disk 2

|  | Enemy | Where | Life | STR | DEF | SPD | ACC | In the turn |
|---|---|---|---|---|---|---|---|---|
| ![0x0A](imagenes/enemigos/enemigo_0A.gif) | 0x0A | area 0x07, part 1 | 80 | 15 | 8 | 34 | 36 | life 80 &rarr; 80; Gillian 16 &rarr; 16 |
| ![0x0B](imagenes/enemigos/enemigo_0B.gif) | 0x0B | area 0x0C, part 0 | 125 | 44 | 15 | 42 | 34 | life 125 &rarr; 125; Gillian 16 &rarr; 0 |
| ![0x0C](imagenes/enemigos/enemigo_0C.gif) | 0x0C | area 0x09, part 0 | 188 | 37 | 37 | 62 | 77 | Gillian does not get to fire |
| ![0x0D](imagenes/enemigos/enemigo_0D.gif) | 0x0D | area 0x05, part 0 | 29 | 12 | 6 | 24 | 14 | life 29 &rarr; 29; Gillian 16 &rarr; 6 |
| ![0x0E](imagenes/enemigos/enemigo_0E.gif) | 0x0E | area 0x05, part 0 | 22 | 12 | 6 | 26 | 42 | life 22 &rarr; 22; Gillian 16 &rarr; 16 |
| ![0x0F](imagenes/enemigos/enemigo_0F.gif) | 0x0F | area 0x07, part 0 | 42 | 33 | 8 | 24 | 21 | life 42 &rarr; 42; Gillian 16 &rarr; 0 |
| ![0x10](imagenes/enemigos/enemigo_10.gif) | 0x10 | area 0x07, part 1 | 80 | 15 | 8 | 34 | 36 | life 80 &rarr; 80; Gillian 16 &rarr; 3 |
| ![0x11](imagenes/enemigos/enemigo_11.gif) | 0x11 | area 0x07, part 1 | 69 | 20 | 10 | 36 | 34 | Gillian does not get to fire |
| ![0x12](imagenes/enemigos/enemigo_12.gif) | 0x12 | area 0x07, part 1 | 109 | 32 | 18 | 40 | 28 | life 109 &rarr; 109; Gillian 16 &rarr; 0 |
| ![0x13](imagenes/enemigos/enemigo_13.gif) | 0x13 | area 0x07, part 3 | 197 | 64 | 124 | 164 | 255 | life 197 &rarr; 197; Gillian 16 &rarr; 16 |
| ![0x14](imagenes/enemigos/enemigo_14.gif) | 0x14 | area 0x0C, part 0 | 80 | 48 | 24 | 34 | 30 | life 80 &rarr; 80; Gillian 16 &rarr; 16 |
| ![0x15](imagenes/enemigos/enemigo_15.gif) | 0x15 | area 0x0C, part 0 | 82 | 50 | 30 | 42 | 22 | life 82 &rarr; 82; Gillian 16 &rarr; 0 |
| ![0x16](imagenes/enemigos/enemigo_16.gif) | 0x16 | area 0x0E, part 0 | 93 | 27 | 22 | 46 | 44 | life 93 &rarr; 93; Gillian 16 &rarr; 0 |
| ![0x17](imagenes/enemigos/enemigo_17.gif) | 0x17 | area 0x0E, part 0 | 115 | 40 | 33 | 63 | 46 | life 115 &rarr; 115; Gillian 16 &rarr; 0 |
| ![0x18](imagenes/enemigos/enemigo_18.gif) | 0x18 | area 0x0E, part 0 | 124 | 84 | 36 | 48 | 38 | life 124 &rarr; 124; Gillian 16 &rarr; 16 |
| ![0x19](imagenes/enemigos/enemigo_19.gif) | 0x19 | area 0x08, part 0 | 120 | 67 | 19 | 68 | 36 | Gillian does not get to fire |
| ![0x1A](imagenes/enemigos/enemigo_1A.gif) | 0x1A | area 0x08, part 0 | 148 | 58 | 34 | 72 | 24 | life 148 &rarr; 148; Gillian 16 &rarr; 0 |
| ![0x1B](imagenes/enemigos/enemigo_1B.gif) | 0x1B | area 0x08, part 0 | 129 | 90 | 35 | 60 | 82 | life 129 &rarr; 129; Gillian 16 &rarr; 0 |
| ![0x1C](imagenes/enemigos/enemigo_1C.gif) | 0x1C | area 0x09, part 0 | 188 | 37 | 37 | 62 | 77 | life 188 &rarr; 188; Gillian 16 &rarr; 16 |
| ![0x1D](imagenes/enemigos/enemigo_1D.gif) | 0x1D | area 0x09, part 0 | 145 | 38 | 39 | 68 | 104 | life 145 &rarr; 145; Gillian 16 &rarr; 0 |
| ![0x1E](imagenes/enemigos/enemigo_1E.gif) | 0x1E | area 0x09, part 1 | 171 | 40 | 41 | 76 | 95 | life 171 &rarr; 171; Gillian 16 &rarr; 0 |
| ![0x1F](imagenes/enemigos/enemigo_1F.gif) | 0x1F | area 0x09, part 1 | 153 | 103 | 45 | 56 | 101 | life 153 &rarr; 153; Gillian 16 &rarr; 0 |
| ![0x28](imagenes/enemigos/enemigo_28.gif) | 0x28 | area 0x07, part 3 | 72 | 43 | 10 | 40 | 46 | life 72 &rarr; 72; Gillian 16 &rarr; 16 |
| ![0x29](imagenes/enemigos/enemigo_29.gif) | 0x29 | area 0x0A, part 3 | 88 | 17 | 15 | 48 | 34 | life 88 &rarr; 88; Gillian 16 &rarr; 0 |
| ![0x2A](imagenes/enemigos/enemigo_2A.gif) | 0x2A | area 0x18, part 0 | 12 | 7 | 0 | 0 | 255 | life 12 &rarr; 0; Gillian 16 &rarr; 16 |
| ![0x2B](imagenes/enemigos/enemigo_2B.gif) | 0x2B | area 0x18, part 0 | 110 | 62 | 26 | 56 | 75 | Gillian does not get to fire |
| ![0x2C](imagenes/enemigos/enemigo_2C.gif) | 0x2C | area 0x18, part 0 | 162 | 108 | 19 | 52 | 54 | Gillian does not get to fire |
| ![0x2D](imagenes/enemigos/enemigo_2D.gif) | 0x2D | area 0x09, part 3 | 162 | 46 | 56 | 102 | 56 | life 162 &rarr; 162; Gillian 16 &rarr; 0 |
| ![0x2E](imagenes/enemigos/enemigo_2E.gif) | 0x2E | area 0x09, part 3 | 189 | 76 | 47 | 86 | 81 | life 189 &rarr; 189; Gillian 16 &rarr; 16 |
| ![0x31](imagenes/enemigos/enemigo_31.gif) | 0x31 | area 0x09, part 0 | 145 | 38 | 39 | 68 | 104 | life 145 &rarr; 145; Gillian 16 &rarr; 0 |
| ![0x33](imagenes/enemigos/enemigo_33.gif) | 0x33 | area 0x0A, part 3 | 82 | 42 | 30 | 44 | 66 | life 82 &rarr; 82; Gillian 16 &rarr; 16 |
| ![0x34](imagenes/enemigos/enemigo_34.gif) | 0x34 | area 0x09, part 0 | 248 | 39 | 144 | 87 | 84 | Gillian does not get to fire |
| ![0x36](imagenes/enemigos/enemigo_36.gif) | 0x36 | area 0x05, part 0 | 60 | 13 | 9 | 24 | 16 | life 60 &rarr; 60; Gillian 16 &rarr; 5 |
| ![0x37](imagenes/enemigos/enemigo_37.gif) | 0x37 | area 0x07, part 0 | 52 | 12 | 10 | 33 | 28 | life 52 &rarr; 52; Gillian 16 &rarr; 6 |
| ![0x3A](imagenes/enemigos/enemigo_3A.gif) | 0x3A | area 0x09, part 1 | 186 | 148 | 46 | 0 | 96 | life 186 &rarr; 186; Gillian 16 &rarr; 0 |
| ![0x44](imagenes/enemigos/enemigo_44.gif) | 0x44 | area 0x07, part 3 | 197 | 64 | 124 | 164 | 255 | life 197 &rarr; 197; Gillian 16 &rarr; 16 |

## Disk 3

|  | Enemy | Where | Life | STR | DEF | SPD | ACC | In the turn |
|---|---|---|---|---|---|---|---|---|
| ![0x22](imagenes/enemigos/enemigo_22.gif) | 0x22 | area 0x14, part 0 | 147 | 123 | 76 | 96 | 64 | life 147 &rarr; 147; Gillian 16 &rarr; 16 |
| ![0x23](imagenes/enemigos/enemigo_23.gif) | 0x23 | area 0x14, part 0 | 213 | 74 | 46 | 116 | 75 | life 213 &rarr; 213; Gillian 16 &rarr; 0 |
| ![0x24](imagenes/enemigos/enemigo_24.gif) | 0x24 | area 0x13, part 0 | 198 | 110 | 69 | 122 | 70 | life 198 &rarr; 198; Gillian 16 &rarr; 0 |
| ![0x25](imagenes/enemigos/enemigo_25.gif) | 0x25 | area 0x13, part 0 | 221 | 112 | 71 | 110 | 80 | life 221 &rarr; 221; Gillian 16 &rarr; 0 |
| ![0x26](imagenes/enemigos/enemigo_26.gif) | 0x26 | area 0x15, part 0 | 192 | 96 | 51 | 134 | 107 | life 192 &rarr; 192; Gillian 16 &rarr; 0 |
| ![0x27](imagenes/enemigos/enemigo_27.gif) | 0x27 | area 0x15, part 0 | 240 | 127 | 220 | 133 | 120 | Gillian does not get to fire |
| ![0x38](imagenes/enemigos/enemigo_38.gif) | 0x38 | area 0x14, part 0 | 183 | 90 | 96 | 112 | 100 | life 183 &rarr; 183; Gillian 16 &rarr; 0 |
| ![0x39](imagenes/enemigos/enemigo_39.gif) | 0x39 | area 0x14, part 0 | 215 | 90 | 80 | 116 | 67 | life 215 &rarr; 215; Gillian 16 &rarr; 0 |
| ![0x3B](imagenes/enemigos/enemigo_3B.gif) | 0x3B | area 0x14, part 0 | 190 | 0 | 56 | 87 | 81 | Gillian does not get to fire |
| ![0x3C](imagenes/enemigos/enemigo_3C.gif) | 0x3C | area 0x13, part 0 | 184 | 108 | 96 | 0 | 100 | life 184 &rarr; 184; Gillian 16 &rarr; 0 |
| ![0x3D](imagenes/enemigos/enemigo_3D.gif) | 0x3D | area 0x15, part 0 | 175 | 86 | 45 | 112 | 147 | Gillian does not get to fire |
| ![0x3E](imagenes/enemigos/enemigo_3E.gif) | 0x3E | area 0x15, part 0 | 175 | 86 | 45 | 112 | 147 | Gillian does not get to fire |
| ![0x3F](imagenes/enemigos/enemigo_3F.gif) | 0x3F | area 0x15, part 2 | 230 | 196 | 99 | 124 | 109 | Gillian does not get to fire |
| ![0x40](imagenes/enemigos/enemigo_40.gif) | 0x40 | area 0x15, part 5 | 192 | 140 | 118 | 122 | 74 | life 192 &rarr; 192; Gillian 16 &rarr; 16 |
| ![0x41](imagenes/enemigos/enemigo_41.gif) | 0x41 | area 0x13, part 1 | 229 | 196 | 84 | 128 | 75 | life 229 &rarr; 229; Gillian 16 &rarr; 0 |
| ![0x42](imagenes/enemigos/enemigo_42.gif) | 0x42 | area 0x13, part 1 | 230 | 117 | 84 | 132 | 111 | Gillian does not get to fire |
| ![0x43](imagenes/enemigos/enemigo_43.gif) | 0x43 | area 0x13, part 1 | 230 | 117 | 84 | 136 | 111 | Gillian does not get to fire |
| ![0x45](imagenes/enemigos/enemigo_45.gif) | 0x45 | area 0x15, part 6 | 100 | 111 | 116 | 0 | 126 | life 100 &rarr; 100; Gillian 16 &rarr; 0 |
| ![0x46](imagenes/enemigos/enemigo_46.gif) | 0x46 | area 0x15, part 6 | 100 | 0 | 116 | 0 | 126 | life 100 &rarr; 100; Gillian 16 &rarr; 16 |
| ![0x47](imagenes/enemigos/enemigo_47.gif) | 0x47 | area 0x15, part 6 | 255 | 186 | 135 | 164 | 253 | life 255 &rarr; 255; Gillian 16 &rarr; 16 |
