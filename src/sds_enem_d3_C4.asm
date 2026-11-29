; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d3_C4 (se ejecuta en 0xAE00)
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
	defb 03ch,0a2h,0aeh,000h,000h,0fch,0afh,041h,0e7h,0aeh,000h,000h,0a1h,0b0h,042h,03ch	; ae00  <......A......B<
	defb 0afh,01dh,0aeh,0a6h,0b1h,043h,098h,0afh,07ch,0aeh,0aeh,0b2h,000h	; ae10  .....C..|....

; ----------------------------------------------------------------------
; DATOS e42_sucesos: los sucesos del enemigo 0x42: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae1d..0xae24  (7 bytes)
DATA_e42_sucesos:
	defb 000h,024h,0aeh,002h,02ah,0aeh,0ffh	; ae1d

; ======================================================================
; CODIGO 0xae24..0xae7c  (88 bytes)
; ======================================================================


e42_suceso_0:		; El suceso 0 del enemigo 0x42 (pagina1_d1 0x7F83 ficha_bc, lista 0xAE1D)
	ld a,025h		;ae24   ; el aviso 0x25...
	call 04006h		;ae26   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ret			;ae29   ; vuelve
e42_suceso_2:		; El suceso 2 del enemigo 0x42 (pagina1_d1 0x7F83 ficha_bc, lista 0xAE1D)
	ld a,(0c2f3h)		;ae2a   ; 0xC2F3 - 1...
	dec a			;ae2d   ; ...es 0 (estaba a 1: lo pone 0xAF90)?
	ret nz			;ae2e   ; no: nada
	ld a,002h		;ae2f   ; 0xC2F3 = 2: ya no vuelve a pasar
	ld (0c2f3h),a		;ae31
	set 4,(ix+00eh)		;ae34   ; el bit 4 de +0E del enemigo
	call 04009h		;ae38   ; -> pagina1_d1 L_4009 | los enemigos a su sitio (pagina1_d1 0x57DD)
	ld de,01422h		;ae3b   ; la bandera 0x1422...
	call 04012h		;ae3e   ; -> pagina1_d1 L_4012 | ...(pagina1_d1 0x4012: motor lee_variable)
	or a			;ae41   ; puesta?
	jr nz,L_AE67		;ae42   ; si: 0xAE67, se salva
	ld a,004h		;ae44   ; sin ella: el ataque 4 (0xC760 y 0xC761)...
	ld (0c760h),a		;ae46
	ld (0c761h),a		;ae49
	xor a			;ae4c   ; ...y la vida del jugador a 0
	ld (0ce81h),a		;ae4d   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ld (0c762h),a		;ae50   ; 0xC762 = 0 (ataca el primero)
	call 04015h		;ae53   ; -> pagina1_d1 L_4015 | pagina1_d1 0x5907
	call 0401bh		;ae56   ; -> pagina1_d1 L_401B | combate 0x93F5
	ld a,027h		;ae59   ; el aviso 0x27...
	call 04006h		;ae5b   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ld a,0ffh		;ae5e   ; combate 0x9361 con A = 0xFF
	call 04018h		;ae60   ; -> pagina1_d1 L_4018
	call 04027h		;ae63   ; -> pagina1_d1 L_4027 | pagina1_d1 0x4F91
	ret			;ae66   ; vuelve
L_AE67:
	ld a,004h		;ae67   ; con la bandera: el ataque 4 igual...
	ld (0c760h),a		;ae69
	ld (0c761h),a		;ae6c
	xor a			;ae6f   ; ...0xC762 = 0...
	ld (0c762h),a		;ae70
	call 04015h		;ae73   ; -> pagina1_d1 L_4015 | pagina1_d1 0x5907
	ld a,028h		;ae76   ; ...pero el aviso 0x28
	call 04006h		;ae78   ; -> pagina1_d1 L_4006 | (pagina1_d1 0x59C3)
	ret			;ae7b   ; vuelve

; ----------------------------------------------------------------------
; DATOS e43_sucesos: los sucesos del enemigo 0x43: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae7c..0xae83  (7 bytes)
DATA_e43_sucesos:
	defb 000h,083h,0aeh,002h,090h,0aeh,0ffh	; ae7c

; ======================================================================
; CODIGO 0xae83..0xaea2  (31 bytes)
; ======================================================================


e43_suceso_0:		; El suceso 0 del enemigo 0x43 (pagina1_d1 0x7F83 ficha_bc, lista 0xAE7C)
	ld a,025h		;ae83   ; el aviso 0x25...
	call 04006h		;ae85   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	xor a			;ae88   ; la bandera 0x110E...
	ld de,0110eh		;ae89
	call 0400fh		;ae8c   ; -> pagina1_d1 L_400F | ...a 0 (pagina1_d1 0x400F: motor pon_variable)
	ret			;ae8f   ; vuelve
e43_suceso_2:		; El suceso 2 del enemigo 0x43 (pagina1_d1 0x7F83 ficha_bc, lista 0xAE7C)
	ld a,(0c2f3h)		;ae90   ; 0xC2F3 - 1...
	dec a			;ae93   ; ...es 0?
	ret nz			;ae94   ; no: nada
	ld a,002h		;ae95   ; 0xC2F3 = 2: ya no vuelve a pasar
	ld (0c2f3h),a		;ae97
	set 4,(ix+00eh)		;ae9a   ; el bit 4 de +0E del enemigo
	call 04009h		;ae9e   ; -> pagina1_d1 L_4009 | los enemigos a su sitio (pagina1_d1 0x57DD)
	ret			;aea1   ; vuelve

; ----------------------------------------------------------------------
; DATOS e3C_lista: la lista del enemigo 0x3C: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaea2..0xaeae  (12 bytes)
DATA_e3C_lista:
	defb 0aeh,0aeh,0d7h,0aeh,0dch,0aeh,0ddh,0aeh,0e0h,0aeh,0e5h,0aeh	; aea2  ............

; ----------------------------------------------------------------------
; DATOS e3C_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaeae..0xaed7  (41 bytes)
DATA_e3C_partes:
	defb 005h,028h,000h,000h,060h,05ch,0ffh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; aeae  .(..`\..........
	defb 000h,03ch,000h,000h,000h,037h,0ffh,000h,000h,000h,000h,06ch,000h,025h,0ffh,000h	; aebe  .<...7.....l.%..
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h,000h	; aece  .........

; ----------------------------------------------------------------------
; DATOS e3C_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaed7..0xaedc  (5 bytes)
DATA_e3C_lista1:
	defb 01ch,01ch,021h,021h,040h	; aed7

; ----------------------------------------------------------------------
; DATOS e3C_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaedc..0xaedd  (1 bytes)
DATA_e3C_lista2:
	defb 02fh	; aedc

; ----------------------------------------------------------------------
; DATOS e3C_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaedd..0xaee0  (3 bytes)
DATA_e3C_lista3:
	defb 0ffh,0ffh,0ffh	; aedd

; ----------------------------------------------------------------------
; DATOS e3C_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaee0..0xaee5  (5 bytes)
DATA_e3C_lista4:
	defb 001h,000h,000h,0e6h,0aeh	; aee0

; ======================================================================
; CODIGO 0xaee5..0xaee7  (2 bytes)
; ======================================================================


e3C_herido:		; La palabra 5 del enemigo 0x3C: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aee5   ; nada: la rutina esta vacia
e3C_parte_0:		; Al enemigo 0x3C le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aee6   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e41_lista: la lista del enemigo 0x41: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaee7..0xaef3  (12 bytes)
DATA_e41_lista:
	defb 0f3h,0aeh,02ch,0afh,031h,0afh,032h,0afh,035h,0afh,03ah,0afh	; aee7  ..,.1.2.5.:.

; ----------------------------------------------------------------------
; DATOS e41_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaef3..0xaf2c  (57 bytes)
DATA_e41_partes:
	defb 007h,04bh,000h,000h,054h,05ch,0ffh,000h,000h,000h,000h,000h,000h,00bh,062h,000h	; aef3  .K..T\........b.
	defb 000h,000h,000h,0c4h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,00bh,062h,000h	; af03  ..............b.
	defb 000h,000h,040h,000h,000h,000h,0dbh,000h,000h,000h,040h,000h,000h,000h,0dbh,000h	; af13  ..@.......@.....
	defb 000h,000h,000h,000h,000h,073h,0ffh,000h,000h	; af23  .....s...

; ----------------------------------------------------------------------
; DATOS e41_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf2c..0xaf31  (5 bytes)
DATA_e41_lista1:
	defb 020h,020h,01fh,031h,05fh	; af2c

; ----------------------------------------------------------------------
; DATOS e41_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf31..0xaf32  (1 bytes)
DATA_e41_lista2:
	defb 033h	; af31

; ----------------------------------------------------------------------
; DATOS e41_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf32..0xaf35  (3 bytes)
DATA_e41_lista3:
	defb 0ffh,0ffh,0ffh	; af32

; ----------------------------------------------------------------------
; DATOS e41_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf35..0xaf3a  (5 bytes)
DATA_e41_lista4:
	defb 001h,000h,000h,03bh,0afh	; af35

; ======================================================================
; CODIGO 0xaf3a..0xaf3c  (2 bytes)
; ======================================================================


e41_herido:		; La palabra 5 del enemigo 0x41: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af3a   ; nada: la rutina esta vacia
e41_parte_0:		; Al enemigo 0x41 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af3b   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e42_lista: la lista del enemigo 0x42: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf3c..0xaf48  (12 bytes)
DATA_e42_lista:
	defb 048h,0afh,081h,0afh,086h,0afh,087h,0afh,08ah,0afh,08fh,0afh	; af3c  H...........

; ----------------------------------------------------------------------
; DATOS e42_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf48..0xaf81  (57 bytes)
DATA_e42_partes:
	defb 007h,000h,000h,000h,054h,05ch,0ffh,000h,000h,06fh,000h,000h,000h,02eh,0ffh,000h	; af48  ....T\...o......
	defb 000h,000h,000h,000h,000h,017h,0ffh,000h,000h,000h,000h,075h,000h,045h,0ffh,000h	; af58  ...........u.E..
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,042h,000h,000h,000h,0dbh,000h	; af68  ..........B.....
	defb 000h,000h,042h,000h,000h,000h,0dbh,000h,000h	; af78  ..B......

; ----------------------------------------------------------------------
; DATOS e42_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf81..0xaf86  (5 bytes)
DATA_e42_lista1:
	defb 020h,021h,01fh,023h,045h	; af81

; ----------------------------------------------------------------------
; DATOS e42_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf86..0xaf87  (1 bytes)
DATA_e42_lista2:
	defb 033h	; af86

; ----------------------------------------------------------------------
; DATOS e42_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf87..0xaf8a  (3 bytes)
DATA_e42_lista3:
	defb 0ffh,0ffh,0ffh	; af87

; ----------------------------------------------------------------------
; DATOS e42_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf8a..0xaf8f  (5 bytes)
DATA_e42_lista4:
	defb 001h,000h,008h,090h,0afh	; af8a

; ======================================================================
; CODIGO 0xaf8f..0xaf98  (9 bytes)
; ======================================================================


e42_herido:		; La palabra 5 del enemigo 0x42: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af8f   ; nada: la rutina esta vacia
e42_parte_0:		; Al enemigo 0x42 le dan en una parte de la mascara 0x0800 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ld hl,0c2f3h		;af90   ; 0xC2F3...
	ld a,(hl)			;af93
	or a			;af94   ; ...ya no es 0?
	ret nz			;af95   ; si: nada
	inc (hl)			;af96   ; 0xC2F3 = 1 (el suceso 2 lo espera)
	ret			;af97   ; vuelve

; ----------------------------------------------------------------------
; DATOS e43_lista: la lista del enemigo 0x43: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf98..0xafa4  (12 bytes)
DATA_e43_lista:
	defb 0a4h,0afh,0ddh,0afh,0e2h,0afh,0e3h,0afh,0e6h,0afh,0ebh,0afh	; af98  ............

; ----------------------------------------------------------------------
; DATOS e43_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xafa4..0xafdd  (57 bytes)
DATA_e43_partes:
	defb 007h,000h,000h,000h,054h,05ch,0ffh,000h,000h,06fh,000h,000h,000h,02eh,0ffh,000h	; afa4  ....T\...o......
	defb 000h,000h,000h,000h,000h,017h,0ffh,000h,000h,000h,000h,075h,000h,045h,0ffh,000h	; afb4  ...........u.E..
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,044h,000h,000h,000h,0dbh,000h	; afc4  ..........D.....
	defb 000h,000h,044h,000h,000h,000h,0dbh,000h,000h	; afd4  ..D......

; ----------------------------------------------------------------------
; DATOS e43_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafdd..0xafe2  (5 bytes)
DATA_e43_lista1:
	defb 020h,022h,01fh,023h,045h	; afdd

; ----------------------------------------------------------------------
; DATOS e43_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafe2..0xafe3  (1 bytes)
DATA_e43_lista2:
	defb 033h	; afe2

; ----------------------------------------------------------------------
; DATOS e43_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafe3..0xafe6  (3 bytes)
DATA_e43_lista3:
	defb 0ffh,0ffh,0ffh	; afe3

; ----------------------------------------------------------------------
; DATOS e43_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafe6..0xafeb  (5 bytes)
DATA_e43_lista4:
	defb 001h,000h,008h,0ech,0afh	; afe6

; ======================================================================
; CODIGO 0xafeb..0xaffc  (17 bytes)
; ======================================================================


e43_herido:		; La palabra 5 del enemigo 0x43: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afeb   ; nada: la rutina esta vacia
e43_parte_0:		; Al enemigo 0x43 le dan en una parte de la mascara 0x0800 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ld a,001h		;afec   ; la bandera 0x110E...
	ld de,0110eh		;afee
	call 0400fh		;aff1   ; -> pagina1_d1 L_400F | ...puesta (pagina1_d1 0x400F: motor pon_variable)
	ld hl,0c2f3h		;aff4   ; 0xC2F3...
	ld a,(hl)			;aff7
	or a			;aff8   ; ...ya no es 0?
	ret nz			;aff9   ; si: nada
	inc (hl)			;affa   ; 0xC2F3 = 1 (el suceso 2 lo espera)
	ret			;affb   ; vuelve

; ----------------------------------------------------------------------
; DATOS e3C_dibujo: el dibujo del enemigo 0x3C: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaffc..0xb030  (52 bytes)
DATA_e3C_dibujo:
	defb 030h,0b0h,058h,0b0h,080h,0b0h,083h,0b0h,08fh,0b0h,090h,0b0h,003h,004h,00fh,000h	; affc  0.X.............
	defb 000h,000h,000h,005h,004h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b00c  ................
	defb 002h,003h,003h,005h,002h,004h,004h,005h,000h,021h,041h,000h,002h,043h,023h,005h	; b01c  .........!A..C#.
	defb 002h,024h,044h,005h	; b02c

; ----------------------------------------------------------------------
; DATOS e3C_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb030..0xb058  (40 bytes)
DATA_e3C_dib0:
	defb 066h,067h,06ah,06bh,068h,069h,06ch,06dh,000h,06eh,000h,074h,000h,07ah,000h,080h	; b030  fgjkhilm.n.t.z..
	defb 06fh,070h,075h,076h,071h,072h,077h,078h,07bh,07ch,081h,082h,07dh,07eh,083h,084h	; b040  opuvqrwx{|..}~..
	defb 073h,000h,079h,000h,07fh,000h,085h,000h	; b050  s.y.....

; ----------------------------------------------------------------------
; DATOS e3C_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb058..0xb080  (40 bytes)
DATA_e3C_dib1:
	defb 066h,067h,06ah,06bh,068h,069h,06ch,06dh,000h,000h,000h,086h,000h,088h,000h,08ah	; b058  fgjkhilm........
	defb 06fh,070h,075h,076h,071h,072h,077h,078h,07bh,07ch,081h,082h,07dh,07eh,083h,084h	; b068  opuvqrwx{|..}~..
	defb 000h,000h,087h,000h,089h,000h,08bh,000h	; b078  ........

; ----------------------------------------------------------------------
; DATOS e3C_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb080..0xb083  (3 bytes)
DATA_e3C_dib2:
	defb 000h,000h,0ffh	; b080

; ----------------------------------------------------------------------
; DATOS e3C_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb083..0xb085  (2 bytes)
DATA_e3C_dib3:
	defb 085h,0b0h	; b083

; ----------------------------------------------------------------------
; DATOS e3C_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb085..0xb08f  (10 bytes)
DATA_e3C_dib3_1:
	defb 004h,0ffh,08ch,08dh,090h,091h,08eh,08fh,092h,093h	; b085  ..........

; ----------------------------------------------------------------------
; DATOS e3C_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb08f..0xb0a1  (18 bytes)
DATA_e3C_dib4:
	defb 0ffh,098h,0b0h,0a0h,0b0h,0a0h,0b0h,0a0h,0b0h,0fdh,001h,001h,0feh,025h,020h,001h	; b08f  .............% .
	defb 0ffh,0ffh	; b09f

; ----------------------------------------------------------------------
; DATOS e41_dibujo: el dibujo del enemigo 0x41: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb0a1..0xb0e5  (68 bytes)
DATA_e41_dibujo:
	defb 0e5h,0b0h,031h,0b1h,07dh,0b1h,080h,0b1h,094h,0b1h,095h,0b1h,005h,004h,007h,000h	; b0a1  ..1.}...........
	defb 000h,000h,000h,007h,003h,002h,000h,000h,000h,000h,000h,000h,000h,007h,007h,000h	; b0b1  ................
	defb 000h,001h,001h,000h,002h,003h,003h,000h,000h,003h,003h,004h,000h,005h,006h,000h	; b0c1  ................
	defb 007h,007h,007h,007h,001h,021h,041h,001h,002h,023h,023h,004h,002h,043h,043h,004h	; b0d1  .....!A..##..CC.
	defb 005h,005h,006h,000h	; b0e1

; ----------------------------------------------------------------------
; DATOS e41_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb0e5..0xb131  (76 bytes)
DATA_e41_dib0:
	defb 000h,09eh,000h,0a4h,09fh,0a0h,0a5h,0a6h,0a1h,0a2h,0a7h,0a8h,0a3h,000h,0a9h,000h	; b0e5  ................
	defb 0aah,0abh,0b0h,0b1h,000h,0b7h,000h,000h,0ach,0adh,0b2h,0b3h,0aeh,0afh,0b4h,0b5h	; b0f5  ................
	defb 0b8h,0b9h,0beh,0bfh,0bah,0bbh,0c0h,0c1h,000h,000h,0b6h,000h,0bch,0bdh,0c2h,0c3h	; b105  ................
	defb 000h,000h,000h,0c8h,0c4h,0c5h,0c9h,0cah,0c6h,0c7h,0cbh,0cch,000h,000h,000h,098h	; b115  ................
	defb 094h,095h,099h,09ah,096h,097h,09bh,09ch,000h,000h,09dh,000h	; b125  ............

; ----------------------------------------------------------------------
; DATOS e41_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb131..0xb17d  (76 bytes)
DATA_e41_dib1:
	defb 000h,09eh,000h,0a4h,09fh,0a0h,0a5h,0a6h,0a1h,0a2h,0a7h,0a8h,0a3h,000h,0a9h,000h	; b131  ................
	defb 000h,000h,000h,0dch,000h,0deh,000h,000h,0ach,0adh,0b2h,0b3h,0aeh,0afh,0b4h,0b5h	; b141  ................
	defb 0b8h,0b9h,0beh,0bfh,0bah,0bbh,0c0h,0c1h,000h,000h,0ddh,000h,0dfh,000h,000h,000h	; b151  ................
	defb 000h,000h,000h,000h,0e0h,0e1h,0e4h,0e5h,0e2h,0e3h,0e6h,0e7h,000h,000h,000h,098h	; b161  ................
	defb 000h,0d5h,0d8h,0d9h,0d6h,0d7h,0dah,0dbh,000h,000h,09dh,000h	; b171  ............

; ----------------------------------------------------------------------
; DATOS e41_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb17d..0xb180  (3 bytes)
DATA_e41_dib2:
	defb 000h,000h,0ffh	; b17d

; ----------------------------------------------------------------------
; DATOS e41_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb180..0xb182  (2 bytes)
DATA_e41_dib3:
	defb 082h,0b1h	; b180

; ----------------------------------------------------------------------
; DATOS e41_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb182..0xb194  (18 bytes)
DATA_e41_dib3_1:
	defb 003h,0ffh,0ach,0adh,0cdh,0ceh,0aeh,0afh,0cfh,0d0h,0d1h,0d2h,0beh,0bfh,0d3h,0d4h	; b182  ................
	defb 0c0h,0c1h	; b192

; ----------------------------------------------------------------------
; DATOS e41_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb194..0xb1a6  (18 bytes)
DATA_e41_dib4:
	defb 0ffh,09dh,0b1h,0a5h,0b1h,0a5h,0b1h,0a5h,0b1h,0fdh,001h,001h,0feh,02ah,020h,001h	; b194  .............* .
	defb 0ffh,0ffh	; b1a4

; ----------------------------------------------------------------------
; DATOS e42_dibujo: el dibujo del enemigo 0x42: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb1a6..0xb1ea  (68 bytes)
DATA_e42_dibujo:
	defb 0eah,0b1h,036h,0b2h,082h,0b2h,085h,0b2h,099h,0b2h,09ah,0b2h,005h,004h,00ch,000h	; b1a6  ..6.............
	defb 000h,000h,000h,007h,004h,002h,000h,000h,000h,000h,005h,000h,000h,001h,001h,000h	; b1b6  ................
	defb 000h,002h,002h,000h,003h,004h,004h,005h,000h,004h,004h,005h,000h,006h,007h,000h	; b1c6  ................
	defb 001h,001h,001h,001h,002h,042h,022h,002h,003h,024h,044h,005h,003h,044h,024h,005h	; b1d6  .....B"..$D..D$.
	defb 006h,006h,007h,000h	; b1e6

; ----------------------------------------------------------------------
; DATOS e42_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1ea..0xb236  (76 bytes)
DATA_e42_dib0:
	defb 000h,000h,000h,098h,094h,095h,099h,09ah,096h,097h,09bh,09ch,000h,000h,09dh,000h	; b1ea  ................
	defb 000h,09eh,000h,0a4h,09fh,0a0h,0a5h,0a6h,0a1h,0a2h,0a7h,0a8h,0a3h,000h,0a9h,000h	; b1fa  ................
	defb 0aah,0abh,0b0h,0b1h,000h,0b7h,000h,000h,0ach,0adh,0b2h,0b3h,0aeh,0afh,0b4h,0eah	; b20a  ................
	defb 0b8h,0b9h,0beh,0bfh,0bah,0bbh,0c0h,0c1h,0e8h,0e9h,0f6h,0f7h,0f8h,0f9h,0fah,0fbh	; b21a  ................
	defb 000h,000h,000h,0c8h,0c4h,0c5h,0c9h,0cah,0c6h,0c7h,0cbh,0cch	; b22a  ............

; ----------------------------------------------------------------------
; DATOS e42_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb236..0xb282  (76 bytes)
DATA_e42_dib1:
	defb 000h,000h,000h,098h,000h,0d5h,0d8h,0d9h,0d6h,0d7h,0dah,0dbh,000h,000h,09dh,000h	; b236  ................
	defb 000h,09eh,000h,0a4h,09fh,0a0h,0a5h,0a6h,0a1h,0a2h,0a7h,0a8h,0a3h,000h,0a9h,000h	; b246  ................
	defb 000h,000h,000h,0dch,000h,0deh,000h,000h,0ach,0adh,0b2h,0b3h,0aeh,0afh,0b4h,0b5h	; b256  ................
	defb 0b8h,0b9h,0beh,0bfh,0bah,0bbh,0c0h,0c1h,000h,000h,0fch,0fdh,0f8h,0f9h,0feh,0ffh	; b266  ................
	defb 000h,000h,000h,000h,0e0h,0e1h,0e4h,0e5h,0e2h,0e3h,0e6h,0e7h	; b276  ............

; ----------------------------------------------------------------------
; DATOS e42_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb282..0xb285  (3 bytes)
DATA_e42_dib2:
	defb 000h,000h,0ffh	; b282

; ----------------------------------------------------------------------
; DATOS e42_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb285..0xb287  (2 bytes)
DATA_e42_dib3:
	defb 087h,0b2h	; b285

; ----------------------------------------------------------------------
; DATOS e42_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb287..0xb299  (18 bytes)
DATA_e42_dib3_1:
	defb 004h,0ffh,0ach,0adh,0cdh,0ceh,0aeh,0afh,0cfh,0d0h,0d1h,0d2h,0beh,0bfh,0d3h,0d4h	; b287  ................
	defb 0c0h,0c1h	; b297

; ----------------------------------------------------------------------
; DATOS e42_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb299..0xb2ae  (21 bytes)
DATA_e42_dib4:
	defb 0ffh,0a2h,0b2h,0aah,0b2h,0aah,0b2h,0aah,0b2h,0fdh,001h,001h,0feh,02ah,020h,001h	; b299  .............* .
	defb 0ffh,0feh,024h,034h,0ffh	; b2a9

; ----------------------------------------------------------------------
; DATOS e43_dibujo: el dibujo del enemigo 0x43: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb2ae..0xb2f2  (68 bytes)
DATA_e43_dibujo:
	defb 0f2h,0b2h,03eh,0b3h,08ah,0b3h,08dh,0b3h,0a1h,0b3h,0a2h,0b3h,005h,004h,00ch,000h	; b2ae  ..>.............
	defb 000h,000h,000h,007h,004h,002h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; b2be  ................
	defb 000h,002h,002h,000h,003h,004h,004h,005h,000h,004h,004h,005h,000h,006h,007h,000h	; b2ce  ................
	defb 001h,001h,001h,001h,002h,042h,022h,002h,003h,024h,044h,005h,003h,044h,024h,005h	; b2de  .....B"..$D..D$.
	defb 006h,006h,007h,000h	; b2ee

; ----------------------------------------------------------------------
; DATOS e43_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb2f2..0xb33e  (76 bytes)
DATA_e43_dib0:
	defb 000h,000h,000h,098h,094h,095h,099h,09ah,096h,097h,09bh,09ch,000h,000h,09dh,000h	; b2f2  ................
	defb 000h,09eh,000h,0a4h,09fh,0a0h,0a5h,0a6h,0a1h,0a2h,0a7h,0a8h,0a3h,000h,0a9h,000h	; b302  ................
	defb 0aah,0abh,0b0h,0b1h,000h,0b7h,000h,000h,0ach,0adh,0b2h,0b3h,0aeh,0afh,0b4h,0eah	; b312  ................
	defb 0b8h,0b9h,0beh,0bfh,0bah,0bbh,0c0h,0c1h,0e8h,0e9h,0ebh,0ech,0edh,0eeh,0efh,0f0h	; b322  ................
	defb 000h,000h,000h,0c8h,0c4h,0c5h,0c9h,0cah,0c6h,0c7h,0f1h,0cch	; b332  ............

; ----------------------------------------------------------------------
; DATOS e43_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb33e..0xb38a  (76 bytes)
DATA_e43_dib1:
	defb 000h,000h,000h,098h,000h,0d5h,0d8h,0d9h,0d6h,0d7h,0dah,0dbh,000h,000h,09dh,000h	; b33e  ................
	defb 000h,09eh,000h,0a4h,09fh,0a0h,0a5h,0a6h,0a1h,0a2h,0a7h,0a8h,0a3h,000h,0a9h,000h	; b34e  ................
	defb 000h,000h,000h,0dch,000h,0deh,000h,000h,0ach,0adh,0b2h,0b3h,0aeh,0afh,0b4h,0b5h	; b35e  ................
	defb 0b8h,0b9h,0beh,0bfh,0bah,0bbh,0c0h,0c1h,000h,000h,0f2h,0f3h,0edh,0eeh,0f4h,0f5h	; b36e  ................
	defb 000h,000h,000h,000h,0e0h,0e1h,0e4h,0e5h,0e2h,0e3h,0e6h,0e7h	; b37e  ............

; ----------------------------------------------------------------------
; DATOS e43_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb38a..0xb38d  (3 bytes)
DATA_e43_dib2:
	defb 000h,000h,0ffh	; b38a

; ----------------------------------------------------------------------
; DATOS e43_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb38d..0xb38f  (2 bytes)
DATA_e43_dib3:
	defb 08fh,0b3h	; b38d

; ----------------------------------------------------------------------
; DATOS e43_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb38f..0xb3a1  (18 bytes)
DATA_e43_dib3_1:
	defb 004h,0ffh,0ach,0adh,0cdh,0ceh,0aeh,0afh,0cfh,0d0h,0d1h,0d2h,0beh,0bfh,0d3h,0d4h	; b38f  ................
	defb 0c0h,0c1h	; b39f

; ----------------------------------------------------------------------
; DATOS e43_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb3a1..0xb600  (607 bytes)
DATA_e43_dib4:
	defb 0ffh,0aah,0b3h,0b2h,0b3h,0b2h,0b3h,0b2h,0b3h,0fdh,001h,001h,0feh,02ah,020h,001h	; b3a1  .............* .
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b401  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b411  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b421  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b431  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b441  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b451  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b461  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b471  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b481  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b491  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b501  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b511  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b521  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b531  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b541  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b551  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b561  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b571  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b581  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b591  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f1  ...............
