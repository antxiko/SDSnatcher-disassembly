; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_62 (se ejecuta en 0xAE00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ae00


; ----------------------------------------------------------------------
; DATOS cabecera: la cabecera de la sala: 12 palabras (CABECERA_SALA)
;   0xae00..0xae18  (24 bytes)
DATA_cabecera:
	defb 02ch,0aeh,000h,0b4h,0a1h,0afh,086h,0aeh,063h,0afh,0a2h,0afh,003h,0b0h,000h,000h	; ae00  ,.......c.......
	defb 0d7h,0b0h,062h,0aeh,0fch,0b0h,04ah,0aeh	; ae10  ..b...J.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 20 bytes = 4 x 5
;   0xae18..0xae2c  (20 bytes)
DATA_modos:
	defb 040h,01dh,0bbh,011h,013h,040h,01dh,0bbh,011h,053h,040h,01dh,0bbh,011h,093h,000h	; ae18  @....@...S@.....
	defb 01dh,0bbh,011h,013h	; ae28

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 30 bytes = 6 x 5
;   0xae2c..0xae4a  (30 bytes)
DATA_partes:
	defb 000h,0ffh,02ch,0ffh,050h,001h,02bh,06ah,0ffh,038h,002h,02bh,06ah,037h,060h,003h	; ae2c  ..,.P.+j.8.+j7`.
	defb 0ffh,020h,04fh,080h,003h,01fh,040h,05fh,07eh,003h,03fh,060h,05fh,07eh	; ae3c  . O...@_~.?`_~

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 24 bytes = 3 x 8
;   0xae4a..0xae62  (24 bytes)
DATA_paletas:
	defb 007h,005h,037h,007h,005h,002h,022h,002h,060h,004h,070h,006h,050h,002h,022h,002h	; ae4a  ..7...".`.p.P.".
	defb 003h,005h,024h,007h,001h,003h,022h,002h	; ae5a  ..$...".

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 36 bytes
;   = 6 x 6
;   0xae62..0xae86  (36 bytes)
DATA_clases:
	defb 022h,090h,000h,002h,000h,000h,022h,020h,000h,006h,081h,000h,022h,040h,000h,006h	; ae62  "....." ...."@..
	defb 081h,080h,022h,050h,000h,006h,0a3h,000h,022h,050h,000h,006h,0a3h,000h,022h,070h	; ae72  .."P...."P...."p
	defb 000h,006h,083h,000h	; ae82

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 221 bytes = 22 x 10 + 0xFF (el final)
;   0xae86..0xaf63  (221 bytes)
DATA_salidas:
	defb 001h,00fh,01ch,04fh,003h,001h,000h,003h,012h,0ffh,004h,0ffh,006h,020h,001h,002h	; ae86  ...O......... ..
	defb 000h,000h,0ffh,0ffh,005h,0ffh,006h,040h,001h,002h,000h,000h,0ffh,0ffh,006h,0ffh	; ae96  .......@........
	defb 018h,00fh,001h,002h,000h,000h,0ffh,0ffh,001h,0ffh,02eh,014h,001h,002h,001h,002h	; aea6  ................
	defb 0ffh,0ffh,002h,0ffh,02eh,033h,001h,002h,001h,002h,0ffh,0ffh,003h,0ffh,040h,003h	; aeb6  .....3........@.
	defb 001h,002h,001h,002h,0ffh,0ffh,00bh,0ffh,03eh,00fh,001h,002h,001h,000h,0ffh,0ffh	; aec6  ........>.......
	defb 00ch,0ffh,056h,026h,001h,002h,001h,000h,0ffh,0ffh,00dh,0ffh,062h,01ah,001h,002h	; aed6  ..V&........b...
	defb 001h,000h,0ffh,0ffh,00eh,0ffh,068h,026h,001h,002h,001h,000h,0ffh,0ffh,007h,0ffh	; aee6  ......h&........
	defb 03ah,03fh,001h,002h,002h,002h,0ffh,0ffh,008h,0ffh,052h,056h,001h,002h,002h,002h	; aef6  :?........RV....
	defb 0ffh,0ffh,009h,0ffh,05eh,04ah,001h,002h,002h,002h,0ffh,0ffh,00ah,0ffh,064h,056h	; af06  ....^J........dV
	defb 001h,002h,002h,002h,0ffh,0ffh,010h,0ffh,036h,055h,001h,002h,002h,000h,0ffh,0ffh	; af16  ........6U......
	defb 00fh,0ffh,001h,075h,001h,002h,003h,002h,000h,062h,012h,0ffh,007h,05bh,001h,002h	; af26  ...u.....b...[..
	defb 003h,000h,000h,050h,011h,0ffh,021h,063h,001h,002h,004h,002h,020h,0ffh,014h,0ffh	; af36  ...P..!c.... ...
	defb 027h,07ah,001h,002h,004h,000h,020h,0ffh,013h,0ffh,041h,07ah,001h,002h,005h,002h	; af46  'z.... ...Az....
	defb 040h,0ffh,000h,013h,042h,062h,001h,004h,005h,002h,040h,0ffh,0ffh	; af56  @...Bb....@..

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 12 bytes = 2 x 6
;   0xaf63..0xaf6f  (12 bytes)
DATA_cambios:
	defb 062h,040h,0deh,0b1h,06fh,0afh,062h,040h,0e3h,0b1h,06fh,0afh	; af63  b@..o.b@..o.

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xaf6f..0xafa1  (50 bytes)
DATA_cambio_1_datos:
	defb 003h,004h,0cch,0cdh,0ceh,0cfh,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,0d6h,0d7h,0c2h,0bch	; af6f  ................
	defb 0c7h,0ceh,0c3h,0c5h,0c8h,0cah,0c4h,0c6h,0c9h,0cbh,0bch,001h,001h,0c7h,0c5h,049h	; af7f  ...............I
	defb 049h,0c8h,0c6h,053h,053h,0c9h,001h,001h,001h,001h,049h,049h,049h,04ah,053h,053h	; af8f  I..SS.....IIIJSS
	defb 053h,054h	; af9f

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xafa1..0xafa2  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; afa1

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 97 bytes = 16 x 6 + 0xFF (el final)
;   0xafa2..0xb003  (97 bytes)
DATA_zonas:
	defb 065h,000h,036h,055h,001h,002h,065h,001h,001h,075h,001h,002h,065h,002h,035h,055h	; afa2  e.6U..e..u..e.5U
	defb 001h,002h,065h,002h,002h,075h,001h,002h,00ah,000h,006h,00fh,001h,002h,00ah,001h	; afb2  ..e..u..........
	defb 018h,01fh,001h,002h,00ah,002h,02ah,038h,001h,002h,00ah,003h,012h,039h,001h,002h	; afc2  ......*8.....9..
	defb 00ah,004h,00ch,029h,001h,002h,00ah,005h,032h,01ch,001h,002h,00ah,006h,032h,00eh	; afd2  ...)....2.....2.
	defb 001h,002h,00ah,007h,044h,029h,001h,002h,00ah,008h,04ah,009h,001h,002h,00ah,009h	; afe2  ....D)....J.....
	defb 056h,009h,001h,002h,00ah,00ah,050h,028h,001h,002h,00ah,00bh,068h,02bh,001h,002h	; aff2  V.....P(....h+..
	defb 0ffh	; b002

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xb003..0xb009  (6 bytes)
DATA_guiones:
	defb 009h,0b0h,026h,0b0h,04fh,0b0h	; b003

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xb009..0xb011  (8 bytes)
DATA_rutinas:
	defb 011h,0b0h,018h,0b0h,041h,0b0h,066h,0b0h	; b009  ....A.f.

; ----------------------------------------------------------------------
; DATOS dato_B011: lo nombra el codigo de la sala: ld hl,0b011h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB01D
;   0xb011..0xb018  (7 bytes)
DATA_dato_B011:
	defb 049h,072h,000h,001h,002h,0ffh,000h	; b011

; ======================================================================
; CODIGO 0xb018..0xb026  (14 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xB009)
	ld a,004h		;b018   ; se van los actores con +1 = 4 (0xB0EB)
	call se_van_todos		;b01a
	ld hl,0b011h		;b01d   ; el actor suelto de 0xB011...
	call 0022ah		;b020   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)
	jp jugador_quieto		;b023   ; y el jugador quieto (guion 0xFF)

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xb026..0xb041  (27 bytes)
DATA_guion_1:
	defb 000h,08dh,083h,003h,002h,084h,004h,004h,082h,002h,011h,08eh,084h,080h,084h,080h	; b026  ................
	defb 084h,080h,00ch,074h,00ah,001h,000h,001h,004h,001h,0ffh	; b036  ...t.......

; ======================================================================
; CODIGO 0xb041..0xb04f  (14 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xB009)
	ld a,(0c092h)		;b041   ; 0xC092 (partida 0x9908 objeto_usa)...
	cp 00ch		;b044   ; ...menos de 0x0C?
	ret nc			;b046   ; no: nada
	ld (0c26dh),a		;b047   ; se guarda en 0xC26D (la salida de la rutina 3)
	ld a,002h		;b04a   ; y el jugador con el guion 2
	jp jugador_guion		;b04c

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xb04f..0xb066  (23 bytes)
DATA_guion_2:
	defb 000h,087h,080h,086h,080h,000h,001h,00ch,097h,000h,00fh,00bh,003h,000h,002h,00ch	; b04f  ................
	defb 098h,085h,080h,000h,001h,088h,0ffh	; b05f

; ======================================================================
; CODIGO 0xb066..0xb077  (17 bytes)
; ======================================================================


sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xB009)
	ld a,(0c26dh)		;b066   ; 0xC26D...
	add a,a			;b069   ; ...x 8...
	add a,a			;b06a
	add a,a			;b06b
	ld e,a			;b06c
	ld d,000h		;b06d
	ld hl,0b077h		;b06f   ; ...+ 0xB077: una de las salidas de 8 bytes
	add hl,de			;b072
	call 00218h		;b073   ; -> motor L_0218 | pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
	ret			;b076   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B077: lo nombra el codigo de la sala: ld hl,0b077h en 0xB06F
;   0xb077..0xb0d7  (96 bytes)
DATA_dato_B077:
	defb 0ffh,0ffh,030h,004h,001h,002h,0ffh,0ffh,0ffh,0ffh,042h,014h,001h,002h,0ffh,0ffh	; b077  ..0.......B.....
	defb 0ffh,0ffh,054h,02ch,001h,002h,0ffh,0ffh,0ffh,0ffh,03ch,02dh,001h,002h,0ffh,0ffh	; b087  ..T,......<-....
	defb 0ffh,0ffh,036h,01dh,001h,002h,0ffh,0ffh,0ffh,0ffh,030h,04dh,002h,002h,0ffh,0ffh	; b097  ..6.......0M....
	defb 0ffh,0ffh,030h,03eh,002h,002h,0ffh,0ffh,0ffh,0ffh,042h,058h,002h,002h,0ffh,0ffh	; b0a7  ..0>......BX....
	defb 0ffh,0ffh,048h,039h,002h,002h,0ffh,0ffh,0ffh,0ffh,054h,039h,002h,002h,0ffh,0ffh	; b0b7  ..H9......T9....
	defb 0ffh,0ffh,04eh,058h,002h,002h,0ffh,0ffh,0ffh,0ffh,066h,05bh,002h,002h,0ffh,0ffh	; b0c7  ..NX......f[....

; ======================================================================
; CODIGO 0xb0d7..0xb0ff  (40 bytes)
; ======================================================================


jugador_quieto:		; El jugador con el guion 0xFF desde el principio
	ld a,0ffh		;b0d7   ; 0xFF
jugador_guion:		; El jugador (0xC500) con el guion A desde el principio: +3, +0E y +5 a 0
	ld ix,0c500h		;b0d9   ; el jugador
	ld (ix+002h),a		;b0dd   ; el guion
	xor a			;b0e0   ; 0:
	ld (ix+003h),a		;b0e1   ; la orden,
	ld (ix+00eh),a		;b0e4   ; la espera
	ld (ix+005h),a		;b0e7   ; y las repeticiones
	ret			;b0ea   ; vuelve
se_van_todos:		; Cada actor con +1 = A se va: tipo 0 y un hueco mas (0xC337)
	push af			;b0eb   ; se guarda A
	call 08027h		;b0ec   ; -> partida L_8027 | IX = un actor con +1 = A (partida 0x9429 actor_con_1)
	pop bc			;b0ef   ; B = A
	ret c			;b0f0   ; no hay mas: vuelve
	ld a,b			;b0f1   ; A
	ld (ix+000h),000h		;b0f2   ; tipo 0: se va
	ld hl,0c337h		;b0f6   ; un hueco mas...
	inc (hl)			;b0f9   ; ...(0xC337)
	jr se_van_todos		;b0fa   ; otro
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	call salta_tabla		;b0fc   ; A = 0: el reflejo del actor (0xB103); A = 1: por bloque (0xB17F)

; ----------------------------------------------------------------------
; DATOS saltos_B0FF: Tabla de saltos (2 destinos de codigo), tras el call de
;   0xB0FC
;   0xb0ff..0xb103  (4 bytes)
DATA_saltos_B0FF:
	defw 0b103h,0b17fh	; b0ff  -> reflejo bloque_sobre_agua

; ======================================================================
; CODIGO 0xb103..0xb141  (62 bytes)
; ======================================================================


reflejo:		; A = 0: si el actor IX pisa agua (bloques del rango 0xC1CD en sus ultimas filas), su reflejo: una copia en 0xD6C0 dada la vuelta (fila = 2 x distancia - 1 - la suya; hacia donde mira por la tabla 0xB141); IX = la copia y acarreo (se pinta)
	ld a,(ix+000h)		;b103   ; su tipo...
	cp 007h		;b106   ; ...es 7?
	ret z			;b108   ; si: sin reflejo
	call agua_debajo		;b109   ; A = las filas hasta el agua (0xB149)
	ret nc			;b10c   ; no hay: sin reflejo
	push af			;b10d   ; se guarda
	push ix		;b10e   ; el actor...
	pop hl			;b110
	ld de,0d6c0h		;b111   ; ...copiado a 0xD6C0 (32 bytes)
	ld bc,00020h		;b114
	ldir		;b117
	pop af			;b119   ; la distancia
	ld ix,0d6c0h		;b11a   ; IX = la copia
	add a,a			;b11e   ; 2 x distancia - 1
	dec a			;b11f
	ld b,a			;b120   ; B
	sub (ix+00ah)		;b121   ; - la fila en la pantalla...
	neg		;b124   ; ...dada la vuelta
	ld (ix+00ah),a		;b126   ; la fila del reflejo en la pantalla
	ld a,b			;b129   ; lo mismo...
	sub (ix+008h)		;b12a   ; ...con la fila del mapa
	neg		;b12d
	ld (ix+008h),a		;b12f
	ld a,(ix+00fh)		;b132   ; hacia donde mira...
	ld hl,0b141h		;b135   ; ...por la tabla de 0xB141...
	call hl_mas_a		;b138
	ld a,(hl)			;b13b   ; ...al reves
	ld (ix+00fh),a		;b13c
	scf			;b13f   ; acarreo: se pinta
	ret			;b140   ; vuelve

; ----------------------------------------------------------------------
; DATOS dato_B141: lo nombra el codigo de la sala: ld hl,0b141h en 0xB135
;   0xb141..0xb149  (8 bytes)
DATA_dato_B141:
	defb 007h,006h,003h,002h,005h,004h,001h,000h	; b141  ........

; ======================================================================
; CODIGO 0xb149..0xb1d0  (135 bytes)
; ======================================================================


agua_debajo:		; Para cada columna del actor IX (su ancho, +16), mira desde su ultima fila hacia arriba, hasta 6 filas (0xB163): acarreo y A = las filas hasta el primer bloque del rango 0xC1CD (agua)
	call tamano		;b149   ; B = el ancho, C = el alto (0xB1A0)
	ld l,(ix+008h)		;b14c   ; la fila...
	ld h,(ix+009h)		;b14f   ; ...y la columna del actor en el mapa
	ld a,c			;b152   ; el alto...
	dec a			;b153   ; ...- 1...
	add a,l			;b154   ; ...+ la fila: su ultima fila
	ld l,a			;b155
L_B156:
	push hl			;b156   ; se guardan
	push bc			;b157
	call agua_columna		;b158   ; esta columna (0xB163)
	ld a,c			;b15b   ; A = la distancia
	pop bc			;b15c
	pop hl			;b15d
	ret c			;b15e   ; encontrado: acarreo
	inc h			;b15f   ; la columna siguiente
	djnz L_B156		;b160   ; otra
	ret			;b162   ; vuelve (sin acarreo)
agua_columna:		; Desde la fila L hacia arriba, hasta 6 filas o el borde de la parte (0xC332): acarreo y C = la distancia si el bloque del mapa (0xB1B5) esta en el rango 0xC1CD
	ld bc,00600h		;b163   ; 6 filas, C = 0
L_B166:
	ld a,(0c332h)		;b166   ; el borde de la parte (0xC332)...
	cp l			;b169   ; ...es esta fila?
	ret z			;b16a   ; si: sin acarreo
	push bc			;b16b   ; se guardan
	push hl			;b16c
	call bloque_mapa		;b16d   ; el bloque del mapa (0xB1B5)
	ld hl,(0c1cdh)		;b170   ; el rango 0xC1CD...
	call en_rango		;b173   ; ...dentro? (0xB198)
	pop hl			;b176
	pop bc			;b177
	ret c			;b178   ; si: acarreo
	inc c			;b179   ; la distancia + 1
	dec l			;b17a   ; la fila de arriba
	djnz L_B166		;b17b   ; otra
	and a			;b17d   ; sin acarreo
	ret			;b17e   ; vuelve
bloque_sobre_agua:		; A = 1: el bloque HL del actor IX se pinta (acarreo) solo si el bloque del mapa que tapa esta en el rango 0xC1CB
	ex de,hl			;b17f   ; DE = el bloque dentro del actor
	call bloque_del_mapa_actor		;b180   ; el bloque del mapa (0xB18A)
	ld hl,(0c1cbh)		;b183   ; el rango 0xC1CB...
	call en_rango		;b186   ; ...dentro? (0xB198)
	ret			;b189   ; vuelve
bloque_del_mapa_actor:		; A = el bloque del mapa en el sitio del actor IX (+8 fila, +9 columna) + HL
	ld a,l			;b18a   ; la fila...
	add a,(ix+008h)		;b18b   ; ...+ la del actor
	ld l,a			;b18e
	ld a,h			;b18f   ; la columna...
	add a,(ix+009h)		;b190   ; ...+ la del actor
	ld h,a			;b193
	call bloque_mapa		;b194   ; el bloque (0xB1B5)
	ret			;b197   ; vuelve
en_rango:		; Acarreo si L <= A <= H
	cp l			;b198   ; A contra L...
	ccf			;b199   ; ...menos: sin acarreo
	ret nc			;b19a
	cp h			;b19b   ; A contra H...
	ret c			;b19c   ; ...menos: acarreo
	ret nz			;b19d   ; mas: sin acarreo
	scf			;b19e   ; igual: acarreo
	ret			;b19f   ; vuelve
tamano:		; B = el ancho y C = el alto del actor IX (+16: nibble alto y bajo)
	ld a,(ix+016h)		;b1a0   ; +16
	ld b,a			;b1a3
	and 00fh		;b1a4   ; el nibble bajo...
	ld c,a			;b1a6   ; ...C = el alto
	ld a,b			;b1a7   ; el alto...
	and 0f0h		;b1a8
	rrca			;b1aa   ; ...a los bits bajos
	rrca			;b1ab
	rrca			;b1ac
	rrca			;b1ad
	ld b,a			;b1ae   ; B = el ancho
	ret			;b1af   ; vuelve
hl_mas_a:		; HL + A
	add a,l			;b1b0
	ld l,a			;b1b1
	ret nc			;b1b2
	inc h			;b1b3   ; el acarreo a H
	ret			;b1b4   ; vuelve
bloque_mapa:		; A = el bloque del mapa de la zona en la fila L, columna H: 0x4000 + fila x 128 + columna
	ld a,h			;b1b5   ; la columna aparte
	ld h,l			;b1b6   ; la fila...
	ld l,000h		;b1b7   ; ...x 256...
	srl h		;b1b9   ; ...y / 2: x 128
	rr l		;b1bb
	call hl_mas_a		;b1bd   ; + la columna
	ld a,h			;b1c0   ; + 0x4000 (el mapa, descompresor 1)
	add a,040h		;b1c1
	ld h,a			;b1c3
	ld a,(hl)			;b1c4   ; el bloque
	ret			;b1c5   ; vuelve
salta_tabla:		; Salta a la palabra A de la tabla que va detras del call (como el 0x09FF del motor)
	pop hl			;b1c6   ; la tabla
	add a,a			;b1c7   ; A x 2
	call hl_mas_a		;b1c8   ; + la tabla
	ld a,(hl)			;b1cb   ; la palabra...
	inc hl			;b1cc
	ld h,(hl)			;b1cd
	ld l,a			;b1ce
	jp (hl)			;b1cf   ; ...y se salta

; ----------------------------------------------------------------------
; DATOS listas_B1D0: 2 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb1d0..0xb1de  (14 bytes)
DATA_listas_B1D0:
	defb 001h,001h,001h,001h,001h,000h,002h,005h,001h,002h,002h,005h,001h,000h	; b1d0  ..............

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A)
;   0xb1de..0xb1e3  (5 bytes)
DATA_cambio_1_lista:
	defb 003h,005h,001h,002h,003h	; b1de

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A); 4
;   cuadros y el 0 final
;   0xb1e3..0xb1e8  (5 bytes)
DATA_cambio_2_lista:
	defb 003h,005h,002h,001h,000h	; b1e3

; ----------------------------------------------------------------------
; DATOS listas_B1E8: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb1e8..0xb1f4  (12 bytes)
DATA_listas_B1E8:
	defb 004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b1e8  ............

; ----------------------------------------------------------------------
; DATOS relleno_B1F4: ceros hasta 0xB400
;   0xb1f4..0xb400  (524 bytes)
DATA_relleno_B1F4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b204  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b214  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b224  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b234  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b244  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b254  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b264  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b274  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b284  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b294  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b304  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b314  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b324  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b334  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b344  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b354  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b364  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b374  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b384  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b394  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f4  ............

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 002h,049h,071h,004h,048h,04ch,06fh,075h,049h,071h,03bh,000h,000h,03ch,01ch,003h	; b400  .Iq.HLouIq...<..
	defb 034h,048h,010h,024h,03ch,01ch,038h,000h,000h,048h,010h,005h,040h,050h,00ch,020h	; b410  4H.$<.8..H..@P.
	defb 048h,010h,039h,000h,000h,05ah,014h,003h,050h,060h,00ch,028h,05ah,014h,038h,000h	; b420  H.9..Z..P`.(Z.8.
	defb 000h,066h,032h,005h,058h,06ah,02ch,038h,066h,032h,039h,000h,000h,066h,009h,003h	; b430  .f2.Xj,8f29..f..
	defb 058h,06ah,000h,018h,066h,009h,038h,000h,002h,05ah,042h,002h,057h,068h,03ch,04ch	; b440  Xj..f.8..ZB.Wh<L
	defb 05ah,042h,023h,000h,000h,053h,050h,003h,04ch,05ah,044h,054h,053h,050h,038h,000h	; b450  ZB#..SP.LZDTSP8.
	defb 000h,04eh,046h,005h,044h,054h,040h,054h,04eh,046h,039h,000h,000h,042h,04ah,005h	; b460  .NF.DT@TNF9..BJ.
	defb 038h,04ch,040h,058h,042h,04ah,039h,000h,000h,034h,05ch,003h,02ch,03ah,055h,060h	; b470  8L@XBJ9..4\.,:U`
	defb 034h,05ch,038h,000h,000h,00fh,054h,001h,00ah,014h,050h,05ch,00fh,054h,022h,000h	; b480  4\8...T...P\.T".
	defb 000h,010h,059h,002h,00bh,018h,056h,060h,010h,059h,023h,000h,000h,014h,055h,002h	; b490  ..Y...V`.Y#...U.
	defb 00fh,01ah,050h,060h,014h,055h,023h,000h,000h,01bh,054h,001h,017h,020h,050h,05ch	; b4a0  ..P`.U#...T.. P\
	defb 01bh,054h,022h,000h,000h,01ch,05ah,001h,017h,020h,054h,060h,01ch,05ah,022h,000h	; b4b0  .T"...Z.. T`.Z".
	defb 000h,01ch,064h,002h,017h,020h,05fh,078h,01ch,064h,023h,000h,000h,01ch,074h,001h	; b4c0  ..d.. _x.d#...t.
	defb 017h,020h,064h,080h,01ch,074h,022h,000h,000h,015h,069h,001h,011h,018h,060h,070h	; b4d0  . d..t"...i...`p
	defb 015h,069h,022h,000h,000h,015h,074h,002h,011h,018h,068h,078h,015h,074h,023h,000h	; b4e0  .i"...t...hx.t#.
	defb 000h,015h,07ch,002h,011h,018h,070h,080h,015h,07ch,023h,000h,000h,00eh,068h,001h	; b4f0  ..|...p..|#...h.
	defb 006h,012h,060h,070h,00eh,068h,022h,000h,000h,00bh,073h,002h,006h,012h,068h,078h	; b500  ..`p.h"...s...hx
	defb 00bh,073h,023h,000h,000h,00dh,07ch,001h,006h,012h,070h,080h,00dh,07ch,022h,000h	; b510  .s#...|...p..|".
	defb 000h,004h,06ch,002h,000h,008h,060h,072h,004h,06ch,023h,000h,000h,030h,07ah,002h	; b520  ..l...`r.l#..0z.
	defb 028h,038h,078h,080h,030h,07ah,023h,000h,000h,036h,07ch,001h,032h,040h,078h,080h	; b530  (8x.0z#..6|.2@x.
	defb 036h,07ch,022h,000h,000h,03ch,06fh,002h,038h,040h,060h,07ch,03ch,06fh,023h,000h	; b540  6|"..<o.8@`|<o#.
	defb 000h,036h,072h,001h,030h,03ch,06ch,078h,036h,072h,022h,000h,000h,035h,068h,001h	; b550  .6r.0<lx6r"..5h.
	defb 030h,03ch,060h,070h,035h,068h,022h,000h,000h,02ah,06bh,002h,020h,030h,067h,070h	; b560  0<`p5h"..*k. 0gp
	defb 02ah,06bh,023h,000h,000h,02bh,063h,002h,024h,030h,060h,068h,02bh,063h,023h,000h	; b570  *k#..+c.$0`h+c#.
	defb 000h,02fh,064h,001h,02ch,034h,060h,068h,02fh,064h,022h,000h,000h,059h,071h,003h	; b580  ./d.,4`h/d"..Yq.
	defb 052h,060h,06ch,07ah,059h,071h,038h,000h,000h,05ah,06ah,005h,052h,060h,060h,070h	; b590  R`lzYq8..Zj.R``p
	defb 05ah,06ah,039h,000h,000h,04ah,07bh,005h,046h,050h,078h,080h,04ah,07bh,039h,000h	; b5a0  Zj9..J{.FPx.J{9.
	defb 000h,04fh,064h,003h,04ch,052h,061h,06ch,04fh,064h,038h,000h,0ffh,000h,000h,000h	; b5b0  .Od.LRalOd8.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
