; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev3F (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6155  (341 bytes)
; ======================================================================


L_6000:
	ei			;6000
	jp L_64AB		;6001
L_6004:
	ei			;6004
	jp L_61D1		;6005
L_6008:
	xor a			;6008
	ld hl,0c800h		;6009
	ld (hl),a			;600c
	ld de,0c801h		;600d
	ld bc,000ffh		;6010
	ldir		;6013
	ret			;6015
L_6016:
	ld (0c802h),hl		;6016
	ld (0c804h),de		;6019
	ld a,b			;601d
	ld (0c806h),a		;601e
	ld a,c			;6021
	ld (0c807h),a		;6022
	call L_602C		;6025
	call L_606D		;6028
	ret			;602b
L_602C:
	ld hl,00050h		;602c   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;602f   ; BC = ancho x alto (rellena)
	ld a,022h		;6032   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6034   ; D = la pagina (rellena)
	call 00ed0h		;6036   ; -> motor rellena
	ld hl,0c8e0h		;6039   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;603c   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;603f   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;6042   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6044   ; -> motor copia_lmmm_nucleo
	ld de,00050h		;6047
	ld a,(0c806h)		;604a
	ld b,a			;604d
	ld c,a			;604e
L_604F:
	push bc			;604f
	ld a,c			;6050
	sub b			;6051   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6052   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6055   ; -> motor palabra_de_tabla_m
	inc hl			;6058
	inc hl			;6059
	ld a,003h		;605a
	ld bc,00f02h		;605c
	call 0381dh		;605f   ; -> motor L_381D
	ld a,d			;6062
	add a,008h		;6063
	ld d,a			;6065
	pop bc			;6066
	djnz L_604F		;6067
	call L_60B8		;6069
	ret			;606c
L_606D:
	call 00b81h		;606d   ; -> motor lee_mandos_m
	ld hl,0c800h		;6070
	ld a,(0c01ah)		;6073   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6076
	rra			;6077
	rra			;6078
	jr c,L_6089		;6079
	rra			;607b
	jr c,L_6094		;607c
	rra			;607e
	jr c,L_60AA		;607f
	rra			;6081
	jr c,L_60B1		;6082
	call 005bdh		;6084   ; -> motor espera_cuadro_m
	jr L_606D		;6087
L_6089:
	ld a,(hl)			;6089
	or a			;608a
	jr nz,L_6091		;608b
	ld a,(0c806h)		;608d
	ld (hl),a			;6090
L_6091:
	dec (hl)			;6091
	jr L_60A0		;6092
L_6094:
	ld a,(0c806h)		;6094
	dec a			;6097
	ld b,a			;6098
	ld a,(hl)			;6099
	cp b			;609a
	jr c,L_609F		;609b
	ld (hl),0ffh		;609d
L_609F:
	inc (hl)			;609f
L_60A0:
	ld a,064h		;60a0
	call 00257h		;60a2   ; -> motor L_0257
	call L_60B8		;60a5
	jr L_606D		;60a8
L_60AA:
	ld a,065h		;60aa
	call 00257h		;60ac   ; -> motor L_0257
	or a			;60af
	ret			;60b0
L_60B1:
	ld a,(0c806h)		;60b1
	dec a			;60b4
	ld (hl),a			;60b5
	scf			;60b6
	ret			;60b7
L_60B8:
	ld a,(0c807h)		;60b8
	ld b,a			;60bb
	ld c,008h		;60bc
	ld hl,00050h		;60be
	ld de,(0c804h)		;60c1   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;60c5   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;60c8
	add a,a			;60c9
	add a,a			;60ca
	add a,a			;60cb
	and 030h		;60cc
	or 0c0h		;60ce   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;60d0   ; -> motor copia_lmmm_nucleo
	call 00dc2h		;60d3   ; -> motor L_0DC2
	ld a,(0c800h)		;60d6   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;60d9   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;60dc   ; -> motor palabra_de_tabla_m
	ld bc,00102h		;60df
	call 037d9h		;60e2   ; -> motor L_37D9
	ret			;60e5
L_60E6:
	ld a,(0c0c9h)		;60e6
	ld de,010a8h		;60e9
	cp 0ffh		;60ec
	jr z,L_611B		;60ee
	call 03544h		;60f0   ; -> motor L_3544
	call L_63CA		;60f3
	call L_60FF		;60f6
L_60F9:
	ld hl,(0ce8dh)		;60f9   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0b8a8h		;60fc
L_60FF:
	push de			;60ff
	ex de,hl			;6100
	call 00b68h		;6101   ; -> motor hl_a_bcd
	ld a,e			;6104
	ld (0c808h),a		;6105
	ld a,d			;6108
	ld (0c809h),a		;6109
	ld a,c			;610c
	ld (0c80ah),a		;610d
	pop de			;6110
	call L_612F		;6111
	ld hl,0c80ah		;6114
	call 02fdeh		;6117   ; -> motor L_2FDE
	ret			;611a
L_611B:
	call 01d17h		;611b   ; -> motor L_1D17
	ld hl,010a8h		;611e   ; HL = el sitio (x, y) (rellena)
	ld bc,03008h		;6121   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6124   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;6127   ; D = la pagina (rellena)
	ld a,022h		;6128   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;612a   ; -> motor rellena
	jr L_60F9		;612d
L_612F:
	call 00dc2h		;612f   ; -> motor L_0DC2
	ld a,(0c028h)		;6132   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;6135
	ld a,0e2h		;6136
	ld c,002h		;6138
	call 03783h		;613a   ; -> motor letra_fuente_1_nucleo
	ld a,d			;613d
	add a,008h		;613e
	ld d,a			;6140
	ret			;6141
L_6142:
	call 01d17h		;6142   ; -> motor L_1D17
	ld a,(0c0c9h)		;6145
	cp 0ffh		;6148
	ret z			;614a
	ld hl,0721eh		;614b
	call 00a28h		;614e   ; -> motor palabra_a_de
	call 01ab4h		;6151   ; -> motor L_1AB4
	ret			;6154

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6155..0x6169  (20 bytes)
DATA_6155:
	defb 0ffh,00ah,001h,000h,0ffh,006h,0ffh,00dh,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,00ch	; 6155  ................
	defb 0ffh,01dh,0ffh,000h	; 6165

; ======================================================================
; CODIGO 0x6169..0x61eb  (130 bytes)
; ======================================================================


L_6169:
	ld (0c0c9h),a		;6169
	call 03544h		;616c   ; -> motor L_3544
	ex de,hl			;616f
	ld hl,(0ce8dh)		;6170   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	call L_637D		;6173
	ld a,001h		;6176
	ld (0c810h),a		;6178
	ret c			;617b
	ld a,(0c0c9h)		;617c
	call 03549h		;617f   ; -> motor L_3549
	ex de,hl			;6182
	ld a,(0c0c9h)		;6183
	call 03531h		;6186   ; -> motor entrada_c3a0
	inc hl			;6189
	ld a,(hl)			;618a
	inc hl			;618b
	ld h,(hl)			;618c
	ld l,a			;618d
	call L_637D		;618e
	ld a,002h		;6191
	ld (0c810h),a		;6193
	ret nc			;6196
	xor a			;6197
	ld (0c810h),a		;6198
	ret			;619b
L_619C:
	ld (0c0c9h),a		;619c
	call 03531h		;619f   ; -> motor entrada_c3a0
	ld a,(hl)			;61a2
	or a			;61a3
	ld a,001h		;61a4
	ld (0c810h),a		;61a6
	ret nz			;61a9
	ld a,(0c0c9h)		;61aa
	call 0355ch		;61ad   ; -> motor L_355C
	ld b,a			;61b0
	ld a,(0ce80h)		;61b1   ; A = 0xCE80 rango (el RANK: el nivel de la vida (LIFE))
	cp b			;61b4
	ld a,002h		;61b5
	ld (0c810h),a		;61b7
	ret c			;61ba
	xor a			;61bb
	ld (0c810h),a		;61bc
	ret			;61bf
L_61C0:
	ex de,hl			;61c0
	ld hl,(0ce8dh)		;61c1   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	xor a			;61c4
	sbc hl,de		;61c5
	ld (0ce8dh),hl		;61c7   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	call L_60F9		;61ca
	call 005bdh		;61cd   ; -> motor espera_cuadro_m
	ret			;61d0
L_61D1:
	ld hl,061ebh		;61d1
	ld de,07070h		;61d4
	call L_61EF		;61d7
	ld bc,0ce8dh		;61da   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;61dd   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;61e0   ; A = el valor (pon_variable)
	call 018e1h		;61e1   ; -> motor pon_variable
	inc bc			;61e4
	inc de			;61e5
	ld a,(bc)			;61e6   ; A = el valor (pon_variable)
	call 018e1h		;61e7   ; -> motor pon_variable
	ret			;61ea

; ----------------------------------------------------------------------
; DATOS sin identificar  0x61eb..0x61ef  (4 bytes)
DATA_61EB:
	defb 016h,017h,018h,0ffh	; 61eb

; ======================================================================
; CODIGO 0x61ef..0x627b  (140 bytes)
; ======================================================================


L_61EF:
	ei			;61ef
	push hl			;61f0
	push de			;61f1
	call L_649D		;61f2
	pop de			;61f5
	pop hl			;61f6
	ld (0c884h),hl		;61f7
	ld (0c886h),de		;61fa
	ld a,(0c028h)		;61fe   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6201
	ld (0c160h),a		;6203   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call 01d17h		;6206   ; -> motor L_1D17
	ld de,011a0h		;6209   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;620c   ; -> motor lee_variable
	ld (0c893h),a		;620f
	ld hl,00050h		;6212   ; HL = el sitio (x, y) (rellena)
	ld bc,07020h		;6215   ; BC = ancho x alto (rellena)
	ld a,022h		;6218   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;621a   ; D = la pagina (rellena)
	call 00ed0h		;621c   ; -> motor rellena
	call L_6354		;621f
	ld hl,0627bh		;6222
	ld de,05060h		;6225
	ld a,003h		;6228
	call 0380fh		;622a   ; -> motor L_380F
	ld de,06155h		;622d
	call 01ab4h		;6230   ; -> motor L_1AB4
	ld hl,00050h		;6233
	ld de,07020h		;6236
	ld c,003h		;6239   ; C = color (marco)
	ld a,003h		;623b   ; A = la pagina (marco)
	call 00ea2h		;623d   ; -> motor marco_nucleo
	ld hl,00050h		;6240   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;6243   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;6246   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;6249   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;624b   ; -> motor copia_hmmm_nucleo
	call L_62CC		;624e
	call L_62FD		;6251
	call L_60E6		;6254
	call L_648B		;6257
	call 005bdh		;625a   ; -> motor espera_cuadro_m
L_625D:
	call 00b81h		;625d   ; -> motor lee_mandos_m
	ld hl,0c880h		;6260
	ld a,(0c01ah)		;6263   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and 03ch		;6266
	rra			;6268
	rra			;6269
	rra			;626a
	jr c,$+20		;626b
	rra			;626d
	jr c,$+31		;626e
	rra			;6270
	jr c,$+58		;6271
	rra			;6273
	jr c,$+76		;6274
L_6276:
	call 005bdh		;6276   ; -> motor espera_cuadro_m
	jr L_625D		;6279

; ----------------------------------------------------------------------
; DATOS sin identificar  0x627b..0x627f  (4 bytes)
DATA_627B:
	defb 05eh,067h,05dh,0ffh	; 627b

; ======================================================================
; CODIGO 0x627f..0x62f5  (118 bytes)
; ======================================================================


L_627F:
	ld a,(hl)			;627f
	or a			;6280
	jr nz,L_6285		;6281
	ld (hl),004h		;6283
L_6285:
	dec (hl)			;6285
	ld a,064h		;6286
	call 00257h		;6288   ; -> motor L_0257
	jr L_629A		;628b
L_628D:
	ld a,(hl)			;628d
	cp 003h		;628e
	jr c,L_6294		;6290
	ld (hl),0ffh		;6292
L_6294:
	inc (hl)			;6294
	ld a,064h		;6295
	call 00257h		;6297   ; -> motor L_0257
L_629A:
	call 01d17h		;629a   ; -> motor L_1D17
	call L_62CC		;629d
	call L_60E6		;62a0
	call L_6330		;62a3
	call L_648B		;62a6
	jr $-51		;62a9
L_62AB:
	ld a,065h		;62ab
	call 00257h		;62ad   ; -> motor L_0257
	ld a,(hl)			;62b0
	cp 003h		;62b1
	jr z,L_62C0		;62b3
	call L_62CF		;62b5
	call L_6330		;62b8
	call L_6396		;62bb
	jr $-72		;62be
L_62C0:
	ld de,0615fh		;62c0
	call 01ab4h		;62c3   ; -> motor L_1AB4
	call L_6316		;62c6
	jp 005bdh		;62c9   ; -> motor espera_cuadro_m
L_62CC:
	call L_6346		;62cc
L_62CF:
	ld a,(0c880h)		;62cf   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;62d2   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;62d5   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;62d8
	ld de,01414h		;62db
	ld a,(0c880h)		;62de
	cp 003h		;62e1
	jr nz,L_62E8		;62e3
	ld de,01a0bh		;62e5
L_62E8:
	ld hl,062f5h		;62e8   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;62eb   ; -> motor palabra_de_tabla_m
	ld c,005h		;62ee   ; C = color (marco)
	ld a,003h		;62f0   ; A = la pagina (marco)
	jp 00ea2h		;62f2   ; -> motor marco_nucleo

; ----------------------------------------------------------------------
; DATOS sin identificar  0x62f5..0x62fd  (8 bytes)
DATA_62F5:
	defb 056h,076h,056h,08eh,056h,0a6h,05fh,0c0h	; 62f5  VvV.V._.

; ======================================================================
; CODIGO 0x62fd..0x6383  (134 bytes)
; ======================================================================


L_62FD:
	ld a,(0c028h)		;62fd   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;6300
	ld h,003h		;6301
	ld c,003h		;6303
	exx			;6305
	ld hl,07050h		;6306
	ld de,(0c886h)		;6309
	ld bc,07020h		;630d
	ld a,020h		;6310
	call 028eeh		;6312   ; -> motor ventana_abre_c
	ret			;6315
L_6316:
	ld a,(0c028h)		;6316   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;6319
	xor 001h		;631a
	ld h,a			;631c
	ld c,003h		;631d
	exx			;631f
	ld hl,(0c886h)		;6320
	ld de,(0c886h)		;6323
	ld bc,07020h		;6327
	ld a,020h		;632a
	call 02907h		;632c   ; -> motor ventana_cierra_c
	ret			;632f
L_6330:
	ld hl,07050h		;6330   ; HL = desde (x, y) (copia_hmmm)
	ld de,(0c886h)		;6333   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;6337   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;633a   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;633d
	add a,a			;633e
	and 00ch		;633f
	or 003h		;6341   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;6343   ; -> motor copia_hmmm_nucleo
L_6346:
	ld hl,00050h		;6346   ; HL = desde (x, y) (copia_hmmm)
	ld de,07050h		;6349   ; DE = a (x, y) (copia_hmmm)
	ld bc,07020h		;634c   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;634f   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;6351   ; -> motor copia_hmmm_nucleo
L_6354:
	ld b,003h		;6354
	ld de,00858h		;6356
L_6359:
	push bc			;6359
	push de			;635a
	ld a,003h		;635b
	sub b			;635d   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;635e   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6361   ; -> motor byte_de_tabla_m
	or a			;6364
	jr z,L_6374		;6365
	push de			;6367
	call 0353bh		;6368   ; -> motor L_353B
	pop de			;636b
	ld bc,01010h		;636c   ; BC = ancho x alto (copia_lmmm)
	ld a,0f8h		;636f   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6371   ; -> motor copia_lmmm_nucleo
L_6374:
	pop de			;6374
	ld a,d			;6375
	add a,018h		;6376
	ld d,a			;6378
	pop bc			;6379
	djnz L_6359		;637a
	ret			;637c
L_637D:
	ld a,h			;637d
	cp d			;637e
	ret nz			;637f
	ld a,l			;6380
	cp e			;6381
	ret			;6382

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6383..0x6396  (19 bytes)
DATA_6383:
	defb 0c5h,047h,01fh,01fh,01fh,01fh,0e6h,00fh,04fh,078h,087h,087h,087h,087h,0e6h,0f0h	; 6383  .G......Ox......
	defb 0b1h,0c1h,0c9h	; 6393

; ======================================================================
; CODIGO 0x6396..0x644b  (181 bytes)
; ======================================================================


L_6396:
	call L_6413		;6396
	jr nc,L_63E4		;6399
	call L_63AC		;639b
	jr c,L_63EC		;639e
	call L_6429		;63a0
	call L_6436		;63a3
	call 01d17h		;63a6   ; -> motor L_1D17
	jp L_648B		;63a9
L_63AC:
	call L_63BD		;63ac
	call 03544h		;63af   ; -> motor L_3544
	call L_63CA		;63b2
	ld e,l			;63b5
	ld d,h			;63b6
	ld hl,(0ce8dh)		;63b7   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	jp L_637D		;63ba
L_63BD:
	ld a,(0c880h)		;63bd   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;63c0   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;63c3   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;63c6
	ret			;63c9
L_63CA:
	ld a,(0c893h)		;63ca
	or a			;63cd
	ret z			;63ce
	push de			;63cf
	ld de,01125h		;63d0   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;63d3   ; -> motor lee_variable
	pop de			;63d6
	or a			;63d7
	jr nz,L_63E0		;63d8
	ld a,014h		;63da   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;63dc   ; -> motor suma_a_hl_m
	ret			;63df
L_63E0:
	ld hl,00019h		;63e0
	ret			;63e3
L_63E4:
	call 01d17h		;63e4   ; -> motor L_1D17
	ld de,06fd8h		;63e7
	jr L_63FE		;63ea
L_63EC:
	call 01d17h		;63ec   ; -> motor L_1D17
	ld de,01043h		;63ef   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;63f2   ; -> motor lee_variable
	or a			;63f5
	ld de,06fc2h		;63f6
	jr z,L_63FE		;63f9
	ld de,06ff6h		;63fb
L_63FE:
	push de			;63fe
	call L_62CF		;63ff
	call L_6330		;6402
	call 005bdh		;6405   ; -> motor espera_cuadro_m
	ld a,092h		;6408
	call 00257h		;640a   ; -> motor L_0257
	pop de			;640d
	call 01ab4h		;640e   ; -> motor L_1AB4
	jr $+122		;6411
L_6413:
	call L_63BD		;6413
	push af			;6416
	call 03531h		;6417   ; -> motor entrada_c3a0
	inc hl			;641a
	ld c,l			;641b
	ld b,h			;641c
	ld e,(hl)			;641d
	inc hl			;641e
	ld d,(hl)			;641f
	pop af			;6420
	call 03549h		;6421   ; -> motor L_3549
	ex de,hl			;6424
	call L_637D		;6425
	ret			;6428
L_6429:
	xor a			;6429
	sbc hl,de		;642a
	ld (0ce8dh),hl		;642c   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	call L_60E6		;642f
	call 005bdh		;6432   ; -> motor espera_cuadro_m
	ret			;6435
L_6436:
	ld a,(0c880h)		;6436   ; A = la entrada (byte_de_tabla)
	ld hl,(0c884h)		;6439   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;643c   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;643f
	call 03531h		;6442   ; -> motor entrada_c3a0
	ld a,(hl)			;6445
	and 003h		;6446   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6448   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x644b..0x6453  (8 bytes)
DATA_644B:
	defb 053h,064h,053h,064h,072h,064h,07ch,064h	; 644b  SdSdrd|d

; ======================================================================
; CODIGO 0x6453..0x647d  (42 bytes)
; ======================================================================


L_6453:
	ld a,(0c0c9h)		;6453
	call 03531h		;6456   ; -> motor entrada_c3a0
	ld (hl),001h		;6459
L_645B:
	inc hl			;645b
	ld c,(hl)			;645c
	inc hl			;645d
	ld b,(hl)			;645e
	inc bc			;645f
	ld (hl),b			;6460
	dec hl			;6461
	ld (hl),c			;6462
	ld de,01400h		;6463
	ld a,(0c0c9h)		;6466
	call 009fah		;6469   ; -> motor suma_a_de_m
	ld a,001h		;646c   ; A = el valor (pon_variable)
	call 018e1h		;646e   ; -> motor pon_variable
	ret			;6471
L_6472:
	ld a,(0c0c9h)		;6472
	call 03531h		;6475   ; -> motor entrada_c3a0
	ld (hl),002h		;6478
	jr L_645B		;647a
L_647C:
	ret			;647c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x647d..0x648b  (14 bytes)
DATA_647D:
	defb 006h,003h,021h,054h,0c1h,023h,07eh,0feh,0ffh,0c8h,010h,0f9h,037h,0c9h	; 647d  ..!T.#~.....7.

; ======================================================================
; CODIGO 0x648b..0x64ff  (116 bytes)
; ======================================================================


L_648B:
	call L_63BD		;648b
	cp 0ffh		;648e
	jr z,L_649C		;6490
	ld hl,0721eh		;6492
	call 00a28h		;6495   ; -> motor palabra_a_de
	call 01ab4h		;6498   ; -> motor L_1AB4
	ret			;649b
L_649C:
	ret			;649c
L_649D:
	xor a			;649d
	ld hl,0c880h		;649e
	ld (hl),a			;64a1
	ld de,0c881h		;64a2
	ld bc,0001fh		;64a5
	ldir		;64a8
	ret			;64aa
L_64AB:
	ld a,(0c028h)		;64ab   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;64ae
	ld (0c160h),a		;64b0   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	ld a,002h		;64b3
	ld (0c0d2h),a		;64b5
	ld (0c0cdh),a		;64b8
	call L_6008		;64bb
	call L_6563		;64be
	call L_650D		;64c1
	call 01d17h		;64c4   ; -> motor L_1D17
	ld de,06155h		;64c7
	call 01ab4h		;64ca   ; -> motor L_1AB4
	call L_60F9		;64cd
L_64D0:
	call 01d17h		;64d0   ; -> motor L_1D17
	ld de,06df4h		;64d3
	ld a,(0c816h)		;64d6
	or a			;64d9
	jr z,L_64DF		;64da
	ld de,06ef3h		;64dc
L_64DF:
	call 01ab4h		;64df   ; -> motor L_1AB4
	ld hl,06516h		;64e2
	ld de,028bch		;64e5
	ld bc,004a8h		;64e8
	call L_6016		;64eb
	call 01d17h		;64ee   ; -> motor L_1D17
	ld a,(0c800h)		;64f1
	and 003h		;64f4   ; A = la entrada de la tabla (salta_tabla)
	ld (0c80fh),a		;64f6
	ld hl,064ffh		;64f9
	call 009ffh		;64fc   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x64ff..0x6507  (8 bytes)
DATA_64FF:
	defb 0a5h,065h,0d6h,065h,007h,066h,031h,066h	; 64ff  .e.e.f1f

; ======================================================================
; CODIGO 0x6507..0x6516  (15 bytes)
; ======================================================================


L_6507:
	ld de,010b4h		;6507
	xor a			;650a
	jr L_6512		;650b
L_650D:
	ld de,010b4h		;650d
	ld a,001h		;6510
L_6512:
	call 018e1h		;6512   ; -> motor pon_variable
	ret			;6515

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6516..0x6540  (42 bytes)
DATA_6516:
	defb 020h,065h,026h,065h,02fh,065h,038h,065h,03eh,065h,028h,0bch,060h,06eh,067h,0ffh	; 6516   e&e/e8e>e(.`ng.
	defb 048h,0bch,068h,069h,06dh,062h,068h,067h,0ffh,080h,0bch,05bh,06eh,065h,065h,05eh	; 6526  H.himbhg...[nee^
	defb 06dh,0ffh,0b8h,0bch,05eh,067h,05dh,0ffh,0ffh,0ffh	; 6536  m...^g]...

; ======================================================================
; CODIGO 0x6540..0x6655  (277 bytes)
; ======================================================================


L_6540:
	ld hl,07060h		;6540
	ld de,0b010h		;6543
	ld a,(0c816h)		;6546
	or a			;6549
	jr z,L_6552		;654a
	ld hl,00098h		;654c
	ld de,03830h		;654f
L_6552:
	ld bc,03838h		;6552   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;6555   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6558
	add a,a			;6559
	or 002h		;655a   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;655c   ; -> motor copia_hmmm_nucleo
	call 005bdh		;655f   ; -> motor espera_cuadro_m
	ret			;6562
L_6563:
	ld hl,0c860h		;6563
	ld bc,00b0bh		;6566
L_6569:
	push bc			;6569
	push hl			;656a
	ld a,c			;656b
	sub b			;656c   ; A = la entrada (byte_de_tabla)
	ld hl,06655h		;656d   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6570   ; -> motor byte_de_tabla_m
	ld (0c808h),a		;6573
	call 03531h		;6576   ; -> motor entrada_c3a0
	ld a,(hl)			;6579
	or a			;657a
	ld a,(0c808h)		;657b
	jr z,L_6582		;657e
	ld a,0ffh		;6580
L_6582:
	pop hl			;6582
	ld (hl),a			;6583
	inc hl			;6584
	pop bc			;6585
	djnz L_6569		;6586
	ld (hl),0ffh		;6588
	ld hl,06660h		;658a
	ld de,0c86ch		;658d
	ld bc,0000ah		;6590
	ldir		;6593
	ex de,hl			;6595
	ld (hl),0ffh		;6596
	inc hl			;6598
	ld (hl),0ffh		;6599
	ld de,010dah		;659b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;659e   ; -> motor lee_variable
	ld (0c816h),a		;65a1
	ret			;65a4
L_65A5:
	call L_669A		;65a5
	ld a,00bh		;65a8
	ld hl,0c860h		;65aa
	ld de,0666ah		;65ad
	ld bc,01810h		;65b0
	call L_671A		;65b3
	ld a,00bh		;65b6
	ld hl,0c860h		;65b8
	ld de,0666ah		;65bb
	ld b,005h		;65be
	call L_6758		;65c0
	call L_60F9		;65c3
	ld a,00bh		;65c6
	ld hl,0c860h		;65c8
	ld de,0666ah		;65cb
	ld bc,01810h		;65ce
	call L_67D8		;65d1
	jr L_6612		;65d4
L_65D6:
	call L_669A		;65d6
	ld a,00ah		;65d9
	ld hl,0c86ch		;65db
	ld de,06682h		;65de
	ld bc,01010h		;65e1
	call L_671A		;65e4
	ld a,00ah		;65e7
	ld hl,0c86ch		;65e9
	ld de,06682h		;65ec
	ld b,003h		;65ef
	call L_6758		;65f1
	call L_60F9		;65f4
	ld a,00ah		;65f7
	ld hl,0c86ch		;65f9
	ld de,06682h		;65fc
	ld bc,01010h		;65ff
	call L_67D8		;6602
	jr L_6612		;6605
L_6607:
	call L_6B05		;6607
	ld a,002h		;660a
	ld (0c0d2h),a		;660c
	ld (0c0cdh),a		;660f
L_6612:
	ld a,(0c028h)		;6612   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6615
	push af			;6617
	xor 001h		;6618
	ld b,a			;661a
	pop af			;661b
	add a,a			;661c
	add a,a			;661d
	or b			;661e   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;661f   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;6622   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;6625   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;6628   ; -> motor copia_hmmm_nucleo
	call L_6540		;662b
	jp L_64D0		;662e
L_6631:
	ld de,0615fh		;6631
	call 01ab4h		;6634   ; -> motor L_1AB4
	call L_6507		;6637
	call 01d17h		;663a   ; -> motor L_1D17
	ld bc,0ce8dh		;663d   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;6640   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;6643   ; A = el valor (pon_variable)
	call 018e1h		;6644   ; -> motor pon_variable
	inc bc			;6647
	inc de			;6648
	ld a,(bc)			;6649   ; A = el valor (pon_variable)
	call 018e1h		;664a   ; -> motor pon_variable
	xor a			;664d
	ld (0c0d2h),a		;664e
	ld (0c0cdh),a		;6651
	ret			;6654

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6655..0x669a  (69 bytes)
DATA_6655:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 6655  ................
	defb 011h,012h,013h,014h,015h,020h,038h,020h,070h,020h,0a8h,03ch,038h,03ch,070h,03ch	; 6665  ..... 8 p .<8<p<
	defb 0a8h,058h,038h,058h,070h,058h,0a8h,074h,038h,074h,070h,074h,0a8h,020h,050h,020h	; 6675  .X8XpX.t8tpt. P
	defb 078h,020h,0a0h,03ch,050h,03ch,078h,03ch,0a0h,058h,050h,058h,078h,058h,0a0h,074h	; 6685  x .<P<x<.XPXxX.t
	defb 050h,074h,09ch,074h,09ch	; 6695

; ======================================================================
; CODIGO 0x669a..0x670e  (116 bytes)
; ======================================================================


L_669A:
	ld a,(0c800h)		;669a
	and 001h		;669d
	add a,a			;669f
	ld hl,0670eh		;66a0
	call 00a28h		;66a3   ; -> motor palabra_a_de
	ld c,(hl)			;66a6
	inc hl			;66a7
	ld b,(hl)			;66a8   ; BC = ancho x alto (rellena)
	ex de,hl			;66a9
	ld a,(0c028h)		;66aa   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;66ad   ; D = la pagina (rellena)
	ld a,022h		;66ae   ; A = el byte de color (dos puntos) (rellena)
	push hl			;66b0
	push bc			;66b1
	call 00ed0h		;66b2   ; -> motor rellena
	pop de			;66b5
	pop hl			;66b6
	ld c,003h		;66b7   ; C = color (marco)
	ld a,(0c028h)		;66b9   ; A = la pagina (marco)
	call 00ea2h		;66bc   ; -> motor marco_nucleo
	ld a,(0c800h)		;66bf
	and 001h		;66c2
	ld hl,06716h		;66c4
	call 00a28h		;66c7   ; -> motor palabra_a_de
	call L_66FC		;66ca
	ld a,(0c800h)		;66cd
	and 003h		;66d0   ; A = la entrada (palabra_de_tabla)
	ld hl,06516h		;66d2   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;66d5   ; -> motor palabra_de_tabla_m
	inc hl			;66d8
	inc hl			;66d9
	ld bc,00102h		;66da
	call 0380ah		;66dd   ; -> motor L_380A
	call L_66FC		;66e0
	ld hl,0653ah		;66e3
	ld a,(0c800h)		;66e6
	cp 002h		;66e9
	ret nc			;66eb
	ld de,0a878h		;66ec
	or a			;66ef
	jr z,L_66F5		;66f0
	ld de,09c78h		;66f2
L_66F5:
	ld bc,00102h		;66f5
	call 0380ah		;66f8   ; -> motor L_380A
	ret			;66fb
L_66FC:
	ld a,0ech		;66fc
	push af			;66fe
	ld a,(0c028h)		;66ff   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;6702
	ld c,002h		;6703
	pop af			;6705
	call 03783h		;6706   ; -> motor letra_fuente_1_nucleo
	ld a,d			;6709
	add a,008h		;670a
	ld d,a			;670c
	ret			;670d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x670e..0x671a  (12 bytes)
DATA_670E:
	defb 008h,020h,090h,0b8h,008h,038h,090h,090h,010h,068h,010h,060h	; 670e  . ...8...h.`

; ======================================================================
; CODIGO 0x671a..0x696b  (593 bytes)
; ======================================================================


L_671A:
	ld (0c884h),bc		;671a
	ld (0c882h),de		;671e
	ld b,a			;6722
	ld c,b			;6723
L_6724:
	push bc			;6724
	push hl			;6725
	ld a,c			;6726
	sub b			;6727   ; A = la entrada (byte_de_tabla)
	push af			;6728
	call 00a09h		;6729   ; -> motor byte_de_tabla_m
	cp 0ffh		;672c
	jr z,L_6753		;672e
	call 0353bh		;6730   ; -> motor L_353B
L_6733:
	pop af			;6733
	push hl			;6734
	ld hl,(0c882h)		;6735
	call 00a28h		;6738   ; -> motor palabra_a_de
	pop hl			;673b
	ld bc,(0c884h)		;673c   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6740   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 003h		;6743
	add a,a			;6745
	add a,a			;6746
	add a,a			;6747
	add a,a			;6748
	or 0c8h		;6749   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;674b   ; -> motor copia_lmmm_nucleo
	pop hl			;674e
	pop bc			;674f
	djnz L_6724		;6750
	ret			;6752
L_6753:
	ld hl,0d850h		;6753
	jr L_6733		;6756
L_6758:
	ld (0c886h),de		;6758
	ld (0c882h),hl		;675c
	ld c,a			;675f
	ld a,b			;6760
	ld (0c808h),a		;6761
	ld a,(0c028h)		;6764   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6767
	ld (0c160h),a		;6769   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	ld b,c			;676c
L_676D:
	push bc			;676d
	ld a,c			;676e
	sub b			;676f
	push af			;6770
	ld hl,(0c886h)		;6771
	call 00a28h		;6774   ; -> motor palabra_a_de
	call L_67B0		;6777
	pop af			;677a
	ld hl,(0c882h)		;677b   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;677e   ; -> motor byte_de_tabla_m
	cp 0ffh		;6781
	jr z,L_67D3		;6783
	call 03544h		;6785   ; -> motor L_3544
L_6788:
	push de			;6788
	ld e,l			;6789
	ld d,h			;678a
	call 00b68h		;678b   ; -> motor hl_a_bcd
	ld (0c809h),de		;678e
	ld a,c			;6792
	ld (0c80bh),a		;6793
	pop de			;6796
	ld a,(0c808h)		;6797
	cp 005h		;679a
	jr nz,L_67A6		;679c
	ld hl,0c80bh		;679e
	call 02fdeh		;67a1   ; -> motor L_2FDE
	jr L_67AC		;67a4
L_67A6:
	ld hl,0c80ah		;67a6
	call 02fd4h		;67a9   ; -> motor L_2FD4
L_67AC:
	pop bc			;67ac
	djnz L_676D		;67ad
	ret			;67af
L_67B0:
	ld a,(0c800h)		;67b0
	or a			;67b3
	jr nz,L_67BB		;67b4
	ld a,d			;67b6
	sub 00ch		;67b7
	jr L_67BE		;67b9
L_67BB:
	ld a,d			;67bb
	sub 008h		;67bc
L_67BE:
	ld d,a			;67be
	ld a,e			;67bf
	add a,010h		;67c0
	ld e,a			;67c2
	ld a,(0c028h)		;67c3   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;67c6
	ld c,002h		;67c7
	ld a,0e2h		;67c9
	call 03783h		;67cb   ; -> motor letra_fuente_1_nucleo
	ld a,d			;67ce
	add a,008h		;67cf
	ld d,a			;67d1
	ret			;67d2
L_67D3:
	ld hl,00000h		;67d3
	jr L_6788		;67d6
L_67D8:
	ld (0c889h),a		;67d8
	ld (0c882h),hl		;67db
	ld (0c886h),de		;67de
	ld (0c884h),bc		;67e2
	ld a,00bh		;67e6
	ld (0c888h),a		;67e8
	call L_68A8		;67eb
	xor a			;67ee
	call L_6A79		;67ef
	call L_6AD1		;67f2
	call 005bdh		;67f5   ; -> motor espera_cuadro_m
L_67F8:
	call 00b81h		;67f8   ; -> motor lee_mandos_m
	ld hl,0c888h		;67fb
	ld a,(0c01ah)		;67fe   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6801
	jr c,L_681A		;6802
	rra			;6804
	jr c,L_682B		;6805
	rra			;6807
	jr c,L_683E		;6808
	rra			;680a
	jr c,L_686C		;680b
	rra			;680d
	jp c,L_68B2		;680e
	rra			;6811
	jp c,L_69D8		;6812
L_6815:
	call 005bdh		;6815   ; -> motor espera_cuadro_m
	jr L_67F8		;6818
L_681A:
	call L_6A9C		;681a
	ld a,(hl)			;681d
	ld b,a			;681e
	sub 003h		;681f
	jr nc,L_6826		;6821
	ld a,b			;6823
	add a,009h		;6824
L_6826:
	and 00fh		;6826
	ld (hl),a			;6828
	jr L_688B		;6829
L_682B:
	call L_6A9C		;682b
	ld a,(hl)			;682e
	ld b,a			;682f
	add a,003h		;6830
	cp 00ch		;6832
	jr c,L_6839		;6834
	ld a,b			;6836
	sub 009h		;6837
L_6839:
	and 00fh		;6839
	ld (hl),a			;683b
	jr L_688B		;683c
L_683E:
	call L_6A9C		;683e
	ld a,(hl)			;6841
	or a			;6842
	jr z,L_6865		;6843
	cp 003h		;6845
	jr z,L_6865		;6847
	cp 006h		;6849
	jr z,L_6865		;684b
	cp 009h		;684d
	jr z,L_6865		;684f
	dec a			;6851
	and 00fh		;6852
	ld (hl),a			;6854
	ld b,a			;6855
	ld a,(0c800h)		;6856
	dec a			;6859
	jr nz,L_688B		;685a
	ld a,b			;685c
	cp 00ah		;685d
	jr nz,L_688B		;685f
	ld (hl),009h		;6861
	jr L_688B		;6863
L_6865:
	add a,002h		;6865
	and 00fh		;6867
	ld (hl),a			;6869
	jr L_688B		;686a
L_686C:
	call L_6A9C		;686c
	ld a,(hl)			;686f
	cp 002h		;6870
	jr z,L_6886		;6872
	cp 005h		;6874
	jr z,L_6886		;6876
	cp 008h		;6878
	jr z,L_6886		;687a
	cp 00bh		;687c
	jr z,L_6886		;687e
	inc a			;6880
	and 00fh		;6881
	ld (hl),a			;6883
	jr L_688B		;6884
L_6886:
	sub 002h		;6886
	and 00fh		;6888
	ld (hl),a			;688a
L_688B:
	ld a,064h		;688b
	call 00257h		;688d   ; -> motor L_0257
	call L_68A8		;6890
	call L_6A79		;6893
	call L_6AD1		;6896
	ld hl,(0c882h)		;6899
	call L_6AFB		;689c
	call L_6142		;689f
	call L_60F9		;68a2
	jp L_6815		;68a5
L_68A8:
	ld a,(0c889h)		;68a8
	ld b,a			;68ab
	ld a,(hl)			;68ac
	cp b			;68ad
	ret nz			;68ae
	ld (hl),00bh		;68af
	ret			;68b1
L_68B2:
	ld a,065h		;68b2
	call 00257h		;68b4   ; -> motor L_0257
	call L_69DC		;68b7
	jp z,L_69D8		;68ba
	call 01d17h		;68bd   ; -> motor L_1D17
	ld a,(0c800h)		;68c0
	or a			;68c3
	jp nz,L_6977		;68c4
	ld hl,0c860h		;68c7
	call L_6AFB		;68ca
	ld a,(0c0c9h)		;68cd
	cp 0ffh		;68d0
	jp z,L_6A62		;68d2
	ld a,(0c0c9h)		;68d5
	call L_6169		;68d8
	ld a,(0c810h)		;68db
	dec a			;68de
	jp z,L_6A38		;68df
	ld a,(0c0c9h)		;68e2
	call L_619C		;68e5
	ld a,(0c810h)		;68e8
	dec a			;68eb
	jp z,L_6A62		;68ec
	dec a			;68ef
	jp z,L_6A46		;68f0
	ld a,(0c888h)		;68f3   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0c860h		;68f6
	call 009f5h		;68f9   ; -> motor suma_a_hl_m
	ld (hl),0ffh		;68fc
	call L_6AC2		;68fe
	call L_6A9C		;6901
	call L_6AD1		;6904
	ld hl,00000h		;6907
	ld (0c808h),hl		;690a
	xor a			;690d
	ld (0c80ah),a		;690e
	ld a,(0c888h)		;6911
	ld hl,0666ah		;6914
	call 00a28h		;6917   ; -> motor palabra_a_de
	ld a,d			;691a
	sub 004h		;691b
	ld d,a			;691d
	ld a,e			;691e
	add a,010h		;691f
	ld e,a			;6921
	ld hl,0c80ah		;6922
	call 02fdeh		;6925   ; -> motor L_2FDE
	call 01d17h		;6928   ; -> motor L_1D17
	ld a,(0c0c9h)		;692b
	call 03544h		;692e   ; -> motor L_3544
	call L_61C0		;6931
	ld hl,0c150h		;6934
	call L_6A6D		;6937
	jp c,L_6A06		;693a
	ld a,(0c0c9h)		;693d
	ld (hl),a			;6940
	call 03531h		;6941   ; -> motor entrada_c3a0
	ld (hl),001h		;6944
	call L_695A		;6946
	ld a,(0c0c9h)		;6949
	ld de,01400h		;694c
	call 009fah		;694f   ; -> motor suma_a_de_m
	ld a,001h		;6952   ; A = el valor (pon_variable)
	call 018e1h		;6954   ; -> motor pon_variable
	jp L_6815		;6957
L_695A:
	ld a,(0c0c9h)		;695a
	cp 00ch		;695d
	ret nc			;695f
	push hl			;6960
	ld hl,0696bh		;6961   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6964   ; -> motor byte_de_tabla_m
	pop hl			;6967
	inc hl			;6968
	ld (hl),a			;6969
	ret			;696a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x696b..0x6977  (12 bytes)
DATA_696B:
	defb 064h,05ah,055h,050h,04bh,046h,041h,03ch,037h,032h,02dh,028h	; 696b  dZUPKFA<72-(

; ======================================================================
; CODIGO 0x6977..0x6c2e  (695 bytes)
; ======================================================================


L_6977:
	ld hl,0c86ch		;6977
	call L_6AFB		;697a
	ld a,(0c0c9h)		;697d
	call L_6169		;6980
	ld a,(0c810h)		;6983
	dec a			;6986
	jp z,L_6A38		;6987
	dec a			;698a
	jp z,L_6A2A		;698b
	ld a,(0c0c9h)		;698e
	call 03544h		;6991   ; -> motor L_3544
	call L_61C0		;6994
	ld a,(0c0c9h)		;6997
	call 03531h		;699a   ; -> motor entrada_c3a0
	inc hl			;699d
	ld e,(hl)			;699e
	inc hl			;699f
	ld d,(hl)			;69a0
	inc de			;69a1
	ld (hl),d			;69a2
	dec hl			;69a3
	ld (hl),e			;69a4
	ld a,(0c0c9h)		;69a5
	call 03531h		;69a8   ; -> motor entrada_c3a0
	ld a,(hl)			;69ab
	cp 002h		;69ac
	jr z,L_69E2		;69ae
	or a			;69b0
	jr nz,L_69C4		;69b1
	ld hl,0c155h		;69b3
	call L_6A6D		;69b6
	jr c,L_6A06		;69b9
	ld a,(0c0c9h)		;69bb
	ld (hl),a			;69be
	call 03531h		;69bf   ; -> motor entrada_c3a0
	ld (hl),001h		;69c2
L_69C4:
	ld a,(0c0c9h)		;69c4
	ld de,01400h		;69c7
	call 009fah		;69ca   ; -> motor suma_a_de_m
	ld a,001h		;69cd   ; A = el valor (pon_variable)
	call 018e1h		;69cf   ; -> motor pon_variable
	call L_6142		;69d2
	jp L_6815		;69d5
L_69D8:
	call 01d17h		;69d8   ; -> motor L_1D17
	ret			;69db
L_69DC:
	ld a,(0c888h)		;69dc
	cp 00bh		;69df
	ret			;69e1
L_69E2:
	ld a,(0c0c9h)		;69e2
	call 03531h		;69e5   ; -> motor entrada_c3a0
	ld (hl),002h		;69e8
	call L_695A		;69ea
	ld a,(0c800h)		;69ed
	or a			;69f0
	jr nz,L_69F8		;69f1
	ld a,0ffh		;69f3
	ld (0c0c9h),a		;69f5
L_69F8:
	ld de,06edah		;69f8
	ld a,(0c816h)		;69fb
	or a			;69fe
	jr z,L_6A54		;69ff
	ld de,06f98h		;6a01
	jr L_6A54		;6a04
L_6A06:
	ld a,(0c0c9h)		;6a06
	call 03531h		;6a09   ; -> motor entrada_c3a0
	ld (hl),002h		;6a0c
	call L_695A		;6a0e
	ld a,(0c800h)		;6a11
	or a			;6a14
	jr nz,L_6A1C		;6a15
	ld a,0ffh		;6a17
	ld (0c0c9h),a		;6a19
L_6A1C:
	ld de,06e62h		;6a1c
	ld a,(0c816h)		;6a1f
	or a			;6a22
	jr z,L_6A54		;6a23
	ld de,06f2fh		;6a25
	jr L_6A54		;6a28
L_6A2A:
	ld de,06e82h		;6a2a
	ld a,(0c816h)		;6a2d
	or a			;6a30
	jr z,L_6A54		;6a31
	ld de,06f4bh		;6a33
	jr L_6A54		;6a36
L_6A38:
	ld de,06e09h		;6a38
	ld a,(0c816h)		;6a3b
	or a			;6a3e
	jr z,L_6A54		;6a3f
	ld de,06f04h		;6a41
	jr L_6A54		;6a44
L_6A46:
	ld de,06e31h		;6a46
	ld a,(0c816h)		;6a49
	or a			;6a4c
	jr z,L_6A54		;6a4d
	ld de,06f17h		;6a4f
	jr L_6A54		;6a52
L_6A54:
	ld a,092h		;6a54
	call 00257h		;6a56   ; -> motor L_0257
	call 01ab4h		;6a59   ; -> motor L_1AB4
	call L_6142		;6a5c
	jp L_6815		;6a5f
L_6A62:
	ld a,092h		;6a62
	call 00257h		;6a64   ; -> motor L_0257
	call L_6142		;6a67
	jp L_6815		;6a6a
L_6A6D:
	ld b,003h		;6a6d
	dec hl			;6a6f
L_6A70:
	inc hl			;6a70
	ld a,(hl)			;6a71
	cp 0ffh		;6a72
	ret z			;6a74
	djnz L_6A70		;6a75
	scf			;6a77
	ret			;6a78
L_6A79:
	ld a,(0c888h)		;6a79
	and 00fh		;6a7c   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c886h)		;6a7e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6a81   ; -> motor palabra_de_tabla_m
	ld a,h			;6a84
	sub 004h		;6a85
	ld h,a			;6a87
	ld de,00058h		;6a88   ; DE = a (x, y) (copia_lmmm)
	ld bc,02010h		;6a8b   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6a8e   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rra			;6a91
	rra			;6a92
	rra			;6a93
	and 0c0h		;6a94
	or 030h		;6a96   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6a98   ; -> motor copia_lmmm_nucleo
	ret			;6a9b
L_6A9C:
	push hl			;6a9c
	ld a,(0c888h)		;6a9d
	and 00fh		;6aa0
	ld hl,(0c886h)		;6aa2
	call 00a28h		;6aa5   ; -> motor palabra_a_de
	ld a,d			;6aa8
	sub 004h		;6aa9
	ld d,a			;6aab
	ld hl,00058h		;6aac
	ld bc,02010h		;6aaf   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6ab2   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6ab5
	add a,a			;6ab6
	add a,a			;6ab7
	add a,a			;6ab8
	and 030h		;6ab9
	or 0c0h		;6abb   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6abd   ; -> motor copia_lmmm_nucleo
	pop hl			;6ac0
	ret			;6ac1
L_6AC2:
	ld hl,0d850h		;6ac2   ; HL = desde (x, y) (copia_lmmm)
	ld de,00458h		;6ac5   ; DE = a (x, y) (copia_lmmm)
	ld bc,01810h		;6ac8   ; BC = ancho x alto (copia_lmmm)
	ld a,0f0h		;6acb   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6acd   ; -> motor copia_lmmm_nucleo
	ret			;6ad0
L_6AD1:
	ld a,(0c888h)		;6ad1
	and 00fh		;6ad4   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c886h)		;6ad6   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6ad9   ; -> motor palabra_de_tabla_m
	dec h			;6adc
	dec h			;6add
	ld de,(0c884h)		;6ade
	ld a,004h		;6ae2
	add a,d			;6ae4
	ld d,a			;6ae5
	ld a,(0c888h)		;6ae6
	and 00fh		;6ae9
	cp 00bh		;6aeb
	jr nz,L_6AF2		;6aed
	ld de,01c10h		;6aef
L_6AF2:
	ld c,005h		;6af2   ; C = color (marco)
	ld a,(0c028h)		;6af4   ; A = la pagina (marco)
	call 00ea2h		;6af7   ; -> motor marco_nucleo
	ret			;6afa
L_6AFB:
	ld a,(0c888h)		;6afb   ; A = la entrada (byte_de_tabla)
	call 00a09h		;6afe   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;6b01
	ret			;6b04
L_6B05:
	ld de,011a0h		;6b05   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6b08   ; -> motor lee_variable
	ld (0c8c3h),a		;6b0b
	ld a,(0c028h)		;6b0e   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;6b11   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call L_6B38		;6b14
	call L_60F9		;6b17
	call L_6DD9		;6b1a
	xor a			;6b1d
	ld (0c8c1h),a		;6b1e
	ld (0c810h),a		;6b21
	call L_6CC2		;6b24
L_6B27:
	call L_6C51		;6b27
	ld a,(0c810h)		;6b2a
	or a			;6b2d
	ret z			;6b2e
	dec a			;6b2f
	call z,L_6CF2		;6b30
	call 005bdh		;6b33   ; -> motor espera_cuadro_m
	jr L_6B27		;6b36
L_6B38:
	call L_6B5A		;6b38
	ld bc,00303h		;6b3b
L_6B3E:
	push bc			;6b3e
	ld a,c			;6b3f
	sub b			;6b40   ; A = la entrada (byte_de_tabla)
	ld (0c8c0h),a		;6b41
	ld hl,0c150h		;6b44   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6b47   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;6b4a
	call L_6B82		;6b4d
	call L_6BA4		;6b50
	call L_6BCF		;6b53
	pop bc			;6b56
	djnz L_6B3E		;6b57
	ret			;6b59
L_6B5A:
	ld hl,02030h		;6b5a   ; HL = el sitio (x, y) (rellena)
	ld bc,0c040h		;6b5d   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;6b60   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6b63
	ld d,a			;6b65   ; D = la pagina (rellena)
	ld a,022h		;6b66   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;6b68   ; -> motor rellena
	ld hl,02030h		;6b6b
	ld de,0c040h		;6b6e   ; DE apunta a 0xC040 grupo_ptr (el grupo de carga)
	ld a,(0c028h)		;6b71   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6b74   ; A = la pagina (marco)
	ld c,003h		;6b76   ; C = color (marco)
	call 00ea2h		;6b78   ; -> motor marco_nucleo
	ld hl,06c34h		;6b7b
	call 037d6h		;6b7e   ; -> motor L_37D6
	ret			;6b81
L_6B82:
	ld a,(0c0c9h)		;6b82
	cp 0ffh		;6b85
	ld hl,0d850h		;6b87
	jr z,L_6B8F		;6b8a
	call 0353bh		;6b8c   ; -> motor L_353B
L_6B8F:
	call L_6C45		;6b8f
	ld a,(0c028h)		;6b92   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 003h		;6b95
	add a,a			;6b97
	add a,a			;6b98
	add a,a			;6b99
	add a,a			;6b9a
	or 0c8h		;6b9b   ; A = paginas y operacion logica (copia_lmmm)
	ld bc,01810h		;6b9d   ; BC = ancho x alto (copia_lmmm)
	call 00f92h		;6ba0   ; -> motor copia_lmmm_nucleo
	ret			;6ba3
L_6BA4:
	ld a,(0c0c9h)		;6ba4
	cp 0ffh		;6ba7
	ld de,00000h		;6ba9
	jr z,L_6BB5		;6bac
	call 03531h		;6bae   ; -> motor entrada_c3a0
	inc hl			;6bb1
	ld e,(hl)			;6bb2
	inc hl			;6bb3
	ld d,(hl)			;6bb4
L_6BB5:
	call 00b68h		;6bb5   ; -> motor hl_a_bcd
	ld a,e			;6bb8
	ld (0c808h),a		;6bb9
	ld a,d			;6bbc
	ld (0c809h),a		;6bbd
	call L_6C45		;6bc0
	ld hl,01808h		;6bc3
	add hl,de			;6bc6
	ex de,hl			;6bc7
	ld hl,0c809h		;6bc8
	call 02fd4h		;6bcb   ; -> motor L_2FD4
	ret			;6bce
L_6BCF:
	ld a,(0c0c9h)		;6bcf
	cp 0ffh		;6bd2
	ret z			;6bd4
	call 0354eh		;6bd5   ; -> motor L_354E
	ld a,(0c8c3h)		;6bd8
	or a			;6bdb
	jr z,L_6BE8		;6bdc
	ld de,01125h		;6bde   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6be1   ; -> motor lee_variable
	or a			;6be4
	jr nz,L_6BE8		;6be5
	add hl,hl			;6be7
L_6BE8:
	ex de,hl			;6be8
	call 00b68h		;6be9   ; -> motor hl_a_bcd
	ld a,e			;6bec
	ld (0c808h),a		;6bed
	ld a,d			;6bf0
	ld (0c809h),a		;6bf1
	call L_6C45		;6bf4
	ld hl,00010h		;6bf7
	add hl,de			;6bfa
	ex de,hl			;6bfb
	ld hl,06c3fh		;6bfc
	ld a,002h		;6bff
	ld (0c0d2h),a		;6c01
	ld (0c0cdh),a		;6c04
	call 03807h		;6c07   ; -> motor L_3807
	xor a			;6c0a
	ld (0c0d2h),a		;6c0b
	ld (0c0cdh),a		;6c0e
	call L_6C45		;6c11
	ld hl,01018h		;6c14
	add hl,de			;6c17
	ex de,hl			;6c18
	ld hl,06c43h		;6c19
	call 03807h		;6c1c   ; -> motor L_3807
	call L_6C45		;6c1f
	ld hl,01818h		;6c22
	add hl,de			;6c25
	ex de,hl			;6c26
	ld hl,0c809h		;6c27
	call 02fd4h		;6c2a   ; -> motor L_2FD4
	ret			;6c2d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6c2e..0x6c45  (23 bytes)
DATA_6C2E:
	defb 048h,030h,048h,068h,048h,0a0h,060h,038h,0ech,05bh,06eh,065h,065h,05eh,06dh,0ech	; 6c2e  H0HhH.`8.[nee^m.
	defb 0ffh,051h,050h,020h,0ffh,0e2h,0ffh	; 6c3e

; ======================================================================
; CODIGO 0x6c45..0x6df4  (431 bytes)
; ======================================================================


L_6C45:
	push hl			;6c45
	ld a,(0c8c0h)		;6c46
	ld hl,06c2eh		;6c49
	call 00a28h		;6c4c   ; -> motor palabra_a_de
	pop hl			;6c4f
	ret			;6c50
L_6C51:
	call 00b81h		;6c51   ; -> motor lee_mandos_m
	ld hl,0c8c1h		;6c54
	ld de,0c810h		;6c57
	ld a,(0c01ah)		;6c5a   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6c5d
	rra			;6c5e
	rra			;6c5f
	jr c,L_6C84		;6c60
	rra			;6c62
	jr c,L_6C77		;6c63
	rra			;6c65
	jr c,L_6C73		;6c66
	rra			;6c68
	jr c,L_6C70		;6c69
L_6C6B:
	call 005bdh		;6c6b   ; -> motor espera_cuadro_m
	jr L_6C51		;6c6e
L_6C70:
	xor a			;6c70
	ld (de),a			;6c71
	ret			;6c72
L_6C73:
	ld a,001h		;6c73
	ld (de),a			;6c75
	ret			;6c76
L_6C77:
	call L_6C9E		;6c77
	ld a,(hl)			;6c7a
	cp 002h		;6c7b
	jr c,L_6C81		;6c7d
	ld (hl),0ffh		;6c7f
L_6C81:
	inc (hl)			;6c81
	jr L_6C8E		;6c82
L_6C84:
	call L_6C9E		;6c84
	ld a,(hl)			;6c87
	or a			;6c88
	jr nz,L_6C8D		;6c89
	ld (hl),003h		;6c8b
L_6C8D:
	dec (hl)			;6c8d
L_6C8E:
	ld a,064h		;6c8e
	call 00257h		;6c90   ; -> motor L_0257
	call L_6CC2		;6c93
	call L_60F9		;6c96
	call 005bdh		;6c99   ; -> motor espera_cuadro_m
	jr L_6C6B		;6c9c
L_6C9E:
	push hl			;6c9e
	ld a,(0c8c1h)		;6c9f
	ld hl,06c2eh		;6ca2
	call 00a28h		;6ca5   ; -> motor palabra_a_de
	ld a,d			;6ca8
	sub 002h		;6ca9
	ld d,a			;6cab
	ld hl,00058h		;6cac
	ld bc,01c10h		;6caf   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6cb2   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rrca			;6cb5
	rrca			;6cb6
	rrca			;6cb7
	rrca			;6cb8
	and 030h		;6cb9
	or 0c0h		;6cbb   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6cbd   ; -> motor copia_lmmm_nucleo
	pop hl			;6cc0
	ret			;6cc1
L_6CC2:
	ld a,(0c8c1h)		;6cc2   ; A = la entrada (palabra_de_tabla)
	ld hl,06c2eh		;6cc5   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6cc8   ; -> motor palabra_de_tabla_m
	ld a,h			;6ccb
	sub 002h		;6ccc
	ld h,a			;6cce
	ld de,00058h		;6ccf
	ld bc,01c10h		;6cd2   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;6cd5   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rrca			;6cd8
	rrca			;6cd9
	and 0c0h		;6cda
	or 030h		;6cdc   ; A = paginas y operacion logica (copia_lmmm)
	push hl			;6cde
	push bc			;6cdf
	call 00f92h		;6ce0   ; -> motor copia_lmmm_nucleo
	pop de			;6ce3
	pop hl			;6ce4
	ld a,(0c028h)		;6ce5   ; A = la pagina (marco)
	ld c,005h		;6ce8   ; C = color (marco)
	jp 00ea2h		;6cea   ; -> motor marco_nucleo
L_6CED:
	ld a,092h		;6ced
	jp 00257h		;6cef   ; -> motor L_0257
L_6CF2:
	ld a,(0c8c1h)		;6cf2   ; A = la entrada (byte_de_tabla)
	ld hl,0c150h		;6cf5   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;6cf8   ; -> motor byte_de_tabla_m
	ld (0c0c9h),a		;6cfb
	cp 0ffh		;6cfe
	jr z,L_6CED		;6d00
	call 0354eh		;6d02   ; -> motor L_354E
	ld a,(0c8c3h)		;6d05
	or a			;6d08
	jr z,L_6D15		;6d09
	ld de,01125h		;6d0b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6d0e   ; -> motor lee_variable
	or a			;6d11
	jr nz,L_6D15		;6d12
	add hl,hl			;6d14
L_6D15:
	ex de,hl			;6d15
	ld hl,(0ce8dh)		;6d16   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	call L_637D		;6d19
	jr c,L_6D84		;6d1c
	ld a,(0c0c9h)		;6d1e
	call 03531h		;6d21   ; -> motor entrada_c3a0
	inc hl			;6d24
	ld e,(hl)			;6d25
	inc hl			;6d26
	ld d,(hl)			;6d27
	ld a,(0c0c9h)		;6d28
	call 03549h		;6d2b   ; -> motor L_3549
	ex de,hl			;6d2e
	call L_637D		;6d2f
	jr nc,L_6DAA		;6d32
	ld a,(0c0c9h)		;6d34
	call 0354eh		;6d37   ; -> motor L_354E
	ld a,(0c8c3h)		;6d3a
	or a			;6d3d
	jr z,L_6D4A		;6d3e
	ld de,01125h		;6d40   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6d43   ; -> motor lee_variable
	or a			;6d46
	jr nz,L_6D4A		;6d47
	add hl,hl			;6d49
L_6D4A:
	call L_61C0		;6d4a
	ld a,(0c0c9h)		;6d4d
	call 03531h		;6d50   ; -> motor entrada_c3a0
	inc hl			;6d53
	ld e,(hl)			;6d54
	inc hl			;6d55
	ld d,(hl)			;6d56
	push hl			;6d57
	ld a,(0c0c9h)		;6d58
	call 03549h		;6d5b   ; -> motor L_3549
	ex de,hl			;6d5e
	ld a,00ah		;6d5f   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;6d61   ; -> motor suma_a_hl_m
	call L_637D		;6d64
	jr c,L_6D6B		;6d67
	ld l,e			;6d69
	ld h,d			;6d6a
L_6D6B:
	ex de,hl			;6d6b
	pop hl			;6d6c
	ld (hl),d			;6d6d
	dec hl			;6d6e
	ld (hl),e			;6d6f
	ld a,(0c8c1h)		;6d70
	ld (0c8c0h),a		;6d73
	call L_6C9E		;6d76
	call L_6BA4		;6d79
	call L_6CC2		;6d7c
	ld a,065h		;6d7f
	jp 00257h		;6d81   ; -> motor L_0257
L_6D84:
	call 01d17h		;6d84   ; -> motor L_1D17
	ld de,06e09h		;6d87
	ld a,(0c816h)		;6d8a
	or a			;6d8d
	jr z,L_6D93		;6d8e
	ld de,06f04h		;6d90
L_6D93:
	ld a,(0c8c3h)		;6d93
	or a			;6d96
	jr z,L_6DC2		;6d97
	ld de,01043h		;6d99   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;6d9c   ; -> motor lee_variable
	or a			;6d9f
	ld de,06fc2h		;6da0
	jr z,L_6DC2		;6da3
	ld de,06ff6h		;6da5
	jr L_6DC2		;6da8
L_6DAA:
	call 01d17h		;6daa   ; -> motor L_1D17
	ld de,06ebch		;6dad
	ld a,(0c816h)		;6db0
	or a			;6db3
	jr z,L_6DB9		;6db4
	ld de,06f7bh		;6db6
L_6DB9:
	ld a,(0c8c3h)		;6db9
	or a			;6dbc
	jr z,L_6DC2		;6dbd
	ld de,06ff6h		;6dbf
L_6DC2:
	call L_6CED		;6dc2
	ld a,002h		;6dc5
	ld (0c0d2h),a		;6dc7
	ld (0c0cdh),a		;6dca
	call 01ab4h		;6dcd   ; -> motor L_1AB4
	xor a			;6dd0
	ld (0c0d2h),a		;6dd1
	ld (0c0cdh),a		;6dd4
	jr L_6DDC		;6dd7
L_6DD9:
	call 01d17h		;6dd9   ; -> motor L_1D17
L_6DDC:
	ld de,06e9bh		;6ddc
	ld a,(0c816h)		;6ddf
	or a			;6de2
	jr z,L_6DE8		;6de3
	ld de,06f61h		;6de5
L_6DE8:
	ld a,(0c8c3h)		;6de8
	or a			;6deb
	jr z,L_6DF1		;6dec
	ld de,06ff6h		;6dee
L_6DF1:
	jp 01ab4h		;6df1   ; -> motor L_1AB4

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6df4..0x7000  (524 bytes)
DATA_6DF4:
	defb 0ffh,01fh,002h,0f0h,0ffh,004h,0fah,087h,0fch,09dh,089h,080h,09ch,0a1h,07fh,0fch	; 6df4  ................
	defb 0a7h,0e5h,0f1h,0ffh,000h,0ffh,01fh,002h,0f0h,0ffh,004h,0fah,078h,001h,079h,0fch	; 6e04  ............x.y.
	defb 083h,09bh,0a1h,08ch,0fbh,0ffh,001h,0feh,096h,0aah,087h,0fah,079h,081h,07bh,0fch	; 6e14  ............y.{.
	defb 07dh,087h,07fh,0fch,0a7h,0e6h,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,01fh,002h	; 6e24  }...............
	defb 0f0h,07eh,0fch,0a1h,08bh,0a1h,07fh,0fch,0a7h,079h,0fch,0fah,0ffh,001h,0feh,078h	; 6e34  .~.......y.....x
	defb 006h,07eh,0a1h,089h,08dh,0fah,092h,083h,0fch,0fah,010h,075h,07dh,088h,081h,0a1h	; 6e44  .~.........u}...
	defb 099h,076h,07fh,0fch,0a7h,088h,0fbh,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,01fh	; 6e54  .v..............
	defb 002h,0f0h,0ffh,004h,0fah,096h,076h,096h,086h,0a1h,088h,0fbh,002h,003h,004h,089h	; 6e64  ......v.........
	defb 075h,09dh,087h,07bh,082h,0fch,0e6h,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,01fh	; 6e74  u..{............
	defb 002h,0f0h,082h,08ch,002h,003h,08dh,0fah,096h,076h,096h,086h,0a1h,082h,0fch,0e6h	; 6e84  .........v......
	defb 0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0ffh,009h,0ffh,01fh,002h,0f0h,087h,0fch,09dh	; 6e94  ................
	defb 089h,0fah,0aeh,0c2h,0d3h,0b1h,0fch,0ech,0e7h,0bbh,0deh,0ech,0b6h,0fch,080h,09ch	; 6ea4  ................
	defb 0a1h,07fh,0fch,0a7h,0e5h,0f1h,0ffh,000h,0ffh,01fh,002h,0f0h,082h,075h,085h,08dh	; 6eb4  .............u..
	defb 0fah,096h,076h,0c6h,0d3h,0e7h,0bbh,0deh,0ech,0b6h,0fch,07fh,087h,09ch,082h,0fch	; 6ec4  ..v.............
	defb 0e6h,0f1h,0ffh,003h,0ffh,000h,0ffh,01fh,002h,0f0h,0ffh,004h,0fah,002h,003h,004h	; 6ed4  ................
	defb 089h,075h,09dh,087h,07bh,082h,0fch,0e6h,0f1h,0ffh,001h,0ffh,003h,0ffh,000h,0f0h	; 6ee4  .u..{...........
	defb 0ffh,004h,07eh,0a1h,0fah,087h,0fch,09dh,089h,07fh,092h,080h,0e5h,0f1h,0ffh,000h	; 6ef4  ..~.............
	defb 0f0h,078h,001h,079h,0fch,083h,09bh,092h,081h,0a1h,099h,0e7h,0e7h,0e7h,0f1h,0ffh	; 6f04  .x.y............
	defb 003h,0ffh,000h,0f0h,082h,09dh,08dh,092h,083h,0fch,010h,075h,07dh,088h,081h,092h	; 6f14  ...........u}...
	defb 081h,0a1h,08bh,0e7h,0e7h,0e7h,0f1h,0ffh,003h,0ffh,000h,0f0h,096h,076h,096h,086h	; 6f24  .............v..
	defb 092h,081h,0a1h,08bh,0e7h,0e7h,0e7h,002h,003h,004h,090h,007h,09dh,086h,078h,07ah	; 6f34  ..............xz
	defb 092h,080h,0f1h,0ffh,003h,0ffh,000h,0f0h,082h,08ch,002h,003h,08dh,096h,076h,0fah	; 6f44  ..............v.
	defb 096h,086h,092h,081h,0a1h,0e7h,0e7h,0e7h,0f1h,0ffh,003h,0ffh,000h,0ffh,009h,0f0h	; 6f54  ................
	defb 087h,0fch,09dh,089h,0aeh,0c2h,0d3h,0b1h,0fch,0ech,0e7h,0bbh,0deh,0ech,0b6h,0fch	; 6f64  ................
	defb 07fh,092h,080h,0e5h,0f1h,0ffh,000h,0f0h,082h,09dh,08dh,096h,076h,0c6h,0d3h,0e7h	; 6f74  ............v...
	defb 0bbh,0deh,0ech,0b6h,0fch,07fh,086h,092h,080h,07ch,087h,0fch,0e7h,0e7h,0e7h,0f1h	; 6f84  .........|......
	defb 0ffh,003h,0ffh,000h,0f0h,002h,003h,004h,090h,007h,09dh,086h,078h,07ah,092h,080h	; 6f94  ............xz..
	defb 0f1h,0ffh,003h,0ffh,000h,0ffh,01fh,004h,0f0h,0b2h,0b7h,0d2h,0d7h,0fah,08fh,0fch	; 6fa4  ................
	defb 09dh,0a1h,087h,0fch,0b6h,0c9h,0b7h,0b0h,0e5h,0f1h,0ffh,006h,0ffh,000h,0ffh,01fh	; 6fb4  ................
	defb 004h,0f0h,0afh,0b0h,0c2h,0b0h,0fch,0fah,0bah,0d2h,0c9h,0b8h,0d8h,0f1h,0ffh,001h	; 6fc4  ................
	defb 0ffh,003h,0ffh,000h,0ffh,01fh,004h,0f0h,0ach,0e1h,0c4h,0fdh,0ach,0bdh,0fch,0b7h	; 6fd4  ................
	defb 0e6h,0feh,0cdh,0adh,0fah,0cdh,0bdh,0c9h,0b8h,0d8h,0fbh,0f1h,0ffh,001h,0ffh,003h	; 6fe4  ................
	defb 0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ff4  ............
