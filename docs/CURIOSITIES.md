# Curiosities

## The protection: a sector that has to fail

Track 0, side 1, of disk 1 holds 9 sectors, and one, **R=6**, is made so that it cannot be copied: its data CRC
is wrong and its header sits only 240 bytes before that of R=7, so a 512-byte sector does not fit. The boot code
(0xC22D) reads it as logical sector 0x0E with a disk handler of its own and **only carries on if the read gives an
error** (4 or 8) and the data read add up to 0x0A and carry `HPR-0006` at +0xF0. On a copy the sector reads fine,
and the game writes `THIS DISK IS NOT ORIGINAL.` and stops (tests/test_arranque.py checks it with a copy).

## The slot machine is rigged

Event 0x74 is a slot machine: three reels of 8 symbols, bets go up 5 at a time and the prize comes from a
512-byte table (0x6605: one entry for every combination of three symbols, s1 x 64 + s2 x 8 + s3). But with
script variables 0x11AA and 0x11AB set, **the spins are not random**: routine 0x64D1 picks the three stopping
symbols from a fixed list (0x6805), by spin number and frame, and spin 15 always gives the same. And with 0x11AA
set, what is won **is not paid** (0x6247).

## The nine holes

Event 0x91 is a game of hitting figures that pop out of nine holes with the keyboard: there are 20 seconds and
the count (variable 0x209D, up to 99) has to beat that of variable 0x209E. At the end tune 0x37 plays on a win and
0x38 otherwise.

## Randomness comes from the program itself

The combat takes its random numbers (0x9443) from the Z80's R register, a counter that rises on every call and
**a byte of the cartridge's code**, at 0x4000 + (A + counter), rotated as many times as three bits of 0xC270 say.

## The combat's sums, in floating point

Instead of multiplying with integers, the combat carries a floating-point interpreter with 16 registers and
curves of points instead of formulas: it is in [The combat](THE-COMBAT.html).

## The sound lives in the cartridge's RAM

SD Snatcher's sound cartridge is an SCC+ with RAM and no ROM: the game loads into its banks 8 to 11 the sound
driver (bank 8), its data (9 and 10) and the music of each zone (11). Every zone file carries its copy of the
shared pieces, which is why the boss music has four different numbers. It is in [The music](THE-MUSIC.html).

## 705 kanji, drawn room by room

The texts do not use an MSX kanji font: every room brings the 8 x 8 drawings of the kanji its lines use (part A
of the room, to VRAM 0x1F800), and the text names them by their number in that room. In all there are 705
different drawings; 32 are asked for by no line.

## What is not known

- **Six pieces of music not located**: 0x09, 0x19, 0x2B, 0x4C, 0x7F and 0x86 are asked for by no room script and
  by no call with the number written in; they may come from the room's music variable (0xC1BA) or from the
  actor scripts.
- **Six combat curves unused**: 0, 1, 4, 10, 12 and 13 are asked for by no interpreter order.
- **Map 0x8C of disk 1** is in no group; here it is painted with the next files (0x8D and 0x8E) without having
  been checked.
- **The names of the 10 pieces of evidence** are not in the item name table (sector 0x7F).
