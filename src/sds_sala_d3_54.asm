; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sala_d3_54 (se ejecuta en 0xAE00)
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
	defb 01dh,0aeh,000h,0b4h,0c3h,0aeh,04ch,0aeh,07fh,0aeh,0c4h,0aeh,0d7h,0aeh,000h,000h	; ae00  ......L.........
	defb 0adh,0b0h,034h,0aeh,091h,0b1h,02ch,0aeh	; ae10  ..4...,.

; ----------------------------------------------------------------------
; DATOS modos: los modos de las partes: 5 bytes por modo (partida 0x99E0
;   parte_modo, lista fija 0xAE18); 5 bytes = 1 x 5
;   0xae18..0xae1d  (5 bytes)
DATA_modos:
	defb 000h,009h,072h,000h,000h	; ae18

; ----------------------------------------------------------------------
; DATOS partes: las partes de la sala: modo y limites (partida 0x99B4
;   parte_prepara); 15 bytes = 3 x 5
;   0xae1d..0xae2c  (15 bytes)
DATA_partes:
	defb 000h,0ffh,036h,0ffh,01eh,000h,0ffh,012h,01dh,03ch,000h,0ffh,012h,03ch,05bh	; ae1d  ..6......<...<[

; ----------------------------------------------------------------------
; DATOS paletas: las paletas de las partes: 8 bytes por parte (partida 0x9A59
;   parte_paleta); 8 bytes = 1 x 8
;   0xae2c..0xae34  (8 bytes)
DATA_paletas:
	defb 022h,002h,007h,000h,044h,004h,006h,002h	; ae2c  "...D...

; ----------------------------------------------------------------------
; DATOS clases: las clases de actor: 6 bytes (partida 0x8FB7 clase); 24 bytes
;   = 4 x 6
;   0xae34..0xae4c  (24 bytes)
DATA_clases:
	defb 022h,000h,002h,002h,000h,000h,022h,0e0h,001h,002h,000h,000h,033h,005h,002h,002h	; ae34  ".....".....3...
	defb 000h,000h,033h,020h,002h,002h,000h,000h	; ae44  ..3 ....

; ----------------------------------------------------------------------
; DATOS salidas: las salidas: 10 bytes cada una hasta 0xFF (partida 0x8B00
;   salidas_mira); 51 bytes = 5 x 10 + 0xFF (el final)
;   0xae4c..0xae7f  (51 bytes)
DATA_salidas:
	defb 002h,00fh,035h,00bh,001h,008h,000h,004h,024h,000h,002h,0ffh,008h,00dh,001h,004h	; ae4c  ..5.....$.......
	defb 000h,002h,001h,000h,001h,0ffh,011h,02ah,001h,004h,001h,000h,000h,01eh,004h,0ffh	; ae5c  .......*........
	defb 002h,02bh,001h,002h,001h,002h,000h,01eh,003h,0ffh,010h,04bh,001h,002h,002h,000h	; ae6c  .+.........K....
	defb 000h,03dh,0ffh	; ae7c

; ----------------------------------------------------------------------
; DATOS cambios: los cambios del mapa por numero: 6 bytes (partida 0x96F1
;   cambio_entrada); 24 bytes = 4 x 6
;   0xae7f..0xae97  (24 bytes)
DATA_cambios:
	defb 00dh,007h,092h,0b1h,097h,0aeh,00dh,007h,095h,0b1h,097h,0aeh,02bh,000h,0a0h,0b1h	; ae7f  ............+...
	defb 0a9h,0aeh,02bh,000h,0a5h,0b1h,0a9h,0aeh	; ae8f  ..+.....

; ----------------------------------------------------------------------
; DATOS cambio_1_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 1 (partida 0x9733, 0x9746); tambien cambio_2_datos
;   0xae97..0xaea9  (18 bytes)
DATA_cambio_1_datos:
	defb 002h,004h,0eeh,0b6h,0b7h,0efh,0f0h,0fdh,0feh,0f1h,0b5h,001h,002h,0b0h,0b4h,01fh	; ae97  ................
	defb 020h,0b1h	; aea7

; ----------------------------------------------------------------------
; DATOS cambio_3_datos: alto, ancho y los cuadros (alto x ancho bloques cada
;   uno) del cambio 3 (partida 0x9733, 0x9746); tambien cambio_4_datos
;   0xaea9..0xaec3  (26 bytes)
DATA_cambio_3_datos:
	defb 003h,002h,0bah,0bbh,0bch,0bdh,0beh,0bfh,0bch,0bdh,0b8h,0b9h,01bh,01ch,0b8h,072h	; aea9  ...............r
	defb 01dh,01eh,01bh,01ch,01dh,01dh,01dh,01eh,01bh,01ch	; aeb9  ..........

; ----------------------------------------------------------------------
; DATOS cambios_fijos: los cambios del mapa que siempre corren: cuantos y 6
;   bytes cada uno (partida 0xA473); 1 bytes = 0 x 6 + 1 (00)
;   0xaec3..0xaec4  (1 bytes)
DATA_cambios_fijos:
	defb 000h	; aec3

; ----------------------------------------------------------------------
; DATOS zonas: las zonas: 6 bytes (sonido, ?, fila, columna, alto, ancho;
;   partida 0x8A6B zonas_mira); 19 bytes = 3 x 6 + 0xFF (el final)
;   0xaec4..0xaed7  (19 bytes)
DATA_zonas:
	defb 064h,000h,00ch,00eh,001h,002h,064h,001h,00fh,04bh,001h,002h,064h,003h,009h,049h	; aec4  d.....d..K..d..I
	defb 001h,002h,0ffh	; aed4

; ----------------------------------------------------------------------
; DATOS guiones: la lista de guiones: la palabra 0 es la tabla de rutinas, las
;   demas los guiones de actor (partida 0x9AC6 guion_llama, 0x9ADA
;   guion_actor)
;   0xaed7..0xaef1  (26 bytes)
DATA_guiones:
	defb 0f1h,0aeh,020h,0afh,0c8h,0afh,0abh,0afh,0ech,0afh,018h,0b0h,02bh,0b0h,04ch,0b0h	; aed7  .. .........+.L.
	defb 074h,0b0h,093h,0b0h,097h,0b0h,046h,0afh,070h,0afh	; aee7  t.....F.p.

; ----------------------------------------------------------------------
; DATOS rutinas: la tabla de rutinas de la sala (primera palabra de la lista
;   de guiones)
;   0xaef1..0xaf02  (17 bytes)
DATA_rutinas:
	defb 002h,0afh,09eh,0afh,0dfh,0afh,0f9h,0afh,03fh,0b0h,062h,0b0h,079h,0b0h,096h,0afh	; aef1  ........?.b.y...
	defb 0c9h	; af01

; ======================================================================
; CODIGO 0xaf02..0xaf18  (22 bytes)
; ======================================================================


sala_orden_0:		; La rutina 0 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 0; la tabla 0xAEF1)
	ld hl,0c51dh		;af02   ; el jugador...
	set 6,(hl)		;af05   ; ...no se ve (bit 6 de +1D)
	ld a,001h		;af07   ; con el guion 1 desde el principio
	call jugador_guion		;af09
	ld hl,0af18h		;af0c   ; la salida de 0xAF18...
	call 00218h		;af0f   ; -> motor L_0218 | ...pedida (motor 0x0218 -> partida 0x98B6 salida_guion)
	ld hl,0afc1h		;af12   ; y el actor suelto de 0xAFC1...
	jp 0022ah		;af15   ; -> motor L_022A | ...sale (motor 0x022A -> partida 0x9016 actor_suelto)

; ----------------------------------------------------------------------
; DATOS dato_AF18: lo nombra el codigo de la sala: ld hl,0af18h; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xAF0C
;   0xaf18..0xaf20  (8 bytes)
DATA_dato_AF18:
	defb 0ffh,0ffh,036h,00fh,000h,002h,0ffh,0ffh	; af18  ..6.....

; ----------------------------------------------------------------------
; DATOS guion_1: el guion de actor 1 (partida 0x9ADA guion_actor)
;   0xaf20..0xaf46  (38 bytes)
DATA_guion_1:
	defb 000h,084h,004h,029h,000h,002h,000h,001h,081h,085h,000h,001h,00bh,001h,080h,080h	; af20  ...)............
	defb 000h,002h,082h,082h,084h,084h,000h,00fh,004h,002h,080h,00bh,002h,084h,080h,004h	; af30  ................
	defb 00ch,080h,00bh,003h,080h,0ffh	; af40

; ----------------------------------------------------------------------
; DATOS guion_11: el guion de actor 11 (partida 0x9ADA guion_actor)
;   0xaf46..0xaf70  (42 bytes)
DATA_guion_11:
	defb 002h,084h,084h,080h,004h,002h,080h,000h,002h,000h,00fh,000h,003h,084h,082h,002h	; af46  ................
	defb 001h,084h,004h,001h,000h,003h,00bh,004h,080h,000h,00dh,081h,000h,004h,001h,003h	; af56  ................
	defb 083h,003h,001h,081h,001h,001h,00bh,005h,080h,0ffh	; af66  ..........

; ----------------------------------------------------------------------
; DATOS guion_12: el guion de actor 12 (partida 0x9ADA guion_actor)
;   0xaf70..0xaf96  (38 bytes)
DATA_guion_12:
	defb 000h,080h,081h,080h,00ch,074h,00ah,004h,001h,00ch,00bh,006h,081h,00ch,074h,00ah	; af70  .....t........t.
	defb 002h,080h,001h,003h,080h,083h,083h,081h,081h,086h,000h,002h,000h,002h,001h,00fh	; af80  ................
	defb 000h,013h,00bh,007h,080h,0ffh	; af90

; ======================================================================
; CODIGO 0xaf96..0xaf9c  (6 bytes)
; ======================================================================


sala_orden_7:		; La rutina 7 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 7; la tabla 0xAEF1)
	ld hl,0af9ch		;af96   ; la salida de 0xAF9C...
	jp 00218h		;af99   ; -> motor L_0218 | ...pedida

; ----------------------------------------------------------------------
; DATOS dato_AF9C: lo nombra el codigo de la sala: ld hl,0af9ch; se lo pasa a
;   0x0218 (motor -> partida 0x98B6 salida_guion): una salida pedida por la
;   sala, a 0xC208 en 0xAF96
;   0xaf9c..0xaf9e  (2 bytes)
DATA_dato_AF9C:
	defb 002h,00fh	; af9c

; ======================================================================
; CODIGO 0xaf9e..0xafa4  (6 bytes)
; ======================================================================


sala_orden_1:		; La rutina 1 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 1; la tabla 0xAEF1)
	ld hl,0afa4h		;af9e   ; el actor suelto de 0xAFA4...
	jp 0022ah		;afa1   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_AFA4: lo nombra el codigo de la sala: ld hl,0afa4h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAF9E
;   0xafa4..0xafab  (7 bytes)
DATA_dato_AFA4:
	defb 00ch,00eh,000h,003h,002h,0ffh,0ffh	; afa4

; ----------------------------------------------------------------------
; DATOS guion_3: el guion de actor 3 (partida 0x9ADA guion_actor)
;   0xafab..0xafc1  (22 bytes)
DATA_guion_3:
	defb 000h,084h,084h,084h,081h,080h,080h,080h,000h,004h,084h,004h,001h,080h,00ch,074h	; afab  ...............t
	defb 00ah,001h,080h,084h,080h,0ffh	; afbb

; ----------------------------------------------------------------------
; DATOS dato_AFC1: lo nombra el codigo de la sala: ld hl,0afc1h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAF12
;   0xafc1..0xafc8  (7 bytes)
DATA_dato_AFC1:
	defb 036h,00eh,002h,002h,002h,0ffh,0ffh	; afc1

; ----------------------------------------------------------------------
; DATOS guion_2: el guion de actor 2 (partida 0x9ADA guion_actor)
;   0xafc8..0xafdf  (23 bytes)
DATA_guion_2:
	defb 000h,084h,00ch,0aah,004h,019h,00ch,085h,004h,00fh,000h,002h,00fh,0f7h,000h,002h	; afc8  ................
	defb 00fh,0f7h,000h,002h,00fh,0f7h,0feh	; afd8

; ======================================================================
; CODIGO 0xafdf..0xafe5  (6 bytes)
; ======================================================================


sala_orden_2:		; La rutina 2 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 2; la tabla 0xAEF1)
	ld hl,0afe5h		;afdf   ; el actor suelto de 0xAFE5...
	jp 0022ah		;afe2   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_AFE5: lo nombra el codigo de la sala: ld hl,0afe5h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAFDF
;   0xafe5..0xafec  (7 bytes)
DATA_dato_AFE5:
	defb 00ah,02bh,000h,004h,002h,0ffh,0ffh	; afe5

; ----------------------------------------------------------------------
; DATOS guion_4: el guion de actor 4 (partida 0x9ADA guion_actor)
;   0xafec..0xaff9  (13 bytes)
DATA_guion_4:
	defb 000h,084h,004h,007h,080h,00ch,074h,00ah,003h,080h,004h,002h,0ffh	; afec  ......t......

; ======================================================================
; CODIGO 0xaff9..0xb00a  (17 bytes)
; ======================================================================


sala_orden_3:		; La rutina 3 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 3; la tabla 0xAEF1)
	ld a,00bh		;aff9   ; el jugador con el guion 0x0B
	call jugador_guion		;affb
	ld hl,0b00ah		;affe   ; el actor suelto de 0xB00A...
	call 0022ah		;b001   ; -> motor L_022A | ...sale
	ld hl,0b011h		;b004   ; y el de 0xB011
	jp 0022ah		;b007   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS dato_B00A: lo nombra el codigo de la sala: ld hl,0b00ah; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xAFFE
;   0xb00a..0xb011  (7 bytes)
DATA_dato_B00A:
	defb 00bh,049h,000h,005h,002h,0ffh,0ffh	; b00a

; ----------------------------------------------------------------------
; DATOS dato_B011: lo nombra el codigo de la sala: ld hl,0b011h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB004
;   0xb011..0xb018  (7 bytes)
DATA_dato_B011:
	defb 008h,049h,001h,006h,002h,0ffh,0ffh	; b011

; ----------------------------------------------------------------------
; DATOS guion_5: el guion de actor 5 (partida 0x9ADA guion_actor)
;   0xb018..0xb02b  (19 bytes)
DATA_guion_5:
	defb 002h,080h,080h,084h,080h,004h,001h,000h,002h,081h,001h,003h,083h,003h,001h,081h	; b018  ................
	defb 001h,003h,0ffh	; b028

; ----------------------------------------------------------------------
; DATOS guion_6: el guion de actor 6 (partida 0x9ADA guion_actor)
;   0xb02b..0xb03f  (20 bytes)
DATA_guion_6:
	defb 002h,084h,000h,001h,081h,000h,001h,000h,002h,000h,001h,001h,004h,083h,003h,001h	; b02b  ................
	defb 081h,001h,003h,0ffh	; b03b

; ======================================================================
; CODIGO 0xb03f..0xb045  (6 bytes)
; ======================================================================


sala_orden_4:		; La rutina 4 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 4; la tabla 0xAEF1)
	ld hl,0b045h		;b03f   ; el actor suelto de 0xB045...
	jp 0022ah		;b042   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B045: lo nombra el codigo de la sala: ld hl,0b045h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB03F
;   0xb045..0xb04c  (7 bytes)
DATA_dato_B045:
	defb 011h,04bh,000h,007h,002h,0ffh,0ffh	; b045

; ----------------------------------------------------------------------
; DATOS guion_7: el guion de actor 7 (partida 0x9ADA guion_actor)
;   0xb04c..0xb062  (22 bytes)
DATA_guion_7:
	defb 002h,084h,004h,004h,082h,002h,001h,084h,004h,002h,000h,003h,081h,001h,002h,083h	; b04c  ................
	defb 003h,001h,081h,001h,004h,0ffh	; b05c

; ======================================================================
; CODIGO 0xb062..0xb06d  (11 bytes)
; ======================================================================


sala_orden_5:		; La rutina 5 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 5; la tabla 0xAEF1)
	ld a,00ch		;b062   ; el jugador con el guion 0x0C
	call jugador_guion		;b064
	ld hl,0b06dh		;b067   ; el actor suelto de 0xB06D...
	jp 0022ah		;b06a   ; -> motor L_022A | ...sale

; ----------------------------------------------------------------------
; DATOS dato_B06D: lo nombra el codigo de la sala: ld hl,0b06dh; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB067
;   0xb06d..0xb074  (7 bytes)
DATA_dato_B06D:
	defb 009h,02bh,000h,008h,002h,0ffh,0ffh	; b06d

; ----------------------------------------------------------------------
; DATOS guion_8: el guion de actor 8 (partida 0x9ADA guion_actor)
;   0xb074..0xb079  (5 bytes)
DATA_guion_8:
	defb 000h,080h,001h,008h,0ffh	; b074

; ======================================================================
; CODIGO 0xb079..0xb085  (12 bytes)
; ======================================================================


sala_orden_6:		; La rutina 6 de la sala: la pide el guion (motor 0x31E3 -> partida 0x801E guion_llama con A = 6; la tabla 0xAEF1)
	ld hl,0b085h		;b079   ; el actor suelto de 0xB085...
	call 0022ah		;b07c   ; -> motor L_022A | ...sale
	ld hl,0b08ch		;b07f   ; y el de 0xB08C
	jp 0022ah		;b082   ; -> motor L_022A

; ----------------------------------------------------------------------
; DATOS dato_B085: lo nombra el codigo de la sala: ld hl,0b085h; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB079
;   0xb085..0xb08c  (7 bytes)
DATA_dato_B085:
	defb 00ch,00eh,000h,009h,002h,0ffh,0ffh	; b085

; ----------------------------------------------------------------------
; DATOS dato_B08C: lo nombra el codigo de la sala: ld hl,0b08ch; se lo pasa a
;   0x022A (motor -> partida 0x9016 actor_suelto): un actor suelto, 7 bytes en
;   0xB07F
;   0xb08c..0xb093  (7 bytes)
DATA_dato_B08C:
	defb 00dh,00eh,003h,00ah,002h,0ffh,0ffh	; b08c

; ----------------------------------------------------------------------
; DATOS guion_9: el guion de actor 9 (partida 0x9ADA guion_actor)
;   0xb093..0xb097  (4 bytes)
DATA_guion_9:
	defb 000h,080h,081h,0ffh	; b093

; ----------------------------------------------------------------------
; DATOS guion_10: el guion de actor 10 (partida 0x9ADA guion_actor)
;   0xb097..0xb0ad  (22 bytes)
DATA_guion_10:
	defb 000h,080h,080h,00fh,009h,000h,007h,00fh,009h,000h,002h,00ch,08bh,00fh,01bh,000h	; b097  ................
	defb 002h,000h,003h,001h,01fh,0ffh	; b0a7

; ----------------------------------------------------------------------
; DATOS cuadros: los cuadros: palabras a sus piezas (partida 0x9CE8 cuadro_de)
;   0xb0ad..0xb0b5  (8 bytes)
DATA_cuadros:
	defb 0b5h,0b0h,0ebh,0b0h,02fh,0b1h,056h,0b1h	; b0ad  ..../.V.

; ----------------------------------------------------------------------
; DATOS cuadro_1: las piezas del cuadro 1 (partida 0x9CE8 cuadro_de)
;   0xb0b5..0xb0eb  (54 bytes)
DATA_cuadro_1:
	defb 0c3h,0b0h,0cbh,0b0h,0cbh,0b0h,0d3h,0b0h,0e3h,0b0h,0e3h,0b0h,0dbh,0b0h,0c1h,028h	; b0b5  ...............(
	defb 018h,040h,040h,058h,000h,002h,001h,020h,018h,008h,018h,078h,018h,002h,001h,020h	; b0c5  .@@X... ...x...
	defb 018h,008h,018h,060h,098h,002h,001h,028h,020h,010h,010h,080h,020h,002h,001h,028h	; b0d5  ...`...( ... ..(
	defb 020h,010h,010h,068h,0a8h,002h	; b0e5

; ----------------------------------------------------------------------
; DATOS cuadro_2: las piezas del cuadro 2 (partida 0x9CE8 cuadro_de)
;   0xb0eb..0xb12f  (68 bytes)
DATA_cuadro_2:
	defb 0f9h,0b0h,001h,0b1h,001h,0b1h,010h,0b1h,027h,0b1h,027h,0b1h,01fh,0b1h,0c1h,020h	; b0eb  ........'.'....
	defb 090h,048h,058h,058h,040h,002h,002h,018h,018h,008h,010h,070h,058h,002h,020h,028h	; b0fb  .HXX@......pX. (
	defb 008h,010h,078h,068h,002h,002h,018h,018h,008h,010h,058h,098h,002h,020h,028h,008h	; b10b  ..xh......X.. (.
	defb 010h,058h,0a8h,002h,001h,020h,018h,010h,010h,078h,058h,002h,001h,020h,018h,010h	; b11b  .X... ...xX.. ..
	defb 010h,068h,098h,002h	; b12b

; ----------------------------------------------------------------------
; DATOS cuadro_3: las piezas del cuadro 3 (partida 0x9CE8 cuadro_de)
;   0xb12f..0xb156  (39 bytes)
DATA_cuadro_3:
	defb 03dh,0b1h,045h,0b1h,045h,0b1h,045h,0b1h,046h,0b1h,04eh,0b1h,04eh,0b1h,081h,048h	; b12f  =.E.E.E.F.N.N..H
	defb 080h,030h,040h,058h,0b8h,002h,000h,001h,008h,020h,010h,020h,060h,0d8h,002h,001h	; b13f  .0@X..... . `...
	defb 008h,020h,010h,020h,078h,098h,002h	; b14f

; ----------------------------------------------------------------------
; DATOS cuadro_4: las piezas del cuadro 4 (partida 0x9CE8 cuadro_de)
;   0xb156..0xb17f  (41 bytes)
DATA_cuadro_4:
	defb 064h,0b1h,06ch,0b1h,06ch,0b1h,06ch,0b1h,06dh,0b1h,075h,0b1h,075h,0b1h,041h,048h	; b156  d.l.l.l.m.u.u.AH
	defb 080h,030h,040h,098h,000h,002h,000h,001h,008h,020h,010h,020h,0a0h,020h,002h,001h	; b166  .0@...... . . ..
	defb 008h,020h,010h,020h,088h,098h,002h,03eh,0ffh	; b176  . . ...>.

; ======================================================================
; CODIGO 0xb17f..0xb192  (19 bytes)
; ======================================================================


jugador_guion:		; El jugador (0xC500) con el guion A desde el principio: +3, +0E y +5 a 0
	ld ix,0c500h		;b17f   ; el jugador
	ld (ix+002h),a		;b183   ; el guion
	xor a			;b186   ; 0:
	ld (ix+003h),a		;b187   ; la orden,
	ld (ix+00eh),a		;b18a   ; la espera
	ld (ix+005h),a		;b18d   ; y las repeticiones
	ret			;b190   ; vuelve
sala_gancho:		; La rutina de la sala (0xAE14): con A = 0 e IX = un actor, acarreo si se pinta en la tabla de bloques (partida 0x84AB); con A = 1, por cada bloque del actor (HL = fila y columna dentro, 0x84EB/0x84F4); y en el area 15 (0x8B9D)
	ret			;b191   ; nada: la rutina esta vacia

; ----------------------------------------------------------------------
; DATOS cambio_1_lista: la lista de cuadros del cambio 1 (partida 0x975A)
;   0xb192..0xb195  (3 bytes)
DATA_cambio_1_lista:
	defb 001h,001h,001h	; b192

; ----------------------------------------------------------------------
; DATOS cambio_2_lista: la lista de cuadros del cambio 2 (partida 0x975A); 2
;   cuadros y el 0 final
;   0xb195..0xb198  (3 bytes)
DATA_cambio_2_lista:
	defb 001h,001h,000h	; b195

; ----------------------------------------------------------------------
; DATOS listas_B198: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb198..0xb1a0  (8 bytes)
DATA_listas_B198:
	defb 002h,005h,001h,002h,002h,005h,001h,000h	; b198  ........

; ----------------------------------------------------------------------
; DATOS cambio_3_lista: la lista de cuadros del cambio 3 (partida 0x975A)
;   0xb1a0..0xb1a5  (5 bytes)
DATA_cambio_3_lista:
	defb 003h,005h,001h,002h,003h	; b1a0

; ----------------------------------------------------------------------
; DATOS cambio_4_lista: la lista de cuadros del cambio 4 (partida 0x975A); 4
;   cuadros y el 0 final
;   0xb1a5..0xb1aa  (5 bytes)
DATA_cambio_4_lista:
	defb 003h,005h,002h,001h,000h	; b1a5

; ----------------------------------------------------------------------
; DATOS listas_B1AA: 1 listas de cuadros mas (cada una hasta su 0) que ningun
;   cambio de esta sala apunta: la biblioteca de listas va copiada en casi
;   todas las salas
;   0xb1aa..0xb1b6  (12 bytes)
DATA_listas_B1AA:
	defb 004h,005h,001h,002h,003h,004h,004h,005h,003h,002h,001h,000h	; b1aa  ............

; ----------------------------------------------------------------------
; DATOS relleno_B1B6: ceros hasta 0xB400
;   0xb1b6..0xb400  (586 bytes)
DATA_relleno_B1B6:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b206  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b216  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b226  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b236  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b246  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b256  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b266  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b276  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b286  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b296  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b306  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b316  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b326  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b336  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b346  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b356  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b366  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b376  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b386  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b396  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f6  ..........

; ----------------------------------------------------------------------
; DATOS actores: la lista de actores (partida 0x9460 entrada_n): 12 bytes,
;   0xFF separa las partes; 0xB400-0xB7FF va en la partida guardada (partidas
;   0xD12B); 512 bytes = 42 x 12 + 8 (00 00 00 00 00 00 00 00)
;   0xb400..0xb600  (512 bytes)
DATA_actores:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b400  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b410  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b420  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b450  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b460  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b470  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b480  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b490  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b550  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b570  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b590  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f0  ................
