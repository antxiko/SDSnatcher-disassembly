; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_99 (se ejecuta en 0xAE00)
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
	defb 013h,02dh,0aeh,000h,000h,024h,0afh,028h,0b2h,0aeh,016h,0aeh,020h,0b1h,044h,02dh	; ae00  .-...$.(.... .D-
	defb 0aeh,000h,000h,024h,0afh,000h	; ae10

; ----------------------------------------------------------------------
; DATOS e28_sucesos: los sucesos del enemigo 0x28: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae16..0xae1a  (4 bytes)
DATA_e28_sucesos:
	defb 004h,01ah,0aeh,0ffh	; ae16

; ======================================================================
; CODIGO 0xae1a..0xae2d  (19 bytes)
; ======================================================================


e28_suceso_4:		; El suceso 4 del enemigo 0x28 (pagina1_d1 0x7F83 ficha_bc, lista 0xAE16)
	ld a,(ix+018h)		;ae1a   ; +18 del enemigo...
	inc a			;ae1d   ; ...+ 1...
	ld (ix+018h),a		;ae1e   ; ...guardado
	cp 003h		;ae21   ; menos de 3 veces?
	ret c			;ae23   ; si: nada mas
	ld (ix+001h),000h		;ae24   ; a la tercera, el enemigo se va: +1 = 0...
	ld (ix+000h),000h		;ae28   ; ...y +0 = 0
	ret			;ae2c   ; vuelve

; ----------------------------------------------------------------------
; DATOS e13_lista: la lista del enemigo 0x13: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae2d..0xae39  (12 bytes)
DATA_e13_lista:
	defb 039h,0aeh,0a2h,0aeh,0a7h,0aeh,0a8h,0aeh,0abh,0aeh,0b0h,0aeh	; ae2d  9...........

; ----------------------------------------------------------------------
; DATOS e13_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae39..0xaea2  (105 bytes)
DATA_e13_partes:
	defb 00dh,000h,000h,000h,07ch,000h,0ffh,000h,000h,000h,000h,040h,000h,000h,0ffh,000h	; ae39  ....|......@....
	defb 000h,000h,029h,000h,000h,000h,0eeh,000h,000h,000h,000h,000h,000h,03eh,0ffh,000h	; ae49  ..)..........>..
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,032h,0ffh,000h	; ae59  .............2..
	defb 000h,000h,000h,000h,000h,032h,0ffh,000h,000h,000h,000h,040h,000h,000h,0ffh,000h	; ae69  .....2.....@....
	defb 000h,000h,029h,000h,000h,000h,0eeh,000h,000h,000h,000h,00eh,000h,000h,0ffh,000h	; ae79  ..).............
	defb 000h,000h,029h,000h,000h,000h,0eeh,000h,000h,000h,029h,000h,000h,000h,0eeh,000h	; ae89  ..).......).....
	defb 000h,0ffh,000h,000h,000h,023h,000h,000h,000h	; ae99  .....#...

; ----------------------------------------------------------------------
; DATOS e13_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaea2..0xaea7  (5 bytes)
DATA_e13_lista1:
	defb 026h,026h,026h,013h,025h	; aea2

; ----------------------------------------------------------------------
; DATOS e13_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaea7..0xaea8  (1 bytes)
DATA_e13_lista2:
	defb 03ch	; aea7

; ----------------------------------------------------------------------
; DATOS e13_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaea8..0xaeab  (3 bytes)
DATA_e13_lista3:
	defb 000h,000h,000h	; aea8

; ----------------------------------------------------------------------
; DATOS e13_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaeab..0xaeb0  (5 bytes)
DATA_e13_lista4:
	defb 001h,000h,000h,0b1h,0aeh	; aeab

; ======================================================================
; CODIGO 0xaeb0..0xaeb2  (2 bytes)
; ======================================================================


e13_herido:		; La palabra 5 del enemigo 0x13: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aeb0   ; nada: la rutina esta vacia
e13_parte_0:		; Al enemigo 0x13 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aeb1   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e28_lista: la lista del enemigo 0x28: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaeb2..0xaebe  (12 bytes)
DATA_e28_lista:
	defb 0beh,0aeh,007h,0afh,00ch,0afh,00dh,0afh,010h,0afh,015h,0afh	; aeb2  ............

; ----------------------------------------------------------------------
; DATOS e28_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaebe..0xaf07  (73 bytes)
DATA_e28_partes:
	defb 009h,000h,000h,000h,00ah,019h,069h,000h,000h,000h,000h,000h,000h,019h,054h,000h	; aebe  ......i.......T.
	defb 000h,012h,000h,000h,000h,00bh,03fh,000h,000h,012h,000h,000h,000h,00bh,03fh,000h	; aece  ......?.......?.
	defb 000h,005h,000h,000h,000h,000h,05fh,000h,000h,000h,000h,02bh,000h,000h,069h,000h	; aede  ......_....+..i.
	defb 000h,005h,000h,000h,000h,000h,064h,000h,000h,000h,014h,000h,000h,000h,046h,000h	; aeee  ......d.......F.
	defb 000h,000h,014h,000h,000h,000h,047h,000h,000h	; aefe  ......G..

; ----------------------------------------------------------------------
; DATOS e28_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf07..0xaf0c  (5 bytes)
DATA_e28_lista1:
	defb 00bh,00dh,00ah,00dh,019h	; af07

; ----------------------------------------------------------------------
; DATOS e28_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf0c..0xaf0d  (1 bytes)
DATA_e28_lista2:
	defb 014h	; af0c

; ----------------------------------------------------------------------
; DATOS e28_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf0d..0xaf10  (3 bytes)
DATA_e28_lista3:
	defb 0ffh,0ffh,080h	; af0d

; ----------------------------------------------------------------------
; DATOS e28_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf10..0xaf15  (5 bytes)
DATA_e28_lista4:
	defb 001h,0ffh,0ffh,015h,0afh	; af10

; ======================================================================
; CODIGO 0xaf15..0xaf24  (15 bytes)
; ======================================================================


e28_parte_0:		; Al enemigo 0x28 le dan en una parte de la mascara 0xFFFF (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ld a,001h		;af15   ; 0xC2BB = 1: se acaba el combate (pagina1_d1 0x4379)
	ld (0c2bbh),a		;af17
	set 6,(iy+01ch)		;af1a   ; el bit 6 de +1C del enemigo
	ld a,028h		;af1e   ; 0xC2A7 = 0x28 (lo que pasa al acabar)
	ld (0c2a7h),a		;af20
	ret			;af23   ; vuelve

; ----------------------------------------------------------------------
; DATOS e13_dibujo: el dibujo del enemigo 0x13: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf24..0xaf88  (100 bytes)
DATA_e13_dibujo:
	defb 088h,0afh,0f8h,0afh,068h,0b0h,06bh,0b0h,0dbh,0b0h,0dch,0b0h,006h,006h,006h,000h	; af24  ....h.k.........
	defb 000h,000h,001h,00ch,002h,004h,008h,004h,00ah,00ah,008h,004h,001h,002h,004h,004h	; af34  ................
	defb 008h,00ah,001h,002h,005h,005h,008h,00ah,001h,003h,006h,006h,009h,00ah,001h,003h	; af44  ................
	defb 007h,007h,009h,00ah,000h,00bh,000h,000h,00ch,000h,000h,00bh,000h,000h,00ch,000h	; af54  ................
	defb 001h,022h,004h,004h,028h,00ah,001h,002h,025h,025h,008h,00ah,001h,003h,026h,026h	; af64  ."..(...%%....&&
	defb 009h,00ah,001h,003h,007h,007h,009h,00ah,000h,00bh,000h,000h,00ch,000h,000h,00bh	; af74  ................
	defb 000h,000h,00ch,000h	; af84

; ----------------------------------------------------------------------
; DATOS e13_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xaf88..0xaff8  (112 bytes)
DATA_e13_dib0:
	defb 000h,021h,000h,029h,000h,033h,000h,03dh,047h,048h,051h,052h,05dh,05eh,069h,000h	; af88  .!.).3.=GHQR]^i.
	defb 022h,023h,02ah,02bh,034h,035h,03eh,03fh,000h,049h,053h,054h,05fh,060h,06ah,06bh	; af98  "#*+45>?.IST_`jk
	defb 024h,000h,02ch,02dh,000h,025h,02eh,02fh,036h,037h,040h,041h,038h,039h,042h,043h	; afa8  $.,-.%./67@A89BC
	defb 04ah,04bh,055h,056h,04ch,04dh,057h,058h,061h,062h,000h,06ch,063h,064h,06dh,000h	; afb8  JKUVLMWXab.lcdm.
	defb 026h,027h,030h,031h,03ah,03bh,044h,045h,04eh,000h,059h,05ah,065h,066h,06eh,06fh	; afc8  &'01:.DEN.YZefno
	defb 028h,000h,032h,000h,03ch,000h,046h,000h,04fh,050h,05bh,05ch,067h,068h,070h,071h	; afd8  (.2.<.F.OP[\ghpq
	defb 072h,073h,076h,077h,07ah,07bh,07eh,07fh,074h,075h,078h,079h,07ch,07dh,080h,081h	; afe8  rsvwz{~.tuxy|}..

; ----------------------------------------------------------------------
; DATOS e13_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xaff8..0xb068  (112 bytes)
DATA_e13_dib1:
	defb 000h,09ah,000h,09eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aff8  ................
	defb 022h,023h,02ah,02bh,0a4h,0a5h,000h,0a9h,000h,0ach,0aeh,0afh,0b2h,0b3h,0bah,0bbh	; b008  "#*+............
	defb 09bh,000h,09fh,0a0h,000h,09ch,0a1h,0a2h,036h,037h,040h,041h,038h,039h,042h,043h	; b018  ........67@A89BC
	defb 04ah,04bh,055h,056h,04ch,04dh,057h,058h,0b4h,0b5h,000h,0bch,0b6h,0b7h,0bdh,000h	; b028  JKUVLMWX........
	defb 026h,027h,030h,031h,0a6h,0a7h,0aah,000h,0adh,000h,0b0h,0b1h,0b8h,0b9h,0beh,0bfh	; b038  &'01............
	defb 09dh,000h,0a3h,000h,0a8h,000h,0abh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b048  ................
	defb 0c0h,0c1h,0c4h,0c5h,0c8h,0c9h,0cch,000h,0c2h,0c3h,0c6h,0c7h,0cah,0cbh,000h,0cdh	; b058  ................

; ----------------------------------------------------------------------
; DATOS e13_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb068..0xb06b  (3 bytes)
DATA_e13_dib2:
	defb 000h,000h,0ffh	; b068

; ----------------------------------------------------------------------
; DATOS e13_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb06b..0xb07b  (16 bytes)
DATA_e13_dib3:
	defb 07bh,0b0h,08fh,0b0h,099h,0b0h,0adh,0b0h,0b7h,0b0h,0c9h,0b0h,085h,0b0h,0a3h,0b0h	; b06b  {...............

; ----------------------------------------------------------------------
; DATOS e13_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb07b..0xb085  (10 bytes)
DATA_e13_dib3_1:
	defb 002h,0ffh,08ah,08bh,08eh,08fh,092h,093h,03eh,03fh	; b07b  ........>?

; ----------------------------------------------------------------------
; DATOS e13_dib3_7: la lista 7 de la dib3, hasta 0xFF
;   0xb085..0xb08f  (10 bytes)
DATA_e13_dib3_7:
	defb 002h,0ffh,096h,08bh,08eh,08fh,092h,093h,03eh,03fh	; b085  ........>?

; ----------------------------------------------------------------------
; DATOS e13_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb08f..0xb099  (10 bytes)
DATA_e13_dib3_2:
	defb 002h,0ffh,096h,08bh,098h,08fh,092h,093h,03eh,03fh	; b08f  ........>?

; ----------------------------------------------------------------------
; DATOS e13_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb099..0xb0a3  (10 bytes)
DATA_e13_dib3_3:
	defb 008h,0ffh,08ch,08dh,090h,091h,094h,095h,044h,045h	; b099  ........DE

; ----------------------------------------------------------------------
; DATOS e13_dib3_8: la lista 8 de la dib3, hasta 0xFF
;   0xb0a3..0xb0ad  (10 bytes)
DATA_e13_dib3_8:
	defb 008h,0ffh,08ch,097h,090h,091h,094h,095h,044h,045h	; b0a3  ........DE

; ----------------------------------------------------------------------
; DATOS e13_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb0ad..0xb0b7  (10 bytes)
DATA_e13_dib3_4:
	defb 008h,0ffh,08ch,097h,090h,099h,094h,095h,044h,045h	; b0ad  ........DE

; ----------------------------------------------------------------------
; DATOS e13_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb0b7..0xb0c9  (18 bytes)
DATA_e13_dib3_5:
	defb 00ah,0ffh,028h,000h,032h,000h,03ch,000h,046h,000h,082h,083h,084h,085h,000h,000h	; b0b7  ..(.2.<.F.......
	defb 000h,000h	; b0c7

; ----------------------------------------------------------------------
; DATOS e13_dib3_6: la lista 6 de la dib3, hasta 0xFF
;   0xb0c9..0xb0db  (18 bytes)
DATA_e13_dib3_6:
	defb 00ah,0ffh,028h,000h,032h,000h,03ch,000h,046h,000h,086h,087h,088h,089h,000h,000h	; b0c9  ..(.2.<.F.......
	defb 000h,000h	; b0d9

; ----------------------------------------------------------------------
; DATOS e13_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb0db..0xb120  (69 bytes)
DATA_e13_dib4:
	defb 0ffh,0e4h,0b0h,0f1h,0b0h,0feh,0b0h,019h,0b1h,001h,001h,007h,0feh,005h,012h,007h	; b0db  ................
	defb 002h,0feh,00ch,012h,002h,0ffh,003h,003h,008h,0feh,005h,04ch,008h,004h,0feh,00ch	; b0eb  ...........L....
	defb 04ch,004h,0ffh,005h,005h,0feh,022h,058h,006h,005h,005h,0feh,022h,058h,006h,005h	; b0fb  L....."X...."X..
	defb 005h,0feh,022h,058h,006h,005h,005h,0feh,022h,058h,006h,006h,000h,0ffh,003h,003h	; b10b  .."X...."X......
	defb 008h,0feh,005h,04ch,0ffh	; b11b

; ----------------------------------------------------------------------
; DATOS e28_dibujo: el dibujo del enemigo 0x28: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb120..0xb16c  (76 bytes)
DATA_e28_dibujo:
	defb 06ch,0b1h,0b4h,0b1h,0fch,0b1h,0ffh,0b1h,00bh,0b2h,00ch,0b2h,006h,004h,007h,000h	; b120  l...............
	defb 001h,000h,000h,009h,006h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b130  ................
	defb 000h,002h,002h,000h,000h,003h,004h,000h,005h,006h,006h,007h,000h,008h,009h,000h	; b140  ................
	defb 000h,008h,009h,000h,000h,001h,001h,000h,002h,002h,002h,002h,003h,003h,004h,004h	; b150  ................
	defb 005h,006h,006h,007h,000h,008h,009h,000h,000h,008h,009h,000h	; b160  ............

; ----------------------------------------------------------------------
; DATOS e28_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb16c..0xb1b4  (72 bytes)
DATA_e28_dib0:
	defb 000h,000h,07ah,001h,000h,000h,002h,003h,000h,004h,000h,00ah,005h,006h,00bh,00ch	; b16c  ..z.............
	defb 007h,008h,00dh,00eh,009h,000h,00fh,000h,000h,010h,000h,016h,011h,012h,017h,018h	; b17c  ................
	defb 013h,014h,019h,01ah,015h,000h,01bh,000h,01ch,01dh,024h,025h,01eh,01fh,026h,027h	; b18c  ..........$%..&'
	defb 020h,021h,028h,029h,022h,023h,02ah,02bh,02ch,02dh,030h,031h,034h,035h,000h,000h	; b19c   !()"#*+,-0145..
	defb 02eh,02fh,032h,033h,036h,037h,038h,039h	; b1ac  ./236789

; ----------------------------------------------------------------------
; DATOS e28_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb1b4..0xb1fc  (72 bytes)
DATA_e28_dib1:
	defb 000h,000h,000h,046h,000h,000h,047h,000h,000h,048h,000h,04eh,049h,04ah,04fh,050h	; b1b4  ...F..G..H.NIJOP
	defb 04bh,04ch,051h,052h,04dh,000h,053h,000h,000h,000h,000h,000h,054h,055h,059h,05ah	; b1c4  KLQRM.S.....TUYZ
	defb 056h,057h,05bh,05ch,058h,000h,000h,000h,05dh,05eh,065h,066h,05fh,060h,067h,068h	; b1d4  VW[\X...]^ef_`gh
	defb 061h,062h,069h,06ah,063h,064h,06bh,06ch,06dh,06eh,071h,072h,075h,076h,000h,000h	; b1e4  abijcdklmnqruv..
	defb 06fh,070h,073h,074h,077h,078h,000h,079h	; b1f4  opstwx.y

; ----------------------------------------------------------------------
; DATOS e28_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb1fc..0xb1ff  (3 bytes)
DATA_e28_dib2:
	defb 000h,000h,0ffh	; b1fc

; ----------------------------------------------------------------------
; DATOS e28_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb1ff..0xb201  (2 bytes)
DATA_e28_dib3:
	defb 001h,0b2h	; b1ff

; ----------------------------------------------------------------------
; DATOS e28_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb201..0xb20b  (10 bytes)
DATA_e28_dib3_1:
	defb 006h,0ffh,03eh,03fh,042h,043h,040h,041h,044h,045h	; b201  ..>?BC@ADE

; ----------------------------------------------------------------------
; DATOS e28_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb20b..0xb600  (1013 bytes)
DATA_e28_dib4:
	defb 0ffh,014h,0b2h,01bh,0b2h,01bh,0b2h,01bh,0b2h,0fdh,001h,001h,0feh,033h,020h,0ffh	; b20b  .............3 .
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b21b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b22b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b23b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b24b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b26b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b40b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b41b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b42b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b43b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b44b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b45b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b46b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b47b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b48b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b49b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b50b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b51b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b52b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b53b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b54b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b55b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b56b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5eb  ................
	defb 000h,000h,000h,000h,000h	; b5fb
