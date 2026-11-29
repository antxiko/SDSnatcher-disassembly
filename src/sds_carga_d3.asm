; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - carga_d3 (se ejecuta en 0xD000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd06b  (107 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Cargador del disco 3 (sector 0x10): el motor lo lee en 0xD000 y salta a una de sus dos entradas  =====
; ----------------------------------------------------------------------
entrada_escena:		; Entrada 0xD000: el nucleo y la escena con conversacion (0x530 x40) en 0x2000
	jp carga_escena		;d000
entrada_final:		; Entrada 0xD003: el nucleo y el final (0x558 x24) en 0x2000
	jp carga_final		;d003
carga_escena:		; RAM en las paginas 1 y 2, el nucleo y la escena; salta a 0x2000
	call ram_1_2		;d006   ; la RAM
	call lee_nucleo_d3		;d009   ; el nucleo
	call lee_escena		;d00c   ; la escena
	jp 02000h		;d00f   ; -> final_a escena_d3 | a ella
carga_final:		; RAM en las paginas 1 y 2, el nucleo y el final; salta a 0x2000
	call ram_1_2		;d012   ; la RAM
	call lee_nucleo_d3		;d015   ; el nucleo
	call lee_final		;d018   ; el final
	jp 02000h		;d01b   ; -> final_b final_b | a el
lee_escena:		; Lee 40 sectores desde 0x530 en 0x2000
	ld de,02000h		;d01e   ; DTA = 0x2000
	ld c,01ah		;d021   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;d023   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,02800h		;d026   ; H = 0x28 sectores
	ld de,00530h		;d029   ; desde 0x530
	ld c,02fh		;d02c   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;d02e   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;d031
lee_final:		; Lee 24 sectores desde 0x558 en 0x2000
	ld de,02000h		;d032   ; DTA = 0x2000
	ld c,01ah		;d035   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;d037   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01800h		;d03a   ; H = 0x18 sectores
	ld de,00558h		;d03d   ; desde 0x558
	ld c,02fh		;d040   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;d042   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;d045
ram_1_2:		; RAM (RAMAD1, RAMAD2) en las paginas 1 y 2
	ld a,(0f342h)		;d046   ; RAMAD1
	ld h,040h		;d049   ; pagina 1
	call 00024h		;d04b   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0f343h)		;d04e   ; RAMAD2
	ld h,080h		;d051   ; pagina 2
	call 00024h		;d053   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;d056
lee_nucleo_d3:		; Lee 15 sectores desde 0x570 en 0x0200 (el nucleo, el mismo que el del disco 1)
	ld de,00200h		;d057   ; DTA = 0x0200
	ld c,01ah		;d05a   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;d05c   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00f00h		;d05f   ; H = 0x0F sectores
	ld de,00570h		;d062   ; desde 0x570
	ld c,02fh		;d065   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;d067   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;d06a

; ----------------------------------------------------------------------
; DATOS relleno_d3: Ceros hasta el final del sector
;   0xd06b..0xd200  (405 bytes)
DATA_relleno_d3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d06b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d07b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d08b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d09b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d0fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d10b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d11b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d12b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d13b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d14b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d15b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d16b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d17b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d18b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d19b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1eb  ................
	defb 000h,000h,000h,000h,000h	; d1fb
