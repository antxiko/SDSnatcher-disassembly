# The maps

Every area of SD Snatcher is a **map of 128 x 128 blocks** (a file with decompressor 1, which the game leaves at
0x4000) and every block is an **8 x 8 dot** square of the **block sheet**: page 2 of the VRAM (SCREEN 5, 16
colours). The game draws the screen by copying blocks with the VDP's HMMM command (partida 0x82F5): block A is on
the sheet at x = (A and 0x1F) x 8, y = (A and 0xE0) / 4 (motor 0x332C).

On entering an area (variable 0xC1A2) the game loads its file list (0xA3D6, table 0xA3E2): the map, the sheet, the
room (the file that goes to 0xAE00) and the rest. The room splits the map into **parts**: 5 bytes each, with the
mode and its limits (partida 0x99B4). The mode chooses the palette -11 fixed colours from the game (0x9A85), 4 from
the room and number 15- and can ask for **its own file list** on entering (partida 0xA418): that is how interiors
bring another sheet. What falls in no part is never seen, and it is left black here. The actors (people, cars,
doors that open) are not in the map: the game puts them on top.

**Checked against the game.** Under every map is the screen the game draws in each part: the game running in
`tools/sds_run.py`, taken to that area as a room exit does it (partida 0x9778: 0xC1BB = 1, 0xC1BD = the arrival
entrance, 0xC1BE = the area), through one entrance of every part (`tools/fotos_zonas.py`). In the 87 parts
photographed, the block sheet in the VRAM is the same byte for byte as the one used here to paint that part, and
the VDP palette is the same. Room *n* of [the texts](THE-TEXTS.html) is the one of area *n* (0xC0C2 = 0xC1A2 in
every photo). Areas 0x10 and 0x16 have no list (their pointer is 0).


## Area 0x00

Disk 1. Map 0x10, sheet 0x11, room 0x30: 128 x 54 blocks, 3 parts. Texts: [room 0x00](THE-TEXTS-1.html#room-00).

![zona_d1_10_30.png](imagenes/mapas/zona_d1_10_30.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a00_e00.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure></div>

## Area 0x01

Disk 1. Map 0x13, sheet 0x14, room 0x31: 64 x 36 blocks, 1 part. Texts: [room 0x01](THE-TEXTS-1.html#room-01).

![zona_d1_13_31.png](imagenes/mapas/zona_d1_13_31.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a01_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure></div>

## Area 0x02

Disk 1. Map 0x15, sheet 0x16, room 0x32: 128 x 90 blocks, 2 parts, 2 with their own list. Texts: [room 0x02](THE-TEXTS-1.html#room-02).

![zona_d1_15_32.png](imagenes/mapas/zona_d1_15_32.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a02_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a02_e02.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x03

Disk 1. Map 0x19, sheet 0x1A, room 0x33: 120 x 36 blocks, 5 parts. Texts: [room 0x03](THE-TEXTS-1.html#room-03).

![zona_d1_19_33.png](imagenes/mapas/zona_d1_19_33.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a03_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a03_e02.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a03_e06.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a03_e08.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a03_e09.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure></div>

## Area 0x04

Disk 1. Map 0x17, sheet 0x18, room 0x34: 60 x 18 blocks, 2 parts. Texts: [room 0x04](THE-TEXTS-1.html#room-04).

![zona_d1_17_34.png](imagenes/mapas/zona_d1_17_34.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a04_e02.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a04_e00.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x05

Disk 2. Map 0x1B, sheet 0x1C, room 0x35: 126 x 126 blocks, 6 parts, 6 with their own list. Texts: [room 0x05](THE-TEXTS-2.html#room-05).

![zona_d2_1B_35.png](imagenes/mapas/zona_d2_1B_35.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a05_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a05_e05.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a05_e06.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a05_e07.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a05_e08.png" alt="part 5" width="256"><figcaption>part 5</figcaption></figure></div>

## Area 0x06

Disk 2. Map 0x25, sheet 0x23, room 0x36: 41 x 26 blocks, 1 part. Texts: [room 0x06](THE-TEXTS-2.html#room-06).

![zona_d2_25_36.png](imagenes/mapas/zona_d2_25_36.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a06_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure></div>

## Area 0x07

Disk 2. Map 0x2C, sheet 0x2D, room 0x37: 128 x 120 blocks, 4 parts, 4 with their own list. Texts: [room 0x07](THE-TEXTS-2.html#room-07).

![zona_d2_2C_37.png](imagenes/mapas/zona_d2_2C_37.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a07_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a07_e04.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a07_e09.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a07_e0C.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure></div>

## Area 0x08

Disk 2. Map 0x27, sheet 0x26, room 0x38: 126 x 128 blocks, 2 parts. Texts: [room 0x08](THE-TEXTS-2.html#room-08).

![zona_d2_27_38.png](imagenes/mapas/zona_d2_27_38.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a08_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a08_e04.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x09

Disk 2. Map 0x3C, sheet 0x3D, room 0x39: 128 x 120 blocks, 7 parts, 7 with their own list. Texts: [room 0x09](THE-TEXTS-2.html#room-09).

![zona_d2_3C_39.png](imagenes/mapas/zona_d2_3C_39.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a09_e03.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a09_e06.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a09_e07.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a09_e0A.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a09_e0C.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a09_e00.png" alt="part 5" width="256"><figcaption>part 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a09_e09.png" alt="part 6" width="256"><figcaption>part 6</figcaption></figure></div>

## Area 0x0A

Disk 2. Map 0x29, sheet 0x2A, room 0x3A: 102 x 84 blocks, 4 parts, 4 with their own list. Texts: [room 0x0A](THE-TEXTS-2.html#room-0a).

![zona_d2_29_3A.png](imagenes/mapas/zona_d2_29_3A.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0A_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0A_e03.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0A_e04.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0A_e06.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure></div>

## Area 0x0B

Disk 1. Map 0x2E, sheet 0x2F, room 0x3B: 60 x 18 blocks, 2 parts. Texts: [room 0x0B](THE-TEXTS-1.html#room-0b).

![zona_d1_2E_3B.png](imagenes/mapas/zona_d1_2E_3B.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0B_e00.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x0C

Disk 2. Map 0x40, sheet 0x41, room 0x43: 128 x 128 blocks, 9 parts, 9 with their own list. Texts: [room 0x0C](THE-TEXTS-2.html#room-0c).

![zona_d2_40_43.png](imagenes/mapas/zona_d2_40_43.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e03.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e07.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e0E.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e10.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e12.png" alt="part 5" width="256"><figcaption>part 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e13.png" alt="part 6" width="256"><figcaption>part 6</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e14.png" alt="part 7" width="256"><figcaption>part 7</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0C_e15.png" alt="part 8" width="256"><figcaption>part 8</figcaption></figure></div>

## Area 0x0D

Disk 1. Map 0x44, sheet 0x45, room 0x46: 128 x 114 blocks, 6 parts, 6 with their own list. Texts: [room 0x0D](THE-TEXTS-1.html#room-0d).

![zona_d1_44_46.png](imagenes/mapas/zona_d1_44_46.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0D_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0D_e01.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0D_e05.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0D_e07.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0D_e08.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0D_e03.png" alt="part 5" width="256"><figcaption>part 5</figcaption></figure></div>

## Area 0x0E

Disk 2. Map 0x47, sheet 0x48, room 0x49: 80 x 80 blocks, 2 parts. Texts: [room 0x0E](THE-TEXTS-2.html#room-0e).

![zona_d2_47_49.png](imagenes/mapas/zona_d2_47_49.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0E_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0E_e03.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x0F

Disk 3. Map 0x4A, sheet 0x4B, room 0x4D: 128 x 76 blocks, 1 part. Texts: [room 0x0F](THE-TEXTS-3.html#room-0f).

![zona_d3_4A_4D.png](imagenes/mapas/zona_d3_4A_4D.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a0F_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure></div>

## Area 0x11

Disk 3. Map 0x52, sheet 0x53, room 0x54: 91 x 54 blocks, 3 parts. Texts: [room 0x11](THE-TEXTS-3.html#room-11).

![zona_d3_52_54.png](imagenes/mapas/zona_d3_52_54.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a11_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure></div>

## Area 0x12

Disk 3. Map 0x77, sheet 0x78, room 0x79: 92 x 70 blocks, 2 parts. Texts: [room 0x10](THE-TEXTS-3.html#room-10).

![zona_d3_77_79.png](imagenes/mapas/zona_d3_77_79.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a12_e00.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x13

Disk 3. Map 0x5A, sheet 0x5B, room 0x5C: 126 x 120 blocks, 2 parts, 2 with their own list. Texts: [room 0x13](THE-TEXTS-3.html#room-13).

![zona_d3_5A_5C.png](imagenes/mapas/zona_d3_5A_5C.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a13_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a13_e02.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x14

Disk 3. Map 0x60, sheet 0x61, room 0x62: 128 x 106 blocks, 6 parts. Texts: [room 0x14](THE-TEXTS-3.html#room-14).

![zona_d3_60_62.png](imagenes/mapas/zona_d3_60_62.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a14_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a14_e04.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a14_e0B.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a14_e10.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a14_e12.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a14_e14.png" alt="part 5" width="256"><figcaption>part 5</figcaption></figure></div>

## Area 0x15

Disk 3. Map 0x63, sheet 0x64, room 0x66: 128 x 120 blocks, 10 parts, 10 with their own list. Texts: [room 0x15](THE-TEXTS-3.html#room-15).

![zona_d3_63_66.png](imagenes/mapas/zona_d3_63_66.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e02.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e05.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e14.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e08.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e0D.png" alt="part 5" width="256"><figcaption>part 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e10.png" alt="part 6" width="256"><figcaption>part 6</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e12.png" alt="part 7" width="256"><figcaption>part 7</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a15_e01.png" alt="part 8" width="256"><figcaption>part 8</figcaption></figure></div>

## Area 0x17

Disk 1. Map 0x8C, sheet 0x8D, room 0x8E: 128 x 70 blocks, 4 parts. Texts: [room 0x17](THE-TEXTS-1.html#room-17).

![zona_d1_8C_8E.png](imagenes/mapas/zona_d1_8C_8E.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a17_e05.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a17_e02.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a17_e00.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a17_e04.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure></div>

## Area 0x18

Disk 2. Map 0x47, sheet 0x48, room 0xB9: 128 x 128 blocks, 8 parts. Texts: [room 0x18](THE-TEXTS-2.html#room-18).

![zona_d2_47_B9.png](imagenes/mapas/zona_d2_47_B9.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e02.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e05.png" alt="part 2" width="256"><figcaption>part 2</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e07.png" alt="part 3" width="256"><figcaption>part 3</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e0C.png" alt="part 4" width="256"><figcaption>part 4</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e0E.png" alt="part 5" width="256"><figcaption>part 5</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e09.png" alt="part 6" width="256"><figcaption>part 6</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a18_e0A.png" alt="part 7" width="256"><figcaption>part 7</figcaption></figure></div>

## Area 0x19

Disk 3. Map 0x4A, sheet 0x4C, room 0x4E: 110 x 52 blocks, 2 parts. Texts: [room 0x19](THE-TEXTS-3.html#room-19).

![zona_d3_4A_4E.png](imagenes/mapas/zona_d3_4A_4E.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a19_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a19_e03.png" alt="part 1" width="256"><figcaption>part 1</figcaption></figure></div>

## Area 0x1A

Disk 3. Map 0x5A, sheet 0x5B, room 0x71: 96 x 66 blocks, 1 part. Texts: [room 0x1A](THE-TEXTS-3.html#room-1a).

![zona_d3_5A_71.png](imagenes/mapas/zona_d3_5A_71.png)

What the game draws on entering each part:

<div><figure style="display:inline-block;margin:0 8px 8px 0"><img src="imagenes/mapas/juego/a1A_e00.png" alt="part 0" width="256"><figcaption>part 0</figcaption></figure></div>
