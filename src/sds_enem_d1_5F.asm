; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d1_5F (se ejecuta en 0xAE00)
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
	defb 006h,01dh,0aeh,000h,000h,0b9h,0afh,007h,082h,0aeh,000h,000h,07bh,0b0h,008h,0e7h	; ae00  ............{...
	defb 0aeh,000h,000h,0c3h,0b1h,009h,044h,0afh,000h,000h,09eh,0b2h,000h	; ae10  ......D......

; ----------------------------------------------------------------------
; DATOS e06_lista: la lista del enemigo 0x06: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae1d..0xae29  (12 bytes)
DATA_e06_lista:
	defb 029h,0aeh,072h,0aeh,077h,0aeh,078h,0aeh,07bh,0aeh,080h,0aeh	; ae1d  ).r.w.x.{...

; ----------------------------------------------------------------------
; DATOS e06_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae29..0xae72  (73 bytes)
DATA_e06_partes:
	defb 009h,000h,000h,00dh,006h,000h,02ah,000h,000h,000h,007h,000h,000h,000h,01ch,000h	; ae29  ......*.........
	defb 000h,003h,000h,000h,000h,000h,01eh,000h,000h,000h,000h,000h,000h,00ah,02ah,000h	; ae39  ..............*.
	defb 000h,000h,000h,000h,000h,00ah,02ah,000h,000h,009h,000h,000h,000h,000h,02ah,000h	; ae49  ......*.......*.
	defb 000h,000h,000h,000h,000h,004h,02ah,000h,000h,000h,000h,000h,000h,004h,02ah,000h	; ae59  ......*.......*.
	defb 000h,000h,007h,000h,000h,000h,01ch,000h,000h	; ae69  .........

; ----------------------------------------------------------------------
; DATOS e06_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae72..0xae77  (5 bytes)
DATA_e06_lista1:
	defb 004h,005h,004h,004h,008h	; ae72

; ----------------------------------------------------------------------
; DATOS e06_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae77..0xae78  (1 bytes)
DATA_e06_lista2:
	defb 007h	; ae77

; ----------------------------------------------------------------------
; DATOS e06_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae78..0xae7b  (3 bytes)
DATA_e06_lista3:
	defb 0ffh,0ffh,0ffh	; ae78

; ----------------------------------------------------------------------
; DATOS e06_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae7b..0xae80  (5 bytes)
DATA_e06_lista4:
	defb 001h,000h,000h,081h,0aeh	; ae7b

; ======================================================================
; CODIGO 0xae80..0xae82  (2 bytes)
; ======================================================================


e06_herido:		; La palabra 5 del enemigo 0x06: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae80   ; nada: la rutina esta vacia
e06_parte_0:		; Al enemigo 0x06 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae81   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e07_lista: la lista del enemigo 0x07: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae82..0xae8e  (12 bytes)
DATA_e07_lista:
	defb 08eh,0aeh,0d7h,0aeh,0dch,0aeh,0ddh,0aeh,0e0h,0aeh,0e5h,0aeh	; ae82  ............

; ----------------------------------------------------------------------
; DATOS e07_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae8e..0xaed7  (73 bytes)
DATA_e07_partes:
	defb 009h,011h,000h,000h,005h,000h,030h,000h,000h,000h,000h,000h,000h,000h,030h,000h	; ae8e  ......0.......0.
	defb 008h,000h,005h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,011h,030h,000h	; ae9e  ...... .......0.
	defb 000h,000h,000h,000h,000h,011h,030h,000h,000h,000h,005h,000h,000h,000h,020h,000h	; aeae  ......0....... .
	defb 000h,000h,003h,000h,000h,000h,020h,000h,000h,000h,000h,012h,000h,000h,030h,000h	; aebe  ...... .......0.
	defb 000h,000h,003h,000h,000h,000h,020h,000h,000h	; aece  ...... ..

; ----------------------------------------------------------------------
; DATOS e07_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaed7..0xaedc  (5 bytes)
DATA_e07_lista1:
	defb 004h,006h,004h,005h,00ah	; aed7

; ----------------------------------------------------------------------
; DATOS e07_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaedc..0xaedd  (1 bytes)
DATA_e07_lista2:
	defb 008h	; aedc

; ----------------------------------------------------------------------
; DATOS e07_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaedd..0xaee0  (3 bytes)
DATA_e07_lista3:
	defb 0ffh,0ffh,0ffh	; aedd

; ----------------------------------------------------------------------
; DATOS e07_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaee0..0xaee5  (5 bytes)
DATA_e07_lista4:
	defb 001h,000h,000h,0e6h,0aeh	; aee0

; ======================================================================
; CODIGO 0xaee5..0xaee7  (2 bytes)
; ======================================================================


e07_herido:		; La palabra 5 del enemigo 0x07: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aee5   ; nada: la rutina esta vacia
e07_parte_0:		; Al enemigo 0x07 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aee6   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e08_lista: la lista del enemigo 0x08: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaee7..0xaef3  (12 bytes)
DATA_e08_lista:
	defb 0f3h,0aeh,034h,0afh,039h,0afh,03ah,0afh,03dh,0afh,042h,0afh	; aee7  ..4.9.:.=.B.

; ----------------------------------------------------------------------
; DATOS e08_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaef3..0xaf34  (65 bytes)
DATA_e08_partes:
	defb 008h,000h,000h,013h,006h,000h,034h,000h,000h,000h,000h,000h,000h,018h,034h,000h	; aef3  ......4.......4.
	defb 000h,000h,000h,000h,000h,000h,034h,000h,009h,000h,005h,000h,000h,000h,023h,000h	; af03  ......4.......#.
	defb 000h,015h,000h,000h,000h,000h,034h,000h,000h,000h,005h,000h,000h,00ch,023h,000h	; af13  ......4.......#.
	defb 000h,000h,005h,000h,000h,000h,023h,000h,000h,000h,005h,000h,000h,000h,023h,000h	; af23  ......#.......#.
	defb 000h	; af33

; ----------------------------------------------------------------------
; DATOS e08_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf34..0xaf39  (5 bytes)
DATA_e08_lista1:
	defb 005h,006h,005h,005h,00bh	; af34

; ----------------------------------------------------------------------
; DATOS e08_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf39..0xaf3a  (1 bytes)
DATA_e08_lista2:
	defb 009h	; af39

; ----------------------------------------------------------------------
; DATOS e08_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf3a..0xaf3d  (3 bytes)
DATA_e08_lista3:
	defb 0ffh,080h,0ffh	; af3a

; ----------------------------------------------------------------------
; DATOS e08_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf3d..0xaf42  (5 bytes)
DATA_e08_lista4:
	defb 001h,000h,000h,043h,0afh	; af3d

; ======================================================================
; CODIGO 0xaf42..0xaf44  (2 bytes)
; ======================================================================


e08_herido:		; La palabra 5 del enemigo 0x08: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af42   ; nada: la rutina esta vacia
e08_parte_0:		; Al enemigo 0x08 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af43   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e09_lista: la lista del enemigo 0x09: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf44..0xaf50  (12 bytes)
DATA_e09_lista:
	defb 050h,0afh,0a9h,0afh,0aeh,0afh,0afh,0afh,0b2h,0afh,0b7h,0afh	; af44  P...........

; ----------------------------------------------------------------------
; DATOS e09_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf50..0xafa9  (89 bytes)
DATA_e09_partes:
	defb 00bh,000h,000h,028h,00bh,000h,055h,000h,000h,008h,000h,000h,000h,000h,055h,000h	; af50  ...(..U.......U.
	defb 000h,000h,000h,01eh,000h,000h,055h,000h,000h,000h,000h,000h,000h,00fh,055h,000h	; af60  ......U.......U.
	defb 000h,000h,008h,000h,000h,000h,039h,000h,000h,000h,008h,000h,000h,000h,039h,000h	; af70  ......9.......9.
	defb 000h,000h,000h,000h,000h,00fh,055h,000h,000h,000h,000h,000h,000h,00fh,055h,000h	; af80  ......U.......U.
	defb 000h,000h,000h,000h,000h,00fh,055h,000h,000h,000h,008h,000h,000h,000h,039h,000h	; af90  ......U.......9.
	defb 000h,008h,000h,000h,000h,000h,055h,000h,000h	; afa0  ......U..

; ----------------------------------------------------------------------
; DATOS e09_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafa9..0xafae  (5 bytes)
DATA_e09_lista1:
	defb 007h,008h,007h,009h,05bh	; afa9

; ----------------------------------------------------------------------
; DATOS e09_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafae..0xafaf  (1 bytes)
DATA_e09_lista2:
	defb 00dh	; afae

; ----------------------------------------------------------------------
; DATOS e09_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafaf..0xafb2  (3 bytes)
DATA_e09_lista3:
	defb 0ffh,0ffh,0ffh	; afaf

; ----------------------------------------------------------------------
; DATOS e09_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafb2..0xafb7  (5 bytes)
DATA_e09_lista4:
	defb 001h,000h,000h,0b8h,0afh	; afb2

; ======================================================================
; CODIGO 0xafb7..0xafb9  (2 bytes)
; ======================================================================


e09_herido:		; La palabra 5 del enemigo 0x09: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afb7   ; nada: la rutina esta vacia
e09_parte_0:		; Al enemigo 0x09 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afb8   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e06_dibujo: el dibujo del enemigo 0x06: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafb9..0xaff5  (60 bytes)
DATA_e06_dibujo:
	defb 0f5h,0afh,029h,0b0h,05dh,0b0h,06dh,0b0h,06dh,0b0h,06eh,0b0h,004h,004h,002h,000h	; afb9  ..).].m.m.n.....
	defb 000h,000h,000h,009h,001h,003h,000h,000h,000h,000h,000h,000h,000h,001h,002h,002h	; afc9  ................
	defb 003h,004h,005h,006h,007h,004h,005h,008h,000h,009h,009h,000h,000h,001h,002h,002h	; afd9  ................
	defb 003h,004h,025h,006h,007h,024h,005h,008h,000h,009h,009h,000h	; afe9  ..%..$......

; ----------------------------------------------------------------------
; DATOS e06_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xaff5..0xb029  (52 bytes)
DATA_e06_dib0:
	defb 050h,051h,055h,056h,052h,053h,057h,058h,054h,000h,059h,05ah,05bh,05ch,000h,063h	; aff5  PQUVRSWXT.YZ[\.c
	defb 05dh,05eh,064h,065h,06ch,06dh,074h,075h,05fh,060h,066h,067h,06eh,06fh,076h,077h	; b005  ]^delmtu_`fgnovw
	defb 061h,062h,068h,069h,06ah,06bh,072h,073h,070h,071h,078h,079h,07ah,07bh,07eh,07fh	; b015  abhijkrspqxyz{~.
	defb 07ch,07dh,080h,081h	; b025

; ----------------------------------------------------------------------
; DATOS e06_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb029..0xb05d  (52 bytes)
DATA_e06_dib1:
	defb 000h,000h,08ch,08dh,000h,000h,08eh,08fh,08bh,000h,090h,000h,000h,091h,000h,095h	; b029  ................
	defb 092h,093h,096h,097h,06ch,06dh,074h,075h,05fh,060h,066h,067h,09ah,09bh,09dh,09eh	; b039  ....lmtu_`fg....
	defb 094h,000h,098h,000h,000h,099h,000h,000h,09ch,000h,000h,000h,09fh,0a0h,0a3h,0a4h	; b049  ................
	defb 0a1h,0a2h,0a5h,0a6h	; b059

; ----------------------------------------------------------------------
; DATOS e06_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb05d..0xb06d  (16 bytes)
DATA_e06_dib2:
	defb 001h,000h,001h,0ffh,063h,0b0h,009h,0ffh,083h,084h,087h,088h,085h,086h,089h,08ah	; b05d  ....c...........

; ----------------------------------------------------------------------
; DATOS e06_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb06d..0xb07b  (14 bytes)
DATA_e06_dib3:
	defb 0ffh,076h,0b0h,07ah,0b0h,07ah,0b0h,07ah,0b0h,0feh,004h,017h,0ffh,0ffh	; b06d  .v.z.z.z......

; ----------------------------------------------------------------------
; DATOS e07_dibujo: el dibujo del enemigo 0x07: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb07b..0xb0bb  (64 bytes)
DATA_e07_dibujo:
	defb 0bbh,0b0h,0f3h,0b0h,02bh,0b1h,0b5h,0b1h,0b5h,0b1h,0b6h,0b1h,003h,006h,002h,000h	; b07b  ....+...........
	defb 000h,000h,000h,009h,008h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h	; b08b  ................
	defb 000h,000h,003h,003h,004h,005h,006h,006h,000h,007h,008h,005h,009h,000h,000h,000h	; b09b  ................
	defb 001h,002h,000h,000h,003h,003h,024h,025h,006h,006h,003h,007h,008h,005h,009h,006h	; b0ab  ......$%........

; ----------------------------------------------------------------------
; DATOS e07_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb0bb..0xb0f3  (56 bytes)
DATA_e07_dib0:
	defb 0a7h,0a8h,0aah,0abh,000h,0a9h,000h,0ach,000h,0adh,000h,0b7h,0aeh,0afh,0b8h,0b9h	; b0bb  ................
	defb 000h,0c1h,000h,000h,0b0h,0b1h,0bah,0bbh,0b2h,0b3h,0bch,0bdh,0c6h,0c7h,0cfh,0d0h	; b0cb  ................
	defb 0b4h,0b5h,0beh,0bfh,0b6h,000h,0c0h,000h,0cah,000h,000h,000h,0c2h,0c3h,0cbh,0cch	; b0db  ................
	defb 0c4h,0c5h,0cdh,0ceh,0c8h,0c9h,0d1h,0d2h	; b0eb  ........

; ----------------------------------------------------------------------
; DATOS e07_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb0f3..0xb12b  (56 bytes)
DATA_e07_dib1:
	defb 000h,000h,0e8h,0e9h,000h,000h,000h,000h,000h,0eah,000h,0eeh,0ebh,0ech,0efh,0f0h	; b0f3  ................
	defb 000h,0f2h,000h,000h,0b0h,0b1h,0bah,0bbh,0b2h,0b3h,0bch,0bdh,0f7h,0f8h,0feh,0ffh	; b103  ................
	defb 0ebh,0ech,0efh,0f0h,0edh,000h,0f1h,000h,0f9h,000h,000h,000h,0f3h,0f4h,0fah,0fbh	; b113  ................
	defb 0f5h,0f6h,0fch,0fdh,0f3h,0f4h,0fah,0fbh	; b123  ........

; ----------------------------------------------------------------------
; DATOS e07_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb12b..0xb1b5  (138 bytes)
DATA_e07_dib2:
	defb 000h,000h,001h,002h,003h,0ffh,037h,0b1h,061h,0b1h,08bh,0b1h,001h,003h,006h,007h	; b12b  ......7.a.......
	defb 009h,0ffh,0a7h,0a8h,0aah,0abh,000h,0d4h,000h,0d8h,0d5h,0afh,0d9h,0dah,000h,0deh	; b13b  ................
	defb 000h,000h,0b4h,0d6h,0dbh,0dch,0d7h,000h,0ddh,000h,0e3h,000h,000h,000h,0dfh,0e0h	; b14b  ................
	defb 0e4h,0e5h,0e1h,0e2h,0e6h,0e7h,001h,003h,006h,007h,009h,0ffh,0a7h,0a8h,0aah,0d3h	; b15b  ................
	defb 000h,0adh,000h,0b7h,0aeh,0afh,0b8h,0b9h,000h,0c1h,000h,000h,0b4h,0b5h,0beh,0bfh	; b16b  ................
	defb 0b6h,000h,0c0h,000h,0cah,000h,000h,000h,0c2h,0c3h,0cbh,0cch,0c8h,0c9h,0d1h,0d2h	; b17b  ................
	defb 001h,003h,006h,007h,009h,0ffh,0a7h,0a8h,0aah,0d3h,000h,0d4h,000h,0d8h,0d5h,0afh	; b18b  ................
	defb 0d9h,0dah,000h,0deh,000h,000h,0b4h,0d6h,0dbh,0dch,0d7h,000h,0ddh,000h,0e3h,000h	; b19b  ................
	defb 000h,000h,0dfh,0e0h,0e4h,0e5h,0e1h,0e2h,0e6h,0e7h	; b1ab  ..........

; ----------------------------------------------------------------------
; DATOS e07_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb1b5..0xb1c3  (14 bytes)
DATA_e07_dib3:
	defb 0ffh,0beh,0b1h,0c2h,0b1h,0c2h,0b1h,0c2h,0b1h,0feh,02ah,02ch,0ffh,0ffh	; b1b5  ..........*,..

; ----------------------------------------------------------------------
; DATOS e08_dibujo: el dibujo del enemigo 0x08: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb1c3..0xb1f7  (52 bytes)
DATA_e08_dibujo:
	defb 0f7h,0b1h,027h,0b2h,057h,0b2h,090h,0b2h,090h,0b2h,091h,0b2h,003h,004h,002h,000h	; b1c3  ..'.W...........
	defb 001h,001h,000h,008h,001h,001h,000h,000h,000h,000h,000h,000h,001h,002h,002h,003h	; b1d3  ................
	defb 004h,005h,006h,007h,004h,008h,008h,007h,001h,002h,002h,003h,004h,005h,006h,007h	; b1e3  ................
	defb 004h,028h,028h,007h	; b1f3

; ----------------------------------------------------------------------
; DATOS e08_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1f7..0xb227  (48 bytes)
DATA_e08_dib0:
	defb 000h,014h,000h,01bh,015h,016h,01ch,01dh,017h,018h,01eh,01fh,019h,01ah,020h,000h	; b1f7  .............. .
	defb 021h,022h,029h,02ah,031h,032h,000h,039h,023h,024h,02bh,02ch,025h,026h,02dh,02eh	; b207  !")*12.9#$+,%&-.
	defb 027h,028h,02fh,030h,037h,038h,03eh,000h,033h,034h,03ah,03bh,035h,036h,03ch,03dh	; b217  '(/078>.34:.56<=

; ----------------------------------------------------------------------
; DATOS e08_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb227..0xb257  (48 bytes)
DATA_e08_dib1:
	defb 000h,000h,000h,045h,042h,043h,046h,047h,044h,000h,048h,049h,000h,000h,04ah,000h	; b227  ...EBCFGD.HI..J.
	defb 04bh,04ch,053h,054h,000h,05bh,000h,061h,04dh,04eh,055h,056h,04fh,050h,057h,058h	; b237  KLST.[.aMNUVOPWX
	defb 051h,052h,059h,05ah,060h,000h,066h,000h,05ch,05dh,062h,063h,05eh,05fh,064h,065h	; b247  QRYZ`.f.\]bc^_de

; ----------------------------------------------------------------------
; DATOS e08_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb257..0xb290  (57 bytes)
DATA_e08_dib2:
	defb 002h,000h,001h,002h,003h,0ffh,063h,0b2h,072h,0b2h,081h,0b2h,002h,006h,0ffh,015h	; b257  ......c.r.......
	defb 016h,01ch,01dh,017h,018h,01eh,03fh,025h,026h,02dh,02eh,002h,006h,0ffh,015h,016h	; b267  ......?%&-......
	defb 01ch,01dh,017h,018h,01eh,01fh,041h,026h,02dh,02eh,002h,006h,0ffh,015h,016h,01ch	; b277  ......A&-.......
	defb 01dh,017h,018h,01eh,03fh,041h,026h,02dh,02eh	; b287  ....?A&-.

; ----------------------------------------------------------------------
; DATOS e08_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb290..0xb29e  (14 bytes)
DATA_e08_dib3:
	defb 0ffh,099h,0b2h,09dh,0b2h,09dh,0b2h,09dh,0b2h,0feh,007h,00bh,0ffh,0ffh	; b290  ..............

; ----------------------------------------------------------------------
; DATOS e09_dibujo: el dibujo del enemigo 0x09: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb29e..0xb2ec  (78 bytes)
DATA_e09_dibujo:
	defb 0ech,0b2h,040h,0b3h,094h,0b3h,0ach,0b3h,004h,0b4h,005h,0b4h,005h,005h,005h,000h	; b29e  ..@.............
	defb 001h,000h,000h,00bh,001h,008h,003h,001h,000h,000h,000h,000h,001h,001h,002h,003h	; b2ae  ................
	defb 000h,001h,001h,004h,005h,005h,006h,007h,008h,009h,00ah,006h,007h,00bh,009h,00ah	; b2be  ................
	defb 006h,000h,000h,000h,00ah,001h,001h,002h,003h,000h,021h,021h,024h,045h,005h,006h	; b2ce  ..........!!$E..
	defb 027h,048h,029h,00ah,006h,007h,02bh,009h,00ah,006h,000h,000h,000h,00ah	; b2de  'H)...+.......

; ----------------------------------------------------------------------
; DATOS e09_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2ec..0xb340  (84 bytes)
DATA_e09_dib0:
	defb 000h,000h,06bh,06ch,000h,000h,06dh,06eh,073h,074h,07dh,07eh,075h,076h,07fh,080h	; b2ec  ..kl..mnst}~uv..
	defb 067h,068h,06fh,070h,069h,06ah,071h,072h,077h,078h,081h,082h,079h,07ah,083h,084h	; b2fc  ghopijqrwx..yz..
	defb 07bh,07ch,085h,086h,087h,088h,091h,092h,09bh,09ch,0a5h,0a6h,0adh,0aeh,0b1h,0b2h	; b30c  {|..............
	defb 089h,08ah,093h,094h,09dh,09eh,000h,0a7h,08bh,08ch,095h,096h,08dh,08eh,097h,098h	; b31c  ................
	defb 0a1h,0a2h,0aah,000h,08fh,090h,099h,09ah,0a3h,0a4h,0abh,0ach,0afh,0b0h,0b3h,0b4h	; b32c  ................
	defb 09fh,0a0h,0a8h,0a9h	; b33c

; ----------------------------------------------------------------------
; DATOS e09_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb340..0xb394  (84 bytes)
DATA_e09_dib1:
	defb 000h,000h,0d9h,0dah,000h,000h,0dbh,0dch,073h,074h,07dh,07eh,075h,076h,07fh,080h	; b340  ........st}~uv..
	defb 000h,000h,0ddh,0ech,000h,000h,0dfh,000h,077h,078h,081h,082h,079h,07ah,083h,084h	; b350  ........wx..yz..
	defb 0e0h,000h,0e1h,000h,0e2h,0e3h,0e6h,0e7h,0eah,0ebh,0f2h,0f3h,0fah,0fbh,0feh,0ffh	; b360  ................
	defb 089h,08ah,093h,094h,0ech,0edh,0f4h,0f5h,08bh,08ch,095h,096h,08dh,08eh,097h,098h	; b370  ................
	defb 0eeh,0efh,0f6h,0f7h,0e4h,0e5h,0e8h,0e9h,0f0h,0f1h,0f8h,0f9h,0fch,0fdh,0feh,0ffh	; b380  ................
	defb 09fh,0a0h,0a8h,0a9h	; b390

; ----------------------------------------------------------------------
; DATOS e09_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb394..0xb3ac  (24 bytes)
DATA_e09_dib2:
	defb 002h,000h,001h,002h,003h,0ffh,0a0h,0b3h,0a6h,0b3h,0a0h,0b3h,002h,0ffh,0b8h,000h	; b394  ................
	defb 06fh,070h,002h,0ffh,0c9h,0cah,06fh,070h	; b3a4  op....op

; ----------------------------------------------------------------------
; DATOS e09_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb3ac..0xb3b6  (10 bytes)
DATA_e09_dib3:
	defb 0b6h,0b3h,0c8h,0b3h,0dah,0b3h,0ech,0b3h,0f2h,0b3h	; b3ac  ..........

; ----------------------------------------------------------------------
; DATOS e09_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb3b6..0xb3c8  (18 bytes)
DATA_e09_dib3_1:
	defb 001h,0ffh,0b5h,0b6h,0b9h,0bah,0b7h,000h,0bbh,0bch,0bfh,0c0h,0c3h,0c4h,0c1h,0c2h	; b3b6  ................
	defb 0c5h,080h	; b3c6

; ----------------------------------------------------------------------
; DATOS e09_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb3c8..0xb3da  (18 bytes)
DATA_e09_dib3_2:
	defb 001h,0ffh,0c6h,0c7h,0cbh,0cch,0c8h,000h,0cdh,0ceh,0cfh,0d0h,0d3h,0d4h,0d1h,0d2h	; b3c8  ................
	defb 0d5h,080h	; b3d8

; ----------------------------------------------------------------------
; DATOS e09_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb3da..0xb3ec  (18 bytes)
DATA_e09_dib3_3:
	defb 001h,0ffh,0c6h,0d6h,0cbh,0d7h,0c8h,000h,0cdh,0ceh,0cfh,0d8h,0d3h,0d4h,0d1h,0d2h	; b3da  ................
	defb 0d5h,080h	; b3ea

; ----------------------------------------------------------------------
; DATOS e09_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb3ec..0xb3f2  (6 bytes)
DATA_e09_dib3_4:
	defb 003h,0ffh,000h,000h,0bdh,0beh	; b3ec

; ----------------------------------------------------------------------
; DATOS e09_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb3f2..0xb404  (18 bytes)
DATA_e09_dib3_5:
	defb 001h,0ffh,0c6h,0d6h,0cbh,0d7h,0c8h,000h,0cdh,0ceh,0cfh,0d0h,0d3h,0d4h,0d1h,0d2h	; b3f2  ................
	defb 0d5h,080h	; b402

; ----------------------------------------------------------------------
; DATOS e09_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb404..0xb600  (508 bytes)
DATA_e09_dib4:
	defb 0ffh,00dh,0b4h,022h,0b4h,029h,0b4h,029h,0b4h,001h,001h,002h,002h,005h,0feh,008h	; b404  ...".).)........
	defb 00bh,005h,003h,0feh,013h,00bh,003h,003h,003h,003h,001h,001h,000h,0ffh,004h,004h	; b414  ................
	defb 0feh,00bh,035h,000h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b424  ..5.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b434  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b444  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b454  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b464  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b474  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b484  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b494  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b504  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b514  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b524  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b534  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b544  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b554  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b564  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b574  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b584  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b594  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f4  ............
