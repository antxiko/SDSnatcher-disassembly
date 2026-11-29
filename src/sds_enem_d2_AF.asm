; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_AF (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS fichas: las fichas: 7 bytes cada una (numero, DE = su lista, BC = sus
;   sucesos, HL = su dibujo) hasta un 0 (combate 0x8333 ficha_enemigo); 5
;   fichas
;   0xae00..0xae24  (36 bytes)
DATA_fichas:
	defb 01eh,02eh,0aeh,000h,000h,0ffh,0afh,01fh,093h,0aeh,000h,000h,075h,0b1h,03ah,0f0h	; ae00  ............u.:.
	defb 0aeh,000h,000h,055h,0b2h,02eh,03dh,0afh,024h,0aeh,04ah,0b3h,02dh,092h,0afh,000h	; ae10  ...U..=.$.J.-...
	defb 000h,047h,0b4h,000h	; ae20

; ----------------------------------------------------------------------
; DATOS e2E_sucesos: los sucesos del enemigo 0x2E: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae24..0xae28  (4 bytes)
DATA_e2E_sucesos:
	defb 007h,028h,0aeh,0ffh	; ae24

; ======================================================================
; CODIGO 0xae28..0xae2e  (6 bytes)
; ======================================================================


e2E_suceso_7:		; El suceso 7 del enemigo 0x2E (pagina1_d1 0x7F83 ficha_bc, lista 0xAE24)
	ld a,02dh		;ae28   ; el enemigo pasa a ser el 0x2D...
	ld (ix+001h),a		;ae2a   ; ...(+1)
	ret			;ae2d   ; vuelve

; ----------------------------------------------------------------------
; DATOS e1E_lista: la lista del enemigo 0x1E: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae2e..0xae3a  (12 bytes)
DATA_e1E_lista:
	defb 03ah,0aeh,083h,0aeh,088h,0aeh,089h,0aeh,08ch,0aeh,091h,0aeh	; ae2e  :...........

; ----------------------------------------------------------------------
; DATOS e1E_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae3a..0xae83  (73 bytes)
DATA_e1E_partes:
	defb 009h,04ch,000h,000h,029h,022h,0ffh,000h,024h,000h,000h,028h,000h,000h,0ffh,000h	; ae3a  .L..)"..$..(....
	defb 000h,000h,000h,000h,000h,067h,0ffh,000h,000h,000h,000h,000h,000h,022h,0ffh,000h	; ae4a  .....g......."..
	defb 000h,000h,013h,000h,000h,000h,080h,000h,000h,000h,013h,000h,000h,000h,080h,000h	; ae5a  ................
	defb 000h,000h,013h,000h,000h,000h,080h,000h,000h,000h,013h,000h,000h,000h,080h,000h	; ae6a  ................
	defb 000h,013h,000h,000h,000h,000h,0ffh,000h,000h	; ae7a  .........

; ----------------------------------------------------------------------
; DATOS e1E_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae83..0xae88  (5 bytes)
DATA_e1E_lista1:
	defb 016h,017h,015h,013h,025h	; ae83

; ----------------------------------------------------------------------
; DATOS e1E_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae88..0xae89  (1 bytes)
DATA_e1E_lista2:
	defb 024h	; ae88

; ----------------------------------------------------------------------
; DATOS e1E_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae89..0xae8c  (3 bytes)
DATA_e1E_lista3:
	defb 0ffh,0ffh,0ffh	; ae89

; ----------------------------------------------------------------------
; DATOS e1E_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae8c..0xae91  (5 bytes)
DATA_e1E_lista4:
	defb 001h,000h,000h,092h,0aeh	; ae8c

; ======================================================================
; CODIGO 0xae91..0xae93  (2 bytes)
; ======================================================================


e1E_herido:		; La palabra 5 del enemigo 0x1E: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae91   ; nada: la rutina esta vacia
e1E_parte_0:		; Al enemigo 0x1E le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae92   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e1F_lista: la lista del enemigo 0x1F: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae93..0xae9f  (12 bytes)
DATA_e1F_lista:
	defb 09fh,0aeh,0e0h,0aeh,0e5h,0aeh,0e6h,0aeh,0e9h,0aeh,0eeh,0aeh	; ae93  ............

; ----------------------------------------------------------------------
; DATOS e1F_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae9f..0xaee0  (65 bytes)
DATA_e1F_partes:
	defb 008h,065h,000h,000h,02dh,000h,0dch,000h,000h,000h,000h,000h,000h,000h,0dch,000h	; ae9f  .e..-...........
	defb 000h,000h,01ch,000h,000h,000h,092h,000h,000h,000h,000h,000h,000h,05ch,0dch,000h	; aeaf  .............\..
	defb 000h,000h,000h,04dh,000h,000h,0dch,000h,000h,000h,000h,000h,000h,03dh,0dch,000h	; aebf  ...M.........=..
	defb 000h,000h,01ch,000h,000h,000h,092h,000h,000h,000h,000h,067h,000h,000h,0dch,000h	; aecf  ...........g....
	defb 000h	; aedf

; ----------------------------------------------------------------------
; DATOS e1F_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaee0..0xaee5  (5 bytes)
DATA_e1F_lista1:
	defb 016h,012h,016h,01ah,033h	; aee0

; ----------------------------------------------------------------------
; DATOS e1F_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaee5..0xaee6  (1 bytes)
DATA_e1F_lista2:
	defb 026h	; aee5

; ----------------------------------------------------------------------
; DATOS e1F_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaee6..0xaee9  (3 bytes)
DATA_e1F_lista3:
	defb 0ffh,0ffh,0ffh	; aee6

; ----------------------------------------------------------------------
; DATOS e1F_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaee9..0xaeee  (5 bytes)
DATA_e1F_lista4:
	defb 001h,000h,000h,0efh,0aeh	; aee9

; ======================================================================
; CODIGO 0xaeee..0xaef0  (2 bytes)
; ======================================================================


e1F_herido:		; La palabra 5 del enemigo 0x1F: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aeee   ; nada: la rutina esta vacia
e1F_parte_0:		; Al enemigo 0x1F le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aeef   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e3A_lista: la lista del enemigo 0x3A: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaef0..0xaefc  (12 bytes)
DATA_e3A_lista:
	defb 0fch,0aeh,02dh,0afh,032h,0afh,033h,0afh,036h,0afh,03bh,0afh	; aef0  ..-.2.3.6...

; ----------------------------------------------------------------------
; DATOS e3A_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaefc..0xaf2d  (49 bytes)
DATA_e3A_partes:
	defb 006h,000h,000h,000h,02eh,05dh,0ffh,000h,000h,000h,000h,000h,000h,05dh,0ffh,000h	; aefc  .....].......]..
	defb 000h,060h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; af0c  .`..............
	defb 000h,000h,000h,094h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; af1c  ................
	defb 000h	; af2c

; ----------------------------------------------------------------------
; DATOS e3A_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf2d..0xaf32  (5 bytes)
DATA_e3A_lista1:
	defb 018h,017h,017h,025h,048h	; af2d

; ----------------------------------------------------------------------
; DATOS e3A_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf32..0xaf33  (1 bytes)
DATA_e3A_lista2:
	defb 027h	; af32

; ----------------------------------------------------------------------
; DATOS e3A_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf33..0xaf36  (3 bytes)
DATA_e3A_lista3:
	defb 0ffh,0ffh,0ffh	; af33

; ----------------------------------------------------------------------
; DATOS e3A_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf36..0xaf3b  (5 bytes)
DATA_e3A_lista4:
	defb 001h,000h,000h,03ch,0afh	; af36

; ======================================================================
; CODIGO 0xaf3b..0xaf3d  (2 bytes)
; ======================================================================


e3A_herido:		; La palabra 5 del enemigo 0x3A: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af3b   ; nada: la rutina esta vacia
e3A_parte_0:		; Al enemigo 0x3A le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af3c   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e2E_lista: la lista del enemigo 0x2E: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf3d..0xaf49  (12 bytes)
DATA_e2E_lista:
	defb 049h,0afh,082h,0afh,087h,0afh,088h,0afh,08bh,0afh,090h,0afh	; af3d  I...........

; ----------------------------------------------------------------------
; DATOS e2E_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf49..0xaf82  (57 bytes)
DATA_e2E_partes:
	defb 007h,051h,000h,000h,02fh,04ch,0ffh,000h,000h,000h,000h,000h,000h,009h,051h,000h	; af49  .Q../L........Q.
	defb 000h,000h,000h,04ch,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,009h,051h,000h	; af59  ...L..........Q.
	defb 000h,000h,02bh,000h,000h,000h,0b4h,000h,000h,000h,02bh,000h,000h,000h,0b4h,000h	; af69  ..+.......+.....
	defb 000h,000h,000h,000h,000h,05fh,0ffh,000h,000h	; af79  ....._...

; ----------------------------------------------------------------------
; DATOS e2E_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf82..0xaf87  (5 bytes)
DATA_e2E_lista1:
	defb 019h,019h,018h,019h,031h	; af82

; ----------------------------------------------------------------------
; DATOS e2E_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf87..0xaf88  (1 bytes)
DATA_e2E_lista2:
	defb 028h	; af87

; ----------------------------------------------------------------------
; DATOS e2E_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf88..0xaf8b  (3 bytes)
DATA_e2E_lista3:
	defb 0ffh,0ffh,0ffh	; af88

; ----------------------------------------------------------------------
; DATOS e2E_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf8b..0xaf90  (5 bytes)
DATA_e2E_lista4:
	defb 001h,000h,000h,091h,0afh	; af8b

; ======================================================================
; CODIGO 0xaf90..0xaf92  (2 bytes)
; ======================================================================


e2E_herido:		; La palabra 5 del enemigo 0x2E: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af90   ; nada: la rutina esta vacia
e2E_parte_0:		; Al enemigo 0x2E le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af91   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e2D_lista: la lista del enemigo 0x2D: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf92..0xaf9e  (12 bytes)
DATA_e2D_lista:
	defb 09eh,0afh,0efh,0afh,0f4h,0afh,0f5h,0afh,0f8h,0afh,0fdh,0afh	; af92  ............

; ----------------------------------------------------------------------
; DATOS e2D_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf9e..0xafef  (81 bytes)
DATA_e2D_partes:
	defb 00ah,000h,000h,000h,038h,020h,0eah,000h,000h,000h,000h,000h,000h,020h,0eah,000h	; af9e  ....8 ....... ..
	defb 000h,01ch,000h,000h,000h,000h,0eah,000h,000h,01ch,000h,000h,000h,000h,0eah,000h	; afae  ................
	defb 000h,000h,000h,000h,000h,008h,0eah,000h,000h,000h,000h,000h,000h,008h,0eah,000h	; afbe  ................
	defb 000h,000h,000h,02eh,000h,029h,0eah,000h,000h,000h,033h,000h,000h,000h,09ch,000h	; afce  .....)....3.....
	defb 000h,000h,000h,000h,000h,029h,0eah,000h,000h,000h,033h,000h,000h,000h,09ch,000h	; afde  .....)....3.....
	defb 000h	; afee

; ----------------------------------------------------------------------
; DATOS e2D_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafef..0xaff4  (5 bytes)
DATA_e2D_lista1:
	defb 018h,01ch,018h,020h,03fh	; afef

; ----------------------------------------------------------------------
; DATOS e2D_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaff4..0xaff5  (1 bytes)
DATA_e2D_lista2:
	defb 029h	; aff4

; ----------------------------------------------------------------------
; DATOS e2D_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaff5..0xaff8  (3 bytes)
DATA_e2D_lista3:
	defb 0ffh,0ffh,0ffh	; aff5

; ----------------------------------------------------------------------
; DATOS e2D_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaff8..0xaffd  (5 bytes)
DATA_e2D_lista4:
	defb 001h,000h,000h,0feh,0afh	; aff8

; ======================================================================
; CODIGO 0xaffd..0xafff  (2 bytes)
; ======================================================================


e2D_herido:		; La palabra 5 del enemigo 0x2D: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;affd   ; nada: la rutina esta vacia
e2D_parte_0:		; Al enemigo 0x2D le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;affe   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e1E_dibujo: el dibujo del enemigo 0x1E: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafff..0xb043  (68 bytes)
DATA_e1E_dibujo:
	defb 043h,0b0h,083h,0b0h,0c3h,0b0h,04dh,0b1h,055h,0b1h,056h,0b1h,005h,004h,004h,000h	; afff  C.....M.U.V.....
	defb 000h,082h,000h,009h,002h,009h,000h,000h,000h,000h,000h,000h,009h,009h,009h,009h	; b00f  ................
	defb 001h,002h,003h,004h,005h,006h,007h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; b01f  ................
	defb 009h,009h,009h,009h,001h,022h,023h,004h,005h,006h,007h,008h,000h,006h,007h,000h	; b02f  ....."#.........
	defb 000h,006h,007h,000h	; b03f

; ----------------------------------------------------------------------
; DATOS e1E_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb043..0xb083  (64 bytes)
DATA_e1E_dib0:
	defb 042h,043h,04ah,04bh,044h,045h,04ch,04dh,046h,047h,04eh,04fh,048h,049h,050h,051h	; b043  BCJKDELMFGNOHIPQ
	defb 000h,052h,000h,058h,053h,054h,059h,05ah,000h,05eh,000h,05eh,000h,060h,000h,062h	; b053  .R.XSTYZ.^.^.`.b
	defb 055h,056h,05bh,05ch,05fh,000h,05fh,000h,061h,000h,063h,000h,057h,000h,05dh,000h	; b063  UV[\_._.a.c.W.].
	defb 032h,033h,03ah,03bh,034h,035h,03ch,03dh,036h,037h,03eh,03fh,038h,039h,040h,041h	; b073  23:.45<=67>?89@A

; ----------------------------------------------------------------------
; DATOS e1E_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb083..0xb0c3  (64 bytes)
DATA_e1E_dib1:
	defb 000h,0aah,000h,0aeh,044h,0abh,04ch,04dh,0ach,047h,04eh,04fh,0adh,000h,0afh,000h	; b083  ....D.LM.GNO....
	defb 000h,000h,000h,000h,0b0h,0b1h,000h,0b4h,000h,05eh,000h,05eh,000h,060h,000h,062h	; b093  .........^.^.`.b
	defb 0b2h,0b3h,0b5h,000h,05fh,000h,05fh,000h,061h,000h,063h,000h,000h,000h,000h,000h	; b0a3  ...._._.a.c.....
	defb 000h,000h,000h,0a4h,0a0h,0a1h,0a5h,0a6h,0a2h,0a3h,0a7h,0a8h,000h,000h,0a9h,000h	; b0b3  ................

; ----------------------------------------------------------------------
; DATOS e1E_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0c3..0xb14d  (138 bytes)
DATA_e1E_dib2:
	defb 000h,000h,001h,002h,003h,0ffh,0cfh,0b0h,005h,0b1h,03bh,0b1h,009h,005h,006h,007h	; b0c3  ................
	defb 008h,0ffh,032h,033h,03ah,03bh,034h,035h,03ch,03dh,036h,037h,03eh,03fh,038h,039h	; b0d3  ..23:.45<=67>?89
	defb 040h,041h,000h,084h,086h,087h,053h,054h,088h,089h,08eh,08fh,000h,05eh,000h,060h	; b0e3  @A....ST.....^.`
	defb 000h,062h,055h,056h,08ah,08bh,090h,091h,05fh,000h,061h,000h,063h,000h,085h,000h	; b0f3  .bUV...._.a.c...
	defb 08ch,08dh,009h,005h,006h,007h,008h,0ffh,032h,068h,06fh,070h,069h,06ah,071h,072h	; b103  ........2hopijqr
	defb 06bh,06ch,073h,074h,06dh,06eh,075h,076h,000h,092h,094h,095h,053h,054h,096h,097h	; b113  klstmnuv....ST..
	defb 09ch,09dh,000h,05eh,000h,060h,000h,062h,055h,056h,098h,099h,09eh,09fh,05fh,000h	; b123  ...^.`.bUV...._.
	defb 061h,000h,063h,000h,093h,000h,09ah,09bh,009h,0ffh,032h,068h,07ch,07dh,077h,078h	; b133  a.c.......2h|}wx
	defb 07eh,07fh,06bh,079h,080h,081h,07ah,07bh,082h,083h	; b143  ~.ky..z{..

; ----------------------------------------------------------------------
; DATOS e1E_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb14d..0xb14f  (2 bytes)
DATA_e1E_dib3:
	defb 04fh,0b1h	; b14d

; ----------------------------------------------------------------------
; DATOS e1E_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb14f..0xb155  (6 bytes)
DATA_e1E_dib3_1:
	defb 002h,0ffh,064h,065h,066h,067h	; b14f

; ----------------------------------------------------------------------
; DATOS e1E_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb155..0xb175  (32 bytes)
DATA_e1E_dib4:
	defb 0ffh,05eh,0b1h,074h,0b1h,074h,0b1h,074h,0b1h,0feh,014h,017h,001h,000h,000h,0feh	; b155  .^.t.t.t........
	defb 014h,017h,001h,000h,000h,0feh,014h,017h,001h,000h,000h,0feh,014h,017h,0ffh,0ffh	; b165  ................

; ----------------------------------------------------------------------
; DATOS e1F_dibujo: el dibujo del enemigo 0x1F: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb175..0xb1a9  (52 bytes)
DATA_e1F_dibujo:
	defb 0a9h,0b1h,0a9h,0b1h,0d9h,0b1h,0f2h,0b1h,01ah,0b2h,01bh,0b2h,003h,004h,002h,000h	; b175  ................
	defb 000h,000h,004h,008h,008h,004h,005h,00ah,000h,000h,002h,006h,008h,001h,001h,002h	; b185  ................
	defb 003h,004h,005h,007h,003h,006h,006h,007h,028h,021h,021h,022h,043h,024h,025h,047h	; b195  ........(!!"C$%G
	defb 023h,026h,046h,027h	; b1a5

; ----------------------------------------------------------------------
; DATOS e1F_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1a9..0xb1d9  (48 bytes)
DATA_e1F_dib0:
	defb 0b8h,0b9h,0beh,0bfh,0bah,0bbh,0c0h,0c1h,0b6h,0b7h,0bch,0bdh,0c2h,0c3h,0cah,0cbh	; b1a9  ................
	defb 0d2h,0d3h,0dah,0dbh,0c4h,0c5h,0cch,0cdh,0c6h,0c7h,0ceh,0cfh,0d4h,0d5h,0dch,0ddh	; b1b9  ................
	defb 0d6h,0d7h,0deh,0dfh,0c8h,0c9h,0d0h,0d1h,0d8h,0d9h,0e0h,0e1h,0b6h,0b7h,0bch,0bdh	; b1c9  ................

; ----------------------------------------------------------------------
; DATOS e1F_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb1d9..0xb1f2  (25 bytes)
DATA_e1F_dib2:
	defb 000h,000h,001h,0ffh,0dfh,0b1h,003h,007h,0ffh,0e2h,0c3h,0e5h,0e6h,0eah,0ebh,0eeh	; b1d9  ................
	defb 0efh,0c8h,0e4h,0e8h,0e9h,0ech,0edh,0f0h,0f1h	; b1e9  .........

; ----------------------------------------------------------------------
; DATOS e1F_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb1f2..0xb1fc  (10 bytes)
DATA_e1F_dib3:
	defb 0fch,0b1h,002h,0b2h,008h,0b2h,00eh,0b2h,014h,0b2h	; b1f2  ..........

; ----------------------------------------------------------------------
; DATOS e1F_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb1fc..0xb202  (6 bytes)
DATA_e1F_dib3_1:
	defb 005h,0ffh,0f2h,0f3h,0f4h,0f5h	; b1fc

; ----------------------------------------------------------------------
; DATOS e1F_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb202..0xb208  (6 bytes)
DATA_e1F_dib3_2:
	defb 008h,0ffh,0f6h,0f7h,0fah,0fbh	; b202

; ----------------------------------------------------------------------
; DATOS e1F_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb208..0xb20e  (6 bytes)
DATA_e1F_dib3_3:
	defb 008h,0ffh,0fch,0fdh,0feh,0ffh	; b208

; ----------------------------------------------------------------------
; DATOS e1F_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb20e..0xb214  (6 bytes)
DATA_e1F_dib3_4:
	defb 002h,0ffh,0f6h,0f7h,0fah,0fbh	; b20e

; ----------------------------------------------------------------------
; DATOS e1F_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb214..0xb21a  (6 bytes)
DATA_e1F_dib3_5:
	defb 002h,0ffh,0fch,0fdh,0feh,0ffh	; b214

; ----------------------------------------------------------------------
; DATOS e1F_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb21a..0xb255  (59 bytes)
DATA_e1F_dib4:
	defb 0ffh,023h,0b2h,02dh,0b2h,04ah,0b2h,04bh,0b2h,000h,002h,002h,003h,0feh,005h,007h	; b21a  .#.-.J.K........
	defb 003h,003h,0ffh,000h,0feh,015h,027h,001h,000h,000h,0feh,015h,027h,001h,000h,000h	; b22a  ......'.....'...
	defb 0feh,015h,027h,001h,000h,000h,0feh,015h,027h,001h,000h,000h,0feh,015h,027h,0ffh	; b23a  ..'.....'.....'.
	defb 0ffh,000h,004h,004h,005h,0feh,005h,037h,005h,005h,0ffh	; b24a  .......7...

; ----------------------------------------------------------------------
; DATOS e3A_dibujo: el dibujo del enemigo 0x3A: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb255..0xb299  (68 bytes)
DATA_e3A_dibujo:
	defb 099h,0b2h,0ddh,0b2h,021h,0b3h,024h,0b3h,038h,0b3h,039h,0b3h,005h,004h,002h,000h	; b255  ....!.$.8.9.....
	defb 001h,000h,000h,006h,005h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b265  ................
	defb 000h,002h,002h,000h,000h,003h,003h,000h,004h,005h,005h,006h,000h,000h,000h,000h	; b275  ................
	defb 000h,001h,001h,000h,002h,002h,002h,002h,004h,023h,023h,003h,004h,025h,045h,006h	; b285  .........##..%E.
	defb 000h,045h,025h,006h	; b295

; ----------------------------------------------------------------------
; DATOS e3A_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb299..0xb2dd  (68 bytes)
DATA_e3A_dib0:
	defb 000h,000h,01ah,01bh,000h,000h,01ch,01dh,000h,01eh,000h,024h,01fh,020h,025h,026h	; b299  ...........$. %&
	defb 021h,022h,027h,028h,023h,000h,029h,000h,02bh,02ch,032h,033h,02dh,02eh,034h,035h	; b2a9  !"'(#.).+,23-.45
	defb 02fh,000h,000h,000h,000h,02ah,030h,031h,036h,037h,000h,03dh,038h,039h,03eh,03fh	; b2b9  /....*0167.=89>?
	defb 03ah,03bh,040h,041h,044h,045h,04ah,04bh,046h,047h,04ch,04dh,03ch,000h,042h,043h	; b2c9  :.@ADEJKFGLM<.BC
	defb 048h,049h,000h,000h	; b2d9

; ----------------------------------------------------------------------
; DATOS e3A_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb2dd..0xb321  (68 bytes)
DATA_e3A_dib1:
	defb 000h,000h,000h,056h,000h,000h,057h,058h,000h,01eh,000h,024h,059h,05ah,025h,026h	; b2dd  ...V..WX...$YZ%&
	defb 05bh,05ch,027h,028h,023h,000h,029h,000h,02bh,02ch,032h,033h,02dh,02eh,034h,035h	; b2ed  [\'(#.).+,23-.45
	defb 02fh,000h,000h,000h,000h,02ah,000h,000h,000h,05dh,000h,05fh,038h,039h,03eh,03fh	; b2fd  /....*...]._89>?
	defb 03ah,03bh,040h,041h,044h,045h,04ah,04bh,046h,047h,04ch,04dh,05eh,000h,060h,000h	; b30d  :.@ADEJKFGLM^.`.
	defb 000h,000h,000h,000h	; b31d

; ----------------------------------------------------------------------
; DATOS e3A_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb321..0xb324  (3 bytes)
DATA_e3A_dib2:
	defb 000h,000h,0ffh	; b321

; ----------------------------------------------------------------------
; DATOS e3A_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb324..0xb326  (2 bytes)
DATA_e3A_dib3:
	defb 026h,0b3h	; b324

; ----------------------------------------------------------------------
; DATOS e3A_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb326..0xb338  (18 bytes)
DATA_e3A_dib3_1:
	defb 005h,0ffh,04eh,04fh,052h,053h,050h,051h,054h,055h,044h,045h,04ah,04bh,046h,047h	; b326  ..NORSPQTUDEJKFG
	defb 04ch,04dh	; b336

; ----------------------------------------------------------------------
; DATOS e3A_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb338..0xb34a  (18 bytes)
DATA_e3A_dib4:
	defb 0ffh,041h,0b3h,049h,0b3h,049h,0b3h,049h,0b3h,0fdh,001h,001h,0feh,032h,020h,001h	; b338  .A.I.I.I.....2 .
	defb 0ffh,0ffh	; b348

; ----------------------------------------------------------------------
; DATOS e2E_dibujo: el dibujo del enemigo 0x2E: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb34a..0xb38e  (68 bytes)
DATA_e2E_dibujo:
	defb 08eh,0b3h,0d6h,0b3h,01eh,0b4h,021h,0b4h,035h,0b4h,036h,0b4h,005h,004h,007h,000h	; b34a  ......!.5.6.....
	defb 000h,000h,000h,007h,003h,002h,000h,000h,000h,000h,000h,000h,000h,007h,007h,000h	; b35a  ................
	defb 000h,001h,001h,000h,002h,003h,003h,000h,000h,003h,003h,004h,000h,005h,006h,000h	; b36a  ................
	defb 007h,007h,007h,007h,001h,021h,041h,001h,002h,043h,023h,004h,002h,023h,023h,004h	; b37a  .....!A..C#..##.
	defb 000h,005h,006h,000h	; b38a

; ----------------------------------------------------------------------
; DATOS e2E_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb38e..0xb3d6  (72 bytes)
DATA_e2E_dib0:
	defb 000h,024h,000h,02ah,025h,026h,02bh,02ch,027h,028h,02dh,02eh,029h,000h,02fh,000h	; b38e  .$.*%&+,'(-.)./.
	defb 030h,031h,036h,037h,000h,03dh,000h,000h,032h,033h,038h,039h,034h,035h,03ah,03bh	; b39e  0167.=..238945:.
	defb 03eh,03fh,061h,062h,040h,041h,063h,064h,000h,000h,03ch,000h,042h,043h,048h,049h	; b3ae  >?ab@Acd..<.BCHI
	defb 065h,066h,06ah,06bh,067h,068h,06ch,06dh,000h,000h,000h,01eh,01ah,01bh,01fh,020h	; b3be  efjkghlm.......
	defb 01ch,01dh,021h,022h,000h,000h,023h,000h	; b3ce  ..!"..#.

; ----------------------------------------------------------------------
; DATOS e2E_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb3d6..0xb41e  (72 bytes)
DATA_e2E_dib1:
	defb 000h,024h,000h,02ah,025h,026h,02bh,02ch,027h,028h,02dh,02eh,029h,000h,02fh,000h	; b3d6  .$.*%&+,'(-.)./.
	defb 000h,000h,000h,05dh,000h,05fh,000h,000h,032h,033h,038h,039h,034h,035h,03ah,03bh	; b3e6  ...]._..238945:.
	defb 03eh,03fh,061h,062h,040h,041h,063h,064h,000h,000h,05eh,000h,060h,000h,000h,000h	; b3f6  >?ab@Acd..^.`...
	defb 06eh,06fh,072h,073h,070h,071h,074h,075h,000h,000h,000h,01eh,000h,056h,059h,05ah	; b406  norspqtu.....VYZ
	defb 057h,058h,05bh,05ch,000h,000h,023h,000h	; b416  WX[\..#.

; ----------------------------------------------------------------------
; DATOS e2E_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb41e..0xb421  (3 bytes)
DATA_e2E_dib2:
	defb 001h,000h,0ffh	; b41e

; ----------------------------------------------------------------------
; DATOS e2E_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb421..0xb423  (2 bytes)
DATA_e2E_dib3:
	defb 023h,0b4h	; b421

; ----------------------------------------------------------------------
; DATOS e2E_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb423..0xb435  (18 bytes)
DATA_e2E_dib3_1:
	defb 003h,0ffh,032h,033h,04eh,04fh,034h,035h,050h,051h,052h,053h,061h,062h,054h,055h	; b423  ..23NO45PQRSabTU
	defb 063h,064h	; b433

; ----------------------------------------------------------------------
; DATOS e2E_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb435..0xb447  (18 bytes)
DATA_e2E_dib4:
	defb 0ffh,03eh,0b4h,046h,0b4h,046h,0b4h,046h,0b4h,0fdh,001h,001h,0feh,02ah,020h,001h	; b435  .>.F.F.F.....* .
	defb 0ffh,0ffh	; b445

; ----------------------------------------------------------------------
; DATOS e2D_dibujo: el dibujo del enemigo 0x2D: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb447..0xb49f  (88 bytes)
DATA_e2D_dibujo:
	defb 09fh,0b4h,0f7h,0b4h,04fh,0b5h,052h,0b5h,05eh,0b5h,05fh,0b5h,006h,005h,00ch,000h	; b447  ....O.R.^._.....
	defb 000h,000h,000h,00ah,007h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h	; b457  ................
	defb 000h,000h,000h,001h,002h,000h,000h,000h,003h,004h,005h,006h,006h,007h,007h,005h	; b467  ................
	defb 000h,008h,009h,00ah,000h,000h,008h,000h,00ah,000h,000h,001h,001h,002h,000h,000h	; b477  ................
	defb 001h,001h,002h,002h,000h,003h,003h,004h,005h,006h,006h,007h,007h,005h,000h,008h	; b487  ................
	defb 009h,00ah,000h,000h,008h,009h,00ah,000h	; b497  ........

; ----------------------------------------------------------------------
; DATOS e2D_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb49f..0xb4f7  (88 bytes)
DATA_e2D_dib0:
	defb 000h,000h,000h,076h,000h,000h,077h,078h,000h,07bh,000h,081h,07ch,07dh,082h,083h	; b49f  ...v..wx.{..|}..
	defb 000h,000h,079h,07ah,07eh,07fh,084h,085h,080h,000h,086h,000h,000h,087h,000h,08eh	; b4af  ..yz~...........
	defb 088h,089h,08fh,090h,08ah,08bh,091h,092h,08ch,08dh,093h,094h,09dh,09eh,0a7h,000h	; b4bf  ................
	defb 095h,096h,09fh,0a0h,097h,098h,0a1h,0a2h,099h,09ah,0a3h,0a4h,09bh,09ch,0a5h,0a6h	; b4cf  ................
	defb 000h,0a8h,0adh,0aeh,0b3h,0b4h,0b9h,0bah,0a9h,0aah,0afh,0b0h,0b5h,0b6h,000h,000h	; b4df  ................
	defb 0abh,0ach,0b1h,0b2h,0b7h,0b8h,000h,000h	; b4ef  ........

; ----------------------------------------------------------------------
; DATOS e2D_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb4f7..0xb54f  (88 bytes)
DATA_e2D_dib1:
	defb 000h,000h,000h,000h,000h,000h,0c3h,0c4h,000h,0c7h,000h,0cdh,0c8h,0c9h,0ceh,0cfh	; b4f7  ................
	defb 000h,000h,0c5h,0c6h,0cah,0cbh,0d0h,0d1h,0cch,000h,0d2h,000h,000h,0d3h,000h,0d9h	; b507  ................
	defb 0d4h,0d5h,0dah,0dbh,0d6h,0d7h,0dch,0ddh,0d8h,000h,0deh,000h,0e6h,0e8h,000h,000h	; b517  ................
	defb 000h,0dfh,0e7h,0e9h,0e0h,0e1h,0eah,0ebh,0e2h,0e3h,0ech,0edh,0e4h,0e5h,0eeh,0efh	; b527  ................
	defb 000h,0f0h,000h,0f5h,0fah,0fbh,0feh,0ffh,0f1h,0f2h,0f6h,0f7h,000h,000h,000h,000h	; b537  ................
	defb 0f3h,0f4h,0f8h,0f9h,0fch,0fdh,000h,000h	; b547  ........

; ----------------------------------------------------------------------
; DATOS e2D_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb54f..0xb552  (3 bytes)
DATA_e2D_dib2:
	defb 000h,000h,0ffh	; b54f

; ----------------------------------------------------------------------
; DATOS e2D_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb552..0xb554  (2 bytes)
DATA_e2D_dib3:
	defb 054h,0b5h	; b552

; ----------------------------------------------------------------------
; DATOS e2D_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb554..0xb55e  (10 bytes)
DATA_e2D_dib3_1:
	defb 007h,0ffh,0bbh,0bch,0bfh,0c0h,0bdh,0beh,0c1h,0c2h	; b554  ..........

; ----------------------------------------------------------------------
; DATOS e2D_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb55e..0xb600  (162 bytes)
DATA_e2D_dib4:
	defb 0ffh,067h,0b5h,06eh,0b5h,06eh,0b5h,06eh,0b5h,0fdh,001h,001h,0feh,033h,02fh,0ffh	; b55e  .g.n.n.n.....3/.
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b56e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ee  ................
	defb 000h,000h	; b5fe
