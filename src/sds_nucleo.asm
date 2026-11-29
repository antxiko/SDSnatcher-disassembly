; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - nucleo (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ======================================================================
; CODIGO 0x0200..0x04cc  (716 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Contadores que la interrupcion (titulo 0x21E9) mueve cada cuadro  =====
; ----------------------------------------------------------------------
cuenta_cuadro:		; Un cuadro mas: sube 0xC03C y 0xC014, baja 0xC042 y la palabra 0xC016 si no son cero, sube 0xC0D5 y 0xC93D
	ld hl,0c03ch		;0200   ; 0xC03C: el cuadro (lo mira espera_cuadro)
	inc (hl)			;0203
	ld hl,0c014h		;0204   ; 0xC014: otro contador de cuadros
	inc (hl)			;0207
	ld hl,0c042h		;0208   ; 0xC042: la cuenta de espera_n
	ld a,(hl)			;020b
	or a			;020c   ; ya en cero: no baja
	jr z,L_0210		;020d
	dec (hl)			;020f
L_0210:
	ld hl,(0c016h)		;0210   ; 0xC016: la cuenta (de 16 bits) de espera_hl
	ld a,h			;0213
	or l			;0214
	jr z,L_021B		;0215
	dec hl			;0217
	ld (0c016h),hl		;0218   ; 0xC016 cuenta_hl = HL (cuenta de cuadros que baja (espera_hl))
L_021B:
	ld hl,(0c0d5h)		;021b   ; 0xC0D5: cuadros desde pon_cuenta_a_cero (16 bits)
	inc hl			;021e
	ld (0c0d5h),hl		;021f   ; 0xC0D5 cuadros_contados = HL (cuadros desde pon_cuenta_a_cero)
	ld hl,0c93dh		;0222   ; 0xC93D: otro contador de cuadros del titulo
	inc (hl)			;0225
	ret			;0226
espera_cuadro:		; Espera a que cambie 0xC03C (la siguiente interrupcion); no toca registros
	push hl			;0227
	push af			;0228
	ld hl,0c03ch		;0229   ; el cuadro de ahora...
	ld a,(hl)			;022c
L_022D:
	cp (hl)			;022d   ; ...hasta que la interrupcion lo suba
	jr z,L_022D		;022e
	pop af			;0230
	pop hl			;0231
	ret			;0232
espera_n:		; Espera A cuadros (0xC042 baja en cada interrupcion)
	ld (0c042h),a		;0233   ; la cuenta
L_0236:
	ld a,(0c042h)		;0236   ; hasta que llegue a cero
	or a			;0239
	jr nz,L_0236		;023a
	ret			;023c
espera_hl:		; Espera HL cuadros (0xC016, de 16 bits)
	ld (0c016h),hl		;023d   ; 0xC016 cuenta_hl = HL (cuenta de cuadros que baja (espera_hl))
L_0240:
	ld hl,(0c016h)		;0240   ; HL = 0xC016 cuenta_hl (cuenta de cuadros que baja (espera_hl))
	ld a,h			;0243
	or l			;0244
	jr nz,L_0240		;0245
	ret			;0247
pon_cuenta_hl:		; 0xC016 = HL (sin esperar). Ningun call ni jp la nombra (buscado en todos los modulos)
	ld (0c016h),hl		;0248   ; 0xC016 cuenta_hl = HL (cuenta de cuadros que baja (espera_hl))
	ret			;024b
mira_cuenta_hl:		; Z si la cuenta 0xC016 llego a cero. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld hl,(0c016h)		;024c   ; HL = 0xC016 cuenta_hl (cuenta de cuadros que baja (espera_hl))
	ld a,h			;024f
	or l			;0250
	ret			;0251
pon_cuenta_a_cero:		; 0xC0D5 = 0: empieza a contar cuadros
	ld hl,00000h		;0252
	ld (0c0d5h),hl		;0255   ; 0xC0D5 cuadros_contados = HL (cuadros desde pon_cuenta_a_cero)
	ret			;0258
compara_cuenta:		; Compara los cuadros contados (0xC0D5) con DE (acarreo: menos). Ningun call ni jp la nombra (buscado en todos los modulos)
	ld hl,(0c0d5h)		;0259   ; HL = 0xC0D5 cuadros_contados (cuadros desde pon_cuenta_a_cero)
	or a			;025c
	sbc hl,de		;025d
	ret			;025f

; ----------------------------------------------------------------------
; =====  Sonido: el controlador del banco 8 del cartucho (modulo sonido, en 0x4400)  =====
; ----------------------------------------------------------------------
sonido_cuadro:		; Cada cuadro (desde la interrupcion): pone el cartucho con los bancos 8-11 y llama al controlador (0x4406); deja todo como estaba
	ld a,(0c037h)		;0260   ; 0xC037: hay una peticion de sonido a medias (pide_sonido): este cuadro no
	or a			;0263   ; hay una peticion a medias: fuera
	ret nz			;0264
	ld a,(0c019h)		;0265   ; 0xC019: ya dentro (no se reentra)
	or a			;0268   ; ya dentro: fuera
	ret nz			;0269
	ld a,001h		;026a   ; dentro
	ld (0c019h),a		;026c   ; 0xC019 en_sonido = A (1 mientras sonido_cuadro esta dentro)
	ld hl,(0dd02h)		;026f   ; 0xDD02/0xDD03: los slots de las paginas 1 y 2 de ahora
	push hl			;0272   ; se guardan los slots
	ld a,(0dd01h)		;0273   ; 0xDD01: el modo del cartucho de ahora
	push af			;0276   ; el modo
	ld hl,(0dd04h)		;0277   ; 0xDD04/0xDD05: los bancos de 0x4000 y 0x6000
	push hl			;027a   ; y los bancos
	ld hl,(0dd06h)		;027b   ; 0xDD06/0xDD07: los de 0x8000 y 0xA000
	push hl			;027e
	call cartucho_en_1_y_2		;027f   ; el cartucho en las paginas 1 y 2
	call modo_scc_20		;0282   ; modo 0x20: SCC+ sin escribir la RAM (los registros de banco mandan)
	ld a,008h		;0285   ; bancos 8, 9, 10 y 11 en 0x4000, 0x6000, 0x8000 y 0xA000
	ld (05000h),a		;0287   ; 0x5000 = banco 8
	inc a			;028a   ; el siguiente
	ld (07000h),a		;028b   ; 0x7000 = banco 9
	inc a			;028e
	ld (09000h),a		;028f   ; 0x9000 = banco 10
	inc a			;0292
	ld (0b000h),a		;0293   ; 0xB000 = banco 11
	call modo_scc_3f		;0296   ; modo 0x3F: toda la RAM del cartucho se escribe
	ei			;0299   ; con interrupciones: el controlador puede tardar
	call 04406h		;029a   ; -> sonido sonido_cuadro | el controlador: un cuadro de musica y efectos
	di			;029d   ; sin interrupciones otra vez
	call modo_scc_20		;029e   ; otra vez modo 0x20 para cambiar de banco
	pop hl			;02a1   ; los bancos de antes
	ld a,h			;02a2   ; el banco de 0xA000 de antes
	ld (0b000h),a		;02a3
	ld a,l			;02a6
	ld (09000h),a		;02a7   ; el de 0x8000
	pop hl			;02aa
	ld a,h			;02ab
	ld (07000h),a		;02ac   ; el de 0x6000
	ld a,l			;02af
	ld (05000h),a		;02b0   ; el de 0x4000
	pop af			;02b3   ; el modo de antes: bit 0 de 0xDD01 (0x3F o 0x20)
	rra			;02b4
	push af			;02b5
	call nc,modo_scc_20		;02b6
	pop af			;02b9
	call c,modo_scc_3f		;02ba
	pop hl			;02bd   ; los slots de antes en las paginas 1...
	push hl			;02be
	ld a,l			;02bf
	call slot_pagina1		;02c0
	pop hl			;02c3   ; ...y 2
	ld a,h			;02c4
	call slot_pagina2		;02c5
	xor a			;02c8   ; fuera
	ld (0c019h),a		;02c9   ; 0xC019 en_sonido = A (1 mientras sonido_cuadro esta dentro)
	ret			;02cc
modo_scc_20:		; Registro de modo del cartucho (0xBFFE) = 0x20: SCC+, la RAM no se escribe
	ld a,020h		;02cd   ; 0x20
	jr L_02D3		;02cf
modo_scc_3f:		; Registro de modo (0xBFFE) = 0x3F: SCC+, toda la RAM se escribe
	ld a,03fh		;02d1   ; 0x3F
L_02D3:
	ld (0bffeh),a		;02d3   ; al registro de modo
	ret			;02d6
sonido_f5_y_1:		; Pide el sonido 0xF5, espera 60 cuadros y pide el 1 (y espera 1 cuadro)
	ld a,0f5h		;02d7   ; el sonido 0xF5
	call pide_sonido		;02d9
	ld a,03ch		;02dc   ; 60 cuadros
	call espera_n		;02de
sonido_1:		; Pide el sonido 1 y espera un cuadro
	ld a,001h		;02e1   ; el sonido 1
	call pide_sonido		;02e3
	ld a,001h		;02e6   ; un cuadro
	call espera_n		;02e8
	ret			;02eb
pide_f4:		; Pide el sonido 0xF4. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld a,0f4h		;02ec   ; el sonido 0xF4
	jr pide_sonido		;02ee
pide_sonido:		; Pide al controlador el sonido A (0x4403), con el cartucho puesto; guarda todos los registros
	di			;02f0   ; sin interrupciones
	push af			;02f1
	ld a,001h		;02f2   ; 0xC037 = 1: que sonido_cuadro no entre a la vez
	ld (0c037h),a		;02f4   ; 0xC037 pidiendo_sonido = A (1 mientras pide_sonido habla con el controlador)
	pop af			;02f7   ; A (el sonido) se guarda
	push af			;02f8
	ex af,af'			;02f9   ; todos los registros, los alternos incluidos
	push af			;02fa
	ex af,af'			;02fb
	push bc			;02fc   ; BC, DE, HL...
	push de			;02fd
	push hl			;02fe
	exx			;02ff   ; ...y los alternos
	push bc			;0300
	push de			;0301
	push hl			;0302
	push ix		;0303   ; IX e IY
	push iy		;0305
	push af			;0307
	call cartucho_en_1_y_2		;0308   ; el cartucho en las paginas 1 y 2...
	call bancos_8_11		;030b   ; ...con los bancos 8-11 y la RAM escribible
	pop af			;030e   ; el sonido
	call 04403h		;030f   ; -> sonido sonido_pide | el controlador: A = el sonido
	call ram_en_1_y_2		;0312   ; la RAM otra vez en las paginas 1 y 2
	xor a			;0315   ; peticion acabada
	ld (0c037h),a		;0316   ; 0xC037 pidiendo_sonido = A (1 mientras pide_sonido habla con el controlador)
	pop iy		;0319   ; los registros como estaban
	pop ix		;031b
	pop hl			;031d   ; los alternos
	pop de			;031e
	pop bc			;031f
	exx			;0320
	pop hl			;0321   ; y los normales
	pop de			;0322
	pop bc			;0323
	pop af			;0324
	ex af,af'			;0325
	pop af			;0326
	ei			;0327   ; con interrupciones
	ret			;0328

; ----------------------------------------------------------------------
; =====  Tablas  =====
; ----------------------------------------------------------------------
suma_a_hl:		; HL = HL + A
	add a,l			;0329   ; L + A
	ld l,a			;032a
	ret nc			;032b   ; sin acarreo: ya esta
	inc h			;032c   ; si no, H + 1
	ret			;032d
suma_a_de:		; DE = DE + A
	add a,e			;032e   ; E + A
	ld e,a			;032f
	ret nc			;0330
	inc d			;0331   ; acarreo: D + 1
	ret			;0332
salta_tabla:		; Salta a la entrada A de la tabla de palabras que va detras del call (la vuelta no se usa)
	pop hl			;0333   ; HL = la tabla (la direccion de vuelta)
	add a,a			;0334   ; 2 bytes por entrada
	call suma_a_hl		;0335
	ld a,(hl)			;0338
	inc hl			;0339
	ld h,(hl)			;033a
	ld l,a			;033b
	jp (hl)			;033c   ; a la rutina
palabra_de_tabla:		; HL = la palabra A de la tabla HL
	add a,a			;033d   ; A * 2
	add a,l			;033e   ; + la tabla
	ld l,a			;033f
	jr nc,L_0343		;0340
	inc h			;0342
L_0343:
	ld a,(hl)			;0343   ; la palabra
	inc hl			;0344
	ld h,(hl)			;0345
	ld l,a			;0346   ; a HL
	ret			;0347
byte_de_tabla:		; A = el byte A de la tabla HL
	add a,l			;0348   ; L + A
	ld l,a			;0349
	jr nc,L_034D		;034a
	inc h			;034c
L_034D:
	ld a,(hl)			;034d   ; el byte
	ret			;034e
palabra_de_tabla_de:		; HL = la palabra A de la tabla HL, sin tocar DE
	push de			;034f   ; DE se guarda
	ex de,hl			;0350   ; DE = la tabla
	ld l,a			;0351   ; HL = A...
	ld h,000h		;0352
	add hl,hl			;0354   ; ...* 2
	add hl,de			;0355   ; + la tabla
	ld e,(hl)			;0356   ; la palabra en DE...
	inc hl			;0357
	ld d,(hl)			;0358
	ex de,hl			;0359   ; ...y a HL
	pop de			;035a   ; DE como estaba
	ret			;035b

; ----------------------------------------------------------------------
; =====  Mandos y teclado  =====
; ----------------------------------------------------------------------
lee_mandos:		; Lee mando y teclado (lee_entrada): 0xC01B = lo pulsado ahora, 0xC01A y A = lo que se acaba de pulsar
	call lee_entrada		;035c
	ld hl,0c01bh		;035f   ; 0xC01B: lo pulsado el cuadro anterior
	ld c,(hl)			;0362
	ld (hl),a			;0363   ; lo de ahora
	xor c			;0364   ; lo que cambio...
	and (hl)			;0365   ; ...y esta pulsado ahora: recien pulsado
	dec hl			;0366
	ld (hl),a			;0367   ; 0xC01A
	or a			;0368
	ret			;0369
lee_entrada:		; A = bits 0-3 arriba, abajo, izquierda, derecha; 4 disparo A (o espacio); 5 disparo B (o GRAPH); 6 F4; 7 F5 (mando 1 o cursores)
	ld e,08fh		;036a   ; PSG R15 = 0x8F: el puerto de mando 1
	ld a,00fh		;036c   ; PSG R15
	call psg_escribe		;036e
	ld a,00eh		;0371   ; PSG R14: el mando (0 = pulsado)
	call psg_lee		;0373   ; R14: el mando
	cpl			;0376   ; 1 = pulsado; bits 0-5
	and 03fh		;0377   ; los 6 bits del mando
	push af			;0379   ; se guarda
	ld a,006h		;037a   ; fila 6 del teclado: el bit 2 es GRAPH
	call fila_teclado		;037c   ; fila 6
	cpl			;037f   ; 1 = pulsado
	rlca			;0380   ; GRAPH al bit 5 (disparo B)
	rlca			;0381   ; GRAPH (bit 2) al bit 5
	rlca			;0382
	and 020h		;0383   ; solo el bit de GRAPH
	ld e,a			;0385
	ld a,007h		;0386   ; fila 7: bit 0 F4, bit 1 F5
	call fila_teclado		;0388   ; fila 7
	cpl			;038b   ; 1 = pulsado
	rrca			;038c   ; F4 al bit 6 y F5 al 7
	rrca			;038d
	and 0c0h		;038e   ; solo F4 y F5
	or e			;0390
	ld e,a			;0391   ; E = lo de las filas 6 y 7
	ld a,008h		;0392   ; fila 8: espacio, cursores...
	call fila_teclado		;0394   ; fila 8
	cpl			;0397   ; 1 = pulsado
	rrca			;0398   ; dos a la derecha: la izquierda (bit 4) al bit 2
	rrca			;0399   ; dos a la derecha
	ld b,a			;039a
	and 004h		;039b   ; la izquierda
	or e			;039d
	ld c,a			;039e
	ld a,b			;039f
	rrca			;03a0   ; dos mas: la derecha (bit 7) al bit 3 y el espacio (bit 0) al 4
	rrca			;03a1
	ld b,a			;03a2   ; cuatro a la derecha
	and 018h		;03a3   ; la derecha y el espacio
	or c			;03a5
	ld c,a			;03a6
	ld a,b			;03a7
	rrca			;03a8   ; una mas: arriba (bit 5) al 0 y abajo (bit 6) al 1
	and 003h		;03a9   ; arriba y abajo
	or c			;03ab   ; todo junto
	pop bc			;03ac   ; con lo del mando
	or b			;03ad
	ret			;03ae
psg_escribe:		; PSG: registro A = E (sin interrupciones)
	di			;03af
	call psg_escribe_di		;03b0   ; escribe el registro
	ei			;03b3
	ret			;03b4
psg_escribe_di:		; PSG: registro A = E (quien llama ya quito las interrupciones)
	out (0a0h),a		;03b5   ; el registro del PSG
	ex af,af'			;03b7   ; A se guarda
	ld a,e			;03b8
	out (0a1h),a		;03b9   ; el valor
	ex af,af'			;03bb   ; A como estaba
	ret			;03bc
psg_lee:		; A = el registro A del PSG (sin interrupciones)
	di			;03bd
	call psg_lee_di		;03be   ; lee el registro
	ei			;03c1
	ret			;03c2
psg_lee_di:		; A = el registro A del PSG
	out (0a0h),a		;03c3   ; el registro del PSG
	in a,(0a2h)		;03c5   ; su valor
	ret			;03c7
fila_teclado:		; A = la fila A del teclado (0 = pulsada), sin interrupciones
	di			;03c8
	call fila_teclado_di		;03c9   ; la fila
	ei			;03cc
	ret			;03cd
fila_teclado_di:		; A = la fila A del teclado por el PPI (0xAA elige la fila, 0xA9 la lee)
	ld c,a			;03ce
	in a,(0aah)		;03cf   ; los bits altos del puerto C del PPI se dejan
	and 0f0h		;03d1
	add a,c			;03d3
	out (0aah),a		;03d4
	in a,(0a9h)		;03d6
	ret			;03d8

; ----------------------------------------------------------------------
; =====  VDP: VRAM, registros, paleta, ordenes  =====
; ----------------------------------------------------------------------
cuenta_otir:		; Pasa la cuenta BC a A vueltas de B bytes para otir (B = 0 son 256)
	ex de,hl			;03d9   ; HL = la fuente (venia en DE)
	ld a,c			;03da
	or a			;03db
	ld a,b			;03dc
	ld b,c			;03dd
	ret z			;03de   ; C = 0: B vueltas de 256
	inc a			;03df   ; si no, una vuelta mas con C bytes
	ret			;03e0
ram_a_vram:		; Copia BC bytes de la RAM (HL) a la VRAM (DE; 0xFAF6 = la pagina de 32 KB)
	ex de,hl			;03e1
	call vram_dir_escribe		;03e2   ; la direccion de escritura de la VRAM
	call cuenta_otir		;03e5
	ex af,af'			;03e8
	ld a,(00007h)		;03e9   ; el puerto de datos del VDP (de la BIOS)
	ld c,a			;03ec
	ex af,af'			;03ed
L_03EE:
	otir		;03ee   ; B bytes cada vez
	dec a			;03f0
	jr nz,L_03EE		;03f1
	ret			;03f3
vram_pon_byte:		; Escribe A en la VRAM HL (0xFAF6 = la pagina de 32 KB)
	push bc			;03f4
	push af			;03f5   ; el byte se guarda
	call vram_dir_escribe		;03f6   ; la direccion de escritura
	ld a,(00007h)		;03f9   ; el puerto de datos del VDP
	ld c,a			;03fc
	pop af			;03fd
	out (c),a		;03fe   ; el byte a la VRAM
	pop bc			;0400
	ret			;0401
vram_dir_escribe:		; Pone la direccion de escritura de la VRAM: HL, con la pagina de 32 KB en 0xFAF6 (bits 15-16)
	push bc			;0402
	ld a,(0faf6h)		;0403   ; 0xFAF6: el banco de 64 KB de la VRAM
	add a,a			;0406   ; * 2
	ld b,a			;0407
	ld a,(00007h)		;0408   ; el puerto de control del VDP
	inc a			;040b   ; + 1: el de control
	ld c,a			;040c
	ld a,h			;040d   ; los dos bits altos de HL...
	rlca			;040e   ; los 2 bits altos de la direccion
	rlca			;040f
	and 003h		;0410
	or b			;0412   ; ...y el banco: los 3 bits altos de la direccion de 17 bits
	and 007h		;0413
	di			;0415
	out (c),a		;0416   ; R#14 = los 3 bits altos
	ld a,08eh		;0418   ; a R#14
	out (c),a		;041a   ; al registro R#14 VRAM, bits 14-16
	ld a,l			;041c   ; los 8 bits bajos
	out (c),a		;041d
	ld a,h			;041f   ; los 6 siguientes, con el bit 6: escribir
	and 03fh		;0420
	or 040h		;0422
	out (c),a		;0424
	ei			;0426
	pop bc			;0427
	ret			;0428
vdp_registro:		; Escribe B en el registro C del VDP y en su copia de la BIOS (0xF3DF+C hasta R#7, 0xFFDF+C hasta R#23)
	push hl			;0429
	ld l,c			;042a
	ld a,(00007h)		;042b
	inc a			;042e
	ld c,a			;042f
	di			;0430
	out (c),b		;0431
	set 7,l		;0433   ; bit 7: es un registro
	out (c),l		;0435
	ei			;0437
	ld h,000h		;0438
	res 7,l		;043a
	ld a,l			;043c
	cp 020h		;043d   ; del 32 en adelante no hay copia
	jr nc,L_044E		;043f
	cp 008h		;0441   ; R#0-R#7: RG0SAV (0xF3DF)
	ld a,b			;0443
	ld bc,0f3dfh		;0444
	jr c,L_044C		;0447
	ld bc,0ffdfh		;0449   ; R#8-R#23: RG8SAV (0xFFE7) - 8
L_044C:
	add hl,bc			;044c   ; la copia en la RAM de la BIOS
	ld (hl),a			;044d
L_044E:
	pop hl			;044e
	ret			;044f
limpia_pantalla:		; Pagina 0 a negro, scroll a 0, sprites fuera y espera a que acabe la orden
	call limpia_pagina0		;0450   ; la pagina 0 a negro
	call scroll_a_cero		;0453   ; scroll a 0
	call sprites_off		;0456   ; sin sprites
	call espera_orden		;0459   ; que acabe la orden
	ret			;045c
limpia_pagina1:		; D = 1: la pagina 1 (0x8000) a color 0
	ld d,001h		;045d   ; la pagina 1
	jr L_0463		;045f
limpia_pagina0:		; D = 0: la pagina 0 a color 0 (rectangulo de 256 x 212)
	ld d,000h		;0461   ; la pagina 0
L_0463:
	ld hl,00000h		;0463   ; desde (0, 0)...
	ld bc,000d4h		;0466   ; ...212 lineas
	xor a			;0469   ; A = byte de color (rect_lleno)
	jp rect_lleno		;046a
scroll_a_cero:		; R#23 = 0 (scroll vertical)
	ld bc,00017h		;046d   ; R#23 = 0
	jp vdp_registro		;0470
pantalla_on:		; R#1 bit 6 (BL): se ve la pantalla
	ld a,(0f3e0h)		;0473   ; RG1SAV: la copia de R#1
	or 040h		;0476   ; bit 6: pantalla encendida
	ld b,a			;0478   ; B = el valor (vdp_registro)
	ld c,001h		;0479   ; R#1
	call vdp_registro		;047b
	ret			;047e
pantalla_off:		; R#1 sin el bit 6: pantalla apagada; y los sprites fuera
	ld a,(0f3e0h)		;047f   ; la copia de R#1
	and 0bfh		;0482   ; sin el bit 6
	ld b,a			;0484   ; B = el valor (vdp_registro)
	ld c,001h		;0485   ; R#1
	call vdp_registro		;0487
	call sprites_off		;048a   ; sin sprites
	ret			;048d
sprites_off:		; R#8 bit 1 (SPD): sin sprites
	ld a,(0ffe7h)		;048e   ; la copia de R#8
	or 002h		;0491   ; bit 1 (SPD): sin sprites
	ld b,a			;0493   ; B = el valor (vdp_registro)
	ld c,008h		;0494   ; R#8
	jp vdp_registro		;0496
sprites_on:		; R#8 sin el bit 1: con sprites
	ld a,(0ffe7h)		;0499   ; la copia de R#8
	and 0fdh		;049c   ; sin el bit 1 (SPD)
	ld b,a			;049e   ; B = el valor (vdp_registro)
	ld c,008h		;049f   ; R#8
	jp vdp_registro		;04a1
color_borde:		; R#7 = A (y su copia en 0xF3EB)
	ld (0f3ebh),a		;04a4   ; BDRCLR: la copia del color del borde
	ld b,a			;04a7   ; B = el valor (vdp_registro)
	ld c,007h		;04a8   ; R#7
	jp vdp_registro		;04aa
paleta_color:		; El color A de la paleta = D (0RRR0BBB), E (00000GGG)
	push bc			;04ad
	push hl			;04ae
	ld b,a			;04af   ; B = el color
	ld a,(00007h)		;04b0   ; el puerto de control
	inc a			;04b3
	ld c,a			;04b4
	di			;04b5
	out (c),b		;04b6   ; R#16 = el color
	ld a,090h		;04b8   ; R#16 = A: el color que se escribe
	out (c),a		;04ba   ; al registro R#16 puntero de paleta
	inc c			;04bc   ; el puerto de la paleta (0x9A)
	out (c),d		;04bd   ; rojo y azul
	push af			;04bf   ; una pausa para el VDP
	pop af			;04c0
	out (c),e		;04c1   ; verde
	pop hl			;04c3
	pop bc			;04c4
	ei			;04c5
	ret			;04c6
paleta_titulo:		; Pone los 16 colores de 0x04CC
	ld hl,004cch		;04c7   ; la paleta de 0x04CC
	jr $+37		;04ca

; ----------------------------------------------------------------------
; DATOS paleta_a: 16 colores de 2 bytes (0RRR0BBB, 00000GGG) para paleta_16
;   0x04cc..0x04ec  (32 bytes)
DATA_paleta_a:
	defb 000h,000h,077h,007h,004h,000h,007h,006h,070h,000h,070h,007h,033h,003h,074h,005h	; 04cc  ..w.....p.p.3.t.
	defb 055h,005h,060h,003h,040h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 04dc  U.`.@...........

; ======================================================================
; CODIGO 0x04ec..0x0500  (20 bytes)
; ======================================================================


paleta_b:		; Pone los 16 colores de 0x0500
	ld hl,00500h		;04ec   ; la paleta de 0x0500
paleta_16:		; Pone los 16 colores de la paleta desde HL (2 bytes cada uno)
	ld b,010h		;04ef   ; 16 colores...
	ld a,000h		;04f1   ; ...desde el 0
L_04F3:
	ld d,(hl)			;04f3   ; rojo y azul
	inc hl			;04f4
	ld e,(hl)			;04f5   ; verde
	inc hl			;04f6
	push af			;04f7   ; el numero de color se guarda
	call paleta_color		;04f8   ; al VDP
	pop af			;04fb
	inc a			;04fc   ; el color siguiente
	djnz L_04F3		;04fd   ; 16 colores
	ret			;04ff

; ----------------------------------------------------------------------
; DATOS paleta_b_datos: 16 colores de 2 bytes (0RRR0BBB, 00000GGG)
;   0x0500..0x0520  (32 bytes)
DATA_paleta_b_datos:
	defb 000h,000h,077h,007h,011h,006h,033h,007h,017h,001h,027h,003h,051h,001h,027h,006h	; 0500  ..w...3...'.Q.'.
	defb 071h,001h,073h,003h,061h,006h,064h,006h,011h,004h,065h,002h,055h,005h,077h,007h	; 0510  q.s.a.d...e.U.w.

; ======================================================================
; CODIGO 0x0520..0x09b1  (1169 bytes)
; ======================================================================


paleta_lista:		; Lista de colores (numero, RB, G) hasta 0xFF
	ld a,(hl)			;0520   ; el numero de color
	inc hl			;0521
	inc a			;0522   ; 0xFF: fin
	ret z			;0523
	dec a			;0524   ; A = el color (paleta_color)
	ld d,(hl)			;0525   ; rojo y azul
	inc hl			;0526
	ld e,(hl)			;0527   ; verde
	inc hl			;0528
	call paleta_color		;0529   ; al VDP
	jr paleta_lista		;052c

; ----------------------------------------------------------------------
; =====  Letras de 8 x 8 (1 bit por punto) a SCREEN 5  =====
; ----------------------------------------------------------------------
letras:		; B letras desde HL (8 bytes cada una) en la VRAM desde DE (D = y, E = x), colores C
	call pon_letra		;052e   ; una letra
	call siguiente_letra		;0531   ; el sitio de la siguiente
	djnz letras		;0534   ; B letras
	ret			;0536
letra_a_4bits:		; Pasa 8 bytes de 1 bit (HL) a 32 de SCREEN 5 en 0xCC90: el bit puesto = color C bajo, sin poner = C alto
	ld b,008h		;0537   ; 8 filas
	ld de,0cc90h		;0539   ; a 0xCC90
L_053C:
	push bc			;053c
	push hl			;053d
	ex de,hl			;053e
	ld a,(de)			;053f   ; la fila de la letra
	ld d,a			;0540
	ld a,c			;0541   ; el color del fondo: el nibble alto de C
	rra			;0542
	rra			;0543
	rra			;0544
	rra			;0545
	ld e,a			;0546
	ld b,004h		;0547
L_0549:
	ld a,c			;0549   ; el de la tinta
	rl d		;054a   ; el bit de la izquierda...
	jr c,L_054F		;054c
	ld a,e			;054e   ; ...a 0: fondo
L_054F:
	rld		;054f   ; el nibble entra por la derecha de (HL)
	ld a,c			;0551
	rl d		;0552
	jr c,L_0557		;0554
	ld a,e			;0556
L_0557:
	rld		;0557   ; el segundo punto del byte
	inc hl			;0559   ; el byte siguiente
	djnz L_0549		;055a   ; 4 bytes por fila
	ex de,hl			;055c   ; DE = el destino que sigue
	pop hl			;055d
	inc hl			;055e   ; la fila siguiente de la letra
	pop bc			;055f
	djnz L_053C		;0560   ; 8 filas
	ret			;0562
pon_letra:		; Una letra (HL) en la VRAM (D = y, E = x) y HL a la siguiente
	push bc			;0563
	push de			;0564
	push hl			;0565
	push de			;0566
	call letra_a_4bits		;0567   ; la letra a 4 bits
	pop de			;056a
	ld b,d			;056b   ; D <-> E
	ld d,e			;056c   ; D = x, E = y...
	ld e,b			;056d
	srl d		;056e   ; (y * 256 + x) / 2: la direccion en SCREEN 5 (128 bytes por linea)
	rr e		;0570   ; HL = la direccion en la VRAM
	ld hl,0cc90h		;0572   ; los 32 bytes
	call bloque_8x8		;0575   ; a la VRAM
	pop hl			;0578
	ld bc,00008h		;0579   ; la letra siguiente
	add hl,bc			;057c
	pop de			;057d
	pop bc			;057e
	ret			;057f
bloque_8x8:		; 8 filas de 4 bytes de 0xCC90 a la VRAM DE (128 bytes entre filas)
	push de			;0580
	ld b,008h		;0581   ; 8 filas
L_0583:
	push bc			;0583   ; las filas que quedan
	ld bc,00004h		;0584   ; 4 bytes: 8 puntos
	call ram_a_vram		;0587   ; una fila a la VRAM
	ex de,hl			;058a
	ld bc,00080h		;058b   ; 128 bytes: la linea de abajo
	add hl,bc			;058e
	ex de,hl			;058f
	pop bc			;0590
	djnz L_0583		;0591   ; 8 filas
	pop de			;0593
	ret			;0594
siguiente_letra:		; x + 8; al pasar de 255, y + 8
	ld a,d			;0595   ; la x...
	add a,008h		;0596   ; ...8 puntos mas
	ld d,a			;0598
	ret nz			;0599   ; sin pasar de 255: ya esta
	ld a,e			;059a   ; si no, la y...
	add a,008h		;059b   ; ...8 lineas mas
	ld e,a			;059d
	ret			;059e
espera_orden:		; Espera a que el VDP acabe la orden (S#2 bit 0, CE)
	ld a,002h		;059f   ; S#2
	call lee_estado		;05a1
	rra			;05a4   ; bit 0 (CE) al acarreo
	jp c,espera_orden		;05a5   ; la orden sigue: otra vez
	ret			;05a8
lee_estado:		; A = el registro de estado A del VDP (y deja puesto el S#0)
	push bc			;05a9
	push hl			;05aa
	ld hl,(00006h)		;05ab   ; los puertos del VDP de la BIOS (0x0006/0x0007) + 1: el de control
	inc h			;05ae
	inc l			;05af
	ld c,h			;05b0
	di			;05b1
	out (c),a		;05b2   ; R#15 = A
	ld a,08fh		;05b4   ; R#15 = A
	out (c),a		;05b6   ; al registro R#15 puntero de estado
	ld c,l			;05b8
	in a,(c)		;05b9   ; se lee
	push af			;05bb   ; el estado se guarda
	xor a			;05bc   ; R#15 = 0 otra vez
	ld c,h			;05bd
	out (c),a		;05be
	ld a,08fh		;05c0
	out (c),a		;05c2   ; R#15 = 0
	pop af			;05c4
	ei			;05c5
	pop hl			;05c6
	pop bc			;05c7
	ret			;05c8
linea_h_pagina:		; linea_h en la pagina A. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld (0c02bh),a		;05c9   ; 0xC02B pagina_linea = A (la pagina (y alto de Y) de las LINE)
linea_h:		; LINE horizontal: desde (H, L) de la pagina 0xC02B, B puntos, color C
	call espera_orden		;05cc   ; que acabe la orden anterior
	push bc			;05cf
	ld a,(00007h)		;05d0   ; el puerto de control
	inc a			;05d3
	ld c,a			;05d4
	ld a,024h		;05d5   ; R#17 = 36 con autoincremento: R#36-R#46 seguidos por el puerto 0x9B
	di			;05d7
	out (c),a		;05d8
	ld a,091h		;05da   ; R#17 con bit 7
	out (c),a		;05dc   ; al registro R#17 puntero indirecto
	inc c			;05de   ; C = 0x9B
	inc c			;05df
	out (c),h		;05e0   ; DX = H
	xor a			;05e2
	out (c),a		;05e3   ; R#37 DX alto = A
	out (c),l		;05e5   ; DY = L...
	ld a,(0c02bh)		;05e7   ; ...y su parte alta: la pagina (0xC02B)
	out (c),a		;05ea   ; R#39 DY alto = A
	pop hl			;05ec   ; H = B (largo), L = C (color)
	xor a			;05ed
	cp h			;05ee   ; B = 0...
	jr nz,L_05F2		;05ef
	inc a			;05f1   ; ...vale 256
L_05F2:
	dec h			;05f2   ; NX (lado largo) = largo - 1 (B = 0: 256)
	out (c),h		;05f3
	out (c),a		;05f5
	xor a			;05f7
	out (c),a		;05f8
	out (c),a		;05fa
	out (c),l		;05fc   ; R#44 = el color
	out (c),a		;05fe   ; R#45 = 0: a la derecha
	ld a,070h		;0600   ; R#46 = 0x70: LINE
	out (c),a		;0602
	ei			;0604
	ret			;0605
linea_v_pagina:		; linea_v en la pagina A. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld (0c02bh),a		;0606   ; 0xC02B pagina_linea = A (la pagina (y alto de Y) de las LINE)
linea_v:		; LINE vertical: desde (H, L) de la pagina 0xC02B, B puntos, color C
	call espera_orden		;0609   ; que acabe la orden anterior
	push bc			;060c
	ld a,(00007h)		;060d   ; el puerto de control
	inc a			;0610
	ld c,a			;0611
	ld a,024h		;0612   ; R#17 = 36 con autoincremento
	di			;0614
	out (c),a		;0615
	ld a,091h		;0617   ; R#17 con bit 7
	out (c),a		;0619   ; al registro R#17 puntero indirecto
	inc c			;061b   ; C = 0x9B
	inc c			;061c
	out (c),h		;061d   ; DX = H
	xor a			;061f
	out (c),a		;0620   ; R#37 DX alto = A
	out (c),l		;0622   ; DY = L...
	ld a,(0c02bh)		;0624   ; ...y la pagina
	out (c),a		;0627   ; R#39 DY alto = A
	pop hl			;0629   ; H = largo, L = color
	xor a			;062a
	cp h			;062b   ; B = 0: 256
	jr nz,L_062F		;062c
	inc a			;062e
L_062F:
	dec h			;062f   ; NY (lado largo) = largo - 1
	out (c),h		;0630
	out (c),a		;0632
	xor a			;0634
	out (c),a		;0635
	out (c),a		;0637
	out (c),l		;0639
	inc a			;063b   ; R#45 = 1: el lado largo es el vertical
	out (c),a		;063c
	ld a,070h		;063e   ; R#46 = 0x70: LINE
	out (c),a		;0640
	ei			;0642
	ret			;0643
marco:		; Marco de un rectangulo con LINE en la pagina A: esquina (H = x, L = y), D de ancho, E de alto, color C
	ld (0c02bh),a		;0644   ; la pagina, para linea_h y linea_v
	ld b,e			;0647   ; el lado izquierdo: E puntos hacia abajo
	call linea_v_guarda		;0648
	ld b,d			;064b   ; el de arriba: D puntos a la derecha
	call linea_h_guarda		;064c
	push hl			;064f
	ld a,l			;0650   ; y + alto - 1...
	dec a			;0651
	add a,e			;0652
	ld l,a			;0653
	ld b,d			;0654   ; ...el de abajo
	call linea_h_guarda		;0655
	pop hl			;0658
	ld a,h			;0659   ; x + ancho - 1...
	dec a			;065a
	add a,d			;065b
	ld h,a			;065c
	ld b,e			;065d   ; ...y el de la derecha (sigue en linea_v_guarda)
linea_v_guarda:		; linea_v sin tocar HL, DE ni BC
	push hl			;065e   ; se guardan HL, DE, BC
	push de			;065f
	push bc			;0660
	call linea_v		;0661   ; la linea
	pop bc			;0664   ; de vuelta
	pop de			;0665   ; de vuelta
	pop hl			;0666
	ret			;0667
linea_h_guarda:		; linea_h sin tocar HL, DE ni BC
	push hl			;0668   ; se guardan HL, DE, BC
	push de			;0669
	push bc			;066a
	call linea_h		;066b   ; la linea
	pop bc			;066e   ; de vuelta
	pop de			;066f   ; de vuelta
	pop hl			;0670
	ret			;0671
hmmc:		; HMMC: rectangulo de bytes desde la RAM (HL) a (D, E) de la pagina A, B x C puntos. Ningun call ni jp la nombra (buscado en todos los modulos)
	ex af,af'			;0672   ; la pagina, a A'
	call espera_orden		;0673
	push bc			;0676
	ld a,(00007h)		;0677   ; el puerto de control
	inc a			;067a
	ld c,a			;067b
	ld a,024h		;067c   ; R#17 = 36 con autoincremento
	di			;067e
	out (c),a		;067f
	ld a,091h		;0681   ; R#17 con bit 7
	out (c),a		;0683   ; al registro R#17 puntero indirecto
	inc c			;0685   ; C = 0x9B
	inc c			;0686
	out (c),d		;0687   ; DX = D
	xor a			;0689
	out (c),a		;068a   ; R#37 DX alto = A
	out (c),e		;068c   ; DY = E...
	ex af,af'			;068e
	out (c),a		;068f   ; ...y la pagina
	pop de			;0691   ; D = ancho, E = alto
	out (c),d		;0692   ; NX = B
	xor a			;0694
	out (c),a		;0695
	out (c),e		;0697   ; NY = C
	out (c),a		;0699
	ld a,(hl)			;069b   ; el primer byte va en R#44 con la orden
	inc hl			;069c
	out (c),a		;069d   ; R#44 = el primer byte
	xor a			;069f
	out (c),a		;06a0
	ld a,0f0h		;06a2   ; R#46 = 0xF0: HMMC
	out (c),a		;06a4   ; R#46
	dec c			;06a6   ; C = 0x99 otra vez
	dec c			;06a7
	ld a,0ach		;06a8   ; R#17 = 44 sin autoincremento: cada byte a R#44
	out (c),a		;06aa   ; R#17 = 44, sin autoincremento
	ld a,091h		;06ac
	out (c),a		;06ae
	inc c			;06b0
	inc c			;06b1
L_06B2:
	ld a,002h		;06b2   ; S#2: bit 0 (CE) orden en marcha, bit 7 (TR) listo para otro byte
	call lee_estado		;06b4
	rra			;06b7
	ret nc			;06b8   ; CE a 0: acabo
	add a,a			;06b9
	add a,a			;06ba
	jr nc,L_06B2		;06bb   ; TR a 0: aun no
	ld a,(hl)			;06bd   ; el siguiente byte
	inc hl			;06be
	out (c),a		;06bf
	jr L_06B2		;06c1
rect_lleno:		; HMMV: rectangulo lleno desde (H, L) de la pagina D, B x C puntos (0 = 256), byte de color A
	ex af,af'			;06c3   ; el color, a A'
	call espera_orden		;06c4
	push bc			;06c7
	ld a,(00007h)		;06c8   ; el puerto de control
	inc a			;06cb
	ld c,a			;06cc
	ld a,024h		;06cd   ; R#17 = 36 con autoincremento
	di			;06cf
	out (c),a		;06d0
	ld a,091h		;06d2   ; R#17 con bit 7
	out (c),a		;06d4   ; al registro R#17 puntero indirecto
	inc c			;06d6   ; C = 0x9B
	inc c			;06d7
	out (c),h		;06d8   ; DX = H
	xor a			;06da
	out (c),a		;06db   ; R#37 DX alto = A
	out (c),l		;06dd   ; DY = L, pagina D
	out (c),d		;06df   ; DY alto: la pagina
	pop hl			;06e1   ; H = ancho, L = alto
	out (c),h		;06e2   ; NX = B (0: 256, con el bit 8)
	cp h			;06e4   ; B = 0: 256
	jr nz,L_06E8		;06e5
	inc a			;06e7
L_06E8:
	out (c),a		;06e8
	xor a			;06ea
	out (c),l		;06eb   ; NY = C (0: 256)
	cp l			;06ed
	jr nz,L_06F1		;06ee
	inc a			;06f0
L_06F1:
	out (c),a		;06f1
	ex af,af'			;06f3
	out (c),a		;06f4   ; R#44 = el byte de color
	xor a			;06f6
	out (c),a		;06f7   ; R#45 = 0
	ld a,0c0h		;06f9   ; R#46 = 0xC0: HMMV
	out (c),a		;06fb
	ei			;06fd
	ret			;06fe
copia_hmmm:		; HMMM: copia (H, L) de la pagina A bits 0-1 a (D, E) de la pagina A bits 2-3, B x C puntos
	ex af,af'			;06ff   ; A (las paginas) a A'
	call espera_orden		;0700
	push bc			;0703
	ld a,(00007h)		;0704   ; el puerto de control
	inc a			;0707
	ld c,a			;0708
	ld a,020h		;0709   ; R#17 = 32: desde SX, con autoincremento
	di			;070b
	out (c),a		;070c
	ld a,091h		;070e
	out (c),a		;0710   ; al registro R#17 puntero indirecto
	inc c			;0712   ; C = 0x9B
	inc c			;0713
	out (c),h		;0714   ; SX = H
	xor a			;0716   ; SX alto = 0
	out (c),a		;0717   ; R#33 SX alto = A
	out (c),l		;0719   ; SY = L...
	ex af,af'			;071b
	ld l,a			;071c   ; ...y la pagina de la fuente (bits 0-1)
	and 003h		;071d
	out (c),a		;071f
	out (c),d		;0721   ; DX = D
	xor a			;0723   ; DX alto = 0
	out (c),a		;0724
	out (c),e		;0726   ; DY = E...
	ld a,l			;0728   ; ...y la pagina del destino (bits 2-3)
	rra			;0729   ; los bits 2-3: la pagina del destino
	rra			;072a
	and 003h		;072b
	out (c),a		;072d   ; DY alto: la pagina del destino
	pop hl			;072f   ; H = ancho, L = alto
	out (c),h		;0730   ; NX
	xor a			;0732   ; NX alto
	out (c),a		;0733
	out (c),l		;0735   ; NY
	out (c),a		;0737   ; R#44
	out (c),a		;0739
	out (c),a		;073b
	ld a,0d0h		;073d   ; R#46 = 0xD0: HMMM
	out (c),a		;073f
	ei			;0741
	ret			;0742
copia_lmmm:		; LMMM: como copia_hmmm pero punto a punto con operacion logica; A = fuente (bits 7-6), destino (5-4), operacion (3-0)
	ex af,af'			;0743   ; A (paginas y operacion) a A'
	call espera_orden		;0744   ; que acabe la orden anterior
	push bc			;0747
	ld a,(00007h)		;0748   ; el puerto de control del VDP
	inc a			;074b
	ld c,a			;074c
	ld a,020h		;074d   ; R#17 = 32 con autoincremento
	di			;074f
	out (c),a		;0750
	ld a,091h		;0752   ; R#17 con bit 7: R#32 en adelante seguidos
	out (c),a		;0754   ; al registro R#17 puntero indirecto
	inc c			;0756   ; C = 0x9B: el puerto de registros indirectos
	inc c			;0757
	out (c),h		;0758   ; SX = H
	xor a			;075a
	out (c),a		;075b   ; R#33 SX alto = A
	out (c),l		;075d   ; SY = L
	ex af,af'			;075f   ; las paginas
	rlca			;0760   ; los bits 7-6 abajo: la pagina de la fuente
	rlca			;0761
	ld l,a			;0762
	and 003h		;0763   ; la pagina de la fuente
	out (c),a		;0765   ; SY alto
	out (c),d		;0767   ; DX = D
	xor a			;0769
	out (c),a		;076a
	out (c),e		;076c   ; DY = E
	ld a,l			;076e
	ld e,a			;076f
	rlca			;0770   ; los bits 5-4: la pagina del destino
	rlca			;0771
	and 003h		;0772   ; la del destino
	out (c),a		;0774
	pop hl			;0776   ; H = ancho, L = alto
	out (c),h		;0777   ; NX = H
	xor a			;0779
	out (c),a		;077a
	out (c),l		;077c   ; NY = L
	out (c),a		;077e
	out (c),a		;0780
	out (c),a		;0782
	ld a,e			;0784   ; la operacion logica (bits 3-0)...
	rra			;0785
	rra			;0786
	and 00fh		;0787
	or 090h		;0789   ; ...con 0x90: LMMM
	out (c),a		;078b
	ei			;078d
	ret			;078e
rect_logico:		; LMMV: rectangulo lleno con operacion logica; A = operacion (nibble alto) y color (bajo)
	ex af,af'			;078f   ; A (operacion y color) a A'
	call espera_orden		;0790   ; que acabe la orden anterior
	push bc			;0793
	ld a,(00007h)		;0794
	inc a			;0797
	ld c,a			;0798
	ld a,024h		;0799   ; R#17 = 36 con autoincremento
	di			;079b
	out (c),a		;079c
	ld a,091h		;079e
	out (c),a		;07a0   ; al registro R#17 puntero indirecto
	inc c			;07a2
	inc c			;07a3
	out (c),h		;07a4   ; DX = H
	xor a			;07a6
	out (c),a		;07a7   ; R#37 DX alto = A
	out (c),l		;07a9   ; DY = L
	out (c),d		;07ab   ; y su parte alta: la pagina D
	pop hl			;07ad   ; H = ancho, L = alto
	out (c),h		;07ae   ; NX (0: 256)
	cp h			;07b0
	jr nz,L_07B4		;07b1
	inc a			;07b3
L_07B4:
	out (c),a		;07b4   ; NX alto
	xor a			;07b6
	out (c),l		;07b7   ; NY = C (0: 256)
	cp l			;07b9
	jr nz,L_07BD		;07ba
	inc a			;07bc
L_07BD:
	out (c),a		;07bd
	ex af,af'			;07bf
	ld b,a			;07c0   ; el color: nibble bajo
	and 00fh		;07c1
	out (c),a		;07c3   ; R#44
	xor a			;07c5
	out (c),a		;07c6
	ld a,b			;07c8   ; la operacion: nibble alto...
	and 0f0h		;07c9
	rra			;07cb
	rra			;07cc
	rra			;07cd
	rra			;07ce
	or 080h		;07cf   ; ...con 0x80: LMMV
	out (c),a		;07d1
	ei			;07d3
	ret			;07d4

; ----------------------------------------------------------------------
; =====  Slots y bancos del cartucho  =====
; ----------------------------------------------------------------------
cartucho_8_11:		; El cartucho en las paginas 1 y 2 con los bancos 8-11
	di			;07d5
	call cartucho_en_1_y_2		;07d6   ; el cartucho en las paginas 1 y 2
	jp bancos_8_11		;07d9   ; bancos 8-11
cartucho_12_15:		; El cartucho en las paginas 1 y 2 con los bancos 12-15. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;07dc
	call cartucho_en_1_y_2		;07dd   ; el cartucho en las paginas 1 y 2
	jp bancos_12_15		;07e0   ; bancos 12-15
ret_suelto:		; Un ret solo (entre dos rutinas). Ningun call ni jp lo nombra (buscado en todos los modulos)
	ret			;07e3
cartucho_12_13_p1:		; Bancos 12-13 del cartucho en la pagina 1; la pagina 2 vuelve a su slot. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;07e4
	ld a,(0dd03h)		;07e5   ; el slot de la pagina 2 de ahora
	push af			;07e8
	call cartucho_en_1_y_2		;07e9
	call bancos_12_13		;07ec   ; bancos 12 y 13 en 0x4000 y 0x6000
	pop af			;07ef
	jr slot_pagina2		;07f0   ; la pagina 2 como estaba
cartucho_14_15_p1:		; Bancos 14-15 en la pagina 1; la pagina 2 vuelve a su slot. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;07f2
	ld a,(0dd03h)		;07f3   ; A = 0xDD03 slot_pagina2 (el slot puesto en la pagina 2)
	push af			;07f6
	call cartucho_en_1_y_2		;07f7
	call bancos_14_15		;07fa
	pop af			;07fd
	jr slot_pagina2		;07fe
cartucho_en_1_y_2:		; El slot del cartucho (0xDD00) en las paginas 1 y 2
	di			;0800
	call cartucho_en_1		;0801   ; pagina 1
cartucho_en_2:		; El cartucho en la pagina 2
	di			;0804
	ld a,(0dd00h)		;0805   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	jr slot_pagina2		;0808
cartucho_en_1:		; El cartucho en la pagina 1
	di			;080a
	ld a,(0dd00h)		;080b   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	jr slot_pagina1		;080e
ram_en_1_y_2:		; La RAM (RAMAD1, RAMAD2) en las paginas 1 y 2
	di			;0810
	call ram_en_1		;0811   ; la RAM en la pagina 1
	di			;0814
	ld a,(0f343h)		;0815   ; RAMAD2: el slot de la RAM de la pagina 2
slot_pagina2:		; ENASLT de A en la pagina 2 (apuntado en 0xDD03)
	ld (0dd03h),a		;0818   ; apuntado
	ld h,080h		;081b   ; pagina 2
	jp 00024h		;081d   ; BIOS ENASLT - Switches to specified slot and page definitively
ram_en_1:		; La RAM (RAMAD1) en la pagina 1
	di			;0820
	ld a,(0f342h)		;0821   ; RAMAD1: la RAM de la pagina 1
slot_pagina1:		; ENASLT de A en la pagina 1 (apuntado en 0xDD02)
	ld (0dd02h),a		;0824   ; 0xDD02 slot_pagina1 = A (el slot puesto en la pagina 1)
	ld h,040h		;0827
	jp 00024h		;0829   ; BIOS ENASLT - Switches to specified slot and page definitively
bancos_12_15:		; Bancos 12-15 en las cuatro ventanas (bancos_8_11 desde 12). Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;082c
	ld a,00ch		;082d   ; desde el banco 12
	jr L_0834		;082f
bancos_8_11:		; Bancos 8, 9, 10 y 11 en 0x4000, 0x6000, 0x8000 y 0xA000 (apuntados en 0xDD04-0xDD07) y la RAM escribible
	di			;0831
	ld a,008h		;0832   ; el primero: 8...
L_0834:
	ld (0083bh),a		;0834   ; ...escrito en el ld a,n de 0x083A
	call modo_20		;0837   ; modo 0x20 para cambiar los bancos
	ld a,000h		;083a
	ld (05000h),a		;083c   ; 0x5000: el banco de 0x4000
	ld (0dd04h),a		;083f   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	inc a			;0842
	ld (07000h),a		;0843   ; 0x7000: el de 0x6000
	ld (0dd05h),a		;0846   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	inc a			;0849
	ld (09000h),a		;084a   ; 0x9000: el de 0x8000
	ld (0dd06h),a		;084d   ; 0xDD06 banco_8000 = A (el banco del cartucho en 0x8000)
	inc a			;0850
	ld (0b000h),a		;0851   ; 0xB000: el de 0xA000
	ld (0dd07h),a		;0854   ; 0xDD07 banco_a000 = A (el banco del cartucho en 0xA000)
	jr modo_3f		;0857   ; y modo 0x3F
bancos_12_13:		; Bancos 12 y 13 en 0x4000 y 0x6000. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;0859
	ld a,00ch		;085a   ; bancos 12 y 13
	jr L_0861		;085c
bancos_14_15:		; Bancos 14 y 15 en 0x4000 y 0x6000 (el primero se escribe en el ld a,n de 0x0867)
	di			;085e
	ld a,00eh		;085f   ; bancos 14 y 15
L_0861:
	ld (00868h),a		;0861
	call modo_20		;0864
	ld a,000h		;0867
	ld (05000h),a		;0869
	ld (0dd04h),a		;086c   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	inc a			;086f
	ld (07000h),a		;0870
	ld (0dd05h),a		;0873   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	jr modo_3f		;0876
banco_4000:		; A = el banco de 0x4000
	di			;0878
	ex af,af'			;0879
	call modo_20		;087a
	ex af,af'			;087d
	ld (05000h),a		;087e
	ld (0dd04h),a		;0881   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	jr modo_3f		;0884
banco_6000:		; A = el banco de 0x6000. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;0886
	ex af,af'			;0887
	call modo_20		;0888
	ex af,af'			;088b
	ld (07000h),a		;088c
	ld (0dd05h),a		;088f   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	jr modo_3f		;0892
banco_8000:		; A = el banco de 0x8000
	di			;0894
	ex af,af'			;0895
	call modo_20		;0896
	ex af,af'			;0899
	ld (09000h),a		;089a
	ld (0dd06h),a		;089d   ; 0xDD06 banco_8000 = A (el banco del cartucho en 0x8000)
	jr modo_3f		;08a0
banco_a000:		; A = el banco de 0xA000
	di			;08a2
	ex af,af'			;08a3
	call modo_20		;08a4
	ex af,af'			;08a7
	ld (0b000h),a		;08a8
	ld (0dd07h),a		;08ab   ; 0xDD07 banco_a000 = A (el banco del cartucho en 0xA000)
	jr modo_3f		;08ae
modo_por_bit0:		; Bit 0 de A: 1 = modo 0x3F, 0 = modo 0x20. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;08b0
	rra			;08b1   ; bit 0 al acarreo
	push af			;08b2
	call nc,modo_20		;08b3   ; 0: modo 0x20
	pop af			;08b6
	call c,modo_3f		;08b7   ; 1: modo 0x3F
	ret			;08ba
modo_20:		; Modo del cartucho 0x20 (la RAM no se escribe; los registros de banco mandan); apuntado en 0xDD01
	di			;08bb
	ld a,020h		;08bc   ; modo 0x20
	jr L_08C3		;08be
modo_3f:		; Modo del cartucho 0x3F (toda la RAM se escribe); apuntado en 0xDD01
	di			;08c0
	ld a,03fh		;08c1   ; modo 0x3F
L_08C3:
	ld (0bffeh),a		;08c3
	ld (0dd01h),a		;08c6   ; 0xDD01 modo_cartucho = A (el ultimo valor puesto en el registro de modo 0xBFFE)
	ret			;08c9

; ----------------------------------------------------------------------
; =====  Disco  =====
; ----------------------------------------------------------------------
lee_sectores:		; Lee A sectores desde el BC en DE (BDOS 1Ah y 2Fh, unidad por defecto)
	push ix		;08ca
	push af			;08cc
	push bc			;08cd
	ld c,01ah		;08ce   ; DTA = DE
	call 0f37dh		;08d0   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;08d3   ; DE = el primer sector
	pop hl			;08d4   ; H = cuantos
	ld l,000h		;08d5   ; L = 0: la unidad por defecto
	ld c,02fh		;08d7   ; BDOS 2Fh: leer sectores
	call 0f37dh		;08d9   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop ix		;08dc
	ret			;08de
lee_al_cartucho:		; Lee A sectores desde el BC a la RAM del cartucho; DE = direccion virtual (bits 13-15 de D: banco 8+, IX+0 = banderas del directorio)
	ld (0c031h),bc		;08df   ; 0xC031: el sector
	ld (0c033h),a		;08e3   ; 0xC033: cuantos quedan
	ld (0c034h),de		;08e6   ; 0xC034: la direccion virtual
lee_al_cartucho_trozo:		; Un trozo: los sectores que caben en lo que queda del banco de 8 KB; repite hasta acabar
	ld a,(0c035h)		;08ea   ; bits 1-4 de la parte alta: el sitio dentro del banco...
	and 01eh		;08ed
	or 080h		;08ef   ; ...visto en 0x8000-0x9FFF
	ld h,a			;08f1
	ld l,000h		;08f2
	ld (0d680h),hl		;08f4   ; 0xD680: donde se lee
	ld a,(0c035h)		;08f7   ; A = 0xC035 destino_virtual+1 (la direccion virtual en el cartucho (lee_al_cartucho))
	rra			;08fa   ; sectores que caben hasta el final del banco: 16 - (bits 1-4)
	and 00fh		;08fb
	or 0f0h		;08fd
	neg		;08ff
	ld b,a			;0901
	ld a,(0c033h)		;0902   ; los que quedan...
	cp b			;0905   ; ...si son menos, esos
	jr c,L_0909		;0906
	ld a,b			;0908
L_0909:
	ld (0d682h),a		;0909   ; 0xD682: los de este trozo
	ld a,(0c035h)		;090c   ; bits 5-7: el banco (0x40 = el primero)...
	and 0e0h		;090f
	sub 040h		;0911
	rlca			;0913
	rlca			;0914
	rlca			;0915
	and 003h		;0916
	add a,008h		;0918   ; ...desde el 8
	bit 3,(ix+000h)		;091a   ; bit 3 de las banderas del fichero: 4 bancos mas
	jr z,L_092A		;091e
	add a,004h		;0920
	bit 5,(ix+000h)		;0922   ; bit 5: 2 mas
	jr z,L_092A		;0926
	add a,002h		;0928
L_092A:
	ld (0cc88h),a		;092a   ; 0xCC88: el banco elegido
	call banco_8000		;092d   ; en 0x8000
	ld a,(0d682h)		;0930   ; A = cuantos sectores (lee_sectores)
	ld de,(0d680h)		;0933   ; DE = donde (lee_sectores)
	ld bc,(0c031h)		;0937   ; BC = el primero (lee_sectores)
	call lee_sectores		;093b   ; lee el trozo
	ld a,(0d682h)		;093e   ; A = 0xD682 sectores_trozo (sectores del trozo que se lee (lee_al_cartucho))
	ld b,a			;0941
	ld a,(0c033h)		;0942   ; quedan menos
	sub b			;0945
	ld (0c033h),a		;0946   ; 0xC033 sectores_quedan = A (los sectores que quedan (lee_al_cartucho))
	ret z			;0949   ; acabado
	ld hl,(0c031h)		;094a   ; el sector siguiente
	ld a,b			;094d   ; A = lo que se suma a HL (suma_a_hl)
	call suma_a_hl		;094e
	ld (0c031h),hl		;0951   ; 0xC031 sector_leyendo = HL (el sector siguiente (lee_al_cartucho))
	sla b		;0954   ; la direccion virtual + 512 por sector
	ld c,000h		;0956
	ld hl,(0c034h)		;0958   ; HL = 0xC034 destino_virtual (la direccion virtual en el cartucho (lee_al_cartucho))
	add hl,bc			;095b
	ld (0c034h),hl		;095c   ; 0xC034 destino_virtual = HL (la direccion virtual en el cartucho (lee_al_cartucho))
	jp lee_al_cartucho_trozo		;095f
pide_disco:		; Espera a que este metido el disco A: lee el sector 0 y compara su "NO.n" (byte 0x1D); si no, pide el cambio
	ld hl,0d680h		;0962   ; 0xD680: el disco que se quiere
	ld (hl),a			;0965
L_0966:
	ld a,(hl)			;0966   ; 0: cualquiera
	or a			;0967
	ret z			;0968
	push hl			;0969
	ld bc,00000h		;096a   ; el sector 0...
	ld a,001h		;096d   ; A = cuantos sectores (lee_sectores)
	ld de,0d700h		;096f   ; ...en 0xD700
	call lee_sectores		;0972
	pop hl			;0975
	ld a,(0d71dh)		;0976   ; el numero del disco: "NO.1" en 0x1A-0x1D
	sub 030h		;0979
	cp (hl)			;097b   ; es el que se queria
	ret z			;097c
	push hl			;097d
	call aviso_disco		;097e   ; si no, el aviso de cambiar de disco
	pop hl			;0981
	jr L_0966		;0982
aviso_disco:		; Escribe el aviso de meter el disco (letra 0x50 + n) y espera a que se pulse un disparo
	ld a,(hl)			;0984
	add a,050h		;0985   ; la letra del numero (0x50 + disco)
	call texto_aviso_disco		;0987
L_098A:
	call lee_mandos		;098a   ; espera...
	ld a,(0c01ah)		;098d   ; ...un disparo (bits 4 y 5)
	and 030h		;0990
	jr z,L_098A		;0992
	call limpia_pagina0		;0994   ; borra la pantalla
	ret			;0997
texto_aviso_disco:		; Pone en el texto de 0x09B1 la letra A (en 0x09B8) y lo escribe en una ventana
	ld (009b8h),a		;0998   ; la letra, dentro del texto
	ld hl,03c42h		;099b   ; la ventana: posicion...
	ld bc,0881ch		;099e   ; ...tamano
	ld de,00302h		;09a1
	call ventana		;09a4   ; el marco
	ld hl,009b1h		;09a7   ; el texto del aviso
	ld bc,00102h		;09aa
	call cadena		;09ad
	ret			;09b0

; ----------------------------------------------------------------------
; DATOS texto_aviso: El aviso de meter el disco: cadena para escribe_cadena
;   (posicion y letras; la letra del numero se escribe en 0x09B8)
;   0x09b1..0x09d2  (33 bytes)
DATA_texto_aviso:
	defb 040h,046h,0bdh,0fch,0dah,0b7h,0b2h,051h,0a0h,0b8h,0e1h,0beh,07fh,086h,07bh,083h	; 09b1  @F.....Q......{.
	defb 0fch,07eh,075h,000h,058h,052h,069h,06eh,06ch,061h,0feh,06ch,069h,05ah,05ch,05eh	; 09c1  .~u.XRinla.liZ\^
	defb 0ffh	; 09d1

; ======================================================================
; CODIGO 0x09d2..0x0bb9  (487 bytes)
; ======================================================================


espera_256_ganchos:		; Llama 256 veces al gancho H.TIMI (0xFD9F): lo que la interrupcion haria en 256 cuadros
	ld b,000h		;09d2   ; 256 veces
L_09D4:
	push bc			;09d4   ; un cuadro de H.TIMI...
	call 0fd9fh		;09d5   ; ...a mano
	pop bc			;09d8
	djnz L_09D4		;09d9   ; 256 veces
	ret			;09db
lee_480:		; Lee 16 sectores desde 0x480 al banco 11 del cartucho (0x8000)
	call dta_banco_11		;09dc   ; DTA en el banco 11 (0x8000)
	ld hl,01000h		;09df   ; H = 16 sectores
	ld de,00480h		;09e2   ; desde 0x480
	ld c,02fh		;09e5   ; BDOS 2Fh: leer
	call 0f37dh		;09e7   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call ram_en_1_y_2		;09ea   ; la RAM otra vez
	ret			;09ed
lee_470:		; Lee 16 sectores desde 0x470 al banco 11, con la interrupcion parada (0x38 = ret)
	di			;09ee
	ld a,0c9h		;09ef   ; 0x38 = ret mientras se lee
	ld (00038h),a		;09f1   ; ...mientras se usa el disco
	call dta_banco_11		;09f4
	ld hl,01000h		;09f7   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,00470h		;09fa   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,02fh		;09fd   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;09ff   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call ram_en_1_y_2		;0a02
	di			;0a05
	ld a,0c3h		;0a06   ; 0x38 = jp otra vez
	ld (00038h),a		;0a08
	ei			;0a0b
	ret			;0a0c
lee_130:		; Lee 16 sectores desde 0x130 al banco 11
	call dta_banco_11		;0a0d   ; DTA en el banco 11
	ld hl,01000h		;0a10   ; H = 16 sectores
	ld de,00130h		;0a13   ; desde 0x130
	ld c,02fh		;0a16   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;0a18   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call ram_en_1_y_2		;0a1b   ; la RAM otra vez
	ret			;0a1e
dta_banco_11:		; El cartucho en la pagina 2 con el banco 11 en 0x8000, y el DTA ahi
	call cartucho_en_2		;0a1f   ; el cartucho en la pagina 2
	ld a,00bh		;0a22   ; banco 11...
	call banco_8000		;0a24   ; ...en 0x8000
	ld de,08000h		;0a27   ; DTA = 0x8000
	ld c,01ah		;0a2a   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;0a2c   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ret			;0a2f

; ----------------------------------------------------------------------
; =====  Graficos comprimidos a la VRAM (formato de 0x80 + tipo)  =====
; ----------------------------------------------------------------------
descomprime_vram:		; Graficos desde HL a la VRAM: 0x80, tipo (0, 1 o 2), cabecera con el destino y los datos (RLE o en bruto)
	ld a,(hl)			;0a30   ; tiene que empezar por 0x80
	cp 080h		;0a31
	ret nz			;0a33
	inc hl			;0a34
	ld a,(hl)			;0a35   ; el tipo
	inc hl			;0a36
	cp 001h		;0a37   ; 1: RLE con cabecera larga
	jr z,rle_cabecera_8		;0a39
	cp 002h		;0a3b   ; 2: en bruto
	jr z,en_bruto		;0a3d
	call lee_cabecera		;0a3f   ; tipo 0: la cabecera (destino y modo)
	push af			;0a42
	call salta_32		;0a43   ; HL + 32: los datos
	pop af			;0a46
	and a			;0a47   ; modo 0: RLE seguido
	jr z,rle_desde_aqui		;0a48
	call punto_a_vram		;0a4a   ; modo distinto: RLE por filas (A / 2 bytes por fila)
	srl a		;0a4d
	call rle_filas		;0a4f
	jr vram_baja		;0a52
rle_desde_aqui:		; RLE a la VRAM desde el destino de la cabecera
	call punto_a_vram		;0a54   ; la direccion del punto
	call rle		;0a57   ; el RLE
	jr vram_baja		;0a5a   ; y la VRAM baja otra vez
en_bruto:		; Tipo 2: copia sin comprimir; el largo es (HL+3) * 128
	push hl			;0a5c
	call lee_cabecera		;0a5d
	call salta_8		;0a60
	call punto_a_vram		;0a63
	ex de,hl			;0a66
	exx			;0a67
	pop hl			;0a68
	inc hl			;0a69
	inc hl			;0a6a
	inc hl			;0a6b
	ld b,(hl)			;0a6c   ; las filas...
	ld c,000h		;0a6d   ; BC = cuantos bytes (ram_a_vram)
	srl b		;0a6f   ; ...por 128 bytes
	rr c		;0a71
	push bc			;0a73
	exx			;0a74
	pop bc			;0a75
	call ram_a_vram		;0a76   ; a la VRAM tal cual
	jr vram_baja		;0a79
rle_cabecera_8:		; Tipo 1: cabecera, 8 bytes mas y RLE
	call lee_cabecera		;0a7b   ; la cabecera
	call salta_8		;0a7e   ; 8 bytes mas
	jr rle_desde_aqui		;0a81
lee_cabecera:		; DE = el destino (D = x, E = y), 0xFAF6 = la pagina de 32 KB de la VRAM, A = el modo; HL a lo siguiente
	ld e,(hl)			;0a83
	inc hl			;0a84
	ld d,(hl)			;0a85
	inc hl			;0a86
	ld a,(hl)			;0a87   ; la pagina de la VRAM (bits 15-16)
	ld (0faf6h),a		;0a88   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	inc hl			;0a8b
	inc hl			;0a8c
	ld a,(hl)			;0a8d   ; el modo
	inc hl			;0a8e
	inc hl			;0a8f
	ret			;0a90
vram_baja:		; 0xFAF6 = 0: los primeros 64 KB de la VRAM
	xor a			;0a91
	ld (0faf6h),a		;0a92   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ret			;0a95
punto_a_vram:		; HL = la direccion de SCREEN 5/7 del punto (x = D, y = E, 0xFAF6 = bit 8 de y): (y * 256 + x) / 2
	push af			;0a96
	ex de,hl			;0a97   ; HL = (x, y)
	ld b,l			;0a98   ; H <-> L: y arriba, x abajo
	ld l,h			;0a99
	ld h,b			;0a9a
	ld a,(0faf6h)		;0a9b   ; A = 0xFAF6 vram_banco (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	rra			;0a9e   ; el bit 8 de y al acarreo...
	rr h		;0a9f   ; ...y todo un bit a la derecha: (y * 256 + x) / 2
	rr l		;0aa1
	pop af			;0aa3
	ret			;0aa4
salta_32:		; HL + 32
	push de			;0aa5   ; DE se guarda
	ld de,00020h		;0aa6   ; 32 bytes
	add hl,de			;0aa9
	pop de			;0aaa
	ret			;0aab
salta_8:		; HL + 8
	push de			;0aac   ; DE se guarda
	ld de,00008h		;0aad   ; 8 bytes
	add hl,de			;0ab0
	pop de			;0ab1
	ret			;0ab2
rle_otro_sitio:		; 0x80 en el RLE: la palabra siguiente es el nuevo destino
	ex de,hl			;0ab3
	ld e,(hl)			;0ab4   ; el nuevo destino
	inc hl			;0ab5
	ld d,(hl)			;0ab6
	inc hl			;0ab7
	ex de,hl			;0ab8   ; HL = el destino, DE = los datos
rle:		; RLE a la VRAM HL desde DE: 0 fin; 0x01-0x7F el byte siguiente n veces; 0x81-0xFF (n & 0x7F) bytes tal cual; 0x80 + palabra = otro destino
	call vram_dir_escribe		;0ab9
	exx			;0abc
	ld a,(00007h)		;0abd   ; el puerto de datos del VDP, en el C de los registros alternos
	ld c,a			;0ac0
	exx			;0ac1
L_0AC2:
	ld a,(de)			;0ac2   ; el byte de control
	inc de			;0ac3
	and a			;0ac4
	ret z			;0ac5   ; 0: fin
	ld b,a			;0ac6
	and 07fh		;0ac7   ; sin el bit 7...
	cp b			;0ac9
	jr z,L_0ADA		;0aca   ; ...sin el bit 7: repetir
	and a			;0acc   ; 0x80: otro destino
	jr z,rle_otro_sitio		;0acd
	ld b,a			;0acf
L_0AD0:
	ld a,(de)			;0ad0   ; n bytes tal cual
	inc de			;0ad1
	exx			;0ad2
	out (c),a		;0ad3
	exx			;0ad5
	djnz L_0AD0		;0ad6
	jr L_0AC2		;0ad8
L_0ADA:
	ld a,(de)			;0ada   ; el byte que se repite...
	inc de			;0adb
L_0ADC:
	exx			;0adc   ; ...n veces
	out (c),a		;0add
	exx			;0adf
	djnz L_0ADC		;0ae0
	jr L_0AC2		;0ae2
rle_filas_otro:		; Como rle_otro_sitio para rle_filas: palabra y ancho
	ex de,hl			;0ae4
	ld e,(hl)			;0ae5   ; el nuevo destino
	inc hl			;0ae6
	ld d,(hl)			;0ae7
	inc hl			;0ae8
	ld a,(hl)			;0ae9   ; y el ancho
	inc hl			;0aea
	ex de,hl			;0aeb   ; HL = el destino
rle_filas:		; RLE a la VRAM en un rectangulo de A bytes de ancho (al llenar una fila baja 128 bytes)
	ex af,af'			;0aec
	call vram_dir_escribe		;0aed
	exx			;0af0
	ld a,(00007h)		;0af1
	ld c,a			;0af4
	exx			;0af5
	ex af,af'			;0af6
	ld c,a			;0af7   ; C = el ancho: bytes que quedan en la fila
	ex af,af'			;0af8
L_0AF9:
	ld a,(de)			;0af9
	inc de			;0afa
	and a			;0afb
	ret z			;0afc   ; 0: fin
	ld b,a			;0afd
	and 07fh		;0afe
	cp b			;0b00
	jr z,L_0B14		;0b01
	and a			;0b03
	jr z,L_0B21		;0b04   ; 0x80: otro destino y otro ancho
	ld b,a			;0b06
L_0B07:
	ld a,(de)			;0b07   ; n bytes tal cual
	inc de			;0b08
	exx			;0b09
	out (c),a		;0b0a
	exx			;0b0c
	call siguiente_byte_fila		;0b0d
	djnz L_0B07		;0b10
	jr L_0AF9		;0b12
L_0B14:
	ld a,(de)			;0b14   ; n veces el siguiente
	inc de			;0b15
L_0B16:
	exx			;0b16   ; el byte que se repite...
	out (c),a		;0b17
	exx			;0b19
	call siguiente_byte_fila		;0b1a   ; ...contando la fila
	djnz L_0B16		;0b1d   ; n veces
	jr L_0AF9		;0b1f
L_0B21:
	ex af,af'			;0b21   ; el ancho a A'
	jr rle_filas_otro		;0b22
siguiente_byte_fila:		; Un byte menos en la fila; al acabarla, HL + 128 (la fila de abajo) y el ancho otra vez
	dec c			;0b24
	ret nz			;0b25
	ld c,a			;0b26
	ld a,080h		;0b27   ; 128 bytes: una linea de SCREEN 5
	add a,l			;0b29
	ld l,a			;0b2a
	jr nc,L_0B2E		;0b2b
	inc h			;0b2d
L_0B2E:
	call vram_dir_escribe		;0b2e   ; la fila de abajo
	ld a,c			;0b31   ; el ancho guardado otra vez en C
	ex af,af'			;0b32
	ld c,a			;0b33
	ex af,af'			;0b34
	ret			;0b35
cadena_pagina3:		; escribe_cadena_hmmc en la pagina 3. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld a,003h		;0b36   ; pagina 3
	jr L_0B3F		;0b38
cadena_pagina2:		; escribe_cadena_hmmc en la pagina 2. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld a,002h		;0b3a   ; pagina 2
	jr L_0B3F		;0b3c
cadena_pagina0:		; escribe_cadena_hmmc en la pagina 0. Ningun call ni jp la nombra (buscado en todos los modulos)
	xor a			;0b3e   ; pagina 0
L_0B3F:
	ld (0d700h),a		;0b3f   ; 0xD700: la pagina donde se pinta
L_0B42:
	ld e,(hl)			;0b42   ; la posicion: E = x, D = y
	inc hl			;0b43
	ld d,(hl)			;0b44
	inc hl			;0b45
L_0B46:
	ld a,(hl)			;0b46
	inc hl			;0b47
	cp 0ffh		;0b48   ; 0xFF: orden
	jr nz,L_0B54		;0b4a
	ld a,(hl)			;0b4c   ; 0xFF 0x00: fin
	inc hl			;0b4d
	and a			;0b4e
	ret z			;0b4f
	dec a			;0b50   ; 0xFF 0x01: otra posicion
	jr z,L_0B42		;0b51
	ret			;0b53
L_0B54:
	ld c,001h		;0b54   ; una letra con tinta 1
	call letra_hmmc		;0b56
	jr L_0B46		;0b59
letra_hmmc_a:		; Una letra en la pagina 0 (A en A'). Ningun call ni jp la nombra (buscado en todos los modulos)
	ex af,af'			;0b5b
	xor a			;0b5c
	ld (0d700h),a		;0b5d   ; 0xD700 bufer_sector = A (el sector leido para comprobar el disco (sector 0, "NO.n" en +0x1A))
	ex af,af'			;0b60
letra_hmmc:		; La letra A de la fuente de 0x7000 pasada a 4 bits y llevada con HMMC a (E, D) de la pagina 0xD700; avanza el cursor
	push hl			;0b61
	push de			;0b62
	ld l,a			;0b63   ; A * 8...
	ld h,000h		;0b64
	add hl,hl			;0b66
	add hl,hl			;0b67
	add hl,hl			;0b68
	ld de,07000h		;0b69   ; ...en la fuente de la RAM
	add hl,de			;0b6c
	call letra_a_4bits		;0b6d   ; a 4 bits en 0xCC90
	pop de			;0b70
	push de			;0b71
	ld hl,0cc90h		;0b72   ; HL = los bytes (hmmc)
	ld bc,00808h		;0b75   ; 8 x 8 puntos
	ld a,(0d700h)		;0b78   ; A = la pagina (hmmc)
	call hmmc		;0b7b   ; HMMC
	pop de			;0b7e
	call siguiente_letra		;0b7f   ; x + 8
	pop hl			;0b82
	ret			;0b83
compara_hl_de:		; Z si HL = DE (A = L - E)
	ld a,h			;0b84   ; las partes altas
	sub d			;0b85
	ret nz			;0b86   ; distintas: NZ
	ld a,l			;0b87   ; las bajas
	sub e			;0b88
	ret			;0b89
copia_bloque:		; Copia el bloque de 8 x 8 numero A a (D, E) con HMMM
	push bc			;0b8a
	push hl			;0b8b
	push de			;0b8c
	call bloque_a_punto		;0b8d
	ld bc,00808h		;0b90   ; 8 x 8 puntos
	call copia_hmmm		;0b93
	pop de			;0b96
	pop hl			;0b97
	pop bc			;0b98
	ret			;0b99
bloque_a_punto:		; HL = el punto de la VRAM del bloque A: x = (A y 0x1F) * 8, y = (A y 0xE0) / 4, mas el desplazamiento de la tabla 0x0BB9 segun 0xC802
	push de			;0b9a
	ld b,a			;0b9b   ; el bloque
	and 01fh		;0b9c   ; columna: 32 bloques por fila...
	add a,a			;0b9e   ; ...por 8 puntos
	add a,a			;0b9f
	add a,a			;0ba0
	ld h,a			;0ba1   ; H = la x
	ld a,b			;0ba2
	and 0e0h		;0ba3   ; fila: los 3 bits altos * 8
	rrca			;0ba5
	rrca			;0ba6
	ld l,a			;0ba7   ; L = la y
	ld a,(0c802h)		;0ba8   ; 0xC802: cual de las hojas de bloques
	ex de,hl			;0bab
	ld hl,00bb9h		;0bac   ; la tabla de hojas
	call palabra_de_tabla		;0baf
	ld a,l			;0bb2   ; + el desplazamiento de la hoja
	add a,e			;0bb3
	ld e,a			;0bb4
	ld a,h			;0bb5
	ex de,hl			;0bb6
	pop de			;0bb7
	ret			;0bb8

; ----------------------------------------------------------------------
; DATOS hojas_bloques: Donde empieza cada hoja de bloques de 8 x 8 en la VRAM
;   (5 palabras: x, y; bloque_a_punto con 0xC802)
;   0x0bb9..0x0bc3  (10 bytes)
DATA_hojas_bloques:
	defw 003c8h,007c8h,003c0h,00360h,00390h	; 0bb9

; ======================================================================
; CODIGO 0x0bc3..0x0eb7  (756 bytes)
; ======================================================================


fundido_empieza:		; 0xC901 = 12 cuadros por paso, paso 0
	ld hl,0000ch		;0bc3
	ld (0c901h),hl		;0bc6   ; 0xC901 fundido_paso = HL (cuadros por paso (12) y paso del fundido de paleta_tope)
	ret			;0bc9
fundido_a_negro:		; Cada 12 llamadas un paso: la paleta HL con cada componente como mucho 7 - paso
	ex de,hl			;0bca
	ld hl,0c901h		;0bcb   ; HL apunta a 0xC901 fundido_paso (cuadros por paso (12) y paso del fundido de paleta_tope)
	dec (hl)			;0bce   ; cuenta de 12
	ret nz			;0bcf
	ld (hl),00ch		;0bd0
	inc hl			;0bd2
	inc (hl)			;0bd3   ; el paso siguiente
	ld a,(hl)			;0bd4
	cp 008h		;0bd5   ; a los 8 pasos, acabado (acarreo a 0)
	ret nc			;0bd7
	neg		;0bd8   ; el tope: 7 - paso
	add a,007h		;0bda
	jr paleta_tope		;0bdc
fundido_desde_negro:		; Cada 12 llamadas un paso: la paleta HL con cada componente como mucho el paso
	ex de,hl			;0bde
	ld hl,0c901h		;0bdf   ; HL apunta a 0xC901 fundido_paso (cuadros por paso (12) y paso del fundido de paleta_tope)
	dec (hl)			;0be2
	ret nz			;0be3
	ld (hl),00ch		;0be4
	inc hl			;0be6
	inc (hl)			;0be7
	jr nz,L_0BEB		;0be8
	dec (hl)			;0bea
L_0BEB:
	ld a,(hl)			;0beb   ; el paso
	cp 008h		;0bec   ; a los 8: acabado
	ret nc			;0bee
paleta_tope:		; La lista de colores HL (numero, RB, G hasta 0xFF) con cada componente como mucho C
	ld c,a			;0bef   ; C = el tope
	ex de,hl			;0bf0   ; HL = la lista
L_0BF1:
	ld a,(hl)			;0bf1
	ld b,a			;0bf2   ; B = el numero de color
	inc a			;0bf3   ; 0xFF: fin
	ret z			;0bf4
	inc hl			;0bf5   ; rojo y azul
	ld a,(hl)			;0bf6   ; el rojo (nibble alto)...
	rra			;0bf7
	rra			;0bf8
	rra			;0bf9
	rra			;0bfa
	call con_tope		;0bfb   ; ...con tope
	add a,a			;0bfe   ; el rojo, otra vez arriba
	add a,a			;0bff
	add a,a			;0c00
	add a,a			;0c01
	ld d,a			;0c02   ; D = rojo con tope
	ld a,(hl)			;0c03   ; el azul
	call con_tope		;0c04
	or d			;0c07   ; con el azul
	ld d,a			;0c08
	inc hl			;0c09
	ld a,(hl)			;0c0a   ; el verde
	call con_tope		;0c0b
	ld e,a			;0c0e   ; E = verde con tope
	ld a,b			;0c0f   ; el numero de color
	call paleta_color		;0c10   ; al color B
	inc hl			;0c13   ; el siguiente
	jr L_0BF1		;0c14
con_tope:		; A = el nibble bajo de A, como mucho C
	and 00fh		;0c16   ; el nibble
	cp c			;0c18   ; menor que el tope: ese
	ret c			;0c19
	ld a,c			;0c1a   ; si no, el tope
	ret			;0c1b
paleta_negra:		; Los 16 colores a negro
	xor a			;0c1c   ; color = 0, 0
	ld e,a			;0c1d
	ld d,a			;0c1e
	ld c,a			;0c1f
	ld b,010h		;0c20   ; 16 colores
L_0C22:
	ld a,c			;0c22   ; el color C
	call paleta_color		;0c23
	inc c			;0c26   ; el siguiente
	djnz L_0C22		;0c27
	ret			;0c29
relleno_vram_0:		; vram_relleno desde 0x0000... Ningun call ni jp la nombra (buscado en todos los modulos)
	ld e,000h		;0c2a   ; desde la VRAM 0
	ld d,e			;0c2c
	ld c,002h		;0c2d   ; 0x0E02 bytes
	ld b,00eh		;0c2f
	jr L_0C22		;0c31
vram_relleno:		; Llena BC bytes de la VRAM desde HL con A
	push de			;0c33   ; DE se guarda
	push af			;0c34
	call vram_dir_escribe		;0c35   ; la direccion de escritura
	ld d,c			;0c38   ; D = bytes de la ultima vuelta (C)
	ld a,c			;0c39
	or a			;0c3a   ; C = 0: B vueltas enteras
	jr z,L_0C3E		;0c3b
	inc b			;0c3d   ; si no, una mas
L_0C3E:
	ld a,(00007h)		;0c3e   ; el puerto de datos del VDP
	ld c,a			;0c41
	pop af			;0c42   ; el byte
L_0C43:
	out (c),a		;0c43   ; el byte a la VRAM
	dec d			;0c45   ; una vuelta de D bytes (0 = 256)
	jr nz,L_0C43		;0c46
	djnz L_0C43		;0c48   ; B vueltas
	pop de			;0c4a
	ret			;0c4b
cuenta_c807:		; Baja la palabra 0xC807; Z cuando llega a cero. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld hl,(0c807h)		;0c4c   ; HL = 0xC807 cuenta_c807 (cuenta de 16 bits que baja (cuenta_c807))
	dec hl			;0c4f   ; un cuadro menos
	ld (0c807h),hl		;0c50   ; 0xC807 cuenta_c807 = HL (cuenta de 16 bits que baja (cuenta_c807))
	ld a,l			;0c53   ; Z si llego a cero
	or h			;0c54
	ret			;0c55
estado_a_cero:		; Estado del titulo (0xC800) a 1 y subestado (0xC801) a 0
	ld a,000h		;0c56
	ld (0c800h),a		;0c58   ; 0xC800 estado = A (estado del titulo)
estado_siguiente:		; 0xC800 + 1, subestado 0xC801 = 0 y 0xC804 = 0
	ld hl,0c800h		;0c5b   ; HL apunta a 0xC800 estado (estado del titulo)
	inc (hl)			;0c5e
	inc l			;0c5f
	xor a			;0c60
	ld (hl),a			;0c61
	ld (0c804h),a		;0c62   ; 0xC804 paso_estado = A (contador del estado)
	ret			;0c65
subestado_siguiente:		; 0xC801 + 1 y 0xC804 = 0
	ld hl,0c801h		;0c66   ; HL apunta a 0xC801 subestado (subestado del titulo)
	inc (hl)			;0c69
	xor a			;0c6a
	ld (0c804h),a		;0c6b   ; 0xC804 paso_estado = A (contador del estado)
	ret			;0c6e

; ----------------------------------------------------------------------
; =====  Buscar el cartucho de sonido (con RAM en los bancos 8-15)  =====
; ----------------------------------------------------------------------
busca_cartucho:		; Prueba los 4 slots (y sus subslots si estan expandidos): el que tenga RAM en los bancos 8-15 queda en 0xDD00 (0xFF si ninguno)
	ld bc,00400h		;0c6f
	ld hl,0fcc1h		;0c72   ; EXPTBL: bit 7 = slot expandido
L_0C75:
	push bc			;0c75
	push hl			;0c76
	ld a,(hl)			;0c77
	bit 7,a		;0c78
	jr nz,L_0C82		;0c7a
	ld a,c			;0c7c   ; slot sin expandir: se prueba tal cual
	call prueba_slot		;0c7d
	jr L_0C85		;0c80
L_0C82:
	call prueba_subslots		;0c82   ; expandido: sus 4 subslots
L_0C85:
	pop hl			;0c85
	pop bc			;0c86
	ret c			;0c87   ; acarreo: encontrado
	inc hl			;0c88
	inc c			;0c89
	djnz L_0C75		;0c8a
	ld a,0ffh		;0c8c   ; ninguno: 0xDD00 = 0xFF
	ld (0dd00h),a		;0c8e   ; 0xDD00 slot_cartucho = A (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	ret			;0c91
prueba_subslots:		; Prueba los 4 subslots del slot C (0x80 + slot + 4 * subslot)
	and 080h		;0c92   ; el bit de expandido...
	or c			;0c94   ; ...con el slot
	ld b,004h		;0c95   ; 4 subslots
L_0C97:
	push bc			;0c97   ; los subslots que quedan
	call prueba_slot		;0c98   ; prueba el subslot A
	pop bc			;0c9b
	ret c			;0c9c   ; acarreo: este es
	add a,004h		;0c9d   ; el subslot siguiente (bits 2-3)
	djnz L_0C97		;0c9f
	ret			;0ca1
prueba_slot:		; Pone el slot A en la pagina 2 y mira si es el cartucho; acarreo = si; deja la RAM otra vez
	ld (0dd00h),a		;0ca2   ; 0xDD00 slot_cartucho = A (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	call prueba_ram		;0ca5
	push af			;0ca8
	ld a,(0f342h)		;0ca9   ; la RAM otra vez en la pagina 2
	ld h,080h		;0cac
	call 00024h		;0cae   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop af			;0cb1
	jr nc,L_0CB9		;0cb2
	ld a,(0dd00h)		;0cb4   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	scf			;0cb7
	ret			;0cb8
L_0CB9:
	ld a,(0dd00h)		;0cb9   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	and a			;0cbc
	ret			;0cbd
prueba_ram:		; Escribe una marca en los bancos 8-15 y mira si se lee (acarreo = RAM en los 8)
	ld h,080h		;0cbe   ; el slot A en la pagina 2
	call 00024h		;0cc0   ; BIOS ENASLT - Switches to specified slot and page definitively
	call pon_marcas		;0cc3   ; una marca en cada banco 8-15
	call mira_marcas		;0cc6   ; y mira si estan
	ret			;0cc9
mira_marcas:		; Modo 0x20 y banco a banco (8-15) en 0x8000: cada uno tiene que tener su numero en 0x9000-0x9003
	ld a,020h		;0cca
	ld (0bffeh),a		;0ccc
	ld bc,00808h		;0ccf   ; 8 bancos desde el 8
L_0CD2:
	ld a,c			;0cd2
	ld (09000h),a		;0cd3   ; el banco C en 0x8000
	call mira_marca		;0cd6
	ret nc			;0cd9
	inc c			;0cda
	djnz L_0CD2		;0cdb
	scf			;0cdd
	ret			;0cde
mira_marca:		; Acarreo si 0x9000/0x9001 (o 0x9002/0x9003) son los dos el numero del banco
	ld hl,(09000h)		;0cdf   ; los dos primeros bytes del banco
	call L_0CE9		;0ce2   ; son la marca?
	ret nc			;0ce5
	ld hl,(09002h)		;0ce6   ; si no, los dos siguientes
L_0CE9:
	ld a,l			;0ce9   ; los dos bytes iguales...
	cp h			;0cea
	jr nz,L_0CF2		;0ceb
	cp c			;0ced   ; ...y los dos el numero del banco
	jr nz,L_0CF2		;0cee
	scf			;0cf0   ; acarreo: la marca esta
	ret			;0cf1
L_0CF2:
	and a			;0cf2   ; sin acarreo: no esta
	ret			;0cf3
pon_marcas:		; Escribe en 0x9000-0x9003 de cada banco 8-15 su propio numero
	ld bc,00808h		;0cf4   ; 8 bancos desde el 8
L_0CF7:
	push bc			;0cf7   ; el banco C en 0x8000, escribible
	call banco_c_en_8000		;0cf8
	ld l,c			;0cfb   ; HL = el numero del banco en los dos bytes
	ld h,c			;0cfc
	ld (09000h),hl		;0cfd   ; la marca en 0x9000-0x9003
	ld (09002h),hl		;0d00
	pop bc			;0d03
	inc c			;0d04   ; el banco siguiente
	djnz L_0CF7		;0d05   ; 8 bancos
	ld a,020h		;0d07   ; al acabar, modo 0x20
	ld (0bffeh),a		;0d09
	ret			;0d0c
banco_c_en_8000:		; El banco C en 0x8000 (modo 0x20 para cambiarlo) y la RAM escribible (0x3F)
	ld a,020h		;0d0d   ; modo 0x20: los registros de banco mandan
	ld (0bffeh),a		;0d0f
	ld a,c			;0d12
	ld (09000h),a		;0d13   ; el banco C en 0x8000
	ld a,03fh		;0d16   ; y la RAM escribible otra vez
	ld (0bffeh),a		;0d18
	ret			;0d1b
fundido_a_blanco:		; fundido_salida con 0xC219 = 2: hacia blanco. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld b,002h		;0d1c   ; modo 2: hacia blanco
	jr L_0D22		;0d1e

; ----------------------------------------------------------------------
; =====  Fundidos sobre la copia de la paleta (0xC343, 16 colores x 2 bytes)  =====
; ----------------------------------------------------------------------
fundido_salida:		; Oscurece la copia de la paleta en 8 pasos de A cuadros (0xC219 = 1: restar)
	ld b,001h		;0d20   ; modo 1: oscurecer
L_0D22:
	ld c,a			;0d22
	ld a,(0c219h)		;0d23   ; 0xC219: un fundido en marcha
	and a			;0d26
	ret nz			;0d27
	ld a,b			;0d28
	ld (0c219h),a		;0d29   ; 1: oscurecer
	ld a,c			;0d2c
	ld (0c90fh),a		;0d2d   ; 0xC90F: cuadros por paso
	ld hl,0c343h		;0d30   ; la copia de la paleta
	xor a			;0d33
L_0D34:
	push af			;0d34
	push hl			;0d35
	call aplica_fundido		;0d36   ; aplica el paso A
	ld a,(0c90fh)		;0d39   ; A = cuadros que se espera (espera_n)
	call espera_n		;0d3c
	pop hl			;0d3f
	pop af			;0d40
	inc a			;0d41
	cp 008h		;0d42   ; 8 pasos
	jr c,L_0D34		;0d44
fundido_acaba:		; 0xC219 = 0: sin fundido
	xor a			;0d46
	ld (0c219h),a		;0d47   ; 0xC219 fundido = A (0 sin fundido, 1 oscurecer, 2 aclarar)
	ret			;0d4a
fundido_desde_blanco:		; Desde blanco a la paleta en 8 pasos de A cuadros (0xC219 = 2: sumar)
	ld b,002h		;0d4b   ; modo 2: desde blanco
	jr L_0D51		;0d4d
fundido_entrada:		; Desde negro a la paleta en 8 pasos de A cuadros (0xC219 = 1)
	ld b,001h		;0d4f   ; modo 1: desde negro
L_0D51:
	ld c,a			;0d51
	ld a,(0c219h)		;0d52   ; A = 0xC219 fundido (0 sin fundido, 1 oscurecer, 2 aclarar)
	and a			;0d55
	ret nz			;0d56
	ld a,b			;0d57
	ld (0c219h),a		;0d58   ; 0xC219 fundido = A (0 sin fundido, 1 oscurecer, 2 aclarar)
	ld a,c			;0d5b
	ld (0c90fh),a		;0d5c   ; 0xC90F fundido_cuadros = A (cuadros por paso del fundido)
	ld hl,0c343h		;0d5f   ; HL apunta a 0xC343 copia_paleta (copia de la paleta (16 colores x 2 bytes) que usan los fundidos)
	xor a			;0d62
L_0D63:
	push af			;0d63
	push hl			;0d64
	sub 007h		;0d65   ; paso 7 - n: cada vez menos
	neg		;0d67
	call aplica_fundido		;0d69
	ld a,(0c90fh)		;0d6c   ; A = cuadros que se espera (espera_n)
	call espera_n		;0d6f
	pop hl			;0d72
	pop af			;0d73
	inc a			;0d74
	cp 008h		;0d75
	jr c,L_0D63		;0d77
	jr fundido_acaba		;0d79
aplica_fundido:		; Copia los 32 bytes de la paleta HL a 0xD680, aplica el paso A a cada componente y la pone
	ld de,0d680h		;0d7b   ; DE apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld bc,00020h		;0d7e
	ldir		;0d81
	ld d,a			;0d83   ; D = el paso
	ld hl,0d680h		;0d84   ; HL apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld b,020h		;0d87
L_0D89:
	call fundido_byte		;0d89   ; los dos nibbles de cada byte
	inc hl			;0d8c
	djnz L_0D89		;0d8d
	ld hl,0d680h		;0d8f   ; HL apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	jp paleta_16		;0d92   ; a la paleta del VDP
fundido_byte:		; Aplica el paso D a los dos nibbles del byte (HL)
	ld a,(hl)			;0d95   ; el nibble alto...
	rra			;0d96
	rra			;0d97
	rra			;0d98
	rra			;0d99
	call fundido_nibble		;0d9a   ; ...con el paso
	add a,a			;0d9d   ; otra vez arriba
	add a,a			;0d9e
	add a,a			;0d9f
	add a,a			;0da0
	ld c,a			;0da1
	ld a,(hl)			;0da2   ; el nibble bajo...
	call fundido_nibble		;0da3   ; ...con el paso
	or c			;0da6   ; los dos juntos
	ld (hl),a			;0da7
	ret			;0da8
fundido_nibble:		; 0xC219 = 1: A - D (no baja de 0); 2: A + D (no pasa de 7)
	ex af,af'			;0da9
	ld e,007h		;0daa   ; 7: el maximo de una componente
	ld a,(0c219h)		;0dac   ; A = 0xC219 fundido (0 sin fundido, 1 oscurecer, 2 aclarar)
	dec a			;0daf
	jr nz,L_0DB8		;0db0
	ex af,af'			;0db2
	and e			;0db3
	sub d			;0db4   ; restar
	ret nc			;0db5
	xor a			;0db6
	ret			;0db7
L_0DB8:
	ex af,af'			;0db8
	and e			;0db9
	add a,d			;0dba   ; sumar
	cp e			;0dbb
	ret c			;0dbc
	ld a,e			;0dbd
	ret			;0dbe
fundido_color_blanco:		; fundido_color con 0xC219 = 2 (desde blanco). Ningun call ni jp la nombra (buscado en todos los modulos)
	ld b,002h		;0dbf   ; modo 2
	jr L_0DC5		;0dc1
fundido_color:		; Desde negro al color C = DE en 8 pasos de A cuadros
	ld b,001h		;0dc3   ; modo 1
L_0DC5:
	ld h,a			;0dc5
	ld a,(0c219h)		;0dc6   ; A = 0xC219 fundido (0 sin fundido, 1 oscurecer, 2 aclarar)
	and a			;0dc9
	ret nz			;0dca
	ld a,b			;0dcb
	ld (0c219h),a		;0dcc   ; 0xC219 fundido = A (0 sin fundido, 1 oscurecer, 2 aclarar)
	ld a,h			;0dcf
	ld (0c90fh),a		;0dd0   ; cuadros por paso
	ld a,c			;0dd3
	ld (0c91ah),a		;0dd4   ; 0xC91A: el color
	ld (0c91bh),de		;0dd7   ; 0xC91B: su valor
	xor a			;0ddb
L_0DDC:
	push af			;0ddc
	sub 007h		;0ddd
	neg		;0ddf
	ld d,a			;0de1
	ld hl,(0c91bh)		;0de2   ; HL = 0xC91B fundido_color_v (el valor de ese color)
	ld (0d680h),hl		;0de5   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld hl,0d680h		;0de8   ; HL apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	call fundido_byte		;0deb   ; rojo y azul
	ld hl,0d681h		;0dee
	call fundido_byte		;0df1   ; verde
	ld a,(0c91ah)		;0df4   ; A = el color (paleta_color)
	ld de,(0d680h)		;0df7   ; DE = 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	call paleta_color		;0dfb   ; al VDP
	ld a,(0c90fh)		;0dfe   ; A = cuadros que se espera (espera_n)
	call espera_n		;0e01
	pop af			;0e04
	inc a			;0e05
	cp 008h		;0e06
	jr c,L_0DDC		;0e08
	jp fundido_acaba		;0e0a
L_0E0D:
	ld b,002h		;0e0d   ; modo 2
	jr L_0E13		;0e0f
L_0E11:
	ld b,001h		;0e11   ; modo 1
L_0E13:
	ld h,a			;0e13
	ld a,(0c219h)		;0e14   ; A = 0xC219 fundido (0 sin fundido, 1 oscurecer, 2 aclarar)
	and a			;0e17
	ret nz			;0e18
	ld a,b			;0e19
	ld (0c219h),a		;0e1a   ; 0xC219 fundido = A (0 sin fundido, 1 oscurecer, 2 aclarar)
	ld a,h			;0e1d
	ld (0c90fh),a		;0e1e   ; 0xC90F fundido_cuadros = A (cuadros por paso del fundido)
	ld a,c			;0e21
	ld (0c91ah),a		;0e22   ; 0xC91A fundido_color_n = A (el color del fundido de un color)
	ld (0c91bh),de		;0e25   ; 0xC91B fundido_color_v = DE (el valor de ese color)
	xor a			;0e29
L_0E2A:
	push af			;0e2a
	ld d,a			;0e2b
	ld hl,(0c91bh)		;0e2c   ; HL = 0xC91B fundido_color_v (el valor de ese color)
	ld (0d680h),hl		;0e2f   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld hl,0d680h		;0e32   ; HL apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	call fundido_byte		;0e35
	ld hl,0d681h		;0e38
	call fundido_byte		;0e3b
	ld a,(0c91ah)		;0e3e   ; A = el color (paleta_color)
	ld de,(0d680h)		;0e41   ; DE = 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	call paleta_color		;0e45
	ld a,(0c90fh)		;0e48   ; A = cuadros que se espera (espera_n)
	call espera_n		;0e4b
	pop af			;0e4e
	inc a			;0e4f
	cp 008h		;0e50
	jr c,L_0E2A		;0e52
	jp fundido_acaba		;0e54
copia_paleta_negra:		; La copia de la paleta (0xC343, 32 bytes) a cero
	ld hl,0c343h		;0e57   ; HL apunta a 0xC343 copia_paleta (copia de la paleta (16 colores x 2 bytes) que usan los fundidos)
	ld de,0c344h		;0e5a
	ld bc,0001fh		;0e5d
	ld (hl),000h		;0e60
	ldir		;0e62
	ret			;0e64
copia_paleta_color:		; En la copia de la paleta: color A = D (RB), E (G)
	push af			;0e65
	push hl			;0e66
	add a,a			;0e67   ; 2 bytes por color
	ld hl,0c343h		;0e68   ; HL apunta a 0xC343 copia_paleta (copia de la paleta (16 colores x 2 bytes) que usan los fundidos)
	call suma_a_hl		;0e6b
	ld (hl),d			;0e6e   ; rojo y azul
	inc hl			;0e6f
	ld (hl),e			;0e70   ; verde
	pop hl			;0e71
	pop af			;0e72
	ret			;0e73
copia_paleta_b:		; La paleta de 0x0500 a la copia
	ld hl,00500h		;0e74   ; la paleta de 0x0500
	ld b,010h		;0e77   ; 16 colores desde el 0
	ld a,000h		;0e79
L_0E7B:
	ld d,(hl)			;0e7b   ; rojo y azul
	inc hl			;0e7c
	ld e,(hl)			;0e7d   ; verde
	inc hl			;0e7e
	push af			;0e7f
	call copia_paleta_color		;0e80   ; a la copia de la paleta
	pop af			;0e83
	inc a			;0e84   ; el color siguiente
	djnz L_0E7B		;0e85   ; 16 colores
	ret			;0e87
copia_paleta_lista:		; Lista de colores (numero, RB, G hasta 0xFF) a la copia
	ld a,(hl)			;0e88   ; el numero de color
	inc hl			;0e89
	inc a			;0e8a   ; 0xFF: fin
	ret z			;0e8b
	dec a			;0e8c   ; A = el color (copia_paleta_color)
	ld d,(hl)			;0e8d   ; rojo y azul
	inc hl			;0e8e
	ld e,(hl)			;0e8f   ; verde
	inc hl			;0e90
	call copia_paleta_color		;0e91   ; a la copia
	jr copia_paleta_lista		;0e94
paleta_gris:		; Los 16 colores con las tres componentes = A
	ld e,a			;0e96
	ld d,a			;0e97
	rlca			;0e98   ; A en los dos nibbles: rojo y azul
	rlca			;0e99
	rlca			;0e9a
	rlca			;0e9b
	or d			;0e9c
	ld d,a			;0e9d
	ld bc,01000h		;0e9e
L_0EA1:
	ld a,c			;0ea1   ; el color C
	call paleta_color		;0ea2   ; todos con el mismo valor
	inc c			;0ea5   ; el siguiente
	djnz L_0EA1		;0ea6
	ret			;0ea8
copia_paleta_eb7:		; La lista de colores de 0x0EB7 a la copia
	ld hl,00eb7h		;0ea9   ; la lista de 0x0EB7
	call copia_paleta_lista		;0eac
	ret			;0eaf
paleta_eb7:		; La lista de colores de 0x0EB7 al VDP
	ld hl,00eb7h		;0eb0   ; la lista de 0x0EB7
	call paleta_lista		;0eb3
	ret			;0eb6

; ----------------------------------------------------------------------
; DATOS paleta_eb7: Lista de colores (numero, RB, G) acabada en 0xFF
;   0x0eb7..0x0edc  (37 bytes)
DATA_paleta_eb7:
	defb 000h,000h,000h,001h,077h,007h,002h,004h,000h,003h,007h,006h,004h,007h,000h,005h	; 0eb7  ....w...........
	defb 070h,007h,006h,033h,003h,007h,074h,005h,008h,055h,005h,009h,060h,003h,00ah,040h	; 0ec7  p..3..t..U..`..@
	defb 001h,00fh,000h,000h,0ffh	; 0ed7

; ======================================================================
; CODIGO 0x0edc..0x0faa  (206 bytes)
; ======================================================================


lee_ventana:		; Lee 11 bytes de HL: DE, BC, los L, H, C, B alternos y HL (los parametros de una ventana de texto)
	ld e,(hl)			;0edc   ; DE = la posicion (bytes 0-1)
	inc hl			;0edd   ; DE alto
	ld d,(hl)			;0ede
	inc hl			;0edf
	ld c,(hl)			;0ee0   ; BC = los colores (bytes 2-3)
	inc hl			;0ee1
	ld b,(hl)			;0ee2   ; BC alto
	inc hl			;0ee3
	ld a,(hl)			;0ee4   ; byte 4: L alterno (lineas de la ventana)
	inc hl			;0ee5
	exx			;0ee6   ; al L alterno
	ld l,a			;0ee7   ; L' = byte 4
	exx			;0ee8
	ld a,(hl)			;0ee9   ; byte 5: H alterno (desplazamiento y)
	inc hl			;0eea
	exx			;0eeb   ; al H alterno
	ld h,a			;0eec   ; H' = byte 5
	exx			;0eed
	ld a,(hl)			;0eee   ; byte 6: C alterno
	inc hl			;0eef
	exx			;0ef0   ; al C alterno
	ld c,a			;0ef1   ; C' = byte 6
	exx			;0ef2
	ld a,(hl)			;0ef3   ; byte 7: B alterno
	inc hl			;0ef4
	exx			;0ef5   ; al B alterno
	ld b,a			;0ef6   ; B' = byte 7
	exx			;0ef7
	ld a,(hl)			;0ef8   ; bytes 8-9: HL = el texto
	inc hl			;0ef9
	ld h,(hl)			;0efa   ; HL = el texto
	ld l,a			;0efb
	ret			;0efc
texto_cambia:		; Sigue con otro texto (HL) en la misma ventana. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld (0c0a2h),hl		;0efd   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	call L_0F2E		;0f00
	ret			;0f03

; ----------------------------------------------------------------------
; =====  Texto: motor de ordenes, letra a letra  =====
; ----------------------------------------------------------------------
texto_empieza:		; Empieza un texto: HL el texto, DE la posicion, C y B colores, y los alternos (L, H, C, B) la ventana
	ld (0c0a2h),hl		;0f04   ; 0xC0A2: por donde va
	ld a,c			;0f07   ; 0xC0B5
	ld (0c0b5h),a		;0f08   ; 0xC0B5 texto_fondo = A (color (y operacion) del fondo de la ventana)
	ld a,b			;0f0b   ; 0xC0C8
	ld (0c0c8h),a		;0f0c   ; 0xC0C8 fuente_texto = A (de donde sale la fuente del texto)
	ld (0c0a6h),de		;0f0f   ; 0xC0A6: la posicion
	ld e,000h		;0f13
	ld (0c0a4h),de		;0f15   ; 0xC0A4
	exx			;0f19
	ld a,l			;0f1a
	ld (0c0a8h),a		;0f1b   ; 0xC0A8
	ld a,(0c0a7h)		;0f1e   ; A = 0xC0A7 ventana_xy+1 (la esquina de la ventana de texto (x, y))
	add a,h			;0f21
	ld (0c0a9h),a		;0f22   ; 0xC0A9
	ld a,b			;0f25
	ld (0c0ceh),a		;0f26   ; 0xC0CE
	ld a,c			;0f29
	ld (0c0b2h),a		;0f2a   ; 0xC0B2
	exx			;0f2d
L_0F2E:
	call orden_0f		;0f2e
	call ventana_sin_desplazar		;0f31
	xor a			;0f34
	ld (0c0b0h),a		;0f35
	ld (0c0b7h),a		;0f38   ; 0xC0B7 texto_pagina = A (la pagina de la VRAM donde se escribe)
	ld (0c91dh),a		;0f3b   ; 0xC91D repite_orden = A (1: la orden de texto se repite el cuadro siguiente)
	ld a,001h		;0f3e   ; 0xCA10 = 1: texto en marcha (estado 1)
	ld (0ca10h),a		;0f40   ; 0xCA10 texto_estado = A (0 sin texto, 1 escribiendo, 2 orden)
	ld (0c0b4h),a		;0f43   ; 0xC0B4 texto_espera = A (cuadros que quedan hasta la letra siguiente)
	ret			;0f46
texto_entero:		; Escribe el texto entero sin volver: texto_cuadro hasta que 0xCA10 sea 0. Ningun call ni jp la nombra (buscado en todos los modulos)
	call texto_cuadro		;0f47
	ld a,(0ca10h)		;0f4a   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	or a			;0f4d
	jr nz,texto_entero		;0f4e
	ret			;0f50
texto_cuadro:		; Cada cuadro: segun 0xCA10, nada (0), preparar (1, 0x1176) o la orden siguiente (2)
	ld a,(0ca10h)		;0f51   ; A = 0xCA10 texto_estado (0 sin texto, 1 escribiendo, 2 orden)
	and a			;0f54
	ret z			;0f55
	dec a			;0f56
	jp z,texto_letra		;0f57
	dec a			;0f5a
	jp z,texto_orden		;0f5b
	ret			;0f5e
texto_sigue:		; 0xCA10 = 2 y la orden siguiente
	ld a,002h		;0f5f
	ld (0ca10h),a		;0f61   ; 0xCA10 texto_estado = A (0 sin texto, 1 escribiendo, 2 orden)
texto_orden:		; Lee la orden del texto y llama a su rutina (tabla de 0x0FAA, escrita en el call de 0x0F7F); 0xC91D puesto = repetirla el cuadro siguiente
	ld hl,(0c0a2h)		;0f64   ; 0xC0D3: el principio de la orden
	ld (0c0d3h),hl		;0f67   ; 0xC0D3 orden_inicio = HL (donde empezo la orden de texto (para repetirla))
	inc hl			;0f6a
	ld a,(hl)			;0f6b   ; el byte de la orden
	ld (0c0afh),a		;0f6c   ; 0xC0AF orden_texto = A (la orden de texto que se ejecuta)
	inc hl			;0f6f
	ld (0c0a2h),hl		;0f70   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	ld hl,00faah		;0f73   ; la tabla de rutinas
	call palabra_de_tabla_de		;0f76
	ld (00f80h),hl		;0f79   ; la rutina, en el call de abajo
	ld hl,(0c0a2h)		;0f7c   ; HL = 0xC0A2 texto_ptr (por donde va el texto que se escribe)
	call 00000h		;0f7f   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | (call cambiado por 0x0F79)
	ld a,(0c91dh)		;0f82   ; la orden pide repetirse...
	or a			;0f85
	jr z,L_0F8F		;0f86
	ld hl,(0c0d3h)		;0f88   ; ...otra vez desde su principio
	ld (0c0a2h),hl		;0f8b   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	ret			;0f8e
L_0F8F:
	ld a,(0c0afh)		;0f8f   ; lo que ocupa la orden (tabla de 0x0FF9)...
	ld hl,00ff9h		;0f92   ; HL = la tabla de bytes (byte_de_tabla)
	call byte_de_tabla		;0f95
	ld hl,(0c0a2h)		;0f98   ; ...se salta en el texto
	call suma_a_hl		;0f9b
	ld (0c0a2h),hl		;0f9e   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	ld hl,0ca10h		;0fa1   ; si el texto sigue en marcha, al estado 1
	ld a,(hl)			;0fa4
	or a			;0fa5
	ret z			;0fa6
	ld (hl),001h		;0fa7
	ret			;0fa9

; ----------------------------------------------------------------------
; DATOS ordenes_texto: Rutina de cada orden de texto 0x00-0x26 (39 palabras);
;   0x0FF8 = ninguna (un ret)
;   0x0faa..0x0ff8  (78 bytes)
DATA_ordenes_texto:
	defw 01020h,01025h,01157h,01173h,011deh,0105fh,00ff8h,01055h	; 0faa
	defw 0105fh,01060h,01137h,0113ch,0113dh,01149h,0114dh,01151h	; 0fba
	defw 0105fh,00ff8h,00ff8h,00ff8h,00ff8h,00ff8h,00ff8h,00ff8h	; 0fca
	defw 00ff8h,00ff8h,00ff8h,00ff8h,00ff8h,00ff8h,01025h,01313h	; 0fda
	defw 0105ah,00ff8h,00ff8h,0105fh,0105fh,00ff8h,00ff8h	; 0fea

; ======================================================================
; CODIGO 0x0ff8..0x0ff9  (1 bytes)
; ======================================================================


orden_nada:		; Orden sin efecto (ret)
	ret			;0ff8

; ----------------------------------------------------------------------
; DATOS largo_ordenes: Bytes que ocupa cada orden de texto 0x00-0x26 tras el
;   0xFF, sin contar la orden
;   0x0ff9..0x1020  (39 bytes)
DATA_largo_ordenes:
	defb 000h,000h,001h,000h,000h,001h,000h,001h,004h,000h,002h,002h,000h	; 0ff9  .............
	defb 000h,000h,000h,004h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 1006  .............
	defb 002h,002h,002h,000h,000h,001h,001h,000h,002h,000h,000h,000h,000h	; 1013  .............

; ======================================================================
; CODIGO 0x1020..0x1352  (818 bytes)
; ======================================================================


orden_fin:		; Orden 0x00: fin del texto (0xCA10 = 0)
	xor a			;1020
	ld (0ca10h),a		;1021   ; 0xCA10 texto_estado = A (0 sin texto, 1 escribiendo, 2 orden)
	ret			;1024
orden_linea:		; Orden 0x01 (y 0x1E): salto de linea; al pasar de la ultima, sube el texto (0x1091)
	ld a,(0c0ach)		;1025   ; 0xC0AC: linea fija
	or a			;1028
	jr nz,L_103D		;1029
	ld a,(0c0a8h)		;102b   ; 0xC0A8: lineas de la ventana
	ld b,a			;102e
L_102F:
	ld a,(0c0a4h)		;102f   ; la linea siguiente
	inc a			;1032
	cp b			;1033
	jr nc,L_1041		;1034   ; ya era la ultima: desplazar
	ld (0c0a4h),a		;1036   ; 0xC0A4 texto_cursor = A (donde va la letra siguiente (x, y en puntos))
	call y_de_linea		;1039   ; la y de la linea
	ret			;103c
L_103D:
	ld b,a			;103d   ; linea fija + 1 como tope
	inc b			;103e
	jr L_102F		;103f
L_1041:
	call sube_texto		;1041   ; el texto sube una linea
	call y_de_linea		;1044   ; la y de la ultima
	ret			;1047
ret_suelto_b:		; Un ret solo. Ningun call ni jp lo nombra (buscado en todos los modulos)
	ret			;1048
y_de_linea:		; 0xC0A5 = 0xC0A7 (arriba de la ventana) + 0xC0AB
	ld a,(0c0a7h)		;1049   ; A = 0xC0A7 ventana_xy+1 (la esquina de la ventana de texto (x, y))
	ld b,a			;104c
	ld a,(0c0abh)		;104d   ; A = 0xC0AB ventana_desp+1 (columna y linea de la ventana en uso)
	add a,b			;1050
	ld (0c0a5h),a		;1051   ; 0xC0A5 texto_cursor+1 = A (donde va la letra siguiente (x, y en puntos))
	ret			;1054
orden_espera:		; Orden 0x07: 0xC0B2 = cuadros entre letras
	ld a,(hl)			;1055
	ld (0c0b2h),a		;1056   ; 0xC0B2 texto_pausa = A (cuadros entre letras)
	ret			;1059
orden_borra_ventana:		; Orden 0x20: borra la ventana y vuelve al principio
	ld a,(hl)			;105a
	ld (0c0c8h),a		;105b   ; 0xC0C8 fuente_texto = A (de donde sale la fuente del texto)
	ret			;105e
orden_nada_2:		; Orden 0x05, 0x08, 0x10, 0x23, 0x24: nada (ret)
	ret			;105f
orden_borra:		; Orden 0x09: borra la ventana (rectangulo con el color de fondo) y el cursor arriba a la izquierda
	call esquina_ventana		;1060   ; de esquina...
	call otra_esquina		;1063   ; ...a esquina
	call borra_rect		;1066   ; con el fondo
	call cursor_al_principio		;1069   ; el cursor arriba a la izquierda
	ret			;106c
cursor_al_principio:		; 0xC0A4 = (0xC0AA, 0xC0A7 + 0xC0AB)
	ld a,(0c0abh)		;106d   ; A = 0xC0AB ventana_desp+1 (columna y linea de la ventana en uso)
	ld h,a			;1070
	ld a,(0c0a7h)		;1071   ; A = 0xC0A7 ventana_xy+1 (la esquina de la ventana de texto (x, y))
	add a,h			;1074
	ld h,a			;1075
	ld a,(0c0aah)		;1076   ; A = 0xC0AA ventana_desp (columna y linea de la ventana en uso)
	ld l,a			;1079
	ld (0c0a4h),hl		;107a   ; 0xC0A4 texto_cursor = HL (donde va la letra siguiente (x, y en puntos))
	ret			;107d
borra_rect:		; Rectangulo de (H, L) a (D, E) con el color 0xC0B5 en la pagina 0xC0B7 (LMMV)
	ld a,d			;107e
	sub h			;107f
	ld b,a			;1080   ; B = ancho (rect_logico)
	ld a,e			;1081
	sub l			;1082
	ld c,a			;1083   ; C = alto (rect_logico)
	ld a,(0c0b7h)		;1084   ; A = 0xC0B7 texto_pagina (la pagina de la VRAM donde se escribe)
	and 001h		;1087
	ld d,a			;1089   ; D = pagina (rect_logico)
	ld a,(0c0b5h)		;108a   ; A = operacion y color (rect_logico)
	call rect_logico		;108d
	ret			;1090
sube_texto:		; Sube el texto una linea (LMMM) y borra la de abajo
	call esquina_ventana		;1091   ; de esquina...
	call otra_esquina		;1094   ; ...a esquina
	call L_109B		;1097   ; sube y borra
	ret			;109a
L_109B:
	push hl			;109b
	push de			;109c
	ld a,(0c0ceh)		;109d   ; la separacion entre letras
	ld c,a			;10a0   ; C = la separacion
	ld a,e			;10a1   ; alto que se mueve: todo menos una linea
	sub l			;10a2   ; alto de la ventana...
	sub 008h		;10a3   ; menos una linea (8 puntos)
	sub c			;10a5
	ld c,a			;10a6   ; ...menos una linea: lo que se sube
	ld a,d			;10a7   ; ancho...
	sub h			;10a8
	add a,008h		;10a9
	ld b,a			;10ab   ; B = el ancho
	push hl			;10ac
	ld a,(0c0ceh)		;10ad   ; A = 0xC0CE texto_separa (puntos de mas entre letras)
	add a,l			;10b0   ; la y de la fuente: una linea mas abajo
	add a,008h		;10b1
	ld l,a			;10b3   ; L = la y de la fuente
	push hl			;10b4
	ld a,(0c0b7h)		;10b5   ; la pagina, en los dos nibbles (fuente y destino)
	and 003h		;10b8   ; la pagina...
	rrca			;10ba
	rrca			;10bb
	ld d,a			;10bc   ; DE = a (x, y) (copia_lmmm)
	rrca			;10bd
	rrca			;10be
	or d			;10bf   ; ...como fuente y como destino
	and 0f0h		;10c0   ; A = paginas y operacion logica (copia_lmmm)
	pop hl			;10c2   ; HL = fuente, DE = destino
	pop de			;10c3
	call copia_lmmm		;10c4   ; copia una linea mas arriba
	pop de			;10c7
	pop hl			;10c8
	ld a,e			;10c9   ; la ultima linea
	sub 008h		;10ca   ; la y de la ultima linea
	ld l,a			;10cc
	ld a,d			;10cd   ; el ancho
	sub h			;10ce
	add a,008h		;10cf
	ld b,a			;10d1   ; B = ancho (rect_logico)
	ld c,008h		;10d2   ; y la ultima linea (8 puntos)...
	ld a,(0c0b7h)		;10d4   ; A = 0xC0B7 texto_pagina (la pagina de la VRAM donde se escribe)
	ld d,a			;10d7   ; D = pagina (rect_logico)
	ld a,(0c0b5h)		;10d8   ; A = operacion y color (rect_logico)
	call rect_logico		;10db   ; ...con el fondo
	ret			;10de
esquina_ventana:		; HL = la esquina de la ventana (0xC0A6) + columnas (0xC0AA * (8 + 0xC0CE))
	push bc			;10df
	ld hl,(0c0a6h)		;10e0   ; HL = 0xC0A6 ventana_xy (la esquina de la ventana de texto (x, y))
	ld de,(0c0aah)		;10e3   ; DE = 0xC0AA ventana_desp (columna y linea de la ventana en uso)
	ld a,e			;10e7
	or a			;10e8
	jr z,L_10F6		;10e9
	ld b,a			;10eb
	ld a,(0c0ceh)		;10ec   ; A = 0xC0CE texto_separa (puntos de mas entre letras)
	add a,008h		;10ef
	ld c,a			;10f1
	xor a			;10f2
L_10F3:
	add a,c			;10f3   ; columna * (8 + separacion)
	djnz L_10F3		;10f4
L_10F6:
	add a,l			;10f6   ; + la esquina x
	ld l,a			;10f7
	ld a,d			;10f8   ; la y...
	add a,h			;10f9   ; ...+ la esquina y
	ld h,a			;10fa
	pop bc			;10fb
	ret			;10fc
otra_esquina:		; DE = la esquina de abajo a la derecha de la ventana
	push bc			;10fd
	ld a,(0c0ach)		;10fe   ; A = 0xC0AC linea_fija (si no es 0, las lineas no avanzan de una en una)
	or a			;1101
	jr nz,L_1108		;1102
	ld a,(0c0a8h)		;1104   ; A = 0xC0A8 ventana_lineas (lineas de la ventana de texto)
	dec a			;1107
L_1108:
	call ancho_en_puntos		;1108
	ld a,(0c0adh)		;110b   ; A = 0xC0AD ventana_alto (alto fijo de la ventana (0: el de 0xC0A9))
	or a			;110e
	jr z,L_1118		;110f
	ld d,a			;1111
	ld a,(0c0a7h)		;1112   ; A = 0xC0A7 ventana_xy+1 (la esquina de la ventana de texto (x, y))
	add a,d			;1115
	jr L_111B		;1116
L_1118:
	ld a,(0c0a9h)		;1118   ; A = 0xC0A9 ventana_abajo (la y de abajo de la ventana)
L_111B:
	add a,004h		;111b   ; 4 puntos mas abajo
	ld d,a			;111d
	pop bc			;111e
	ret			;111f
ancho_en_puntos:		; A = A * (8 + 0xC0CE) + 8 + 0xC0A6
	or a			;1120
	jr z,L_112E		;1121
	ld b,a			;1123
	ld a,(0c0ceh)		;1124   ; A = 0xC0CE texto_separa (puntos de mas entre letras)
	add a,008h		;1127
	ld c,a			;1129
	xor a			;112a
L_112B:
	add a,c			;112b   ; lineas * (8 + separacion)
	djnz L_112B		;112c
L_112E:
	add a,008h		;112e
	ld e,a			;1130
	ld a,(0c0a6h)		;1131   ; A = 0xC0A6 ventana_xy (la esquina de la ventana de texto (x, y))
	add a,e			;1134
	ld e,a			;1135
	ret			;1136
orden_0a:		; Orden 0x0A
	ld a,(hl)			;1137
	ld (0c94eh),a		;1138   ; 0xC94E retrato_habla = A (que retrato mueve la boca (0: ninguno, 1-4))
	ret			;113b
orden_0b:		; Orden 0x0B: nada (ret)
	ret			;113c
ventana_sin_desplazar:		; 0xC0AA-0xC0AD = 0
	ld de,00000h		;113d
	ld (0c0aah),de		;1140   ; 0xC0AA ventana_desp = DE (columna y linea de la ventana en uso)
	ld (0c0ach),de		;1144   ; 0xC0AC linea_fija = DE (si no es 0, las lineas no avanzan de una en una)
	ret			;1148
orden_todo_2:		; Orden 0x0D: 0xC0B1 = 2 (todo el texto seguido)
	ld a,002h		;1149   ; 0xC0B1 = 2: todo seguido
	jr L_1153		;114b
orden_todo_1:		; Orden 0x0E: 0xC0B1 = 1 (todo el texto seguido)
	ld a,001h		;114d   ; 0xC0B1 = 1: todo seguido
	jr L_1153		;114f
orden_0f:		; Orden 0x0F: 0xC0B1 = 0 (letra a letra)
	ld a,000h		;1151   ; 0xC0B1 = 0: letra a letra
L_1153:
	ld (0c0b1h),a		;1153   ; 0xC0B1 texto_modo = A (0 letra a letra; 1 y 2 todo seguido)
	ret			;1156
orden_pausa:		; Orden 0x02: espera los cuadros del byte siguiente (0xC0B4) y sigue
	ld a,(0c91dh)		;1157   ; A = 0xC91D repite_orden (1: la orden de texto se repite el cuadro siguiente)
	dec a			;115a
	jr z,L_1169		;115b
	ld a,(hl)			;115d
	ld (0c0b4h),a		;115e   ; 0xC0B4 texto_espera = A (cuadros que quedan hasta la letra siguiente)
	or a			;1161
	ret z			;1162
	ld a,001h		;1163
	ld (0c91dh),a		;1165   ; 0xC91D repite_orden = A (1: la orden de texto se repite el cuadro siguiente)
	ret			;1168
L_1169:
	ld hl,0c0b4h		;1169   ; HL apunta a 0xC0B4 texto_espera (cuadros que quedan hasta la letra siguiente)
	dec (hl)			;116c
	ret nz			;116d
	xor a			;116e
	ld (0c91dh),a		;116f   ; 0xC91D repite_orden = A (1: la orden de texto se repite el cuadro siguiente)
	ret			;1172
orden_03:		; Orden 0x03: nada (ret)
	ret			;1173
ret_suelto_c:		; Un ret solo. Ningun call ni jp lo nombra (buscado en todos los modulos)
	ret			;1174
ret_suelto_d:		; Un ret solo. Ningun call ni jp lo nombra (buscado en todos los modulos)
	ret			;1175
texto_letra:		; Estado 1: cuando acaba la espera (0xC0B4), escribe la letra siguiente (o todas, segun 0xC0B1)
	ld hl,0c0b4h		;1176   ; HL apunta a 0xC0B4 texto_espera (cuadros que quedan hasta la letra siguiente)
	ld a,(hl)			;1179
	or a			;117a
	jr z,L_117F		;117b
	dec (hl)			;117d
	ret nz			;117e
L_117F:
	ld hl,(0c0a2h)		;117f   ; la siguiente
	ld a,(hl)			;1182
	cp 0ffh		;1183   ; 0xFF: una orden
	jp z,texto_sigue		;1185
	ld a,(0c0b1h)		;1188   ; 0xC0B1: 0 letra a letra, 1 o 2 todo seguido
	or a			;118b
	jr z,L_1196		;118c
	dec a			;118e
	jr z,texto_seguido		;118f
	dec a			;1191
	jp z,texto_seguido		;1192
	ret			;1195
L_1196:
	ld hl,(0c0a2h)		;1196   ; la letra
	ld a,(hl)			;1199
	ld (0c0aeh),a		;119a   ; 0xC0AE letra = A (la letra que se pone)
	inc hl			;119d
	ld (0c0a2h),hl		;119e   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	call dibuja_letra		;11a1   ; la busca en la fuente
	call pon_letra_texto		;11a4   ; la pone
	call sonido_letra		;11a7
	call boca_habla		;11aa
	ld hl,(0c0a2h)		;11ad   ; HL = 0xC0A2 texto_ptr (por donde va el texto que se escribe)
	ld a,(hl)			;11b0
	cp 0fch		;11b1   ; 0xFC y 0xFD (marcas de sonido) y 0xE4 no esperan
	jr z,L_1196		;11b3
	cp 0fdh		;11b5
	jr z,L_1196		;11b7
	cp 0e4h		;11b9
	jr z,L_1196		;11bb
	ld a,(0c0b2h)		;11bd   ; la espera hasta la siguiente
	ld (0c0b4h),a		;11c0   ; 0xC0B4 texto_espera = A (cuadros que quedan hasta la letra siguiente)
	ret			;11c3
texto_seguido:		; Todas las letras hasta la orden siguiente, sin esperar
	ld hl,(0c0a2h)		;11c4   ; HL = 0xC0A2 texto_ptr (por donde va el texto que se escribe)
	ld a,(hl)			;11c7
	ld (0c0aeh),a		;11c8   ; 0xC0AE letra = A (la letra que se pone)
	inc hl			;11cb
	ld (0c0a2h),hl		;11cc   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	call dibuja_letra		;11cf
	call pon_letra_texto		;11d2
	ld hl,(0c0a2h)		;11d5   ; HL = 0xC0A2 texto_ptr (por donde va el texto que se escribe)
	ld a,(hl)			;11d8
	cp 0ffh		;11d9
	jr nz,texto_seguido		;11db
	ret			;11dd
orden_04:		; Orden 0x04: escribe el texto de 0xDD11 (el nombre del jugador) dentro del texto
	ld a,(0c91dh)		;11de   ; A = 0xC91D repite_orden (1: la orden de texto se repite el cuadro siguiente)
	dec a			;11e1
	jr z,L_11EF		;11e2
	ld hl,0dd11h		;11e4   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld (0c98ah),hl		;11e7   ; 0xC98A nombre_ptr = HL (por donde va el nombre (orden 0x04))
	ld a,001h		;11ea
	ld (0c91dh),a		;11ec   ; 0xC91D repite_orden = A (1: la orden de texto se repite el cuadro siguiente)
L_11EF:
	ld hl,0c0b4h		;11ef   ; HL apunta a 0xC0B4 texto_espera (cuadros que quedan hasta la letra siguiente)
	ld a,(hl)			;11f2
	or a			;11f3
	jr z,L_11F8		;11f4
	dec (hl)			;11f6
	ret nz			;11f7
L_11F8:
	ld hl,(0c0a2h)		;11f8   ; HL = 0xC0A2 texto_ptr (por donde va el texto que se escribe)
	push hl			;11fb
	ld hl,(0c98ah)		;11fc   ; HL = 0xC98A nombre_ptr (por donde va el nombre (orden 0x04))
	ld (0c0a2h),hl		;11ff   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	call letra_nombre		;1202
	ld hl,(0c0a2h)		;1205   ; HL = 0xC0A2 texto_ptr (por donde va el texto que se escribe)
	ld (0c98ah),hl		;1208   ; 0xC98A nombre_ptr = HL (por donde va el nombre (orden 0x04))
	pop hl			;120b
	ld (0c0a2h),hl		;120c   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	ret			;120f
letra_nombre:		; Una letra del nombre (o fin con 0xFF)
	ld a,(hl)			;1210
	cp 0ffh		;1211
	jr z,L_123B		;1213
	ld (0c0aeh),a		;1215   ; 0xC0AE letra = A (la letra que se pone)
	inc hl			;1218
	ld (0c0a2h),hl		;1219   ; 0xC0A2 texto_ptr = HL (por donde va el texto que se escribe)
	call dibuja_letra		;121c
	call pon_letra_texto		;121f
	call sonido_letra		;1222
	call boca_habla		;1225
	ld hl,(0c0a2h)		;1228   ; HL = 0xC0A2 texto_ptr (por donde va el texto que se escribe)
	ld a,(hl)			;122b
	cp 0fch		;122c
	jr z,letra_nombre		;122e
	cp 0fdh		;1230
	jr z,letra_nombre		;1232
	ld a,(0c0b2h)		;1234   ; A = 0xC0B2 texto_pausa (cuadros entre letras)
	ld (0c0b4h),a		;1237   ; 0xC0B4 texto_espera = A (cuadros que quedan hasta la letra siguiente)
	ret			;123a
L_123B:
	xor a			;123b
	ld (0c91dh),a		;123c   ; 0xC91D repite_orden = A (1: la orden de texto se repite el cuadro siguiente)
	ret			;123f
pon_letra_texto:		; Pone la letra 0xC0AE en el cursor
	xor a			;1240
	ld (0c0b8h),a		;1241   ; 0xC0B8 letra_flag = A (0 al poner cada letra)
	ld hl,(0c0a2h)		;1244   ; la letra siguiente
	ld a,(hl)			;1247
	call es_marca		;1248   ; marca media (0xFA-0xFD)
	jr nz,L_1258		;124b
	call ancho_letra		;124d   ; ancho de la letra
	ld a,(0c0a5h)		;1250   ; la x avanza
	add a,c			;1253
	ld (0c0a5h),a		;1254   ; 0xC0A5 texto_cursor+1 = A (donde va la letra siguiente (x, y en puntos))
	ret			;1257
L_1258:
	inc hl			;1258
	ld a,(hl)			;1259
	dec hl			;125a
	cp 0ffh		;125b   ; 0xFF detras: una orden, no se mira la linea
	jr z,L_1274		;125d
	call es_marca		;125f
	jr nz,L_1274		;1262
	ld c,018h		;1264   ; 24 puntos: lo que hace falta para otra linea
	call pasa_del_borde		;1266   ; cabe?
	jp c,L_1274		;1269
	inc hl			;126c
	inc hl			;126d
	ld a,(hl)			;126e
	dec hl			;126f
	dec hl			;1270
	call es_marca		;1271
L_1274:
	call ancho_letra		;1274   ; ancho de la letra...
	call pasa_del_borde		;1277   ; ...y si se pasa del borde
	ld (0c0a5h),a		;127a   ; 0xC0A5 texto_cursor+1 = A (donde va la letra siguiente (x, y en puntos))
	ret			;127d
pasa_del_borde:		; Acarreo si 0xC0A5 + C no pasa del borde de abajo de la ventana (0xC0A7 + 0xC0AD, o 0xC0A9)
	ld a,(0c0adh)		;127e   ; A = 0xC0AD ventana_alto (alto fijo de la ventana (0: el de 0xC0A9))
	or a			;1281
	jr z,L_128C		;1282
	ld b,a			;1284
	ld a,(0c0a7h)		;1285   ; A = 0xC0A7 ventana_xy+1 (la esquina de la ventana de texto (x, y))
	add a,b			;1288
	ld b,a			;1289
	jr L_1290		;128a
L_128C:
	ld a,(0c0a9h)		;128c   ; A = 0xC0A9 ventana_abajo (la y de abajo de la ventana)
	ld b,a			;128f
L_1290:
	ld a,(0c0a5h)		;1290   ; A = 0xC0A5 texto_cursor+1 (donde va la letra siguiente (x, y en puntos))
	add a,c			;1293
	cp b			;1294
	ret			;1295
es_marca:		; Z si A es 0xFA, 0xFB, 0xFC o 0xFD (marcas que ocupan media letra)
	cp 0fah		;1296   ; 0xFA
	ret z			;1298
	cp 0fbh		;1299   ; 0xFB
	ret z			;129b
	cp 0fch		;129c   ; 0xFC
	ret z			;129e
	cp 0fdh		;129f   ; 0xFD: Z si lo es
	ret			;12a1
ancho_letra:		; C = 4 puntos para 0xFC y 0xFD (las marcas de sonoridad), 8 para las demas
	ld c,004h		;12a2
	ld a,(0c0aeh)		;12a4   ; A = 0xC0AE letra (la letra que se pone)
	cp 0fch		;12a7
	ret z			;12a9
	cp 0fdh		;12aa
	ret z			;12ac
	ld c,008h		;12ad
	ret			;12af
dibuja_letra:		; Pinta la letra 0xC0AE aparte (en 0xF8, 0xE8) y la copia con LMMM al cursor
	call pinta_letra_aparte		;12b0
	call cursor_en_puntos		;12b3
	ld hl,0f8e8h		;12b6   ; desde la letra pintada aparte
	ld bc,00408h		;12b9   ; 4 x 8 puntos (media letra)...
	ld a,(0c0aeh)		;12bc   ; A = 0xC0AE letra (la letra que se pone)
	call es_marca		;12bf
	jr z,L_12C6		;12c2
	ld b,008h		;12c4   ; ...u 8 x 8
L_12C6:
	ld a,(0c0b7h)		;12c6   ; la pagina en los dos nibbles: fuente y destino
	rlca			;12c9
	rlca			;12ca
	rlca			;12cb
	rlca			;12cc
	call copia_lmmm		;12cd
	ret			;12d0
cursor_en_puntos:		; DE = el cursor en puntos: x = 0xC0A6 + columna * (8 + 0xC0CE), y = 0xC0A5
	push bc			;12d1
	ld c,000h		;12d2
	ld a,(0c0a4h)		;12d4   ; A = 0xC0A4 texto_cursor (donde va la letra siguiente (x, y en puntos))
	or a			;12d7
	jr z,L_12E4		;12d8
	ld b,a			;12da
	ld a,(0c0ceh)		;12db   ; A = 0xC0CE texto_separa (puntos de mas entre letras)
	ld c,a			;12de
	xor a			;12df
L_12E0:
	add a,c			;12e0   ; columna * (8 + separacion)
	djnz L_12E0		;12e1
	ld c,a			;12e3
L_12E4:
	ld de,(0c0a4h)		;12e4   ; DE = 0xC0A4 texto_cursor (donde va la letra siguiente (x, y en puntos))
	ld a,e			;12e8
	add a,a			;12e9
	add a,a			;12ea
	add a,a			;12eb
	ld e,a			;12ec
	ld a,(0c0a6h)		;12ed   ; A = 0xC0A6 ventana_xy (la esquina de la ventana de texto (x, y))
	add a,e			;12f0
	add a,c			;12f1
	ld e,a			;12f2
	pop bc			;12f3
	ret			;12f4
pinta_letra_aparte:		; Pinta la letra en (0xF8, 0xE8) con los colores 0xC0B5 (0xE4 se pinta como 0xFE)
	ld de,0f8e8h		;12f5
	ld b,000h		;12f8
	ld a,(0c0b5h)		;12fa   ; A = 0xC0B5 texto_fondo (color (y operacion) del fondo de la ventana)
	ld c,a			;12fd
	call fuente_pagina		;12fe
	ld a,(0c0aeh)		;1301   ; A = 0xC0AE letra (la letra que se pone)
	cp 0e4h		;1304
	jr nz,L_130A		;1306
	ld a,0feh		;1308
L_130A:
	call letra_con_fuente		;130a   ; pinta la letra
	ret			;130d
fuente_pagina:		; H = 0xC0C8 (de donde sale la fuente)
	ld a,(0c0c8h)		;130e   ; A = 0xC0C8 fuente_texto (de donde sale la fuente del texto)
	ld h,a			;1311
	ret			;1312
orden_sonido_letra:		; Orden 0x1F: 0xC0C5 = el sonido que acompana a las letras (0: ninguno)
	ld a,(hl)			;1313   ; el byte de la orden: el sonido
L_1314:
	ld (0c0c5h),a		;1314   ; 0xC0C5 sonido_letras = A (el sonido que acompana a las letras (0: ninguno))
	ret			;1317
sonido_letra:		; Con 0xC0C5 puesto, pide un sonido cada letra segun el patron de bits de 0x1352
	ld a,(0c0c5h)		;1318   ; A = 0xC0C5 sonido_letras (el sonido que acompana a las letras (0: ninguno))
	or a			;131b
	ret z			;131c
	ld hl,0c0c6h		;131d   ; 0xC0C6: letras escritas
	inc (hl)			;1320
	ld a,(0c0aeh)		;1321   ; A = 0xC0AE letra (la letra que se pone)
	cp 0e2h		;1324   ; solo las letras (< 0xE2)
	ret nc			;1326
	ld a,(hl)			;1327
	ld b,a			;1328
	and 00fh		;1329
	ld hl,01352h		;132b   ; el patron: un bit por letra
	cp 008h		;132e
	jr c,L_1333		;1330
	inc hl			;1332
L_1333:
	ld a,b			;1333   ; la letra dentro del byte (0-7)
	and 007h		;1334
	inc a			;1336
	ld c,(hl)			;1337   ; el byte del patron
L_1338:
	rl c		;1338   ; el bit de esta letra
	dec a			;133a
	jr nz,L_1338		;133b
	ld bc,00000h		;133d   ; BC = 0 o 1 segun el bit
	jr nc,L_1343		;1340
	inc c			;1342
L_1343:
	ld hl,01352h		;1343   ; HL = la tabla de bytes (byte_de_tabla)
	add hl,bc			;1346
	ld a,(0c0c5h)		;1347   ; el sonido de la tabla (2 por cada 0xC0C5)
	add a,a			;134a   ; A = la entrada (byte_de_tabla)
	call byte_de_tabla		;134b
	call pide_sonido		;134e
	ret			;1351

; ----------------------------------------------------------------------
; DATOS patron_sonido_letra: Los sonidos de las letras (sonido_letra): 2 bytes
;   de patron (un bit por letra) y los sonidos que se piden
;   0x1352..0x135c  (10 bytes)
DATA_patron_sonido_letra:
	defb 05ah,063h,06dh,06eh,069h,06ah,06bh,06ch,06fh,070h	; 1352  Zcmnijklop

; ======================================================================
; CODIGO 0x135c..0x165b  (767 bytes)
; ======================================================================


boca_habla:		; La boca del retrato que habla: segun 0xC94E (1-4) copia, una letra si y otra no, una de dos piezas de 16 x 16 de la pagina 2
	ld a,(0c94eh)		;135c   ; A = 0xC94E retrato_habla (que retrato mueve la boca (0: ninguno, 1-4))
	or a			;135f   ; 0: nadie habla
	ret z			;1360
	ld a,(0c0aeh)		;1361   ; A = 0xC0AE letra (la letra que se pone)
	cp 0e2h		;1364
	ld b,000h		;1366
	jr nc,L_1372		;1368
	ld hl,0c0c4h		;136a   ; cambia cada letra
	inc (hl)			;136d
	ld a,(hl)			;136e
	and 001h		;136f
	ld b,a			;1371
L_1372:
	ld a,(0c94eh)		;1372   ; que retrato habla
	dec a			;1375
	jr z,L_1381		;1376   ; 1
	dec a			;1378
	jr z,L_13A2		;1379   ; 2
	dec a			;137b
	jr z,L_13D0		;137c   ; 3
	dec a			;137e
	jr z,L_13FE		;137f   ; 4
L_1381:
	dec b			;1381   ; retrato 1: boca abierta...
	jr z,L_1393		;1382
	ld hl,000d0h		;1384   ; ...desde (0, 0xD0)
	ld de,07850h		;1387   ; ...a (0x50, 0x78)
	ld bc,01010h		;138a   ; 16 x 16
	ld a,002h		;138d   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;138f
	ret			;1392
L_1393:
	ld hl,010d0h		;1393   ; boca cerrada: desde (0x10, 0xD0)
	ld de,07850h		;1396   ; DE = a (x, y) (copia_hmmm)
	ld bc,01010h		;1399   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;139c   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;139e
	ret			;13a1
L_13A2:
	dec b			;13a2   ; retrato 2: abierta o cerrada
	jr z,L_13B4		;13a3
	call sitio_boca_2		;13a5   ; donde va la boca
	ld hl,020d0h		;13a8   ; la pieza (0x20, 0xD0)...
	ld bc,01010h		;13ab   ; ...de 16 x 16
	ld a,002h		;13ae   ; ...de la pagina 2
	call copia_hmmm		;13b0
	ret			;13b3
L_13B4:
	call sitio_boca_2		;13b4   ; boca cerrada
	ld hl,030d0h		;13b7   ; la pieza (0x30, 0xD0)
	ld bc,01010h		;13ba   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;13bd   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;13bf
	ret			;13c2
sitio_boca_2:		; DE = 0xC973 + (0x10, 0x30): la boca del retrato 2
	ld de,(0c973h)		;13c3   ; la esquina del retrato 2
	ld a,d			;13c7
	add a,010h		;13c8   ; + 16 en x
	ld d,a			;13ca
	ld a,e			;13cb
	add a,030h		;13cc   ; + 48 en y
	ld e,a			;13ce
	ret			;13cf
L_13D0:
	dec b			;13d0   ; retrato 3
	jr z,L_13E2		;13d1
	call sitio_boca_3		;13d3   ; donde va su boca
	ld hl,000e0h		;13d6   ; la pieza (0, 0xE0) de 16 x 16 de la pagina 2
	ld bc,01010h		;13d9   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;13dc   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;13de
	ret			;13e1
L_13E2:
	call sitio_boca_3		;13e2
	ld hl,010e0h		;13e5   ; la pieza (0x10, 0xE0)
	ld bc,01010h		;13e8   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;13eb   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;13ed
	ret			;13f0
sitio_boca_3:		; DE = 0xC975 + (0x18, 0x18)
	ld de,(0c975h)		;13f1   ; DE = 0xC975 retrato3_xy (la esquina del retrato 3)
	ld a,d			;13f5
	add a,018h		;13f6
	ld d,a			;13f8
	ld a,e			;13f9
	add a,018h		;13fa
	ld e,a			;13fc
	ret			;13fd
L_13FE:
	dec b			;13fe   ; retrato 4
	jr z,L_1410		;13ff
	call sitio_boca_4		;1401   ; donde va su boca
	ld hl,020e0h		;1404   ; la pieza (0x20, 0xE0)
	ld bc,01010h		;1407   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;140a   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;140c
	ret			;140f
L_1410:
	call sitio_boca_4		;1410
	ld hl,030e0h		;1413   ; la pieza (0x30, 0xE0)
	ld bc,01010h		;1416   ; BC = ancho x alto (copia_hmmm)
	ld a,002h		;1419   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;141b
	ret			;141e
sitio_boca_4:		; DE = 0xC977 + (0x20, 0x18)
	ld de,(0c977h)		;141f   ; DE = 0xC977 retrato4_xy (la esquina del retrato 4)
	ld a,d			;1423
	add a,020h		;1424
	ld d,a			;1426
	ld a,e			;1427
	add a,018h		;1428
	ld e,a			;142a
	ret			;142b
ventana:		; Ventana: rectangulo lleno con el color E (en los dos nibbles) y su marco
	push hl			;142c
	push de			;142d
	push bc			;142e
	ld a,000h		;142f
	ld d,a			;1431   ; D = pagina (rect_lleno)
	ld a,e			;1432
	rlca			;1433   ; el color en los dos nibbles del byte
	rlca			;1434
	rlca			;1435
	rlca			;1436
	or e			;1437   ; A = byte de color (rect_lleno)
	call rect_lleno		;1438   ; el fondo
	pop de			;143b
	pop bc			;143c
	pop hl			;143d
	ld c,b			;143e   ; y el marco
	ld a,000h		;143f   ; A = la pagina (marco)
	jp marco		;1441
letra_con_fuente:		; 0xC044 = H (de donde sale la fuente) y pinta la letra A
	push af			;1444
	ld a,h			;1445
	ld (0c044h),a		;1446   ; 0xC044 fuente_alta = A (de donde sale la fuente al pintar una letra (H de letra_con_fuente))
	pop af			;1449
	jr pinta_letra		;144a
letra_fuente_1:		; pinta_letra con 0xC044 = 1. Ningun call ni jp la nombra (buscado en todos los modulos)
	push af			;144c
	ld a,001h		;144d
	ld (0c044h),a		;144f   ; 0xC044 fuente_alta = A (de donde sale la fuente al pintar una letra (H de letra_con_fuente))
	pop af			;1452
pinta_letra:		; Pinta la letra A en DE (B = la pagina de la VRAM, C = colores)
	push bc			;1453
	push de			;1454
	push hl			;1455
	call L_146C		;1456
	ld a,b			;1459
	ld (0faf6h),a		;145a   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld a,c			;145d
	exx			;145e
	ld c,a			;145f
	exx			;1460
	ld a,(0c044h)		;1461   ; A = 0xC044 fuente_alta (de donde sale la fuente al pintar una letra (H de letra_con_fuente))
	ld c,a			;1464
	call pinta_letra_1bit		;1465
	pop hl			;1468
	pop de			;1469
	pop bc			;146a
	ret			;146b
L_146C:
	push bc			;146c   ; la letra se guarda
	ld b,a			;146d
	ld a,(0c986h)		;146e   ; A = 0xC986 fuente_doble (0: una fuente; si no, las letras 0x5A-0x73 salen de la segunda)
	or a			;1471
	ld a,b			;1472
	push af			;1473
	call z,letra_en_fuente		;1474   ; una fuente: 0x7000
	pop af			;1477
	call nz,letra_segunda_fuente		;1478   ; dos: segun la letra
	pop bc			;147b
	ret			;147c
letra_en_fuente:		; HL = 0x7000 + A * 8: la letra A en la fuente de la RAM (8 bytes de 1 bit)
	ld bc,07000h		;147d   ; la fuente de 0x7000
letra_en_fuente_bc:		; HL = BC + A * 8
	ld l,a			;1480   ; la letra...
	ld h,000h		;1481
	add hl,hl			;1483   ; ...* 8
	add hl,hl			;1484
	add hl,hl			;1485
	add hl,bc			;1486   ; + el principio de la fuente
	ret			;1487
letra_segunda_fuente:		; Las letras 0x5A-0x73 (y 0xFB, como 0x74) salen de la fuente de 0xC987; las demas de 0x7000
	cp 05ah		;1488   ; por debajo de 0x5A: la primera fuente
	jr c,letra_en_fuente		;148a
	cp 0fbh		;148c   ; 0xFB: se toma la 0x74
	jr z,L_149A		;148e
	cp 074h		;1490   ; 0x74 en adelante: la primera
	jr nc,letra_en_fuente		;1492
L_1494:
	ld bc,(0c987h)		;1494   ; BC = 0xC987 segunda_fuente (donde esta la segunda fuente)
	jr letra_en_fuente_bc		;1498
L_149A:
	ld a,074h		;149a   ; 0xFB es la 0x74 de la segunda fuente
	jr L_1494		;149c
cadena_c_guarda:		; cadena sin tocar HL ni BC y luego cadena_c. Ningun call ni jp la nombra (buscado en todos los modulos)
	push hl			;149e   ; HL y BC se guardan
	push bc			;149f
	call cadena		;14a0   ; la cadena
	pop bc			;14a3
	pop hl			;14a4
	jr cadena_a1		;14a5
cadena_a1:		; Escribe la cadena con A = 1
	ld a,001h		;14a7   ; A = 1
	jr L_14B9		;14a9
cadena_1:		; Escribe la cadena HL con el juego de colores 1 (BC = 0x0100)
	ld bc,00100h		;14ab   ; juego de colores 1
	jr cadena		;14ae
cadena_2:		; Escribe la cadena HL con el juego de colores 2
	ld bc,00200h		;14b0   ; juego de colores 2
	jr cadena		;14b3
cadena_3:		; Escribe la cadena HL con el juego de colores 3
	ld bc,00300h		;14b5   ; juego de colores 3
cadena:		; Escribe la cadena HL: 0xC045 = A, 0xC046 = C, 0xC047 = B (colores y fuente)
	xor a			;14b8   ; A = 0
L_14B9:
	call pon_estilo		;14b9   ; el estilo
	xor a			;14bc   ; A = 0: sin posicion de partida
	jr escribe_cadena		;14bd
cadena_c_1:		; cadena_c con BC = 0x0102. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld bc,00102h		;14bf   ; colores 0x0102
	jr L_14C7		;14c2
cadena_c_2:		; cadena_c con BC = 0x010F
	ld bc,0010fh		;14c4   ; colores 0x010F
L_14C7:
	xor a			;14c7   ; A = 0
cadena_c:		; Como cadena, con A = 1
	call pon_estilo		;14c8   ; el estilo
	ld a,001h		;14cb   ; A = 1
	jr escribe_cadena		;14cd
pon_estilo:		; 0xC045 = A, 0xC046 = C, 0xC047 = B
	ld (0c045h),a		;14cf   ; 0xC045: tipo
	ld a,c			;14d2
	ld (0c046h),a		;14d3   ; 0xC046: colores
	ld a,b			;14d6
	ld (0c047h),a		;14d7   ; 0xC047: la fuente
	ret			;14da
estilo_0:		; Estilo con 0xC045 = 0, 0xC046 = 0 y escribe. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld c,000h		;14db   ; C = 0
	jr L_14E1		;14dd
estilo_1:		; Estilo con 0xC046 = 1
	ld c,001h		;14df   ; C = 1
L_14E1:
	xor a			;14e1
	ld (0c045h),a		;14e2   ; tipo 0
	ld a,c			;14e5
	ld (0c046h),a		;14e6   ; colores = C
	ld c,000h		;14e9
	xor a			;14eb
	jr L_14F0		;14ec
escribe_cadena:		; Cadena desde HL: 0xFF fin; 0x00 = nueva posicion (D, E); las letras avanzan 8 puntos (4 las marcas 0xFC/0xFD)
	ld c,0ffh		;14ee   ; C = 0xFF: la primera letra todavia no
L_14F0:
	or a			;14f0   ; A = 0: la posicion va en la cadena
	jr nz,L_14F7		;14f1
L_14F3:
	ld d,(hl)			;14f3   ; la posicion: D = x, E = y
	inc hl			;14f4
	ld e,(hl)			;14f5
	inc hl			;14f6
L_14F7:
	ld a,(hl)			;14f7
	inc hl			;14f8
	inc a			;14f9   ; 0xFF: fin
	ret z			;14fa
	dec a			;14fb
	jr z,L_14F3		;14fc   ; 0x00: otra posicion
	inc c			;14fe
	dec c			;14ff
	jr nz,L_1504		;1500
	ld a,0feh		;1502
L_1504:
	call letra_de_cadena		;1504   ; la letra
	sub 0fch		;1507   ; 0xFC y 0xFD (marcas de sonoridad)...
	cp 002h		;1509
	ld a,008h		;150b
	jr nc,L_1511		;150d
	ld a,004h		;150f   ; ...ocupan 4 puntos
L_1511:
	add a,d			;1511   ; x + ancho
	ld d,a			;1512
	jr L_14F7		;1513
letra_de_cadena:		; Pinta la letra A con el estilo de 0xC045-0xC047, sin tocar registros
	push af			;1515   ; todo se guarda
	push bc			;1516
	push de			;1517
	push hl			;1518
	push af			;1519
	ld a,(0c045h)		;151a   ; el estilo de 0xC045-0xC047 a B, C, H
	ld b,a			;151d
	ld a,(0c046h)		;151e   ; A = 0xC046 estilo_colores (colores de la cadena)
	ld c,a			;1521
	ld a,(0c047h)		;1522   ; A = 0xC047 estilo_fuente (fuente de la cadena)
	ld h,a			;1525
	pop af			;1526
	call letra_con_fuente		;1527   ; pinta la letra
	pop hl			;152a
	pop de			;152b
	pop bc			;152c
	pop af			;152d
	ret			;152e
pinta_letra_1bit:		; La letra de 1 bit HL pasada a SCREEN 5 (colores en el C alterno) y llevada a la VRAM en DE (D = y, E = x)
	exx			;152f   ; se guarda el C alterno (el fondo)
	push bc			;1530   ; el C alterno (el fondo)...
	exx			;1531
	push bc			;1532   ; ...y los normales se guardan
	push de			;1533
	push hl			;1534
	push de			;1535
	call letra_a_4bits_b		;1536   ; a 4 bits en 0xCC90
	pop de			;1539   ; DE = el sitio
	ld b,d			;153a   ; D <-> E
	ld d,e			;153b   ; D = x, E = y
	ld e,b			;153c
	srl d		;153d   ; (y * 256 + x) / 2
	rr e		;153f
	ld hl,0cc90h		;1541   ; la letra a 4 bits
	call bloque_8x8_b		;1544   ; a la VRAM, 8 filas de 4 bytes
	pop hl			;1547
	ld bc,00008h		;1548   ; HL a la letra siguiente
	add hl,bc			;154b
	pop de			;154c
	pop bc			;154d
	exx			;154e   ; el C alterno como estaba
	pop bc			;154f
	exx			;1550
	ret			;1551
letra_a_4bits_b:		; Como letra_a_4bits: bit puesto = C (fondo y tinta en el C de los dos juegos de registros)
	ld b,008h		;1552   ; 8 filas
	ld de,0cc90h		;1554   ; a 0xCC90
L_1557:
	push bc			;1557   ; las filas que quedan
	push hl			;1558
	ex de,hl			;1559
	ld a,(de)			;155a   ; la fila de 1 bit
	ld d,a			;155b
	ld b,004h		;155c   ; 4 bytes de 2 puntos
L_155E:
	ld a,c			;155e   ; la tinta (C)
	rl d		;155f   ; el punto de la izquierda
	jr c,L_1566		;1561
	exx			;1563   ; apagado: el fondo (el C alterno)
	ld a,c			;1564
	exx			;1565
L_1566:
	rld		;1566   ; el nibble entra en (HL)
	ld a,c			;1568
	rl d		;1569   ; el segundo punto
	jr c,L_1570		;156b
	exx			;156d
	ld a,c			;156e
	exx			;156f
L_1570:
	rld		;1570   ; el segundo nibble
	inc hl			;1572   ; el byte siguiente
	djnz L_155E		;1573
	ex de,hl			;1575
	pop hl			;1576   ; la fila siguiente de la letra
	inc hl			;1577
	pop bc			;1578
	djnz L_1557		;1579
	ret			;157b
bloque_8x8_b:		; 8 filas de 4 bytes de 0xCC90 a la VRAM DE (128 bytes entre filas)
	push de			;157c
	ld b,008h		;157d   ; 8 filas
L_157F:
	push bc			;157f   ; las filas que quedan
	ld bc,00004h		;1580   ; 4 bytes: 8 puntos
	call ram_a_vram		;1583   ; la fila a la VRAM
	ex de,hl			;1586
	ld bc,00080h		;1587   ; 128 bytes: la linea de abajo
	add hl,bc			;158a
	ex de,hl			;158b
	pop bc			;158c
	djnz L_157F		;158d
	pop de			;158f
	ret			;1590

; ----------------------------------------------------------------------
; =====  Disolvencia: la imagen aparece punto a punto en orden revuelto  =====
; ----------------------------------------------------------------------
disolvencia_empieza:		; 0xC95A = HL (esquina), 0xC95C = DE (tamano), 0xC95E = 0x80 pasadas. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld (0c95ah),hl		;1591   ; 0xC95A disolv_esquina = HL (la esquina del recuadro de la disolvencia (x, y))
	ld (0c95ch),de		;1594   ; 0xC95C disolv_tamano = DE (ancho y alto de la disolvencia)
	ld a,080h		;1598
	ld (0c95eh),a		;159a   ; 0xC95E disolv_pasadas = A (pasadas que quedan)
	ret			;159d
disolvencia_paso:		; Una pasada: B puntos de una fila, saltando 9 cada vez (y 0x17 entre pasadas), copiados de 1 x 1 con LMMM
	ld a,(0c95ch)		;159e   ; B = el ancho
	ld b,a			;15a1
	ld a,(0c95fh)		;15a2   ; H = la fila de la pasada
	ld h,a			;15a5
	ld a,(0c95ah)		;15a6   ; L = la x de la esquina
	ld l,a			;15a9
L_15AA:
	ld a,(0c960h)		;15aa   ; el salto revuelto: + 9
	add a,009h		;15ad   ; + 9 cada punto
	ld (0c960h),a		;15af   ; 0xC960 disolv_salto = A (el salto revuelto entre puntos)
	add a,h			;15b2   ; + la fila de la pasada
	add a,01fh		;15b3   ; la y de la fuente (0x1F por debajo y dentro de 128)
	and 07fh		;15b5
	ld h,a			;15b7   ; H = la y del punto (de 0 a 127)
	push hl			;15b8
	add a,000h		;15b9
	ld h,a			;15bb
	push bc			;15bc
	ld e,l			;15bd   ; DE = el mismo punto en el destino
	ld d,h			;15be
	ld bc,00101h		;15bf   ; un punto
	ld a,048h		;15c2   ; LMMM de la pagina 1 a la 0 (0x48)
	push hl			;15c4   ; se guarda
	call en_recuadro		;15c5   ; dentro del recuadro?
	call c,copia_lmmm		;15c8   ; dentro: se copia
	pop hl			;15cb
	ld a,h			;15cc   ; la misma x, 128 lineas mas abajo
	add a,080h		;15cd   ; la misma y en la mitad de abajo (+ 128)
	ld h,a			;15cf
	ld e,l			;15d0
	ld d,h			;15d1
	ld bc,00101h		;15d2   ; 1 x 1
	ld a,048h		;15d5   ; LMMM de la pagina 1 a la 0
	call en_recuadro		;15d7
	call c,copia_lmmm		;15da   ; dentro: se copia
	pop bc			;15dd
	pop hl			;15de
	inc l			;15df   ; la x siguiente
	djnz L_15AA		;15e0   ; B puntos
	ld hl,0c95fh		;15e2   ; la fila de la proxima pasada: + 0x17
	ld a,(hl)			;15e5   ; la fila de la pasada siguiente
	add a,017h		;15e6
	and 07fh		;15e8
	ld (hl),a			;15ea
	ld hl,0c95eh		;15eb   ; una pasada menos
	dec (hl)			;15ee   ; una pasada menos
	ret			;15ef
en_recuadro:		; Acarreo si la y (H) cae dentro del alto 0xC95D desde 0xC95B (o si no hay alto)
	push af			;15f0
	push hl			;15f1
	ld a,(0c95dh)		;15f2   ; sin alto: todo vale
	or a			;15f5
	jr z,L_1607		;15f6
	ld a,h			;15f8   ; la y...
	ld hl,0c95bh		;15f9
	sub (hl)			;15fc   ; ...menos la de arriba del recuadro
	ld hl,0c95dh		;15fd
	cp (hl)			;1600   ; dentro del alto?
	jr c,L_1607		;1601
	pop hl			;1603   ; fuera: sin acarreo
	pop af			;1604
	or a			;1605
	ret			;1606
L_1607:
	pop hl			;1607   ; dentro: acarreo
	pop af			;1608
	scf			;1609
	ret			;160a
fuente_a_vram:		; La fuente de 0x165B (0x580 bytes: 176 letras de 8 x 8 a 1 bit) a la VRAM 0x1FA80
	ld a,003h		;160b   ; 0xFAF6 = 3: con 0xFA80 da 0x1FA80
	ld (0faf6h),a		;160d   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,0165bh		;1610   ; HL = desde (RAM) (ram_a_vram)
	ld de,0fa80h		;1613   ; DE = a (VRAM) (ram_a_vram)
	ld bc,00580h		;1616   ; BC = cuantos bytes (ram_a_vram)
	call ram_a_vram		;1619
	ret			;161c
fuente_a_ram:		; 0x280 bytes de HL a 0x7000 y la fuente de 0x165B detras (0x7280): la fuente entera en la RAM
	ld de,07000h		;161d   ; 0x280 bytes de HL...
	ld bc,00280h		;1620   ; ...a 0x7000
	ldir		;1623
fuente_a_7280:		; La fuente de 0x165B a 0x7280
	ld hl,0165bh		;1625   ; la fuente...
	ld de,07280h		;1628   ; ...a 0x7280
	ld bc,00580h		;162b   ; 176 letras de 8 bytes
	ldir		;162e
	ret			;1630
fuente_pintada:		; Pinta las 176 letras de la fuente en la VRAM tres veces, con los colores 0x2F, 0x21 y 0x01 (en y 0xD0, 0xA0 y 0x70 de la pagina de 0x18000)
	ld a,003h		;1631
	ld (0faf6h),a		;1633   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld bc,0b02fh		;1636   ; 176 letras, colores 0x2F
	ld de,080d0h		;1639   ; DE = donde (y, x) (letras)
	ld hl,0165bh		;163c   ; HL = las letras de 1 bit (letras)
	call letras		;163f
	ld bc,0b021h		;1642   ; colores 0x21
	ld de,080a0h		;1645   ; DE = donde (y, x) (letras)
	ld hl,0165bh		;1648   ; HL = las letras de 1 bit (letras)
	call letras		;164b
	ld bc,0b001h		;164e   ; colores 0x01
	ld de,08070h		;1651   ; DE = donde (y, x) (letras)
	ld hl,0165bh		;1654   ; HL = las letras de 1 bit (letras)
	call letras		;1657
	ret			;165a

; ----------------------------------------------------------------------
; DATOS fuente: La fuente: 176 letras de 8 x 8 a 1 bit (8 bytes cada una)
;   0x165b..0x1bdb  (1408 bytes)
DATA_fuente:
	defb 000h,01ch,036h,063h,063h,063h,036h,01ch	; 165b  ..6ccc6.
	defb 000h,00ch,01ch,01ch,00ch,00ch,00ch,00ch	; 1663  ........
	defb 000h,03eh,063h,003h,01eh,030h,060h,07fh	; 166b  .>c..0`.
	defb 000h,03eh,063h,003h,01eh,003h,063h,03eh	; 1673  .>c...c>
	defb 000h,00eh,01eh,036h,066h,07fh,006h,006h	; 167b  ...6f...
	defb 000h,07fh,060h,07eh,003h,003h,063h,03eh	; 1683  ..`~..c>
	defb 000h,01eh,030h,060h,07eh,063h,063h,03eh	; 168b  ..0`~cc>
	defb 000h,07fh,043h,046h,00ch,018h,018h,018h	; 1693  ..CF....
	defb 000h,03ch,062h,072h,03ch,04fh,043h,03eh	; 169b  .<br<OC>
	defb 000h,03eh,063h,063h,03fh,003h,006h,03ch	; 16a3  .>cc?..<
	defb 000h,01ch,036h,063h,063h,07fh,063h,063h	; 16ab  ..6cc.cc
	defb 000h,07eh,063h,063h,07eh,063h,063h,07eh	; 16b3  .~cc~cc~
	defb 000h,01eh,033h,060h,060h,060h,033h,01eh	; 16bb  ..3```3.
	defb 000h,07ch,066h,063h,063h,063h,066h,07ch	; 16c3  .|fcccf|
	defb 000h,03fh,030h,030h,03eh,030h,030h,03fh	; 16cb  .?00>00?
	defb 000h,03fh,030h,030h,03eh,030h,030h,030h	; 16d3  .?00>000
	defb 000h,01fh,030h,060h,067h,063h,033h,01fh	; 16db  ..0`gc3.
	defb 000h,063h,063h,063h,07fh,063h,063h,063h	; 16e3  .ccc.ccc
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch	; 16eb  .<.....<
	defb 000h,007h,007h,007h,007h,007h,047h,03eh	; 16f3  ......G>
	defb 000h,063h,066h,06ch,078h,07ch,06eh,067h	; 16fb  .cflx|ng
	defb 000h,030h,030h,030h,030h,030h,030h,03fh	; 1703  .000000?
	defb 000h,063h,077h,07fh,06bh,063h,063h,063h	; 170b  .cw.kccc
	defb 000h,063h,073h,07bh,06fh,067h,063h,063h	; 1713  .cs{ogcc
	defb 000h,03eh,063h,063h,063h,063h,063h,03eh	; 171b  .>ccccc>
	defb 000h,07eh,063h,063h,063h,07eh,060h,060h	; 1723  .~ccc~``
	defb 000h,03eh,063h,063h,063h,06fh,066h,03dh	; 172b  .>cccof=
	defb 000h,07eh,063h,063h,066h,07ch,06eh,067h	; 1733  .~ccf|ng
	defb 000h,03eh,063h,060h,03eh,003h,063h,03eh	; 173b  .>c`>.c>
	defb 000h,07eh,018h,018h,018h,018h,018h,018h	; 1743  .~......
	defb 000h,063h,063h,063h,063h,063h,063h,03eh	; 174b  .cccccc>
	defb 000h,063h,063h,063h,063h,036h,01ch,008h	; 1753  .cccc6..
	defb 000h,06bh,06bh,07fh,07fh,036h,036h,036h	; 175b  .kk..666
	defb 000h,063h,077h,03eh,01ch,03eh,077h,063h	; 1763  .cw>.>wc
	defb 000h,033h,033h,033h,01eh,00ch,00ch,00ch	; 176b  .333....
	defb 000h,07fh,007h,00eh,01ch,038h,070h,07fh	; 1773  .....8p.
	defb 010h,03eh,010h,01eh,033h,055h,059h,02ah	; 177b  .>..3UY*
	defb 000h,000h,042h,041h,041h,041h,050h,020h	; 1783  ..BAAAP
	defb 000h,03ch,000h,07ch,002h,002h,004h,018h	; 178b  .<.|....
	defb 000h,008h,03eh,004h,008h,014h,024h,043h	; 1793  ..>...$C
	defb 000h,010h,03ah,011h,03ch,052h,052h,024h	; 179b  ..:.<RR$
	defb 000h,020h,024h,07ah,029h,029h,028h,050h	; 17a3  . $z))(P
	defb 000h,010h,07eh,008h,07eh,004h,040h,03ch	; 17ab  ..~.~.@<
	defb 000h,004h,008h,010h,020h,010h,008h,004h	; 17b3  .... ...
	defb 000h,044h,05eh,044h,044h,044h,044h,028h	; 17bb  .D^DDDD(
	defb 000h,03ch,002h,004h,000h,000h,020h,01eh	; 17c3  .<.... .
	defb 000h,010h,07eh,008h,03ch,046h,040h,038h	; 17cb  ..~.<F@8
	defb 000h,020h,020h,020h,021h,021h,022h,01ch	; 17d3  .   !!".
	defb 000h,004h,07eh,004h,01ch,01ch,004h,018h	; 17db  ..~.....
	defb 000h,024h,024h,07fh,024h,024h,020h,01eh	; 17e3  .$$.$$ .
	defb 000h,012h,014h,07fh,008h,010h,010h,00ch	; 17eb  ........
	defb 000h,020h,070h,027h,020h,020h,028h,047h	; 17f3  . p'  (G
	defb 000h,008h,07eh,010h,03ch,062h,002h,01ch	; 17fb  ..~.<b..
	defb 000h,000h,01eh,061h,001h,001h,002h,00ch	; 1803  ...a....
	defb 000h,07fh,004h,008h,010h,010h,010h,00eh	; 180b  ........
	defb 000h,020h,026h,018h,020h,040h,040h,03eh	; 1813  . &. @@>
	defb 000h,022h,071h,024h,024h,04ch,016h,00ch	; 181b  ."q$$L..
	defb 000h,040h,04fh,040h,040h,040h,048h,027h	; 1823  .@O@@@H'
	defb 000h,024h,02eh,035h,059h,059h,056h,025h	; 182b  .$.5YYV%
	defb 000h,020h,02eh,071h,021h,027h,069h,026h	; 1833  . .q!'i&
	defb 000h,01ch,02ah,049h,049h,049h,051h,022h	; 183b  ..*IIIQ"
	defb 000h,044h,05eh,044h,044h,04ch,056h,02ch	; 1843  .D^DDLV,
	defb 000h,010h,074h,027h,044h,044h,044h,038h	; 184b  ..t'DDD8
	defb 000h,010h,00ch,004h,008h,045h,045h,018h	; 1853  .....EE.
	defb 000h,000h,010h,028h,044h,002h,001h,000h	; 185b  ...(D...
	defb 000h,05eh,044h,05eh,044h,04ch,056h,02ch	; 1863  .^D^DLV,
	defb 000h,03eh,004h,03eh,004h,01ch,026h,018h	; 186b  .>.>..&.
	defb 000h,030h,012h,012h,03eh,053h,052h,024h	; 1873  .0..>SR$
	defb 000h,010h,07ch,010h,073h,052h,061h,03eh	; 187b  ..|.sRa>
	defb 000h,022h,02eh,033h,055h,055h,059h,02ah	; 1883  .".3UUY*
	defb 000h,010h,078h,020h,078h,022h,022h,01ch	; 188b  ..x x"".
	defb 000h,024h,01fh,075h,011h,012h,008h,008h	; 1893  .$.u....
	defb 000h,008h,05eh,055h,065h,045h,04eh,024h	; 189b  ..^UeEN$
	defb 000h,010h,00eh,008h,008h,038h,04ch,032h	; 18a3  .....8L2
	defb 000h,008h,004h,010h,01eh,021h,001h,00eh	; 18ab  .....!..
	defb 000h,022h,022h,022h,022h,002h,004h,018h	; 18b3  .""""...
	defb 000h,03ch,008h,010h,03ch,042h,01ah,01ch	; 18bb  .<..<B..
	defb 000h,020h,028h,074h,024h,024h,065h,022h	; 18c3  . (t$$e"
	defb 000h,03ch,008h,010h,03ch,042h,002h,01ch	; 18cb  .<..<B..
	defb 000h,020h,02eh,071h,021h,021h,061h,022h	; 18d3  . .q!!a"
	defb 000h,008h,03eh,010h,03ah,00ch,030h,01eh	; 18db  ..>.:.0.
	defb 000h,008h,010h,020h,038h,024h,045h,042h	; 18e3  ... 8$EB
	defb 000h,000h,004h,01eh,008h,01eh,02bh,01dh	; 18eb  ......+.
	defb 000h,000h,000h,000h,022h,021h,021h,010h	; 18f3  ...."!!.
	defb 000h,000h,00ch,000h,00ch,012h,002h,004h	; 18fb  ........
	defb 000h,000h,010h,008h,03ch,008h,018h,024h	; 1903  ....<..$
	defb 000h,000h,010h,03ah,011h,03ch,052h,024h	; 190b  ...:.<R$
	defb 000h,000h,012h,014h,01eh,032h,008h,008h	; 1913  .....2..
	defb 000h,000h,008h,05ch,02ah,02ah,00ch,010h	; 191b  ...\**..
	defb 000h,000h,008h,00eh,008h,018h,02ch,012h	; 1923  ......,.
	defb 000h,000h,000h,01ch,062h,002h,004h,008h	; 192b  ....b...
	defb 000h,07fh,001h,00ah,00ch,008h,010h,020h	; 1933  .......
	defb 000h,003h,00ch,018h,068h,008h,008h,008h	; 193b  ....h...
	defb 000h,008h,07fh,041h,042h,002h,004h,018h	; 1943  ...AB...
	defb 000h,000h,07fh,008h,008h,008h,008h,07fh	; 194b  ........
	defb 000h,004h,07fh,00ch,00ch,014h,024h,04ch	; 1953  ......$L
	defb 000h,008h,03fh,009h,009h,011h,011h,022h	; 195b  ..?...."
	defb 000h,010h,07eh,008h,008h,03fh,004h,004h	; 1963  ..~..?..
	defb 000h,01fh,021h,041h,001h,002h,004h,018h	; 196b  ..!A....
	defb 000h,020h,03fh,022h,042h,002h,004h,018h	; 1973  . ?"B...
	defb 000h,000h,07fh,001h,001h,001h,001h,07fh	; 197b  ........
	defb 000h,022h,07fh,022h,022h,022h,004h,018h	; 1983  ."."""..
	defb 000h,060h,010h,061h,011h,002h,00ch,070h	; 198b  .`.a...p
	defb 000h,07fh,001h,002h,004h,00ch,012h,061h	; 1993  .......a
	defb 000h,020h,07fh,021h,022h,022h,020h,01fh	; 199b  . .!"" .
	defb 000h,041h,021h,021h,011h,002h,004h,018h	; 19a3  .A!!....
	defb 000h,01fh,011h,071h,009h,006h,004h,038h	; 19ab  ...q...8
	defb 000h,006h,078h,008h,07fh,008h,008h,070h	; 19b3  ..x....p
	defb 000h,051h,051h,051h,029h,002h,004h,038h	; 19bb  .QQQ)..8
	defb 000h,03eh,000h,07fh,004h,004h,008h,030h	; 19c3  .>.....0
	defb 000h,020h,020h,038h,024h,022h,020h,020h	; 19cb  .  8$"
	defb 000h,004h,07fh,004h,004h,004h,008h,030h	; 19d3  .......0
	defb 000h,000h,03eh,000h,000h,000h,000h,07fh	; 19db  ..>.....
	defb 000h,07fh,001h,011h,00ah,004h,01ah,061h	; 19e3  .......a
	defb 000h,03eh,000h,07fh,002h,01ch,02ah,049h	; 19eb  .>....*I
	defb 000h,002h,002h,002h,002h,004h,008h,070h	; 19f3  .......p
	defb 000h,024h,024h,022h,022h,022h,041h,041h	; 19fb  .$$"""AA
	defb 000h,040h,043h,07ch,040h,040h,040h,03fh	; 1a03  .@C|@@@?
	defb 000h,07fh,001h,001h,001h,002h,004h,018h	; 1a0b  ........
	defb 000h,010h,028h,024h,044h,002h,001h,001h	; 1a13  ..($D...
	defb 000h,008h,07fh,008h,02ah,02ah,02ah,049h	; 1a1b  ....***I
	defb 000h,07fh,001h,001h,002h,014h,008h,004h	; 1a23  ........
	defb 000h,03ch,003h,038h,006h,000h,03ch,003h	; 1a2b  .<.8..<.
	defb 000h,010h,010h,020h,022h,042h,041h,07fh	; 1a33  ... "BA.
	defb 000h,002h,022h,012h,00ch,00ch,012h,060h	; 1a3b  .."....`
	defb 000h,07fh,010h,010h,07fh,010h,010h,00fh	; 1a43  ........
	defb 000h,020h,07fh,021h,022h,014h,010h,010h	; 1a4b  . .!"...
	defb 000h,000h,07ch,004h,004h,004h,004h,07fh	; 1a53  ..|.....
	defb 000h,000h,07fh,001h,07fh,001h,001h,07fh	; 1a5b  ........
	defb 000h,07fh,000h,07fh,001h,002h,004h,018h	; 1a63  ........
	defb 000h,021h,021h,021h,021h,001h,002h,004h	; 1a6b  .!!!!...
	defb 000h,008h,028h,028h,029h,029h,04ah,04ch	; 1a73  ..(())JL
	defb 000h,040h,040h,040h,040h,042h,04ch,070h	; 1a7b  .@@@@BLp
	defb 000h,000h,07fh,041h,041h,041h,041h,07fh	; 1a83  ...AAAA.
	defb 000h,07fh,041h,041h,001h,002h,004h,018h	; 1a8b  ..AA....
	defb 000h,07fh,001h,07fh,001h,002h,004h,038h	; 1a93  .......8
	defb 000h,060h,011h,001h,001h,002h,004h,078h	; 1a9b  .`.....x
	defb 000h,000h,000h,01eh,002h,00ch,008h,010h	; 1aa3  ........
	defb 000h,000h,000h,002h,00ch,038h,008h,008h	; 1aab  .....8..
	defb 000h,000h,000h,008h,03eh,022h,002h,00ch	; 1ab3  ....>"..
	defb 000h,000h,000h,000h,03eh,008h,008h,03eh	; 1abb  ....>..>
	defb 000h,000h,000h,004h,03eh,00ch,014h,024h	; 1ac3  ....>..$
	defb 000h,000h,000h,010h,07eh,012h,014h,010h	; 1acb  ....~...
	defb 000h,000h,000h,000h,038h,008h,008h,07eh	; 1ad3  ....8..~
	defb 000h,000h,000h,03eh,002h,03eh,002h,03eh	; 1adb  ...>.>.>
	defb 000h,000h,000h,02ah,02ah,002h,004h,018h	; 1ae3  ...**...
	defb 000h,014h,03fh,054h,03eh,015h,07eh,014h	; 1aeb  ..?T>.~.
	defb 000h,071h,052h,074h,008h,017h,025h,047h	; 1af3  .qRt..%G
	defb 000h,024h,07eh,024h,024h,07eh,024h,000h	; 1afb  .$~$$~$.
	defb 000h,038h,04ch,04ch,018h,010h,000h,010h	; 1b03  .8LL....
	defb 000h,018h,018h,018h,010h,010h,000h,010h	; 1b0b  ........
	defb 000h,000h,000h,000h,018h,018h,000h,000h	; 1b13  ........
	defb 000h,000h,008h,008h,000h,008h,008h,000h	; 1b1b  ........
	defb 000h,004h,008h,010h,020h,010h,008h,004h	; 1b23  .... ...
	defb 000h,020h,010h,008h,004h,008h,010h,020h	; 1b2b  . .....
	defb 000h,000h,008h,008h,03eh,008h,008h,000h	; 1b33  ....>...
	defb 000h,000h,000h,000h,03eh,000h,000h,000h	; 1b3b  ....>...
	defb 000h,000h,022h,014h,008h,014h,022h,000h	; 1b43  .."...".
	defb 000h,000h,018h,000h,07eh,000h,018h,000h	; 1b4b  ....~...
	defb 000h,000h,000h,03eh,000h,03eh,000h,000h	; 1b53  ...>.>..
	defb 000h,03ch,020h,020h,020h,020h,000h,000h	; 1b5b  .<    ..
	defb 000h,000h,000h,004h,004h,004h,004h,03ch	; 1b63  .......<
	defb 000h,07ch,044h,05ch,050h,070h,000h,000h	; 1b6b  .|D\Pp..
	defb 000h,000h,000h,00eh,00ah,03ah,022h,03eh	; 1b73  .....:">
	defb 000h,000h,01ch,023h,042h,014h,008h,004h	; 1b7b  ...#B...
	defb 000h,001h,002h,004h,008h,010h,020h,040h	; 1b83  ...... @
	defb 000h,07fh,03eh,03eh,01ch,01ch,008h,008h	; 1b8b  ..>>....
	defb 000h,008h,008h,01ch,01ch,03eh,03eh,07fh	; 1b93  .....>>.
	defb 000h,040h,070h,07ch,07fh,07ch,070h,040h	; 1b9b  .@p|.|p@
	defb 000h,002h,00eh,03eh,07eh,03eh,00eh,002h	; 1ba3  ...>~>..
	defb 000h,000h,000h,000h,000h,030h,010h,020h	; 1bab  .....0.
	defb 000h,000h,000h,000h,000h,000h,030h,030h	; 1bb3  ......00
	defb 000h,0a0h,050h,000h,000h,000h,000h,000h	; 1bbb  ..P.....
	defb 000h,070h,050h,070h,000h,000h,000h,000h	; 1bc3  .pPp....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 1bcb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 1bd3  ........

; ======================================================================
; CODIGO 0x1bdb..0x1d27  (332 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Ventana que se abre o se cierra (2 puntos por paso, con HMMM)  =====
; ----------------------------------------------------------------------
abre_ventana:		; Apunta un efecto de ventana: IX, HL, DE, BC, IY y A (modo) en 0xC966-0xC970; 0xC971 = 1 (en marcha)
	ld (0c966h),ix		;1bdb   ; 0xC966 vent_fuente = IX (efecto de ventana: el punto de la fuente)
	ld (0c968h),hl		;1bdf   ; 0xC968 vent_destino = HL (efecto de ventana: el punto del destino)
	ld (0c96ah),de		;1be2   ; 0xC96A vent_final = DE (efecto de ventana: el tamano al acabar)
	ld (0c96ch),bc		;1be6   ; 0xC96C vent_tamano = BC (efecto de ventana: el tamano de ahora)
	ld (0c96eh),iy		;1bea   ; 0xC96E vent_espera = IY (efecto de ventana: cuadros entre pasos)
	ld (0c970h),a		;1bee   ; 0xC970 vent_modo = A (efecto de ventana: 0 crece, 1 mengua, 2 baja)
	ld a,(0c96eh)		;1bf1   ; A = 0xC96E vent_espera (efecto de ventana: cuadros entre pasos)
	ld (0c972h),a		;1bf4   ; 0xC972 vent_cuenta = A (efecto de ventana: cuadros que quedan para el paso)
	ld a,001h		;1bf7
	ld (0c971h),a		;1bf9   ; 0xC971 vent_marcha = A (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	ret			;1bfc
ventana_paso:		; Cada cuadro: cuando acaba la espera (0xC972), un paso del efecto segun el modo (0xC970: 1, 2 u otro)
	ld a,(0c971h)		;1bfd   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;1c00   ; nada en marcha
	ret z			;1c01
	ld hl,0c972h		;1c02   ; HL apunta a 0xC972 vent_cuenta (efecto de ventana: cuadros que quedan para el paso)
	ld a,(hl)			;1c05
	or a			;1c06
	jr z,ventana_seguida		;1c07
	dec (hl)			;1c09   ; espera entre pasos
	ret nz			;1c0a
	ld a,(0c96eh)		;1c0b   ; A = 0xC96E vent_espera (efecto de ventana: cuadros entre pasos)
	ld (hl),a			;1c0e
L_1C0F:
	ld a,(0c970h)		;1c0f   ; A = 0xC970 vent_modo (efecto de ventana: 0 crece, 1 mengua, 2 baja)
	dec a			;1c12
	jp z,ventana_mengua		;1c13
	dec a			;1c16
	jp z,ventana_baja		;1c17
	jp ventana_crece		;1c1a
ventana_seguida:		; El efecto entero sin esperar a la interrupcion (pausa de 0x300 vueltas entre pasos)
	call L_1C0F		;1c1d
	ld a,(0c971h)		;1c20   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	or a			;1c23
	ret z			;1c24
	ld bc,00300h		;1c25
L_1C28:
	dec bc			;1c28   ; una pausa de 0x300 vueltas
	ld a,c			;1c29
	or b			;1c2a
	jr nz,L_1C28		;1c2b
	jp ventana_seguida		;1c2d   ; el paso siguiente
ventana_crece:		; Modo 0: 2 puntos mas cada paso, copiando desde la pagina de la imagen
	ld hl,0c969h		;1c30
	ld a,(hl)			;1c33
	add a,002h		;1c34   ; 2 puntos mas
	ld (hl),a			;1c36
	ld a,(0c971h)		;1c37   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	cp 002h		;1c3a
	jr z,L_1C64		;1c3c
	ld a,(hl)			;1c3e
	cp 002h		;1c3f
	jr z,L_1C5F		;1c41
	ld hl,(0c966h)		;1c43   ; HL = 0xC966 vent_fuente (efecto de ventana: el punto de la fuente)
	ld de,(0c968h)		;1c46   ; DE = 0xC968 vent_destino (efecto de ventana: el punto del destino)
	ld bc,(0c96ch)		;1c4a   ; BC = 0xC96C vent_tamano (efecto de ventana: el tamano de ahora)
	ld a,b			;1c4e
	add a,d			;1c4f
	ld b,a			;1c50   ; BC = ancho x alto (copia_hmmm)
	ld a,h			;1c51
	sub d			;1c52
	ld h,a			;1c53   ; HL = desde (x, y) (copia_hmmm)
	ld d,000h		;1c54   ; DE = a (x, y) (copia_hmmm)
	ld a,(0c96fh)		;1c56   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;1c59   ; copia la parte nueva
	jp ventana_acabo		;1c5c
L_1C5F:
	ld a,002h		;1c5f
	ld (0c971h),a		;1c61   ; 0xC971 vent_marcha = A (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
L_1C64:
	ld hl,(0c966h)		;1c64   ; HL = 0xC966 vent_fuente (efecto de ventana: el punto de la fuente)
	dec h			;1c67
	dec h			;1c68
	ld de,(0c968h)		;1c69   ; DE = a (x, y) (copia_hmmm)
	dec d			;1c6d
	dec d			;1c6e
	ld bc,(0c96ch)		;1c6f   ; BC = ancho x alto (copia_hmmm)
	inc b			;1c73
	inc b			;1c74
	ld a,(0c96fh)		;1c75   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;1c78
ventana_acabo:		; Acaba cuando el tamano llega al final (0xC96B)
	ld a,(0c969h)		;1c7b   ; A = 0xC969 vent_destino+1 (efecto de ventana: el punto del destino)
	ld hl,0c96bh		;1c7e
	cp (hl)			;1c81
	ret nz			;1c82
L_1C83:
	xor a			;1c83
	ld (0c971h),a		;1c84   ; 0xC971 vent_marcha = A (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	ret			;1c87
ventana_mengua:		; Modo 1: 2 puntos menos cada paso
	ld hl,0c969h		;1c88
	ld a,(hl)			;1c8b
	sub 002h		;1c8c
	ld (hl),a			;1c8e
	ld a,(0c971h)		;1c8f   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	cp 002h		;1c92
	jr z,L_1CBB		;1c94
	ld a,(0c96dh)		;1c96   ; A = 0xC96D vent_tamano+1 (efecto de ventana: el tamano de ahora)
	add a,(hl)			;1c99
	cp 0feh		;1c9a
	jr z,L_1CB6		;1c9c
	ld hl,(0c966h)		;1c9e   ; HL = desde (x, y) (copia_hmmm)
	ld de,(0c968h)		;1ca1   ; DE = a (x, y) (copia_hmmm)
	ld bc,(0c96ch)		;1ca5   ; BC = 0xC96C vent_tamano (efecto de ventana: el tamano de ahora)
	ld a,b			;1ca9
	neg		;1caa
	ld b,a			;1cac   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c96fh)		;1cad   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;1cb0
	jp ventana_acabo		;1cb3
L_1CB6:
	ld a,002h		;1cb6
	ld (0c971h),a		;1cb8   ; 0xC971 vent_marcha = A (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
L_1CBB:
	ld hl,(0c966h)		;1cbb   ; HL = desde (x, y) (copia_hmmm)
	ld de,(0c968h)		;1cbe   ; DE = a (x, y) (copia_hmmm)
	ld bc,(0c96ch)		;1cc2   ; BC = ancho x alto (copia_hmmm)
	inc b			;1cc6
	inc b			;1cc7
	ld a,(0c96fh)		;1cc8   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;1ccb
	jp ventana_acabo		;1cce
ventana_baja:		; Modo 2: crece 2 lineas hacia abajo cada paso
	ld hl,0c968h		;1cd1   ; HL apunta a 0xC968 vent_destino (efecto de ventana: el punto del destino)
	ld a,(hl)			;1cd4
	add a,002h		;1cd5   ; 2 lineas mas
	ld (hl),a			;1cd7
	ld a,(0c971h)		;1cd8   ; A = 0xC971 vent_marcha (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
	cp 002h		;1cdb
	jr z,L_1D05		;1cdd
	ld a,(hl)			;1cdf
	cp 002h		;1ce0
	jr z,L_1D00		;1ce2
	ld hl,(0c966h)		;1ce4   ; HL = 0xC966 vent_fuente (efecto de ventana: el punto de la fuente)
	ld de,(0c968h)		;1ce7   ; DE = 0xC968 vent_destino (efecto de ventana: el punto del destino)
	ld bc,(0c96ch)		;1ceb   ; BC = 0xC96C vent_tamano (efecto de ventana: el tamano de ahora)
	ld a,c			;1cef
	add a,e			;1cf0
	ld c,a			;1cf1   ; BC = ancho x alto (copia_hmmm)
	ld a,l			;1cf2
	sub e			;1cf3
	ld l,a			;1cf4   ; HL = desde (x, y) (copia_hmmm)
	ld e,000h		;1cf5   ; DE = a (x, y) (copia_hmmm)
	ld a,(0c96fh)		;1cf7   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;1cfa   ; copia la parte nueva
	jp ventana_acabo_v		;1cfd
L_1D00:
	ld a,002h		;1d00
	ld (0c971h),a		;1d02   ; 0xC971 vent_marcha = A (efecto de ventana: 0 parado, 1 en marcha, 2 ultimo paso)
L_1D05:
	ld hl,(0c966h)		;1d05   ; HL = 0xC966 vent_fuente (efecto de ventana: el punto de la fuente)
	dec l			;1d08
	dec l			;1d09
	ld de,(0c968h)		;1d0a   ; DE = a (x, y) (copia_hmmm)
	dec e			;1d0e
	dec e			;1d0f
	ld bc,(0c96ch)		;1d10   ; BC = ancho x alto (copia_hmmm)
	inc c			;1d14
	inc c			;1d15
	ld a,(0c96fh)		;1d16   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call copia_hmmm		;1d19
ventana_acabo_v:		; Acaba cuando el alto llega al final (0xC96A)
	ld a,(0c968h)		;1d1c   ; A = 0xC968 vent_destino (efecto de ventana: el punto del destino)
	ld hl,0c96ah		;1d1f   ; HL apunta a 0xC96A vent_final (efecto de ventana: el tamano al acabar)
	cp (hl)			;1d22
	ret nz			;1d23
	jp L_1C83		;1d24

; ----------------------------------------------------------------------
; DATOS relleno: Ceros hasta el final del nucleo (los 15 sectores leidos
;   llegan a 0x1FFF)
;   0x1d27..0x2000  (729 bytes)
DATA_relleno:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1da7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1db7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dd7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1de7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1df7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ea7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1eb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ec7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ed7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ee7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ef7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fa7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fd7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fe7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ff7  .........
