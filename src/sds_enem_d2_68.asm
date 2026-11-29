; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - enem_d2_68 (se ejecuta en 0xAE00)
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
	defb 00dh,016h,0aeh,000h,000h,063h,0afh,00eh,08bh,0aeh,000h,000h,041h,0b0h,036h,0eeh	; ae00  .....c......A.6.
	defb 0aeh,000h,000h,0d6h,0b0h,000h	; ae10

; ----------------------------------------------------------------------
; DATOS e0D_lista: la lista del enemigo 0x0D: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae16..0xae22  (12 bytes)
DATA_e0D_lista:
	defb 022h,0aeh,07bh,0aeh,080h,0aeh,081h,0aeh,084h,0aeh,089h,0aeh	; ae16  ".{.........

; ----------------------------------------------------------------------
; DATOS e0D_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae22..0xae7b  (89 bytes)
DATA_e0D_partes:
	defb 00bh,000h,000h,000h,006h,000h,011h,000h,005h,000h,000h,000h,000h,00fh,02ch,000h	; ae22  ..............,.
	defb 000h,000h,000h,000h,000h,000h,011h,000h,005h,000h,000h,00ah,000h,000h,02ch,000h	; ae32  ..............,.
	defb 000h,00eh,000h,000h,000h,000h,02ch,000h,000h,000h,000h,00ch,000h,000h,02ch,000h	; ae42  ......,.......,.
	defb 000h,000h,007h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,007h,02ch,000h	; ae52  ..............,.
	defb 000h,000h,000h,000h,000h,007h,02ch,000h,000h,000h,007h,000h,000h,000h,01dh,000h	; ae62  ......,.........
	defb 000h,000h,00ah,000h,000h,000h,01dh,000h,000h	; ae72  .........

; ----------------------------------------------------------------------
; DATOS e0D_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xae7b..0xae80  (5 bytes)
DATA_e0D_lista1:
	defb 005h,008h,005h,005h,00bh	; ae7b

; ----------------------------------------------------------------------
; DATOS e0D_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xae80..0xae81  (1 bytes)
DATA_e0D_lista2:
	defb 00bh	; ae80

; ----------------------------------------------------------------------
; DATOS e0D_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xae81..0xae84  (3 bytes)
DATA_e0D_lista3:
	defb 0ffh,0ffh,0ffh	; ae81

; ----------------------------------------------------------------------
; DATOS e0D_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xae84..0xae89  (5 bytes)
DATA_e0D_lista4:
	defb 001h,000h,000h,08ah,0aeh	; ae84

; ======================================================================
; CODIGO 0xae89..0xae8b  (2 bytes)
; ======================================================================


e0D_herido:		; La palabra 5 del enemigo 0x0D: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;ae89   ; nada: la rutina esta vacia
e0D_parte_0:		; Al enemigo 0x0D le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;ae8a   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e0E_lista: la lista del enemigo 0x0E: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xae8b..0xae97  (12 bytes)
DATA_e0E_lista:
	defb 097h,0aeh,0d0h,0aeh,0d5h,0aeh,0d6h,0aeh,0d9h,0aeh,0deh,0aeh	; ae8b  ............

; ----------------------------------------------------------------------
; DATOS e0E_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xae97..0xaed0  (57 bytes)
DATA_e0E_partes:
	defb 007h,02ah,000h,00ch,006h,016h,01fh,000h,000h,000h,00dh,000h,000h,000h,014h,000h	; ae97  .*..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,000h,000h,000h,014h,000h	; aea7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aeb7  ................
	defb 000h,000h,000h,000h,000h,000h,01fh,064h,000h	; aec7  .......d.

; ----------------------------------------------------------------------
; DATOS e0E_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaed0..0xaed5  (5 bytes)
DATA_e0E_lista1:
	defb 004h,008h,005h,005h,00bh	; aed0

; ----------------------------------------------------------------------
; DATOS e0E_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaed5..0xaed6  (1 bytes)
DATA_e0E_lista2:
	defb 00ch	; aed5

; ----------------------------------------------------------------------
; DATOS e0E_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaed6..0xaed9  (3 bytes)
DATA_e0E_lista3:
	defb 0ffh,0ffh,0ffh	; aed6

; ----------------------------------------------------------------------
; DATOS e0E_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaed9..0xaede  (5 bytes)
DATA_e0E_lista4:
	defb 001h,000h,002h,0dfh,0aeh	; aed9

; ======================================================================
; CODIGO 0xaede..0xaeee  (16 bytes)
; ======================================================================


e0E_herido:		; La palabra 5 del enemigo 0x0E: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;aede   ; nada: la rutina esta vacia
e0E_parte_0:		; Al enemigo 0x0E le dan en una parte de la mascara 0x0200 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	dec c			;aedf   ; C - 1: solo despues del dano (C = 1)
	ret nz			;aee0   ; antes (C = 0): nada
	set 4,(iy+01dh)		;aee1   ; bits 4 y 5 de +1D del enemigo
	set 5,(iy+01dh)		;aee5
	ld (ix+006h),000h		;aee9   ; la parte: +6 = 0
	ret			;aeed   ; vuelve

; ----------------------------------------------------------------------
; DATOS e36_lista: la lista del enemigo 0x36: 6 palabras (combate 0x8320
;   ficha_palabra); la 5 es una rutina (pagina1_d1 0x7FA4)
;   0xaeee..0xaefa  (12 bytes)
DATA_e36_lista:
	defb 0fah,0aeh,053h,0afh,058h,0afh,059h,0afh,05ch,0afh,061h,0afh	; aeee  ..S.X.Y.\.a.

; ----------------------------------------------------------------------
; DATOS e36_partes: las partes: cuantas y 8 bytes cada una (combate 0x8224
;   enemigo_carga, 0x82DC parte_lee)
;   0xaefa..0xaf53  (89 bytes)
DATA_e36_partes:
	defb 00bh,000h,000h,00dh,009h,000h,055h,000h,000h,008h,000h,000h,000h,000h,055h,000h	; aefa  ......U.......U.
	defb 000h,000h,000h,00dh,000h,000h,055h,000h,000h,000h,000h,000h,000h,00fh,055h,000h	; af0a  ......U.......U.
	defb 000h,000h,008h,000h,000h,000h,039h,000h,000h,000h,008h,000h,000h,000h,039h,000h	; af1a  ......9.......9.
	defb 000h,000h,000h,000h,000h,00fh,055h,000h,000h,000h,000h,000h,000h,00fh,055h,000h	; af2a  ......U.......U.
	defb 000h,000h,000h,000h,000h,00fh,055h,000h,000h,000h,008h,000h,000h,000h,039h,000h	; af3a  ......U.......9.
	defb 000h,008h,000h,000h,000h,000h,055h,000h,000h	; af4a  ......U..

; ----------------------------------------------------------------------
; DATOS e36_lista1: la palabra 1 de su lista (combate 0x903D)
;   0xaf53..0xaf58  (5 bytes)
DATA_e36_lista1:
	defb 007h,008h,007h,008h,010h	; af53

; ----------------------------------------------------------------------
; DATOS e36_lista2: la palabra 2 de su lista: su primer byte (combate 0x89C7
;   ficha_byte_2, 0x90B9)
;   0xaf58..0xaf59  (1 bytes)
DATA_e36_lista2:
	defb 00dh	; af58

; ----------------------------------------------------------------------
; DATOS e36_lista3: la palabra 3 de su lista: un byte por arma (combate
;   0x88D0)
;   0xaf59..0xaf5c  (3 bytes)
DATA_e36_lista3:
	defb 0ffh,0ffh,0ffh	; af59

; ----------------------------------------------------------------------
; DATOS e36_lista4: la palabra 4 de su lista: cuantos (nibble bajo) y 4 bytes
;   cada uno, palabra y 2 mas (pagina1_d1 0x7FCA ficha_4)
;   0xaf5c..0xaf61  (5 bytes)
DATA_e36_lista4:
	defb 001h,000h,000h,062h,0afh	; af5c

; ======================================================================
; CODIGO 0xaf61..0xaf63  (2 bytes)
; ======================================================================


e36_herido:		; La palabra 5 del enemigo 0x36: corre cuando su suma +20 baja de +28 x 0x4C / 256 (combate 0x8AED, pagina1_d1 0x7FA4 ficha_5); IX = IY = el enemigo
	ret			;af61   ; nada: la rutina esta vacia
e36_parte_0:		; Al enemigo 0x36 le dan en una parte de la mascara 0x0000 (bit 15 la parte 0): C = 0 antes del dano (combate 0x8C89), 1 despues (0x8C9D); IX = la parte, IY = el enemigo (pagina1_d1 0x7FCA, combate 0x8000)
	ret			;af62   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS e0D_dibujo: el dibujo del enemigo 0x0D: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xaf63..0xaf9f  (60 bytes)
DATA_e0D_dibujo:
	defb 09fh,0afh,0dfh,0afh,01fh,0b0h,02fh,0b0h,02fh,0b0h,030h,0b0h,004h,004h,002h,000h	; af63  .....././.0.....
	defb 000h,001h,010h,00bh,004h,006h,006h,006h,000h,000h,000h,000h,001h,002h,002h,003h	; af73  ................
	defb 004h,005h,005h,006h,007h,008h,009h,00ah,007h,00bh,00bh,00ah,001h,002h,002h,003h	; af83  ................
	defb 004h,025h,025h,006h,007h,048h,029h,00ah,007h,02bh,04bh,00ah	; af93  .%%..H)..+K.

; ----------------------------------------------------------------------
; DATOS e0D_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xaf9f..0xafdf  (64 bytes)
DATA_e0D_dib0:
	defb 021h,000h,000h,025h,000h,022h,026h,027h,023h,000h,028h,029h,000h,024h,02ah,000h	; af9f  !..%."&'#.().$*.
	defb 000h,02bh,031h,032h,02ch,02dh,033h,034h,02eh,02fh,035h,036h,030h,000h,037h,038h	; afaf  .+12,-34./560.78
	defb 039h,03ah,041h,042h,049h,04ah,051h,052h,03bh,03ch,043h,044h,03dh,03eh,045h,046h	; afbf  9:ABIJQR.<CD=>EF
	defb 03fh,040h,047h,048h,04fh,050h,057h,058h,04bh,04ch,053h,054h,04dh,04eh,055h,056h	; afcf  ?@GHOPWXKLSTMNUV

; ----------------------------------------------------------------------
; DATOS e0D_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xafdf..0xb01f  (64 bytes)
DATA_e0D_dib1:
	defb 000h,000h,000h,05fh,000h,05dh,060h,061h,05eh,000h,062h,063h,000h,000h,064h,000h	; afdf  ..._.]`a^.bc..d.
	defb 000h,065h,067h,068h,02ch,02dh,033h,034h,02eh,02fh,035h,036h,066h,000h,069h,000h	; afef  .egh,-34./56f.i.
	defb 000h,06ah,000h,06ch,06eh,06fh,000h,000h,03bh,03ch,043h,044h,03dh,03eh,045h,046h	; afff  .j.lno...<CD=>EF
	defb 06bh,000h,06dh,000h,070h,071h,000h,000h,04bh,04ch,053h,054h,04dh,04eh,055h,056h	; b00f  k.m.pq..KLSTMNUV

; ----------------------------------------------------------------------
; DATOS e0D_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb01f..0xb02f  (16 bytes)
DATA_e0D_dib2:
	defb 006h,000h,001h,0ffh,025h,0b0h,005h,0ffh,02ch,059h,033h,05bh,05ah,02fh,05ch,036h	; b01f  ....%...,Y3[Z/\6

; ----------------------------------------------------------------------
; DATOS e0D_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb02f..0xb041  (18 bytes)
DATA_e0D_dib3:
	defb 0ffh,038h,0b0h,03ch,0b0h,040h,0b0h,040h,0b0h,0feh,014h,00ch,0ffh,0feh,014h,034h	; b02f  .8.<.@.@.......4
	defb 0ffh,0ffh	; b03f

; ----------------------------------------------------------------------
; DATOS e0E_dibujo: el dibujo del enemigo 0x0E: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb041..0xb06f  (46 bytes)
DATA_e0E_dibujo:
	defb 06fh,0b0h,087h,0b0h,09fh,0b0h,0a2h,0b0h,0c1h,0b0h,0c7h,0b0h,002h,003h,000h,001h	; b041  o...............
	defb 000h,000h,000h,007h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; b051  ................
	defb 001h,004h,006h,006h,006h,002h,021h,004h,000h,000h,000h,000h,007h,000h	; b061  ......!.......

; ----------------------------------------------------------------------
; DATOS e0E_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb06f..0xb087  (24 bytes)
DATA_e0E_dib0:
	defb 08eh,08fh,08ch,08dh,074h,075h,07ah,07bh,078h,079h,07eh,07fh,000h,000h,000h,000h	; b06f  ....tuz{xy~.....
	defb 000h,000h,072h,073h,000h,000h,000h,000h	; b07f  ..rs....

; ----------------------------------------------------------------------
; DATOS e0E_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb087..0xb09f  (24 bytes)
DATA_e0E_dib1:
	defb 08eh,08fh,08ch,08dh,000h,092h,000h,094h,093h,000h,095h,000h,000h,000h,000h,000h	; b087  ................
	defb 000h,000h,090h,091h,000h,000h,000h,000h	; b097  ........

; ----------------------------------------------------------------------
; DATOS e0E_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb09f..0xb0a2  (3 bytes)
DATA_e0E_dib2:
	defb 000h,000h,0ffh	; b09f

; ----------------------------------------------------------------------
; DATOS e0E_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb0a2..0xb0a4  (2 bytes)
DATA_e0E_dib3:
	defb 0a4h,0b0h	; b0a2

; ----------------------------------------------------------------------
; DATOS e0E_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb0a4..0xb0c1  (29 bytes)
DATA_e0E_dib3_1:
	defb 001h,006h,002h,004h,0ffh,089h,08ah,08ch,08dh,000h,080h,000h,084h,081h,082h,085h	; b0a4  ................
	defb 086h,083h,000h,087h,000h,074h,088h,07ah,07bh,08bh,079h,07eh,07fh	; b0b4  .....t.z{.y~.

; ----------------------------------------------------------------------
; DATOS e0E_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb0c1..0xb0d6  (21 bytes)
DATA_e0E_dib4:
	defb 007h,0ffh,076h,077h,07ch,07dh,0cfh,0b0h,0d5h,0b0h,0d5h,0b0h,0d5h,0b0h,001h,001h	; b0c1  ..vw|}..........
	defb 0feh,014h,017h,0ffh,0ffh	; b0d1

; ----------------------------------------------------------------------
; DATOS e36_dibujo: el dibujo del enemigo 0x36: 5 palabras (a 0xD6A0), +0E y
;   +0F banderas (pagina1_d1 0x4938, 0x4930), +10 el color (0xD685), desde +1C
;   tablas de alto x ancho (0x4922 ficha_mas)
;   0xb0d6..0xb124  (78 bytes)
DATA_e36_dibujo:
	defb 024h,0b1h,078h,0b1h,0cch,0b1h,0e4h,0b1h,03ch,0b2h,03dh,0b2h,005h,005h,005h,000h	; b0d6  $.x.....<.=.....
	defb 001h,000h,001h,00bh,001h,004h,003h,001h,000h,000h,003h,001h,001h,001h,002h,003h	; b0e6  ................
	defb 000h,001h,001h,004h,005h,005h,006h,007h,008h,009h,00ah,006h,007h,00bh,009h,00ah	; b0f6  ................
	defb 006h,000h,000h,000h,00ah,001h,001h,002h,003h,000h,021h,041h,024h,025h,005h,006h	; b106  ..........!A$%..
	defb 027h,028h,029h,00ah,006h,007h,02bh,009h,00ah,006h,000h,000h,000h,00ah	; b116  '()...+.......

; ----------------------------------------------------------------------
; DATOS e36_dib0: la lista 0 del dibujo, hasta 0xFF (pagina1_d1 0x49AE)
;   0xb124..0xb178  (84 bytes)
DATA_e36_dib0:
	defb 000h,000h,004h,005h,000h,000h,006h,007h,00ch,00dh,016h,017h,00eh,00fh,018h,019h	; b124  ................
	defb 09ch,001h,008h,009h,002h,003h,00ah,00bh,010h,011h,01ah,01bh,012h,013h,01ch,01dh	; b134  ................
	defb 014h,015h,01eh,01fh,020h,021h,02ah,02bh,034h,035h,03eh,03fh,046h,047h,04ah,04bh	; b144  .... !*+45>?FGJK
	defb 022h,023h,02ch,02dh,036h,037h,000h,040h,024h,025h,02eh,02fh,026h,027h,030h,031h	; b154  "#,-67.@$%./&'01
	defb 03ah,03bh,043h,000h,028h,029h,032h,033h,03ch,03dh,044h,045h,048h,049h,04ch,04dh	; b164  :.C.()23<=DEHILM
	defb 038h,039h,041h,042h	; b174

; ----------------------------------------------------------------------
; DATOS e36_dib1: la lista 1 del dibujo, hasta 0xFF (pagina1_d1 0x499F)
;   0xb178..0xb1cc  (84 bytes)
DATA_e36_dib1:
	defb 000h,000h,075h,076h,000h,000h,077h,078h,00ch,00dh,016h,017h,00eh,00fh,018h,019h	; b178  ..uv..wx........
	defb 000h,000h,079h,07ah,000h,000h,07bh,000h,010h,011h,01ah,01bh,012h,013h,01ch,01dh	; b188  ..yz..{.........
	defb 07ch,000h,07dh,000h,07eh,07fh,082h,083h,086h,087h,08eh,08fh,096h,097h,09ah,09bh	; b198  |.}.~...........
	defb 022h,023h,02ch,02dh,088h,089h,090h,091h,024h,025h,02eh,02fh,026h,027h,030h,031h	; b1a8  "#,-....$%./&'01
	defb 08ah,08bh,092h,093h,080h,081h,084h,085h,08ch,08dh,094h,095h,098h,099h,09ah,09bh	; b1b8  ................
	defb 038h,039h,041h,042h	; b1c8

; ----------------------------------------------------------------------
; DATOS e36_dib2: la tabla 2 del dibujo: una lista por +0B del enemigo
;   (pagina1_d1 0x49D0)
;   0xb1cc..0xb1e4  (24 bytes)
DATA_e36_dib2:
	defb 002h,000h,001h,002h,003h,0ffh,0d8h,0b1h,0deh,0b1h,0d8h,0b1h,002h,0ffh,051h,000h	; b1cc  ..............Q.
	defb 008h,009h,002h,0ffh,062h,063h,008h,009h	; b1dc  ....bc..

; ----------------------------------------------------------------------
; DATOS e36_dib3: la tabla 3 del dibujo: una lista por +0C del enemigo - 1
;   (pagina1_d1 0x48FB, 0x49E5)
;   0xb1e4..0xb1ee  (10 bytes)
DATA_e36_dib3:
	defb 0eeh,0b1h,000h,0b2h,012h,0b2h,024h,0b2h,02ah,0b2h	; b1e4  ......$.*.

; ----------------------------------------------------------------------
; DATOS e36_dib3_1: la lista 1 de la dib3, hasta 0xFF
;   0xb1ee..0xb200  (18 bytes)
DATA_e36_dib3_1:
	defb 001h,0ffh,04eh,04fh,052h,053h,050h,000h,054h,055h,058h,059h,05ch,05dh,05ah,05bh	; b1ee  ..NORSP.TUXY\]Z[
	defb 05eh,019h	; b1fe

; ----------------------------------------------------------------------
; DATOS e36_dib3_2: la lista 2 de la dib3, hasta 0xFF
;   0xb200..0xb212  (18 bytes)
DATA_e36_dib3_2:
	defb 001h,0ffh,05fh,060h,064h,065h,061h,000h,066h,067h,068h,069h,06ch,06dh,06ah,06bh	; b200  .._`dea.fghilmjk
	defb 06eh,019h	; b210

; ----------------------------------------------------------------------
; DATOS e36_dib3_3: la lista 3 de la dib3, hasta 0xFF
;   0xb212..0xb224  (18 bytes)
DATA_e36_dib3_3:
	defb 001h,0ffh,05fh,06fh,070h,071h,061h,000h,066h,067h,072h,073h,06ch,074h,06ah,06bh	; b212  .._opqa.fgrsltjk
	defb 06eh,019h	; b222

; ----------------------------------------------------------------------
; DATOS e36_dib3_4: la lista 4 de la dib3, hasta 0xFF
;   0xb224..0xb22a  (6 bytes)
DATA_e36_dib3_4:
	defb 003h,0ffh,000h,000h,056h,057h	; b224

; ----------------------------------------------------------------------
; DATOS e36_dib3_5: la lista 5 de la dib3, hasta 0xFF
;   0xb22a..0xb23c  (18 bytes)
DATA_e36_dib3_5:
	defb 001h,0ffh,05fh,06fh,070h,071h,061h,000h,066h,067h,068h,069h,06ch,06dh,06ah,06bh	; b22a  .._opqa.fghilmjk
	defb 06eh,019h	; b23a

; ----------------------------------------------------------------------
; DATOS e36_dib4: la lista 4 del dibujo, hasta 0xFF (pagina1_d1 0x4A01)
;   0xb23c..0xb600  (964 bytes)
DATA_e36_dib4:
	defb 0ffh,045h,0b2h,057h,0b2h,05fh,0b2h,057h,0b2h,001h,001h,002h,002h,005h,0feh,008h	; b23c  .E.W._.W........
	defb 00bh,005h,003h,0feh,013h,00bh,003h,003h,001h,001h,0ffh,004h,004h,0feh,00bh,035h	; b24c  ...............5
	defb 004h,004h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b26c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b38c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b39c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b40c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b41c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b42c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b43c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b44c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b45c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b46c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b47c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b48c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b49c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b50c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b51c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b52c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b53c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b54c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b55c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b56c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ec  ................
	defb 000h,000h,000h,000h	; b5fc
