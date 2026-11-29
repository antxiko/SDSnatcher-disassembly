; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_A2 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS fichas: las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus
;   sucesos, HL = su dibujo) hasta un 0 (combate 0x8333 ficha_enemigo); 4
;   fichas
;   0xae00..0xae1d  (29 bytes)
DATA_fichas:
	defb 010h,01dh,0aeh,000h,000h,0c1h,0afh,011h,0a2h,0aeh,000h,000h,057h,0b1h,014h,007h	; ae00  ............W...
	defb 0afh,000h,000h,09fh,0b2h,015h,05ch,0afh,000h,000h,068h,0b3h,000h	; ae10  ......\...h..

; ----------------------------------------------------------------------
; DATOS e10_lista: la lista del enemigo 0x10: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae1d..0xae29  (12 bytes)
DATA_e10_lista:
	defb 029h,0aeh,092h,0aeh,097h,0aeh,098h,0aeh,09bh,0aeh,0a0h,0aeh	; ae1d  )...........

; ----------------------------------------------------------------------
; DATOS e10_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae29..0xae92  (105 bytes)
DATA_e10_partes:
	defb 00dh,00ch,000h,000h,000h,000h,072h,000h,000h,006h,000h,000h,004h,000h,02dh,000h	; ae29  ......r.......-.
	defb 000h,000h,000h,00fh,000h,000h,0cdh,000h,000h,00ch,000h,000h,000h,018h,072h,000h	; ae39  ..............r.
	defb 000h,000h,000h,00fh,000h,000h,0cdh,000h,000h,000h,007h,000h,000h,000h,03ch,000h	; ae49  ..............<.
	defb 000h,000h,000h,000h,000h,038h,072h,000h,000h,000h,007h,000h,000h,000h,03ch,000h	; ae59  .....8r.......<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,000h,000h,000h,03ch,000h	; ae69  ..............<.
	defb 000h,000h,00ah,000h,000h,000h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae79  ......<.........
	defb 000h,006h,000h,000h,004h,000h,02dh,000h,000h	; ae89  ......-..

; ----------------------------------------------------------------------
; DATOS e10_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae92..0xae97  (5 bytes)
DATA_e10_lista1:
	defb 00ah,00ch,009h,009h,011h	; ae92

; ----------------------------------------------------------------------
; DATOS e10_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae97..0xae98  (1 bytes)
DATA_e10_lista2:
	defb 012h	; ae97

; ----------------------------------------------------------------------
; DATOS e10_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae98..0xae9b  (3 bytes)
DATA_e10_lista3:
	defb 0ffh,0ffh,0ffh	; ae98

; ----------------------------------------------------------------------
; DATOS e10_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae9b..0xaea0  (5 bytes)
DATA_e10_lista4:
	defb 001h,000h,000h,0a1h,0aeh	; ae9b

; ======================================================================
; CODIGO 0xaea0..0xaea2  (2 bytes)
; ======================================================================


e10_herido:		; La palabra 5 del enemigo 0x10: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aea0   ; nada: la rutina esta vacia
e10_parte_0:		; Al enemigo 0x10 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aea1   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e11_lista: la lista del enemigo 0x11: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaea2..0xaeae  (12 bytes)
DATA_e11_lista:
	defb 0aeh,0aeh,0f7h,0aeh,0fch,0aeh,0fdh,0aeh,000h,0afh,005h,0afh	; aea2  ............

; ----------------------------------------------------------------------
; DATOS e11_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaeae..0xaef7  (73 bytes)
DATA_e11_partes:
	defb 009h,000h,000h,014h,000h,000h,065h,000h,000h,022h,000h,000h,000h,000h,065h,000h	; aeae  ......e.."....e.
	defb 000h,000h,000h,000h,000h,011h,065h,000h,013h,000h,009h,000h,000h,000h,043h,000h	; aebe  ......e.......C.
	defb 000h,000h,000h,000h,000h,023h,065h,000h,000h,000h,009h,000h,000h,000h,043h,000h	; aece  .....#e.......C.
	defb 000h,000h,009h,000h,000h,000h,043h,000h,000h,000h,009h,000h,000h,000h,043h,000h	; aede  ......C.......C.
	defb 000h,000h,000h,000h,00ah,011h,065h,000h,000h	; aeee  ......e..

; ----------------------------------------------------------------------
; DATOS e11_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaef7..0xaefc  (5 bytes)
DATA_e11_lista1:
	defb 00ah,00ch,009h,009h,012h	; aef7

; ----------------------------------------------------------------------
; DATOS e11_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaefc..0xaefd  (1 bytes)
DATA_e11_lista2:
	defb 013h	; aefc

; ----------------------------------------------------------------------
; DATOS e11_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaefd..0xaf00  (3 bytes)
DATA_e11_lista3:
	defb 0ffh,0ffh,0ffh	; aefd

; ----------------------------------------------------------------------
; DATOS e11_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf00..0xaf05  (5 bytes)
DATA_e11_lista4:
	defb 001h,000h,000h,006h,0afh	; af00

; ======================================================================
; CODIGO 0xaf05..0xaf07  (2 bytes)
; ======================================================================


e11_herido:		; La palabra 5 del enemigo 0x11: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af05   ; nada: la rutina esta vacia
e11_parte_0:		; Al enemigo 0x11 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af06   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e14_lista: la lista del enemigo 0x14: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf07..0xaf13  (12 bytes)
DATA_e14_lista:
	defb 013h,0afh,04ch,0afh,051h,0afh,052h,0afh,055h,0afh,05ah,0afh	; af07  ..L.Q.R.U.Z.

; ----------------------------------------------------------------------
; DATOS e14_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf13..0xaf4c  (57 bytes)
DATA_e14_partes:
	defb 007h,000h,011h,000h,018h,000h,06ch,000h,000h,000h,000h,000h,000h,028h,073h,000h	; af13  ......l......(s.
	defb 000h,01eh,000h,000h,000h,000h,073h,000h,000h,000h,000h,030h,000h,000h,073h,000h	; af23  ......s....0..s.
	defb 000h,000h,000h,000h,000h,028h,073h,000h,000h,000h,011h,000h,000h,000h,06ch,000h	; af33  .....(s.......l.
	defb 000h,000h,000h,000h,000h,000h,073h,000h,016h	; af43  ......s..

; ----------------------------------------------------------------------
; DATOS e14_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf4c..0xaf51  (5 bytes)
DATA_e14_lista1:
	defb 00ch,00bh,00dh,00eh,01ch	; af4c

; ----------------------------------------------------------------------
; DATOS e14_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf51..0xaf52  (1 bytes)
DATA_e14_lista2:
	defb 016h	; af51

; ----------------------------------------------------------------------
; DATOS e14_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf52..0xaf55  (3 bytes)
DATA_e14_lista3:
	defb 0ffh,0ffh,0ffh	; af52

; ----------------------------------------------------------------------
; DATOS e14_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf55..0xaf5a  (5 bytes)
DATA_e14_lista4:
	defb 001h,000h,000h,05bh,0afh	; af55

; ======================================================================
; CODIGO 0xaf5a..0xaf5c  (2 bytes)
; ======================================================================


e14_herido:		; La palabra 5 del enemigo 0x14: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af5a   ; nada: la rutina esta vacia
e14_parte_0:		; Al enemigo 0x14 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af5b   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e15_lista: la lista del enemigo 0x15: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf5c..0xaf68  (12 bytes)
DATA_e15_lista:
	defb 068h,0afh,0b1h,0afh,0b6h,0afh,0b7h,0afh,0bah,0afh,0bfh,0afh	; af5c  h...........

; ----------------------------------------------------------------------
; DATOS e15_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf68..0xafb1  (73 bytes)
DATA_e15_partes:
	defb 009h,000h,000h,000h,01eh,02ah,079h,000h,000h,000h,000h,000h,000h,000h,079h,000h	; af68  .....*y.......y.
	defb 017h,000h,015h,000h,000h,000h,050h,000h,000h,016h,000h,000h,000h,00ch,079h,000h	; af78  ......P.......y.
	defb 000h,000h,000h,000h,000h,00ch,079h,000h,000h,000h,000h,01eh,000h,008h,079h,000h	; af88  ......y.......y.
	defb 000h,000h,000h,023h,000h,008h,079h,000h,000h,000h,015h,000h,000h,000h,050h,000h	; af98  ...#..y.......P.
	defb 000h,000h,000h,032h,000h,000h,079h,000h,000h	; afa8  ...2..y..

; ----------------------------------------------------------------------
; DATOS e15_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafb1..0xafb6  (5 bytes)
DATA_e15_lista1:
	defb 00dh,00eh,00fh,00fh,026h	; afb1

; ----------------------------------------------------------------------
; DATOS e15_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafb6..0xafb7  (1 bytes)
DATA_e15_lista2:
	defb 017h	; afb6

; ----------------------------------------------------------------------
; DATOS e15_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafb7..0xafba  (3 bytes)
DATA_e15_lista3:
	defb 0ffh,0ffh,0ffh	; afb7

; ----------------------------------------------------------------------
; DATOS e15_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafba..0xafbf  (5 bytes)
DATA_e15_lista4:
	defb 001h,000h,000h,0c0h,0afh	; afba

; ======================================================================
; CODIGO 0xafbf..0xafc1  (2 bytes)
; ======================================================================


e15_herido:		; La palabra 5 del enemigo 0x15: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afbf   ; nada: la rutina esta vacia
e15_parte_0:		; Al enemigo 0x15 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afc0   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e10_dibujo: el dibujo del enemigo 0x10: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafc1..0xb019  (88 bytes)
DATA_e10_dibujo:
	defb 019h,0b0h,071h,0b0h,0c9h,0b0h,045h,0b1h,045h,0b1h,046h,0b1h,005h,006h,003h,000h	; afc1  ..q...E.E.F.....
	defb 001h,082h,000h,00dh,003h,001h,005h,001h,000h,000h,000h,000h,000h,00dh,001h,001h	; afd1  ................
	defb 002h,000h,000h,003h,004h,004h,005h,000h,000h,006h,007h,007h,008h,000h,000h,006h	; afe1  ................
	defb 00ah,00bh,008h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,001h,001h,002h,000h	; aff1  ................
	defb 000h,003h,044h,024h,005h,000h,006h,006h,027h,027h,008h,008h,006h,006h,00ah,00bh	; b001  ..D$....''......
	defb 008h,008h,000h,000h,00ah,00bh,000h,000h	; b011  ........

; ----------------------------------------------------------------------
; DATOS e10_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb019..0xb071  (88 bytes)
DATA_e10_dib0:
	defb 060h,061h,066h,067h,062h,063h,068h,069h,000h,000h,06ah,06bh,000h,06ch,000h,072h	; b019  `afgbchi..jk.l.r
	defb 06dh,06eh,073h,074h,06fh,070h,075h,076h,071h,000h,077h,000h,000h,000h,000h,000h	; b029  mnstopuvq.w.....
	defb 078h,079h,080h,081h,000h,000h,000h,000h,088h,089h,090h,091h,07ah,07bh,082h,083h	; b039  xy..........z{..
	defb 07ch,07dh,084h,085h,07eh,07fh,086h,087h,000h,000h,000h,000h,08eh,08fh,096h,097h	; b049  |}..~...........
	defb 000h,000h,000h,000h,08ah,08bh,092h,093h,000h,000h,000h,000h,08ch,08dh,094h,095h	; b059  ................
	defb 000h,000h,000h,000h,000h,000h,064h,065h	; b069  ......de

; ----------------------------------------------------------------------
; DATOS e10_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb071..0xb0c9  (88 bytes)
DATA_e10_dib1:
	defb 000h,000h,0b1h,0b2h,000h,000h,0b3h,0b4h,000h,000h,0b5h,000h,000h,000h,000h,000h	; b071  ................
	defb 06dh,06eh,073h,074h,06fh,070h,075h,076h,000h,000h,000h,000h,000h,000h,000h,000h	; b081  mnstopuv........
	defb 000h,000h,000h,0b6h,000h,000h,000h,000h,000h,0bah,000h,000h,07ah,07bh,082h,083h	; b091  ............z{..
	defb 07ch,07dh,084h,085h,000h,000h,0b7h,000h,000h,000h,000h,000h,0bah,000h,000h,000h	; b0a1  |}..............
	defb 000h,000h,000h,000h,000h,0b8h,000h,000h,000h,000h,000h,000h,0b9h,000h,000h,000h	; b0b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0b0h	; b0c1  ........

; ----------------------------------------------------------------------
; DATOS e10_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0c9..0xb145  (124 bytes)
DATA_e10_dib2:
	defb 000h,000h,000h,001h,002h,001h,002h,000h,000h,000h,000h,000h,000h,0ffh,0dbh,0b0h	; b0c9  ................
	defb 010h,0b1h,006h,008h,00ah,00bh,0ffh,000h,000h,000h,098h,078h,079h,099h,081h,000h	; b0d9  ...........xy...
	defb 09ch,000h,000h,088h,089h,090h,091h,07eh,07fh,086h,09ah,000h,000h,09bh,000h,08eh	; b0e9  .......~........
	defb 08fh,096h,097h,09dh,000h,000h,000h,08ah,08bh,09eh,09fh,0a2h,000h,000h,000h,08ch	; b0f9  ................
	defb 08dh,0a0h,0a1h,000h,0a3h,000h,000h,006h,008h,00ah,00bh,0ffh,000h,000h,000h,0a4h	; b109  ................
	defb 078h,079h,0a5h,081h,000h,0a8h,000h,000h,0a9h,089h,090h,091h,07eh,07fh,086h,0a6h	; b119  xy..........~...
	defb 000h,000h,0a7h,000h,08eh,0aah,096h,097h,0abh,000h,000h,000h,08ah,08bh,0ach,0adh	; b129  ................
	defb 000h,000h,000h,000h,08ch,08dh,0aeh,0afh,000h,000h,000h,000h	; b139  ............

; ----------------------------------------------------------------------
; DATOS e10_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb145..0xb157  (18 bytes)
DATA_e10_dib3:
	defb 0ffh,04eh,0b1h,052h,0b1h,056h,0b1h,056h,0b1h,0feh,015h,01bh,0ffh,0feh,015h,044h	; b145  .N.R.V.V.......D
	defb 0ffh,0ffh	; b155

; ----------------------------------------------------------------------
; DATOS e11_dibujo: el dibujo del enemigo 0x11: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb157..0xb193  (60 bytes)
DATA_e11_dibujo:
	defb 093h,0b1h,0d3h,0b1h,013h,0b2h,091h,0b2h,091h,0b2h,092h,0b2h,004h,004h,003h,000h	; b157  ................
	defb 001h,082h,000h,009h,001h,005h,000h,000h,000h,000h,000h,000h,009h,001h,002h,003h	; b167  ................
	defb 004h,005h,005h,006h,000h,007h,008h,000h,000h,000h,000h,000h,009h,001h,022h,003h	; b177  ..............".
	defb 004h,025h,025h,006h,007h,027h,028h,008h,007h,007h,008h,008h	; b187  .%%..'(.....

; ----------------------------------------------------------------------
; DATOS e11_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb193..0xb1d3  (64 bytes)
DATA_e11_dib0:
	defb 0bdh,0beh,0c5h,0c6h,0bfh,0c0h,0c7h,0c8h,0c1h,0c2h,0c9h,0cah,0cbh,0cch,0d3h,0d4h	; b193  ................
	defb 0cdh,0ceh,0d5h,0d6h,0cfh,0d0h,0d7h,0d8h,0d1h,0d2h,0d9h,0dah,000h,000h,000h,000h	; b1a3  ................
	defb 0dbh,0dch,0dfh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,0ddh,0deh,0e1h,0e2h	; b1b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bbh,0bch,0c3h,0c4h	; b1c3  ................

; ----------------------------------------------------------------------
; DATOS e11_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb1d3..0xb213  (64 bytes)
DATA_e11_dib1:
	defb 000h,0e3h,0e6h,0e7h,0bfh,0c0h,0c7h,0c8h,0e4h,000h,0e8h,000h,000h,000h,000h,000h	; b1d3  ................
	defb 0cdh,0ceh,0d5h,0d6h,0cfh,0d0h,0d7h,0d8h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e3  ................
	defb 0dbh,0dch,0dfh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,0ddh,0deh,0e1h,0e2h	; b1f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e5h	; b203  ................

; ----------------------------------------------------------------------
; DATOS e11_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb213..0xb291  (126 bytes)
DATA_e11_dib2:
	defb 000h,000h,000h,001h,002h,001h,002h,000h,000h,000h,000h,000h,000h,0ffh,025h,0b2h	; b213  ..............%.
	defb 05bh,0b2h,004h,005h,006h,007h,008h,0ffh,0e9h,0cch,0ebh,0ech,0cdh,0ceh,0d5h,0d6h	; b223  [...............
	defb 0cfh,0d0h,0d7h,0d8h,0d1h,0eah,0edh,0eeh,000h,000h,000h,0efh,0dbh,0dch,0f0h,0e0h	; b233  ................
	defb 000h,0f3h,000h,000h,0f4h,000h,000h,000h,0ddh,0deh,0e1h,0f1h,000h,000h,0f2h,000h	; b243  ................
	defb 000h,0f5h,000h,000h,0f6h,000h,000h,000h,004h,005h,006h,007h,008h,0ffh,0f7h,0cch	; b253  ................
	defb 0f9h,0ech,0cdh,0ceh,0d5h,0d6h,0cfh,0d0h,0d7h,0d8h,0d1h,0f8h,0edh,0fah,000h,000h	; b263  ................
	defb 000h,0fbh,0dbh,0dch,0f0h,0e0h,000h,0fdh,000h,000h,0feh,000h,000h,000h,0ddh,0deh	; b273  ................
	defb 0e1h,0f1h,000h,000h,0fch,000h,000h,0ffh,000h,000h,0fdh,000h,000h,000h	; b283  ..............

; ----------------------------------------------------------------------
; DATOS e11_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb291..0xb29f  (14 bytes)
DATA_e11_dib3:
	defb 0ffh,09ah,0b2h,09eh,0b2h,09eh,0b2h,09eh,0b2h,0feh,00ah,017h,0ffh,0ffh	; b291  ..............

; ----------------------------------------------------------------------
; DATOS e14_dibujo: el dibujo del enemigo 0x14: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb29f..0xb2d9  (58 bytes)
DATA_e14_dibujo:
	defb 0d9h,0b2h,00dh,0b3h,041h,0b3h,05ah,0b3h,05ah,0b3h,05bh,0b3h,003h,005h,002h,000h	; b29f  ....A.Z.Z.[.....
	defb 000h,000h,000h,007h,004h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; b2af  ................
	defb 000h,001h,002h,003h,005h,006h,001h,002h,004h,005h,006h,000h,007h,007h,007h,000h	; b2bf  ................
	defb 001h,042h,023h,045h,006h,001h,002h,024h,005h,006h	; b2cf  .B#E...$..

; ----------------------------------------------------------------------
; DATOS e14_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2d9..0xb30d  (52 bytes)
DATA_e14_dib0:
	defb 066h,067h,06fh,070h,078h,079h,081h,082h,068h,069h,071h,072h,07ah,07bh,083h,084h	; b2d9  fgopxy..hiqrz{..
	defb 06ah,06bh,073h,074h,07ch,07dh,085h,086h,06ch,06dh,075h,076h,07eh,07fh,087h,088h	; b2e9  jkst|}..lmuv~...
	defb 067h,06eh,070h,077h,079h,080h,082h,089h,000h,000h,000h,062h,000h,000h,063h,064h	; b2f9  gnpwy......b..cd
	defb 000h,061h,065h,000h	; b309

; ----------------------------------------------------------------------
; DATOS e14_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb30d..0xb341  (52 bytes)
DATA_e14_dib1:
	defb 000h,091h,000h,093h,000h,094h,000h,099h,068h,069h,071h,072h,095h,096h,000h,09ah	; b30d  ........hiqr....
	defb 06ah,06bh,073h,074h,07ch,07dh,085h,086h,06ch,06dh,075h,076h,097h,095h,09bh,000h	; b31d  jkst|}..lmuv....
	defb 091h,000h,093h,000h,094h,000h,099h,000h,000h,000h,000h,000h,000h,000h,000h,08eh	; b32d  ................
	defb 000h,000h,000h,000h	; b33d

; ----------------------------------------------------------------------
; DATOS e14_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb341..0xb35a  (25 bytes)
DATA_e14_dib2:
	defb 000h,000h,001h,0ffh,047h,0b3h,001h,006h,0ffh,066h,08ah,06fh,08bh,078h,08ch,081h	; b341  ....G....f.o.x..
	defb 08dh,08ah,06eh,08bh,077h,08ch,080h,08dh,089h	; b351  ..n.w....

; ----------------------------------------------------------------------
; DATOS e14_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb35a..0xb368  (14 bytes)
DATA_e14_dib3:
	defb 0ffh,063h,0b3h,067h,0b3h,067h,0b3h,067h,0b3h,0feh,02ah,025h,0ffh,0ffh	; b35a  .c.g.g.g..*%..

; ----------------------------------------------------------------------
; DATOS e15_dibujo: el dibujo del enemigo 0x15: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb368..0xb3a8  (64 bytes)
DATA_e15_dibujo:
	defb 0a8h,0b3h,0e8h,0b3h,028h,0b4h,085h,0b4h,0a5h,0b4h,0a6h,0b4h,003h,006h,002h,000h	; b368  ....(...........
	defb 000h,000h,000h,009h,009h,004h,006h,001h,007h,001h,000h,000h,000h,009h,001h,001h	; b378  ................
	defb 002h,000h,003h,003h,004h,005h,008h,008h,000h,003h,006h,007h,008h,000h,000h,009h	; b388  ................
	defb 001h,001h,002h,000h,003h,003h,024h,025h,008h,008h,003h,003h,026h,047h,008h,008h	; b398  ......$%....&G..

; ----------------------------------------------------------------------
; DATOS e15_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb3a8..0xb3e8  (64 bytes)
DATA_e15_dib0:
	defb 09fh,0a0h,0a7h,0a8h,0a1h,0a2h,0a9h,0aah,0a3h,0a4h,0abh,000h,000h,0ach,000h,0b6h	; b3a8  ................
	defb 0adh,0aeh,0b7h,0b8h,000h,0c0h,000h,000h,0c1h,0c2h,0cah,0cbh,0afh,0b0h,0b9h,0bah	; b3b8  ................
	defb 0b1h,0b2h,0bbh,0bch,0c3h,0c4h,0cch,0cdh,0c5h,0c6h,0ceh,0cfh,0b3h,0b4h,0bdh,0beh	; b3c8  ................
	defb 0b5h,000h,0bfh,000h,0c7h,0c8h,0d0h,0d1h,0c9h,000h,000h,000h,09dh,09eh,0a5h,0a6h	; b3d8  ................

; ----------------------------------------------------------------------
; DATOS e15_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb3e8..0xb428  (64 bytes)
DATA_e15_dib1:
	defb 0e9h,0eah,0edh,0eeh,0eah,000h,0efh,0f0h,0ebh,000h,0f1h,000h,000h,0f2h,000h,0f6h	; b3e8  ................
	defb 0f3h,0f4h,0f7h,0f8h,000h,0fah,000h,000h,0fbh,0fch,0feh,0ffh,0afh,0b0h,0b9h,0bah	; b3f8  ................
	defb 0b1h,0b2h,0bbh,0bch,0c3h,0c4h,0cch,0cdh,0c5h,0c6h,0ceh,0cfh,0f3h,0f4h,0f7h,0f8h	; b408  ................
	defb 0f5h,000h,0f9h,000h,0fbh,0fch,0feh,0ffh,0fdh,000h,000h,000h,000h,0e8h,000h,0ech	; b418  ................

; ----------------------------------------------------------------------
; DATOS e15_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb428..0xb485  (93 bytes)
DATA_e15_dib2:
	defb 000h,000h,001h,002h,003h,0ffh,034h,0b4h,057h,0b4h,05dh,0b4h,003h,008h,0ffh,000h	; b428  ......4.W.].....
	defb 0d2h,000h,0d7h,0d3h,0aeh,0d8h,0d9h,000h,0deh,000h,000h,0dfh,0e0h,0e4h,0e5h,0b3h	; b438  ................
	defb 0d5h,0dbh,0dch,0d6h,000h,0ddh,000h,0e1h,0e2h,0e6h,0e7h,0e3h,000h,000h,000h,004h	; b448  ................
	defb 0ffh,0d4h,0b0h,0dah,0bah,004h,003h,008h,0ffh,0d4h,0b0h,0dah,0bah,000h,0d2h,000h	; b458  ................
	defb 0d7h,0d3h,0aeh,0d8h,0d9h,000h,0deh,000h,000h,0dfh,0e0h,0e4h,0e5h,0b3h,0d5h,0dbh	; b468  ................
	defb 0dch,0d6h,000h,0ddh,000h,0e1h,0e2h,0e6h,0e7h,0e3h,000h,000h,000h	; b478  .............

; ----------------------------------------------------------------------
; DATOS e15_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb485..0xb48d  (8 bytes)
DATA_e15_dib3:
	defb 08dh,0b4h,093h,0b4h,099h,0b4h,09fh,0b4h	; b485  ........

; ----------------------------------------------------------------------
; DATOS e15_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb48d..0xb493  (6 bytes)
DATA_e15_dib3_1:
	defb 009h,0ffh,08fh,090h,092h,098h	; b48d

; ----------------------------------------------------------------------
; DATOS e15_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb493..0xb499  (6 bytes)
DATA_e15_dib3_2:
	defb 009h,0ffh,09dh,090h,092h,098h	; b493

; ----------------------------------------------------------------------
; DATOS e15_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb499..0xb49f  (6 bytes)
DATA_e15_dib3_3:
	defb 009h,0ffh,09dh,09eh,092h,098h	; b499

; ----------------------------------------------------------------------
; DATOS e15_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb49f..0xb4a5  (6 bytes)
DATA_e15_dib3_4:
	defb 009h,0ffh,09dh,09eh,092h,0a6h	; b49f

; ----------------------------------------------------------------------
; DATOS e15_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb4a5..0xb600  (347 bytes)
DATA_e15_dib4:
	defb 0ffh,0aeh,0b4h,0c1h,0b4h,0c5h,0b4h,0c9h,0b4h,001h,001h,002h,0feh,005h,015h,003h	; b4a5  ................
	defb 0feh,005h,01ah,004h,0feh,00ah,01ah,000h,0feh,00ah,015h,0ffh,0feh,028h,028h,0ffh	; b4b5  .............((.
	defb 0feh,028h,037h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c5  .(7.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b505  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b515  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b525  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b535  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b545  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b555  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b565  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b575  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b585  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b595  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f5  ...........
