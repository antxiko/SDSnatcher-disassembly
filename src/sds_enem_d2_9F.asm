; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_9F (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS fichas: las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus
;   sucesos, HL = su dibujo) hasta un 0 (combate 0x8333 ficha_enemigo); 3
;   fichas
;   0xae00..0xae16  (22 bytes)
DATA_fichas:
	defb 014h,016h,0aeh,000h,000h,055h,0afh,015h,06bh,0aeh,000h,000h,01eh,0b0h,00bh,0d0h	; ae00  .....U..k.......
	defb 0aeh,000h,000h,080h,0b1h,000h	; ae10

; ----------------------------------------------------------------------
; DATOS e14_lista: la lista del enemigo 0x14: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae16..0xae22  (12 bytes)
DATA_e14_lista:
	defb 022h,0aeh,05bh,0aeh,060h,0aeh,061h,0aeh,064h,0aeh,069h,0aeh	; ae16  ".[.`.a.d.i.

; ----------------------------------------------------------------------
; DATOS e14_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae22..0xae5b  (57 bytes)
DATA_e14_partes:
	defb 007h,000h,011h,000h,018h,000h,06ch,000h,000h,000h,000h,000h,000h,028h,073h,000h	; ae22  ......l......(s.
	defb 000h,01eh,000h,000h,000h,000h,073h,000h,000h,000h,000h,030h,000h,000h,073h,000h	; ae32  ......s....0..s.
	defb 000h,000h,000h,000h,000h,028h,073h,000h,000h,000h,011h,000h,000h,000h,06ch,000h	; ae42  .....(s.......l.
	defb 000h,000h,000h,000h,000h,000h,073h,000h,016h	; ae52  ......s..

; ----------------------------------------------------------------------
; DATOS e14_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae5b..0xae60  (5 bytes)
DATA_e14_lista1:
	defb 00ch,00bh,00dh,00eh,01ch	; ae5b

; ----------------------------------------------------------------------
; DATOS e14_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae60..0xae61  (1 bytes)
DATA_e14_lista2:
	defb 016h	; ae60

; ----------------------------------------------------------------------
; DATOS e14_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae61..0xae64  (3 bytes)
DATA_e14_lista3:
	defb 0ffh,0ffh,0ffh	; ae61

; ----------------------------------------------------------------------
; DATOS e14_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae64..0xae69  (5 bytes)
DATA_e14_lista4:
	defb 001h,000h,000h,06ah,0aeh	; ae64

; ======================================================================
; CODIGO 0xae69..0xae6b  (2 bytes)
; ======================================================================


e14_herido:		; La palabra 5 del enemigo 0x14: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae69   ; nada: la rutina esta vacia
e14_parte_0:		; Al enemigo 0x14 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae6a   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e15_lista: la lista del enemigo 0x15: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae6b..0xae77  (12 bytes)
DATA_e15_lista:
	defb 077h,0aeh,0c0h,0aeh,0c5h,0aeh,0c6h,0aeh,0c9h,0aeh,0ceh,0aeh	; ae6b  w...........

; ----------------------------------------------------------------------
; DATOS e15_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae77..0xaec0  (73 bytes)
DATA_e15_partes:
	defb 009h,000h,000h,000h,01eh,02ah,079h,000h,000h,000h,000h,000h,000h,000h,079h,000h	; ae77  .....*y.......y.
	defb 017h,000h,015h,000h,000h,000h,050h,000h,000h,016h,000h,000h,000h,00ch,079h,000h	; ae87  ......P.......y.
	defb 000h,000h,000h,000h,000h,00ch,079h,000h,000h,000h,000h,01eh,000h,008h,079h,000h	; ae97  ......y.......y.
	defb 000h,000h,000h,023h,000h,008h,079h,000h,000h,000h,015h,000h,000h,000h,050h,000h	; aea7  ...#..y.......P.
	defb 000h,000h,000h,032h,000h,000h,079h,000h,000h	; aeb7  ...2..y..

; ----------------------------------------------------------------------
; DATOS e15_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaec0..0xaec5  (5 bytes)
DATA_e15_lista1:
	defb 00dh,00eh,00fh,00fh,026h	; aec0

; ----------------------------------------------------------------------
; DATOS e15_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaec5..0xaec6  (1 bytes)
DATA_e15_lista2:
	defb 017h	; aec5

; ----------------------------------------------------------------------
; DATOS e15_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaec6..0xaec9  (3 bytes)
DATA_e15_lista3:
	defb 0ffh,0ffh,0ffh	; aec6

; ----------------------------------------------------------------------
; DATOS e15_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaec9..0xaece  (5 bytes)
DATA_e15_lista4:
	defb 001h,000h,000h,0cfh,0aeh	; aec9

; ======================================================================
; CODIGO 0xaece..0xaed0  (2 bytes)
; ======================================================================


e15_herido:		; La palabra 5 del enemigo 0x15: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aece   ; nada: la rutina esta vacia
e15_parte_0:		; Al enemigo 0x15 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aecf   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e0B_lista: la lista del enemigo 0x0B: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaed0..0xaedc  (12 bytes)
DATA_e0B_lista:
	defb 0dch,0aeh,045h,0afh,04ah,0afh,04bh,0afh,04eh,0afh,053h,0afh	; aed0  ..E.J.K.N.S.

; ----------------------------------------------------------------------
; DATOS e0B_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaedc..0xaf45  (105 bytes)
DATA_e0B_partes:
	defb 00dh,000h,000h,000h,00fh,000h,07fh,000h,018h,022h,000h,000h,000h,00ch,07fh,000h	; aedc  ........."......
	defb 000h,000h,000h,000h,000h,00ch,07fh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aeec  ................
	defb 000h,000h,000h,000h,000h,03fh,07fh,000h,000h,000h,000h,000h,000h,000h,07fh,000h	; aefc  .....?..........
	defb 000h,000h,000h,02ch,000h,000h,07fh,000h,000h,000h,009h,000h,000h,000h,054h,000h	; af0c  ...,..........T.
	defb 000h,000h,002h,000h,000h,000h,054h,000h,000h,000h,00dh,000h,000h,000h,054h,000h	; af1c  ......T.......T.
	defb 000h,000h,009h,000h,000h,000h,054h,000h,000h,000h,009h,000h,000h,000h,054h,000h	; af2c  ......T.......T.
	defb 000h,000h,000h,000h,000h,026h,07fh,000h,000h	; af3c  .....&...

; ----------------------------------------------------------------------
; DATOS e0B_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf45..0xaf4a  (5 bytes)
DATA_e0B_lista1:
	defb 01ch,01bh,016h,01ah,064h	; af45

; ----------------------------------------------------------------------
; DATOS e0B_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf4a..0xaf4b  (1 bytes)
DATA_e0B_lista2:
	defb 018h	; af4a

; ----------------------------------------------------------------------
; DATOS e0B_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf4b..0xaf4e  (3 bytes)
DATA_e0B_lista3:
	defb 080h,080h,0ffh	; af4b

; ----------------------------------------------------------------------
; DATOS e0B_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf4e..0xaf53  (5 bytes)
DATA_e0B_lista4:
	defb 001h,000h,000h,054h,0afh	; af4e

; ======================================================================
; CODIGO 0xaf53..0xaf55  (2 bytes)
; ======================================================================


e0B_herido:		; La palabra 5 del enemigo 0x0B: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af53   ; nada: la rutina esta vacia
e0B_parte_0:		; Al enemigo 0x0B le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af54   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e14_dibujo: el dibujo del enemigo 0x14: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf55..0xaf8f  (58 bytes)
DATA_e14_dibujo:
	defb 08fh,0afh,0c3h,0afh,0f7h,0afh,010h,0b0h,010h,0b0h,011h,0b0h,003h,005h,002h,000h	; af55  ................
	defb 000h,000h,000h,007h,004h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; af65  ................
	defb 000h,001h,002h,003h,005h,006h,001h,002h,004h,005h,006h,000h,007h,007h,007h,000h	; af75  ................
	defb 001h,042h,023h,045h,006h,001h,002h,024h,005h,006h	; af85  .B#E...$..

; ----------------------------------------------------------------------
; DATOS e14_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xaf8f..0xafc3  (52 bytes)
DATA_e14_dib0:
	defb 066h,067h,06fh,070h,078h,079h,081h,082h,068h,069h,071h,072h,07ah,07bh,083h,084h	; af8f  fgopxy..hiqrz{..
	defb 06ah,06bh,073h,074h,07ch,07dh,085h,086h,06ch,06dh,075h,076h,07eh,07fh,087h,088h	; af9f  jkst|}..lmuv~...
	defb 067h,06eh,070h,077h,079h,080h,082h,089h,000h,000h,000h,062h,000h,000h,063h,064h	; afaf  gnpwy......b..cd
	defb 000h,061h,065h,000h	; afbf

; ----------------------------------------------------------------------
; DATOS e14_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xafc3..0xaff7  (52 bytes)
DATA_e14_dib1:
	defb 000h,091h,000h,093h,000h,094h,000h,099h,068h,069h,071h,072h,095h,096h,000h,09ah	; afc3  ........hiqr....
	defb 06ah,06bh,073h,074h,07ch,07dh,085h,086h,06ch,06dh,075h,076h,097h,098h,09bh,000h	; afd3  jkst|}..lmuv....
	defb 092h,000h,093h,000h,094h,000h,099h,000h,000h,000h,000h,000h,000h,000h,000h,08eh	; afe3  ................
	defb 000h,000h,08fh,090h	; aff3

; ----------------------------------------------------------------------
; DATOS e14_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xaff7..0xb010  (25 bytes)
DATA_e14_dib2:
	defb 000h,000h,001h,0ffh,0fdh,0afh,001h,006h,0ffh,066h,08ah,06fh,08bh,078h,08ch,081h	; aff7  .........f.o.x..
	defb 08dh,08ah,06eh,08bh,077h,08ch,080h,08dh,089h	; b007  ..n.w....

; ----------------------------------------------------------------------
; DATOS e14_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb010..0xb01e  (14 bytes)
DATA_e14_dib3:
	defb 0ffh,019h,0b0h,01dh,0b0h,01dh,0b0h,01dh,0b0h,0feh,02ah,025h,0ffh,0ffh	; b010  ..........*%..

; ----------------------------------------------------------------------
; DATOS e15_dibujo: el dibujo del enemigo 0x15: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb01e..0xb05e  (64 bytes)
DATA_e15_dibujo:
	defb 05eh,0b0h,09eh,0b0h,0deh,0b0h,03bh,0b1h,05bh,0b1h,05ch,0b1h,003h,006h,002h,000h	; b01e  ^.......[.\.....
	defb 000h,000h,000h,009h,009h,004h,006h,001h,007h,001h,000h,000h,000h,009h,001h,001h	; b02e  ................
	defb 002h,000h,003h,003h,004h,005h,008h,008h,000h,003h,006h,007h,008h,000h,000h,009h	; b03e  ................
	defb 001h,001h,002h,000h,003h,003h,024h,025h,008h,008h,003h,003h,026h,047h,008h,008h	; b04e  ......$%....&G..

; ----------------------------------------------------------------------
; DATOS e15_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb05e..0xb09e  (64 bytes)
DATA_e15_dib0:
	defb 09fh,0a0h,0a7h,0a8h,0a1h,0a2h,0a9h,0aah,0a3h,0a4h,0abh,000h,000h,0ach,000h,0b6h	; b05e  ................
	defb 0adh,0aeh,0b7h,0b8h,000h,0c0h,000h,000h,0c1h,0c2h,0cah,0cbh,0afh,0b0h,0b9h,0bah	; b06e  ................
	defb 0b1h,0b2h,0bbh,0bch,0c3h,0c4h,0cch,0cdh,0c5h,0c6h,0ceh,0cfh,0b3h,0b4h,0bdh,0beh	; b07e  ................
	defb 0b5h,000h,0bfh,000h,0c7h,0c8h,0d0h,0d1h,0c9h,000h,000h,000h,09dh,09eh,0a5h,0a6h	; b08e  ................

; ----------------------------------------------------------------------
; DATOS e15_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb09e..0xb0de  (64 bytes)
DATA_e15_dib1:
	defb 0e9h,0eah,0edh,0eeh,0eah,000h,0efh,0f0h,0ebh,000h,0f1h,000h,000h,0f2h,000h,0f6h	; b09e  ................
	defb 0f3h,0f4h,0f7h,0f8h,000h,0fah,000h,000h,0fbh,0fch,0feh,0ffh,0afh,0b0h,0b9h,0bah	; b0ae  ................
	defb 0b1h,0b2h,0bbh,0bch,0c3h,0c4h,0cch,0cdh,0c5h,0c6h,0ceh,0cfh,0f3h,0f4h,0f7h,0f8h	; b0be  ................
	defb 0f5h,000h,0f9h,000h,0fbh,0fch,0feh,0ffh,0fdh,000h,000h,000h,000h,0e8h,000h,0ech	; b0ce  ................

; ----------------------------------------------------------------------
; DATOS e15_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0de..0xb13b  (93 bytes)
DATA_e15_dib2:
	defb 000h,000h,001h,002h,003h,0ffh,0eah,0b0h,00dh,0b1h,013h,0b1h,003h,008h,0ffh,000h	; b0de  ................
	defb 0d2h,000h,0d7h,0d3h,0aeh,0d8h,0d9h,000h,0deh,000h,000h,0dfh,0e0h,0e4h,0e5h,0b3h	; b0ee  ................
	defb 0d5h,0dbh,0dch,0d6h,000h,0ddh,000h,0e1h,0e2h,0e6h,0e7h,0e3h,000h,000h,000h,004h	; b0fe  ................
	defb 0ffh,0d4h,0b0h,0dah,0bah,004h,003h,008h,0ffh,0d4h,0b0h,0dah,0bah,000h,0d2h,000h	; b10e  ................
	defb 0d7h,0d3h,0aeh,0d8h,0d9h,000h,0deh,000h,000h,0dfh,0e0h,0e4h,0e5h,0b3h,0d5h,0dbh	; b11e  ................
	defb 0dch,0d6h,000h,0ddh,000h,0e1h,0e2h,0e6h,0e7h,0e3h,000h,000h,000h	; b12e  .............

; ----------------------------------------------------------------------
; DATOS e15_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb13b..0xb143  (8 bytes)
DATA_e15_dib3:
	defb 043h,0b1h,049h,0b1h,04fh,0b1h,055h,0b1h	; b13b  C.I.O.U.

; ----------------------------------------------------------------------
; DATOS e15_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb143..0xb149  (6 bytes)
DATA_e15_dib3_1:
	defb 009h,0ffh,05dh,05eh,05fh,060h	; b143

; ----------------------------------------------------------------------
; DATOS e15_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb149..0xb14f  (6 bytes)
DATA_e15_dib3_2:
	defb 009h,0ffh,09dh,05eh,05fh,060h	; b149

; ----------------------------------------------------------------------
; DATOS e15_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb14f..0xb155  (6 bytes)
DATA_e15_dib3_3:
	defb 009h,0ffh,09dh,09eh,05fh,060h	; b14f

; ----------------------------------------------------------------------
; DATOS e15_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb155..0xb15b  (6 bytes)
DATA_e15_dib3_4:
	defb 009h,0ffh,09dh,09eh,05fh,0a6h	; b155

; ----------------------------------------------------------------------
; DATOS e15_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb15b..0xb180  (37 bytes)
DATA_e15_dib4:
	defb 0ffh,064h,0b1h,077h,0b1h,07bh,0b1h,07fh,0b1h,001h,001h,002h,0feh,005h,015h,003h	; b15b  .d.w.{..........
	defb 0feh,005h,01ah,004h,0feh,00ah,01ah,000h,0feh,00ah,015h,0ffh,0feh,028h,028h,0ffh	; b16b  .............((.
	defb 0feh,028h,037h,0ffh,0ffh	; b17b

; ----------------------------------------------------------------------
; DATOS e0B_dibujo: el dibujo del enemigo 0x0B: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb180..0xb1d8  (88 bytes)
DATA_e0B_dibujo:
	defb 0d8h,0b1h,038h,0b2h,098h,0b2h,0a8h,0b2h,0a8h,0b2h,0a9h,0b2h,006h,005h,005h,000h	; b180  ..8.............
	defb 001h,000h,001h,00dh,007h,005h,000h,000h,000h,000h,007h,005h,000h,00dh,00dh,001h	; b190  ................
	defb 000h,000h,002h,003h,003h,000h,007h,005h,005h,006h,006h,007h,008h,009h,00ah,000h	; b1a0  ................
	defb 00ch,008h,000h,00ah,00bh,00ch,000h,000h,00ah,00bh,000h,00dh,00dh,001h,000h,002h	; b1b0  ................
	defb 022h,023h,003h,000h,007h,005h,025h,006h,006h,007h,008h,009h,00ah,000h,00ch,008h	; b1c0  "#....%.........
	defb 000h,00ah,00bh,00ch,00ch,000h,00ah,00bh	; b1d0  ........

; ----------------------------------------------------------------------
; DATOS e0B_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1d8..0xb238  (96 bytes)
DATA_e0B_dib0:
	defb 004h,005h,00ah,00bh,000h,000h,000h,012h,00ch,00dh,013h,014h,00eh,00fh,015h,016h	; b1d8  ................
	defb 010h,011h,017h,018h,01bh,01ch,000h,025h,01dh,01eh,026h,027h,01fh,020h,028h,029h	; b1e8  .......%..&'. ()
	defb 021h,022h,02ah,02bh,019h,01ah,023h,024h,02ch,02dh,034h,035h,02eh,02fh,036h,037h	; b1f8  !"*+..#$,-45./67
	defb 03eh,03fh,046h,047h,030h,031h,038h,039h,032h,033h,03ah,03bh,040h,041h,048h,049h	; b208  >?FG018923:.@AHI
	defb 050h,051h,000h,000h,042h,043h,04ah,04bh,052h,053h,057h,058h,03ch,03dh,044h,045h	; b218  PQ..BCJKRSWX<=DE
	defb 04ch,04dh,054h,055h,04eh,04fh,056h,000h,08dh,001h,006h,007h,002h,003h,008h,009h	; b228  LMTUNOV.........

; ----------------------------------------------------------------------
; DATOS e0B_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb238..0xb298  (96 bytes)
DATA_e0B_dib1:
	defb 000h,000h,05fh,000h,000h,000h,000h,000h,00ch,00dh,013h,014h,00eh,00fh,015h,016h	; b238  .._.............
	defb 060h,000h,061h,000h,063h,064h,000h,067h,01dh,01eh,026h,027h,065h,066h,068h,069h	; b248  `.a.cd.g..&'efhi
	defb 000h,000h,000h,000h,000h,062h,000h,000h,000h,000h,000h,000h,06ah,06bh,06fh,070h	; b258  .....b......jkop
	defb 076h,077h,07ch,07dh,06ch,06dh,071h,072h,06eh,000h,073h,074h,078h,079h,07eh,07fh	; b268  vw|}lmqrn.stxy~.
	defb 085h,086h,000h,000h,000h,000h,080h,081h,087h,088h,08bh,08ch,000h,075h,07ah,07bh	; b278  .............uz{
	defb 082h,083h,000h,089h,084h,000h,08ah,000h,000h,000h,05bh,05ch,000h,000h,05dh,05eh	; b288  ..........[\..]^

; ----------------------------------------------------------------------
; DATOS e0B_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb298..0xb2a8  (16 bytes)
DATA_e0B_dib2:
	defb 002h,000h,001h,0ffh,09eh,0b2h,003h,0ffh,059h,05ah,015h,016h,010h,011h,017h,018h	; b298  ........YZ......

; ----------------------------------------------------------------------
; DATOS e0B_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb2a8..0xb600  (856 bytes)
DATA_e0B_dib3:
	defb 0ffh,0b1h,0b2h,0b5h,0b2h,0b5h,0b2h,0b6h,0b2h,0feh,03ah,007h,0ffh,0ffh,0feh,03ah	; b2a8  ..........:....:
	defb 007h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b308  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b318  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b328  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b338  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b348  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b358  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b368  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b378  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b388  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b398  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b408  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b418  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b428  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b438  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b448  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b458  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b468  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b478  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b488  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b498  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b508  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b518  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b528  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b538  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b548  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b558  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b568  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b578  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b588  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b598  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b5f8  ........
