; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - arranque (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS cabecera: Cabecera del sector 0: 0xE9 (jp (hl)) y luego campos con
;   forma de BPB que el juego no usa (el disco no tiene FAT); en 0xC01A,
;   "NO.1": el numero de disco que el nucleo comprueba (byte 0x1D - 0x30,
;   nucleo 0x0976)
;   0xc000..0xc01e  (30 bytes)
DATA_cabecera:
	defb 0e9h,011h,000h,000h,001h,000h,001h,000h,000h,00bh,000h,002h,00eh,000h,00fh,000h	; c000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,04eh,04fh,02eh,031h	; c010  ..........NO.1

; ======================================================================
; CODIGO 0xc01e..0xc0a2  (132 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Arranque: carga la proteccion, el nucleo y el titulo, y salta al titulo  =====
; ----------------------------------------------------------------------
arranque:		; El MSX-DOS llama aqui dos veces: sin acarreo (vuelve) y con el (arranca)
	ret nc			;c01e   ; primera llamada (sin acarreo): no hace nada
	di			;c01f   ; sin interrupciones: la pagina 0 va a cambiar
	ld sp,0dd00h		;c020   ; pila bajo las variables del juego (0xDD00)
	ld de,0c200h		;c023   ; DTA = 0xC200
	ld c,01ah		;c026   ; BDOS 1Ah: poner el DTA
	call 0f37dh		;c028   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00200h		;c02b   ; H = 2 sectores, L = 0 (la unidad por defecto)
	ld de,0059ah		;c02e   ; desde el sector logico 0x59A
	ld c,02fh		;c031   ; BDOS 2Fh: leer sectores absolutos (0x59A-0x59B -> 0xC200)
	call 0f37dh		;c033   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call 0c200h		;c036   ; -> proteccion proteccion | la proteccion: si el disco es una copia no vuelve ("THIS DISK IS NOT ORIGINAL.")
	ld a,0c9h		;c039   ; 0xC9 = ret: la interrupcion (0x38) no hace nada mientras se carga
	ld (00038h),a		;c03b   ; en la RAM de la pagina 0 (el MSX-DOS la deja puesta)
	call borra_dd00		;c03e   ; borra las variables 0xDD00-0xDD27
	ld hl,(00039h)		;c041   ; lo que habia detras del 0x38 (el salto del MSX-DOS)...
	ld (0dd1fh),hl		;c044   ; ...se guarda en 0xDD1F
	call ram_en_1_y_2		;c047   ; RAM en las paginas 1 y 2
	call puertos_vdp		;c04a   ; los puertos del VDP de la BIOS, copiados a la RAM de la pagina 0
	call lee_nucleo		;c04d   ; el nucleo (0x0200-0x1FFF)
	call lee_titulo		;c050   ; el titulo (0x2000-0x67FF)
	jp 02000h		;c053   ; -> titulo titulo | al titulo
lee_titulo:		; Lee 36 sectores desde 0x490 en 0x2000 (el programa del titulo)
	ld de,02000h		;c056   ; DTA = 0x2000
	ld c,01ah		;c059   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;c05b   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,02400h		;c05e   ; H = 0x24 sectores, L = 0 (unidad por defecto)
	ld de,00490h		;c061   ; desde el sector 0x490
	ld c,02fh		;c064   ; 0x490-0x4B3 -> 0x2000-0x67FF
	call 0f37dh		;c066   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;c069
borra_dd00:		; Pone a cero las 40 variables 0xDD00-0xDD27
	ld hl,0dd00h		;c06a   ; HL = el primer byte
	ld de,0dd01h		;c06d   ; DE = el siguiente: el ldir arrastra el cero
	ld bc,00027h		;c070   ; 39 bytes mas
	ld (hl),000h		;c073   ; el primero a cero
	ldir		;c075
	ret			;c077
ram_en_1_y_2:		; Pone la RAM (RAMAD1 y RAMAD2 del MSX-DOS) en las paginas 1 y 2
	ld a,(0f342h)		;c078   ; RAMAD1: el slot de la RAM de la pagina 1
	ld h,040h		;c07b   ; H = 0x40: pagina 1
	call 00024h		;c07d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0f343h)		;c080   ; RAMAD2: el de la pagina 2
	ld h,080h		;c083   ; H = 0x80: pagina 2
	call 00024h		;c085   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;c088
puertos_vdp:		; Copia 0x0006 y 0x0007 de la BIOS (puertos de lectura y escritura del VDP) a la RAM de la pagina 0
	ld a,(0fcc1h)		;c089   ; EXPTBL: el slot de la BIOS
	ld hl,00006h		;c08c   ; 0x0006: el puerto de lectura del VDP
	call 0000ch		;c08f   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (00006h),a		;c092   ; a la misma direccion de la RAM
	ld a,(0fcc1h)		;c095   ; otra vez el slot de la BIOS
	ld hl,00007h		;c098   ; 0x0007: el puerto de escritura del VDP
	call 0000ch		;c09b   ; BIOS RDSLT - Reads the value of an address in another slot
	ld (00007h),a		;c09e   ; a la RAM
	ret			;c0a1

; ----------------------------------------------------------------------
; DATOS fila_teclado: Codigo que nadie llama (ni el sector 0 ni la proteccion
;   lo nombran: buscado "a2 c0" en los dos): ld c,a / in a,(0xAA) / and 0xF0 /
;   add a,c / out (0xAA),a / in a,(0xA9) / ret = lee la fila C del teclado.
;   Resto de otro programa
;   0xc0a2..0xc0ad  (11 bytes)
DATA_fila_teclado:
	defb 04fh,0dbh,0aah,0e6h,0f0h,081h,0d3h,0aah,0dbh,0a9h,0c9h	; c0a2  O..........

; ======================================================================
; CODIGO 0xc0ad..0xc0c1  (20 bytes)
; ======================================================================


lee_nucleo:		; Lee 15 sectores desde 0x570 en 0x0200 (el nucleo)
	ld de,00200h		;c0ad   ; DTA = 0x0200: la RAM de la pagina 0
	ld c,01ah		;c0b0   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;c0b2   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00f00h		;c0b5   ; H = 0x0F sectores, L = 0
	ld de,00570h		;c0b8   ; desde el sector 0x570
	ld c,02fh		;c0bb   ; 0x570-0x57E -> 0x0200-0x1FFF
	call 0f37dh		;c0bd   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;c0c0

; ----------------------------------------------------------------------
; DATOS relleno: Ceros hasta el final del sector
;   0xc0c1..0xc200  (319 bytes)
DATA_relleno:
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
