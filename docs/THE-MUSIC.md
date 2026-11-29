# The music

SD Snatcher plays its music with **its own sound driver, kept in the RAM of the SCC+ cartridge**: the game
loads the driver into bank 8 (from sector 0x80 of disk 1) and its data into banks 9 and 10 (sectors 0x8E and
0x9E). Table 0x6631 in bank 9 has one entry per sound (0x00-0xAF): the type (0x10 and 0x30 are one- and
two-channel effects; 0xCF, 6-channel music -the first 2 PSG channels and the 4 SCC ones-; 0xFF, 8 channels),
the priority and where each channel starts. There are **99 music sounds**: 4 are silences
(every channel at the same place: they stop the music) and the rest play.

The channels of 78 of them are not in banks 9-10 but in **bank 11**, where every zone loads **its music
file** (8 KB): the room script asks for it with its order 0x35 (load a group of files). Each tune is matched to
its file by a sign that does not fail: in the right file **all its channels start with a driver order** (a byte
0xE0 or above) and the ones that repeat end with a jump (0xFD) back to their own start; with that each one has a
single candidate among the 41 contents that can go into bank 11. The scripts confirm it: in the 75 cases
where a script loads a file and then asks for a tune from that bank, it is the matched one. Three of those files
are not in the disk directory: the kernel reads them by sector number (0x480, 0x470 and 0x130), and 0x480 holds
the ones of the opening.

Here they play by **running the game's driver** frame by frame (tools/musicas.py, on tools/sds_run.py), and
what it writes to the PSG and the SCC+ is synthesised to MP3. **All 95 that play are checked against
openMSX**: with disk 1 and the SD Snatcher cartridge emulated, each one gave the same writes, frame by frame,
for 300 frames or until it went silent (tools/omsx_musica.tcl and tools/coteja_musica.py).

Many numbers are **the same piece**: every zone file carries its own copy of the shared pieces, so the boss
music is 0x1D, 0x3C, 0x47 or 0x4F depending on which file is loaded. They are grouped below: **70
different pieces**. The loop is measured with the whole state of the channels; the MP3s that loop play the loop
and 8 more seconds with a fade. In the ones whose channels have different periods (0x28: 1,650 and 1,680
frames) the whole never repeats: the MP3 runs to the end of the first cycle of the longest channel, or to 3
minutes.

| Piece | File | Where it plays | Length | Listen |
|---|---|---|---|---|
| 0x04 | d1 s480 | the opening (text in a window) (titulo:31BF) | 1:47 intro and 0:43 loop | <audio controls preload="none" src="musica/m_04.mp3"></audio> |
| 0x05 | d1 s480 | the opening (scene 5) (titulo:32B6) | 1:28, and ends | <audio controls preload="none" src="musica/m_05.mp3"></audio> |
| 0x06 | d1 s480 | the opening (first scene) (titulo:2C29) | 0:41 intro and 3:22 loop | <audio controls preload="none" src="musica/m_06.mp3"></audio> |
| 0x07 | d1 6B | scripts of rooms 03 24 | 0:34 intro and 0:45 loop | <audio controls preload="none" src="musica/m_07.mp3"></audio> |
| 0x08 | d1 6B | scripts of rooms 20 21 22 25 | 0:15 intro and 0:45 loop | <audio controls preload="none" src="musica/m_08.mp3"></audio> |
| 0x09 | d1 6B | not located | 0:36 intro and 0:50 loop | <audio controls preload="none" src="musica/m_09.mp3"></audio> |
| 0x0A | d1 6A | scripts of rooms 00 01 17 | 0:47 intro and 0:48 loop | <audio controls preload="none" src="musica/m_0A.mp3"></audio> |
| 0x0B, 0x3D, 0x4E | d1 6A, d2 6A, d2 7D | scripts of rooms 00 01 07 09 28 | 0:38 intro and 0:38 loop | <audio controls preload="none" src="musica/m_0B.mp3"></audio> |
| 0x0C | d1 6A | scripts of rooms 00 01 05 0C 17 | 0:46 intro and 1:00 loop | <audio controls preload="none" src="musica/m_0C.mp3"></audio> |
| 0x0D, 0x4D | d1 6A, d2 7D | scripts of rooms 00 01 07 27 28 | 0:30 intro and 0:45 loop | <audio controls preload="none" src="musica/m_0D.mp3"></audio> |
| 0x0E | banks 9-10 | scripts of rooms 01 02 03 04 0A 0E 14 17 18 26 | 0:26 intro and 0:26 loop | <audio controls preload="none" src="musica/m_0E.mp3"></audio> |
| 0x0F, 0x43 | d1 6C, d2 6C | scripts of rooms 02 0A 17 26 | 0:20 intro and 0:26 loop | <audio controls preload="none" src="musica/m_0F.mp3"></audio> |
| 0x10, 0x40 | d1 6B, d1 6C | scripts of rooms 01 02 17 23 26 | 0:32 intro and 0:34 loop | <audio controls preload="none" src="musica/m_10.mp3"></audio> |
| 0x11 | d2 6A | scripts of rooms 07 09 | 0:28 intro and 0:28 loop | <audio controls preload="none" src="musica/m_11.mp3"></audio> |
| 0x12 | d2 6A | scripts of rooms 07 09 | 0:28 intro and 0:23 loop | <audio controls preload="none" src="musica/m_12.mp3"></audio> |
| 0x13 | d1 6D | script of room 04 | 3:00: the channels never loop together | <audio controls preload="none" src="musica/m_13.mp3"></audio> |
| 0x14 | d1 6D | script of room 04 | 0:18 intro and 0:24 loop | <audio controls preload="none" src="musica/m_14.mp3"></audio> |
| 0x15 | d2 7D | script of room 05 | 0:22 intro and 0:42 loop | <audio controls preload="none" src="musica/m_15.mp3"></audio> |
| 0x17 | d2 6F | script of room 06 | 0:37 intro and 0:38 loop | <audio controls preload="none" src="musica/m_17.mp3"></audio> |
| 0x18 | d2 6D | scripts of rooms 07 08 | 0:11 intro and 0:34 loop | <audio controls preload="none" src="musica/m_18.mp3"></audio> |
| 0x19 | d3 86 | not located | 0:35 intro and 0:45 loop | <audio controls preload="none" src="musica/m_19.mp3"></audio> |
| 0x1A, 0x3B | d1 6D, d2 6D | scripts of rooms 08 0C 0D 27 28 | 8.6 s intro and 0:34 loop | <audio controls preload="none" src="musica/m_1A.mp3"></audio> |
| 0x1B | banks 9-10 | script of room 10; combat (the enemies not on the list) | 4.8 s intro and 0:26 loop | <audio controls preload="none" src="musica/m_1B.mp3"></audio> |
| 0x1C | banks 9-10 | scripts of rooms 0F 10 15; combat (enemies 0x35, 0x09, 0x0A, 0x12, 0x28, 0x13, 0x33, 0x29, 0x2A, 0x2B, 0x2C, 0x2E, 0x2F, 0x30, 0x3E, 0x27, 0x32, 0x42, 0x43) | 0:25 intro and 0:22 loop | <audio controls preload="none" src="musica/m_1C.mp3"></audio> |
| 0x1D, 0x3C, 0x47, 0x4F | d3 6E, d3 85, d3 86, d3 88 | combat (enemies 0x45) | 0:19 intro and 0:25 loop | <audio controls preload="none" src="musica/m_1D.mp3"></audio> |
| 0x1F | d1 6B | script of room 00 | 3:00: the channels never loop together | <audio controls preload="none" src="musica/m_1F.mp3"></audio> |
| 0x20 | d2 6D | scripts of rooms 0E 18 | 0:43 intro and 0:53 loop | <audio controls preload="none" src="musica/m_20.mp3"></audio> |
| 0x21 | d2 82 | scripts of rooms 18 2A | 0:25 intro and 0:34 loop | <audio controls preload="none" src="musica/m_21.mp3"></audio> |
| 0x22 | d1 6D | script of room 0B | 0:35 intro and 0:45 loop | <audio controls preload="none" src="musica/m_22.mp3"></audio> |
| 0x23, 0x42, 0x44, 0x45 | d1 6D, d2 6A, d2 6D, d2 82 | scripts of rooms 07 09 0D 18 | 0:20 intro and 0:19 loop | <audio controls preload="none" src="musica/m_23.mp3"></audio> |
| 0x24 | d3 83 | scripts of rooms 10 19 | 0:29 intro and 0:26 loop | <audio controls preload="none" src="musica/m_24.mp3"></audio> |
| 0x25 | d3 83 | script of room 0F | 0:43 intro and 0:22 loop | <audio controls preload="none" src="musica/m_25.mp3"></audio> |
| 0x26 | d1 6B | scripts of rooms 20 26 | 0:22 intro and 0:43 loop | <audio controls preload="none" src="musica/m_26.mp3"></audio> |
| 0x27 | d3 87 | the conversation scene of final_a (final_a:2354) | 0:59 intro and 1:46 loop | <audio controls preload="none" src="musica/m_27.mp3"></audio> |
| 0x28 | d3 84 | script of room 14 | 0:47: the channels never loop together | <audio controls preload="none" src="musica/m_28.mp3"></audio> |
| 0x29, 0x41 | d2 7D, d3 85 | scripts of rooms 07 09 0A | 0:31 intro and 1:00 loop | <audio controls preload="none" src="musica/m_29.mp3"></audio> |
| 0x2A | d3 88 | scripts of rooms 13 15 1A | 0:37 intro and 0:46 loop | <audio controls preload="none" src="musica/m_2A.mp3"></audio> |
| 0x2B | d3 86 | not located | 0:41 intro and 0:40 loop | <audio controls preload="none" src="musica/m_2B.mp3"></audio> |
| 0x2C | d3 87 | the ending (final_b:2133) | 2:41, and ends | <audio controls preload="none" src="musica/m_2C.mp3"></audio> |
| 0x2D | d3 87 | the credits (final_b:2298) | 1:20 intro and 1:09 loop | <audio controls preload="none" src="musica/m_2D.mp3"></audio> |
| 0x2E | banks 9-10 | GAME OVER (partida:A8CB) | 0:18 intro and 2:01 loop | <audio controls preload="none" src="musica/m_2E.mp3"></audio> |
| 0x2F | d2 6A | scripts of rooms 05 08 09 0A 0C 27 28 | 0:15 intro and 0:19 loop | <audio controls preload="none" src="musica/m_2F.mp3"></audio> |
| 0x30 | d2 6C | script of room 0A; the slot machine (ev74:6055) | 0:41 intro and 0:58 loop | <audio controls preload="none" src="musica/m_30.mp3"></audio> |
| 0x31 | d3 83 | script of room 11 | 3:00: the channels never loop together | <audio controls preload="none" src="musica/m_31.mp3"></audio> |
| 0x32 | d2 6A | script of room 3F | 4.2 s, and ends | <audio controls preload="none" src="musica/m_32.mp3"></audio> |
| 0x33 | d3 84 | combat (enemies 0x3B) | 7.0 s, and ends | <audio controls preload="none" src="musica/m_33.mp3"></audio> |
| 0x34 | d1 6D | script of room 02 | 0:10 intro and 0:58 loop | <audio controls preload="none" src="musica/m_34.mp3"></audio> |
| 0x35 | d2 6B | script of room 05 | 1.2 s, and ends | <audio controls preload="none" src="musica/m_35.mp3"></audio> |
| 0x36 | d2 6B | the nine holes (ev91:6178) | 0:19 intro and 0:26 loop | <audio controls preload="none" src="musica/m_36.mp3"></audio> |
| 0x37 | d2 6B | the nine holes (ev91:6297) | 3.2 s, and ends | <audio controls preload="none" src="musica/m_37.mp3"></audio> |
| 0x38 | d2 6B | the nine holes (ev91:629F) | 3.2 s, and ends | <audio controls preload="none" src="musica/m_38.mp3"></audio> |
| 0x39 | d1 6A | script of room 05 | 0:24, and ends | <audio controls preload="none" src="musica/m_39.mp3"></audio> |
| 0x3A | d2 6D | script of room 27 | 0:41 intro and 0:45 loop | <audio controls preload="none" src="musica/m_3A.mp3"></audio> |
| 0x3E | d1 DB | the title (titulo:5471) | 2:23, and ends | <audio controls preload="none" src="musica/m_3E.mp3"></audio> |
| 0x3F, 0x5B | d1 s480, d2 6A | the opening (state 7) (titulo:335A); battle won (pagina1_d1:5B05) | 1.8 s, and ends | <audio controls preload="none" src="musica/m_3F.mp3"></audio> |
| 0x46 | d3 88 | scripts of rooms 13 15 1A | 0:31 intro and 0:34 loop | <audio controls preload="none" src="musica/m_46.mp3"></audio> |
| 0x48 | d3 88 | scripts of rooms 13 15 1A | 0:26 intro and 0:34 loop | <audio controls preload="none" src="musica/m_48.mp3"></audio> |
| 0x49 | d3 6E | script of room 15 | 0:35 intro and 0:43 loop | <audio controls preload="none" src="musica/m_49.mp3"></audio> |
| 0x4A | d3 6E | an event of enemy 0x45 (enem_d3_D2:AF5A); combat (enemies 0x47) | 0:57 intro and 0:58 loop | <audio controls preload="none" src="musica/m_4A.mp3"></audio> |
| 0x4B | d3 6E | script of room 15 | 0:50 intro and 0:45 loop | <audio controls preload="none" src="musica/m_4B.mp3"></audio> |
| 0x4C | d1 6C | not located | 0:59 intro and 1:46 loop | <audio controls preload="none" src="musica/m_4C.mp3"></audio> |
| 0x50, 0x51, 0x52, 0x53, 0x54, 0x55, 0x56, 0x57, 0x58, 0x59, 0x80 | banks 9-10 | scripts of rooms 02 07 09 0D 15 17 18 26 | 2.2 s, and ends | <audio controls preload="none" src="musica/m_50.mp3"></audio> |
| 0x5A, 0x7C | d1 6C, d3 86 | script of room 17 | 3.8 s, and ends | <audio controls preload="none" src="musica/m_5A.mp3"></audio> |
| 0x5C | d1 6A | script of room 05 | 2.5 s, and ends | <audio controls preload="none" src="musica/m_5C.mp3"></audio> |
| 0x5D | d1 6C | script of room 17 | 0:41: the channels never loop together | <audio controls preload="none" src="musica/m_5D.mp3"></audio> |
| 0x5E | d1 6C | script of room 17 | 0.2 s, and ends | <audio controls preload="none" src="musica/m_5E.mp3"></audio> |
| 0x5F | d2 6B | script of room 05 | 0:16: the channels never loop together | <audio controls preload="none" src="musica/m_5F.mp3"></audio> |
| 0x73 | banks 9-10 | scripts of rooms 00 03 0E 18 20 21 22 24 25 26 28 2A | 1.4 s, and ends | <audio controls preload="none" src="musica/m_73.mp3"></audio> |
| 0x7F | banks 9-10 | not located | 1.3 s, and ends | <audio controls preload="none" src="musica/m_7F.mp3"></audio> |
| 0x86 | d1 DB | not located | 2.2 s, and ends | <audio controls preload="none" src="musica/m_86.mp3"></audio> |
