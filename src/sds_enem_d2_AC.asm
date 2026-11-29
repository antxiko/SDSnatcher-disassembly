; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_AC (se ejecuta en 0xAE00)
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
	defb 019h,016h,0aeh,000h,000h,055h,0afh,01ah,08bh,0aeh,000h,000h,0c0h,0b0h,01bh,0f0h	; ae00  .....U..........
	defb 0aeh,000h,000h,017h,0b2h,000h	; ae10

; ----------------------------------------------------------------------
; DATOS e19_lista: la lista del enemigo 0x19: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae16..0xae22  (12 bytes)
DATA_e19_lista:
	defb 022h,0aeh,07bh,0aeh,080h,0aeh,081h,0aeh,084h,0aeh,089h,0aeh	; ae16  ".{.........

; ----------------------------------------------------------------------
; DATOS e19_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae22..0xae7b  (89 bytes)
DATA_e19_partes:
	defb 00bh,000h,000h,043h,013h,000h,0abh,000h,000h,01eh,000h,000h,000h,000h,0deh,000h	; ae22  ...C............
	defb 000h,000h,000h,043h,000h,000h,0abh,000h,000h,000h,011h,000h,000h,000h,072h,000h	; ae32  ...C..........r.
	defb 000h,000h,000h,000h,000h,030h,0abh,000h,000h,000h,011h,000h,000h,000h,072h,000h	; ae42  .....0........r.
	defb 000h,003h,000h,000h,000h,000h,011h,000h,000h,000h,011h,000h,000h,000h,072h,000h	; ae52  ..............r.
	defb 000h,000h,011h,000h,000h,000h,072h,000h,000h,003h,000h,000h,000h,000h,011h,000h	; ae62  ......r.........
	defb 000h,000h,000h,000h,000h,048h,0abh,000h,000h	; ae72  .....H...

; ----------------------------------------------------------------------
; DATOS e19_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae7b..0xae80  (5 bytes)
DATA_e19_lista1:
	defb 011h,015h,00fh,014h,027h	; ae7b

; ----------------------------------------------------------------------
; DATOS e19_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae80..0xae81  (1 bytes)
DATA_e19_lista2:
	defb 01eh	; ae80

; ----------------------------------------------------------------------
; DATOS e19_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae81..0xae84  (3 bytes)
DATA_e19_lista3:
	defb 0ffh,0ffh,0ffh	; ae81

; ----------------------------------------------------------------------
; DATOS e19_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae84..0xae89  (5 bytes)
DATA_e19_lista4:
	defb 001h,000h,000h,08ah,0aeh	; ae84

; ======================================================================
; CODIGO 0xae89..0xae8b  (2 bytes)
; ======================================================================


e19_herido:		; La palabra 5 del enemigo 0x19: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae89   ; nada: la rutina esta vacia
e19_parte_0:		; Al enemigo 0x19 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae8a   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e1A_lista: la lista del enemigo 0x1A: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae8b..0xae97  (12 bytes)
DATA_e1A_lista:
	defb 097h,0aeh,0e0h,0aeh,0e5h,0aeh,0e6h,0aeh,0e9h,0aeh,0eeh,0aeh	; ae8b  ............

; ----------------------------------------------------------------------
; DATOS e1A_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae97..0xaee0  (73 bytes)
DATA_e1A_partes:
	defb 009h,000h,000h,03ah,022h,000h,0d3h,000h,000h,000h,000h,000h,000h,04ah,0d3h,000h	; ae97  ...:"........J..
	defb 000h,000h,000h,000h,000h,000h,0d3h,000h,01fh,000h,000h,022h,000h,000h,0d3h,000h	; aea7  ..........."....
	defb 000h,014h,000h,000h,000h,04ah,0d3h,000h,000h,000h,000h,022h,000h,000h,0d3h,000h	; aeb7  .....J....."....
	defb 000h,002h,000h,000h,000h,000h,015h,000h,000h,000h,048h,000h,000h,000h,08ch,000h	; aec7  ..........H.....
	defb 000h,002h,000h,000h,000h,000h,015h,000h,000h	; aed7  .........

; ----------------------------------------------------------------------
; DATOS e1A_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaee0..0xaee5  (5 bytes)
DATA_e1A_lista1:
	defb 013h,016h,012h,013h,025h	; aee0

; ----------------------------------------------------------------------
; DATOS e1A_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaee5..0xaee6  (1 bytes)
DATA_e1A_lista2:
	defb 01fh	; aee5

; ----------------------------------------------------------------------
; DATOS e1A_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaee6..0xaee9  (3 bytes)
DATA_e1A_lista3:
	defb 0ffh,0ffh,0ffh	; aee6

; ----------------------------------------------------------------------
; DATOS e1A_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaee9..0xaeee  (5 bytes)
DATA_e1A_lista4:
	defb 001h,000h,000h,0efh,0aeh	; aee9

; ======================================================================
; CODIGO 0xaeee..0xaef0  (2 bytes)
; ======================================================================


e1A_herido:		; La palabra 5 del enemigo 0x1A: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aeee   ; nada: la rutina esta vacia
e1A_parte_0:		; Al enemigo 0x1A le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aeef   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e1B_lista: la lista del enemigo 0x1B: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaef0..0xaefc  (12 bytes)
DATA_e1B_lista:
	defb 0fch,0aeh,045h,0afh,04ah,0afh,04bh,0afh,04eh,0afh,053h,0afh	; aef0  ..E.J.K.N.S.

; ----------------------------------------------------------------------
; DATOS e1B_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaefc..0xaf45  (73 bytes)
DATA_e1B_partes:
	defb 009h,052h,000h,000h,023h,034h,0b9h,000h,000h,000h,000h,000h,000h,00dh,0b9h,000h	; aefc  .R..#4..........
	defb 000h,000h,000h,05ah,000h,020h,0b9h,000h,000h,000h,000h,036h,000h,020h,0b9h,000h	; af0c  ...Z. .....6. ..
	defb 000h,000h,00ch,000h,000h,000h,07bh,000h,000h,000h,012h,000h,000h,000h,07bh,000h	; af1c  ......{.......{.
	defb 000h,000h,012h,000h,000h,000h,07bh,000h,000h,000h,00ch,000h,000h,000h,07bh,000h	; af2c  ......{.......{.
	defb 000h,000h,000h,000h,000h,000h,0b9h,000h,020h	; af3c  ........

; ----------------------------------------------------------------------
; DATOS e1B_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf45..0xaf4a  (5 bytes)
DATA_e1B_lista1:
	defb 013h,013h,013h,019h,030h	; af45

; ----------------------------------------------------------------------
; DATOS e1B_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf4a..0xaf4b  (1 bytes)
DATA_e1B_lista2:
	defb 020h	; af4a

; ----------------------------------------------------------------------
; DATOS e1B_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf4b..0xaf4e  (3 bytes)
DATA_e1B_lista3:
	defb 0ffh,0ffh,0ffh	; af4b

; ----------------------------------------------------------------------
; DATOS e1B_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf4e..0xaf53  (5 bytes)
DATA_e1B_lista4:
	defb 001h,000h,000h,054h,0afh	; af4e

; ======================================================================
; CODIGO 0xaf53..0xaf55  (2 bytes)
; ======================================================================


e1B_herido:		; La palabra 5 del enemigo 0x1B: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af53   ; nada: la rutina esta vacia
e1B_parte_0:		; Al enemigo 0x1B le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af54   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e19_dibujo: el dibujo del enemigo 0x19: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf55..0xafa1  (76 bytes)
DATA_e19_dibujo:
	defb 0a1h,0afh,0e9h,0afh,031h,0b0h,09ah,0b0h,0aah,0b0h,0abh,0b0h,004h,006h,002h,000h	; af55  ....1...........
	defb 000h,002h,000h,00bh,001h,008h,003h,008h,000h,000h,000h,000h,000h,000h,00bh,00bh	; af65  ................
	defb 000h,000h,000h,001h,002h,002h,003h,000h,000h,004h,005h,005h,006h,000h,000h,007h	; af75  ................
	defb 008h,009h,00ah,000h,000h,000h,00bh,00bh,000h,000h,000h,041h,022h,022h,023h,000h	; af85  ...........A""#.
	defb 004h,004h,025h,045h,006h,006h,004h,007h,008h,009h,00ah,006h	; af95  ..%E........

; ----------------------------------------------------------------------
; DATOS e19_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xafa1..0xafe9  (72 bytes)
DATA_e19_dib0:
	defb 06ah,06bh,072h,073h,06ch,06dh,074h,075h,06eh,06fh,076h,077h,070h,071h,078h,079h	; afa1  jkrslmtunovwpqxy
	defb 000h,000h,000h,000h,07ah,07bh,082h,083h,000h,000h,000h,000h,07ch,07dh,084h,085h	; afb1  ....z{......|}..
	defb 07eh,07fh,086h,087h,080h,081h,088h,089h,000h,000h,000h,000h,000h,000h,000h,000h	; afc1  ~...............
	defb 08ah,08bh,092h,093h,08ch,08dh,094h,095h,08eh,08fh,096h,097h,090h,091h,098h,099h	; afd1  ................
	defb 000h,064h,066h,067h,065h,000h,068h,069h	; afe1  .dfge.hi

; ----------------------------------------------------------------------
; DATOS e19_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xafe9..0xb031  (72 bytes)
DATA_e19_dib1:
	defb 06ah,06bh,072h,073h,06ch,06dh,074h,075h,06eh,06fh,076h,077h,070h,071h,078h,079h	; afe9  jkrslmtunovwpqxy
	defb 000h,000h,000h,000h,000h,0afh,000h,0b1h,000h,000h,000h,000h,07ch,07dh,084h,085h	; aff9  ............|}..
	defb 07eh,07fh,086h,087h,0b0h,000h,0b2h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b009  ~...............
	defb 000h,0b3h,000h,000h,0b4h,000h,000h,000h,0b5h,0b6h,000h,000h,0b7h,000h,000h,000h	; b019  ................
	defb 000h,0aah,0abh,0ach,000h,000h,0adh,0aeh	; b029  ........

; ----------------------------------------------------------------------
; DATOS e19_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb031..0xb09a  (105 bytes)
DATA_e19_dib2:
	defb 000h,000h,000h,000h,001h,002h,0ffh,03ch,0b0h,06bh,0b0h,004h,006h,007h,008h,009h	; b031  .......<.k......
	defb 00ah,0ffh,000h,000h,000h,09ah,07ah,07bh,09bh,083h,000h,000h,000h,000h,080h,081h	; b041  ......z{........
	defb 088h,09ch,000h,000h,09dh,000h,000h,000h,000h,000h,08ah,08bh,092h,093h,08ch,08dh	; b051  ................
	defb 09eh,09fh,08eh,08fh,0a0h,0a1h,090h,091h,098h,099h,004h,006h,007h,008h,009h,00ah	; b061  ................
	defb 0ffh,000h,000h,000h,0a2h,07ah,07bh,0a3h,083h,000h,0a6h,000h,000h,080h,081h,088h	; b071  .....z{.........
	defb 0a4h,000h,000h,0a5h,000h,0a7h,000h,000h,000h,08ah,08bh,092h,093h,08ch,08dh,0a8h	; b081  ................
	defb 09fh,08eh,08fh,0a0h,0a9h,090h,091h,098h,099h	; b091  .........

; ----------------------------------------------------------------------
; DATOS e19_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb09a..0xb09e  (4 bytes)
DATA_e19_dib3:
	defb 09eh,0b0h,0a4h,0b0h	; b09a

; ----------------------------------------------------------------------
; DATOS e19_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb09e..0xb0a4  (6 bytes)
DATA_e19_dib3_1:
	defb 001h,0ffh,05ch,05dh,05eh,05fh	; b09e

; ----------------------------------------------------------------------
; DATOS e19_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb0a4..0xb0aa  (6 bytes)
DATA_e19_dib3_2:
	defb 003h,0ffh,060h,061h,062h,063h	; b0a4

; ----------------------------------------------------------------------
; DATOS e19_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb0aa..0xb0c0  (22 bytes)
DATA_e19_dib4:
	defb 0ffh,0b3h,0b0h,0b9h,0b0h,0bfh,0b0h,0bfh,0b0h,000h,001h,0feh,019h,016h,0ffh,000h	; b0aa  ................
	defb 002h,0feh,019h,049h,0ffh,0ffh	; b0ba

; ----------------------------------------------------------------------
; DATOS e1A_dibujo: el dibujo del enemigo 0x1A: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb0c0..0xb0f4  (52 bytes)
DATA_e1A_dibujo:
	defb 0f4h,0b0h,024h,0b1h,054h,0b1h,0cfh,0b1h,0efh,0b1h,0f0h,0b1h,003h,004h,002h,000h	; b0c0  ..$.T...........
	defb 000h,001h,010h,009h,001h,003h,004h,004h,006h,004h,000h,000h,001h,002h,002h,003h	; b0d0  ................
	defb 004h,005h,005h,006h,007h,008h,008h,009h,001h,002h,002h,003h,004h,025h,025h,006h	; b0e0  .............%%.
	defb 007h,008h,008h,009h	; b0f0

; ----------------------------------------------------------------------
; DATOS e1A_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb0f4..0xb124  (48 bytes)
DATA_e1A_dib0:
	defb 0b8h,0b9h,0c0h,0c1h,0bah,0bbh,0c2h,0c3h,0bch,0bdh,0c4h,0c5h,0beh,0bfh,0c6h,000h	; b0f4  ................
	defb 0c7h,0c8h,0cfh,0d0h,0c9h,0cah,0d1h,0d2h,0cbh,0cch,0d3h,0d4h,0cdh,0ceh,0d5h,0d6h	; b104  ................
	defb 000h,0d7h,0ddh,0deh,0d8h,0d9h,0dfh,0e0h,0dah,0dbh,0e1h,0e2h,0dch,000h,0e3h,0e4h	; b114  ................

; ----------------------------------------------------------------------
; DATOS e1A_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb124..0xb154  (48 bytes)
DATA_e1A_dib1:
	defb 000h,000h,000h,0eeh,000h,0ech,0efh,0f0h,0edh,000h,0f1h,0f2h,000h,000h,0f3h,000h	; b124  ................
	defb 000h,0f4h,000h,0f6h,0c9h,0cah,0f7h,0d2h,0cbh,0cch,0d3h,0d4h,0f5h,000h,0f8h,000h	; b134  ................
	defb 000h,0f9h,000h,000h,0fah,0fbh,000h,0ffh,0fch,0fdh,000h,000h,0feh,000h,000h,000h	; b144  ................

; ----------------------------------------------------------------------
; DATOS e1A_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb154..0xb1cf  (123 bytes)
DATA_e1A_dib2:
	defb 000h,001h,002h,004h,003h,006h,005h,007h,000h,0ffh,06ch,0b1h,076h,0b1h,07ch,0b1h	; b154  ..........l.v.|.
	defb 086h,0b1h,095h,0b1h,0a4h,0b1h,0b7h,0b1h,005h,0ffh,0c9h,0cah,0d1h,0d2h,0e7h,0cch	; b164  ................
	defb 0d3h,0d4h,001h,0ffh,0b8h,0e5h,0c0h,0c1h,002h,0ffh,0bah,0bbh,0c2h,0c3h,0bch,0bdh	; b174  ................
	defb 0c4h,0e6h,005h,001h,0ffh,0c9h,0cah,0d1h,0d2h,0e7h,0cch,0d3h,0d4h,0b8h,0e5h,0c0h	; b184  ................
	defb 0c1h,001h,002h,0ffh,0b8h,0e5h,0c0h,0c1h,0bah,0bbh,0c2h,0c3h,0bch,0bdh,0c4h,0e6h	; b194  ................
	defb 005h,002h,0ffh,0c9h,0cah,0d1h,0d2h,0e7h,0cch,0d3h,0d4h,0bah,0bbh,0c2h,0c3h,0bch	; b1a4  ................
	defb 0bdh,0c4h,0e6h,001h,002h,005h,0ffh,0b8h,0e5h,0c0h,0c1h,0bah,0bbh,0c2h,0c3h,0bch	; b1b4  ................
	defb 0bdh,0c4h,0e6h,0c9h,0cah,0d1h,0d2h,0e7h,0cch,0d3h,0d4h	; b1c4  ...........

; ----------------------------------------------------------------------
; DATOS e1A_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb1cf..0xb1d7  (8 bytes)
DATA_e1A_dib3:
	defb 0d7h,0b1h,0ddh,0b1h,0e3h,0b1h,0e9h,0b1h	; b1cf  ........

; ----------------------------------------------------------------------
; DATOS e1A_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb1d7..0xb1dd  (6 bytes)
DATA_e1A_dib3_1:
	defb 004h,0ffh,0e8h,0c8h,0cfh,0d0h	; b1d7

; ----------------------------------------------------------------------
; DATOS e1A_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb1dd..0xb1e3  (6 bytes)
DATA_e1A_dib3_2:
	defb 004h,0ffh,0e8h,0e9h,0cfh,0d0h	; b1dd

; ----------------------------------------------------------------------
; DATOS e1A_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb1e3..0xb1e9  (6 bytes)
DATA_e1A_dib3_3:
	defb 006h,0ffh,0eah,0ceh,0d5h,0d6h	; b1e3

; ----------------------------------------------------------------------
; DATOS e1A_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb1e9..0xb1ef  (6 bytes)
DATA_e1A_dib3_4:
	defb 006h,0ffh,0eah,0ebh,0d5h,0d6h	; b1e9

; ----------------------------------------------------------------------
; DATOS e1A_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb1ef..0xb217  (40 bytes)
DATA_e1A_dib4:
	defb 0ffh,0f8h,0b1h,0fch,0b1h,009h,0b2h,016h,0b2h,0feh,006h,006h,0ffh,001h,0feh,015h	; b1ef  ................
	defb 005h,001h,002h,0feh,015h,00bh,002h,002h,000h,0ffh,003h,0feh,015h,034h,003h,004h	; b1ff  .............4..
	defb 0feh,015h,03ah,004h,004h,000h,0ffh,0ffh	; b20f  ..:.....

; ----------------------------------------------------------------------
; DATOS e1B_dibujo: el dibujo del enemigo 0x1B: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb217..0xb253  (60 bytes)
DATA_e1B_dibujo:
	defb 053h,0b2h,093h,0b2h,0d3h,0b2h,027h,0b3h,035h,0b3h,036h,0b3h,004h,004h,003h,000h	; b217  S.....'.5.6.....
	defb 001h,000h,008h,009h,003h,002h,004h,003h,000h,000h,002h,006h,009h,001h,001h,002h	; b227  ................
	defb 003h,004h,004h,002h,005h,006h,007h,008h,005h,006h,007h,008h,009h,001h,001h,002h	; b237  ................
	defb 003h,024h,024h,002h,005h,006h,007h,008h,005h,006h,007h,008h	; b247  .$$.........

; ----------------------------------------------------------------------
; DATOS e1B_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb253..0xb293  (64 bytes)
DATA_e1B_dib0:
	defb 089h,08ah,091h,092h,08bh,08ch,093h,094h,08dh,08eh,095h,096h,09dh,09eh,0a5h,0a6h	; b253  ................
	defb 097h,098h,09fh,0a0h,099h,09ah,0a1h,0a2h,09bh,09ch,0a3h,0a4h,0a7h,0a8h,0afh,0b0h	; b263  ................
	defb 0b7h,0b8h,000h,0bfh,0a9h,0aah,0b1h,0b2h,0b9h,0bah,0c0h,0c1h,0abh,0ach,0b3h,0b4h	; b273  ................
	defb 0bbh,0bch,0c2h,0c3h,0adh,0aeh,0b5h,0b6h,0bdh,0beh,0c4h,000h,087h,088h,08fh,090h	; b283  ................

; ----------------------------------------------------------------------
; DATOS e1B_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb293..0xb2d3  (64 bytes)
DATA_e1B_dib1:
	defb 0dbh,0dch,0e2h,0e3h,0ddh,0deh,0e4h,0e5h,0dfh,000h,0e6h,0e7h,0e8h,0e9h,0eah,0ebh	; b293  ................
	defb 0e8h,0e9h,0eah,0ebh,099h,09ah,0a1h,0a2h,09bh,09ch,0a3h,0a4h,0ech,0edh,0f2h,0f3h	; b2a3  ................
	defb 000h,0fah,000h,000h,0a9h,0eeh,0f4h,0f5h,000h,0fbh,000h,0feh,0efh,0ach,0f6h,0f7h	; b2b3  ................
	defb 0fch,0fdh,0ffh,000h,0f0h,0f1h,0f8h,0f9h,000h,0beh,000h,000h,000h,000h,0e0h,0e1h	; b2c3  ................

; ----------------------------------------------------------------------
; DATOS e1B_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb2d3..0xb327  (84 bytes)
DATA_e1B_dib2:
	defb 000h,000h,001h,002h,001h,0ffh,0ddh,0b2h,0f9h,0b2h,001h,005h,007h,0ffh,089h,08ah	; b2d3  ................
	defb 091h,092h,08bh,08ch,093h,094h,0c5h,0c6h,0c7h,000h,0c8h,000h,0c9h,0cah,0cbh,0cch	; b2e3  ................
	defb 0cdh,0ceh,000h,0cfh,000h,0d0h,001h,005h,007h,006h,008h,0ffh,089h,085h,091h,092h	; b2f3  ................
	defb 086h,08ch,093h,094h,0c5h,0c6h,0c7h,000h,0c8h,000h,0c9h,0cah,0cbh,0cch,0cdh,0ceh	; b303  ................
	defb 000h,0cfh,000h,0d0h,0a9h,080h,082h,081h,083h,000h,084h,000h,07bh,07ch,000h,07dh	; b313  ............{|.}
	defb 000h,07eh,07ah,07fh	; b323

; ----------------------------------------------------------------------
; DATOS e1B_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb327..0xb32b  (4 bytes)
DATA_e1B_dib3:
	defb 02bh,0b3h,035h,0b3h	; b327

; ----------------------------------------------------------------------
; DATOS e1B_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb32b..0xb335  (10 bytes)
DATA_e1B_dib3_1:
	defb 002h,0ffh,0d3h,0d4h,0d5h,0d6h,0d7h,0d8h,0d9h,0dah	; b32b  ..........

; ----------------------------------------------------------------------
; DATOS e1B_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb335..0xb600  (715 bytes)
DATA_e1B_dib3_2:
	defb 0ffh,03eh,0b3h,042h,0b3h,049h,0b3h,04ah,0b3h,0feh,018h,009h,0ffh,0feh,018h,017h	; b335  .>.B.I.J........
	defb 0feh,018h,028h,0ffh,0ffh,001h,001h,0feh,007h,037h,001h,0ffh,000h,000h,000h,000h	; b345  ..(......7......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b355  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b365  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b375  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b385  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b395  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b405  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b415  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b425  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b435  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b445  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b455  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b465  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b475  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b485  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b495  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c5  ................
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
