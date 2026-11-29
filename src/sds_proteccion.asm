; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - proteccion (se ejecuta en 0xC200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c200


; ======================================================================
; CODIGO 0xc200..0xc212  (18 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Proteccion: el sector 0x0E tiene que dar error de CRC y llevar la firma  =====
; ----------------------------------------------------------------------
proteccion:		; Mira el sector protegido; si no es el original escribe el aviso y se cuelga
	call lee_protegido		;c200   ; lee el sector 0x0E con el gestor de errores propio
	ld a,(0c4cah)		;c203   ; 0xFF = disco original (lo pone el gestor)
	or a			;c206
	ret nz			;c207   ; original: vuelve al arranque
	ld de,0c212h		;c208   ; "THIS DISK IS NOT ORIGINAL.$"
	ld c,009h		;c20b   ; BDOS 09h: escribir una cadena acabada en '$'
	call 0f37dh		;c20d   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
colgado:		; Bucle sin fin: el juego no sigue con una copia
	jr colgado		;c210

; ----------------------------------------------------------------------
; DATOS aviso: "THIS DISK IS NOT ORIGINAL." acabado en '$' (BDOS 09h)
;   0xc212..0xc22d  (27 bytes)
DATA_aviso:
	defb 054h,048h,049h,053h,020h,044h,049h,053h,04bh,020h,049h,053h,020h,04eh,04fh,054h	; c212  THIS DISK IS NOT
	defb 020h,04fh,052h,049h,047h,049h,04eh,041h,04ch,02eh,024h	; c222   ORIGINAL.$

; ======================================================================
; CODIGO 0xc22d..0xc2c2  (149 bytes)
; ======================================================================


lee_protegido:		; Lee el sector 0x0E en 0xC2CA con el gestor de errores de disco cambiado por 0xC259
	ld de,0c2cah		;c22d   ; DTA = 0xC2CA
	ld c,01ah		;c230   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;c232   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,(0f323h)		;c235   ; DISKVE: el puntero al gestor de errores de disco del MSX-DOS...
	push hl			;c238   ; ...se guarda para devolverlo
	ld hl,0c4cbh		;c239   ; DISKVE apunta a 0xC4CB...
	ld (0f323h),hl		;c23c   ; ...que es la palabra donde se deja el gestor propio
	ld hl,gestor_error		;c23f   ; el gestor propio: 0xC259
	ld (0c4cbh),hl		;c242
	sub a			;c245   ; 0xC4CA = 0: aun no es original
	ld (0c4cah),a		;c246
	ld de,0000eh		;c249   ; sector logico 0x0E: pista 0, cara 1, R=6
	ld hl,00100h		;c24c   ; H = 1 sector, L = 0 (la unidad por defecto)
	ld c,02fh		;c24f   ; BDOS 2Fh: el error de CRC hace que el MSX-DOS llame al gestor
	call 0f37dh		;c251   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop hl			;c254   ; el gestor de antes, de vuelta a DISKVE
	ld (0f323h),hl		;c255
	ret			;c258
gestor_error:		; El MSX-DOS lo llama con C = codigo de error: solo cuenta 4 (datos, CRC) u 8 (sector no encontrado)
	ld a,c			;c259   ; C = el error del disco
	cp 004h		;c25a   ; 4: error de datos (CRC)
	jr z,L_C262		;c25c
	cp 008h		;c25e   ; 8: sector no encontrado
	jr nz,no_original		;c260   ; otro error (o ninguno): no es el original
L_C262:
	ld hl,0c2cah		;c262   ; primero, los 512 bytes del DTA
	push hl			;c265
	call suma_sector		;c266   ; suma de los 512 bytes
	cp 00ah		;c269   ; el sector original suma 0x0A
	pop hl			;c26b   ; HL = 0xC2CA otra vez
	jr z,mira_firma		;c26c   ; cuadra: a mirar la firma
	ld hl,0d000h		;c26e   ; si no, el sector quedo en el bufer de la ROM del disco: se busca en 0xD000-0xFFFF
	ld bc,03000h		;c271   ; 0x3000 bytes
busca_bufer:		; Cada 0xE5 de 0xD000-0xFFFF puede ser el principio del sector (empieza con 240 bytes 0xE5)
	ld a,0e5h		;c274   ; el sector protegido empieza por 0xE5 (los 240 primeros bytes)
	cp (hl)			;c276
	call z,prueba_bufer		;c277   ; en cada 0xE5, prueba si 512 bytes desde ahi suman 0x0A
	inc hl			;c27a
	dec bc			;c27b
	ld a,b			;c27c
	or c			;c27d
	jr nz,busca_bufer		;c27e
	jr no_original		;c280   ; no estaba en ningun sitio: no es el original
prueba_bufer:		; Si los 512 bytes desde HL suman 0x0A, sale del bucle (quita su vuelta de la pila) y mira la firma
	push bc			;c282
	push hl			;c283
	call suma_sector		;c284   ; suma de 512 bytes desde HL
	cp 00ah		;c287   ; 0x0A: es el sector
	jr nz,L_C291		;c289
	pop hl			;c28b   ; HL = el principio de ese bloque
	pop bc			;c28c
	inc sp			;c28d   ; descarta la vuelta a busca_bufer
	inc sp			;c28e
	jr mira_firma		;c28f   ; a mirar la firma
L_C291:
	pop hl			;c291
	pop bc			;c292
	ret			;c293
suma_sector:		; A = la suma (modulo 256) de los 512 bytes desde HL; HL acaba 512 mas alla
	ld bc,00200h		;c294   ; 512 bytes
	sub a			;c297   ; A = 0
L_C298:
	add a,(hl)			;c298   ; suma el byte
	inc hl			;c299
	dec bc			;c29a
	ld e,a			;c29b   ; guarda la suma...
	ld a,b			;c29c   ; ...para mirar si BC llego a cero
	or c			;c29d
	ld a,e			;c29e   ; la suma otra vez en A
	jr nz,L_C298		;c29f
	ret			;c2a1
mira_firma:		; La firma "HPR-0006" tiene que estar en +0xF0 del sector
	ld bc,000f0h		;c2a2   ; +0xF0: donde acaban los 0xE5
	add hl,bc			;c2a5
	ld de,0c2c2h		;c2a6   ; la firma esperada (0xC2C2)
	ld b,008h		;c2a9   ; 8 letras
L_C2AB:
	ld a,(de)			;c2ab
	cp (hl)			;c2ac
	jr nz,no_original		;c2ad   ; una distinta: no es el original
	inc hl			;c2af
	inc de			;c2b0
	djnz L_C2AB		;c2b1
	ld a,0ffh		;c2b3   ; 0xFF: disco original
	ld (0c4cah),a		;c2b5
	ld c,000h		;c2b8   ; C = 0: el MSX-DOS ignora el error y sigue
	ret			;c2ba
no_original:		; 0xC4CA = 0 (copia) y C = 0 (ignorar el error)
	sub a			;c2bb
	ld (0c4cah),a		;c2bc
	ld c,000h		;c2bf
	ret			;c2c1

; ----------------------------------------------------------------------
; DATOS firma: "HPR-0006": la firma que el sector protegido lleva en +0xF0
;   0xc2c2..0xc2ca  (8 bytes)
DATA_firma:
	defb 048h,050h,052h,02dh,030h,030h,030h,036h	; c2c2  HPR-0006

; ----------------------------------------------------------------------
; DATOS dta: Ceros: aqui (0xC2CA) se lee el sector protegido; en 0xC4CA queda
;   el resultado y en 0xC4CB el puntero al gestor
;   0xc2ca..0xc600  (822 bytes)
DATA_dta:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c2fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c30a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c31a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c32a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c33a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c34a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c35a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c36a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c37a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c38a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c39a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c40a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c41a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c42a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c43a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c44a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c45a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c46a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c47a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c48a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c49a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c50a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c51a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c52a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c53a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c54a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c55a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c56a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c57a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c58a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c59a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ea  ................
	defb 000h,000h,000h,000h,000h,000h	; c5fa
