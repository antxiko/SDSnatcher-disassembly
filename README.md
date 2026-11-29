# SD Snatcher - disassembly

*(También [en castellano](README.es.md).)*

The disassembly of **SD Snatcher** (SDスナッチャー; Konami, 1990) for the MSX2: an action RPG on three 720 KB disks,
with an SCC+ sound cartridge with RAM and no ROM.

- **71 code modules** that reassemble byte for byte, and with them **the three whole disks** come out (`make
  verify`, sha1 of the DMK dumps, protected track included). 87,221 bytes of code; 66.9% of the listing commented
  and no weak routine.
- The **copy protection** explained from the code that reads it: a sector that has to fail.
- **24 zones of Neo Kobe** painted from the disks (one, checked against the engine running); **66 enemies** in GIFs,
  each one a combat turn played by the game's own code; the combat's floating-point interpreter and its curves;
  the 35 items with their figures.
- **95 tunes** played by the game's sound driver and checked against openMSX.

## The pages

- [The game](docs/THE-GAME.md) · [The maps](docs/THE-MAPS.md) · [The enemies](docs/THE-ENEMIES.md) ·
  [The combat](docs/THE-COMBAT.md) · [The items](docs/THE-ITEMS.md) · [The music](docs/THE-MUSIC.md) ·
  [The texts](docs/THE-TEXTS.md)
- [Curiosities](docs/CURIOSITIES.md)
- [Under the hood](docs/UNDER-THE-HOOD.md)

## Reproducing it

The disk images are not distributed. Put your three `.dmk` files in `disk/` (sha1 in `disk/SHA1SUMS`) and run
`make listado verify test`. The details are in [Under the hood](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Konami and its rights holders. The licence in `LICENSE` covers only the tools, the comments,
the analysis and the documentation here.
