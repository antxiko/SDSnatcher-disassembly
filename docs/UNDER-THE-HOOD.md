# Under the hood

## The disks

SD Snatcher is **three 720 KB disks** (80 tracks, two sides, 9 sectors of 512 bytes: 1,440 sectors each) and a
save disk. The work starts from DMK dumps (with the raw tracks, so the protection can be seen): sha1 `18b949f6` /
`0d803312` / `79235c7b`. The images are not distributed.

- **The boot**: sector 0 of disk 1 is not an MSX-DOS boot sector but a loader of its own (it carries `NO.1` at
  0x1A). It reads the protection (2 sectors to 0xC200), the kernel (15 sectors to 0x0200) and the title program
  (36 sectors to 0x2000), and jumps there. The game puts its own interrupt handler at 0x38.
- **The directory**: sectors 1-6 are the same on all three disks. Sectors 1 to 4 hold 256 files of 8 bytes
  (flags, sector, count, destination and decompressor). Sector 5, the **groups** ("disk, files..., 0xFF"): what
  is loaded together. Sector 6, the pair of parts of every room (the kanji drawings and the scripts). The same
  file number has different contents on each disk.
- **The decompressors**: 1 the maps (RLE, 128 x 128), 2 the graphics (to the VRAM, with a page and row header), 3
  the rooms' kanji and 6 the enemy tables (to VRAM 0x19E00).

## The sound cartridge

The game needs the SD Snatcher cartridge: an **SCC+ with RAM and no ROM**. The kernel maps its banks 8 to 11 at
0x4000-0xBFFF; bank 8 holds the sound driver (from sector 0x80 of disk 1), 9 and 10 its data and 11 the zone's
music. Bank 12 holds the room's scripts; the events (shop, armoury, slot machine...) are loaded into 13 and run at
0x6000, and the combat's page 1 lives in 14 and 15.

## The modules

Everything the game runs is split into **71 modules** (tools/modulos.py): the boot, the protection, the kernel,
the title, the sound driver, the engine and its loader, the game proper, the combat and its page 1, the six
events, the saved games, the disk 3 loader, the two endings, the 26 rooms with code and the 25 enemy tables. Each
module has its commented listing in `src/sds_NAME.asm`, which reassembles to its exact bytes.

| | |
|---|---|
| Bytes in the modules | 257,055 |
| Of which, traced code | 87,221 |
| Routines | 5,924, none with under 10% comments |
| Instructions | 43,013 |
| Commented | 28,778 (66.9%) |

## Rebuilding it

With the three `.dmk` files in `disk/` (their sha1 is in `disk/SHA1SUMS`; `make comprueba` checks it):

    make listado      # the sectors, the trace and the 71 listings
    make verify       # every listing is reassembled with pasmo and the three whole .dmk come out of them
    make test         # the tests: boot, directory, formats, scripts, maps, music

`make verify` does not only compare the modules: it rebuilds **the three whole disks**, sector by sector from the
listings and the raw track (gaps, headers and the protected track) from the image, and checks they give the
dump's sha1.

## The tools

- **tools/sds_run.py**: an MSX2 written for this (Z80, V9938, slots, the SCC+ cartridge with RAM and the disk
  calls trapped) that runs the game from the `.dmk` files. The checked maps, the GIFs and the music come from it.
- **tools/formatos.py** and **tools/guiones.py**: the data formats, each with its decoder and its test: graphics,
  maps, rooms, enemy tables, scripts and texts, combat curves and the slot machine's prize table.
- **tools/musicas.py**: the music played by the game's driver and synthesised to MP3; checked against openMSX
  with tools/omsx_musica.tcl.
- The web generators: tools/mapas_web.py, enemigos_web.py, combate_web.py, objetos_web.py and musica_web.py.
