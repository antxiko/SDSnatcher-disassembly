# SD Snatcher - desensamblado

*(Also [in English](README.md).)*

El desensamblado de **SD Snatcher** (SDスナッチャー; Konami, 1990) para MSX2: un RPG de acción en tres discos de
720 KB, con un cartucho de sonido SCC+ con RAM y sin ROM.

- **71 módulos de código** que reensamblan byte a byte, y con ellos salen **los tres discos enteros** (`make
  verify`, sha1 de los volcados DMK, pista protegida incluida). 87.221 bytes de código; el 66,9 % del listado
  comentado y ninguna rutina floja.
- La **protección anticopia** explicada desde el código que la lee: un sector que tiene que fallar.
- **24 zonas de Neo Kobe** pintadas desde los discos (una, cotejada con el motor en marcha); **66 enemigos** en GIF,
  cada uno un turno de combate jugado por el propio código del juego; el intérprete de coma flotante del combate y
  sus curvas; los 35 objetos con sus cifras.
- **95 músicas** tocadas por el controlador de sonido del juego y cotejadas con openMSX.

## Las páginas

- [El juego](docs/es/EL-JUEGO.md) · [Los mapas](docs/es/LOS-MAPAS.md) · [Los enemigos](docs/es/LOS-ENEMIGOS.md) ·
  [El combate](docs/es/EL-COMBATE.md) · [Los objetos](docs/es/LOS-OBJETOS.md) · [La música](docs/es/LA-MUSICA.md) ·
  [Los textos](docs/es/LOS-TEXTOS.md)
- [Curiosidades](docs/es/CURIOSIDADES.md)
- [Por dentro](docs/es/POR-DENTRO.md)

## Reproducirlo

Las imágenes de los discos no se distribuyen. Pon tus tres `.dmk` en `disk/` (sha1 en `disk/SHA1SUMS`) y ejecuta
`make listado verify test`. Los detalles están en [Por dentro](docs/es/POR-DENTRO.md).

## Legal

El juego es de Konami y de sus titulares de derechos. La licencia de `LICENSE` cubre solo las herramientas, los
comentarios, el análisis y la documentación de aquí.
