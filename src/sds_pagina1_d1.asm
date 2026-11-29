; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - pagina1_d1 (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_4406:	equ 0x04406

; ======================================================================
; CODIGO 0x4000..0x4006  (6 bytes)
; ======================================================================


L_4000:
	jp L_42DD		;4000
L_4003:
	jp L_4030		;4003

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4006..0x401e  (24 bytes)
DATA_4006:
	defb 0c3h,0c3h,059h,0c3h,0ddh,057h,0c3h,0e0h,07eh,0c3h,0e1h,018h,0c3h,0c4h,018h,0c3h	; 4006  ..Y..W..~.......
	defb 007h,059h,0c3h,061h,093h,0c3h,0f5h,093h	; 4016  .Y.a....

; ======================================================================
; CODIGO 0x401e..0x4021  (3 bytes)
; ======================================================================


L_401E:
	jp L_4EFF		;401e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4021..0x4030  (15 bytes)
DATA_4021:
	defb 0c3h,007h,04eh,0c3h,05dh,002h,0c3h,091h,04fh,0c3h,02ah,040h,0c3h,02dh,040h	; 4021  ..N.]...O.*@.-@

; ======================================================================
; CODIGO 0x4030..0x40cb  (155 bytes)
; ======================================================================


L_4030:
	call L_4241		;4030
	call L_5D61		;4033
	call L_4DA8		;4036
	call 0107ah		;4039   ; -> motor L_107A
	call L_4DA9		;403c
	ld bc,00808h		;403f
	call 00c93h		;4042   ; -> motor L_0C93
	call L_40F9		;4045
	ld a,081h		;4048
	call L_4FDB		;404a
	xor a			;404d
	ld (0c2a7h),a		;404e
	xor a			;4051
	ld de,0111dh		;4052
	call 018e1h		;4055   ; -> motor L_18E1
	xor a			;4058
	ld de,010abh		;4059
	call 018e1h		;405c   ; -> motor L_18E1
	call 01b65h		;405f   ; -> motor L_1B65
	call 01b28h		;4062   ; -> motor L_1B28
	call 01c74h		;4065   ; -> motor L_1C74
	ld a,001h		;4068
	ld de,010bbh		;406a
	call 018e1h		;406d   ; -> motor L_18E1
	xor a			;4070
	ld de,0103ch		;4071
	call 018e1h		;4074   ; -> motor L_18E1
	ld a,0ffh		;4077
	ld de,020a9h		;4079
	call 018e1h		;407c   ; -> motor L_18E1
	xor a			;407f
	ld (0c2cch),a		;4080
	ld (0c2bch),a		;4083
	ld (0c2cbh),a		;4086
	dec a			;4089
	ld (0c705h),a		;408a
	call 09443h		;408d   ; -> partida L_9443
	and 001h		;4090
	ld (0c2f7h),a		;4092
	call L_4127		;4095
	call 08113h		;4098   ; -> partida L_8113
	call L_40B0		;409b
	call L_4F98		;409e
	call 08680h		;40a1   ; -> partida L_8680
	call L_4F91		;40a4
	ld a,081h		;40a7
	call L_4FD6		;40a9
	call L_429C		;40ac
	ret			;40af
L_40B0:
	ld hl,040cbh		;40b0
	ld a,(0c801h)		;40b3
	ld b,017h		;40b6
	call L_40BE		;40b8
	jp 00257h		;40bb   ; -> motor L_0257
L_40BE:
	cp (hl)			;40be
	jr z,L_40C8		;40bf
	inc hl			;40c1
	inc hl			;40c2
	djnz L_40BE		;40c3
	ld a,01bh		;40c5
	ret			;40c7
L_40C8:
	inc hl			;40c8
	ld a,(hl)			;40c9
	ret			;40ca

; ----------------------------------------------------------------------
; DATOS sin identificar  0x40cb..0x40f9  (46 bytes)
DATA_40CB:
	defb 035h,01ch,009h,01ch,00ah,01ch,012h,01ch,028h,01ch,013h,01ch,033h,01ch,029h,01ch	; 40cb  5.......(...3.).
	defb 02ah,01ch,02bh,01ch,02ch,01ch,02eh,01ch,02fh,01ch,030h,01ch,03eh,01ch,027h,01ch	; 40db  *.+.,.../.0.>.'.
	defb 032h,01ch,03bh,033h,045h,04fh,046h,0abh,047h,04ah,042h,01ch,043h,01ch	; 40eb  2..3EOF.GJB.C.

; ======================================================================
; CODIGO 0x40f9..0x4122  (41 bytes)
; ======================================================================


L_40F9:
	ld a,(0c26eh)		;40f9
	and a			;40fc
	jr nz,L_411C		;40fd
	ld a,(0c1a2h)		;40ff
	cp 012h		;4102
	jr z,L_4111		;4104
	cp 009h		;4106
	jr nz,L_4117		;4108
	ld a,(0c1a3h)		;410a
	cp 000h		;410d
	jr nz,L_4117		;410f
L_4111:
	ld a,081h		;4111
	ld (0c2a9h),a		;4113
	ret			;4116
L_4117:
	xor a			;4117
	ld (0c2a9h),a		;4118
	ret			;411b
L_411C:
	ld a,082h		;411c
	ld (0c2a9h),a		;411e
	ret			;4121

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4122..0x4127  (5 bytes)
DATA_4122:
	defb 006h,0ffh,04fh,018h,025h	; 4122

; ======================================================================
; CODIGO 0x4127..0x4135  (14 bytes)
; ======================================================================


L_4127:
	ld hl,0c21ch		;4127
	call L_413F		;412a
	call c,L_4139		;412d
	ld hl,0c21eh		;4130
	jr $+12		;4133

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4135..0x4139  (4 bytes)
DATA_4135:
	defb 0dch,039h,041h,0c9h	; 4135

; ======================================================================
; CODIGO 0x4139..0x428f  (342 bytes)
; ======================================================================


L_4139:
	ld (hl),000h		;4139
	inc hl			;413b
	ld (hl),000h		;413c
	ret			;413e
L_413F:
	ld a,(hl)			;413f
	and a			;4140
	ret z			;4141
	ld b,(hl)			;4142
	inc hl			;4143
	ld c,(hl)			;4144
	dec hl			;4145
	push hl			;4146
	call L_414C		;4147
	pop hl			;414a
	ret			;414b
L_414C:
	ld ix,0c800h		;414c
	call L_4158		;4150
	ret c			;4153
	ld ix,0ca40h		;4154
L_4158:
	ld a,(ix+000h)		;4158
	and a			;415b
	ret nz			;415c
	call L_422B		;415d
	ld a,b			;4160
	call L_416C		;4161
	ld a,(ix+001h)		;4164
	call 08220h		;4167   ; -> partida L_8220
	scf			;416a
	ret			;416b
L_416C:
	ld b,a			;416c
	push bc			;416d
	call L_4279		;416e
	ld d,a			;4171
	push de			;4172
	call L_428C		;4173
	pop de			;4176
	pop bc			;4177
	ret c			;4178
	ld (ix+000h),b		;4179
	ld (ix+001h),d		;417c
	push hl			;417f
	pop iy		;4180
	ld a,(iy+00ch)		;4182
	ld (ix+008h),a		;4185
	ld a,(iy+00dh)		;4188
	ld (ix+009h),a		;418b
	ld (ix+00dh),001h		;418e
	ld a,007h		;4192
	sub (ix+008h)		;4194
	add a,a			;4197
	ld (ix+002h),a		;4198
	ld (ix+006h),a		;419b
	call L_41F0		;419e
	ld (ix+003h),a		;41a1
	ld (ix+007h),a		;41a4
	push iy		;41a7
	pop hl			;41a9
	ld a,011h		;41aa
	call 009f5h		;41ac   ; -> motor L_09F5
	push ix		;41af
	pop de			;41b1
	ld a,00ah		;41b2
	call 009fah		;41b4   ; -> motor L_09FA
	ldi		;41b7
	ld a,005h		;41b9
	call 009fah		;41bb   ; -> motor L_09FA
	ldi		;41be
	ld a,005h		;41c0
	call 009fah		;41c2   ; -> motor L_09FA
	ldi		;41c5
	ld a,021h		;41c7
	call 009fah		;41c9   ; -> motor L_09FA
	ld bc,00008h		;41cc
	ldir		;41cf
	ld a,(ix+00ah)		;41d1
	ld c,a			;41d4
	and 07fh		;41d5
	ld b,a			;41d7
	and a			;41d8
	jr z,L_41EC		;41d9
	ld a,(ix+002h)		;41db
	sub b			;41de
	sub b			;41df
	rl c		;41e0
	jr nc,L_41E6		;41e2
	inc a			;41e4
	inc a			;41e5
L_41E6:
	ld (ix+002h),a		;41e6
	ld (ix+006h),a		;41e9
L_41EC:
	call 0a1fdh		;41ec   ; -> partida L_A1FD
	ret			;41ef
L_41F0:
	call 09e8dh		;41f0   ; -> partida L_9E8D
	ld a,b			;41f3
	cp 002h		;41f4
	jr z,L_4200		;41f6
	ld a,010h		;41f8
	sub (ix+009h)		;41fa
	and 0feh		;41fd
	ret			;41ff
L_4200:
	push ix		;4200
	pop hl			;4202
	or a			;4203
	ld de,0c800h		;4204
	sbc hl,de		;4207
	jr nz,L_420E		;4209
	ld de,0ca40h		;420b
L_420E:
	ld h,d			;420e
	ld l,e			;420f
	ld a,003h		;4210
	call 009fah		;4212   ; -> motor L_09FA
	ld a,009h		;4215
	call 009f5h		;4217   ; -> motor L_09F5
	ld a,(de)			;421a
	add a,(hl)			;421b
	cp 010h		;421c
	ld b,008h		;421e
	jr nc,L_4224		;4220
	ld b,018h		;4222
L_4224:
	ld a,b			;4224
	sub (ix+009h)		;4225
	and 0feh		;4228
	ret			;422a
L_422B:
	push hl			;422b
	push de			;422c
	push bc			;422d
	push af			;422e
	push ix		;422f
	pop hl			;4231
	push hl			;4232
	pop de			;4233
	inc de			;4234
	ld bc,0023fh		;4235
	ld (hl),000h		;4238
	ldir		;423a
	pop af			;423c
	pop bc			;423d
	pop de			;423e
	pop hl			;423f
	ret			;4240
L_4241:
	ld hl,0c2a0h		;4241
	ld de,0c2a1h		;4244
	ld bc,0006fh		;4247
	ld (hl),000h		;424a
	ldir		;424c
	ld hl,0c700h		;424e
	ld de,0c701h		;4251
	ld bc,0007fh		;4254
	ld (hl),000h		;4257
	ldir		;4259
	ld hl,0c800h		;425b
	ld de,0c801h		;425e
	ld bc,0047fh		;4261
	ld (hl),000h		;4264
	ldir		;4266
	ld hl,0c780h		;4268
	ld de,0c781h		;426b
	ld bc,0007fh		;426e
	ld (hl),000h		;4271
	ldir		;4273
	call L_5183		;4275
	ret			;4278
L_4279:
	cp 0ffh		;4279
	jr z,L_4287		;427b
	call 03350h		;427d   ; -> motor L_3350
	ld a,01fh		;4280
	call 009f5h		;4282   ; -> motor L_09F5
	ld a,(hl)			;4285
	ret			;4286
L_4287:
	ld a,c			;4287
	ret			;4288
L_4289:
	ld a,(ix+001h)		;4289
L_428C:
	jp 08333h		;428c   ; -> partida L_8333

; ----------------------------------------------------------------------
; DATOS sin identificar  0x428f..0x429c  (13 bytes)
DATA_428F:
	defb 03eh,001h,0f5h,0cdh,0a5h,042h,021h,0b0h,0d6h,0f1h,0c3h,039h,030h	; 428f  >....B!....90

; ======================================================================
; CODIGO 0x429c..0x42c3  (39 bytes)
; ======================================================================


L_429C:
	call L_42A5		;429c
	ld hl,0d6b0h		;429f
	jp 03054h		;42a2   ; -> motor L_3054
L_42A5:
	ld hl,0c343h		;42a5
	ld de,0d6b0h		;42a8
	ld bc,00020h		;42ab
	ldir		;42ae
	ld a,(0c1c9h)		;42b0
	call 00a33h		;42b3   ; -> motor L_0A33
	ld de,05234h		;42b6
	add hl,de			;42b9
	ld de,0d6c6h		;42ba
	ld bc,00008h		;42bd
	ldir		;42c0
	ret			;42c2

; ----------------------------------------------------------------------
; DATOS sin identificar  0x42c3..0x42dd  (26 bytes)
DATA_42C3:
	defb 018h,0d7h,03eh,002h,018h,0c8h,006h,001h,0c5h,03eh,002h,0cdh,091h,042h,03eh,005h	; 42c3  ..>......>...B>.
	defb 0cdh,0a6h,005h,0cdh,09ch,042h,0c1h,010h,0efh,0c9h	; 42d3  .....B....

; ======================================================================
; CODIGO 0x42dd..0x4304  (39 bytes)
; ======================================================================


L_42DD:
	ld a,(0c1b6h)		;42dd
	call 009ffh		;42e0   ; -> motor L_09FF
	rst 28h			;42e3
	ld b,d			;42e4
	inc b			;42e5
	ld b,e			;42e6
	dec bc			;42e7
	ld b,e			;42e8
	inc e			;42e9
	ld b,e			;42ea
	ld c,h			;42eb
	ld b,e			;42ec
	ld h,b			;42ed
	ld b,e			;42ee
	call L_4441		;42ef
	ld a,001h		;42f2
	ld (0c2a0h),a		;42f4
	call L_43B8		;42f7
	ld c,000h		;42fa
	call L_7F5D		;42fc
	ld hl,0c1b6h		;42ff
	inc (hl)			;4302
	ret			;4303

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4304..0x43b8  (180 bytes)
DATA_4304:
	defb 0cdh,079h,043h,0d8h,0c3h,062h,043h,0cdh,075h,044h,00eh,005h,0cdh,05dh,07fh,03eh	; 4304  .yC..bC.uD...].>
	defb 002h,032h,0a0h,0c2h,03eh,001h,018h,053h,0afh,032h,063h,0c7h,0cdh,0a4h,046h,00eh	; 4314  .2..>..S.2c...F.
	defb 006h,0cdh,05dh,07fh,00eh,000h,03ah,001h,0c8h,0a7h,028h,001h,00ch,03ah,066h,0c7h	; 4324  ..]...:...(..:f.
	defb 0b7h,020h,007h,03ah,041h,0cah,0a7h,028h,001h,00ch,079h,0feh,002h,03eh,001h,020h	; 4334  . .:A..(..y..>.
	defb 002h,03eh,003h,032h,0a0h,0c2h,018h,0cch,03eh,001h,032h,063h,0c7h,0cdh,0a4h,046h	; 4344  .>.2....>.2c...F
	defb 00eh,006h,0cdh,05dh,07fh,03eh,001h,032h,0a0h,0c2h,018h,0b8h,018h,0b6h,021h,0a0h	; 4354  ...].>.2......!.
	defb 0c2h,07eh,036h,000h,021h,074h,043h,0cdh,0f5h,009h,07eh,021h,0b6h,0c1h,077h,0c9h	; 4364  .~6.!tC...~!..w.
	defb 001h,002h,003h,004h,005h,03ah,01ah,0c2h,0a7h,020h,00eh,03ah,080h,0c3h,0a7h,020h	; 4374  .....:... .:...
	defb 008h,03ah,0bbh,0c2h,0a7h,020h,007h,0a7h,0c9h,021h,01ah,0c2h,036h,001h,0cdh,0c2h	; 4384  .:... ...!..6...
	defb 0a6h,0cdh,05dh,002h,0cdh,08fh,042h,0cdh,083h,051h,03eh,001h,0cdh,0d6h,04fh,0afh	; 4394  ..]...B..Q>...O.
	defb 032h,0a1h,0c1h,032h,0b6h,0c1h,032h,01ch,0c2h,032h,01eh,0c2h,0cdh,078h,01ch,0cdh	; 43a4  2..2..2..2...x..
	defb 041h,044h,037h,0c9h	; 43b4

; ======================================================================
; CODIGO 0x43b8..0x43d7  (31 bytes)
; ======================================================================


L_43B8:
	ld a,(0c801h)		;43b8
	ld hl,043d7h		;43bb
	ld b,02ch		;43be
L_43C0:
	cp (hl)			;43c0
	jr z,L_43C9		;43c1
	inc hl			;43c3
	inc hl			;43c4
	dec b			;43c5
	djnz L_43C0		;43c6
	ret			;43c8
L_43C9:
	inc hl			;43c9
	ld a,(hl)			;43ca
	ld b,a			;43cb
	call 09443h		;43cc   ; -> partida L_9443
	cp b			;43cf
	ret c			;43d0
	ld a,002h		;43d1
	ld (0c2a0h),a		;43d3
	ret			;43d6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x43d7..0x4400  (41 bytes)
DATA_43D7:
	defb 002h,0e6h,006h,0e6h,007h,0b3h,008h,0e6h,00eh,0b3h,00fh,0e6h,010h,0e6h,011h,0e6h	; 43d7  ................
	defb 014h,0e6h,015h,0e6h,019h,0cch,016h,0e6h,00ch,0cch,01ch,0cch,01dh,0cch,031h,0cch	; 43e7  ..............1.
	defb 03ch,0b3h,03dh,0b3h,040h,0e6h,041h,0e6h,042h	; 43f7  <.=.@.A.B

; ======================================================================
; CODIGO 0x4400..0x441b  (27 bytes)
; ======================================================================


L_4400:
	ret nz			;4400
	ld b,e			;4401
	ret nz			;4402
L_4403:
	push af			;4403
	xor a			;4404
	ld (0c268h),a		;4405
	pop af			;4408
	ld hl,0441bh		;4409
	ld bc,00013h		;440c
	cpir		;440f
	ret nz			;4411
	ld bc,00012h		;4412
	add hl,bc			;4415
	ld a,(hl)			;4416
	ld (0c268h),a		;4417
	ret			;441a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x441b..0x4441  (38 bytes)
DATA_441B:
	defb 012h,028h,02ah,034h,02fh,03bh,013h,03dh,03eh,042h,043h,027h,032h,029h,033h,02bh	; 441b  .(*4/..=>BC'2)3+
	defb 02ch,02eh,02dh,012h,028h,02ah,034h,02fh,03bh,013h,03dh,03eh,042h,043h,027h,032h	; 442b  ,.-.(*4/..=>BC'2
	defb 033h,033h,02bh,02bh,02dh,02dh	; 443b

; ======================================================================
; CODIGO 0x4441..0x446f  (46 bytes)
; ======================================================================


L_4441:
	ld a,(0446fh)		;4441
	or a			;4444
	jr z,L_444E		;4445
	call L_445C		;4447
	or a			;444a
	ret z			;444b
	ld b,b			;444c
	ret			;444d
L_444E:
	ld a,001h		;444e
	ld (0446fh),a		;4450
	call L_445C		;4453
	neg		;4456
	ld (04470h),a		;4458
	ret			;445b
L_445C:
	ld hl,04000h		;445c
	ld bc,06e00h		;445f
	xor a			;4462
	ex af,af'			;4463
L_4464:
	ex af,af'			;4464
	add a,(hl)			;4465
	inc hl			;4466
	dec bc			;4467
	ex af,af'			;4468
	ld a,b			;4469
	or c			;446a
	jr nz,L_4464		;446b
	ex af,af'			;446d
	ret			;446e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x446f..0x4874  (1029 bytes)
DATA_446F:
	defb 000h,000h,0b7h,0c9h,037h,0c9h,0cdh,08dh,09ch,0afh,032h,0cfh,0c2h,049h,00eh,001h	; 446f  ....7.....2..I..
	defb 0cdh,05dh,07fh,049h,0cdh,022h,080h,049h,0cdh,06ah,046h,0dah,05fh,046h,049h,0cdh	; 447f  .].I.".I.jF._FI.
	defb 00ch,053h,0cdh,09ch,086h,03ah,0aah,0c2h,0feh,005h,0d2h,024h,045h,0cdh,09dh,045h	; 448f  .S...:.....$E..E
	defb 0cdh,039h,045h,049h,0cdh,003h,046h,049h,0dah,00ch,046h,049h,0cdh,006h,0a3h,0cdh	; 449f  .9EI..FI..FI....
	defb 0fch,080h,049h,0cdh,0e6h,057h,049h,0cdh,040h,08ah,0cdh,0e8h,086h,049h,0cdh,01fh	; 44af  ..I..WI.@....I..
	defb 05dh,049h,0cdh,04bh,046h,03ah,0f0h,0c2h,0b7h,0c4h,037h,046h,049h,0cdh,0b8h,0a5h	; 44bf  ]I.KF:....7FI...
	defb 049h,0d2h,0e9h,044h,049h,0cdh,087h,0a5h,049h,0cdh,0e6h,057h,03eh,099h,0cdh,057h	; 44cf  I..DI...I..W>..W
	defb 002h,049h,0cdh,0f5h,087h,049h,0cdh,03eh,05dh,049h,049h,0cdh,00bh,07bh,011h,01dh	; 44df  .I...I.>]II..{..
	defb 011h,0cdh,0c4h,018h,0b7h,0c0h,00eh,002h,0cdh,05dh,07fh,049h,0cdh,0fdh,046h,049h	; 44ef  .........].I..FI
	defb 0dah,00dh,047h,049h,0cdh,087h,045h,049h,0cdh,098h,04fh,049h,03ah,0a5h,0c2h,0d6h	; 44ff  ..GI..EI..OI:...
	defb 012h,0feh,004h,038h,010h,03ah,0aah,0c2h,0feh,002h,028h,009h,03ah,0cfh,0c2h,0b7h	; 450f  ...8.:....(.:...
	defb 03eh,001h,0c4h,0c3h,059h,049h,0cdh,0f2h,0a2h,049h,0dch,0c0h,047h,049h,0cdh,0d8h	; 451f  >...YI...I..GI..
	defb 045h,0dah,0cch,045h,03eh,002h,032h,0a0h,0c2h,0c9h,02ah,0f5h,0c2h,023h,022h,0f5h	; 452f  E..E>.2...*..#".
	defb 0c2h,07ch,0e6h,0fch,0c8h,03eh,003h,032h,0aah,0c2h,03eh,00eh,032h,0a5h,0c2h,0afh	; 453f  .|...>.2..>.2...
	defb 032h,0c8h,0c2h,0c9h,0cdh,0d3h,057h,0cdh,0f2h,057h,049h,0cdh,0f5h,087h,049h,0cdh	; 454f  2.....W..WI...I.
	defb 03eh,05dh,049h,0cdh,0b8h,0a5h,0d2h,07eh,045h,049h,0cdh,087h,0a5h,049h,0cdh,0e6h	; 455f  >]I....~EI...I..
	defb 057h,03eh,099h,0cdh,057h,002h,049h,0cdh,0f5h,087h,049h,0cdh,03eh,05dh,049h,049h	; 456f  W>..W.I...I.>]II
	defb 0cdh,00bh,07bh,049h,0cdh,098h,04fh,0c9h,03ah,0aah,0c2h,0feh,003h,0c0h,03ah,0a5h	; 457f  ..{I..O.:.....:.
	defb 0c2h,0feh,014h,028h,01fh,0feh,012h,028h,020h,0feh,013h,028h,01ch,0c9h,03ah,0aah	; 458f  ...(...( ..(..:.
	defb 0c2h,0feh,002h,0c0h,03ah,0a5h,0c2h,0feh,018h,028h,013h,0feh,017h,028h,014h,0feh	; 459f  ....:....(...(..
	defb 016h,028h,015h,0c9h,03eh,019h,0c3h,0c3h,059h,03eh,018h,0c3h,0c3h,059h,03eh,01eh	; 45af  .(..>...Y>...Y>.
	defb 0c3h,0c3h,059h,03eh,01fh,0c3h,0c3h,059h,03eh,012h,0c3h,0c3h,059h,0cdh,05dh,002h	; 45bf  ..Y>...Y>...Y.].
	defb 0cdh,04bh,091h,03eh,001h,032h,0bbh,0c2h,0c9h,03ah,071h,0c7h,0b7h,0c0h,0ddh,021h	; 45cf  .K.>.2...:q....!
	defb 000h,0c8h,0cdh,0efh,045h,0d0h,03ah,066h,0c7h,0b7h,037h,0c0h,0ddh,021h,040h,0cah	; 45df  ....E.:f..7..!@.
	defb 0ddh,07eh,001h,0feh,045h,0c8h,0b7h,037h,0c8h,0ddh,07eh,01ch,0e6h,040h,0feh,040h	; 45ef  .~..E..7..~..@.@
	defb 037h,0c8h,0b7h,0c9h,03ah,0aah,0c2h,0feh,004h,037h,0c8h,0b7h,0c9h,0cdh,012h,046h	; 45ff  7...:....7.....F
	defb 0c3h,024h,045h,011h,001h,011h,0cdh,0c4h,018h,0b7h,020h,013h,03ah,0eeh,0c2h,0b7h	; 460f  .$E....... .:...
	defb 03eh,00dh,0c2h,0c3h,059h,049h,0cdh,05bh,08fh,049h,03eh,00dh,0fah,0c3h,059h,0cdh	; 461f  >...YI.[.I>...Y.
	defb 04bh,091h,03eh,001h,032h,0bbh,0c2h,0c9h,0cdh,055h,046h,03ah,0a5h,0c2h,0feh,015h	; 462f  K.>.2....UF:....
	defb 0c0h,03eh,020h,0cdh,0c3h,059h,03eh,001h,032h,0bbh,0c2h,0c9h,03ah,001h,0c8h,0feh	; 463f  .> ..Y>.2...:...
	defb 045h,028h,003h,0feh,047h,0c0h,0afh,032h,0a0h,0c7h,032h,0c0h,0c7h,0c3h,0dbh,06fh	; 464f  E(..G..2..2....o
	defb 03eh,033h,0cdh,0c3h,059h,03eh,001h,032h,080h,0c3h,0c9h,03ah,0eeh,0c2h,0b7h,0c8h	; 465f  >3..Y>.2...:....
	defb 0cdh,08dh,09eh,078h,0b7h,0c8h,03ah,006h,0c3h,0a1h,0b9h,037h,03fh,0c0h,021h,050h	; 466f  ...x..:....7?.!P
	defb 0c1h,0cdh,08dh,046h,0d0h,021h,055h,0c1h,0cdh,08dh,046h,0d0h,037h,0c9h,006h,003h	; 467f  ...F.!U...F.7...
	defb 0c5h,0e5h,07eh,03ch,028h,006h,03dh,0cdh,09fh,083h,07ah,0b3h,0e1h,0c1h,0b7h,0c0h	; 468f  ..~<(.=...z.....
	defb 023h,010h,0edh,037h,0c9h,0cdh,0fch,09fh,0ddh,07eh,001h,0b7h,0c8h,0cdh,007h,04eh	; 469f  #..7.....~.....N
	defb 00eh,003h,0cdh,05dh,07fh,049h,0cdh,03ah,080h,049h,0cdh,045h,092h,0ddh,07eh,017h	; 46af  ...].I.:.I.E..~.
	defb 0b7h,03eh,01ah,0c4h,0c3h,059h,049h,0cdh,08dh,0a2h,049h,03eh,001h,032h,061h,0c7h	; 46bf  .>...YI...I>.2a.
	defb 03ah,018h,0c2h,0f5h,0cdh,04eh,048h,0cdh,0b5h,09fh,049h,0cdh,029h,047h,0f1h,0cdh	; 46cf  :....NH...I.)G..
	defb 057h,048h,049h,0cdh,0fdh,046h,049h,0dah,00dh,047h,049h,0cdh,01bh,047h,049h,00eh	; 46df  WHI..FI..GI..GI.
	defb 004h,0cdh,05dh,07fh,049h,0cdh,0d8h,045h,0dah,0cch,045h,049h,0c9h,0c9h,011h,000h	; 46ef  ..].I..E..EI....
	defb 011h,0cdh,0c4h,018h,0b7h,0c0h,03ah,081h,0ceh,0b7h,037h,0c8h,0b7h,0c9h,0cdh,05dh	; 46ff  ......:...7....]
	defb 002h,03eh,008h,0cdh,0c3h,059h,03eh,001h,032h,080h,0c3h,0c9h,0cdh,0f2h,0a2h,0f5h	; 470f  .>...Y>.2.......
	defb 03eh,09fh,0dch,057h,002h,0f1h,0dah,042h,0a6h,0c9h,049h,0afh,011h,0fah,020h,0cdh	; 471f  >..W...B..I... .
	defb 0e1h,018h,049h,0cdh,0ach,05ah,049h,0d8h,00eh,008h,0cdh,05dh,07fh,049h,03ah,060h	; 472f  ..I..ZI....].I:`
	defb 0c7h,0feh,008h,028h,07ch,0feh,009h,028h,029h,0feh,007h,0cah,01fh,048h,0feh,00ah	; 473f  ...(|..()....H..
	defb 0cah,0e5h,047h,0feh,004h,0cah,0f3h,047h,0feh,005h,0cah,002h,048h,0feh,006h,0cah	; 474f  ..G....G....H...
	defb 011h,048h,0b7h,020h,001h,0c9h,049h,0cdh,029h,092h,049h,0cdh,007h,059h,049h,0c3h	; 475f  .H. ..I.).I..YI.
	defb 0f5h,093h,0cdh,045h,092h,0cdh,02eh,048h,028h,03ah,0cdh,045h,092h,0cdh,022h,090h	; 476f  ...E...H(:.E..".
	defb 049h,0cdh,045h,092h,0cdh,0aah,047h,0cdh,063h,093h,049h,0cdh,00bh,07bh,049h,0cdh	; 477f  I.E...G.c.I..{I.
	defb 0b8h,0a5h,0d2h,09ah,047h,0cdh,087h,0a5h,0cdh,00bh,07bh,0cdh,0c9h,042h,049h,0cdh	; 478f  ....G.....{..BI.
	defb 098h,04fh,049h,0cdh,0f5h,093h,03eh,017h,0c3h,0c3h,059h,0ddh,0cbh,01ch,0feh,0ddh	; 479f  .OI...>...Y.....
	defb 0cbh,01ch,0f6h,0c9h,03ah,062h,0c7h,0feh,002h,0d0h,03ch,021h,006h,0c3h,0b6h,077h	; 47af  ....:b....<!...w
	defb 0c9h,03eh,09fh,0cdh,057h,002h,049h,03ah,064h,0c7h,0b7h,028h,010h,049h,021h,01eh	; 47bf  .>..W.I:d..(.I!.
	defb 0c2h,036h,0ffh,023h,03ah,064h,0c7h,077h,0cdh,042h,0a6h,049h,0c9h,0cdh,06ah,048h	; 47cf  .6.#:d.w.B.I..jH
	defb 03eh,009h,0cdh,0c3h,059h,0c9h,03eh,015h,0cdh,0c3h,059h,0cdh,04bh,091h,03eh,001h	; 47df  >...Y.>...Y.K.>.
	defb 032h,0bbh,0c2h,0c9h,049h,0cdh,007h,059h,049h,0cdh,096h,07eh,049h,03eh,01ch,0cdh	; 47ef  2...I..YI..~I>..
	defb 0c3h,059h,0c9h,049h,0cdh,007h,059h,049h,0cdh,09ch,07eh,049h,03eh,01dh,0cdh,0c3h	; 47ff  .Y.I..YI..~I>...
	defb 059h,0c9h,049h,0cdh,007h,059h,049h,0cdh,0b0h,07eh,049h,03eh,02dh,0c3h,0c3h,059h	; 480f  Y.I..YI..~I>-..Y
	defb 049h,0cdh,007h,059h,049h,0cdh,082h,07eh,049h,03eh,01bh,0cdh,0c3h,059h,0c9h,0ddh	; 481f  I..YI..~I>...Y..
	defb 07eh,001h,021h,03ah,048h,001h,014h,000h,0edh,0b1h,0c9h,009h,012h,028h,013h,033h	; 482f  ~.!:H........(.3
	defb 044h,029h,02ah,02bh,02ch,02dh,02fh,030h,03eh,027h,042h,043h,045h,046h,047h,0cdh	; 483f  D)*+,-/0>'BCEFG.
	defb 061h,048h,0c0h,0afh,032h,018h,0c2h,0c9h,008h,0cdh,061h,048h,0c0h,008h,032h,018h	; 484f  aH..2.....aH..2.
	defb 0c2h,0c9h,03ah,001h,0c8h,0feh,045h,0c8h,0feh,047h,0c9h,006h,014h,0c5h,0cdh,0c4h	; 485f  ..:...E..G......
	defb 057h,0c1h,010h,0f9h,0c9h	; 486f

; ======================================================================
; CODIGO 0x4874..0x4916  (162 bytes)
; ======================================================================


L_4874:
	call L_4B46		;4874
	call L_4B7F		;4877
	call L_4909		;487a
	ld (0d683h),hl		;487d
	ld (0d682h),a		;4880   ; 0xD682 sectores_trozo = A (sectores del trozo que se lee (lee_al_cartucho))
	call L_4289		;4883
	push hl			;4886
	ld de,0d6a0h		;4887
	ld bc,0000ah		;488a
	ldir		;488d
	pop hl			;488f
	call L_4930		;4890
	ld (0d68eh),a		;4893
	inc hl			;4896
	ld a,(hl)			;4897
	ld (0d68fh),a		;4898
	ld (0d685h),a		;489b
	ld (0d6b9h),a		;489e
	call L_4A8D		;48a1
	call L_4909		;48a4
	ld l,a			;48a7
	ld h,000h		;48a8
	push hl			;48aa
	call L_4922		;48ab
	ld (0d688h),hl		;48ae
	pop hl			;48b1
	add hl,hl			;48b2
	call L_4922		;48b3
	ld (0d686h),hl		;48b6
	ld hl,(0c318h)		;48b9
	ld de,003fch		;48bc
	add hl,de			;48bf
	ld (0d68ah),hl		;48c0
	call L_48CB		;48c3
	call L_48DA		;48c6
	jr L_48FB		;48c9
L_48CB:
	ld b,010h		;48cb
	ld a,001h		;48cd
	ld hl,0d6c0h		;48cf
L_48D2:
	ld (hl),a			;48d2
	inc hl			;48d3
	inc a			;48d4
	djnz L_48D2		;48d5
	ld (hl),0ffh		;48d7
	ret			;48d9
L_48DA:
	call L_49D0		;48da
	ret nc			;48dd
	call 00a10h		;48de   ; -> motor L_0A10
L_48E1:
	ld a,(hl)			;48e1
	cp 0ffh		;48e2
	ret z			;48e4
	call L_4B71		;48e5
	call z,L_48EE		;48e8
	inc hl			;48eb
	jr L_48E1		;48ec
L_48EE:
	push hl			;48ee
	ld a,(hl)			;48ef
	dec a			;48f0
	ld hl,0d6c0h		;48f1
	call 009f5h		;48f4   ; -> motor L_09F5
	set 7,(hl)		;48f7
	pop hl			;48f9
	ret			;48fa
L_48FB:
	ld a,(ix+00ch)		;48fb
	and a			;48fe
	ret z			;48ff
	dec a			;4900
	ld hl,(0d6a6h)		;4901
	call 00a10h		;4904   ; -> motor L_0A10
	jr L_48E1		;4907
L_4909:
	ld l,(ix+008h)		;4909
	ld h,(ix+009h)		;490c
	push hl			;490f
	call 00a3ah		;4910   ; -> motor L_0A3A
	ld a,l			;4913
	pop hl			;4914
	ret			;4915

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4916..0x4922  (12 bytes)
DATA_4916:
	defb 021h,000h,000h,018h,007h,0cdh,009h,049h,06fh,026h,000h,029h	; 4916  !......Io&.)

; ======================================================================
; CODIGO 0x4922..0x492d  (11 bytes)
; ======================================================================


L_4922:
	ld de,0001ch		;4922
	add hl,de			;4925
	push hl			;4926
	call L_4289		;4927
	pop de			;492a
	add hl,de			;492b
	ret			;492c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x492d..0x4930  (3 bytes)
DATA_492D:
	defb 0cdh,089h,042h	; 492d

; ======================================================================
; CODIGO 0x4930..0x4938  (8 bytes)
; ======================================================================


L_4930:
	ld a,00fh		;4930
	call 009f5h		;4932   ; -> motor L_09F5
	ld a,(hl)			;4935
	and a			;4936
	ret			;4937

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4938..0x4942  (10 bytes)
DATA_4938:
	defb 0cdh,089h,042h,03eh,00eh,0cdh,0f5h,009h,07eh,0c9h	; 4938  ..B>....~.

; ======================================================================
; CODIGO 0x4942..0x4aac  (362 bytes)
; ======================================================================


L_4942:
	ld hl,0c2d3h		;4942
	inc (hl)			;4945
	ld a,(0c2a9h)		;4946
	and 07fh		;4949
	cp 001h		;494b
	ret z			;494d
	ld a,(0c2f7h)		;494e
	and a			;4951
	jr nz,L_4963		;4952
	ld ix,0c800h		;4954
	call L_4972		;4958
	ld ix,0ca40h		;495b
	call L_4972		;495f
	ret			;4962
L_4963:
	ld ix,0ca40h		;4963
	call L_4972		;4967
	ld ix,0c800h		;496a
	call L_4972		;496e
	ret			;4971
L_4972:
	ld a,(ix+000h)		;4972
	and a			;4975
	ret z			;4976
	push hl			;4977
	push de			;4978
	push bc			;4979
	call L_4874		;497a
	call L_4A06		;497d
	ld hl,(0d688h)		;4980
	ld (0d680h),hl		;4983   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	call L_499F		;4986
	call L_49AE		;4989
	call L_49BC		;498c
	call L_49E5		;498f
	ld hl,(0d686h)		;4992
	ld (0d680h),hl		;4995   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	call L_49F3		;4998
	pop bc			;499b
	pop de			;499c
	pop hl			;499d
	ret			;499e
L_499F:
	call L_4A5A		;499f
	ld de,(0d6a2h)		;49a2
	ld hl,0d6c0h		;49a6
	ld a,001h		;49a9
	jp L_4ABE		;49ab
L_49AE:
	call L_4A69		;49ae
	ld de,(0d6a0h)		;49b1
	ld hl,0d6c0h		;49b5
	xor a			;49b8
	jp L_4ABE		;49b9
L_49BC:
	call L_4A6D		;49bc
	call L_49D0		;49bf
	ret nc			;49c2
L_49C3:
	call 00a10h		;49c3   ; -> motor L_0A10
L_49C6:
	push hl			;49c6
	call L_4B96		;49c7
	ex de,hl			;49ca
	pop hl			;49cb
	xor a			;49cc
	jp L_4ABE		;49cd
L_49D0:
	ld hl,(0d6a4h)		;49d0
	inc hl			;49d3
	ld a,(ix+00bh)		;49d4
	call 009f5h		;49d7   ; -> motor L_09F5
	ld a,(hl)			;49da
	and a			;49db
	ret z			;49dc
	dec a			;49dd
	push af			;49de
	call L_4B96		;49df
	pop af			;49e2
	scf			;49e3
	ret			;49e4
L_49E5:
	call L_4A71		;49e5
	ld a,(ix+00ch)		;49e8
	and a			;49eb
	ret z			;49ec
	dec a			;49ed
	ld hl,(0d6a6h)		;49ee
	jr L_49C3		;49f1
L_49F3:
	call L_4A75		;49f3
	ld a,(0d68eh)		;49f6
	cp 002h		;49f9
	jr z,L_4A01		;49fb
	and (ix+00dh)		;49fd
	ret z			;4a00
L_4A01:
	ld hl,(0d6a8h)		;4a01
	jr L_49C6		;4a04
L_4A06:
	ld b,005h		;4a06
	call L_4A77		;4a08
	ret c			;4a0b
	push af			;4a0c
	ld b,001h		;4a0d
	call L_4A77		;4a0f
	ld b,a			;4a12
	pop af			;4a13
	ld c,a			;4a14
	ld a,001h		;4a15
	cp c			;4a17
	jr z,L_4A2A		;4a18
	ld hl,(0c318h)		;4a1a
	push hl			;4a1d
	ld (hl),c			;4a1e
	inc hl			;4a1f
	ld (hl),b			;4a20
	inc hl			;4a21
	ex de,hl			;4a22
	pop hl			;4a23
	ld bc,0037eh		;4a24
	ldir		;4a27
	ret			;4a29
L_4A2A:
	push bc			;4a2a
	push bc			;4a2b
	ld hl,(0c318h)		;4a2c
	push hl			;4a2f
	ld (hl),c			;4a30
	inc hl			;4a31
	ld (hl),b			;4a32
	inc hl			;4a33
	ex de,hl			;4a34
	pop hl			;4a35
	ld bc,002feh		;4a36
	ldir		;4a39
	inc hl			;4a3b
	inc hl			;4a3c
	inc de			;4a3d
	inc de			;4a3e
	pop bc			;4a3f
	ld (hl),05eh		;4a40
	inc hl			;4a42
	ld (hl),b			;4a43
	dec hl			;4a44
	ld bc,0003eh		;4a45
	ldir		;4a48
	inc hl			;4a4a
	inc hl			;4a4b
	inc de			;4a4c
	inc de			;4a4d
	pop bc			;4a4e
	ld (hl),062h		;4a4f
	inc hl			;4a51
	ld (hl),b			;4a52
	dec hl			;4a53
	ld bc,0003eh		;4a54
	ldir		;4a57
	ret			;4a59
L_4A5A:
	ld b,000h		;4a5a
	call L_4A77		;4a5c
	ret c			;4a5f
	push af			;4a60
	call L_4A69		;4a61
	pop af			;4a64
	ld (0d685h),a		;4a65
	ret			;4a68
L_4A69:
	ld b,001h		;4a69
	jr L_4A77		;4a6b
L_4A6D:
	ld b,002h		;4a6d
	jr L_4A77		;4a6f
L_4A71:
	ld b,003h		;4a71
	jr L_4A77		;4a73
L_4A75:
	ld b,004h		;4a75
L_4A77:
	ld hl,(0d6b7h)		;4a77
	ld a,h			;4a7a
	or l			;4a7b
	jr z,L_4A8B		;4a7c
	ld a,b			;4a7e
	call 009f5h		;4a7f   ; -> motor L_09F5
	ld a,(hl)			;4a82
	ld (0d685h),a		;4a83
	ld (0d6b9h),a		;4a86
	and a			;4a89
	ret			;4a8a
L_4A8B:
	scf			;4a8b
	ret			;4a8c
L_4A8D:
	ld a,(ix+001h)		;4a8d
	ld hl,04aach		;4a90
	cp 045h		;4a93
	jr z,L_4AA8		;4a95
	ld hl,04ab2h		;4a97
	cp 046h		;4a9a
	jr z,L_4AA8		;4a9c
	ld hl,04ab8h		;4a9e
	cp 047h		;4aa1
	jr z,L_4AA8		;4aa3
	ld hl,00000h		;4aa5
L_4AA8:
	ld (0d6b7h),hl		;4aa8
	ret			;4aab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4aac..0x4abe  (18 bytes)
DATA_4AAC:
	defb 021h,020h,020h,020h,000h,002h,000h,000h,000h,000h,000h,002h,060h,001h,021h,021h	; 4aac  !   ........`.!!
	defb 000h,001h	; 4abc

; ======================================================================
; CODIGO 0x4abe..0x4b9d  (223 bytes)
; ======================================================================


L_4ABE:
	ld (0d6b6h),a		;4abe
	ld (0d6b2h),de		;4ac1
L_4AC5:
	ld a,(hl)			;4ac5
	cp 0ffh		;4ac6
	ret z			;4ac8
	push hl			;4ac9
	ld (0d6b0h),a		;4aca
	call L_4CEE		;4acd
	pop hl			;4ad0
	inc hl			;4ad1
	jr L_4AC5		;4ad2
L_4AD4:
	ld b,a			;4ad4
	ld a,(0d6b6h)		;4ad5
	and a			;4ad8
	jr z,L_4AF9		;4ad9
	ld a,b			;4adb
	rlca			;4adc
	rlca			;4add
	rlca			;4ade
	and 003h		;4adf
	ld b,000h		;4ae1
	jr z,L_4AF0		;4ae3
	dec a			;4ae5
	add a,a			;4ae6
	add a,a			;4ae7
	inc a			;4ae8
	add a,a			;4ae9
	ld b,a			;4aea
	ld a,(0d6b9h)		;4aeb
	jr L_4AF3		;4aee
L_4AF0:
	ld a,(0d685h)		;4af0
L_4AF3:
	or b			;4af3
	ld (0d6b4h),a		;4af4
	jr L_4AFF		;4af7
L_4AF9:
	ld a,(0d685h)		;4af9
	ld (0d6b4h),a		;4afc
L_4AFF:
	call L_4B12		;4aff
	inc de			;4b02
	inc de			;4b03
	call L_4B12		;4b04
	ex de,hl			;4b07
	ld bc,0003eh		;4b08
	add hl,bc			;4b0b
	ex de,hl			;4b0c
	call L_4B12		;4b0d
	inc de			;4b10
	inc de			;4b11
L_4B12:
	call L_4B32		;4b12
	jr c,L_4B22		;4b15
	ld a,(hl)			;4b17
	and a			;4b18
	jr z,L_4B22		;4b19
	ld (de),a			;4b1b
	inc de			;4b1c
	ld a,(0d6b4h)		;4b1d
	ld (de),a			;4b20
	dec de			;4b21
L_4B22:
	ld a,(0d6b4h)		;4b22
	ld b,a			;4b25
	and 01eh		;4b26
	jr z,L_4B30		;4b28
	ld a,b			;4b2a
	add a,002h		;4b2b
	ld (0d6b4h),a		;4b2d
L_4B30:
	inc hl			;4b30
	ret			;4b31
L_4B32:
	push hl			;4b32
	and a			;4b33
	ld hl,(0c318h)		;4b34
	sbc hl,de		;4b37
	ccf			;4b39
	jr z,L_4B3E		;4b3a
	jr c,L_4B44		;4b3c
L_4B3E:
	and a			;4b3e
	ld hl,(0d68ah)		;4b3f
	sbc hl,de		;4b42
L_4B44:
	pop hl			;4b44
	ret			;4b45
L_4B46:
	ld e,(ix+002h)		;4b46
	ld d,(ix+003h)		;4b49
	call L_4B63		;4b4c
	ld de,(0c318h)		;4b4f
	add hl,de			;4b53
	ld (0d68ch),hl		;4b54
	ret			;4b57
L_4B58:
	call L_4B63		;4b58
	add hl,hl			;4b5b
	ld de,(0d68ch)		;4b5c
	add hl,de			;4b60
	ex de,hl			;4b61
	ret			;4b62
L_4B63:
	ld a,d			;4b63
	ld l,e			;4b64
	ld h,000h		;4b65
	add hl,hl			;4b67
	add hl,hl			;4b68
	add hl,hl			;4b69
	add hl,hl			;4b6a
	add hl,hl			;4b6b
	call 009f5h		;4b6c   ; -> motor L_09F5
	add hl,hl			;4b6f
	ret			;4b70
L_4B71:
	and a			;4b71
	ret z			;4b72
	push hl			;4b73
	dec a			;4b74
	ld hl,0d690h		;4b75
	call 009f5h		;4b78   ; -> motor L_09F5
	ld a,(hl)			;4b7b
	pop hl			;4b7c
	and a			;4b7d
	ret			;4b7e
L_4B7F:
	ld e,(ix+00eh)		;4b7f
	ld d,(ix+00fh)		;4b82
	ld hl,0d690h		;4b85
	ld b,010h		;4b88
L_4B8A:
	ld a,e			;4b8a
	and 001h		;4b8b
	ld (hl),a			;4b8d
	inc hl			;4b8e
	rr d		;4b8f
	rr e		;4b91
	djnz L_4B8A		;4b93
	ret			;4b95
L_4B96:
	ld a,0ffh		;4b96
L_4B98:
	cp (hl)			;4b98
	inc hl			;4b99
	jr nz,L_4B98		;4b9a
	ret			;4b9c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4b9d..0x4cee  (337 bytes)
DATA_4B9D:
	defb 0f5h,0cdh,0d4h,04bh,0f1h,0f5h,0cdh,009h,049h,0e5h,0cdh,016h,049h,0c1h,0f1h,016h	; 4b9d  ...K....I...I...
	defb 000h,0d9h,001h,020h,020h,0d9h,0f5h,0c5h,0cdh,0ebh,04bh,0c1h,0f1h,0f5h,0c5h,0cdh	; 4bad  ...  .....K.....
	defb 02dh,049h,0c1h,0e1h,07ch,028h,00ch,0f5h,0c5h,0cdh,01bh,049h,0c1h,0f1h,016h,000h	; 4bbd  -I..|(.....I....
	defb 0cdh,0ebh,04bh,0cdh,002h,04ch,0c9h,0ddh,07eh,008h,0cbh,047h,020h,001h,03dh,05fh	; 4bcd  ..K..L..~..G .=_
	defb 0ddh,07eh,009h,0cbh,047h,020h,001h,03dh,057h,0edh,053h,0fch,0c2h,0c9h,0f5h,0c5h	; 4bdd  .~..G .=W.S.....
	defb 0d9h,0c5h,0d9h,0cdh,0b7h,04ch,0d9h,0c1h,0d9h,038h,007h,0cdh,029h,04ch,0c1h,0f1h	; 4bed  .....L...8..)L..
	defb 018h,0ech,0f1h,0f1h,0c9h,0d9h,0a7h,021h,020h,020h,0edh,042h,020h,00dh,0edh,04bh	; 4bfd  .......!  .B ..K
	defb 0fch,0c2h,0cbh,039h,0cbh,038h,0cdh,018h,04ch,037h,0c9h,0a7h,0cbh,010h,0cbh,011h	; 4c0d  ...9.8..L7......
	defb 0ddh,07eh,006h,081h,06fh,0ddh,07eh,007h,080h,067h,0a7h,0c9h,0e5h,0d5h,0c5h,0d9h	; 4c1d  .~..o.~..g......
	defb 0e1h,0edh,05bh,0fch,0c2h,0e5h,0c5h,029h,0a7h,0cbh,010h,0a7h,0cbh,011h,0c5h,0cdh	; 4c2d  ..[....)........
	defb 067h,04ch,0e1h,047h,0c5h,0cdh,067h,04ch,0c1h,0b8h,0c1h,0e1h,0cdh,050h,04ch,0d9h	; 4c3d  gL.G..gL.....PL.
	defb 0d1h,0e1h,0c9h,0cch,057h,04ch,0d8h,04dh,044h,0c9h,0edh,05fh,080h,084h,085h,0cbh	; 4c4d  ....WL.MD.._....
	defb 047h,028h,002h,0edh,044h,0e6h,007h,0feh,005h,0c9h,0d5h,07ch,092h,030h,002h,0edh	; 4c5d  G(..D......|.0..
	defb 044h,057h,07dh,093h,030h,002h,0edh,044h,082h,0d1h,0c9h,0edh,053h,0fch,0c2h,0c3h	; 4c6d  DW}.0..D....S...
	defb 0a2h,04bh,0e5h,0cdh,016h,049h,0ebh,0e1h,018h,00dh,0e5h,0cdh,02dh,049h,0e1h,028h	; 4c7d  .K...I......-I.(
	defb 027h,0e5h,0cdh,01bh,049h,0ebh,0e1h,0cbh,03ch,0cbh,03dh,07dh,0ddh,0beh,008h,030h	; 4c8d  '...I...<.=}...0
	defb 017h,07ch,0ddh,0beh,009h,030h,011h,0d5h,0e5h,0ddh,066h,009h,0cdh,03ah,00ah,0f1h	; 4c9d  .|...0....f..:..
	defb 0cdh,0f5h,009h,0d1h,019h,07eh,0a7h,0c9h,0afh,0c9h,0d5h,0e5h,0c5h,0d9h,0c1h,0d9h	; 4cad  .....~..........
	defb 05fh,014h,0c5h,07eh,0e6h,01fh,0bbh,020h,003h,015h,028h,00bh,023h,010h,0f4h,0c1h	; 4cbd  _..~... ..(.#...
	defb 00dh,020h,0efh,0e1h,0d1h,037h,0c9h,07eh,0d1h,0d1h,0a7h,0edh,052h,0ebh,0f5h,0d9h	; 4ccd  . ...7.~....R...
	defb 079h,0d9h,091h,04fh,0d9h,078h,0d9h,090h,047h,0f1h,008h,0f1h,057h,008h,014h,0a7h	; 4cdd  y..O.x..G...W...
	defb 0c9h	; 4ced

; ======================================================================
; CODIGO 0x4cee..0x4e78  (394 bytes)
; ======================================================================


L_4CEE:
	ld hl,(0d680h)		;4cee   ; HL = 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld a,(0d6b0h)		;4cf1
	bit 7,a		;4cf4
	jr nz,L_4D30		;4cf6
	ld a,(0d6b6h)		;4cf8
	and a			;4cfb
	jr nz,L_4D08		;4cfc
	ld a,(0d6b0h)		;4cfe
	and 07fh		;4d01
	call L_4B71		;4d03
	jr nz,L_4D30		;4d06
L_4D08:
	ld bc,(0d683h)		;4d08
	call L_4D56		;4d0c
L_4D0F:
	ld a,(0d6b0h)		;4d0f
	and 07fh		;4d12
	ld bc,(0d683h)		;4d14
	call L_4D5E		;4d18
	ret c			;4d1b
	push hl			;4d1c
	push af			;4d1d
	ld d,b			;4d1e
	ld e,c			;4d1f
	call L_4B58		;4d20
	ld hl,(0d6b2h)		;4d23
	pop af			;4d26
	call L_4AD4		;4d27
	pop hl			;4d2a
	call L_4D49		;4d2b
	jr L_4D0F		;4d2e
L_4D30:
	ld bc,(0d683h)		;4d30
	call L_4D56		;4d34
L_4D37:
	ld a,(0d6b0h)		;4d37
	and 07fh		;4d3a
	ld bc,(0d683h)		;4d3c
	call L_4D5E		;4d40
	ret c			;4d43
	call L_4D49		;4d44
	jr L_4D37		;4d47
L_4D49:
	push hl			;4d49
	ld hl,(0d6b2h)		;4d4a
	inc hl			;4d4d
	inc hl			;4d4e
	inc hl			;4d4f
	inc hl			;4d50
	ld (0d6b2h),hl		;4d51
	pop hl			;4d54
	ret			;4d55
L_4D56:
	ld (0d6bah),hl		;4d56
	ld (0d6bch),bc		;4d59
	ret			;4d5d
L_4D5E:
	push hl			;4d5e
	ld hl,(0d6bah)		;4d5f
	push bc			;4d62
	exx			;4d63
	pop bc			;4d64
	exx			;4d65
	ld e,a			;4d66
	ld a,(0d6bch)		;4d67
	and a			;4d6a
	jr z,L_4D83		;4d6b
	ld c,a			;4d6d
	push bc			;4d6e
	ld a,(0d6bdh)		;4d6f
	ld b,a			;4d72
	jr L_4D76		;4d73
L_4D75:
	push bc			;4d75
L_4D76:
	ld a,(hl)			;4d76
	and 01fh		;4d77
	cp e			;4d79
	jr z,L_4D86		;4d7a
	inc hl			;4d7c
	djnz L_4D76		;4d7d
	pop bc			;4d7f
	dec c			;4d80
	jr nz,L_4D75		;4d81
L_4D83:
	pop hl			;4d83
	scf			;4d84
	ret			;4d85
L_4D86:
	ld a,(hl)			;4d86
	pop de			;4d87
	dec b			;4d88
	ld (0d6bch),bc		;4d89
	jr nz,L_4D94		;4d8d
	dec e			;4d8f
	ld (0d6bch),de		;4d90
L_4D94:
	inc b			;4d94
	inc hl			;4d95
	ld (0d6bah),hl		;4d96
	push af			;4d99
	exx			;4d9a
	ld a,c			;4d9b
	exx			;4d9c
	sub c			;4d9d
	ld c,a			;4d9e
	exx			;4d9f
	ld a,b			;4da0
	exx			;4da1
	sub b			;4da2
	ld b,a			;4da3
	pop af			;4da4
	pop hl			;4da5
	and a			;4da6
	ret			;4da7
L_4DA8:
	ret			;4da8
L_4DA9:
	call 02c54h		;4da9   ; -> motor L_2C54
	call L_4DCC		;4dac
	call L_4E1B		;4daf
	call L_4DB6		;4db2
	ret			;4db5
L_4DB6:
	call L_4DE8		;4db6
	xor a			;4db9
	ld (0c160h),a		;4dba
	call L_4DC5		;4dbd
	ld a,001h		;4dc0
	ld (0c160h),a		;4dc2
L_4DC5:
	call L_4E72		;4dc5
	call L_4E97		;4dc8
	ret			;4dcb
L_4DCC:
	ld hl,00000h		;4dcc
	ld bc,00080h		;4dcf
	ld a,0ffh		;4dd2
	jp L_4FAD		;4dd4
L_4DD7:
	ld a,(0c028h)		;4dd7
	xor 001h		;4dda
	ld (0c160h),a		;4ddc
	ld hl,00000h		;4ddf
	ld de,00080h		;4de2
	jp L_4FB9		;4de5
L_4DE8:
	ld d,000h		;4de8
	call L_4E10		;4dea
	ld d,001h		;4ded
	call L_4E10		;4def
	call L_4E07		;4df2
	ld hl,000bah		;4df5
	ld bc,0001ah		;4df8
	call 02f9ch		;4dfb   ; -> motor L_2F9C
	ld hl,000a1h		;4dfe
	ld bc,00018h		;4e01
	jp 02f9ch		;4e04   ; -> motor L_2F9C
L_4E07:
	ld hl,00081h		;4e07
	ld bc,0001fh		;4e0a
	jp 02f9ch		;4e0d   ; -> motor L_2F9C
L_4E10:
	ld hl,00080h		;4e10
	ld bc,00054h		;4e13
	ld a,0ffh		;4e16
	jp 00ed0h		;4e18   ; -> motor L_0ED0
L_4E1B:
	xor a			;4e1b
	call L_4E21		;4e1c
	ld a,001h		;4e1f
L_4E21:
	ld (0c160h),a		;4e21
	ld a,(0c2a9h)		;4e24
	and 07fh		;4e27
	ld b,0d6h		;4e29
	cp 001h		;4e2b
	jr z,L_4E35		;4e2d
	cp 002h		;4e2f
	jr z,L_4E51		;4e31
	ld b,0d7h		;4e33
L_4E35:
	ld a,b			;4e35
	ld hl,00078h		;4e36
	ld (0d680h),hl		;4e39   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ld hl,0d682h		;4e3c   ; HL apunta a 0xD682 sectores_trozo (sectores del trozo que se lee (lee_al_cartucho))
	ld de,0d683h		;4e3f
	ld bc,0001fh		;4e42
	ld (hl),a			;4e45
	ldir		;4e46
	ld a,000h		;4e48
	ld (de),a			;4e4a
	ld hl,0d680h		;4e4b   ; HL apunta a 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	jp 02f50h		;4e4e   ; -> motor L_2F50
L_4E51:
	ld de,00078h		;4e51
	ld b,020h		;4e54
L_4E56:
	push de			;4e56
	push bc			;4e57
	ld hl,0f838h		;4e58
	ld bc,00808h		;4e5b
	ld a,(0c160h)		;4e5e
	add a,a			;4e61
	add a,a			;4e62
	or 002h		;4e63
	call 00f0ch		;4e65   ; -> motor L_0F0C
	pop bc			;4e68
	pop de			;4e69
	ld hl,00800h		;4e6a
	add hl,de			;4e6d
	ex de,hl			;4e6e
	djnz L_4E56		;4e6f
	ret			;4e71
L_4E72:
	ld hl,04e78h		;4e72
	jp 02f50h		;4e75   ; -> motor L_2F50

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4e78..0x4e97  (31 bytes)
DATA_4E78:
	defb 0beh,008h,0f1h,0e8h,0e5h,001h,0beh,028h,0e8h,0eah,0ebh,0e7h,001h,0c9h,00ch,0edh	; 4e78  .......(........
	defb 0eeh,0efh,001h,0c9h,048h,0f0h,0e7h,0ebh,001h,0c9h,084h,0edh,0f1h,0f0h,000h	; 4e88  ....H..........

; ======================================================================
; CODIGO 0x4e97..0x4e9d  (6 bytes)
; ======================================================================


L_4E97:
	ld hl,04e9dh		;4e97
	jp 02f50h		;4e9a   ; -> motor L_2F50

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4e9d..0x4ec2  (37 bytes)
DATA_4E9D:
	defb 0a4h,008h,0e7h,0e4h,0e7h,001h,0a4h,028h,0e8h,0eah,0ebh,0e7h,001h,0aeh,00ch,0edh	; 4e9d  .......(........
	defb 0eeh,0efh,001h,0aeh,048h,0f0h,0e7h,0ebh,001h,0aeh,084h,0edh,0f1h,0f0h,001h,0aeh	; 4ead  ....H...........
	defb 0c0h,0e5h,0f2h,0f2h,000h	; 4ebd

; ======================================================================
; CODIGO 0x4ec2..0x504f  (397 bytes)
; ======================================================================


L_4EC2:
	call L_4EFF		;4ec2
	call 034e6h		;4ec5   ; -> motor L_34E6
	call 00b65h		;4ec8   ; -> motor L_0B65
	ld (0c0b9h),de		;4ecb
	ld hl,0c0bah		;4ecf
	ld de,028c9h		;4ed2
	call 02fc5h		;4ed5   ; -> motor L_2FC5
	ld a,(0c2c7h)		;4ed8
	call 00b65h		;4edb   ; -> motor L_0B65
	ld (0c0b9h),de		;4ede
	ld hl,0c0bah		;4ee2
	ld de,064c9h		;4ee5
	call 02fc5h		;4ee8   ; -> motor L_2FC5
	call 03506h		;4eeb   ; -> motor L_3506
	call 00b65h		;4eee   ; -> motor L_0B65
	ld (0c0b9h),de		;4ef1
	ld hl,0c0bah		;4ef5
	ld de,0a0c9h		;4ef8
	call 02fc5h		;4efb   ; -> motor L_2FC5
	ret			;4efe
L_4EFF:
	ld a,(0ce81h)		;4eff
	call 00b65h		;4f02   ; -> motor L_0B65
	ld (0c0b9h),de		;4f05
	ld hl,0c0bah		;4f09
	ld de,0d8beh		;4f0c
	jp 02fc5h		;4f0f   ; -> motor L_2FC5
L_4F12:
	ld a,(ix+020h)		;4f12
	call 00b65h		;4f15   ; -> motor L_0B65
	ld (0c0b9h),de		;4f18
	ld hl,0c0bah		;4f1c
	ld de,0d8a4h		;4f1f
	call 02fc5h		;4f22   ; -> motor L_2FC5
	call L_4F75		;4f25
	call 00b65h		;4f28   ; -> motor L_0B65
	ld (0c0b9h),de		;4f2b
	ld hl,0c0bah		;4f2f
	ld hl,0c0bah		;4f32
	ld de,028aeh		;4f35
	call 02fc5h		;4f38   ; -> motor L_2FC5
	ld a,(ix+023h)		;4f3b
	call 00b65h		;4f3e   ; -> motor L_0B65
	ld (0c0b9h),de		;4f41
	ld hl,0c0bah		;4f45
	ld de,064aeh		;4f48
	call 02fc5h		;4f4b   ; -> motor L_2FC5
	ld a,(ix+021h)		;4f4e
	call 00b65h		;4f51   ; -> motor L_0B65
	ld (0c0b9h),de		;4f54
	ld hl,0c0bah		;4f58
	ld de,0a0aeh		;4f5b
	call 02fc5h		;4f5e   ; -> motor L_2FC5
	ld a,(ix+022h)		;4f61
	call 00b65h		;4f64   ; -> motor L_0B65
	ld (0c0b9h),de		;4f67
	ld hl,0c0bah		;4f6b
	ld de,0dcaeh		;4f6e
	call 02fc5h		;4f71   ; -> motor L_2FC5
	ret			;4f74
L_4F75:
	ld a,001h		;4f75
	call 09270h		;4f77   ; -> partida L_9270
	push af			;4f7a
	ld a,002h		;4f7b
	call 09270h		;4f7d   ; -> partida L_9270
	pop bc			;4f80
	cp b			;4f81
	jr nc,L_4F85		;4f82
	ld a,b			;4f84
L_4F85:
	push af			;4f85
	ld a,003h		;4f86
	call 09270h		;4f88   ; -> partida L_9270
	pop bc			;4f8b
	cp b			;4f8c
	jr nc,L_4F90		;4f8d
	ld a,b			;4f8f
L_4F90:
	ret			;4f90
L_4F91:
	call L_4EC2		;4f91
	call 02819h		;4f94   ; -> motor L_2819
	ret			;4f97
L_4F98:
	ld a,(0c2bch)		;4f98
	ld ix,0c800h		;4f9b
	or a			;4f9f
	jr z,L_4FA6		;4fa0
	ld ix,0ca40h		;4fa2
L_4FA6:
	call L_4F12		;4fa6
	call 02830h		;4fa9   ; -> motor L_2830
	ret			;4fac
L_4FAD:
	push hl			;4fad
	push bc			;4fae
	call L_4FB6		;4faf
	pop de			;4fb2
	pop hl			;4fb3
	jr L_4FC9		;4fb4
L_4FB6:
	jp 00dfbh		;4fb6   ; -> motor L_0DFB
L_4FB9:
	ld a,(0c2f9h)		;4fb9
	or a			;4fbc
	ld c,003h		;4fbd
	jr z,L_4FC3		;4fbf
	ld c,001h		;4fc1
L_4FC3:
	ld a,(0c160h)		;4fc3
	jp 00ea2h		;4fc6   ; -> motor L_0EA2
L_4FC9:
	ld a,(0c2f9h)		;4fc9
	or a			;4fcc
	ld c,003h		;4fcd
	jr z,L_4FD3		;4fcf
	ld c,001h		;4fd1
L_4FD3:
	jp 00e18h		;4fd3   ; -> motor L_0E18
L_4FD6:
	ld (0c2a8h),a		;4fd6
	jr L_4FE1		;4fd9
L_4FDB:
	ld (0c2a8h),a		;4fdb
	call L_5191		;4fde
L_4FE1:
	push hl			;4fe1
	push de			;4fe2
	push bc			;4fe3
	push ix		;4fe4
	call L_5042		;4fe6
	ld a,(0c2a8h)		;4fe9
	rla			;4fec
	call c,L_5019		;4fed
	ld a,(0c2a8h)		;4ff0
	rra			;4ff3
	call c,01080h		;4ff4   ; -> motor L_1080
	ld a,(0c2a8h)		;4ff7
	rra			;4ffa
	call c,0107ah		;4ffb   ; -> motor L_107A
	ld a,(0c2a8h)		;4ffe
	rla			;5001
	call c,0375fh		;5002   ; -> motor L_375F
	ld a,(0c2a8h)		;5005
	rla			;5008
	call nc,005bdh		;5009   ; -> motor L_05BD
	ld a,(0c2a8h)		;500c
	rla			;500f
	call c,L_5029		;5010
	pop ix		;5013
	pop bc			;5015
	pop de			;5016
	pop hl			;5017
	ret			;5018
L_5019:
	call L_5035		;5019
	call L_5149		;501c
	call L_4942		;501f
	call L_505B		;5022
	call 00dc2h		;5025   ; -> motor L_0DC2
	ret			;5028
L_5029:
	call L_51CE		;5029
	call L_5035		;502c
	ld hl,0c2a9h		;502f
	res 7,(hl)		;5032
	ret			;5034
L_5035:
	ld a,(0c2a9h)		;5035
	rla			;5038
	ret nc			;5039
	ld a,(0c028h)		;503a
	xor 001h		;503d
	jp L_4E21		;503f
L_5042:
	ld hl,0c2f9h		;5042
	ld a,(hl)			;5045
	or a			;5046
	ret z			;5047
	ld a,(0c767h)		;5048
	or a			;504b
	ret nz			;504c
	ld (hl),a			;504d
	ret			;504e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x504f..0x505b  (12 bytes)
DATA_504F:
	defb 03eh,080h,032h,0a8h,0c2h,0cdh,019h,050h,0cdh,091h,051h,0c9h	; 504f  >.2....P..Q.

; ======================================================================
; CODIGO 0x505b..0x51f2  (407 bytes)
; ======================================================================


L_505B:
	call L_50F6		;505b
	ld hl,(0c318h)		;505e
	ld de,(0c31ch)		;5061
	ld bc,0200fh		;5065
L_5068:
	push bc			;5068
L_5069:
	push hl			;5069
	push de			;506a
	push bc			;506b
	call L_5080		;506c
	pop bc			;506f
	pop de			;5070
	pop hl			;5071
	inc de			;5072
	inc de			;5073
	inc hl			;5074
	inc hl			;5075
	djnz L_5069		;5076
	pop bc			;5078
	dec c			;5079
	jr nz,L_5068		;507a
	call L_4DD7		;507c
	ret			;507f
L_5080:
	ex de,hl			;5080
	ld c,(hl)			;5081
	inc hl			;5082
	ld b,(hl)			;5083
	ex de,hl			;5084
	ld e,(hl)			;5085
	inc hl			;5086
	ld d,(hl)			;5087
	dec hl			;5088
	ex de,hl			;5089
	and a			;508a
	sbc hl,bc		;508b
	ret z			;508d
	add hl,bc			;508e
	call L_5136		;508f
	ld a,h			;5092
	bit 5,a		;5093
	jr z,L_5099		;5095
	res 6,a		;5097
L_5099:
	and 0deh		;5099
	jr z,L_50C3		;509b
	and 0c0h		;509d
	jr z,L_50BA		;509f
	rlca			;50a1
	rlca			;50a2
	and 003h		;50a3
	dec a			;50a5
	ld hl,001d6h		;50a6
	call 009f5h		;50a9   ; -> motor L_09F5
	call L_512C		;50ac
	ld bc,00808h		;50af
	ld a,(0d681h)		;50b2   ; A = 0xD681 tmp_d680+1 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	and 0fch		;50b5
	jp 00f0ch		;50b7   ; -> motor L_0F0C
L_50BA:
	push de			;50ba
	push hl			;50bb
	call L_50C3		;50bc
	pop hl			;50bf
	pop de			;50c0
	jr L_50DD		;50c1
L_50C3:
	ld a,h			;50c3
	bit 5,a		;50c4
	jr nz,L_50CA		;50c6
	res 6,a		;50c8
L_50CA:
	and 061h		;50ca
	ld h,a			;50cc
	call L_5106		;50cd
	ld b,a			;50d0
	ld a,(0d681h)		;50d1   ; A = 0xD681 tmp_d680+1 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	and 0fch		;50d4
	or b			;50d6
	ld bc,00808h		;50d7
	jp 00f0ch		;50da   ; -> motor L_0F0C
L_50DD:
	ld a,h			;50dd
	rra			;50de
	and 00fh		;50df
	dec a			;50e1
	ld hl,001d8h		;50e2
	call 009f5h		;50e5   ; -> motor L_09F5
	call L_512C		;50e8
	ld bc,00808h		;50eb
	ld a,(0d680h)		;50ee   ; A = 0xD680 tmp_d680 (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	and 03fh		;50f1
	jp 00f92h		;50f3   ; -> motor L_0F92
L_50F6:
	ld a,(0c028h)		;50f6
	and a			;50f9
	ld hl,00698h		;50fa
	jr z,L_5102		;50fd
	ld hl,00288h		;50ff
L_5102:
	ld (0d680h),hl		;5102   ; 0xD680 tmp_d680 = HL (trabajo: el disco pedido (pide_disco), la direccion de lectura (lee_al_cartucho), la paleta del fundido)
	ret			;5105
L_5106:
	push de			;5106
	ld d,h			;5107
	ld a,h			;5108
	and 001h		;5109
	ld h,a			;510b
	ld a,d			;510c
	rlca			;510d
	rlca			;510e
	rlca			;510f
	and 003h		;5110
	and a			;5112
	ld de,08002h		;5113
	jr z,L_5121		;5116
	dec a			;5118
	ld de,00002h		;5119
	jr z,L_5121		;511c
	ld de,00003h		;511e
L_5121:
	push de			;5121
	call 03320h		;5122   ; -> motor L_3320
	pop de			;5125
	ld a,l			;5126
	add a,d			;5127
	ld l,a			;5128
	ld a,e			;5129
	pop de			;512a
	ret			;512b
L_512C:
	push de			;512c
	call 03320h		;512d   ; -> motor L_3320
	pop de			;5130
	ld a,l			;5131
	add a,080h		;5132
	ld l,a			;5134
	ret			;5135
L_5136:
	push hl			;5136
	and a			;5137
	ex de,hl			;5138
	ld de,(0c318h)		;5139
	sbc hl,de		;513d
	srl h		;513f
	rr l		;5141
	call 03320h		;5143   ; -> motor L_3320
	ex de,hl			;5146
	pop hl			;5147
	ret			;5148
L_5149:
	ld a,(0c2a9h)		;5149
	and 07fh		;514c
	ld bc,04000h		;514e
	cp 001h		;5151
	jr z,L_515F		;5153
	ld bc,020ffh		;5155
	cp 002h		;5158
	jr z,L_516F		;515a
	ld bc,08000h		;515c
L_515F:
	ld hl,(0c318h)		;515f
	push hl			;5162
	ld (hl),c			;5163
	inc hl			;5164
	ld (hl),b			;5165
	inc hl			;5166
	ex de,hl			;5167
	pop hl			;5168
	ld bc,003beh		;5169
	ldir		;516c
	ret			;516e
L_516F:
	ld hl,(0c318h)		;516f
	ld de,00340h		;5172
	add hl,de			;5175
	push hl			;5176
	ld (hl),c			;5177
	inc hl			;5178
	ld (hl),b			;5179
	inc hl			;517a
	ex de,hl			;517b
	pop hl			;517c
	ld bc,0007eh		;517d
	ldir		;5180
	ret			;5182
L_5183:
	ld hl,0d600h		;5183
	ld b,020h		;5186
L_5188:
	ld (hl),0d4h		;5188
	inc hl			;518a
	inc hl			;518b
	inc hl			;518c
	inc hl			;518d
	djnz L_5188		;518e
	ret			;5190
L_5191:
	push hl			;5191
	push de			;5192
	push bc			;5193
	push af			;5194
	xor a			;5195
	ld (0c31eh),a		;5196
	ld hl,0b800h		;5199
	ld (0c318h),hl		;519c
	ld hl,0d000h		;519f
	ld (0c31ah),hl		;51a2
	ld hl,0bbc0h		;51a5
	ld (0c31ch),hl		;51a8
	call L_51B3		;51ab
	pop af			;51ae
	pop bc			;51af
	pop de			;51b0
	pop hl			;51b1
	ret			;51b2
L_51B3:
	ld hl,0b800h		;51b3
	ld de,0b801h		;51b6
	ld bc,0077fh		;51b9
	ld (hl),0ffh		;51bc
	ldir		;51be
	ld hl,0d000h		;51c0
	ld de,0d001h		;51c3
	ld bc,003bfh		;51c6
	ld (hl),0ffh		;51c9
	ldir		;51cb
	ret			;51cd
L_51CE:
	ld hl,0c31eh		;51ce
	ld a,(hl)			;51d1
	inc a			;51d2
	cp 003h		;51d3
	jr c,L_51D8		;51d5
	xor a			;51d7
L_51D8:
	ld (hl),a			;51d8
	ld hl,(0c31ah)		;51d9
	ld (0c31ch),hl		;51dc
	ld hl,(0c318h)		;51df
	ld (0c31ah),hl		;51e2
	ld a,(0c31eh)		;51e5
	ld hl,051f2h		;51e8
	call 00a10h		;51eb   ; -> motor L_0A10
	ld (0c318h),hl		;51ee
	ret			;51f1

; ----------------------------------------------------------------------
; DATOS sin identificar  0x51f2..0x5d61  (2927 bytes)
DATA_51F2:
	defb 000h,0b8h,0c0h,0bbh,000h,0d0h,0cdh,022h,052h,018h,00dh,0cdh,022h,052h,0e5h,0cdh	; 51f2  ......."R..."R..
	defb 00ah,052h,0e1h,0d0h,011h,040h,000h,019h,023h,07eh,023h,0cdh,014h,052h,0d0h,023h	; 5202  .R...@..#~#..R.#
	defb 07eh,023h,0cbh,06fh,028h,002h,0cbh,0b7h,0e6h,0deh,0c8h,0e6h,0c0h,0c8h,037h,0c9h	; 5212  ~#.o(.........7.
	defb 07ch,026h,000h,029h,029h,029h,029h,029h,0cdh,0f5h,009h,029h,0edh,05bh,01ah,0c3h	; 5222  |&.)))))...).[..
	defb 019h,0c9h,022h,002h,000h,004h,007h,003h,070h,003h,022h,002h,024h,004h,036h,006h	; 5232  ..".....p.".$.6.
	defb 003h,003h,002h,001h,004h,002h,006h,004h,006h,003h,012h,002h,024h,004h,007h,003h	; 5242  ............$...
	defb 035h,005h,012h,002h,024h,004h,007h,003h,035h,005h,002h,001h,004h,002h,006h,004h	; 5252  5...$...5.......
	defb 006h,003h,022h,002h,006h,004h,007h,003h,007h,002h,002h,001h,004h,002h,006h,004h	; 5262  ..".............
	defb 006h,003h,022h,002h,024h,004h,007h,003h,012h,002h,022h,002h,024h,004h,035h,006h	; 5272  ..".$.....".$.5.
	defb 012h,002h,003h,001h,005h,002h,006h,003h,006h,004h,011h,002h,003h,003h,003h,004h	; 5282  ................
	defb 004h,006h,022h,002h,044h,004h,005h,005h,007h,003h,022h,003h,003h,004h,005h,006h	; 5292  ..".D.....".....
	defb 007h,003h,022h,002h,044h,004h,007h,003h,071h,004h,013h,002h,005h,002h,027h,005h	; 52a2  ..".D...q.....'.
	defb 007h,003h,003h,002h,005h,003h,006h,005h,007h,004h,011h,002h,023h,003h,034h,005h	; 52b2  ............#.4.
	defb 045h,006h,022h,002h,074h,007h,007h,004h,007h,002h,013h,002h,005h,003h,027h,005h	; 52c2  E.".t.........'.
	defb 006h,004h,022h,002h,074h,007h,007h,004h,007h,003h,013h,002h,024h,003h,035h,004h	; 52d2  ..".t.......$.5.
	defb 057h,006h,013h,002h,024h,003h,035h,004h,057h,006h,050h,003h,070h,004h,022h,002h	; 52e2  W...$.5.W.P.p.".
	defb 007h,003h,022h,002h,050h,002h,072h,005h,007h,003h,022h,002h,007h,005h,007h,004h	; 52f2  ..".P.r...".....
	defb 007h,003h,022h,002h,004h,002h,005h,003h,006h,004h,0cdh,0e4h,053h,0d8h,0cdh,01eh	; 5302  ..".........S...
	defb 054h,0cdh,019h,053h,038h,0f4h,0c9h,03ah,0aah,0c2h,0cdh,0ffh,009h,034h,053h,070h	; 5312  T..S8..:.....4Sp
	defb 053h,017h,055h,029h,053h,0b6h,053h,0cdh,05ch,055h,0d8h,0cdh,0f2h,057h,0cdh,014h	; 5322  S.U)S.S.\U...W..
	defb 055h,0c9h,03ah,0c8h,0c2h,0a7h,020h,009h,0cdh,09ch,055h,0d8h,0cdh,0f2h,057h,018h	; 5332  U.:... ...U...W.
	defb 011h,0cdh,0f2h,057h,0cdh,002h,055h,03ah,01bh,0c0h,0cbh,06fh,037h,020h,019h,0cdh	; 5342  ...W..U:...o7 ..
	defb 089h,055h,0cdh,014h,055h,038h,011h,03ah,030h,0c2h,021h,050h,0c1h,0cdh,00fh,055h	; 5352  .U..U8.:0.!P...U
	defb 011h,0aah,020h,0cdh,0e1h,018h,0a7h,0c9h,021h,0c8h,0c2h,036h,000h,0c9h,011h,06fh	; 5362  .. .....!..6...o
	defb 010h,0cdh,0c4h,018h,0b7h,020h,03ah,03ah,0a9h,0c2h,0a7h,020h,02fh,0cdh,02ah,09dh	; 5372  ..... ::... /.*.
	defb 03ah,001h,0c7h,0feh,0ffh,028h,025h,0feh,0feh,028h,01ah,0cdh,0d0h,053h,078h,0feh	; 5382  :....(%..(...Sx.
	defb 004h,028h,019h,032h,030h,0c2h,0cdh,0a7h,055h,038h,0cdh,0cdh,0f2h,057h,0cdh,0d3h	; 5392  .(.20...U8...W..
	defb 055h,038h,0c5h,018h,0b2h,03eh,032h,0cdh,0e1h,053h,018h,005h,03eh,016h,0cdh,0e1h	; 53a2  U8...>2..S..>...
	defb 053h,037h,018h,0b4h,0a7h,0c9h,03eh,02ah,0cdh,0e1h,053h,037h,018h,0aah,03eh,014h	; 53b2  S7....>*..S7..>.
	defb 0cdh,0e1h,053h,037h,018h,0a2h,03eh,02ch,0cdh,0e1h,053h,037h,018h,09ah,006h,000h	; 53c2  ..S7..>,..S7....
	defb 021h,050h,0c1h,0beh,0c8h,023h,004h,0beh,0c8h,023h,004h,0beh,0c8h,004h,0c9h,0c3h	; 53d2  !P...#...#......
	defb 0c3h,059h,03ah,065h,0c7h,0a7h,0c8h,0cdh,09dh,054h,0cdh,0f1h,053h,037h,0c9h,011h	; 53e2  .Y:e.....T..S7..
	defb 06fh,010h,0cdh,0c4h,018h,0b7h,020h,00ah,03eh,018h,0cdh,031h,035h,023h,07eh,0a7h	; 53f2  o..... .>..15#~.
	defb 020h,00fh,03eh,005h,032h,0aah,0c2h,03eh,0ffh,032h,0a5h,0c2h,03eh,029h,0c3h,0e1h	; 5402   .>.2..>.2..>)..
	defb 053h,03eh,002h,032h,0aah,0c2h,03eh,018h,032h,0a5h,0c2h,0c9h,0cdh,0c4h,057h,021h	; 5412  S>.2..>.2.....W!
	defb 0aah,0c2h,07eh,0feh,005h,038h,002h,036h,000h,0cdh,06fh,054h,03ah,0c8h,0c2h,0a7h	; 5422  ..~..8.6..oT:...
	defb 0c0h,0afh,032h,0abh,0c2h,0cdh,007h,04eh,0cdh,0bfh,054h,0cdh,0a2h,054h,0cdh,002h	; 5432  ..2....N..T..T..
	defb 055h,020h,019h,021h,0aah,0c2h,07eh,032h,0abh,0c2h,0cdh,06fh,057h,038h,005h,0cdh	; 5442  U .!..~2...oW8..
	defb 0c4h,057h,018h,0eah,0cdh,06ah,054h,0cdh,0a2h,054h,018h,0e2h,03eh,065h,0cdh,057h	; 5452  .W...jT..T..>e.W
	defb 002h,03eh,01eh,0cdh,031h,05ah,0a7h,0c9h,03eh,064h,0c3h,057h,002h,03ah,0c8h,0c2h	; 5462  .>..1Z..>d.W.:..
	defb 0a7h,0c8h,03ah,0aah,0c2h,0a7h,028h,010h,0feh,001h,028h,001h,0c9h,0cdh,002h,055h	; 5472  ..:...(...(....U
	defb 03ah,01bh,0c0h,0cbh,06fh,0c8h,018h,013h,03ah,030h,0c2h,021h,050h,0c1h,0cdh,00fh	; 5482  :...o...:0.!P...
	defb 055h,0feh,0ffh,028h,006h,0cdh,09fh,083h,07ah,0b3h,0c0h,0afh,032h,0c8h,0c2h,0c9h	; 5492  U..(....z...2...
	defb 03ah,0abh,0c2h,006h,00fh,0cdh,0afh,054h,03ah,0aah,0c2h,006h,001h,0feh,005h,020h	; 54a2  :......T:......
	defb 001h,0afh,00eh,002h,021h,0ceh,054h,0cdh,010h,00ah,0c3h,0e3h,037h,001h,000h,005h	; 54b2  ....!.T.....7...
	defb 0c5h,079h,006h,00fh,0cdh,0afh,054h,0c1h,00ch,010h,0f5h,0c9h,0d8h,054h,0e1h,054h	; 54c2  .y....T......T.T
	defb 0e9h,054h,0f0h,054h,0f9h,054h,03ch,087h,05ah,06dh,06dh,05ah,05ch,064h,0ffh,074h	; 54d2  .T.T.T<.ZmmZ\d.t
	defb 087h,066h,05eh,06dh,05ah,065h,0ffh,0a4h,087h,05dh,06bh,06eh,060h,0ffh,03ch,093h	; 54e2  .f^mZe...]kn`.<.
	defb 068h,069h,06dh,062h,068h,067h,0ffh,074h,093h,05eh,06ch,05ch,05ah,069h,05eh,0ffh	; 54f2  himbhg.t.^l\Zi^.
	defb 0e5h,0d5h,0cdh,081h,00bh,0d1h,0e1h,03ah,01ah,0c0h,0cbh,067h,0c9h,0cdh,0f5h,009h	; 5502  .......:...g....
	defb 07eh,0c9h,0c3h,060h,06bh,021h,020h,055h,0cdh,0d6h,055h,030h,007h,0c9h,033h,0c2h	; 5512  ~..`k! U..U0..3.
	defb 010h,010h,0cah,0c2h,03ah,0a5h,0c2h,0feh,016h,028h,00ah,0feh,017h,028h,019h,0feh	; 5522  ....:....(...(..
	defb 018h,028h,01eh,037h,0c9h,03ah,018h,0c2h,0a7h,0c2h,0c8h,053h,0cdh,0c4h,034h,021h	; 5532  .(.7.:.....S..4!
	defb 081h,0ceh,0beh,0cah,0b8h,053h,0a7h,0c9h,03ah,018h,0c2h,0a7h,0cah,0b8h,053h,0a7h	; 5542  .....S..:.....S.
	defb 0c9h,03ah,065h,0c7h,0a7h,0cah,0b8h,053h,0a7h,0c9h,021h,065h,055h,0cdh,0d6h,055h	; 5552  .:e....S..!eU..U
	defb 030h,007h,0c9h,055h,0c1h,010h,010h,0cah,0c2h,03ah,0a5h,0c2h,0feh,012h,0d0h,0feh	; 5562  0..U.....:......
	defb 00fh,03fh,0d0h,03ah,066h,0c7h,0a7h,0c2h,0c0h,053h,03ah,0a0h,0c7h,0b7h,0c8h,03ah	; 5572  .?.:f....S:....:
	defb 0c0h,0c7h,0b7h,0c8h,0c3h,0c0h,053h,021h,0a1h,055h,0cdh,0f2h,055h,021h,050h,0c1h	; 5582  ......S!.U..U!P.
	defb 03ah,030h,0c2h,0cdh,00fh,055h,032h,0a5h,0c2h,0c9h,021h,0a1h,055h,018h,035h,050h	; 5592  :0...U2...!.U.5P
	defb 0c1h,010h,018h,030h,0c2h,021h,0a1h,055h,0cdh,0f2h,055h,006h,005h,0c5h,0cdh,002h	; 55a2  ...0.!.U..U.....
	defb 055h,03ah,01bh,0c0h,0cbh,06fh,0c2h,04ah,056h,0cdh,0c4h,057h,0c1h,010h,0eeh,03ah	; 55b2  U:...o.JV..W...:
	defb 030h,0c2h,021h,050h,0c1h,0cdh,00fh,055h,0feh,0ffh,037h,0c8h,032h,0a5h,0c2h,0a7h	; 55c2  0.!P...U..7.2...
	defb 0c9h,0c3h,060h,06bh,0cdh,0f2h,055h,02ah,0b1h,0c2h,0edh,05bh,0b5h,0c2h,0cdh,00bh	; 55d2  ..`k..U*...[....
	defb 056h,038h,005h,0cdh,0c4h,057h,018h,0efh,0cdh,06ah,054h,0cdh,04dh,056h,018h,0e7h	; 55e2  V8...W...jT.MV..
	defb 011h,0b1h,0c2h,001h,006h,000h,0edh,0b0h,0afh,032h,0abh,0c2h,032h,0cah,0c2h,0cdh	; 55f2  .........2..2...
	defb 007h,04eh,0cdh,06bh,056h,0cdh,04dh,056h,0c9h,0cdh,002h,055h,020h,00dh,0cbh,06fh	; 5602  .N.kV.MV...U ..o
	defb 020h,036h,0ebh,07eh,032h,0abh,0c2h,0cdh,09fh,057h,0c9h,01ah,0cdh,00fh,055h,0feh	; 5612   6.~2....W....U.
	defb 0ffh,028h,013h,0d5h,0f5h,0cdh,09fh,083h,07bh,0b2h,0c1h,0d1h,028h,008h,078h,032h	; 5622  .(......{...(.x2
	defb 0a5h,0c2h,0d1h,0c3h,05eh,054h,03eh,092h,0cdh,057h,002h,0d5h,03eh,014h,0cdh,031h	; 5632  ....^T>..W..>..1
	defb 05ah,0d1h,01ah,032h,0abh,0c2h,0b7h,0c9h,0d1h,037h,0c9h,02ah,0b5h,0c2h,07eh,02ah	; 5642  Z..2.....7.*..~*
	defb 0b1h,0c2h,0edh,05bh,0b3h,0c2h,0edh,053h,0afh,0c2h,0e5h,0f5h,03ah,0abh,0c2h,0cdh	; 5652  ...[...S....:...
	defb 089h,056h,0cdh,0e4h,056h,0f1h,0e1h,018h,02ch,02ah,0b1h,0c2h,0edh,05bh,0b3h,0c2h	; 5662  .V..V...,*...[..
	defb 0edh,053h,0afh,0c2h,006h,003h,00eh,000h,0c5h,0e5h,079h,0cdh,089h,056h,0cdh,0b4h	; 5672  .S........y..V..
	defb 056h,0e1h,0c1h,00ch,010h,0f2h,0c9h,04fh,0cdh,00fh,055h,047h,079h,021h,0aeh,056h	; 5682  V......O..UGy!.V
	defb 0cdh,010h,00ah,078h,0c9h,057h,0cdh,00fh,055h,0cdh,012h,057h,07ah,0c5h,021h,0aeh	; 5692  ...x.W..U..Wz.!.
	defb 056h,0cdh,010h,00ah,011h,00ah,008h,019h,0d1h,0c3h,060h,057h,084h,00ch,084h,05ch	; 56a2  V.........`W...\
	defb 084h,0ach,0cdh,022h,057h,0cdh,003h,057h,0cdh,0c2h,056h,018h,028h,0cdh,022h,057h	; 56b2  ..."W..W..V.(."W
	defb 03ah,0ach,0c2h,0feh,0ffh,0c8h,0cdh,09fh,083h,0cdh,068h,00bh,0edh,053h,0b9h,0c0h	; 56c2  :.........h..S..
	defb 079h,032h,0bbh,0c0h,02ah,0adh,0c2h,011h,011h,02ch,019h,0ebh,021h,0bah,0c0h,0c3h	; 56d2  y2..*....,..!...
	defb 0c5h,02fh,0cdh,022h,057h,03ah,0ach,0c2h,0feh,0ffh,028h,03bh,0cdh,03bh,035h,0e5h	; 56e2  ./."W:....(...5.
	defb 02ah,0adh,0c2h,011h,00ah,008h,019h,0ebh,0e1h,03ah,0ach,0c2h,0cdh,012h,057h,018h	; 56f2  *........:....W.
	defb 03fh,03ah,0ach,0c2h,0feh,0ffh,0c8h,0cdh,061h,035h,0edh,05bh,0adh,0c2h,018h,022h	; 5702  ?:......a5.[..."
	defb 0edh,04bh,0afh,0c2h,0feh,0ffh,0c8h,0feh,00ch,001h,010h,018h,0d8h,006h,010h,0c9h	; 5712  .K..............
	defb 032h,0ach,0c2h,022h,0adh,0c2h,0c9h,011h,00ah,008h,019h,0edh,04bh,0afh,0c2h,0c3h	; 5722  2.."........K...
	defb 0aeh,02fh,0afh,0cdh,03ah,057h,03eh,001h,0e5h,0d5h,0cdh,00fh,038h,0d1h,0e1h,0c9h	; 5732  ./..:W>.....8...
	defb 0e5h,0c5h,0d5h,0ebh,001h,010h,018h,0cdh,0aeh,02fh,0d1h,0c1h,0e1h,03eh,0c8h,0cdh	; 5742  ........./...>..
	defb 056h,057h,03eh,0d8h,0e5h,0d5h,0c5h,0cdh,092h,00fh,0c1h,0d1h,0e1h,0c9h,0e5h,0d5h	; 5752  VW>.............
	defb 0afh,0cdh,06ah,057h,0d1h,0e1h,03eh,001h,00eh,005h,0c3h,0a2h,00eh,03ah,01ah,0c0h	; 5762  ..jW..>......:..
	defb 0e6h,00fh,0c8h,047h,0e6h,003h,011h,09ah,057h,020h,00bh,078h,0e6h,004h,011h,095h	; 5772  ...G....W .x....
	defb 057h,020h,003h,011h,090h,057h,07eh,0cdh,0fah,009h,01ah,077h,037h,0c9h,001h,002h	; 5782  W ...W~....w7...
	defb 000h,004h,003h,002h,000h,001h,004h,003h,003h,004h,004h,000h,001h,00eh,003h,03ah	; 5792  ...............:
	defb 01ah,0c0h,0e6h,00ch,0c8h,047h,07eh,0cbh,018h,0cbh,018h,0cbh,018h,030h,001h,03dh	; 57a2  .....G~......0.=
	defb 0cbh,018h,030h,001h,03ch,0feh,0ffh,020h,002h,079h,03dh,0b9h,038h,001h,0afh,077h	; 57b2  ..0.<.. .y=.8..w
	defb 037h,0c9h,0cdh,063h,058h,03ah,0ffh,0c7h,0b7h,0c4h,0c2h,067h,03eh,081h,0c3h,0d6h	; 57c2  7..cX:.....g>...
	defb 04fh,0cdh,042h,058h,018h,0efh,0cdh,088h,058h,018h,0eah,0cdh,0d3h,057h,0cdh,000h	; 57d2  O.BX....X....W..
	defb 058h,020h,0f8h,0c9h,0cdh,0c4h,057h,0cdh,000h,058h,020h,0f8h,0cdh,0f2h,057h,0c9h	; 57e2  X ....W..X ...W.
	defb 0cdh,020h,058h,0c8h,0cdh,0c7h,057h,018h,0f7h,0cdh,0a1h,058h,018h,0c7h,0ddh,021h	; 57f2  . X...W....X...!
	defb 000h,0c8h,0cdh,00ch,058h,0c0h,0ddh,021h,040h,0cah,0ddh,07eh,000h,0a7h,0c8h,0ddh	; 5802  ....X..!@..~....
	defb 07eh,002h,0ddh,0beh,006h,0c0h,0ddh,07eh,003h,0ddh,0beh,007h,0c9h,0c9h,0ddh,021h	; 5812  ~......~.......!
	defb 000h,0c8h,0cdh,032h,058h,0f5h,0ddh,021h,040h,0cah,0cdh,032h,058h,0c1h,0b0h,0c9h	; 5822  ...2X..!@..2X...
	defb 0ddh,07eh,000h,0a7h,0c8h,0cdh,0f2h,058h,0a7h,0c8h,0cdh,093h,058h,03eh,001h,0c9h	; 5832  .~.....X....X>..
	defb 0ddh,021h,000h,0c8h,0cdh,04dh,058h,0ddh,021h,040h,0cah,0ddh,07eh,000h,0a7h,0c8h	; 5842  .!...MX.!@..~...
	defb 0ddh,07eh,003h,0f5h,0cdh,083h,058h,0f1h,0ddh,096h,003h,0edh,044h,0cdh,0b2h,06fh	; 5852  .~....X.....D..o
	defb 0c9h,0ddh,021h,000h,0c8h,0cdh,06eh,058h,0ddh,021h,040h,0cah,0ddh,07eh,000h,0a7h	; 5862  ..!...nX.!@..~..
	defb 0c8h,0ddh,07eh,017h,0b7h,020h,00ah,0ddh,07eh,015h,0a7h,0cch,0e2h,058h,0ddh,035h	; 5872  ..~.. ..~....X.5
	defb 015h,0cdh,0d0h,058h,018h,036h,0ddh,021h,000h,0c8h,0cdh,093h,058h,0ddh,021h,040h	; 5882  ...X.6.!....X.!@
	defb 0cah,0ddh,07eh,000h,0a7h,0c8h,0ddh,036h,015h,000h,0cdh,0e2h,058h,018h,0e2h,0ddh	; 5892  ..~....6....X...
	defb 021h,000h,0c8h,0cdh,0ach,058h,0ddh,021h,040h,0cah,0ddh,07eh,000h,0a7h,0c8h,0ddh	; 58a2  !....X.!@..~....
	defb 07eh,007h,0ddh,077h,003h,0ddh,07eh,006h,0ddh,077h,002h,0c9h,0ddh,07eh,003h,0ddh	; 58b2  ~..w..~..w...~..
	defb 0beh,007h,0c8h,0ddh,034h,003h,0d8h,0ddh,035h,003h,0ddh,035h,003h,0c9h,0ddh,07eh	; 58c2  ....4...5..5...~
	defb 002h,0ddh,0beh,006h,0c8h,0ddh,034h,002h,0d8h,0ddh,035h,002h,0ddh,035h,002h,0c9h	; 58d2  ......4...5..5..
	defb 0ddh,034h,00bh,0cdh,0f2h,058h,004h,0ddh,070h,015h,03ch,0c0h,0ddh,077h,00bh,0c9h	; 58e2  .4...X..p.<..w..
	defb 0cdh,089h,042h,001h,004h,000h,009h,07eh,023h,066h,06fh,046h,023h,0ddh,07eh,00bh	; 58f2  ..B....~#foF#.~.
	defb 0cdh,0f5h,009h,07eh,0c9h,03ah,062h,0c7h,0a7h,0ddh,021h,000h,0c8h,028h,004h,0ddh	; 5902  ...~.:b...!..(..
	defb 021h,040h,0cah,03ah,060h,0c7h,0a7h,0c8h,0feh,008h,038h,007h,0feh,00bh,028h,003h	; 5912  !@.:`.....8...(.
	defb 0c3h,021h,062h,0f5h,0cdh,0c7h,057h,0f1h,0feh,004h,038h,002h,03eh,004h,006h,000h	; 5922  .!b...W...8.>...
	defb 0cdh,094h,059h,00ch,028h,00eh,00dh,0f5h,0c5h,0ddh,0e5h,0cdh,052h,059h,0ddh,0e1h	; 5932  ..Y.(.......RY..
	defb 0c1h,0f1h,018h,0ech,0ddh,036h,00ch,000h,0ddh,036h,00dh,001h,0cdh,0c7h,057h,0c9h	; 5942  .....6...6....W.
	defb 03eh,0fdh,0b9h,028h,038h,03eh,0fch,0b9h,028h,02eh,03eh,0feh,0b9h,028h,012h,0ddh	; 5952  >..(8>..(.>..(..
	defb 036h,00dh,000h,0ddh,071h,00ch,07eh,0feh,0feh,0c2h,0c7h,057h,03eh,001h,0c3h,0d6h	; 5962  6...q.~....W>...
	defb 04fh,0ddh,07eh,002h,087h,087h,087h,085h,032h,0edh,0c7h,0ddh,07eh,003h,087h,087h	; 5972  O.~.....2...~...
	defb 087h,084h,032h,0eeh,0c7h,0c3h,021h,062h,03eh,0aeh,0c3h,057h,002h,03eh,093h,0c3h	; 5982  ..2...!b>..W.>..
	defb 057h,002h,0f5h,0c5h,03dh,0f5h,0cdh,089h,042h,011h,00ah,000h,019h,05eh,023h,056h	; 5992  W...=...B....^#V
	defb 0ebh,0f1h,0cdh,010h,00ah,0c1h,078h,0cdh,0f5h,009h,04eh,023h,004h,0f1h,00ch,028h	; 59a2  ......x...N#...(
	defb 007h,00ch,0cch,0bch,059h,00dh,00dh,0c9h,00dh,0c9h,05eh,023h,004h,056h,004h,0ebh	; 59b2  ....Y.....^#.V..
	defb 0c9h,047h,0c5h,011h,06fh,010h,0cdh,0c4h,018h,0c1h,0b7h,0c0h,078h,0c5h,0cdh,0a2h	; 59c2  .G..o.......x...
	defb 011h,0cdh,0e2h,059h,0c1h,03ah,06eh,0c0h,0a7h,020h,004h,0cdh,0f7h,059h,0c9h,0c9h	; 59d2  ...Y.:n.. ...Y..
	defb 03ah,028h,0c0h,047h,0eeh,001h,087h,087h,0b0h,021h,081h,000h,011h,081h,000h,001h	; 59e2  :(.G.....!......
	defb 01fh,000h,0c3h,00ch,00fh,078h,0feh,002h,028h,00fh,0feh,00eh,028h,00bh,0feh,008h	; 59f2  .....x..(...(...
	defb 028h,007h,03ah,0aah,0c2h,0feh,001h,028h,04bh,03eh,0f0h,032h,0a5h,0c0h,0cdh,0c4h	; 5a02  (.:....(K>.2....
	defb 01eh,0cdh,069h,05ah,020h,005h,0cdh,0c4h,057h,018h,0f6h,03eh,065h,0cdh,057h,002h	; 5a12  ..iZ ...W..>e.W.
	defb 03eh,01eh,0cdh,031h,05ah,0cdh,0d4h,01eh,03ah,01bh,0c0h,017h,017h,017h,0c9h,032h	; 5a22  >..1Z...:......2
	defb 042h,0c0h,0cdh,0c4h,057h,0fbh,03ah,042h,0c0h,0b7h,020h,0f6h,0c9h,032h,042h,0c0h	; 5a32  B...W.:B.. ..2B.
	defb 03ah,0ffh,0c7h,0b7h,0c4h,0cch,067h,03eh,001h,0cdh,0d6h,04fh,0fbh,03ah,042h,0c0h	; 5a42  :.....g>...O.:B.
	defb 0b7h,020h,0edh,0c9h,006h,008h,0c5h,0cdh,069h,05ah,0c1h,020h,008h,0c5h,0cdh,0c4h	; 5a52  . ......iZ. ....
	defb 057h,0c1h,010h,0f2h,0c9h,0a7h,0c9h,0cdh,081h,00bh,03ah,01bh,0c0h,0e6h,030h,0c9h	; 5a62  W.........:...0.
	defb 00eh,007h,0cdh,05dh,07fh,03eh,001h,011h,0abh,010h,0cdh,0e1h,018h,0ddh,07eh,001h	; 5a72  ...].>........~.
	defb 032h,0a7h,0c2h,0ddh,07eh,000h,0feh,010h,030h,005h,0cdh,050h,033h,036h,008h,0ddh	; 5a82  2...~...0..P36..
	defb 0e5h,0cdh,0d8h,045h,0ddh,0e1h,038h,00dh,0ddh,036h,000h,000h,0ddh,036h,001h,000h	; 5a92  ...E..8..6...6..
	defb 0ddh,036h,020h,000h,0c9h,0ddh,036h,020h,000h,0c9h,03ah,001h,0c8h,0d6h,013h,0b7h	; 5aa2  .6 ...6 ..:.....
	defb 0c0h,03ah,024h,0c8h,0feh,014h,038h,03eh,03ah,064h,0cah,0feh,014h,038h,037h,03ah	; 5ab2  .:$...8>:d...87:
	defb 018h,0c2h,047h,0c5h,03ah,081h,0ceh,047h,03ah,0c7h,0c2h,04fh,0c5h,03ah,061h,0c7h	; 5ac2  ..G.:..G:..O.:a.
	defb 047h,03ah,0e1h,0c0h,04fh,0c5h,0cdh,029h,092h,03ah,081h,0ceh,0feh,00ah,0c1h,078h	; 5ad2  G:..O..).:.....x
	defb 032h,061h,0c7h,079h,032h,0e1h,0c0h,0c1h,078h,032h,081h,0ceh,079h,032h,0c7h,0c2h	; 5ae2  2a.y2...x2..y2..
	defb 0c1h,078h,032h,018h,0c2h,0d0h,03eh,02fh,0cdh,0c3h,059h,0cdh,01dh,05bh,0cdh,0cdh	; 5af2  .x2...>/..Y..[..
	defb 05ch,03eh,05bh,0cdh,057h,002h,0cdh,065h,05bh,0cdh,022h,05bh,0cdh,039h,05bh,03eh	; 5b02  \>[.W..e[."[.9[>
	defb 001h,032h,0bbh,0c2h,03eh,013h,032h,0a7h,0c2h,037h,0c9h,03ah,028h,0c0h,018h,005h	; 5b12  .2..>.2..7.:(...
	defb 03ah,028h,0c0h,0eeh,001h,04fh,0eeh,001h,087h,087h,081h,021h,000h,000h,011h,000h	; 5b22  :(...O.....!....
	defb 000h,001h,080h,000h,0c3h,00ch,00fh,0cdh,043h,05bh,0cdh,0bfh,077h,0cdh,00bh,07bh	; 5b32  ........C[..w..{
	defb 0c9h,0ddh,021h,000h,0c8h,0cdh,04eh,05bh,0ddh,021h,040h,0cah,0ddh,0cbh,01ch,0feh	; 5b42  ..!...N[.!@.....
	defb 011h,0a0h,000h,0ddh,019h,0ddh,0cbh,01ch,0feh,011h,020h,000h,0ddh,019h,0ddh,0cbh	; 5b52  .......... .....
	defb 01ch,0feh,0c9h,021h,0a6h,00fh,022h,080h,0d6h,021h,01eh,010h,022h,082h,0d6h,006h	; 5b62  ...!.."..!.."...
	defb 036h,0c5h,0cdh,098h,05bh,0cdh,086h,05bh,001h,001h,000h,00bh,078h,0b1h,020h,0fbh	; 5b72  6...[..[....x. .
	defb 0c1h,010h,0eeh,0c9h,011h,007h,000h,02ah,080h,0d6h,019h,022h,080h,0d6h,02ah,082h	; 5b82  .......*..."..*.
	defb 0d6h,019h,022h,082h,0d6h,0c9h,0edh,05bh,082h,0d6h,0d5h,0afh,032h,088h,0d6h,021h	; 5b92  .."....[....2..!
	defb 000h,010h,0edh,05bh,080h,0d6h,0edh,053h,082h,0d6h,0cdh,0c0h,05bh,0d1h,0edh,053h	; 5ba2  ...[...S....[..S
	defb 082h,0d6h,02ah,080h,0d6h,03eh,001h,032h,088h,0d6h,0cdh,0c0h,05bh,0c9h,022h,084h	; 5bb2  ..*..>.2....[.".
	defb 0d6h,0cdh,043h,05ch,0d8h,0cdh,06dh,05ch,0d8h,0cdh,0d8h,05bh,0d8h,02ah,086h,0d6h	; 5bc2  ..C\..m\...[.*..
	defb 023h,022h,084h,0d6h,018h,0ebh,02ah,084h,0d6h,0cdh,03bh,05ch,0d8h,057h,0d5h,02ah	; 5bd2  #"....*....\.W.*
	defb 086h,0d6h,0cdh,03bh,05ch,0d1h,0d8h,05fh,07ah,093h,03fh,0d8h,0edh,044h,047h,01eh	; 5be2  ....\.._z.?..DG.
	defb 01ch,0ebh,0cdh,01bh,05ch,00eh,003h,01ah,013h,0feh,0ffh,04fh,03ah,028h,0c0h,0f5h	; 5bf2  ....\......O:(..
	defb 02ch,0e5h,0c5h,0d5h,0cdh,014h,05ch,0cdh,027h,00eh,0d1h,0c1h,0e1h,0f1h,020h,0e7h	; 5c02  ,.....\.'..... .
	defb 0b7h,0c9h,0f5h,07ch,02fh,090h,067h,0f1h,0c9h,03ah,088h,0d6h,011h,027h,05ch,0b7h	; 5c12  ...|/.g..:...'\.
	defb 0c0h,011h,02dh,05ch,0c9h,004h,005h,001h,005h,004h,0ffh,002h,002h,002h,002h,002h	; 5c22  ..-\............
	defb 0ffh,002h,002h,002h,002h,002h,002h,002h,0ffh,07ch,0feh,010h,037h,0c0h,07dh,0b7h	; 5c32  .........|..7.}.
	defb 0c9h,02ah,084h,0d6h,0cdh,053h,05ch,0d8h,0b7h,022h,084h,0d6h,07dh,032h,08ah,0d6h	; 5c42  .*...S\.."..}2..
	defb 0c9h,0d9h,011h,094h,0d6h,0d9h,0cdh,0adh,05ch,0d8h,0cdh,0c3h,05ch,0d9h,013h,013h	; 5c52  ........\...\...
	defb 013h,013h,0d9h,030h,0f1h,0b7h,0cbh,041h,0c8h,018h,05ch,02ah,084h,0d6h,0cdh,07ch	; 5c62  ...0...A..\*...|
	defb 05ch,0d8h,022h,086h,0d6h,07dh,032h,08bh,0d6h,0c9h,0d9h,011h,094h,0d6h,0d9h,0cdh	; 5c72  \."..}2.........
	defb 0adh,05ch,0d8h,0d9h,013h,013h,013h,013h,0d9h,0cdh,0c3h,05ch,030h,0f1h,0cbh,041h	; 5c82  .\.........\0..A
	defb 028h,00fh,0e5h,02ah,082h,0d6h,0cdh,0c3h,05ch,0e1h,030h,0e3h,037h,02ah,082h,0d6h	; 5c92  (..*....\.0.7*..
	defb 0c9h,02ah,082h,0d6h,0cdh,0c3h,05ch,030h,01eh,0b7h,0c9h,0d9h,01ah,013h,008h,01ah	; 5ca2  .*....\0........
	defb 013h,0d9h,0feh,080h,037h,0c8h,057h,008h,05fh,0d9h,01ah,01bh,01bh,0d9h,04fh,0b7h	; 5cb2  ....7.W._.....O.
	defb 0c9h,07ch,0bah,0c0h,07dh,0bbh,0c9h,062h,06bh,0b7h,0c9h,021h,0ffh,05ch,011h,090h	; 5cc2  .|..}..bk..!.\..
	defb 0d6h,001h,020h,000h,0edh,0b0h,03ah,043h,0cah,087h,087h,087h,0c6h,028h,02fh,032h	; 5cd2  .. ...:C.....(/2
	defb 0a4h,0d6h,02fh,0c6h,010h,02fh,032h,0a0h,0d6h,03ah,003h,0c8h,087h,087h,087h,0c6h	; 5ce2  ../../2..:......
	defb 028h,02fh,032h,09ch,0d6h,02fh,0c6h,010h,02fh,032h,098h,0d6h,0c9h,000h,080h,001h	; 5cf2  (/2../../2......
	defb 000h,000h,010h,001h,000h,080h,010h,000h,000h,080h,010h,001h,000h,080h,010h,000h	; 5d02  ................
	defb 000h,080h,010h,001h,000h,0ffh,010h,000h,000h,000h,080h,001h,000h,0cdh,0ach,06dh	; 5d12  ...............m
	defb 049h,0cdh,0bch,083h,049h,0cdh,086h,080h,049h,0cdh,077h,05dh,049h,00eh,009h,0cdh	; 5d22  I...I...I.w]I...
	defb 05dh,07fh,049h,0cdh,0abh,077h,049h,00eh,00ah,0cdh,05dh,07fh,0cdh,0ach,06dh,049h	; 5d32  ].I..wI...]...mI
	defb 0cdh,0c4h,083h,049h,0cdh,086h,080h,049h,0cdh,0afh,077h,049h,0cdh,07bh,080h,049h	; 5d42  ...I...I..wI.{.I
	defb 00eh,00bh,0cdh,05dh,07fh,049h,0cdh,00bh,07bh,049h,0cdh,0c0h,083h,049h,0c9h	; 5d52  ...].I..{I...I.

; ======================================================================
; CODIGO 0x5d61..0x5d77  (22 bytes)
; ======================================================================


L_5D61:
	call L_6E85		;5d61
	ld hl,0c780h		;5d64
	ld de,0c781h		;5d67
	ld bc,0007fh		;5d6a
	ld (hl),000h		;5d6d
	ldir		;5d6f
	ld a,01eh		;5d71
	ld (0c7ebh),a		;5d73
	ret			;5d76

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5d77..0x6e85  (4366 bytes)
DATA_5D77:
	defb 0cdh,0c4h,061h,0cdh,081h,05dh,0cdh,0b6h,05dh,0c9h,03ah,0a5h,0c2h,0feh,016h,0d0h	; 5d77  ..a..]..].:.....
	defb 0cdh,0ffh,009h,0d0h,05dh,0dch,05dh,0e8h,05dh,0f0h,05dh,010h,05eh,01bh,05eh,027h	; 5d87  ....].].].].^.^'
	defb 05eh,043h,05eh,052h,05eh,05dh,05eh,06ch,05eh,074h,05eh,083h,05eh,08bh,05eh,093h	; 5d97  ^C^R^]^l^t^.^.^.
	defb 05eh,0c3h,05eh,0d0h,05eh,0ddh,05eh,02dh,067h,031h,067h,0e5h,068h,02ch,05fh,021h	; 5da7  ^.^.^.^-g1g.h,_!
	defb 0feh,0c2h,036h,000h,03ah,0a5h,0c2h,0feh,00ch,0d0h,034h,0cdh,0b2h,08eh,005h,00dh	; 5db7  ..6.:.....4.....
	defb 02ah,0e4h,0c7h,009h,022h,0ffh,0c2h,0c9h,0c9h,03eh,08ch,0cdh,0bfh,05fh,0afh,032h	; 5dc7  *..."....>..._.2
	defb 096h,0c7h,0c3h,0aah,060h,03eh,0a4h,0cdh,0bfh,05fh,0afh,032h,096h,0c7h,0c3h,0aah	; 5dd7  ....`>..._.2....
	defb 060h,03eh,0bch,0cdh,0bfh,05fh,0c3h,0f5h,05fh,03eh,098h,0cdh,0bfh,05fh,02ah,0e4h	; 5de7  `>..._.._>..._*.
	defb 0c7h,07ch,0feh,00fh,03eh,001h,038h,001h,03dh,032h,0f4h,0c2h,03eh,001h,032h,096h	; 5df7  .|..>.8.=2..>.2.
	defb 0c7h,0cdh,0aah,060h,0afh,032h,0f4h,0c2h,0c9h,03eh,0c8h,0cdh,0bfh,05fh,021h,0ebh	; 5e07  ...`.2...>..._!.
	defb 061h,0c3h,0cfh,05fh,03eh,0b0h,0cdh,0bfh,05fh,0afh,032h,096h,0c7h,0c3h,0aah,060h	; 5e17  a.._>..._.2....`
	defb 03eh,08ch,0cdh,0bfh,05fh,0edh,05fh,0e6h,001h,032h,0f4h,0c2h,03eh,001h,032h,096h	; 5e27  >..._._..2..>.2.
	defb 0c7h,021h,0ebh,061h,0cdh,099h,05fh,0afh,032h,0f4h,0c2h,0c9h,03eh,0a4h,0cdh,0bfh	; 5e37  .!.a.._.2...>...
	defb 05fh,0afh,032h,096h,0c7h,021h,0ebh,061h,0c3h,099h,05fh,03eh,0bch,0cdh,0bfh,05fh	; 5e47  _.2..!.a.._>..._
	defb 021h,001h,062h,0c3h,0cfh,05fh,03eh,0b0h,0cdh,0bfh,05fh,0afh,032h,096h,0c7h,021h	; 5e57  !.b.._>..._.2..!
	defb 0f4h,061h,0c3h,099h,05fh,03eh,0d4h,0cdh,0bfh,05fh,0c3h,0f5h,05fh,03eh,098h,0cdh	; 5e67  .a.._>..._.._>..
	defb 0bfh,05fh,0afh,032h,096h,0c7h,021h,00eh,062h,0c3h,099h,05fh,021h,00ch,00fh,011h	; 5e77  ._.2..!.b.._!...
	defb 060h,080h,018h,00eh,021h,009h,00fh,011h,048h,080h,018h,006h,021h,007h,00fh,011h	; 5e87  `...!...H...!...
	defb 038h,080h,0d5h,0e5h,03eh,08ch,0cdh,0bfh,05fh,03eh,002h,032h,096h,0c7h,0e1h,0cdh	; 5e97  8...>..._>.2....
	defb 0adh,060h,02eh,06ch,026h,000h,03eh,020h,0cdh,099h,06eh,03eh,001h,032h,0a8h,0c2h	; 5ea7  .`.l&.> ..n>.2..
	defb 0d1h,0cdh,076h,07ch,0cdh,064h,07bh,03eh,03ch,0c3h,0a6h,005h,0cdh,00dh,05fh,0c0h	; 5eb7  ..v|.d{><....._.
	defb 03eh,00ch,0ddh,077h,01eh,03eh,011h,018h,018h,0cdh,00dh,05fh,0c0h,03eh,00ch,0ddh	; 5ec7  >..w.>....._.>..
	defb 077h,01eh,03eh,012h,018h,00bh,0cdh,00dh,05fh,0c0h,03eh,008h,0ddh,077h,01eh,03eh	; 5ed7  w.>....._.>..w.>
	defb 013h,0ddh,077h,003h,03eh,001h,0ddh,077h,000h,0ddh,077h,00fh,03ah,0a5h,0c2h,0ddh	; 5ee7  ..w.>..w..w.:...
	defb 077h,010h,0cdh,023h,084h,02eh,00ah,026h,022h,03eh,009h,0cdh,099h,06eh,03eh,0afh	; 5ef7  w..#...&">...n>.
	defb 0cdh,057h,002h,0c3h,0dbh,06fh,0ddh,021h,0a0h,0c7h,0ddh,07eh,000h,0b7h,0c8h,0ddh	; 5f07  .W...o.!...~....
	defb 021h,0c0h,0c7h,0ddh,07eh,000h,0b7h,0c9h,03eh,08ch,0cdh,0bfh,05fh,03eh,002h,032h	; 5f17  !...~...>..._>.2
	defb 096h,0c7h,0c3h,0aah,060h,03eh,08ch,0cdh,0bfh,05fh,03eh,002h,032h,096h,0c7h,021h	; 5f27  ....`>..._>.2..!
	defb 000h,00fh,0cdh,0adh,060h,03eh,07bh,0cdh,057h,002h,02eh,020h,026h,000h,03eh,008h	; 5f37  ....`>{.W.. &.>.
	defb 0cdh,099h,06eh,03eh,001h,032h,0a8h,0c2h,006h,003h,0c5h,0cdh,077h,061h,03eh,074h	; 5f47  ..n>.2......wa>t
	defb 090h,01eh,008h,016h,080h,00eh,000h,0cdh,0dah,06eh,0cdh,0e1h,04fh,0cdh,0e1h,04fh	; 5f57  .........n..O..O
	defb 0c1h,010h,0e7h,0cdh,071h,061h,0cdh,0e1h,04fh,03eh,00ah,0cdh,0a6h,005h,0cdh,0c5h	; 5f67  ....qa..O>......
	defb 042h,0cdh,071h,061h,03eh,03ch,0cdh,0a6h,005h,03ah,0a9h,0c2h,0e6h,07fh,0b7h,028h	; 5f77  B.qa><...:.....(
	defb 00eh,0feh,002h,028h,00ah,03eh,080h,032h,0a9h,0c2h,03eh,080h,0cdh,0d6h,04fh,0c3h	; 5f87  ...(.>.2..>...O.
	defb 0c3h,042h,0edh,05bh,0e4h,0c7h,0d5h,046h,023h,0c5h,03ah,0e4h,0c7h,086h,032h,0e4h	; 5f97  .B.[...F#.:...2.
	defb 0c7h,023h,03ah,0e5h,0c7h,086h,032h,0e5h,0c7h,023h,0e5h,0cdh,0aah,060h,0e1h,0c1h	; 5fa7  .#:...2..#...`..
	defb 010h,0e7h,0d1h,0edh,053h,0e4h,0c7h,0c9h,06fh,026h,00ch,03eh,00ch,0c3h,099h,06eh	; 5fb7  ....S...o&.>...n
	defb 06fh,026h,000h,03eh,00ch,0c3h,099h,06eh,0edh,05bh,0e4h,0c7h,0d5h,046h,023h,0c5h	; 5fc7  o&.>...n.[...F#.
	defb 03ah,0e4h,0c7h,086h,032h,0e4h,0c7h,023h,03ah,0e5h,0c7h,086h,032h,0e5h,0c7h,023h	; 5fd7  :...2..#:...2..#
	defb 0e5h,0cdh,0f5h,05fh,0e1h,0c1h,010h,0e7h,0d1h,0edh,053h,0e4h,0c7h,0c9h,02eh,058h	; 5fe7  ..._......S....X
	defb 026h,018h,03eh,006h,0cdh,099h,06eh,03eh,001h,032h,0a8h,0c2h,006h,006h,0c5h,03eh	; 5ff7  &.>...n>.2.....>
	defb 061h,0cdh,057h,002h,048h,006h,006h,0c5h,02ah,0e4h,0c7h,0cdh,0a3h,06fh,01eh,076h	; 6007  a.W.H...*....o.v
	defb 054h,03ah,0a5h,0c2h,04fh,0feh,00ah,03eh,044h,028h,009h,079h,0feh,004h,03eh,03dh	; 6017  T:..O..>D(.y..>=
	defb 028h,002h,03eh,036h,090h,00eh,000h,0cdh,0dah,06eh,0c1h,0c5h,078h,0feh,005h,0cdh	; 6027  (.>6.....n..x...
	defb 05eh,060h,03eh,0e0h,032h,000h,0d6h,032h,004h,0d6h,032h,008h,0d6h,032h,00ch,0d6h	; 6037  ^`>.2..2..2..2..
	defb 0c1h,010h,0c4h,0c1h,010h,0b8h,0c9h,000h,000h,0fch,006h,0fdh,0fch,001h,003h,0fbh	; 6047  ................
	defb 000h,003h,0feh,002h,002h,0feh,0fdh,030h,047h,03dh,0cah,0a2h,060h,005h,079h,03dh	; 6057  .......0G=..`.y=
	defb 021h,04eh,060h,0cdh,010h,00ah,0ebh,02ah,0e4h,0c7h,0e5h,0d5h,0c5h,0cdh,00eh,08ch	; 6067  !N`....*........
	defb 0c1h,0d1h,0e1h,038h,02bh,0ddh,07eh,006h,0b7h,020h,006h,0ddh,0cbh,01ch,07eh,028h	; 6077  ...8+.~.. ....~(
	defb 01fh,0cdh,0a3h,06fh,019h,0ebh,00eh,008h,0ddh,07eh,01ch,0e6h,007h,0feh,001h,03eh	; 6087  ...o.....~.....>
	defb 030h,028h,002h,03eh,02dh,090h,0cdh,0dah,06eh,018h,005h,03eh,0e0h,032h,020h,0d6h	; 6097  0(.>-...n..>.2 .
	defb 0c3h,0e1h,04fh,02ah,0e4h,0c7h,03eh,061h,0cdh,057h,002h,03eh,001h,032h,0a8h,0c2h	; 60a7  ..O*..>a.W.>.2..
	defb 0cdh,0a3h,06fh,0ebh,02eh,078h,026h,080h,006h,020h,0e5h,0d5h,0c5h,03eh,020h,090h	; 60b7  ..o..x&.. ...> .
	defb 0f5h,0cdh,0c5h,065h,0f1h,0cdh,09ch,061h,0ebh,0c1h,0c5h,00eh,005h,078h,03dh,0d6h	; 60c7  ...e...a.....x=.
	defb 007h,038h,005h,00dh,0d6h,005h,030h,0fbh,03ah,0a5h,0c2h,021h,086h,061h,0cdh,0f5h	; 60d7  .8....0.:..!.a..
	defb 009h,07eh,081h,00eh,000h,0cdh,0dah,06eh,0cdh,0e1h,04fh,0c1h,0d1h,0e1h,03ah,08ch	; 60e7  .~.....n..O...:.
	defb 0c7h,0b7h,028h,006h,005h,03dh,028h,002h,005h,005h,010h,0beh,03ah,0a5h,0c2h,0feh	; 60f7  ..(..=(.....:...
	defb 00ch,0d0h,02ah,0e4h,0c7h,0cdh,00eh,08ch,038h,060h,0ddh,07eh,006h,0b7h,020h,006h	; 6107  ..*.....8`.~.. .
	defb 0ddh,0cbh,01ch,07eh,028h,054h,02eh,058h,026h,018h,03eh,006h,0cdh,099h,06eh,0ddh	; 6117  ...~(T.X&.>...n.
	defb 07eh,01ch,0e6h,007h,0feh,001h,028h,00dh,03ah,0f8h,0c2h,0b7h,03eh,081h,028h,002h	; 6127  ~.....(.:...>.(.
	defb 03eh,0a7h,0cdh,057h,002h,03eh,001h,032h,0a8h,0c2h,006h,003h,02ah,0e4h,0c7h,0cdh	; 6137  >..W.>.2....*...
	defb 0a3h,06fh,0ebh,0c5h,0d5h,00eh,008h,0ddh,07eh,01ch,0e6h,007h,0feh,001h,03eh,030h	; 6147  .o......~.....>0
	defb 028h,002h,03eh,02dh,090h,0cdh,0dah,06eh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,0d1h,0c1h	; 6157  (.>-...n..O..O..
	defb 010h,0e1h,03eh,0e0h,032h,020h,0d6h,0cdh,0e1h,04fh,0cdh,077h,061h,0c3h,0e1h,04fh	; 6167  ..>.2 ...O.wa..O
	defb 03eh,0e0h,032h,000h,0d6h,032h,004h,0d6h,032h,008h,0d6h,032h,00ch,0d6h,0c9h,01eh	; 6177  >.2..2..2..2....
	defb 04dh,01eh,047h,01eh,04dh,01eh,04dh,01eh,04dh,01eh,047h,01eh,089h,08fh,01eh,01eh	; 6187  M.G.M.M.M.G.....
	defb 01eh,01eh,01eh,082h,07ch,047h,03ah,096h,0c7h,0feh,001h,020h,010h,0e5h,078h,0cdh	; 6197  ....|G:.... ..x.
	defb 040h,066h,0d1h,0cdh,008h,065h,07ch,082h,067h,07dh,083h,06fh,0c9h,0feh,002h,0c0h	; 61a7  @f...e|.g}.o....
	defb 0e5h,078h,0cdh,0d8h,066h,0d1h,07ch,082h,067h,07dh,083h,06fh,0c9h,03ah,0a5h,0c2h	; 61b7  .x..f.|.g}.o.:..
	defb 021h,0d2h,061h,0cdh,0f5h,009h,07eh,032h,08ch,0c7h,0c9h,001h,000h,000h,000h,000h	; 61c7  !.a...~2........
	defb 002h,001h,002h,000h,002h,000h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 61d7  ................
	defb 000h,000h,000h,000h,004h,000h,000h,002h,002h,0feh,000h,002h,0feh,006h,000h,002h	; 61e7  ................
	defb 002h,002h,0feh,0fch,002h,002h,0feh,002h,002h,0fch,006h,002h,000h,002h,002h,0fch	; 61f7  ................
	defb 0feh,002h,002h,002h,0feh,0fch,002h,009h,002h,002h,002h,0feh,0feh,004h,0feh,0feh	; 6207  ................
	defb 004h,002h,0fch,0fch,004h,002h,0fch,002h,002h,0fch,0afh,032h,0ech,0c7h,03eh,028h	; 6217  ...........2..>(
	defb 032h,0e3h,0c7h,03ah,060h,0c7h,0e6h,01fh,0c8h,0feh,00dh,0d0h,0cdh,0ffh,009h,050h	; 6227  2..:`..........P
	defb 062h,055h,062h,05ah,062h,05fh,062h,031h,063h,04bh,063h,090h,063h,0f0h,063h,013h	; 6237  bUbZb_b1cKc.c.c.
	defb 064h,013h,064h,013h,064h,013h,064h,013h,064h,011h,03fh,000h,018h,00dh,011h,039h	; 6247  d.d.d.d.d.?....9
	defb 000h,018h,008h,011h,03bh,000h,018h,003h,011h,03dh,000h,03ah,062h,0c7h,0b7h,021h	; 6257  .........=.:b..!
	defb 000h,0c8h,028h,003h,021h,040h,0cah,019h,07eh,03dh,0cdh,0ffh,009h,08dh,062h,0abh	; 6267  ..(.!@..~=....b.
	defb 062h,0bch,062h,0f1h,062h,088h,062h,0a6h,062h,003h,063h,0eah,062h,0dch,063h,0e6h	; 6277  b.b.b.b.b.c.b.c.
	defb 063h,03eh,05ch,032h,0e3h,0c7h,03eh,036h,0cdh,021h,064h,0edh,05fh,0e6h,001h,032h	; 6287  c>\2..>6.!d._..2
	defb 0f4h,0c2h,03eh,001h,032h,0efh,0c7h,0cdh,031h,064h,0afh,032h,0f4h,0c2h,0c9h,03eh	; 6297  ..>.2...1d.2...>
	defb 05ch,032h,0e3h,0c7h,03eh,036h,0cdh,021h,064h,03eh,001h,032h,0ech,0c7h,0afh,032h	; 62a7  \2..>6.!d>.2...2
	defb 0efh,0c7h,0c3h,031h,064h,03eh,040h,0cdh,021h,064h,006h,006h,0c5h,03eh,063h,0cdh	; 62b7  ...1d>@.!d...>c.
	defb 057h,002h,006h,004h,0c5h,03eh,0e0h,032h,000h,0d6h,032h,004h,0d6h,03eh,061h,090h	; 62c7  W....>.2..2..>a.
	defb 0edh,05bh,0edh,0c7h,00eh,000h,0cdh,0dah,06eh,0cdh,014h,064h,0c1h,010h,0e5h,0c1h	; 62d7  .[......n..d....
	defb 010h,0dah,0c9h,03eh,057h,032h,0e3h,0c7h,018h,005h,03eh,078h,032h,0e3h,0c7h,03eh	; 62e7  ...>W2....>x2..>
	defb 02ch,0cdh,021h,064h,03eh,002h,032h,0efh,0c7h,0c3h,031h,064h,03eh,040h,0cdh,021h	; 62f7  ,.!d>.2...1d>@.!
	defb 064h,006h,005h,0c5h,03eh,063h,0cdh,057h,002h,006h,007h,0c5h,03eh,0e0h,032h,000h	; 6307  d...>c.W....>.2.
	defb 0d6h,032h,004h,0d6h,03eh,068h,090h,0edh,05bh,0edh,0c7h,00eh,000h,0cdh,0dah,06eh	; 6317  .2..>h..[......n
	defb 0cdh,014h,064h,0c1h,010h,0e5h,0c1h,010h,0dah,0c9h,03eh,036h,0cdh,021h,064h,03eh	; 6327  ..d.......>6.!d>
	defb 04ah,0cdh,029h,064h,0afh,032h,0efh,0c7h,0cdh,03eh,068h,0c9h,03ah,061h,0c7h,0b7h	; 6337  J.)d.2...>h.:a..
	defb 0c8h,0c3h,0c9h,042h,03eh,036h,0cdh,021h,064h,03eh,002h,032h,0efh,0c7h,0cdh,031h	; 6347  ...B>6.!d>.2...1
	defb 064h,03eh,04eh,0cdh,029h,064h,006h,005h,0c5h,03eh,005h,090h,021h,08bh,063h,0cdh	; 6357  d>N.)d...>..!.c.
	defb 0f5h,009h,04eh,006h,005h,0c5h,03eh,071h,090h,01eh,078h,051h,00eh,000h,0cdh,0dah	; 6367  ..N...>q..xQ....
	defb 06eh,0cdh,014h,064h,0cdh,0e1h,04fh,0c1h,010h,0ebh,0c1h,010h,0dbh,0cdh,00bh,064h	; 6377  n..d..O........d
	defb 0cdh,043h,063h,0c9h,080h,070h,0a0h,050h,0b0h,03eh,036h,0cdh,021h,064h,03eh,002h	; 6387  .Cc..p.P.>6.!d>.
	defb 032h,0efh,0c7h,0cdh,031h,064h,03eh,07bh,0cdh,057h,002h,03eh,04eh,0cdh,029h,064h	; 6397  2...1d>{.W.>N.)d
	defb 006h,004h,0c5h,03eh,06ch,090h,01eh,078h,016h,080h,00eh,000h,0cdh,0dah,06eh,0cdh	; 63a7  ...>l..x......n.
	defb 014h,064h,03eh,0e0h,032h,008h,0d6h,0cdh,0e1h,04fh,0c1h,010h,0e5h,0cdh,00bh,064h	; 63b7  .d>.2....O.....d
	defb 03ah,061h,0c7h,0b7h,0c8h,0cdh,0c5h,042h,0afh,032h,0a0h,0c7h,032h,0c0h,0c7h,0cdh	; 63c7  :a.....B.2..2...
	defb 0dbh,06fh,0c3h,0c3h,042h,03eh,040h,0cdh,021h,064h,006h,001h,0c3h,0c3h,062h,03eh	; 63d7  .o..B>@.!d....b>
	defb 040h,0cdh,021h,064h,006h,001h,0c3h,00ah,063h,03eh,036h,0cdh,021h,064h,03eh,002h	; 63e7  @.!d....c>6.!d>.
	defb 032h,0efh,0c7h,0cdh,031h,064h,03eh,001h,032h,0f9h,0c2h,032h,067h,0c7h,03eh,081h	; 63f7  2...1d>.2..2g.>.
	defb 0cdh,0d6h,04fh,0c9h,0cdh,014h,069h,03eh,001h,0c3h,0d6h,04fh,0c9h,03ah,0ffh,0c7h	; 6407  ..O...i>...O.:..
	defb 0b7h,0c4h,0cch,067h,03eh,001h,0cdh,0d6h,04fh,0c9h,06fh,026h,02bh,03eh,00ah,0c3h	; 6417  ...g>...O.o&+>..
	defb 099h,06eh,06fh,026h,035h,03eh,00ah,0c3h,099h,06eh,01eh,078h,016h,080h,03eh,063h	; 6427  .no&5>...n.x..>c
	defb 0cdh,057h,002h,03eh,081h,032h,0a8h,0c2h,02ah,0edh,0c7h,03ah,0efh,0c7h,0feh,001h	; 6437  .W.>.2..*..:....
	defb 006h,020h,020h,002h,006h,030h,0e5h,0d5h,0c5h,03ah,0efh,0c7h,0feh,001h,03eh,020h	; 6447  .  ..0...:....>
	defb 020h,002h,03eh,030h,090h,0f5h,0cdh,0deh,064h,0cdh,0a4h,065h,0f1h,0f5h,0cdh,0f0h	; 6457   .>0....d..e....
	defb 064h,0f1h,0cdh,0deh,064h,0cdh,024h,065h,0ebh,0c1h,0c5h,078h,0feh,010h,030h,008h	; 6467  d...d.$e...x..0.
	defb 07bh,0feh,07eh,038h,003h,037h,018h,039h,03ah,0efh,0c7h,0feh,001h,020h,010h,078h	; 6477  {.~8.7.9:.... .x
	defb 0d6h,008h,028h,002h,030h,002h,03eh,001h,0feh,020h,038h,002h,03eh,020h,047h,00eh	; 6487  ..(.0.>.. 8.> G.
	defb 004h,078h,0d6h,021h,0c6h,008h,038h,005h,00dh,0c6h,006h,030h,0fbh,03ah,0e3h,0c7h	; 6497  .x.!..8....0.:..
	defb 091h,00eh,006h,0cdh,0dah,06eh,03ah,0ffh,0c7h,0b7h,0c4h,0cch,067h,0cdh,0e1h,04fh	; 64a7  .....n:.....g..O
	defb 0a7h,0c1h,0d1h,0e1h,038h,015h,03ah,0ech,0c7h,0b7h,028h,006h,005h,03dh,028h,002h	; 64b7  ....8.:...(..=(.
	defb 005h,005h,03eh,001h,032h,0a8h,0c2h,005h,0c2h,04dh,064h,03eh,0e0h,032h,018h,0d6h	; 64c7  ..>.2....Md>.2..
	defb 032h,01ch,0d6h,0cdh,0e1h,04fh,0c9h,047h,03ah,0efh,0c7h,0feh,001h,078h,0c0h,0feh	; 64d7  2....O.G:....x..
	defb 010h,030h,003h,0cbh,03fh,0c9h,0d6h,008h,0c9h,047h,03ah,0efh,0c7h,0feh,001h,020h	; 64e7  .0..?....G:....
	defb 01ch,0e5h,078h,0cdh,031h,066h,0d1h,0cdh,008h,065h,07ch,082h,067h,07dh,083h,06fh	; 64f7  ..x.1f...e|.g}.o
	defb 0c9h,03ah,0f4h,0c2h,0a7h,020h,001h,0c9h,07ch,0edh,044h,067h,0c9h,0feh,002h,0c0h	; 6507  .:... ..|.Dg....
	defb 0e5h,078h,0cdh,0cbh,066h,0d1h,07ch,082h,067h,07dh,083h,06fh,0c9h,04fh,03ah,060h	; 6517  .x..f.|.g}.o.O:`
	defb 0c7h,0feh,004h,0d0h,03ah,061h,0c7h,0b7h,079h,0c0h,0ebh,04fh,03ah,0efh,0c7h,0feh	; 6527  ....:a..y..O:...
	defb 002h,021h,054h,065h,020h,003h,021h,07ch,065h,079h,0cdh,0f5h,009h,07eh,0ebh,04fh	; 6537  .!Te .!|ey...~.O
	defb 03ah,0e5h,0c7h,01fh,01fh,079h,038h,002h,0edh,044h,084h,067h,0c9h,000h,000h,000h	; 6547  :....y8..D.g....
	defb 000h,000h,001h,001h,001h,002h,002h,002h,003h,003h,003h,004h,004h,005h,005h,006h	; 6557  ................
	defb 007h,008h,009h,00bh,00dh,00fh,012h,016h,01bh,022h,02bh,038h,040h,048h,050h,058h	; 6567  ........."+8@HPX
	defb 060h,060h,060h,060h,060h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h	; 6577  `````...........
	defb 003h,004h,004h,005h,006h,008h,00ah,00ch,00eh,012h,014h,017h,01ah,01ch,01fh,023h	; 6587  ...............#
	defb 027h,02dh,034h,03bh,046h,060h,060h,060h,060h,060h,060h,060h,060h,0cdh,0feh,065h	; 6597  '-4.F````````..e
	defb 0e5h,0d5h,021h,030h,066h,0cdh,0b8h,065h,07eh,0d6h,080h,0edh,044h,0d1h,0e1h,018h	; 65a7  ..!0f..e~...D...
	defb 01ch,0e5h,05fh,016h,000h,021h,000h,000h,0a7h,0edh,052h,0d1h,019h,0c9h,0cdh,004h	; 65b7  .._..!....R.....
	defb 066h,0e5h,0d5h,05fh,016h,000h,021h,011h,066h,019h,07eh,0d1h,0e1h,044h,04dh,062h	; 65c7  f.._..!.f.~..DMb
	defb 068h,053h,059h,0d5h,0f5h,0cdh,0eah,065h,047h,0f1h,0e1h,0c5h,0cdh,0eah,065h,0c1h	; 65d7  hSY....eG.....e.
	defb 060h,06fh,0c9h,0e5h,05dh,016h,000h,06ch,026h,000h,0a7h,0edh,052h,0cdh,006h,067h	; 65e7  `o..]..l&...R..g
	defb 07ch,0cbh,015h,08fh,0e1h,085h,0c9h,0feh,023h,0d8h,03eh,023h,0c9h,0feh,020h,0d8h	; 65f7  |.......#.>#.. .
	defb 0a7h,03eh,01fh,0f0h,0afh,0c9h,0f0h,0f0h,0f8h,0f8h,000h,008h,014h,024h,030h,037h	; 6607  .>...........$07
	defb 03eh,045h,04bh,051h,056h,05bh,060h,065h,06ah,06dh,070h,073h,075h,077h,078h,079h	; 6617  >EKQV[`ejmpsuwxy
	defb 07ah,07bh,07ch,07dh,07dh,07eh,07eh,07fh,07fh,080h,0cdh,051h,066h,021h,0c7h,066h	; 6627  z{|}}~~....Qf!.f
	defb 087h,0cdh,0b8h,065h,07eh,023h,066h,06fh,0c9h,0cdh,05bh,066h,03ch,021h,087h,066h	; 6637  ...e~#fo..[f<!.f
	defb 0feh,005h,030h,003h,021h,05dh,066h,0c3h,010h,00ah,0feh,030h,0d8h,0d6h,030h,0e6h	; 6647  ..0.!]f....0..0.
	defb 00fh,0c6h,020h,0c9h,018h,0a7h,000h,000h,0ffh,002h,0fbh,00ah,0fdh,010h,000h,014h	; 6657  .. .............
	defb 0e8h,000h,0f4h,00ch,0f0h,013h,0f9h,016h,000h,018h,008h,016h,010h,013h,015h,00ch	; 6667  ................
	defb 018h,000h,015h,0f9h,012h,0f0h,00ah,0eah,000h,0e8h,0f5h,0ebh,0eeh,0f0h,0eah,0f8h	; 6677  ................
	defb 0e8h,000h,0eah,009h,0f0h,010h,0f8h,013h,000h,014h,005h,011h,00ah,00ch,00dh,005h	; 6687  ................
	defb 00eh,000h,00ch,0fbh,00ah,0f7h,005h,0f5h,000h,0f4h,0fch,0f6h,0f9h,0f9h,0f8h,0fch	; 6697  ................
	defb 0f8h,000h,0f9h,002h,0fbh,004h,0fdh,005h,000h,006h,002h,005h,003h,004h,004h,002h	; 66a7  ................
	defb 004h,000h,003h,0ffh,003h,0feh,002h,0feh,000h,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 66b7  ................
	defb 000h,000h,000h,000h,0cdh,004h,066h,021h,004h,067h,0cdh,0b8h,065h,06eh,026h,000h	; 66c7  ......f!.g..en&.
	defb 0c9h,0cdh,004h,066h,021h,0e5h,066h,0cdh,0f5h,009h,06eh,026h,000h,0c9h,000h,0efh	; 66d7  ...f!.f...n&....
	defb 0e9h,0e4h,0e3h,0e1h,0e2h,0e2h,0e2h,0e2h,0e3h,0e3h,0e4h,0e4h,0e6h,0e6h,0e8h,0e9h	; 66e7  ................
	defb 0ebh,0edh,0eeh,0f0h,0f1h,0f3h,0f5h,0f6h,0f8h,0f9h,0fah,0fbh,0fdh,000h,000h,04fh	; 66f7  ...............O
	defb 07ch,017h,0f5h,0cbh,0bch,0ebh,0cdh,015h,067h,0f1h,0d0h,0cbh,0fch,0c9h,021h,000h	; 6707  |.......g.....!.
	defb 000h,0afh,047h,00ch,00dh,028h,00eh,0cbh,039h,030h,002h,019h,088h,0cbh,023h,0cbh	; 6717  ..G..(..90....#.
	defb 012h,0cbh,010h,018h,0eeh,0c9h,03eh,007h,018h,002h,03eh,00eh,032h,0fbh,0c7h,0afh	; 6727  ......>...>.2...
	defb 032h,0f0h,0c7h,0cdh,04dh,067h,03eh,001h,0cdh,0d6h,04fh,03ah,0f0h,0c7h,0d6h,002h	; 6737  2...Mg>...O:....
	defb 020h,0f1h,0cdh,0d6h,068h,0c9h,03ah,0f0h,0c7h,0cdh,0ffh,009h,057h,067h,0aeh,067h	; 6747   ...h.:.....Wg.g
	defb 0cdh,070h,067h,03eh,002h,032h,096h,0c7h,021h,000h,00fh,0cdh,0adh,060h,03eh,07bh	; 6757  .pg>.2..!....`>{
	defb 0cdh,057h,002h,03eh,001h,032h,0f0h,0c7h,0c9h,0cdh,0a0h,067h,03eh,08ch,0cdh,0bfh	; 6767  .W.>.2.....g>...
	defb 05fh,02eh,01eh,026h,020h,03eh,002h,0cdh,099h,06eh,03eh,008h,032h,0fch,0c7h,0afh	; 6777  _..& >...n>.2...
	defb 032h,0fdh,0c7h,032h,0fah,0c7h,03eh,001h,032h,0ffh,0c7h,021h,020h,0d5h,011h,021h	; 6787  2..2..>.2..! ..!
	defb 0d5h,001h,0dfh,000h,036h,001h,0edh,0b0h,0c9h,006h,00eh,021h,048h,0d6h,036h,0e0h	; 6797  ....6......!H.6.
	defb 023h,023h,023h,023h,010h,0f8h,0c9h,03ah,0fdh,0c7h,03ch,0feh,011h,030h,006h,032h	; 67a7  ####...:..<..0.2
	defb 0fdh,0c7h,0c3h,0e7h,067h,03eh,002h,032h,0f0h,0c7h,0c9h,03ah,0fah,0c7h,0eeh,001h	; 67b7  ....g>.2...:....
	defb 032h,0fah,0c7h,018h,01bh,03ah,0fch,0c7h,0feh,009h,038h,005h,03eh,008h,032h,0fch	; 67c7  2....:....8.>.2.
	defb 0c7h,021h,0fch,0c7h,035h,0c0h,036h,008h,03ah,0fah,0c7h,0eeh,001h,032h,0fah,0c7h	; 67d7  .!..5.6.:....2..
	defb 0d9h,00eh,001h,03ah,0fah,0c7h,0b7h,011h,048h,0d6h,021h,0bah,068h,028h,003h,021h	; 67e7  ...:....H.!.h(.!
	defb 09eh,068h,0d9h,03ah,0fbh,0c7h,047h,0d9h,07eh,023h,0cdh,021h,068h,012h,013h,07eh	; 67f7  .h.:..G.~#.!h..~
	defb 023h,0d6h,080h,0cdh,021h,068h,0c6h,078h,012h,013h,03ah,0fah,0c7h,087h,087h,0c6h	; 6807  #...!h.x..:.....
	defb 080h,012h,013h,079h,012h,013h,0d9h,010h,0deh,0c9h,0e5h,0d5h,06fh,0cbh,07dh,026h	; 6817  ...y........o.}&
	defb 000h,028h,001h,025h,029h,029h,029h,029h,0ebh,021h,000h,000h,03ah,0fdh,0c7h,047h	; 6827  .(.%)))).!..:..G
	defb 019h,010h,0fdh,07ch,0d1h,0e1h,0c9h,021h,000h,0d4h,011h,001h,0d4h,001h,0bfh,000h	; 6837  ...|...!........
	defb 036h,001h,0edh,0b0h,03eh,001h,032h,0a8h,0c2h,01eh,008h,016h,078h,0ddh,07eh,001h	; 6847  6...>.2.....x.~.
	defb 0feh,042h,028h,007h,0feh,043h,028h,003h,0cdh,035h,064h,006h,07fh,0c5h,021h,0bah	; 6857  .B(..C(..5d...!.
	defb 068h,011h,000h,0d6h,078h,0d6h,07fh,0edh,044h,04fh,006h,00ch,079h,087h,096h,0cdh	; 6867  h...x...DO..y...
	defb 083h,068h,023h,010h,0f7h,0cdh,0e1h,04fh,0c1h,010h,0e2h,0c9h,038h,004h,0feh,076h	; 6877  .h#....O....8..v
	defb 038h,002h,03eh,0e0h,012h,013h,0f5h,023h,07eh,081h,081h,012h,013h,0f1h,0e6h,006h	; 6887  8.>....#~.......
	defb 087h,0c6h,0d4h,012h,013h,013h,0c9h,008h,024h,018h,0c8h,028h,094h,038h,050h,054h	; 6897  ........$..(.8PT
	defb 0e4h,058h,014h,00ch,094h,010h,068h,020h,008h,030h,0f0h,034h,0b4h,050h,084h,010h	; 68a7  .X....h .0.4.P..
	defb 0e4h,024h,034h,00ch,034h,014h,0b8h,02ch,0a4h,034h,040h,058h,0f4h,050h,004h,008h	; 68b7  .$4.4..,.4@X.P..
	defb 084h,010h,060h,020h,010h,030h,0e8h,038h,0c4h,04ch,07ch,00ch,0d4h,028h,044h,006h	; 68c7  ..` .0.8.L|..(D.
	defb 030h,0c5h,0cdh,0cch,067h,03eh,001h,0cdh,0d6h,04fh,0c1h,010h,0f4h,0c9h,0afh,032h	; 68d7  0...g>...O.....2
	defb 0f0h,0c7h,0cdh,0fch,068h,03eh,001h,0cdh,0d6h,04fh,0cdh,014h,069h,03ah,0f0h,0c7h	; 68e7  ....h>...O..i:..
	defb 0feh,009h,0c8h,018h,0edh,03ah,0f0h,0c7h,0cdh,0ffh,009h,03bh,069h,070h,069h,089h	; 68f7  .....:......ipi.
	defb 069h,0dah,069h,00eh,06ah,070h,069h,089h,069h,0dah,069h,00eh,06ah,03eh,0e0h,032h	; 6907  i.i.jpi.i.i.j>.2
	defb 000h,0d6h,032h,004h,0d6h,032h,008h,0d6h,032h,00ch,0d6h,032h,010h,0d6h,032h,014h	; 6917  ..2..2..2..2..2.
	defb 0d6h,032h,018h,0d6h,032h,01ch,0d6h,032h,020h,0d6h,032h,024h,0d6h,032h,028h,0d6h	; 6927  .2..2..2 .2$.2(.
	defb 032h,02ch,0d6h,0c9h,021h,000h,0c8h,07eh,0a7h,020h,008h,021h,040h,0cah,07eh,0a7h	; 6937  2,..!..~. .!@.~.
	defb 0cah,086h,06ah,0ddh,0e5h,0e5h,0ddh,0e1h,0cdh,0ffh,06ah,0ddh,0e1h,03eh,08ch,0cdh	; 6947  ..j.......j..>..
	defb 0bfh,05fh,0afh,032h,096h,0c7h,026h,00fh,02eh,000h,0cdh,0adh,060h,02eh,013h,026h	; 6957  ._.2..&.....`..&
	defb 000h,03eh,00ch,0cdh,099h,06eh,0c3h,07eh,06ah,03eh,006h,032h,0f6h,0c7h,03eh,008h	; 6967  .>...n.~j>.2..>.
	defb 032h,0f1h,0c7h,0afh,032h,0f2h,0c7h,032h,0f7h,0c7h,03eh,0ach,0cdh,057h,002h,0c3h	; 6977  2...2..2..>..W..
	defb 07eh,06ah,03ah,0e4h,0c7h,0d6h,00ch,06fh,03ah,0e5h,0c7h,067h,0cdh,0a3h,06fh,07dh	; 6987  ~j:....o:..g..o}
	defb 0d6h,008h,06fh,0ebh,00eh,000h,03ah,0f2h,0c7h,021h,0c8h,069h,0cdh,0f5h,009h,07eh	; 6997  ..o...:..!.i...~
	defb 032h,0f3h,0c7h,0cdh,0dah,06eh,03ah,0f6h,0c7h,047h,087h,080h,047h,03ah,0f2h,0c7h	; 69a7  2....n:..G..G:..
	defb 03ch,0b8h,028h,004h,032h,0f2h,0c7h,0c9h,03ah,0f6h,0c7h,032h,0f2h,0c7h,0c3h,07eh	; 69b7  <.(.2...:..2...~
	defb 06ah,014h,015h,014h,017h,016h,017h,018h,019h,018h,01bh,01ah,01bh,01ch,01dh,01ch	; 69c7  j...............
	defb 07ah,079h,07ah,03ah,0e4h,0c7h,0d6h,00ch,06fh,03ah,0e5h,0c7h,067h,0cdh,0a3h,06fh	; 69d7  zyz:....o:..g..o
	defb 07dh,0d6h,008h,06fh,0ebh,00eh,000h,03ah,0f1h,0c7h,03dh,0cah,07eh,06ah,032h,0f1h	; 69e7  }..o...:..=.~j2.
	defb 0c7h,0e6h,001h,03ah,0f3h,0c7h,028h,001h,03ch,0cdh,08ch,06ah,0cdh,0d4h,06ah,006h	; 69f7  ...:..(.<..j..j.
	defb 00ch,00eh,000h,0cdh,0fdh,06eh,0c9h,03ah,0f1h,0c7h,0b7h,03ah,0f7h,0c7h,020h,039h	; 6a07  .....n.:...:.. 9
	defb 0c6h,002h,032h,0f7h,0c7h,03ah,0f6h,0c7h,03dh,032h,0f6h,0c7h,03dh,020h,02ah,03ah	; 6a17  ..2..:..=2..= *:
	defb 0f0h,0c7h,0feh,008h,028h,059h,03ah,000h,0c8h,0a7h,020h,006h,03ah,040h,0cah,0a7h	; 6a27  ....(Y:... .:@..
	defb 020h,04dh,03ah,040h,0cah,0a7h,028h,047h,0ddh,0e5h,0ddh,021h,040h,0cah,0cdh,0ffh	; 6a37   M:@..(G...!@...
	defb 06ah,0ddh,0e1h,03eh,005h,032h,0f0h,0c7h,0c9h,03ah,0e4h,0c7h,0d6h,00ch,06fh,03ah	; 6a47  j..>.2...:....o:
	defb 0e5h,0c7h,067h,0cdh,0a3h,06fh,07dh,0d6h,008h,06fh,0ebh,00eh,000h,03ah,0f1h,0c7h	; 6a57  ..g..o}..o...:..
	defb 0eeh,001h,032h,0f1h,0c7h,021h,0f3h,0c7h,0b6h,0cdh,08ch,06ah,0cdh,0d4h,06ah,006h	; 6a67  ..2..!.....j..j.
	defb 00ch,00eh,000h,0cdh,0fdh,06eh,0c9h,03ah,0f0h,0c7h,03ch,032h,0f0h,0c7h,0c9h,03eh	; 6a77  .....n.:..<2...>
	defb 009h,032h,0f0h,0c7h,0c9h,047h,021h,020h,070h,0cdh,01bh,00ah,079h,04bh,042h,087h	; 6a87  .2...G! p...yKB.
	defb 087h,011h,000h,0d6h,0cdh,0fah,009h,0d5h,0c5h,011h,000h,000h,03ah,0f7h,0c7h,0b7h	; 6a97  ............:...
	defb 028h,00ch,03ah,0f1h,0c7h,0b7h,011h,004h,001h,028h,003h,011h,008h,002h,0e5h,021h	; 6aa7  (.:......(.....!
	defb 000h,000h,03ah,0f7h,0c7h,0cbh,03fh,047h,019h,010h,0fdh,0ebh,0e1h,07eh,023h,092h	; 6ab7  ..:...?G.....~#.
	defb 030h,001h,0afh,016h,000h,019h,0c1h,0d1h,0d9h,047h,0c3h,065h,06fh,02ah,0e4h,0c7h	; 6ac7  0........G.eo*..
	defb 07dh,0d6h,00dh,06fh,0cdh,0a3h,06fh,03ah,0f2h,0c7h,087h,087h,087h,087h,085h,032h	; 6ad7  }..o..o:.......2
	defb 02ch,0d6h,07ch,0d6h,008h,032h,02dh,0d6h,03ah,0f1h,0c7h,0b7h,021h,000h,003h,028h	; 6ae7  ,.|..2-.:...!..(
	defb 003h,021h,004h,001h,022h,02eh,0d6h,0c9h,0ddh,07eh,001h,021h,010h,06bh,0cdh,0f5h	; 6af7  .!.."....~.!.k..
	defb 009h,07eh,0cdh,09dh,04bh,022h,0e4h,0c7h,0c9h,001h,001h,003h,004h,003h,004h,005h	; 6b07  .~..K"..........
	defb 004h,002h,004h,007h,002h,003h,008h,001h,008h,007h,005h,003h,006h,003h,005h,006h	; 6b17  ................
	defb 008h,003h,005h,005h,001h,003h,003h,003h,004h,007h,00ah,007h,005h,008h,00ch,004h	; 6b27  ................
	defb 00ch,006h,007h,001h,002h,005h,007h,003h,004h,006h,003h,000h,006h,001h,003h,004h	; 6b37  ................
	defb 008h,004h,005h,005h,001h,003h,006h,006h,004h,009h,003h,004h,004h,006h,005h,001h	; 6b47  ................
	defb 007h,001h,001h,001h,001h,001h,001h,001h,001h,03ah,0a5h,0c2h,0feh,00fh,0d2h,050h	; 6b57  .........:.....P
	defb 06ch,0feh,00ch,0dah,073h,06bh,032h,090h,0c7h,0c3h,050h,06ch,03eh,001h,032h,0c8h	; 6b67  l...sk2...Pl>.2.
	defb 0c2h,03ah,0e0h,0c7h,0feh,002h,020h,050h,03ah,0aah,0c2h,0feh,001h,020h,031h,03ah	; 6b77  .:.... P:.... 1:
	defb 0a2h,0c2h,047h,03ah,0e5h,0c7h,0b8h,028h,00dh,03ch,038h,002h,03dh,03dh,032h,0e5h	; 6b87  ..G:...(.<8.==2.
	defb 0c7h,0cdh,08dh,09ch,018h,013h,03ah,0a1h,0c2h,047h,03ah,0e4h,0c7h,0b8h,0cah,062h	; 6b97  ......:..G:....b
	defb 06ch,03ch,038h,002h,03dh,03dh,032h,0e4h,0c7h,03eh,068h,0cdh,057h,002h,018h,018h	; 6ba7  l<8.==2..>h.W...
	defb 0cdh,081h,00bh,03ah,01ah,0c0h,0cbh,067h,0c2h,067h,06ch,0cbh,06fh,0c2h,08ah,06ch	; 6bb7  ...:...g.gl.o..l
	defb 0e6h,00fh,0c4h,0f7h,06bh,0cdh,0e4h,06bh,0cdh,092h,06ch,0cdh,050h,06dh,03ah,0ffh	; 6bc7  ....k..k..l.Pm:.
	defb 0c7h,0b7h,0c4h,0cch,067h,03eh,001h,0cdh,0d6h,04fh,0c3h,060h,06bh,021h,0ebh,0c7h	; 6bd7  ....g>...O.`k!..
	defb 03ah,01bh,0c0h,0e6h,00fh,047h,020h,004h,03eh,01eh,077h,0c9h,035h,0c0h,036h,002h	; 6be7  :....G .>.w.5.6.
	defb 047h,03ah,0e6h,0c7h,021h,051h,06eh,0cdh,010h,00ah,078h,0f5h,0edh,05bh,0e4h,0c7h	; 6bf7  G:..!Qn...x..[..
	defb 0d5h,0cdh,01ah,06ch,0d1h,0f1h,0b7h,0c8h,02ah,0e4h,0c7h,0edh,052h,0c8h,03eh,068h	; 6c07  ...l....*...R.>h
	defb 0c3h,057h,002h,03ah,0e4h,0c7h,0cbh,040h,028h,005h,0b7h,028h,00ch,03dh,03dh,0cbh	; 6c17  .W.:...@(..(.==.
	defb 048h,028h,002h,03ch,03ch,0bdh,038h,001h,07dh,032h,0e4h,0c7h,03ah,0e5h,0c7h,0cbh	; 6c27  H(.<<.8.}2..:...
	defb 050h,028h,005h,0b7h,028h,00ch,03dh,03dh,0cbh,058h,028h,002h,03ch,03ch,0bch,038h	; 6c37  P(..(.==.X(.<<.8
	defb 001h,07ch,032h,0e5h,0c7h,0cdh,08dh,09ch,0c9h,03ah,0e0h,0c7h,0a7h,0cch,09eh,06ch	; 6c47  .|2......:.....l
	defb 0afh,032h,0c8h,0c2h,0cdh,077h,06ch,0cdh,0ach,06dh,0c9h,03eh,014h,0cdh,03fh,05ah	; 6c57  .2...wl..m.>..?Z
	defb 02ah,0e4h,0c7h,022h,0a1h,0c2h,03eh,065h,0cdh,057h,002h,03eh,01eh,0cdh,03fh,05ah	; 6c67  *.."..>e.W.>..?Z
	defb 03eh,001h,032h,0e0h,0c7h,02ah,0e4h,0c7h,022h,09eh,0c7h,03ah,0a5h,0c2h,032h,090h	; 6c77  >.2..*.."..:..2.
	defb 0c7h,0a7h,0c9h,0cdh,072h,06ch,0cdh,0ach,06dh,037h,0c9h,03ah,0e0h,0c7h,0cdh,0ffh	; 6c87  ....rl..m7.:....
	defb 009h,09eh,06ch,0bfh,06ch,0e7h,06ch,021h,008h,00eh,022h,0e4h,0c7h,03eh,002h,032h	; 6c97  ..l.l.l!.."..>.2
	defb 0e1h,0c7h,03eh,000h,032h,0e2h,0c7h,03eh,000h,032h,0e6h,0c7h,021h,008h,008h,022h	; 6ca7  ..>.2..>.2..!.."
	defb 0e9h,0c7h,03eh,001h,032h,0e0h,0c7h,0c9h,02ah,0e4h,0c7h,07dh,0e6h,0feh,06fh,07ch	; 6cb7  ..>.2...*..}..o|
	defb 0e6h,0feh,067h,022h,0e4h,0c7h,0cdh,047h,06dh,03ah,0a5h,0c2h,021h,02eh,06eh,0cdh	; 6cc7  ..g"...Gm:..!.n.
	defb 0f5h,009h,07eh,032h,0e6h,0c7h,0afh,0cdh,0f7h,06bh,03eh,002h,032h,0e0h,0c7h,0c9h	; 6cd7  ..~2.....k>.2...
	defb 021h,0e1h,0c7h,035h,0c0h,036h,002h,03ah,0e6h,0c7h,021h,0bfh,06dh,0cdh,010h,00ah	; 6ce7  !..5.6.:..!.m...
	defb 03ah,0e2h,0c7h,03ch,0beh,038h,001h,0afh,032h,0e2h,0c7h,0c9h,03ah,066h,0c7h,0b7h	; 6cf7  :..<.8..2...:f..
	defb 021h,008h,008h,028h,017h,03ah,0e7h,0c7h,0c6h,081h,032h,0e7h,0c7h,01fh,01fh,01fh	; 6d07  !..(.:....2.....
	defb 0e6h,01fh,021h,027h,06dh,0cdh,0f5h,009h,07eh,067h,02eh,008h,022h,0e9h,0c7h,0c9h	; 6d17  ..!'m...~g.."...
	defb 008h,007h,006h,005h,004h,003h,002h,001h,000h,001h,002h,003h,004h,005h,006h,007h	; 6d27  ................
	defb 008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h,00fh,00eh,00dh,00ch,00bh,00ah,009h	; 6d37  ................
	defb 02eh,000h,026h,000h,03eh,00ah,0c3h,099h,06eh,0cdh,003h,06dh,02ah,0e4h,0c7h,0cdh	; 6d47  ..&.>...n..m*...
	defb 095h,06dh,0ebh,00eh,001h,03ah,0e6h,0c7h,0cdh,0dah,06eh,03ah,0e6h,0c7h,021h,0bfh	; 6d57  .m...:....n:..!.
	defb 06dh,0cdh,010h,00ah,023h,03ah,0e2h,0c7h,0cdh,010h,00ah,0ebh,02ah,0e4h,0c7h,0cdh	; 6d67  m...#:......*...
	defb 095h,06dh,0ebh,07bh,085h,032h,000h,0d6h,07ah,084h,032h,001h,0d6h,03eh,024h,032h	; 6d77  .m.{.2..z.2..>$2
	defb 002h,0d6h,03eh,003h,032h,003h,0d6h,006h,001h,00eh,000h,0c3h,0fdh,06eh,0cbh,025h	; 6d87  ..>.2........n.%
	defb 0cbh,025h,0cbh,025h,03ah,0e9h,0c7h,085h,06fh,0cbh,024h,0cbh,024h,0cbh,024h,03ah	; 6d97  .%.%:...o.$.$.$:
	defb 0eah,0c7h,084h,067h,0c9h,006h,009h,021h,000h,0d6h,011h,004h,000h,03eh,0e0h,077h	; 6da7  ...g...!.....>.w
	defb 019h,010h,0fch,03eh,001h,0c3h,0d6h,04fh,0c9h,06dh,0dah,06dh,0ebh,06dh,000h,06eh	; 6db7  ...>...O.m.m.m.n
	defb 015h,06eh,008h,0f5h,0fbh,0f5h,0f8h,0f5h,0f5h,0f8h,0f5h,0fbh,0f5h,0fbh,0f8h,0fbh	; 6dc7  .n..............
	defb 0fbh,0f8h,0fbh,008h,0f9h,007h,0f9h,000h,0f9h,0f9h,000h,0f9h,007h,0f9h,007h,000h	; 6dd7  ................
	defb 007h,007h,000h,007h,00ah,0f9h,017h,0f9h,00ch,0f9h,002h,0f9h,0f9h,000h,0f9h,007h	; 6de7  ................
	defb 0f9h,007h,004h,007h,00eh,007h,017h,000h,017h,00ah,0f9h,007h,0f9h,000h,0f9h,0f9h	; 6df7  ................
	defb 004h,0f9h,00eh,0f9h,017h,0f9h,017h,000h,017h,008h,00ch,007h,002h,007h,00ch,0f9h	; 6e07  ................
	defb 017h,0f9h,00ch,0f9h,002h,0f9h,0f9h,004h,0f9h,00eh,0f9h,017h,0f9h,017h,004h,017h	; 6e17  ................
	defb 00eh,017h,017h,00ch,017h,002h,017h,000h,000h,000h,000h,001h,000h,001h,001h,003h	; 6e27  ................
	defb 002h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e37  ................
	defb 001h,001h,002h,002h,002h,003h,003h,002h,003h,003h,00eh,01eh,00ch,01ch,00ch,01ah	; 6e47  ................
	defb 00ah,01ch,00ah,01ah,021h,02eh,06eh,0cdh,0f5h,009h,07eh,021h,080h,06eh,0cdh,0f5h	; 6e57  ....!.n...~!.n..
	defb 009h,046h,02ah,0a1h,0c2h,07ch,0cdh,077h,06eh,067h,07dh,0cdh,077h,06eh,06fh,0c9h	; 6e67  .F*..|.wng}.wno.
	defb 0cbh,018h,0d0h,0feh,002h,0d8h,03dh,03dh,0c9h,000h,000h,001h,002h,003h	; 6e77  ......==......

; ======================================================================
; CODIGO 0x6e85..0x6e86  (1 bytes)
; ======================================================================


L_6E85:
	ret			;6e85

; ----------------------------------------------------------------------
; DATOS sin identificar  0x6e86..0x7f5d  (4311 bytes)
DATA_6E86:
	defb 02eh,000h,026h,00ah,03eh,00ah,0cdh,099h,06eh,02eh,000h,026h,014h,03eh,00ah,0cdh	; 6e86  ..&.>...n..&.>..
	defb 099h,06eh,0c9h,047h,0c5h,0e5h,0cdh,0a6h,06eh,0e1h,0c1h,02ch,024h,010h,0f5h,0c9h	; 6e96  .n.G....n..,$...
	defb 07ch,047h,00fh,00fh,0e6h,01fh,0c6h,070h,05fh,078h,00fh,00fh,0e6h,0c0h,057h,07dh	; 6ea6  |G.....p_x....W}
	defb 047h,00fh,00fh,0e6h,03fh,0c6h,080h,06fh,078h,00fh,00fh,0e6h,0c0h,067h,001h,001h	; 6eb6  G...?..ox....g..
	defb 040h,03eh,00fh,0f3h,0f5h,03eh,001h,032h,019h,0c0h,0f1h,0cdh,00ch,00fh,0fbh,0afh	; 6ec6  @>...>.2........
	defb 032h,019h,0c0h,0c9h,047h,0c5h,021h,020h,070h,0cdh,01bh,00ah,079h,04bh,042h,087h	; 6ed6  2...G.! p...yKB.
	defb 087h,011h,000h,0d6h,0cdh,0fah,009h,07eh,023h,0d9h,047h,0cdh,065h,06fh,0c1h,078h	; 6ee6  .......~#.G.eo.x
	defb 021h,020h,070h,0cdh,010h,00ah,046h,079h,087h,087h,021h,003h,0d6h,0cdh,0f5h,009h	; 6ef6  ! p...Fy..!.....
	defb 079h,0d9h,087h,087h,087h,06fh,026h,000h,029h,011h,000h,0d4h,019h,05dh,054h,013h	; 6f06  y....o&.)....]T.
	defb 0d9h,011h,004h,000h,07eh,0d9h,0c5h,0e5h,0cdh,02fh,06fh,0e1h,011h,010h,000h,019h	; 6f16  ....~..../o.....
	defb 05dh,054h,013h,0c1h,0d9h,019h,010h,0ech,0c9h,0e5h,0d5h,001h,00fh,000h,036h,000h	; 6f26  ]T............6.
	defb 0edh,0b0h,0d1h,0e1h,0f5h,0d9h,02bh,02bh,02bh,07eh,023h,023h,023h,0d9h,00eh,010h	; 6f36  ......+++~###...
	defb 0feh,0d4h,030h,00fh,0feh,06eh,038h,00bh,00eh,000h,0feh,07eh,030h,005h,0d6h,07eh	; 6f46  ..0..n8....~0..~
	defb 0edh,044h,04fh,0f1h,00dh,00ch,0c8h,077h,00dh,0c8h,006h,000h,0edh,0b0h,0c9h,078h	; 6f56  .DO....w.......x
	defb 0b7h,0c8h,0d9h,079h,086h,023h,012h,013h,0cbh,07eh,028h,00ch,0cbh,078h,020h,008h	; 6f66  ...y.#...~(..x .
	defb 07eh,0edh,044h,0b8h,028h,002h,030h,012h,078h,086h,023h,012h,013h,07eh,023h,012h	; 6f76  ~.D.(.0.x.#..~#.
	defb 013h,07eh,023h,012h,013h,0d9h,010h,0d7h,0d9h,0c9h,078h,086h,023h,0c6h,020h,012h	; 6f86  .~#.......x.#. .
	defb 013h,07eh,023h,012h,013h,07eh,023h,0f6h,080h,012h,013h,018h,0e8h,07dh,087h,087h	; 6f96  .~#..~#......}..
	defb 087h,0c6h,008h,06fh,07ch,087h,087h,087h,0c6h,008h,067h,0c9h,0b7h,0c8h,04fh,03ah	; 6fa6  ...o|.....g...O:
	defb 0bfh,0c7h,081h,0feh,01fh,038h,007h,0afh,032h,0a0h,0c7h,032h,0afh,0c7h,032h,0bfh	; 6fb6  .....8..2..2..2.
	defb 0c7h,03ah,0dfh,0c7h,081h,0feh,01fh,038h,007h,0afh,032h,0c0h,0c7h,032h,0afh,0c7h	; 6fc6  .:.....8..2..2..
	defb 032h,0dfh,0c7h,018h,008h,0cdh,0e3h,06fh,03eh,001h,0c3h,0d6h,04fh,03eh,0e0h,032h	; 6fd6  2......o>...O>.2
	defb 030h,0d6h,032h,034h,0d6h,032h,038h,0d6h,032h,03ch,0d6h,032h,040h,0d6h,032h,044h	; 6fe6  0.24.28.2<.2@.2D
	defb 0d6h,03ah,0a0h,0c7h,0b7h,028h,00fh,02ah,0beh,0c7h,0cdh,0a3h,06fh,0ebh,00eh,00ch	; 6ff6  .:...(.*....o...
	defb 03ah,0a3h,0c7h,0cdh,0dah,06eh,03ah,0c0h,0c7h,0b7h,0c8h,02ah,0deh,0c7h,0cdh,0a3h	; 7006  :....n:....*....
	defb 06fh,0ebh,00eh,00fh,03ah,0c3h,0c7h,0c3h,0dah,06eh,048h,071h,04dh,071h,06eh,071h	; 7016  o...:....nHqMqnq
	defb 08fh,071h,0b0h,071h,0d1h,071h,0f2h,071h,013h,072h,034h,072h,055h,072h,05eh,072h	; 7026  .q.q.q.q.r4rUr^r
	defb 067h,072h,06ch,072h,071h,072h,071h,072h,071h,072h,071h,072h,071h,072h,07eh,072h	; 7036  grlrqrqrqrqrqr~r
	defb 08bh,072h,098h,072h,09dh,072h,0a6h,072h,0afh,072h,0c0h,072h,0cdh,072h,0e6h,072h	; 7046  .r.r.r.r.r.r.r.r
	defb 0f7h,072h,018h,073h,02dh,073h,094h,073h,09dh,073h,0a6h,073h,0afh,073h,0b8h,073h	; 7056  .r.s-s.s.s.s.s.s
	defb 0c1h,073h,0cah,073h,0d3h,073h,0dch,073h,0e5h,073h,0eeh,073h,0f7h,073h,000h,074h	; 7066  .s.s.s.s.s.s.s.t
	defb 005h,074h,00ah,074h,00fh,074h,014h,074h,019h,074h,01eh,074h,02bh,074h,038h,074h	; 7076  .t.t.t.t.t.t+t8t
	defb 03dh,074h,042h,074h,047h,074h,04ch,074h,051h,074h,062h,074h,06bh,074h,07ch,074h	; 7086  =tBtGtLtQtbtkt|t
	defb 081h,074h,086h,074h,08bh,074h,090h,074h,09dh,074h,0aeh,074h,0bbh,074h,0c4h,074h	; 7096  .t.t.t.t.t.t.t.t
	defb 0c9h,074h,0ceh,074h,0d3h,074h,0e4h,074h,0f1h,074h,0fah,074h,003h,075h,00ch,075h	; 70a6  .t.t.t.t.t.t.u.u
	defb 015h,075h,01eh,075h,027h,075h,030h,075h,039h,075h,042h,075h,04bh,075h,054h,075h	; 70b6  .u.u'u0u9uBuKuTu
	defb 05dh,075h,066h,075h,06fh,075h,078h,075h,081h,075h,0b7h,075h,0c0h,075h,0c9h,075h	; 70c6  ]ufuouxu.u.u.u.u
	defb 0d2h,075h,0dbh,075h,0e4h,075h,0e9h,075h,0f2h,075h,0f7h,075h,0fch,075h,001h,076h	; 70d6  .u.u.u.u.u.u.u.v
	defb 00ah,076h,00fh,076h,014h,076h,019h,076h,01eh,076h,023h,076h,028h,076h,035h,076h	; 70e6  .v.v.v.v.v#v(v5v
	defb 03eh,076h,047h,076h,05ch,076h,071h,076h,086h,076h,09bh,076h,0b0h,076h,0b9h,076h	; 70f6  >vGv\vqv.v.v.v.v
	defb 0cah,076h,08ah,075h,093h,075h,09ch,075h,0a5h,075h,0aeh,075h,056h,073h,06bh,073h	; 7106  .v.u.u.u.u.uVsks
	defb 056h,073h,0d3h,076h,0dch,076h,0e5h,076h,0eeh,076h,0f7h,076h,000h,077h,009h,077h	; 7116  Vs.v.v.v.v.v.w.w
	defb 012h,077h,01bh,077h,024h,077h,02dh,077h,036h,077h,03fh,077h,048h,077h,051h,077h	; 7126  .w.w$w-w6w?wHwQw
	defb 05ah,077h,063h,077h,06ch,077h,075h,077h,07eh,077h,087h,077h,090h,077h,099h,077h	; 7136  Zwcwlwuw~w.w.w.w
	defb 0a2h,077h,001h,0f7h,0f8h,000h,001h,008h,0f7h,0f8h,004h,001h,0f7h,000h,01ch,001h	; 7146  .w..............
	defb 0f7h,008h,008h,001h,0ffh,0f8h,014h,001h,0ffh,008h,018h,001h,007h,0f8h,00ch,001h	; 7156  ................
	defb 007h,000h,020h,001h,007h,008h,010h,001h,008h,0f7h,0f8h,004h,001h,0f7h,008h,01ch	; 7166  .. .............
	defb 001h,0f7h,018h,008h,001h,0ffh,0f8h,014h,001h,0ffh,018h,018h,001h,007h,0f8h,00ch	; 7176  ................
	defb 001h,007h,008h,020h,001h,007h,018h,010h,001h,008h,0f7h,0f8h,004h,001h,0f7h,000h	; 7186  ... ............
	defb 01ch,001h,0f7h,008h,008h,001h,007h,0f8h,014h,001h,007h,008h,018h,001h,017h,0f8h	; 7196  ................
	defb 00ch,001h,017h,000h,020h,001h,017h,008h,010h,001h,008h,0f7h,0f8h,004h,001h,0f7h	; 71a6  .... ...........
	defb 008h,01ch,001h,0f7h,018h,008h,001h,007h,0f8h,014h,001h,007h,018h,018h,001h,017h	; 71b6  ................
	defb 0f8h,00ch,001h,017h,008h,020h,001h,017h,018h,010h,001h,008h,0f0h,0f0h,000h,004h	; 71c6  ..... ..........
	defb 0f0h,0f0h,008h,041h,0f0h,000h,004h,004h,0f0h,000h,00ch,041h,000h,0f0h,010h,004h	; 71d6  ...A.......A....
	defb 000h,0f0h,018h,041h,000h,000h,014h,004h,000h,000h,01ch,041h,008h,0f0h,0f0h,020h	; 71e6  ...A.......A...
	defb 004h,0f0h,0f0h,028h,041h,0f0h,000h,024h,004h,0f0h,000h,02ch,041h,000h,0f0h,030h	; 71f6  ...(A..$...,A..0
	defb 004h,000h,0f0h,038h,041h,000h,000h,034h,004h,000h,000h,03ch,041h,008h,0f0h,0f0h	; 7206  ...8A..4...<A...
	defb 040h,004h,0f0h,0f0h,048h,041h,0f0h,000h,044h,004h,0f0h,000h,04ch,041h,000h,0f0h	; 7216  @...HA..D...LA..
	defb 050h,004h,000h,0f0h,058h,041h,000h,000h,054h,004h,000h,000h,05ch,041h,008h,0f0h	; 7226  P...XA..T...\A..
	defb 0f0h,060h,004h,0f0h,0f0h,068h,041h,0f0h,000h,064h,004h,0f0h,000h,06ch,041h,000h	; 7236  .`...hA..d...lA.
	defb 0f0h,070h,004h,000h,0f0h,078h,041h,000h,000h,074h,004h,000h,000h,07ch,041h,002h	; 7246  .p...xA..t...|A.
	defb 0f8h,0f8h,000h,005h,0f8h,0f8h,004h,001h,002h,0f8h,0f8h,008h,001h,0f8h,0f8h,00ch	; 7256  ................
	defb 044h,001h,0f8h,0f8h,010h,004h,001h,0f8h,0f8h,014h,004h,003h,0f8h,0f8h,088h,001h	; 7266  D...............
	defb 0f8h,0f8h,08ch,008h,0f8h,0f8h,090h,006h,003h,0f8h,0f8h,094h,001h,0f8h,0f8h,098h	; 7276  ................
	defb 008h,0f8h,0f8h,09ch,006h,003h,0f8h,0f8h,0a0h,001h,0f8h,0f8h,0a4h,008h,0f8h,0f8h	; 7286  ................
	defb 0a8h,006h,001h,000h,0f8h,020h,003h,002h,000h,0f8h,008h,003h,000h,0f8h,014h,005h	; 7296  ..... ..........
	defb 002h,000h,0f8h,020h,003h,010h,0f8h,024h,003h,004h,000h,0f8h,008h,003h,000h,0f8h	; 72a6  ... ...$........
	defb 014h,005h,010h,0f8h,00ch,003h,010h,0f8h,018h,005h,003h,000h,0f8h,020h,003h,010h	; 72b6  ............. ..
	defb 0f8h,024h,003h,020h,0f8h,028h,003h,006h,000h,0f8h,008h,003h,000h,0f8h,014h,005h	; 72c6  .$. .(..........
	defb 010h,0f8h,00ch,003h,010h,0f8h,018h,005h,020h,0f8h,010h,003h,020h,0f8h,01ch,005h	; 72d6  ........ ... ...
	defb 004h,000h,0f8h,024h,003h,010h,0f8h,028h,003h,020h,0f8h,020h,003h,030h,0f8h,024h	; 72e6  ...$...(. . .0.$
	defb 003h,008h,000h,0f8h,00ch,003h,000h,0f8h,018h,005h,010h,0f8h,010h,003h,010h,0f8h	; 72f6  ................
	defb 01ch,005h,020h,0f8h,008h,003h,020h,0f8h,014h,005h,030h,0f8h,00ch,003h,030h,0f8h	; 7306  .. ... ...0...0.
	defb 018h,005h,005h,000h,0f8h,028h,003h,010h,0f8h,020h,003h,020h,0f8h,024h,003h,030h	; 7316  .....(... . .$.0
	defb 0f8h,028h,003h,040h,0f8h,020h,003h,00ah,000h,0f8h,010h,003h,000h,0f8h,01ch,005h	; 7326  .(.@. ..........
	defb 010h,0f8h,008h,003h,010h,0f8h,014h,005h,020h,0f8h,00ch,003h,020h,0f8h,018h,005h	; 7336  ........ ... ...
	defb 030h,0f8h,010h,003h,030h,0f8h,01ch,005h,040h,0f8h,008h,003h,040h,0f8h,014h,005h	; 7346  0...0...@...@...
	defb 005h,010h,0f8h,028h,003h,020h,0f8h,020h,003h,030h,0f8h,024h,003h,040h,0f8h,028h	; 7356  ...(. . .0.$.@.(
	defb 003h,050h,0f8h,020h,003h,00ah,010h,0f8h,010h,003h,010h,0f8h,01ch,005h,020h,0f8h	; 7366  .P. .......... .
	defb 008h,003h,020h,0f8h,014h,005h,030h,0f8h,00ch,003h,030h,0f8h,018h,005h,040h,0f8h	; 7376  .. ...0...0...@.
	defb 010h,003h,040h,0f8h,01ch,005h,050h,0f8h,008h,003h,050h,0f8h,014h,005h,002h,0f8h	; 7386  ..@...P...P.....
	defb 0f8h,030h,005h,0f8h,0f8h,034h,009h,002h,0f8h,0f8h,038h,005h,0f8h,0f8h,03ch,009h	; 7396  .0...4....8...<.
	defb 002h,0f8h,0f8h,040h,005h,0f8h,0f8h,044h,009h,002h,0f8h,0f8h,048h,005h,0f8h,0f8h	; 73a6  ...@...D....H...
	defb 04ch,009h,002h,0f8h,0f8h,050h,005h,0f8h,0f8h,054h,009h,002h,000h,000h,000h,000h	; 73b6  L....P...T......
	defb 000h,000h,000h,000h,002h,0f8h,0f8h,0ach,001h,0f8h,0f8h,0b0h,003h,002h,0f8h,0f8h	; 73c6  ................
	defb 0b4h,001h,0f8h,0f8h,0b8h,003h,002h,0f8h,0f8h,0bch,001h,0f8h,0f8h,0c0h,003h,002h	; 73d6  ................
	defb 0f8h,0f8h,0c4h,001h,0f8h,0f8h,0c8h,003h,002h,0f8h,0f8h,0cch,001h,0f8h,0f8h,0d0h	; 73e6  ................
	defb 003h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0f8h,0f8h,060h,005h,001h	; 73f6  .............`..
	defb 0f8h,0f8h,064h,001h,001h,0f8h,0f8h,068h,001h,001h,0f8h,0f8h,06ch,004h,001h,0f8h	; 7406  ..d....h....l...
	defb 0f8h,070h,004h,001h,0f8h,0f8h,074h,004h,003h,0e8h,0f8h,038h,003h,0f8h,0f8h,030h	; 7416  .p....t....8...0
	defb 003h,0f8h,0f8h,034h,001h,003h,0e8h,0f8h,044h,005h,0f8h,0f8h,03ch,005h,0f8h,0f8h	; 7426  ...4....D...<...
	defb 040h,001h,001h,0f8h,0f8h,048h,000h,001h,0f8h,0f8h,04ch,005h,001h,0f8h,0f8h,050h	; 7436  @....H....L....P
	defb 000h,001h,0f8h,0f8h,054h,000h,001h,0f8h,0f8h,058h,000h,004h,0e8h,0f8h,03ch,005h	; 7446  ....T....X....<.
	defb 0f8h,0f0h,030h,005h,0f8h,0f8h,034h,001h,0f8h,000h,038h,005h,002h,0f8h,0f8h,040h	; 7456  ..0...4...8....@
	defb 005h,0f8h,0f8h,044h,009h,004h,0e8h,0f8h,03ch,005h,0f8h,0f0h,048h,005h,0f8h,0f8h	; 7466  ...D....<...H...
	defb 04ch,001h,0f8h,000h,050h,005h,001h,0f8h,0f8h,054h,005h,001h,0f8h,0f8h,058h,005h	; 7476  L...P....T....X.
	defb 001h,0f8h,0f8h,05ch,000h,001h,0f8h,0f8h,05ch,000h,003h,0e8h,0f8h,038h,005h,0f8h	; 7486  ...\....\....8..
	defb 0f0h,030h,005h,0f8h,000h,034h,005h,004h,0e8h,0f8h,048h,005h,0f8h,0f0h,03ch,005h	; 7496  .0...4....H...<.
	defb 0f8h,0f8h,044h,001h,0f8h,000h,040h,005h,003h,0e8h,0f8h,050h,005h,0f8h,0f0h,04ch	; 74a6  ..D...@....P...L
	defb 005h,0f8h,000h,054h,005h,002h,0f8h,0f0h,058h,005h,0f8h,000h,05ch,005h,001h,0f8h	; 74b6  ...T....X...\...
	defb 0f8h,05ch,000h,001h,0f8h,0f8h,05ch,000h,001h,0f8h,0f8h,000h,004h,004h,0f0h,0f0h	; 74c6  .\....\.........
	defb 004h,004h,0f0h,000h,008h,004h,000h,0f0h,00ch,004h,000h,000h,010h,004h,003h,0f0h	; 74d6  ................
	defb 0f0h,014h,004h,0f0h,000h,018h,004h,000h,0f8h,01ch,004h,002h,0f8h,0f8h,030h,001h	; 74e6  ..............0.
	defb 0f8h,0f8h,034h,044h,002h,0f8h,0f8h,038h,001h,0f8h,0f8h,03ch,044h,002h,0f8h,0f8h	; 74f6  ..4D...8...<D...
	defb 040h,001h,0f8h,0f8h,044h,044h,002h,0f8h,0f8h,048h,001h,0f8h,0f8h,04ch,044h,002h	; 7506  @...DD...H...LD.
	defb 0f8h,0f8h,050h,001h,0f8h,0f8h,054h,044h,002h,0f8h,0f8h,058h,001h,0f8h,0f8h,05ch	; 7516  ..P...TD...X...\
	defb 044h,002h,0f8h,0f8h,030h,003h,0f8h,0f8h,034h,001h,002h,0f8h,0f8h,038h,003h,0f8h	; 7526  D...0...4....8..
	defb 0f8h,03ch,001h,002h,0f8h,0f8h,040h,003h,0f8h,0f8h,044h,001h,002h,0f8h,0f8h,048h	; 7536  .<....@...D....H
	defb 003h,0f8h,0f8h,04ch,001h,002h,0f8h,0f8h,050h,003h,0f8h,0f8h,054h,001h,002h,0f8h	; 7546  ...L....P...T...
	defb 0f8h,058h,003h,0f8h,0f8h,05ch,001h,002h,0f8h,0f8h,0b4h,002h,0f8h,0f8h,0b8h,041h	; 7556  .X...\.........A
	defb 002h,0f8h,0f8h,0b4h,002h,0f8h,0f8h,0b8h,041h,002h,0f8h,0f8h,0bch,002h,0f8h,0f8h	; 7566  ........A.......
	defb 0c0h,041h,002h,0f8h,0f8h,0c4h,002h,0f8h,0f8h,0c8h,041h,002h,0f8h,0f8h,0cch,002h	; 7576  .A........A.....
	defb 0f8h,0f8h,0d0h,041h,002h,0f8h,0f8h,0ach,004h,0f8h,0f8h,0b0h,041h,002h,0f8h,0f8h	; 7586  ...A........A...
	defb 0b4h,004h,0f8h,0f8h,0b8h,041h,002h,0f8h,0f8h,0bch,004h,0f8h,0f8h,0c0h,041h,002h	; 7596  .....A........A.
	defb 0f8h,0f8h,0c4h,004h,0f8h,0f8h,0c8h,041h,002h,0f8h,0f8h,0cch,004h,0f8h,0f8h,0d0h	; 75a6  .......A........
	defb 041h,002h,0f8h,0f8h,0ach,005h,0f8h,0f8h,0b0h,009h,002h,0f8h,0f8h,0b4h,005h,0f8h	; 75b6  A...............
	defb 0f8h,0b8h,009h,002h,0f8h,0f8h,0bch,005h,0f8h,0f8h,0c0h,009h,002h,0f8h,0f8h,0c4h	; 75c6  ................
	defb 005h,0f8h,0f8h,0c8h,009h,002h,0f8h,0f8h,0cch,005h,0f8h,0f8h,0d0h,009h,001h,0f8h	; 75d6  ................
	defb 0f8h,0ach,005h,002h,0f8h,0f8h,0b0h,005h,0f8h,0f8h,0b4h,001h,001h,0f8h,0f8h,0b8h	; 75e6  ................
	defb 005h,001h,0f8h,0f8h,0b8h,000h,001h,0f8h,0f8h,0bch,005h,002h,0f8h,0f8h,0c0h,005h	; 75f6  ................
	defb 0f8h,0f8h,0c4h,001h,001h,0f8h,0f8h,0c8h,005h,001h,0f8h,0f8h,0cch,005h,001h,0f8h	; 7606  ................
	defb 0f8h,0d0h,005h,001h,0f8h,0f8h,0d0h,000h,001h,0f8h,0f8h,0d0h,000h,001h,0f8h,0f8h	; 7616  ................
	defb 0e8h,001h,003h,0f8h,0f0h,0ech,005h,0f8h,0f8h,0e8h,001h,0f8h,000h,0f0h,005h,002h	; 7626  ................
	defb 0f8h,0f0h,0ech,005h,0f8h,000h,0f0h,005h,002h,0f8h,0f0h,0f4h,005h,0f8h,000h,0f8h	; 7636  ................
	defb 005h,005h,0f8h,0b8h,0e4h,008h,0f8h,0d8h,0d4h,008h,0f8h,0f8h,0e0h,008h,0f8h,018h	; 7646  ................
	defb 0d8h,008h,0f8h,038h,0dch,008h,005h,0f8h,0b8h,0d4h,008h,0f8h,0d8h,0d8h,008h,0f8h	; 7656  ...8............
	defb 0f8h,0e4h,008h,0f8h,018h,0dch,008h,0f8h,038h,0e0h,008h,005h,0f8h,0b8h,0d8h,008h	; 7666  ........8.......
	defb 0f8h,0d8h,0dch,008h,0f8h,0f8h,0d4h,008h,0f8h,018h,0e0h,008h,0f8h,038h,0e4h,008h	; 7676  .............8..
	defb 005h,0f8h,0b8h,0dch,008h,0f8h,0d8h,0e0h,008h,0f8h,0f8h,0d8h,008h,0f8h,018h,0e4h	; 7686  ................
	defb 008h,0f8h,038h,0d4h,008h,005h,0f8h,0b8h,0e0h,008h,0f8h,0d8h,0e4h,008h,0f8h,0f8h	; 7696  ..8.............
	defb 0dch,008h,0f8h,018h,0d4h,008h,0f8h,038h,0d8h,008h,002h,0f8h,0f8h,000h,001h,0f8h	; 76a6  .......8........
	defb 0f8h,004h,005h,004h,0f8h,0e8h,008h,005h,0f8h,0f8h,00ch,001h,0f8h,0f8h,010h,005h	; 76b6  ................
	defb 0f8h,008h,014h,005h,002h,0f8h,0f8h,018h,001h,0f8h,0f8h,01ch,005h,002h,0f8h,0f8h	; 76c6  ................
	defb 030h,001h,0f8h,0f8h,034h,005h,002h,0f8h,0f8h,038h,001h,0f8h,0f8h,03ch,005h,002h	; 76d6  0...4....8...<..
	defb 0f8h,0f8h,040h,001h,0f8h,0f8h,044h,005h,002h,0f8h,0f8h,048h,001h,0f8h,0f8h,04ch	; 76e6  ..@...D....H...L
	defb 005h,002h,0f8h,0f8h,050h,005h,0f8h,0f8h,054h,009h,002h,0f8h,0f8h,058h,005h,0f8h	; 76f6  ....P...T....X..
	defb 0f8h,05ch,009h,002h,0f8h,0f8h,030h,001h,0f8h,0f8h,034h,043h,002h,0f8h,0f8h,038h	; 7706  .\....0...4C...8
	defb 001h,0f8h,0f8h,03ch,045h,002h,0f8h,0f8h,040h,003h,0f8h,0f8h,044h,046h,002h,0f8h	; 7716  ...<E...@...DF..
	defb 0f8h,048h,005h,0f8h,0f8h,04ch,049h,002h,0f8h,0f8h,050h,003h,0f8h,0f8h,054h,046h	; 7726  .H...LI...P...TF
	defb 002h,0f8h,0f8h,058h,003h,0f8h,0f8h,05ch,046h,002h,0f8h,0f8h,030h,001h,0f8h,0f8h	; 7736  ...X...\F...0...
	defb 034h,043h,002h,0f8h,0f8h,038h,001h,0f8h,0f8h,03ch,043h,002h,0f8h,0f8h,040h,001h	; 7746  4C...8...<C...@.
	defb 0f8h,0f8h,044h,043h,002h,0f8h,0f8h,048h,001h,0f8h,0f8h,04ch,043h,002h,0f8h,0f8h	; 7756  ..DC...H...LC...
	defb 050h,003h,0f8h,0f8h,054h,046h,002h,0f8h,0f8h,058h,003h,0f8h,0f8h,05ch,046h,002h	; 7766  P...TF...X...\F.
	defb 0f8h,0f8h,030h,001h,0f8h,0f8h,034h,008h,002h,0f8h,0f8h,038h,001h,0f8h,0f8h,03ch	; 7776  ..0...4....8...<
	defb 008h,002h,0f8h,0f8h,040h,001h,0f8h,0f8h,044h,008h,002h,0f8h,0f8h,048h,001h,0f8h	; 7786  ....@...D....H..
	defb 0f8h,04ch,008h,002h,0f8h,0f8h,050h,008h,0f8h,0f8h,054h,006h,002h,0f8h,0f8h,058h	; 7796  .L....P...T....X
	defb 008h,0f8h,0f8h,05ch,006h,0cdh,0cah,077h,0c9h,0cdh,0bfh,077h,0cdh,0dbh,06fh,021h	; 77a6  ...\...w...w..o!
	defb 000h,000h,022h,001h,0c3h,022h,003h,0c3h,0c9h,0afh,032h,0feh,0c2h,018h,005h,03eh	; 77b6  ..".."....2....>
	defb 001h,032h,0feh,0c2h,03eh,00ah,0cdh,0a6h,005h,02eh,066h,026h,000h,03eh,006h,0cdh	; 77c6  .2..>.....f&.>..
	defb 099h,06eh,0cdh,0dfh,077h,0cdh,01eh,078h,0c9h,03ah,000h,0c8h,0a7h,0c8h,021h,00eh	; 77d6  .n..w..x.:....!.
	defb 0c8h,03ah,01dh,0c8h,0b6h,077h,023h,03ah,01eh,0c8h,0b6h,077h,03ah,001h,0c8h,0feh	; 77e6  .:...w#:...w:...
	defb 012h,03eh,004h,028h,005h,0cdh,043h,094h,0e6h,003h,032h,0f1h,0c2h,006h,010h,0c5h	; 77f6  .>.(..C...2.....
	defb 0cdh,05dh,078h,03eh,080h,0a6h,0e5h,0d9h,0e1h,0d9h,021h,00eh,0c8h,0ddh,021h,000h	; 7806  .]x>......!...!.
	defb 0c8h,0c4h,0c8h,078h,0c1h,010h,0e8h,0c9h,03ah,040h,0cah,0a7h,0c8h,021h,04eh,0cah	; 7816  ...x....:@...!N.
	defb 03ah,05dh,0cah,0b6h,077h,023h,03ah,05eh,0cah,0b6h,077h,03ah,041h,0cah,0feh,012h	; 7826  :]..w#:^..w:A...
	defb 03eh,005h,028h,005h,0cdh,043h,094h,0e6h,003h,032h,0f1h,0c2h,006h,010h,0c5h,0cdh	; 7836  >.(..C...2......
	defb 065h,078h,03eh,080h,0a6h,0e5h,0d9h,0e1h,0d9h,021h,04eh,0cah,0ddh,021h,040h,0cah	; 7846  ex>......!N..!@.
	defb 0c4h,0c8h,078h,0c1h,010h,0e8h,0c9h,0cdh,078h,078h,011h,05ch,0c8h,018h,006h,0cdh	; 7856  ..x.....xx.\....
	defb 078h,078h,011h,09ch,0cah,03eh,010h,090h,06fh,026h,000h,029h,029h,029h,029h,029h	; 7866  xx...>..o&.)))))
	defb 019h,0c9h,03ah,0f1h,0c2h,0feh,005h,038h,001h,0afh,06fh,026h,000h,029h,029h,029h	; 7876  ..:....8..o&.)))
	defb 011h,0a0h,078h,019h,005h,0cbh,038h,0f5h,048h,006h,000h,009h,046h,0f1h,078h,030h	; 7886  ..x...8.H...F.x0
	defb 004h,01fh,01fh,01fh,01fh,0e6h,00fh,03ch,047h,0c9h,070h,01eh,0c2h,0a4h,083h,0f9h	; 7896  .......<G.p.....
	defb 0b5h,0d6h,0f2h,0c7h,030h,0d6h,0b1h,085h,0aeh,049h,0b4h,0d2h,0a0h,0c3h,0e5h,091h	; 78a6  ....0....I......
	defb 07fh,086h,093h,05eh,0bfh,06ch,07ah,002h,048h,01dh,093h,05eh,0bfh,06ch,07ah,002h	; 78b6  ...^.lz.H..^.lz.
	defb 048h,01dh,0d9h,07eh,0d9h,0e6h,007h,03dh,032h,0fah,0c2h,0c5h,0e5h,0d9h,0e5h,0d9h	; 78c6  H..~...=2.......
	defb 0e1h,0cbh,05eh,0e1h,020h,009h,0cdh,051h,07ah,0b6h,077h,023h,079h,0b6h,077h,0ddh	; 78d6  ..^. ..Qz.w#y.w.
	defb 0e5h,03ah,0fah,0c2h,0b7h,03eh,07bh,020h,002h,03eh,0a8h,0cdh,057h,002h,0ddh,0e1h	; 78e6  .:...>{ .>..W...
	defb 0c1h,03eh,011h,090h,047h,0c5h,0cdh,053h,079h,0c1h,0d8h,078h,0cdh,0b3h,07ah,0dah	; 78f6  .>..G..Sy..x..z.
	defb 034h,07ah,0cdh,0a3h,06fh,0ebh,03ah,0fah,0c2h,0b7h,0cah,05ch,07ah,006h,004h,0d5h	; 7906  4z..o.:....\z...
	defb 0c5h,078h,0feh,003h,03eh,001h,020h,002h,03eh,081h,032h,0a8h,0c2h,03eh,00dh,090h	; 7916  .x..>. .>.2..>..
	defb 00eh,004h,0cdh,0dah,06eh,0cdh,0e1h,04fh,03eh,001h,0cdh,0d6h,04fh,0cdh,0e1h,04fh	; 7926  ....n..O>...O..O
	defb 0cdh,0e1h,04fh,0cdh,0e1h,04fh,03eh,0e0h,032h,010h,0d6h,032h,014h,0d6h,0c1h,0d1h	; 7936  ..O..O>.2..2....
	defb 010h,0cdh,03eh,0e0h,032h,010h,0d6h,032h,014h,0d6h,0c3h,0e1h,04fh,0cdh,08eh,079h	; 7946  ..>.2..2....O..y
	defb 0dah,08bh,079h,03ah,0feh,0c2h,0b7h,078h,0cah,09dh,04bh,0edh,05bh,0ffh,0c2h,07bh	; 7956  ..y:...x..K.[..{
	defb 0ddh,066h,006h,0ddh,06eh,008h,0cdh,07fh,079h,05fh,07ah,0ddh,066h,007h,0ddh,06eh	; 7966  .f..n...y_z.f..n
	defb 009h,0cdh,07fh,079h,057h,078h,0c3h,078h,04ch,094h,030h,001h,0afh,0b7h,0cbh,015h	; 7976  ...yWx.xL.0.....
	defb 02dh,0bdh,0d8h,07dh,0c9h,0c3h,065h,079h,0c5h,0e5h,0cdh,096h,079h,0e1h,0c1h,0c9h	; 7986  -..}..ey....y...
	defb 0ddh,0e5h,0e1h,03eh,0c8h,0bch,03eh,001h,028h,001h,03ch,04fh,0d9h,006h,000h,0d9h	; 7996  ...>..>.(.<O....
	defb 021h,001h,0c3h,0beh,0cch,0bch,079h,079h,021h,003h,0c3h,0beh,0cch,0deh,079h,0d9h	; 79a6  !.....yy!.....y.
	defb 078h,0d9h,0b7h,0c8h,037h,0c9h,023h,078h,0beh,0c0h,03ah,0b0h,0c7h,0feh,00fh,0f5h	; 79b6  x...7.#x..:.....
	defb 0d9h,0c5h,0d9h,0cdh,000h,07ah,0d9h,0c1h,0d9h,021h,000h,000h,022h,001h,0c3h,0f1h	; 79c6  .....z...!.."...
	defb 0d9h,004h,0d9h,0edh,05bh,0beh,0c7h,0c9h,023h,078h,0beh,0c0h,03ah,0d0h,0c7h,0feh	; 79d6  ....[...#x..:...
	defb 00fh,0f5h,0d9h,0c5h,0d9h,0cdh,013h,07ah,0d9h,0c1h,0d9h,021h,000h,000h,022h,003h	; 79e6  .......z...!..".
	defb 0c3h,0f1h,0d9h,004h,0d9h,0edh,05bh,0deh,0c7h,0c9h,03ah,003h,0c3h,0b7h,028h,020h	; 79f6  ......[...:...(
	defb 03eh,001h,032h,0c0h,0c7h,0cdh,026h,07ah,0afh,032h,0c0h,0c7h,0c9h,03ah,001h,0c3h	; 7a06  >.2...&z.2...:..
	defb 0b7h,028h,00dh,03eh,001h,032h,0a0h,0c7h,0cdh,026h,07ah,0afh,032h,0a0h,0c7h,0c9h	; 7a16  .(.>.2...&z.2...
	defb 0c5h,0ddh,0e5h,0fdh,0e5h,0cdh,0dbh,06fh,0fdh,0e1h,0ddh,0e1h,0c1h,0c9h,006h,004h	; 7a26  .......o........
	defb 0c5h,078h,0feh,003h,03eh,001h,020h,002h,03eh,081h,032h,0a8h,0c2h,0cdh,0e1h,04fh	; 7a36  .x..>. .>.2....O
	defb 03eh,004h,0cdh,0a6h,005h,0c1h,010h,0e8h,0c3h,0e1h,04fh,00eh,080h,0afh,005h,0c8h	; 7a46  >.........O.....
	defb 0cbh,039h,01fh,010h,0fbh,0c9h,0d5h,02eh,05eh,026h,000h,03eh,008h,0cdh,099h,06eh	; 7a56  .9......^&.>...n
	defb 0d1h,006h,003h,0c5h,0d5h,00eh,000h,03eh,047h,090h,0cdh,0dah,06eh,03eh,001h,0cdh	; 7a66  .......>G...n>..
	defb 0d6h,04fh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,03eh,0e0h	; 7a76  .O..O..O..O..O>.
	defb 032h,000h,0d6h,032h,004h,0d6h,032h,008h,0d6h,032h,00ch,0d6h,0d1h,0c1h,010h,0d3h	; 7a86  2..2..2..2......
	defb 03eh,0e0h,032h,000h,0d6h,032h,004h,0d6h,032h,008h,0d6h,032h,00ch,0d6h,03eh,001h	; 7a96  >.2..2..2..2..>.
	defb 0cdh,0d6h,04fh,02eh,066h,026h,000h,03eh,006h,0cdh,099h,06eh,0c9h,047h,0e5h,0c5h	; 7aa6  ..O.f&.>...n.G..
	defb 0cdh,02dh,049h,0c1h,0e1h,0feh,002h,028h,005h,0ddh,0a6h,00dh,028h,030h,0e5h,0c5h	; 7ab6  .-I....(....(0..
	defb 07ch,0ddh,096h,007h,0cbh,03fh,067h,07dh,0ddh,096h,006h,0cbh,03fh,06fh,07ch,0f5h	; 7ac6  |....?g}....?o|.
	defb 0ddh,066h,009h,0cdh,03ah,00ah,0f1h,0cdh,0f5h,009h,0e5h,0cdh,01bh,049h,0d1h,0c1h	; 7ad6  .f..:........I..
	defb 019h,07eh,0a7h,028h,007h,0b8h,028h,004h,0cdh,0f6h,07ah,03fh,0e1h,0c9h,0a7h,0c9h	; 7ae6  .~.(..(...z?....
	defb 0feh,009h,0ddh,046h,00eh,038h,005h,0ddh,046h,00fh,0d6h,008h,04fh,078h,041h,007h	; 7af6  ...F.8..F...OxA.
	defb 00fh,010h,0fdh,01fh,0c9h,0ddh,021h,000h,0c8h,0cdh,0c9h,0a5h,038h,017h,021h,01ch	; 7b06  ......!.....8.!.
	defb 0c8h,0cbh,07eh,028h,010h,0cbh,0beh,0ddh,021h,000h,0c8h,02ah,002h,0c8h,0edh,05bh	; 7b16  ..~(....!..*...[
	defb 008h,0c8h,0cdh,046h,07bh,0ddh,021h,040h,0cah,0cdh,0c9h,0a5h,0d8h,021h,05ch,0cah	; 7b26  ...F{.!@.....!\.
	defb 0cbh,07eh,0c8h,0cbh,0beh,0ddh,021h,040h,0cah,02ah,042h,0cah,0edh,05bh,048h,0cah	; 7b36  .~....!@.*B..[H.
	defb 0cdh,0c9h,07ch,0e5h,0d5h,02eh,06ch,026h,000h,03eh,020h,0cdh,099h,06eh,0d1h,0e1h	; 7b46  ..|...l&.> ..n..
	defb 07dh,083h,06fh,02dh,07ch,082h,067h,025h,0cdh,0a3h,06fh,0ebh,018h,01dh,03eh,0e0h	; 7b56  }.o-|.g%..o...>.
	defb 032h,000h,0d6h,032h,004h,0d6h,032h,008h,0d6h,032h,00ch,0d6h,032h,010h,0d6h,032h	; 7b66  2..2..2..2..2..2
	defb 014h,0d6h,032h,018h,0d6h,032h,01ch,0d6h,0c3h,0e1h,04fh,0cdh,0fah,07bh,03eh,002h	; 7b76  ..2..2....O..{>.
	defb 0b8h,038h,002h,078h,03dh,032h,0d5h,0c2h,0cdh,015h,07ch,0dah,044h,07ch,0e5h,0d5h	; 7b86  .8.x=2....|.D|..
	defb 0c5h,0afh,032h,0d4h,0c2h,00eh,000h,0c5h,07eh,0d5h,0e5h,0feh,004h,030h,035h,03ah	; 7b96  ..2.....~....05:
	defb 0d5h,0c2h,0b9h,03eh,001h,020h,002h,03eh,081h,032h,0a8h,0c2h,005h,0cch,030h,07ch	; 7ba6  ...>. .>.2....0|
	defb 07eh,023h,04eh,023h,046h,0f5h,07ah,080h,057h,07bh,081h,05fh,0f1h,047h,03eh,004h	; 7bb6  ~#N#F.z.W{._.G>.
	defb 090h,047h,021h,0d4h,0c2h,07eh,034h,0feh,002h,030h,009h,0a7h,04fh,028h,002h,00eh	; 7bc6  .G!..~4..0..O(..
	defb 012h,0cdh,074h,07ch,0e1h,0d1h,034h,023h,023h,023h,0c1h,00ch,010h,0b9h,0cdh,0e1h	; 7bd6  ..t|..4###......
	defb 04fh,03eh,001h,0cdh,0d6h,04fh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,0c1h	; 7be6  O>...O..O..O..O.
	defb 0d1h,0e1h,018h,094h,0d5h,0cdh,038h,049h,0cdh,003h,07dh,046h,0c5h,023h,078h,087h	; 7bf6  ......8I..}F.#x.
	defb 080h,04fh,006h,000h,011h,0d6h,0c2h,0edh,0b0h,0c1h,021h,0d6h,0c2h,0d1h,0c9h,0e5h	; 7c06  .O........!.....
	defb 0d5h,0c5h,07eh,0cbh,07fh,020h,00eh,0feh,004h,038h,00ah,023h,023h,023h,010h,0f2h	; 7c16  ..~.. ...8.###..
	defb 0c1h,0d1h,0e1h,037h,0c9h,0c1h,0d1h,0e1h,0a7h,0c9h,07eh,0a7h,0c0h,03eh,081h,032h	; 7c26  ...7......~..>.2
	defb 0a8h,0c2h,0d5h,0e5h,0ddh,0e5h,0cdh,072h,05ah,0ddh,0e1h,0e1h,0d1h,0c9h,03eh,0e0h	; 7c36  .......rZ.....>.
	defb 006h,008h,021h,000h,0d6h,0cdh,06ch,07ch,006h,008h,021h,048h,0d6h,0cdh,06ch,07ch	; 7c46  ..!...l|..!H..l|
	defb 03ah,0ffh,0c7h,0b7h,028h,00bh,0cdh,070h,067h,03eh,010h,032h,0fdh,0c7h,0cdh,0c2h	; 7c56  :...(..pg>.2....
	defb 067h,03eh,001h,0c3h,0d6h,04fh,077h,023h,023h,023h,023h,010h,0f9h,0c9h,018h,033h	; 7c66  g>...Ow####....3
	defb 006h,004h,00eh,000h,0c5h,0d5h,078h,0feh,003h,020h,00ch,0cdh,0d8h,045h,03eh,07fh	; 7c76  ......x.. ...E>.
	defb 038h,002h,03eh,07bh,0cdh,057h,002h,03eh,009h,090h,0cdh,0dah,06eh,0cdh,0e1h,04fh	; 7c86  8.>{.W.>....n..O
	defb 03eh,001h,0cdh,0d6h,04fh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,0cdh,0e1h,04fh,0d1h,0c1h	; 7c96  >...O..O..O..O..
	defb 010h,0d2h,0c9h,0c5h,0d5h,078h,0feh,003h,020h,010h,0ddh,0e5h,0cdh,0d8h,045h,0ddh	; 7ca6  .....x.. .....E.
	defb 0e1h,03eh,07fh,038h,002h,03eh,07bh,0cdh,057h,002h,03eh,009h,090h,0cdh,0dah,06eh	; 7cb6  .>.8.>{.W.>....n
	defb 0d1h,0c1h,0c9h,0e5h,0d5h,0c5h,0ddh,07eh,001h,021h,0fah,07ch,001h,003h,000h,0edh	; 7cc6  .......~.!.|....
	defb 0b1h,0cdh,0ech,07ch,0ddh,07eh,00eh,0b2h,0ddh,077h,00eh,0ddh,07eh,00fh,0b3h,0ddh	; 7cd6  ...|.~...w..~...
	defb 077h,00fh,0c1h,0d1h,0e1h,0c9h,011h,0ffh,0ffh,0c0h,02bh,001h,003h,000h,009h,056h	; 7ce6  w.........+....V
	defb 003h,009h,05eh,0c9h,012h,042h,043h,0ffh,0efh,0efh,0efh,0ffh,0ffh,0feh,011h,038h	; 7cf6  ..^..BC........8
	defb 001h,0afh,0feh,002h,020h,009h,0edh,05fh,01fh,03eh,002h,038h,002h,03eh,00eh,021h	; 7d06  .... .._.>.8.>.!
	defb 01bh,07dh,0c3h,010h,00ah,03dh,07dh,044h,07dh,04eh,07dh,05bh,07dh,068h,07dh,075h	; 7d16  .}...=}D}N}[}h}u
	defb 07dh,088h,07dh,098h,07dh,0a5h,07dh,0b2h,07dh,0c5h,07dh,0d8h,07dh,0ebh,07dh,0f8h	; 7d26  }.}.}.}.}.}.}.}.
	defb 07dh,002h,07eh,00fh,07eh,01ch,07eh,002h,000h,0fdh,002h,0fdh,002h,004h,003h,000h	; 7d36  }.~.~.~.........
	defb 003h,002h,0fdh,0f8h,008h,0f8h,000h,0fah,004h,000h,002h,001h,0feh,0fah,0fbh,0fah	; 7d46  ................
	defb 0feh,008h,0f7h,008h,0fah,004h,000h,0f9h,001h,0fch,0ffh,006h,0fah,0f0h,002h,0f6h	; 7d56  ................
	defb 0f6h,0f8h,004h,000h,0e0h,004h,0feh,0ech,008h,0f9h,0e7h,0ffh,0f6h,0f0h,0fch,006h	; 7d66  ................
	defb 000h,0fdh,0feh,0fdh,008h,000h,0f9h,0f8h,008h,0f8h,00ch,0f4h,0f5h,00ah,00ch,0f3h	; 7d76  ................
	defb 0f6h,0f6h,005h,000h,0fah,001h,0fbh,007h,0f3h,0fbh,0ech,003h,0f7h,0f4h,0f4h,0f6h	; 7d86  ................
	defb 003h,00eh,004h,000h,0f2h,0fdh,0fch,0fah,007h,0f8h,007h,0fah,0f4h,00ch,004h,004h	; 7d96  ................
	defb 000h,009h,0f9h,0ffh,000h,0fbh,0fah,0f8h,001h,0f8h,0feh,0f1h,006h,000h,0fbh,0dbh	; 7da6  ................
	defb 0fdh,00eh,0cch,0fah,0fch,0c3h,0f9h,0f3h,0d2h,0f5h,002h,0d0h,0f3h,006h,0ddh,006h	; 7db6  ................
	defb 000h,0fah,026h,0fch,000h,030h,0f8h,0f4h,034h,0f7h,00eh,03ch,0f4h,008h,028h,0f0h	; 7dc6  ..&..0..4..<..(.
	defb 0feh,03ch,006h,000h,0fdh,0feh,0ffh,0f1h,0f2h,0fah,00ch,00dh,0f7h,00eh,0f4h,0f3h	; 7dd6  .<..............
	defb 0f0h,010h,0f2h,006h,002h,004h,000h,0f4h,004h,0fch,000h,0f9h,0f8h,008h,006h,0f4h	; 7de6  ................
	defb 010h,0fdh,003h,000h,000h,00ah,0fch,00eh,010h,0f8h,010h,004h,004h,000h,0feh,0feh	; 7df6  ................
	defb 0fbh,003h,006h,0f7h,0f6h,004h,0f5h,008h,0fbh,004h,000h,000h,002h,0fdh,0f4h,008h	; 7e06  ................
	defb 0f8h,0f9h,0ffh,0f5h,0f0h,0fch,008h,000h,008h,000h,0feh,018h,0e8h,0fbh,0fch,015h	; 7e16  ................
	defb 0f7h,014h,0fch,0f3h,0e2h,0fah,0f1h,0f4h,0ebh,0ech,0e8h,01ah,0e9h,010h,00ch,0ddh	; 7e26  ................
	defb 021h,000h,0c8h,0cdh,045h,07eh,03ah,066h,0c7h,0b7h,0c0h,0ddh,021h,040h,0cah,0ddh	; 7e36  !...E~:f....!@..
	defb 07eh,001h,0b7h,0c8h,0cdh,0c4h,07eh,0d8h,0cdh,075h,094h,0d3h,052h,0ddh,07eh,001h	; 7e46  ~.....~..u..R.~.
	defb 00eh,002h,0cdh,020h,083h,0d8h,07eh,0cdh,0a3h,095h,000h,0cdh,075h,094h,001h,051h	; 7e56  ... ..~.....u..Q
	defb 0cdh,075h,094h,032h,001h,0cdh,038h,094h,0cdh,075h,094h,084h,002h,0cdh,0afh,095h	; 7e66  .u.2..8..u......
	defb 004h,0feh,007h,0d4h,080h,07eh,0ddh,077h,017h,0c9h,0afh,0c9h,0cdh,045h,092h,0cdh	; 7e76  .....~.w.....E..
	defb 0c4h,07eh,0d8h,0cdh,075h,094h,0c3h,052h,0cdh,0afh,095h,003h,032h,067h,0c7h,0c9h	; 7e86  .~..u..R....2g..
	defb 03eh,001h,032h,018h,0c2h,0c9h,0cdh,045h,092h,0cdh,0c4h,07eh,0d8h,0cdh,075h,094h	; 7e96  >.2....E...~..u.
	defb 0c3h,052h,0cdh,0afh,095h,003h,032h,065h,0c7h,0c9h,0cdh,045h,092h,0cdh,0c4h,07eh	; 7ea6  .R....2e...E...~
	defb 0d8h,0cdh,075h,094h,0c3h,052h,0cdh,0afh,095h,003h,032h,066h,0c7h,0c9h,0ddh,07eh	; 7eb6  ..u..R....2f...~
	defb 001h,00eh,002h,0cdh,020h,083h,0d8h,07eh,0cdh,0a3h,095h,000h,03ah,080h,0ceh,0cdh	; 7ec6  .... ..~....:...
	defb 0a3h,095h,001h,0cdh,075h,094h,002h,011h,0b7h,0c9h,0cdh,0f4h,07eh,0cdh,04fh,050h	; 7ed6  ....u.......~.OP
	defb 0cdh,029h,07fh,03eh,080h,032h,0cbh,0c2h,032h,0bch,0c2h,0c3h,08dh,09ch,0d5h,0ddh	; 7ee6  .).>.2..2.......
	defb 021h,000h,0c8h,0ddh,046h,003h,0ddh,04eh,002h,0ddh,036h,000h,000h,0ddh,036h,001h	; 7ef6  !...F..N..6...6.
	defb 000h,0c5h,0ddh,0e5h,021h,01eh,0c2h,036h,0ffh,023h,077h,0cdh,027h,041h,0ddh,0e1h	; 7f06  ....!..6.#w.'A..
	defb 0c1h,0d1h,078h,082h,0ddh,077h,003h,0ddh,077h,007h,079h,083h,0ddh,077h,002h,0ddh	; 7f16  ..x..w..w.y..w..
	defb 077h,006h,0c9h,021h,000h,000h,001h,000h,040h,011h,0bfh,003h,019h,0cbh,0bch,0cbh	; 7f26  w..!....@.......
	defb 0b4h,0cdh,040h,07fh,00bh,078h,0b1h,020h,0f0h,0c9h,0e5h,0c5h,0d5h,029h,055h,05ch	; 7f36  ..@..x. .....)U\
	defb 062h,06bh,03ah,028h,0c0h,0eeh,001h,04fh,0eeh,001h,087h,087h,0b1h,001h,001h,002h	; 7f46  bk:(...O........
	defb 0cdh,00ch,00fh,0d1h,0c1h,0e1h,0c9h	; 7f56

; ======================================================================
; CODIGO 0x7f5d..0x7fa4  (71 bytes)
; ======================================================================


L_7F5D:
	push ix		;7f5d
	call L_7F65		;7f5f
	pop ix		;7f62
	ret			;7f64
L_7F65:
	ld a,c			;7f65
	cp 007h		;7f66
	jr z,L_7F83		;7f68
	ld a,(0c801h)		;7f6a
	ld ix,0c800h		;7f6d
	or a			;7f71
	call nz,L_7F83		;7f72
	ld a,(0c766h)		;7f75
	or a			;7f78
	ret nz			;7f79
	ld ix,0ca40h		;7f7a
	ld a,(0ca41h)		;7f7e
	or a			;7f81
	ret z			;7f82
L_7F83:
	push bc			;7f83
	call 08333h		;7f84   ; -> partida L_8333
	ld h,b			;7f87
	ld l,c			;7f88
	pop bc			;7f89
	ret c			;7f8a
	ld a,h			;7f8b
	or l			;7f8c
	scf			;7f8d
	ret z			;7f8e
L_7F8F:
	ld a,(hl)			;7f8f
	inc hl			;7f90
	cp 0ffh		;7f91
	ret z			;7f93
	cp c			;7f94
	ld e,(hl)			;7f95
	inc hl			;7f96
	ld d,(hl)			;7f97
	inc hl			;7f98
	push hl			;7f99
	push bc			;7f9a
	call z,L_7FA2		;7f9b
	pop bc			;7f9e
	pop hl			;7f9f
	jr L_7F8F		;7fa0
L_7FA2:
	ex de,hl			;7fa2
	jp (hl)			;7fa3

; ----------------------------------------------------------------------
; DATOS sin identificar  0x7fa4..0x8000  (92 bytes)
DATA_7FA4:
	defb 0fdh,0e5h,0ddh,07eh,001h,0ddh,0e5h,0fdh,0e1h,00eh,005h,0cdh,020h,083h,049h,0cdh	; 7fa4  ...~........ .I.
	defb 0bah,07fh,049h,0fdh,0e1h,0c9h,0e9h,00eh,000h,018h,002h,00eh,001h,03ah,0e4h,0d6h	; 7fb4  ..I..........:..
	defb 0b7h,0c8h,0cdh,0cah,07fh,0c9h,0c5h,0fdh,07eh,001h,00eh,004h,0cdh,020h,083h,0c1h	; 7fc4  ........~.... ..
	defb 0d8h,046h,078h,0e6h,00fh,0c8h,023h,05eh,023h,056h,023h,0c5h,0e5h,0cdh,0ebh,07fh	; 7fd4  .Fx...#^#V#.....
	defb 0e1h,0c1h,023h,023h,010h,0f1h,0c9h,0ebh,0e5h,0d5h,0ddh,0e5h,0e1h,0fdh,0e5h,0d1h	; 7fe4  ..##............
	defb 0b7h,0edh,052h,0cbh,03ch,0cbh,01dh,0cbh,03ch,0cbh,01dh,07dh	; 7ff4  ..R.<...<..}
