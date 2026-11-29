; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - partidas (se ejecuta en 0xD000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd33e  (830 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Partidas guardadas (sectores 0x0B-0x0D, en 0xD000): el disco de partidas, 10 huecos  =====
; ----------------------------------------------------------------------
cargar:		; Entrada 0xD000: cargar una partida
	jp cargar_partida		;d000
guardar:		; Entrada 0xD003: guardar la partida en uno de los 10 huecos
	call ventana_partidas		;d003   ; la ventana
	ld hl,0d4cbh		;d006   ; el aviso de meter el disco de partidas
	call cadena_pos		;d009
guardar_mira:		; Lee la cabecera del disco (0xD700) y mira si es el de partidas: 0xD701 = 0x0011 y "0" en 0xD71D
	call lee_cabecera		;d00c   ; lee el sector 0
	ld hl,(0d701h)		;d00f   ; la marca: 0x0011
	ld de,00011h		;d012
	or a			;d015
	sbc hl,de		;d016
	jr nz,no_es_partidas		;d018   ; no es: preguntar si se formatea
	ld a,(0d71dh)		;d01a   ; "0" en +0x1D...
	cp 030h		;d01d
	jr z,elige_hueco		;d01f   ; ...es el disco de partidas
	ld hl,0d5afh		;d021   ; otro disco del juego: aviso
	ld a,(hl)			;d024
	ld (hl),001h		;d025   ; ya avisado una vez?
	or a			;d027
	ld a,065h		;d028   ; el sonido 0x65...
	jr z,L_D02E		;d02a
	ld a,092h		;d02c   ; ...o el 0x92
L_D02E:
	call 00257h		;d02e   ; -> motor L_0257
	ld hl,0d4d4h		;d031   ; "no es el disco de partidas"
	call mensaje		;d034
	ld hl,0d59eh		;d037   ; "pulsa..."
	call cadena_pos		;d03a
	ld a,03ch		;d03d   ; 60 cuadros
	call 005a6h		;d03f   ; -> motor espera_n_m
espera_disparo:		; Disparo A (bit 4): otra vez; disparo B (bit 5): cancelar
	call 00b81h		;d042   ; -> motor lee_mandos_m | el mando
	bit 5,a		;d045   ; disparo B: cancela
	jr nz,sin_guardar		;d047
	bit 4,a		;d049   ; disparo A: vuelve a mirar
	jr z,espera_disparo		;d04b
	jr guardar_mira		;d04d
disco_protegido:		; Aviso de disco protegido contra escritura y espera
	ld a,092h		;d04f   ; el sonido 0x92
	call 00257h		;d051   ; -> motor L_0257
	ld hl,0d578h		;d054
	call mensaje		;d057
	ld hl,0d59eh		;d05a
	call cadena_pos		;d05d
	ld a,03ch		;d060   ; A = cuadros que se espera (espera_n)
	call 005a6h		;d062   ; -> motor espera_n_m
	jr espera_disparo		;d065
no_es_partidas:		; Un disco que no es de partidas: si el error es de proteccion, aviso; si no, se prepara (borra la cabecera y la escribe)
	ld a,(0d715h)		;d067   ; el error
	sub 0f8h		;d06a   ; 0xF8-0xFB...
	cp 004h		;d06c
	jr nc,disco_protegido		;d06e   ; ...proteccion contra escritura
	call cabecera_nueva		;d070   ; cabecera nueva
	call escribe_cabecera		;d073   ; escrita
elige_hueco:		; Pinta los huecos y deja elegir con arriba y abajo; disparo A guarda, B cancela
	call pinta_huecos		;d076   ; los 10 huecos
L_D079:
	ld hl,0d504h		;d079   ; "elige donde guardar"
	call mensaje		;d07c
L_D07F:
	call 005bdh		;d07f   ; -> motor espera_cuadro_m | un cuadro
	call 00b81h		;d082   ; -> motor lee_mandos_m | el mando
	bit 4,a		;d085   ; disparo A: guardar aqui
	jr nz,confirma_guardar		;d087
	bit 5,a		;d089   ; disparo B: cancelar
	jr nz,sin_guardar		;d08b
	and 003h		;d08d   ; arriba o abajo
	jr z,L_D07F		;d08f
	push af			;d091
	ld a,064h		;d092   ; el sonido 0x64
	call 00257h		;d094   ; -> motor L_0257
	pop af			;d097
	call cambia_hueco		;d098   ; cambia de hueco
	jr L_D07F		;d09b
confirma_guardar:		; "Seguro?" (si/no con 0x18C4); si, guarda y escribe "guardado"
	ld hl,0d532h		;d09d   ; la pregunta
	call mensaje		;d0a0
	call 0020ch		;d0a3   ; -> motor L_020C | ventana de si/no
	ld de,0177eh		;d0a6   ; las dos opciones
	call 018c4h		;d0a9   ; -> motor lee_variable
	or a			;d0ac   ; no: otra vez a elegir
	jr z,L_D079		;d0ad
	ld a,03ch		;d0af   ; 60 cuadros
	call 005a6h		;d0b1   ; -> motor espera_n_m
	ld hl,0d55ah		;d0b4   ; "guardando"
	call mensaje		;d0b7
	call guarda_hueco		;d0ba   ; guarda
	call 00679h		;d0bd   ; -> motor espera_256
	scf			;d0c0   ; acarreo: guardada
	ret			;d0c1
sin_guardar:		; Sin acarreo: cancelado
	or a			;d0c2
	ret			;d0c3
cambia_hueco:		; Arriba (bit 0) o abajo: hueco anterior o siguiente (0-9, da la vuelta); repinta los dos
	rra			;d0c4
	ld a,(0dd1ah)		;d0c5   ; el hueco de ahora...
	ld (0c04fh),a		;d0c8   ; ...se guarda en 0xC04F
	jr c,L_D0D5		;d0cb   ; arriba
	inc a			;d0cd   ; abajo: el siguiente
	cp 00ah		;d0ce   ; 10: al 0
	jr c,L_D0DB		;d0d0
	xor a			;d0d2
	jr L_D0DB		;d0d3
L_D0D5:
	sub 001h		;d0d5   ; arriba: el anterior
	jr nc,L_D0DB		;d0d7
	ld a,009h		;d0d9   ; del 0 al 9
L_D0DB:
	ld (0dd1ah),a		;d0db   ; el nuevo
	ld (0c04eh),a		;d0de
	call pinta_hueco		;d0e1   ; pintado con el cursor
	ld a,(0c04fh)		;d0e4   ; el viejo...
	ld (0c04eh),a		;d0e7
	call pinta_hueco		;d0ea   ; ...sin el
	ret			;d0ed
guarda_hueco:		; Marca el hueco usado (0xD720), copia el nombre (0xDD11, 7 letras) y el nivel (0xCE80) a su entrada (0xD730 + hueco * 16), escribe la cabecera y la partida: 8 sectores de 0xC000, 2 de 0xB400 y 32 de 0x4000
	ld a,(0dd1ah)		;d0ee   ; el hueco
	ld hl,0d720h		;d0f1   ; su marca en 0xD720
	call 009f5h		;d0f4   ; -> motor suma_a_hl_m
	ld (hl),001h		;d0f7   ; usado
	call entrada_hueco		;d0f9   ; su entrada
	ex de,hl			;d0fc
	ld hl,0dd11h		;d0fd   ; el nombre...
	ld bc,00007h		;d100   ; ...7 letras
	ldir		;d103
	ld a,(0ce80h)		;d105   ; el nivel
	inc de			;d108
	ld (de),a			;d109
	call escribe_cabecera		;d10a   ; la cabecera al disco
	call sector_hueco		;d10d   ; el sector del hueco
	di			;d110
	ld a,0c9h		;d111   ; sin interrupciones mientras se escribe
	ld (00038h),a		;d113   ; ...mientras se usa el disco
	ld de,0c000h		;d116   ; desde 0xC000...
	ld bc,(0c0d0h)		;d119   ; ...en el sector del hueco...
	ld a,008h		;d11d   ; ...8 sectores
	call escribe_sectores		;d11f
	ld hl,(0c0d0h)		;d122   ; + 8
	ld bc,00008h		;d125
	add hl,bc			;d128
	ld b,h			;d129
	ld c,l			;d12a
	ld de,0b400h		;d12b   ; 0xB400...
	ld a,002h		;d12e   ; ...2 sectores
	call escribe_sectores		;d130
	ld hl,(0c0d0h)		;d133   ; + 16
	ld bc,00010h		;d136
	add hl,bc			;d139
	ld b,h			;d13a
	ld c,l			;d13b
	ld de,04000h		;d13c   ; 0x4000...
	ld a,020h		;d13f   ; ...32 sectores
	call escribe_sectores		;d141
	ld a,0c3h		;d144   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;d146
	ei			;d149
	ret			;d14a
entrada_hueco:		; HL = 0xD730 + hueco * 16 (nombre y nivel del hueco)
	ld a,(0dd1ah)		;d14b   ; el hueco
	add a,a			;d14e   ; * 16
	add a,a			;d14f
	add a,a			;d150
	add a,a			;d151   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0d730h		;d152   ; desde 0xD730
	call 009f5h		;d155   ; -> motor suma_a_hl_m
	ret			;d158
sector_hueco:		; 0xC0D0 = hueco * 64 + 1: el primer sector de la partida en el disco
	ld a,(0dd1ah)		;d159   ; el hueco
	ld l,a			;d15c
	ld h,000h		;d15d
	add hl,hl			;d15f   ; * 64
	add hl,hl			;d160
	add hl,hl			;d161
	add hl,hl			;d162
	add hl,hl			;d163
	add hl,hl			;d164
	inc hl			;d165   ; + 1
	ld (0c0d0h),hl		;d166
	ret			;d169
ventana_partidas:		; Prepara la ventana de texto de las partidas (esquina 0x302A, 2 de separacion, colores 2) en la pagina de ahora
	xor a			;d16a
	ld (0d5afh),a		;d16b
	ld hl,0302ah		;d16e   ; la esquina
	ld (0c0a6h),hl		;d171
	ld hl,0d001h		;d174   ; lineas y alto
	ld (0c0a8h),hl		;d177
	ld hl,03000h		;d17a   ; el cursor
	ld (0c0a4h),hl		;d17d
	ld a,002h		;d180   ; separacion 2
	ld (0c0ceh),a		;d182
	ld a,002h		;d185   ; colores 2
	ld (0c0b5h),a		;d187
	ld a,(0c028h)		;d18a   ; la pagina que se ve
	ld (0c0b7h),a		;d18d
	call 01c85h		;d190   ; -> motor L_1C85
	call fondo_ventana		;d193
	call 00dc2h		;d196   ; -> motor L_0DC2
	call titulos_partidas		;d199
	ret			;d19c
cabecera_nueva:		; 0xD700-0xD7FF a cero; la marca (0x11, "0" en 0x1D) y los 10 huecos de 0xD730 vacios (0xFF)
	ld hl,0d700h		;d19d   ; 256 bytes a cero
	ld de,0d701h		;d1a0
	ld bc,000ffh		;d1a3
	ld (hl),000h		;d1a6
	ldir		;d1a8
	ld a,011h		;d1aa   ; 0x11
	ld (0d701h),a		;d1ac   ; 0xD701 dir_bufer+1 = A (una parte del directorio (o el sector 0) leida)
	ld a,030h		;d1af   ; "0"
	ld (0d71dh),a		;d1b1   ; 0xD71D dir_bufer+29 = A (una parte del directorio (o el sector 0) leida)
	ld hl,0d730h		;d1b4   ; los 10 huecos
	ld b,00ah		;d1b7
L_D1B9:
	push bc			;d1b9
	push hl			;d1ba
	ld d,h			;d1bb
	ld e,l			;d1bc
	inc de			;d1bd
	ld bc,00006h		;d1be
	ld (hl),0ffh		;d1c1   ; 7 bytes de 0xFF
	ldir		;d1c3
	pop hl			;d1c5
	ld bc,00010h		;d1c6   ; el siguiente (16 bytes)
	add hl,bc			;d1c9
	pop bc			;d1ca
	djnz L_D1B9		;d1cb
	ret			;d1cd
cargar_partida:		; Como guardar: mira el disco, deja elegir un hueco y lo carga si esta usado
	call ventana_partidas		;d1ce
	ld hl,0d4c2h		;d1d1   ; el aviso
	call cadena_pos		;d1d4
L_D1D7:
	call lee_cabecera		;d1d7   ; lee el sector 0
	ld hl,(0d701h)		;d1da   ; la marca
	ld de,00011h		;d1dd
	or a			;d1e0
	sbc hl,de		;d1e1
	jr nz,aviso_disco_c		;d1e3
	ld a,(0d71dh)		;d1e5   ; "0"
	cp 030h		;d1e8
	jr z,elige_cargar		;d1ea
aviso_disco_c:		; Aviso de que no es el disco de partidas: la primera vez el sonido 0x65, despues el 0x92
	ld hl,0d5afh		;d1ec   ; ya avisado?
	ld a,(hl)			;d1ef
	ld (hl),001h		;d1f0   ; ahora si
	or a			;d1f2
	ld a,065h		;d1f3   ; 0x65
	jr z,L_D1F9		;d1f5
	ld a,092h		;d1f7   ; 0x92
L_D1F9:
	call 00257h		;d1f9   ; -> motor L_0257 | el sonido
	ld hl,0d4d4h		;d1fc   ; el aviso
	call mensaje		;d1ff
	ld hl,0d59eh		;d202   ; "pulsa..."
	call cadena_pos		;d205
	ld a,03ch		;d208   ; 60 cuadros
	call 005a6h		;d20a   ; -> motor espera_n_m
espera_disparo_c:		; Disparo A: otra vez; B: cancelar (si se puede)
	call 00b81h		;d20d   ; -> motor lee_mandos_m | el mando
	bit 5,a		;d210   ; disparo B
	jr nz,L_D21A		;d212
	bit 4,a		;d214   ; disparo A
	jr z,espera_disparo_c		;d216
	jr L_D1D7		;d218   ; otra vez
L_D21A:
	ld a,(0dd19h)		;d21a   ; desde el menu (cargar al empezar) no se cancela
	or a			;d21d
	jr nz,L_D1D7		;d21e
	jp sin_guardar		;d220
elige_cargar:		; Los huecos y elegir con arriba y abajo
	call pinta_huecos		;d223
L_D226:
	ld hl,0d51bh		;d226   ; "elige cual cargar"
	call mensaje		;d229
L_D22C:
	call 005bdh		;d22c   ; -> motor espera_cuadro_m | un cuadro
	call 00b81h		;d22f   ; -> motor lee_mandos_m | el mando
	bit 4,a		;d232   ; disparo A
	jr nz,confirma_cargar		;d234
	bit 5,a		;d236   ; disparo B
	jp nz,L_D24B		;d238
	and 003h		;d23b
	jr z,L_D22C		;d23d
	push af			;d23f
	ld a,064h		;d240
	call 00257h		;d242   ; -> motor L_0257
	pop af			;d245
	call cambia_hueco		;d246
	jr L_D22C		;d249
L_D24B:
	ld a,(0dd19h)		;d24b   ; A = 0xDD19 viene_de_cargar (1: la partida viene de cargarse)
	or a			;d24e
	jr nz,L_D226		;d24f
	jp sin_guardar		;d251
confirma_cargar:		; "Seguro?"; si el hueco esta vacio, aviso; si no, carga
	ld hl,0d546h		;d254   ; la pregunta
	call mensaje		;d257
	call 0020ch		;d25a   ; -> motor L_020C
	ld de,0177eh		;d25d   ; si/no
	call 018c4h		;d260   ; -> motor lee_variable
	or a			;d263
	jr z,L_D226		;d264
	ld a,(0dd1ah)		;d266   ; el hueco
	ld hl,0d720h		;d269   ; usado?
	call 00a09h		;d26c   ; -> motor byte_de_tabla_m
	or a			;d26f
	jr nz,L_D284		;d270
	ld a,092h		;d272   ; vacio: aviso
	call 00257h		;d274   ; -> motor L_0257
	ld hl,0d58fh		;d277
	call mensaje		;d27a
	ld a,03ch		;d27d   ; A = cuadros que se espera (espera_n)
	call 005a6h		;d27f   ; -> motor espera_n_m
	jr L_D226		;d282
L_D284:
	ld a,03ch		;d284   ; 60 cuadros
	call 005a6h		;d286   ; -> motor espera_n_m
	ld hl,0d569h		;d289   ; "cargando"
	call mensaje		;d28c
	call borra_otra		;d28f   ; borra las dos paginas
	call lee_hueco		;d292   ; lee la partida
	call borra_paginas		;d295   ; limpia
	ei			;d298
	ld a,001h		;d299   ; 0xDD08 = 1: cargando
	ld (0dd08h),a		;d29b   ; 0xDD08 cargando_partida = A (1 mientras se carga una partida)
	call 0803fh		;d29e   ; -> partida L_803F | la partida se pone en marcha (fichero 0, 0x803F)
	xor a			;d2a1   ; 0xDD08 = 0
	ld (0dd08h),a		;d2a2   ; 0xDD08 cargando_partida = A (1 mientras se carga una partida)
	xor a			;d2a5   ; A = el valor (pon_variable)
	ld de,011c8h		;d2a6   ; un texto del motor
	call 018e1h		;d2a9   ; -> motor pon_variable
	ld de,0112eh		;d2ac   ; la pregunta de si/no
	call 018c4h		;d2af   ; -> motor lee_variable
	or a			;d2b2
	push af			;d2b3
	call nz,sonido_no		;d2b4   ; si
	pop af			;d2b7
	call z,sonido_si		;d2b8   ; no
	call 02c29h		;d2bb   ; -> motor L_2C29
	call 032d2h		;d2be   ; -> motor bloques_borra
	call 010e2h		;d2c1   ; -> motor L_10E2
	xor a			;d2c4   ; A = el valor (pon_variable)
	ld de,010a7h		;d2c5   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;d2c8   ; -> motor pon_variable
	call 00679h		;d2cb   ; -> motor espera_256
	scf			;d2ce   ; acarreo: cargada
	ret			;d2cf
lee_hueco:		; Copia el nombre del hueco a 0xDD11 y lee la partida: 8 sectores a 0xC000, 2 a 0xB400 y 32 a 0x4000
	call entrada_hueco		;d2d0   ; la entrada del hueco
	ld de,0dd11h		;d2d3   ; el nombre...
	ld bc,00007h		;d2d6   ; ...7 letras
	ldir		;d2d9
	call sector_hueco		;d2db   ; el sector del hueco
	di			;d2de
	ld a,0c9h		;d2df   ; sin interrupciones
	ld (00038h),a		;d2e1   ; ...mientras se usa el disco
	ld de,0c000h		;d2e4   ; a 0xC000...
	ld bc,(0c0d0h)		;d2e7
	ld a,008h		;d2eb   ; ...8 sectores
	call lee_sectores_p		;d2ed
	ld hl,(0c0d0h)		;d2f0   ; + 8
	ld bc,00008h		;d2f3
	add hl,bc			;d2f6
	ld b,h			;d2f7
	ld c,l			;d2f8
	ld de,0b400h		;d2f9   ; a 0xB400
	ld a,002h		;d2fc   ; 2 sectores
	call lee_sectores_p		;d2fe
	ld hl,(0c0d0h)		;d301   ; + 16
	ld bc,00010h		;d304
	add hl,bc			;d307
	ld b,h			;d308
	ld c,l			;d309
	ld de,04000h		;d30a   ; a 0x4000
	ld a,020h		;d30d   ; 32 sectores
	call lee_sectores_p		;d30f
	ld a,0c3h		;d312   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;d314
	ret			;d317
sonido_si:		; Pide el sonido de 0xD33E (sin interrupciones)
	di			;d318
	ld a,0c9h		;d319   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;d31b   ; ...mientras se usa el disco
	ld hl,0d33eh		;d31e   ; la peticion de 0xD33E
	call 0062dh		;d321   ; -> motor carga_grupo_hl | pide el sonido
	ld a,0c3h		;d324   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;d326
	ei			;d329
	ret			;d32a
sonido_no:		; Pide el sonido de 0xD342
	di			;d32b
	ld a,0c9h		;d32c   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;d32e   ; ...mientras se usa el disco
	ld hl,0d342h		;d331   ; la de 0xD342
	call 0062dh		;d334   ; -> motor carga_grupo_hl | pide el sonido
	ld a,0c3h		;d337   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;d339
	ei			;d33c
	ret			;d33d

; ----------------------------------------------------------------------
; DATOS sonidos_partida: Dos peticiones de sonido para 0x062D (4 bytes cada
;   una)
;   0xd33e..0xd346  (8 bytes)
DATA_sonidos_partida:
	defb 000h,009h,00ah,0ffh,000h,08bh,07ah,0ffh	; d33e  ......z.

; ======================================================================
; CODIGO 0xd346..0xd4a9  (355 bytes)
; ======================================================================


pinta_huecos:		; Pinta los 10 huecos (0xC04E de 0 a 9)
	xor a			;d346
	ld (0c04eh),a		;d347   ; desde el 0
	ld b,00ah		;d34a   ; 10
L_D34C:
	push bc			;d34c
	call pinta_hueco		;d34d   ; uno
	ld hl,0c04eh		;d350   ; el siguiente
	inc (hl)			;d353
	pop bc			;d354
	djnz L_D34C		;d355
	ret			;d357
pinta_hueco:		; Un hueco (0xC04E) en su fila: el numero; si esta usado, el nombre, "LV" y el nivel; con el color del cursor si es el elegido
	ld de,03c40h		;d358   ; la x de la columna del numero
	call fila_hueco		;d35b   ; su fila
	call color_hueco		;d35e   ; el color: 1 el elegido, 15 los demas
	ld c,002h		;d361
	ld (0d5abh),bc		;d363   ; colores
	ld a,(0c04eh)		;d367
	ld l,a			;d36a
	call 038cfh		;d36b   ; -> motor L_38CF | el numero
	ld a,(0c04eh)		;d36e   ; A = la entrada (byte_de_tabla)
	ld hl,0d720h		;d371   ; usado?
	call 00a09h		;d374   ; -> motor byte_de_tabla_m
	or a			;d377
	ret z			;d378   ; vacio: solo el numero
	ld a,(0c04eh)		;d379   ; el hueco * 16
	add a,a			;d37c
	add a,a			;d37d
	add a,a			;d37e
	add a,a			;d37f
	ld hl,0d730h		;d380   ; su entrada
	add a,l			;d383
	ld l,a			;d384
	ld a,(hl)			;d385   ; el nombre
	ld (0d5adh),hl		;d386
	cp 0ffh		;d389   ; vacio
	jr z,L_D39A		;d38b
	ld de,05040h		;d38d   ; en x = 0x50
	call fila_hueco		;d390
	ld bc,(0d5abh)		;d393
	call 0380ah		;d397   ; -> motor L_380A | escrito
L_D39A:
	ld hl,0d4a9h		;d39a   ; "LV"
	ld de,08040h		;d39d   ; en x = 0x80
	call fila_hueco		;d3a0
	ld bc,(0d5abh)		;d3a3
	call 0380ah		;d3a7   ; -> motor L_380A
	ld hl,(0d5adh)		;d3aa   ; el nivel (+8)
	ld a,l			;d3ad
	add a,008h		;d3ae
	ld l,a			;d3b0
	ld a,(hl)			;d3b1
	call 00b65h		;d3b2   ; -> motor a_bcd | en numeros
	ex de,hl			;d3b5
	ld de,0b040h		;d3b6   ; en x = 0xB0
	call fila_hueco		;d3b9
	ld bc,(0d5abh)		;d3bc
	call 038a6h		;d3c0   ; -> motor L_38A6
	ret			;d3c3
color_hueco:		; B = 1 si es el hueco elegido (0xDD1A), 15 si no
	ld a,(0c04eh)		;d3c4   ; el hueco que se pinta
	ld b,a			;d3c7
	ld a,(0dd1ah)		;d3c8   ; el elegido
	cp b			;d3cb   ; el mismo?
	ld b,001h		;d3cc   ; color 1
	ret z			;d3ce
	ld b,00fh		;d3cf   ; si no, 15
	ret			;d3d1
fila_hueco:		; E = E + hueco * 8 (la fila del hueco)
	ld a,(0c04eh)		;d3d2   ; el hueco
	add a,a			;d3d5   ; * 8
	add a,a			;d3d6
	add a,a			;d3d7
	add a,e			;d3d8   ; + la fila de partida
	ld e,a			;d3d9
	ret			;d3da
lee_cabecera:		; Lee el sector 0 del disco de partidas en 0xD700
	ld a,001h		;d3db   ; 1 sector
	ld bc,00000h		;d3dd   ; el 0
	ld de,0d700h		;d3e0   ; a 0xD700
	call lee_sin_int		;d3e3
	call 00679h		;d3e6   ; -> motor espera_256
	ret			;d3e9
escribe_cabecera:		; Escribe 0xD700 en el sector 0 del disco de partidas
	ld a,001h		;d3ea   ; 1 sector
	ld bc,00000h		;d3ec   ; el 0
	ld de,0d700h		;d3ef   ; DE apunta a 0xD700 dir_bufer (una parte del directorio (o el sector 0) leida)
	call escribe_sin_int		;d3f2
	call 00679h		;d3f5   ; -> motor espera_256
	ret			;d3f8
escribe_sin_int:		; Escribe sectores con la interrupcion parada
	di			;d3f9
	push af			;d3fa   ; A se guarda
	ld a,0c9h		;d3fb   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;d3fd   ; ...mientras se usa el disco
	pop af			;d400   ; A otra vez
	call escribe_sectores		;d401   ; escribe
	ld a,0c3h		;d404   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;d406
	ei			;d409
	ret			;d40a
lee_sin_int:		; Lee sectores con la interrupcion parada
	di			;d40b
	push af			;d40c
	ld a,0c9h		;d40d   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;d40f   ; ...mientras se usa el disco
	pop af			;d412   ; A otra vez
	call lee_sectores_p		;d413   ; lee
	ld a,0c3h		;d416   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;d418
	ei			;d41b
	ret			;d41c
lee_sectores_p:		; Lee A sectores desde BC en DE (BDOS 1Ah y 2Fh)
	push af			;d41d
	push bc			;d41e
	ld c,01ah		;d41f   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;d421   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;d424
	pop hl			;d425
	ld l,000h		;d426   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld c,02fh		;d428   ; BDOS 2Fh: leer sectores
	call 0f37dh		;d42a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;d42d
escribe_sectores:		; Escribe A sectores desde DE en el sector BC (BDOS 1Ah y 30h)
	push af			;d42e
	push bc			;d42f
	ld c,01ah		;d430   ; DTA = DE
	call 0f37dh		;d432   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;d435   ; DE = el primer sector
	pop hl			;d436   ; H = cuantos
	ld l,000h		;d437   ; L = 0
	ld c,030h		;d439   ; BDOS 30h: escribir sectores
	call 0f37dh		;d43b   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;d43e
borra_paginas:		; El recuadro (8, 8) de 0x90 x 0xF0 a cero en las paginas 0 y 1
	ld hl,00808h		;d43f   ; desde (8, 8)...
	ld bc,0f090h		;d442   ; ...0xF0 x 0x90
	xor a			;d445   ; A = el byte de color (dos puntos) (rellena)
	ld d,000h		;d446   ; pagina 0
	call 00ed0h		;d448   ; -> motor rellena
	ld hl,00808h		;d44b   ; HL = el sitio (x, y) (rellena)
	ld bc,0f090h		;d44e   ; BC = ancho x alto (rellena)
	xor a			;d451   ; A = el byte de color (dos puntos) (rellena)
	ld d,001h		;d452   ; pagina 1
	call 00ed0h		;d454   ; -> motor rellena
	ret			;d457
borra_otra:		; El recuadro en la pagina que no se ve
	ld hl,00808h		;d458   ; HL = el sitio (x, y) (rellena)
	ld bc,0f090h		;d45b   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;d45e   ; la que no se ve
	xor 001h		;d461
	ld d,a			;d463   ; D = la pagina (rellena)
	xor a			;d464   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;d465   ; -> motor rellena
	ret			;d468
fondo_ventana:		; El recuadro con el color 0x22 en la pagina que se ve
	ld hl,00808h		;d469   ; HL = el sitio (x, y) (rellena)
	ld bc,0f090h		;d46c   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;d46f   ; la que se ve
	ld d,a			;d472   ; D = la pagina (rellena)
	ld a,022h		;d473   ; color 0x22
	call 00ed0h		;d475   ; -> motor rellena
	ret			;d478
titulos_partidas:		; Escribe las tres cadenas de la cabecera (0xD4AF, 0xD4B4, 0xD4BB)
	ld hl,0d4afh		;d479   ; la primera
	call cadena_pos		;d47c
	ld hl,0d4b4h		;d47f   ; la segunda
	call cadena_pos		;d482
	ld hl,0d4bbh		;d485   ; la tercera
	call cadena_pos		;d488
	ret			;d48b
mensaje:		; Borra la linea del mensaje (0xD499) y escribe la cadena con su posicion de HL
	push hl			;d48c
	call borra_mensaje		;d48d
	pop hl			;d490
cadena_pos:		; Cadena con su posicion: DE = (HL), HL + 2 el texto; la escribe (0x3807)
	ld e,(hl)			;d491   ; la posicion
	inc hl			;d492
	ld d,(hl)			;d493
	inc hl			;d494
	call 03807h		;d495   ; -> motor L_3807 | escribe
	ret			;d498
borra_mensaje:		; La linea del mensaje (0x20, 0x28) de 0xB0 x 0x12 con el color 0x22 en la pagina que se ve
	ld hl,02820h		;d499   ; desde (0x20, 0x28)
	ld bc,0b012h		;d49c   ; 0xB0 x 0x12
	ld a,(0c028h)		;d49f   ; la pagina que se ve
	ld d,a			;d4a2   ; D = la pagina (rellena)
	ld a,022h		;d4a3   ; color 0x22
	call 00ed0h		;d4a5   ; -> motor rellena
	ret			;d4a8

; ----------------------------------------------------------------------
; DATOS textos_partidas: Los textos del disco de partidas: "LV" (0xD4A9), las
;   cabeceras (0xD4AF, 0xD4B4, 0xD4BB), los avisos de meter el disco (0xD4C2,
;   0xD4CB), "no es el disco" (0xD4D4), elegir hueco (0xD504, 0xD51B), seguro
;   (0xD532, 0xD546), guardando/cargando (0xD55A, 0xD569), protegido (0xD578),
;   vacio (0xD58F) y pulsa (0xD59E): cada uno con su posicion (palabra)
;   delante
;   0xd4a9..0xd5af  (262 bytes)
DATA_textos_partidas:
	defb 0e7h,0b6h,0ech,0beh,0fch,0ffh,038h,038h,067h,068h,0ffh,038h,068h,067h,05ah,066h	; d4a9  ......88gh.8hgZf
	defb 05eh,0ffh,038h,0a8h,06bh,05ah,067h,064h,0ffh,010h,068h,0ech,065h,068h,05ah,05dh	; d4b9  ^.8.kZgd..h.ehZ]
	defb 0ech,0ffh,010h,068h,0ech,06ch,05ah,06fh,05eh,0ech,0ffh,020h,028h,0f0h,0cfh,0ech	; d4c9  ...h.lZo^.. (...
	defb 0b5h,0fch,0ech,0bdh,0fch,0dah,0b7h,0b2h,0a0h,0b8h,0e1h,0beh,07fh,086h,07bh,083h	; d4d9  ..............{.
	defb 0fch,07eh,075h,0f1h,0ffh,020h,038h,0f0h,0bdh,0fch,0dah,0b7h,0b2h,051h,0a0h,0b8h	; d4e9  .~u.. 8......Q..
	defb 0e1h,0beh,07fh,086h,07bh,083h,0fch,07eh,075h,0f1h,0ffh,020h,038h,0f0h,087h,0fch	; d4f9  ....{..~u.. 8...
	defb 08ch,0bfh,0d8h,0c4h,0fch,0ech,089h,0b8h,0ech,0c6h,0fch,07fh,092h,080h,079h,0e5h	; d509  ..............y.
	defb 0f1h,0ffh,020h,038h,0f0h,087h,0fch,08ch,0bfh,0d8h,0c4h,0fch,0ech,0a0h,0d5h,0ech	; d519  .. 8............
	defb 0beh,0fch,07fh,092h,080h,079h,0e5h,0f1h,0ffh,020h,040h,0f0h,0b8h,0ech,0c6h,0fch	; d529  .....y... @.....
	defb 07fh,086h,099h,09eh,07fh,075h,086h,0fch,080h,079h,0e5h,0f1h,0ffh,020h,040h,0f0h	; d539  .....u...y... @.
	defb 0d5h,0ech,0beh,0fch,07fh,086h,099h,09eh,07fh,075h,086h,0fch,080h,079h,0e5h,0f1h	; d549  .........u...y..
	defb 0ffh,025h,054h,0f0h,0b8h,0ech,0c6h,0fch,084h,0a8h,076h,086h,0fch,080h,0f1h,0ffh	; d559  .%T.......v.....
	defb 025h,054h,0f0h,0d5h,0ech,0beh,0fch,084h,0a8h,076h,086h,0fch,080h,0f1h,0ffh,020h	; d569  %T.......v.....
	defb 034h,0f0h,052h,05dh,05dh,0bdh,0fch,0dah,0b7h,0b2h,0a0h,085h,079h,0aah,086h,07bh	; d579  4.R]].......y..{
	defb 083h,0fch,07eh,075h,0f1h,0ffh,020h,050h,0f0h,0d5h,0ech,0beh,0fch,086h,0fch,07ah	; d589  ..~u.. P.......z
	defb 092h,081h,0a1h,0f1h,0ffh,02ah,058h,069h,06eh,06ch,061h,0feh,06ch,069h,05ah,05ch	; d599  .....*Xinla.liZ\
	defb 05eh,0ffh,000h,000h,000h,000h	; d5a9

; ----------------------------------------------------------------------
; DATOS variables_partidas: 0xD5AF (aviso ya dado), 0xD5AB-0xD5AE (colores y
;   entrada del hueco) y ceros hasta el final del sector 0x0D
;   0xd5af..0xd600  (81 bytes)
DATA_variables_partidas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5ef  ................
	defb 000h	; d5ff
