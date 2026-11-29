; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d3_D2 (se ejecuta en 0xAE00)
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
	defb 045h,016h,0aeh,048h,0afh,029h,0b0h,046h,016h,0aeh,000h,000h,06bh,0b4h,047h,0abh	; ae00  E..H.).F....k.G.
	defb 0aeh,0d0h,0afh,000h,0aah,000h	; ae10

; ----------------------------------------------------------------------
; DATOS e45_lista: la lista del enemigo 0x45: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae16..0xae22  (12 bytes)
DATA_e45_lista:
	defb 022h,0aeh,093h,0aeh,098h,0aeh,099h,0aeh,09ch,0aeh,0a1h,0aeh	; ae16  "...........

; ----------------------------------------------------------------------
; DATOS e45_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae22..0xae93  (113 bytes)
DATA_e45_partes:
	defb 00eh,019h,000h,000h,074h,000h,0ffh,000h,000h,000h,000h,000h,000h,028h,0ffh,000h	; ae22  ....t........(..
	defb 000h,014h,000h,000h,000h,014h,0ffh,000h,000h,000h,000h,05dh,000h,000h,0ffh,000h	; ae32  ...........]....
	defb 000h,000h,000h,06fh,000h,014h,0ffh,000h,000h,000h,000h,05dh,000h,000h,0ffh,000h	; ae42  ...o.......]....
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; ae52  ................
	defb 000h,019h,000h,000h,000h,000h,0ffh,000h,000h,009h,000h,000h,000h,000h,02ah,000h	; ae62  ..............*.
	defb 000h,009h,000h,000h,000h,000h,02ah,000h,000h,009h,000h,000h,000h,000h,02ah,000h	; ae72  ......*.......*.
	defb 000h,009h,000h,000h,000h,000h,02ah,000h,000h,014h,000h,000h,000h,014h,0ffh,000h	; ae82  ......*.........
	defb 000h	; ae92

; ----------------------------------------------------------------------
; DATOS e45_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae93..0xae98  (5 bytes)
DATA_e45_lista1:
	defb 000h,000h,000h,000h,000h	; ae93

; ----------------------------------------------------------------------
; DATOS e45_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae98..0xae99  (1 bytes)
DATA_e45_lista2:
	defb 039h	; ae98

; ----------------------------------------------------------------------
; DATOS e45_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae99..0xae9c  (3 bytes)
DATA_e45_lista3:
	defb 0ffh,0ffh,0ffh	; ae99

; ----------------------------------------------------------------------
; DATOS e45_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae9c..0xaea1  (5 bytes)
DATA_e45_lista4:
	defb 001h,000h,000h,0aah,0aeh	; ae9c

; ======================================================================
; CODIGO 0xaea1..0xaeab  (10 bytes)
; ======================================================================


e45_herido:		; La palabra 5 del enemigo 0x45: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	set 6,(ix+01ch)		;aea1   ; el bit 6 de +1C del enemigo (combate 0x8B06 lo mira al volver)
	ld (ix+019h),001h		;aea5   ; +19 = 1 (el suceso 3 lo espera)
	ret			;aea9   ; vuelve
e45_parte_0:		; Al enemigo 0x45 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aeaa   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e47_lista: la lista del enemigo 0x47: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaeab..0xaeb7  (12 bytes)
DATA_e47_lista:
	defb 0b7h,0aeh,038h,0afh,03dh,0afh,03eh,0afh,041h,0afh,046h,0afh	; aeab  ..8.=.>.A.F.

; ----------------------------------------------------------------------
; DATOS e47_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaeb7..0xaf38  (129 bytes)
DATA_e47_partes:
	defb 010h,033h,000h,000h,087h,000h,0ffh,000h,000h,00ah,000h,094h,000h,018h,0ffh,000h	; aeb7  .3..............
	defb 000h,05bh,000h,000h,000h,067h,0ffh,000h,000h,00ah,000h,094h,000h,018h,0ffh,000h	; aec7  .[...g..........
	defb 000h,033h,000h,000h,000h,000h,0ffh,000h,000h,00ah,000h,000h,000h,000h,0b5h,000h	; aed7  .3..............
	defb 000h,000h,000h,000h,000h,028h,0feh,000h,000h,000h,000h,000h,000h,028h,0feh,000h	; aee7  .....(.......(..
	defb 000h,00ah,000h,000h,000h,000h,0b5h,000h,000h,00ah,000h,000h,000h,000h,0b5h,000h	; aef7  ................
	defb 000h,000h,029h,000h,000h,000h,048h,000h,000h,000h,029h,000h,000h,000h,048h,000h	; af07  ..)...H...)...H.
	defb 000h,000h,000h,0bah,000h,018h,0feh,000h,000h,000h,029h,000h,000h,000h,048h,000h	; af17  ..........)...H.
	defb 000h,00ah,000h,000h,000h,000h,0b5h,000h,000h,000h,029h,000h,000h,000h,048h,000h	; af27  ..........)...H.
	defb 000h	; af37

; ----------------------------------------------------------------------
; DATOS e47_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf38..0xaf3d  (5 bytes)
DATA_e47_lista1:
	defb 000h,000h,000h,000h,000h	; af38

; ----------------------------------------------------------------------
; DATOS e47_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf3d..0xaf3e  (1 bytes)
DATA_e47_lista2:
	defb 040h	; af3d

; ----------------------------------------------------------------------
; DATOS e47_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf3e..0xaf41  (3 bytes)
DATA_e47_lista3:
	defb 080h,080h,080h	; af3e

; ----------------------------------------------------------------------
; DATOS e47_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf41..0xaf46  (5 bytes)
DATA_e47_lista4:
	defb 001h,000h,000h,047h,0afh	; af41

; ======================================================================
; CODIGO 0xaf46..0xaf48  (2 bytes)
; ======================================================================


e47_herido:		; La palabra 5 del enemigo 0x47: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af46   ; nada: la rutina esta vacia
e47_parte_0:		; Al enemigo 0x47 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af47   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e45_sucesos: los sucesos del enemigo 0x45: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xaf48..0xaf4f  (7 bytes)
DATA_e45_sucesos:
	defb 003h,04fh,0afh,008h,07bh,0afh,0ffh	; af48

; ======================================================================
; CODIGO 0xaf4f..0xafd0  (129 bytes)
; ======================================================================


e45_suceso_3:		; El suceso 3 del enemigo 0x45 (pagina1_d1 0x7F83 ficha_bc, lista 0xAF48)
	bit 0,(ix+019h)		;af4f   ; el bit 0 de +19 (lo pone 0xAEA5)?
	ret z			;af53   ; no: nada
	xor a			;af54   ; 0xC2CF = 0
	ld (0c2cfh),a		;af55
	ld a,04ah		;af58   ; el sonido 0x4A...
	call 00257h		;af5a   ; -> motor L_0257 | ...(motor 0x0257)
	ld a,0abh		;af5d   ; y el 0xAB
	call 00257h		;af5f   ; -> motor L_0257
	ld de,00000h		;af62   ; DE = 0 (donde sale, 0x400C)
	ld a,046h		;af65   ; el enemigo 0x46...
	call 0400ch		;af67   ; -> pagina1_d1 L_400C | ...en lugar del primero (pagina1_d1 0x7EE0 enemigo_cambia_p)
	ld a,030h		;af6a   ; el aviso 0x30...
	call 04006h		;af6c   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ld de,00400h		;af6f   ; DE = 0x0400
	ld a,047h		;af72   ; y despues el 0x47
	call 0400ch		;af74   ; -> pagina1_d1 L_400C
	call 04021h		;af77   ; -> pagina1_d1 L_4021 | pagina1_d1 0x4E07
	ret			;af7a   ; vuelve
e45_suceso_8:		; El suceso 8 del enemigo 0x45 (pagina1_d1 0x7F83 ficha_bc, lista 0xAF48)
	ld a,(0c760h)		;af7b   ; el ataque del enemigo (0xC760)...
	cp 004h		;af7e   ; ...es el 4?
	ret nz			;af80   ; no: nada
	ld de,01422h		;af81   ; la bandera 0x1422...
	call 04012h		;af84   ; -> pagina1_d1 L_4012 | ...(pagina1_d1 0x4012: motor lee_variable)
	or a			;af87   ; puesta?
	jr nz,L_AFB4		;af88   ; si: 0xAFB4, se salva
	ld a,004h		;af8a   ; sin ella: el ataque 4 (0xC760 y 0xC761)...
	ld (0c760h),a		;af8c
	ld (0c761h),a		;af8f
	xor a			;af92   ; ...y la vida del jugador a 0
	ld (0ce81h),a		;af93   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ld (0c762h),a		;af96   ; 0xC762 = 0
	call 04015h		;af99   ; -> pagina1_d1 L_4015 | pagina1_d1 0x5907
	call 0401bh		;af9c   ; -> pagina1_d1 L_401B | combate 0x93F5
	ld a,027h		;af9f   ; el aviso 0x27...
	call 04006h		;afa1   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ld a,0ffh		;afa4   ; combate 0x9361 con A = 0xFF
	call 04018h		;afa6   ; -> pagina1_d1 L_4018
	call 04027h		;afa9   ; -> pagina1_d1 L_4027 | pagina1_d1 0x4F91
	xor a			;afac   ; 0xC760 y 0xC761 a 0
	ld (0c760h),a		;afad
	ld (0c761h),a		;afb0
	ret			;afb3   ; vuelve
L_AFB4:
	ld a,004h		;afb4   ; con la bandera: el ataque 4...
	ld (0c760h),a		;afb6
	ld (0c761h),a		;afb9
	xor a			;afbc   ; 0xC762 = 0
	ld (0c762h),a		;afbd
	call 04015h		;afc0   ; -> pagina1_d1 L_4015 | pagina1_d1 0x5907
	ld a,028h		;afc3   ; el aviso 0x28...
	call 04006h		;afc5   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	xor a			;afc8   ; 0xC760 y 0xC761 a 0
	ld (0c760h),a		;afc9
	ld (0c761h),a		;afcc
	ret			;afcf   ; vuelve

; ----------------------------------------------------------------------
; DATOS e47_sucesos: los sucesos del enemigo 0x47: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xafd0..0xafd4  (4 bytes)
DATA_e47_sucesos:
	defb 008h,0d4h,0afh,0ffh	; afd0

; ======================================================================
; CODIGO 0xafd4..0xb029  (85 bytes)
; ======================================================================


e47_suceso_8:		; El suceso 8 del enemigo 0x47 (pagina1_d1 0x7F83 ficha_bc, lista 0xAFD0)
	ld a,(0c760h)		;afd4   ; el ataque del enemigo (0xC760)...
	cp 004h		;afd7   ; ...es el 4?
	ret nz			;afd9   ; no: nada
	ld de,01422h		;afda   ; la bandera 0x1422...
	call 04012h		;afdd   ; -> pagina1_d1 L_4012 | ...(pagina1_d1 0x4012: motor lee_variable)
	or a			;afe0   ; puesta?
	jr nz,L_B00D		;afe1   ; si: 0xB00D, se salva
	ld a,004h		;afe3   ; sin ella: el ataque 4 (0xC760 y 0xC761)...
	ld (0c760h),a		;afe5
	ld (0c761h),a		;afe8
	xor a			;afeb   ; ...y la vida del jugador a 0
	ld (0ce81h),a		;afec   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ld (0c762h),a		;afef   ; 0xC762 = 0
	call 04015h		;aff2   ; -> pagina1_d1 L_4015 | pagina1_d1 0x5907
	call 0401bh		;aff5   ; -> pagina1_d1 L_401B | combate 0x93F5
	ld a,027h		;aff8   ; el aviso 0x27...
	call 04006h		;affa   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ld a,0ffh		;affd   ; combate 0x9361 con A = 0xFF
	call 04018h		;afff   ; -> pagina1_d1 L_4018
	call 04027h		;b002   ; -> pagina1_d1 L_4027 | pagina1_d1 0x4F91
	xor a			;b005   ; 0xC760 y 0xC761 a 0
	ld (0c760h),a		;b006
	ld (0c761h),a		;b009
	ret			;b00c   ; vuelve
L_B00D:
	ld a,004h		;b00d   ; con la bandera: el ataque 4...
	ld (0c760h),a		;b00f
	ld (0c761h),a		;b012
	xor a			;b015   ; 0xC762 = 0
	ld (0c762h),a		;b016
	call 04015h		;b019   ; -> pagina1_d1 L_4015 | pagina1_d1 0x5907
	ld a,028h		;b01c   ; el aviso 0x28...
	call 04006h		;b01e   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	xor a			;b021   ; 0xC760 y 0xC761 a 0
	ld (0c760h),a		;b022
	ld (0c761h),a		;b025
	ret			;b028   ; vuelve

; ----------------------------------------------------------------------
; DATOS e45_dibujo: el dibujo del enemigo 0x45: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb029..0xb125  (252 bytes)
DATA_e45_dibujo:
	defb 025h,0b1h,025h,0b2h,025h,0b3h,07ah,0b3h,040h,0b4h,041h,0b4h,007h,010h,010h,000h	; b029  %.%.%.z.@.A.....
	defb 000h,000h,001h,00eh,004h,006h,006h,006h,005h,002h,005h,002h,000h,000h,000h,000h	; b039  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,000h,000h	; b049  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h,000h	; b059  ................
	defb 000h,000h,000h,002h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b069  ................
	defb 000h,000h,000h,003h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b079  ................
	defb 000h,000h,000h,005h,005h,000h,000h,000h,000h,000h,000h,000h,000h,00bh,000h,001h	; b089  ................
	defb 001h,000h,004h,005h,005h,006h,000h,009h,009h,000h,00dh,000h,000h,000h,000h,001h	; b099  ................
	defb 001h,000h,000h,007h,008h,000h,000h,009h,009h,000h,000h,000h,00fh,00fh,00fh,000h	; b0a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,00fh,00ah,000h,000h	; b0b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,00fh,00fh,000h,000h,000h	; b0c9  ................
	defb 000h,000h,002h,002h,002h,002h,000h,000h,000h,000h,000h,00fh,00fh,000h,000h,000h	; b0d9  ................
	defb 000h,000h,003h,003h,00eh,00eh,000h,000h,000h,000h,000h,00fh,00fh,00fh,000h,000h	; b0e9  ................
	defb 000h,004h,004h,005h,005h,006h,006h,000h,000h,000h,00fh,00fh,00fh,00bh,00fh,001h	; b0f9  ................
	defb 001h,004h,004h,005h,005h,006h,006h,009h,009h,00fh,00dh,00fh,00fh,001h,001h,001h	; b109  ................
	defb 001h,001h,007h,007h,008h,008h,009h,009h,009h,009h,009h,00fh	; b119  ............

; ----------------------------------------------------------------------
; DATOS e45_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb125..0xb225  (256 bytes)
DATA_e45_dib0:
	defb 022h,023h,030h,031h,024h,025h,032h,033h,001h,001h,0ffh,001h,03ah,03bh,046h,047h	; b125  "#01$%23....:.FG
	defb 03ch,03dh,048h,049h,03eh,03fh,04ah,04bh,040h,041h,04ch,04dh,002h,002h,002h,009h	; b135  <=HI>?JK@ALM....
	defb 007h,008h,00ah,00bh,058h,059h,05ah,05bh,002h,002h,05ch,002h,002h,00ch,002h,00fh	; b145  ....XYZ[..\.....
	defb 00dh,00eh,010h,011h,002h,002h,002h,002h,014h,015h,01ah,01bh,026h,027h,034h,035h	; b155  ............&'45
	defb 028h,029h,036h,037h,016h,017h,01ch,01dh,063h,064h,065h,066h,02ah,02bh,038h,039h	; b165  ()67....cdef*+89
	defb 069h,06ah,06fh,070h,012h,013h,067h,019h,002h,002h,002h,002h,06bh,06ch,071h,072h	; b175  ijop..g.....klqr
	defb 020h,021h,02eh,02fh,042h,043h,04eh,04fh,044h,045h,050h,051h,075h,076h,079h,07ah	; b185   !./BCNODEPQuvyz
	defb 077h,078h,07bh,07ch,022h,023h,030h,031h,024h,025h,032h,033h,03ah,03bh,07dh,047h	; b195  wx{|"#01$%23:.}G
	defb 03ch,03dh,048h,049h,03eh,03fh,04ah,04bh,040h,041h,04ch,07eh,001h,001h,001h,0ffh	; b1a5  <=HI>?JK@AL~....
	defb 003h,004h,005h,006h,01eh,01fh,02ch,02dh,054h,055h,056h,057h,06dh,06eh,073h,074h	; b1b5  ......,-TUVWmnst
	defb 05dh,05eh,060h,061h,05fh,002h,062h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h	; b1c5  ]^`a_.b.........
	defb 001h,002h,002h,002h,052h,001h,002h,052h,053h,0ffh,001h,053h,0ffh,0ffh,0ffh,0ffh	; b1d5  ....R..RS..S....
	defb 0ffh,001h,0ffh,001h,053h,0ffh,001h,0ffh,0ffh,001h,0ffh,001h,001h,0ffh,001h,0ffh	; b1e5  ....S...........
	defb 0ffh,001h,0ffh,001h,001h,0ffh,001h,0ffh,0ffh,001h,0ffh,001h,012h,013h,018h,019h	; b1f5  ................
	defb 014h,015h,01ah,068h,001h,0ffh,001h,0ffh,0ffh,001h,0ffh,001h,020h,021h,02eh,02fh	; b205  ...h........ !./
	defb 026h,027h,034h,035h,001h,0ffh,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b215  &'45............

; ----------------------------------------------------------------------
; DATOS e45_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb225..0xb325  (256 bytes)
DATA_e45_dib1:
	defb 002h,002h,02ch,02dh,002h,002h,02eh,02fh,001h,001h,0ffh,001h,036h,037h,042h,043h	; b225  ..,-.../....67BC
	defb 038h,039h,044h,045h,03ah,03bh,046h,047h,03ch,03dh,048h,049h,002h,002h,002h,00ah	; b235  89DE:.FG<=HI....
	defb 008h,009h,00bh,00ch,054h,055h,056h,057h,002h,002h,058h,002h,002h,00dh,002h,010h	; b245  ....TUVW..X.....
	defb 00eh,00fh,011h,012h,002h,002h,002h,002h,015h,016h,01bh,01ch,022h,023h,030h,031h	; b255  ............"#01
	defb 024h,025h,032h,033h,017h,018h,01dh,01eh,05eh,05fh,060h,061h,026h,027h,034h,035h	; b265  $%23....^_`a&'45
	defb 062h,063h,068h,069h,013h,014h,019h,01ah,002h,002h,002h,002h,064h,003h,06ah,06bh	; b275  bchi........d.jk
	defb 020h,021h,02ah,02bh,03eh,03fh,04ah,04bh,040h,041h,04ch,04dh,06eh,06fh,072h,073h	; b285   !*+>?JK@ALMnors
	defb 070h,071h,074h,075h,002h,002h,02ch,02dh,002h,002h,02eh,02fh,036h,037h,076h,043h	; b295  pqtu..,-.../67vC
	defb 038h,039h,044h,045h,03ah,03bh,046h,047h,03ch,03dh,048h,077h,001h,001h,001h,0ffh	; b2a5  89DE:.FG<=Hw....
	defb 004h,005h,006h,007h,01fh,065h,028h,029h,050h,051h,052h,053h,066h,067h,06ch,06dh	; b2b5  .....e()PQRSfglm
	defb 059h,05ah,05ch,05dh,05bh,002h,002h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h	; b2c5  YZ\][...........
	defb 001h,002h,002h,002h,04eh,001h,002h,04eh,04fh,0ffh,001h,04fh,0ffh,0ffh,0ffh,0ffh	; b2d5  ....N..NO..O....
	defb 0ffh,001h,0ffh,001h,04fh,0ffh,001h,0ffh,0ffh,001h,0ffh,001h,001h,0ffh,001h,0ffh	; b2e5  ....O...........
	defb 0ffh,001h,0ffh,001h,001h,0ffh,001h,0ffh,0ffh,001h,0ffh,001h,013h,014h,019h,01ah	; b2f5  ................
	defb 015h,016h,01bh,01ch,001h,0ffh,001h,0ffh,0ffh,001h,0ffh,001h,020h,021h,02ah,02bh	; b305  ............ !*+
	defb 022h,023h,030h,031h,001h,0ffh,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b315  "#01............

; ----------------------------------------------------------------------
; DATOS e45_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb325..0xb37a  (85 bytes)
DATA_e45_dib2:
	defb 000h,000h,001h,0ffh,02bh,0b3h,00ah,00ch,00bh,00dh,001h,009h,0ffh,085h,086h,092h	; b325  ....+...........
	defb 093h,0abh,0ach,0b8h,0b9h,09ah,09bh,0a6h,0a7h,0c0h,0c1h,0c8h,0c9h,081h,082h,08eh	; b335  ................
	defb 08fh,083h,084h,090h,091h,001h,001h,0ffh,001h,03ah,03bh,046h,047h,096h,097h,0a2h	; b345  .........:.FG...
	defb 0a3h,098h,099h,0a4h,0a5h,040h,041h,04ch,04dh,081h,082h,08eh,08fh,083h,084h,090h	; b355  .....@ALM.......
	defb 091h,03ah,03bh,07dh,047h,096h,097h,0a2h,0a3h,098h,099h,0a4h,0a5h,040h,041h,04ch	; b365  .:.}G........@AL
	defb 07eh,001h,001h,001h,0ffh	; b375

; ----------------------------------------------------------------------
; DATOS e45_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb37a..0xb388  (14 bytes)
DATA_e45_dib3:
	defb 088h,0b3h,09bh,0b3h,0aeh,0b3h,0c1h,0b3h,0d4h,0b3h,0f8h,0b3h,01ch,0b4h	; b37a  ..............

; ----------------------------------------------------------------------
; DATOS e45_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb388..0xb39b  (19 bytes)
DATA_e45_dib3_1:
	defb 003h,00eh,0ffh,002h,00ch,002h,00fh,00dh,00eh,087h,088h,05dh,05eh,089h,08ah,05fh	; b388  ...........]^.._
	defb 002h,062h,002h	; b398

; ----------------------------------------------------------------------
; DATOS e45_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb39b..0xb3ae  (19 bytes)
DATA_e45_dib3_2:
	defb 003h,00eh,0ffh,002h,00ch,002h,00fh,00dh,00eh,09ch,09dh,05dh,05eh,09eh,09fh,05fh	; b39b  ...........]^.._
	defb 002h,062h,002h	; b3ab

; ----------------------------------------------------------------------
; DATOS e45_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb3ae..0xb3c1  (19 bytes)
DATA_e45_dib3_3:
	defb 003h,00eh,0ffh,002h,00ch,002h,00fh,00dh,00eh,0adh,0aeh,05dh,05eh,0afh,0b0h,05fh	; b3ae  ...........]^.._
	defb 002h,062h,002h	; b3be

; ----------------------------------------------------------------------
; DATOS e45_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb3c1..0xb3d4  (19 bytes)
DATA_e45_dib3_4:
	defb 003h,00eh,0ffh,002h,00ch,002h,00fh,00dh,00eh,0c2h,0c3h,05dh,05eh,0c4h,0c5h,05fh	; b3c1  ...........]^.._
	defb 002h,062h,002h	; b3d1

; ----------------------------------------------------------------------
; DATOS e45_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb3d4..0xb3f8  (36 bytes)
DATA_e45_dib3_5:
	defb 004h,003h,00eh,0ffh,002h,002h,002h,08bh,07fh,080h,08ch,08dh,026h,027h,034h,035h	; b3d4  ............&'45
	defb 094h,095h,0a0h,0a1h,002h,00ch,002h,00fh,00dh,00eh,0c2h,0c3h,05dh,05eh,0c4h,0c5h	; b3e4  ............]^..
	defb 05fh,002h,062h,002h	; b3f4

; ----------------------------------------------------------------------
; DATOS e45_dib3_6: la lista 6 de la dib3, hasta 0xFF
;   0xb3f8..0xb41c  (36 bytes)
DATA_e45_dib3_6:
	defb 006h,003h,00eh,0ffh,0a8h,0a9h,0b1h,0b2h,002h,002h,0b3h,002h,0bah,0bbh,0c6h,0c7h	; b3f8  ................
	defb 020h,021h,02eh,02fh,002h,00ch,002h,00fh,00dh,00eh,0c2h,0c3h,05dh,05eh,0c4h,0c5h	; b408   !./........]^..
	defb 05fh,002h,062h,002h	; b418

; ----------------------------------------------------------------------
; DATOS e45_dib3_7: la lista 7 de la dib3, hasta 0xFF
;   0xb41c..0xb440  (36 bytes)
DATA_e45_dib3_7:
	defb 005h,003h,00eh,0ffh,016h,017h,0b4h,0b5h,063h,0aah,0b6h,0b7h,0bch,0bdh,038h,039h	; b41c  ........c.....89
	defb 0beh,0bfh,06fh,070h,002h,00ch,002h,00fh,00dh,00eh,0c2h,0c3h,05dh,05eh,0c4h,0c5h	; b42c  ..op........]^..
	defb 05fh,002h,062h,002h	; b43c

; ----------------------------------------------------------------------
; DATOS e45_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb440..0xb46b  (43 bytes)
DATA_e45_dib4:
	defb 0ffh,049h,0b4h,054h,0b4h,05fh,0b4h,05fh,0b4h,001h,002h,003h,004h,005h,005h,0feh	; b440  .I.T._._........
	defb 04bh,068h,005h,0ffh,001h,002h,003h,004h,006h,006h,0feh,04bh,097h,006h,0ffh,001h	; b450  Kh.........K....
	defb 002h,003h,004h,0fdh,007h,007h,0feh,04bh,080h,007h,0ffh	; b460  .......K...

; ----------------------------------------------------------------------
; DATOS e46_dibujo: el dibujo del enemigo 0x46: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb46b..0xb567  (252 bytes)
DATA_e46_dibujo:
	defb 067h,0b5h,067h,0b5h,0cbh,0b6h,0ceh,0b6h,0ceh,0b6h,0cfh,0b6h,007h,010h,000h,000h	; b46b  g.g.............
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b47b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b48b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b49b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h	; b4eb  ................
	defb 001h,001h,001h,001h,001h,001h,001h,000h,000h,000h,001h,001h,001h,000h,000h,001h	; b4fb  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,001h,001h,000h,000h,001h	; b50b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,001h,001h,000h,000h,001h	; b51b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,001h,001h,000h,000h,000h	; b52b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,000h,001h,001h,001h,001h,001h	; b53b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b54b  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b55b  ............

; ----------------------------------------------------------------------
; DATOS e46_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb567..0xb6cb  (356 bytes)
DATA_e46_dib0:
	defb 001h,001h,001h,001h,001h,002h,002h,002h,003h,004h,00ah,00bh,005h,006h,00ch,00dh	; b567  ................
	defb 007h,002h,00eh,00fh,008h,009h,010h,011h,07ch,07dh,081h,082h,07eh,07fh,083h,084h	; b577  ........|}..~...
	defb 080h,002h,085h,086h,002h,001h,002h,002h,001h,001h,001h,001h,001h,002h,001h,002h	; b587  ................
	defb 002h,002h,002h,01ah,012h,013h,01bh,01ch,014h,015h,01dh,01eh,016h,017h,01fh,020h	; b597  ...............
	defb 018h,019h,021h,022h,087h,088h,08fh,090h,089h,08ah,091h,092h,08bh,08ch,093h,094h	; b5a7  ..!"............
	defb 08dh,08eh,095h,096h,002h,002h,097h,002h,002h,001h,002h,001h,001h,002h,001h,002h	; b5b7  ................
	defb 002h,023h,002h,02ch,024h,025h,02dh,02eh,026h,027h,02fh,030h,028h,029h,031h,032h	; b5c7  .#.,$%-.&'/0()12
	defb 02ah,02bh,033h,034h,098h,099h,0a1h,0a2h,09ah,09bh,0a3h,0a4h,09ch,09dh,002h,002h	; b5d7  *+34............
	defb 09eh,09fh,002h,0a5h,0a0h,002h,0a6h,002h,002h,001h,002h,001h,001h,002h,001h,002h	; b5e7  ................
	defb 002h,035h,002h,002h,036h,037h,03ch,03dh,002h,002h,002h,002h,038h,039h,03eh,03fh	; b5f7  .5..67<=....89>?
	defb 03ah,03bh,040h,041h,0a7h,0a8h,0b0h,0b1h,0a9h,0aah,0b2h,0b3h,0abh,0ach,0b4h,0b5h	; b607  :.@A............
	defb 0adh,0aeh,0b6h,0b7h,0afh,002h,0b8h,002h,002h,001h,002h,001h,001h,002h,001h,001h	; b617  ................
	defb 042h,002h,002h,002h,002h,043h,049h,04ah,044h,045h,04bh,04ch,046h,047h,04dh,04eh	; b627  B....CIJDEKLFGMN
	defb 0b9h,0bah,0c1h,0c2h,0bbh,0bch,0c3h,0c4h,0bdh,0beh,0c5h,0c6h,0bfh,0c0h,002h,002h	; b637  ................
	defb 002h,001h,0c7h,001h,04fh,001h,057h,001h,002h,002h,001h,002h,002h,050h,058h,059h	; b647  ....O.W......PXY
	defb 002h,002h,05ah,05bh,002h,002h,05ch,05dh,051h,052h,05eh,05fh,053h,054h,060h,061h	; b657  ..Z[..\]QR^_ST`a
	defb 055h,056h,062h,063h,0c8h,0c9h,0d1h,0d2h,0cah,0cbh,0d3h,0d4h,0cch,0cdh,0d5h,0d6h	; b667  UVbc............
	defb 002h,002h,05ah,05bh,002h,002h,05ch,05dh,0ceh,0cfh,0d7h,0d8h,002h,002h,002h,0c7h	; b677  ..Z[..\]........
	defb 001h,0d0h,001h,057h,064h,057h,070h,064h,04fh,001h,057h,057h,001h,065h,057h,071h	; b687  ...WdWpdO.WW.eWq
	defb 066h,067h,072h,073h,068h,069h,074h,075h,06ah,06bh,076h,077h,06ch,06dh,078h,079h	; b697  fgrshitujkvwlmxy
	defb 06eh,06fh,07ah,07bh,0d9h,0dah,0e1h,0e2h,0dbh,0dch,0e3h,0e4h,0ddh,0deh,0e5h,0e6h	; b6a7  noz{............
	defb 066h,067h,072h,073h,068h,069h,074h,075h,0dfh,001h,0e7h,0e8h,001h,001h,057h,057h	; b6b7  fgrshitu......WW
	defb 0d0h,0e0h,0e0h,070h	; b6c7

; ----------------------------------------------------------------------
; DATOS e46_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb6cb..0xb6ce  (3 bytes)
DATA_e46_dib2:
	defb 000h,000h,0ffh	; b6cb

; ----------------------------------------------------------------------
; DATOS e46_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb6ce..0xb800  (306 bytes)
DATA_e46_dib3:
	defb 0ffh,0d7h,0b6h,0d7h,0b6h,0d7h,0b6h,0d7h,0b6h,0ffh,000h,000h,000h,000h,000h,000h	; b6ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b70e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b71e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b72e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b73e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b74e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b75e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b76e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b77e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b78e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b79e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ee  ................
	defb 000h,000h	; b7fe
