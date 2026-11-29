; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_9B (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS fichas: las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus
;   sucesos, HL = su dibujo) hasta un 0 (combate 0x8333 ficha_enemigo); 2
;   fichas
;   0xae00..0xae0f  (15 bytes)
DATA_fichas:
	defb 00fh,00fh,0aeh,000h,000h,0e1h,0aeh,037h,06ch,0aeh,000h,000h,034h,0b0h,000h	; ae00  .......7l...4..

; ----------------------------------------------------------------------
; DATOS e0F_lista: la lista del enemigo 0x0F: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae0f..0xae1b  (12 bytes)
DATA_e0F_lista:
	defb 01bh,0aeh,05ch,0aeh,061h,0aeh,062h,0aeh,065h,0aeh,06ah,0aeh	; ae0f  ..\.a.b.e.j.

; ----------------------------------------------------------------------
; DATOS e0F_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae1b..0xae5c  (65 bytes)
DATA_e0F_partes:
	defb 008h,000h,000h,000h,008h,000h,03dh,000h,010h,000h,000h,021h,000h,000h,05ch,000h	; ae1b  ......=....!..\.
	defb 000h,000h,000h,000h,000h,008h,006h,000h,000h,000h,00ch,000h,000h,000h,028h,000h	; ae2b  ..............(.
	defb 000h,000h,000h,000h,000h,011h,03dh,000h,000h,000h,000h,000h,000h,011h,03dh,000h	; ae3b  ......=.......=.
	defb 000h,000h,00ch,000h,000h,000h,028h,000h,000h,015h,000h,000h,000h,000h,03dh,000h	; ae4b  ......(.......=.
	defb 000h	; ae5b

; ----------------------------------------------------------------------
; DATOS e0F_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae5c..0xae61  (5 bytes)
DATA_e0F_lista1:
	defb 007h,008h,007h,00ah,013h	; ae5c

; ----------------------------------------------------------------------
; DATOS e0F_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae61..0xae62  (1 bytes)
DATA_e0F_lista2:
	defb 010h	; ae61

; ----------------------------------------------------------------------
; DATOS e0F_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae62..0xae65  (3 bytes)
DATA_e0F_lista3:
	defb 0ffh,0ffh,0ffh	; ae62

; ----------------------------------------------------------------------
; DATOS e0F_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae65..0xae6a  (5 bytes)
DATA_e0F_lista4:
	defb 001h,000h,000h,06bh,0aeh	; ae65

; ======================================================================
; CODIGO 0xae6a..0xae6c  (2 bytes)
; ======================================================================


e0F_herido:		; La palabra 5 del enemigo 0x0F: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae6a   ; nada: la rutina esta vacia
e0F_parte_0:		; Al enemigo 0x0F le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae6b   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e37_lista: la lista del enemigo 0x37: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae6c..0xae78  (12 bytes)
DATA_e37_lista:
	defb 078h,0aeh,0d1h,0aeh,0d6h,0aeh,0d7h,0aeh,0dah,0aeh,0dfh,0aeh	; ae6c  x...........

; ----------------------------------------------------------------------
; DATOS e37_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae78..0xaed1  (89 bytes)
DATA_e37_partes:
	defb 00bh,000h,000h,000h,00ah,000h,00eh,000h,006h,005h,000h,000h,000h,01ah,04ah,000h	; ae78  ..............J.
	defb 000h,000h,000h,000h,000h,000h,00eh,000h,006h,000h,000h,00ah,000h,000h,04ah,000h	; ae88  ..............J.
	defb 000h,017h,000h,000h,000h,000h,04ah,000h,000h,000h,000h,00ch,000h,000h,04ah,000h	; ae98  ......J.......J.
	defb 000h,000h,00ah,000h,000h,000h,031h,000h,000h,000h,000h,000h,000h,00dh,04ah,000h	; aea8  ......1.......J.
	defb 000h,000h,000h,000h,000h,00dh,04ah,000h,000h,000h,00ah,000h,000h,000h,031h,000h	; aeb8  ......J.......1.
	defb 000h,000h,00dh,000h,000h,000h,031h,000h,000h	; aec8  ......1..

; ----------------------------------------------------------------------
; DATOS e37_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaed1..0xaed6  (5 bytes)
DATA_e37_lista1:
	defb 006h,00bh,006h,005h,011h	; aed1

; ----------------------------------------------------------------------
; DATOS e37_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaed6..0xaed7  (1 bytes)
DATA_e37_lista2:
	defb 00bh	; aed6

; ----------------------------------------------------------------------
; DATOS e37_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaed7..0xaeda  (3 bytes)
DATA_e37_lista3:
	defb 0ffh,0ffh,0ffh	; aed7

; ----------------------------------------------------------------------
; DATOS e37_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaeda..0xaedf  (5 bytes)
DATA_e37_lista4:
	defb 001h,000h,000h,0e0h,0aeh	; aeda

; ======================================================================
; CODIGO 0xaedf..0xaee1  (2 bytes)
; ======================================================================


e37_herido:		; La palabra 5 del enemigo 0x37: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aedf   ; nada: la rutina esta vacia
e37_parte_0:		; Al enemigo 0x37 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aee0   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e0F_dibujo: el dibujo del enemigo 0x0F: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaee1..0xaf1b  (58 bytes)
DATA_e0F_dibujo:
	defb 01bh,0afh,04fh,0afh,083h,0afh,09ch,0afh,008h,0b0h,009h,0b0h,003h,005h,002h,000h	; aee1  ..O.............
	defb 000h,000h,000h,008h,002h,004h,000h,000h,000h,000h,000h,000h,000h,001h,002h,003h	; aef1  ................
	defb 000h,004h,005h,002h,006h,007h,004h,005h,008h,006h,007h,000h,001h,002h,003h,000h	; af01  ................
	defb 004h,005h,022h,006h,007h,004h,005h,028h,006h,007h	; af11  .."....(..

; ----------------------------------------------------------------------
; DATOS e0F_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xaf1b..0xaf4f  (52 bytes)
DATA_e0F_dib0:
	defb 058h,059h,05ah,05bh,000h,000h,05ch,05dh,064h,065h,06eh,06fh,000h,000h,05eh,05fh	; af1b  XYZ[..\]deno..^_
	defb 060h,061h,06ah,06bh,074h,075h,07dh,07eh,062h,063h,06ch,06dh,076h,077h,07fh,080h	; af2b  `ajktu}~bclmvw..
	defb 066h,067h,070h,071h,07ah,07bh,083h,084h,068h,069h,072h,073h,075h,07ch,07eh,085h	; af3b  fgpqz{..hirsu|~.
	defb 078h,079h,081h,082h	; af4b

; ----------------------------------------------------------------------
; DATOS e0F_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xaf4f..0xaf83  (52 bytes)
DATA_e0F_dib1:
	defb 000h,000h,000h,0a4h,000h,000h,0a5h,0a6h,064h,065h,06eh,06fh,000h,000h,0a7h,0a8h	; af4f  ........deno....
	defb 000h,0a9h,0aeh,0afh,0b6h,0b7h,0beh,0bfh,000h,0aah,0b0h,0b1h,0b8h,0b9h,0c0h,0c1h	; af5f  ................
	defb 0abh,0ach,0b2h,0b3h,0bah,0bbh,0c2h,0c3h,0adh,000h,0b4h,0b5h,0bch,0bdh,0c4h,000h	; af6f  ................
	defb 078h,079h,081h,082h	; af7f

; ----------------------------------------------------------------------
; DATOS e0F_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xaf83..0xaf9c  (25 bytes)
DATA_e0F_dib2:
	defb 001h,000h,001h,0ffh,089h,0afh,004h,007h,0ffh,060h,061h,06ah,086h,074h,087h,07dh	; af83  .........`aj.t.}
	defb 088h,068h,069h,089h,073h,087h,07ch,088h,085h	; af93  .hi.s.|..

; ----------------------------------------------------------------------
; DATOS e0F_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xaf9c..0xafae  (18 bytes)
DATA_e0F_dib3:
	defb 0aeh,0afh,0b8h,0afh,0c2h,0afh,0cch,0afh,0d6h,0afh,0e0h,0afh,0eah,0afh,0f4h,0afh	; af9c  ................
	defb 0feh,0afh	; afac

; ----------------------------------------------------------------------
; DATOS e0F_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xafae..0xafb8  (10 bytes)
DATA_e0F_dib3_1:
	defb 002h,0ffh,000h,000h,05ch,05dh,08ah,08bh,08eh,08fh	; afae  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xafb8..0xafc2  (10 bytes)
DATA_e0F_dib3_2:
	defb 002h,0ffh,000h,000h,05ch,05dh,08ch,08dh,08eh,08fh	; afb8  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xafc2..0xafcc  (10 bytes)
DATA_e0F_dib3_3:
	defb 002h,0ffh,000h,000h,05ch,05dh,090h,091h,095h,096h	; afc2  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xafcc..0xafd6  (10 bytes)
DATA_e0F_dib3_4:
	defb 002h,0ffh,000h,000h,05ch,05dh,092h,093h,095h,096h	; afcc  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xafd6..0xafe0  (10 bytes)
DATA_e0F_dib3_5:
	defb 002h,0ffh,000h,000h,05ch,05dh,099h,091h,09bh,09ch	; afd6  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_6: la lista 6 de la dib3, hasta 0xFF
;   0xafe0..0xafea  (10 bytes)
DATA_e0F_dib3_6:
	defb 002h,0ffh,000h,000h,05ch,05dh,09ah,093h,09bh,09ch	; afe0  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_7: la lista 7 de la dib3, hasta 0xFF
;   0xafea..0xaff4  (10 bytes)
DATA_e0F_dib3_7:
	defb 002h,0ffh,000h,000h,05ch,05dh,090h,09dh,09fh,09ch	; afea  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_8: la lista 8 de la dib3, hasta 0xFF
;   0xaff4..0xaffe  (10 bytes)
DATA_e0F_dib3_8:
	defb 002h,0ffh,000h,000h,05ch,05dh,092h,09eh,09fh,09ch	; aff4  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib3_9: la lista 9 de la dib3, hasta 0xFF
;   0xaffe..0xb008  (10 bytes)
DATA_e0F_dib3_9:
	defb 002h,0ffh,000h,000h,05ch,05dh,0a0h,091h,09fh,0a1h	; affe  ....\]....

; ----------------------------------------------------------------------
; DATOS e0F_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb008..0xb034  (44 bytes)
DATA_e0F_dib4:
	defb 0ffh,011h,0b0h,033h,0b0h,033h,0b0h,033h,0b0h,001h,002h,0feh,012h,028h,002h,003h	; b008  ...3.3.3.....(..
	defb 004h,0feh,012h,028h,004h,005h,006h,0feh,012h,028h,006h,007h,008h,0feh,012h,028h	; b018  ...(.....(.....(
	defb 008h,009h,000h,0feh,012h,028h,000h,000h,000h,000h,0ffh,0ffh	; b028  .....(......

; ----------------------------------------------------------------------
; DATOS e37_dibujo: el dibujo del enemigo 0x37: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb034..0xb070  (60 bytes)
DATA_e37_dibujo:
	defb 070h,0b0h,0b0h,0b0h,0f0h,0b0h,000h,0b1h,000h,0b1h,001h,0b1h,004h,004h,002h,000h	; b034  p...............
	defb 000h,001h,010h,00bh,004h,006h,006h,006h,000h,000h,000h,000h,001h,002h,002h,003h	; b044  ................
	defb 004h,005h,005h,006h,007h,008h,009h,00ah,007h,00bh,00bh,00ah,001h,002h,002h,003h	; b054  ................
	defb 004h,025h,025h,006h,007h,048h,029h,00ah,007h,02bh,04bh,00ah	; b064  .%%..H)..+K.

; ----------------------------------------------------------------------
; DATOS e37_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb070..0xb0b0  (64 bytes)
DATA_e37_dib0:
	defb 001h,002h,007h,008h,000h,003h,009h,00ah,004h,000h,00bh,00ch,005h,006h,00dh,00eh	; b070  ................
	defb 000h,00fh,015h,016h,010h,011h,017h,018h,012h,013h,019h,01ah,014h,000h,01bh,01ch	; b080  ................
	defb 01dh,01eh,025h,026h,02dh,02eh,035h,036h,01fh,020h,027h,028h,021h,022h,029h,02ah	; b090  ..%&-.56. '(!")*
	defb 023h,024h,02bh,02ch,033h,034h,03bh,03ch,02fh,030h,037h,038h,031h,032h,039h,03ah	; b0a0  #$+,34.</078129:

; ----------------------------------------------------------------------
; DATOS e37_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb0b0..0xb0f0  (64 bytes)
DATA_e37_dib1:
	defb 000h,000h,000h,043h,000h,041h,044h,045h,042h,000h,046h,047h,000h,000h,048h,000h	; b0b0  ...C.ADEB.FG..H.
	defb 000h,049h,04bh,04ch,010h,011h,017h,018h,012h,013h,019h,01ah,04ah,000h,04dh,000h	; b0c0  .IKL........J.M.
	defb 000h,04eh,000h,050h,052h,053h,000h,000h,01fh,020h,027h,028h,021h,022h,029h,02ah	; b0d0  .N.PRS... '(!")*
	defb 04fh,000h,051h,000h,056h,057h,000h,000h,054h,030h,037h,038h,031h,055h,039h,03ah	; b0e0  O.Q.VW..T0781U9:

; ----------------------------------------------------------------------
; DATOS e37_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0f0..0xb100  (16 bytes)
DATA_e37_dib2:
	defb 006h,000h,001h,0ffh,0f6h,0b0h,005h,0ffh,010h,03dh,017h,03fh,03eh,013h,040h,01ah	; b0f0  .........=.?>.@.

; ----------------------------------------------------------------------
; DATOS e37_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb100..0xb600  (1280 bytes)
DATA_e37_dib3:
	defb 0ffh,009h,0b1h,00dh,0b1h,011h,0b1h,011h,0b1h,0feh,014h,00ch,0ffh,0feh,014h,034h	; b100  ...............4
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b110  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b120  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b130  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b140  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b150  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b160  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b170  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b180  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b190  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b200  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b210  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b220  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b230  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b240  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b250  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b260  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b270  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b280  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b290  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b300  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b310  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b320  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b330  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b340  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b350  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b360  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b370  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b380  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b390  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b410  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b490  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b550  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b570  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b590  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
