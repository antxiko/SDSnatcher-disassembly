; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - arranque (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS sin identificar  0xc000..0xc01e  (30 bytes)
DATA_C000:
	defb 0e9h,011h,000h,000h,001h,000h,001h,000h,000h,00bh,000h,002h,00eh,000h,00fh,000h	; c000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,04eh,04fh,02eh,031h	; c010  ..........NO.1

; ======================================================================
; CODIGO 0xc01e..0xc0a2  (132 bytes)
; ======================================================================


L_C01E:
	ret nc			;c01e
	di			;c01f
	ld sp,0dd00h		;c020
	ld de,0c200h		;c023
	ld c,01ah		;c026
	call 0f37dh		;c028   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00200h		;c02b
	ld de,0059ah		;c02e
	ld c,02fh		;c031
	call 0f37dh		;c033   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call 0c200h		;c036   ; -> proteccion L_C200
	ld a,0c9h		;c039
	ld (00038h),a		;c03b
	call L_C06A		;c03e
	ld hl,(00039h)		;c041
	ld (0dd1fh),hl		;c044
	call L_C078		;c047
	call L_C089		;c04a
	call L_C0AD		;c04d
	call L_C056		;c050
	jp 02000h		;c053   ; -> titulo L_2000
L_C056:
	ld de,02000h		;c056
	ld c,01ah		;c059
	call 0f37dh		;c05b   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,02400h		;c05e
	ld de,00490h		;c061
	ld c,02fh		;c064
	call 0f37dh		;c066   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;c069
L_C06A:
	ld hl,0dd00h		;c06a
	ld de,0dd01h		;c06d
	ld bc,00027h		;c070
	ld (hl),000h		;c073
	ldir		;c075
	ret			;c077
L_C078:
	ld a,(0f342h)		;c078
	ld h,040h		;c07b
	call 00024h		;c07d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0f343h)		;c080
	ld h,080h		;c083
	call 00024h		;c085   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;c088
L_C089:
	ld a,(0fcc1h)		;c089
	ld hl,00006h		;c08c
	call 0000ch		;c08f   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (00006h),a		;c092
	ld a,(0fcc1h)		;c095
	ld hl,00007h		;c098
	call 0000ch		;c09b   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (00007h),a		;c09e
	ret			;c0a1

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc0a2..0xc0ad  (11 bytes)
DATA_C0A2:
	defb 04fh,0dbh,0aah,0e6h,0f0h,081h,0d3h,0aah,0dbh,0a9h,0c9h	; c0a2  O..........

; ======================================================================
; CODIGO 0xc0ad..0xc0c1  (20 bytes)
; ======================================================================


L_C0AD:
	ld de,00200h		;c0ad
	ld c,01ah		;c0b0
	call 0f37dh		;c0b2   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00f00h		;c0b5
	ld de,00570h		;c0b8
	ld c,02fh		;c0bb
	call 0f37dh		;c0bd   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;c0c0

; ----------------------------------------------------------------------
; DATOS sin identificar  0xc0c1..0xc200  (319 bytes)
DATA_C0C1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c101  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c111  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c121  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c131  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c141  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c151  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c161  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c171  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c181  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c191  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c1f1  ...............
