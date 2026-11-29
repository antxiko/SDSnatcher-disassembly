; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_A5 (se ejecuta en 0xAE00)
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
	defb 02ah,03bh,0aeh,01dh,0aeh,0b8h,0afh,02bh,071h,0aeh,000h,000h,039h,0b1h,02ch,0deh	; ae00  *......+q...9.,.
	defb 0aeh,000h,000h,056h,0b2h,018h,04bh,0afh,000h,000h,07eh,0b3h,000h	; ae10  ...V..K...~..

; ----------------------------------------------------------------------
; DATOS e2A_sucesos: los sucesos del enemigo 0x2A: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae1d..0xae21  (4 bytes)
DATA_e2A_sucesos:
	defb 002h,021h,0aeh,0ffh	; ae1d

; ======================================================================
; CODIGO 0xae21..0xae3b  (26 bytes)
; ======================================================================


e2A_suceso_2:		; El suceso 2 del enemigo 0x2A (pagina1_d1 0x7F83 ficha_bc, lista 0xAE1D)
	ld a,(0c2bbh)		;ae21   ; 0xC2BB (se acaba el combate)?
	or a			;ae24   ; 0?
	ret z			;ae25   ; si: nada
	ld a,026h		;ae26   ; el aviso 0x26...
	call 04006h		;ae28   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	xor a			;ae2b   ; 0xC2CF = 0
	ld (0c2cfh),a		;ae2c
	ld (ix+00eh),0ffh		;ae2f   ; +0E y +0F del enemigo a 0xFF
	ld (ix+00fh),0ffh		;ae33
	call 04009h		;ae37   ; -> pagina1_d1 L_4009 | los enemigos a su sitio (pagina1_d1 0x57DD)
	ret			;ae3a   ; vuelve

; ----------------------------------------------------------------------
; DATOS e2A_lista: la lista del enemigo 0x2A: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae3b..0xae47  (12 bytes)
DATA_e2A_lista:
	defb 047h,0aeh,050h,0aeh,055h,0aeh,056h,0aeh,059h,0aeh,05eh,0aeh	; ae3b  G.P.U.V.Y.^.

; ----------------------------------------------------------------------
; DATOS e2A_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae47..0xae50  (9 bytes)
DATA_e2A_partes:
	defb 001h,0ffh,000h,007h,000h,00ch,001h,000h,000h	; ae47  .........

; ----------------------------------------------------------------------
; DATOS e2A_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae50..0xae55  (5 bytes)
DATA_e2A_lista1:
	defb 000h,000h,000h,000h,000h	; ae50

; ----------------------------------------------------------------------
; DATOS e2A_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae55..0xae56  (1 bytes)
DATA_e2A_lista2:
	defb 014h	; ae55

; ----------------------------------------------------------------------
; DATOS e2A_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae56..0xae59  (3 bytes)
DATA_e2A_lista3:
	defb 0ffh,0ffh,0ffh	; ae56

; ----------------------------------------------------------------------
; DATOS e2A_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae59..0xae5e  (5 bytes)
DATA_e2A_lista4:
	defb 001h,0ffh,0ffh,05eh,0aeh	; ae59

; ======================================================================
; CODIGO 0xae5e..0xae71  (19 bytes)
; ======================================================================


e2A_parte_0:		; Al enemigo 0x2A le dan en una parte de la mascara 0xFFFF (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ld a,001h		;ae5e   ; 0xC2BB = 1: se acaba el combate
	ld (0c2bbh),a		;ae60
	set 0,(ix+01ch)		;ae63   ; el bit 0 de +1C de la parte
	set 6,(iy+01ch)		;ae67   ; el bit 6 de +1C del enemigo
	ld a,02ah		;ae6b   ; 0xC2A7 = 0x2A (lo que pasa al acabar)
	ld (0c2a7h),a		;ae6d
	ret			;ae70   ; vuelve

; ----------------------------------------------------------------------
; DATOS e2B_lista: la lista del enemigo 0x2B: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae71..0xae7d  (12 bytes)
DATA_e2B_lista:
	defb 07dh,0aeh,0ceh,0aeh,0d3h,0aeh,0d4h,0aeh,0d7h,0aeh,0dch,0aeh	; ae71  }...........

; ----------------------------------------------------------------------
; DATOS e2B_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae7d..0xaece  (81 bytes)
DATA_e2B_partes:
	defb 00ah,000h,000h,000h,01ah,000h,09dh,000h,000h,039h,000h,000h,000h,000h,09dh,000h	; ae7d  .........9......
	defb 000h,000h,000h,000h,000h,000h,09dh,000h,000h,000h,000h,03eh,000h,000h,09dh,000h	; ae8d  ...........>....
	defb 000h,009h,000h,000h,000h,000h,09dh,000h,000h,000h,000h,000h,000h,02ch,09dh,000h	; ae9d  .............,..
	defb 000h,009h,000h,000h,000h,000h,09dh,000h,000h,000h,01ch,000h,000h,000h,068h,000h	; aead  ..............h.
	defb 000h,000h,01ch,000h,000h,000h,068h,000h,000h,000h,000h,000h,000h,042h,09dh,000h	; aebd  ......h......B..
	defb 000h	; aecd

; ----------------------------------------------------------------------
; DATOS e2B_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaece..0xaed3  (5 bytes)
DATA_e2B_lista1:
	defb 010h,012h,010h,013h,025h	; aece

; ----------------------------------------------------------------------
; DATOS e2B_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaed3..0xaed4  (1 bytes)
DATA_e2B_lista2:
	defb 01ch	; aed3

; ----------------------------------------------------------------------
; DATOS e2B_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaed4..0xaed7  (3 bytes)
DATA_e2B_lista3:
	defb 0ffh,0ffh,0ffh	; aed4

; ----------------------------------------------------------------------
; DATOS e2B_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaed7..0xaedc  (5 bytes)
DATA_e2B_lista4:
	defb 001h,000h,000h,0ddh,0aeh	; aed7

; ======================================================================
; CODIGO 0xaedc..0xaede  (2 bytes)
; ======================================================================


e2B_herido:		; La palabra 5 del enemigo 0x2B: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aedc   ; nada: la rutina esta vacia
e2B_parte_0:		; Al enemigo 0x2B le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aedd   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e2C_lista: la lista del enemigo 0x2C: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaede..0xaeea  (12 bytes)
DATA_e2C_lista:
	defb 0eah,0aeh,03bh,0afh,040h,0afh,041h,0afh,044h,0afh,049h,0afh	; aede  ....@.A.D.I.

; ----------------------------------------------------------------------
; DATOS e2C_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaeea..0xaf3b  (81 bytes)
DATA_e2C_partes:
	defb 00ah,000h,000h,000h,013h,000h,0e8h,000h,000h,02ah,000h,000h,000h,000h,0e8h,000h	; aeea  .........*......
	defb 000h,000h,000h,000h,000h,000h,0e8h,000h,000h,006h,000h,000h,000h,000h,0e8h,000h	; aefa  ................
	defb 000h,000h,000h,06ch,000h,000h,0e8h,000h,000h,006h,000h,000h,000h,000h,0e8h,000h	; af0a  ...l............
	defb 000h,000h,000h,000h,000h,051h,0e8h,000h,000h,000h,01ah,000h,000h,000h,09bh,000h	; af1a  .....Q..........
	defb 000h,000h,01ah,000h,000h,000h,09bh,000h,000h,000h,000h,000h,000h,051h,0e8h,000h	; af2a  .............Q..
	defb 000h	; af3a

; ----------------------------------------------------------------------
; DATOS e2C_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf3b..0xaf40  (5 bytes)
DATA_e2C_lista1:
	defb 013h,011h,00fh,01bh,034h	; af3b

; ----------------------------------------------------------------------
; DATOS e2C_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf40..0xaf41  (1 bytes)
DATA_e2C_lista2:
	defb 01dh	; af40

; ----------------------------------------------------------------------
; DATOS e2C_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf41..0xaf44  (3 bytes)
DATA_e2C_lista3:
	defb 0ffh,0ffh,0ffh	; af41

; ----------------------------------------------------------------------
; DATOS e2C_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf44..0xaf49  (5 bytes)
DATA_e2C_lista4:
	defb 001h,000h,000h,04ah,0afh	; af44

; ======================================================================
; CODIGO 0xaf49..0xaf4b  (2 bytes)
; ======================================================================


e2C_herido:		; La palabra 5 del enemigo 0x2C: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af49   ; nada: la rutina esta vacia
e2C_parte_0:		; Al enemigo 0x2C le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af4a   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e18_lista: la lista del enemigo 0x18: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf4b..0xaf57  (12 bytes)
DATA_e18_lista:
	defb 057h,0afh,0a8h,0afh,0adh,0afh,0aeh,0afh,0b1h,0afh,0b6h,0afh	; af4b  W...........

; ----------------------------------------------------------------------
; DATOS e18_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf57..0xafa8  (81 bytes)
DATA_e18_partes:
	defb 00ah,000h,000h,000h,024h,03eh,07ah,000h,000h,000h,000h,000h,000h,000h,07ah,000h	; af57  ....$>z.......z.
	defb 01bh,000h,000h,000h,000h,03eh,07ah,000h,000h,000h,000h,000h,000h,000h,07ah,000h	; af67  .....>z.......z.
	defb 000h,000h,018h,000h,000h,000h,051h,000h,000h,026h,000h,000h,000h,000h,07ah,000h	; af77  ......Q..&....z.
	defb 000h,000h,000h,03ch,000h,000h,07ah,000h,000h,000h,000h,000h,000h,000h,07ah,000h	; af87  ...<..z.......z.
	defb 000h,000h,018h,000h,000h,000h,051h,000h,000h,000h,000h,054h,000h,000h,07ah,000h	; af97  ......Q....T..z.
	defb 000h	; afa7

; ----------------------------------------------------------------------
; DATOS e18_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafa8..0xafad  (5 bytes)
DATA_e18_lista1:
	defb 010h,010h,012h,012h,023h	; afa8

; ----------------------------------------------------------------------
; DATOS e18_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafad..0xafae  (1 bytes)
DATA_e18_lista2:
	defb 01bh	; afad

; ----------------------------------------------------------------------
; DATOS e18_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafae..0xafb1  (3 bytes)
DATA_e18_lista3:
	defb 0ffh,0ffh,0ffh	; afae

; ----------------------------------------------------------------------
; DATOS e18_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafb1..0xafb6  (5 bytes)
DATA_e18_lista4:
	defb 001h,000h,000h,0b7h,0afh	; afb1

; ======================================================================
; CODIGO 0xafb6..0xafb8  (2 bytes)
; ======================================================================


e18_herido:		; La palabra 5 del enemigo 0x18: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afb6   ; nada: la rutina esta vacia
e18_parte_0:		; Al enemigo 0x18 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;afb7   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e2A_dibujo: el dibujo del enemigo 0x2A: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xafb8..0xb004  (76 bytes)
DATA_e2A_dibujo:
	defb 004h,0b0h,064h,0b0h,0c4h,0b0h,0c7h,0b0h,02bh,0b1h,02ch,0b1h,006h,004h,000h,000h	; afb8  ..d.....+.,.....
	defb 000h,000h,000h,001h,001h,001h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h	; afc8  ................
	defb 000h,001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h,000h,001h,001h,000h	; afd8  ................
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; afe8  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; aff8  ............

; ----------------------------------------------------------------------
; DATOS e2A_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb004..0xb064  (96 bytes)
DATA_e2A_dib0:
	defb 000h,000h,000h,001h,000h,000h,002h,003h,000h,000h,004h,005h,000h,000h,006h,000h	; b004  ................
	defb 000h,007h,000h,00dh,008h,009h,00eh,00fh,00ah,00bh,010h,011h,00ch,000h,012h,000h	; b014  ................
	defb 000h,013h,000h,019h,014h,015h,01ah,01bh,016h,017h,01ch,01dh,018h,000h,01eh,000h	; b024  ................
	defb 000h,01fh,026h,027h,020h,021h,028h,029h,022h,023h,02ah,02bh,024h,025h,02ch,02dh	; b034  ..&' !()"#*+$%,-
	defb 02eh,02fh,036h,037h,030h,031h,038h,039h,032h,033h,03ah,03bh,034h,035h,03ch,03dh	; b044  ./67018923:.45<=
	defb 03eh,03fh,046h,047h,040h,041h,048h,049h,042h,043h,04ah,04bh,044h,045h,04ch,04dh	; b054  >?FG@AHIBCJKDELM

; ----------------------------------------------------------------------
; DATOS e2A_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb064..0xb0c4  (96 bytes)
DATA_e2A_dib1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b064  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b074  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b084  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b094  ................
	defb 000h,000h,052h,053h,04eh,04fh,054h,055h,050h,051h,056h,057h,000h,000h,058h,059h	; b0a4  ..RSNOTUPQVW..XY
	defb 05ah,05bh,062h,063h,05ch,05dh,064h,065h,05eh,05fh,066h,067h,060h,061h,068h,069h	; b0b4  Z[bc\]de^_fg`ahi

; ----------------------------------------------------------------------
; DATOS e2A_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0c4..0xb0c7  (3 bytes)
DATA_e2A_dib2:
	defb 000h,000h,0ffh	; b0c4

; ----------------------------------------------------------------------
; DATOS e2A_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0c7..0xb0c9  (2 bytes)
DATA_e2A_dib3:
	defb 0c9h,0b0h	; b0c7

; ----------------------------------------------------------------------
; DATOS e2A_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb0c9..0xb12b  (98 bytes)
DATA_e2A_dib3_1:
	defb 001h,0ffh,000h,000h,000h,001h,000h,000h,002h,003h,000h,000h,004h,005h,000h,000h	; b0c9  ................
	defb 006h,000h,000h,007h,000h,00dh,008h,009h,00eh,00fh,00ah,00bh,010h,011h,00ch,000h	; b0d9  ................
	defb 012h,000h,000h,013h,000h,019h,014h,015h,01ah,01bh,016h,017h,01ch,01dh,018h,000h	; b0e9  ................
	defb 01eh,000h,071h,072h,074h,075h,073h,021h,076h,029h,022h,023h,02ah,02bh,024h,025h	; b0f9  ..qrtus!v)"#*+$%
	defb 02ch,02dh,077h,078h,07ah,07bh,079h,031h,07ch,039h,032h,033h,03ah,03bh,034h,035h	; b109  ,-wxz{y1|923:.45
	defb 03ch,03dh,000h,07dh,046h,047h,07eh,041h,048h,049h,042h,043h,04ah,04bh,044h,045h	; b119  <=.}FG~AHIBCJKDE
	defb 04ch,04dh	; b129

; ----------------------------------------------------------------------
; DATOS e2A_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb12b..0xb139  (14 bytes)
DATA_e2A_dib4:
	defb 0ffh,034h,0b1h,038h,0b1h,038h,0b1h,034h,0b1h,001h,0fch,001h,0ffh,0ffh	; b12b  .4.8.8.4......

; ----------------------------------------------------------------------
; DATOS e2B_dibujo: el dibujo del enemigo 0x2B: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb139..0xb18d  (84 bytes)
DATA_e2B_dibujo:
	defb 08dh,0b1h,0e1h,0b1h,035h,0b2h,038h,0b2h,044h,0b2h,045h,0b2h,007h,004h,007h,000h	; b139  ....5.8.D.E.....
	defb 000h,000h,000h,00ah,004h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b149  ................
	defb 001h,00ah,00ah,003h,001h,002h,002h,003h,000h,004h,004h,000h,005h,006h,006h,007h	; b159  ................
	defb 000h,008h,009h,000h,000h,008h,009h,000h,000h,00ah,00ah,000h,001h,00ah,00ah,003h	; b169  ................
	defb 001h,002h,002h,003h,001h,004h,004h,000h,005h,006h,006h,007h,000h,008h,009h,000h	; b179  ................
	defb 000h,008h,009h,000h	; b189

; ----------------------------------------------------------------------
; DATOS e2B_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb18d..0xb1e1  (84 bytes)
DATA_e2B_dib0:
	defb 000h,083h,089h,08ah,090h,091h,097h,098h,000h,09eh,000h,000h,092h,093h,099h,09ah	; b18d  ................
	defb 094h,095h,09bh,09ch,088h,000h,08fh,000h,096h,000h,09dh,000h,09fh,0a0h,0a3h,0a4h	; b19d  ................
	defb 0a1h,0a2h,0a5h,0a6h,000h,000h,0ach,0adh,0a7h,0a8h,0aeh,0afh,0a9h,0aah,0b0h,0b1h	; b1ad  ................
	defb 0abh,000h,0b2h,0b3h,0b4h,0b5h,0b8h,0b9h,000h,0bch,0bfh,0c0h,0b6h,0b7h,0bah,0bbh	; b1bd  ................
	defb 0bdh,0beh,000h,0c1h,000h,000h,07fh,080h,000h,000h,081h,082h,084h,085h,08bh,08ch	; b1cd  ................
	defb 086h,087h,08dh,08eh	; b1dd

; ----------------------------------------------------------------------
; DATOS e2B_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb1e1..0xb235  (84 bytes)
DATA_e2B_dib1:
	defb 000h,0c9h,000h,0cfh,000h,0d5h,000h,0dbh,000h,0e0h,000h,000h,0d6h,0d7h,0dch,0ddh	; b1e1  ................
	defb 0d8h,0d9h,0deh,0dfh,0ceh,000h,0d4h,000h,0dah,000h,000h,000h,0e1h,0e2h,0e5h,0e6h	; b1f1  ................
	defb 0e3h,0e4h,0e7h,0e8h,000h,000h,0eeh,0efh,0e9h,0eah,0f0h,0f1h,0ebh,0ech,0f2h,000h	; b201  ................
	defb 0edh,000h,0f3h,0f4h,0f5h,0f6h,0f8h,0f9h,000h,0fch,000h,0feh,0f7h,000h,0fah,0fbh	; b211  ................
	defb 000h,0fdh,000h,0ffh,000h,000h,0c6h,0c7h,000h,000h,0c8h,000h,0cah,0cbh,0d0h,0d1h	; b221  ................
	defb 0cch,0cdh,0d2h,0d3h	; b231

; ----------------------------------------------------------------------
; DATOS e2B_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb235..0xb238  (3 bytes)
DATA_e2B_dib2:
	defb 000h,000h,0ffh	; b235

; ----------------------------------------------------------------------
; DATOS e2B_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb238..0xb23a  (2 bytes)
DATA_e2B_dib3:
	defb 03ah,0b2h	; b238

; ----------------------------------------------------------------------
; DATOS e2B_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb23a..0xb244  (10 bytes)
DATA_e2B_dib3_1:
	defb 004h,0ffh,09fh,0c2h,0a3h,0c4h,0c3h,0a2h,0c5h,0a6h	; b23a  ..........

; ----------------------------------------------------------------------
; DATOS e2B_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb244..0xb256  (18 bytes)
DATA_e2B_dib4:
	defb 0ffh,04dh,0b2h,055h,0b2h,055h,0b2h,055h,0b2h,0fdh,001h,001h,0feh,037h,01fh,001h	; b244  .M.U.U.U.....7..
	defb 0ffh,0ffh	; b254

; ----------------------------------------------------------------------
; DATOS e2C_dibujo: el dibujo del enemigo 0x2C: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb256..0xb2ae  (88 bytes)
DATA_e2C_dibujo:
	defb 0aeh,0b2h,006h,0b3h,05eh,0b3h,061h,0b3h,06dh,0b3h,06eh,0b3h,006h,005h,00ch,000h	; b256  ....^.a.m.n.....
	defb 001h,000h,000h,00ah,005h,002h,000h,000h,000h,000h,000h,000h,000h,00ah,00ah,000h	; b266  ................
	defb 000h,001h,00ah,00ah,003h,000h,001h,002h,002h,003h,000h,004h,005h,005h,006h,006h	; b276  ................
	defb 004h,007h,007h,000h,000h,000h,008h,009h,009h,000h,000h,00ah,00ah,000h,000h,001h	; b286  ................
	defb 00ah,00ah,003h,000h,001h,002h,002h,003h,000h,004h,005h,005h,006h,006h,004h,007h	; b296  ................
	defb 007h,009h,000h,000h,008h,009h,009h,000h	; b2a6  ........

; ----------------------------------------------------------------------
; DATOS e2C_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2ae..0xb306  (88 bytes)
DATA_e2C_dib0:
	defb 000h,009h,000h,00fh,000h,015h,000h,01bh,016h,017h,01ch,01dh,018h,019h,01eh,01fh	; b2ae  ................
	defb 00eh,000h,014h,000h,01ah,000h,020h,000h,000h,021h,02ah,02bh,034h,035h,03bh,03ch	; b2be  ...... ..!*+45.<
	defb 022h,023h,02ch,02dh,024h,025h,02eh,02fh,026h,027h,030h,031h,028h,029h,032h,033h	; b2ce  "#,-$%./&'01()23
	defb 036h,037h,03dh,03eh,038h,039h,03fh,040h,042h,043h,047h,048h,03ah,000h,041h,000h	; b2de  67=>89?@BCGH:.A.
	defb 044h,045h,000h,049h,046h,000h,04ah,000h,093h,001h,004h,005h,002h,003h,006h,007h	; b2ee  DE.IF.J.........
	defb 00ah,00bh,010h,011h,00ch,00dh,012h,013h	; b2fe  ........

; ----------------------------------------------------------------------
; DATOS e2C_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb306..0xb35e  (88 bytes)
DATA_e2C_dib1:
	defb 000h,059h,000h,05fh,000h,065h,000h,06bh,066h,067h,06ch,06dh,068h,069h,06eh,06fh	; b306  .Y._.e.kfglmhino
	defb 05eh,000h,064h,000h,06ah,000h,070h,000h,000h,071h,000h,077h,07fh,080h,085h,086h	; b316  ^.d.j.p..q.w....
	defb 072h,073h,078h,079h,074h,075h,07ah,07bh,076h,000h,07ch,07dh,000h,000h,07eh,000h	; b326  rsxytuz{v.|}..~.
	defb 081h,082h,087h,088h,083h,084h,089h,08ah,08bh,08ch,08fh,090h,000h,000h,000h,000h	; b336  ................
	defb 000h,08dh,000h,091h,08eh,000h,092h,000h,000h,053h,055h,056h,054h,000h,057h,058h	; b346  .........SUVT.WX
	defb 05ah,05bh,060h,061h,05ch,05dh,062h,063h	; b356  Z[`a\]bc

; ----------------------------------------------------------------------
; DATOS e2C_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb35e..0xb361  (3 bytes)
DATA_e2C_dib2:
	defb 000h,000h,0ffh	; b35e

; ----------------------------------------------------------------------
; DATOS e2C_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb361..0xb363  (2 bytes)
DATA_e2C_dib3:
	defb 063h,0b3h	; b361

; ----------------------------------------------------------------------
; DATOS e2C_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb363..0xb36d  (10 bytes)
DATA_e2C_dib3_1:
	defb 005h,0ffh,04bh,04ch,04fh,050h,04dh,04eh,051h,052h	; b363  ..KLOPMNQR

; ----------------------------------------------------------------------
; DATOS e2C_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb36d..0xb37e  (17 bytes)
DATA_e2C_dib4:
	defb 0ffh,076h,0b3h,07dh,0b3h,07dh,0b3h,07dh,0b3h,0fdh,001h,001h,0feh,035h,01fh,0ffh	; b36d  .v.}.}.}.....5..
	defb 0ffh	; b37d

; ----------------------------------------------------------------------
; DATOS e18_dibujo: el dibujo del enemigo 0x18: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb37e..0xb3d6  (88 bytes)
DATA_e18_dibujo:
	defb 0d6h,0b3h,01eh,0b4h,066h,0b4h,07ch,0b4h,0bfh,0b4h,0c0h,0b4h,005h,006h,002h,000h	; b37e  ....f.|.........
	defb 000h,000h,002h,00ah,00ah,004h,007h,003h,000h,000h,008h,006h,000h,00ah,000h,002h	; b38e  ................
	defb 000h,000h,000h,00ah,001h,003h,004h,000h,000h,005h,006h,006h,009h,000h,000h,005h	; b39e  ................
	defb 007h,008h,009h,000h,000h,005h,000h,000h,009h,000h,000h,00ah,000h,002h,000h,000h	; b3ae  ................
	defb 000h,00ah,021h,023h,004h,000h,000h,005h,026h,026h,009h,000h,000h,005h,007h,008h	; b3be  ..!#....&&......
	defb 009h,000h,005h,005h,000h,000h,009h,009h	; b3ce  ........

; ----------------------------------------------------------------------
; DATOS e18_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb3d6..0xb41e  (72 bytes)
DATA_e18_dib0:
	defb 009h,00ah,011h,012h,000h,000h,005h,006h,00bh,00ch,013h,014h,00dh,00eh,015h,016h	; b3d6  ................
	defb 017h,018h,01fh,020h,027h,028h,02dh,02eh,000h,033h,000h,038h,034h,035h,039h,03ah	; b3e6  ... '(-..3.8459:
	defb 019h,01ah,021h,022h,01bh,01ch,023h,024h,029h,02ah,02fh,030h,029h,02ah,02fh,030h	; b3f6  ..!"..#$)*/0)*/0
	defb 01dh,01eh,025h,026h,02bh,02ch,031h,032h,036h,037h,03bh,03ch,000h,000h,03dh,000h	; b406  ..%&+,1267.<..=.
	defb 001h,002h,003h,004h,007h,008h,00fh,010h	; b416  ........

; ----------------------------------------------------------------------
; DATOS e18_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb41e..0xb466  (72 bytes)
DATA_e18_dib1:
	defb 009h,00ah,011h,012h,000h,000h,000h,000h,00bh,00ch,013h,014h,049h,000h,04bh,000h	; b41e  ............I.K.
	defb 04ch,04dh,050h,020h,000h,053h,000h,057h,000h,000h,000h,000h,059h,05ah,05dh,05eh	; b42e  LMP .S.W....YZ]^
	defb 019h,01ah,021h,022h,01bh,01ch,023h,024h,054h,055h,000h,000h,054h,055h,000h,000h	; b43e  ..!"..#$TU..TU..
	defb 04eh,04fh,051h,052h,056h,000h,058h,000h,05bh,05ch,05fh,060h,000h,000h,000h,000h	; b44e  NOQRV.X.[\_`....
	defb 000h,000h,046h,047h,000h,048h,000h,04ah	; b45e  ..FG.H.J

; ----------------------------------------------------------------------
; DATOS e18_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb466..0xb47c  (22 bytes)
DATA_e18_dib2:
	defb 001h,000h,001h,002h,001h,0ffh,070h,0b4h,076h,0b4h,002h,0ffh,000h,000h,061h,062h	; b466  ......p.v.....ab
	defb 002h,0ffh,000h,000h,063h,064h	; b476

; ----------------------------------------------------------------------
; DATOS e18_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb47c..0xb48a  (14 bytes)
DATA_e18_dib3:
	defb 08ah,0b4h,08ah,0b4h,090h,0b4h,097h,0b4h,0a1h,0b4h,0abh,0b4h,0b5h,0b4h	; b47c  ..............

; ----------------------------------------------------------------------
; DATOS e18_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb48a..0xb490  (6 bytes)
DATA_e18_dib3_1:
	defb 007h,0ffh,042h,043h,044h,045h	; b48a

; ----------------------------------------------------------------------
; DATOS e18_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb490..0xb497  (7 bytes)
DATA_e18_dib3_3:
	defb 008h,0ffh,042h,043h,044h,045h,00ah	; b490

; ----------------------------------------------------------------------
; DATOS e18_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb497..0xb4a1  (10 bytes)
DATA_e18_dib3_4:
	defb 00ah,0ffh,03eh,002h,003h,004h,007h,008h,00fh,010h	; b497  ..>.......

; ----------------------------------------------------------------------
; DATOS e18_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb4a1..0xb4ab  (10 bytes)
DATA_e18_dib3_5:
	defb 00ah,0ffh,03eh,03fh,003h,004h,007h,008h,00fh,010h	; b4a1  ..>?......

; ----------------------------------------------------------------------
; DATOS e18_dib3_6: la lista 6 de la dib3, hasta 0xFF
;   0xb4ab..0xb4b5  (10 bytes)
DATA_e18_dib3_6:
	defb 00ah,0ffh,03eh,03fh,003h,041h,007h,008h,00fh,010h	; b4ab  ..>?.A....

; ----------------------------------------------------------------------
; DATOS e18_dib3_7: la lista 7 de la dib3, hasta 0xFF
;   0xb4b5..0xb4bf  (10 bytes)
DATA_e18_dib3_7:
	defb 00ah,0ffh,03eh,03fh,040h,041h,007h,008h,00fh,010h	; b4b5  ..>?@A....

; ----------------------------------------------------------------------
; DATOS e18_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb4bf..0xb600  (321 bytes)
DATA_e18_dib4:
	defb 0ffh,0c8h,0b4h,0dbh,0b4h,0e2h,0b4h,0e3h,0b4h,000h,004h,0feh,004h,015h,005h,0feh	; b4bf  ................
	defb 004h,01ah,006h,0feh,00ah,01ah,007h,0feh,00ah,015h,007h,0ffh,002h,002h,0feh,038h	; b4cf  ...............8
	defb 028h,002h,0ffh,0ffh,003h,003h,0feh,038h,038h,003h,0ffh,000h,000h,000h,000h,000h	; b4df  (......88.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b50f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b51f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b52f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b53f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b54f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b55f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b56f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ef  ................
	defb 000h	; b5ff
