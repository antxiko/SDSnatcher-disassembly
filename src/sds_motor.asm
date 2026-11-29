; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - motor (se ejecuta en 0x0200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00200


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l1440h:	equ 0x01440
l1460h:	equ 0x01460
l17b6h:	equ 0x017b6
l17ceh:	equ 0x017ce
l17d4h:	equ 0x017d4
l17ebh:	equ 0x017eb
l181ah:	equ 0x0181a
l1832h:	equ 0x01832
l183ah:	equ 0x0183a
l1851h:	equ 0x01851
l3000h:	equ 0x03000
l3271h:	equ 0x03271

; ======================================================================
; CODIGO 0x0200..0x0348  (328 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El motor de la partida (disco 1, 0x1E1 x31, en 0x0200): tabla de 49 entradas  =====
; ----------------------------------------------------------------------
L_0200:
	jp motor_arranca		;0200
L_0203:
	jp L_3117		;0203
L_0206:
	jp L_3137		;0206
L_0209:
	jp cambio_quieto		;0209
L_020C:
	jp L_20F1		;020c
L_020F:
	jp L_3B4F		;020f
L_0212:
	jp evento_6000		;0212
L_0215:
	jp L_31E0		;0215
L_0218:
	jp 0802dh		;0218   ; -> partida L_802D
L_021B:
	jp L_31A7		;021b
L_021E:
	jp evento_6004_doble		;021e
L_0221:
	jp nada		;0221
L_0224:
	jp L_31AD		;0224
L_0227:
	jp L_3156		;0227
L_022A:
	jp 08036h		;022a   ; -> partida L_8036
L_022D:
	jp L_26E8		;022d
L_0230:
	jp L_310B		;0230
L_0233:
	jp L_3105		;0233
L_0236:
	jp L_30FE		;0236
L_0239:
	jp L_31B3		;0239
L_023C:
	jp marco_nucleo		;023c
L_023F:
	jp evento_6004		;023f
L_0242:
	jp carga_modo_2		;0242
L_0245:
	jp carga_modo_0		;0245
L_0248:
	jp evento_6000_c		;0248
L_024B:
	jp evento_6000_e		;024b
L_024E:
	jp evento_6000_d		;024e
L_0251:
	jp evento_6000_b		;0251
L_0254:
	jp 08039h		;0254   ; -> partida L_8039
L_0257:
	jp sonido_si		;0257
L_025A:
	jp L_1116		;025a
L_025D:
	jp sonido_vuelve		;025d
L_0260:
	jp 0803ch		;0260   ; -> partida L_803C
L_0263:
	jp fundido_2		;0263
L_0266:
	jp L_30FB		;0266
L_0269:
	jp 08042h		;0269   ; -> partida L_8042
L_026C:
	jp 08045h		;026c   ; -> partida L_8045
L_026F:
	jp 08048h		;026f   ; -> partida L_8048
L_0272:
	jp L_397C		;0272
L_0275:
	jp vida_baja_c090		;0275
L_0278:
	jp evento_6000_f		;0278
L_027B:
	jp 08054h		;027b   ; -> partida L_8054
L_027E:
	jp 0805ah		;027e   ; -> partida L_805A
L_0281:
	jp L_3111		;0281
L_0284:
	jp sube_nivel		;0284
L_0287:
	jp al_final		;0287
L_028A:
	jp fundido_1		;028a
L_028D:
	jp L_32CA		;028d
L_0290:
	jp L_2C2F		;0290
evento_6004_doble:		; Llama al codigo del banco 13 (0x6004) entre dos grupos de carga (0xDA33, 0xDA36), con el sonido 0xF9 y la bandera 0x1108
	call carga_modo_2		;0293   ; la RAM
	call bandera_1108_1		;0296   ; bandera 0x1108 = 1
	ld hl,0da33h		;0299   ; el grupo de carga de 0xDA33
	call carga_grupo		;029c
	ld a,0f9h		;029f   ; el sonido 0xF9
	call L_0257		;02a1
	call cartucho_12_13_p1_nucleo		;02a4   ; bancos 12-13 en la pagina 1
	call 06004h		;02a7   ; -> ev92 L_6004 o ev3F ev3F_entra_2 o ev74 L_6004 o ev75 L_6004 o ev8A ev8A_entra_2 o ev91 0x6004 | el codigo del banco 13
	call carga_modo_2		;02aa
	ld hl,0da36h		;02ad   ; el grupo de 0xDA36
	call carga_grupo		;02b0
	ld a,0f9h		;02b3
	call L_0257		;02b5
	call carga_modo_0		;02b8   ; la RAM otra vez
	xor a			;02bb
bandera_1108:		; Pone la bandera 0x1108 = A (0x18E1)
	ld de,01108h		;02bc   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp pon_variable		;02bf
bandera_1108_1:		; Bandera 0x1108 = 1
	ld a,001h		;02c2
	jr bandera_1108		;02c4
evento_6000:		; Bancos 12-13 en la pagina 1 y salta al codigo del banco 13 (0x6000)
	call cartucho_12_13_p1_nucleo		;02c6
	jp 06000h		;02c9   ; -> ev92 ev92_entra o ev3F ev3F_entra_1 o ev74 ev74_tragaperras o ev75 ev75_entra o ev8A ev8A_entra_1 o ev91 ev91_entra
evento_6004:		; Bancos 12-13 en la pagina 1 y salta a 0x6004
	call cartucho_12_13_p1_nucleo		;02cc
	jp 06004h		;02cf   ; -> ev92 L_6004 o ev3F ev3F_entra_2 o ev74 L_6004 o ev75 L_6004 o ev8A ev8A_entra_2 o ev91 0x6004
evento_6000_b:		; Igual que evento_6000 (otra entrada de la tabla)
	call cartucho_12_13_p1_nucleo		;02d2
	jp 06000h		;02d5   ; -> ev92 ev92_entra o ev3F ev3F_entra_1 o ev74 ev74_tragaperras o ev75 ev75_entra o ev8A ev8A_entra_1 o ev91 ev91_entra
evento_6000_c:		; Igual que evento_6000
	call cartucho_12_13_p1_nucleo		;02d8
	jp 06000h		;02db   ; -> ev92 ev92_entra o ev3F ev3F_entra_1 o ev74 ev74_tragaperras o ev75 ev75_entra o ev8A ev8A_entra_1 o ev91 ev91_entra
evento_6000_d:		; Igual que evento_6000
	call cartucho_12_13_p1_nucleo		;02de
	jp 06000h		;02e1   ; -> ev92 ev92_entra o ev3F ev3F_entra_1 o ev74 ev74_tragaperras o ev75 ev75_entra o ev8A ev8A_entra_1 o ev91 ev91_entra
evento_6000_e:		; Igual que evento_6000
	call cartucho_12_13_p1_nucleo		;02e4
	jp 06000h		;02e7   ; -> ev92 ev92_entra o ev3F ev3F_entra_1 o ev74 ev74_tragaperras o ev75 ev75_entra o ev8A ev8A_entra_1 o ev91 ev91_entra
evento_6000_f:		; Igual que evento_6000
	call cartucho_12_13_p1_nucleo		;02ea
	jp 06000h		;02ed   ; -> ev92 ev92_entra o ev3F ev3F_entra_1 o ev74 ev74_tragaperras o ev75 ev75_entra o ev8A ev8A_entra_1 o ev91 ev91_entra
sube_nivel:		; Bandera 0x10FF = 0; si el valor de la tabla del nivel (0xCE80) cambio respecto de 0xCE81, bandera 0x10FF = 1
	xor a			;02f0   ; A = 0
	ld de,010ffh		;02f1   ; la bandera 0x10FF
	call pon_variable		;02f4
	ld a,(0ce80h)		;02f7   ; el nivel
	call vida_maxima		;02fa   ; calcula
	ld c,a			;02fd
	ld a,(0ce81h)		;02fe   ; el de antes
	cp c			;0301   ; igual: nada
	ret z			;0302
	ld a,001h		;0303   ; A = 1
	ld de,010ffh		;0305   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp pon_variable		;0308
nada:		; ret (una entrada vacia de la tabla)
	ret			;030b
motor_arranca:		; Arranque del motor: registros del VDP, pantalla, el controlador de sonido, la interrupcion propia (0x03C3) y la partida (nueva: 0x335D)
	call registros_vdp_m		;030c   ; los registros del VDP
	xor a			;030f   ; A = 0
	call color_borde_m		;0310   ; pantalla
	ld a,001h		;0313   ; 0xC010 = 1
	ld (0c010h),a		;0315   ; 0xC010 con_sprites = A (distinto de 0: se ven los sprites)
	xor a			;0318   ; 0xC0D8 = 0
	ld (0c0d8h),a		;0319
	call carga_sonido_m		;031c   ; el controlador de sonido
	ld hl,003c3h		;031f   ; la interrupcion: jp 0x03C3 en 0x38
	ld (00039h),hl		;0322
	ld a,0c3h		;0325   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;0327
	ei			;032a   ; en marcha
	ld a,(0dd1eh)		;032b   ; 0xDD1E: 0 partida nueva
	or a			;032e
	call z,L_335D		;032f   ; nueva: prepara la partida
	jp bucle_juego		;0332   ; al bucle del juego
registros_vdp_m:		; Los 10 pares (registro, valor) de 0x0348 al VDP
	ld b,00ah		;0335   ; 10 registros
	ld hl,00348h		;0337
L_033A:
	push bc			;033a
	ld c,(hl)			;033b   ; C = el registro...
	inc hl			;033c
	ld b,(hl)			;033d   ; ...B = el valor
	inc hl			;033e
	push hl			;033f
	call vdp_registro_m		;0340   ; al VDP (y a su copia de la BIOS)
	pop hl			;0343
	pop bc			;0344
	djnz L_033A		;0345
	ret			;0347

; ----------------------------------------------------------------------
; DATOS tabla_vdp_m: 10 pares (registro, valor) del VDP del motor
;   0x0348..0x035c  (20 bytes)
DATA_tabla_vdp_m:
	defb 000h,006h	; 0348
	defb 001h,022h	; 034a
	defb 008h,00ah	; 034c
	defb 009h,080h	; 034e
	defb 007h,00fh	; 0350
	defb 002h,01fh	; 0352
	defb 005h,0dfh	; 0354
	defb 00bh,000h	; 0356
	defb 006h,037h	; 0358
	defb 017h,000h	; 035a

; ======================================================================
; CODIGO 0x035c..0x03e8  (140 bytes)
; ======================================================================


carga_sonido_m:		; Lee el controlador de sonido y sus datos (0x80 x14 al banco 8 + 0x400, 0x8E y 0x9E x16 a los 9 y 10) y lo arranca (0x4400)
	call cartucho_en_1_y_2_nucleo		;035c   ; cartucho en las paginas 1 y 2
	call cartucho_12_15_nucleo		;035f   ; bancos 12-15
	call modo_3f_nucleo		;0362   ; RAM escribible
	ld hl,04000h		;0365   ; 0x4000-0x43FF a cero
	ld de,04001h		;0368
	ld bc,003ffh		;036b
	ld (hl),000h		;036e
	ldir		;0370
	ld a,008h		;0372   ; banco 8
	call banco_8000_nucleo		;0374
	ld de,08400h		;0377   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;037a   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;037c   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00e00h		;037f   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,00080h		;0382   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,02fh		;0385   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;0387   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld a,009h		;038a   ; banco 9
	call banco_8000_nucleo		;038c
	ld de,08000h		;038f   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;0392   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;0394   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01000h		;0397   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,0008eh		;039a   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,02fh		;039d   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;039f   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld a,00ah		;03a2   ; banco 10
	call banco_8000_nucleo		;03a4
	ld de,08000h		;03a7   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;03aa   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;03ac   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,01000h		;03af   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,0009eh		;03b2   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,02fh		;03b5   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;03b7   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	call bancos_8_11_nucleo		;03ba   ; bancos 8-11
	call 04400h		;03bd   ; -> sonido sonido_arranca | arranca el controlador
	jp ram_en_1_y_2_nucleo		;03c0   ; la RAM otra vez
interrupcion_m:		; La interrupcion del motor: guarda todo, 0x0403, recupera, lee el S#1 (0x03EB)
	di			;03c3   ; sin interrupciones
	push af			;03c4   ; AF...
	ex af,af'			;03c5   ; AF'
	push af			;03c6
	push bc			;03c7   ; BC, DE, HL
	push de			;03c8
	push hl			;03c9
	exx			;03ca   ; los alternos
	push bc			;03cb
	push de			;03cc
	push hl			;03cd
	push ix		;03ce   ; IX, IY
	push iy		;03d0
	call cada_cuadro_m		;03d2   ; lo de cada cuadro
	pop iy		;03d5   ; todo como estaba
	pop ix		;03d7
	pop hl			;03d9
	pop de			;03da
	pop bc			;03db
	exx			;03dc   ; los alternos
	pop hl			;03dd   ; los normales
	pop de			;03de
	pop bc			;03df
	pop af			;03e0
	ex af,af'			;03e1   ; AF'
	pop af			;03e2
	call lee_s1		;03e3   ; el S#1 (linea)
	ei			;03e6   ; interrupciones
	ret			;03e7

; ----------------------------------------------------------------------
; DATOS sin_trazar_03E8: 3 bytes de codigo que el trazado no alcanza: call
;   00000h
;   0x03e8..0x03eb  (3 bytes)
DATA_sin_trazar_03E8:
	defb 0cdh,000h,000h	; 03e8

; ======================================================================
; CODIGO 0x03eb..0x0522  (311 bytes)
; ======================================================================


lee_s1:		; Lee el S#0 del VDP (con R#15 = 0)
	push af			;03eb
	push bc			;03ec
	ld a,(00006h)		;03ed   ; el puerto de control
	inc a			;03f0
	ld c,a			;03f1
	xor a			;03f2   ; R#15 = 0
	out (c),a		;03f3
	ld a,08fh		;03f5
	out (c),a		;03f7   ; al registro R#15 puntero de estado
	ld a,(00006h)		;03f9   ; el de estado
	inc a			;03fc
	ld c,a			;03fd
	in a,(c)		;03fe   ; leido
	pop bc			;0400
	pop af			;0401
	ret			;0402
cada_cuadro_m:		; Si es un VBLANK (S#0 bit 7): la pagina que se ve (R#2 por 0xC028), 0x04F4, 0x0526, 0x0550, el sonido y los contadores
	ld hl,(00006h)		;0403   ; los puertos del VDP
	inc h			;0406
	inc l			;0407
	ld c,h			;0408
	xor a			;0409
	ld c,h			;040a
	out (c),a		;040b
	ld a,08fh		;040d
	out (c),a		;040f   ; al registro R#15 puntero de estado
	ld c,l			;0411
	in a,(c)		;0412   ; lee S#0 interrupcion de cuadro
	rla			;0414   ; bit 7: VBLANK?
	jr c,L_0418		;0415
	ret			;0417
L_0418:
	ld a,(00007h)		;0418   ; el puerto de control
	inc a			;041b
	ld c,a			;041c
	ld a,(0c028h)		;041d   ; la pagina de ahora...
	rrca			;0420
	rrca			;0421
	rrca			;0422
	and 060h		;0423   ; ...a los bits 5-6 de R#2
	or 01fh		;0425
	out (c),a		;0427   ; R#2: la pagina que se ve
	ld a,082h		;0429
	out (c),a		;042b   ; al registro R#2 tabla de nombres
	call destello_cuadro		;042d   ; lo de cada cuadro
	call cambia_sprites		;0430
	call paleta_si_toca		;0433
	call sonido_cuadro_nucleo		;0436   ; el sonido
cuenta_cuadro_m:		; Los contadores de cada cuadro: 0xC03C, 0xC014, 0xC042, 0xC016, 0xC053, 0xC03F = 1, 0xC0B4
	ld hl,0c03ch		;0439   ; 0xC03C: el cuadro (lo mira espera_cuadro)
	inc (hl)			;043c
	ld hl,0c014h		;043d   ; 0xC014: otro contador de cuadros
	inc (hl)			;0440
	ld hl,0c042h		;0441   ; 0xC042: la cuenta de espera_n
	ld a,(hl)			;0444
	or a			;0445   ; ya en cero: no baja
	jr z,L_0449		;0446
	dec (hl)			;0448
L_0449:
	ld hl,(0c016h)		;0449   ; 0xC016: la cuenta (de 16 bits) de espera_hl
	ld a,h			;044c
	or l			;044d
	jr z,L_0454		;044e
	dec hl			;0450
	ld (0c016h),hl		;0451
L_0454:
	ld hl,0c053h		;0454   ; HL apunta a 0xC053 cuenta_c053 (cuenta de cuadros que baja)
	ld a,(hl)			;0457
	or a			;0458
	jr z,L_045C		;0459
	dec (hl)			;045b
L_045C:
	ld a,001h		;045c
	ld (0c03fh),a		;045e   ; 0xC03F cuadro_paso = A (1 en cada interrupcion)
	ld hl,0c0b4h		;0461
	ld a,(hl)			;0464
	or a			;0465
	jr z,L_0469		;0466
	dec (hl)			;0468
L_0469:
	ret			;0469
sonido_cuadro_nucleo:		; Cada cuadro (desde la interrupcion): pone el cartucho con los bancos 8-11 y llama al controlador (0x4406); deja todo como estaba
	ld a,(0c037h)		;046a   ; 0xC037: hay una peticion de sonido a medias (pide_sonido): este cuadro no
	or a			;046d   ; hay una peticion a medias: fuera
	ret nz			;046e   ; dentro: fuera
	ld a,(0c019h)		;046f   ; 0xC019: ya dentro (no se reentra)
	or a			;0472   ; ya dentro: fuera
	ret nz			;0473   ; ya dentro: fuera
	ld a,001h		;0474   ; dentro
	ld (0c019h),a		;0476   ; dentro
	ld hl,(0dd02h)		;0479   ; HL = 0xDD02 slot_pagina1 (el slot puesto en la pagina 1)
	push hl			;047c   ; se guardan los slots...
	ld a,(0dd01h)		;047d   ; A = 0xDD01 modo_cartucho (el ultimo valor puesto en el registro de modo 0xBFFE)
	push af			;0480   ; ...el modo...
	ld hl,(0dd04h)		;0481   ; HL = 0xDD04 banco_4000 (el banco del cartucho en 0x4000)
	push hl			;0484   ; ...y los bancos
	ld hl,(0dd06h)		;0485   ; HL = 0xDD06 banco_8000 (el banco del cartucho en 0x8000)
	push hl			;0488
	call L_04D7		;0489   ; el cartucho en las paginas 1 y 2
	call modo_20_m		;048c   ; modo 0x20
	ld a,008h		;048f   ; bancos 8, 9, 10 y 11 en 0x4000, 0x6000, 0x8000 y 0xA000
	ld (05000h),a		;0491   ; 0x5000 = banco 8
	inc a			;0494   ; el siguiente
	ld (07000h),a		;0495   ; 0x7000 = banco 9
	inc a			;0498   ; banco 10
	ld (09000h),a		;0499   ; 0x9000 = banco 10
	inc a			;049c   ; banco 11
	ld (0b000h),a		;049d   ; 0xB000 = banco 11
	call modo_3f_m		;04a0   ; modo 0x3F: toda la RAM del cartucho se escribe
	ei			;04a3   ; con interrupciones: el controlador puede tardar
	call 04406h		;04a4   ; -> sonido sonido_cuadro | el controlador: un cuadro de musica y efectos
	di			;04a7   ; sin interrupciones otra vez
	call modo_20_m		;04a8   ; otra vez modo 0x20 para cambiar de banco
	pop hl			;04ab   ; los bancos de antes
	ld a,h			;04ac   ; el banco de 0xA000 de antes
	ld (0b000h),a		;04ad   ; a 0xB000
	ld a,l			;04b0   ; el de 0x8000
	ld (09000h),a		;04b1   ; el de 0x8000
	pop hl			;04b4
	ld a,h			;04b5   ; el de 0x6000
	ld (07000h),a		;04b6   ; el de 0x6000
	ld a,l			;04b9   ; el de 0x4000
	ld (05000h),a		;04ba   ; el de 0x4000
	pop af			;04bd   ; el modo de antes: bit 0 de 0xDD01 (0x3F o 0x20)
	rra			;04be
	push af			;04bf
	call nc,modo_20_m		;04c0
	pop af			;04c3
	call c,modo_3f_m		;04c4
	pop hl			;04c7   ; los slots de antes en las paginas 1...
	push hl			;04c8
	ld a,l			;04c9
	call L_04E5		;04ca
	pop hl			;04cd   ; ...y 2
	ld a,h			;04ce
	call L_04E0		;04cf
	xor a			;04d2   ; fuera
	ld (0c019h),a		;04d3
	ret			;04d6
L_04D7:
	ld a,(0dd00h)		;04d7   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	call L_04E5		;04da
	ld a,(0dd00h)		;04dd   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
L_04E0:
	ld h,080h		;04e0
	jp 00024h		;04e2   ; BIOS ENASLT - Switches to specified slot and page definitively
L_04E5:
	ld h,040h		;04e5
	jp 00024h		;04e7   ; BIOS ENASLT - Switches to specified slot and page definitively
modo_20_m:		; Registro de modo del cartucho (0xBFFE) = 0x20
	ld a,020h		;04ea
	jr L_04F0		;04ec
modo_3f_m:		; Registro de modo = 0x3F
	ld a,03fh		;04ee
L_04F0:
	ld (0bffeh),a		;04f0
	ret			;04f3
destello_cuadro:		; Si hay destello (0xC0E0), cada cuadro un color de borde de la tabla 0x0522 segun la cuenta (0xC0E1); al acabar, R#7 = 0
	ld a,(0c0e0h)		;04f4   ; hay destello?
	or a			;04f7
	ret z			;04f8
	call espera_orden_m		;04f9   ; que acabe la orden
	ld hl,0c0e1h		;04fc   ; la cuenta
	dec (hl)			;04ff
	jr z,destello_acaba		;0500   ; acabo
	ld a,(hl)			;0502   ; cada 2 cuadros...
	rra			;0503
	and 003h		;0504   ; ...uno de 4 colores
	ld e,a			;0506
	ld d,000h		;0507
	ld hl,00522h		;0509   ; la tabla
	add hl,de			;050c
	ld a,(hl)			;050d
pon_borde:		; R#7 (borde) = A
	ex af,af'			;050e
	ld a,(00007h)		;050f
	inc a			;0512
	ld c,a			;0513
	ex af,af'			;0514
	out (c),a		;0515
	ld a,092h		;0517   ; R#7
	out (c),a		;0519
	ret			;051b
destello_acaba:		; 0xC0E0 = 0 y borde negro
	xor a			;051c
	ld (0c0e0h),a		;051d   ; 0xC0E0 destello = A (destello del borde en marcha)
	jr pon_borde		;0520

; ----------------------------------------------------------------------
; DATOS colores_destello: 4 colores de borde del destello
;   0x0522..0x0526  (4 bytes)
DATA_colores_destello:
	defb 004h,000h,00ch,000h	; 0522

; ======================================================================
; CODIGO 0x0526..0x05b1  (139 bytes)
; ======================================================================


cambia_sprites:		; Si 0xDD23 lo pide, cambia de tablas de sprites (atributos 0x6E00/0xEE00, colores 0x6C00/0xEC00): doble bufer de sprites
	ld hl,0dd23h		;0526   ; hay que cambiar?
	ld a,(hl)			;0529
	or a			;052a
	ret z			;052b
	ld (hl),000h		;052c   ; una vez
	ld hl,(0c024h)		;052e   ; cual se usa ahora
	bit 7,h		;0531
	ld hl,06e00h		;0533   ; la de abajo
	ld de,06c00h		;0536
	ld bc,0010bh		;0539
	jr nz,L_0546		;053c
	ld hl,0ee00h		;053e   ; la de arriba
	ld de,0ec00h		;0541
	ld b,000h		;0544
L_0546:
	ld (0c026h),hl		;0546   ; las nuevas
	ld (0c024h),de		;0549   ; 0xC024 sprites_colores = DE (tabla de colores de los sprites en uso)
	jp vdp_registro_di		;054d   ; a los registros del VDP
paleta_si_toca:		; Si 0xC036 lo pide, la copia de la paleta (0xC343) al VDP
	ld hl,0c036h		;0550   ; toca?
	ld a,(hl)			;0553
	ld (hl),000h		;0554   ; una vez
	and a			;0556
	ret z			;0557
	call espera_orden_m		;0558   ; que acabe la orden
	ld hl,0c343h		;055b   ; la copia de la paleta
	ld b,010h		;055e
	ld a,000h		;0560
paleta_lista_m:		; B colores de 2 bytes desde HL a partir del color A
	ld d,(hl)			;0562   ; rojo y azul
	inc hl			;0563
	ld e,(hl)			;0564   ; verde
	inc hl			;0565
	push af			;0566
	call color_m		;0567   ; al VDP
	pop af			;056a
	inc a			;056b   ; el siguiente
	djnz paleta_lista_m		;056c
	ret			;056e
color_m:		; El color A = D (RB), E (G) en el VDP
	push bc			;056f
	push hl			;0570
	ld b,a			;0571   ; B = el color
	ld a,(00007h)		;0572   ; el puerto de control
	inc a			;0575
	ld c,a			;0576
	out (c),b		;0577   ; R#16
	ld a,090h		;0579   ; con el bit 7
	out (c),a		;057b   ; al registro R#16 puntero de paleta
	inc c			;057d   ; el de la paleta
	out (c),d		;057e   ; rojo y azul
	push af			;0580   ; pausa
	pop af			;0581
	out (c),e		;0582   ; verde
	pop hl			;0584
	pop bc			;0585
	ret			;0586
espera_orden_m:		; Espera a que acabe la orden del VDP (S#2 bit 0)
	ld hl,(00006h)		;0587   ; los puertos del VDP
	inc h			;058a
	inc l			;058b
	ld c,h			;058c
	ld a,002h		;058d   ; R#15 = 2
	out (c),a		;058f
	ld a,08fh		;0591
	out (c),a		;0593   ; al registro R#15 puntero de estado
	ld c,l			;0595
	in a,(c)		;0596   ; S#2
	ex af,af'			;0598
	ld c,h			;0599
	xor a			;059a   ; R#15 = 0
	out (c),a		;059b
	ld a,08fh		;059d
	out (c),a		;059f
	ex af,af'			;05a1
	rra			;05a2   ; CE al acarreo
	jr c,espera_orden_m		;05a3
	ret			;05a5
espera_n_m:		; Espera A cuadros (0xC042)
	ld (0c042h),a		;05a6   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
L_05A9:
	ei			;05a9
	ld a,(0c042h)		;05aa   ; A = 0xC042 cuenta_n_m (cuenta de cuadros que baja)
	or a			;05ad
	jr nz,L_05A9		;05ae
	ret			;05b0

; ----------------------------------------------------------------------
; DATOS sin_trazar_05B1: 12 bytes de codigo que el trazado no alcanza: ld
;   (0c016h),hl; ei; ld hl,(0c016h); ld a,h; or l; jr nz,$-6
;   0x05b1..0x05bd  (12 bytes)
DATA_sin_trazar_05B1:
	defb 022h,016h,0c0h,0fbh,02ah,016h,0c0h,07ch,0b5h,020h,0f8h,0c9h	; 05b1  "...*..|. ..

; ======================================================================
; CODIGO 0x05bd..0x075e  (417 bytes)
; ======================================================================


espera_cuadro_m:		; Espera a la siguiente interrupcion (0xC03C cambia)
	push hl			;05bd
	push af			;05be
	ld hl,0c03ch		;05bf   ; HL apunta a 0xC03C cuadro_m (sube en cada interrupcion)
	ld a,(hl)			;05c2
L_05C3:
	ei			;05c3   ; interrupciones
	cp (hl)			;05c4   ; cambio?
	jr z,L_05C3		;05c5   ; no: espera
	pop af			;05c7   ; AF
	pop hl			;05c8   ; HL
	ret			;05c9   ; vuelve

; ----------------------------------------------------------------------
; =====  Cargar ficheros del disco por grupos (sector 5) o por numero (directorio, sectores 1-4)  =====
; ----------------------------------------------------------------------
carga_grupo:		; Carga el grupo HL (disco, ficheros..., 0xFF): pide el disco, lee cada fichero, con la interrupcion parada y los slots y bancos guardados
	ld a,(0c0cch)		;05ca   ; 0xC0CC bit 0: sin preparar la pantalla
	rra			;05cd
	jr c,L_05D8		;05ce
	call bandera_10a7		;05d0   ; pantalla
	push hl			;05d3
	call L_025D		;05d4
	pop hl			;05d7
L_05D8:
	di			;05d8   ; sin interrupciones
	ld a,0c9h		;05d9   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;05db   ; ...mientras se usa el disco
	ld (0c040h),hl		;05de   ; 0xC040: el grupo
	ld hl,(0dd02h)		;05e1   ; slots...
	push hl			;05e4   ; se guardan los slots
	ld a,(0dd01h)		;05e5   ; ...modo...
	push af			;05e8   ; el modo
	ld hl,(0dd04h)		;05e9   ; ...y bancos se guardan
	push hl			;05ec   ; los bancos
	ld hl,(0dd06h)		;05ed   ; HL = 0xDD06 banco_8000 (el banco del cartucho en 0x8000)
	push hl			;05f0
	call lee_grupo		;05f1   ; lee el grupo
	call cartucho_en_1_y_2_nucleo		;05f4   ; el cartucho
	call modo_20_nucleo		;05f7   ; modo 0x20
	pop hl			;05fa   ; los bancos de antes
	ld a,h			;05fb   ; 0xB000
	ld (0b000h),a		;05fc
	ld (0dd07h),a		;05ff   ; 0xDD07 banco_a000 = A (el banco del cartucho en 0xA000)
	ld a,l			;0602   ; 0x9000
	ld (09000h),a		;0603
	ld (0dd06h),a		;0606   ; 0xDD06 banco_8000 = A (el banco del cartucho en 0x8000)
	pop hl			;0609
	ld a,h			;060a   ; 0x7000
	ld (07000h),a		;060b
	ld (0dd05h),a		;060e   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	ld a,l			;0611   ; 0x5000
	ld (05000h),a		;0612
	ld (0dd04h),a		;0615   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	pop af			;0618   ; el modo de antes
	call modo_por_bit0_nucleo		;0619
	pop hl			;061c   ; los slots de antes
	push hl			;061d
	ld a,l			;061e
	call slot_pagina1_nucleo		;061f
	pop af			;0622
	call slot_pagina2_nucleo		;0623
	ld a,0c3h		;0626   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;0628
	ei			;062b
	ret			;062c
carga_grupo_hl:		; 0xC040 = HL y carga el grupo
	ld (0c040h),hl		;062d   ; 0xC040 grupo_ptr = HL (el grupo de carga)
lee_grupo:		; Pide el disco del grupo y lee sus ficheros
	ld hl,(0c040h)		;0630   ; HL = 0xC040 grupo_ptr (el grupo de carga)
	call pide_disco_m		;0633
	jp lee_ficheros		;0636
pide_disco_m:		; (HL) = el disco del grupo: 0 vale cualquiera de los tres; si no, hasta que el sector 0 diga ese numero ("NO.n")
	ld a,(hl)			;0639   ; el disco que quiere
	or a			;063a
	jr z,cualquier_disco		;063b   ; 0: cualquiera
	call lee_sector0		;063d   ; lee el sector 0
	ld a,(0d71dh)		;0640   ; su numero
	sub 030h		;0643
	cp (hl)			;0645   ; el que se queria
	ret z			;0646
	push hl			;0647
	call aviso_disco_m		;0648   ; si no, el aviso
	pop hl			;064b
	jr pide_disco_m		;064c
cualquier_disco:		; Vale cualquiera de los discos 1-3; si no, pide el 1
	call lee_sector0		;064e
	ld a,(0d71dh)		;0651   ; el numero
	sub 031h		;0654
	cp 003h		;0656   ; 1-3: vale
	ret c			;0658
	push hl			;0659
	ld hl,0d680h		;065a   ; si no, el 1
	ld (hl),001h		;065d
	call aviso_disco_m		;065f
	pop hl			;0662
	jr pide_disco_m		;0663
lee_sector0:		; Lee el sector 0 en 0xD700 y espera 256 cuadros
	push hl			;0665
	ld bc,00000h		;0666   ; el sector 0
	ld a,001h		;0669   ; 1 sector
	ld de,0d700h		;066b   ; a 0xD700
	call lee_sectores_m		;066e
	call espera_256		;0671
	pop hl			;0674
	ret			;0675
directorio_primero:		; Lee la primera parte del directorio y espera
	call directorio_0		;0676
espera_256:		; 256 cuadros de H.TIMI
	ld b,000h		;0679   ; 256 veces
L_067B:
	push bc			;067b   ; un cuadro de H.TIMI...
	call 0fd9fh		;067c   ; ...a mano
	pop bc			;067f
	djnz L_067B		;0680   ; 256 veces
	ret			;0682
directorio_0:		; 0xC02E = 0 (el fichero 0) y su entrada
	xor a			;0683
	ld (0c02eh),a		;0684   ; 0xC02E fichero = A (el fichero que se lee)
	jr lee_fichero		;0687
lee_ficheros:		; Los ficheros del grupo uno tras otro (hasta 0xFF)
	push hl			;0689
	call aviso_leyendo		;068a   ; pantalla de espera
	pop hl			;068d
	inc hl			;068e
	ld a,(hl)			;068f   ; el primero
	ld (0c02eh),a		;0690   ; 0xC02E fichero = A (el fichero que se lee)
	push hl			;0693
	call parte_directorio		;0694   ; su parte del directorio
	pop hl			;0697
L_0698:
	ld a,(hl)			;0698   ; el siguiente
	ld (0c02eh),a		;0699   ; 0xC02E fichero = A (el fichero que se lee)
	cp 0ffh		;069c   ; 0xFF: fin
	jr z,directorio_primero		;069e
	push hl			;06a0
	call lee_fichero		;06a1   ; lo lee
	pop hl			;06a4
	inc hl			;06a5
	jr L_0698		;06a6
lee_fichero:		; El fichero 0xC02E: su entrada en el directorio (si no es la parte que hay en 0xD700, la lee) y lo lee segun sus banderas
	ld a,(0c02eh)		;06a8   ; el fichero
	ld hl,0c02ch		;06ab   ; menos el primero de la parte que hay leida (0xC02C)
	sub (hl)			;06ae
	cp 040h		;06af   ; dentro de las 64?
	jr c,L_06B8		;06b1
	call parte_directorio		;06b3   ; si no, la parte que toca
	jr lee_fichero		;06b6
L_06B8:
	call por_8		;06b8   ; * 8
	ld de,0d700h		;06bb   ; en 0xD700
	add hl,de			;06be
	push hl			;06bf   ; IX = la entrada
	pop ix		;06c0
L_06C2:
	ld a,(0dd08h)		;06c2   ; cargando una partida?
	or a			;06c5
	jr z,L_06CD		;06c6
	bit 7,(ix+000h)		;06c8   ; bit 7: no se lee al cargar
	ret nz			;06cc
L_06CD:
	call slots_destino		;06cd   ; los slots y bancos del destino
	ld c,(ix+001h)		;06d0   ; BC = el sector
	ld b,(ix+002h)		;06d3
	ld e,(ix+004h)		;06d6   ; DE = el destino
	ld d,(ix+005h)		;06d9
	ld a,(0dd08h)		;06dc   ; A = 0xDD08 cargando_partida (1 mientras se carga una partida)
	or a			;06df
	ld a,(ix+003h)		;06e0   ; A = cuantos sectores
	jr z,L_06ED		;06e3
	bit 6,(ix+000h)		;06e5   ; bit 6 al cargar: 3 sectores
	jr z,L_06ED		;06e9
	ld a,003h		;06eb
L_06ED:
	bit 2,(ix+000h)		;06ed   ; bit 2: al cartucho o directo
	push af			;06f1
	call z,lee_directo		;06f2   ; directo
	pop af			;06f5
	call nz,lee_al_cartucho_m		;06f6   ; al cartucho por la direccion virtual
	call slots_destino		;06f9   ; los slots
	call descomprime_fichero		;06fc   ; descomprime si toca
	call ram_en_1_y_2_nucleo		;06ff   ; la RAM
	ret			;0702
slots_destino:		; La RAM (bit 2 a 0) o el cartucho con sus bancos (0x0714)
	push ix		;0703   ; se guarda
	bit 2,(ix+000h)		;0705   ; bit 2 de las banderas?
	push af			;0709   ; se guarda
	call z,ram_en_1_y_2_nucleo		;070a   ; no: la RAM
	pop af			;070d   ; A
	call nz,bancos_destino		;070e   ; si: los bancos
	pop ix		;0711   ; IX
	ret			;0713   ; vuelve
bancos_destino:		; El cartucho en las paginas 1 y 2: bancos 8-11, o 12-15 (bit 3), o 14-15 en la pagina 1 (bit 5)
	call cartucho_en_1_y_2_nucleo		;0714
	bit 3,(ix+000h)		;0717   ; bit 3
	push af			;071b
	call z,bancos_8_11_nucleo		;071c   ; bancos 8-11
	pop af			;071f
	call nz,bancos_12_15_nucleo		;0720   ; bancos 12-15
	bit 5,(ix+000h)		;0723   ; bit 5
	call nz,bancos_14_15_nucleo		;0727   ; bancos 14-15
	ret			;072a
parte_directorio:		; Lee la parte del directorio del fichero 0xC02E (sector 1 + fichero / 64) en 0xD700 y apunta su primer fichero en 0xC02C
	ld a,(0c02eh)		;072b   ; el fichero
	and 0c0h		;072e   ; sus dos bits altos...
	ld (0c02ch),a		;0730   ; ...el primero de la parte
	rlca			;0733   ; / 64...
	rlca			;0734
	inc a			;0735   ; ...+ 1: el sector
	ld c,a			;0736
	ld b,000h		;0737
	ld a,001h		;0739   ; 1 sector
	ld de,0d700h		;073b   ; a 0xD700
	jp lee_sectores_m		;073e
lee_directo:		; Lectura directa (0x081B)
	jp lee_sectores_m		;0741
lee_sin_int_m:		; Lee sectores con la interrupcion parada
	di			;0744
	push af			;0745
	ld a,0c9h		;0746   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;0748   ; ...mientras se usa el disco
	pop af			;074b
	call lee_sectores_m		;074c
	ld a,0c3h		;074f   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;0751
	ei			;0754
	ret			;0755
descomprime_fichero:		; Si el fichero lleva descompresor (+6), salta a el por la tabla de detras (6 rutinas)
	ld a,(ix+006h)		;0756   ; el descompresor
	dec a			;0759   ; 0: ninguno
	ret m			;075a
	call salta_tabla_m		;075b

; ----------------------------------------------------------------------
; DATOS saltos_075E: Tabla de saltos (6 destinos de codigo), tras el call de
;   0x075B
;   0x075e..0x076a  (12 bytes)
DATA_saltos_075E:
	defw 008b3h,008beh,01a29h,01a6dh,008c4h,008c5h	; 075e

; ======================================================================
; CODIGO 0x076a..0x07ba  (80 bytes)
; ======================================================================


aviso_disco_m:		; Escribe el aviso de meter el disco (HL) en una ventana guardando lo que tapa, espera un disparo y lo deja como estaba
	ld a,(hl)			;076a
	add a,050h		;076b   ; la letra del numero
	push af			;076d
	ld hl,03c42h		;076e   ; guarda lo que tapa la ventana...
	ld de,00050h		;0771
	ld bc,0881ch		;0774   ; ...0x881C
	ld a,(0c028h)		;0777   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	or 00ch		;077a
	call copia_hmmm_nucleo		;077c   ; en la otra pagina
	pop af			;077f
	call aviso_ventana		;0780   ; el aviso
L_0783:
	call lee_mandos_m		;0783   ; el mando
	ld a,(0c01ah)		;0786   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and 030h		;0789   ; un disparo
	jr z,L_0783		;078b
	ld hl,00050h		;078d   ; lo tapado otra vez
	ld de,03c42h		;0790
	ld bc,0881ch		;0793
	ld a,(0c028h)		;0796   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rlca			;0799
	rlca			;079a
	or 003h		;079b
	jp copia_hmmm_nucleo		;079d
aviso_letra:		; A + 0x20 y escribe el aviso
	add a,020h		;07a0
aviso_ventana:		; Pone la letra en el texto de 0x07BA y lo escribe en una ventana con marco
	ld (007c1h),a		;07a2   ; la letra en el texto
	ld hl,03c42h		;07a5   ; la ventana
	ld bc,0881ch		;07a8
	ld de,00302h		;07ab
	call L_28CF		;07ae   ; marco
	ld hl,007bah		;07b1   ; el texto
	call L_37D6		;07b4
	jp pantalla_on_m		;07b7

; ----------------------------------------------------------------------
; DATOS texto_disco_m: El aviso de meter el disco (la letra del numero en
;   0x07C1)
;   0x07ba..0x07db  (33 bytes)
DATA_texto_disco_m:
	defb 040h,046h,0bdh,0fch,0dah,0b7h,0b2h,051h,0a0h,0b8h,0e1h,0beh,07fh,086h,07bh,083h	; 07ba  @F.....Q......{.
	defb 0fch,07eh,075h,000h,058h,052h,069h,06eh,06ch,061h,0feh,06ch,069h,05ah,05ch,05eh	; 07ca  .~u.XRinla.liZ\^
	defb 0ffh	; 07da

; ======================================================================
; CODIGO 0x07db..0x07f3  (24 bytes)
; ======================================================================


aviso_leyendo:		; Si toca (0xC0CC bit 1), una ventana con el aviso de 0x07F3 (leyendo)
	ld a,(0c0cch)		;07db   ; A = 0xC0CC carga_modo (bit 0: cargar sin preparar la pantalla)
	rra			;07de
	rra			;07df
	ret c			;07e0
	ld hl,04c48h		;07e1
	ld bc,06010h		;07e4
	ld de,00302h		;07e7
	call L_28CF		;07ea
	ld hl,007f3h		;07ed
	jp L_37D6		;07f0

; ----------------------------------------------------------------------
; DATOS texto_leyendo: El aviso mientras se lee el disco
;   0x07f3..0x0801  (14 bytes)
DATA_texto_leyendo:
	defb 050h,04ch,065h,068h,05ah,05dh,062h,067h,060h,0feh,067h,068h,070h,0ffh	; 07f3  PLehZ]bg`.ghp.

; ======================================================================
; CODIGO 0x0801..0x0817  (22 bytes)
; ======================================================================


bandera_10a7:		; Bandera 0x10A7 = 1 (sin tocar A ni DE)
	push af			;0801
	push de			;0802
	ld a,001h		;0803   ; A = el valor (pon_variable)
	ld de,010a7h		;0805   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call pon_variable		;0808
	pop de			;080b
	pop af			;080c
	ret			;080d
carga_modo_0:		; 0xC0CC = 0
	xor a			;080e
carga_modo:		; 0xC0CC = A
	ld (0c0cch),a		;080f   ; 0xC0CC carga_modo = A (bit 0: cargar sin preparar la pantalla)
	ret			;0812
carga_modo_2:		; 0xC0CC = 2
	ld a,002h		;0813
	jr carga_modo		;0815

; ----------------------------------------------------------------------
; DATOS sin_trazar_0817: 4 bytes de codigo que el trazado no alcanza: ld
;   a,001h; jr $-10
;   0x0817..0x081b  (4 bytes)
DATA_sin_trazar_0817:
	defb 03eh,001h,018h,0f4h	; 0817

; ======================================================================
; CODIGO 0x081b..0x08ff  (228 bytes)
; ======================================================================


lee_sectores_m:		; Lee A sectores desde BC en DE (BDOS 1Ah y 2Fh)
	push ix		;081b
	push af			;081d
	push bc			;081e
	ld c,01ah		;081f   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;0821   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop de			;0824   ; DE = el primer sector
	pop hl			;0825   ; H = cuantos
	ld l,000h		;0826   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld c,02fh		;0828   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;082a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	pop ix		;082d
	ret			;082f
lee_al_cartucho_m:		; Lee A sectores desde BC a la direccion virtual DE en el cartucho (como lee_al_cartucho del nucleo)
	ld (0c031h),bc		;0830   ; 0xC031: el sector
	ld (0c033h),a		;0834   ; 0xC033: cuantos quedan
	ld (0c034h),de		;0837   ; 0xC034: la direccion virtual
trozo_m:		; Un trozo: los sectores que caben en lo que queda del banco
	ld a,(0c035h)		;083b   ; bits 1-4 de la parte alta: el sitio dentro del banco...
	and 01eh		;083e
	or 080h		;0840   ; ...visto en 0x8000-0x9FFF
	ld h,a			;0842
	ld l,000h		;0843
	ld (0d680h),hl		;0845   ; 0xD680 disco_pedido_m = HL (el disco que se pide)
	ld a,(0c035h)		;0848
	rra			;084b   ; sectores que caben hasta el final del banco: 16 - (bits 1-4)
	and 00fh		;084c
	or 0f0h		;084e
	neg		;0850
	ld b,a			;0852
	ld a,(0c033h)		;0853   ; los que quedan...
	cp b			;0856   ; ...si son menos, esos
	jr c,L_085A		;0857
	ld a,b			;0859
L_085A:
	ld (0d682h),a		;085a   ; 0xD682 sectores_trozo = A (sectores del trozo que se lee (lee_al_cartucho))
	ld a,(0c035h)		;085d   ; bits 5-7: el banco (0x40 = el primero)...
	and 0e0h		;0860
	sub 040h		;0862
	rlca			;0864
	rlca			;0865
	rlca			;0866
	and 003h		;0867
	add a,008h		;0869   ; ...desde el 8
	bit 3,(ix+000h)		;086b   ; bit 3 de las banderas del fichero: 4 bancos mas
	jr z,L_087B		;086f
	add a,004h		;0871
	bit 5,(ix+000h)		;0873   ; bit 5: 2 mas
	jr z,L_087B		;0877
	add a,002h		;0879
L_087B:
	ld (0cc88h),a		;087b   ; 0xCC88: el banco elegido
	call banco_8000_nucleo		;087e   ; en 0x8000
	ld a,(0d682h)		;0881   ; A = 0xD682 sectores_trozo (sectores del trozo que se lee (lee_al_cartucho))
	ld de,(0d680h)		;0884   ; DE = 0xD680 disco_pedido_m (el disco que se pide)
	ld bc,(0c031h)		;0888
	call lee_sectores_m		;088c   ; lee el trozo
	ld a,(0d682h)		;088f   ; A = 0xD682 sectores_trozo (sectores del trozo que se lee (lee_al_cartucho))
	ld b,a			;0892
	ld a,(0c033h)		;0893   ; quedan menos
	sub b			;0896
	ld (0c033h),a		;0897
	ret z			;089a   ; acabado
	ld hl,(0c031h)		;089b   ; el sector siguiente
	ld a,b			;089e
	call suma_a_hl_m		;089f
	ld (0c031h),hl		;08a2
	sla b		;08a5   ; la direccion virtual + 512 por sector
	ld c,000h		;08a7
	ld hl,(0c034h)		;08a9
	add hl,bc			;08ac
	ld (0c034h),hl		;08ad
	jp trozo_m		;08b0
descomp_1:		; Descompresor 1: RLE de 0x8000 a la RAM 0x4000 (pagina 1 en RAM): el mapa de la zona, 128 x 128 bloques
	call ram_en_1_nucleo		;08b3   ; la RAM en la pagina 1
	ld hl,08000h		;08b6   ; desde 0x8000...
	ld de,04000h		;08b9   ; ...a 0x4000
	jr rle_ram		;08bc
descomp_2:		; Descompresor 2: los graficos de 0x8000 a la VRAM (descomprime_vram)
	ld hl,08000h		;08be
	jp descomprime_vram_nucleo		;08c1
descomp_5:		; Descompresor 5: nada
	ret			;08c4
descomp_6:		; Descompresor 6: 0xA00 bytes de 0x8000 tal cual a la VRAM 0x19E00: la tabla de enemigos de la zona (0xAE00-0xB7FF del combate aparcado, ver 0x1024)
	ld a,003h		;08c5   ; 0xFAF6 = 3
	ld (0faf6h),a		;08c7   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,08000h		;08ca   ; desde 0x8000
	ld de,09e00h		;08cd   ; a 0x9E00 (con la pagina 3: R#14 = 6 | 2, 0x19E00)
	ld bc,00a00h		;08d0   ; 0xA00 bytes
	jp ram_a_vram_m		;08d3
rle_ram_otro:		; 0x80 en el RLE: la palabra siguiente es el nuevo destino
	ld e,(hl)			;08d6
	inc hl			;08d7
	ld d,(hl)			;08d8
	inc hl			;08d9
rle_ram:		; RLE a la RAM: 0 fin; 0x01-0x7F el byte siguiente n veces; 0x81-0xFF (n & 0x7F) bytes tal cual; 0x80 + palabra = otro destino
	ld a,(hl)			;08da   ; el byte de control
	and a			;08db
	ret z			;08dc   ; 0: fin
	inc hl			;08dd
	ld b,a			;08de
	and 07fh		;08df   ; sin el bit 7
	cp b			;08e1
	jr z,L_08F0		;08e2
	and a			;08e4   ; 0x80: otro destino
	jr z,rle_ram_otro		;08e5
	ld b,a			;08e7
L_08E8:
	ld a,(hl)			;08e8   ; n bytes tal cual
	inc hl			;08e9
	ld (de),a			;08ea
	inc de			;08eb
	djnz L_08E8		;08ec
	jr rle_ram		;08ee
L_08F0:
	ld a,(hl)			;08f0
	inc hl			;08f1
L_08F2:
	ld (de),a			;08f2
	inc de			;08f3
	djnz L_08F2		;08f4
	jr rle_ram		;08f6
cartucho_12_15_nucleo:		; El cartucho en las paginas 1 y 2 con los bancos 12-15. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;08f8
	call cartucho_en_1_y_2_nucleo		;08f9   ; el cartucho en las paginas 1 y 2
	jp bancos_8_11_nucleo		;08fc   ; bancos 12-15

; ----------------------------------------------------------------------
; DATOS sin_trazar_08FF: 7 bytes de codigo que el trazado no alcanza: di; call
;   00923h; jp 0094fh
;   0x08ff..0x0906  (7 bytes)
DATA_sin_trazar_08FF:
	defb 0f3h,0cdh,023h,009h,0c3h,04fh,009h	; 08ff

; ======================================================================
; CODIGO 0x0906..0x09ed  (231 bytes)
; ======================================================================


ret_suelto_nucleo:		; Un ret solo (entre dos rutinas). Ningun call ni jp lo nombra (buscado en todos los modulos)
	ret			;0906
cartucho_12_13_p1_nucleo:		; Bancos 12-13 del cartucho en la pagina 1; la pagina 2 vuelve a su slot. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;0907
	ld a,(0dd03h)		;0908   ; A = 0xDD03 slot_pagina2 (el slot puesto en la pagina 2)
	push af			;090b
	call cartucho_en_1_y_2_nucleo		;090c
	call bancos_12_13_nucleo		;090f   ; bancos 12 y 13 en 0x4000 y 0x6000
	pop af			;0912
	jr slot_pagina2_nucleo		;0913   ; la pagina 2 como estaba
cartucho_14_15_p1_nucleo:		; Bancos 14-15 en la pagina 1; la pagina 2 vuelve a su slot. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;0915
	ld a,(0dd03h)		;0916   ; A = 0xDD03 slot_pagina2 (el slot puesto en la pagina 2)
	push af			;0919
	call cartucho_en_1_y_2_nucleo		;091a
	call bancos_14_15_nucleo		;091d
	pop af			;0920
	jr slot_pagina2_nucleo		;0921
cartucho_en_1_y_2_nucleo:		; El slot del cartucho (0xDD00) en las paginas 1 y 2
	di			;0923
	call cartucho_en_1_nucleo		;0924   ; pagina 1
cartucho_en_2_nucleo:		; El cartucho en la pagina 2
	di			;0927
	ld a,(0dd00h)		;0928   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	jr slot_pagina2_nucleo		;092b
cartucho_en_1_nucleo:		; El cartucho en la pagina 1
	di			;092d
	ld a,(0dd00h)		;092e   ; A = 0xDD00 slot_cartucho (slot del cartucho de sonido (busca_cartucho; 0xFF si no hay))
	jr slot_pagina1_nucleo		;0931
ram_en_1_y_2_nucleo:		; La RAM (RAMAD1, RAMAD2) en las paginas 1 y 2
	di			;0933
	call ram_en_1_nucleo		;0934   ; la RAM en la pagina 1
L_0937:
	di			;0937
	ld a,(0f343h)		;0938   ; RAMAD2: el slot de la RAM de la pagina 2
slot_pagina2_nucleo:		; ENASLT de A en la pagina 2 (apuntado en 0xDD03)
	ld (0dd03h),a		;093b   ; 0xDD03 slot_pagina2 = A (el slot puesto en la pagina 2)
	ld h,080h		;093e   ; pagina 2
	jp 00024h		;0940   ; BIOS ENASLT - Switches to specified slot and page definitively
ram_en_1_nucleo:		; La RAM (RAMAD1) en la pagina 1
	di			;0943
	ld a,(0f342h)		;0944   ; RAMAD1: la RAM de la pagina 1
slot_pagina1_nucleo:		; ENASLT de A en la pagina 1 (apuntado en 0xDD02)
	ld (0dd02h),a		;0947   ; 0xDD02 slot_pagina1 = A (el slot puesto en la pagina 1)
	ld h,040h		;094a
	jp 00024h		;094c   ; BIOS ENASLT - Switches to specified slot and page definitively
bancos_12_15_nucleo:		; Bancos 12-15 en las cuatro ventanas (bancos_8_11 desde 12). Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;094f
	ld a,00ch		;0950   ; desde el banco 12
	jr L_0957		;0952
bancos_8_11_nucleo:		; Bancos 8, 9, 10 y 11 en 0x4000, 0x6000, 0x8000 y 0xA000 (apuntados en 0xDD04-0xDD07) y la RAM escribible
	di			;0954
	ld a,008h		;0955   ; el primero: 8...
L_0957:
	ld (0095eh),a		;0957   ; ...escrito en el ld a,n de 0x095D
	call modo_20_nucleo		;095a   ; modo 0x20 para cambiar los bancos
	ld a,000h		;095d
	ld (05000h),a		;095f   ; 0x5000: el banco de 0x4000
	ld (0dd04h),a		;0962   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	inc a			;0965
	ld (07000h),a		;0966   ; 0x7000: el de 0x6000
	ld (0dd05h),a		;0969   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	inc a			;096c
	ld (09000h),a		;096d   ; 0x9000: el de 0x8000
	ld (0dd06h),a		;0970   ; 0xDD06 banco_8000 = A (el banco del cartucho en 0x8000)
	inc a			;0973
	ld (0b000h),a		;0974   ; 0xB000: el de 0xA000
	ld (0dd07h),a		;0977   ; 0xDD07 banco_a000 = A (el banco del cartucho en 0xA000)
	jr modo_3f_nucleo		;097a   ; y modo 0x3F
bancos_12_13_nucleo:		; Bancos 12 y 13 en 0x4000 y 0x6000. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;097c
	ld a,00ch		;097d   ; bancos 12 y 13
	jr L_0984		;097f
bancos_14_15_nucleo:		; Bancos 14 y 15 en 0x4000 y 0x6000 (el primero se escribe en el ld a,n de 0x098A)
	di			;0981
	ld a,00eh		;0982   ; bancos 14 y 15
L_0984:
	ld (0098bh),a		;0984
	call modo_20_nucleo		;0987
	ld a,000h		;098a
	ld (05000h),a		;098c
	ld (0dd04h),a		;098f   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	inc a			;0992
	ld (07000h),a		;0993
	ld (0dd05h),a		;0996   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	jr modo_3f_nucleo		;0999
banco_4000_nucleo:		; A = el banco de 0x4000
	di			;099b
	ex af,af'			;099c
	call modo_20_nucleo		;099d
	ex af,af'			;09a0
	ld (05000h),a		;09a1
	ld (0dd04h),a		;09a4   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	jr modo_3f_nucleo		;09a7
banco_6000_nucleo:		; A = el banco de 0x6000. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;09a9
	ex af,af'			;09aa
	call modo_20_nucleo		;09ab
	ex af,af'			;09ae
	ld (07000h),a		;09af
	ld (0dd05h),a		;09b2   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	jr modo_3f_nucleo		;09b5
banco_8000_nucleo:		; A = el banco de 0x8000
	di			;09b7
	ex af,af'			;09b8
	call modo_20_nucleo		;09b9
	ex af,af'			;09bc
	ld (09000h),a		;09bd
	ld (0dd06h),a		;09c0   ; 0xDD06 banco_8000 = A (el banco del cartucho en 0x8000)
	jr modo_3f_nucleo		;09c3
banco_a000_nucleo:		; A = el banco de 0xA000
	di			;09c5
	ex af,af'			;09c6
	call modo_20_nucleo		;09c7
	ex af,af'			;09ca
	ld (0b000h),a		;09cb
	ld (0dd07h),a		;09ce   ; 0xDD07 banco_a000 = A (el banco del cartucho en 0xA000)
	jr modo_3f_nucleo		;09d1
modo_por_bit0_nucleo:		; Bit 0 de A: 1 = modo 0x3F, 0 = modo 0x20. Ningun call ni jp la nombra (buscado en todos los modulos)
	di			;09d3
	rra			;09d4   ; bit 0 al acarreo
	push af			;09d5
	call nc,modo_20_nucleo		;09d6   ; 0: modo 0x20
	pop af			;09d9
	call c,modo_3f_nucleo		;09da   ; 1: modo 0x3F
	ret			;09dd
modo_20_nucleo:		; Modo del cartucho 0x20 (la RAM no se escribe; los registros de banco mandan); apuntado en 0xDD01
	di			;09de
	ld a,020h		;09df   ; modo 0x20
	jr L_09E6		;09e1
modo_3f_nucleo:		; Modo del cartucho 0x3F (toda la RAM se escribe); apuntado en 0xDD01
	di			;09e3
	ld a,03fh		;09e4   ; modo 0x3F
L_09E6:
	ld (0bffeh),a		;09e6
	ld (0dd01h),a		;09e9   ; 0xDD01 modo_cartucho = A (el ultimo valor puesto en el registro de modo 0xBFFE)
	ret			;09ec

; ----------------------------------------------------------------------
; DATOS sin_trazar_09ED: 8 bytes de codigo que el trazado no alcanza: ld a,l;
;   cpl; ld l,a; ld a,h; cpl; ld h,a
;   0x09ed..0x09f5  (8 bytes)
DATA_sin_trazar_09ED:
	defb 07dh,02fh,06fh,07ch,02fh,067h,023h,0c9h	; 09ed  }/o|/g#.

; ======================================================================
; CODIGO 0x09f5..0x0a90  (155 bytes)
; ======================================================================


suma_a_hl_m:		; HL = HL + A
	add a,l			;09f5   ; L + A
	ld l,a			;09f6
	ret nc			;09f7   ; sin acarreo: ya esta
	inc h			;09f8   ; si no, H + 1
	ret			;09f9
suma_a_de_m:		; DE = DE + A
	add a,e			;09fa   ; E + A
	ld e,a			;09fb
	ret nc			;09fc
	inc d			;09fd   ; acarreo: D + 1
	ret			;09fe
salta_tabla_m:		; Salta a la entrada A de la tabla de palabras que va detras del call
	pop hl			;09ff   ; HL = la tabla (la direccion de vuelta)
salta_tabla_hl:		; Salta a la entrada A de la tabla de palabras HL
	add a,a			;0a00   ; 2 bytes por entrada
	call suma_a_hl_m		;0a01
	ld a,(hl)			;0a04   ; la palabra
	inc hl			;0a05
	ld h,(hl)			;0a06
	ld l,a			;0a07
	jp (hl)			;0a08   ; a la rutina
byte_de_tabla_m:		; A = el byte A de la tabla HL
	add a,l			;0a09   ; L + A
	ld l,a			;0a0a
	jr nc,L_0A0E		;0a0b
	inc h			;0a0d
L_0A0E:
	ld a,(hl)			;0a0e   ; el byte
	ret			;0a0f
palabra_de_tabla_m:		; HL = la palabra A de la tabla HL
	add a,a			;0a10   ; A * 2
	add a,l			;0a11   ; + la tabla
	ld l,a			;0a12
	jr nc,L_0A16		;0a13
	inc h			;0a15
L_0A16:
	ld a,(hl)			;0a16   ; la palabra
	inc hl			;0a17
	ld h,(hl)			;0a18
	ld l,a			;0a19   ; a HL
	ret			;0a1a
palabra_de_tabla_de_m:		; HL = la palabra A de la tabla HL, sin tocar DE
	push de			;0a1b   ; DE se guarda
	ex de,hl			;0a1c   ; DE = la tabla
	ld l,a			;0a1d   ; HL = A...
	ld h,000h		;0a1e
	add hl,hl			;0a20   ; ...* 2
	add hl,de			;0a21   ; + la tabla
	ld e,(hl)			;0a22   ; la palabra en DE...
	inc hl			;0a23
	ld d,(hl)			;0a24
	ex de,hl			;0a25   ; ...y a HL
	pop de			;0a26   ; DE como estaba
	ret			;0a27
palabra_a_de:		; DE = la palabra A de la tabla HL; HL detras de ella
	add a,a			;0a28
	add a,l			;0a29
	ld l,a			;0a2a
	jr nc,L_0A2E		;0a2b
	inc h			;0a2d
L_0A2E:
	ld e,(hl)			;0a2e
	inc hl			;0a2f
	ld d,(hl)			;0a30
	inc hl			;0a31
	ret			;0a32
por_8:		; HL = A * 8
	ld l,a			;0a33   ; L = A
	ld h,000h		;0a34   ; H = 0
	add hl,hl			;0a36   ; x 8
	add hl,hl			;0a37
	add hl,hl			;0a38
	ret			;0a39   ; vuelve
multiplica:		; HL = H * L (8 x 8 bits)
	ld e,l			;0a3a   ; E = el multiplicando
	ld l,000h		;0a3b   ; L = 0
	ld d,l			;0a3d
	ld b,008h		;0a3e   ; 8 bits
L_0A40:
	add hl,hl			;0a40   ; un bit de H al acarreo
	jr nc,L_0A44		;0a41
	add hl,de			;0a43   ; puesto: se suma
L_0A44:
	djnz L_0A40		;0a44
	ret			;0a46
multiplica_32:		; DE:HL = HL x DE (16 x 16 bits a 32) con las multiplicaciones de 8 bits (0x0A3A)
	push de			;0a47   ; se guardan
	push hl			;0a48
	ld h,e			;0a49   ; H = E
	call multiplica		;0a4a   ; L x E
	push hl			;0a4d   ; se guarda
	exx			;0a4e   ; los alternos
	pop hl			;0a4f   ; HL' = L x E
	ld e,000h		;0a50   ; E' = 0
	ld d,e			;0a52   ; D' = 0
	exx			;0a53   ; los normales
	pop hl			;0a54   ; HL
	pop de			;0a55   ; DE
	push de			;0a56   ; se guardan
	push hl			;0a57
	ld l,e			;0a58   ; L = E
	call multiplica		;0a59   ; H x E
	push hl			;0a5c   ; se guarda
	exx			;0a5d   ; los alternos
	pop bc			;0a5e   ; BC = H x E
	ld a,h			;0a5f   ; el alto...
	add a,c			;0a60   ; ...+ el bajo de H x E
	ld h,a			;0a61   ; H
	ld a,e			;0a62   ; E'...
	adc a,b			;0a63   ; ...+ el alto, con acarreo
	ld e,a			;0a64   ; E
	ld a,d			;0a65   ; D'...
	adc a,000h		;0a66   ; ...+ el acarreo
	ld d,a			;0a68   ; D
	exx			;0a69
	pop hl			;0a6a
	pop de			;0a6b
	push de			;0a6c
	push hl			;0a6d
	ld h,d			;0a6e
	call multiplica		;0a6f
	push hl			;0a72
	exx			;0a73
	pop bc			;0a74
	ld a,h			;0a75
	add a,c			;0a76
	ld h,a			;0a77
	ld a,e			;0a78
	adc a,b			;0a79
	ld e,a			;0a7a
	ld a,d			;0a7b
	adc a,000h		;0a7c
	ld d,a			;0a7e
	exx			;0a7f
	pop hl			;0a80
	pop de			;0a81
	ld l,d			;0a82
	call multiplica		;0a83
	push hl			;0a86
	exx			;0a87
	pop bc			;0a88
	ld a,e			;0a89
	add a,c			;0a8a
	ld e,a			;0a8b
	ld a,d			;0a8c
	adc a,b			;0a8d
	ld d,a			;0a8e
	ret			;0a8f

; ----------------------------------------------------------------------
; DATOS sin_trazar_0A90: 34 bytes de codigo que el trazado no alcanza: ld a,l;
;   or a; ret z; ld a,h; or a; jr z,$+24
;   0x0a90..0x0ab2  (34 bytes)
DATA_sin_trazar_0A90:
	defb 07dh,0b7h,0c8h,07ch,0b7h,028h,016h,0afh,04fh,006h,008h,0cbh,014h,017h,095h,030h	; 0a90  }..|.(..O......0
	defb 001h,085h,03fh,0cbh,011h,010h,0f4h,06fh,061h,03eh,001h,0b7h,0c9h,06ch,026h,000h	; 0aa0  ..?....oa>...l&.
	defb 018h,0f7h	; 0ab0

; ======================================================================
; CODIGO 0x0ab2..0x0c2a  (376 bytes)
; ======================================================================


divide_16:		; HL = HL / DE (16 bits, por restas); si DE es 0, vuelve; si HL es 0, 0x0AE6
	ld a,e			;0ab2   ; DE...
	or d			;0ab3   ; ...0?
	ret z			;0ab4   ; si: vuelve
	ld a,l			;0ab5   ; HL...
	or h			;0ab6   ; ...0?
	jr z,L_0AE6		;0ab7   ; si
	ld b,h			;0ab9   ; BC = HL
	ld c,l			;0aba
	ld hl,00000h		;0abb   ; 0
	ld a,010h		;0abe   ; 16 bits
	exx			;0ac0   ; los alternos
	ld hl,00000h		;0ac1   ; 0
	exx			;0ac4   ; los normales
L_0AC5:
	rl c		;0ac5   ; el dividendo...
	rl b		;0ac7   ; ...a la izquierda...
	rl l		;0ac9   ; ...al resto
	rl h		;0acb
	or a			;0acd   ; sin acarreo
	sbc hl,de		;0ace   ; resto - divisor
	jr nc,L_0AD3		;0ad0   ; cabe
	add hl,de			;0ad2   ; no cabe: se devuelve
L_0AD3:
	ccf			;0ad3   ; al reves
	exx			;0ad4   ; los alternos
	rl l		;0ad5   ; el bit...
	rl h		;0ad7   ; ...al cociente
	exx			;0ad9   ; los normales
	dec a			;0ada   ; uno menos
	jr nz,L_0AC5		;0adb   ; quedan
	ex de,hl			;0add   ; DE = el resto
	exx			;0ade   ; los alternos
	push hl			;0adf   ; el cociente
	exx			;0ae0   ; los normales
	pop hl			;0ae1   ; HL
L_0AE2:
	ld a,001h		;0ae2
	or a			;0ae4
	ret			;0ae5
L_0AE6:
	ex de,hl			;0ae6
	ld hl,00000h		;0ae7
	jr L_0AE2		;0aea
divide_32:		; Division de 32 bits: DE:BC (alternos) entre DE:BC; cociente en DE:BC y resto en DE':BC' (0xC118-0xC11F)
	ld hl,00000h		;0aec   ; el resto a cero
	ld (0c118h),hl		;0aef   ; 0xC118 division = HL (dividendo, divisor y resto de divide_32)
	ld (0c11ah),hl		;0af2   ; 0xC11A division+2 = HL (dividendo, divisor y resto de divide_32)
	ld (0c11ch),hl		;0af5   ; 0xC11C division+4 = HL (dividendo, divisor y resto de divide_32)
	ld (0c11eh),hl		;0af8   ; 0xC11E division+6 = HL (dividendo, divisor y resto de divide_32)
	ld a,020h		;0afb   ; 32 bits
L_0AFD:
	push af			;0afd
	call divide_paso		;0afe   ; un paso
	pop af			;0b01
	dec a			;0b02
	jr nz,L_0AFD		;0b03
	ld de,(0c11ch)		;0b05   ; el resto
	ld bc,(0c11eh)		;0b09   ; BC = 0xC11E division+6 (dividendo, divisor y resto de divide_32)
	exx			;0b0d
	ld de,(0c118h)		;0b0e   ; el cociente
	ld bc,(0c11ah)		;0b12   ; BC = 0xC11A division+2 (dividendo, divisor y resto de divide_32)
	ret			;0b16
divide_paso:		; Un paso: el dividendo un bit a la izquierda, al resto; si cabe el divisor, se resta y el bit del cociente es 1
	rl e		;0b17   ; el dividendo un bit
	rl d		;0b19
	rl c		;0b1b
	rl b		;0b1d
	exx			;0b1f
	ld hl,(0c11ch)		;0b20   ; el resto un bit...
	rl l		;0b23
	rl h		;0b25
	ld (0c11ch),hl		;0b27   ; 0xC11C division+4 = HL (dividendo, divisor y resto de divide_32)
	ld hl,(0c11eh)		;0b2a   ; HL = 0xC11E division+6 (dividendo, divisor y resto de divide_32)
	rl l		;0b2d
	rl h		;0b2f
	ld (0c11eh),hl		;0b31   ; 0xC11E division+6 = HL (dividendo, divisor y resto de divide_32)
	or a			;0b34   ; cabe el divisor?
	ld hl,(0c11ch)		;0b35   ; HL = 0xC11C division+4 (dividendo, divisor y resto de divide_32)
	sbc hl,de		;0b38
	ld hl,(0c11eh)		;0b3a   ; HL = 0xC11E division+6 (dividendo, divisor y resto de divide_32)
	sbc hl,bc		;0b3d
	jr c,L_0B4E		;0b3f
	ld (0c11eh),hl		;0b41   ; si: se resta
	or a			;0b44
	ld hl,(0c11ch)		;0b45   ; HL = 0xC11C division+4 (dividendo, divisor y resto de divide_32)
	sbc hl,de		;0b48
	ld (0c11ch),hl		;0b4a   ; 0xC11C division+4 = HL (dividendo, divisor y resto de divide_32)
	or a			;0b4d
L_0B4E:
	ccf			;0b4e   ; el bit del cociente
	ld hl,(0c118h)		;0b4f   ; HL = 0xC118 division (dividendo, divisor y resto de divide_32)
	rl l		;0b52
	rl h		;0b54
	ld (0c118h),hl		;0b56   ; 0xC118 division = HL (dividendo, divisor y resto de divide_32)
	ld hl,(0c11ah)		;0b59   ; HL = 0xC11A division+2 (dividendo, divisor y resto de divide_32)
	rl l		;0b5c
	rl h		;0b5e
	ld (0c11ah),hl		;0b60   ; 0xC11A division+2 = HL (dividendo, divisor y resto de divide_32)
	exx			;0b63
	ret			;0b64
a_bcd:		; A (HL con D = 0) a decimal: C:D:E = el numero en BCD (16 bits, 5 cifras)
	ld d,000h		;0b65
	ld e,a			;0b67
hl_a_bcd:		; HL a decimal en C:D:E (BCD)
	push hl			;0b68
	ex de,hl			;0b69
	ld de,00000h		;0b6a   ; el resultado a cero
	ld bc,01000h		;0b6d   ; 16 bits
L_0B70:
	add hl,hl			;0b70   ; un bit de HL al acarreo
	ld a,e			;0b71   ; * 2 + el bit, en decimal...
	adc a,a			;0b72
	daa			;0b73   ; ...con daa
	ld e,a			;0b74
	ld a,d			;0b75
	adc a,a			;0b76
	daa			;0b77
	ld d,a			;0b78
	ld a,c			;0b79   ; la parte alta
	adc a,a			;0b7a
	daa			;0b7b
	ld c,a			;0b7c
	djnz L_0B70		;0b7d
	pop hl			;0b7f
	ret			;0b80
lee_mandos_m:		; Lee mando y teclado: 0xC01B = lo pulsado, 0xC01A y A = lo recien pulsado
	call lee_entrada_m		;0b81
	ld hl,0c01bh		;0b84   ; lo de antes
L_0B87:
	ld c,(hl)			;0b87
	ld (hl),a			;0b88   ; lo de ahora
	xor c			;0b89   ; lo que cambio...
	and (hl)			;0b8a   ; ...y esta pulsado
	dec hl			;0b8b
	ld (hl),a			;0b8c   ; 0xC01A
	or a			;0b8d
	ret			;0b8e
lee_entrada_m:		; A = bits 0-3 direcciones, 4 disparo A (o espacio), 5 disparo B (o GRAPH), 6 F2, 7 F3 (mando 1 o cursores)
	ld e,08fh		;0b8f   ; PSG R15 = 0x8F: mando 1
	ld a,00fh		;0b91   ; PSG R15
	call psg_escribe_m		;0b93
	ld a,00eh		;0b96   ; R14: el mando
	call psg_lee_m		;0b98   ; R14: el mando
	cpl			;0b9b   ; 1 = pulsado
	and 03fh		;0b9c   ; 6 bits
	push af			;0b9e   ; se guarda
	ld a,006h		;0b9f   ; fila 6
	call fila_teclado_m		;0ba1   ; fila 6
	cpl			;0ba4   ; 1 = pulsado
	rlca			;0ba5   ; GRAPH (bit 2) al bit 5
	rlca			;0ba6   ; GRAPH (bit 2) al bit 5
	rlca			;0ba7
	and 020h		;0ba8   ; solo el bit de GRAPH
	ld e,a			;0baa
	ld a,006h		;0bab   ; fila 6 otra vez
	call fila_teclado_m		;0bad
	cpl			;0bb0   ; 1 = pulsado
	and 0c0h		;0bb1   ; F2 y F3 (bits 6 y 7)
	or e			;0bb3
	ld e,a			;0bb4   ; E = lo de las filas 6 y 7
	ld a,008h		;0bb5   ; fila 8
	call fila_teclado_m		;0bb7   ; fila 8
	cpl			;0bba   ; 1 = pulsado
	rrca			;0bbb   ; izquierda al bit 2
	rrca			;0bbc   ; dos a la derecha
	ld b,a			;0bbd
	and 004h		;0bbe   ; la izquierda
	or e			;0bc0
	ld c,a			;0bc1
	ld a,b			;0bc2
	rrca			;0bc3   ; derecha al 3, espacio al 4
	rrca			;0bc4
	ld b,a			;0bc5   ; cuatro a la derecha
	and 018h		;0bc6   ; la derecha y el espacio
	or c			;0bc8
	ld c,a			;0bc9
	ld a,b			;0bca
	rrca			;0bcb   ; arriba y abajo
	and 003h		;0bcc   ; arriba y abajo
	or c			;0bce   ; todo junto
	pop bc			;0bcf   ; con lo del mando
	or b			;0bd0   ; con el mando
	ret			;0bd1
psg_escribe_m:		; PSG: registro A = E
	di			;0bd2
	call psg_escribe_di_m		;0bd3   ; escribe el registro
	ei			;0bd6
	ret			;0bd7
psg_escribe_di_m:		; PSG: registro A = E (sin di)
	out (0a0h),a		;0bd8   ; el registro del PSG
	ex af,af'			;0bda   ; A se guarda
	ld a,e			;0bdb
	out (0a1h),a		;0bdc   ; el valor
	ex af,af'			;0bde   ; A como estaba
	ret			;0bdf
psg_lee_m:		; A = el registro A del PSG
	di			;0be0
	call psg_lee_di_m		;0be1   ; lee el registro
	ei			;0be4
	ret			;0be5
psg_lee_di_m:		; A = el registro A del PSG (sin di)
	out (0a0h),a		;0be6   ; el registro del PSG
	in a,(0a2h)		;0be8   ; su valor
	ret			;0bea
fila_teclado_m:		; A = la fila A del teclado
	di			;0beb
	call fila_teclado_di_m		;0bec   ; la fila
	ei			;0bef
	ret			;0bf0
fila_teclado_di_m:		; A = la fila A del teclado (sin di)
	ld c,a			;0bf1
	in a,(0aah)		;0bf2   ; los bits altos del puerto C del PPI se dejan
	and 0f0h		;0bf4
	add a,c			;0bf6
	out (0aah),a		;0bf7
	in a,(0a9h)		;0bf9
	ret			;0bfb
vram_a_ram:		; Copia BC bytes de la VRAM (HL) a la RAM (DE)
	call vram_dir_lee		;0bfc   ; la direccion de lectura
	call cuenta_otir_m		;0bff   ; las vueltas
	ex af,af'			;0c02
	ld a,(00006h)		;0c03   ; el puerto de datos
	ld c,a			;0c06
	ex af,af'			;0c07
L_0C08:
	inir		;0c08   ; B bytes cada vez
	dec a			;0c0a
	jr nz,L_0C08		;0c0b
	ex de,hl			;0c0d
	ret			;0c0e
cuenta_otir_m:		; La cuenta BC en A vueltas de B bytes
	ex de,hl			;0c0f   ; HL = la fuente (venia en DE)
	ld a,c			;0c10
	or a			;0c11
	ld a,b			;0c12
	ld b,c			;0c13
	ret z			;0c14   ; C = 0: B vueltas de 256
	inc a			;0c15   ; si no, una vuelta mas con C bytes
	ret			;0c16
ram_a_vram_m:		; Copia BC bytes de la RAM (HL) a la VRAM (DE)
	ex de,hl			;0c17
	call vram_dir_escribe_m		;0c18   ; la direccion de escritura
	call cuenta_otir_m		;0c1b
	ex af,af'			;0c1e
	ld a,(00007h)		;0c1f   ; el puerto de datos
	ld c,a			;0c22
	ex af,af'			;0c23
L_0C24:
	otir		;0c24   ; B bytes cada vez
	dec a			;0c26
	jr nz,L_0C24		;0c27
	ret			;0c29

; ----------------------------------------------------------------------
; DATOS sin_trazar_0C2A: 14 bytes de codigo que el trazado no alcanza: push
;   bc; push af; call 00c38h; ld a,(00007h); ld c,a; pop af
;   0x0c2a..0x0c38  (14 bytes)
DATA_sin_trazar_0C2A:
	defb 0c5h,0f5h,0cdh,038h,00ch,03ah,007h,000h,04fh,0f1h,0edh,079h,0c1h,0c9h	; 0c2a  ...8.:..O..y..

; ======================================================================
; CODIGO 0x0c38..0x0cc6  (142 bytes)
; ======================================================================


vram_dir_escribe_m:		; La direccion de escritura de la VRAM: HL con la pagina de 32 KB en 0xFAF6 (bits 15-16)
	push bc			;0c38   ; BC se guarda
	ld a,(0faf6h)		;0c39   ; el banco de 64 KB
	add a,a			;0c3c   ; x 2
	ld b,a			;0c3d   ; B = la pagina en los bits 1-2 (A15-A16 de R#14)
	ld a,(00007h)		;0c3e   ; el puerto del VDP...
	inc a			;0c41   ; ...+1: el de control
	ld c,a			;0c42
	ld a,h			;0c43   ; los dos bits altos
	rlca			;0c44   ; los bits 14-15...
	rlca			;0c45
	and 003h		;0c46   ; ...en los bits 0-1
	or b			;0c48   ; con la pagina (A15 va con OR al bit 15 de HL)
	and 007h		;0c49
	di			;0c4b
	out (c),a		;0c4c   ; R#14
	ld a,08eh		;0c4e   ; R#14
	out (c),a		;0c50   ; al registro R#14 VRAM, bits 14-16
	ld a,l			;0c52   ; los 8 bajos
	out (c),a		;0c53
	ld a,h			;0c55   ; los 6 siguientes con el bit 6: escribir
	and 03fh		;0c56
	or 040h		;0c58   ; ...y el 6: escribir
	out (c),a		;0c5a   ; la direccion puesta
	ei			;0c5c   ; interrupciones
	pop bc			;0c5d
	ret			;0c5e
vram_dir_lee:		; La direccion de lectura de la VRAM: HL con la pagina de 32 KB en 0xFAF6 (bits 15-16)
	push bc			;0c5f
	ld a,(0faf6h)		;0c60   ; el banco
	add a,a			;0c63   ; * 2
	ld b,a			;0c64
	ld a,(00007h)		;0c65   ; el puerto de control del VDP
	inc a			;0c68   ; + 1: el de control
	ld c,a			;0c69
	ld a,h			;0c6a   ; los dos bits altos de HL...
	rlca			;0c6b   ; los 2 bits altos de la direccion
	rlca			;0c6c
	and 003h		;0c6d
	or b			;0c6f   ; ...y el banco: los 3 bits altos de la direccion de 17 bits
	and 007h		;0c70
	di			;0c72
	out (c),a		;0c73   ; R#14
	ld a,08eh		;0c75   ; a R#14
	out (c),a		;0c77   ; al registro R#14 VRAM, bits 14-16
	ld a,l			;0c79   ; los 8 bits bajos
	out (c),a		;0c7a
	ld a,h			;0c7c   ; los 6 siguientes, sin el bit 6: leer
	and 03fh		;0c7d
	out (c),a		;0c7f
	ei			;0c81
	pop bc			;0c82
	ret			;0c83
vdp_registro_di:		; Registro C del VDP = B y su copia (quien llama ya quito las interrupciones)
	push hl			;0c84
vdp_registro_t_titulo:		; Escribe B en el registro C del VDP y en su copia de la BIOS
	ld l,c			;0c85   ; L = el registro
	ld a,(00007h)		;0c86   ; el puerto de control
	inc a			;0c89
	ld c,a			;0c8a
	out (c),b		;0c8b   ; el valor
	set 7,l		;0c8d   ; bit 7: es un registro
	out (c),l		;0c8f
	jr L_0CA2		;0c91
vdp_registro_m:		; Registro C del VDP = B y su copia en la BIOS
	push hl			;0c93
	ld l,c			;0c94
	ld a,(00007h)		;0c95
	inc a			;0c98
	ld c,a			;0c99
	di			;0c9a
	out (c),b		;0c9b   ; el valor
	set 7,l		;0c9d   ; bit 7: es un registro
	out (c),l		;0c9f
	ei			;0ca1
L_0CA2:
	ld h,000h		;0ca2
	res 7,l		;0ca4
	ld a,l			;0ca6
	cp 020h		;0ca7   ; del 32 en adelante no hay copia
	jr nc,L_0CB8		;0ca9
	cp 008h		;0cab   ; menos de 8: RG0SAV
	ld a,b			;0cad
	ld bc,0f3dfh		;0cae
	jr c,L_0CB6		;0cb1
	ld bc,0ffdfh		;0cb3   ; si no, RG8SAV - 8
L_0CB6:
	add hl,bc			;0cb6   ; la copia en la RAM de la BIOS
	ld (hl),a			;0cb7
L_0CB8:
	pop hl			;0cb8
	ret			;0cb9
limpia_pagina0_m:		; La pagina 0 a cero (256 x 212)
	ld hl,00000h		;0cba   ; HL = el sitio (x, y) (rellena)
	ld bc,000d4h		;0cbd   ; BC = ancho x alto (rellena)
	xor a			;0cc0   ; A = el byte de color (dos puntos) (rellena)
	ld d,000h		;0cc1   ; D = la pagina (rellena)
	jp rellena		;0cc3

; ----------------------------------------------------------------------
; DATOS sin_trazar_0CC6: 6 bytes de codigo que el trazado no alcanza: ld
;   bc,00017h; jp 00c93h
;   0x0cc6..0x0ccc  (6 bytes)
DATA_sin_trazar_0CC6:
	defb 001h,017h,000h,0c3h,093h,00ch	; 0cc6

; ======================================================================
; CODIGO 0x0ccc..0x0d40  (116 bytes)
; ======================================================================


pantalla_on_m:		; Pantalla encendida; los sprites segun 0xC010 y 0xC1A0
	ld a,(0f3e0h)		;0ccc   ; la copia de R#1
	or 040h		;0ccf   ; bit 6: se ve
	ld b,a			;0cd1
	ld c,001h		;0cd2   ; R#1
	call vdp_registro_m		;0cd4
	ld a,(0c010h)		;0cd7   ; con sprites?
	or a			;0cda
	jr z,sprites_on_m		;0cdb
	ld a,(0c1a0h)		;0cdd   ; 0xC1A0 menos de 8: sin sprites
	cp 008h		;0ce0
	jr nc,sprites_on_m		;0ce2
	jr sprites_off_m		;0ce4
pantalla_off_m:		; Pantalla apagada y sin sprites
	ld a,(0f3e0h)		;0ce6   ; la copia de R#1
	and 0bfh		;0ce9   ; sin el bit 6
	ld b,a			;0ceb
	ld c,001h		;0cec
	call vdp_registro_m		;0cee
	jr sprites_off_m		;0cf1
sprites_off_m:		; R#8 bit 1: sin sprites
	ld a,(0ffe7h)		;0cf3   ; la copia de R#8
	or 002h		;0cf6   ; bit 1 (SPD): sin sprites
	ld b,a			;0cf8
	ld c,008h		;0cf9   ; R#8
	jp vdp_registro_m		;0cfb
sprites_on_m:		; R#8 sin el bit 1: con sprites
	ld a,(0ffe7h)		;0cfe   ; la copia de R#8
	and 0fdh		;0d01   ; sin el bit 1 (SPD)
	ld b,a			;0d03
	ld c,008h		;0d04   ; R#8
	jp vdp_registro_m		;0d06
color_borde_m:		; R#7 = A
	ld (0f3ebh),a		;0d09   ; BDRCLR: la copia del color del borde
	ld b,a			;0d0c
	ld c,007h		;0d0d   ; R#7
	jp vdp_registro_m		;0d0f
paleta_color_m:		; El color A = D (RB), E (G)
	push bc			;0d12   ; se guardan
	push hl			;0d13
	ld b,a			;0d14   ; B = el color
	ld a,(00007h)		;0d15   ; el puerto de control
	inc a			;0d18
	ld c,a			;0d19
	di			;0d1a
	out (c),b		;0d1b   ; R#16 = el color
	ld a,090h		;0d1d   ; R#16 = A: el color que se escribe
	out (c),a		;0d1f   ; al registro R#16 puntero de paleta
	inc c			;0d21   ; el puerto de la paleta (0x9A)
	out (c),d		;0d22   ; rojo y azul
	push af			;0d24   ; una pausa para el VDP
	pop af			;0d25   ; pausa para el VDP
	out (c),e		;0d26   ; verde
	pop hl			;0d28
	pop bc			;0d29   ; de vuelta
	ei			;0d2a
	ret			;0d2b
L_0D2C:
	ld hl,00d40h		;0d2c
paleta_16_nucleo:		; Pone los 16 colores de la paleta desde HL (2 bytes cada uno)
	ld b,010h		;0d2f   ; 16 colores...
	ld a,000h		;0d31   ; ...desde el 0
L_0D33:
	ld d,(hl)			;0d33   ; rojo y azul
	inc hl			;0d34
	ld e,(hl)			;0d35   ; verde
	inc hl			;0d36
	push af			;0d37   ; el numero de color se guarda
	call paleta_color_m		;0d38   ; al VDP
	pop af			;0d3b
	inc a			;0d3c   ; el color siguiente
	djnz L_0D33		;0d3d   ; 16 colores
	ret			;0d3f

; ----------------------------------------------------------------------
; DATOS paleta_0d40: Una paleta de 16 colores (palabras 0RRR0BBB 00000GGG) que
;   usa 0x0D2C
;   0x0d40..0x0d60  (32 bytes)
DATA_paleta_0d40:
	defb 000h,000h,077h,007h,004h,000h,007h,006h,070h,000h,070h,007h,033h,003h,074h,005h	; 0d40  ..w.....p.p.3.t.
	defb 055h,005h,060h,003h,040h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0d50  U.`.@...........

; ======================================================================
; CODIGO 0x0d60..0x0e64  (260 bytes)
; ======================================================================


letra_a_4bits_b_nucleo:		; Como letra_a_4bits: bit puesto = C (fondo y tinta en el C de los dos juegos de registros)
	ld b,008h		;0d60   ; 8 filas
	ld de,0cc90h		;0d62   ; a 0xCC90
L_0D65:
	push bc			;0d65   ; las filas que quedan
	push hl			;0d66
	ex de,hl			;0d67
	ld a,(de)			;0d68   ; la fila de 1 bit
	ld d,a			;0d69
	ld b,004h		;0d6a   ; 4 bytes de 2 puntos
L_0D6C:
	ld a,c			;0d6c   ; la tinta (C)
	rl d		;0d6d   ; el punto de la izquierda
	jr c,L_0D74		;0d6f
	exx			;0d71   ; apagado: el fondo (el C alterno)
	ld a,c			;0d72
	exx			;0d73
L_0D74:
	rld		;0d74   ; el nibble entra en (HL)
	ld a,c			;0d76
	rl d		;0d77   ; el segundo punto
	jr c,L_0D7E		;0d79
	exx			;0d7b
	ld a,c			;0d7c
	exx			;0d7d
L_0D7E:
	rld		;0d7e   ; el segundo nibble
	inc hl			;0d80   ; el byte siguiente
	djnz L_0D6C		;0d81
	ex de,hl			;0d83
	pop hl			;0d84   ; la fila siguiente de la letra
	inc hl			;0d85
	pop bc			;0d86
	djnz L_0D65		;0d87
	ret			;0d89
pinta_letra_1bit_nucleo:		; La letra de 1 bit HL pasada a SCREEN 5 (colores en el C alterno) y llevada a la VRAM en DE (D = y, E = x)
	exx			;0d8a   ; se guarda el C alterno (el fondo)
	push bc			;0d8b   ; el C alterno (el fondo)...
	exx			;0d8c
	push bc			;0d8d   ; ...y los normales se guardan
	push de			;0d8e
	push hl			;0d8f
	push de			;0d90
	call letra_a_4bits_b_nucleo		;0d91   ; a 4 bits en 0xCC90
	pop de			;0d94   ; DE = el sitio
	ld b,d			;0d95   ; D <-> E
	ld d,e			;0d96   ; D = x, E = y
	ld e,b			;0d97
	srl d		;0d98   ; (y * 256 + x) / 2
	rr e		;0d9a
	ld hl,0cc90h		;0d9c   ; la letra a 4 bits
	call bloque_8x8_nucleo		;0d9f   ; a la VRAM, 8 filas de 4 bytes
	pop hl			;0da2
	ld bc,00008h		;0da3   ; HL a la letra siguiente
	add hl,bc			;0da6
	pop de			;0da7
	pop bc			;0da8
	exx			;0da9   ; el C alterno como estaba
	pop bc			;0daa
	exx			;0dab
	ret			;0dac
bloque_8x8_nucleo:		; 8 filas de 4 bytes de 0xCC90 a la VRAM DE (128 bytes entre filas)
	push de			;0dad
	ld b,008h		;0dae   ; 8 filas
L_0DB0:
	push bc			;0db0   ; las filas que quedan
	ld bc,00004h		;0db1   ; 4 bytes: 8 puntos
	call ram_a_vram_m		;0db4   ; una fila a la VRAM
	ex de,hl			;0db7
	ld bc,00080h		;0db8   ; 128 bytes: la linea de abajo
	add hl,bc			;0dbb
	ex de,hl			;0dbc
	pop bc			;0dbd
	djnz L_0DB0		;0dbe   ; 8 filas
	pop de			;0dc0
	ret			;0dc1
L_0DC2:
	ld a,002h		;0dc2
	call lee_estado_nucleo		;0dc4
	rra			;0dc7
	jr c,L_0DC2		;0dc8
	ret			;0dca
lee_estado_nucleo:		; A = el registro de estado A del VDP (y deja puesto el S#0)
	push bc			;0dcb   ; BC y HL se guardan
	push hl			;0dcc
	ld hl,(00006h)		;0dcd   ; los puertos del VDP de la BIOS (0x0006/0x0007) + 1: el de control
	inc h			;0dd0   ; ...+ 1: H = el de control
	inc l			;0dd1   ; + 1: L = el de estado
	ld c,h			;0dd2   ; C = el de control
	di			;0dd3
	out (c),a		;0dd4   ; R#15 = A
	ld a,08fh		;0dd6   ; R#15 = A
	out (c),a		;0dd8   ; al registro R#15 puntero de estado
	ld c,l			;0dda   ; el de datos/estado
	in a,(c)		;0ddb   ; se lee
	push af			;0ddd   ; el estado se guarda
	xor a			;0dde   ; R#15 = 0 otra vez
	ld c,h			;0ddf   ; C = el de control
	out (c),a		;0de0
	ld a,08fh		;0de2   ; R#15...
	out (c),a		;0de4   ; R#15 = 0
	pop af			;0de6   ; el estado leido
	ei			;0de7
	pop hl			;0de8
	pop bc			;0de9
	ret			;0dea
rect_logico_dos:		; rect_logico en las paginas 0 y 1
	push hl			;0deb
	push bc			;0dec
	push af			;0ded
	ld d,000h		;0dee   ; pagina 0
	call rect_logico_nucleo		;0df0
	pop af			;0df3
	pop bc			;0df4
	pop hl			;0df5
	ld d,001h		;0df6   ; pagina 1
	jp rect_logico_nucleo		;0df8
hmmc_dos:		; hmmc en las paginas 0 y 1
	push hl			;0dfb
	push bc			;0dfc
	push af			;0dfd
	ld d,000h		;0dfe   ; pagina 0
	call rellena		;0e00
	pop af			;0e03
	pop bc			;0e04
	pop hl			;0e05
	ld d,001h		;0e06   ; pagina 1
	jp rellena		;0e08
linea_dos:		; La linea horizontal (0x0E27) en las paginas 0 y 1
	push hl			;0e0b   ; se guardan
	push bc			;0e0c
	xor a			;0e0d   ; la 0
	call linea_h_pagina_nucleo		;0e0e   ; la linea
	pop bc			;0e11   ; se recuperan
	pop hl			;0e12
	ld a,001h		;0e13   ; la 1
	jp linea_h_pagina_nucleo		;0e15   ; la linea
marco_dos:		; marco en las paginas 0 y 1
	push hl			;0e18
	push de			;0e19
	push bc			;0e1a
	xor a			;0e1b   ; pagina 0
	call marco_nucleo		;0e1c
	pop bc			;0e1f
	pop de			;0e20
	pop hl			;0e21
	ld a,001h		;0e22   ; pagina 1
	jp marco_nucleo		;0e24
linea_h_pagina_nucleo:		; linea_h en la pagina A. Ningun call ni jp la nombra (buscado en todos los modulos)
	ld (0c02bh),a		;0e27
linea_h_nucleo:		; LINE horizontal: desde (H, L) de la pagina 0xC02B, B puntos, color C
	call L_0DC2		;0e2a   ; que acabe la orden anterior
	push bc			;0e2d
	ld a,(00007h)		;0e2e   ; el puerto de control
	inc a			;0e31
	ld c,a			;0e32
	ld a,024h		;0e33   ; R#17 = 36 con autoincremento: R#36-R#46 seguidos por el puerto 0x9B
	di			;0e35
	out (c),a		;0e36
	ld a,091h		;0e38
	out (c),a		;0e3a   ; al registro R#17 puntero indirecto
	inc c			;0e3c
	inc c			;0e3d
	out (c),h		;0e3e   ; DX = H
	xor a			;0e40
	out (c),a		;0e41   ; R#37 DX alto = A
	out (c),l		;0e43   ; DY = L...
	ld a,(0c02bh)		;0e45   ; ...y su parte alta: la pagina (0xC02B)
	out (c),a		;0e48   ; R#39 DY alto = A
	pop hl			;0e4a   ; H = B (largo), L = C (color)
	xor a			;0e4b
	cp h			;0e4c   ; B = 0...
	jr nz,L_0E50		;0e4d
	inc a			;0e4f   ; ...vale 256
L_0E50:
	dec h			;0e50   ; NX (lado largo) = largo - 1 (B = 0: 256)
	out (c),h		;0e51
	out (c),a		;0e53
	xor a			;0e55
	out (c),a		;0e56
	out (c),a		;0e58
	out (c),l		;0e5a   ; R#44 = el color
	out (c),a		;0e5c   ; R#45 = 0: a la derecha
	ld a,070h		;0e5e   ; R#46 = 0x70: LINE
	out (c),a		;0e60
	ei			;0e62
	ret			;0e63

; ----------------------------------------------------------------------
; DATOS sin_trazar_0E64: 3 bytes de codigo que el trazado no alcanza: ld
;   (0c02bh),a
;   0x0e64..0x0e67  (3 bytes)
DATA_sin_trazar_0E64:
	defb 032h,02bh,0c0h	; 0e64

; ======================================================================
; CODIGO 0x0e67..0x12a7  (1088 bytes)
; ======================================================================


linea_v_nucleo:		; LINE vertical: desde (H, L) de la pagina 0xC02B, B puntos, color C
	call L_0DC2		;0e67   ; que acabe la orden anterior
	push bc			;0e6a
	ld a,(00007h)		;0e6b   ; el puerto de control
	inc a			;0e6e
	ld c,a			;0e6f
	ld a,024h		;0e70   ; R#17 = 36 con autoincremento
	di			;0e72
	out (c),a		;0e73
	ld a,091h		;0e75   ; R#17 con bit 7
	out (c),a		;0e77   ; al registro R#17 puntero indirecto
	inc c			;0e79   ; C = 0x9B
	inc c			;0e7a
	out (c),h		;0e7b   ; DX = H
	xor a			;0e7d
	out (c),a		;0e7e   ; R#37 DX alto = A
	out (c),l		;0e80   ; DY = L...
	ld a,(0c02bh)		;0e82   ; ...y la pagina
	out (c),a		;0e85   ; R#39 DY alto = A
	pop hl			;0e87   ; H = largo, L = color
	xor a			;0e88
	cp h			;0e89   ; B = 0: 256
	jr nz,L_0E8D		;0e8a
	inc a			;0e8c
L_0E8D:
	dec h			;0e8d   ; NY (lado largo) = largo - 1
	out (c),h		;0e8e
	out (c),a		;0e90
	xor a			;0e92
	out (c),a		;0e93
	out (c),a		;0e95
	out (c),l		;0e97
	inc a			;0e99   ; R#45 = 1: el lado largo es el vertical
	out (c),a		;0e9a
	ld a,070h		;0e9c   ; R#46 = 0x70: LINE
	out (c),a		;0e9e
	ei			;0ea0
	ret			;0ea1
marco_nucleo:		; Marco de un rectangulo con LINE en la pagina A: esquina (H = x, L = y), D de ancho, E de alto, color C
	ld (0c02bh),a		;0ea2   ; la pagina, para linea_h y linea_v
	ld b,e			;0ea5   ; el lado izquierdo: E puntos hacia abajo
	call linea_v_guarda_nucleo		;0ea6
	ld b,d			;0ea9   ; el de arriba: D puntos a la derecha
	call linea_h_guarda_nucleo		;0eaa
	push hl			;0ead
	ld a,l			;0eae   ; y + alto - 1...
	dec a			;0eaf
	add a,e			;0eb0
	ld l,a			;0eb1
	ld b,d			;0eb2   ; ...el de abajo
	call linea_h_guarda_nucleo		;0eb3
	pop hl			;0eb6
	ld a,h			;0eb7   ; x + ancho - 1...
	dec a			;0eb8
	add a,d			;0eb9
	ld h,a			;0eba
	ld b,e			;0ebb   ; ...y el de la derecha (sigue en linea_v_guarda)
linea_v_guarda_nucleo:		; linea_v sin tocar HL, DE ni BC
	push hl			;0ebc   ; HL, DE y BC se guardan
	push de			;0ebd
	push bc			;0ebe
	call linea_v_nucleo		;0ebf   ; la linea
	pop bc			;0ec2   ; de vuelta
	pop de			;0ec3   ; de vuelta
	pop hl			;0ec4
	ret			;0ec5
linea_h_guarda_nucleo:		; linea_h sin tocar HL, DE ni BC
	push hl			;0ec6   ; HL, DE y BC se guardan
	push de			;0ec7
	push bc			;0ec8
	call linea_h_nucleo		;0ec9   ; la linea
	pop bc			;0ecc   ; de vuelta
	pop de			;0ecd   ; de vuelta
	pop hl			;0ece
	ret			;0ecf
rellena:		; HMMV: rellena B x C puntos en (H, L) de la pagina D con el byte de color A (dos puntos por byte); no es la HMMC del nucleo (0x0672), aunque empiece igual
	ex af,af'			;0ed0   ; la pagina, a A'
	call L_0DC2		;0ed1
	push bc			;0ed4
	ld a,(00007h)		;0ed5   ; el puerto de control
	inc a			;0ed8
	ld c,a			;0ed9
	ld a,024h		;0eda   ; R#17 = 36 con autoincremento
	di			;0edc
	out (c),a		;0edd
	ld a,091h		;0edf   ; R#17 con bit 7
	out (c),a		;0ee1   ; al registro R#17 puntero indirecto
	inc c			;0ee3   ; C = 0x9B
	inc c			;0ee4
	out (c),h		;0ee5   ; DX = H
	xor a			;0ee7
	out (c),a		;0ee8   ; R#37 DX alto = A
	out (c),l		;0eea   ; DY = L
	out (c),d		;0eec   ; DY alto: la pagina D
	pop hl			;0eee   ; H = ancho, L = alto
	out (c),h		;0eef   ; NX = B (0: 256, con el bit 8)
	cp h			;0ef1   ; B = 0: 256
	jr nz,L_0EF5		;0ef2
	inc a			;0ef4
L_0EF5:
	out (c),a		;0ef5
	xor a			;0ef7
	out (c),l		;0ef8   ; NY = C (0: 256)
	cp l			;0efa
	jr nz,L_0EFE		;0efb
	inc a			;0efd
L_0EFE:
	out (c),a		;0efe
	ex af,af'			;0f00
	out (c),a		;0f01   ; R#44 = el byte de color
	xor a			;0f03
	out (c),a		;0f04   ; R#45 = 0
	ld a,0c0h		;0f06   ; R#46 = 0xC0: HMMV
	out (c),a		;0f08
	ei			;0f0a
	ret			;0f0b
copia_hmmm_nucleo:		; HMMM: copia (H, L) de la pagina A bits 0-1 a (D, E) de la pagina A bits 2-3, B x C puntos
	ex af,af'			;0f0c   ; A (las paginas) a A'
	call L_0DC2		;0f0d
	push bc			;0f10   ; B y C se guardan
	ld a,(00007h)		;0f11   ; el puerto de control
	inc a			;0f14   ; + 1
	ld c,a			;0f15   ; el de control
	ld a,020h		;0f16   ; R#17 = 32: desde SX, con autoincremento
	di			;0f18   ; sin interrupciones
	out (c),a		;0f19
	ld a,091h		;0f1b
	out (c),a		;0f1d   ; R#17 con bit 7
	inc c			;0f1f   ; C = 0x9B
	inc c			;0f20   ; C = 0x9B
	out (c),h		;0f21   ; SX = H
	xor a			;0f23   ; SX alto = 0
	out (c),a		;0f24   ; SX alto
	out (c),l		;0f26   ; SY = L...
	ex af,af'			;0f28
	ld l,a			;0f29   ; ...y la pagina de la fuente (bits 0-1)
	and 003h		;0f2a   ; la pagina de la fuente
	out (c),a		;0f2c   ; SY alto
	out (c),d		;0f2e   ; DX = D
	xor a			;0f30   ; DX alto
	out (c),a		;0f31   ; = 0
	out (c),e		;0f33   ; DY
	ld a,l			;0f35
	rra			;0f36   ; la pagina del destino
	rra			;0f37
	and 003h		;0f38
	out (c),a		;0f3a   ; DY alto
	pop hl			;0f3c   ; H = ancho, L = alto
	out (c),h		;0f3d   ; NX
	xor a			;0f3f   ; NX alto
	out (c),a		;0f40
	out (c),l		;0f42   ; NY
	out (c),a		;0f44   ; R#44
	out (c),a		;0f46   ; R#44
	out (c),a		;0f48   ; R#45
	ld a,0d0h		;0f4a   ; R#46 = 0xD0: HMMM
	out (c),a		;0f4c   ; R#46
	ei			;0f4e
	ret			;0f4f
copia_ymmm:		; YMMM: copia en vertical dentro de una columna (R#34 en adelante): de la y L a la E en x H, alto D
	ex af,af'			;0f50   ; las paginas a A'
	call L_0DC2		;0f51   ; que acabe la orden
	ld a,(00007h)		;0f54   ; el puerto de control
	inc a			;0f57
	ld c,a			;0f58
	ld a,022h		;0f59   ; R#17 = 34
	di			;0f5b
	out (c),a		;0f5c
	ld a,091h		;0f5e   ; R#17 con bit 7
	out (c),a		;0f60   ; al registro R#17 puntero indirecto
	inc c			;0f62   ; C = 0x9B
	inc c			;0f63
	out (c),l		;0f64   ; SY = L
	ex af,af'			;0f66
	ld l,a			;0f67
	and 003h		;0f68
	out (c),a		;0f6a   ; y su pagina
	out (c),h		;0f6c   ; DX = H
	xor a			;0f6e   ; DX alto = 0
	out (c),a		;0f6f
	out (c),e		;0f71   ; DY = E...
	ld a,l			;0f73   ; ...y la pagina del destino (bits 2-3)
	rra			;0f74   ; los bits 2-3: la pagina del destino
	rra			;0f75
	and 003h		;0f76
	out (c),a		;0f78   ; DY alto: la pagina del destino
	xor a			;0f7a
	out (c),a		;0f7b
	out (c),a		;0f7d
	out (c),d		;0f7f   ; NY = D
	cp d			;0f81
	jr nz,L_0F85		;0f82
	inc a			;0f84
L_0F85:
	out (c),a		;0f85   ; NX alto
	xor a			;0f87   ; 0
	out (c),a		;0f88   ; NY bajo...
	out (c),a		;0f8a   ; ...y alto
	ld a,0e0h		;0f8c   ; 0xE0: YMMM
	out (c),a		;0f8e   ; R#46
	ei			;0f90   ; interrupciones
	ret			;0f91   ; vuelve
copia_lmmm_nucleo:		; LMMM: como copia_hmmm pero punto a punto con operacion logica; A = fuente (bits 7-6), destino (5-4), operacion (3-0)
	ex af,af'			;0f92   ; A (paginas y operacion) a A'
	call L_0DC2		;0f93   ; que acabe la orden anterior
	push bc			;0f96   ; B y C se guardan
	ld a,(00007h)		;0f97   ; el puerto de control del VDP
	inc a			;0f9a
	ld c,a			;0f9b   ; C = el de control
	ld a,020h		;0f9c   ; R#17 = 32 con autoincremento
	di			;0f9e   ; sin interrupciones
	out (c),a		;0f9f
	ld a,091h		;0fa1   ; R#17 con bit 7: R#32 en adelante seguidos
	out (c),a		;0fa3   ; R#17 con bit 7
	inc c			;0fa5   ; C = 0x9B: el puerto de registros indirectos
	inc c			;0fa6   ; C = 0x9B
	out (c),h		;0fa7   ; SX = H
	xor a			;0fa9
	out (c),a		;0faa   ; SX alto = 0
	out (c),l		;0fac   ; SY = L
	ex af,af'			;0fae   ; las paginas
	rlca			;0faf   ; los bits 7-6 abajo: la pagina de la fuente
	rlca			;0fb0
	ld l,a			;0fb1   ; se guarda
	and 003h		;0fb2   ; la pagina de la fuente
	out (c),a		;0fb4   ; SY alto
	out (c),d		;0fb6   ; DX = D
	xor a			;0fb8
	out (c),a		;0fb9   ; DX alto
	out (c),e		;0fbb   ; DY = E
	ld a,l			;0fbd   ; los bits
	ld e,a			;0fbe
	rlca			;0fbf   ; los bits 5-4: la pagina del destino
	rlca			;0fc0
	and 003h		;0fc1   ; la del destino
	out (c),a		;0fc3
	pop hl			;0fc5   ; H = ancho, L = alto
	out (c),h		;0fc6   ; NX = H
	xor a			;0fc8
	out (c),a		;0fc9   ; NX alto
	out (c),l		;0fcb   ; NY = L
	out (c),a		;0fcd   ; NY alto
	out (c),a		;0fcf   ; R#44
	out (c),a		;0fd1   ; R#45
	ld a,e			;0fd3   ; la operacion logica (bits 3-0)...
	rra			;0fd4
	rra			;0fd5
	and 00fh		;0fd6
	or 090h		;0fd8   ; ...con 0x90: LMMM
	out (c),a		;0fda
	ei			;0fdc
	ret			;0fdd
rect_logico_nucleo:		; LMMV: rectangulo lleno con operacion logica; A = operacion (nibble alto) y color (bajo)
	ex af,af'			;0fde   ; A (operacion y color) a A'
	call L_0DC2		;0fdf   ; que acabe la orden anterior
	push bc			;0fe2
	ld a,(00007h)		;0fe3
	inc a			;0fe6
	ld c,a			;0fe7
	ld a,024h		;0fe8   ; R#17 = 36 con autoincremento
	di			;0fea
	out (c),a		;0feb
	ld a,091h		;0fed
	out (c),a		;0fef   ; al registro R#17 puntero indirecto
	inc c			;0ff1
	inc c			;0ff2
	out (c),h		;0ff3   ; DX = H
	xor a			;0ff5
	out (c),a		;0ff6   ; R#37 DX alto = A
	out (c),l		;0ff8   ; DY = L
	out (c),d		;0ffa   ; y su parte alta: la pagina D
	pop hl			;0ffc   ; H = ancho, L = alto
	out (c),h		;0ffd   ; NX (0: 256)
	cp h			;0fff
	jr nz,L_1003		;1000
	inc a			;1002
L_1003:
	out (c),a		;1003   ; NX alto
	xor a			;1005
	out (c),l		;1006   ; NY = C (0: 256)
	cp l			;1008
	jr nz,L_100C		;1009
	inc a			;100b
L_100C:
	out (c),a		;100c
	ex af,af'			;100e   ; el color
	ld b,a			;100f   ; el color: nibble bajo
	and 00fh		;1010   ; nibble bajo
	out (c),a		;1012   ; R#44
	xor a			;1014
	out (c),a		;1015
	ld a,b			;1017   ; la operacion: nibble alto...
	and 0f0h		;1018   ; la operacion: nibble alto
	rra			;101a
	rra			;101b
	rra			;101c
	rra			;101d
	or 080h		;101e   ; ...con 0x80: LMMV
	out (c),a		;1020
	ei			;1022
	ret			;1023
cambia_combate:		; Intercambia la RAM HL (0x8000) con la VRAM: 0x1000 bytes con 0xF000 (pagina 0) y 0x2800 con 0x18000-0x1A7FF (pagina 3); asi el combate (0x8000-0xB7FF) entra y sale; la RAM 0xAE00 es la VRAM 0x19E00
	xor a			;1024
	ld (0faf6h),a		;1025   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld de,0f000h		;1028   ; 0xF000: 32 franjas de 128 bytes
	ld b,020h		;102b
	call L_103A		;102d
	ld a,002h		;1030   ; la pagina 3...
	ld (0faf6h),a		;1032   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld de,08000h		;1035   ; ...0x8000 con ella: R#14 = 6, 0x18000
	ld b,050h		;1038   ; 80 franjas de 128 bytes
L_103A:
	push de			;103a
	exx			;103b
	pop hl			;103c
	exx			;103d
L_103E:
	push bc			;103e
	call cambia_franja		;103f
	pop bc			;1042
	djnz L_103E		;1043
	ret			;1045
cambia_franja:		; Intercambia 128 bytes de la RAM (HL) con 128 de la VRAM (DE alterno) usando 0xD680
	push hl			;1046
	ld de,0d680h		;1047   ; la RAM a 0xD680
	ld bc,00080h		;104a
	ldir		;104d
	exx			;104f
	pop de			;1050
	push hl			;1051
	ld bc,00080h		;1052
	call vram_a_ram		;1055   ; la VRAM a la RAM
	ex de,hl			;1058
	pop de			;1059
	push hl			;105a
	ld hl,0d680h		;105b   ; 0xD680 a la VRAM
	ld bc,00080h		;105e
	call ram_a_vram_m		;1061
	ex de,hl			;1064
	ld bc,00080h		;1065
	add hl,bc			;1068
	exx			;1069
	pop hl			;106a
	ret			;106b
L_106C:
	ld a,004h		;106c
	jr L_1076		;106e
L_1070:
	ld a,005h		;1070
	jr L_1076		;1072
L_1074:
	ld a,001h		;1074
L_1076:
	ld (0c0c8h),a		;1076
	ret			;1079
L_107A:
	ld hl,0dd23h		;107a   ; HL apunta a 0xDD23 sprites_cambia (1: cambiar de tablas de sprites)
	ld (hl),001h		;107d
	ret			;107f
L_1080:
	ld hl,0c020h		;1080
	ld a,(hl)			;1083
	add a,068h		;1084
	and 078h		;1086
	ld (hl),a			;1088
	ld a,(00007h)		;1089
	ld c,a			;108c
	xor a			;108d
	ld (0faf6h),a		;108e   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld hl,(0c024h)		;1091   ; HL = 0xC024 sprites_colores (tabla de colores de los sprites en uso)
	call vram_dir_escribe_m		;1094
	ld a,(0c020h)		;1097
	ld d,010h		;109a
	add a,a			;109c
pon_tiras:		; D tiras de 32 bytes desde 0x6A00 + A * 2 (OTIR), cada una 0x90 mas
	ld h,06ah		;109d   ; la tira A
	ld l,a			;109f
	add hl,hl			;10a0
	ld b,020h		;10a1   ; 32 bytes
	otir		;10a3   ; al VDP
	add a,090h		;10a5   ; la siguiente
	dec d			;10a7
	jr nz,pon_tiras		;10a8
	ld a,(0c023h)		;10aa
	ld e,a			;10ad
	ld a,(0c020h)		;10ae
	ld d,010h		;10b1
	ld h,0d6h		;10b3
L_10B5:
	ld b,008h		;10b5
	ld l,a			;10b7
	ex af,af'			;10b8
L_10B9:
	ld a,l			;10b9   ; L
	and 003h		;10ba   ; cada 4
	ld a,(hl)			;10bc   ; el byte
	jr nz,tiras_byte		;10bd   ; no
	add a,e			;10bf   ; + E
	cp 0d0h		;10c0   ; 0xD0?
	jr nz,tiras_byte		;10c2   ; no
	inc a			;10c4   ; + 1
tiras_byte:		; Escribe y sigue con la tira siguiente (+0x48 y 0x78)
	out (c),a		;10c5   ; al VDP
	inc l			;10c7   ; L + 1
	djnz L_10B9		;10c8   ; quedan
	ex af,af'			;10ca   ; A
	add a,048h		;10cb   ; + 0x48
	and 078h		;10cd   ; 0x00-0x78
	dec d			;10cf   ; D - 1
	jr nz,L_10B5		;10d0   ; quedan
	ret			;10d2   ; vuelve
L_10D3:
	ld a,(0dd18h)		;10d3   ; A = 0xDD18 nombre_jugador+7 (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	cp 0ffh		;10d6
	ret z			;10d8
	ld (0c04dh),a		;10d9
	ld a,0ffh		;10dc
	ld (0dd18h),a		;10de   ; 0xDD18 nombre_jugador+7 = A (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ret			;10e1
L_10E2:
	ld hl,0dd18h		;10e2
	ld a,(0c04dh)		;10e5
	cp (hl)			;10e8
	ret z			;10e9
	jr sonido_si		;10ea
sonido_vuelve:		; Si no hay peticion: el sonido 0xF5, 60 cuadros, y el 1 o el 0xF8 segun la bandera 0x1108
	ld a,(0c039h)		;10ec   ; peticion en marcha?
	or a			;10ef
	ret nz			;10f0
	ld a,0f5h		;10f1   ; el sonido 0xF5
	call sonido_si		;10f3
	ld a,03ch		;10f6   ; 60 cuadros
	call espera_n_m		;10f8
	ld de,sonido_y_espera		;10fb   ; la bandera 0x1108
	call lee_variable		;10fe
	or a			;1101
	ld a,001h		;1102   ; 1...
	jr z,sonido_y_espera		;1104
	ld a,0f8h		;1106   ; ...o 0xF8
sonido_y_espera:		; El sonido (0x1118), un cuadro y 0xC039 = 1
	call sonido_si		;1108   ; el sonido
	ld a,001h		;110b   ; 1
	call espera_n_m		;110d   ; un cuadro
	ld a,001h		;1110   ; 1
	ld (0c039h),a		;1112   ; 0xC039
	ret			;1115   ; vuelve
L_1116:
	ld a,0f4h		;1116
sonido_si:		; Si 0xC058 es 0, pide el sonido (0x1121)
	push af			;1118   ; se guarda
	ld a,(0c058h)		;1119   ; 0xC058
	or a			;111c   ; 0?
	jr z,pide_sonido_m		;111d   ; si: se pide
	pop af			;111f   ; A
	ret			;1120   ; vuelve
pide_sonido_m:		; Pide el sonido A al controlador (0x4403) con el cartucho y los bancos 8-11; guarda y repone todos los registros, slots, modo y bancos
	pop af			;1121   ; la vuelta (A va en la pila)
	di			;1122   ; sin interrupciones
	push af			;1123   ; A se guarda
	ld a,001h		;1124   ; 0xC037 = 1: peticion en marcha
	ld (0c037h),a		;1126   ; 0xC037 pidiendo_sonido_m = A (1 mientras se habla con el controlador de sonido)
	xor a			;1129   ; 0xC039 = 0
	ld (0c039h),a		;112a   ; 0xC039 = 0
	pop af			;112d   ; A (el sonido) se guarda
	push af			;112e   ; A se guarda
	ex af,af'			;112f   ; todos los registros, los alternos incluidos
	push af			;1130   ; AF'
	ex af,af'			;1131   ; A otra vez
	push bc			;1132   ; todos los registros
	push de			;1133   ; DE, HL
	push hl			;1134   ; HL
	exx			;1135   ; los alternos
	push bc			;1136   ; BC'
	push de			;1137   ; DE'
	push hl			;1138   ; HL'
	push ix		;1139   ; IX, IY
	push iy		;113b   ; IY
	push af			;113d   ; el sonido otra vez a la pila
	ld hl,(0dd02h)		;113e   ; los slots...
	ld (0dd0ah),hl		;1141   ; ...a 0xDD0A
	ld hl,(0dd04h)		;1144   ; los bancos 0x4000/0x6000...
	ld (0dd0ch),hl		;1147   ; ...a 0xDD0C
	ld hl,(0dd06h)		;114a   ; los de 0x8000/0xA000...
	ld (0dd0eh),hl		;114d   ; ...a 0xDD0E
	ld a,(0dd01h)		;1150   ; el modo...
	ld (0dd09h),a		;1153   ; ...a 0xDD09
	call cartucho_12_15_nucleo		;1156   ; el cartucho con los bancos 8-11
	pop af			;1159   ; el sonido
	ei			;115a   ; con interrupciones
	call 04403h		;115b   ; -> sonido sonido_pide | el controlador
	di			;115e   ; sin interrupciones
	call modo_20_nucleo		;115f   ; modo 0x20 para cambiar los bancos
	ld a,(0dd0ch)		;1162   ; los bancos de antes
	call banco_4000_nucleo		;1165   ; a 0x4000
	ld a,(0dd0dh)		;1168   ; el de 0x6000
	call banco_6000_nucleo		;116b   ; a 0x6000
	ld a,(0dd0eh)		;116e   ; el de 0x8000
	call banco_8000_nucleo		;1171   ; a 0x8000
	ld a,(0dd0fh)		;1174   ; el de 0xA000
	call banco_a000_nucleo		;1177   ; a 0xA000
	ld a,(0dd09h)		;117a   ; el modo de antes
	call modo_por_bit0_nucleo		;117d   ; el modo
	ld a,(0dd0ah)		;1180   ; A = 0xDD0A slots_guardados (los slots guardados)
	call slot_pagina1_nucleo		;1183   ; el slot de la pagina 1
	ld a,(0dd0bh)		;1186   ; A = 0xDD0B slots_guardados+1 (los slots guardados)
	call slot_pagina2_nucleo		;1189   ; lo de cada cuadro
	pop iy		;118c   ; todo como estaba
	pop ix		;118e
	pop hl			;1190
	pop de			;1191
	pop bc			;1192
	exx			;1193   ; los alternos
	pop hl			;1194   ; los normales
	pop de			;1195
	pop bc			;1196
	pop af			;1197
	ex af,af'			;1198   ; AF'
	pop af			;1199   ; A
	push af			;119a
	xor a			;119b   ; ya no esta dentro
	ld (0c037h),a		;119c   ; 0xC037 pidiendo_sonido_m = A (1 mientras se habla con el controlador de sonido)
	pop af			;119f   ; A
	ei			;11a0   ; interrupciones
	ret			;11a1
llama_lejos_pagina:		; Llama a la rutina A del banco 13 escribiendo en la pagina que se ve (0xC06F = 1)
	push af			;11a2
	ld a,(0c028h)		;11a3   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c0b7h),a		;11a6
	pop af			;11a9
	push af			;11aa
	ld a,001h		;11ab
	ld (0c06fh),a		;11ad
	pop af			;11b0
	call llama_lejos		;11b1
	ret			;11b4
L_11B5:
	ld a,0ffh		;11b5
	ld c,000h		;11b7
	call L_11BD		;11b9
	ret			;11bc
L_11BD:
	push af			;11bd
	xor a			;11be
	ld (0c06fh),a		;11bf
	pop af			;11c2
llama_lejos:		; Llama a la rutina A de la tabla del banco 13 (con C de argumento): guarda registros, slots y bancos, pone los bancos 12-13 y sigue en llama_lejos_fin
	push af			;11c3
	ld (0c051h),a		;11c4   ; 0xC051: la rutina
	ld a,c			;11c7
	ld (0c066h),a		;11c8   ; 0xC066: el argumento
	ld a,001h		;11cb   ; 0xC050 = 1: llamada en marcha
	ld (0c050h),a		;11cd
	ex af,af'			;11d0   ; ...y su alterno
	push af			;11d1
	push bc			;11d2   ; BC, DE, HL...
	push de			;11d3
	push hl			;11d4
	exx			;11d5   ; ...y los alternos
	push bc			;11d6   ; BC'
	push de			;11d7
	push hl			;11d8
	push ix		;11d9   ; IX e IY
	push iy		;11db   ; IY
	ld hl,(0dd02h)		;11dd   ; HL = 0xDD02 slot_pagina1 (el slot puesto en la pagina 1)
	push hl			;11e0   ; se guardan los slots
	ld a,(0dd01h)		;11e1   ; A = 0xDD01 modo_cartucho (el ultimo valor puesto en el registro de modo 0xBFFE)
	push af			;11e4   ; el modo
	ld hl,(0dd04h)		;11e5   ; HL = 0xDD04 banco_4000 (el banco del cartucho en 0x4000)
	push hl			;11e8   ; y los bancos
	ld hl,(0dd06h)		;11e9   ; HL = 0xDD06 banco_8000 (el banco del cartucho en 0x8000)
	push hl			;11ec
	call cartucho_12_13_p1_nucleo		;11ed   ; el cartucho en las paginas 1 y 2
	ei			;11f0
	ld a,(0c051h)		;11f1   ; la rutina * 2
	ld l,a			;11f4
	ld h,000h		;11f5
	add hl,hl			;11f7
	ld a,(0c06fh)		;11f8
	or a			;11fb
	ld de,04000h		;11fc
	jr z,llama_lejos_fin		;11ff
	ld de,07000h		;1201
llama_lejos_fin:		; Salta a la rutina HL de la tabla, la ejecuta y deja slots, bancos, modo y registros como estaban
	add hl,de			;1204   ; la entrada de la tabla
	ld a,(hl)			;1205   ; la rutina...
	inc hl			;1206
	ld h,(hl)			;1207   ; ...de la tabla
	ld l,a			;1208
	ld (0c054h),hl		;1209   ; 0xC054: la rutina
	ld (0125ah),sp		;120c   ; la pila, escrita en el codigo de 0x125A
	call L_125F		;1210   ; la ejecuta
L_1213:
	xor a			;1213   ; 0xC050 = 0
	ld (0c050h),a		;1214
	call cartucho_en_1_y_2_nucleo		;1217   ; el cartucho
	call modo_20_nucleo		;121a   ; modo 0x20
	pop hl			;121d   ; los bancos de antes
	ld a,h			;121e   ; el de 0xA000
	ld (0b000h),a		;121f   ; a 0xB000
	ld (0dd07h),a		;1222   ; 0xDD07 banco_a000 = A (el banco del cartucho en 0xA000)
	ld a,l			;1225   ; el de 0x8000
	ld (09000h),a		;1226   ; a 0x9000
	ld (0dd06h),a		;1229   ; 0xDD06 banco_8000 = A (el banco del cartucho en 0x8000)
	pop hl			;122c
	ld a,h			;122d   ; el de 0x6000
	ld (07000h),a		;122e   ; a 0x7000
	ld (0dd05h),a		;1231   ; 0xDD05 banco_6000 = A (el banco del cartucho en 0x6000)
	ld a,l			;1234   ; el de 0x4000
	ld (05000h),a		;1235   ; a 0x5000
	ld (0dd04h),a		;1238   ; 0xDD04 banco_4000 = A (el banco del cartucho en 0x4000)
	pop af			;123b   ; el modo de antes
	call modo_por_bit0_nucleo		;123c
	pop hl			;123f   ; los slots de antes
	push hl			;1240
	ld a,l			;1241   ; la pagina 1
	call slot_pagina1_nucleo		;1242
	pop af			;1245
	call slot_pagina2_nucleo		;1246   ; la pagina 2
	ei			;1249   ; interrupciones
	pop iy		;124a   ; los registros como estaban
	pop ix		;124c   ; IX
	pop hl			;124e   ; los alternos
	pop de			;124f
	pop bc			;1250
	exx			;1251   ; los alternos
	pop hl			;1252   ; y los normales
	pop de			;1253   ; DE
	pop bc			;1254
	pop af			;1255
	ex af,af'			;1256   ; AF alterno
	pop af			;1257   ; AF
	ret			;1258
L_1259:
	ld sp,00000h		;1259
	jp L_1213		;125c
L_125F:
	ld a,(0c066h)		;125f   ; A = el valor (pon_variable)
	ld de,02000h		;1262   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call pon_variable		;1265
	xor a			;1268
	ld (0c052h),a		;1269
	ld hl,(0c054h)		;126c   ; HL = 0xC054 rutina_lejos (la rutina que se llama con llama_lejos)
	jr L_1274		;126f
L_1271:
	call orden_guion		;1271
L_1274:
	call fin_lista		;1274
	cp 000h		;1277
	ret z			;1279
	jr L_1271		;127a
orden_guion:		; Una orden del guion (HL): su rutina de la tabla 0x12A7 (escrita en el call de 0x128C), y 0x1293
	call fin_lista		;127c   ; fin?
	inc hl			;127f   ; la orden
	inc hl			;1280
	push hl			;1281
	ld hl,012a7h		;1282   ; la tabla de rutinas
	call palabra_de_tabla_de_m		;1285
	ld (0128dh),hl		;1288   ; en el call
	pop hl			;128b
	call 00000h		;128c   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | (call cambiado)
	call tras_orden		;128f
	ret			;1292
tras_orden:		; Segun 0xC0D7 (0x30, 0x32...) despues de una orden del guion
	ld a,(0c0d7h)		;1293   ; 0xC0D7
	cp 000h		;1296   ; 0?
	ret z			;1298   ; si: vuelve
	cp 030h		;1299   ; 0x30?
	ret z			;129b   ; si: vuelve
	cp 032h		;129c   ; 0x32?
	ld a,001h		;129e   ; 1
	jr z,L_12A3		;12a0   ; si
	ret			;12a2   ; vuelve
L_12A3:
	ld (0c06eh),a		;12a3
	ret			;12a6

; ----------------------------------------------------------------------
; DATOS ordenes_guion: Las 75 ordenes del interprete de guiones (palabras; las
;   que no hacen nada van a 0x1538)
;   0x12a7..0x133d  (150 bytes)
DATA_ordenes_guion:
	defw 01538h,0134bh,01538h,01538h,01538h,01538h,01538h,0133dh	; 12a7
	defw 01539h,015a5h,015cah,015f5h,015bah,015e2h,01538h,01538h	; 12b7
	defw 01538h,01538h,01538h,01538h,013cch,013aeh,013bdh,01359h	; 12c7
	defw 01376h,0137dh,01386h,0138dh,01394h,01538h,01425h,01445h	; 12d7
	defw 013ddh,013ebh,01465h,013f8h,01405h,01415h,01429h,01449h	; 12e7
	defw 01538h,01538h,01538h,01538h,01538h,01538h,01538h,01538h	; 12f7
	defw 0148ch,014a1h,01477h,01737h,01504h,01513h,01538h,01538h	; 1307
	defw 014ddh,014f1h,01538h,01538h,0169bh,01691h,01538h,01538h	; 1317
	defw 01747h,0177ch,01792h,017f4h,01856h,0185fh,0186bh,01874h	; 1327
	defw 0187dh,0178eh,017f0h	; 1337  -> L_187D L_178E L_17F0

; ======================================================================
; CODIGO 0x133d..0x1962  (1573 bytes)
; ======================================================================


orden_bloque:		; Un bloque de ordenes (0x134F) con su resultado en D' (OR)
	exx			;133d   ; los alternos
	push de			;133e   ; se guarda
	ld d,000h		;133f   ; D' = 0
	exx			;1341   ; los normales
	call L_134F		;1342   ; el bloque
	exx			;1345   ; los alternos
	ld a,d			;1346   ; el resultado
	pop de			;1347   ; el de antes
	or d			;1348   ; con OR
	ld d,a			;1349   ; D'
	exx			;134a   ; los normales
L_134B:
	ret			;134b
L_134C:
	call orden_guion		;134c
L_134F:
	call fin_lista		;134f   ; el final?
	cp 003h		;1352   ; 3?
	jr nz,L_134C		;1354   ; no: otra
	inc hl			;1356   ; +2
	inc hl			;1357
	ret			;1358   ; vuelve
variables_restan:		; Cada variable de la lista (hasta su final): su valor - 1 (0x136E)
	call lee_palabra		;1359   ; la variable
	call lee_variable		;135c   ; su valor
	sub 001h		;135f   ; - 1
	call L_136E		;1361   ; 0x136E
	call fin_lista		;1364   ; el final?
	jr c,variables_restan		;1367   ; no: otra
	ret			;1369   ; vuelve
L_136A:
	or a			;136a
	jr L_136E		;136b
L_136D:
	scf			;136d
L_136E:
	sbc a,a			;136e   ; 0 o 0xFF
	add a,a			;136f   ; x 2
	inc a			;1370   ; + 1: 1 o 0xFF
	exx			;1371   ; los alternos
	or d			;1372   ; con D
	ld d,a			;1373   ; D
	exx			;1374   ; los normales
	ret			;1375   ; vuelve
L_1376:
	call compara_vars		;1376
	jr z,L_136A		;1379
	jr L_136D		;137b
L_137D:
	call compara_vars		;137d
	jr c,L_136D		;1380
	jr z,L_136D		;1382
	jr L_136A		;1384
L_1386:
	call compara_vars		;1386
	jr c,L_136A		;1389
	jr L_136D		;138b
L_138D:
	call compara_vars		;138d
	jr nc,L_136A		;1390
	jr L_136D		;1392
L_1394:
	call compara_vars		;1394
	jr c,L_136A		;1397
	jr z,L_136A		;1399
	jr L_136D		;139b
compara_vars:		; Compara dos variables: A = la primera y cp con la segunda
	call lee_palabra		;139d   ; la primera
	call lee_variable		;13a0   ; su valor
	push af			;13a3   ; se guarda
	call lee_palabra		;13a4   ; la segunda
	call lee_variable		;13a7   ; su valor
	ld b,a			;13aa   ; B
	pop af			;13ab   ; A
	cp b			;13ac   ; compara
	ret			;13ad   ; vuelve
orden_y:		; Condicion Y: la orden siguiente con AND en D'
	exx			;13ae   ; los alternos
	push de			;13af   ; se guarda
	ld d,000h		;13b0   ; D' = 0
	exx			;13b2   ; los normales
	call orden_guion		;13b3   ; la orden
	exx			;13b6   ; los alternos
	ld a,d			;13b7   ; el resultado
	pop de			;13b8   ; el de antes
	and d			;13b9   ; con AND
	ld d,a			;13ba   ; D'
	exx			;13bb   ; los normales
	ret			;13bc   ; vuelve
orden_o:		; Condicion O: la orden siguiente con OR en D'
	exx			;13bd   ; los alternos
	push de			;13be   ; se guarda
	ld d,000h		;13bf   ; D' = 0
	exx			;13c1   ; los normales
	call orden_guion		;13c2   ; la orden
	exx			;13c5   ; los alternos
	ld a,d			;13c6   ; el resultado
	pop de			;13c7   ; el de antes
	or d			;13c8   ; con OR
	ld d,a			;13c9   ; D'
	exx			;13ca   ; los normales
	ret			;13cb   ; vuelve
orden_no:		; Condicion NO: la orden siguiente y D' = su resultado al reves, con OR
	exx			;13cc   ; los alternos
	push de			;13cd   ; se guarda
	ld d,000h		;13ce   ; D' = 0
	exx			;13d0   ; los normales
	call orden_guion		;13d1   ; la orden
	exx			;13d4   ; los alternos
	ld a,d			;13d5   ; el resultado
	neg		;13d6   ; al reves
	pop de			;13d8   ; el de antes
	or d			;13d9   ; con OR
	ld d,a			;13da   ; D'
	exx			;13db   ; los normales
	ret			;13dc   ; vuelve
L_13DD:
	call lee_palabra		;13dd
	ld a,001h		;13e0   ; A = el valor (pon_variable)
	call pon_variable		;13e2
	call fin_lista		;13e5
	jr c,L_13DD		;13e8
	ret			;13ea
L_13EB:
	call lee_palabra		;13eb
	xor a			;13ee   ; A = el valor (pon_variable)
	call pon_variable		;13ef
	call fin_lista		;13f2
	jr c,L_13EB		;13f5
	ret			;13f7
orden_cero:		; Las variables de la lista a 0
	call lee_palabra		;13f8   ; la variable
	xor a			;13fb   ; 0
	call pon_variable		;13fc   ; se pone
	call fin_lista		;13ff   ; el final?
	jr c,orden_cero		;1402   ; no: otra
	ret			;1404   ; vuelve
orden_suma1:		; Las variables de la lista + 1
	call lee_palabra		;1405   ; la variable
	call lee_variable		;1408   ; su valor
	inc a			;140b   ; + 1
	call pon_variable		;140c   ; se pone
	call fin_lista		;140f   ; el final?
	jr c,orden_suma1		;1412   ; no: otra
	ret			;1414   ; vuelve
orden_resta1:		; Las variables de la lista - 1
	call lee_palabra		;1415   ; la variable
	call lee_variable		;1418   ; su valor
	dec a			;141b   ; - 1
	call pon_variable		;141c   ; se pone
	call fin_lista		;141f   ; el final?
	jr c,orden_resta1		;1422   ; no: otra
	ret			;1424   ; vuelve
L_1425:
	ld a,027h		;1425
	jr orden_suma		;1427
L_1429:
	xor a			;1429
orden_suma:		; Variable = variable + variable (la operacion escrita en 0x1440)
	ld (l1440h),a		;142a   ; la operacion
	call lee_palabra		;142d   ; el destino
	call lee_variable		;1430   ; su valor
	push de			;1433   ; se guardan
	push af			;1434
	call lee_palabra		;1435   ; el otro
	call lee_variable		;1438   ; su valor
	pop bc			;143b   ; BC
	pop de			;143c   ; DE
	jr c,L_143F		;143d   ; acarreo
L_143F:
	add a,b			;143f
L_1440:
	nop			;1440
	call pon_variable		;1441
	ret			;1444
L_1445:
	ld a,027h		;1445
	jr orden_resta		;1447
L_1449:
	xor a			;1449
orden_resta:		; Variable = variable - variable (la operacion escrita en 0x1460)
	ld (l1460h),a		;144a   ; la operacion
	call lee_palabra		;144d   ; el destino
	call lee_variable		;1450   ; su valor
	push de			;1453   ; se guardan
	push af			;1454
	call lee_palabra		;1455   ; el otro
	call lee_variable		;1458   ; su valor
	pop bc			;145b   ; BC
	pop de			;145c   ; DE
	ld c,a			;145d   ; C
	ld a,b			;145e   ; B
	sub c			;145f   ; - C
L_1460:
	nop			;1460
	call pon_variable		;1461
	ret			;1464
L_1465:
	call lee_palabra		;1465   ; la variable destino
	call clase_variable		;1468   ; su clase
	push de			;146b   ; se guarda
	call lee_palabra		;146c   ; la variable origen
	call lee_variable		;146f   ; su valor
	pop de			;1472   ; DE
	call pon_variable		;1473   ; se pone
	ret			;1476   ; vuelve
L_1477:
	ld a,001h		;1477
	ld (0c06eh),a		;1479
	call lee_palabra		;147c
	call lee_variable		;147f
L_1482:
	ld (0c053h),a		;1482   ; 0xC053 cuenta_c053 = A (cuenta de cuadros que baja)
L_1485:
	ld a,(0c053h)		;1485   ; A = 0xC053 cuenta_c053 (cuenta de cuadros que baja)
	or a			;1488
	jr nz,L_1485		;1489
	ret			;148b
orden_texto:		; El texto de la palabra (escrita en 0x1498) por 0x1AB4
	call lee_palabra		;148c   ; la palabra
	ld (01498h),de		;148f   ; en el ld de,nn
	push hl			;1493   ; se guarda
	exx			;1494   ; los alternos
	push de			;1495   ; se guarda
	exx			;1496   ; los normales
	ld de,00000h		;1497   ; el texto (escrito)
	call L_1AB4		;149a   ; se escribe
	pop de			;149d   ; se recupera
	exx			;149e   ; los alternos
	pop hl			;149f   ; HL
	ret			;14a0   ; vuelve
L_14A1:
	exx			;14a1
	ld hl,0c090h		;14a2
	exx			;14a5
	call lee_palabra		;14a6
	ld (014d3h),de		;14a9
copia_palabras:		; Copia palabras de HL al destino HL alterno mientras 0x18B9 no diga basta; luego llama
	call fin_lista		;14ad   ; el final?
	jr nc,llama_codigo		;14b0   ; si: el codigo
	call lee_palabra		;14b2   ; la palabra
	ld a,e			;14b5   ; E
	exx			;14b6   ; los alternos
	ld (hl),a			;14b7   ; a HL'
	inc hl			;14b8   ; siguiente
	exx			;14b9   ; los normales
	ld a,d			;14ba   ; D
	exx			;14bb   ; los alternos
	ld (hl),a			;14bc   ; a HL'
	inc hl			;14bd   ; siguiente
	exx			;14be   ; los normales
	jr copia_palabras		;14bf   ; otra
llama_codigo:		; Llama a la rutina escrita en 0x14D2 con la RAM (o, en pausa, los bancos 14-15) en la pagina 1, y deja los bancos 12-13 despues
	push hl			;14c1
	exx			;14c2
	push de			;14c3
	exx			;14c4
	ld a,(0c1a1h)		;14c5   ; pausa?
	or a			;14c8
	push af			;14c9
	call z,ram_en_1_y_2_nucleo		;14ca   ; no: la RAM
	pop af			;14cd
	call nz,cartucho_14_15_p1_nucleo		;14ce   ; si: el fichero 1
	ei			;14d1
	call 00000h		;14d2   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | (call cambiado)
	call cartucho_12_13_p1_nucleo		;14d5   ; los bancos 12-13 otra vez
	ei			;14d8
	pop de			;14d9
	exx			;14da
	pop hl			;14db
	ret			;14dc
texto_e:		; El texto E (escrito en el ld a,n de 0x14E8) con 0x0257
	call lee_palabra		;14dd   ; la palabra
	ld a,e			;14e0   ; E
	ld (014e9h),a		;14e1   ; en el ld a,n de 0x14E8
	push hl			;14e4   ; se guarda
	exx			;14e5   ; los alternos
	push de			;14e6   ; se guarda
	exx			;14e7   ; los normales
	ld a,000h		;14e8   ; A = el sonido
	call L_0257		;14ea   ; se pide
	pop de			;14ed   ; se recupera
	exx			;14ee   ; los alternos
	pop hl			;14ef   ; HL
	ret			;14f0   ; vuelve
orden_sonido_espera:		; El sonido (0x14DD), 0x1482 con 0x78, el sonido 1 y 0x1482 con 1
	call texto_e		;14f1   ; el sonido
	ld a,078h		;14f4   ; 0x78
	call L_1482		;14f6   ; 0x1482
	ld a,001h		;14f9   ; 1
	call L_0257		;14fb   ; el sonido
	ld a,001h		;14fe   ; 1
	call L_1482		;1500   ; 0x1482
	ret			;1503   ; vuelve
orden_sala:		; Carga la sala del byte (0x197E) conservando 0x125A y sigue (0x1259)
	ld a,(hl)			;1504   ; la sala
	ld hl,(0125ah)		;1505   ; 0x125A
	push hl			;1508   ; se guarda
	call carga_sala		;1509   ; se carga
	pop hl			;150c   ; HL
	ld (0125ah),hl		;150d   ; otra vez
	jp L_1259		;1510   ; sigue
carga_grupo_tabla:		; Copia el grupo (8 bytes) de la palabra de HL a 0xC108 y lo carga
	call lee_palabra		;1513   ; el puntero al grupo
	push hl			;1516
	ex de,hl			;1517
	ld de,0c108h		;1518   ; a 0xC108
	ld bc,00008h		;151b
	ldir		;151e
	pop hl			;1520
	push hl			;1521
	exx			;1522
	push de			;1523
	exx			;1524
	call carga_modo_2		;1525   ; sin preparar la pantalla
	ld hl,0c108h		;1528
	call carga_grupo		;152b   ; lo carga
	call carga_modo_0		;152e
	call cartucho_12_13_p1_nucleo		;1531   ; los bancos 12-13 otra vez
	pop de			;1534
	exx			;1535
	pop hl			;1536
	ret			;1537
L_1538:
	ret			;1538
L_1539:
	exx			;1539   ; los alternos
	push de			;153a   ; se guarda
	ld d,000h		;153b   ; D' = 0
	exx			;153d   ; los normales
	call L_1548		;153e   ; 0x1548
	exx			;1541   ; los alternos
	pop de			;1542   ; se recupera
	exx			;1543   ; los normales
	ret			;1544   ; vuelve
L_1545:
	call orden_guion		;1545
L_1548:
	call fin_lista		;1548   ; el final?
	cp 010h		;154b   ; 0x10?
	jr z,L_1555		;154d   ; si
	cp 011h		;154f   ; 0x11?
	jr z,L_1560		;1551   ; si
	jr L_1545		;1553   ; sigue
L_1555:
	inc hl			;1555   ; +2
	inc hl			;1556
	exx			;1557   ; los alternos
	ld a,d			;1558   ; D'
	exx			;1559   ; los normales
	cp 001h		;155a   ; 1?
	jr z,L_156B		;155c   ; si
	jr lista_busca_10		;155e   ; sigue
L_1560:
	inc hl			;1560   ; +2
	inc hl			;1561
	exx			;1562   ; los alternos
	ld a,d			;1563   ; D'
	exx			;1564   ; los normales
	cp 0ffh		;1565   ; 0xFF?
	jr z,L_156B		;1567   ; si
	jr lista_busca_10		;1569   ; sigue
L_156B:
	call lista_hasta_10		;156b
lista_busca_10:		; Recorre la lista (0x18AF) hasta 4: con 0x10 a 0x1555, 0x11 a 0x1560, 8 llama 0x1585
	call lista_final		;156e   ; la siguiente
	cp 010h		;1571   ; 0x10?
	jr z,L_1555		;1573   ; si
	cp 011h		;1575   ; 0x11?
	jr z,L_1560		;1577   ; si
	inc hl			;1579   ; +2
	inc hl			;157a
	cp 004h		;157b   ; 4?
	ret z			;157d   ; si: vuelve
	cp 008h		;157e   ; 8?
	call z,lista_salta		;1580   ; si: 0x1585
	jr lista_busca_10		;1583   ; otra
lista_salta:		; Salta entradas (0x18AF) hasta la 4 (con 8 entra en otra)
	call lista_final		;1585   ; el final de la entrada
	inc hl			;1588   ; +2
	inc hl			;1589
	cp 004h		;158a   ; 4?
	ret z			;158c   ; si: vuelve
	cp 008h		;158d   ; 8?
	call z,lista_salta		;158f   ; si: otra mas
	jr lista_salta		;1592   ; sigue
L_1594:
	call orden_guion		;1594
lista_hasta_10:		; Hasta un 0x10, 0x11 o 4 (0x18B9)
	call fin_lista		;1597   ; el final?
	cp 010h		;159a   ; 0x10?
	ret z			;159c   ; si: vuelve
	cp 011h		;159d   ; 0x11?
	ret z			;159f   ; si: vuelve
	cp 004h		;15a0   ; 4?
	ret z			;15a2   ; si: vuelve
	jr L_1594		;15a3   ; sigue
L_15A5:
	call lee_palabra		;15a5
	call sitio_variable		;15a8
	call L_15AF		;15ab
	ret			;15ae
L_15AF:
	ld a,(de)			;15af
	cp 0ffh		;15b0
	jr nc,L_15B5		;15b2
	inc a			;15b4
L_15B5:
	ld (de),a			;15b5
	call L_1608		;15b6
	ret			;15b9
L_15BA:
	call lee_palabra		;15ba
	call sitio_variable		;15bd
	call L_15C4		;15c0
	ret			;15c3
L_15C4:
	ld a,(de)			;15c4
	inc a			;15c5
	call L_1608		;15c6
	ret			;15c9
L_15CA:
	call lee_palabra		;15ca
	call sitio_variable		;15cd
	call L_15D4		;15d0
	ret			;15d3
L_15D4:
	ld a,(de)			;15d4
	cp 0ffh		;15d5
	jr nc,L_15DA		;15d7
	inc a			;15d9
L_15DA:
	ld (de),a			;15da   ; guardado
	ld b,(hl)			;15db   ; B
	inc hl			;15dc   ; +2
	inc hl			;15dd
	call L_1615		;15de   ; 0x1615
	ret			;15e1   ; vuelve
L_15E2:
	call lee_palabra		;15e2
	call sitio_variable		;15e5
	call L_15EC		;15e8
	ret			;15eb
L_15EC:
	ld a,(de)			;15ec   ; + 1
	inc a			;15ed
	ld b,(hl)			;15ee   ; B
	inc hl			;15ef   ; +2
	inc hl			;15f0
	call L_1615		;15f1   ; 0x1615
	ret			;15f4   ; vuelve
orden_cuenta_sube:		; La variable + 1 (por su sitio, 0x1906) y salta por la lista (0x1654, 0x1625, 0x1681)
	call lee_palabra		;15f5   ; la variable
	call sitio_variable		;15f8   ; su sitio
	ld a,(de)			;15fb   ; el valor
	inc a			;15fc   ; + 1
	ld (de),a			;15fd   ; guardado
	call L_1654		;15fe   ; 0x1654
	call L_1625		;1601   ; 0x1625
	call lista_hasta_5		;1604   ; hasta la 5
	ret			;1607   ; vuelve
L_1608:
	dec a			;1608
	jr z,L_160E		;1609
	call L_1630		;160b
L_160E:
	call L_1625		;160e
	call lista_hasta_5		;1611
	ret			;1614
L_1615:
	cp b			;1615
	jr nc,L_161B		;1616
	call L_1630		;1618
L_161B:
	call L_1625		;161b
	call lista_hasta_5		;161e
	ret			;1621
L_1622:
	call orden_guion		;1622
L_1625:
	call fin_lista		;1625   ; el final?
	cp 012h		;1628   ; 0x12?
	ret z			;162a   ; si: vuelve
	cp 005h		;162b   ; 5?
	ret z			;162d   ; si: vuelve
	jr L_1622		;162e   ; sigue
L_1630:
	ld b,a			;1630
L_1631:
	ld (L_164F+1),hl		;1631
L_1634:
	call lista_final		;1634   ; el final de la entrada
	inc hl			;1637   ; +2
	inc hl			;1638
	call L_167A		;1639   ; 0x167A
	jr nc,L_1643		;163c   ; no
	call lista_hasta_5		;163e   ; hasta la 5
	jr L_1634		;1641   ; otra
L_1643:
	cp 005h		;1643   ; 5?
	jr z,L_164F		;1645   ; si
	cp 012h		;1647   ; 0x12?
	jr nz,L_1634		;1649   ; no: otra
	dec b			;164b   ; B - 1
	ret z			;164c   ; 0: vuelve
	jr L_1631		;164d   ; otra
L_164F:
	ld hl,00000h		;164f
	scf			;1652
	ret			;1653
L_1654:
	ld b,a			;1654
	ld (L_1673+1),hl		;1655
L_1658:
	call lista_final		;1658   ; el final de la entrada
	inc hl			;165b   ; +2
	inc hl			;165c
	call L_167A		;165d   ; 0x167A
	jr nc,L_1667		;1660   ; no
	call lista_hasta_5		;1662   ; hasta la 5
	jr L_1658		;1665   ; otra
L_1667:
	cp 005h		;1667   ; 5?
	jr z,L_1673		;1669   ; si
	cp 012h		;166b   ; 0x12?
	jr nz,L_1658		;166d   ; no: otra
	dec b			;166f   ; B - 1
	ret z			;1670   ; 0: vuelve
	jr L_1658		;1671   ; otra
L_1673:
	ld hl,00000h		;1673
	dec b			;1676
	ret z			;1677
	jr L_1658		;1678
L_167A:
	cp 009h		;167a
	ccf			;167c
	ret nc			;167d
	cp 00eh		;167e
	ret			;1680
lista_hasta_5:		; Salta entradas (0x18AF) hasta la 5; con 0x167A, otra mas
	call lista_final		;1681   ; el final de la entrada
	inc hl			;1684   ; +2
	inc hl			;1685
	cp 005h		;1686   ; 5?
	ret z			;1688   ; si: vuelve
	call L_167A		;1689   ; 0x167A
	call c,lista_hasta_5		;168c   ; acarreo: otra
	jr lista_hasta_5		;168f   ; sigue
L_1691:
	ld de,(L_16EC+1)		;1691
	push de			;1695
	ld de,0c01ah		;1696   ; DE apunta a 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	jr L_16A3		;1699
L_169B:
	ld de,(L_16EC+1)		;169b
	push de			;169f
	ld de,0c01bh		;16a0   ; DE apunta a 0xC01B pulsado_m (lo pulsado en este cuadro)
L_16A3:
	ld (L_16EC+1),de		;16a3
L_16A7:
	push hl			;16a7
L_16A8:
	call mandos_g		;16a8
L_16AB:
	call lista_final		;16ab   ; el final de la entrada
	inc hl			;16ae   ; +2
	inc hl			;16af
	call L_171E		;16b0   ; 0x171E
	jr nc,L_16BA		;16b3   ; no
	call salta_hasta_2		;16b5   ; hasta la 2
	jr L_16AB		;16b8   ; otra
L_16BA:
	cp 002h		;16ba
	jr nz,orden_tecla		;16bc
	pop hl			;16be
	jr L_16A7		;16bf
orden_tecla:		; Las ordenes 0x28-0x2D: B = el bit de lo pulsado (0xC01B) que piden: arriba, abajo, izquierda, derecha, disparo, GRAPH
	call L_1725		;16c1   ; la orden
	jr nc,L_16AB		;16c4   ; no
	ld b,001h		;16c6   ; bit 0
	cp 028h		;16c8   ; 0x28?
	jr z,L_16EC		;16ca   ; si
	ld b,002h		;16cc   ; bit 1
	cp 029h		;16ce   ; 0x29?
	jr z,L_16EC		;16d0   ; si
	ld b,004h		;16d2   ; bit 2
	cp 02ah		;16d4   ; 0x2A?
	jr z,L_16EC		;16d6   ; si
	ld b,008h		;16d8   ; bit 3
	cp 02bh		;16da   ; 0x2B?
	jr z,L_16EC		;16dc   ; si
	ld b,010h		;16de   ; bit 4
	cp 02ch		;16e0   ; 0x2C?
	jr z,L_16EC		;16e2   ; si
	ld b,020h		;16e4   ; bit 5
	cp 02dh		;16e6
	jr z,L_16EC		;16e8
	ld b,03fh		;16ea
L_16EC:
	ld a,(0c01bh)		;16ec   ; lo pulsado
	and b			;16ef   ; con el bit
	jr z,L_16A8		;16f0   ; no
	call L_1702		;16f2   ; 0x1702
	call salta_hasta_2		;16f5   ; 0x170E
	pop de			;16f8   ; se quitan...
	pop de			;16f9   ; ...dos
	ld (L_16EC+1),de		;16fa   ; en el ld
	ret			;16fe   ; vuelve
L_16FF:
	call orden_guion		;16ff
L_1702:
	call fin_lista		;1702   ; el final?
	cp 002h		;1705   ; 2?
	ret z			;1707   ; si: vuelve
	call L_1725		;1708   ; 0x1725
	ret c			;170b   ; acarreo: vuelve
	jr L_16FF		;170c   ; otra
salta_hasta_2:		; Salta entradas hasta la 2 (con 0x171E, otra mas)
	call lista_final		;170e   ; el final de la entrada
	inc hl			;1711   ; +2
	inc hl			;1712
	cp 002h		;1713   ; 2?
	ret z			;1715   ; si: vuelve
	call L_171E		;1716   ; 0x171E
	call c,salta_hasta_2		;1719   ; acarreo: otra
	jr salta_hasta_2		;171c   ; sigue
L_171E:
	cp 03ch		;171e
	ccf			;1720
	ret nc			;1721
	cp 03eh		;1722
	ret			;1724
L_1725:
	cp 028h		;1725
	ccf			;1727
	ret nc			;1728
	cp 02fh		;1729
	ret			;172b
mandos_g:		; Los mandos (0x0B81) guardando HL y DE'
	push hl			;172c   ; se guarda
	exx			;172d   ; los alternos
	push de			;172e   ; se guarda
	exx			;172f   ; los normales
	call lee_mandos_m		;1730   ; los mandos
	pop de			;1733   ; se recupera
	exx			;1734   ; los alternos
	pop hl			;1735   ; HL
	ret			;1736   ; vuelve
orden_espera_tecla:		; Sin pausa: espera a que se pulse algo (bits 0-5)
	ld a,(0c1a1h)		;1737   ; la pausa
	or a			;173a   ; 0?
	ret nz			;173b   ; no: vuelve
	call mandos_g		;173c   ; los mandos
	ld a,(0c01bh)		;173f   ; lo pulsado
	and 03fh		;1742   ; bits 0-5
	jr z,orden_espera_tecla		;1744   ; nada: espera
	ret			;1746   ; vuelve
orden_copia16:		; Variable de 16 bits = variable de 16 bits (la palabra se escribe en 0x1760); con acarreo, 0x176C
	call lee_palabra		;1747   ; el destino
	call clase_variable		;174a   ; su clase
	push de			;174d   ; se guarda
	call lee_palabra		;174e   ; el origen
	ld (01760h),de		;1751   ; en el ld de,nn de 0x175F
	call lee_variable		;1755   ; su valor
	pop de			;1758   ; DE
	jr c,copia16_resto		;1759   ; acarreo
	call pon_variable		;175b   ; el bajo
	push de			;175e   ; se guarda
	ld de,00000h		;175f   ; el origen (escrito)
	inc de			;1762   ; + 1
	call lee_variable		;1763   ; el alto
	pop de			;1766   ; DE
	inc de			;1767   ; + 1
	call pon_variable		;1768   ; el alto
	ret			;176b
copia16_resto:		; El bajo y el alto de la variable siguiente
	call pon_variable		;176c   ; el bajo
	push de			;176f   ; se guarda
	call lee_palabra		;1770   ; la variable
	call lee_variable		;1773   ; su valor
	pop de			;1776   ; DE
	inc de			;1777   ; + 1
	call pon_variable		;1778   ; el alto
	ret			;177b   ; vuelve
orden_cero16:		; Las variables de 16 bits de la lista a 0
	call lee_palabra		;177c   ; la variable
	xor a			;177f   ; 0
	call pon_variable		;1780   ; el bajo
	inc de			;1783   ; + 1
	xor a			;1784   ; 0
	call pon_variable		;1785   ; el alto
	call fin_lista		;1788   ; el final?
	jr c,orden_cero16		;178b   ; no: otra
	ret			;178d   ; vuelve
L_178E:
	ld a,027h		;178e
	jr orden_suma16		;1790
L_1792:
	xor a			;1792
orden_suma16:		; Variable de 16 bits + otra (los adc se escriben en 0x17B6, 0x17CE, 0x17D4, 0x17EB)
	ld (l17b6h),a		;1793   ; la operacion...
	ld (l17ceh),a		;1796   ; ...escrita...
	ld (l17d4h),a		;1799   ; ...en sus...
	ld (l17ebh),a		;179c   ; ...sitios
	call lee_palabra		;179f   ; el destino
	call lee_variable		;17a2   ; su valor
	push de			;17a5   ; se guardan
	push af			;17a6
	call lee_palabra		;17a7   ; el otro
	ld (017c2h),de		;17aa   ; en 0x17C2
	call lee_variable		;17ae   ; su valor
	pop bc			;17b1   ; BC
	pop de			;17b2   ; DE
	jr c,L_17D3		;17b3   ; acarreo
	add a,b			;17b5   ; + B
L_17B6:
	nop			;17b6   ; la operacion (escrita)
	push af			;17b7   ; se guarda
	call pon_variable		;17b8   ; el bajo
	inc de			;17bb   ; + 1
	call lee_variable		;17bc   ; el alto
	push de			;17bf   ; se guardan
	push af			;17c0
	ld de,00000h		;17c1   ; el otro (escrito)
	inc de			;17c4   ; + 1
	call lee_variable		;17c5   ; su alto
	pop bc			;17c8   ; BC
	pop de			;17c9   ; DE
	ld c,a			;17ca   ; C
	pop af			;17cb   ; A
	ld a,c			;17cc   ; C
	adc a,b			;17cd   ; con el acarreo
L_17CE:
	nop			;17ce
	call pon_variable		;17cf
	ret			;17d2
L_17D3:
	add a,b			;17d3
L_17D4:
	nop			;17d4   ; la operacion (escrita)
	push af			;17d5   ; se guarda
	call pon_variable		;17d6   ; el bajo
	inc de			;17d9   ; + 1
	call lee_variable		;17da   ; el alto
	push de			;17dd   ; se guardan
	push af			;17de
	call lee_palabra		;17df   ; el otro
	call lee_variable		;17e2   ; su valor
	pop bc			;17e5   ; BC
	pop de			;17e6   ; DE
	ld c,a			;17e7   ; C
	pop af			;17e8   ; A
	ld a,c			;17e9   ; C
	adc a,b			;17ea   ; con el acarreo
L_17EB:
	nop			;17eb
	call pon_variable		;17ec
	ret			;17ef
L_17F0:
	ld a,027h		;17f0
	jr orden_resta16		;17f2
L_17F4:
	xor a			;17f4
orden_resta16:		; Variable de 16 bits - otra (los sbc se escriben en 0x181A, 0x1832, 0x183A, 0x1851)
	ld (l181ah),a		;17f5   ; la operacion...
	ld (l1832h),a		;17f8   ; ...escrita...
	ld (l183ah),a		;17fb   ; ...en sus...
	ld (l1851h),a		;17fe   ; ...sitios
	call lee_palabra		;1801   ; el destino
	call lee_variable		;1804   ; su valor
	push de			;1807   ; se guardan
	push af			;1808
	call lee_palabra		;1809   ; el otro
	ld (01826h),de		;180c   ; en 0x1826
	call lee_variable		;1810   ; su valor
	pop bc			;1813   ; BC
	pop de			;1814   ; DE
	jr c,L_1837		;1815   ; acarreo
	ld c,a			;1817   ; C
	ld a,b			;1818   ; B
	sub c			;1819   ; - C
L_181A:
	nop			;181a   ; la operacion (escrita)
	push af			;181b   ; se guarda
	call pon_variable		;181c   ; el bajo
	inc de			;181f   ; + 1
	call lee_variable		;1820   ; el alto
	push de			;1823   ; se guardan
	push af			;1824
	ld de,00000h		;1825   ; el otro (escrito)
	inc de			;1828   ; + 1
	call lee_variable		;1829   ; su alto
	pop bc			;182c   ; BC
	pop de			;182d   ; DE
	ld c,a			;182e   ; C
	pop af			;182f   ; A
	ld a,b			;1830   ; B
	sbc a,c			;1831   ; con el acarreo
L_1832:
	nop			;1832
	call pon_variable		;1833
	ret			;1836
L_1837:
	ld c,a			;1837
	ld a,b			;1838
	sub c			;1839
L_183A:
	nop			;183a   ; la operacion (escrita)
	push af			;183b   ; se guarda
	call pon_variable		;183c   ; el bajo
	inc de			;183f   ; + 1
	call lee_variable		;1840   ; el alto
	push de			;1843   ; se guardan
	push af			;1844
	call lee_palabra		;1845   ; el otro
	call lee_variable		;1848   ; su valor
	pop bc			;184b   ; BC
	pop de			;184c   ; DE
	ld c,a			;184d   ; C
	pop af			;184e   ; A
	ld a,b			;184f   ; B
	sbc a,c			;1850   ; con el acarreo
L_1851:
	nop			;1851
	call pon_variable		;1852
	ret			;1855
L_1856:
	call compara16		;1856
	jp z,L_136A		;1859
	jp L_136D		;185c
L_185F:
	call compara16		;185f
	jp c,L_136D		;1862
	jp z,L_136D		;1865
	jp L_136A		;1868
L_186B:
	call compara16		;186b
	jp c,L_136A		;186e
	jp L_136D		;1871
L_1874:
	call compara16		;1874
	jp nc,L_136A		;1877
	jp L_136D		;187a
L_187D:
	call compara16		;187d
	jp c,L_136A		;1880
	jp z,L_136A		;1883
	jp L_136D		;1886
compara16:		; Compara las dos variables de 16 bits siguientes (0x1898)
	call lee16		;1889   ; la primera
	push bc			;188c   ; se guarda
	call lee16		;188d   ; la segunda
	pop de			;1890   ; DE = la primera
	push hl			;1891   ; se guarda
	ex de,hl			;1892   ; HL = la primera
	or a			;1893   ; sin acarreo
	sbc hl,bc		;1894   ; menos la segunda
	pop hl			;1896   ; HL
	ret			;1897   ; vuelve
lee16:		; BC = la variable de 16 bits siguiente (C el bajo, B el alto)
	call lee_palabra		;1898   ; la variable
	call lee_variable		;189b   ; su valor
	ld c,a			;189e   ; C
	jr c,L_18A7		;189f   ; acarreo
	inc de			;18a1   ; + 1
	call lee_variable		;18a2   ; el alto
	ld b,a			;18a5   ; B
	ret			;18a6   ; vuelve
L_18A7:
	call lee_palabra		;18a7
	call lee_variable		;18aa
	ld b,a			;18ad
	ret			;18ae
lista_final:		; HL hasta el 0xFF que acaba la entrada (de dos en dos); A = el byte de antes
	inc hl			;18af   ; siguiente
	ld a,(hl)			;18b0   ; el byte
	inc hl			;18b1   ; siguiente
	inc a			;18b2   ; 0xFF?
	jr nz,lista_final		;18b3   ; no: otra
	dec hl			;18b5   ; atras...
	dec hl			;18b6   ; ...dos
	ld a,(hl)			;18b7   ; el byte
	ret			;18b8   ; vuelve
fin_lista:		; Acarreo si (HL+1) no es 0xFF; si lo es, A = (HL) sin acarreo
	ld a,(hl)			;18b9   ; el primero
	ex af,af'			;18ba   ; A'
	inc hl			;18bb   ; siguiente
	ld a,(hl)			;18bc   ; el segundo
	dec hl			;18bd   ; atras
	inc a			;18be   ; 0xFF?
	scf			;18bf   ; acarreo
	ret nz			;18c0   ; no: vuelve
	ex af,af'			;18c1   ; el primero
	or a			;18c2   ; sin acarreo
	ret			;18c3   ; vuelve

; ----------------------------------------------------------------------
; =====  Variables del juego: un numero de 16 bits = un valor, una bandera o un byte  =====
; ----------------------------------------------------------------------
lee_variable:		; A = la variable DE: 0x00nn el valor nn; 0x1000-0x17FF una bandera (0 o 0xFF); 0x2000-0x217F el byte de 0xCE00 + (DE - 0x2000)
	push de			;18c4   ; se guardan
	push bc			;18c5
	call lee_variable_r		;18c6   ; el valor
	pop bc			;18c9   ; se recuperan
	pop de			;18ca
	ret			;18cb   ; vuelve
lee_variable_r:		; Lo mismo sin guardar BC ni DE
	call sitio_variable		;18cc   ; donde esta
	ret c			;18cf   ; un valor: A = E
	jr nz,L_18D4		;18d0   ; una bandera
	ld a,(de)			;18d2   ; un byte
	ret			;18d3
L_18D4:
	ld b,a			;18d4   ; el bit
	ld a,(de)			;18d5
	and b			;18d6
	sub 001h		;18d7   ; 0xFF si esta, 0 si no
	sbc a,a			;18d9
	cpl			;18da
	ld b,a			;18db
	ld a,001h		;18dc
	or a			;18de
	ld a,b			;18df
	ret			;18e0
pon_variable:		; La variable DE = A (una bandera: puesta si A no es 0)
	push de			;18e1   ; se guardan
	push bc			;18e2
	call pon_variable_r		;18e3   ; se pone
	pop bc			;18e6   ; se recuperan
	pop de			;18e7
	ret			;18e8   ; vuelve
pon_variable_r:		; Lo mismo sin guardar BC ni DE
	push af			;18e9
	call sitio_variable		;18ea   ; donde esta
	pop bc			;18ed
	jr nz,L_18F4		;18ee
	ld a,b			;18f0   ; un byte: A
	ld (de),a			;18f1
	xor a			;18f2
	ret			;18f3
L_18F4:
	push af			;18f4   ; una bandera
	xor a			;18f5   ; A distinto de 0...
	sub b			;18f6
	sbc a,a			;18f7   ; ...todo unos
	pop bc			;18f8
	and b			;18f9   ; el bit si toca
	ld c,a			;18fa
	ld a,b			;18fb
	ex de,hl			;18fc
	cpl			;18fd   ; los demas bits como estaban
	and (hl)			;18fe
	or c			;18ff   ; con el nuestro
	ld (hl),a			;1900
	ex de,hl			;1901
	ld a,001h		;1902
	or a			;1904
	ret			;1905
sitio_variable:		; DE = donde esta la variable DE; NZ y A = el bit si es una bandera; acarreo si es un valor
	push hl			;1906   ; se guardan
	push bc			;1907
	call sitio_variable_r		;1908   ; el sitio
	pop bc			;190b   ; se recuperan
	pop hl			;190c
	ret			;190d   ; vuelve
sitio_variable_r:		; Lo mismo sin guardar HL ni BC
	call clase_variable		;190e
	jr c,es_valor		;1911   ; un valor
	jr nz,sitio_bandera		;1913   ; una bandera
	ld hl,0ae00h		;1915   ; un byte: 0xAE00 + DE (0x2000 da 0xCE00)
	add hl,de			;1918
	ex de,hl			;1919
	xor a			;191a
	ret			;191b
sitio_bandera:		; DE = 0xCB00 + DE / 8 (0x1000 da 0xCD00) y A = el bit (DE y 7)
	xor a			;191c
	ld b,003h		;191d   ; 3 bits...
L_191F:
	srl d		;191f   ; ...de DE a A
	rr e		;1921
	rra			;1923
	djnz L_191F		;1924
	rlca			;1926   ; a los bits bajos
	rlca			;1927
	rlca			;1928
	and 007h		;1929
	inc a			;192b   ; bit 0-7 -> 1-8
	ld b,a			;192c
	ld a,080h		;192d   ; el bit
L_192F:
	rlca			;192f
	djnz L_192F		;1930
	ld hl,0cb00h		;1932   ; 0xCB00 + DE / 8
	add hl,de			;1935
	ex de,hl			;1936
	or a			;1937
	ret			;1938
es_valor:		; Un valor: A = E y acarreo
	ret nz			;1939
	xor a			;193a
	ld a,e			;193b
	scf			;193c
	ret			;193d
clase_variable:		; Que es DE: acarreo si D = 0 (un valor); Z si D = 0x20 o 0x21 con E menor que 0x80 (un byte); NZ si no (una bandera)
	ld a,d			;193e   ; D = 0
	or a			;193f
	scf			;1940
	ret z			;1941
	ld a,d			;1942   ; 0x10-0x17...
	sub 010h		;1943
	cp 008h		;1945
	jr c,es_bandera		;1947   ; ...una bandera
	ld a,d			;1949   ; 0x20: un byte
	cp 020h		;194a
	jr z,es_byte		;194c
	cp 021h		;194e   ; 0x21...
	jr nz,es_bandera		;1950
	ld a,e			;1952   ; ...hasta 0x217F: un byte
	cp 080h		;1953
	jr c,es_byte		;1955
es_bandera:		; NZ
	ld a,001h		;1957
	or a			;1959
	ret			;195a
es_byte:		; Z
	xor a			;195b
	ret			;195c
lee_palabra:		; DE = (HL), HL + 2
	ld e,(hl)			;195d
	inc hl			;195e
	ld d,(hl)			;195f
	inc hl			;1960
	ret			;1961

; ----------------------------------------------------------------------
; DATOS sin_trazar_1962: 18 bytes de codigo que el trazado no alcanza: ld
;   d,001h; push de; ld de,01400h; call 009fah; pop af; call 018e1h
;   0x1962..0x1974  (18 bytes)
DATA_sin_trazar_1962:
	defb 016h,001h,0d5h,011h,000h,014h,0cdh,0fah,009h,0f1h,0cdh,0e1h,018h,0c9h,016h,000h	; 1962  ................
	defb 018h,0f0h	; 1972

; ======================================================================
; CODIGO 0x1974..0x1bd9  (613 bytes)
; ======================================================================


carga_sala_actual:		; 0x197C y carga la sala 0xC1A2
	call L_197C		;1974
	ld a,(0c1a2h)		;1977
	jr carga_sala		;197a
L_197C:
	ld a,03fh		;197c
carga_sala:		; Carga la sala A: lee el sector 6 (parejas por sala), copia su entrada a 0xC100 (disco, parte A, parte B), pide el disco y lee las dos partes (la 0x3F en 0x7000; las demas en 0x4000)
	di			;197e
	push af			;197f   ; la sala...
	ld (0c0c2h),a		;1980   ; ...en 0xC0C2
	ld a,0c9h		;1983   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;1985   ; ...mientras se usa el disco
	pop af			;1988
	ld bc,00006h		;1989   ; el sector 6
	ld de,0d700h		;198c   ; DE apunta a 0xD700 dir_bufer (una parte del directorio (o el sector 0) leida)
	ld a,001h		;198f   ; 1 sector
	call lee_sectores_m		;1991
	ld a,(0c0c2h)		;1994   ; la sala
	ld l,a			;1997
	ld h,000h		;1998
	add hl,hl			;199a   ; * 8
	add hl,hl			;199b
	add hl,hl			;199c
	ld de,0d700h		;199d   ; DE apunta a 0xD700 dir_bufer (una parte del directorio (o el sector 0) leida)
	add hl,de			;19a0
	ld de,0c100h		;19a1   ; su entrada...
	ld bc,00008h		;19a4   ; ...8 bytes a 0xC100
	ldir		;19a7
	ld hl,0c100h		;19a9   ; el disco
	ld a,(hl)			;19ac
	or a			;19ad
	call nz,pide_disco_m		;19ae   ; pide el disco
	ld a,(0c103h)		;19b1   ; cuantos sectores tiene la parte A
	or a			;19b4
	jr z,L_19DE		;19b5   ; ninguno
	ld (0c113h),a		;19b7   ; 0xC113: cuantos
	ld ix,0c110h		;19ba   ; la entrada de lectura
	ld hl,(0c101h)		;19be   ; el sector
	ld (0c111h),hl		;19c1   ; 0xC111 lectura+1 = HL (la lectura en marcha)
	ld a,(0c0c2h)		;19c4   ; la sala
	cp 03fh		;19c7   ; la 0x3F...
	ld hl,04000h		;19c9   ; ...en 0x4000...
	jr nz,L_19D0		;19cc
	ld h,070h		;19ce   ; ...o en 0x7000
L_19D0:
	ld (0c114h),hl		;19d0   ; 0xC114 lectura+4 = HL (la lectura en marcha)
	ld (ix+006h),003h		;19d3
	ld (ix+000h),00ch		;19d7
	call L_06C2		;19db
L_19DE:
	ld a,(0c106h)		;19de   ; A = 0xC106 sala_entrada+6 (la entrada de la sala (sector 6): disco, parte A (sector, cuantos), parte B)
	or a			;19e1
	jr z,L_1A0B		;19e2
	ld (0c113h),a		;19e4   ; 0xC113 lectura+3 = A (la lectura en marcha)
	ld ix,0c110h		;19e7   ; IX apunta a 0xC110 lectura (la lectura en marcha)
	ld hl,(0c104h)		;19eb   ; HL = 0xC104 sala_entrada+4 (la entrada de la sala (sector 6): disco, parte A (sector, cuantos), parte B)
	ld (0c111h),hl		;19ee   ; 0xC111 lectura+1 = HL (la lectura en marcha)
	ld a,(0c0c2h)		;19f1   ; A = 0xC0C2 sala_carga (la sala que se carga)
	cp 03fh		;19f4
	ld hl,04000h		;19f6
	jr nz,L_19FD		;19f9
	ld h,070h		;19fb
L_19FD:
	ld (0c114h),hl		;19fd   ; 0xC114 lectura+4 = HL (la lectura en marcha)
	ld (ix+006h),000h		;1a00
	ld (ix+000h),00ch		;1a04
	call L_06C2		;1a08
L_1A0B:
	call ram_en_1_y_2_nucleo		;1a0b
	ld a,0c3h		;1a0e   ; 0x38 = jp: la interrupcion otra vez
	ld (00038h),a		;1a10
	ei			;1a13
	ld a,(0c0c2h)		;1a14   ; A = 0xC0C2 sala_carga (la sala que se carga)
	cp 03fh		;1a17
	ret z			;1a19
	ld a,(0dd08h)		;1a1a   ; A = el valor (pon_variable)
	ld de,011c8h		;1a1d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call pon_variable		;1a20
	call borra_variables_sala		;1a23
	jp L_11B5		;1a26
L_1A29:
	ld a,003h		;1a29
	ld (0faf6h),a		;1a2b   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld a,(0c0c2h)		;1a2e   ; A = 0xC0C2 sala_carga (la sala que se carga)
	cp 03fh		;1a31
	ld hl,04000h		;1a33
	ld de,0f800h		;1a36
	jr nz,bytes_a_vram		;1a39
	ld h,070h		;1a3b
	ld d,0f4h		;1a3d
bytes_a_vram:		; BC = (HL) x 8 y HL + 1: de la RAM a la VRAM (0x0C17)
	ld a,(hl)			;1a3f   ; cuantos
	inc hl			;1a40   ; siguiente
	push hl			;1a41   ; se guarda
	ld l,a			;1a42   ; L
	ld h,000h		;1a43   ; H = 0
	add hl,hl			;1a45   ; x 8
	add hl,hl			;1a46
	add hl,hl			;1a47
	ld c,l			;1a48   ; C
	ld b,h			;1a49   ; B
	pop hl			;1a4a   ; HL
	jp ram_a_vram_m		;1a4b   ; a la VRAM
borra_variables_sala:		; Si no se carga una partida: 0xCDF0-0xCDFF y 0xCEF0-0xCF7F a cero (las banderas y bytes de la sala)
	ld a,(0dd08h)		;1a4e   ; cargando?
	or a			;1a51
	ret nz			;1a52
	ld hl,0cdf0h		;1a53   ; 16 bytes de banderas...
	ld d,h			;1a56
	ld e,l			;1a57
	inc de			;1a58
	ld bc,0000fh		;1a59
	ld (hl),000h		;1a5c   ; ...a cero
	ldir		;1a5e
	ld hl,0cef0h		;1a60   ; 0x90 bytes de variables...
	ld d,h			;1a63
	ld e,l			;1a64
	inc de			;1a65
	ld bc,0008fh		;1a66
	ld (hl),000h		;1a69   ; ...a cero
	ldir		;1a6b
L_1A6D:
	ret			;1a6d
texto_empieza_m:		; Empieza un texto: colores, ventana, cursor, en la pagina de ahora, 8 cuadros por letra, separacion 2
	ld a,c			;1a6e
	ld (0c0b5h),a		;1a6f   ; 0xC0B5: colores
	ld a,b			;1a72
	ld (0c0c8h),a		;1a73   ; 0xC0C8: la fuente
	exx			;1a76
	ld (0c0a8h),hl		;1a77   ; lineas
	exx			;1a7a
	ld (0c0a6h),de		;1a7b   ; la esquina
	ld e,000h		;1a7f
	ld (0c0a4h),de		;1a81   ; el cursor
	xor a			;1a85
	ld (0c0b0h),a		;1a86
	ld (0c0c1h),a		;1a89   ; sin todo seguido
	ld a,(0c028h)		;1a8c   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c0b7h),a		;1a8f   ; en la pagina de ahora
	ld a,008h		;1a92
	ld (0c0b2h),a		;1a94   ; 8 cuadros por letra
	ld a,002h		;1a97
	ld (0c0ceh),a		;1a99   ; separacion 2
	call L_1E4F		;1a9c
	call L_1E3B		;1a9f
texto_hasta:		; Escribe el texto: letras (0x1EDC) y ordenes (0x1BAF) hasta que 0xC0B0 lo pare
	ld a,(hl)			;1aa2   ; el byte
	cp 0ffh		;1aa3   ; una orden?
	push af			;1aa5
	call nz,L_1EDC		;1aa6   ; una letra
	pop af			;1aa9
	call z,L_1BAF		;1aaa   ; una orden
	ld a,(0c0b0h)		;1aad   ; parar?
	or a			;1ab0
	jr z,texto_hasta		;1ab1
	ret			;1ab3
L_1AB4:
	ex de,hl			;1ab4
	xor a			;1ab5
	ld (0c0b0h),a		;1ab6
	ld (0c0c1h),a		;1ab9
	call texto_orden_m		;1abc
texto_bucle:		; Las letras del texto (HL): con 0xFF, 0x1BAF; con otra, 0x1EDC; hasta 0xC0B0; luego destapa y 0xC0B0 = 0
	ld a,(hl)			;1abf   ; la letra
	cp 0ffh		;1ac0   ; 0xFF?
	push af			;1ac2   ; se guarda
	call nz,L_1EDC		;1ac3   ; no: 0x1EDC
	pop af			;1ac6   ; A
	call z,L_1BAF		;1ac7   ; si: 0x1BAF
	ld a,(0c0b0h)		;1aca   ; 0xC0B0
	or a			;1acd   ; 0?
	jr z,texto_bucle		;1ace   ; si: otra
	call texto_destapa		;1ad0   ; destapa
	xor a			;1ad3   ; 0
	ld (0c0b0h),a		;1ad4   ; 0xC0B0
	ret			;1ad7   ; vuelve
texto_orden_m:		; Si no hay texto en pausa (0xC0B6): 0xC0C0 = 0; las ordenes 0xFF 0x08 y 0xFF 0x10 se tratan aparte
	ld a,(0c0b6h)		;1ad8   ; en pausa?
	or a			;1adb
	ret nz			;1adc
	xor a			;1add
	ld (0c0c0h),a		;1ade   ; 0xC0C0 = 0
	ld a,(hl)			;1ae1   ; el byte
	cp 0ffh		;1ae2   ; una orden?
	jr nz,L_1AEF		;1ae4
	inc hl			;1ae6
	ld a,(hl)			;1ae7   ; cual
	dec hl			;1ae8
	cp 008h		;1ae9   ; 0x08
	ret z			;1aeb
	cp 010h		;1aec   ; 0x10
	ret z			;1aee
L_1AEF:
	call L_1B65		;1aef
	ld a,(0c1a1h)		;1af2   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	or a			;1af5
	push af			;1af6
	call nz,ventana_texto_b		;1af7
	pop af			;1afa
	call z,ventana_texto_a		;1afb
	ld a,(0c1a1h)		;1afe   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	or a			;1b01
	ret nz			;1b02
	jp texto_tapa		;1b03
ventana_texto_a:		; Ventana de texto: 8 cuadros por letra, esquina (0xA8, 0x10), 4 lineas de 0xF0, separacion 2
	ld a,008h		;1b06   ; 8 cuadros por letra
	ld (0c0b2h),a		;1b08
	ld de,010a8h		;1b0b   ; la esquina
	ld (0c0a6h),de		;1b0e
	ld de,0f004h		;1b12   ; lineas y ancho
	ld (0c0a8h),de		;1b15
	ld de,01000h		;1b19   ; el cursor
	ld (0c0a4h),de		;1b1c
	ld a,002h		;1b20   ; separacion 2
	ld (0c0ceh),a		;1b22
	jp L_1E4F		;1b25
ventana_texto_b:		; Ventana de texto: 4 cuadros por letra, esquina (0x83, 0x10), 3 lineas, separacion 1
	ld a,004h		;1b28   ; 4 cuadros por letra
	ld (0c0b2h),a		;1b2a
	ld de,01083h		;1b2d   ; la esquina
	ld (0c0a6h),de		;1b30
	ld de,0f003h		;1b34   ; lineas y ancho
	ld (0c0a8h),de		;1b37
	ld de,01000h		;1b3b   ; el cursor
	ld (0c0a4h),de		;1b3e
	ld a,001h		;1b42   ; separacion 1
	ld (0c0ceh),a		;1b44
	jp L_1E47		;1b47
L_1B4A:
	ld bc,01087h		;1b4a
	ld a,004h		;1b4d
	jr L_1B56		;1b4f
L_1B51:
	ld bc,01084h		;1b51
	ld a,002h		;1b54
L_1B56:
	ld (0c0ceh),a		;1b56
	ld (0c0a6h),bc		;1b59
	ld de,01000h		;1b5d
	ld (0c0a4h),de		;1b60
	ret			;1b64
L_1B65:
	ld a,0b4h		;1b65
	ld (0c0b3h),a		;1b67
	ld a,(0c028h)		;1b6a   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c0b7h),a		;1b6d
	ld a,002h		;1b70
	ld (0c0b5h),a		;1b72
	ld a,001h		;1b75
	ld (0c0c8h),a		;1b77
	jp L_1E3B		;1b7a
texto_tapa:		; Si no hay pausa de texto ni 0xC0C0: fuera de la pausa 0x209D; en ella, tapa_texto
	ld a,(0c0b6h)		;1b7d   ; 0xC0B6
	or a			;1b80   ; 0?
	ret nz			;1b81   ; no: vuelve
	ld a,(0c0c0h)		;1b82   ; 0xC0C0
	or a			;1b85   ; 0?
	ret nz			;1b86   ; no: vuelve
	push hl			;1b87   ; se guarda
	ld a,(0c1a1h)		;1b88   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	or a			;1b8b   ; 0?
	push af			;1b8c   ; se guarda
	call z,L_209D		;1b8d   ; sin pausa: 0x209D
	pop af			;1b90   ; A
	call nz,tapa_texto		;1b91   ; con pausa: tapa
	pop hl			;1b94   ; HL
	ret			;1b95   ; vuelve
texto_destapa:		; Igual con 0x20A5 y destapa_texto
	ld a,(0c0b6h)		;1b96   ; 0xC0B6
	or a			;1b99   ; 0?
	ret nz			;1b9a   ; no: vuelve
	ld a,(0c0c0h)		;1b9b   ; 0xC0C0
	or a			;1b9e   ; 0?
	ret nz			;1b9f   ; no: vuelve
	push hl			;1ba0   ; se guarda
	ld a,(0c1a1h)		;1ba1   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	or a			;1ba4   ; 0?
	push af			;1ba5   ; se guarda
	call z,L_20A5		;1ba6   ; sin pausa: 0x20A5
	pop af			;1ba9   ; A
	call nz,destapa_texto		;1baa   ; con pausa: destapa
	pop hl			;1bad   ; HL
	ret			;1bae   ; vuelve
L_1BAF:
	inc hl			;1baf
	ld a,(hl)			;1bb0   ; el byte de la orden
	ld (0c0afh),a		;1bb1
	inc hl			;1bb4
	ld (0c0a2h),hl		;1bb5
	ld hl,01bd9h		;1bb8   ; la tabla de rutinas
	call palabra_de_tabla_de_m		;1bbb
	ld (01bc5h),hl		;1bbe   ; la rutina, en el call de abajo
	ld hl,(0c0a2h)		;1bc1
	call 00000h		;1bc4   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | (call cambiado por 0x1BBE)
	ld a,(0c0afh)		;1bc7
	ld hl,01c27h		;1bca
	call byte_de_tabla_m		;1bcd
	ld hl,(0c0a2h)		;1bd0
	call suma_a_hl_m		;1bd3
	jp L_1C4E		;1bd6

; ----------------------------------------------------------------------
; DATOS ordenes_texto: Las 39 ordenes del texto (palabras; 0x1BAF)
;   0x1bd9..0x1c27  (78 bytes)
DATA_ordenes_texto:
	defw 01c5fh,01c7dh,01e55h,01e78h,01f6ah,01f76h,01c74h,01cb8h	; 1bd9
	defw 01d16h,01d17h,01df7h,01e1fh,01e3bh,01e47h,01e4bh,01e4fh	; 1be9
	defw 01d16h,02440h,02452h,02461h,0247fh,0248ch,02499h,024a6h	; 1bf9
	defw 024b2h,024beh,024cah,024d4h,024deh,01c78h,01c82h,0227ch	; 1c09
	defw 01cbdh,02354h,02470h,01cc2h,01cech,01b4ah,01b51h	; 1c19

; ----------------------------------------------------------------------
; DATOS bytes_orden_texto: Cuantos bytes lleva detras cada orden del texto
;   (0x1BCA)
;   0x1c27..0x1c4e  (39 bytes)
DATA_bytes_orden_texto:
	defb 000h,000h,001h,000h,000h,001h,000h,001h,004h,000h,002h,002h,000h	; 1c27  .............
	defb 000h,000h,000h,004h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 1c34  .............
	defb 002h,002h,002h,000h,000h,001h,001h,000h,002h,000h,000h,000h,000h	; 1c41  .............

; ======================================================================
; CODIGO 0x1c4e..0x20e3  (1173 bytes)
; ======================================================================


L_1C4E:
	ld a,(0c0afh)		;1c4e   ; 0xC0AF
	cp 000h		;1c51   ; 0?
	ret z			;1c53   ; si: vuelve
	cp 002h		;1c54   ; 2?
	ld a,001h		;1c56   ; 1
	jr z,pon_c06e		;1c58   ; si: 0xC06E
L_1C5A:
	xor a			;1c5a
pon_c06e:		; 0xC06E = A
	ld (0c06eh),a		;1c5b
	ret			;1c5e
texto_pausa_larga:		; Orden de texto: espera larga (0xC0B0 = 1; 8 cuadros por letra y 180 de pausa si no hay pausa)
	ld a,001h		;1c5f   ; 1
	ld (0c0b0h),a		;1c61
	ld a,(0c0b6h)		;1c64   ; en pausa?
	or a			;1c67
	ret nz			;1c68
	ld a,008h		;1c69   ; 8 cuadros por letra
	ld (0c0b2h),a		;1c6b
	ld a,0b4h		;1c6e   ; 180 cuadros
	ld (0c0b3h),a		;1c70
	ret			;1c73
L_1C74:
	ld a,001h		;1c74
	jr L_1C79		;1c76
L_1C78:
	xor a			;1c78
L_1C79:
	ld (0c0b6h),a		;1c79
	ret			;1c7c
L_1C7D:
	ld a,(0c0b8h)		;1c7d
	or a			;1c80
	ret nz			;1c81
L_1C82:
	call L_1C8B		;1c82
L_1C85:
	ld a,001h		;1c85
	ld (0c0b8h),a		;1c87
	ret			;1c8a
L_1C8B:
	ld a,(0c0ach)		;1c8b   ; 0xC0AC: linea fija
	or a			;1c8e
	jr nz,L_1CA2		;1c8f
	ld a,(0c0a8h)		;1c91   ; 0xC0A8: lineas de la ventana
	ld b,a			;1c94
L_1C95:
	ld a,(0c0a4h)		;1c95   ; la linea siguiente
	inc a			;1c98
	cp b			;1c99
	jr nc,L_1CA6		;1c9a   ; ya era la ultima: desplazar
	ld (0c0a4h),a		;1c9c
	jp y_de_linea_nucleo		;1c9f
L_1CA2:
	ld b,a			;1ca2
	inc b			;1ca3
	jr L_1C95		;1ca4
L_1CA6:
	call L_1D53		;1ca6
	jp y_de_linea_nucleo		;1ca9
y_de_linea_nucleo:		; 0xC0A5 = 0xC0A7 (arriba de la ventana) + 0xC0AB
	ld a,(0c0a7h)		;1cac   ; 0xC0A7
	ld b,a			;1caf   ; B
	ld a,(0c0abh)		;1cb0   ; 0xC0AB
	add a,b			;1cb3   ; + B
	ld (0c0a5h),a		;1cb4   ; 0xC0A5
	ret			;1cb7   ; vuelve
L_1CB8:
	ld a,(hl)			;1cb8
	ld (0c0b2h),a		;1cb9
	ret			;1cbc
L_1CBD:
	ld a,(hl)			;1cbd
	ld (0c0c8h),a		;1cbe
	ret			;1cc1
tapa_texto:		; Tapa la franja del texto de la otra pagina (relleno con 0x22) y la copia (0x28EE)
	ld a,(0c028h)		;1cc2   ; la otra pagina
	xor 001h		;1cc5
	ld d,a			;1cc7   ; D = la pagina (rellena)
	ld hl,00081h		;1cc8   ; desde (0x81, 0)...
	ld bc,0001fh		;1ccb   ; ...0x1F lineas
	ld a,022h		;1cce   ; color 0x22
	call rellena		;1cd0
	ld hl,00081h		;1cd3
	ld de,00081h		;1cd6
	ld bc,0001fh		;1cd9
	exx			;1cdc
	ld a,(0c028h)		;1cdd   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;1ce0
	xor 001h		;1ce1
	ld h,a			;1ce3
	ld c,003h		;1ce4
	exx			;1ce6
	ld a,010h		;1ce7
	jp ventana_abre_c		;1ce9
destapa_texto:		; Igual con 0xFF y 0x2907
	ld a,(0c028h)		;1cec   ; la otra pagina
	xor 001h		;1cef
	ld d,a			;1cf1   ; D = la pagina (rellena)
	ld hl,00081h		;1cf2   ; HL = el sitio (x, y) (rellena)
	ld bc,0001fh		;1cf5   ; BC = ancho x alto (rellena)
	ld a,0ffh		;1cf8   ; color 0xFF
	call rellena		;1cfa
	ld hl,00081h		;1cfd
	ld de,00081h		;1d00
	ld bc,0001fh		;1d03
	exx			;1d06
	ld a,(0c028h)		;1d07   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;1d0a
	xor 001h		;1d0b
	ld h,a			;1d0d
	ld c,003h		;1d0e
	exx			;1d10
	ld a,010h		;1d11
	jp ventana_cierra_c		;1d13
L_1D16:
	ret			;1d16
L_1D17:
	call esquina_ventana_nucleo		;1d17
	call otra_esquina_nucleo		;1d1a
	call L_1D31		;1d1d
cursor_al_principio_nucleo:		; 0xC0A4 = (0xC0AA, 0xC0A7 + 0xC0AB)
	ld a,(0c0abh)		;1d20   ; 0xC0AB
	ld h,a			;1d23   ; H
	ld a,(0c0a7h)		;1d24   ; 0xC0A7...
	add a,h			;1d27   ; ...+ H
	ld h,a			;1d28   ; H
	ld a,(0c0aah)		;1d29   ; 0xC0AA
	ld l,a			;1d2c   ; L
	ld (0c0a4h),hl		;1d2d   ; el cursor
	ret			;1d30   ; vuelve
L_1D31:
	ld a,(0c1a1h)		;1d31   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	and a			;1d34
	jr nz,L_1D4B		;1d35
	ld a,d			;1d37
	sub h			;1d38
	add a,008h		;1d39
	ld b,a			;1d3b
	ld a,e			;1d3c
	sub l			;1d3d
	ld c,a			;1d3e
L_1D3F:
	ld a,(0c0b7h)		;1d3f
	and 001h		;1d42
	ld d,a			;1d44
	ld a,(0c0b5h)		;1d45
	jp rect_logico_nucleo		;1d48
L_1D4B:
	ld hl,00182h		;1d4b
	ld bc,0fe1dh		;1d4e
	jr L_1D3F		;1d51
L_1D53:
	call esquina_ventana_nucleo		;1d53
	call otra_esquina_nucleo		;1d56
	jp sube_texto_m		;1d59
sube_texto_m:		; Sube el texto de la ventana una linea (LMMM) y borra la de abajo
	push hl			;1d5c   ; se guardan los extremos
	push de			;1d5d
	ld a,(0c0ceh)		;1d5e   ; la separacion entre letras
	ld c,a			;1d61   ; C = la separacion
	ld a,e			;1d62   ; alto que se mueve: todo menos una linea
	sub l			;1d63   ; alto de la ventana...
	sub 008h		;1d64   ; menos una linea (8 puntos)
	sub c			;1d66   ; menos lo que sube
	ld c,a			;1d67   ; ...menos una linea: lo que se sube
	ld a,d			;1d68   ; ancho...
	sub h			;1d69   ; el ancho...
	add a,008h		;1d6a   ; ...mas 8
	ld b,a			;1d6c   ; B = el ancho
	push hl			;1d6d   ; la esquina
	ld a,(0c0ceh)		;1d6e   ; lo que sube...
	add a,l			;1d71   ; la y de la fuente: una linea mas abajo
	add a,008h		;1d72   ; ...mas 8: la fuente
	ld l,a			;1d74   ; L = la y de la fuente
	push hl			;1d75   ; la fuente
	ld a,(0c0b7h)		;1d76   ; la pagina, en los dos nibbles (fuente y destino)
	and 003h		;1d79   ; la pagina...
	rrca			;1d7b   ; la pagina...
	rrca			;1d7c   ; ...en los bits 6-7...
	ld d,a			;1d7d   ; ...y en 4-5
	rrca			;1d7e
	rrca			;1d7f
	or d			;1d80   ; ...como fuente y como destino
	and 0f0h		;1d81   ; fuente y destino la misma
	pop hl			;1d83   ; HL = fuente, DE = destino
	pop de			;1d84   ; DE = el destino: la esquina
	call copia_lmmm_nucleo		;1d85   ; copia una linea mas arriba
	pop de			;1d88   ; los extremos
	pop hl			;1d89
	ld a,e			;1d8a   ; la ultima linea
	sub 008h		;1d8b   ; la y de la ultima linea
	ld l,a			;1d8d   ; L = la ultima fila
	ld a,d			;1d8e   ; el ancho
	sub h			;1d8f   ; ancho...
	add a,008h		;1d90   ; ...mas 8
	ld b,a			;1d92   ; B = ancho
	ld c,008h		;1d93   ; y la ultima linea (8 puntos)...
	ld a,(0c0b7h)		;1d95   ; la pagina
	ld d,a			;1d98
	ld a,(0c0b5h)		;1d99   ; el color del fondo
	jp rect_logico_nucleo		;1d9c   ; borra la fila de abajo
esquina_ventana_nucleo:		; HL = la esquina de la ventana (0xC0A6) + columnas (0xC0AA * (8 + 0xC0CE))
	push bc			;1d9f   ; se guarda
	ld hl,(0c0a6h)		;1da0   ; la esquina
	ld de,(0c0aah)		;1da3   ; el tamano
	ld a,e			;1da7   ; E
	or a			;1da8   ; 0?
	jr z,L_1DB6		;1da9   ; si
	ld b,a			;1dab   ; B
	ld a,(0c0ceh)		;1dac   ; 0xC0CE
	add a,008h		;1daf   ; + 8
	ld c,a			;1db1   ; C
	xor a			;1db2   ; 0
L_1DB3:
	add a,c			;1db3   ; columna * (8 + separacion)
	djnz L_1DB3		;1db4
L_1DB6:
	add a,l			;1db6   ; + la esquina x
	ld l,a			;1db7
	ld a,d			;1db8   ; la y...
	add a,h			;1db9   ; ...+ la esquina y
	ld h,a			;1dba
	pop bc			;1dbb
	ret			;1dbc
otra_esquina_nucleo:		; DE = la esquina de abajo a la derecha de la ventana
	push bc			;1dbd   ; se guarda
	ld a,(0c0ach)		;1dbe   ; 0xC0AC
	or a			;1dc1   ; 0?
	jr nz,L_1DC8		;1dc2   ; no
	ld a,(0c0a8h)		;1dc4   ; 0xC0A8
	dec a			;1dc7   ; - 1
L_1DC8:
	call ancho_en_puntos_nucleo		;1dc8   ; el ancho en puntos
	ld a,(0c0adh)		;1dcb   ; 0xC0AD
	or a			;1dce   ; 0?
	jr z,L_1DD8		;1dcf   ; si
	ld d,a			;1dd1   ; D
	ld a,(0c0a7h)		;1dd2   ; 0xC0A7...
	add a,d			;1dd5   ; ...+ D
	jr L_1DDB		;1dd6   ; y sigue
L_1DD8:
	ld a,(0c0a9h)		;1dd8
L_1DDB:
	add a,004h		;1ddb   ; 4 puntos mas abajo
	ld d,a			;1ddd
	pop bc			;1dde
	ret			;1ddf
ancho_en_puntos_nucleo:		; A = A * (8 + 0xC0CE) + 8 + 0xC0A6
	or a			;1de0   ; 0?
	jr z,L_1DEE		;1de1   ; si
	ld b,a			;1de3   ; B
	ld a,(0c0ceh)		;1de4   ; el alto de linea...
	add a,008h		;1de7   ; ...+ 8
	ld c,a			;1de9   ; C
	xor a			;1dea   ; 0
L_1DEB:
	add a,c			;1deb   ; lineas * (8 + separacion)
	djnz L_1DEB		;1dec
L_1DEE:
	add a,008h		;1dee   ; + 8
	ld e,a			;1df0   ; E
	ld a,(0c0a6h)		;1df1   ; 0xC0A6
	add a,e			;1df4   ; + E
	ld e,a			;1df5   ; E
	ret			;1df6   ; vuelve
texto_fila:		; Orden del texto: 0xC0AA = la fila (byte) y 0xC0AB = el alto x 8 (byte); el cursor no baja de la fila
	ld a,(hl)			;1df7   ; la fila
	ld (0c0aah),a		;1df8   ; 0xC0AA
	ld c,a			;1dfb   ; C
	inc hl			;1dfc   ; siguiente
	ld a,(hl)			;1dfd   ; el alto...
	add a,a			;1dfe   ; ...x 8
	add a,a			;1dff
	add a,a			;1e00
	ld (0c0abh),a		;1e01   ; 0xC0AB
	ld b,a			;1e04   ; B
	inc hl			;1e05   ; siguiente
	ld a,(0c0a4h)		;1e06   ; el cursor x
	cp c			;1e09   ; contra la fila
	jr nc,texto_y_ajusta		;1e0a   ; mayor: sigue
	ld a,c			;1e0c   ; la fila
	ld (0c0a4h),a		;1e0d   ; al cursor
texto_y_ajusta:		; El cursor y (0xC0A5) al menos 0xC0A7 + B
	ld a,(0c0a7h)		;1e10   ; 0xC0A7...
	add a,b			;1e13   ; ...+ B
	ld b,a			;1e14   ; B
	ld a,(0c0a5h)		;1e15   ; el cursor
	cp b			;1e18   ; menor?
	ret nc			;1e19   ; no: vuelve
	ld a,b			;1e1a   ; B
	ld (0c0a5h),a		;1e1b   ; el cursor
	ret			;1e1e   ; vuelve
texto_columna:		; Orden del texto: 0xC0AC = la columna (byte) y 0xC0AD = el ancho x 8 (byte); si el cursor pasa, linea nueva (0x1C7D)
	ld a,(hl)			;1e1f   ; la columna
	ld (0c0ach),a		;1e20   ; 0xC0AC
	ld c,a			;1e23   ; C
	inc hl			;1e24   ; siguiente
	ld a,(hl)			;1e25   ; el ancho...
	add a,a			;1e26   ; ...x 8
	add a,a			;1e27
	add a,a			;1e28
	ld (0c0adh),a		;1e29   ; 0xC0AD
	ld b,a			;1e2c   ; B
	inc hl			;1e2d   ; siguiente
	ld a,(0c0a7h)		;1e2e   ; 0xC0A7...
	add a,b			;1e31   ; ...+ B
	ld b,a			;1e32   ; B
	ld a,(0c0a5h)		;1e33   ; el cursor y
	cp b			;1e36   ; pasa?
	ret c			;1e37   ; no: vuelve
	jp L_1C7D		;1e38   ; linea nueva
L_1E3B:
	ld de,00000h		;1e3b
	ld (0c0aah),de		;1e3e
	ld (0c0ach),de		;1e42
	ret			;1e46
L_1E47:
	ld a,002h		;1e47
	jr L_1E51		;1e49
L_1E4B:
	ld a,001h		;1e4b
	jr L_1E51		;1e4d
L_1E4F:
	ld a,000h		;1e4f
L_1E51:
	ld (0c0b1h),a		;1e51
	ret			;1e54
L_1E55:
	xor a			;1e55
	ld (0c0c1h),a		;1e56
	ld (0c03fh),a		;1e59   ; 0xC03F cuadro_paso = A (1 en cada interrupcion)
	ld a,(hl)			;1e5c
L_1E5D:
	ld (0c0b4h),a		;1e5d
L_1E60:
	call L_234B		;1e60
	call lee_mandos_m		;1e63
	ld a,(0c01ah)		;1e66   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and 018h		;1e69
	jr nz,L_1E73		;1e6b
	ld a,(0c0b4h)		;1e6d
	or a			;1e70
	jr nz,L_1E60		;1e71
L_1E73:
	xor a			;1e73
	ld (0c0b4h),a		;1e74
	ret			;1e77
texto_espera_disparo:		; Orden del texto (sin pausa): la flecha de esperar (0x234B, 0x1EB9) hasta el disparo, con el cursor guardado
	ld a,(0c1a1h)		;1e78   ; la pausa
	or a			;1e7b   ; 0?
	ret nz			;1e7c   ; no: vuelve
	call cuadro_quita_t		;1e7d   ; 0x2310
	xor a			;1e80   ; 0
	ld (0c0c1h),a		;1e81   ; 0xC0C1
	ld (0c03fh),a		;1e84   ; 0xC03F
	ld hl,(0c0a4h)		;1e87   ; el cursor
	push hl			;1e8a   ; se guarda
	ld a,(0c0adh)		;1e8b   ; 0xC0AD
	ld b,a			;1e8e   ; B
	or a			;1e8f   ; 0?
	ld a,(0c0a9h)		;1e90   ; 0xC0A9
	jr z,L_1E99		;1e93   ; si
	ld a,(0c0a7h)		;1e95   ; 0xC0A7...
	add a,b			;1e98   ; ...+ B
L_1E99:
	add a,004h		;1e99
	ld (0c0a5h),a		;1e9b
	call L_1EC4		;1e9e
espera_disparo:		; La flecha (0x234B, 0x1EB9) y los mandos hasta el disparo; 0x1ED4 y el cursor vuelve
	call L_234B		;1ea1   ; la flecha
	call flecha_parpadea		;1ea4   ; 0x1EB9
	call lee_mandos_m		;1ea7   ; los mandos
	ld a,(0c01ah)		;1eaa   ; lo recien pulsado
	and 010h		;1ead   ; el disparo?
	jr z,espera_disparo		;1eaf   ; no: otra
	call L_1ED4		;1eb1   ; 0x1ED4
	pop hl			;1eb4   ; el cursor
	ld (0c0a4h),hl		;1eb5   ; otra vez
	ret			;1eb8   ; vuelve
flecha_parpadea:		; Cada 16 cuadros (0xC03C), con el bit 4, 0x1ED4
	ld a,(0c03ch)		;1eb9   ; la cuenta
	ld b,a			;1ebc   ; B
	and 00fh		;1ebd   ; bits 0-3
	ret nz			;1ebf   ; no 0: vuelve
	bit 4,b		;1ec0   ; bit 4?
	jr z,L_1ED4		;1ec2   ; no: 0x1ED4
L_1EC4:
	ld a,(0c0c8h)		;1ec4   ; 0xC0C8
	push af			;1ec7   ; se guarda
	call L_1070		;1ec8   ; 0x1070
	ld a,0f6h		;1ecb   ; 0xF6
	call L_1ED6		;1ecd   ; 0x1ED6
	pop af			;1ed0   ; A
	jp L_1076		;1ed1   ; 0x1076
L_1ED4:
	ld a,0feh		;1ed4
L_1ED6:
	ld (0c0aeh),a		;1ed6
	jp dibuja_letra_nucleo		;1ed9
L_1EDC:
	call L_1C5A		;1edc
	ld (0c0a2h),hl		;1edf
	ld a,(0c0b1h)		;1ee2   ; 0xC0B1: 0 letra a letra, 1 o 2 todo seguido
	or a			;1ee5
	jr z,L_1EF0		;1ee6
	dec a			;1ee8
	jr z,texto_seguido_m		;1ee9
	dec a			;1eeb
	jp z,texto_seguido_b		;1eec
	ret			;1eef
L_1EF0:
	ld hl,(0c0a2h)		;1ef0   ; la letra
	ld a,(hl)			;1ef3
	cp 0ffh		;1ef4
	ret z			;1ef6
letra_m:		; Una letra del texto (dibuja, avanza, sonido, boca); 0xFC y 0xFD siguen sin esperar; con la bandera 0x10B9 o el disparo B, todo seguido (0xC0C1)
	ld (0c0aeh),a		;1ef7   ; la letra
	inc hl			;1efa
	ld (0c0a2h),hl		;1efb
	call dibuja_letra_nucleo		;1efe   ; la busca en la fuente
	call letra_pon		;1f01   ; la pone
	call sonido_letra_m		;1f04
	call L_22C4		;1f07
	ld hl,(0c0a2h)		;1f0a
	ld a,(hl)			;1f0d
	cp 0fch		;1f0e   ; 0xFC y 0xFD (marcas de sonido) y 0xE4 no esperan
	jr z,letra_m		;1f10
	cp 0fdh		;1f12
	jr z,letra_m		;1f14
	ld a,(0c0c1h)		;1f16   ; ya todo seguido?
	or a			;1f19
	ld a,001h		;1f1a
	jr nz,L_1F39		;1f1c
	ld de,010b9h		;1f1e   ; la bandera 0x10B9
	call lee_variable		;1f21
	or a			;1f24
	jr nz,L_1F36		;1f25
	call lee_mandos_m		;1f27   ; el mando
	ld a,(0c01bh)		;1f2a   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	and 020h		;1f2d   ; disparo B: todo seguido
	jr z,L_1F36		;1f2f
	ld a,001h		;1f31
	ld (0c0c1h),a		;1f33
L_1F36:
	ld a,(0c0b2h)		;1f36
L_1F39:
	call L_1E5D		;1f39
	jr L_1EF0		;1f3c
texto_seguido_m:		; Todas las letras hasta la orden siguiente
	ld hl,(0c0a2h)		;1f3e   ; por donde va
	ld a,(hl)			;1f41
	cp 0ffh		;1f42   ; orden: fin
	ret z			;1f44
	ld (0c0aeh),a		;1f45   ; la letra
	inc hl			;1f48
	ld (0c0a2h),hl		;1f49
	call dibuja_letra_nucleo		;1f4c   ; la pinta
	call letra_pon		;1f4f   ; avanza
	jr texto_seguido_m		;1f52
texto_seguido_b:		; Igual que texto_seguido_m (otra entrada)
	ld hl,(0c0a2h)		;1f54   ; por donde va
	ld a,(hl)			;1f57
	cp 0ffh		;1f58   ; orden: fin
	ret z			;1f5a
	ld (0c0aeh),a		;1f5b   ; la letra
	inc hl			;1f5e
	ld (0c0a2h),hl		;1f5f
	call dibuja_letra_nucleo		;1f62   ; la pinta
	call letra_pon		;1f65
	jr texto_seguido_b		;1f68
texto_nombre:		; Orden del texto: el nombre del jugador (0xDD11) y sigue
	push hl			;1f6a   ; se guarda
	ld hl,0dd11h		;1f6b   ; el nombre
	call L_1EDC		;1f6e   ; se escribe
	pop hl			;1f71   ; HL
	ld (0c0a2h),hl		;1f72   ; el texto
	ret			;1f75   ; vuelve
L_1F76:
	ret			;1f76
letra_pon:		; La letra del texto (0x1F2D) sin mover el puntero 0xC0A2
	ld hl,(0c0a2h)		;1f77   ; el texto
	push hl			;1f7a   ; se guarda
	call pon_letra_texto_nucleo		;1f7b   ; la letra
	pop hl			;1f7e   ; HL
	ld (0c0a2h),hl		;1f7f   ; otra vez
	ret			;1f82   ; vuelve
pon_letra_texto_nucleo:		; Pone la letra 0xC0AE en el cursor
	xor a			;1f83
	ld (0c0b8h),a		;1f84
	ld hl,(0c0a2h)		;1f87   ; la letra siguiente
	ld a,(hl)			;1f8a
	call L_1FDC		;1f8b   ; marca media (0xFA-0xFD)
	jr nz,texto_siguiente_cabe		;1f8e
	call ancho_letra_nucleo		;1f90   ; ancho de la letra
	ld a,(0c0a5h)		;1f93   ; la x avanza
	add a,c			;1f96
	ld (0c0a5h),a		;1f97
	ret			;1f9a
texto_siguiente_cabe:		; Si la letra siguiente de 0xC0D9 (0x1FDC) cabe en la linea (0x18 del borde), nada; si no, 0x1C7D
	ld hl,(0c0d9h)		;1f9b   ; el texto
	inc hl			;1f9e   ; siguiente
	ld a,(hl)			;1f9f   ; la letra
	call L_1FDC		;1fa0   ; 0x1FDC
	jr nz,L_1FB7		;1fa3   ; NZ
	ld c,018h		;1fa5   ; 0x18
	call pasa_del_borde_nucleo		;1fa7   ; se pasa del borde?
	jr c,L_1FB7		;1faa   ; si
	ld hl,(0c0d9h)		;1fac   ; el texto
	inc hl			;1faf   ; siguiente
	ld a,(hl)			;1fb0   ; la letra
	call L_1FDC		;1fb1   ; 0x1FDC
	jp z,L_1C7D		;1fb4   ; Z: 0x1C7D
L_1FB7:
	call ancho_letra_nucleo		;1fb7
	call pasa_del_borde_nucleo		;1fba
	jp nc,L_1C7D		;1fbd
	ld (0c0a5h),a		;1fc0
	ret			;1fc3
pasa_del_borde_nucleo:		; Acarreo si 0xC0A5 + C no pasa del borde de abajo de la ventana (0xC0A7 + 0xC0AD, o 0xC0A9)
	ld a,(0c0adh)		;1fc4   ; 0xC0AD
	or a			;1fc7   ; 0?
	jr z,L_1FD2		;1fc8   ; si
	ld b,a			;1fca   ; B
	ld a,(0c0a7h)		;1fcb   ; 0xC0A7...
	add a,b			;1fce   ; ...+ B
	ld b,a			;1fcf   ; B
	jr L_1FD6		;1fd0   ; y sigue
L_1FD2:
	ld a,(0c0a9h)		;1fd2
	ld b,a			;1fd5
L_1FD6:
	ld a,(0c0a5h)		;1fd6
	add a,c			;1fd9
	cp b			;1fda
	ret			;1fdb
L_1FDC:
	cp 0ffh		;1fdc
	call z,salta_orden_texto		;1fde
	ld (0c0d9h),hl		;1fe1
es_marca_nucleo:		; Z si A es 0xFA, 0xFB, 0xFC o 0xFD (marcas que ocupan media letra)
	cp 0fah		;1fe4   ; 0xFA
	ret z			;1fe6
	cp 0fbh		;1fe7   ; 0xFB
	ret z			;1fe9
	cp 0fch		;1fea   ; 0xFC
	ret z			;1fec
	cp 0fdh		;1fed   ; 0xFD: Z si lo es
	ret			;1fef
salta_orden_texto:		; Salta la orden de texto de HL (su largo de la tabla 0x1C27); si detras viene otra (0xFF), tambien
	inc hl			;1ff0
	ld a,(hl)			;1ff1   ; la orden
	inc hl			;1ff2
	push hl			;1ff3
	ld hl,01c27h		;1ff4   ; la tabla de largos
	call byte_de_tabla_m		;1ff7
	pop hl			;1ffa
	call suma_a_hl_m		;1ffb   ; se salta
	ld a,(hl)			;1ffe   ; otra orden?
	cp 0ffh		;1fff
	call z,salta_orden_texto		;2001
	ret			;2004
ancho_letra_nucleo:		; C = 4 puntos para 0xFC y 0xFD (las marcas de sonoridad), 8 para las demas
	ld c,004h		;2005   ; 4 puntos
	ld a,(0c0aeh)		;2007   ; la letra
	cp 0fch		;200a   ; 0xFC?
	ret z			;200c   ; si: 4
	cp 0fdh		;200d   ; 0xFD?
	ret z			;200f   ; si: 4
	ld c,008h		;2010   ; 8 puntos
	ret			;2012   ; vuelve
dibuja_letra_nucleo:		; Pinta la letra 0xC0AE aparte (en 0xF8, 0xE8) y la copia con LMMM al cursor
	call L_205A		;2013
	call cursor_en_puntos_nucleo		;2016
	ld hl,0f8e8h		;2019   ; desde la letra pintada aparte
	ld bc,00408h		;201c   ; 4 x 8 puntos (media letra)...
	ld a,(0c0aeh)		;201f
	call es_marca_nucleo		;2022
	jr z,L_2029		;2025
	ld b,008h		;2027   ; ...u 8 x 8
L_2029:
	ld a,(0c0b7h)		;2029   ; la pagina...
	rlca			;202c   ; ...x 16
	rlca			;202d
	rlca			;202e
	rlca			;202f
	call copia_lmmm_nucleo		;2030   ; se copia
	jp L_2097		;2033   ; 0x2097
cursor_en_puntos_nucleo:		; DE = el cursor en puntos: x = 0xC0A6 + columna * (8 + 0xC0CE), y = 0xC0A5
	push bc			;2036   ; se guarda
	ld c,000h		;2037   ; C = 0
	ld a,(0c0a4h)		;2039   ; la fila del cursor
	or a			;203c   ; 0?
	jr z,cursor_x		;203d   ; si
	ld b,a			;203f   ; B
	ld a,(0c0ceh)		;2040   ; el alto de linea
	ld c,a			;2043   ; C
	xor a			;2044   ; 0
L_2045:
	add a,c			;2045   ; columna * (8 + separacion)
	djnz L_2045		;2046
	ld c,a			;2048
cursor_x:		; E = la columna del cursor * 8 + la esquina (0xC0A6) + C
	ld de,(0c0a4h)		;2049   ; el cursor
	ld a,e			;204d
	add a,a			;204e   ; * 8
	add a,a			;204f
	add a,a			;2050
	ld e,a			;2051
	ld a,(0c0a6h)		;2052   ; + la esquina
	add a,e			;2055
	add a,c			;2056   ; + C
	ld e,a			;2057
	pop bc			;2058
	ret			;2059
L_205A:
	cp 050h		;205a
	call c,L_207A		;205c
pinta_letra_aparte_nucleo:		; Pinta la letra en (0xF8, 0xE8) con los colores 0xC0B5 (0xE4 se pinta como 0xFE)
	ld de,0f8e8h		;205f   ; (0xE8, 0xF8)
	ld b,000h		;2062   ; B = 0
	ld a,(0c0b5h)		;2064   ; el color
	ld c,a			;2067   ; C
	call fuente_c0c8		;2068   ; la fuente
	ld a,(0c0aeh)		;206b   ; la letra
	jp letra_con_fuente_nucleo		;206e   ; se pinta
fuente_c0c8:		; H = 0xC0C8 (1 si es 0)
	ld h,001h		;2071   ; 1
	ld a,(0c0c8h)		;2073   ; 0xC0C8
	or a			;2076   ; 0?
	ret z			;2077   ; si: vuelve
	ld h,a			;2078   ; H
	ret			;2079   ; vuelve
L_207A:
	ld a,(0c0d2h)		;207a   ; 0xC0D2
	or a			;207d   ; 0?
	jr z,L_2088		;207e   ; si
	cp 001h		;2080   ; 1?
	jr z,L_2097		;2082   ; si
	ld a,001h		;2084   ; 1
	jr L_2099		;2086   ; y sigue
L_2088:
	exx			;2088   ; los alternos
	ld hl,(0c0a2h)		;2089   ; el texto
	ld de,07000h		;208c   ; 0x7000
	or a			;208f   ; sin acarreo
	sbc hl,de		;2090   ; antes de 0x7000?
	exx			;2092   ; los normales
	ld a,001h		;2093   ; 1
	jr nc,L_2099		;2095   ; desde 0x7000
L_2097:
	ld a,000h		;2097
L_2099:
	ld (0c0cdh),a		;2099
	ret			;209c
L_209D:
	call L_20B1		;209d
	call L_2C86		;20a0
	jr L_20AB		;20a3
L_20A5:
	call L_20B1		;20a5
	call L_2C37		;20a8
L_20AB:
	call franja_texto		;20ab
	jp ventana_abre_c		;20ae
L_20B1:
	ld a,(0c028h)		;20b1   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;20b4
	ld d,a			;20b6
	call L_2C7C		;20b7
	call franja_texto		;20ba
	jp ventana_cierra_c		;20bd
franja_texto:		; HL = DE = (0xA2, 0), BC = 0x32 lineas y las dos paginas en los alternos; A = 8
	ld hl,000a2h		;20c0
	ld de,000a2h		;20c3
	ld bc,00032h		;20c6
	exx			;20c9
	ld a,(0c028h)		;20ca   ; la pagina de ahora...
	ld l,a			;20cd
	xor 001h		;20ce   ; ...y la otra
	ld h,a			;20d0
	ld c,003h		;20d1
	exx			;20d3
	ld a,008h		;20d4
	ret			;20d6
L_20D7:
	ld de,020e3h		;20d7
	jp L_1AB4		;20da
L_20DD:
	ld de,020e9h		;20dd
	jp L_1AB4		;20e0

; ----------------------------------------------------------------------
; DATOS pares_20e3: 7 parejas (0xFF, valor) que usa 0x20D7
;   0x20e3..0x20f1  (14 bytes)
DATA_pares_20e3:
	defb 0ffh,00dh,0ffh,006h,0ffh,000h,0ffh,009h,0ffh,00fh,0ffh,01dh,0ffh,000h	; 20e3  ..............

; ======================================================================
; CODIGO 0x20f1..0x2162  (113 bytes)
; ======================================================================


L_20F1:
	ld a,001h		;20f1   ; A = el valor (pon_variable)
	ld de,0177eh		;20f3   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call pon_variable		;20f6
	call L_1C7D		;20f9
	call si_no		;20fc
L_20FF:
	call lee_mandos_m		;20ff
	ld a,(0c01ah)		;2102   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	bit 4,a		;2105
	jr nz,L_2121		;2107
	and 00ch		;2109
	jr z,L_20FF		;210b
	ld de,0177eh		;210d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call lee_variable		;2110
	cpl			;2113
	call pon_variable		;2114
	call si_no		;2117
	ld a,064h		;211a
	call L_0257		;211c
	jr L_20FF		;211f
L_2121:
	ld a,065h		;2121
	call L_0257		;2123
	ld a,01eh		;2126
	jp espera_n_m		;2128
si_no:		; Pregunta si/no: la y de la ventana, y las dos opciones con el color del cursor segun la variable 0x177E
	call centro_x		;212b   ; la ventana
	sub 018h		;212e
	ld (0c0a5h),a		;2130
	ld de,0177eh		;2133   ; la variable de la eleccion
	call lee_variable		;2136
	or a			;2139
	push af			;213a
	ld a,001h		;213b   ; si: color 1
	jr nz,si_no_pinta		;213d
	ld a,00fh		;213f   ; no: 15
si_no_pinta:		; Las opciones de 0x2162 con su color
	ld (0c0cfh),a		;2141   ; 0xC0CF
	ld hl,02162h		;2144   ; el texto
	call flechas_lista		;2147   ; 0x223B
	ld a,(0c0a5h)		;214a   ; el cursor
	add a,008h		;214d   ; + 8
	ld (0c0a5h),a		;214f   ; guardado
	pop af			;2152   ; A
	ld a,001h		;2153   ; 1
	jr z,L_2159		;2155   ; Z
	ld a,00fh		;2157   ; 15
L_2159:
	ld (0c0cfh),a		;2159
	ld hl,02166h		;215c
	jp flechas_lista		;215f

; ----------------------------------------------------------------------
; DATOS texto_si_no: Los textos del si/no (0x2144) en la letra del juego y
;   codigo que el trazado no alcanza detras
;   0x2162..0x222f  (205 bytes)
DATA_texto_si_no:
	defb 072h,05eh,06ch,0ffh,067h,068h,0ffh,0cdh,0dch,021h,0afh,018h,012h,0cdh,0dch,021h	; 2162  r^l.gh...!.....!
	defb 018h,00bh,0cdh,0dch,021h,0afh,0edh,05bh,068h,0c1h,0cdh,0e1h,018h,03eh,001h,032h	; 2172  ....!..[h....>.2
	defb 0c3h,0c0h,0b7h,0c4h,082h,01ch,0cdh,0ebh,021h,0cdh,081h,00bh,0edh,05bh,068h,0c1h	; 2182  ........!....[h.
	defb 0cdh,0c4h,018h,047h,03ah,01ah,0c0h,00eh,001h,0cbh,06fh,020h,034h,00eh,000h,0cbh	; 2192  ...G:.....o 4...
	defb 067h,020h,02eh,0cbh,05fh,020h,01fh,0cbh,057h,028h,0deh,078h,03dh,0feh,0ffh,020h	; 21a2  g .._ ..W(.x=..
	defb 004h,03ah,06eh,0c1h,03dh,0edh,05bh,068h,0c1h,0cdh,0e1h,018h,0cdh,0ebh,021h,03eh	; 21b2  .:n.=.[h......!>
	defb 064h,0cdh,057h,002h,018h,0c3h,078h,03ch,021h,06eh,0c1h,0beh,038h,001h,0afh,018h	; 21c2  d.W...x<!n..8...
	defb 0e4h,079h,032h,06fh,0c1h,03eh,065h,0c3h,057h,002h,032h,06eh,0c1h,0edh,043h,06ah	; 21d2  .y2o.>e.W.2n..Cj
	defb 0c1h,0edh,053h,068h,0c1h,022h,06ch,0c1h,0c9h,03eh,00fh,032h,0cfh,0c0h,03ah,06eh	; 21e2  ..Sh."l..>.2..:n
	defb 0c1h,047h,00eh,000h,0c5h,079h,02ah,06ah,0c1h,0cdh,009h,00ah,032h,0a5h,0c0h,079h	; 21f2  .G...y*j....2..y
	defb 02ah,06ch,0c1h,0cdh,010h,00ah,0cdh,03bh,022h,0c1h,00ch,010h,0e7h,0edh,05bh,068h	; 2202  *l......".....[h
	defb 0c1h,0cdh,0c4h,018h,0f5h,02ah,06ah,0c1h,0cdh,009h,00ah,032h,0a5h,0c0h,0f1h,02ah	; 2212  .....*j....2...*
	defb 06ch,0c1h,0cdh,010h,00ah,03eh,001h,032h,0cfh,0c0h,0c3h,03bh,022h	; 2222  l....>.2...."

; ======================================================================
; CODIGO 0x222f..0x22ba  (139 bytes)
; ======================================================================


centro_x:		; A = 0xC0A7 + (0xC0A9 - 0xC0A7) / 2: el centro
	ld a,(0c0a7h)		;222f   ; 0xC0A7
	ld c,a			;2232   ; C
	ld a,(0c0a9h)		;2233   ; 0xC0A9
	sub c			;2236   ; - C
	srl a		;2237   ; / 2
	add a,c			;2239   ; + C
	ret			;223a   ; vuelve
flechas_lista:		; Cada letra de HL hasta 0xFF a 0xC0AE y su flecha (0x224A)
	ld a,(hl)			;223b   ; la letra
	inc hl			;223c   ; siguiente
	cp 0ffh		;223d   ; 0xFF?
	ret z			;223f   ; si: vuelve
	ld (0c0aeh),a		;2240   ; 0xC0AE
	push hl			;2243   ; se guarda
	call flecha_pinta		;2244   ; la pinta
	pop hl			;2247   ; HL
	jr flechas_lista		;2248   ; otra
flecha_pinta:		; La flecha del texto (0x2269) en su punto: copia 8 x 8 de (0xE8, 0xF8) con la pagina de 0xC0B7 y el cursor 8 a la derecha
	call flecha_letra		;224a   ; 0x2269
	call cursor_en_puntos_nucleo		;224d   ; a puntos
	ld hl,0f8e8h		;2250   ; (0xE8, 0xF8)
	ld bc,00808h		;2253   ; 8 x 8
	ld a,(0c0b7h)		;2256   ; la pagina en los dos nibbles: fuente y destino
	rlca			;2259   ; x 16...
	rlca			;225a
	rlca			;225b
	rlca			;225c
	call copia_lmmm_nucleo		;225d   ; se copia
	ld a,(0c0a5h)		;2260   ; el cursor
	add a,008h		;2263   ; + 8
	ld (0c0a5h),a		;2265   ; guardado
	ret			;2268   ; vuelve
flecha_letra:		; La letra 0xC0AE con la fuente 0xC0CF y el color 0xC0B5 en (0xE8, 0xF8) de la pagina 0
	ld de,0f8e8h		;2269   ; (0xE8, 0xF8)
	ld b,000h		;226c   ; B = 0
	ld a,(0c0b5h)		;226e   ; el color
	ld c,a			;2271   ; C
	ld a,(0c0cfh)		;2272   ; la fuente
	ld h,a			;2275   ; H
	ld a,(0c0aeh)		;2276   ; la letra
	jp letra_con_fuente_nucleo		;2279   ; se pinta
L_227C:
	ld a,(hl)			;227c
	ld (0c0c5h),a		;227d
	ret			;2280
sonido_letra_m:		; Con 0xC0C5 puesto, un sonido cada letra segun el patron de 0x22BA
	ld a,(0c0c5h)		;2281   ; sonido de letras?
	or a			;2284
	ret z			;2285
	ld hl,0c0c6h		;2286   ; 0xC0C6: letras escritas
	inc (hl)			;2289   ; una letra mas
	ld a,(0c0aeh)		;228a   ; la letra
	cp 0e2h		;228d   ; solo las letras (< 0xE2)
	ret nc			;228f   ; solo letras
	ld a,(hl)			;2290   ; cuenta
	ld b,a			;2291
	and 00fh		;2292   ; el bit
	ld hl,022bah		;2294   ; el patron: un bit por letra
	cp 008h		;2297   ; segundo byte del patron
	jr c,L_229C		;2299
	inc hl			;229b
L_229C:
	ld a,b			;229c   ; la letra dentro del byte (0-7)
	and 007h		;229d
	inc a			;229f
	ld c,(hl)			;22a0   ; el byte del patron
L_22A1:
	rl c		;22a1   ; el bit de esta letra
	dec a			;22a3
	jr nz,L_22A1		;22a4
	ld bc,00000h		;22a6   ; BC = 0 o 1 segun el bit
	jr nc,L_22AC		;22a9
	inc c			;22ab
L_22AC:
	ld hl,022bah		;22ac
	add hl,bc			;22af
	ld a,(0c0c5h)		;22b0   ; el sonido de la tabla (2 por cada 0xC0C5)
	add a,a			;22b3
	call byte_de_tabla_m		;22b4
	jp L_0257		;22b7

; ----------------------------------------------------------------------
; DATOS letras_22ba: 10 letras del juego (0x2294, 0x22AC)
;   0x22ba..0x22c4  (10 bytes)
DATA_letras_22ba:
	defb 05ah,063h,06dh,06eh,069h,06ah,06bh,06ch,06fh,070h	; 22ba  Zcmnijklop

; ======================================================================
; CODIGO 0x22c4..0x2309  (69 bytes)
; ======================================================================


L_22C4:
	ld a,(0c206h)		;22c4
	or a			;22c7
	ret z			;22c8
	ld de,010b4h		;22c9   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call lee_variable		;22cc
	or a			;22cf
	ret nz			;22d0
	call parpadeo		;22d1
	jr $+81		;22d4
parpadeo:		; Si no esta la bandera 0x10B3: cuenta 0xC0C7 o un numero al azar decide si parpadea
	ld de,010b3h		;22d6   ; la bandera 0x10B3
	call lee_variable		;22d9
	or a			;22dc
	jr nz,L_22FD		;22dd
	ld hl,0c0c7h		;22df   ; la cuenta
	ld a,(hl)			;22e2
	or a			;22e3
	jr nz,L_22EB		;22e4
	ld a,r		;22e6   ; al azar
	and 00fh		;22e8
	ret nz			;22ea
L_22EB:
	inc (hl)			;22eb   ; + 1
	ld a,(hl)			;22ec   ; A
	cp 008h		;22ed   ; 8 o mas?
	jr nc,L_22F9		;22ef   ; si
	ld hl,L_2307+1		;22f1   ; la tabla
	call byte_de_tabla_m		;22f4   ; el byte
	jr $+68		;22f7
L_22F9:
	xor a			;22f9
	ld (hl),a			;22fa
	jr $+64		;22fb
L_22FD:
	ld a,(0c03ch)		;22fd   ; A = 0xC03C cuadro_m (sube en cada interrupcion)
	bit 1,a		;2300
	ld a,006h		;2302
	jr z,L_2307		;2304
	inc a			;2306
L_2307:
	jr $+52		;2307

; ----------------------------------------------------------------------
; DATOS tabla_2309: 7 bytes: 1, 2, 1, 0, 1, 2, 1
;   0x2309..0x2310  (7 bytes)
DATA_tabla_2309:
	defb 001h,002h,001h,000h,001h,002h,001h	; 2309

; ======================================================================
; CODIGO 0x2310..0x23e1  (209 bytes)
; ======================================================================


cuadro_quita_t:		; Con un cuadro de sala (0xC206) y sin la bandera 0x10B4: 0x233B con 5 y con 0
	ld a,(0c206h)		;2310   ; 0xC206
	or a			;2313   ; 0?
	ret z			;2314   ; si: vuelve
	ld de,010b4h		;2315   ; la bandera 0x10B4
	call lee_variable		;2318
	or a			;231b   ; puesta?
	ret nz			;231c   ; si: vuelve
	ld a,005h		;231d   ; 5
	call L_233B		;231f   ; 0x233B
	xor a			;2322   ; 0
	jr L_233B		;2323   ; 0x233B
boca_m:		; El cuadro de la boca: 5 fuera de las letras; si no, 5 o 3 una letra si y otra no
	ld a,(0c0aeh)		;2325   ; la letra
	cp 0e2h		;2328   ; no es letra
	ld a,005h		;232a
	jr nc,L_233B		;232c
	ld hl,0c0c4h		;232e   ; cuenta
	inc (hl)			;2331
	ld a,(hl)			;2332
	and 001h		;2333   ; una si...
	ld a,005h		;2335
	jr z,L_233B		;2337
	ld a,003h		;2339   ; ...otra no
L_233B:
	ld b,a			;233b
	ld de,01307h		;233c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call lee_variable		;233f
	or a			;2342
	ld a,b			;2343
	jr z,L_2348		;2344
	add a,006h		;2346
L_2348:
	jp 08024h		;2348   ; -> partida L_8024
L_234B:
	ld hl,0c03fh		;234b   ; HL apunta a 0xC03F cuadro_paso (1 en cada interrupcion)
	ld a,(hl)			;234e
	or a			;234f
	ret z			;2350
	ld (hl),000h		;2351
	ret			;2353
L_2354:
	push hl			;2354
	call objeto_ficha		;2355
	pop hl			;2358
	ld (0c0a2h),hl		;2359
	ret			;235c
objeto_ficha:		; Orden del texto: linea nueva y la ficha del objeto 0xC0C9 (0xC3A0 + 8 x objeto en IX): armas (0x2379), lo demas hasta 0x18 (0x23CF)
	call L_1C7D		;235d   ; linea nueva
	ld a,(0c0c9h)		;2360   ; el objeto
	call entrada_c3a0		;2363   ; su entrada
	push hl			;2366   ; la entrada...
	pop ix		;2367   ; ...a IX
	ld a,(0c0c9h)		;2369   ; el objeto
	cp 00ch		;236c   ; un arma?
	jr c,objeto_ficha_arma		;236e   ; si
	cp 016h		;2370   ; 0x16?
	jr c,objeto_ficha_cuenta		;2372   ; menos
	cp 019h		;2374   ; 0x19?
	jr c,objeto_ficha_cuenta		;2376   ; menos
	ret			;2378   ; vuelve
objeto_ficha_arma:		; La ficha de un arma (texto 0x242B...): el nombre (0x2412), las balas (hasta 999, 0x23A6) y lo de 0x23C0, el uso y los textos 0x2431 y 0x243E
	call objeto_ficha_nombre		;2379   ; el nombre
	ld hl,0242bh		;237c   ; 0x242B
	call L_1EDC		;237f   ; se escribe
	call balas_999		;2382   ; las balas
	call balas_cifras		;2385   ; 0x23C0
	call hl_a_bcd		;2388   ; en decimal
	call L_255C		;238b   ; escritas
	call L_1074		;238e   ; 0x1074
	ld hl,02431h		;2391   ; 0x2431
	call L_1EDC		;2394   ; se escribe
	call L_23B7		;2397   ; 0x23B7
	call a_bcd		;239a   ; en decimal
	call L_255C		;239d   ; escritas
	ld hl,0243eh		;23a0   ; 0x243E
	jp L_1EDC		;23a3   ; se escribe
balas_999:		; DE = las balas del arma (IX +1/+2), 999 como mucho
	ld e,(ix+001h)		;23a6   ; bajo
	ld d,(ix+002h)		;23a9   ; alto
	ld hl,003e7h		;23ac   ; 999
	or a			;23af   ; sin acarreo
	sbc hl,de		;23b0   ; comparadas
	ret nc			;23b2   ; menos: vuelve
	ld de,003e7h		;23b3   ; 999
	ret			;23b6   ; vuelve
L_23B7:
	ld a,(ix+005h)		;23b7
	cp 064h		;23ba
	ret c			;23bc
	ld a,064h		;23bd
	ret			;23bf
balas_cifras:		; Segun las balas: 0 (0x106C), hasta 99 vuelve, si no 0x1070
	ld a,e			;23c0   ; E...
	or d			;23c1   ; ...o D?
	jp z,L_106C		;23c2   ; 0: 0x106C
	ld hl,00063h		;23c5   ; 99
	or a			;23c8   ; sin acarreo
	sbc hl,de		;23c9   ; comparadas
	ret c			;23cb   ; mas: vuelve
	jp L_1070		;23cc   ; 0x1070
objeto_ficha_cuenta:		; El texto 0x2437 y la cuenta del objeto (IX +1/+2) en decimal
	ld hl,02437h		;23cf   ; el texto
	call L_1EDC		;23d2   ; se escribe
	ld e,(ix+001h)		;23d5   ; bajo
	ld d,(ix+002h)		;23d8   ; alto
	call hl_a_bcd		;23db   ; en decimal
	jp L_255C		;23de   ; escrita

; ----------------------------------------------------------------------
; DATOS sin_trazar_23E1: 49 bytes de codigo que el trazado no alcanza: ld
;   h,(ix+001h); ld e,(ix+002h); ld a,h; cp e; ld a,000h; ret z
;   0x23e1..0x2412  (49 bytes)
DATA_sin_trazar_23E1:
	defb 0ddh,066h,001h,0ddh,05eh,002h,07ch,0bbh,03eh,000h,0c8h,02eh,000h,055h,0cdh,0b2h	; 23e1  .f..^.|.>....U..
	defb 00ah,026h,064h,0cdh,03ah,00ah,07ch,0feh,063h,030h,005h,02ch,02dh,028h,001h,024h	; 23f1  .&d.:.|.c0.,-(.$
	defb 07ch,0d6h,064h,0edh,044h,0c9h,0feh,050h,0d8h,0feh,064h,0dah,070h,010h,0c3h,06ch	; 2401  |.d.D..P..d.p..l
	defb 010h	; 2411

; ======================================================================
; CODIGO 0x2412..0x2424  (18 bytes)
; ======================================================================


objeto_ficha_nombre:		; El texto 0x2424 y el valor de partida 0x8063 del objeto en decimal
	ld hl,02424h		;2412   ; el texto
	call L_1EDC		;2415   ; se escribe
	ld a,(0c0c9h)		;2418   ; el objeto
	call 08063h		;241b   ; -> partida entrada_8063 | su valor
	call a_bcd		;241e   ; en decimal
	jp L_255C		;2421   ; escrito

; ----------------------------------------------------------------------
; DATOS textos_ficha: Los rotulos de la ficha de los objetos (0x2412...) en la
;   letra del juego
;   0x2424..0x2440  (28 bytes)
DATA_textos_ficha:
	defb 0feh,0feh,06ch,06dh,06bh,0e8h,0ffh,0feh,05bh,065h,06dh,0e8h,0ffh,0feh,06ch,064h	; 2424  ..lmk...[em...ld
	defb 065h,0e8h,0ffh,0feh,096h,084h,080h,076h,0e8h,0ffh,0e3h,0ffh	; 2434  e......v....

; ======================================================================
; CODIGO 0x2440..0x26e0  (672 bytes)
; ======================================================================


L_2440:
	push hl			;2440
	call lee_palabra		;2441
	call lee_variable		;2444
	call a_bcd		;2447
	call L_2501		;244a
L_244D:
	pop hl			;244d
	ld (0c0a2h),hl		;244e
	ret			;2451
texto_var_2:		; Orden del texto: la variable en decimal (0x254B)
	push hl			;2452   ; se guarda
	call lee_palabra		;2453   ; la variable
	call lee_variable		;2456   ; su valor
	call a_bcd		;2459   ; en decimal
	call L_254B		;245c   ; escrita
	jr L_244D		;245f   ; sigue
texto_var_3:		; Orden del texto: la variable en decimal (0x255C)
	push hl			;2461   ; se guarda
	call lee_palabra		;2462   ; la variable
	call lee_variable		;2465   ; su valor
	call a_bcd		;2468   ; en decimal
	call L_255C		;246b   ; escrita
	jr L_244D		;246e   ; sigue
texto_var_4:		; Orden del texto: la variable en decimal (0x258B)
	push hl			;2470   ; se guarda
	call lee_palabra		;2471   ; la variable
	call lee_variable		;2474   ; su valor
	call a_bcd		;2477   ; en decimal
	call L_258B		;247a   ; escrita
	jr L_244D		;247d   ; sigue
texto_var_hex:		; Orden del texto: la variable en cifras (0x24FC)
	push hl			;247f   ; se guarda
	call lee_palabra		;2480   ; la variable
	call lee_variable		;2483   ; su valor
	ld e,a			;2486   ; E
	call L_24FC		;2487   ; escrita
	jr L_244D		;248a   ; sigue
texto_var_hex2:		; Orden del texto: la variable (0x2550)
	push hl			;248c   ; se guarda
	call lee_palabra		;248d   ; la variable
	call lee_variable		;2490   ; su valor
	ld e,a			;2493   ; E
	call L_2550		;2494   ; escrita
	jr L_244D		;2497   ; sigue
texto_var_hex3:		; Orden del texto: la variable (0x2557)
	push hl			;2499   ; se guarda
	call lee_palabra		;249a   ; la variable
	call lee_variable		;249d   ; su valor
	ld e,a			;24a0   ; E
	call L_2557		;24a1   ; escrita
	jr L_244D		;24a4   ; sigue
L_24A6:
	push hl			;24a6
	call lee16_de		;24a7
	call hl_a_bcd		;24aa
	call cifra_c		;24ad
	jr L_244D		;24b0
L_24B2:
	push hl			;24b2
	call lee16_de		;24b3
	call hl_a_bcd		;24b6
	call L_2541		;24b9
	jr L_244D		;24bc
L_24BE:
	push hl			;24be
	call lee16_de		;24bf
	call hl_a_bcd		;24c2
	call cifras_sin_ceros		;24c5
	jr L_244D		;24c8
L_24CA:
	push hl			;24ca
	call lee16_de		;24cb
	call L_2506		;24ce
	jp L_244D		;24d1
L_24D4:
	push hl			;24d4
	call lee16_de		;24d5
	call L_2546		;24d8
	jp L_244D		;24db
L_24DE:
	push hl			;24de
	call lee16_de		;24df
	call L_2561		;24e2
	jp L_244D		;24e5
lee16_de:		; DE = la variable de 16 bits siguiente
	call lee_palabra		;24e8   ; la variable
	call lee_variable		;24eb   ; el bajo
	push af			;24ee   ; se guarda
	inc de			;24ef   ; + 1
	call lee_variable		;24f0   ; el alto
	ld d,a			;24f3   ; D
	pop af			;24f4   ; el bajo
	ld e,a			;24f5   ; E
	ret			;24f6   ; vuelve
L_24F7:
	ld hl,0c0b9h		;24f7   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr cifra_e_baja		;24fa
L_24FC:
	ld hl,0c0b9h		;24fc   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr cifra_e_alta		;24ff
L_2501:
	ld hl,0c0b9h		;2501   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr L_2520		;2504
L_2506:
	ld hl,0c0b9h		;2506   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr cifra_d_alta		;2509
cifra_c:		; La cifra del nibble bajo de C a 0xC0B9
	ld hl,0c0b9h		;250b   ; la cadena
	ld a,c			;250e   ; C
	and 00fh		;250f   ; el nibble bajo
	add a,050h		;2511   ; + 0x50
	ld (hl),a			;2513   ; a la cadena
	inc hl			;2514   ; siguiente
cifra_d_alta:		; La cifra del nibble alto de D a (HL) (0x50 + cifra)
	ld a,d			;2515   ; D
	rra			;2516   ; el nibble alto...
	rra			;2517
	rra			;2518
	rra			;2519
	and 00fh		;251a   ; ...al bajo
	add a,050h		;251c   ; + 0x50
	ld (hl),a			;251e   ; a la cadena
	inc hl			;251f   ; siguiente
L_2520:
	ld a,d			;2520
	and 00fh		;2521
	add a,050h		;2523
	ld (hl),a			;2525
	inc hl			;2526
cifra_e_alta:		; La cifra del nibble alto de E
	ld a,e			;2527   ; E
	rra			;2528   ; el nibble alto...
	rra			;2529
	rra			;252a
	rra			;252b
	and 00fh		;252c   ; ...al bajo
	add a,050h		;252e   ; + 0x50
	ld (hl),a			;2530   ; a la cadena
	inc hl			;2531   ; siguiente
cifra_e_baja:		; La cifra del nibble bajo de E, 0xFF y el texto de 0xC0B9
	ld a,e			;2532   ; E
	and 00fh		;2533   ; el nibble bajo
	add a,050h		;2535   ; + 0x50
	ld (hl),a			;2537   ; a la cadena
	inc hl			;2538   ; siguiente
	ld (hl),0ffh		;2539   ; 0xFF: el final
	ld hl,0c0b9h		;253b   ; la cadena
	jp L_1EDC		;253e   ; se escribe
L_2541:
	ld a,c			;2541
	and 00fh		;2542
	jr nz,cifra_c		;2544
L_2546:
	ld a,d			;2546
	and 0f0h		;2547
	jr nz,L_2506		;2549
L_254B:
	ld a,d			;254b
	and 00fh		;254c
	jr nz,L_2501		;254e
L_2550:
	ld a,e			;2550
	and 0f0h		;2551
	jr nz,L_24FC		;2553
	jr L_24F7		;2555
L_2557:
	ld hl,0c0b9h		;2557   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr cifra_e_o_espacio		;255a
L_255C:
	ld hl,0c0b9h		;255c   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr L_2579		;255f
L_2561:
	ld hl,0c0b9h		;2561   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr L_2571		;2564
cifras_sin_ceros:		; Desde C: si es 0, espacio (sin ceros delante)
	ld hl,0c0b9h		;2566   ; la cadena
	ld a,c			;2569   ; C
	and 00fh		;256a   ; el nibble bajo
	jr nz,cifra_c		;256c   ; no 0: la cifra
	ld (hl),0feh		;256e   ; espacio
	inc hl			;2570   ; siguiente
L_2571:
	ld a,d			;2571
	and 0f0h		;2572
	jr nz,cifra_d_alta		;2574
	ld (hl),0feh		;2576
	inc hl			;2578
L_2579:
	ld a,d			;2579
	and 00fh		;257a
	jr nz,L_2520		;257c
	ld (hl),0feh		;257e
	inc hl			;2580
cifra_e_o_espacio:		; La cifra alta de E o un espacio si es 0
	ld a,e			;2581   ; E
	and 0f0h		;2582   ; el nibble alto
	jr nz,cifra_e_alta		;2584   ; no 0: la cifra
	ld (hl),0feh		;2586   ; espacio
	inc hl			;2588   ; siguiente
	jr cifra_e_baja		;2589   ; la baja
L_258B:
	ld hl,0c0b9h		;258b   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	jr cifra_d_o_ec		;258e
cifra_d_o_ec:		; Si el nibble bajo de D es 0, 0x259A; si no, 0xEC y la cifra
	ld a,d			;2590   ; D
	and 00fh		;2591   ; el nibble bajo
	jr z,cifras_ceros_e		;2593   ; 0?
	ld (hl),0ech		;2595   ; 0xEC
	inc hl			;2597   ; siguiente
	jr L_2520		;2598   ; la cifra
cifras_ceros_e:		; Espacio (0xFE) y, si el nibble alto de E no es 0, 0xEC y desde la cifra alta
	ld (hl),0feh		;259a   ; espacio
	inc hl			;259c   ; siguiente
	ld a,e			;259d   ; E
	and 0f0h		;259e   ; el nibble alto
	jr z,cifras_ceros_e2		;25a0   ; 0?
	ld (hl),0ech		;25a2   ; 0xEC
	inc hl			;25a4   ; siguiente
	jp cifra_e_alta		;25a5   ; la cifra alta
cifras_ceros_e2:		; Espacio y, si el nibble bajo de E no es 0, 0xEC y la cifra baja
	ld (hl),0feh		;25a8   ; espacio
	inc hl			;25aa   ; siguiente
	ld a,e			;25ab   ; E
	and 00fh		;25ac   ; el nibble bajo
	jr z,L_25B6		;25ae   ; 0?
	ld (hl),0ech		;25b0   ; 0xEC
	inc hl			;25b2   ; siguiente
	jp cifra_e_baja		;25b3   ; la cifra baja
L_25B6:
	ld (hl),0feh		;25b6
	inc hl			;25b8
	jp cifra_e_baja		;25b9
descomprime_vram_nucleo:		; Graficos desde HL a la VRAM: 0x80, tipo (0, 1 o 2), cabecera con el destino y los datos (RLE o en bruto)
	ld a,(hl)			;25bc   ; tiene que empezar por 0x80
	cp 080h		;25bd
	ret nz			;25bf
	inc hl			;25c0
	ld a,(hl)			;25c1   ; el tipo
	inc hl			;25c2
	cp 001h		;25c3   ; 1: RLE con cabecera larga
	jr z,rle_cabecera_8_nucleo		;25c5
	cp 002h		;25c7   ; 2: en bruto
	jr z,en_bruto_nucleo		;25c9
	call lee_cabecera_nucleo		;25cb   ; tipo 0: la cabecera (destino y modo)
	push af			;25ce
	call salta_32_nucleo		;25cf   ; HL + 32: los datos
	pop af			;25d2
	and a			;25d3   ; modo 0: RLE seguido
	jr z,rle_desde_aqui_nucleo		;25d4
	call punto_a_vram_nucleo		;25d6   ; modo distinto: RLE por filas (A / 2 bytes por fila)
	srl a		;25d9
	call rle_filas_nucleo		;25db
	jr vram_baja_nucleo		;25de
rle_desde_aqui_nucleo:		; RLE a la VRAM desde el destino de la cabecera
	call punto_a_vram_nucleo		;25e0   ; la direccion del punto
	call rle_nucleo		;25e3
	jr vram_baja_nucleo		;25e6   ; y la VRAM baja otra vez
en_bruto_nucleo:		; Tipo 2: copia sin comprimir; el largo es (HL+3) * 128
	push hl			;25e8
	call lee_cabecera_nucleo		;25e9
	call salta_8_nucleo		;25ec
	call punto_a_vram_nucleo		;25ef
	ex de,hl			;25f2
	exx			;25f3
	pop hl			;25f4
	inc hl			;25f5
	inc hl			;25f6
	inc hl			;25f7
	ld b,(hl)			;25f8   ; las filas...
	ld c,000h		;25f9
	srl b		;25fb   ; ...por 128 bytes
	rr c		;25fd
	push bc			;25ff
	exx			;2600
	pop bc			;2601
	call ram_a_vram_m		;2602   ; a la VRAM tal cual
	jr vram_baja_nucleo		;2605
rle_cabecera_8_nucleo:		; Tipo 1: cabecera, 8 bytes mas y RLE
	call lee_cabecera_nucleo		;2607   ; la cabecera
	call salta_8_nucleo		;260a   ; 8 bytes mas
	jr rle_desde_aqui_nucleo		;260d
lee_cabecera_nucleo:		; DE = el destino (D = x, E = y), 0xFAF6 = la pagina de 32 KB de la VRAM, A = el modo; HL a lo siguiente
	ld e,(hl)			;260f
	inc hl			;2610
	ld d,(hl)			;2611
	inc hl			;2612
	ld a,(hl)			;2613   ; la pagina de la VRAM (bits 15-16)
	ld (0faf6h),a		;2614   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	inc hl			;2617
	inc hl			;2618
	ld a,(hl)			;2619   ; el modo
	inc hl			;261a
	inc hl			;261b
	ret			;261c
vram_baja_nucleo:		; 0xFAF6 = 0: los primeros 64 KB de la VRAM
	xor a			;261d
	ld (0faf6h),a		;261e   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ret			;2621
punto_a_vram_nucleo:		; HL = la direccion de SCREEN 5/7 del punto (x = D, y = E, 0xFAF6 = bit 8 de y): (y * 256 + x) / 2
	push af			;2622
	ex de,hl			;2623   ; HL = (x, y)
	ld b,l			;2624   ; H <-> L: y arriba, x abajo
	ld l,h			;2625
	ld h,b			;2626
	ld a,(0faf6h)		;2627   ; A = 0xFAF6 vram_banco (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	rra			;262a   ; el bit 8 de y al acarreo...
	rr h		;262b   ; ...y todo un bit a la derecha: (y * 256 + x) / 2
	rr l		;262d
	pop af			;262f
	ret			;2630
salta_32_nucleo:		; HL + 32
	push de			;2631   ; DE se guarda
	ld de,00020h		;2632   ; 32 bytes
	add hl,de			;2635
	pop de			;2636
	ret			;2637
salta_8_nucleo:		; HL + 8
	push de			;2638   ; DE se guarda
	ld de,00008h		;2639   ; 8 bytes
	add hl,de			;263c
	pop de			;263d
	ret			;263e
rle_otro_sitio_nucleo:		; 0x80 en el RLE: la palabra siguiente es el nuevo destino
	ex de,hl			;263f
	ld e,(hl)			;2640   ; el nuevo destino
	inc hl			;2641
	ld d,(hl)			;2642
	inc hl			;2643
	ex de,hl			;2644   ; HL = el destino, DE = los datos
rle_nucleo:		; RLE a la VRAM HL desde DE: 0 fin; 0x01-0x7F el byte siguiente n veces; 0x81-0xFF (n & 0x7F) bytes tal cual; 0x80 + palabra = otro destino
	call vram_dir_escribe_m		;2645
	exx			;2648
	ld a,(00007h)		;2649   ; el puerto de datos del VDP, en el C de los registros alternos
	ld c,a			;264c
	exx			;264d
L_264E:
	ld a,(de)			;264e   ; el byte de control
	inc de			;264f
	and a			;2650
	ret z			;2651   ; 0: fin
	ld b,a			;2652
	and 07fh		;2653   ; sin el bit 7...
	cp b			;2655
	jr z,L_2666		;2656   ; ...sin el bit 7: repetir
	and a			;2658   ; 0x80: otro destino
	jr z,rle_otro_sitio_nucleo		;2659
	ld b,a			;265b
L_265C:
	ld a,(de)			;265c   ; n bytes tal cual
	inc de			;265d
	exx			;265e
	out (c),a		;265f
	exx			;2661
	djnz L_265C		;2662
	jr L_264E		;2664
L_2666:
	ld a,(de)			;2666   ; el byte que se repite...
	inc de			;2667
L_2668:
	exx			;2668   ; ...n veces
	out (c),a		;2669
	exx			;266b
	djnz L_2668		;266c
	jr L_264E		;266e
rle_filas_otro_nucleo:		; Como rle_otro_sitio para rle_filas: palabra y ancho
	ex de,hl			;2670
	ld e,(hl)			;2671   ; el nuevo destino
	inc hl			;2672
	ld d,(hl)			;2673
	inc hl			;2674
	ld a,(hl)			;2675   ; y el ancho
	inc hl			;2676
	ex de,hl			;2677   ; HL = el destino
rle_filas_nucleo:		; RLE a la VRAM en un rectangulo de A bytes de ancho (al llenar una fila baja 128 bytes)
	ex af,af'			;2678
	call vram_dir_escribe_m		;2679
	exx			;267c
	ld a,(00007h)		;267d
	ld c,a			;2680
	exx			;2681
	ex af,af'			;2682
	ld c,a			;2683   ; C = el ancho: bytes que quedan en la fila
	ex af,af'			;2684
L_2685:
	ld a,(de)			;2685
	inc de			;2686
	and a			;2687
	ret z			;2688   ; 0: fin
	ld b,a			;2689
	and 07fh		;268a
	cp b			;268c
	jr z,L_26A0		;268d
	and a			;268f
	jr z,L_26AD		;2690   ; 0x80: otro destino y otro ancho
	ld b,a			;2692
L_2693:
	ld a,(de)			;2693   ; n bytes tal cual
	inc de			;2694
	exx			;2695
	out (c),a		;2696
	exx			;2698
	call siguiente_byte_fila_nucleo		;2699
	djnz L_2693		;269c
	jr L_2685		;269e
L_26A0:
	ld a,(de)			;26a0   ; n veces el siguiente
	inc de			;26a1
L_26A2:
	exx			;26a2   ; el byte que se repite...
	out (c),a		;26a3
	exx			;26a5
	call siguiente_byte_fila_nucleo		;26a6   ; ...contando la fila
	djnz L_26A2		;26a9   ; n veces
	jr L_2685		;26ab
L_26AD:
	ex af,af'			;26ad   ; el ancho a A'
	jr rle_filas_otro_nucleo		;26ae
siguiente_byte_fila_nucleo:		; Un byte menos en la fila; al acabarla, HL + 128 (la fila de abajo) y el ancho otra vez
	dec c			;26b0
	ret nz			;26b1
	ld c,a			;26b2
	ld a,080h		;26b3   ; 128 bytes: una linea de SCREEN 5
	add a,l			;26b5
	ld l,a			;26b6
	jr nc,L_26BA		;26b7
	inc h			;26b9
L_26BA:
	call vram_dir_escribe_m		;26ba   ; la fila de abajo
	ld a,c			;26bd   ; el ancho guardado otra vez en C
	ex af,af'			;26be
	ld c,a			;26bf
	ex af,af'			;26c0
	ret			;26c1
L_26C2:
	cp c			;26c2
	ret z			;26c3
cursores_pinta:		; El cursor de la opcion C (0xFE) y el de la A (0xF8) de la tabla HL (0x26DA)
	push hl			;26c4   ; se guardan
	push bc			;26c5
	push af			;26c6
	ld a,c			;26c7   ; C
	call palabra_de_tabla_m		;26c8   ; su sitio
	ld a,0feh		;26cb   ; 0xFE
	call L_26DA		;26cd   ; 0x26DA
	pop af			;26d0   ; se recuperan
	pop bc			;26d1
	pop hl			;26d2
	call palabra_de_tabla_m		;26d3   ; su sitio
	ld a,0f8h		;26d6   ; 0xF8
	jr L_26DA		;26d8   ; 0x26DA
L_26DA:
	ex de,hl			;26da
	ld c,002h		;26db
	jp letra_fuente_1_nucleo		;26dd

; ----------------------------------------------------------------------
; DATOS sin_trazar_26E0: 2 bytes de codigo que el trazado no alcanza: ld
;   b,001h
;   0x26e0..0x26e2  (2 bytes)
DATA_sin_trazar_26E0:
	defb 006h,001h	; 26e0

; ======================================================================
; CODIGO 0x26e2..0x28e9  (519 bytes)
; ======================================================================


L_26E2:
	ld a,(hl)			;26e2
	ld c,a			;26e3
	ex de,hl			;26e4
	jp cursores_pinta		;26e5
L_26E8:
	ld a,(0c090h)		;26e8
barra_vida_tope:		; B = 0xFF con A = 0; si no, B = la vida maxima / 2 (50 como minimo)
	or a			;26eb   ; 0?
	ld b,0ffh		;26ec   ; 0xFF
	jr z,L_26FC		;26ee   ; si
	call vida_maxima		;26f0   ; la vida maxima
	srl a		;26f3   ; / 2
	cp 032h		;26f5   ; 50?
	ld b,a			;26f7   ; B
	jr nc,L_26FC		;26f8   ; mas: se queda
	ld b,032h		;26fa   ; 50
L_26FC:
	call vida_maxima		;26fc
	ld c,a			;26ff
	ld hl,0ce81h		;2700   ; HL apunta a 0xCE81 vida (la vida que le queda (LIFE))
sube_valor:		; Sube (HL) hasta C, de uno en uno, con el sonido 0x8D cada vez (B veces)
	ld a,(hl)			;2703   ; el valor
	cp c			;2704   ; llego
	ret nc			;2705
	inc (hl)			;2706   ; uno mas
	call L_2729		;2707   ; lo pinta
	ld a,08dh		;270a   ; el sonido 0x8D
	call L_0257		;270c
	dec b			;270f
	jr nz,sube_valor		;2710
	ret			;2712
vida_baja_c090:		; El jugador pierde tanta vida (0xCE81) como diga la variable 0xC090 (lee_variable), una a una por la barra
	ld de,(0c090h)		;2713   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call lee_variable		;2717
	ld b,a			;271a
	ld hl,0ce81h		;271b   ; HL apunta a 0xCE81 vida (la vida que le queda (LIFE))
barra_baja:		; B veces: si (HL) no es 0, una menos y 0x2729
	ld a,(hl)			;271e   ; el valor
	or a			;271f   ; 0?
	ret z			;2720   ; si: vuelve
	dec (hl)			;2721   ; uno menos
	call L_2729		;2722   ; 0x2729
	dec b			;2725   ; B - 1
	jr nz,barra_baja		;2726   ; quedan
	ret			;2728   ; vuelve
L_2729:
	push bc			;2729
	push hl			;272a
	ld a,(0c028h)		;272b   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;272e   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call L_273D		;2731
	call L_2747		;2734
	call espera_cuadro_m		;2737
	pop hl			;273a
	pop bc			;273b
	ret			;273c
L_273D:
	ld a,(0c1a1h)		;273d   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	or a			;2740
	jp z,barra_valor		;2741
	jp L_2825		;2744
L_2747:
	ld a,(0c1a1h)		;2747   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	or a			;274a
	jp z,L_2F3C		;274b
	jp 0401eh		;274e   ; -> pagina1_d1 L_401E
L_2751:
	call L_275B		;2751
	call L_273D		;2754
	call L_27BA		;2757
	ret			;275a
L_275B:
	ld hl,050b7h		;275b   ; HL = el sitio (x, y) (rellena)
	ld bc,08008h		;275e   ; BC = ancho x alto (rellena)
	ld a,(0c160h)		;2761   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	ld d,a			;2764   ; D = la pagina (rellena)
	ld a,0ffh		;2765   ; A = el byte de color (dos puntos) (rellena)
	call rellena		;2767
	ld hl,04fb6h		;276a
	ld de,0820ah		;276d
	ld c,003h		;2770
	ld a,(0c160h)		;2772   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	call marco_nucleo		;2775
	ld hl,050bch		;2778
	ld b,080h		;277b
	ld c,003h		;277d
	ld a,(0c160h)		;277f   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	jp linea_h_pagina_nucleo		;2782
barra_valor:		; La barra del valor de 0xCE81 (5 de alto) desde (0xB7, 0x50)
	ld a,(0ce81h)		;2785   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	call par_o_80		;2788
	push af			;278b
	or a			;278c
	jr z,barra_nivel		;278d
	ld b,a			;278f
	ld c,005h		;2790
	ld hl,050b7h		;2792
	ld a,(0c160h)		;2795   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	ld d,a			;2798
	ld a,005h		;2799
	call rect_logico_nucleo		;279b
barra_nivel:		; Pinta la barra (5 de alto) de la diferencia entre el valor de la tabla del nivel y el de ahora, desde (0xB7, 0x50)
	call vida_maxima		;279e   ; el valor de la tabla
	call par_o_80		;27a1   ; el de ahora
	pop bc			;27a4
	sub b			;27a5   ; la diferencia
	ret z			;27a6   ; nada
	ld d,b			;27a7
	ld b,a			;27a8
	ld c,005h		;27a9   ; 5 de alto
	ld hl,050b7h		;27ab   ; desde (0xB7, 0x50)
	ld a,h			;27ae   ; + lo de antes
	add a,d			;27af
	ld h,a			;27b0
	ld a,(0c160h)		;27b1   ; la pagina
	ld d,a			;27b4
	ld a,004h		;27b5   ; color 4
	jp rect_logico_nucleo		;27b7
L_27BA:
	ld a,(0c1a1h)		;27ba   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	or a			;27bd
	jp z,L_27C4		;27be
	jp sube_aviso		;27c1
L_27C4:
	call sube_de_nivel		;27c4
	ret nc			;27c7
	ld b,a			;27c8
	ld c,002h		;27c9
	ld hl,050bdh		;27cb
	ld a,(0c160h)		;27ce   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	ld d,a			;27d1
	ld a,001h		;27d2
	jp rect_logico_nucleo		;27d4
sube_aviso:		; Si sube de nivel (0x27E6): un rectangulo de B x 2 en (0x50, 0xC4) de la pagina 1
	call sube_de_nivel		;27d7   ; sube?
	ret nc			;27da   ; no: vuelve
	ld b,a			;27db   ; B
	ld c,002h		;27dc   ; alto 2
	ld hl,050c4h		;27de   ; el sitio
	ld a,001h		;27e1   ; 1
	jp rect_logico_dos		;27e3   ; el rectangulo
sube_de_nivel:		; Acarreo si la experiencia de la vida (0xCE82) paso de la mitad del camino entre el RANK de ahora y el siguiente
	call exp_rango_antes		;27e6   ; la del nivel de ahora
	ex de,hl			;27e9   ; DE = la que hacia falta
	ld hl,(0ce82h)		;27ea   ; la de ahora
	or a			;27ed
	sbc hl,de		;27ee   ; menos: no
	jr z,L_2817		;27f0   ; justo: no sube
	jr c,L_2817		;27f2   ; menos: no sube
	call exp_siguiente_vida		;27f4   ; la del siguiente
	or a			;27f7
	sbc hl,de		;27f8   ; lo que hay entre los dos
	push hl			;27fa   ; HL = lo que separa los dos niveles
	ld hl,(0ce82h)		;27fb   ; lo que ya lleva
	or a			;27fe
	sbc hl,de		;27ff   ; lo que lleva de este nivel
	ld c,l			;2801   ; BC = lo ganado...
	ld b,h			;2802
	ld de,00000h		;2803   ; ...en 32 bits
	exx			;2806
	pop de			;2807   ; DE' = el tramo del nivel
	ld bc,00000h		;2808   ; en 32 bits
	exx			;280b
	call divide_32		;280c   ; su proporcion
	ld a,d			;280f   ; mas de la mitad?
	srl a		;2810   ; la mitad
	or a			;2812
	jr z,L_2817		;2813   ; 0: no
	scf			;2815   ; acarreo: sube
	ret			;2816   ; vuelve
L_2817:
	and a			;2817
	ret			;2818
L_2819:
	ld a,(0ce81h)		;2819   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	ld b,a			;281c
	xor a			;281d
	call L_2839		;281e
	call sube_aviso		;2821
	ret			;2824
L_2825:
	xor a			;2825
	ld (0d680h),a		;2826   ; 0xD680 disco_pedido_m = A (el disco que se pide)
	ld a,(0ce81h)		;2829   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	call barra_valor_b		;282c
	ret			;282f
L_2830:
	ld b,(ix+020h)		;2830
	ld a,001h		;2833
	call L_2839		;2835
	ret			;2838
L_2839:
	ld (0d680h),a		;2839   ; 0xD680 disco_pedido_m = A (el disco que se pide)
	push bc			;283c
	call L_2887		;283d
	pop af			;2840
barra_valor_b:		; La barra del valor C desde (0xBE, 0x50) o (0xA6, 0x50)
	call par_o_80		;2841   ; el valor
	push af			;2844   ; se guarda
	or a			;2845   ; 0?
	jr z,L_285B		;2846   ; si
	ld b,a			;2848   ; B
	ld c,005h		;2849   ; color 5
	ld hl,050beh		;284b   ; el sitio
	ld a,(0d680h)		;284e   ; 0xD680
	or a			;2851   ; 0?
	jr z,L_2856		;2852   ; si
	ld l,0a6h		;2854   ; 0xA6
L_2856:
	ld a,005h		;2856
	call rect_logico_dos		;2858
L_285B:
	call vida_maxima		;285b
	ld c,a			;285e
	ld a,(0d680h)		;285f   ; A = 0xD680 disco_pedido_m (el disco que se pide)
	or a			;2862
	jr z,barra_otra		;2863
	ld c,(ix+028h)		;2865
barra_otra:		; Barra de la diferencia (5 de alto) desde (0xBE, 0x50) o (0xA6, 0x50)
	ld a,c			;2868
	call par_o_80		;2869   ; el de ahora
	pop bc			;286c
	sub b			;286d   ; la diferencia
	ret z			;286e   ; nada
	ld d,b			;286f
	ld b,a			;2870
	ld c,005h		;2871   ; 5 de alto
	ld hl,050beh		;2873   ; desde (0xBE, 0x50)
	ld a,(0d680h)		;2876   ; A = 0xD680 disco_pedido_m (el disco que se pide)
	or a			;2879
	jr z,rect_d		;287a   ; o (0xA6, ...)
	ld l,0a6h		;287c
rect_d:		; H + D y el rectangulo (0x2898 con 4)
	ld a,h			;287e   ; H...
	add a,d			;287f   ; ...+ D
	ld h,a			;2880   ; H
	ld a,004h		;2881   ; 4
	call rect_logico_dos		;2883   ; el rectangulo
	ret			;2886   ; vuelve
L_2887:
	ld a,(0d680h)		;2887   ; A = 0xD680 disco_pedido_m (el disco que se pide)
	or a			;288a
	ld hl,050beh		;288b
	ld bc,08008h		;288e
	jr z,L_2897		;2891
	ld l,0a6h		;2893
	ld c,005h		;2895
L_2897:
	ld a,0ffh		;2897
	call hmmc_dos		;2899
	ld a,(0d680h)		;289c   ; A = 0xD680 disco_pedido_m (el disco que se pide)
	or a			;289f
	ld hl,04fbdh		;28a0
	ld de,0820ah		;28a3
	jr z,L_28AC		;28a6
	ld l,0a5h		;28a8
	ld e,007h		;28aa
L_28AC:
	ld c,003h		;28ac
	call marco_dos		;28ae
	ld a,(0d680h)		;28b1   ; A = 0xD680 disco_pedido_m (el disco que se pide)
	or a			;28b4
	ret nz			;28b5
	ld hl,050c3h		;28b6
	ld b,080h		;28b9
	ld c,003h		;28bb
	jp linea_dos		;28bd
par_o_80:		; 0xFF da 0x80; si no, A redondeado a par hacia arriba
	cp 0ffh		;28c0   ; 0xFF?
	ld b,a			;28c2   ; B
	ld a,080h		;28c3   ; 0x80
	ret z			;28c5   ; si: vuelve
	ld a,b			;28c6   ; A
	bit 0,a		;28c7   ; impar?
	jr z,L_28CC		;28c9   ; no
	inc a			;28cb   ; + 1
L_28CC:
	srl a		;28cc
	ret			;28ce
L_28CF:
	push hl			;28cf
	push de			;28d0
	push bc			;28d1
	ld a,(0c028h)		;28d2   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;28d5   ; D = la pagina (rellena)
	ld a,e			;28d6
	rlca			;28d7   ; el color en los dos nibbles del byte
	rlca			;28d8
	rlca			;28d9
	rlca			;28da
	or e			;28db   ; A = el byte de color (dos puntos) (rellena)
	call rellena		;28dc   ; el fondo
	pop de			;28df
	pop bc			;28e0
	pop hl			;28e1
	ld c,b			;28e2   ; y el marco
	ld a,(0c028h)		;28e3   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	jp marco_nucleo		;28e6

; ----------------------------------------------------------------------
; DATOS sin_trazar_28E9: 5 bytes de codigo que el trazado no alcanza: push af;
;   ld a,001h; jr $+4
;   0x28e9..0x28ee  (5 bytes)
DATA_sin_trazar_28E9:
	defb 0f5h,03eh,001h,018h,002h	; 28e9

; ======================================================================
; CODIGO 0x28ee..0x2902  (20 bytes)
; ======================================================================


ventana_abre_c:		; 0xC166 = 0, 0x291B (Z: vuelve) y 0x2971 con D; NZ
	push af			;28ee   ; se guarda
	xor a			;28ef   ; 0
	ld (0c166h),a		;28f0   ; 0xC166
	pop af			;28f3   ; A
	push af			;28f4   ; se guarda
	call L_291B		;28f5   ; 0x291B
	pop de			;28f8   ; D = A
	ret z			;28f9   ; Z: vuelve
	ld a,d			;28fa   ; D
	call L_2971		;28fb   ; 0x2971
	ld a,001h		;28fe   ; 1...
	or a			;2900   ; ...NZ
	ret			;2901   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_2902: 5 bytes de codigo que el trazado no alcanza: push af;
;   ld a,001h; jr $+4
;   0x2902..0x2907  (5 bytes)
DATA_sin_trazar_2902:
	defb 0f5h,03eh,001h,018h,002h	; 2902

; ======================================================================
; CODIGO 0x2907..0x296a  (99 bytes)
; ======================================================================


ventana_cierra_c:		; 0xC166 = 0, 0x291B (Z: vuelve) y 0x2AEB con D; NZ
	push af			;2907   ; se guarda
	xor a			;2908   ; 0
	ld (0c166h),a		;2909   ; 0xC166
	pop af			;290c   ; A
	push af			;290d   ; se guarda
	call L_291B		;290e   ; 0x291B
	pop de			;2911   ; D = A
	ret z			;2912   ; Z: vuelve
	ld a,d			;2913   ; D
	call ventana_cierra_pon		;2914   ; 0x2AEB
	ld a,001h		;2917   ; 1...
	or a			;2919   ; ...NZ
	ret			;291a   ; vuelve
L_291B:
	exx			;291b
	ld ix,0c120h		;291c
	ld de,00010h		;2920
	ld b,003h		;2923
	xor a			;2925
ventana_busca:		; Busca la ventana A en las B de IX (DE de largo): la crea (0x2931); si no, A = 0
	cp (ix+000h)		;2926   ; esta?
	jr z,crea_ventana		;2929   ; si: se crea
	add ix,de		;292b   ; la siguiente
	djnz ventana_busca		;292d   ; quedan
	xor a			;292f   ; 0
	ret			;2930   ; vuelve
crea_ventana:		; Prepara la ventana IX: modo (4 - B), color (C), paginas (H, L) y las medidas de los registros alternos (x, y, ancho, alto, destino)
	ld a,004h		;2931   ; el modo
	sub b			;2933
	ld (ix+000h),a		;2934
	ld (ix+001h),000h		;2937   ; estado 0
	ld a,c			;293b   ; el color
	and 00fh		;293c
	ld (ix+003h),a		;293e
	ld a,h			;2941   ; la pagina de la fuente
	and 003h		;2942
	ld (ix+004h),a		;2944
	ld a,l			;2947   ; la del destino
	and 003h		;2948
	ld (ix+005h),a		;294a
	exx			;294d
	ld (ix+007h),h		;294e   ; x, y
	ld (ix+006h),l		;2951
	ld (ix+00bh),d		;2954   ; la esquina de destino
	ld (ix+00ah),e		;2957
	ld (ix+009h),b		;295a   ; ancho, alto
	ld (ix+008h),c		;295d
	ld a,(ix+000h)		;2960
	ld c,a			;2963
	or a			;2964
	ret			;2965
L_2966:
	push af			;2966
	xor a			;2967
	jr $+5		;2968

; ----------------------------------------------------------------------
; DATOS sin_trazar_296A: 3 bytes de codigo que el trazado no alcanza: push af;
;   ld a,001h
;   0x296a..0x296d  (3 bytes)
DATA_sin_trazar_296A:
	defb 0f5h,03eh,001h	; 296a

; ======================================================================
; CODIGO 0x296d..0x2ae0  (371 bytes)
; ======================================================================


L_296D:
	ld (0c166h),a		;296d
	pop af			;2970
L_2971:
	ld (0c0e5h),a		;2971   ; 0xC0E5
	ld a,c			;2974   ; C
	ld (0c0e4h),a		;2975   ; 0xC0E4
	ld a,(0c166h)		;2978   ; 0xC166
	or a			;297b   ; 0?
	ld a,066h		;297c   ; el sonido 0x66
	call nz,L_0257		;297e   ; si no: se pide
L_2981:
	ld a,(0c0e5h)		;2981
	ld b,a			;2984
ventanas_abren:		; B veces 0x29B7 mientras haya ventana activa; un cuadro y otra vuelta
	push bc			;2985   ; se guarda
	call L_29B7		;2986   ; 0x29B7
	call ventana_activa		;2989   ; activa?
	pop bc			;298c   ; BC
	ret z			;298d   ; no: vuelve
	djnz ventanas_abren		;298e   ; quedan
	call espera_cuadro_m		;2990   ; un cuadro
	jr L_2981		;2993   ; otra
ventana_activa:		; Z si la ventana 0xC0E4 (o ninguna) esta parada: entrada de 0xC120 + (n - 1) * 16
	ld a,(0c0e4h)		;2995   ; cual
	or a			;2998
	jr z,L_29A7		;2999
	dec a			;299b   ; - 1
	add a,a			;299c
	call por_8		;299d   ; * 16
	ld de,0c120h		;29a0   ; desde 0xC120
	add hl,de			;29a3
	ld a,(hl)			;29a4   ; su estado
	or a			;29a5
	ret			;29a6
L_29A7:
	ld hl,0c120h		;29a7
	ld b,003h		;29aa
	ld de,00010h		;29ac
	xor a			;29af
todas_iguales:		; Z si (HL) es A en las B entradas (DE de largo)
	cp (hl)			;29b0   ; igual?
	ret nz			;29b1   ; no: vuelve
	add hl,de			;29b2   ; la siguiente
	djnz todas_iguales		;29b3   ; quedan
	xor a			;29b5   ; 0
	ret			;29b6   ; vuelve
L_29B7:
	ld ix,0c120h		;29b7
	ld b,003h		;29bb
ventanas_si_toca:		; B ventanas desde IX (16 bytes): un paso a cada una (0x29CA)
	push bc			;29bd   ; se guarda
	call ventana_si_toca		;29be   ; un paso
	ld bc,00010h		;29c1   ; 16
	add ix,bc		;29c4   ; la siguiente
	pop bc			;29c6   ; BC
	djnz ventanas_si_toca		;29c7   ; quedan
	ret			;29c9   ; vuelve
ventana_si_toca:		; Si la ventana IX existe y es la de 0xC0E4 (o 0xC0E4 es 0): un paso (0x29D8)
	ld a,(ix+000h)		;29ca   ; la ventana
	or a			;29cd   ; 0?
	ret z			;29ce   ; si: vuelve
	ld b,a			;29cf   ; B
	ld a,(0c0e4h)		;29d0   ; 0xC0E4
	or a			;29d3   ; 0?
	jr z,ventana_cuadro		;29d4   ; si: el paso
	cp b			;29d6   ; la misma?
	ret nz			;29d7   ; no: vuelve
ventana_cuadro:		; Un cuadro de la ventana IX segun su estado (+1): 1 abrir, mayor cerrar, 0 el marco
	ld a,(ix+001h)		;29d8   ; el estado
	dec a			;29db
	jr z,ventana_linea		;29dc
	jp p,ventana_cierra		;29de
	ld h,(ix+007h)		;29e1   ; la esquina
	ld l,(ix+006h)		;29e4
	ld d,(ix+009h)		;29e7
	ld e,(ix+008h)		;29ea
	ld c,(ix+003h)		;29ed   ; el color
	ld a,(ix+004h)		;29f0   ; la pagina
	call marco_nucleo		;29f3   ; el marco
	ld a,(ix+008h)		;29f6
	srl a		;29f9
	add a,(ix+00ah)		;29fb
	ld (ix+00ch),a		;29fe
	ld a,(ix+009h)		;2a01
	or a			;2a04
	jr nz,L_2A0B		;2a05
	ld a,080h		;2a07
	jr L_2A0D		;2a09
L_2A0B:
	srl a		;2a0b
L_2A0D:
	ld (ix+002h),a		;2a0d
	ld b,002h		;2a10
	jr nc,L_2A15		;2a12
	inc b			;2a14
L_2A15:
	ld (ix+00eh),b		;2a15
	add a,(ix+00bh)		;2a18
	dec a			;2a1b
	ld (ix+00dh),a		;2a1c
	jr L_2A6A		;2a1f

; ----------------------------------------------------------------------
; =====  Ventanas que se abren y se cierran con lineas (IX: la ventana)  =====
; ----------------------------------------------------------------------
ventana_linea:		; Una linea mas de la ventana IX (+0C/+0D la esquina, +0E el ancho, +05 la pagina): la pinta y la ventana crece 2 puntos; al acabar los pasos (+02), el marco
	ld h,(ix+00dh)		;2a21   ; la y
	ld l,(ix+00ch)		;2a24   ; la x
	ld b,(ix+00eh)		;2a27   ; el ancho
	ld a,(ix+003h)		;2a2a   ; el color
	and 00fh		;2a2d   ; el color
	ld c,a			;2a2f   ; C = color
	ld a,(ix+005h)		;2a30   ; la pagina
	call linea_h_pagina_nucleo		;2a33   ; la linea
	dec (ix+00dh)		;2a36   ; una linea mas arriba
	inc (ix+00eh)		;2a39   ; 2 puntos mas ancha
	inc (ix+00eh)		;2a3c   ; dos mas de ancho
	dec (ix+002h)		;2a3f   ; un paso menos
	ret nz			;2a42   ; quedan pasos
	ld a,(ix+008h)		;2a43   ; el alto / 2
	srl a		;2a46   ; la mitad del ancho
	push af			;2a48   ; y su acarreo
	ld c,a			;2a49   ; C = la mitad
	add a,(ix+00ah)		;2a4a   ; + x...
	dec a			;2a4d   ; ...- 1
	ld d,a			;2a4e   ; D = el centro en x
	ld a,c			;2a4f
	add a,(ix+006h)		;2a50   ; + y...
	dec a			;2a53   ; ...- 1
	ld e,a			;2a54   ; E = el centro en y
	ld l,001h		;2a55   ; L = 1
	pop af			;2a57   ; el acarreo: ancho impar
	jr nc,L_2A5E		;2a58   ; par
	inc c			;2a5a   ; impar: un punto mas
	inc d			;2a5b
	inc e			;2a5c
	dec l			;2a5d
L_2A5E:
	ld (ix+00ch),d		;2a5e
	ld (ix+00fh),e		;2a61
	ld (ix+002h),c		;2a64
	ld (ix+00eh),l		;2a67
L_2A6A:
	inc (ix+001h)		;2a6a
	ret			;2a6d
ventana_cierra:		; Un paso de cerrar la ventana IX: copia dos lineas de fondo encima y la ventana mengua (+0C, +0F, +0E)
	ld h,(ix+007h)		;2a6e   ; la x
	ld l,(ix+00fh)		;2a71   ; la y
	ld d,(ix+00bh)		;2a74   ; la x del destino
	ld e,(ix+00ch)		;2a77   ; la y del destino
	push hl			;2a7a   ; se guardan
	push de			;2a7b
	call L_2AB2		;2a7c   ; una linea de fondo
	pop de			;2a7f
	pop hl			;2a80
	ld b,(ix+00eh)		;2a81   ; el ancho
	ld a,l			;2a84   ; la y...
	add a,b			;2a85
	ld l,a			;2a86   ; ...+ el alto
	ld a,e			;2a87   ; la y del destino...
	add a,b			;2a88
	ld e,a			;2a89   ; ...+ el alto
	call L_2AB2		;2a8a   ; la otra
	dec (ix+002h)		;2a8d   ; un paso menos
	jp z,L_2BEF		;2a90   ; acabo
	ld l,(ix+00ch)		;2a93   ; la fila de arriba...
	dec l			;2a96   ; ...menos 1
	call ventana_linea_b		;2a97   ; se borra
	ld a,(ix+00ch)		;2a9a   ; la fila de abajo...
	add a,(ix+00eh)		;2a9d
	inc a			;2aa0
	ld l,a			;2aa1   ; ...mas 1
	call ventana_linea_b		;2aa2   ; se borra
	dec (ix+00fh)		;2aa5   ; una linea menos
	dec (ix+00ch)		;2aa8   ; un punto mas arriba
	inc (ix+00eh)		;2aab   ; 2 puntos mas
	inc (ix+00eh)		;2aae   ; dos mas de alto
	ret			;2ab1   ; queda otro paso
L_2AB2:
	ld b,(ix+009h)		;2ab2
	ld c,001h		;2ab5
	call paginas_ventana		;2ab7
	call copia_lmmm_nucleo		;2aba
	ret			;2abd
ventana_linea_b:		; La linea de la ventana IX: x +0B, largo +9, color (bits 0-3 de +3), pagina +5 (0x0E27)
	ld h,(ix+00bh)		;2abe   ; x
	ld b,(ix+009h)		;2ac1   ; el largo
	ld a,(ix+003h)		;2ac4   ; +3
	and 00fh		;2ac7   ; el color
	ld c,a			;2ac9   ; C
	ld a,(ix+005h)		;2aca   ; la pagina
	call linea_h_pagina_nucleo		;2acd   ; la linea
	ret			;2ad0   ; vuelve
paginas_ventana:		; A = las paginas de la ventana IX (+04 fuente, +05 destino) en los bits 7-4
	ld a,(ix+004h)		;2ad1   ; fuente
	rlca			;2ad4
	rlca			;2ad5
	or (ix+005h)		;2ad6   ; y destino
	rlca			;2ad9
	rlca			;2ada
	rlca			;2adb
	rlca			;2adc
	and 0f0h		;2add
	ret			;2adf

; ----------------------------------------------------------------------
; DATOS sin_trazar_2AE0: 11 bytes de codigo que el trazado no alcanza: push
;   af; xor a; jr $+5; push af; ld a,001h; ld (0c166h),a
;   0x2ae0..0x2aeb  (11 bytes)
DATA_sin_trazar_2AE0:
	defb 0f5h,0afh,018h,003h,0f5h,03eh,001h,032h,066h,0c1h,0f1h	; 2ae0  .....>.2f..

; ======================================================================
; CODIGO 0x2aeb..0x2cd4  (489 bytes)
; ======================================================================


ventana_cierra_pon:		; 0xC0E5 = A, 0xC0E4 = C; con 0xC166 el sonido 0x67; 0xC166 = 0
	ld (0c0e5h),a		;2aeb   ; 0xC0E5
	ld a,c			;2aee   ; C
	ld (0c0e4h),a		;2aef   ; 0xC0E4
	ld a,(0c166h)		;2af2   ; 0xC166
	or a			;2af5   ; 0?
	ld a,067h		;2af6   ; el sonido 0x67
	call nz,L_0257		;2af8   ; si no: se pide
	xor a			;2afb   ; 0
	ld (0c166h),a		;2afc   ; 0xC166
L_2AFF:
	ld a,(0c0e5h)		;2aff
	ld b,a			;2b02
ventanas_cierran:		; B veces 0x2B13 mientras haya ventana activa; un cuadro y otra vuelta
	push bc			;2b03   ; se guarda
	call L_2B13		;2b04   ; 0x2B13
	call ventana_activa		;2b07   ; activa?
	pop bc			;2b0a   ; BC
	ret z			;2b0b   ; no: vuelve
	djnz ventanas_cierran		;2b0c   ; quedan
	call espera_cuadro_m		;2b0e   ; un cuadro
	jr L_2AFF		;2b11   ; otra
L_2B13:
	ld ix,0c120h		;2b13
	ld b,003h		;2b17
ventanas_abre_si:		; B ventanas desde IX: se abren un paso (0x2B26)
	push bc			;2b19   ; se guarda
	call ventana_abre_si		;2b1a   ; un paso
	ld bc,00010h		;2b1d   ; 16
	add ix,bc		;2b20   ; la siguiente
	pop bc			;2b22   ; BC
	djnz ventanas_abre_si		;2b23   ; quedan
	ret			;2b25   ; vuelve
ventana_abre_si:		; Si la ventana IX existe y es la de 0xC0E4 (o 0xC0E4 es 0): se abre un paso
	ld a,(ix+000h)		;2b26   ; la ventana
	or a			;2b29   ; 0?
	ret z			;2b2a   ; si: vuelve
	ld b,a			;2b2b   ; B
	ld a,(0c0e4h)		;2b2c   ; 0xC0E4
	or a			;2b2f   ; 0?
	jr z,ventana_abre		;2b30   ; si
	cp b			;2b32   ; la misma?
	ret nz			;2b33   ; no: vuelve
ventana_abre:		; Empieza a abrir la ventana IX desde su centro
	ld a,(ix+001h)		;2b34   ; el estado
	dec a			;2b37
	jr z,ventana_abre_paso		;2b38
	jp p,ventana_cierra_paso		;2b3a
	ld a,(ix+006h)		;2b3d   ; la x
	ld (ix+00ch),a		;2b40
	add a,(ix+008h)		;2b43   ; + el ancho
	dec a			;2b46
	ld (ix+00dh),a		;2b47
	ld a,(ix+00ah)		;2b4a   ; la y
	ld (ix+00eh),a		;2b4d
	add a,(ix+008h)		;2b50   ; + el alto
	dec a			;2b53
	ld (ix+00fh),a		;2b54
	ld a,(ix+008h)		;2b57   ; el ancho / 2
	srl a		;2b5a
	jr c,L_2B5F		;2b5c
	dec a			;2b5e
L_2B5F:
	ld (ix+002h),a		;2b5f
	jp L_2A6A		;2b62
ventana_abre_paso:		; Un paso de abrir la ventana IX: copia las cuatro lineas del borde y crece en las dos direcciones
	ld l,(ix+00ch)		;2b65   ; arriba
	ld e,(ix+00eh)		;2b68
	call ventana_columna		;2b6b
	ld l,(ix+00dh)		;2b6e   ; abajo
	ld e,(ix+00fh)		;2b71
	call ventana_columna		;2b74
	ld l,(ix+00eh)		;2b77   ; izquierda
	inc l			;2b7a
	call ventana_linea_c		;2b7b
	ld l,(ix+00fh)		;2b7e   ; derecha
	dec l			;2b81
	call ventana_linea_c		;2b82
	inc (ix+00ch)		;2b85   ; crece
	inc (ix+00eh)		;2b88
	dec (ix+00dh)		;2b8b
	dec (ix+00fh)		;2b8e
	dec (ix+002h)		;2b91   ; un paso menos
	ret nz			;2b94
	bit 0,(ix+008h)		;2b95
	jr nz,ventana_finales		;2b99
	ld l,(ix+00dh)		;2b9b
	ld e,(ix+00fh)		;2b9e
	call ventana_columna		;2ba1
ventana_finales:		; +0D = +7 + +9 - 1 y +0F = +0B + +9 - 1; con +9 = 0, 0x80
	ld a,(ix+007h)		;2ba4   ; +7...
	add a,(ix+009h)		;2ba7   ; ...+ +9...
	dec a			;2baa   ; ...- 1
	ld (ix+00dh),a		;2bab   ; +0D
	ld a,(ix+00bh)		;2bae   ; +0B...
	add a,(ix+009h)		;2bb1   ; ...+ +9...
	dec a			;2bb4   ; ...- 1
	ld (ix+00fh),a		;2bb5   ; +0F
	ld a,(ix+009h)		;2bb8   ; +9
	or a			;2bbb   ; 0?
	jr nz,L_2BC2		;2bbc   ; no
	ld a,080h		;2bbe   ; 0x80
	jr L_2BC7		;2bc0
L_2BC2:
	srl a		;2bc2
	jr nc,L_2BC7		;2bc4
	inc a			;2bc6
L_2BC7:
	ld (ix+002h),a		;2bc7
	jp L_2A6A		;2bca
ventana_cierra_paso:		; Un paso de cerrar: las dos lineas de los lados y la ventana se estrecha
	ld h,(ix+007h)		;2bcd   ; izquierda
	ld d,(ix+00bh)		;2bd0
	call ventana_punto		;2bd3
	ld h,(ix+00dh)		;2bd6   ; derecha
	ld d,(ix+00fh)		;2bd9
	call ventana_punto		;2bdc
	inc (ix+007h)		;2bdf   ; se estrecha
	inc (ix+00bh)		;2be2
	dec (ix+00dh)		;2be5
	dec (ix+00fh)		;2be8
	dec (ix+002h)		;2beb   ; un paso menos
	ret nz			;2bee
L_2BEF:
	ld (ix+000h),000h		;2bef
	ret			;2bf3
ventana_punto:		; Copia (LMMM) 1 x 1 de la ventana IX: y +0C a +0E
	ld l,(ix+00ch)		;2bf4   ; de y +0C
	ld e,(ix+00eh)		;2bf7   ; a y +0E
	ld bc,00101h		;2bfa   ; 1 x 1
	call paginas_ventana		;2bfd   ; las paginas
	call copia_lmmm_nucleo		;2c00   ; se copia
	ret			;2c03   ; vuelve
ventana_columna:		; Copia (LMMM) una columna de la ventana IX: x +7 a +0B, alto +9, 1 de ancho
	ld h,(ix+007h)		;2c04   ; de x +7
	ld d,(ix+00bh)		;2c07   ; a x +0B
	ld b,(ix+009h)		;2c0a   ; alto
	ld c,001h		;2c0d   ; ancho 1
	call paginas_ventana		;2c0f   ; las paginas
	call copia_lmmm_nucleo		;2c12   ; se copia
	ret			;2c15   ; vuelve
ventana_linea_c:		; Igual que 0x2ABE
	ld h,(ix+00bh)		;2c16   ; x
	ld b,(ix+009h)		;2c19   ; el largo
	ld a,(ix+003h)		;2c1c   ; +3
	and 00fh		;2c1f   ; el color
	ld c,a			;2c21   ; C
	ld a,(ix+005h)		;2c22   ; la pagina
	call linea_h_pagina_nucleo		;2c25   ; la linea
	ret			;2c28   ; vuelve
L_2C29:
	call L_2C54		;2c29
	call marcos_rombo		;2c2c
L_2C2F:
	call L_2C37		;2c2f
	ld a,(0c028h)		;2c32   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	jr L_2C3C		;2c35
L_2C37:
	ld a,(0c028h)		;2c37   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;2c3a
L_2C3C:
	ld (0c160h),a		;2c3c   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call L_2C4D		;2c3f
	call L_2C46		;2c42
	ret			;2c45
L_2C46:
	call pinta_ficha		;2c46
	call L_2751		;2c49
	ret			;2c4c
L_2C4D:
	call L_2D15		;2c4d
	call L_2CCE		;2c50
	ret			;2c53
L_2C54:
	ld d,000h		;2c54
	call L_2C5B		;2c56
	ld d,001h		;2c59
L_2C5B:
	ld hl,00000h		;2c5b   ; HL = el sitio (x, y) (rellena)
	ld bc,000d4h		;2c5e   ; BC = ancho x alto (rellena)
	xor a			;2c61   ; A = el byte de color (dos puntos) (rellena)
	jp rellena		;2c62
L_2C65:
	ld a,(0c028h)		;2c65   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;2c68
	jr L_2C72		;2c69
L_2C6B:
	ld d,000h		;2c6b
	call L_2C72		;2c6d
	ld d,001h		;2c70
L_2C72:
	ld hl,00808h		;2c72   ; HL = el sitio (x, y) (rellena)
	ld bc,0f090h		;2c75   ; BC = ancho x alto (rellena)
	xor a			;2c78   ; A = el byte de color (dos puntos) (rellena)
	jp rellena		;2c79
L_2C7C:
	ld hl,000a0h		;2c7c   ; HL = el sitio (x, y) (rellena)
	ld bc,00034h		;2c7f   ; BC = ancho x alto (rellena)
	xor a			;2c82   ; A = el byte de color (dos puntos) (rellena)
	jp rellena		;2c83
L_2C86:
	ld a,(0c028h)		;2c86   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;2c89
	ld d,a			;2c8b   ; D = la pagina (rellena)
	ld hl,000a2h		;2c8c   ; HL = el sitio (x, y) (rellena)
	ld bc,00032h		;2c8f   ; BC = ancho x alto (rellena)
	ld a,022h		;2c92   ; A = el byte de color (dos puntos) (rellena)
	jp rellena		;2c94
marcos_rombo:		; Cinco marcos concentricos (de 6 x 6 a 2 x 2) con colores 3, 2, 3, 1 y 3
	ld hl,00606h		;2c97   ; 6 x 6...
	ld de,0f494h		;2c9a   ; ...en (0x94, 0xF4)...
	ld c,003h		;2c9d   ; ...color 3
	call marco_dos		;2c9f
	ld hl,00505h		;2ca2   ; 5 x 5
	ld de,0f696h		;2ca5
	ld c,002h		;2ca8   ; color 2
	call marco_dos		;2caa
	ld hl,00404h		;2cad   ; 4 x 4
	ld de,0f898h		;2cb0
	ld c,003h		;2cb3
	call marco_dos		;2cb5
	ld hl,00303h		;2cb8   ; 3 x 3
	ld de,0fa9ah		;2cbb
	ld c,001h		;2cbe   ; color 1
	call marco_dos		;2cc0
	ld hl,00202h		;2cc3   ; 2 x 2
	ld de,0fc9ch		;2cc6
	ld c,003h		;2cc9
	jp marco_dos		;2ccb
L_2CCE:
	ld hl,02cd4h		;2cce
	jp L_2F50		;2cd1

; ----------------------------------------------------------------------
; DATOS textos_estado: Los rotulos de la pantalla de estado (0x2CCE) en la
;   letra del juego
;   0x2cd4..0x2d15  (65 bytes)
DATA_textos_estado:
	defb 0a8h,028h,0e4h,0e5h,0e6h,0e7h,001h,0a8h,08ch,0e8h,0e9h,001h,0a8h,0c0h,0ech,001h	; 2cd4  .(..............
	defb 0b7h,028h,0e8h,0eah,0ebh,0e7h,001h,0c6h,028h,0edh,0eeh,0efh,001h,0c6h,070h,0f0h	; 2ce4  .(......(.....p.
	defb 0e7h,0ebh,001h,0c6h,0b8h,0edh,0f1h,0f0h,001h,0ach,008h,0f3h,0f4h,0f5h,001h,0b4h	; 2cf4  ................
	defb 008h,0f6h,0f7h,0f8h,001h,0bch,008h,0f9h,0fah,0fbh,001h,0c4h,008h,0fch,0fdh,0feh	; 2d04  ................
	defb 000h	; 2d14

; ======================================================================
; CODIGO 0x2d15..0x2f36  (545 bytes)
; ======================================================================


L_2D15:
	ld hl,000a2h		;2d15
	ld bc,00032h		;2d18
	jp cifras_a		;2d1b

; ----------------------------------------------------------------------
; =====  La pantalla de estado: nivel, experiencia y lo que falta para el siguiente, de los cuatro  =====
; ----------------------------------------------------------------------
pinta_estado:		; Pinta en la pagina de ahora las cifras de la pantalla de estado: para cada cualidad (LIFE con su RANK 0xCE80, STR 0xCE84, DEF 0xCE87, SPD 0xCE8A), su valor por nivel, el nivel, la experiencia y la que pide el nivel siguiente
	ld a,(0c028h)		;2d1e   ; la pagina de ahora...
	ld (0c160h),a		;2d21   ; ...para las cifras
	call L_1074		;2d24   ; limpia
	ld a,(0ce81h)		;2d27   ; el nivel de antes
	call a_bcd		;2d2a   ; en decimal
	ld (0c0b9h),de		;2d2d   ; a 0xC0B9
	ld hl,0c0bah		;2d31   ; 2 cifras
	ld de,05020h		;2d34   ; en (0x20, 0x50)
	call L_2FD4		;2d37   ; escritas
	call vida_maxima		;2d3a   ; la vida maxima del RANK
	call a_bcd		;2d3d   ; en decimal
	ld (0c0b9h),de		;2d40   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2d44   ; 2 cifras
	ld de,05828h		;2d47   ; en (0x28, 0x58)
	call L_2FD4		;2d4a   ; escritas
	ld a,(0ce80h)		;2d4d   ; el nivel
	call a_bcd		;2d50   ; en decimal
	ld (0c0b9h),de		;2d53   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0b9h		;2d57   ; HL apunta a 0xC0B9 cifras (el numero en decimal que se escribe)
	ld de,05034h		;2d5a   ; en (0x34, 0x50)
	call L_2FCF		;2d5d   ; escritas
	ld de,(0ce82h)		;2d60   ; la experiencia (16 bits)
	call hl_a_bcd		;2d64   ; en decimal
	ld (0c0b9h),de		;2d67   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2d6b   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2d6f   ; 4 cifras
	ld de,05040h		;2d72   ; en (0x40, 0x50)
	call L_2FDE		;2d75   ; escritas
	ld a,(0ce80h)		;2d78   ; el nivel
	cp 040h		;2d7b   ; 64: el ultimo
	ld hl,00000h		;2d7d   ; 0 si es el ultimo
	call nz,exp_siguiente_vida		;2d80   ; la experiencia del nivel siguiente
	ex de,hl			;2d83   ; a HL
	call hl_a_bcd		;2d84   ; en decimal
	ld (0c0b9h),de		;2d87   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2d8b   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2d8f   ; 4 cifras
	ld de,05848h		;2d92   ; en (0x48, 0x58)
	call L_2FDE		;2d95   ; escritas
	call str_de_nivel		;2d98   ; STR por su nivel
	call a_bcd		;2d9b   ; en decimal
	ld (0c0b9h),de		;2d9e   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2da2   ; las 2 cifras bajas
	ld de,0505ch		;2da5   ; en (0x5C, 0x50)
	call L_2FD4		;2da8   ; escritas
	ld a,(0ce84h)		;2dab   ; su nivel
	call a_bcd		;2dae   ; en decimal
	ld (0c0b9h),de		;2db1   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2db5   ; las 2 cifras bajas
	ld de,05068h		;2db8   ; en (0x68, 0x50)
	call L_2FD4		;2dbb   ; escritas
	ld de,(0ce85h)		;2dbe   ; su experiencia
	call hl_a_bcd		;2dc2   ; en decimal
	ld (0c0b9h),de		;2dc5   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2dc9   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2dcd   ; las 4 cifras bajas
	ld de,05074h		;2dd0   ; en (0x74, 0x50)
	call L_2FDE		;2dd3   ; escritas
	ld a,(0ce84h)		;2dd6   ; su nivel
	cp 040h		;2dd9   ; 64: el ultimo nivel
	ld hl,00000h		;2ddb   ; 0 si es el ultimo
	call nz,exp_siguiente_str		;2dde   ; la experiencia del siguiente
	ex de,hl			;2de1   ; a HL
	call hl_a_bcd		;2de2   ; en decimal
	ld (0c0b9h),de		;2de5   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2de9   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2ded   ; las 4 cifras bajas
	ld de,0587ch		;2df0   ; en (0x7C, 0x58)
	call L_2FDE		;2df3   ; escritas
	call def_de_nivel		;2df6   ; DEF por su nivel
	call a_bcd		;2df9   ; en decimal
	ld (0c0b9h),de		;2dfc   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2e00   ; las 2 cifras bajas
	ld de,0a828h		;2e03   ; en (0x28, 0xA8)
	call L_2FD4		;2e06   ; escritas
	ld a,(0ce87h)		;2e09   ; su nivel
	call a_bcd		;2e0c   ; en decimal
	ld (0c0b9h),de		;2e0f   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2e13   ; las 2 cifras bajas
	ld de,0a834h		;2e16   ; en (0x34, 0xA8)
	call L_2FD4		;2e19   ; escritas
	ld de,(0ce88h)		;2e1c   ; su experiencia
	call hl_a_bcd		;2e20   ; en decimal
	ld (0c0b9h),de		;2e23   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2e27   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2e2b   ; las 4 cifras bajas
	ld de,0a840h		;2e2e   ; en (0x40, 0xA8)
	call L_2FDE		;2e31   ; escritas
	ld a,(0ce87h)		;2e34   ; A = 0xCE87 nivel_def (el nivel de DEF (la defensa))
	cp 040h		;2e37   ; 64: el ultimo nivel
	ld hl,00000h		;2e39   ; 0 si es el ultimo
	call nz,exp_siguiente_def		;2e3c   ; la del siguiente
	ex de,hl			;2e3f   ; a HL
	call hl_a_bcd		;2e40   ; en decimal
	ld (0c0b9h),de		;2e43   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2e47   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2e4b   ; las 4 cifras bajas
	ld de,0b048h		;2e4e   ; en (0x48, 0xB0)
	call L_2FDE		;2e51   ; escritas
	call spd_de_nivel		;2e54   ; SPD por su nivel
	call a_bcd		;2e57   ; en decimal
	ld (0c0b9h),de		;2e5a   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2e5e   ; las 2 cifras bajas
	ld de,0a85ch		;2e61   ; en (0x5C, 0xA8)
	call L_2FD4		;2e64   ; escritas
	ld a,(0ce8ah)		;2e67   ; su nivel
	call a_bcd		;2e6a   ; en decimal
	ld (0c0b9h),de		;2e6d   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2e71   ; las 2 cifras bajas
	ld de,0a868h		;2e74   ; en (0x68, 0xA8)
	call L_2FD4		;2e77   ; escritas
	ld de,(0ce8bh)		;2e7a   ; su experiencia
	call hl_a_bcd		;2e7e   ; en decimal
	ld (0c0b9h),de		;2e81   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2e85   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2e89   ; las 4 cifras bajas
	ld de,0a874h		;2e8c   ; en (0x74, 0xA8)
	call L_2FDE		;2e8f   ; escritas
	ld a,(0ce8ah)		;2e92   ; A = 0xCE8A nivel_spd (el nivel de SPD (la velocidad))
	cp 040h		;2e95   ; 64: el ultimo nivel
	ld hl,00000h		;2e97   ; 0 si es el ultimo
	call nz,exp_siguiente_spd		;2e9a   ; la del siguiente
	ex de,hl			;2e9d   ; a HL
	call hl_a_bcd		;2e9e   ; en decimal
	ld (0c0b9h),de		;2ea1   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld (0c0bbh),bc		;2ea5   ; 0xC0BB cifras+2 = BC (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2ea9   ; las 4 cifras bajas
	ld de,0b07ch		;2eac   ; en (0x7C, 0xB0)
	call L_2FDE		;2eaf   ; escritas
	ret			;2eb2   ; las cuatro fichas pintadas
pinta_ficha:		; La ficha del jugador: el nombre (0xDD11, o el de 0x2F36 si la bandera 0x111C esta puesta), el nivel, el dinero (0xCE8D) y los valores de las tablas
	call L_1074		;2eb3   ; limpia
	ld de,0111ch		;2eb6   ; la bandera 0x111C...
	call lee_variable		;2eb9
	or a			;2ebc
	ld hl,0dd11h		;2ebd   ; ...el nombre del jugador
	jr z,L_2EC5		;2ec0
	ld hl,02f36h		;2ec2   ; ...o el de 0x2F36
L_2EC5:
	ld de,04ca8h		;2ec5   ; en (0xA8, 0x4C)
	ld a,(0c160h)		;2ec8   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	call L_380F		;2ecb   ; el nombre
	ld a,(0ce80h)		;2ece   ; el nivel
	call a_bcd		;2ed1   ; en decimal
	ld a,e			;2ed4   ; una cifra
	ld (0c0b9h),a		;2ed5   ; 0xC0B9 cifras = A (el numero en decimal que se escribe)
	ld hl,0c0b9h		;2ed8   ; en (0xA8, 0xA0)
	ld de,0a0a8h		;2edb
	call L_2FCF		;2ede   ; escrita
	ld de,(0ce8dh)		;2ee1   ; el dinero (0xCE8D)
	call hl_a_bcd		;2ee5   ; en decimal
	ld (0c0b9h),de		;2ee8   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld a,c			;2eec
	ld (0c0bbh),a		;2eed   ; 0xC0BB cifras+2 = A (el numero en decimal que se escribe)
	ld hl,0c0bbh		;2ef0
	ld de,0cca8h		;2ef3   ; en (0xA8, 0xCC)
	call L_2FDE		;2ef6   ; escrito
	call L_2F3C		;2ef9   ; mas
	call str_de_nivel		;2efc   ; STR
	call a_bcd		;2eff
	ld (0c0b9h),de		;2f02   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2f06
	ld de,048c6h		;2f09
	call L_2FD4		;2f0c   ; escrito
	call def_de_nivel		;2f0f   ; DEF
	call a_bcd		;2f12
	ld (0c0b9h),de		;2f15   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2f19
	ld de,090c6h		;2f1c
	call L_2FD4		;2f1f
	call spd_de_nivel		;2f22
	call a_bcd		;2f25
	ld (0c0b9h),de		;2f28   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2f2c
	ld de,0d8c6h		;2f2f
	call L_2FD4		;2f32
	ret			;2f35

; ----------------------------------------------------------------------
; DATOS texto_2f36: 6 bytes de texto (0x2EC2)
;   0x2f36..0x2f3c  (6 bytes)
DATA_texto_2f36:
	defb 0b9h,0d2h,0e1h,0beh,0fch,0ffh	; 2f36

; ======================================================================
; CODIGO 0x2f3c..0x2f93  (87 bytes)
; ======================================================================


L_2F3C:
	ld a,(0ce81h)		;2f3c   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	call a_bcd		;2f3f
	ld (0c0b9h),de		;2f42   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;2f46
	ld de,0d8b7h		;2f49
	call L_2FD4		;2f4c
	ret			;2f4f
L_2F50:
	ld a,(0c160h)		;2f50   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	ld (0c161h),a		;2f53
L_2F56:
	call L_0A2E		;2f56
pinta_cifras:		; Pinta los caracteres de HL (0 fin; 1 otra cosa) con bloques de 8 x 8 (HMMM), 8 puntos cada uno
	ld a,(hl)			;2f59
	inc hl			;2f5a
	or a			;2f5b   ; 0: fin
	ret z			;2f5c
	cp 001h		;2f5d
	jr z,L_2F56		;2f5f
	push hl			;2f61
	push de			;2f62
	call cifra_sitio		;2f63   ; donde esta el bloque
	ld bc,00808h		;2f66   ; 8 x 8
	ld a,(0c161h)		;2f69   ; las paginas
	rlca			;2f6c
	rlca			;2f6d
	call copia_hmmm_nucleo		;2f6e
	pop de			;2f71
	ld hl,00800h		;2f72   ; 8 puntos mas
	add hl,de			;2f75
	ex de,hl			;2f76
	pop hl			;2f77
	jr pinta_cifras		;2f78
cifra_sitio:		; H = (A and 31) x 8 y L = (A and 0xE0) / 4 + 0xC0: el punto de la cifra A en la pagina de las cifras
	ld l,a			;2f7a   ; L = A
	and 01fh		;2f7b   ; bits 0-4
	add a,a			;2f7d   ; x 8
	add a,a			;2f7e
	add a,a			;2f7f
	ld h,a			;2f80   ; H
	ld a,l			;2f81   ; A
	and 0e0h		;2f82   ; bits 5-7
	rrca			;2f84   ; / 4
	rrca			;2f85
	add a,0c0h		;2f86   ; + 0xC0
	ld l,a			;2f88   ; L
	ret			;2f89   ; vuelve
cifras_a:		; 0x2FA5 y 0x2FAD
	push hl			;2f8a   ; se guardan
	push bc			;2f8b
	call L_2FA5		;2f8c   ; 0x2FA5
	pop de			;2f8f   ; se recuperan
	pop hl			;2f90
	jr $+34		;2f91   ; sigue

; ----------------------------------------------------------------------
; DATOS sin_trazar_2F93: 9 bytes de codigo que el trazado no alcanza: push hl;
;   push bc; call 02fb0h; pop de; pop hl; jr $+33
;   0x2f93..0x2f9c  (9 bytes)
DATA_sin_trazar_2F93:
	defb 0e5h,0c5h,0cdh,0b0h,02fh,0d1h,0e1h,018h,01fh	; 2f93  ..../....

; ======================================================================
; CODIGO 0x2f9c..0x2fc0  (36 bytes)
; ======================================================================


cifras_b:		; 0x2FAE y 0x2FBB
	push hl			;2f9c   ; se guardan
	push bc			;2f9d
	call L_2FAE		;2f9e   ; 0x2FAE
	pop de			;2fa1   ; se recuperan
	pop hl			;2fa2
	jr L_2FBB		;2fa3   ; sigue
L_2FA5:
	ld a,(0c160h)		;2fa5   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	ld d,a			;2fa8   ; D = la pagina (rellena)
	ld a,022h		;2fa9   ; A = el byte de color (dos puntos) (rellena)
	jp rellena		;2fab
L_2FAE:
	ld a,022h		;2fae
	jp hmmc_dos		;2fb0
L_2FB3:
	ld a,(0c160h)		;2fb3   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	ld c,003h		;2fb6
	jp marco_nucleo		;2fb8
L_2FBB:
	ld c,003h		;2fbb
	jp marco_dos		;2fbd

; ----------------------------------------------------------------------
; DATOS sin_trazar_2FC0: 5 bytes de codigo que el trazado no alcanza: ld
;   bc,00201h; jr $+35
;   0x2fc0..0x2fc5  (5 bytes)
DATA_sin_trazar_2FC0:
	defb 001h,001h,002h,018h,021h	; 2fc0

; ======================================================================
; CODIGO 0x2fc5..0x2fca  (5 bytes)
; ======================================================================


L_2FC5:
	ld bc,00301h		;2fc5
	jr $+30		;2fc8

; ----------------------------------------------------------------------
; DATOS sin_trazar_2FCA: 5 bytes de codigo que el trazado no alcanza: ld
;   bc,00601h; jr $+25
;   0x2fca..0x2fcf  (5 bytes)
DATA_sin_trazar_2FCA:
	defb 001h,001h,006h,018h,017h	; 2fca

; ======================================================================
; CODIGO 0x2fcf..0x2fd9  (10 bytes)
; ======================================================================


L_2FCF:
	ld bc,00200h		;2fcf
	jr $+20		;2fd2
L_2FD4:
	ld bc,00300h		;2fd4
	jr $+15		;2fd7

; ----------------------------------------------------------------------
; DATOS sin_trazar_2FD9: 5 bytes de codigo que el trazado no alcanza: ld
;   bc,00400h; jr $+10
;   0x2fd9..0x2fde  (5 bytes)
DATA_sin_trazar_2FD9:
	defb 001h,000h,004h,018h,008h	; 2fd9

; ======================================================================
; CODIGO 0x2fde..0x2fe3  (5 bytes)
; ======================================================================


L_2FDE:
	ld bc,00500h		;2fde
	jr $+5		;2fe1

; ----------------------------------------------------------------------
; DATOS sin_trazar_2FE3: 3 bytes de codigo que el trazado no alcanza: ld
;   bc,00600h
;   0x2fe3..0x2fe6  (3 bytes)
DATA_sin_trazar_2FE3:
	defb 001h,000h,006h	; 2fe3

; ======================================================================
; CODIGO 0x2fe6..0x331a  (820 bytes)
; ======================================================================


L_2FE6:
	ld a,c			;2fe6   ; C
	ld (0c162h),a		;2fe7   ; 0xC162
	srl b		;2fea   ; B / 2
	inc b			;2fec   ; + 1
	jr c,L_2FFA		;2fed   ; impar
	dec b			;2fef   ; - 1
L_2FF0:
	ld a,(hl)			;2ff0   ; el byte
	and 0f0h		;2ff1   ; el nibble alto...
	rrca			;2ff3   ; ...al bajo
	rrca			;2ff4
	rrca			;2ff5
	rrca			;2ff6
	call L_3004		;2ff7   ; la cifra
L_2FFA:
	ld a,(hl)			;2ffa
	and 00fh		;2ffb
	call L_3004		;2ffd
L_3000:
	dec hl			;3000
	djnz L_2FF0		;3001
	ret			;3003
L_3004:
	add a,050h		;3004   ; + 0x50
	call pinta_en		;3006   ; se pinta
	ld a,008h		;3009   ; 8
	add a,d			;300b   ; + D
	ld d,a			;300c   ; D
	ret			;300d   ; vuelve
pinta_en:		; Pinta A (0x3028) en la pagina de ahora o en las dos (0xC162)
	push bc			;300e   ; se guardan
	push hl			;300f
	push de			;3010
	ld c,a			;3011   ; C
	ld a,(0c162h)		;3012   ; 0xC162
	and a			;3015   ; 0?
	ld a,(0c160h)		;3016   ; la pagina
	jr z,L_3021		;3019   ; si
	xor a			;301b   ; la 0
	call letra_c2		;301c   ; 0x3028
	ld a,001h		;301f   ; la 1
L_3021:
	call letra_c2		;3021
	pop de			;3024
	pop hl			;3025
	pop bc			;3026
	ret			;3027
letra_c2:		; La letra C con la fuente 1 en la pagina A, color 2
	push bc			;3028   ; se guardan
	push de			;3029
	ld b,a			;302a   ; B = la pagina
	ld a,c			;302b   ; la letra
	ld c,002h		;302c   ; color 2
	call letra_fuente_1_nucleo		;302e   ; se pinta
	pop de			;3031   ; se recuperan
	pop bc			;3032
	ret			;3033   ; vuelve
L_3034:
	ld hl,0c343h		;3034   ; HL apunta a 0xC343 copia_paleta_m (copia de la paleta (16 colores x 2 bytes))
	ld a,001h		;3037
fundido_pon:		; Si no hay fundido (0xC219 = 0): 0xC219 = A y 8 pasos del fundido de la paleta HL (aplica_fundido, del 0 al 7)
	ld b,a			;3039   ; B
	ld a,(0c219h)		;303a   ; 0xC219
	and a			;303d   ; 0?
	ret nz			;303e   ; no: vuelve
	ld a,b			;303f   ; A
	ld (0c219h),a		;3040   ; 0xC219
	xor a			;3043   ; 0
L_3044:
	push af			;3044
	push hl			;3045
	call aplica_fundido_nucleo		;3046
	pop hl			;3049
	pop af			;304a
	inc a			;304b
	cp 008h		;304c   ; 8 pasos
	jr c,L_3044		;304e
	ret			;3050
fundido_quita:		; Con fundido (0xC219): 8 pasos de vuelta a la copia de la paleta 0xC343 (del 7 al 0) y 0xC219 = 0
	ld hl,0c343h		;3051   ; HL apunta a 0xC343 copia_paleta_m (copia de la paleta (16 colores x 2 bytes))
L_3054:
	ld a,(0c219h)		;3054
	and a			;3057
	ret z			;3058
	xor a			;3059
fundido_salida_m:		; 8 pasos del fundido a la copia de la paleta (aplica_fundido), del 7 al 0
	push af			;305a   ; se guardan
	push hl			;305b
	sub 007h		;305c   ; paso 7 - n: cada vez menos
	neg		;305e
	call aplica_fundido_nucleo		;3060   ; aplica
	pop hl			;3063
	pop af			;3064
	inc a			;3065   ; el siguiente
	cp 008h		;3066   ; 8 pasos
	jr c,fundido_salida_m		;3068
	ld hl,0c219h		;306a   ; sin fundido
	ld (hl),000h		;306d
	ret			;306f
aplica_fundido_nucleo:		; Copia los 32 bytes de la paleta HL a 0xD680, aplica el paso A a cada componente y la pone
	ld de,0d680h		;3070   ; DE apunta a 0xD680 disco_pedido_m (el disco que se pide)
	ld bc,00020h		;3073
	ldir		;3076
	ld d,a			;3078   ; D = el paso
	ld hl,0d680h		;3079   ; HL apunta a 0xD680 disco_pedido_m (el disco que se pide)
	ld b,020h		;307c
fundido_byte_nucleo:		; Aplica el paso D a los dos nibbles del byte (HL)
	ld a,(hl)			;307e   ; el nibble alto...
	rra			;307f
	rra			;3080
	rra			;3081
	rra			;3082
	call fundido_nibble_nucleo		;3083   ; ...con el paso
	add a,a			;3086   ; otra vez arriba
	add a,a			;3087
	add a,a			;3088
	add a,a			;3089
	ld c,a			;308a
	ld a,(hl)			;308b   ; el nibble bajo...
	call fundido_nibble_nucleo		;308c   ; ...con el paso
	or c			;308f   ; los dos juntos
	ld (hl),a			;3090
	inc hl			;3091
	djnz fundido_byte_nucleo		;3092
	ld hl,0d680h		;3094   ; HL apunta a 0xD680 disco_pedido_m (el disco que se pide)
	call paleta_16_nucleo		;3097
	jp espera_cuadro_m		;309a
fundido_nibble_nucleo:		; 0xC219 = 1: A - D (no baja de 0); 2: A + D (no pasa de 7)
	ex af,af'			;309d
	ld e,007h		;309e   ; 7: el maximo de una componente
	ld a,(0c219h)		;30a0
	dec a			;30a3
	jr nz,L_30AC		;30a4
	ex af,af'			;30a6
	and e			;30a7
	sub d			;30a8   ; restar
	ret nc			;30a9
	xor a			;30aa
	ret			;30ab
L_30AC:
	ex af,af'			;30ac
	and e			;30ad
	add a,d			;30ae   ; sumar
	cp e			;30af
	ret c			;30b0
	ld a,e			;30b1
	ret			;30b2
grupo_da29:		; Con 0xC26E: carga el grupo 0xDA29
	ld a,(0c26eh)		;30b3   ; 0xC26E
	and a			;30b6   ; 0?
	ret z			;30b7   ; si: vuelve
	ld hl,0da29h		;30b8   ; la lista
	call carga_grupo		;30bb   ; se carga
	jp ret_suelto_nucleo		;30be   ; vuelve
copia_columnas:		; Si toca (0xC26E): dos copias YMMM (0x50 a 0x3000 de la pagina 0x0F y 0x78 a 0x0830 de la 0x0E)
	ld a,(0c26eh)		;30c1   ; 0xC26E
	and a			;30c4   ; 0?
	ret z			;30c5   ; si: vuelve
	ld hl,00050h		;30c6   ; desde 0x50
	ld de,l3000h		;30c9   ; a 0x3000
	ld a,00fh		;30cc   ; 0x0F
	call copia_ymmm		;30ce   ; YMMM
	ld hl,00078h		;30d1   ; desde 0x78
	ld de,00830h		;30d4   ; a 0x0830
	ld a,00eh		;30d7   ; 0x0E
	jp copia_ymmm		;30d9   ; YMMM
grupo_da2e:		; Con 0xC26E: 0x0937, carga el grupo 0xDA2E y 0xC26E = 0
	ld a,(0c26eh)		;30dc   ; 0xC26E
	and a			;30df   ; 0?
	ret z			;30e0   ; si: vuelve
	call L_0937		;30e1   ; 0x0937
	ld hl,0da2eh		;30e4   ; la lista
	call carga_grupo		;30e7   ; se carga
	xor a			;30ea   ; 0
	ld (0c26eh),a		;30eb   ; 0xC26E
	ret			;30ee   ; vuelve
fundido_1:		; El fundido 1 de la paleta de la sala (0x3039 con 0xC343)
	ld a,001h		;30ef
	jr L_30F5		;30f1
fundido_2:		; El fundido 2 de la paleta de la sala
	ld a,002h		;30f3
L_30F5:
	ld hl,0c343h		;30f5   ; HL apunta a 0xC343 copia_paleta_m (copia de la paleta (16 colores x 2 bytes))
	jp fundido_pon		;30f8
L_30FB:
	jp fundido_quita		;30fb
L_30FE:
	ld a,(0c090h)		;30fe
	ld (0c207h),a		;3101
	ret			;3104
L_3105:
	ld a,(0c090h)		;3105
	jp 08033h		;3108   ; -> partida L_8033
L_310B:
	ld a,(0c090h)		;310b
	jp 08030h		;310e   ; -> partida L_8030
L_3111:
	ld a,(0c090h)		;3111
	jp 0805dh		;3114   ; -> partida L_805D
L_3117:
	ld a,(0c090h)		;3117
L_311A:
	and a			;311a   ; 0?
	ret z			;311b   ; si: vuelve
	ld b,a			;311c   ; B
	ld a,(0c1b9h)		;311d   ; 0xC1B9
	and a			;3120   ; 0?
	ld a,b			;3121   ; A
	call nz,L_3128		;3122   ; no: 0x3128
	ld (0c1b9h),a		;3125   ; 0xC1B9
L_3128:
	push af			;3128
mapa_cambia_espera:		; La pantalla (partida 0x8012) y pintar hasta que 0xC1B9 sea 0
	call 08012h		;3129   ; -> partida L_8012 | la pantalla
	call pinta_cuadro		;312c   ; pinta
	ld a,(0c1b9h)		;312f   ; 0xC1B9
	and a			;3132   ; 0?
	jr nz,mapa_cambia_espera		;3133   ; no: otra
	pop af			;3135   ; A
	ret			;3136   ; vuelve
L_3137:
	ld a,(0c090h)		;3137
L_313A:
	and a			;313a
	ret z			;313b
	ld (0c1b9h),a		;313c
L_313F:
	call 08015h		;313f   ; -> partida L_8015
	ld a,(0c1b9h)		;3142
	and a			;3145
	jr nz,L_313F		;3146
	ret			;3148
cambio_quieto:		; 0xC1CF = 1 mientras 0x3117 y luego 0
	ld a,001h		;3149   ; 1
	ld (0c1cfh),a		;314b   ; 0xC1CF
	call L_3117		;314e   ; 0x3117
	xor a			;3151   ; 0
	ld (0c1cfh),a		;3152   ; 0xC1CF
	ret			;3155   ; vuelve
L_3156:
	ld a,(0c090h)		;3156
	ld (0c1b9h),a		;3159
	ret			;315c
guion_pendientes:		; 0x311A con 0xC311 (y a 0), 0x316C y 0x3178
	ld a,(0c311h)		;315d   ; 0xC311
	call L_311A		;3160   ; 0x311A
	xor a			;3163   ; 0
	ld (0c311h),a		;3164   ; 0xC311
	call c312_hace		;3167   ; 0x316C
	jr c313_hace		;316a   ; 0x3178
c312_hace:		; Con 0xC312: a 0 y 0x31E3 con 0xC312 - 1
	ld hl,0c312h		;316c   ; 0xC312
	ld a,(hl)			;316f   ; A
	and a			;3170   ; 0?
	ret z			;3171   ; si: vuelve
	ld (hl),000h		;3172   ; a 0
	dec a			;3174   ; - 1
	jp L_31E3		;3175   ; 0x31E3
c313_hace:		; Con 0xC313: 0xC313 y 0xC314 a 0 y 0x31AA con 0xC313 - 1
	ld hl,0c313h		;3178   ; 0xC313
	ld a,(hl)			;317b   ; A
	and a			;317c   ; 0?
	ret z			;317d   ; si: vuelve
	ld (hl),000h		;317e   ; a 0
	ld hl,0c314h		;3180   ; 0xC314
	ld (hl),000h		;3183   ; a 0
	dec a			;3185   ; - 1
	call L_31AA		;3186   ; 0x31AA
c313_espera:		; Mientras 0xC313 no sea 1: con 0xC314, 0x31A1
	ld hl,0c313h		;3189   ; 0xC313
	ld a,(hl)			;318c   ; A
	dec a			;318d   ; 1?
	jr z,L_319A		;318e   ; si
	ld hl,0c314h		;3190   ; 0xC314
	ld a,(hl)			;3193   ; A
	and a			;3194   ; 0?
	call nz,L_31A1		;3195   ; no: 0x31A1
	jr c313_espera		;3198   ; otra
L_319A:
	ld (hl),a			;319a
	ld hl,0c314h		;319b
	ld (hl),a			;319e
	jr L_31AA		;319f
L_31A1:
	ld (hl),000h		;31a1
	dec a			;31a3
L_31A4:
	jp 08024h		;31a4   ; -> partida L_8024
L_31A7:
	ld a,(0c090h)		;31a7
L_31AA:
	jp 08021h		;31aa   ; -> partida L_8021
L_31AD:
	ld a,(0c090h)		;31ad
	jp L_31A4		;31b0
L_31B3:
	ld hl,0c090h		;31b3
	ld b,(hl)			;31b6
	inc hl			;31b7
	inc hl			;31b8
L_31B9:
	call busca_en_lista		;31b9
	ret nc			;31bc
	call L_31D1		;31bd
	jr L_31B9		;31c0
busca_en_lista:		; Si la entrada HL no es 0xFF, llama a la partida (0x8024) con su dato y acarreo
	ld a,(hl)			;31c2   ; 0xFF: fin
	cp 0ffh		;31c3
	ret z			;31c5
	inc hl			;31c6   ; el dato
	inc hl			;31c7
	push hl			;31c8
	push bc			;31c9
	call 08024h		;31ca   ; -> partida L_8024 | la partida
	pop bc			;31cd
	pop hl			;31ce
	scf			;31cf
	ret			;31d0
L_31D1:
	xor a			;31d1
	cp b			;31d2
	jr nz,L_31D6		;31d3
	inc b			;31d5
L_31D6:
	push hl			;31d6
	push bc			;31d7
L_31D8:
	call espera_cuadro_m		;31d8
	djnz L_31D8		;31db
	pop bc			;31dd
	pop hl			;31de
	ret			;31df
L_31E0:
	ld a,(0c090h)		;31e0
L_31E3:
	jp 0801eh		;31e3   ; -> partida L_801E
cada_cuadro_juego:		; La musica de la sala, el sonido de la zona (0x3207) y una cuenta (0xC214) que al acabar pide el sonido guardado en 0xC216
	call musica_sala		;31e6
	call sonido_zona		;31e9
	ld hl,(0c214h)		;31ec   ; la cuenta
	ld a,h			;31ef
	or l			;31f0
	ret z			;31f1
	dec hl			;31f2   ; una menos
	ld (0c214h),hl		;31f3
	ld a,h			;31f6
	or l			;31f7
	ret nz			;31f8
	ld hl,0c216h		;31f9   ; el sonido guardado
	ld a,(hl)			;31fc
	inc hl			;31fd
	ld c,(hl)			;31fe
	dec hl			;31ff
	and a			;3200
	ret z			;3201
	ld (hl),000h		;3202   ; una vez
	dec a			;3204
	jr L_322B		;3205
sonido_zona:		; Si el jugador esta en una zona de la sala (0xC1A7, de partida 0x8A63) y cambio de zona (0xC1F5 contra 0xC1AB), pide el sonido de la zona (0x322B)
	ld hl,0c1a7h		;3207   ; 0xC1A7: la zona + 1
	ld a,(hl)			;320a
	and a			;320b
	jr z,L_3277		;320c   ; ninguno
	ld b,a			;320e
	exx			;320f
	ld hl,(0c1f5h)		;3210   ; lo de antes
	ld de,(0c1abh)		;3213   ; lo de ahora
	and a			;3217
	sbc hl,de		;3218
	ret z			;321a   ; igual: nada
	ld (0c1f5h),de		;321b   ; el nuevo
	exx			;321f
	ld a,b			;3220
	dec a			;3221   ; el canal
	inc hl			;3222
	inc hl			;3223
	ld c,(hl)			;3224   ; el sonido
	call L_322B		;3225
	jr c,L_3277		;3228
	ret			;322a
L_322B:
	call L_11BD		;322b
	jr L_3260		;322e
musica_sala:		; Si toca (0xC1A5), la musica de la sala segun su tipo (actor 0x3350: tipos 3 y 4): si cambio (0xC1F7), pide su musica (+1B, +1C)
	ld hl,l3271h		;3230   ; la vuelta por defecto
	push hl			;3233
	ld a,(0c1a5h)		;3234   ; toca?
	and a			;3237
	ret z			;3238
	call actor		;3239   ; el actor
	ld a,(hl)			;323c   ; su tipo
	cp 007h		;323d   ; 7 o mas: nada
	ret nc			;323f
	cp 005h		;3240   ; 5-6: nada
	ret nc			;3242
	cp 003h		;3243   ; menos de 3: nada
	ret c			;3245
	pop de			;3246
	push hl			;3247
	pop ix		;3248   ; IX = el actor
	ld a,(ix+012h)		;324a   ; su musica
	ld hl,0c1f7h		;324d   ; la de ahora
	cp (hl)			;3250   ; la misma: nada
	ret z			;3251
	ld (hl),a			;3252   ; la nueva
	ld c,(ix+01ch)		;3253   ; el canal
	ld a,(ix+01bh)		;3256   ; el sonido
	cp 0ffh		;3259   ; 0xFF: ninguno
	ret z			;325b
	call L_322B		;325c
	ret			;325f
L_3260:
	ld de,0177dh		;3260   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call lee_variable		;3263
	and a			;3266
	ret z			;3267
	xor a			;3268   ; A = el valor (pon_variable)
	ld de,0177dh		;3269   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call pon_variable		;326c
	scf			;326f
	ret			;3270
L_3271:
	ld a,0feh		;3271
	ld (0c1f7h),a		;3273
	ret			;3276
L_3277:
	ld hl,0c0c0h		;3277
	ld (0c1f5h),hl		;327a
	ret			;327d
L_327E:
	ld hl,0c2a7h		;327e   ; 0xC2A7
	ld a,(hl)			;3281   ; A
	and a			;3282   ; 0?
	ret z			;3283   ; si: vuelve
	ld (hl),000h		;3284   ; a 0
	ld a,050h		;3286   ; el sonido 0x50
	ld c,001h		;3288   ; por el canal 1
	jp L_11BD		;328a   ; se pide
vuelve_pagina0:		; Sprites libres; si se ve la pagina 1, la copia a la 0 (YMMM) y vuelve a la 0
	call bloques_borra		;328d
	ld a,(0c028h)		;3290   ; la pagina
	and a			;3293
	ret z			;3294   ; la 0: nada
	ld hl,00000h		;3295
	ld de,09800h		;3298
	ld a,001h		;329b
	call copia_ymmm		;329d
	call L_0DC2		;32a0
	xor a			;32a3   ; la 0
	ld (0c028h),a		;32a4   ; 0xC028 pagina = A (la pagina que se ve (0 o 1))
	jp espera_cuadro_m		;32a7
L_32AA:
	ld hl,0c02ah		;32aa   ; 0xC02A
	ld a,(hl)			;32ad   ; A
	or a			;32ae   ; 0?
	ret nz			;32af   ; no: vuelve
	ld (hl),001h		;32b0   ; 1
	ld bc,0f090h		;32b2   ; 0xF090
	ld hl,00808h		;32b5   ; 8 x 8
L_32B8:
	ld d,h			;32b8
	ld e,l			;32b9
	ld a,(0c028h)		;32ba   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	or a			;32bd
	ld a,004h		;32be
	jr z,L_32C4		;32c0
	ld a,001h		;32c2
L_32C4:
	call copia_hmmm_nucleo		;32c4
	jp L_0DC2		;32c7
L_32CA:
	ld hl,000a0h		;32ca
	ld bc,00034h		;32cd
	jr L_32B8		;32d0
bloques_borra:		; Las tres tablas de bloques de la pantalla (0xB800, 0xBA40, 0xBC80: 32 x 18 cada una) a 0xFF y sus punteros: 0xC318 la que se hace, 0xC31A la de antes, 0xC31C la que hay en la pagina que se pinta ahora
	xor a			;32d2   ; 0
	ld (0c31eh),a		;32d3   ; 0xC31E bloques_turno = A (cual de las tres tablas toca (0-2))
	ld hl,0b800h		;32d6   ; 0xB800
	ld (0c318h),hl		;32d9   ; 0xC318 bloques_ahora = HL (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	ld hl,0bc80h		;32dc   ; 0xBC80
	ld (0c31ah),hl		;32df   ; 0xC31A bloques_antes = HL (la tabla de bloques del cuadro anterior)
	ld hl,0ba40h		;32e2   ; 0xBA40
	ld (0c31ch),hl		;32e5   ; 0xC31C bloques_pagina = HL (la tabla de bloques que hay pintada en la pagina que se pinta ahora (la de hace dos cuadros))
	ld hl,0b800h		;32e8   ; 0xB800...
	ld de,0b801h		;32eb
	ld bc,006bfh		;32ee   ; ...0x6C0 bytes...
	ld (hl),0ffh		;32f1   ; ...a 0xFF
	ldir		;32f3
	ret			;32f5
bloques_siguiente:		; 0xC31E + 1 (0, 1, 2) y rota las tablas de bloques (0x3300)
	ld hl,0c31eh		;32f6   ; HL apunta a 0xC31E bloques_turno (cual de las tres tablas toca (0-2))
	ld a,(hl)			;32f9
	inc a			;32fa
	cp 003h		;32fb
	jr c,bloques_turno		;32fd
	xor a			;32ff
bloques_turno:		; Rota los punteros de las tablas de bloques (0xC318 -> 0xC31A -> 0xC31C) y toma la siguiente segun 0xC31E (tabla 0x331A)
	ld (hl),a			;3300
	ld hl,(0c31ah)		;3301   ; HL = 0xC31A bloques_antes (la tabla de bloques del cuadro anterior)
	ld (0c31ch),hl		;3304   ; 0xC31C bloques_pagina = HL (la tabla de bloques que hay pintada en la pagina que se pinta ahora (la de hace dos cuadros))
	ld hl,(0c318h)		;3307   ; HL = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	ld (0c31ah),hl		;330a   ; 0xC31A bloques_antes = HL (la tabla de bloques del cuadro anterior)
	ld a,(0c31eh)		;330d   ; A = 0xC31E bloques_turno (cual de las tres tablas toca (0-2))
	ld hl,0331ah		;3310
	call palabra_de_tabla_m		;3313
	ld (0c318h),hl		;3316   ; 0xC318 bloques_ahora = HL (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	ret			;3319

; ----------------------------------------------------------------------
; DATOS tablas_bloques: Las tres tablas de bloques de la pantalla: 0xB800,
;   0xBA40, 0xBC80
;   0x331a..0x3320  (6 bytes)
DATA_331A:
	defw 0b800h,0ba40h,0bc80h	; 331a

; ======================================================================
; CODIGO 0x3320..0x333a  (26 bytes)
; ======================================================================


punto_a_bloque:		; HL (coordenadas de 8.8) a (x, y) de bloque: los bits de bloque de cada uno
	add hl,hl			;3320   ; x 8: H = fila x 8...
	add hl,hl			;3321
	add hl,hl			;3322
	ld a,l			;3323   ; L
	ld l,h			;3324   ; L = H
	ld h,a			;3325   ; H = L
	ld a,l			;3326   ; L
	add a,a			;3327   ; x 8
	add a,a			;3328
	add a,a			;3329
	ld l,a			;332a   ; L
	ret			;332b   ; vuelve
bloque_a_punto_m:		; HL = el punto del bloque A: x = (A y 0x1F) * 8, y = (A y 0xE0) / 4
	push af			;332c
	and 01fh		;332d   ; la columna
	add a,a			;332f
	add a,a			;3330
	add a,a			;3331
	ld h,a			;3332   ; H = x
	pop af			;3333
	and 0e0h		;3334   ; la fila
	rrca			;3336
	rrca			;3337
	ld l,a			;3338   ; L = y
	ret			;3339

; ----------------------------------------------------------------------
; DATOS sin_trazar_333A: 13 bytes de codigo que el trazado no alcanza: ld
;   hl,00000h; ld e,a; ld d,000h; ld a,b; and a; ret z
;   0x333a..0x3347  (13 bytes)
DATA_sin_trazar_333A:
	defb 021h,000h,000h,05fh,016h,000h,078h,0a7h,0c8h,019h,010h,0fdh,0c9h	; 333a  !.._..x......

; ======================================================================
; CODIGO 0x3347..0x33a9  (98 bytes)
; ======================================================================


L_3347:
	ld c,a			;3347
	ld a,b			;3348
	and a			;3349
	ret z			;334a
	xor a			;334b
L_334C:
	add a,c			;334c
	djnz L_334C		;334d
	ret			;334f
actor:		; HL = 0xC500 + A * 32: la entrada del actor A
	add a,a			;3350   ; * 16
	add a,a			;3351
	add a,a			;3352
	add a,a			;3353
	ld h,000h		;3354
	ld l,a			;3356
	add hl,hl			;3357   ; * 32
	ld de,0c500h		;3358   ; la tabla de actores
	add hl,de			;335b
	ret			;335c
L_335D:
	xor a			;335d
	ld (0dd1ah),a		;335e

; ----------------------------------------------------------------------
; =====  Partida nueva  =====
; ----------------------------------------------------------------------
partida_nueva:		; Los 16 bytes de 0x33A9 a 0xCE80 (niveles, experiencia, dinero de partida), el valor de la tabla del nivel, un numero al azar (0xCE8F), 0xC150-0xC158 a 0xFF, 0xC233 = 0x16, 0x17, 0x18 y tres variables: 0x20AA = 0xFF, 0x2050 = 0x40, 0x2051 = 0x50
	ld hl,033a9h		;3361   ; los valores de partida...
	ld de,0ce80h		;3364   ; ...a 0xCE80...
	ld bc,00010h		;3367   ; ...16 bytes
	ldir		;336a
	call vida_maxima		;336c   ; el valor de la tabla del nivel 1
	ld (0ce81h),a		;336f   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ld a,r		;3372   ; al azar...
	and 007h		;3374   ; ...0-7
	ld (0ce8fh),a		;3376   ; 0xCE8F dinero+2 = A (el dinero (16 bits y uno mas))
	ld hl,0c150h		;3379   ; 9 bytes...
	ld de,0c151h		;337c
	ld bc,00008h		;337f
	ld (hl),0ffh		;3382   ; ...a 0xFF
	ldir		;3384
	ld hl,0c233h		;3386   ; 0xC233
	ld (hl),016h		;3389
	inc hl			;338b
	ld (hl),017h		;338c
	inc hl			;338e
	ld (hl),018h		;338f
	ld a,0ffh		;3391   ; 0xFF
	ld de,020aah		;3393   ; a la variable 0x20AA
	call pon_variable		;3396
	ld de,02050h		;3399   ; la variable 0x2050...
	ld a,040h		;339c   ; ...= 0x40
	call pon_variable		;339e
	ld de,02051h		;33a1   ; la 0x2051...
	ld a,050h		;33a4   ; ...= 0x50
	jp pon_variable		;33a6

; ----------------------------------------------------------------------
; DATOS tabla_33a9: 16 bytes que usa 0x3361
;   0x33a9..0x33b9  (16 bytes)
DATA_tabla_33a9:
	defb 001h,010h,000h,000h,001h,000h,000h,001h,000h,000h,001h,000h,000h,000h,000h,000h	; 33a9  ................

; ======================================================================
; CODIGO 0x33b9..0x348d  (212 bytes)
; ======================================================================


L_33B9:
	call juego_ocupado		;33b9
	ret nz			;33bc
	ld a,(0c01ah)		;33bd   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	bit 7,a		;33c0
	jr nz,L_341D		;33c2
	bit 6,a		;33c4
	ret z			;33c6
	call L_344B		;33c7
	call c,0d003h		;33ca   ; -> partidas guardar o carga_d3 entrada_final
L_33CD:
	xor a			;33cd
	ld (0c26fh),a		;33ce
mira_disco_partidas:		; Lee la cabecera del disco (0x34A4) y si su numero (0xD71D) no es el de 0xDD10, aviso (sonido 0x65 la primera vez, 0x92 despues)
	call L_34A4		;33d1   ; lee el sector 0
	ld hl,0d71dh		;33d4   ; su numero
	ld a,(0dd10h)		;33d7   ; el que se espera
	cp (hl)			;33da
	jr z,L_3410		;33db   ; el mismo
	ld hl,0c26fh		;33dd   ; ya avisado?
	ld a,(hl)			;33e0
	ld (hl),001h		;33e1
	or a			;33e3
	ld a,065h		;33e4   ; 0x65...
	jr z,aviso_partidas		;33e6
	ld a,092h		;33e8   ; ...o 0x92
aviso_partidas:		; El sonido A, borra la ventana, el aviso del disco 0xDD10 y 60 cuadros
	call L_0257		;33ea   ; el sonido
	ld hl,00808h		;33ed   ; la ventana
	ld bc,0f090h		;33f0   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;33f3   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;33f6   ; D = la pagina (rellena)
	ld a,0ffh		;33f7   ; A = el byte de color (dos puntos) (rellena)
	call rellena		;33f9
	ld a,(0dd10h)		;33fc   ; el disco
	call aviso_letra		;33ff
	ld a,03ch		;3402   ; 60 cuadros
	call espera_n_m		;3404
L_3407:
	call lee_mandos_m		;3407
	and 030h		;340a
	jr z,L_3407		;340c
	jr mira_disco_partidas		;340e
L_3410:
	call bloques_borra		;3410
	call L_10E2		;3413
L_3416:
	ld hl,00000h		;3416
	ld (0c01ah),hl		;3419   ; 0xC01A recien_pulsado_m = HL (lo que se acaba de pulsar)
	ret			;341c
L_341D:
	call L_344B		;341d
	jr nc,L_33CD		;3420
	call 0d000h		;3422   ; -> partidas cargar o carga_d3 entrada_escena
	jr nc,L_33CD		;3425
	jr L_3416		;3427
juego_ocupado:		; NZ si el juego esta ocupado: 0xC502, 0xC329, 0xC1D4, 0xC1B8, la variable 0x2008 o la pausa
	ld a,(0c502h)		;3429   ; 0xC502
	or a			;342c
	ret nz			;342d
	ld hl,(0c329h)		;342e   ; 0xC329
	ld a,l			;3431
	or h			;3432
	ret nz			;3433
	ld a,(0c1d4h)		;3434   ; 0xC1D4
	or a			;3437
	ret nz			;3438
	ld a,(0c1b8h)		;3439   ; 0xC1B8
	or a			;343c
	ret nz			;343d
	ld de,02008h		;343e   ; la variable 0x2008
	call lee_variable		;3441
	or a			;3444
	ret nz			;3445
	ld a,(0c1a1h)		;3446   ; la pausa
	or a			;3449
	ret			;344a
L_344B:
	call L_10D3		;344b
	call L_025D		;344e
	call L_32AA		;3451
	call L_34A4		;3454
	ld a,(0d71dh)		;3457   ; A = 0xD71D dir_bufer+29 (una parte del directorio (o el sector 0) leida)
	jr z,L_345E		;345a
	ld a,030h		;345c
L_345E:
	cp 030h		;345e
	jr nz,L_3464		;3460
	ld a,031h		;3462
L_3464:
	ld (0dd10h),a		;3464
L_3467:
	call L_34A4		;3467
	jr nz,aviso_31		;346a
	ld a,(0d71dh)		;346c   ; A = 0xD71D dir_bufer+29 (una parte del directorio (o el sector 0) leida)
	sub 031h		;346f
	cp 003h		;3471
	jr c,$+28		;3473
aviso_31:		; El sonido 0x92, el aviso 0x31 y 60 cuadros
	ld a,092h		;3475   ; el sonido 0x92
	call L_0257		;3477   ; se pide
	ld a,031h		;347a   ; 0x31
	call aviso_letra		;347c   ; el aviso
	ld a,03ch		;347f   ; 60 cuadros
	call espera_n_m		;3481   ; espera
L_3484:
	call lee_mandos_m		;3484
	and 030h		;3487
	jr z,L_3484		;3489
	jr L_3467		;348b

; ----------------------------------------------------------------------
; DATOS sin_trazar_348D: 2 bytes de codigo que el trazado no alcanza: or a;
;   ret
;   0x348d..0x348f  (2 bytes)
DATA_sin_trazar_348D:
	defb 0b7h,0c9h	; 348d

; ======================================================================
; CODIGO 0x348f..0x3516  (135 bytes)
; ======================================================================


partidas_lee:		; El sonido 1 y lee los sectores 0x0B-0x0D en 0xD000 (las rutinas de las partidas) con 256 cuadros de espera
	ld a,001h		;348f   ; 1
	call L_0257		;3491   ; el sonido
	ld a,003h		;3494   ; 3 sectores
	ld bc,0000bh		;3496   ; desde el 0x0B
	ld de,0d000h		;3499   ; a 0xD000
	call lee_sin_int_m		;349c   ; se leen
	call espera_256		;349f   ; 256 cuadros
	scf			;34a2   ; acarreo
	ret			;34a3   ; vuelve
L_34A4:
	call L_34B1		;34a4
	ld hl,(0d701h)		;34a7   ; HL = 0xD701 dir_bufer+1 (una parte del directorio (o el sector 0) leida)
	ld de,00011h		;34aa
	or a			;34ad
	sbc hl,de		;34ae
	ret			;34b0
L_34B1:
	ld a,001h		;34b1
	call L_0257		;34b3
	ld a,001h		;34b6
	ld bc,00000h		;34b8
	ld de,0d700h		;34bb   ; DE apunta a 0xD700 dir_bufer (una parte del directorio (o el sector 0) leida)
	call lee_sin_int_m		;34be
	jp espera_256		;34c1

; ----------------------------------------------------------------------
; =====  Tablas por nivel: un fichero leido en 0xD700 (0x3589); 0xC000 de la direccion es 0xD700  =====
; ----------------------------------------------------------------------
vida_maxima:		; A = la vida maxima del RANK (tabla 0xD6FF + 0xCE80)
	ld a,(0ce80h)		;34c4   ; A = 0xCE80 rango (el RANK: el nivel de la vida (LIFE))
	ld hl,0bfffh		;34c7
byte_nivel:		; A = el byte A de la tabla HL (llevada a 0xD700)
	call tabla_a_d700		;34ca
	jp byte_de_tabla_m		;34cd
exp_rango_antes:		; HL = la experiencia que pedia el RANK de ahora (0 en el 1)
	ld a,(0ce80h)		;34d0   ; A = 0xCE80 rango (el RANK: el nivel de la vida (LIFE))
	dec a			;34d3
	jr nz,L_34DD		;34d4
	ld hl,00000h		;34d6
	ret			;34d9
exp_siguiente_vida:		; HL = la experiencia que pide el RANK siguiente (palabra de 0xD73F)
	ld a,(0ce80h)		;34da   ; A = 0xCE80 rango (el RANK: el nivel de la vida (LIFE))
L_34DD:
	ld hl,0c03fh		;34dd   ; HL = +0x3F de la tabla de niveles (sector 0x7E del disco 1, en 0xD700): la experiencia por RANK
palabra_nivel:		; HL = la palabra A de la tabla HL (llevada a 0xD700)
	call tabla_a_d700		;34e0
	jp palabra_de_tabla_m		;34e3
str_de_nivel:		; A = STR por su nivel (tabla 0xD7C2 + 0xCE84)
	ld a,(0ce84h)		;34e6   ; A = 0xCE84 nivel_str (el nivel de STR (la fuerza))
	ld hl,0c0c2h		;34e9   ; HL = +0xC2 de la tabla de niveles (sector 0x7E): STR por nivel
	jr byte_nivel		;34ec
exp_siguiente_str:		; La experiencia del nivel siguiente de STR
	ld a,(0ce84h)		;34ee   ; A = 0xCE84 nivel_str (el nivel de STR (la fuerza))
	ld hl,0c03fh		;34f1   ; HL = +0x3F de la tabla de niveles: la experiencia por nivel
	jr palabra_nivel		;34f4
def_de_nivel:		; A = DEF por su nivel (tabla 0xD803 + 0xCE87)
	ld a,(0ce87h)		;34f6   ; A = 0xCE87 nivel_def (el nivel de DEF (la defensa))
	ld hl,0c103h		;34f9   ; HL = +0x103 de la tabla de niveles (sector 0x7E): DEF por nivel
	jr byte_nivel		;34fc
exp_siguiente_def:		; La experiencia del nivel siguiente de DEF
	ld a,(0ce87h)		;34fe   ; A = 0xCE87 nivel_def (el nivel de DEF (la defensa))
	ld hl,0c03fh		;3501   ; HL = +0x3F de la tabla de niveles: la experiencia por nivel
	jr palabra_nivel		;3504
spd_de_nivel:		; A = SPD por su nivel (tabla 0xD844 + 0xCE8A)
	ld a,(0ce8ah)		;3506   ; A = 0xCE8A nivel_spd (el nivel de SPD (la velocidad))
	ld hl,0c144h		;3509   ; HL = +0x144 de la tabla de niveles (sector 0x7E): SPD por nivel
	jr byte_nivel		;350c
exp_siguiente_spd:		; La experiencia del nivel siguiente de SPD
	ld a,(0ce8ah)		;350e   ; A = 0xCE8A nivel_spd (el nivel de SPD (la velocidad))
	ld hl,0c03fh		;3511   ; HL = +0x3F de la tabla de niveles: la experiencia por nivel
	jr palabra_nivel		;3514

; ----------------------------------------------------------------------
; DATOS sin_trazar_3516: 5 bytes de codigo que el trazado no alcanza: ld
;   hl,0c186h; jr $-79
;   0x3516..0x351b  (5 bytes)
DATA_sin_trazar_3516:
	defb 021h,086h,0c1h,018h,0afh	; 3516

; ======================================================================
; CODIGO 0x351b..0x3553  (56 bytes)
; ======================================================================


tabla_a_d700:		; Lee el fichero de tablas (0x3589) y HL = HL + 0xD700 - 0xC000
	push af			;351b
	push bc			;351c
	push de			;351d
	push hl			;351e
	call L_3589		;351f   ; el fichero de tablas
	pop hl			;3522
	ld de,0d700h		;3523   ; + 0xD700
	add hl,de			;3526
	ld de,0c000h		;3527   ; - 0xC000
	or a			;352a
	sbc hl,de		;352b
	pop de			;352d
	pop bc			;352e
	pop af			;352f
	ret			;3530
entrada_c3a0:		; HL = 0xC3A0 + A * 8
	push de			;3531   ; se guarda
	call por_8		;3532   ; A x 8
	ld de,0c3a0h		;3535   ; 0xC3A0
	add hl,de			;3538   ; sumado
	pop de			;3539   ; DE
	ret			;353a   ; vuelve
L_353B:
	ld hl,0c000h		;353b
L_353E:
	call tabla_a_d700_b		;353e
	jp palabra_de_tabla_m		;3541
L_3544:
	ld hl,0c052h		;3544
	jr L_353E		;3547
L_3549:
	ld hl,0c0b0h		;3549
	jr L_353E		;354c
L_354E:
	ld hl,0c098h		;354e
	jr L_353E		;3551

; ----------------------------------------------------------------------
; DATOS sin_trazar_3553: 3 bytes de codigo que el trazado no alcanza: ld
;   hl,0c046h
;   0x3553..0x3556  (3 bytes)
DATA_sin_trazar_3553:
	defb 021h,046h,0c0h	; 3553

; ======================================================================
; CODIGO 0x3556..0x35df  (137 bytes)
; ======================================================================


L_3556:
	call tabla_a_d700_b		;3556
	jp byte_de_tabla_m		;3559
L_355C:
	ld hl,0c0f6h		;355c
	jr L_3556		;355f
L_3561:
	ld hl,0c102h		;3561   ; la tabla
	call tabla_a_d700_b		;3564   ; el byte
	or a			;3567   ; 0?
	ret z			;3568   ; si: vuelve
	ld b,a			;3569   ; B
	ld a,0ffh		;356a   ; 0xFF
L_356C:
	cp (hl)			;356c
	inc hl			;356d
	jr nz,L_356C		;356e
	djnz L_356C		;3570
	ret			;3572
tabla_a_d700_b:		; Lee el fichero de tablas (0x358E) y HL = HL + 0xD700 - 0xC000
	push af			;3573
	push bc			;3574
	push de			;3575
	push hl			;3576
	call L_358E		;3577   ; el fichero
	pop hl			;357a
	ld de,0d700h		;357b   ; DE apunta a 0xD700 dir_bufer (una parte del directorio (o el sector 0) leida)
	add hl,de			;357e   ; + 0xD700
	ld de,0c000h		;357f
	or a			;3582   ; - 0xC000
	sbc hl,de		;3583
	pop de			;3585
	pop bc			;3586
	pop af			;3587
	ret			;3588
L_3589:
	ld hl,0ea00h		;3589
	jr L_3591		;358c
L_358E:
	ld hl,06a00h		;358e
L_3591:
	xor a			;3591
	ld (0faf6h),a		;3592   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld de,0d700h		;3595   ; DE apunta a 0xD700 dir_bufer (una parte del directorio (o el sector 0) leida)
	ld bc,00200h		;3598
	jp vram_a_ram		;359b

; ----------------------------------------------------------------------
; =====  El bucle del juego: un estado por vuelta (0xC1A0, tabla de 0x35DF) y lo de cada cuadro  =====
; ----------------------------------------------------------------------
bucle_juego:		; Cada vuelta: el estado (0x35CF), espera 3 cuadros, la pantalla (0x36C2), 0x3919, 0x315D y lo de los estados de juego (0x35BC)
	call estado_juego		;359e   ; el estado
	call espera_3		;35a1   ; espera a que pasen 3 cuadros
	call pantalla_cuadro		;35a4   ; la pantalla
	call menu_pausa		;35a7
	call guion_pendientes		;35aa
	call estados_juego		;35ad
	jp bucle_juego		;35b0   ; otra vuelta
espera_3:		; Espera a que el contador 0xC014 llegue a 3
	ei			;35b3
	ld a,(0c014h)		;35b4   ; A = 0xC014 cuadros_m (cuadros desde la vuelta anterior)
	cp 003h		;35b7
	jr c,espera_3		;35b9
	ret			;35bb
estados_juego:		; Si no hay pausa (0xC1A1): estados 0-7, la partida (0x31E6); estado 11, 0x327E
	ld a,(0c1a1h)		;35bc   ; pausa?
	and a			;35bf
	ret nz			;35c0
	ld a,(0c1a0h)		;35c1   ; el estado
	cp 008h		;35c4   ; menos de 8: jugando
	jp c,cada_cuadro_juego		;35c6
	cp 00bh		;35c9   ; 11
	jp z,L_327E		;35cb
	ret			;35ce
estado_juego:		; 0xC014 y 0xC02A a 0, lee los mandos y salta segun el estado (0xC1A0, 12 estados)
	xor a			;35cf   ; 0
	ld (0c014h),a		;35d0   ; el contador de cuadros a 0
	ld (0c02ah),a		;35d3
	call lee_mandos_m		;35d6   ; los mandos
	ld a,(0c1a0h)		;35d9   ; el estado
	call salta_tabla_m		;35dc

; ----------------------------------------------------------------------
; DATOS saltos_35DF: Tabla de saltos (12 destinos de codigo), tras el call de
;   0x35DC
;   0x35df..0x35f7  (24 bytes)
DATA_saltos_35DF:
	defw 035f7h,03606h,0360fh,0365ch,0365ch,0365ch,0365dh,03681h	; 35df
	defw 03689h,03698h,036b1h,036bdh	; 35ef  -> estado_8 estado_9 estado_10 estado_11

; ======================================================================
; CODIGO 0x35f7..0x37cf  (472 bytes)
; ======================================================================


estado_0:		; Prepara (0x32D2) y la partida (0x8006); al estado 1
	call bloques_borra		;35f7
	call 08006h		;35fa   ; -> partida L_8006
estado_siguiente_m:		; 0xC1A0 + 1
	ld hl,0c1a0h		;35fd   ; HL apunta a 0xC1A0 c1a0 (por debajo de 8, sin sprites)
	inc (hl)			;3600
	ret			;3601
estado_a:		; 0xC1A0 = A
	ld (0c1a0h),a		;3602   ; 0xC1A0 c1a0 = A (por debajo de 8, sin sprites)
	ret			;3605
estado_1:		; Si no se carga una partida, 0x8003 de la partida; al estado 2
	ld a,(0dd19h)		;3606   ; cargando?
	or a			;3609
	call z,08003h		;360a   ; -> partida L_8003
	jr estado_siguiente_m		;360d
estado_2:		; Empieza la sala: si viene de cargar, pantalla y 0x341D; 0x371A (texto 0x1181), la partida 0x8000, 0x33B9, y elige el estado siguiente (0x363E)
	ld a,(0dd19h)		;360f   ; cargada?
	or a			;3612
	jr z,L_361E		;3613
	call L_0D2C		;3615   ; la paleta
	call pantalla_on_m		;3618   ; pantalla encendida
	call L_341D		;361b
L_361E:
	call bandera_1181		;361e   ; bandera 0x1181?
	call z,08000h		;3621   ; -> partida L_8000 | la partida
	ld a,(0dd19h)		;3624   ; cargada?
	or a			;3627
	call z,L_33B9		;3628
	xor a			;362b   ; ya no
	ld (0dd19h),a		;362c   ; 0xDD19 viene_de_cargar = A (1: la partida viene de cargarse)
	call pantalla_pide		;362f
	call elige_estado		;3632
	call bandera_1181_estado		;3635
pide_redibujar:		; 0xC043 = 1
	ld hl,0c043h		;3638   ; HL apunta a 0xC043 redibuja (1: pintar este cuadro)
	ld (hl),001h		;363b
	ret			;363d
elige_estado:		; 0xC1B8 = 2: al estado 1; pausa (0xC1A1): al 8; 0xC1B8 = 0 y 0x3732 con disparo: al 7
	ld a,(0c1b8h)		;363e   ; A = 0xC1B8 c1b8 (2: al estado 1)
	cp 002h		;3641
	ld a,001h		;3643
	jr z,estado_a		;3645
	ld a,(0c1a1h)		;3647   ; A = 0xC1A1 pausa (distinto de 0: pausa (estado 8))
	and a			;364a
	ld a,008h		;364b
	jr nz,estado_a		;364d
	ld a,(0c1b8h)		;364f   ; A = 0xC1B8 c1b8 (2: al estado 1)
	and a			;3652
	ret nz			;3653
	call disparo_libre		;3654
	ld a,007h		;3657
	jr c,estado_a		;3659
	ret			;365b
estado_3:		; Estados 3, 4 y 5: nada (el juego va en estados_juego)
	ret			;365c
estado_6:		; Fin de la partida: 0x8066 de la partida, R#8, 0x2C54, borra 0xC000-0xD6FF y vuelve a empezar (0x3361)
	ld a,(0c0d8h)		;365d   ; la pagina
	call 08066h		;3660   ; -> partida L_8066
	ld bc,00a08h		;3663   ; R#8 = 0x0A
	call vdp_registro_m		;3666
	call L_2C54		;3669
	ld hl,0c000h		;366c   ; 0xC000...
	ld de,0c001h		;366f
	ld bc,016ffh		;3672   ; ...0x16FF bytes...
	ld (hl),000h		;3675   ; ...a cero
	ldir		;3677
	ld a,001h		;3679   ; 0xDD19 = 1
	ld (0dd19h),a		;367b   ; 0xDD19 viene_de_cargar = A (1: la partida viene de cargarse)
	jp partida_nueva		;367e
estado_7:		; La partida 0x800C y al estado 2
	call 0800ch		;3681   ; -> partida L_800C
	ld a,002h		;3684
	jp estado_a		;3686
estado_8:		; El codigo del fichero 1 (0x4003) con su preparacion (0x36D1, 0x3034); al estado siguiente
	call L_025D		;3689   ; bandera 0x10A7
	call prepara_fichero1		;368c   ; preparar
	call L_3034		;368f
	call 04003h		;3692   ; -> pagina1_d1 L_4003 | el codigo del fichero 1
	jp estado_siguiente_m		;3695
estado_9:		; El codigo del fichero 1 (0x4000); si sigue la pausa, nada; si no, vuelta (0x36FB) y al estado 10
	call 04000h		;3698   ; -> pagina1_d1 L_4000 | el codigo del fichero 1
	ld a,(0c1a1h)		;369b   ; pausa?
	and a			;369e
	jr z,L_36A2		;369f
	ret			;36a1
L_36A2:
	ld hl,0c1b6h		;36a2   ; 0xC1B6 = 0
	ld (hl),000h		;36a5
	call vuelve_fichero1		;36a7
	call estado_siguiente_m		;36aa
	call bandera_1181_estado		;36ad
	ret			;36b0
estado_10:		; Prepara, la partida 0x8009 y al estado 11
	call bloques_borra		;36b1
	call 08009h		;36b4   ; -> partida L_8009
	call pide_redibujar		;36b7
	jp estado_siguiente_m		;36ba
estado_11:		; Al estado 2
	ld a,002h		;36bd
	jp estado_a		;36bf
pantalla_cuadro:		; Enciende si toca (0x374B); si 0xC043 lo pide, pinta (0x3758)
	call pantalla_enciende		;36c2
	ld hl,0c043h		;36c5   ; HL apunta a 0xC043 redibuja (1: pintar este cuadro)
	ld a,(hl)			;36c8
	and a			;36c9
	ret z			;36ca
	ld (hl),000h		;36cb
	call pinta_cuadro		;36cd
	ret			;36d0
prepara_fichero1:		; 0xC26E = 1 si 0xC21D es 0x45-0x47; 0x30B3; el cartucho con los bancos 14-15 en la pagina 1; 0x1024 desde 0x8000 y 0x30C1
	ld a,(0c21dh)		;36d1   ; 0xC21D
	ld b,001h		;36d4
	cp 045h		;36d6
	jr z,L_36E4		;36d8
	cp 046h		;36da
	jr z,L_36E4		;36dc
	cp 047h		;36de
	jr z,L_36E4		;36e0
	ld b,000h		;36e2
L_36E4:
	ld a,b			;36e4
	ld (0c26eh),a		;36e5   ; 0xC26E
	call grupo_da29		;36e8
	ld a,001h		;36eb
	ld (0c0d8h),a		;36ed
	call cartucho_14_15_p1_nucleo		;36f0   ; los bancos 14-15 en la pagina 1 (el fichero 1)
	ei			;36f3
	call llama_1024		;36f4
	call copia_columnas		;36f7
	ret			;36fa
vuelve_fichero1:		; La RAM en la pagina 1, 0x1024 desde 0x8000 y 0x30DC
	xor a			;36fb   ; 0
	ld (0c0d8h),a		;36fc   ; 0xC0D8
	call ram_en_1_nucleo		;36ff   ; la RAM en la pagina 1
	ei			;3702   ; interrupciones
	call llama_1024		;3703   ; 0x1024: la partida otra vez en 0x8000
	call grupo_da2e		;3706   ; el grupo
	ret			;3709   ; vuelve
llama_1024:		; 0x1024 con HL = 0x8000
	ld hl,08000h		;370a
	call cambia_combate		;370d
	ret			;3710
bandera_1181_estado:		; Si la bandera 0x1181 esta puesta (o 0xC21A), al estado 6
	call bandera_1181		;3711
	ld a,006h		;3714
	jp nz,estado_a		;3716
	ret			;3719
bandera_1181:		; Lee la bandera 0x1181; si esta o 0xC21A, la pone a 1 y 0xC21A = 1 (NZ)
	ld de,01181h		;371a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call lee_variable		;371d
	ld hl,0c21ah		;3720
	or (hl)			;3723
	ret z			;3724
	ld a,001h		;3725   ; A = el valor (pon_variable)
	ld de,01181h		;3727   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call pon_variable		;372a
	ld (0c21ah),a		;372d
	or a			;3730
	ret			;3731
disparo_libre:		; Acarreo si 0x3429 da cero y se pulsa el disparo A
	call juego_ocupado		;3732
	jr nz,L_3740		;3735
	ld a,(0c01ah)		;3737   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and 010h		;373a
	jr z,L_3740		;373c
	scf			;373e
	ret			;373f
L_3740:
	or a			;3740
	ret			;3741
pantalla_pide:		; 0xC1B5 = 2 si no era 0
	ld hl,0c1b5h		;3742   ; HL apunta a 0xC1B5 enciende (2: encender la pantalla)
	ld a,(hl)			;3745
	and a			;3746
	ret z			;3747
	ld (hl),002h		;3748
	ret			;374a
pantalla_enciende:		; Si 0xC1B5 = 2: 0 y pantalla encendida
	ld hl,0c1b5h		;374b   ; HL apunta a 0xC1B5 enciende (2: encender la pantalla)
	ld a,002h		;374e
	cp (hl)			;3750
	ret nz			;3751
	ld (hl),000h		;3752
	call pantalla_on_m		;3754
	ret			;3757
pinta_cuadro:		; Cambia de pagina (0x375F) y 0x32F6
	call cambia_pagina		;3758
	call bloques_siguiente		;375b
	ret			;375e
cambia_pagina:		; 0xC030 + 1, espera la orden y cambia de pagina (0xC028)
	ld hl,0c030h		;375f   ; HL apunta a 0xC030 cuadro_pintado (cuadros pintados)
	inc (hl)			;3762
	call L_0DC2		;3763
	ld a,(0c028h)		;3766   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;3769
	ld (0c028h),a		;376b   ; 0xC028 pagina = A (la pagina que se ve (0 o 1))
	ld hl,0c363h		;376e
	ld a,(hl)			;3771
	ld (hl),000h		;3772
	ld (0c036h),a		;3774   ; 0xC036 paleta_pide = A (1: poner la copia de la paleta en el VDP)
	call espera_cuadro_m		;3777
	ret			;377a
letra_con_fuente_nucleo:		; 0xC044 = H (de donde sale la fuente) y pinta la letra A
	push af			;377b
	ld a,h			;377c
	ld (0c044h),a		;377d
	pop af			;3780
	jr pinta_letra_nucleo		;3781
letra_fuente_1_nucleo:		; pinta_letra con 0xC044 = 1. Ningun call ni jp la nombra (buscado en todos los modulos)
	push af			;3783
	ld a,001h		;3784
	ld (0c044h),a		;3786
	pop af			;3789
pinta_letra_nucleo:		; Pinta la letra A en DE (B = la pagina de la VRAM, C = colores)
	push bc			;378a   ; se guardan
	push hl			;378b
	push de			;378c
	push de			;378d
	push bc			;378e
	call letra_de_fuente		;378f   ; la letra en la fuente
	ld (0faf6h),a		;3792   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld de,0ccd0h		;3795   ; 8 bytes de la VRAM...
	ld bc,00008h		;3798
	call vram_a_ram		;379b   ; ...a 0xCCD0
	ld hl,0ccd0h		;379e   ; la letra de 1 bit
	pop bc			;37a1   ; los colores
	pop de			;37a2
	ld a,b			;37a3   ; la pagina de la VRAM (bits 15-16)
	ld (0faf6h),a		;37a4   ; 0xFAF6 vram_banco = A (pagina de 32 KB de la VRAM, 0-3: bits 15-16 de la direccion, para las rutinas de copia)
	ld a,c			;37a7   ; el fondo...
	exx			;37a8   ; ...al C alterno
	ld c,a			;37a9
	exx			;37aa
	ld a,(0c044h)		;37ab   ; la tinta
	ld c,a			;37ae
	call pinta_letra_1bit_nucleo		;37af   ; la pinta
	pop de			;37b2
	pop hl			;37b3
	pop bc			;37b4
	ret			;37b5
letra_de_fuente:		; HL = la letra A * 8 y BC = la fuente: 0xF800 (o 0xF400 para las letras de menos de 0x50 si 0xC0CD lo dice)
	ld l,a			;37b6
	ld h,000h		;37b7
	add hl,hl			;37b9   ; * 8
	add hl,hl			;37ba
	add hl,hl			;37bb
	ld bc,0f800h		;37bc   ; la fuente de 0xF800
	cp 050h		;37bf   ; las de 0x50 en adelante
	jr nc,L_37CB		;37c1
	ld a,(0c0cdh)		;37c3   ; la otra fuente?
	or a			;37c6
	jr z,L_37CB		;37c7
	ld b,0f4h		;37c9   ; 0xF400
L_37CB:
	add hl,bc			;37cb
	ld a,003h		;37cc
	ret			;37ce

; ----------------------------------------------------------------------
; DATOS sin_trazar_37CF: 7 bytes de codigo que el trazado no alcanza: ld
;   a,(0c028h); xor 001h; jr $+45
;   0x37cf..0x37d6  (7 bytes)
DATA_sin_trazar_37CF:
	defb 03ah,028h,0c0h,0eeh,001h,018h,02bh	; 37cf

; ======================================================================
; CODIGO 0x37d6..0x37ec  (22 bytes)
; ======================================================================


L_37D6:
	ld bc,00102h		;37d6
L_37D9:
	ld a,(0c028h)		;37d9   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	jr $+37		;37dc
L_37DE:
	ld bc,00102h		;37de
	jr $+32		;37e1
texto_3800:		; 0x3800 guardando HL y BC
	push hl			;37e3   ; se guardan
	push bc			;37e4
	call L_3800		;37e5   ; 0x3800
	pop bc			;37e8   ; se recuperan
	pop hl			;37e9
	jr $+10		;37ea   ; sigue

; ----------------------------------------------------------------------
; DATOS sin_trazar_37EC: 8 bytes de codigo que el trazado no alcanza: ld
;   bc,00102h; jr $+5; ld bc,0010fh
;   0x37ec..0x37f4  (8 bytes)
DATA_sin_trazar_37EC:
	defb 001h,002h,001h,018h,003h,001h,00fh,001h	; 37ec  ........

; ======================================================================
; CODIGO 0x37f4..0x37f8  (4 bytes)
; ======================================================================


L_37F4:
	ld a,001h		;37f4
	jr $+11		;37f6

; ----------------------------------------------------------------------
; DATOS sin_trazar_37F8: 8 bytes de codigo que el trazado no alcanza: ld
;   bc,00102h; jr $+5; ld bc,0010fh
;   0x37f8..0x3800  (8 bytes)
DATA_sin_trazar_37F8:
	defb 001h,002h,001h,018h,003h,001h,00fh,001h	; 37f8  ........

; ======================================================================
; CODIGO 0x3800..0x3814  (20 bytes)
; ======================================================================


L_3800:
	xor a			;3800
L_3801:
	call pon_estilo_nucleo		;3801
	xor a			;3804
	jr $+69		;3805
L_3807:
	ld bc,00102h		;3807
L_380A:
	ld a,(0c028h)		;380a   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	jr $+16		;380d
L_380F:
	ld bc,00102h		;380f
	jr $+11		;3812

; ----------------------------------------------------------------------
; DATOS sin_trazar_3814: 9 bytes de codigo que el trazado no alcanza: ld
;   bc,00102h; jr $+5; ld bc,0010fh; xor a
;   0x3814..0x381d  (9 bytes)
DATA_sin_trazar_3814:
	defb 001h,002h,001h,018h,003h,001h,00fh,001h,0afh	; 3814  .........

; ======================================================================
; CODIGO 0x381d..0x3830  (19 bytes)
; ======================================================================


L_381D:
	call pon_estilo_nucleo		;381d
	ld a,001h		;3820
	jr $+40		;3822
pon_estilo_nucleo:		; 0xC045 = A, 0xC046 = C, 0xC047 = B
	ld (0c045h),a		;3824   ; 0xC045: tipo
	ld a,c			;3827
	ld (0c046h),a		;3828   ; 0xC046: colores
	ld a,b			;382b
	ld (0c047h),a		;382c   ; 0xC047: la fuente
	ret			;382f

; ----------------------------------------------------------------------
; DATOS sin_trazar_3830: 26 bytes de codigo que el trazado no alcanza: ld
;   c,000h; ld a,(0c028h); jr $+9; ld c,000h; jr $+4; ld c,002h
;   0x3830..0x384a  (26 bytes)
DATA_sin_trazar_3830:
	defb 00eh,000h,03ah,028h,0c0h,018h,007h,00eh,000h,018h,002h,00eh,002h,0afh,032h,045h	; 3830  ..:(..........2E
	defb 0c0h,079h,032h,046h,0c0h,00eh,000h,0afh,018h,002h	; 3840  .y2F......

; ======================================================================
; CODIGO 0x384a..0x38a3  (89 bytes)
; ======================================================================


L_384A:
	ld c,0ffh		;384a
	push af			;384c
	call L_3876		;384d
	pop af			;3850
	or a			;3851   ; A = 0: la posicion va en la cadena
	jr nz,L_3858		;3852
L_3854:
	ld d,(hl)			;3854   ; la posicion: D = x, E = y
	inc hl			;3855
	ld e,(hl)			;3856
	inc hl			;3857
L_3858:
	ld a,(hl)			;3858
	inc hl			;3859
	inc a			;385a   ; 0xFF: fin
	ret z			;385b
	dec a			;385c
	jr z,L_3854		;385d   ; 0x00: otra posicion
	inc c			;385f
	dec c			;3860
	jr nz,L_3865		;3861
	ld a,0feh		;3863
L_3865:
	call letra_de_cadena_nucleo		;3865   ; la letra
	sub 0fch		;3868   ; 0xFC y 0xFD (marcas de sonoridad)...
	cp 002h		;386a
	ld a,008h		;386c
	jr nc,L_3872		;386e
	ld a,004h		;3870   ; ...ocupan 4 puntos
L_3872:
	add a,d			;3872   ; x + ancho
	ld d,a			;3873
	jr L_3858		;3874
L_3876:
	ld a,(0c0d2h)		;3876   ; 0xC0D2
	or a			;3879   ; 0?
	jr z,L_3884		;387a   ; si
	cp 001h		;387c   ; 1?
	jr z,L_3884		;387e   ; si
	ld a,001h		;3880   ; 1
	jr L_3885		;3882   ; y sigue
L_3884:
	xor a			;3884
L_3885:
	ld (0c0cdh),a		;3885
	ret			;3888
letra_de_cadena_nucleo:		; Pinta la letra A con el estilo de 0xC045-0xC047, sin tocar registros
	push af			;3889   ; todo se guarda
	push bc			;388a
	push de			;388b
	push hl			;388c
	push af			;388d
	ld a,(0c045h)		;388e   ; el estilo de 0xC045-0xC047 a B, C, H
	ld b,a			;3891
	ld a,(0c046h)		;3892
	ld c,a			;3895
	ld a,(0c047h)		;3896
	ld h,a			;3899
	pop af			;389a
	call letra_con_fuente_nucleo		;389b   ; pinta la letra
	pop hl			;389e
	pop de			;389f
	pop bc			;38a0
	pop af			;38a1
	ret			;38a2

; ----------------------------------------------------------------------
; DATOS sin_trazar_38A3: 3 bytes de codigo que el trazado no alcanza: ld
;   bc,0010fh
;   0x38a3..0x38a6  (3 bytes)
DATA_sin_trazar_38A3:
	defb 001h,00fh,001h	; 38a3

; ======================================================================
; CODIGO 0x38a6..0x38ab  (5 bytes)
; ======================================================================


L_38A6:
	ld a,(0c028h)		;38a6   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	jr $+11		;38a9

; ----------------------------------------------------------------------
; DATOS sin_trazar_38AB: 9 bytes de codigo que el trazado no alcanza: ld
;   bc,0010fh; jr $+5; ld bc,00102h; xor a
;   0x38ab..0x38b4  (9 bytes)
DATA_sin_trazar_38AB:
	defb 001h,00fh,001h,018h,003h,001h,002h,001h,0afh	; 38ab  .........

; ======================================================================
; CODIGO 0x38b4..0x38ba  (6 bytes)
; ======================================================================


L_38B4:
	ex af,af'			;38b4
	ld a,002h		;38b5
	ex af,af'			;38b7
	jr $+30		;38b8

; ----------------------------------------------------------------------
; DATOS sin_trazar_38BA: 21 bytes de codigo que el trazado no alcanza: ld
;   bc,0010fh; xor a; jr $+20; ld a,(0c028h); xor 001h; jr $+13
;   0x38ba..0x38cf  (21 bytes)
DATA_sin_trazar_38BA:
	defb 001h,00fh,001h,0afh,018h,012h,03ah,028h,0c0h,0eeh,001h,018h,00bh,001h,002h,001h	; 38ba  ......:(........
	defb 018h,003h,001h,002h,00fh	; 38ca

; ======================================================================
; CODIGO 0x38cf..0x3974  (165 bytes)
; ======================================================================


L_38CF:
	ld a,(0c028h)		;38cf   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ex af,af'			;38d2
	ld a,001h		;38d3
	ex af,af'			;38d5
L_38D6:
	call estilo_guarda		;38d6   ; el estilo
	ld a,(0c048h)		;38d9   ; 0xC048
	dec a			;38dc   ; - 1
	srl a		;38dd   ; / 2
	ld hl,0c049h		;38df   ; 0xC049
	add a,l			;38e2   ; + A
	ld l,a			;38e3   ; L
L_38E4:
	ld a,(0c048h)		;38e4   ; 0xC048
	rra			;38e7   ; impar?
	ld a,(hl)			;38e8   ; el byte
	jr c,cifra_hex		;38e9   ; si: el nibble bajo
	rra			;38eb   ; el alto...
	rra			;38ec
	rra			;38ed
	rra			;38ee   ; ...al bajo
cifra_hex:		; La cifra A (bits 0-3) con la letra 0x50 + A, 8 puntos a la derecha; 0xC048 - 1 (0: vuelve)
	and 00fh		;38ef   ; bits 0-3
	add a,050h		;38f1   ; + 0x50
	call letra_de_cadena_nucleo		;38f3   ; la letra
	ld a,d			;38f6   ; x...
	add a,008h		;38f7   ; ...+ 8
	ld d,a			;38f9   ; D
	ld a,(0c048h)		;38fa   ; 0xC048
	dec a			;38fd   ; - 1
	ld (0c048h),a		;38fe   ; guardado
	ret z			;3901   ; 0: vuelve
	rra			;3902   ; par?
	jr c,L_3906		;3903   ; no
	dec hl			;3905   ; atras
L_3906:
	jr L_38E4		;3906
estilo_guarda:		; 0xC048 = A', el estilo (0x0ECE), 0xC049 = HL y 0xC04B = HL'
	ex af,af'			;3908   ; A'
	ld (0c048h),a		;3909   ; 0xC048
	ex af,af'			;390c   ; A
	call pon_estilo_nucleo		;390d   ; el estilo
	ld (0c049h),hl		;3910   ; 0xC049
	exx			;3913   ; los alternos
	ld (0c04bh),hl		;3914   ; 0xC04B
	exx			;3917   ; los normales
	ret			;3918   ; vuelve
menu_pausa:		; Si el juego no esta ocupado y se pide (0x3966): el sonido 0xF2, guarda lo que tapa la ventana y la abre con el texto de 0x3974
	call juego_ocupado		;3919   ; ocupado?
	ret nz			;391c
	call f1_lee		;391d   ; se pide?
	ret z			;3920
	ld a,0f2h		;3921   ; el sonido 0xF2
	call L_0257		;3923
	ld hl,06849h		;3926   ; guarda (0x49, 0x68)...
	ld de,00050h		;3929   ; ...en (0x50, 0)...
	ld bc,0300fh		;392c   ; ...0x0F x 0x30
	ld a,(0c028h)		;392f   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	or 00ch		;3932
	call copia_hmmm_nucleo		;3934
	ld hl,06849h		;3937   ; la ventana
	ld bc,0300fh		;393a
	ld de,00302h		;393d
	call L_28CF		;3940   ; marco
	ld hl,03974h		;3943   ; el texto
	call L_37D6		;3946
menu_pausa_cierra:		; Espera a que se suelte, el sonido 0xF1 y deja lo que tapaba la ventana
	call f1_lee		;3949   ; aun pulsado
	jr z,menu_pausa_cierra		;394c
	ld a,0f1h		;394e   ; el sonido 0xF1
	call L_0257		;3950
	ld hl,00050h		;3953   ; desde (0x50, 0)
	ld de,06849h		;3956   ; a (0x49, 0x68)
	ld bc,0300fh		;3959
	ld a,(0c028h)		;395c   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rlca			;395f
	rlca			;3960
	or 003h		;3961
	jp copia_hmmm_nucleo		;3963
f1_lee:		; La tecla F1 (fila 6, bit 5) a 0x0B87 con 0xC0E7
	ld a,006h		;3966   ; la fila 6
	call fila_teclado_m		;3968   ; se lee
	cpl			;396b   ; al reves
	and 020h		;396c   ; el bit 5: F1
	ld hl,0c0e7h		;396e   ; 0xC0E7
	jp L_0B87		;3971   ; 0x0B87

; ----------------------------------------------------------------------
; DATOS texto_3974: Un texto en la letra del juego (0x3943)
;   0x3974..0x397c  (8 bytes)
DATA_texto_3974:
	defb 06ch,04ch,069h,05ah,06eh,06ch,05eh,0ffh	; 3974  lLiZnl^.

; ======================================================================
; CODIGO 0x397c..0x3ada  (350 bytes)
; ======================================================================


L_397C:
	ld de,0106fh		;397c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call lee_variable		;397f
	or a			;3982
	ret nz			;3983
	call L_32AA		;3984
	call L_39DC		;3987
	call lista_destinos		;398a
	call elige_bucle		;398d
	jp bloques_borra		;3990
elige_bucle:		; Espera: disparo A elige; arriba/abajo cambian (0x3A59, sonido 0x64)
	call espera_cuadro_m		;3993   ; un cuadro
	call lee_mandos_m		;3996   ; el mando
	bit 4,a		;3999   ; disparo A
	jr nz,elige_destino		;399b
	and 003h		;399d   ; arriba o abajo
	jr z,elige_bucle		;399f
	call lista_cursor		;39a1   ; cambia
	ld a,064h		;39a4   ; el sonido 0x64
	call L_0257		;39a6
	jr elige_bucle		;39a9
elige_destino:		; El sonido 0x65, 30 cuadros, y la entrada elegida (0xC922 en la lista de 0xC925) de la tabla 0x3ADA (4 bytes) a 0xC231
	ld a,065h		;39ab   ; el sonido 0x65
	call L_0257		;39ad
	ld a,01eh		;39b0   ; 30 cuadros
	call espera_n_m		;39b2
	ld a,(0c922h)		;39b5   ; la elegida
	ld hl,0c925h		;39b8   ; en la lista
	call byte_de_tabla_m		;39bb
	cp 0ffh		;39be   ; 0xFF: ninguna
	jr z,L_39D9		;39c0
	add a,a			;39c2   ; * 4
	add a,a			;39c3
	ld hl,03adah		;39c4   ; la tabla
	call suma_a_hl_m		;39c7
	ld e,(hl)			;39ca   ; la palabra
	inc hl			;39cb
	ld d,(hl)			;39cc
	ld (0c231h),de		;39cd   ; a 0xC231
	ld a,001h		;39d1
L_39D3:
	ld de,011b5h		;39d3   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp pon_variable		;39d6
L_39D9:
	xor a			;39d9
	jr L_39D3		;39da
L_39DC:
	xor a			;39dc
	ld (0c920h),a		;39dd
	ld (0c921h),a		;39e0
	ld hl,03adah		;39e3
	ld bc,0c925h		;39e6
lista_por_variable:		; Recorre una lista de entradas de 4 bytes (byte, variable, ...) hasta 0xFF: apunta las que no son de la sala 0xC1A2 y cuya variable este puesta
	ld a,(hl)			;39e9   ; el byte de la entrada
	inc hl			;39ea
	inc hl			;39eb
	inc hl			;39ec
	inc hl			;39ed
	cp 0ffh		;39ee   ; 0xFF: fin
	jr z,lista_acaba		;39f0
	ld e,a			;39f2
	ld a,(0c1a2h)		;39f3   ; la sala de ahora
	cp e			;39f6
	jr z,L_3A10		;39f7   ; la misma: se salta
	dec hl			;39f9
	dec hl			;39fa
	ld e,(hl)			;39fb   ; la variable
	inc hl			;39fc
	ld d,(hl)			;39fd   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	inc hl			;39fe
	call lee_variable		;39ff   ; puesta?
	or a			;3a02
	jr z,L_3A10		;3a03
	ld a,(0c920h)		;3a05   ; apunta
	ld (bc),a			;3a08
	inc bc			;3a09
	push hl			;3a0a
	ld hl,0c921h		;3a0b   ; una mas
	inc (hl)			;3a0e
	pop hl			;3a0f
L_3A10:
	push hl			;3a10
	ld hl,0c920h		;3a11
	inc (hl)			;3a14
	pop hl			;3a15
	jr lista_por_variable		;3a16
lista_acaba:		; Acaba la lista con 0xFF y escribe su largo en el codigo de 0x3A4C, 0x3A64 y 0x3A6F
	ld a,0ffh		;3a18   ; 0xFF
	ld (bc),a			;3a1a   ; el final
	ld hl,0c921h		;3a1b   ; 0xC921
	inc (hl)			;3a1e   ; + 1
	ld a,(hl)			;3a1f   ; cuantos
	ld (03a64h),a		;3a20   ; en 0x3A64
	ld (03a4ch),a		;3a23   ; en 0x3A4C
	dec a			;3a26   ; - 1
	ld (03a6fh),a		;3a27   ; en 0x3A6F
	ret			;3a2a   ; vuelve
lista_destinos:		; Ventana del alto de la lista (0xC921 * 12 + 12) y elegido a 0
	ld a,(0c921h)		;3a2b   ; cuantas
	add a,a			;3a2e   ; * 12
	add a,a			;3a2f
	ld b,a			;3a30
	add a,a			;3a31
	add a,b			;3a32
	add a,00ch		;3a33   ; + 12: el alto
	ld c,a			;3a35
	ld b,05ch		;3a36   ; 0x5C de ancho
	ld hl,07818h		;3a38   ; en (0x18, 0x78)
	ld de,00302h		;3a3b
	call L_28CF		;3a3e   ; marco
	xor a			;3a41   ; 0
	ld (0c922h),a		;3a42
	ld (0c923h),a		;3a45
	ld (0c924h),a		;3a48
	ld b,000h		;3a4b
lista_pinta:		; B entradas: 0x3A7F y 0xC924 + 1
	push bc			;3a4d   ; se guarda
	call lista_entrada		;3a4e   ; 0x3A7F
	ld hl,0c924h		;3a51   ; 0xC924
	inc (hl)			;3a54   ; + 1
	pop bc			;3a55   ; BC
	djnz lista_pinta		;3a56   ; quedan
	ret			;3a58   ; vuelve
lista_cursor:		; Con el acarreo, 0xC922 baja; si no, sube (vuelve a 0 al llegar al largo que se escribe en 0x3A64)
	rra			;3a59   ; el bit
	ld a,(0c922h)		;3a5a   ; 0xC922
	ld (0c923h),a		;3a5d   ; 0xC923
	jr c,L_3A6A		;3a60   ; acarreo
	inc a			;3a62   ; + 1
	cp 000h		;3a63   ; el largo (escrito en 0x3A64)
	jr c,L_3A70		;3a65   ; menos
	xor a			;3a67   ; 0
	jr L_3A70		;3a68   ; y sigue
L_3A6A:
	sub 001h		;3a6a
	jr nc,L_3A70		;3a6c
	ld a,000h		;3a6e
L_3A70:
	ld (0c922h),a		;3a70
	ld (0c924h),a		;3a73
	call lista_entrada		;3a76
	ld a,(0c923h)		;3a79
	ld (0c924h),a		;3a7c
lista_entrada:		; 0xC920 = la entrada 0xC924 de 0xC925; si no es 0xFF, 0x3AC8
	ld a,(0c924h)		;3a7f   ; el numero
	ld hl,0c925h		;3a82   ; la lista
	call byte_de_tabla_m		;3a85   ; la entrada
	ld (0c920h),a		;3a88   ; 0xC920
	cp 0ffh		;3a8b   ; 0xFF?
	jr z,L_3A9D		;3a8d   ; si
	call L_3AC8		;3a8f   ; 0x3AC8
L_3A92:
	call fila_destino		;3a92
	call L_3ABA		;3a95
	ld c,002h		;3a98
	jp L_380A		;3a9a
L_3A9D:
	ld hl,03b47h		;3a9d
	ld a,(0c1a2h)		;3aa0
	cp 000h		;3aa3
	jr z,L_3AAA		;3aa5
	ld hl,03b4bh		;3aa7
L_3AAA:
	jr L_3A92		;3aaa
fila_destino:		; E = 0x20 + elegido * 12 (D = 0x80): la fila del elegido
	ld de,08020h		;3aac   ; (0x20, 0x80)
	ld a,(0c924h)		;3aaf   ; 0xC924
	add a,a			;3ab2   ; x 4
	add a,a			;3ab3
	ld b,a			;3ab4   ; B
	add a,a			;3ab5   ; x 8
	add a,b			;3ab6   ; + x 4: x 12
	add a,e			;3ab7   ; + 0x20
	ld e,a			;3ab8   ; E
	ret			;3ab9   ; vuelve
L_3ABA:
	ld a,(0c924h)		;3aba   ; 0xC924
	ld b,a			;3abd   ; B
	ld a,(0c922h)		;3abe   ; 0xC922
	cp b			;3ac1   ; el mismo?
	ld b,001h		;3ac2   ; 1
	ret z			;3ac4   ; si: vuelve
	ld b,00fh		;3ac5   ; 15
	ret			;3ac7   ; vuelve
L_3AC8:
	ld hl,03afbh		;3ac8   ; la tabla
	ld a,(0c920h)		;3acb   ; 0xC920
	or a			;3ace   ; 0?
	ret z			;3acf   ; si: vuelve
	ld b,a			;3ad0   ; B
	ld a,0ffh		;3ad1   ; 0xFF
L_3AD3:
	cp (hl)			;3ad3
	inc hl			;3ad4
	jr nz,L_3AD3		;3ad5
	djnz L_3AD3		;3ad7
	ret			;3ad9

; ----------------------------------------------------------------------
; DATOS tabla_3ada: La lista de 0x39C4/0x39E3: 117 bytes de entradas de 4
;   bytes
;   0x3ada..0x3b4f  (117 bytes)
DATA_tabla_3ada:
	defb 000h,003h,000h,016h,017h,005h,001h,016h,001h,000h,002h,016h,005h,000h,004h,016h	; 3ada  ................
	defb 00ah,000h,005h,016h,00ch,00ch,006h,016h,009h,000h,007h,016h,019h,000h,008h,016h	; 3aea  ................
	defb 0ffh,063h,06eh,067h,064h,05eh,06bh,0c8h,0d8h,0c6h,0fch,0ffh,051h,057h,0b5h,0d8h	; 3afa  .cngd^k.....QW..
	defb 0c4h,0fch,0b6h,0ffh,0b4h,0adh,0b6h,0fch,0e0h,0adh,0abh,0beh,0ffh,0b8h,0d8h,0bah	; 3b0a  ................
	defb 0ech,0c6h,0fdh,0d1h,0b5h,0fch,0ffh,06ch,0e7h,0bah,0fch,0adh,0d8h,0bah,0adh,0d8h	; 3b1a  .......l........
	defb 0ffh,067h,0e7h,0bah,0fch,0adh,0d8h,0bah,0adh,0d8h,0ffh,06ah,06eh,05eh,05eh,067h	; 3b2a  .g.........jn^^g
	defb 0c9h,0aeh,0ffh,0b6h,0beh,0fch,0b0h,0fch,0ech,0bdh,0fch,0d8h,0ffh,078h,09bh,09ch	; 3b3a  .............x..
	defb 0ffh,097h,095h,09ch,0ffh	; 3b4a

; ======================================================================
; CODIGO 0x3b4f..0x3ba1  (82 bytes)
; ======================================================================


L_3B4F:
	call sonido_vuelve		;3b4f
	call L_3034		;3b52
	call L_3B6A		;3b55
	call L_3B7D		;3b58
	jp 0d000h		;3b5b   ; -> partidas cargar o carga_d3 entrada_escena
al_final:		; El final del juego: el sonido vuelve, 0x3B6A, 0x3B7D (el disco 3) y jp 0xD003 (carga_d3: carga un final)
	call sonido_vuelve		;3b5e
	call L_3B6A		;3b61
	call L_3B7D		;3b64
	jp 0d003h		;3b67   ; -> partidas guardar o carga_d3 entrada_final
L_3B6A:
	di			;3b6a
	xor a			;3b6b
	ld (0c028h),a		;3b6c   ; 0xC028 pagina = A (la pagina que se ve (0 o 1))
	call limpia_pagina0_m		;3b6f
	ei			;3b72
	call espera_cuadro_m		;3b73
	di			;3b76
	ld a,0c9h		;3b77   ; 0x38 = ret: la interrupcion no hace nada...
	ld (00038h),a		;3b79   ; ...mientras se usa el disco
	ret			;3b7c
L_3B7D:
	ld hl,0d680h		;3b7d   ; HL apunta a 0xD680 disco_pedido_m (el disco que se pide)
	ld (hl),003h		;3b80
	call pide_disco_m		;3b82
	ld de,0d000h		;3b85   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,01ah		;3b88   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	call 0f37dh		;3b8a   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
	ld hl,00100h		;3b8d   ; HL = H sectores y L la unidad (2Fh) (BDOS)
	ld de,00010h		;3b90   ; DE = el DTA (1Ah) o el primer sector (2Fh) (BDOS)
	ld c,02fh		;3b93   ; C = funcion del MSX-DOS (1Ah poner el DTA, 2Fh leer sectores) (BDOS)
	jp 0f37dh		;3b95   ; BIOS BDOS - llamada al MSX-DOS: C = funcion (1Ah DTA, 2Fh leer sectores, 30h escribirlos)
L_3B98:
	ld a,(0c268h)		;3b98
	or a			;3b9b
	ret z			;3b9c
	ld (0c2a7h),a		;3b9d
	ret			;3ba0

; ----------------------------------------------------------------------
; DATOS ceros_3BA1: 1119 bytes a cero hasta 0x4000
;   0x3ba1..0x4000  (1119 bytes)
DATA_ceros_3BA1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ba1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3be1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bf1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ca1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ce1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3cf1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3d91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3da1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3db1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3dc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3dd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3de1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3df1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3e91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ea1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3eb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ec1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ed1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ee1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ef1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3f91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fa1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3fe1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ff1  ...............
