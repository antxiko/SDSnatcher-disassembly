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



; ----------------------------------------------------------------------
; =====  Cargador del motor: el titulo lo copia aqui (0x2377) porque el motor se lee encima del nucleo  =====
; ----------------------------------------------------------------------
carga_motor:		; Lee los 31 sectores del motor (0x1E1-0x1FF) en 0x0200, espera 256 cuadros y salta a el
	ld de,00200h		;db00   ; DTA = 0x0200
	ld c,01ah		;db03   ; BDOS 1Ah
	call 0f37dh		;db05   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos) | poner el DTA
	ld hl,01f00h		;db08   ; H = 0x1F sectores, L = 0
	ld de,001e1h		;db0b   ; desde el 0x1E1
	ld c,02fh		;db0e   ; BDOS 2Fh
	call 0f37dh		;db10   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos) | leer: el motor encima del nucleo
	ld b,000h		;db13   ; 256 veces...
L_DB15:
	push bc			;db15   ; ...se guarda la cuenta
	call 0fd9fh		;db16   ; un cuadro de H.TIMI
	pop bc			;db19   ; de vuelta
	djnz L_DB15		;db1a   ; 256 veces
	jp 00200h		;db1c   ; -> nucleo cuenta_cuadro
