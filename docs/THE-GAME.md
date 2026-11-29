# The game

**SD Snatcher** (Konami, 1990) is an action RPG for the MSX2: three 720 KB disks, a save disk and a sound
cartridge of its own (an SCC+ with RAM, see [Under the hood](UNDER-THE-HOOD.html)). It tells the story of Snatcher
with the characters drawn small: Gillian Seed, a Runner of the JUNKER agency, goes through the zones of Neo Kobe
and fights the Snatchers in turn-based battles.

Every GIF on this site was played by the game itself, run from the disks in `tools/sds_run.py`, at 60 frames a
second.

## The presentation

![The presentation](imagenes/juego/presentacion.gif)

After the opening (in [The texts](THE-TEXTS.html), translated), Gillian fires and the title appears.

## Walking around Neo Kobe

![Gillian walking](imagenes/juego/andar.gif)

Gillian moves with the cursor keys through rooms made of 8 x 8 blocks; below, his status: name, level (LV), money,
life (LIFE) and strength, defence and speed (STR, DEF, SPD). Stepping on certain places makes the room's script
bring up a text. The whole zones are in [The maps](THE-MAPS.html).

## The combat

![A combat turn](imagenes/enemigos/enemigo_01.gif)

On the combat screen, every turn the player picks what to do (ATTACK) and with which
gun of the three slots, and brings the **sight** over the enemy with the cursor keys: each press moves it 2 cells
(0x6C1A) and fire fixes it (0x6C77). The shot goes off, the damage report (「テキ・ダメージ・リポート」, "enemy damage
report") comes up and then the enemy fires. In the GIF, enemy 0x01 loses 3 life to Gillian's BLASTER
shot. The combat's sums are in [The combat](THE-COMBAT.html), and all the enemies in
[The enemies](THE-ENEMIES.html).
