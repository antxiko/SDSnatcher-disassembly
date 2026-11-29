; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - carga_motor (se ejecuta en 0xDB00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0db00


; ======================================================================
; CODIGO 0xdb00..0xdb1f  (31 bytes)
; ======================================================================


L_DB00:
	ld de,00200h		;db00
	ld c,01ah		;db03
	call 0f37dh		;db05   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01f00h		;db08
	ld de,001e1h		;db0b
	ld c,02fh		;db0e
	call 0f37dh		;db10   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld b,000h		;db13
L_DB15:
	push bc			;db15
	call 0fd9fh		;db16
	pop bc			;db19
	djnz L_DB15		;db1a
	jp 00200h		;db1c   ; -> nucleo cuenta_cuadro
