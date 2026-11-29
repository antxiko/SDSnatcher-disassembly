# The maps

Every zone of SD Snatcher is a **map of 128 x 128 blocks** (a file with decompressor 1, which the game leaves at
0x4000) and every block is an **8 x 8 dot** square of the **block sheet**: page 2 of the VRAM (SCREEN 5, 16
colours), where a graphic of the zone loads it. The game draws the screen by copying blocks with the VDP's HMMM
command (partida 0x82F5): block A is on the sheet at x = (A and 0x1F) x 8, y = (A and 0xE0) / 4 (motor 0x332C).

The room (the file that goes to 0xAE00) splits the map into **parts**: 5 bytes each, with the mode and its
limits (partida 0x99B4). The mode chooses the palette -11 fixed colours from the game (0x9A85), 4 from the room
and number 15- and can ask for **its own group of files** on entering (partida 0xA418): that is how interiors
bring another block sheet. What falls in no part is never seen, and it is left black here. The actors (people,
cars, doors that open) are not in the map: the game puts them on top.

These maps are painted **from the disks** with those rules (tools/mapas_web.py), and they are **checked against
the running game** (tests/test_mapas.py): in a game in the zone of disk 1 with map 0x19, the sheet in the VRAM
is the same byte for byte as the one on the disk, the VDP palette is the computed one and, of the 540 blocks on
the screen, 536 are the same dot for dot; the other 4 are the ones Gillian covers. There are 24 combinations
of map, sheet and room in 21 maps: the same map can go with another sheet or another room.


## Disk 1

Disk 1, map 0x10 with sheet 0x11 and room 0x30: a street with the JUNKER building and a corridor. 128 x 54 blocks, 3 parts.

![a street with the JUNKER building and a corridor](imagenes/mapas/zona_d1_10_30.png)

Disk 1, map 0x13 with sheet 0x14 and room 0x31: a hall with machinery. 64 x 36 blocks, 1 parts.

![a hall with machinery](imagenes/mapas/zona_d1_13_31.png)

Disk 1, map 0x15 with sheet 0x16 and room 0x32: a maze of corridors. 128 x 90 blocks, 2 parts, 2 of them with their own group.

![a maze of corridors](imagenes/mapas/zona_d1_15_32.png)

Disk 1, map 0x17 with sheet 0x18 and room 0x34: two rooms. 60 x 18 blocks, 2 parts.

![two rooms](imagenes/mapas/zona_d1_17_34.png)

Disk 1, map 0x19 with sheet 0x1A and room 0x33: five small rooms. 120 x 36 blocks, 5 parts.

![five small rooms](imagenes/mapas/zona_d1_19_33.png)

Disk 1, map 0x2E with sheet 0x2F and room 0x3B: a room and a front with a fountain. 60 x 18 blocks, 2 parts.

![a room and a front with a fountain](imagenes/mapas/zona_d1_2E_3B.png)

Disk 1, map 0x44 with sheet 0x45 and room 0x46: a cave. 128 x 114 blocks, 6 parts, 6 of them with their own group.

![a cave](imagenes/mapas/zona_d1_44_46.png)

Disk 1, map 0x8C with sheet 0x8D and room 0x8E: a warehouse and its corridors. 128 x 70 blocks, 4 parts. The map is in no group: its sheet and room are the next files (0x8D and 0x8E), an unchecked assumption.

![a warehouse and its corridors](imagenes/mapas/zona_d1_8C_8E.png)

## Disk 2

Disk 2, map 0x1B with sheet 0x1C and room 0x35: the city: car parks, a cinema, shops and a bar. 126 x 126 blocks, 6 parts, 6 of them with their own group.

![the city: car parks, a cinema, shops and a bar](imagenes/mapas/zona_d2_1B_35.png)

Disk 2, map 0x25 with sheet 0x23 and room 0x36: a club with a stage. 41 x 26 blocks, 1 parts.

![a club with a stage](imagenes/mapas/zona_d2_25_36.png)

Disk 2, map 0x27 with sheet 0x26 and room 0x38: a maze of corridors. 126 x 128 blocks, 2 parts.

![a maze of corridors](imagenes/mapas/zona_d2_27_38.png)

Disk 2, map 0x29 with sheet 0x2A and room 0x3A: another district of the city and three interiors. 102 x 84 blocks, 4 parts, 4 of them with their own group.

![another district of the city and three interiors](imagenes/mapas/zona_d2_29_3A.png)

Disk 2, map 0x2C with sheet 0x2D and room 0x37: offices. 128 x 120 blocks, 4 parts, 4 of them with their own group.

![offices](imagenes/mapas/zona_d2_2C_37.png)

Disk 2, map 0x3C with sheet 0x3D and room 0x39: a laboratory with capsules and a street. 128 x 120 blocks, 7 parts, 7 of them with their own group.

![a laboratory with capsules and a street](imagenes/mapas/zona_d2_3C_39.png)

Disk 2, map 0x40 with sheet 0x41 and room 0x43: a cave and a settlement. 128 x 128 blocks, 9 parts, 9 of them with their own group.

![a cave and a settlement](imagenes/mapas/zona_d2_40_43.png)

Disk 2, map 0x47 with sheet 0x48 and room 0x49: orange corridors. 80 x 80 blocks, 2 parts.

![orange corridors](imagenes/mapas/zona_d2_47_49.png)

Disk 2, map 0x47 with sheet 0x48 and room 0xB9: the same map with another room: other parts. 128 x 128 blocks, 8 parts.

![the same map with another room: other parts](imagenes/mapas/zona_d2_47_B9.png)

## Disk 3

Disk 3, map 0x4A with sheet 0x4B and room 0x4D: a park with a river. 128 x 76 blocks, 1 parts.

![a park with a river](imagenes/mapas/zona_d3_4A_4D.png)

Disk 3, map 0x4A with sheet 0x4C and room 0x4E: the same map with another sheet: a castle. 110 x 52 blocks, 2 parts.

![the same map with another sheet: a castle](imagenes/mapas/zona_d3_4A_4E.png)

Disk 3, map 0x52 with sheet 0x53 and room 0x54: a corridor and two rooms. 91 x 54 blocks, 3 parts.

![a corridor and two rooms](imagenes/mapas/zona_d3_52_54.png)

Disk 3, map 0x5A with sheet 0x5B and room 0x5C: a factory. 126 x 120 blocks, 2 parts, 2 of them with their own group.

![a factory](imagenes/mapas/zona_d3_5A_5C.png)

Disk 3, map 0x5A with sheet 0x5B and room 0x71: the factory with another room. 96 x 66 blocks, 1 parts.

![the factory with another room](imagenes/mapas/zona_d3_5A_71.png)

Disk 3, map 0x60 with sheet 0x61 and room 0x62: three glass floors, each with its palette, and a warehouse. 128 x 106 blocks, 6 parts.

![three glass floors, each with its palette, and a warehouse](imagenes/mapas/zona_d3_60_62.png)

Disk 3, map 0x63 with sheet 0x64 and room 0x66: a plant with water and pipes. 128 x 120 blocks, 10 parts, 10 of them with their own group.

![a plant with water and pipes](imagenes/mapas/zona_d3_63_66.png)
