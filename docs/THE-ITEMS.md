# The items

Gillian can carry 35 items, numbered 0x00-0x22, each with 8 bytes at 0xC3A0 + n x 8 (+0 whether he has it,
+1/+2 its count: bullets or units, +3/+4 the gun's uses and +6 its handling, which rises along combat curve 3):
**12 guns** (GUN, three slots at 0xC150), **10 options** (OPTION, three slots at 0xC155), **3 drugs** and **10
pieces of evidence**. Everything in the tables below is in **sector 0x7F of disk 1**: the names, the prices, what
can be carried, the RANK each gun asks for and the price of bullets; the game leaves it in the VRAM and copies it
to RAM every time it looks a value up (motor 0x358E). The icons are those on page 3 of the VRAM, at the place
that same sector gives.

The **armoury** (event 0x3F) sells guns 0x01-0x0B and the 10 options and only lets a gun be bought with the RANK
it asks for, and it has a surcharge: with variable 0x11A0 set, every price goes up by 20, or by 25 with 0x1125
(ev3F 0x63CA). The **shop** (0x92) heals and sells drugs, bullets and items. The BLASTER, gun 0x00, is not sold: it
is the starting one.

## The guns
|  | Gun | Price | RANK | Bullets when bought | 10 bullets | Maximum | Parts it hits |
|---|---|---|---|---|---|---|---|
| ![BLASTER](imagenes/objetos/objeto_00.png) | 0x00 BLASTER | not sold | 0 | 100 | 5 | 999 | 1 x 1 |
| ![STINGRAY](imagenes/objetos/objeto_01.png) | 0x01 STINGRAY | 1,000 | 1 | 90 | 10 | 999 | 1 x 1 |
| ![F-BALL](imagenes/objetos/objeto_02.png) | 0x02 F-BALL | 2,000 | 3 | 85 | 15 | 999 | 1 x 1 |
| ![K-SPRINT](imagenes/objetos/objeto_03.png) | 0x03 K-SPRINT | 3,000 | 6 | 80 | 20 | 999 | 1 x 1 |
| ![S-STORM](imagenes/objetos/objeto_04.png) | 0x04 S-STORM | 4,000 | 10 | 75 | 25 | 999 | 2 x 2 |
| ![B-HAWK](imagenes/objetos/objeto_05.png) | 0x05 B-HAWK | 5,000 | 14 | 70 | 30 | 999 | 1 x 1 |
| ![G-HOUND](imagenes/objetos/objeto_06.png) | 0x06 G-HOUND | 6,500 | 18 | 65 | 35 | 999 | 2 x 2 |
| ![I-CEPTER](imagenes/objetos/objeto_07.png) | 0x07 I-CEPTER | 8,000 | 21 | 60 | 40 | 999 | 2 x 2 |
| ![S-GRADE](imagenes/objetos/objeto_08.png) | 0x08 S-GRADE | 10,000 | 24 | 55 | 50 | 999 | 2 x 3 |
| ![M-MAXIM](imagenes/objetos/objeto_09.png) | 0x09 M-MAXIM | 12,000 | 26 | 50 | 60 | 999 | 3 x 2 |
| ![N-POINT](imagenes/objetos/objeto_0A.png) | 0x0A N-POINT | 15,000 | 28 | 45 | 70 | 999 | 1 x 1 |
| ![EXPRESS](imagenes/objetos/objeto_0B.png) | 0x0B EXPRESS | 15,000 | 30 | 40 | 80 | 999 | 3 x 3 |

## The options
|  | Item | Price | Maximum |
|---|---|---|---|
| ![S-BOMB](imagenes/objetos/objeto_0C.png) | 0x0C S-BOMB | 100 | 99 |
| ![D-BALL](imagenes/objetos/objeto_0D.png) | 0x0D D-BALL | 500 | 50 |
| ![RANCHER](imagenes/objetos/objeto_0E.png) | 0x0E RANCHER | 900 | 20 |
| ![T-BASTER](imagenes/objetos/objeto_0F.png) | 0x0F T-BASTER | 5 | 50 |
| ![G-MINE](imagenes/objetos/objeto_10.png) | 0x10 G-MINE | 10 | 50 |
| ![COMET](imagenes/objetos/objeto_11.png) | 0x11 COMET | 20 | 50 |
| ![CHAFF](imagenes/objetos/objeto_12.png) | 0x12 CHAFF | 30 | 30 |
| ![MILKYWAY](imagenes/objetos/objeto_13.png) | 0x13 MILKYWAY | 50 | 30 |
| ![C-KILLER](imagenes/objetos/objeto_14.png) | 0x14 C-KILLER | 50 | 50 |
| ![FLAIR](imagenes/objetos/objeto_15.png) | 0x15 FLAIR | 25 | 50 |

## The drugs
|  | Item | Price | Maximum |
|---|---|---|---|
| ![JUNKERS](imagenes/objetos/objeto_16.png) | 0x16 JUNKERS | 50 | 99 |
| ![NEWTRIZ](imagenes/objetos/objeto_17.png) | 0x17 NEWTRIZ | 50 | 99 |
| ![JYRO](imagenes/objetos/objeto_18.png) | 0x18 JYRO | 50 | 99 |

## The evidence
|  | Item | Price | Maximum |
|---|---|---|---|
| ![](imagenes/objetos/objeto_19.png) | 0x19 evidence 0x19 | - | 1 |
| ![](imagenes/objetos/objeto_1A.png) | 0x1A evidence 0x1A | 500 | 1 |
| ![](imagenes/objetos/objeto_1B.png) | 0x1B evidence 0x1B | - | 1 |
| ![](imagenes/objetos/objeto_1C.png) | 0x1C evidence 0x1C | 200 | 1 |
| ![](imagenes/objetos/objeto_1D.png) | 0x1D evidence 0x1D | - | 1 |
| ![](imagenes/objetos/objeto_1E.png) | 0x1E evidence 0x1E | 65,535 | 1 |
| ![](imagenes/objetos/objeto_1F.png) | 0x1F evidence 0x1F | - | 1 |
| ![](imagenes/objetos/objeto_20.png) | 0x20 evidence 0x20 | - | 1 |
| ![](imagenes/objetos/objeto_21.png) | 0x21 evidence 0x21 | - | 1 |
| ![](imagenes/objetos/objeto_22.png) | 0x22 evidence 0x22 | - | 1 |
