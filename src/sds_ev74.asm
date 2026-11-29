; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev74 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x619a  (410 bytes)
; ======================================================================


L_6000:
	ei			;6000
	ld a,(0c028h)		;6001   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
L_6004:
	ld (0c160h),a		;6004   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call 032aah		;6007   ; -> motor L_32AA
	call 020d7h		;600a   ; -> motor L_20D7
	call 01d17h		;600d   ; -> motor L_1D17
	ld a,09bh		;6010
	call 00257h		;6012   ; -> motor L_0257
	call L_6089		;6015
L_6018:
	call 00b81h		;6018   ; -> motor lee_mandos_m
	call L_61AA		;601b
	ld a,(0c900h)		;601e
	or a			;6021
	jr nz,L_6058		;6022
	ld a,(0c94ch)		;6024
	cp 002h		;6027
	call z,L_6038		;6029
	call L_60F7		;602c
	call 005bdh		;602f   ; -> motor espera_cuadro_m
	ld hl,0c94dh		;6032
	inc (hl)			;6035
	jr L_6018		;6036
L_6038:
	ld de,011ach		;6038   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;603b   ; -> motor lee_variable
	or a			;603e
	ret nz			;603f
	pop hl			;6040
	ld de,011ach		;6041   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,001h		;6044   ; A = el valor (pon_variable)
	call 018e1h		;6046   ; -> motor pon_variable
	ld a,080h		;6049
	call 00257h		;604b   ; -> motor L_0257
	ld a,090h		;604e   ; A = cuadros que se espera (espera_n)
	call 005a6h		;6050   ; -> motor espera_n_m
	ld a,030h		;6053
	call 00257h		;6055   ; -> motor L_0257
L_6058:
	call 020ddh		;6058   ; -> motor L_20DD
	ld bc,0ce8dh		;605b   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;605e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;6061   ; A = el valor (pon_variable)
	call 018e1h		;6062   ; -> motor pon_variable
	inc bc			;6065
	inc de			;6066
	ld a,(bc)			;6067   ; A = el valor (pon_variable)
	call 018e1h		;6068   ; -> motor pon_variable
	call L_606F		;606b
	ret			;606e
L_606F:
	ld a,(0c028h)		;606f   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;6072
	push af			;6074
	xor 001h		;6075
	ld b,a			;6077
	pop af			;6078
	add a,a			;6079
	add a,a			;607a
	or b			;607b   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;607c   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;607f   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;6082   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;6085   ; -> motor copia_hmmm_nucleo
	ret			;6088
L_6089:
	xor a			;6089
	ld hl,0c900h		;608a
	ld de,0c901h		;608d
	ld bc,001ffh		;6090
	ld (hl),a			;6093
	ldir		;6094
	ld (0c800h),a		;6096
	ld de,011aah		;6099   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;609c   ; -> motor lee_variable
	ld (0c94ah),a		;609f
	ld de,011abh		;60a2   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;60a5   ; -> motor lee_variable
	ld (0c94bh),a		;60a8
	call L_60E8		;60ab
	call L_635C		;60ae
	ld hl,00080h		;60b1   ; HL = desde (x, y) (copia_hmmm)
	ld de,04808h		;60b4   ; DE = a (x, y) (copia_hmmm)
	ld bc,07048h		;60b7   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;60ba   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;60bd
	add a,a			;60be
	and 00ch		;60bf
	or 002h		;60c1   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;60c3   ; -> motor copia_hmmm_nucleo
	ld hl,07080h		;60c6   ; HL = desde (x, y) (copia_hmmm)
	ld de,04850h		;60c9   ; DE = a (x, y) (copia_hmmm)
	ld bc,07048h		;60cc   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;60cf   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;60d2
	add a,a			;60d3
	and 00ch		;60d4
	or 002h		;60d6   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;60d8   ; -> motor copia_hmmm_nucleo
	call L_617B		;60db
	call L_60F7		;60de
	ld a,(0c03ch)		;60e1   ; A = 0xC03C cuadro_m (sube en cada interrupcion)
	ld (0c905h),a		;60e4
	ret			;60e7
L_60E8:
	ld hl,04008h		;60e8   ; HL = el sitio (x, y) (rellena)
	ld bc,09090h		;60eb   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;60ee   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;60f1   ; D = la pagina (rellena)
	ld a,088h		;60f2   ; A = el byte de color (dos puntos) (rellena)
	jp 00ed0h		;60f4   ; -> motor rellena
L_60F7:
	ld ix,0c910h		;60f7
	ld a,(ix+000h)		;60fb
	ld de,05030h		;60fe
	call L_6164		;6101
	ld a,(ix+001h)		;6104
	ld de,05028h		;6107
	call L_614D		;610a
	ld a,(ix+002h)		;610d
	ld de,05040h		;6110
	call L_615E		;6113
	ld a,(ix+003h)		;6116
	ld de,07030h		;6119
	call L_6164		;611c
	ld a,(ix+004h)		;611f
	ld de,07028h		;6122
	call L_614D		;6125
	ld a,(ix+005h)		;6128
	ld de,07040h		;612b
	call L_615E		;612e
	ld a,(ix+006h)		;6131
	ld de,09030h		;6134
	call L_6164		;6137
	ld a,(ix+007h)		;613a
	ld de,09028h		;613d
	call L_614D		;6140
	ld a,(ix+008h)		;6143
	ld de,09040h		;6146
	call L_615E		;6149
	ret			;614c
L_614D:
	push de			;614d
	ld bc,02008h		;614e
	ld hl,0619ah		;6151   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6154   ; -> motor palabra_de_tabla_m
	ld a,008h		;6157
	add a,l			;6159
	ld l,a			;615a
	pop de			;615b
	jr L_616F		;615c
L_615E:
	push de			;615e
	ld bc,02008h		;615f
	jr L_6168		;6162
L_6164:
	push de			;6164
	ld bc,02010h		;6165
L_6168:
	ld hl,0619ah		;6168   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;616b   ; -> motor palabra_de_tabla_m
	pop de			;616e
L_616F:
	ld a,(0c028h)		;616f   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6172
	add a,a			;6173
	and 00ch		;6174
	or 002h		;6176   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;6178   ; -> motor copia_hmmm_nucleo
L_617B:
	ld hl,0e080h		;617b
	ld a,(0c948h)		;617e
	or a			;6181
	jr z,L_6187		;6182
	ld hl,0f080h		;6184
L_6187:
	ld de,0b828h		;6187   ; DE = a (x, y) (copia_hmmm)
	ld bc,01048h		;618a   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;618d   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;6190
	add a,a			;6191
	and 00ch		;6192
	or 002h		;6194   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;6196   ; -> motor copia_hmmm_nucleo
	ret			;6199

; ----------------------------------------------------------------------
; DATOS sin identificar  0x619a..0x61aa  (16 bytes)
DATA_619A:
	defb 0c8h,000h,0c8h,020h,0c8h,040h,0c8h,060h,0c8h,080h,0c8h,0a0h,0c8h,0c0h,0c8h,0e0h	; 619a  ... .@.`........

; ======================================================================
; CODIGO 0x61aa..0x61b0  (6 bytes)
; ======================================================================


L_61AA:
	ld a,(0c901h)		;61aa   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;61ad   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x61b0..0x61be  (14 bytes)
DATA_61B0:
	defb 0c3h,061h,0d3h,061h,002h,062h,013h,062h,039h,062h,047h,062h,05ah,062h	; 61b0  .a.a.b.b9bGbZb

; ======================================================================
; CODIGO 0x61be..0x628d  (207 bytes)
; ======================================================================


L_61BE:
	ld hl,0c901h		;61be
	inc (hl)			;61c1
	ret			;61c2
L_61C3:
	call L_65A2		;61c3
	ld a,020h		;61c6
	ld (0c950h),a		;61c8
	xor a			;61cb
	ld (0c800h),a		;61cc
	call L_61BE		;61cf
	ret			;61d2
L_61D3:
	call L_65A6		;61d3
	call L_655A		;61d6
	call L_6573		;61d9
	call L_658C		;61dc
	call L_626B		;61df
	ld a,(0c800h)		;61e2
	or a			;61e5
	jr z,L_61FD		;61e6
	dec a			;61e8
	jr z,L_61F1		;61e9
	ld a,001h		;61eb
	ld (0c900h),a		;61ed
	ret			;61f0
L_61F1:
	ld a,(0c942h)		;61f1
	or a			;61f4
	jr nz,L_61BE		;61f5
	ld a,092h		;61f7
	call 00257h		;61f9   ; -> motor L_0257
	ret			;61fc
L_61FD:
	call L_62D5		;61fd
	jr L_61D3		;6200
L_6202:
	ld hl,0c907h		;6202
	inc (hl)			;6205
	call L_64D1		;6206
	call L_632F		;6209
	call L_63F6		;620c
	call L_61BE		;620f
	ret			;6212
L_6213:
	call L_634C		;6213
	call L_6449		;6216
	call L_635C		;6219
	call L_63B4		;621c
	ld a,(0c902h)		;621f
	and 007h		;6222
	cp 007h		;6224
	ret nz			;6226
	call L_655A		;6227
	call L_6570		;622a
	call L_6589		;622d
	ld a,080h		;6230
	ld (0c902h),a		;6232
	call L_61BE		;6235
	ret			;6238
L_6239:
	ld hl,0c902h		;6239
	dec (hl)			;623c
	ret nz			;623d
	ld a,0adh		;623e
	call 00257h		;6240   ; -> motor L_0257
	call L_61BE		;6243
	ret			;6246
L_6247:
	ld a,(0c94ah)		;6247
	or a			;624a
	jr nz,L_6256		;624b
	ld hl,0c944h		;624d
	call L_695D		;6250
	call L_65A2		;6253
L_6256:
	call L_61BE		;6256
	ret			;6259
L_625A:
	ld hl,0c94ch		;625a
	ld a,(hl)			;625d
	or a			;625e
	jr z,L_6266		;625f
	cp 003h		;6261
	jr nc,L_6266		;6263
	inc (hl)			;6265
L_6266:
	xor a			;6266
	ld (0c901h),a		;6267
	ret			;626a
L_626B:
	call 00dc2h		;626b   ; -> motor L_0DC2
	ld hl,062a7h		;626e
	call 037d6h		;6271   ; -> motor L_37D6
	ld hl,062c4h		;6274
	ld bc,00502h		;6277
	call 037d9h		;627a   ; -> motor L_37D9
	call L_6917		;627d
	ld hl,0628dh		;6280
	ld de,048c6h		;6283
	ld bc,00368h		;6286
	call L_6835		;6289
	ret			;628c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x628d..0x62d5  (72 bytes)
DATA_628D:
	defb 093h,062h,099h,062h,0a1h,062h,048h,0c6h,05bh,05eh,06dh,0ffh,068h,0c6h,06ch,06dh	; 628d  .b.b.bH.[^m.h.lm
	defb 05ah,06bh,06dh,0ffh,098h,0c6h,05eh,067h,05dh,0ffh,040h,0a8h,075h,092h,0fah,000h	; 629d  Zkm...^g].@.u...
	defb 088h,0a8h,078h,096h,084h,086h,0fch,080h,0fbh,000h,050h,0bch,051h,05bh,05eh,06dh	; 62ad  ..x.......P.Q[^m
	defb 0feh,0efh,0feh,0e2h,050h,055h,0ffh,040h,0b2h,0ech,062h,067h,06ch,05eh,06bh,06dh	; 62bd  ....PU.@..bgl^km
	defb 0feh,05ch,068h,062h,067h,06ch,0ech,0ffh	; 62cd  .\hbgl..

; ======================================================================
; CODIGO 0x62d5..0x639c  (199 bytes)
; ======================================================================


L_62D5:
	ld de,00005h		;62d5
	call L_694C		;62d8
	ld a,(0c810h)		;62db
	or a			;62de
	jr nz,L_6303		;62df
	ld hl,0c942h		;62e1
	ld a,(hl)			;62e4
	cp 05fh		;62e5
	ret nc			;62e7
	add a,005h		;62e8
	ld (hl),a			;62ea
	call L_655A		;62eb
	ld hl,(0ce8dh)		;62ee   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld bc,00005h		;62f1
	or a			;62f4
	sbc hl,bc		;62f5
	ld (0ce8dh),hl		;62f7   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	call L_6917		;62fa
	ld a,091h		;62fd
	call 00257h		;62ff   ; -> motor L_0257
	ret			;6302
L_6303:
	ld a,092h		;6303
	call 00257h		;6305   ; -> motor L_0257
	ret			;6308
L_6309:
	ld a,r		;6309   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,(0c951h)		;630b
	call 009f5h		;630e   ; -> motor suma_a_hl_m
	ld (0c951h),hl		;6311
	ld a,h			;6314
	add a,l			;6315
	and 007h		;6316
	ld b,a			;6318
	ld a,(0c03ch)		;6319   ; A = 0xC03C cuadro_m (sube en cada interrupcion)
	rra			;631c
	rra			;631d
	rra			;631e
	add a,b			;631f
	ld a,(0c905h)		;6320
	ld c,a			;6323
	ld a,(0c94dh)		;6324
	rra			;6327
	rra			;6328
	add a,b			;6329
	add a,c			;632a
	ld (0c905h),a		;632b
	ret			;632e
L_632F:
	ld a,030h		;632f
	ld (0c949h),a		;6331
	ld a,001h		;6334
	ld (0c948h),a		;6336
	call L_617B		;6339
	xor a			;633c
	ld (0c926h),a		;633d
	ld (0c92eh),a		;6340
	ld (0c936h),a		;6343
	ld a,08eh		;6346
	call 00257h		;6348   ; -> motor L_0257
	ret			;634b
L_634C:
	ld hl,0c949h		;634c
	ld a,(hl)			;634f
	or a			;6350
	ret z			;6351
	dec (hl)			;6352
	ret nz			;6353
	xor a			;6354
	ld (0c948h),a		;6355
	call L_617B		;6358
	ret			;635b
L_635C:
	ld a,(0c920h)		;635c
	ld hl,0639ch		;635f
	ld bc,0c910h		;6362
	call L_6381		;6365
	ld a,(0c928h)		;6368
	ld hl,063a4h		;636b
	ld bc,0c913h		;636e
	call L_6381		;6371
	ld a,(0c930h)		;6374
	ld hl,063ach		;6377
	ld bc,0c916h		;637a
	call L_6381		;637d
	ret			;6380
L_6381:
	call L_6390		;6381
	ld a,e			;6384
	dec a			;6385
	call L_6390		;6386
	ld a,e			;6389
	inc a			;638a
	inc a			;638b
	call L_6390		;638c
	ret			;638f
L_6390:
	push hl			;6390
	and 007h		;6391
	ld e,a			;6393
	ld d,000h		;6394
	add hl,de			;6396
	ld a,(hl)			;6397
	ld (bc),a			;6398
	inc bc			;6399
	pop hl			;639a
	ret			;639b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x639c..0x63b4  (24 bytes)
DATA_639C:
	defb 000h,004h,002h,005h,001h,007h,003h,006h,005h,004h,000h,007h,006h,002h,001h,003h	; 639c  ................
	defb 003h,007h,000h,006h,005h,002h,004h,001h	; 63ac  ........

; ======================================================================
; CODIGO 0x63b4..0x64cd  (281 bytes)
; ======================================================================


L_63B4:
	ld b,08fh		;63b4
	ld ix,0c920h		;63b6
	call L_63CC		;63ba
	ld b,08fh		;63bd
	ld ix,0c928h		;63bf
	call L_63CC		;63c3
	ld b,090h		;63c6
	ld ix,0c930h		;63c8
L_63CC:
	ld a,(ix+001h)		;63cc
	or a			;63cf
	ret nz			;63d0
	ld a,(ix+006h)		;63d1
	or a			;63d4
	ret nz			;63d5
	ld (ix+006h),001h		;63d6
	ld a,b			;63da
	call 00257h		;63db   ; -> motor L_0257
	ld a,b			;63de
	cp 08fh		;63df
	ret nz			;63e1
	ld ix,0c920h		;63e2
	ld a,(ix+006h)		;63e6
	and (ix+00eh)		;63e9
	and (ix+016h)		;63ec
	ret z			;63ef
	ld a,090h		;63f0
	call 00257h		;63f2   ; -> motor L_0257
	ret			;63f5
L_63F6:
	xor a			;63f6
	ld (0c902h),a		;63f7
	ld ix,0c920h		;63fa
	call L_6309		;63fe
	and 007h		;6401
	add a,020h		;6403
	ld (ix+001h),a		;6405
	ld (ix+002h),001h		;6408
	ld (ix+003h),001h		;640c
	ld (ix+004h),001h		;6410
	ld ix,0c928h		;6414
	call L_6309		;6418
	and 007h		;641b
	add a,03ch		;641d
	ld (ix+001h),a		;641f
	ld (ix+002h),001h		;6422
	ld (ix+003h),001h		;6426
	ld (ix+004h),002h		;642a
	ld ix,0c930h		;642e
	call L_6309		;6432
	and 007h		;6435
	add a,058h		;6437
	ld (ix+001h),a		;6439
	ld (ix+002h),001h		;643c
	ld (ix+003h),001h		;6440
	ld (ix+004h),004h		;6444
	ret			;6448
L_6449:
	ld ix,0c920h		;6449
	ld bc,0639ch		;644d
	call L_6468		;6450
	ld ix,0c928h		;6453
	ld bc,063a4h		;6457
	call L_6468		;645a
	ld ix,0c930h		;645d
	ld bc,063ach		;6461
	call L_6468		;6464
	ret			;6467
L_6468:
	ld a,(0c902h)		;6468
	and (ix+004h)		;646b
	ret nz			;646e
	dec (ix+002h)		;646f
	ret nz			;6472
	ld a,(ix+003h)		;6473
	ld (ix+002h),a		;6476
	dec (ix+000h)		;6479
	dec (ix+001h)		;647c
	ret nz			;647f
	inc (ix+003h)		;6480
	ld a,(ix+003h)		;6483
	cp 006h		;6486
	jr z,L_64C3		;6488
	ld (ix+002h),a		;648a
	ld e,a			;648d
	ld d,000h		;648e
	ld hl,064cbh		;6490
	add hl,de			;6493
	add a,(hl)			;6494
	ld (ix+001h),a		;6495
	ld a,e			;6498
	cp 005h		;6499
	ret nz			;649b
	ld a,(0c906h)		;649c
	or a			;649f
	ret z			;64a0
	ld a,(ix+000h)		;64a1
	sub (ix+001h)		;64a4
	ld d,a			;64a7
	ld e,000h		;64a8
L_64AA:
	ld a,d			;64aa
	and 007h		;64ab
	ld l,a			;64ad
	ld h,000h		;64ae
	add hl,bc			;64b0
	ld a,(hl)			;64b1
	cp (ix+005h)		;64b2
	jr z,L_64BB		;64b5
	dec d			;64b7
	inc e			;64b8
	jr L_64AA		;64b9
L_64BB:
	ld a,e			;64bb
	add a,(ix+001h)		;64bc
	ld (ix+001h),a		;64bf
	ret			;64c2
L_64C3:
	ld a,(0c902h)		;64c3
	or (ix+004h)		;64c6
	ld (0c902h),a		;64c9
	ret			;64cc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x64cd..0x64d1  (4 bytes)
DATA_64CD:
	defb 004h,004h,004h,00ch	; 64cd

; ======================================================================
; CODIGO 0x64d1..0x6605  (308 bytes)
; ======================================================================


L_64D1:
	ld a,(0c94ah)		;64d1
	or a			;64d4
	jr z,L_64DD		;64d5
	ld a,(0c94bh)		;64d7
	or a			;64da
	jr nz,L_64E2		;64db
L_64DD:
	xor a			;64dd
	ld (0c906h),a		;64de
	ret			;64e1
L_64E2:
	ld a,001h		;64e2
	ld (0c906h),a		;64e4
	ld a,(0c907h)		;64e7
	cp 00fh		;64ea
	jr z,L_6512		;64ec
	ld b,a			;64ee
	ld a,(0c03ch)		;64ef   ; A = 0xC03C cuadro_m (sube en cada interrupcion)
	add a,b			;64f2
	and 00fh		;64f3
	cp 00eh		;64f5
	call nc,L_6519		;64f7
L_64FA:
	ld b,a			;64fa
	add a,a			;64fb
	add a,b			;64fc   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06805h		;64fd
	call 009f5h		;6500   ; -> motor suma_a_hl_m
	ld a,(hl)			;6503
	ld (0c925h),a		;6504
	inc hl			;6507
	ld a,(hl)			;6508
	ld (0c92dh),a		;6509
	inc hl			;650c
	ld a,(hl)			;650d
	ld (0c935h),a		;650e
	ret			;6511
L_6512:
	call L_6519		;6512
	ld a,00fh		;6515
	jr L_64FA		;6517
L_6519:
	push af			;6519
	ld a,(0c94bh)		;651a
	or a			;651d
	jr z,L_6527		;651e
	ld a,001h		;6520
	ld (0c94ch),a		;6522
	pop af			;6525
	ret			;6526
L_6527:
	pop af			;6527
	xor a			;6528
	ret			;6529
L_652A:
	ld a,(hl)			;652a
	and 0f0h		;652b
	rrca			;652d
	rrca			;652e
	rrca			;652f
	rrca			;6530
	call L_653E		;6531
	ld a,(hl)			;6534
	and 00fh		;6535
	call L_653E		;6537
	dec hl			;653a
	djnz L_652A		;653b
	ret			;653d
L_653E:
	add a,050h		;653e
	call L_6548		;6540
	ld a,008h		;6543
	add a,d			;6545
	ld d,a			;6546
	ret			;6547
L_6548:
	push hl			;6548
	push de			;6549
	push bc			;654a
	ld c,a			;654b
	ld a,(0c028h)		;654c   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;654f
	ld a,c			;6550
	ld c,00fh		;6551
	call 03783h		;6553   ; -> motor letra_fuente_1_nucleo
	pop bc			;6556
	pop de			;6557
	pop hl			;6558
	ret			;6559
L_655A:
	ld a,(0c942h)		;655a
	ld c,a			;655d
	call L_65B7		;655e
	ld (0c943h),a		;6561
	ld hl,0c943h		;6564
	ld de,06c60h		;6567
	ld b,001h		;656a
	call L_652A		;656c
	ret			;656f
L_6570:
	call L_65E1		;6570
L_6573:
	ld a,(0c940h)		;6573
	ld c,a			;6576
	call L_65B7		;6577
	ld (0c941h),a		;657a
	ld hl,0c941h		;657d
	ld de,08460h		;6580
	ld b,001h		;6583
	call L_652A		;6585
	ret			;6588
L_6589:
	call L_65D2		;6589
L_658C:
	ld hl,(0c944h)		;658c
	call L_65C1		;658f
	ld (0c946h),de		;6592
	ld hl,0c947h		;6596
	ld de,07070h		;6599
	ld b,002h		;659c
	call L_652A		;659e
	ret			;65a1
L_65A2:
	xor a			;65a2
	ld (0c942h),a		;65a3
L_65A6:
	xor a			;65a6
	ld (0c940h),a		;65a7
	call L_6573		;65aa
	ld hl,00000h		;65ad
	ld (0c944h),hl		;65b0
	call L_658C		;65b3
	ret			;65b6
L_65B7:
	xor a			;65b7
	ld b,008h		;65b8
L_65BA:
	rl c		;65ba
	adc a,a			;65bc
	daa			;65bd
	djnz L_65BA		;65be
	ret			;65c0
L_65C1:
	ld de,00000h		;65c1
	ld b,010h		;65c4
L_65C6:
	add hl,hl			;65c6
	ld a,e			;65c7
	adc a,a			;65c8
	daa			;65c9
	ld e,a			;65ca
	ld a,d			;65cb
	adc a,a			;65cc
	daa			;65cd
	ld d,a			;65ce
	djnz L_65C6		;65cf
	ret			;65d1
L_65D2:
	ld a,(0c940h)		;65d2
	ld l,a			;65d5
	ld a,(0c942h)		;65d6
	ld h,a			;65d9
	call 00a3ah		;65da   ; -> motor multiplica
	ld (0c944h),hl		;65dd
	ret			;65e0
L_65E1:
	ld a,(0c910h)		;65e1
	ld l,a			;65e4
	ld h,000h		;65e5
	add hl,hl			;65e7
	add hl,hl			;65e8
	add hl,hl			;65e9
	add hl,hl			;65ea
	add hl,hl			;65eb
	add hl,hl			;65ec
	ld a,(0c913h)		;65ed
	add a,a			;65f0
	add a,a			;65f1
	add a,a			;65f2
	ld e,a			;65f3
	ld d,000h		;65f4
	add hl,de			;65f6
	ld a,(0c916h)		;65f7
	ld e,a			;65fa
	add hl,de			;65fb
	ld de,06605h		;65fc
	add hl,de			;65ff
	ld a,(hl)			;6600
	ld (0c940h),a		;6601
	ret			;6604

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6605..0x6835  (560 bytes)
DATA_6605:
	defb 028h,005h,005h,005h,005h,005h,005h,005h,005h,005h,000h,000h,000h,000h,000h,000h	; 6605  (...............
	defb 005h,000h,003h,000h,000h,000h,000h,000h,005h,000h,000h,002h,000h,000h,000h,000h	; 6615  ................
	defb 005h,000h,000h,000h,002h,000h,000h,000h,005h,000h,000h,000h,000h,002h,000h,000h	; 6625  ................
	defb 005h,000h,000h,000h,000h,000h,003h,000h,005h,000h,000h,000h,000h,000h,000h,003h	; 6635  ................
	defb 005h,005h,000h,000h,000h,000h,000h,000h,005h,028h,005h,005h,005h,005h,005h,005h	; 6645  .........(......
	defb 000h,005h,003h,000h,000h,000h,000h,000h,000h,005h,000h,002h,000h,000h,000h,000h	; 6655  ................
	defb 000h,005h,000h,000h,002h,000h,000h,000h,000h,005h,000h,000h,000h,002h,000h,000h	; 6665  ................
	defb 000h,005h,000h,000h,000h,000h,003h,000h,000h,005h,000h,000h,000h,000h,000h,003h	; 6675  ................
	defb 005h,000h,003h,000h,000h,000h,000h,000h,000h,005h,003h,000h,000h,000h,000h,000h	; 6685  ................
	defb 003h,003h,019h,003h,003h,003h,003h,003h,000h,000h,003h,002h,000h,000h,000h,000h	; 6695  ................
	defb 000h,000h,003h,000h,002h,000h,000h,000h,000h,000h,003h,000h,000h,002h,000h,000h	; 66a5  ................
	defb 000h,000h,003h,000h,000h,000h,003h,000h,000h,000h,003h,000h,000h,000h,000h,003h	; 66b5  ................
	defb 005h,000h,000h,002h,000h,000h,000h,000h,000h,005h,000h,002h,000h,000h,000h,000h	; 66c5  ................
	defb 000h,000h,003h,002h,000h,000h,000h,000h,002h,002h,002h,014h,002h,002h,002h,002h	; 66d5  ................
	defb 000h,000h,000h,002h,002h,000h,000h,000h,000h,000h,000h,002h,000h,002h,000h,000h	; 66e5  ................
	defb 000h,000h,000h,002h,000h,000h,003h,000h,000h,000h,000h,002h,000h,000h,000h,003h	; 66f5  ................
	defb 005h,000h,000h,000h,002h,000h,000h,000h,000h,005h,000h,000h,002h,000h,000h,000h	; 6705  ................
	defb 000h,000h,003h,000h,002h,000h,000h,000h,000h,000h,000h,002h,002h,000h,000h,000h	; 6715  ................
	defb 002h,002h,002h,002h,00ah,002h,002h,002h,000h,000h,000h,000h,002h,002h,000h,000h	; 6725  ................
	defb 000h,000h,000h,000h,002h,000h,003h,000h,000h,000h,000h,000h,002h,000h,000h,003h	; 6735  ................
	defb 005h,000h,000h,000h,000h,002h,000h,000h,000h,005h,000h,000h,000h,002h,000h,000h	; 6745  ................
	defb 000h,000h,003h,000h,000h,002h,000h,000h,000h,000h,000h,002h,000h,002h,000h,000h	; 6755  ................
	defb 000h,000h,000h,000h,002h,002h,000h,000h,002h,002h,002h,002h,002h,00fh,002h,002h	; 6765  ................
	defb 000h,000h,000h,000h,000h,002h,003h,000h,000h,000h,000h,000h,000h,002h,000h,003h	; 6775  ................
	defb 005h,000h,000h,000h,000h,000h,003h,000h,000h,005h,000h,000h,000h,000h,003h,000h	; 6785  ................
	defb 000h,000h,003h,000h,000h,000h,003h,000h,000h,000h,000h,002h,000h,000h,003h,000h	; 6795  ................
	defb 000h,000h,000h,000h,002h,000h,003h,000h,000h,000h,000h,000h,000h,002h,003h,000h	; 67a5  ................
	defb 003h,003h,003h,003h,003h,003h,01eh,003h,000h,000h,000h,000h,000h,000h,003h,003h	; 67b5  ................
	defb 005h,000h,000h,000h,000h,000h,000h,003h,000h,005h,000h,000h,000h,000h,000h,003h	; 67c5  ................
	defb 000h,000h,003h,000h,000h,000h,000h,003h,000h,000h,000h,002h,000h,000h,000h,003h	; 67d5  ................
	defb 000h,000h,000h,000h,002h,000h,000h,003h,000h,000h,000h,000h,000h,002h,000h,003h	; 67e5  ................
	defb 000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h,003h,003h,003h,023h	; 67f5  ...............#
	defb 002h,000h,000h,002h,001h,002h,003h,002h,000h,004h,000h,005h,006h,002h,002h,007h	; 6805  ................
	defb 007h,007h,000h,001h,003h,002h,002h,004h,005h,007h,007h,005h,001h,003h,002h,004h	; 6815  ................
	defb 002h,002h,001h,006h,003h,002h,007h,001h,000h,007h,002h,002h,002h,002h,002h,002h	; 6825  ................

; ======================================================================
; CODIGO 0x6835..0x69b1  (380 bytes)
; ======================================================================


L_6835:
	ld (0c802h),hl		;6835
	ld (0c804h),de		;6838
	ld a,b			;683c
	ld (0c806h),a		;683d
	ld a,c			;6840
	ld (0c807h),a		;6841
	call L_684B		;6844
	call L_688C		;6847
	ret			;684a
L_684B:
	ld hl,00050h		;684b   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;684e   ; BC = ancho x alto (rellena)
	ld a,022h		;6851   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6853   ; D = la pagina (rellena)
	call 00ed0h		;6855   ; -> motor rellena
	ld hl,0c8e0h		;6858   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;685b   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;685e   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;6861   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6863   ; -> motor copia_lmmm_nucleo
	ld de,00050h		;6866
	ld a,(0c806h)		;6869
	ld b,a			;686c
	ld c,a			;686d
L_686E:
	push bc			;686e
	ld a,c			;686f
	sub b			;6870   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6871   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6874   ; -> motor palabra_de_tabla_m
	inc hl			;6877
	inc hl			;6878
	ld a,003h		;6879
	ld bc,00f02h		;687b
	call 0381dh		;687e   ; -> motor L_381D
	ld a,d			;6881
	add a,008h		;6882
	ld d,a			;6884
	pop bc			;6885
	djnz L_686E		;6886
	call L_68E9		;6888
	ret			;688b
L_688C:
	call 00b81h		;688c   ; -> motor lee_mandos_m
	ld hl,0c800h		;688f
	ld a,(0c01ah)		;6892   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	rra			;6895
	rra			;6896
	rra			;6897
	jr c,L_68BA		;6898
	rra			;689a
	jr c,L_68C5		;689b
	rra			;689d
	jr c,L_68E0		;689e
	rra			;68a0
	jr c,L_68E2		;68a1
	ld a,(0c01bh)		;68a3   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	and 010h		;68a6
	jr z,L_68B5		;68a8
	ld hl,0c950h		;68aa
	dec (hl)			;68ad
	jr nz,L_68B5		;68ae
	ld a,001h		;68b0
	ld (hl),a			;68b2
	jr L_68E0		;68b3
L_68B5:
	call 005bdh		;68b5   ; -> motor espera_cuadro_m
	jr L_688C		;68b8
L_68BA:
	ld a,(hl)			;68ba
	or a			;68bb
	jr nz,L_68C2		;68bc
	ld a,(0c806h)		;68be
	ld (hl),a			;68c1
L_68C2:
	dec (hl)			;68c2
	jr L_68D1		;68c3
L_68C5:
	ld a,(0c806h)		;68c5
	dec a			;68c8
	ld b,a			;68c9
	ld a,(hl)			;68ca
	cp b			;68cb
	jr c,L_68D0		;68cc
	ld (hl),0ffh		;68ce
L_68D0:
	inc (hl)			;68d0
L_68D1:
	ld a,064h		;68d1
	call 00257h		;68d3   ; -> motor L_0257
	call L_68E9		;68d6
	ld a,020h		;68d9
	ld (0c950h),a		;68db
	jr L_688C		;68de
L_68E0:
	or a			;68e0
	ret			;68e1
L_68E2:
	ld a,(0c806h)		;68e2
	dec a			;68e5
	ld (hl),a			;68e6
	scf			;68e7
	ret			;68e8
L_68E9:
	ld a,(0c807h)		;68e9
	ld b,a			;68ec
	ld c,008h		;68ed
	ld hl,00050h		;68ef
	ld de,(0c804h)		;68f2   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;68f6   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;68f9
	add a,a			;68fa
	add a,a			;68fb
	add a,a			;68fc
	and 030h		;68fd
	or 0c0h		;68ff   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6901   ; -> motor copia_lmmm_nucleo
	call 00dc2h		;6904   ; -> motor L_0DC2
	ld a,(0c800h)		;6907   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;690a   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;690d   ; -> motor palabra_de_tabla_m
	ld bc,00102h		;6910
	call 037d9h		;6913   ; -> motor L_37D9
	ret			;6916
L_6917:
	ld hl,(0ce8dh)		;6917   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,058a8h		;691a
	push de			;691d
	ex de,hl			;691e
	call 00b68h		;691f   ; -> motor hl_a_bcd
	ld a,e			;6922
	ld (0c808h),a		;6923
	ld a,d			;6926
	ld (0c809h),a		;6927
	ld a,c			;692a
	ld (0c80ah),a		;692b
	pop de			;692e
	call L_6939		;692f
	ld hl,0c80ah		;6932
	call 02fdeh		;6935   ; -> motor L_2FDE
	ret			;6938
L_6939:
	call 00dc2h		;6939   ; -> motor L_0DC2
	ld a,(0c028h)		;693c   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;693f
	ld a,0e2h		;6940
	ld c,002h		;6942
	call 03783h		;6944   ; -> motor letra_fuente_1_nucleo
	ld a,d			;6947
	add a,008h		;6948
	ld d,a			;694a
	ret			;694b
L_694C:
	ld hl,(0ce8dh)		;694c   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	call L_69AB		;694f
	ld a,001h		;6952
	ld (0c810h),a		;6954
	ret c			;6957
	xor a			;6958
	ld (0c810h),a		;6959
	ret			;695c
L_695D:
	push hl			;695d
	pop ix		;695e
L_6960:
	call L_69A4		;6960
	ret z			;6963
	ld l,(ix+000h)		;6964
	ld h,(ix+001h)		;6967
	call L_6996		;696a
	or a			;696d
	sbc hl,bc		;696e
	ld (ix+000h),l		;6970
	ld (ix+001h),h		;6973
	ld hl,(0ce8dh)		;6976   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	add hl,bc			;6979
	jr nc,L_697F		;697a
	ld hl,0ffffh		;697c
L_697F:
	ld (0ce8dh),hl		;697f   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	push ix		;6982
	call L_6917		;6984
	call L_658C		;6987
	call 005bdh		;698a   ; -> motor espera_cuadro_m
	pop ix		;698d
	ld a,091h		;698f
	call 00257h		;6991   ; -> motor L_0257
	jr L_6960		;6994
L_6996:
	ld de,003e8h		;6996
	ld bc,00032h		;6999
	call L_69AB		;699c
	ret nc			;699f
	ld bc,00005h		;69a0
	ret			;69a3
L_69A4:
	ld a,(ix+000h)		;69a4
	cp (ix+001h)		;69a7
	ret			;69aa
L_69AB:
	ld a,h			;69ab
	cp d			;69ac
	ret nz			;69ad
	ld a,l			;69ae
	cp e			;69af
	ret			;69b0

; ----------------------------------------------------------------------
; DATOS sin identificar  0x69b1..0x7000  (1615 bytes)
DATA_69B1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69f1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6aa1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ab1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ac1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ad1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ae1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6af1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ba1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6be1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bf1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ca1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ce1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cf1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6da1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6db1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6de1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6df1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ea1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6eb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ec1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ed1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ee1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ef1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f51  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f61  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f71  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f81  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f91  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fa1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fb1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fe1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ff1  ...............
