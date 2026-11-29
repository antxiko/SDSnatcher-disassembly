; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_96 (se ejecuta en 0xAE00)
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
	defb 029h,00fh,0aeh,007h,0b1h,0e9h,0aeh,033h,084h,0aeh,000h,000h,00ah,0b0h,000h	; ae00  )......3.......

; ----------------------------------------------------------------------
; DATOS e29_lista: la lista del enemigo 0x29: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae0f..0xae1b  (12 bytes)
DATA_e29_lista:
	defb 01bh,0aeh,074h,0aeh,079h,0aeh,07ah,0aeh,07dh,0aeh,082h,0aeh	; ae0f  ..t.y.z.}...

; ----------------------------------------------------------------------
; DATOS e29_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae1b..0xae74  (89 bytes)
DATA_e29_partes:
	defb 00bh,000h,000h,000h,00fh,009h,080h,000h,000h,000h,000h,000h,000h,009h,080h,000h	; ae1b  ................
	defb 000h,011h,000h,000h,000h,000h,080h,000h,000h,011h,000h,000h,000h,000h,080h,000h	; ae2b  ................
	defb 000h,000h,000h,000h,000h,004h,080h,000h,000h,000h,000h,000h,000h,004h,080h,000h	; ae3b  ................
	defb 000h,000h,000h,011h,000h,00dh,080h,000h,000h,000h,018h,000h,000h,000h,055h,000h	; ae4b  ..............U.
	defb 000h,000h,000h,000h,000h,00dh,080h,000h,000h,000h,018h,000h,000h,000h,055h,000h	; ae5b  ..............U.
	defb 000h,000h,000h,000h,000h,024h,000h,000h,000h	; ae6b  .....$...

; ----------------------------------------------------------------------
; DATOS e29_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae74..0xae79  (5 bytes)
DATA_e29_lista1:
	defb 00dh,010h,00ch,00eh,01ch	; ae74

; ----------------------------------------------------------------------
; DATOS e29_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae79..0xae7a  (1 bytes)
DATA_e29_lista2:
	defb 018h	; ae79

; ----------------------------------------------------------------------
; DATOS e29_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae7a..0xae7d  (3 bytes)
DATA_e29_lista3:
	defb 0ffh,0ffh,0ffh	; ae7a

; ----------------------------------------------------------------------
; DATOS e29_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae7d..0xae82  (5 bytes)
DATA_e29_lista4:
	defb 001h,000h,000h,083h,0aeh	; ae7d

; ======================================================================
; CODIGO 0xae82..0xae84  (2 bytes)
; ======================================================================


e29_herido:		; La palabra 5 del enemigo 0x29: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae82   ; nada: la rutina esta vacia
e29_parte_0:		; Al enemigo 0x29 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae83   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e33_lista: la lista del enemigo 0x33: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae84..0xae90  (12 bytes)
DATA_e33_lista:
	defb 090h,0aeh,0d9h,0aeh,0deh,0aeh,0dfh,0aeh,0e2h,0aeh,0e7h,0aeh	; ae84  ............

; ----------------------------------------------------------------------
; DATOS e33_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae90..0xaed9  (73 bytes)
DATA_e33_partes:
	defb 009h,000h,000h,000h,01eh,019h,079h,000h,000h,000h,000h,000h,000h,019h,079h,000h	; ae90  ......y.......y.
	defb 000h,021h,000h,000h,000h,008h,079h,000h,000h,021h,000h,000h,000h,008h,079h,000h	; aea0  .!....y..!....y.
	defb 000h,000h,000h,000h,000h,008h,079h,000h,000h,000h,000h,02ah,000h,008h,079h,000h	; aeb0  ......y....*..y.
	defb 000h,000h,000h,000h,000h,000h,079h,000h,000h,000h,016h,000h,000h,000h,050h,000h	; aec0  ......y.......P.
	defb 000h,000h,016h,000h,000h,000h,050h,000h,000h	; aed0  ......P..

; ----------------------------------------------------------------------
; DATOS e33_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaed9..0xaede  (5 bytes)
DATA_e33_lista1:
	defb 00dh,00eh,00fh,00eh,01bh	; aed9

; ----------------------------------------------------------------------
; DATOS e33_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaede..0xaedf  (1 bytes)
DATA_e33_lista2:
	defb 017h	; aede

; ----------------------------------------------------------------------
; DATOS e33_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaedf..0xaee2  (3 bytes)
DATA_e33_lista3:
	defb 0ffh,0ffh,080h	; aedf

; ----------------------------------------------------------------------
; DATOS e33_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaee2..0xaee7  (5 bytes)
DATA_e33_lista4:
	defb 001h,000h,000h,0e8h,0aeh	; aee2

; ======================================================================
; CODIGO 0xaee7..0xaee9  (2 bytes)
; ======================================================================


e33_herido:		; La palabra 5 del enemigo 0x33: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aee7   ; nada: la rutina esta vacia
e33_parte_0:		; Al enemigo 0x33 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aee8   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e29_dibujo: el dibujo del enemigo 0x29: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaee9..0xaf41  (88 bytes)
DATA_e29_dibujo:
	defb 041h,0afh,095h,0afh,0e9h,0afh,0ech,0afh,0f8h,0afh,0f9h,0afh,006h,005h,007h,000h	; aee9  A...............
	defb 001h,000h,000h,00ah,007h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h	; aef9  ................
	defb 000h,000h,000h,001h,002h,000h,000h,000h,003h,004h,005h,006h,006h,007h,007h,005h	; af09  ................
	defb 000h,008h,009h,00ah,000h,000h,008h,000h,00ah,000h,000h,001h,001h,002h,000h,000h	; af19  ................
	defb 001h,001h,002h,002h,000h,003h,003h,004h,005h,006h,006h,007h,007h,005h,000h,008h	; af29  ................
	defb 009h,00ah,000h,000h,008h,000h,00ah,000h	; af39  ........

; ----------------------------------------------------------------------
; DATOS e29_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xaf41..0xaf95  (84 bytes)
DATA_e29_dib0:
	defb 000h,000h,000h,08dh,000h,000h,001h,002h,000h,005h,000h,00bh,006h,007h,00ch,00dh	; af41  ................
	defb 000h,000h,003h,004h,008h,009h,00eh,00fh,00ah,000h,010h,000h,000h,011h,000h,018h	; af51  ................
	defb 012h,013h,019h,01ah,014h,015h,01bh,01ch,016h,017h,01dh,01eh,027h,028h,031h,000h	; af61  ............'(1.
	defb 01fh,020h,029h,02ah,021h,022h,02bh,02ch,023h,024h,02dh,02eh,025h,026h,02fh,030h	; af71  . )*!"+,#$-.%&/0
	defb 000h,032h,037h,038h,03dh,03eh,043h,044h,033h,034h,039h,03ah,035h,036h,03bh,03ch	; af81  .278=>CD349:56.<
	defb 041h,042h,000h,000h	; af91

; ----------------------------------------------------------------------
; DATOS e29_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xaf95..0xafe9  (84 bytes)
DATA_e29_dib1:
	defb 000h,000h,000h,000h,000h,000h,050h,051h,000h,054h,000h,05ah,055h,056h,05bh,05ch	; af95  ......PQ.T.ZUV[\
	defb 000h,000h,052h,053h,057h,058h,05dh,05eh,059h,000h,05fh,000h,000h,060h,000h,066h	; afa5  ..RSWX]^Y._..`.f
	defb 061h,062h,067h,068h,063h,064h,069h,06ah,065h,000h,06bh,000h,073h,074h,000h,000h	; afb5  abghcdije.k.st..
	defb 000h,06ch,075h,076h,06dh,06eh,077h,078h,06fh,070h,079h,07ah,071h,072h,07bh,07ch	; afc5  .luvmnwxopyzqr{|
	defb 000h,07dh,000h,082h,087h,088h,08bh,08ch,07eh,07fh,083h,084h,080h,081h,085h,086h	; afd5  .}......~.......
	defb 089h,08ah,000h,000h	; afe5

; ----------------------------------------------------------------------
; DATOS e29_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xafe9..0xafec  (3 bytes)
DATA_e29_dib2:
	defb 000h,000h,0ffh	; afe9

; ----------------------------------------------------------------------
; DATOS e29_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xafec..0xafee  (2 bytes)
DATA_e29_dib3:
	defb 0eeh,0afh	; afec

; ----------------------------------------------------------------------
; DATOS e29_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xafee..0xaff8  (10 bytes)
DATA_e29_dib3_1:
	defb 007h,0ffh,048h,049h,04ch,04dh,04ah,04bh,04eh,04fh	; afee  ..HILMJKNO

; ----------------------------------------------------------------------
; DATOS e29_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xaff8..0xb00a  (18 bytes)
DATA_e29_dib4:
	defb 0ffh,001h,0b0h,009h,0b0h,009h,0b0h,009h,0b0h,0fdh,001h,001h,0feh,033h,02fh,000h	; aff8  .............3/.
	defb 0ffh,0ffh	; b008

; ----------------------------------------------------------------------
; DATOS e33_dibujo: el dibujo del enemigo 0x33: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb00a..0xb056  (76 bytes)
DATA_e33_dibujo:
	defb 056h,0b0h,09eh,0b0h,0e6h,0b0h,0e9h,0b0h,0f5h,0b0h,0f6h,0b0h,006h,004h,007h,000h	; b00a  V...............
	defb 000h,000h,000h,009h,006h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b01a  ................
	defb 000h,002h,002h,000h,000h,003h,004h,000h,005h,006h,006h,007h,000h,008h,009h,000h	; b02a  ................
	defb 000h,008h,009h,000h,000h,001h,001h,000h,002h,002h,002h,002h,003h,003h,004h,004h	; b03a  ................
	defb 005h,006h,006h,007h,000h,008h,009h,000h,000h,008h,009h,000h	; b04a  ............

; ----------------------------------------------------------------------
; DATOS e33_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb056..0xb09e  (72 bytes)
DATA_e33_dib0:
	defb 000h,000h,001h,002h,000h,000h,003h,004h,000h,005h,000h,00bh,006h,007h,00ch,00dh	; b056  ................
	defb 008h,009h,00eh,00fh,00ah,000h,010h,000h,000h,011h,000h,017h,012h,013h,03bh,03ch	; b066  ...............<
	defb 014h,015h,03dh,03eh,016h,000h,01ch,000h,01dh,01eh,025h,026h,01fh,020h,027h,028h	; b076  ..=>......%&. '(
	defb 021h,022h,029h,02ah,023h,024h,02bh,02ch,02dh,02eh,031h,032h,035h,036h,000h,000h	; b086  !")*#$+,-.1256..
	defb 02fh,030h,033h,034h,037h,038h,039h,03ah	; b096  /034789:

; ----------------------------------------------------------------------
; DATOS e33_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb09e..0xb0e6  (72 bytes)
DATA_e33_dib1:
	defb 000h,000h,000h,047h,000h,000h,048h,000h,000h,049h,000h,04fh,04ah,04bh,050h,051h	; b09e  ...G..H..I.OJKPQ
	defb 04ch,04dh,052h,053h,04eh,000h,054h,000h,000h,000h,000h,000h,055h,056h,05ah,05bh	; b0ae  LMRSN.T.....UVZ[
	defb 057h,058h,05ch,05dh,059h,000h,000h,000h,05eh,05fh,066h,067h,060h,061h,068h,069h	; b0be  WX\]Y...^_fg`ahi
	defb 062h,063h,06ah,06bh,064h,065h,06ch,06dh,06eh,06fh,072h,073h,076h,077h,000h,000h	; b0ce  bcjkdelmnorsvw..
	defb 070h,071h,074h,075h,078h,079h,000h,07ah	; b0de  pqtuxy.z

; ----------------------------------------------------------------------
; DATOS e33_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0e6..0xb0e9  (3 bytes)
DATA_e33_dib2:
	defb 000h,000h,0ffh	; b0e6

; ----------------------------------------------------------------------
; DATOS e33_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0e9..0xb0eb  (2 bytes)
DATA_e33_dib3:
	defb 0ebh,0b0h	; b0e9

; ----------------------------------------------------------------------
; DATOS e33_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb0eb..0xb0f5  (10 bytes)
DATA_e33_dib3_1:
	defb 006h,0ffh,03fh,040h,043h,044h,041h,042h,045h,046h	; b0eb  ..?@CDABEF

; ----------------------------------------------------------------------
; DATOS e33_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb0f5..0xb107  (18 bytes)
DATA_e33_dib4:
	defb 0ffh,0feh,0b0h,006h,0b1h,006h,0b1h,006h,0b1h,0fdh,001h,001h,0feh,033h,020h,000h	; b0f5  .............3 .
	defb 0ffh,0ffh	; b105

; ----------------------------------------------------------------------
; DATOS e29_sucesos: los sucesos del enemigo 0x29: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xb107..0xb10b  (4 bytes)
DATA_e29_sucesos:
	defb 004h,00bh,0b1h,0ffh	; b107

; ======================================================================
; CODIGO 0xb10b..0xb12a  (31 bytes)
; ======================================================================


e29_suceso_4:		; El suceso 4 del enemigo 0x29 (pagina1_d1 0x7F83 ficha_bc, lista 0xB107)
	ld a,(ix+018h)		;b10b   ; +18 del enemigo...
	inc a			;b10e   ; ...+ 1...
	ld (ix+018h),a		;b10f   ; ...guardado
	cp 003h		;b112   ; menos de 3 veces?
	ret c			;b114   ; si: nada mas
	ld (ix+001h),000h		;b115   ; a la tercera, el enemigo se va: +1 = 0...
	ld (ix+000h),000h		;b119   ; ...y +0 = 0
	call 04009h		;b11d   ; -> pagina1_d1 L_4009 | los enemigos a su sitio (pagina1_d1 0x57DD)
	ld a,015h		;b120   ; el aviso 0x15...
	call 04006h		;b122   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	xor a			;b125   ; +17 (la espera) = 0
	ld (ix+017h),a		;b126
	ret			;b129   ; vuelve

; ----------------------------------------------------------------------
; DATOS relleno_B12A: ceros hasta 0xB600
;   0xb12a..0xb600  (1238 bytes)
DATA_relleno_B12A:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b12a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b13a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b14a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b15a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b16a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b17a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b18a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b19a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b20a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b21a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b22a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b23a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b24a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b26a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b40a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b41a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b42a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b43a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b44a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b45a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b46a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b47a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b48a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b49a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b50a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b51a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b52a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b53a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b54a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b55a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b56a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ea  ................
	defb 000h,000h,000h,000h,000h,000h	; b5fa
