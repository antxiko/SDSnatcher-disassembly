; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_A8 (se ejecuta en 0xAE00)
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
	defb 016h,016h,0aeh,000h,000h,075h,0afh,017h,09bh,0aeh,000h,000h,08bh,0b1h,018h,008h	; ae00  .....u..........
	defb 0afh,000h,000h,067h,0b2h,000h	; ae10

; ----------------------------------------------------------------------
; DATOS e16_lista: la lista del enemigo 0x16: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae16..0xae22  (12 bytes)
DATA_e16_lista:
	defb 022h,0aeh,08bh,0aeh,090h,0aeh,091h,0aeh,094h,0aeh,099h,0aeh	; ae16  "...........

; ----------------------------------------------------------------------
; DATOS e16_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae22..0xae8b  (105 bytes)
DATA_e16_partes:
	defb 00dh,000h,000h,000h,016h,026h,087h,000h,000h,002h,00eh,000h,000h,000h,048h,000h	; ae22  .....&........H.
	defb 000h,000h,000h,01bh,000h,000h,087h,000h,000h,000h,009h,000h,000h,000h,05ah,000h	; ae32  ..............Z.
	defb 000h,000h,000h,000h,000h,017h,087h,000h,000h,01bh,000h,000h,000h,000h,087h,000h	; ae42  ................
	defb 000h,000h,000h,000h,000h,00eh,087h,000h,000h,000h,000h,01bh,000h,000h,087h,000h	; ae52  ................
	defb 000h,000h,009h,000h,000h,000h,05ah,000h,000h,000h,000h,000h,000h,009h,043h,000h	; ae62  ......Z.......C.
	defb 000h,00dh,000h,000h,000h,000h,087h,000h,000h,000h,000h,000h,000h,009h,087h,000h	; ae72  ................
	defb 000h,002h,00eh,000h,000h,000h,048h,000h,000h	; ae82  ......H..

; ----------------------------------------------------------------------
; DATOS e16_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae8b..0xae90  (5 bytes)
DATA_e16_lista1:
	defb 00eh,010h,00eh,00dh,019h	; ae8b

; ----------------------------------------------------------------------
; DATOS e16_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae90..0xae91  (1 bytes)
DATA_e16_lista2:
	defb 019h	; ae90

; ----------------------------------------------------------------------
; DATOS e16_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae91..0xae94  (3 bytes)
DATA_e16_lista3:
	defb 080h,0ffh,0ffh	; ae91

; ----------------------------------------------------------------------
; DATOS e16_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae94..0xae99  (5 bytes)
DATA_e16_lista4:
	defb 001h,000h,000h,09ah,0aeh	; ae94

; ======================================================================
; CODIGO 0xae99..0xae9b  (2 bytes)
; ======================================================================


e16_herido:		; La palabra 5 del enemigo 0x16: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae99   ; nada: la rutina esta vacia
e16_parte_0:		; Al enemigo 0x16 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae9a   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e17_lista: la lista del enemigo 0x17: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae9b..0xaea7  (12 bytes)
DATA_e17_lista:
	defb 0a7h,0aeh,0f8h,0aeh,0fdh,0aeh,0feh,0aeh,001h,0afh,006h,0afh	; ae9b  ............

; ----------------------------------------------------------------------
; DATOS e17_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaea7..0xaef8  (81 bytes)
DATA_e17_partes:
	defb 00ah,000h,000h,000h,021h,046h,0a8h,000h,000h,000h,000h,028h,000h,000h,0a8h,000h	; aea7  ....!F.....(....
	defb 000h,000h,000h,028h,000h,000h,0a8h,000h,000h,004h,000h,000h,000h,00bh,054h,000h	; aeb7  ...(..........T.
	defb 000h,026h,000h,000h,000h,017h,0a8h,000h,000h,000h,000h,000h,000h,000h,0a8h,000h	; aec7  .&..............
	defb 000h,000h,012h,000h,000h,000h,070h,000h,000h,000h,01bh,000h,000h,000h,070h,000h	; aed7  ......p.......p.
	defb 000h,000h,012h,000h,000h,000h,070h,000h,000h,004h,000h,000h,000h,00bh,054h,000h	; aee7  ......p.......T.
	defb 000h	; aef7

; ----------------------------------------------------------------------
; DATOS e17_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaef8..0xaefd  (5 bytes)
DATA_e17_lista1:
	defb 010h,00fh,011h,00fh,01dh	; aef8

; ----------------------------------------------------------------------
; DATOS e17_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaefd..0xaefe  (1 bytes)
DATA_e17_lista2:
	defb 01ah	; aefd

; ----------------------------------------------------------------------
; DATOS e17_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaefe..0xaf01  (3 bytes)
DATA_e17_lista3:
	defb 0ffh,0ffh,0ffh	; aefe

; ----------------------------------------------------------------------
; DATOS e17_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf01..0xaf06  (5 bytes)
DATA_e17_lista4:
	defb 001h,000h,000h,007h,0afh	; af01

; ======================================================================
; CODIGO 0xaf06..0xaf08  (2 bytes)
; ======================================================================


e17_herido:		; La palabra 5 del enemigo 0x17: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af06   ; nada: la rutina esta vacia
e17_parte_0:		; Al enemigo 0x17 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af07   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e18_lista: la lista del enemigo 0x18: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf08..0xaf14  (12 bytes)
DATA_e18_lista:
	defb 014h,0afh,065h,0afh,06ah,0afh,06bh,0afh,06eh,0afh,073h,0afh	; af08  ..e.j.k.n.s.

; ----------------------------------------------------------------------
; DATOS e18_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf14..0xaf65  (81 bytes)
DATA_e18_partes:
	defb 00ah,000h,000h,000h,024h,03eh,07ah,000h,000h,000h,000h,000h,000h,000h,07ah,000h	; af14  ....$>z.......z.
	defb 01bh,000h,000h,000h,000h,03eh,07ah,000h,000h,000h,000h,000h,000h,000h,07ah,000h	; af24  .....>z.......z.
	defb 000h,000h,018h,000h,000h,000h,051h,000h,000h,026h,000h,000h,000h,000h,07ah,000h	; af34  ......Q..&....z.
	defb 000h,000h,000h,03ch,000h,000h,07ah,000h,000h,000h,000h,000h,000h,000h,07ah,000h	; af44  ...<..z.......z.
	defb 000h,000h,018h,000h,000h,000h,051h,000h,000h,000h,000h,054h,000h,000h,07ah,000h	; af54  ......Q....T..z.
	defb 000h	; af64

; ----------------------------------------------------------------------
; DATOS e18_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf65..0xaf6a  (5 bytes)
DATA_e18_lista1:
	defb 010h,010h,012h,012h,023h	; af65

; ----------------------------------------------------------------------
; DATOS e18_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf6a..0xaf6b  (1 bytes)
DATA_e18_lista2:
	defb 01bh	; af6a

; ----------------------------------------------------------------------
; DATOS e18_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf6b..0xaf6e  (3 bytes)
DATA_e18_lista3:
	defb 0ffh,0ffh,0ffh	; af6b

; ----------------------------------------------------------------------
; DATOS e18_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf6e..0xaf73  (5 bytes)
DATA_e18_lista4:
	defb 001h,000h,000h,074h,0afh	; af6e

; ======================================================================
; CODIGO 0xaf73..0xaf75  (2 bytes)
; ======================================================================


e18_herido:		; La palabra 5 del enemigo 0x18: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af73   ; nada: la rutina esta vacia
e18_parte_0:		; Al enemigo 0x18 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af74   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e16_dibujo: el dibujo del enemigo 0x16: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf75..0xafc9  (84 bytes)
DATA_e16_dibujo:
	defb 0c9h,0afh,021h,0b0h,079h,0b0h,017h,0b1h,017h,0b1h,018h,0b1h,004h,007h,002h,000h	; af75  ..!.y...........
	defb 000h,002h,000h,00dh,003h,005h,008h,005h,000h,000h,000h,000h,000h,000h,00dh,001h	; af85  ................
	defb 002h,000h,000h,000h,003h,005h,006h,007h,008h,000h,000h,004h,005h,006h,007h,009h	; af95  ................
	defb 000h,000h,000h,00ah,00bh,00ch,000h,000h,00dh,00dh,00dh,001h,002h,002h,002h,000h	; afa5  ................
	defb 003h,025h,026h,027h,008h,000h,000h,004h,005h,046h,007h,009h,000h,000h,004h,00ah	; afb5  .%&'.....F......
	defb 02bh,00ch,009h,000h	; afc5

; ----------------------------------------------------------------------
; DATOS e16_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xafc9..0xb021  (88 bytes)
DATA_e16_dib0:
	defb 000h,000h,051h,052h,04ah,04bh,053h,054h,04ch,04dh,000h,000h,04eh,000h,000h,000h	; afc9  ..QRJKSTLM..N...
	defb 055h,056h,05fh,060h,000h,069h,071h,072h,000h,000h,000h,000h,057h,058h,061h,062h	; afd9  UV_`.iqr....WXab
	defb 06ah,06bh,073h,074h,059h,05ah,063h,064h,06ch,06dh,075h,076h,05bh,05ch,065h,066h	; afe9  jkstYZcdlmuv[\ef
	defb 06eh,06fh,077h,078h,05dh,05eh,067h,068h,070h,000h,079h,07ah,000h,000h,000h,000h	; aff9  nowx]^ghp.yz....
	defb 07bh,07ch,081h,082h,07dh,07eh,083h,084h,07fh,080h,085h,086h,000h,045h,000h,000h	; b009  {|..}~.......E..
	defb 046h,047h,000h,000h,048h,049h,04fh,050h	; b019  FG..HIOP

; ----------------------------------------------------------------------
; DATOS e16_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb021..0xb079  (88 bytes)
DATA_e16_dib1:
	defb 000h,000h,099h,09ah,000h,000h,09bh,09ch,000h,000h,000h,000h,000h,000h,000h,000h	; b021  ................
	defb 000h,09dh,000h,000h,000h,09fh,000h,000h,000h,000h,000h,000h,057h,058h,061h,062h	; b031  ............WXab
	defb 0a0h,0a1h,000h,0a4h,059h,05ah,063h,064h,06ch,06dh,075h,076h,05bh,05ch,065h,066h	; b041  ....YZcdlmuv[\ef
	defb 0a2h,0a3h,0a5h,000h,09eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b051  ................
	defb 000h,0a6h,000h,000h,07dh,07eh,083h,084h,0a7h,000h,000h,000h,000h,000h,000h,000h	; b061  ....}~..........
	defb 000h,000h,000h,000h,000h,000h,097h,098h	; b071  ........

; ----------------------------------------------------------------------
; DATOS e16_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb079..0xb117  (158 bytes)
DATA_e16_dib2:
	defb 000h,000h,001h,002h,000h,001h,002h,000h,001h,002h,000h,000h,000h,000h,004h,000h	; b079  ................
	defb 004h,000h,004h,000h,003h,003h,003h,003h,000h,0ffh,09bh,0b0h,0cfh,0b0h,003h,0b1h	; b089  ................
	defb 00dh,0b1h,004h,005h,007h,009h,00ah,00bh,00ch,0ffh,000h,069h,089h,08ah,000h,08dh	; b099  ...........i....
	defb 000h,000h,057h,058h,061h,062h,06ah,06bh,073h,074h,05bh,05ch,065h,066h,06eh,06fh	; b0a9  ..WXabjkst[\efno
	defb 077h,078h,070h,000h,08bh,08ch,08eh,000h,000h,000h,07bh,07ch,081h,082h,07dh,07eh	; b0b9  wxp.......{|..}~
	defb 083h,084h,07fh,080h,085h,086h,004h,005h,007h,009h,00ah,00bh,00ch,0ffh,000h,069h	; b0c9  ...............i
	defb 091h,092h,095h,000h,000h,000h,057h,058h,061h,062h,06ah,06bh,073h,074h,05bh,05ch	; b0d9  ......WXabjkst[\
	defb 065h,066h,06eh,06fh,077h,078h,070h,000h,093h,094h,000h,096h,000h,000h,07bh,07ch	; b0e9  efnowxp.......{|
	defb 081h,082h,07dh,07eh,083h,084h,07fh,080h,085h,086h,006h,0ffh,059h,05ah,063h,064h	; b0f9  ..}~........YZcd
	defb 087h,088h,075h,076h,006h,0ffh,059h,05ah,063h,064h,08fh,090h,075h,076h	; b109  ..uv..YZcd..uv

; ----------------------------------------------------------------------
; DATOS e16_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb117..0xb18b  (116 bytes)
DATA_e16_dib3:
	defb 0ffh,020h,0b1h,024h,0b1h,028h,0b1h,028h,0b1h,0feh,018h,013h,0ffh,0feh,018h,05ch	; b117  . .$.(.(.......\
	defb 0ffh,0ffh,000h,069h,091h,092h,06ah,06bh,073h,074h,08fh,090h,075h,076h,06eh,06fh	; b127  ...i..jkst..uvno
	defb 077h,078h,070h,000h,093h,094h,095h,000h,000h,000h,07bh,07ch,081h,082h,07dh,07eh	; b137  wxp.......{|..}~
	defb 083h,084h,07fh,080h,085h,086h,000h,096h,000h,000h,00eh,004h,000h,000h,000h,000h	; b147  ................
	defb 000h,069h,091h,092h,06ah,06bh,073h,074h,08fh,090h,075h,076h,06eh,06fh,077h,078h	; b157  .i..jkst..uvnowx
	defb 070h,000h,093h,094h,000h,000h,000h,000h,000h,000h,000h,000h,095h,000h,000h,000h	; b167  p...............
	defb 07bh,07ch,081h,082h,07dh,07eh,083h,084h,07fh,080h,085h,086h,000h,096h,000h,000h	; b177  {|..}~..........
	defb 000h,000h,000h,000h	; b187

; ----------------------------------------------------------------------
; DATOS e17_dibujo: el dibujo del enemigo 0x17: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb18b..0xb1cf  (68 bytes)
DATA_e17_dibujo:
	defb 0cfh,0b1h,0cfh,0b1h,01fh,0b2h,022h,0b2h,046h,0b2h,047h,0b2h,005h,004h,005h,000h	; b18b  ......".F.G.....
	defb 000h,001h,004h,00ah,002h,002h,003h,002h,000h,000h,006h,006h,00ah,001h,001h,004h	; b19b  ................
	defb 00ah,002h,003h,004h,005h,005h,006h,006h,007h,008h,008h,009h,007h,008h,008h,009h	; b1ab  ................
	defb 02ah,021h,021h,044h,04ah,022h,043h,024h,025h,025h,026h,026h,027h,048h,028h,029h	; b1bb  *!!DJ"C$%%&&'H()
	defb 047h,028h,048h,029h	; b1cb

; ----------------------------------------------------------------------
; DATOS e17_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1cf..0xb21f  (80 bytes)
DATA_e17_dib0:
	defb 0aah,0abh,0b2h,0b3h,0ach,0adh,0b4h,0b5h,0bah,0bbh,0c2h,0c3h,0bch,0bdh,0c4h,0c5h	; b1cf  ................
	defb 0aeh,0afh,0b6h,0b7h,0beh,0bfh,0c6h,0c7h,0c8h,0c9h,0d0h,0d1h,0cah,0cbh,0d2h,0d3h	; b1df  ................
	defb 0cch,0cdh,0d4h,0d5h,0ceh,0cfh,0d6h,0d7h,0d8h,0d9h,0e0h,0e1h,0e8h,0e9h,0f0h,0f1h	; b1ef  ................
	defb 0dah,0dbh,0e2h,0e3h,0dch,0ddh,0e4h,0e5h,0eah,0ebh,0f2h,0f3h,0ech,0edh,0f4h,0f5h	; b1ff  ................
	defb 0deh,0dfh,0e6h,0e7h,0eeh,0efh,0f6h,0f7h,0a8h,0a9h,0b0h,0b1h,0b8h,0b9h,0c0h,0c1h	; b20f  ................

; ----------------------------------------------------------------------
; DATOS e17_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb21f..0xb222  (3 bytes)
DATA_e17_dib2:
	defb 000h,000h,0ffh	; b21f

; ----------------------------------------------------------------------
; DATOS e17_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb222..0xb228  (6 bytes)
DATA_e17_dib3:
	defb 028h,0b2h,032h,0b2h,03ch,0b2h	; b222

; ----------------------------------------------------------------------
; DATOS e17_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb228..0xb232  (10 bytes)
DATA_e17_dib3_1:
	defb 005h,0ffh,0c8h,041h,0d0h,043h,042h,0cbh,044h,0d3h	; b228  ...A.CB.D.

; ----------------------------------------------------------------------
; DATOS e17_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb232..0xb23c  (10 bytes)
DATA_e17_dib3_2:
	defb 005h,0ffh,0c8h,0f8h,0d0h,0fch,0f9h,0cbh,0fdh,0d3h	; b232  ..........

; ----------------------------------------------------------------------
; DATOS e17_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb23c..0xb246  (10 bytes)
DATA_e17_dib3_3:
	defb 006h,0ffh,0cch,0fah,0d4h,0feh,0fbh,0cfh,0ffh,0d7h	; b23c  ..........

; ----------------------------------------------------------------------
; DATOS e17_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb246..0xb267  (33 bytes)
DATA_e17_dib4:
	defb 0ffh,04fh,0b2h,057h,0b2h,05fh,0b2h,060h,0b2h,001h,002h,002h,0feh,017h,015h,002h	; b246  .O.W._.`........
	defb 0ffh,001h,002h,002h,0feh,017h,02ah,002h,0ffh,0ffh,003h,003h,0feh,025h,031h,003h	; b256  ......*......%1.
	defb 0ffh	; b266

; ----------------------------------------------------------------------
; DATOS e18_dibujo: el dibujo del enemigo 0x18: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb267..0xb2bf  (88 bytes)
DATA_e18_dibujo:
	defb 0bfh,0b2h,007h,0b3h,04fh,0b3h,065h,0b3h,0a7h,0b3h,0a8h,0b3h,005h,006h,002h,000h	; b267  ....O.e.........
	defb 001h,000h,002h,00ah,00ah,004h,007h,003h,000h,000h,008h,006h,000h,00ah,000h,002h	; b277  ................
	defb 000h,000h,000h,00ah,001h,003h,004h,000h,000h,005h,006h,006h,009h,000h,000h,005h	; b287  ................
	defb 007h,008h,009h,000h,000h,005h,000h,000h,009h,000h,000h,00ah,000h,002h,000h,000h	; b297  ................
	defb 000h,00ah,021h,023h,004h,000h,000h,005h,026h,026h,009h,000h,000h,005h,007h,008h	; b2a7  ..!#....&&......
	defb 009h,000h,005h,005h,000h,000h,009h,009h	; b2b7  ........

; ----------------------------------------------------------------------
; DATOS e18_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2bf..0xb307  (72 bytes)
DATA_e18_dib0:
	defb 008h,009h,010h,011h,000h,000h,004h,005h,00ah,00bh,012h,013h,00ch,00dh,014h,015h	; b2bf  ................
	defb 016h,017h,01eh,01fh,026h,027h,02ch,02dh,000h,032h,000h,037h,033h,034h,038h,039h	; b2cf  ....&',-.2.73489
	defb 018h,019h,020h,021h,01ah,01bh,022h,023h,028h,029h,02eh,02fh,028h,029h,02eh,02fh	; b2df  .. !.."#()./()./
	defb 01ch,01dh,024h,025h,02ah,02bh,030h,031h,035h,036h,03ah,03bh,000h,000h,03ch,000h	; b2ef  ..$%*+0156:...<.
	defb 065h,001h,002h,003h,006h,007h,00eh,00fh	; b2ff  e.......

; ----------------------------------------------------------------------
; DATOS e18_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb307..0xb34f  (72 bytes)
DATA_e18_dib1:
	defb 008h,009h,010h,011h,000h,000h,000h,000h,00ah,048h,012h,013h,049h,000h,04bh,000h	; b307  .........H..I.K.
	defb 04ch,04dh,050h,01fh,000h,053h,000h,057h,000h,000h,000h,000h,059h,05ah,05dh,05eh	; b317  LMP..S.W....YZ]^
	defb 018h,019h,020h,021h,01ah,01bh,022h,023h,054h,055h,000h,000h,054h,055h,000h,000h	; b327  .. !.."#TU..TU..
	defb 04eh,04fh,051h,052h,056h,000h,058h,000h,05bh,05ch,05fh,060h,000h,000h,000h,000h	; b337  NOQRV.X.[\_`....
	defb 000h,000h,045h,046h,000h,047h,000h,04ah	; b347  ..EF.G.J

; ----------------------------------------------------------------------
; DATOS e18_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb34f..0xb365  (22 bytes)
DATA_e18_dib2:
	defb 001h,000h,001h,002h,001h,0ffh,059h,0b3h,05fh,0b3h,002h,0ffh,000h,000h,061h,062h	; b34f  ......Y._.....ab
	defb 002h,0ffh,000h,000h,063h,064h	; b35f

; ----------------------------------------------------------------------
; DATOS e18_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb365..0xb373  (14 bytes)
DATA_e18_dib3:
	defb 073h,0b3h,073h,0b3h,079h,0b3h,07fh,0b3h,089h,0b3h,093h,0b3h,09dh,0b3h	; b365  s.s.y.........

; ----------------------------------------------------------------------
; DATOS e18_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb373..0xb379  (6 bytes)
DATA_e18_dib3_1:
	defb 007h,0ffh,041h,042h,043h,044h	; b373

; ----------------------------------------------------------------------
; DATOS e18_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb379..0xb37f  (6 bytes)
DATA_e18_dib3_3:
	defb 008h,0ffh,041h,042h,043h,044h	; b379

; ----------------------------------------------------------------------
; DATOS e18_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb37f..0xb389  (10 bytes)
DATA_e18_dib3_4:
	defb 00ah,0ffh,03dh,001h,002h,003h,006h,007h,00eh,00fh	; b37f  ..=.......

; ----------------------------------------------------------------------
; DATOS e18_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb389..0xb393  (10 bytes)
DATA_e18_dib3_5:
	defb 00ah,0ffh,03dh,03eh,002h,003h,006h,007h,00eh,00fh	; b389  ..=>......

; ----------------------------------------------------------------------
; DATOS e18_dib3_6: la lista 6 de la dib3, hasta 0xFF
;   0xb393..0xb39d  (10 bytes)
DATA_e18_dib3_6:
	defb 00ah,0ffh,03dh,03eh,002h,040h,006h,007h,00eh,00fh	; b393  ..=>.@....

; ----------------------------------------------------------------------
; DATOS e18_dib3_7: la lista 7 de la dib3, hasta 0xFF
;   0xb39d..0xb3a7  (10 bytes)
DATA_e18_dib3_7:
	defb 00ah,0ffh,03dh,03eh,03fh,040h,006h,007h,00eh,00fh	; b39d  ..=>?@....

; ----------------------------------------------------------------------
; DATOS e18_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb3a7..0xb600  (601 bytes)
DATA_e18_dib4:
	defb 0ffh,0b0h,0b3h,0c3h,0b3h,0cah,0b3h,0cbh,0b3h,000h,004h,0feh,004h,015h,005h,0feh	; b3a7  ................
	defb 004h,01ah,006h,0feh,00ah,01ah,007h,0feh,00ah,015h,007h,0ffh,002h,002h,0feh,038h	; b3b7  ...............8
	defb 028h,002h,0ffh,0ffh,003h,003h,0feh,038h,038h,003h,0ffh,000h,000h,000h,000h,000h	; b3c7  (......88.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b407  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b417  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b427  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b437  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b447  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b457  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b467  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b477  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b487  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b497  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b507  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b517  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b527  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b537  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b547  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b557  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b567  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b577  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b587  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b597  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f7  .........
