; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d1_51 (se ejecuta en 0xAE00)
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
	defb 020h,00fh,0aeh,000h,000h,021h,0afh,021h,094h,0aeh,000h,000h,08ch,0b1h,000h	; ae00   ....!.!.......

; ----------------------------------------------------------------------
; DATOS e20_lista: la lista del enemigo 0x20: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae0f..0xae1b  (12 bytes)
DATA_e20_lista:
	defb 01bh,0aeh,084h,0aeh,089h,0aeh,08ah,0aeh,08dh,0aeh,092h,0aeh	; ae0f  ............

; ----------------------------------------------------------------------
; DATOS e20_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae1b..0xae84  (105 bytes)
DATA_e20_partes:
	defb 00dh,000h,000h,000h,029h,000h,0f0h,000h,02ah,02ah,000h,000h,000h,000h,0f0h,000h	; ae1b  ....)...**......
	defb 000h,015h,000h,000h,000h,000h,0f0h,000h,000h,02ah,000h,000h,000h,000h,0f0h,000h	; ae2b  .........*......
	defb 000h,000h,000h,058h,000h,000h,0ffh,000h,000h,000h,000h,044h,000h,021h,0ffh,000h	; ae3b  ...X.......D.!..
	defb 000h,000h,000h,000h,000h,064h,0f0h,000h,000h,000h,009h,000h,000h,021h,0a0h,000h	; ae4b  .....d.......!..
	defb 000h,000h,000h,036h,000h,000h,0ffh,000h,000h,000h,01fh,000h,000h,000h,0a0h,000h	; ae5b  ...6............
	defb 000h,000h,012h,000h,000h,000h,0a0h,000h,000h,000h,01fh,000h,000h,000h,0a0h,000h	; ae6b  ................
	defb 000h,000h,000h,000h,000h,000h,0f0h,000h,000h	; ae7b  .........

; ----------------------------------------------------------------------
; DATOS e20_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae84..0xae89  (5 bytes)
DATA_e20_lista1:
	defb 019h,01ah,016h,019h,031h	; ae84

; ----------------------------------------------------------------------
; DATOS e20_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae89..0xae8a  (1 bytes)
DATA_e20_lista2:
	defb 02ah	; ae89

; ----------------------------------------------------------------------
; DATOS e20_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae8a..0xae8d  (3 bytes)
DATA_e20_lista3:
	defb 0ffh,0ffh,0ffh	; ae8a

; ----------------------------------------------------------------------
; DATOS e20_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae8d..0xae92  (5 bytes)
DATA_e20_lista4:
	defb 001h,000h,000h,093h,0aeh	; ae8d

; ======================================================================
; CODIGO 0xae92..0xae94  (2 bytes)
; ======================================================================


e20_herido:		; La palabra 5 del enemigo 0x20: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae92   ; nada: la rutina esta vacia
e20_parte_0:		; Al enemigo 0x20 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae93   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e21_lista: la lista del enemigo 0x21: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae94..0xaea0  (12 bytes)
DATA_e21_lista:
	defb 0a0h,0aeh,011h,0afh,016h,0afh,017h,0afh,01ah,0afh,01fh,0afh	; ae94  ............

; ----------------------------------------------------------------------
; DATOS e21_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaea0..0xaf11  (113 bytes)
DATA_e21_partes:
	defb 00eh,000h,000h,03ah,02ah,000h,0ach,000h,000h,03bh,000h,000h,000h,000h,0ach,000h	; aea0  ...:*...........
	defb 000h,03bh,000h,000h,000h,000h,0ach,000h,000h,000h,000h,06bh,000h,000h,0ach,000h	; aeb0  ...........k....
	defb 000h,046h,000h,000h,000h,000h,0ach,000h,000h,000h,000h,000h,000h,000h,0ach,000h	; aec0  .F..............
	defb 02bh,000h,000h,062h,000h,000h,0ach,000h,000h,000h,014h,000h,000h,000h,073h,000h	; aed0  +..b..........s.
	defb 000h,000h,028h,000h,000h,000h,073h,000h,000h,000h,000h,000h,000h,060h,0ach,000h	; aee0  ..(...s......`..
	defb 000h,000h,000h,000h,000h,018h,0ach,000h,000h,000h,014h,000h,000h,000h,073h,000h	; aef0  ..............s.
	defb 000h,000h,014h,000h,000h,000h,073h,000h,000h,000h,000h,000h,000h,000h,0ach,000h	; af00  ......s.........
	defb 000h	; af10

; ----------------------------------------------------------------------
; DATOS e21_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf11..0xaf16  (5 bytes)
DATA_e21_lista1:
	defb 017h,01ch,017h,01eh,03ah	; af11

; ----------------------------------------------------------------------
; DATOS e21_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf16..0xaf17  (1 bytes)
DATA_e21_lista2:
	defb 02bh	; af16

; ----------------------------------------------------------------------
; DATOS e21_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf17..0xaf1a  (3 bytes)
DATA_e21_lista3:
	defb 0ffh,0ffh,0ffh	; af17

; ----------------------------------------------------------------------
; DATOS e21_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf1a..0xaf1f  (5 bytes)
DATA_e21_lista4:
	defb 001h,000h,000h,020h,0afh	; af1a

; ======================================================================
; CODIGO 0xaf1f..0xaf21  (2 bytes)
; ======================================================================


e21_herido:		; La palabra 5 del enemigo 0x21: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af1f   ; nada: la rutina esta vacia
e21_parte_0:		; Al enemigo 0x21 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af20   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e20_dibujo: el dibujo del enemigo 0x20: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf21..0xafa9  (136 bytes)
DATA_e20_dibujo:
	defb 0a9h,0afh,01dh,0b0h,091h,0b0h,0b1h,0b0h,042h,0b1h,068h,0b1h,006h,006h,005h,001h	; af21  ........B.h.....
	defb 000h,000h,010h,00dh,005h,004h,006h,007h,009h,006h,000h,000h,001h,000h,002h,000h	; af31  ................
	defb 000h,000h,003h,003h,004h,005h,008h,000h,003h,006h,007h,007h,008h,000h,009h,00ah	; af41  ................
	defb 00bh,00ch,008h,000h,009h,00ah,00bh,00ch,000h,000h,009h,00ah,000h,00ch,000h,000h	; af51  ................
	defb 001h,000h,002h,005h,000h,000h,003h,003h,024h,005h,008h,000h,003h,006h,027h,007h	; af61  ........$.....'.
	defb 008h,00dh,009h,00ah,02bh,00ch,008h,00dh,009h,00ah,00bh,00ch,008h,00dh,009h,00ah	; af71  ....+...........
	defb 000h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af81  ................
	defb 000h,000h,00dh,00dh,00dh,000h,000h,000h,00dh,00dh,00dh,000h,000h,000h,00dh,00dh	; af91  ................
	defb 00dh,000h,000h,000h,000h,000h,000h,000h	; afa1  ........

; ----------------------------------------------------------------------
; DATOS e20_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xafa9..0xb01d  (116 bytes)
DATA_e20_dib0:
	defb 034h,000h,037h,038h,035h,036h,039h,03ah,03bh,03ch,045h,046h,03dh,03eh,047h,048h	; afa9  4.78569:.<EF=>GH
	defb 04fh,050h,056h,057h,03fh,040h,049h,04ah,000h,000h,000h,000h,041h,042h,04bh,04ch	; afb9  OPVW?@IJ....ABKL
	defb 051h,052h,058h,059h,085h,086h,08ch,08dh,087h,088h,08eh,08fh,043h,044h,04dh,04eh	; afc9  QRXY........CDMN
	defb 089h,08ah,090h,091h,099h,09ah,0a2h,0a3h,0a9h,0aah,000h,000h,05eh,05fh,063h,064h	; afd9  ............^_cd
	defb 06bh,06ch,071h,072h,079h,07ah,07fh,080h,060h,061h,065h,066h,06dh,06eh,073h,074h	; afe9  klqryz..`aefmnst
	defb 07bh,07ch,081h,082h,095h,096h,09eh,09fh,0a5h,0a6h,0ach,0adh,097h,098h,0a0h,0a1h	; aff9  {|..............
	defb 0a7h,0a8h,0aeh,0afh,07dh,07eh,083h,084h,000h,000h,000h,000h,000h,000h,000h,000h	; b009  ....}~..........
	defb 000h,000h,000h,000h	; b019

; ----------------------------------------------------------------------
; DATOS e20_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb01d..0xb091  (116 bytes)
DATA_e20_dib1:
	defb 000h,000h,000h,0c1h,000h,000h,0c2h,0c3h,0c4h,0c5h,0c9h,0cah,0c6h,000h,0cbh,0cch	; b01d  ................
	defb 0d1h,0d2h,0d9h,0dah,03fh,040h,049h,04ah,000h,000h,000h,000h,000h,000h,0cdh,0ceh	; b02d  ....?@IJ........
	defb 0d3h,0d4h,000h,0dbh,085h,086h,08ch,08dh,0d5h,0d6h,0dch,0ddh,0c7h,0c8h,0cfh,0d0h	; b03d  ................
	defb 0d7h,0d8h,0deh,0dfh,0e6h,0e7h,0ech,0edh,000h,000h,000h,000h,0e0h,0e1h,0e8h,0e9h	; b04d  ................
	defb 0eeh,0efh,0f6h,0f7h,000h,000h,000h,000h,0e2h,0e3h,000h,0eah,0f0h,0f1h,0f8h,0f9h	; b05d  ................
	defb 0fch,0fdh,000h,000h,095h,096h,09eh,09fh,0f2h,0f3h,000h,000h,0e4h,0e5h,0ebh,000h	; b06d  ................
	defb 0f4h,0f5h,0fah,0fbh,0feh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b07d  ................
	defb 000h,000h,000h,000h	; b08d

; ----------------------------------------------------------------------
; DATOS e20_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb091..0xb0b1  (32 bytes)
DATA_e20_dib2:
	defb 001h,000h,001h,002h,003h,002h,001h,0ffh,09fh,0b0h,0a5h,0b0h,0abh,0b0h,004h,0ffh	; b091  ................
	defb 03fh,040h,0bbh,0bch,004h,0ffh,03fh,040h,0bdh,0beh,004h,0ffh,03fh,040h,0bfh,0c0h	; b0a1  ?@....?@....?@..

; ----------------------------------------------------------------------
; DATOS e20_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0b1..0xb0bd  (12 bytes)
DATA_e20_dib3:
	defb 0bdh,0b0h,0d8h,0b0h,0efh,0b0h,006h,0b1h,01dh,0b1h,034h,0b1h	; b0b1  ..........4.

; ----------------------------------------------------------------------
; DATOS e20_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb0bd..0xb0d8  (27 bytes)
DATA_e20_dib3_1:
	defb 009h,00dh,0ffh,093h,094h,09ch,09dh,000h,000h,000h,000h,000h,000h,000h,000h,08bh	; b0bd  ................
	defb 000h,092h,000h,09bh,000h,0a4h,000h,0abh,000h,0b0h,000h	; b0cd  ...........

; ----------------------------------------------------------------------
; DATOS e20_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb0d8..0xb0ef  (23 bytes)
DATA_e20_dib3_2:
	defb 005h,00dh,0ffh,000h,000h,000h,000h,0b3h,0b4h,0b7h,0b8h,08bh,000h,092h,000h,09bh	; b0d8  ................
	defb 000h,0a4h,000h,0abh,000h,0b0h,000h	; b0e8

; ----------------------------------------------------------------------
; DATOS e20_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb0ef..0xb106  (23 bytes)
DATA_e20_dib3_3:
	defb 005h,00dh,0ffh,000h,000h,0b1h,0b2h,0b5h,0b6h,0b7h,0b8h,08bh,000h,092h,000h,09bh	; b0ef  ................
	defb 000h,0a4h,000h,0abh,000h,0b0h,000h	; b0ff

; ----------------------------------------------------------------------
; DATOS e20_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb106..0xb11d  (23 bytes)
DATA_e20_dib3_4:
	defb 005h,00dh,0ffh,000h,000h,0b1h,0b2h,0b5h,0b6h,0b9h,0bah,08bh,000h,092h,000h,09bh	; b106  ................
	defb 000h,0a4h,000h,0abh,000h,0b0h,000h	; b116

; ----------------------------------------------------------------------
; DATOS e20_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb11d..0xb134  (23 bytes)
DATA_e20_dib3_5:
	defb 005h,00dh,0ffh,000h,000h,000h,000h,0b3h,0b4h,0b9h,0bah,08bh,000h,092h,000h,09bh	; b11d  ................
	defb 000h,0a4h,000h,0abh,000h,0b0h,000h	; b12d

; ----------------------------------------------------------------------
; DATOS e20_dib3_6: la lista 6 de la dib3, hasta 0xFF
;   0xb134..0xb142  (14 bytes)
DATA_e20_dib3_6:
	defb 00dh,0ffh,08bh,000h,092h,000h,09bh,000h,0a4h,000h,0abh,000h,0b0h,000h	; b134  ..............

; ----------------------------------------------------------------------
; DATOS e20_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb142..0xb18c  (74 bytes)
DATA_e20_dib4:
	defb 00dh,0ffh,053h,054h,05ah,05bh,054h,054h,05ch,05bh,054h,055h,05ch,05dh,05ah,05ch	; b142  ..STZ[TT\[TU\]Z\
	defb 067h,068h,062h,05ch,05ch,062h,05ch,05dh,069h,06ah,05ah,06fh,075h,076h,070h,070h	; b152  ghb\\b\]ijZouvpp
	defb 077h,077h,06fh,05dh,076h,078h,070h,0b1h,07bh,0b1h,082h,0b1h,08bh,0b1h,002h,002h	; b162  wwo]vxp.{.......
	defb 003h,003h,004h,0feh,019h,038h,004h,005h,0ffh,006h,006h,0feh,029h,01ah,006h,0ffh	; b172  .....8......)...
	defb 001h,001h,001h,0feh,038h,008h,001h,006h,0ffh,0ffh	; b182  ....8.....

; ----------------------------------------------------------------------
; DATOS e21_dibujo: el dibujo del enemigo 0x21: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb18c..0xb226  (154 bytes)
DATA_e21_dibujo:
	defb 026h,0b2h,0b6h,0b2h,046h,0b3h,049h,0b3h,0a7h,0b3h,0d9h,0b3h,007h,006h,00bh,001h	; b18c  &...F.I.........
	defb 001h,000h,000h,00eh,001h,005h,004h,007h,007h,006h,000h,000h,001h,000h,003h,003h	; b19c  ................
	defb 003h,000h,001h,002h,004h,003h,006h,000h,001h,005h,005h,006h,006h,000h,001h,007h	; b1ac  ................
	defb 007h,008h,008h,000h,001h,009h,00ah,00ch,008h,000h,001h,009h,00bh,00ch,00dh,000h	; b1bc  ................
	defb 000h,009h,000h,000h,00dh,000h,001h,002h,003h,003h,003h,000h,001h,002h,004h,003h	; b1cc  ................
	defb 006h,000h,001h,005h,005h,006h,006h,00eh,001h,007h,007h,008h,008h,00eh,001h,009h	; b1dc  ................
	defb 00ah,00ch,008h,00eh,001h,009h,00bh,00ch,00dh,00eh,000h,009h,000h,000h,00dh,000h	; b1ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,00eh	; b1fc  ................
	defb 00eh,000h,000h,000h,00eh,00eh,00eh,000h,000h,000h,00eh,00eh,00eh,000h,000h,000h	; b20c  ................
	defb 00eh,00eh,00eh,000h,000h,000h,000h,000h,000h,000h	; b21c  ..........

; ----------------------------------------------------------------------
; DATOS e21_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb226..0xb2b6  (144 bytes)
DATA_e21_dib0:
	defb 00fh,010h,016h,017h,01fh,020h,029h,02ah,033h,034h,03ah,03bh,043h,044h,048h,049h	; b226  ..... )*34:.CDHI
	defb 04fh,050h,053h,054h,05bh,05ch,061h,062h,000h,000h,018h,019h,021h,022h,02bh,02ch	; b236  OPST[\ab....!"+,
	defb 011h,012h,01ah,01bh,013h,014h,01ch,01dh,015h,000h,01eh,000h,025h,026h,02fh,030h	; b246  ............%&/0
	defb 023h,024h,02dh,02eh,035h,036h,03ch,03dh,06fh,070h,075h,076h,027h,028h,031h,032h	; b256  #$-.56<=opuv'(12
	defb 071h,072h,077h,078h,073h,000h,079h,000h,045h,046h,04ah,04bh,07ch,07dh,084h,085h	; b266  qrwxs.y.EFJK|}..
	defb 07eh,07fh,086h,087h,080h,000h,088h,089h,091h,092h,09ah,09bh,051h,052h,055h,056h	; b276  ~...........QRUV
	defb 05dh,05eh,063h,064h,069h,06ah,000h,000h,08dh,08eh,096h,097h,09dh,09eh,0a3h,0a4h	; b286  ]^cdij..........
	defb 08fh,090h,098h,099h,09fh,0a0h,0a5h,0a6h,0a1h,000h,0a7h,000h,06bh,06ch,06dh,06eh	; b296  ............klmn
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a6  ................

; ----------------------------------------------------------------------
; DATOS e21_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb2b6..0xb346  (144 bytes)
DATA_e21_dib1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d4h,0dbh,0dch	; b2b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0b3h,0b9h,0bah,0bfh,0c0h	; b2c6  ................
	defb 000h,0b0h,0b4h,0b5h,0b1h,0b2h,0b6h,0b7h,000h,000h,0b8h,000h,0bdh,0beh,0c3h,0c4h	; b2d6  ................
	defb 0bbh,0bch,0c1h,0c2h,0c7h,0c8h,0ceh,0cfh,0c9h,0cah,0d0h,0d1h,000h,000h,0c5h,0c6h	; b2e6  ................
	defb 0cbh,0cch,0d2h,0d3h,0cdh,000h,000h,000h,0d5h,0d6h,0ddh,0deh,0d7h,0d8h,0dfh,0e0h	; b2f6  ................
	defb 0d9h,0dah,0e1h,0e2h,000h,000h,0e3h,000h,0eah,0ebh,000h,000h,0e4h,0e5h,0ech,0edh	; b306  ................
	defb 0f2h,0f3h,000h,0f8h,0fbh,0fch,000h,000h,0e6h,0e7h,0eeh,0efh,0f4h,0f5h,000h,000h	; b316  ................
	defb 0e8h,0e9h,0f0h,0f1h,0f6h,0f7h,000h,0f9h,000h,000h,0fah,000h,0fdh,0feh,000h,0ffh	; b326  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b336  ................

; ----------------------------------------------------------------------
; DATOS e21_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb346..0xb349  (3 bytes)
DATA_e21_dib2:
	defb 000h,000h,0ffh	; b346

; ----------------------------------------------------------------------
; DATOS e21_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb349..0xb34f  (6 bytes)
DATA_e21_dib3:
	defb 04fh,0b3h,06ah,0b3h,095h,0b3h	; b349

; ----------------------------------------------------------------------
; DATOS e21_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb34f..0xb36a  (27 bytes)
DATA_e21_dib3_1:
	defb 00eh,007h,0ffh,074h,000h,07ah,000h,081h,000h,08ah,000h,093h,000h,09ch,000h,0a2h	; b34f  ...t.z..........
	defb 000h,0a8h,000h,045h,0a9h,04ah,0ach,0aah,0abh,0adh,0aeh	; b35f  ...E.J.....

; ----------------------------------------------------------------------
; DATOS e21_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb36a..0xb395  (43 bytes)
DATA_e21_dib3_2:
	defb 00eh,001h,0ffh,074h,000h,07ah,000h,081h,000h,08ah,000h,093h,000h,09ch,000h,0a2h	; b36a  ...t.z..........
	defb 000h,0a8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37a  ................
	defb 07bh,082h,083h,08bh,08ch,094h,095h,000h,000h,000h,000h	; b38a  {..........

; ----------------------------------------------------------------------
; DATOS e21_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb395..0xb3a7  (18 bytes)
DATA_e21_dib3_3:
	defb 00eh,0ffh,074h,000h,07ah,000h,081h,000h,08ah,000h,093h,000h,09ch,000h,0a2h,000h	; b395  ..t.z...........
	defb 0a8h,000h	; b3a5

; ----------------------------------------------------------------------
; DATOS e21_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb3a7..0xb600  (601 bytes)
DATA_e21_dib4:
	defb 00eh,0ffh,037h,038h,03eh,03fh,038h,038h,040h,03fh,038h,039h,041h,042h,047h,041h	; b3a7  ..78>?88@?89ABGA
	defb 04ch,04dh,03fh,041h,04dh,04dh,03fh,042h,04dh,04eh,03eh,03fh,057h,058h,040h,03fh	; b3b7  LM?AMM?BMN>?WX@?
	defb 03fh,040h,03fh,042h,059h,05ah,03eh,05fh,065h,066h,060h,060h,067h,067h,05fh,042h	; b3c7  ?@?BYZ>_ef``gg_B
	defb 066h,068h,0e1h,0b3h,0eah,0b3h,0f2h,0b3h,0fbh,0b3h,002h,002h,002h,0feh,048h,008h	; b3d7  fh............H.
	defb 002h,002h,0ffh,003h,003h,003h,0feh,016h,029h,003h,0ffh,001h,001h,001h,0feh,037h	; b3e7  ........)......7
	defb 022h,001h,001h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f7  "...............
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
