; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_9C (se ejecuta en 0xAE00)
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
	defb 010h,040h,0aeh,000h,000h,0f5h,0afh,011h,0c5h,0aeh,000h,000h,0a1h,0b1h,012h,02ah	; ae00  .@.............*
	defb 0afh,01dh,0aeh,0edh,0b2h,00ah,040h,0aeh,000h,000h,0f5h,0afh,000h	; ae10  ......@......

; ----------------------------------------------------------------------
; DATOS e12_sucesos: los sucesos del enemigo 0x12: byte y rutina, 3 bytes cada
;   uno, hasta 0xFF (pagina1_d1 0x7F83 ficha_bc)
;   0xae1d..0xae21  (4 bytes)
DATA_e12_sucesos:
	defb 00bh,021h,0aeh,0ffh	; ae1d

; ======================================================================
; CODIGO 0xae21..0xae40  (31 bytes)
; ======================================================================


e12_suceso_11:		; El suceso 11 del enemigo 0x12 (pagina1_d1 0x7F83 ficha_bc, lista 0xAE1D)
	ld a,(ix+019h)		;ae21   ; +19 del enemigo...
	cp 002h		;ae24   ; ...es 2? (lo pone 0xAFE0)
	ret nz			;ae26   ; no: nada
	ld a,02eh		;ae27   ; el aviso 0x2E...
	call 04006h		;ae29   ; -> pagina1_d1 L_4006 | ...(pagina1_d1 0x59C3)
	ld ix,0c800h		;ae2c   ; el primer enemigo:
	set 4,(ix+00fh)		;ae30   ; el bit 4 de su +0F
	call 04009h		;ae34   ; -> pagina1_d1 L_4009 | los enemigos a su sitio (pagina1_d1 0x57DD)
	ld ix,0c800h		;ae37   ; el primero otra vez:
	ld (ix+019h),0ffh		;ae3b   ; +19 = 0xFF (ya paso)
	ret			;ae3f   ; vuelve

; ----------------------------------------------------------------------
; DATOS e10_lista: la lista del enemigo 0x10: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae40..0xae4c  (12 bytes)
DATA_e10_lista:
	defb 04ch,0aeh,0b5h,0aeh,0bah,0aeh,0bbh,0aeh,0beh,0aeh,0c3h,0aeh	; ae40  L...........

; ----------------------------------------------------------------------
; DATOS e10_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae4c..0xaeb5  (105 bytes)
DATA_e10_partes:
	defb 00dh,00ch,000h,000h,000h,000h,072h,000h,000h,006h,000h,000h,004h,000h,02dh,000h	; ae4c  ......r.......-.
	defb 000h,000h,000h,00fh,000h,000h,0cdh,000h,000h,00ch,000h,000h,000h,018h,072h,000h	; ae5c  ..............r.
	defb 000h,000h,000h,00fh,000h,000h,0cdh,000h,000h,000h,007h,000h,000h,000h,03ch,000h	; ae6c  ..............<.
	defb 000h,000h,000h,000h,000h,038h,072h,000h,000h,000h,007h,000h,000h,000h,03ch,000h	; ae7c  .....8r.......<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,000h,000h,000h,03ch,000h	; ae8c  ..............<.
	defb 000h,000h,00ah,000h,000h,000h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae9c  ......<.........
	defb 000h,006h,000h,000h,004h,000h,02dh,000h,000h	; aeac  ......-..

; ----------------------------------------------------------------------
; DATOS e10_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaeb5..0xaeba  (5 bytes)
DATA_e10_lista1:
	defb 00ah,00ch,009h,009h,011h	; aeb5

; ----------------------------------------------------------------------
; DATOS e10_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaeba..0xaebb  (1 bytes)
DATA_e10_lista2:
	defb 012h	; aeba

; ----------------------------------------------------------------------
; DATOS e10_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaebb..0xaebe  (3 bytes)
DATA_e10_lista3:
	defb 0ffh,0ffh,0ffh	; aebb

; ----------------------------------------------------------------------
; DATOS e10_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaebe..0xaec3  (5 bytes)
DATA_e10_lista4:
	defb 001h,000h,000h,0c4h,0aeh	; aebe

; ======================================================================
; CODIGO 0xaec3..0xaec5  (2 bytes)
; ======================================================================


e10_herido:		; La palabra 5 del enemigo 0x10: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aec3   ; nada: la rutina esta vacia
e10_parte_0:		; Al enemigo 0x10 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;aec4   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e11_lista: la lista del enemigo 0x11: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaec5..0xaed1  (12 bytes)
DATA_e11_lista:
	defb 0d1h,0aeh,01ah,0afh,01fh,0afh,020h,0afh,023h,0afh,028h,0afh	; aec5  ...... .#.(.

; ----------------------------------------------------------------------
; DATOS e11_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaed1..0xaf1a  (73 bytes)
DATA_e11_partes:
	defb 009h,000h,000h,014h,000h,000h,065h,000h,000h,022h,000h,000h,000h,000h,065h,000h	; aed1  ......e.."....e.
	defb 000h,000h,000h,000h,000h,011h,065h,000h,013h,000h,009h,000h,000h,000h,043h,000h	; aee1  ......e.......C.
	defb 000h,000h,000h,000h,000h,023h,065h,000h,000h,000h,009h,000h,000h,000h,043h,000h	; aef1  .....#e.......C.
	defb 000h,000h,009h,000h,000h,000h,043h,000h,000h,000h,009h,000h,000h,000h,043h,000h	; af01  ......C.......C.
	defb 000h,000h,000h,000h,00ah,011h,065h,000h,000h	; af11  ......e..

; ----------------------------------------------------------------------
; DATOS e11_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf1a..0xaf1f  (5 bytes)
DATA_e11_lista1:
	defb 00ah,00ch,009h,009h,012h	; af1a

; ----------------------------------------------------------------------
; DATOS e11_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf1f..0xaf20  (1 bytes)
DATA_e11_lista2:
	defb 013h	; af1f

; ----------------------------------------------------------------------
; DATOS e11_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf20..0xaf23  (3 bytes)
DATA_e11_lista3:
	defb 0ffh,0ffh,0ffh	; af20

; ----------------------------------------------------------------------
; DATOS e11_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf23..0xaf28  (5 bytes)
DATA_e11_lista4:
	defb 001h,000h,000h,029h,0afh	; af23

; ======================================================================
; CODIGO 0xaf28..0xaf2a  (2 bytes)
; ======================================================================


e11_herido:		; La palabra 5 del enemigo 0x11: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af28   ; nada: la rutina esta vacia
e11_parte_0:		; Al enemigo 0x11 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af29   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e12_lista: la lista del enemigo 0x12: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaf2a..0xaf36  (12 bytes)
DATA_e12_lista:
	defb 036h,0afh,0a7h,0afh,0ach,0afh,0adh,0afh,0b0h,0afh,0b9h,0afh	; af2a  6...........

; ----------------------------------------------------------------------
; DATOS e12_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaf36..0xafa7  (113 bytes)
DATA_e12_partes:
	defb 00eh,000h,000h,000h,012h,01bh,04eh,000h,000h,000h,000h,000h,000h,000h,07dh,000h	; af36  ......N.......}.
	defb 015h,017h,000h,000h,000h,000h,02fh,000h,000h,005h,000h,000h,000h,026h,09dh,000h	; af46  ....../......&..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ch,04eh,000h	; af56  .............,N.
	defb 000h,000h,000h,020h,000h,000h,03eh,000h,000h,000h,00ch,000h,000h,000h,068h,000h	; af66  ... ..>.......h.
	defb 000h,000h,008h,000h,000h,000h,068h,000h,000h,000h,000h,000h,000h,000h,09dh,000h	; af76  ......h.........
	defb 000h,000h,008h,000h,000h,000h,068h,000h,000h,000h,00ch,000h,000h,000h,068h,000h	; af86  ......h.......h.
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,09dh,000h	; af96  ................
	defb 000h	; afa6

; ----------------------------------------------------------------------
; DATOS e12_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xafa7..0xafac  (5 bytes)
DATA_e12_lista1:
	defb 00dh,00eh,00ch,00ch,017h	; afa7

; ----------------------------------------------------------------------
; DATOS e12_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xafac..0xafad  (1 bytes)
DATA_e12_lista2:
	defb 015h	; afac

; ----------------------------------------------------------------------
; DATOS e12_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xafad..0xafb0  (3 bytes)
DATA_e12_lista3:
	defb 0ffh,0ffh,0ffh	; afad

; ----------------------------------------------------------------------
; DATOS e12_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xafb0..0xafb9  (9 bytes)
DATA_e12_lista4:
	defb 002h,008h,000h,0bah,0afh,004h,000h,0d3h,0afh	; afb0  .........

; ======================================================================
; CODIGO 0xafb9..0xaff5  (60 bytes)
; ======================================================================


e12_herido:		; La palabra 5 del enemigo 0x12: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;afb9   ; nada: la rutina esta vacia
e12_parte_0:		; Al enemigo 0x12 le dan en una parte de la mascara 0x0008 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ld a,001h		;afba   ; la bandera 0x111D...
	ld de,0111dh		;afbc
	call 0400fh		;afbf   ; -> pagina1_d1 L_400F | ...puesta (pagina1_d1 0x400F: motor pon_variable)
	ld a,001h		;afc2   ; 1...
	ld (iy+019h),a		;afc4   ; ...a +19 del enemigo...
	ld (0c2bbh),a		;afc7   ; ...y a 0xC2BB: se acaba el combate
	set 0,(ix+01ch)		;afca   ; bits 0 y 3 de +1C de la parte
	set 3,(ix+01ch)		;afce
	ret			;afd2   ; vuelve
e12_parte_1:		; Al enemigo 0x12 le dan en una parte de la mascara 0x0004 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	dec c			;afd3   ; C - 1: solo despues del dano (C = 1)
	ret nz			;afd4   ; antes: nada
	ld a,(iy+019h)		;afd5   ; +19 del enemigo:
	cp 001h		;afd8   ; 1 (lo de 0xAFBA)?
	ret z			;afda   ; si: nada
	cp 0ffh		;afdb   ; 0xFF (el suceso ya paso)?
	ret z			;afdd   ; si: nada
	ld a,002h		;afde   ; si no, +19 = 2 (el suceso 11 lo espera)
	ld (iy+019h),a		;afe0
	push ix		;afe3   ; la parte...
	ld de,0ffe0h		;afe5   ; ...de antes (32 bytes atras)...
	add ix,de		;afe8
	ld (ix+016h),000h		;afea   ; ...+16 = 0...
	ld (ix+006h),000h		;afee   ; ...y +6 = 0
	pop ix		;aff2
	ret			;aff4   ; vuelve

; ----------------------------------------------------------------------
; DATOS e10_dibujo: el dibujo del enemigo 0x10: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaff5..0xb04d  (88 bytes)
DATA_e10_dibujo:
	defb 04dh,0b0h,0a5h,0b0h,0fdh,0b0h,08fh,0b1h,08fh,0b1h,090h,0b1h,005h,006h,003h,000h	; aff5  M...............
	defb 000h,082h,000h,00dh,003h,001h,005h,001h,000h,000h,000h,000h,000h,00dh,001h,001h	; b005  ................
	defb 002h,000h,000h,003h,004h,004h,005h,000h,000h,006h,007h,007h,008h,000h,000h,006h	; b015  ................
	defb 00ah,00bh,008h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,001h,001h,002h,000h	; b025  ................
	defb 000h,003h,044h,024h,005h,000h,006h,006h,027h,027h,008h,008h,006h,006h,00ah,00bh	; b035  ..D$....''......
	defb 008h,008h,000h,000h,00ah,00bh,000h,000h	; b045  ........

; ----------------------------------------------------------------------
; DATOS e10_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb04d..0xb0a5  (88 bytes)
DATA_e10_dib0:
	defb 04dh,04eh,053h,054h,04fh,050h,055h,056h,000h,000h,057h,058h,000h,059h,000h,05fh	; b04d  MNSTOPUV..WX.Y._
	defb 05ah,05bh,060h,061h,05ch,05dh,062h,063h,05eh,000h,064h,000h,000h,000h,000h,000h	; b05d  Z[`a\]bc^.d.....
	defb 065h,066h,06dh,06eh,000h,000h,000h,000h,075h,076h,07dh,07eh,067h,068h,06fh,070h	; b06d  efmn....uv}~ghop
	defb 069h,06ah,071h,072h,06bh,06ch,073h,074h,000h,000h,000h,000h,07bh,07ch,083h,084h	; b07d  ijqrklst....{|..
	defb 000h,000h,000h,000h,077h,078h,07fh,080h,000h,000h,000h,000h,079h,07ah,081h,082h	; b08d  ....wx......yz..
	defb 000h,000h,000h,000h,000h,000h,051h,052h	; b09d  ......QR

; ----------------------------------------------------------------------
; DATOS e10_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb0a5..0xb0fd  (88 bytes)
DATA_e10_dib1:
	defb 000h,000h,0a4h,0a5h,000h,000h,0a6h,0a7h,000h,000h,0a8h,0a9h,000h,000h,000h,0abh	; b0a5  ................
	defb 05ah,05bh,060h,061h,05ch,05dh,062h,063h,0aah,000h,0ach,000h,000h,000h,000h,000h	; b0b5  Z[`a\]bc........
	defb 000h,0adh,000h,0aeh,000h,000h,000h,000h,000h,0b0h,000h,000h,067h,068h,06fh,070h	; b0c5  ............ghop
	defb 069h,06ah,071h,072h,000h,000h,0afh,000h,000h,000h,000h,000h,0b4h,000h,000h,000h	; b0d5  ijqr............
	defb 000h,000h,000h,000h,000h,0b1h,000h,000h,000h,000h,000h,000h,0b2h,0b3h,000h,000h	; b0e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0a3h	; b0f5  ........

; ----------------------------------------------------------------------
; DATOS e10_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb0fd..0xb18f  (146 bytes)
DATA_e10_dib2:
	defb 000h,001h,002h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0fd  ................
	defb 000h,0ffh,013h,0b1h,051h,0b1h,006h,007h,008h,00ah,00bh,0ffh,000h,000h,000h,085h	; b10d  ....Q...........
	defb 065h,066h,086h,06eh,000h,089h,000h,000h,08ah,08bh,07dh,07eh,067h,068h,06fh,070h	; b11d  ef.n......}~ghop
	defb 069h,06ah,071h,072h,06bh,06ch,073h,087h,000h,000h,088h,000h,08ch,08dh,083h,084h	; b12d  ijqrkls.........
	defb 08eh,000h,000h,000h,077h,078h,08fh,090h,093h,000h,000h,000h,079h,07ah,091h,092h	; b13d  ....wx......yz..
	defb 000h,094h,000h,000h,006h,007h,008h,00ah,00bh,0ffh,000h,000h,000h,095h,065h,066h	; b14d  ..............ef
	defb 096h,06eh,000h,099h,000h,000h,09ah,08bh,07dh,07eh,067h,068h,06fh,070h,069h,06ah	; b15d  .n......}~ghopij
	defb 071h,072h,06bh,06ch,073h,097h,000h,000h,098h,000h,08ch,09bh,083h,084h,09ch,000h	; b16d  qrkls...........
	defb 000h,000h,077h,078h,09dh,09eh,0a1h,000h,000h,000h,079h,07ah,09fh,0a0h,000h,0a2h	; b17d  ..wx......yz....
	defb 000h,000h	; b18d

; ----------------------------------------------------------------------
; DATOS e10_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb18f..0xb1a1  (18 bytes)
DATA_e10_dib3:
	defb 0ffh,098h,0b1h,09ch,0b1h,0a0h,0b1h,0a0h,0b1h,0feh,015h,01bh,0ffh,0feh,015h,044h	; b18f  ...............D
	defb 0ffh,0ffh	; b19f

; ----------------------------------------------------------------------
; DATOS e11_dibujo: el dibujo del enemigo 0x11: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb1a1..0xb1dd  (60 bytes)
DATA_e11_dibujo:
	defb 0ddh,0b1h,01dh,0b2h,05dh,0b2h,0dfh,0b2h,0dfh,0b2h,0e0h,0b2h,004h,004h,003h,000h	; b1a1  ....]...........
	defb 000h,082h,000h,009h,001h,005h,000h,000h,000h,000h,000h,000h,009h,001h,002h,003h	; b1b1  ................
	defb 004h,005h,005h,006h,000h,007h,008h,000h,000h,000h,000h,000h,009h,001h,022h,003h	; b1c1  ..............".
	defb 004h,025h,025h,006h,007h,027h,028h,008h,007h,007h,008h,008h	; b1d1  .%%..'(.....

; ----------------------------------------------------------------------
; DATOS e11_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb1dd..0xb21d  (64 bytes)
DATA_e11_dib0:
	defb 0b7h,0b8h,0bfh,0c0h,0b9h,0bah,0c1h,0c2h,0bbh,0bch,0c3h,0c4h,0c5h,0c6h,0cdh,0ceh	; b1dd  ................
	defb 0c7h,0c8h,0cfh,0d0h,0c9h,0cah,0d1h,0d2h,0cbh,0cch,0d3h,0d4h,000h,000h,000h,000h	; b1ed  ................
	defb 0d5h,0d6h,0d9h,0dah,000h,000h,000h,000h,000h,000h,000h,000h,0d7h,0d8h,0dbh,0dch	; b1fd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0b5h,0b6h,0bdh,0beh	; b20d  ................

; ----------------------------------------------------------------------
; DATOS e11_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb21d..0xb25d  (64 bytes)
DATA_e11_dib1:
	defb 000h,0ddh,0e0h,0e1h,0b9h,0bah,0c1h,0c2h,0deh,000h,0e2h,000h,000h,0e3h,000h,0e5h	; b21d  ................
	defb 0c7h,0c8h,0cfh,0d0h,0c9h,0cah,0d1h,0d2h,0e4h,000h,0e6h,000h,000h,000h,000h,000h	; b22d  ................
	defb 0d5h,0d6h,0d9h,0dah,000h,000h,000h,000h,000h,000h,000h,000h,0d7h,0d8h,0dbh,0dch	; b23d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0dfh	; b24d  ................

; ----------------------------------------------------------------------
; DATOS e11_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb25d..0xb2df  (130 bytes)
DATA_e11_dib2:
	defb 000h,000h,001h,002h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25d  ................
	defb 000h,0ffh,073h,0b2h,0a9h,0b2h,004h,005h,006h,007h,008h,0ffh,0e7h,0e8h,0ebh,0ech	; b26d  ..s.............
	defb 0c7h,0c8h,0cfh,0d0h,0c9h,0cah,0d1h,0d2h,0e9h,0eah,0edh,0eeh,000h,000h,000h,0efh	; b27d  ................
	defb 0d5h,0d6h,0f0h,0dah,000h,0f3h,000h,000h,0f4h,000h,000h,000h,0d7h,0d8h,0dbh,0f1h	; b28d  ................
	defb 000h,000h,0f2h,000h,000h,0f5h,000h,000h,0f6h,000h,000h,000h,004h,005h,006h,007h	; b29d  ................
	defb 008h,0ffh,0f7h,0c6h,0f9h,0ech,0c7h,0c8h,0cfh,0d0h,0c9h,0cah,0d1h,0d2h,0cbh,0f8h	; b2ad  ................
	defb 0edh,0fah,000h,000h,000h,0fbh,0d5h,0d6h,0f0h,0dah,000h,0fdh,000h,000h,0feh,000h	; b2bd  ................
	defb 000h,000h,0d7h,0d8h,0dbh,0f1h,000h,000h,0fch,000h,000h,0ffh,000h,000h,0fdh,000h	; b2cd  ................
	defb 000h,000h	; b2dd

; ----------------------------------------------------------------------
; DATOS e11_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb2df..0xb2ed  (14 bytes)
DATA_e11_dib3:
	defb 0ffh,0e8h,0b2h,0ech,0b2h,0ech,0b2h,0ech,0b2h,0feh,00ah,017h,0ffh,0ffh	; b2df  ..............

; ----------------------------------------------------------------------
; DATOS e12_dibujo: el dibujo del enemigo 0x12: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb2ed..0xb363  (118 bytes)
DATA_e12_dibujo:
	defb 063h,0b3h,0bfh,0b3h,01bh,0b4h,02bh,0b4h,02bh,0b4h,066h,0b4h,006h,005h,005h,002h	; b2ed  c.....+.+.f.....
	defb 001h,000h,000h,00eh,007h,005h,000h,000h,000h,000h,000h,000h,000h,001h,001h,002h	; b2fd  ................
	defb 000h,000h,003h,004h,004h,000h,007h,006h,006h,000h,000h,007h,009h,00ah,00bh,000h	; b30d  ................
	defb 008h,009h,000h,00bh,00ch,008h,000h,000h,00bh,00ch,000h,001h,001h,002h,000h,003h	; b31d  ................
	defb 023h,044h,004h,000h,007h,006h,046h,00eh,000h,007h,009h,00ah,00bh,000h,008h,009h	; b32d  #D....F.........
	defb 000h,00bh,00ch,008h,008h,000h,00bh,00ch,000h,000h,00dh,00dh,000h,000h,000h,00dh	; b33d  ................
	defb 00dh,000h,000h,000h,00dh,00dh,00eh,000h,000h,00dh,00eh,00eh,000h,000h,00dh,00dh	; b34d  ................
	defb 000h,000h,000h,00dh,00dh,000h	; b35d

; ----------------------------------------------------------------------
; DATOS e12_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb363..0xb3bf  (92 bytes)
DATA_e12_dib0:
	defb 043h,044h,049h,04ah,0a7h,0a8h,0abh,0ach,0a9h,0aah,0adh,0aeh,000h,000h,000h,057h	; b363  CDIJ...........W
	defb 050h,051h,058h,059h,0afh,0b0h,0b3h,0b4h,0b1h,0b2h,0b5h,0b6h,061h,062h,000h,06bh	; b373  PQXY........ab.k
	defb 0b7h,0b8h,0bbh,0bch,05fh,060h,069h,06ah,072h,073h,07ch,07dh,085h,086h,08eh,08fh	; b383  ...._`ijrs|}....
	defb 097h,098h,0a0h,0a1h,099h,09ah,0a2h,000h,074h,075h,07eh,07fh,087h,088h,090h,091h	; b393  ........tu~.....
	defb 0beh,0bfh,0c2h,0c3h,0c0h,0c1h,0c4h,0c5h,0c6h,0c7h,0c8h,0c9h,0cah,09dh,000h,000h	; b3a3  ................
	defb 08ch,08dh,095h,096h,09eh,09fh,0a5h,0a6h,0b9h,0bah,0bdh,000h	; b3b3  ............

; ----------------------------------------------------------------------
; DATOS e12_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb3bf..0xb41b  (92 bytes)
DATA_e12_dib1:
	defb 000h,000h,0ceh,0cfh,000h,000h,0d0h,0d1h,000h,000h,0d2h,000h,000h,000h,000h,000h	; b3bf  ................
	defb 0d3h,051h,058h,059h,0d4h,0d5h,0b3h,0b4h,0d6h,000h,0d7h,000h,0d9h,0dah,000h,0dch	; b3cf  .QXY............
	defb 0b7h,0b8h,0bbh,0bch,000h,0d8h,000h,000h,000h,000h,000h,000h,000h,0e8h,0edh,0eeh	; b3df  ................
	defb 0f5h,0f6h,000h,0fch,0f7h,000h,0fdh,000h,0ddh,0deh,0e2h,0e3h,0e9h,0eah,0efh,0f0h	; b3ef  ................
	defb 0dfh,0e0h,0e4h,0e5h,0e1h,000h,0e6h,0e7h,0ebh,0ech,0f1h,0f2h,0f8h,0f9h,000h,000h	; b3ff  ................
	defb 000h,000h,0f3h,0f4h,0fah,0fbh,0feh,0ffh,0dbh,0bah,0bdh,000h	; b40f  ............

; ----------------------------------------------------------------------
; DATOS e12_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb41b..0xb42b  (16 bytes)
DATA_e12_dib2:
	defb 001h,000h,001h,0ffh,021h,0b4h,004h,0ffh,0cbh,0cch,0b3h,0cdh,0b1h,0b2h,0b5h,0b6h	; b41b  ....!...........

; ----------------------------------------------------------------------
; DATOS e12_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb42b..0xb600  (469 bytes)
DATA_e12_dib3:
	defb 00dh,00eh,0ffh,045h,046h,04bh,04ch,047h,048h,04dh,04eh,052h,053h,05ah,05bh,054h	; b42b  ...EFKLGHMNRSZ[T
	defb 055h,05ch,05dh,063h,064h,06ch,06dh,065h,066h,06eh,06fh,076h,077h,080h,081h,000h	; b43b  U\]cdlmefnovw...
	defb 089h,000h,092h,08ah,08bh,093h,094h,000h,09bh,000h,0a3h,09ch,09dh,0a4h,000h,067h	; b44b  ...............g
	defb 068h,070h,071h,078h,079h,082h,083h,07ah,07bh,084h,000h,06eh,0b4h,072h,0b4h,072h	; b45b  hpqxy..z{..n.r.r
	defb 0b4h,072h,0b4h,0feh,03ah,008h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; b46b  .r..:...........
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
