; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - pagina1_d1 (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x40cb  (203 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El combate (pagina 1, bancos 14-15 del cartucho): las entradas que llaman el motor (0x4000 cada cuadro, 0x4003 al empezar, 0x401E con la pausa) y el combate de 0x8000  =====
; ----------------------------------------------------------------------
L_4000:
	jp combate_cuadro		;4000
L_4003:
	jp combate_empieza		;4003
L_4006:
	jp aviso		;4006
L_4009:
	jp L_57DD		;4009
L_400C:
	jp enemigo_cambia_p		;400c
L_400F:
	jp 018e1h		;400f   ; -> motor pon_variable
L_4012:
	jp 018c4h		;4012   ; -> motor lee_variable
L_4015:
	jp L_5907		;4015
L_4018:
	jp 09361h		;4018   ; -> combate L_9361
L_401B:
	jp 093f5h		;401b   ; -> combate L_93F5
L_401E:
	jp L_4EFF		;401e
L_4021:
	jp L_4E07		;4021
L_4024:
	jp 0025dh		;4024   ; -> motor L_025D
L_4027:
	jp L_4F91		;4027
L_402A:
	jp L_402A		;402a
L_402D:
	jp L_402D		;402d
combate_empieza:		; 0x4003 (estado 8): borra la memoria del combate (0x4241), 0x5D61, 0x4DA8, 0x107A, 0x4DA9, R#8 = 8, el fondo (0x40F9), 0x4FDB con 0x81, las banderas 0x111D/0x10AB/0x103C a 0 y 0x10BB a 1, la variable 0x20A9 = 0xFF, la ventana de texto, el azar (0xC2F7), los enemigos (0x4127), los especiales (0x8113), la musica (0x40B0), 0x4F98, las cualidades (0x8680), 0x4F91, 0x4FD6 y la paleta (0x429C)
	call combate_borra		;4030   ; borra
	call disparos_borra		;4033   ; 0x5D61
	call L_4DA8		;4036   ; 0x4DA8
	call 0107ah		;4039   ; -> motor L_107A | 0x107A
	call L_4DA9		;403c   ; 0x4DA9
	ld bc,00808h		;403f   ; R#8 = 8
	call 00c93h		;4042   ; -> motor vdp_registro_m | se pone
	call combate_fondo		;4045   ; el fondo
	ld a,081h		;4048   ; 0x81
	call L_4FDB		;404a   ; 0x4FDB
	xor a			;404d   ; 0
	ld (0c2a7h),a		;404e   ; 0xC2A7 = 0
	xor a			;4051   ; A = el valor (pon_variable)
	ld de,0111dh		;4052   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;4055   ; -> motor pon_variable | a 0
	xor a			;4058   ; A = el valor (pon_variable)
	ld de,010abh		;4059   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;405c   ; -> motor pon_variable | a 0
	call 01b65h		;405f   ; -> motor L_1B65 | 0x1B65
	call 01b28h		;4062   ; -> motor ventana_texto_b | la ventana de texto
	call 01c74h		;4065   ; -> motor L_1C74 | 0x1C74
	ld a,001h		;4068   ; A = el valor (pon_variable)
	ld de,010bbh		;406a   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;406d   ; -> motor pon_variable | a 1
	xor a			;4070   ; A = el valor (pon_variable)
	ld de,0103ch		;4071   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;4074   ; -> motor pon_variable | a 0
	ld a,0ffh		;4077   ; A = el valor (pon_variable)
	ld de,020a9h		;4079   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;407c   ; -> motor pon_variable | = 0xFF
	xor a			;407f   ; 0
	ld (0c2cch),a		;4080   ; 0xC2CC = 0
	ld (0c2bch),a		;4083   ; 0xC2BC = 0
	ld (0c2cbh),a		;4086   ; 0xC2CB = 0
	dec a			;4089   ; 0xFF
	ld (0c705h),a		;408a   ; 0xC705 = 0xFF
	call 09443h		;408d   ; -> combate azar_c | al azar
	and 001h		;4090   ; 0 o 1
	ld (0c2f7h),a		;4092   ; 0xC2F7
	call enemigos_pon		;4095   ; los enemigos
	call 08113h		;4098   ; -> combate enemigo_especial | los especiales
	call combate_musica		;409b   ; la musica
	call L_4F98		;409e   ; 0x4F98
	call 08680h		;40a1   ; -> combate cualidades | las cualidades
	call L_4F91		;40a4   ; 0x4F91
	ld a,081h		;40a7   ; 0x81
	call L_4FD6		;40a9   ; 0x4FD6
	call paleta_pon		;40ac   ; la paleta
	ret			;40af   ; vuelve
combate_musica:		; La musica del combate por el enemigo (0xC801) en la lista de parejas 0x40CB (23); si no esta, la 0x1B
	ld hl,040cbh		;40b0   ; la lista
	ld a,(0c801h)		;40b3   ; el enemigo
	ld b,017h		;40b6   ; 23 parejas
	call pareja_busca		;40b8   ; busca
	jp 00257h		;40bb   ; -> motor L_0257 | se pide
pareja_busca:		; A = el segundo byte de la pareja de HL cuyo primero es A (B parejas); 0x1B si no esta
	cp (hl)			;40be   ; este?
	jr z,L_40C8		;40bf   ; si
	inc hl			;40c1   ; la siguiente...
	inc hl			;40c2   ; ...pareja
	djnz pareja_busca		;40c3   ; quedan
	ld a,01bh		;40c5   ; 0x1B
	ret			;40c7   ; vuelve
L_40C8:
	inc hl			;40c8   ; el segundo
	ld a,(hl)			;40c9   ; A
	ret			;40ca   ; vuelve

; ----------------------------------------------------------------------
; DATOS musica_enemigo: La musica de cada enemigo: 23 parejas (enemigo,
;   musica): la mayoria 0x1C; 0x3B 0x33, 0x45 0x4F, 0x46 0xAB, 0x47 0x4A...
;   0x40cb..0x40f9  (46 bytes)
DATA_musica_enemigo:
	defb 035h,01ch	; 40cb
	defb 009h,01ch	; 40cd
	defb 00ah,01ch	; 40cf
	defb 012h,01ch	; 40d1
	defb 028h,01ch	; 40d3
	defb 013h,01ch	; 40d5
	defb 033h,01ch	; 40d7
	defb 029h,01ch	; 40d9
	defb 02ah,01ch	; 40db
	defb 02bh,01ch	; 40dd
	defb 02ch,01ch	; 40df
	defb 02eh,01ch	; 40e1
	defb 02fh,01ch	; 40e3
	defb 030h,01ch	; 40e5
	defb 03eh,01ch	; 40e7
	defb 027h,01ch	; 40e9
	defb 032h,01ch	; 40eb
	defb 03bh,033h	; 40ed
	defb 045h,04fh	; 40ef
	defb 046h,0abh	; 40f1
	defb 047h,04ah	; 40f3
	defb 042h,01ch	; 40f5
	defb 043h,01ch	; 40f7

; ======================================================================
; CODIGO 0x40f9..0x4122  (41 bytes)
; ======================================================================


combate_fondo:		; 0xC2A9 = el fondo del combate: 0x82 si 0xC26E (los enemigos 0x45-0x47); 0x81 en el area 0x12 o en la parte 0 del area 9; si no, 0
	ld a,(0c26eh)		;40f9   ; 0xC26E
	and a			;40fc   ; 0?
	jr nz,L_411C		;40fd   ; no: 0x82
	ld a,(0c1a2h)		;40ff   ; el area
	cp 012h		;4102   ; 0x12?
	jr z,L_4111		;4104   ; si: 0x81
	cp 009h		;4106   ; 9?
	jr nz,L_4117		;4108   ; no: 0
	ld a,(0c1a3h)		;410a   ; la parte
	cp 000h		;410d   ; 0?
	jr nz,L_4117		;410f   ; no: 0
L_4111:
	ld a,081h		;4111   ; 0x81
	ld (0c2a9h),a		;4113   ; 0xC2A9
	ret			;4116   ; vuelve
L_4117:
	xor a			;4117   ; 0
	ld (0c2a9h),a		;4118   ; 0xC2A9
	ret			;411b   ; vuelve
L_411C:
	ld a,082h		;411c   ; 0x82
	ld (0c2a9h),a		;411e   ; 0xC2A9
	ret			;4121   ; vuelve

; ----------------------------------------------------------------------
; DATOS bytes_4122: 5 bytes: 6, 0xFF, 0x4F, 0x18, 0x25
;   0x4122..0x4127  (5 bytes)
DATA_bytes_4122:
	defb 006h,0ffh,04fh,018h,025h	; 4122

; ======================================================================
; CODIGO 0x4127..0x4135  (14 bytes)
; ======================================================================


enemigos_pon:		; Los dos enemigos del combate: el de 0xC21C (y si se pone, 0xC21C/0xC21D a 0) y el de 0xC21E (0x413F)
	ld hl,0c21ch		;4127   ; el primero
	call enemigo_pon		;412a   ; se pone
	call c,dos_cero		;412d   ; puesto: a 0
	ld hl,0c21eh		;4130   ; el segundo
	jr $+12		;4133   ; se pone

; ----------------------------------------------------------------------
; DATOS sin_trazar_4135: 4 bytes de codigo que el trazado no alcanza: call
;   c,0x4139; ret
;   0x4135..0x4139  (4 bytes)
DATA_sin_trazar_4135:
	defb 0dch,039h,041h,0c9h	; 4135

; ======================================================================
; CODIGO 0x4139..0x42e3  (426 bytes)
; ======================================================================


dos_cero:		; (HL) y (HL + 1) a 0
	ld (hl),000h		;4139   ; a 0
	inc hl			;413b   ; siguiente
	ld (hl),000h		;413c   ; a 0
	ret			;413e   ; vuelve
enemigo_pon:		; Si (HL) tiene actor: B = el actor, C = (HL + 1) y se pone en un hueco (0x414C)
	ld a,(hl)			;413f   ; el actor
	and a			;4140   ; 0?
	ret z			;4141   ; no: vuelve
	ld b,(hl)			;4142   ; B
	inc hl			;4143   ; +1
	ld c,(hl)			;4144   ; C
	dec hl			;4145   ; HL
	push hl			;4146   ; se guarda
	call enemigo_hueco		;4147   ; un hueco
	pop hl			;414a   ; HL
	ret			;414b   ; vuelve
enemigo_hueco:		; En el primer hueco (0xC800 y si no 0xCA40) libre: se carga (0x4158); acarreo si se puso
	ld ix,0c800h		;414c   ; el primero
	call enemigo_carga_en		;4150   ; libre?
	ret c			;4153   ; si: vuelve
	ld ix,0ca40h		;4154   ; el segundo
enemigo_carga_en:		; Si el hueco IX esta libre: a 0 (0x422B), el enemigo (0x416C con el actor B) y sus partes (0x8220); acarreo
	ld a,(ix+000h)		;4158   ; libre?
	and a			;415b   ; 0?
	ret nz			;415c   ; no: vuelve
	call enemigo_cero		;415d   ; a 0
	ld a,b			;4160   ; el actor
	call enemigo_ficha_pon		;4161   ; el enemigo
	ld a,(ix+001h)		;4164   ; su numero
	call 08220h		;4167   ; -> combate enemigo_carga | las partes
	scf			;416a   ; acarreo
	ret			;416b   ; vuelve
enemigo_ficha_pon:		; El enemigo del actor A (0x4279): +0 = el actor, +1 = el numero; de su ficha (HL, 0x428C): +8/+9 = el tamano (+0C/+0D), +0D = 1, +2/+6 = (7 - alto) x 2, +3/+7 = la columna (0x41F0), y +0A, +10, +16 y 8 bytes en +38 de la ficha (+11, +12, +13, +14-+1B); 0xA1FD
	ld b,a			;416c   ; B = el actor
	push bc			;416d   ; se guarda
	call enemigo_del_actor		;416e   ; el numero
	ld d,a			;4171   ; D
	push de			;4172   ; se guarda
	call ficha_c		;4173   ; la ficha
	pop de			;4176   ; DE
	pop bc			;4177   ; BC
	ret c			;4178   ; no esta: vuelve
	ld (ix+000h),b		;4179   ; +0 = el actor
	ld (ix+001h),d		;417c   ; +1 = el numero
	push hl			;417f   ; la ficha...
	pop iy		;4180   ; ...a IY
	ld a,(iy+00ch)		;4182   ; +0C de la ficha
	ld (ix+008h),a		;4185   ; +8
	ld a,(iy+00dh)		;4188   ; +0D
	ld (ix+009h),a		;418b   ; +9
	ld (ix+00dh),001h		;418e   ; +0D = 1
	ld a,007h		;4192   ; 7...
	sub (ix+008h)		;4194   ; ...- el alto...
	add a,a			;4197   ; ...x 2
	ld (ix+002h),a		;4198   ; +2
	ld (ix+006h),a		;419b   ; +6
	call enemigo_columna		;419e   ; la columna
	ld (ix+003h),a		;41a1   ; +3
	ld (ix+007h),a		;41a4   ; +7
	push iy		;41a7   ; la ficha...
	pop hl			;41a9   ; ...a HL
	ld a,011h		;41aa   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;41ac   ; -> motor suma_a_hl_m
	push ix		;41af   ; el enemigo...
	pop de			;41b1   ; ...a DE
	ld a,00ah		;41b2   ; +0A
	call 009fah		;41b4   ; -> motor suma_a_de_m
	ldi		;41b7   ; +11 a +0A
	ld a,005h		;41b9   ; +5 mas
	call 009fah		;41bb   ; -> motor suma_a_de_m
	ldi		;41be   ; +12 a +10
	ld a,005h		;41c0   ; +5 mas
	call 009fah		;41c2   ; -> motor suma_a_de_m
	ldi		;41c5   ; +13 a +16
	ld a,021h		;41c7   ; +0x21 mas
	call 009fah		;41c9   ; -> motor suma_a_de_m
	ld bc,00008h		;41cc   ; 8 bytes
	ldir		;41cf   ; +14-+1B a +38
	ld a,(ix+00ah)		;41d1   ; +0A
	ld c,a			;41d4   ; C
	and 07fh		;41d5   ; sin el bit 7
	ld b,a			;41d7   ; B
	and a			;41d8   ; 0?
	jr z,L_41EC		;41d9   ; si
	ld a,(ix+002h)		;41db   ; +2...
	sub b			;41de   ; ...- 2 B
	sub b			;41df
	rl c		;41e0   ; el bit 7 al acarreo
	jr nc,L_41E6		;41e2   ; sin el
	inc a			;41e4   ; +2
	inc a			;41e5
L_41E6:
	ld (ix+002h),a		;41e6   ; +2
	ld (ix+006h),a		;41e9   ; +6
L_41EC:
	call 0a1fdh		;41ec   ; -> combate enemigo_tamano_azar | 0xA1FD
	ret			;41ef   ; vuelve
enemigo_columna:		; A = la columna del enemigo: con uno solo (0x9E8D), 16 - ancho (par); con dos, 8 o 24 - ancho segun donde este el otro
	call 09e8dh		;41f0   ; -> combate enemigos_que | cuantos
	ld a,b			;41f3   ; B
	cp 002h		;41f4   ; dos?
	jr z,L_4200		;41f6   ; si
	ld a,010h		;41f8   ; 16...
	sub (ix+009h)		;41fa   ; ...- el ancho
	and 0feh		;41fd   ; par
	ret			;41ff   ; vuelve
L_4200:
	push ix		;4200   ; el enemigo...
	pop hl			;4202   ; ...a HL
	or a			;4203   ; sin acarreo
	ld de,0c800h		;4204   ; el primero
	sbc hl,de		;4207   ; es el?
	jr nz,L_420E		;4209   ; no
	ld de,0ca40h		;420b   ; el otro: el segundo
L_420E:
	ld h,d			;420e   ; HL = el otro
	ld l,e			;420f
	ld a,003h		;4210   ; +3
	call 009fah		;4212   ; -> motor suma_a_de_m | DE = su columna
	ld a,009h		;4215   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;4217   ; -> motor suma_a_hl_m | HL = su ancho
	ld a,(de)			;421a   ; la columna...
	add a,(hl)			;421b   ; ...+ el ancho
	cp 010h		;421c   ; 16?
	ld b,008h		;421e   ; 8
	jr nc,L_4224		;4220   ; mas: 8
	ld b,018h		;4222   ; 24
L_4224:
	ld a,b			;4224   ; el sitio...
	sub (ix+009h)		;4225   ; ...- el ancho
	and 0feh		;4228   ; par
	ret			;422a   ; vuelve
enemigo_cero:		; Los 0x240 bytes del enemigo IX a 0
	push hl			;422b   ; se guardan
	push de			;422c
	push bc			;422d
	push af			;422e
	push ix		;422f   ; IX...
	pop hl			;4231   ; ...a HL
	push hl			;4232   ; DE...
	pop de			;4233   ; ...= HL...
	inc de			;4234   ; ...+ 1
	ld bc,0023fh		;4235   ; 0x23F mas
	ld (hl),000h		;4238   ; a 0
	ldir		;423a   ; borrado
	pop af			;423c   ; se recuperan
	pop bc			;423d
	pop de			;423e
	pop hl			;423f
	ret			;4240   ; vuelve
combate_borra:		; 0xC2A0-0xC30F, 0xC700-0xC77F, 0xC800-0xCC7F y 0xC780-0xC7FF a 0 y 0x5183
	ld hl,0c2a0h		;4241   ; 0xC2A0...
	ld de,0c2a1h		;4244   ; DE = HL + 1
	ld bc,0006fh		;4247   ; ...112 bytes
	ld (hl),000h		;424a   ; a 0
	ldir		;424c   ; borrado
	ld hl,0c700h		;424e   ; 0xC700...
	ld de,0c701h		;4251   ; DE = HL + 1
	ld bc,0007fh		;4254   ; ...128
	ld (hl),000h		;4257   ; a 0
	ldir		;4259   ; borrado
	ld hl,0c800h		;425b   ; 0xC800...
	ld de,0c801h		;425e   ; DE = HL + 1
	ld bc,0047fh		;4261   ; ...0x480
	ld (hl),000h		;4264   ; a 0
	ldir		;4266   ; borrado
	ld hl,0c780h		;4268   ; 0xC780...
	ld de,0c781h		;426b   ; DE = HL + 1
	ld bc,0007fh		;426e   ; ...128
	ld (hl),000h		;4271   ; a 0
	ldir		;4273   ; borrado
	call L_5183		;4275   ; 0x5183
	ret			;4278   ; vuelve
enemigo_del_actor:		; A = el enemigo del actor A (su +1F); con 0xFF (combate pedido), C
	cp 0ffh		;4279   ; 0xFF?
	jr z,L_4287		;427b   ; si
	call 03350h		;427d   ; -> motor actor | HL = el actor
	ld a,01fh		;4280   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;4282   ; -> motor suma_a_hl_m | sumado
	ld a,(hl)			;4285   ; el enemigo
	ret			;4286   ; vuelve
L_4287:
	ld a,c			;4287   ; C
	ret			;4288   ; vuelve
ficha_de_ix:		; La ficha del enemigo IX (+1, 0x8333)
	ld a,(ix+001h)		;4289   ; el numero
ficha_c:		; La ficha del enemigo A (0x8333 del combate)
	jp 08333h		;428c   ; -> combate ficha_enemigo | a la tabla
paleta_destello_1:		; 0x3039 con A = 1 y la paleta del combate (0x42A5)
	ld a,001h		;428f   ; 1
paleta_destello:		; 0x3039 con A y la paleta del combate en 0xD6B0 (0x42A5)
	push af			;4291   ; se guarda
	call paleta_combate		;4292   ; la paleta
	ld hl,0d6b0h		;4295   ; 0xD6B0
	pop af			;4298   ; A
	jp 03039h		;4299   ; -> motor fundido_pon | 0x3039
paleta_pon:		; La paleta del combate (0x42A5) puesta (0x3054)
	call paleta_combate		;429c   ; la paleta
	ld hl,0d6b0h		;429f   ; 0xD6B0
	jp 03054h		;42a2   ; -> motor L_3054 | 0x3054
paleta_combate:		; 0xD6B0 = la paleta de la sala (0xC343, 32 bytes) con los 4 colores de 0xD6C6 de la tabla 0x5234 por 0xC1C9 (8 bytes)
	ld hl,0c343h		;42a5   ; la paleta de la sala
	ld de,0d6b0h		;42a8   ; a 0xD6B0
	ld bc,00020h		;42ab   ; 32 bytes
	ldir		;42ae   ; copia
	ld a,(0c1c9h)		;42b0   ; 0xC1C9
	call 00a33h		;42b3   ; -> motor por_8 | x 8
	ld de,05234h		;42b6   ; la tabla
	add hl,de			;42b9   ; sumado
	ld de,0d6c6h		;42ba   ; a 0xD6C6
	ld bc,00008h		;42bd   ; 8 bytes
	ldir		;42c0   ; copia
	ret			;42c2   ; vuelve
paleta_pon_2:		; La paleta del combate
	jr paleta_pon		;42c3   ; a 0x429C
paleta_destello_2:		; 0x4291 con A = 2
	ld a,002h		;42c5   ; 2
	jr paleta_destello		;42c7   ; a 0x4291
destello_1:		; Un destello (0x42CB con B = 1)
	ld b,001h		;42c9   ; B = 1
destellos:		; B destellos: 0x4291 con 2, 5 cuadros y la paleta otra vez
	push bc			;42cb   ; se guarda
	ld a,002h		;42cc   ; 2
	call paleta_destello		;42ce   ; el destello
	ld a,005h		;42d1   ; A = cuadros que se espera (espera_n)
	call 005a6h		;42d3   ; -> motor espera_n_m | espera
	call paleta_pon		;42d6   ; la paleta
	pop bc			;42d9   ; la cuenta
	djnz destellos		;42da   ; quedan
	ret			;42dc   ; vuelve
combate_cuadro:		; 0x4000 (estado 9, cada cuadro): salta por la fase del combate 0xC1B6 (tabla 0x42E3, 6 fases)
	ld a,(0c1b6h)		;42dd   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;42e0   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_42E3: Tabla de saltos (6 destinos de codigo), tras el call de
;   0x42E0
;   0x42e3..0x42ef  (12 bytes)
DATA_saltos_42E3:
	defw 042efh,04304h,0430bh,0431ch,0434ch,04360h	; 42e3

; ======================================================================
; CODIGO 0x42ef..0x4374  (133 bytes)
; ======================================================================


fase_0:		; Fase 0: 0x4441, 0xC2A0 = 1, la huida (0x43B8), 0x7F5D con 0 y a la fase siguiente
	call suma_control		;42ef   ; 0x4441
	ld a,001h		;42f2   ; 1
	ld (0c2a0h),a		;42f4   ; 0xC2A0
	call primer_turno		;42f7   ; 0x43B8
	ld c,000h		;42fa   ; C = 0
	call L_7F5D		;42fc   ; 0x7F5D
	ld hl,0c1b6h		;42ff   ; la fase...
	inc (hl)			;4302   ; ...+1
	ret			;4303   ; vuelve
fase_1:		; Fase 1: si se acaba (0x4379), vuelve; si no, a la fase que pide 0xC2A0 (0x4362)
	call combate_acaba		;4304   ; se acaba?
	ret c			;4307   ; si: vuelve
	jp fase_siguiente		;4308   ; la siguiente
fase_2:		; Fase 2: el turno del jugador (0x4475), 0x7F5D con 5, 0xC2A0 = 2 y a la fase 1
	call turno_jugador		;430b   ; el turno del jugador
	ld c,005h		;430e   ; C = 5
	call L_7F5D		;4310   ; 0x7F5D
	ld a,002h		;4313   ; 2
	ld (0c2a0h),a		;4315   ; 0xC2A0
a_fase_1:		; A la fase 1
	ld a,001h		;4318   ; 1
	jr fase_pon		;431a   ; a ella
fase_3:		; Fase 3: 0xC763 = 0, el turno de los enemigos (0x46A4), 0x7F5D con 6; 0xC2A0 = 3 si hay dos enemigos (1 si uno) y a la fase 1
	xor a			;431c   ; 0
	ld (0c763h),a		;431d   ; 0xC763 = 0
	call turno_enemigo_p		;4320   ; los enemigos
	ld c,006h		;4323   ; C = 6
	call L_7F5D		;4325   ; 0x7F5D
	ld c,000h		;4328   ; C = 0
	ld a,(0c801h)		;432a   ; el primero
	and a			;432d   ; existe?
	jr z,L_4331		;432e   ; no
	inc c			;4330   ; uno
L_4331:
	ld a,(0c766h)		;4331   ; dos iguales?
	or a			;4334   ; 0?
	jr nz,L_433E		;4335   ; si
	ld a,(0ca41h)		;4337   ; el segundo
	and a			;433a   ; existe?
	jr z,L_433E		;433b   ; no
	inc c			;433d   ; otro
L_433E:
	ld a,c			;433e   ; cuantos
	cp 002h		;433f   ; dos?
	ld a,001h		;4341   ; 1
	jr nz,L_4347		;4343   ; no
	ld a,003h		;4345   ; 3
L_4347:
	ld (0c2a0h),a		;4347   ; 0xC2A0
	jr a_fase_1		;434a   ; a la fase 1
fase_4:		; Fase 4: 0xC763 = 1, el turno de los enemigos (0x46A4), 0x7F5D con 6, 0xC2A0 = 1 y a la fase 1
	ld a,001h		;434c   ; 1
	ld (0c763h),a		;434e   ; 0xC763 = 1
	call turno_enemigo_p		;4351   ; los enemigos
	ld c,006h		;4354   ; C = 6
	call L_7F5D		;4356   ; 0x7F5D
	ld a,001h		;4359   ; 1
	ld (0c2a0h),a		;435b   ; 0xC2A0
	jr a_fase_1		;435e   ; a la fase 1
fase_5:		; Fase 5: a la fase 1
	jr a_fase_1		;4360   ; a la fase 1
fase_siguiente:		; La fase = la entrada 0xC2A0 de la tabla 0x4374 (0xC2A0 a 0)
	ld hl,0c2a0h		;4362   ; 0xC2A0
	ld a,(hl)			;4365   ; A = lo que se suma a HL (suma_a_hl)
	ld (hl),000h		;4366   ; a 0
	ld hl,04374h		;4368   ; la tabla
	call 009f5h		;436b   ; -> motor suma_a_hl_m
	ld a,(hl)			;436e   ; la fase
fase_pon:		; 0xC1B6 = A
	ld hl,0c1b6h		;436f   ; la fase
	ld (hl),a			;4372   ; = A
	ret			;4373   ; vuelve

; ----------------------------------------------------------------------
; DATOS fases_siguientes: La fase que sigue a cada 0xC2A0: 1 a la 2 (el
;   jugador), 2 a la 3 (el primer enemigo), 3 a la 4 (el segundo), 4 a la 5
;   0x4374..0x4379  (5 bytes)
DATA_fases_siguientes:
	defb 001h,002h,003h,004h,005h	; 4374

; ======================================================================
; CODIGO 0x4379..0x43d7  (94 bytes)
; ======================================================================


combate_acaba:		; Se acaba si 0xC21A, 0xC380 o 0xC2BB: 0xA6C2, 0x025D, el destello, 0x5183, 0x4FD6 con 1, sin pausa (0xC1A1), la fase, 0xC21C y 0xC21E a 0, 0x1C78, 0x4441 y acarreo
	ld a,(0c21ah)		;4379   ; 0xC21A
	and a			;437c   ; 0?
	jr nz,L_438D		;437d   ; no: se acaba
	ld a,(0c380h)		;437f   ; 0xC380
	and a			;4382   ; 0?
	jr nz,L_438D		;4383   ; no: se acaba
	ld a,(0c2bbh)		;4385   ; 0xC2BB
	and a			;4388   ; 0?
	jr nz,L_4392		;4389   ; no
	and a			;438b   ; sin acarreo
	ret			;438c   ; vuelve
L_438D:
	ld hl,0c21ah		;438d   ; 0xC21A...
	ld (hl),001h		;4390   ; ...= 1
L_4392:
	call 0a6c2h		;4392   ; -> combate L_A6C2 | 0xA6C2
	call 0025dh		;4395   ; -> motor L_025D | 0x025D
	call paleta_destello_1		;4398   ; el destello
	call L_5183		;439b   ; 0x5183
	ld a,001h		;439e   ; 1
	call L_4FD6		;43a0   ; 0x4FD6
	xor a			;43a3   ; 0
	ld (0c1a1h),a		;43a4   ; sin pausa
	ld (0c1b6h),a		;43a7   ; la fase 0
	ld (0c21ch),a		;43aa   ; sin enemigo
	ld (0c21eh),a		;43ad   ; 0xC21E = 0
	call 01c78h		;43b0   ; -> motor L_1C78 | 0x1C78
	call suma_control		;43b3   ; 0x4441
	scf			;43b6   ; acarreo
	ret			;43b7   ; vuelve
primer_turno:		; Si el enemigo esta en la lista 0x43D7 (22 parejas: enemigo, limite) y el azar llega al limite, 0xC2A0 = 2: empiezan los enemigos (fase 3)
	ld a,(0c801h)		;43b8   ; el enemigo
	ld hl,043d7h		;43bb   ; la lista
	ld b,02ch		;43be   ; 44
L_43C0:
	cp (hl)			;43c0   ; este?
	jr z,L_43C9		;43c1   ; si
	inc hl			;43c3   ; la siguiente...
	inc hl			;43c4   ; ...pareja
	dec b			;43c5   ; - 2
	djnz L_43C0		;43c6   ; quedan
	ret			;43c8   ; vuelve
L_43C9:
	inc hl			;43c9   ; +1
	ld a,(hl)			;43ca   ; el limite
	ld b,a			;43cb   ; B
	call 09443h		;43cc   ; -> combate azar_c | al azar
	cp b			;43cf   ; menor?
	ret c			;43d0   ; si: vuelve
	ld a,002h		;43d1   ; 2
	ld (0c2a0h),a		;43d3   ; 0xC2A0
	ret			;43d6   ; vuelve

; ----------------------------------------------------------------------
; DATOS primer_turno_lista: 22 parejas (enemigo, limite del azar): 0xE6, 0xB3,
;   0xCC, 0xC0
;   0x43d7..0x4403  (44 bytes)
DATA_primer_turno_lista:
	defb 002h,0e6h	; 43d7
	defb 006h,0e6h	; 43d9
	defb 007h,0b3h	; 43db
	defb 008h,0e6h	; 43dd
	defb 00eh,0b3h	; 43df
	defb 00fh,0e6h	; 43e1
	defb 010h,0e6h	; 43e3
	defb 011h,0e6h	; 43e5
	defb 014h,0e6h	; 43e7
	defb 015h,0e6h	; 43e9
	defb 019h,0cch	; 43eb
	defb 016h,0e6h	; 43ed
	defb 00ch,0cch	; 43ef
	defb 01ch,0cch	; 43f1
	defb 01dh,0cch	; 43f3
	defb 031h,0cch	; 43f5
	defb 03ch,0b3h	; 43f7
	defb 03dh,0b3h	; 43f9
	defb 040h,0e6h	; 43fb
	defb 041h,0e6h	; 43fd
	defb 042h,0c0h	; 43ff
	defb 043h,0c0h	; 4401

; ======================================================================
; CODIGO 0x4403..0x441b  (24 bytes)
; ======================================================================


enemigo_c268:		; 0xC268 = el byte que va 18 detras del enemigo A en la lista 0x441B (19), o 0
	push af			;4403   ; se guarda
	xor a			;4404   ; 0
	ld (0c268h),a		;4405   ; 0xC268 = 0
	pop af			;4408   ; A
	ld hl,0441bh		;4409   ; la lista
	ld bc,00013h		;440c   ; 19
	cpir		;440f   ; busca
	ret nz			;4411   ; no esta
	ld bc,00012h		;4412   ; 18 mas alla
	add hl,bc			;4415   ; sumado
	ld a,(hl)			;4416   ; el byte
	ld (0c268h),a		;4417   ; 0xC268
	ret			;441a   ; vuelve

; ----------------------------------------------------------------------
; DATOS c268_lista: 19 enemigos y 19 bytes que les tocan (0x4403)
;   0x441b..0x4441  (38 bytes)
DATA_c268_lista:
	defb 012h,028h,02ah,034h,02fh,03bh,013h,03dh,03eh,042h,043h,027h,032h,029h,033h,02bh	; 441b  .(*4/..=>BC'2)3+
	defb 02ch,02eh,02dh,012h,028h,02ah,034h,02fh,03bh,013h,03dh,03eh,042h,043h,027h,032h	; 442b  ,.-.(*4/..=>BC'2
	defb 033h,033h,02bh,02bh,02dh,02dh	; 443b

; ======================================================================
; CODIGO 0x4441..0x446f  (46 bytes)
; ======================================================================


suma_control:		; La suma de los bytes de 0x4000-0xADFF (0x445C): la primera vez guarda en 0x4470 lo que la deja a 0; las siguientes, si no da 0 llega a un ld b,b (no hace nada)
	ld a,(0446fh)		;4441   ; la primera vez?
	or a			;4444   ; 0?
	jr z,L_444E		;4445   ; si
	call suma_bytes		;4447   ; la suma
	or a			;444a   ; 0?
	ret z			;444b   ; si: vuelve
	ld b,b			;444c   ; ld b,b
	ret			;444d   ; vuelve
L_444E:
	ld a,001h		;444e   ; 1
	ld (0446fh),a		;4450   ; ya no es la primera
	call suma_bytes		;4453   ; la suma
	neg		;4456   ; al reves
	ld (04470h),a		;4458   ; 0x4470: lo que la deja a 0
	ret			;445b   ; vuelve
suma_bytes:		; A = la suma de los 0x6E00 bytes desde 0x4000 (pagina1_d1 y el combate)
	ld hl,04000h		;445c   ; desde 0x4000
	ld bc,06e00h		;445f   ; 0x6E00 bytes
	xor a			;4462   ; 0
	ex af,af'			;4463   ; A'
L_4464:
	ex af,af'			;4464   ; A
	add a,(hl)			;4465   ; + el byte
	inc hl			;4466   ; siguiente
	dec bc			;4467   ; uno menos
	ex af,af'			;4468   ; A'
	ld a,b			;4469   ; B...
	or c			;446a   ; ...o C?
	jr nz,L_4464		;446b   ; quedan
	ex af,af'			;446d   ; A
	ret			;446e   ; vuelve

; ----------------------------------------------------------------------
; DATOS suma_datos: La primera vez (0) y el byte que deja la suma a 0
;   0x446f..0x4471  (2 bytes)
DATA_suma_datos:
	defb 000h,000h	; 446f

; ----------------------------------------------------------------------
; DATOS sin_trazar_4471: Codigo que el trazado no alcanza: or a; ret / scf;
;   ret (sin acarreo y con acarreo)
;   0x4471..0x4475  (4 bytes)
sin_acarreo:		; or a; ret
	defb 0b7h,0c9h	; 4471
con_acarreo:		; scf; ret
	defb 037h,0c9h	; 4473

; ======================================================================
; CODIGO 0x4475..0x46fc  (647 bytes)
; ======================================================================


turno_jugador:		; El turno del jugador: a quien apunta, 0xC2CF = 0, 0x7F5D con 1, dos iguales, 0x466A (acarreo: 0x465F), 0x530C, los niveles pedidos, lo elegido (0xC2AA: 5 o mas, 0x4524), 0x459D, 0x4539, 0x4603 (acarreo: 0x460C) y los enemigos se mueven
	call 09c8dh		;4475   ; -> combate apunta_elige | a quien
	xor a			;4478   ; 0
	ld (0c2cfh),a		;4479   ; 0xC2CF = 0
	ld c,c			;447c   ; ld c,c
	ld c,001h		;447d   ; C = 1
	call L_7F5D		;447f   ; 0x7F5D
	ld c,c			;4482   ; ld c,c
	call 08022h		;4483   ; -> combate gemelo_pon | dos iguales
	ld c,c			;4486   ; ld c,c
	call sin_armas		;4487   ; 0x466A
	jp c,L_465F		;448a   ; acarreo
	ld c,c			;448d   ; ld c,c
	call menu_jugador_c		;448e   ; 0x530C
	call 0869ch		;4491   ; -> combate niveles_pedidos | los niveles pedidos
	ld a,(0c2aah)		;4494   ; lo elegido
	cp 005h		;4497   ; 5 o mas?
	jp nc,accion_5		;4499   ; si
	call medicina_aviso		;449c   ; 0x459D
	call cuenta_turnos		;449f   ; 0x4539
	ld c,c			;44a2   ; ld c,c
	call accion_huye		;44a3   ; 0x4603
	ld c,c			;44a6   ; ld c,c
	jp c,L_460C		;44a7   ; acarreo
	ld c,c			;44aa   ; ld c,c
	call 0a306h		;44ab   ; -> combate enemigos_mueven | se mueven
	call 080fch		;44ae   ; -> combate gemelo_x
	ld c,c			;44b1
	call L_57E6		;44b2
	ld c,c			;44b5
	call 08a40h		;44b6   ; -> combate sumas_1
	call 086e8h		;44b9   ; -> combate accion_hace
	ld c,c			;44bc
	call tras_ataque		;44bd
	ld c,c			;44c0
	call L_464B		;44c1
	ld a,(0c2f0h)		;44c4
	or a			;44c7
	call nz,opcion_15		;44c8
	ld c,c			;44cb
	call 0a5b8h		;44cc   ; -> combate alguno_5c9
	ld c,c			;44cf
	jp nc,L_44E9		;44d0
	ld c,c			;44d3
	call 0a587h		;44d4   ; -> combate enemigos_vuelven
	ld c,c			;44d7
	call L_57E6		;44d8
	ld a,099h		;44db
	call 00257h		;44dd   ; -> motor L_0257
	ld c,c			;44e0
	call 087f5h		;44e1   ; -> combate disparo_otros
	ld c,c			;44e4
	call tras_disparo_2		;44e5
	ld c,c			;44e8
L_44E9:
	ld c,c			;44e9   ; ld c,c: una marca que no hace nada
	call parte_bit7_quita		;44ea   ; 0x7B0B
	ld de,0111dh		;44ed   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;44f0   ; -> motor lee_variable
	or a			;44f3   ; puesta?
	ret nz			;44f4   ; si: vuelve
	ld c,002h		;44f5   ; C = 2
	call L_7F5D		;44f7   ; 0x7F5D
	ld c,c			;44fa   ; ld c,c
	call L_46FD		;44fb   ; 0x46FD
	ld c,c			;44fe   ; ld c,c
	jp c,huye		;44ff   ; acarreo: 0x470D
	ld c,c			;4502   ; ld c,c
	call opcion_aviso		;4503   ; 0x4587
	ld c,c			;4506   ; ld c,c
	call L_4F98		;4507   ; 0x4F98
	ld c,c			;450a   ; ld c,c
	ld a,(0c2a5h)		;450b   ; lo elegido
	sub 012h		;450e   ; - 0x12
	cp 004h		;4510   ; 0x12-0x15?
	jr c,accion_5		;4512   ; si
	ld a,(0c2aah)		;4514   ; la accion
	cp 002h		;4517   ; 2?
	jr z,accion_5		;4519
	ld a,(0c2cfh)		;451b
	or a			;451e
	ld a,001h		;451f
	call nz,aviso		;4521
accion_5:		; La accion 5 o mas: si la cuenta de refuerzo llega (0xA2F2), el ataque 8; si estan acabados, 0x45CC; si no, 0xC2A0 = 2
	ld c,c			;4524   ; ld c,c
	call 0a2f2h		;4525   ; -> combate refuerzo_cuenta | la cuenta
	ld c,c			;4528   ; ld c,c
	call c,ataque_8		;4529   ; llega: el ataque 8
	ld c,c			;452c   ; ld c,c
	call enemigos_acabados		;452d   ; acabados?
	jp c,L_45CC		;4530   ; si
	ld a,002h		;4533   ; 2
	ld (0c2a0h),a		;4535   ; 0xC2A0
	ret			;4538   ; vuelve
cuenta_turnos:		; 0xC2F5 + 1; al llegar a 0x400 (bits 10-15), la accion pasa a la opcion 0x0E (0xC2AA = 3, 0xC2A5 = 0x0E) y 0xC2C8 = 0
	ld hl,(0c2f5h)		;4539   ; la cuenta
	inc hl			;453c   ; + 1
	ld (0c2f5h),hl		;453d   ; guardada
	ld a,h			;4540   ; el alto
	and 0fch		;4541   ; 0x400 o mas?
	ret z			;4543   ; no: vuelve
	ld a,003h		;4544   ; 3: opcion
	ld (0c2aah),a		;4546   ; 0xC2AA
	ld a,00eh		;4549   ; 0x0E
	ld (0c2a5h),a		;454b   ; 0xC2A5
	xor a			;454e   ; 0
	ld (0c2c8h),a		;454f   ; 0xC2C8
	ret			;4552   ; vuelve
tras_disparo:		; 0x57D3, 0x57F2, los disparos, 0x5D3E; si alguno vuelve (0xA5B8): vuelven (0xA587), 0x57E6, el sonido 0x99, otra vez los disparos y 0x5D3E
	call L_57D3		;4553   ; 0x57D3
	call L_57F2		;4556   ; 0x57F2
	ld c,c			;4559   ; ld c,c
	call 087f5h		;455a   ; -> combate disparo_otros | los disparos
	ld c,c			;455d   ; ld c,c
	call tras_disparo_2		;455e   ; 0x5D3E
	ld c,c			;4561   ; ld c,c
	call 0a5b8h		;4562   ; -> combate alguno_5c9 | alguno vuelve?
	jp nc,L_457E		;4565   ; no
	ld c,c			;4568   ; ld c,c
	call 0a587h		;4569   ; -> combate enemigos_vuelven | vuelven
	ld c,c			;456c   ; ld c,c
	call L_57E6		;456d   ; 0x57E6
	ld a,099h		;4570   ; el sonido 0x99
	call 00257h		;4572   ; -> motor L_0257 | se pide
	ld c,c			;4575   ; ld c,c
	call 087f5h		;4576   ; -> combate disparo_otros | los disparos
	ld c,c			;4579   ; ld c,c
	call tras_disparo_2		;457a   ; 0x5D3E
	ld c,c			;457d   ; ld c,c
L_457E:
	ld c,c			;457e
	call parte_bit7_quita		;457f
	ld c,c			;4582
	call L_4F98		;4583
	ret			;4586
opcion_aviso:		; Con la accion 3 (opcion): la 0x14 a 0x45B3; la 0x12 y la 0x13 a 0x45B8
	ld a,(0c2aah)		;4587   ; la accion
	cp 003h		;458a   ; 3?
	ret nz			;458c   ; no: vuelve
	ld a,(0c2a5h)		;458d   ; la opcion
	cp 014h		;4590   ; 0x14?
	jr z,L_45B3		;4592   ; si
	cp 012h		;4594   ; 0x12?
	jr z,L_45B8		;4596   ; si
	cp 013h		;4598   ; 0x13?
	jr z,L_45B8		;459a   ; si
	ret			;459c   ; vuelve
medicina_aviso:		; Con la accion 2 (medicina): la 0x18, la 0x17 y la 0x16 a lo suyo
	ld a,(0c2aah)		;459d   ; la accion
	cp 002h		;45a0   ; 2?
	ret nz			;45a2   ; no: vuelve
	ld a,(0c2a5h)		;45a3   ; la medicina
	cp 018h		;45a6   ; 0x18?
	jr z,L_45BD		;45a8   ; si
	cp 017h		;45aa   ; 0x17?
	jr z,L_45C2		;45ac   ; si
	cp 016h		;45ae   ; 0x16?
	jr z,L_45C7		;45b0   ; si
	ret			;45b2   ; vuelve
L_45B3:
	ld a,019h		;45b3
	jp aviso		;45b5
L_45B8:
	ld a,018h		;45b8
	jp aviso		;45ba
L_45BD:
	ld a,01eh		;45bd
	jp aviso		;45bf
L_45C2:
	ld a,01fh		;45c2
	jp aviso		;45c4
L_45C7:
	ld a,012h		;45c7
	jp aviso		;45c9
L_45CC:
	call 0025dh		;45cc   ; -> motor L_025D
	call 0914bh		;45cf   ; -> combate L_914B
	ld a,001h		;45d2
	ld (0c2bbh),a		;45d4
	ret			;45d7
enemigos_acabados:		; Sin 0xC771: acarreo si el primero y (si no son iguales) el segundo estan acabados (0x45EF)
	ld a,(0c771h)		;45d8   ; 0xC771
	or a			;45db   ; 0?
	ret nz			;45dc   ; no: vuelve
	ld ix,0c800h		;45dd   ; el primero
	call enemigo_acabado		;45e1   ; acabado?
	ret nc			;45e4   ; no: vuelve
	ld a,(0c766h)		;45e5   ; dos iguales?
	or a			;45e8   ; 0?
	scf			;45e9   ; acarreo
	ret nz			;45ea   ; si: vuelve
	ld ix,0ca40h		;45eb   ; el segundo
enemigo_acabado:		; Acarreo si el enemigo IX no existe o tiene el bit 6 de +1C; el 0x45 nunca (Z)
	ld a,(ix+001h)		;45ef   ; el enemigo
	cp 045h		;45f2   ; 0x45?
	ret z			;45f4   ; si: vuelve
	or a			;45f5   ; 0?
	scf			;45f6   ; acarreo
	ret z			;45f7   ; no existe: vuelve
	ld a,(ix+01ch)		;45f8   ; +1C
	and 040h		;45fb   ; el bit 6
	cp 040h		;45fd   ; puesto?
	scf			;45ff   ; acarreo
	ret z			;4600   ; si: vuelve
	or a			;4601   ; sin acarreo
	ret			;4602   ; vuelve
accion_huye:		; Acarreo si la accion es 4
	ld a,(0c2aah)		;4603   ; la accion
	cp 004h		;4606   ; 4?
	scf			;4608   ; acarreo
	ret z			;4609   ; si: vuelve
	or a			;460a   ; sin acarreo
	ret			;460b   ; vuelve
L_460C:
	call velocidad_aviso		;460c
	jp accion_5		;460f
velocidad_aviso:		; Sin la bandera 0x1101: con 0xC2EE el aviso 0x0D; si no, si los enemigos son mas rapidos (0x8F5B, signo), el aviso 0x0D
	ld de,01101h		;4612   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;4615   ; -> motor lee_variable
	or a			;4618   ; puesta?
	jr nz,L_462E		;4619   ; si
	ld a,(0c2eeh)		;461b   ; 0xC2EE
	or a			;461e   ; 0?
	ld a,00dh		;461f   ; el aviso 0x0D
	jp nz,aviso		;4621   ; si no 0
	ld c,c			;4624   ; ld c,c
	call 08f5bh		;4625   ; -> combate velocidad_enemigos | la velocidad
	ld c,c			;4628   ; ld c,c
	ld a,00dh		;4629   ; el aviso 0x0D
	jp m,aviso		;462b   ; negativo
L_462E:
	call 0914bh		;462e   ; -> combate L_914B
	ld a,001h		;4631
	ld (0c2bbh),a		;4633
	ret			;4636
opcion_15:		; 0x4655 y, con la opcion 0x15, el aviso 0x20 y 0xC2BB = 1 (se acaba el combate)
	call L_4655		;4637   ; 0x4655
	ld a,(0c2a5h)		;463a   ; la opcion
	cp 015h		;463d   ; 0x15?
	ret nz			;463f   ; no: vuelve
	ld a,020h		;4640   ; el aviso 0x20
	call aviso		;4642   ; se ensena
	ld a,001h		;4645   ; 1
	ld (0c2bbh),a		;4647   ; 0xC2BB = 1
	ret			;464a   ; vuelve
L_464B:
	ld a,(0c801h)		;464b
	cp 045h		;464e
	jr z,L_4655		;4650
	cp 047h		;4652
	ret nz			;4654
L_4655:
	xor a			;4655
	ld (0c7a0h),a		;4656
	ld (0c7c0h),a		;4659
	jp L_6FDB		;465c
L_465F:
	ld a,033h		;465f
	call aviso		;4661
	ld a,001h		;4664
	ld (0c380h),a		;4666
	ret			;4669
sin_armas:		; Con 0xC2EE y enemigos: si 0xC306 los tiene a todos, sin acarreo; si no, acarreo si las armas (0xC150) y las opciones (0xC155) no tienen nada (0x468D)
	ld a,(0c2eeh)		;466a   ; 0xC2EE
	or a			;466d   ; 0?
	ret z			;466e   ; si: vuelve
	call 09e8dh		;466f   ; -> combate enemigos_que | cuales hay
	ld a,b			;4672   ; cuantos
	or a			;4673   ; 0?
	ret z			;4674   ; si: vuelve
	ld a,(0c306h)		;4675   ; 0xC306
	and c			;4678   ; con los que hay
	cp c			;4679   ; todos?
	scf			;467a   ; acarreo...
	ccf			;467b   ; ...al reves
	ret nz			;467c   ; no: vuelve
	ld hl,0c150h		;467d   ; las armas
	call casillas_algo		;4680   ; tienen algo?
	ret nc			;4683   ; si: vuelve
	ld hl,0c155h		;4684   ; las opciones
	call casillas_algo		;4687   ; tienen algo?
	ret nc			;468a   ; si: vuelve
	scf			;468b   ; acarreo
	ret			;468c   ; vuelve
casillas_algo:		; Sin acarreo si alguna de las 3 casillas de HL tiene un objeto con cuenta
	ld b,003h		;468d
casilla_algo:		; Una casilla: vacia (0xFF) o con cuenta (0x839F)
	push bc			;468f   ; se guardan
	push hl			;4690
	ld a,(hl)			;4691   ; el objeto
	inc a			;4692   ; 0xFF?
	jr z,L_469B		;4693   ; si
	dec a			;4695   ; A
	call 0839fh		;4696   ; -> combate objeto_palabra | su cuenta
	ld a,d			;4699   ; D...
	or e			;469a   ; ...o E?
L_469B:
	pop hl			;469b   ; HL
	pop bc			;469c   ; BC
	or a			;469d   ; 0?
	ret nz			;469e   ; no: vuelve
	inc hl			;469f   ; la siguiente
	djnz casilla_algo		;46a0   ; quedan
	scf			;46a2   ; acarreo: ninguna
	ret			;46a3   ; vuelve
turno_enemigo_p:		; El turno de un enemigo: cual ataca (0x9FFC); si existe: 0x4E07, 0x7F5D con 3, dos iguales, si espera (+17) el aviso 0x1A, las cuentas bajan, 0xC761 = 1...
	call 09ffch		;46a4   ; -> combate quien_ataca | cual
	ld a,(ix+001h)		;46a7   ; existe?
	or a			;46aa   ; 0?
	ret z			;46ab   ; no: vuelve
	call L_4E07		;46ac   ; 0x4E07
	ld c,003h		;46af   ; C = 3
	call L_7F5D		;46b1   ; 0x7F5D
	ld c,c			;46b4   ; ld c,c
	call 0803ah		;46b5   ; -> combate gemelo_quita | dos iguales
	ld c,c			;46b8   ; ld c,c
	call 09245h		;46b9   ; -> combate enemigo_ataca | el enemigo
	ld a,(ix+017h)		;46bc   ; espera?
	or a			;46bf   ; 0?
	ld a,01ah		;46c0   ; el aviso 0x1A
	call nz,aviso		;46c2   ; si espera
	ld c,c			;46c5   ; ld c,c
	call 0a28dh		;46c6   ; -> combate cuentas_baja | las cuentas bajan
	ld c,c			;46c9   ; ld c,c
	ld a,001h		;46ca   ; 1
	ld (0c761h),a		;46cc   ; 0xC761
	ld a,(0c218h)		;46cf   ; 0xC218
	push af			;46d2   ; se guarda
	call L_484E		;46d3
	call 09fb5h		;46d6   ; -> combate turno_ataca
	ld c,c			;46d9
	call ataque_avisa		;46da
	pop af			;46dd
	call c218_pon		;46de
	ld c,c			;46e1
	call L_46FD		;46e2
	ld c,c			;46e5
	jp c,huye		;46e6
	ld c,c			;46e9
	call refuerzo_llega		;46ea
	ld c,c			;46ed
	ld c,004h		;46ee
	call L_7F5D		;46f0
	ld c,c			;46f3
	call enemigos_acabados		;46f4
	jp c,L_45CC		;46f7
	ld c,c			;46fa
	ret			;46fb

; ----------------------------------------------------------------------
; DATOS ret_46FC: Un ret suelto
;   0x46fc..0x46fd  (1 bytes)
DATA_ret_46FC:
	defb 0c9h	; 46fc

; ======================================================================
; CODIGO 0x46fd..0x483a  (317 bytes)
; ======================================================================


L_46FD:
	ld de,01100h		;46fd   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;4700   ; -> motor lee_variable
	or a			;4703
	ret nz			;4704
	ld a,(0ce81h)		;4705   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	or a			;4708
	scf			;4709
	ret z			;470a
	or a			;470b
	ret			;470c
huye:		; 0x025D, el aviso 8 y 0xC380 = 1 (se acaba)
	call 0025dh		;470d   ; -> motor L_025D | 0x025D
	ld a,008h		;4710   ; el aviso 8
	call aviso		;4712   ; se ensena
	ld a,001h		;4715   ; 1
	ld (0c380h),a		;4717   ; 0xC380
	ret			;471a   ; vuelve
refuerzo_llega:		; Si la cuenta de refuerzo llega (0xA2F2): el sonido 0x9F y se rehace el combate
	call 0a2f2h		;471b   ; -> combate refuerzo_cuenta | la cuenta
	push af			;471e   ; se guarda
	ld a,09fh		;471f   ; el sonido 0x9F
	call c,00257h		;4721   ; -> motor L_0257 | si llega
	pop af			;4724   ; A
	jp c,0a642h		;4725   ; -> combate combate_rehace | si llega: se rehace
	ret			;4728   ; vuelve
ataque_avisa:		; La variable 0x20FA a 0; 0x5AAC (acarreo: vuelve); 0x7F5D con 8 y el aviso del ataque 0xC760: 8 (0x47C0), 9 (0x4771), 7, 0x0A, 4, 5, 6...
	ld c,c			;4729   ; ld c,c
	xor a			;472a   ; A = el valor (pon_variable)
	ld de,020fah		;472b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;472e   ; -> motor pon_variable | la variable 0x20FA a 0
	ld c,c			;4731   ; ld c,c
	call L_5AAC		;4732   ; 0x5AAC
	ld c,c			;4735   ; ld c,c
	ret c			;4736   ; acarreo: vuelve
	ld c,008h		;4737   ; C = 8
	call L_7F5D		;4739   ; 0x7F5D
	ld c,c			;473c   ; ld c,c
	ld a,(0c760h)		;473d   ; el ataque
	cp 008h		;4740   ; 8?
	jr z,ataque_8		;4742   ; si
	cp 009h		;4744   ; 9?
	jr z,ataque_9		;4746   ; si
	cp 007h		;4748   ; 7?
	jp z,aviso_1b		;474a   ; si
	cp 00ah		;474d   ; 0x0A?
	jp z,ataque_0a		;474f   ; si
	cp 004h		;4752   ; 4?
	jp z,aviso_1c		;4754   ; si
	cp 005h		;4757   ; 5?
	jp z,aviso_1d		;4759   ; si
	cp 006h		;475c
	jp z,aviso_2d		;475e
	or a			;4761
	jr nz,ataque_9229		;4762
	ret			;4764
ataque_9229:		; 0x9229, 0x5907 y 0x93F5
	ld c,c			;4765   ; ld c,c
	call 09229h		;4766   ; -> combate L_9229 | 0x9229
	ld c,c			;4769   ; ld c,c
	call L_5907		;476a   ; 0x5907
	ld c,c			;476d   ; ld c,c
	jp 093f5h		;476e   ; -> combate L_93F5 | 0x93F5
ataque_9:		; El ataque 9 del enemigo: 0x482E (Z: 0x47B3); 0x9022, 0x47AA, 0x9363, 0x7B0B; si alguno vuelve, vuelven y 0x7B0B
	call 09245h		;4771   ; -> combate enemigo_ataca | el enemigo
	call L_482E		;4774   ; 0x482E
	jr z,c306_marca		;4777   ; Z
	call 09245h		;4779   ; -> combate enemigo_ataca | el enemigo
	call 09022h		;477c   ; -> combate L_9022 | 0x9022
	ld c,c			;477f   ; ld c,c
	call 09245h		;4780   ; -> combate enemigo_ataca | el enemigo
	call L_47AA		;4783   ; 0x47AA
	call 09363h		;4786   ; -> combate L_9363 | 0x9363
	ld c,c			;4789   ; ld c,c
	call parte_bit7_quita		;478a   ; 0x7B0B
	ld c,c			;478d   ; ld c,c
	call 0a5b8h		;478e   ; -> combate alguno_5c9 | alguno vuelve?
	jp nc,tocado_aviso		;4791   ; no
	call 0a587h		;4794   ; -> combate enemigos_vuelven | vuelven
	call parte_bit7_quita		;4797   ; 0x7B0B
tocado_aviso:		; Un destello, 0x4F98, 0x93F5 y el aviso 0x17
	call destello_1		;479a   ; destello
	ld c,c			;479d   ; ld c,c
	call L_4F98		;479e   ; 0x4F98
	ld c,c			;47a1   ; ld c,c
	call 093f5h		;47a2   ; -> combate L_93F5 | 0x93F5
	ld a,017h		;47a5   ; el aviso 0x17
	jp aviso		;47a7   ; se ensena
L_47AA:
	set 7,(ix+01ch)		;47aa
	set 6,(ix+01ch)		;47ae
	ret			;47b2
c306_marca:		; 0xC306 con el bit del enemigo que ataca (0xC762 + 1), si es el primero o el segundo
	ld a,(0c762h)		;47b3   ; cual
	cp 002h		;47b6   ; 2 o mas?
	ret nc			;47b8   ; si: vuelve
	inc a			;47b9   ; + 1
	ld hl,0c306h		;47ba   ; 0xC306
	or (hl)			;47bd   ; con el bit
	ld (hl),a			;47be   ; guardado
	ret			;47bf   ; vuelve
ataque_8:		; El ataque 8: el sonido 0x9F; con 0xC764, otro enemigo (0xC21E = 0xFF, 0xC21F = 0xC764) y se rehace
	ld a,09fh		;47c0   ; el sonido 0x9F
	call 00257h		;47c2   ; -> motor L_0257 | se pide
	ld c,c			;47c5   ; ld c,c
	ld a,(0c764h)		;47c6   ; 0xC764
	or a			;47c9   ; 0?
	jr z,L_47DC		;47ca   ; si
	ld c,c			;47cc   ; ld c,c
	ld hl,0c21eh		;47cd   ; 0xC21E
	ld (hl),0ffh		;47d0   ; 0xFF
	inc hl			;47d2   ; 0xC21F
	ld a,(0c764h)		;47d3   ; 0xC764
	ld (hl),a			;47d6   ; guardado
	call 0a642h		;47d7   ; -> combate combate_rehace | se rehace
	ld c,c			;47da   ; ld c,c
	ret			;47db   ; vuelve
L_47DC:
	call L_486A		;47dc
	ld a,009h		;47df
	call aviso		;47e1
	ret			;47e4
ataque_0a:		; El ataque 0x0A: el aviso 0x15, 0x914B y 0xC2BB = 1 (se acaba)
	ld a,015h		;47e5   ; el aviso 0x15
	call aviso		;47e7   ; se ensena
	call 0914bh		;47ea   ; -> combate L_914B | 0x914B
	ld a,001h		;47ed   ; 1
	ld (0c2bbh),a		;47ef   ; 0xC2BB
	ret			;47f2   ; vuelve
aviso_1c:		; 0x5907, 0x7E96 y el aviso 0x1C
	ld c,c			;47f3   ; ld c,c
	call L_5907		;47f4   ; 0x5907
	ld c,c			;47f7   ; ld c,c
	call L_7E96		;47f8   ; 0x7E96
	ld c,c			;47fb   ; ld c,c
	ld a,01ch		;47fc   ; el aviso 0x1C
	call aviso		;47fe   ; se ensena
	ret			;4801   ; vuelve
aviso_1d:		; 0x5907, 0x7E9C y el aviso 0x1D
	ld c,c			;4802   ; ld c,c
	call L_5907		;4803   ; 0x5907
	ld c,c			;4806   ; ld c,c
	call L_7E9C		;4807   ; 0x7E9C
	ld c,c			;480a   ; ld c,c
	ld a,01dh		;480b   ; el aviso 0x1D
	call aviso		;480d   ; se ensena
	ret			;4810   ; vuelve
aviso_2d:		; 0x5907, 0x7EB0 y el aviso 0x2D
	ld c,c			;4811   ; ld c,c
	call L_5907		;4812   ; 0x5907
	ld c,c			;4815   ; ld c,c
	call L_7EB0		;4816   ; 0x7EB0
	ld c,c			;4819   ; ld c,c
	ld a,02dh		;481a   ; el aviso 0x2D
	jp aviso		;481c   ; se ensena
aviso_1b:		; 0x5907, 0x7E82 y el aviso 0x1B
	ld c,c			;481f   ; ld c,c
	call L_5907		;4820   ; 0x5907
	ld c,c			;4823   ; ld c,c
	call L_7E82		;4824   ; 0x7E82
	ld c,c			;4827   ; ld c,c
	ld a,01bh		;4828   ; el aviso 0x1B
	call aviso		;482a   ; se ensena
	ret			;482d   ; vuelve
L_482E:
	ld a,(ix+001h)		;482e
	ld hl,0483ah		;4831
	ld bc,00014h		;4834
	cpir		;4837
	ret			;4839

; ----------------------------------------------------------------------
; DATOS enemigos_483a: 20 numeros de enemigo (9, 0x12, 0x28, 0x13, 0x33, 0x44,
;   0x29-0x2D, 0x2F, 0x30, 0x3E, 0x27, 0x42, 0x43, 0x45-0x47)
;   0x483a..0x484e  (20 bytes)
DATA_enemigos_483a:
	defb 009h,012h,028h,013h,033h,044h,029h,02ah,02bh,02ch,02dh,02fh,030h,03eh,027h,042h	; 483a  ..(.3D)*+,-/0>'B
	defb 043h,045h,046h,047h	; 484a

; ======================================================================
; CODIGO 0x484e..0x4aac  (606 bytes)
; ======================================================================


L_484E:
	call L_4861		;484e
	ret nz			;4851
	xor a			;4852
	ld (0c218h),a		;4853
	ret			;4856
c218_pon:		; Si 0x4861 da Z: 0xC218 = A'
	ex af,af'			;4857   ; A'
	call L_4861		;4858   ; 0x4861
	ret nz			;485b   ; NZ: vuelve
	ex af,af'			;485c   ; A
	ld (0c218h),a		;485d   ; 0xC218
	ret			;4860   ; vuelve
L_4861:
	ld a,(0c801h)		;4861
	cp 045h		;4864
	ret z			;4866
	cp 047h		;4867
	ret			;4869
L_486A:
	ld b,014h		;486a
L_486C:
	push bc			;486c
	call L_57C4		;486d
	pop bc			;4870
	djnz L_486C		;4871
	ret			;4873
enemigo_dibujo_prepara:		; Prepara el dibujo del enemigo IX: 0x4B46, 0x4B7F, 0x4909 a 0xD682/0xD683, 10 bytes de su ficha a 0xD6A0, 0x4930 a 0xD68E, el byte siguiente a 0xD68F/0xD685/0xD6B9, 0x4A8D...
	call L_4B46		;4874   ; 0x4B46
	call L_4B7F		;4877   ; 0x4B7F
	call enemigo_area		;487a   ; 0x4909
	ld (0d683h),hl		;487d   ; 0xD683
	ld (0d682h),a		;4880   ; 0xD682
	call ficha_de_ix		;4883   ; la ficha
	push hl			;4886   ; se guarda
	ld de,0d6a0h		;4887   ; a 0xD6A0
	ld bc,0000ah		;488a   ; 10 bytes
	ldir		;488d   ; copia
	pop hl			;488f   ; la ficha
	call L_4930		;4890   ; 0x4930
	ld (0d68eh),a		;4893   ; 0xD68E
	inc hl			;4896   ; siguiente
	ld a,(hl)			;4897   ; el byte
	ld (0d68fh),a		;4898   ; 0xD68F
	ld (0d685h),a		;489b   ; 0xD685
	ld (0d6b9h),a		;489e   ; 0xD6B9
	call enemigo_especial_dibujo		;48a1   ; 0x4A8D
	call enemigo_area		;48a4   ; 0x4909
	ld l,a			;48a7   ; L
	ld h,000h		;48a8   ; H = 0
	push hl			;48aa   ; se guarda
	call ficha_mas		;48ab
	ld (0d688h),hl		;48ae   ; 0xD688 tc_d688 = HL (trabajo del combate)
	pop hl			;48b1
	add hl,hl			;48b2
	call ficha_mas		;48b3
	ld (0d686h),hl		;48b6   ; 0xD686 tc_d686 = HL (trabajo del combate)
	ld hl,(0c318h)		;48b9   ; HL = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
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
cuenta_lista:		; B bytes A, A + 1... en HL y 0xFF al final
	ld (hl),a			;48d2   ; A
	inc hl			;48d3   ; siguiente
	inc a			;48d4   ; + 1
	djnz cuenta_lista		;48d5   ; quedan
	ld (hl),0ffh		;48d7   ; 0xFF
	ret			;48d9   ; vuelve
L_48DA:
	call L_49D0		;48da
	ret nc			;48dd
	call 00a10h		;48de   ; -> motor palabra_de_tabla_m
lista_cada:		; Cada byte de HL hasta 0xFF: si 0x4B71 da Z, 0x48EE
	ld a,(hl)			;48e1   ; el byte
	cp 0ffh		;48e2   ; 0xFF?
	ret z			;48e4   ; el final
	call L_4B71		;48e5   ; 0x4B71
	call z,L_48EE		;48e8   ; Z: 0x48EE
	inc hl			;48eb   ; siguiente
	jr lista_cada		;48ec   ; otro
L_48EE:
	push hl			;48ee
	ld a,(hl)			;48ef
	dec a			;48f0   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0d6c0h		;48f1
	call 009f5h		;48f4   ; -> motor suma_a_hl_m
	set 7,(hl)		;48f7
	pop hl			;48f9
	ret			;48fa
L_48FB:
	ld a,(ix+00ch)		;48fb
	and a			;48fe
	ret z			;48ff
	dec a			;4900   ; A = la entrada (palabra_de_tabla)
	ld hl,(0d6a6h)		;4901   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;4904   ; -> motor palabra_de_tabla_m
	jr lista_cada		;4907
enemigo_area:		; A = alto x ancho del enemigo (+8 x +9); HL = los dos
	ld l,(ix+008h)		;4909   ; el alto
	ld h,(ix+009h)		;490c   ; el ancho
	push hl			;490f   ; se guarda
	call 00a3ah		;4910   ; -> motor multiplica | x
	ld a,l			;4913   ; A
	pop hl			;4914   ; HL
	ret			;4915   ; vuelve
L_4916:
	ld hl,00000h		;4916
	jr ficha_mas		;4919
L_491B:
	call enemigo_area		;491b
	ld l,a			;491e
	ld h,000h		;491f
	add hl,hl			;4921
ficha_mas:		; HL = la ficha del enemigo IX + HL + 0x1C
	ld de,0001ch		;4922   ; 0x1C
	add hl,de			;4925   ; sumado
	push hl			;4926   ; se guarda
	call ficha_de_ix		;4927   ; la ficha
	pop de			;492a   ; DE
	add hl,de			;492b   ; sumado
	ret			;492c   ; vuelve
L_492D:
	call ficha_de_ix		;492d
L_4930:
	ld a,00fh		;4930   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;4932   ; -> motor suma_a_hl_m
	ld a,(hl)			;4935
	and a			;4936
	ret			;4937
L_4938:
	call ficha_de_ix		;4938
	ld a,00eh		;493b   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;493d   ; -> motor suma_a_hl_m
	ld a,(hl)			;4940
	ret			;4941
enemigos_dibujan:		; 0xC2D3 + 1; salvo en el fondo 1 (0xC2A9): sin 0xC2F7, el primero y el segundo se dibujan (0x4972)
	ld hl,0c2d3h		;4942   ; 0xC2D3
	inc (hl)			;4945   ; + 1
	ld a,(0c2a9h)		;4946   ; el fondo
	and 07fh		;4949   ; sin el bit 7
	cp 001h		;494b   ; 1?
	ret z			;494d   ; si: vuelve
	ld a,(0c2f7h)		;494e   ; 0xC2F7
	and a			;4951   ; 0?
	jr nz,L_4963		;4952   ; no
	ld ix,0c800h		;4954   ; el primero
	call enemigo_dibuja		;4958   ; se dibuja
	ld ix,0ca40h		;495b   ; el segundo
	call enemigo_dibuja		;495f   ; se dibuja
	ret			;4962   ; vuelve
L_4963:
	ld ix,0ca40h		;4963
	call enemigo_dibuja		;4967
	ld ix,0c800h		;496a
	call enemigo_dibuja		;496e
	ret			;4971
enemigo_dibuja:		; Si existe: prepara (0x4874), 0x4A06, y sus trozos 0x499F, 0x49AE, 0x49BC, 0x49E5, 0x49F3 con 0xD680 = 0xD688 y luego 0xD686
	ld a,(ix+000h)		;4972   ; existe?
	and a			;4975   ; 0?
	ret z			;4976   ; no: vuelve
	push hl			;4977   ; se guardan
	push de			;4978
	push bc			;4979
	call enemigo_dibujo_prepara		;497a   ; prepara
	call bloques_enemigo		;497d   ; 0x4A06
	ld hl,(0d688h)		;4980   ; 0xD688
	ld (0d680h),hl		;4983   ; 0xD680 = 0xD688
	call L_499F		;4986   ; 0x499F
	call L_49AE		;4989   ; 0x49AE
	call L_49BC		;498c   ; 0x49BC
	call trozo_0c		;498f   ; 0x49E5
	ld hl,(0d686h)		;4992   ; 0xD686
	ld (0d680h),hl		;4995   ; 0xD680 = 0xD686
	call trozo_0d		;4998   ; 0x49F3
	pop bc			;499b   ; se recuperan
	pop de			;499c
	pop hl			;499d
	ret			;499e   ; vuelve
L_499F:
	call trozo_0		;499f
	ld de,(0d6a2h)		;49a2   ; DE = 0xD6A2 tc_ficha+2 (trabajo: 10 bytes de la ficha del enemigo)
	ld hl,0d6c0h		;49a6
	ld a,001h		;49a9
	jp L_4ABE		;49ab
L_49AE:
	call L_4A69		;49ae
	ld de,(0d6a0h)		;49b1   ; DE = 0xD6A0 tc_ficha (trabajo: 10 bytes de la ficha del enemigo)
	ld hl,0d6c0h		;49b5
	xor a			;49b8
	jp L_4ABE		;49b9
L_49BC:
	call L_4A6D		;49bc
	call L_49D0		;49bf
	ret nc			;49c2
L_49C3:
	call 00a10h		;49c3   ; -> motor palabra_de_tabla_m
trozo_4abe:		; 0x4B96 a DE y 0x4ABE con A = 0
	push hl			;49c6   ; se guarda
	call L_4B96		;49c7   ; 0x4B96
	ex de,hl			;49ca   ; DE
	pop hl			;49cb   ; HL
	xor a			;49cc   ; 0
	jp L_4ABE		;49cd   ; 0x4ABE
L_49D0:
	ld hl,(0d6a4h)		;49d0   ; HL = 0xD6A4 tc_ficha+4 (trabajo: 10 bytes de la ficha del enemigo)
	inc hl			;49d3
	ld a,(ix+00bh)		;49d4   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;49d7   ; -> motor suma_a_hl_m
	ld a,(hl)			;49da
	and a			;49db
	ret z			;49dc
	dec a			;49dd
	push af			;49de
	call L_4B96		;49df
	pop af			;49e2
	scf			;49e3
	ret			;49e4
trozo_0c:		; 0x4A71; con +0C del enemigo: 0x49C3 con +0C - 1 y 0xD6A6
	call L_4A71		;49e5   ; 0x4A71
	ld a,(ix+00ch)		;49e8   ; +0C
	and a			;49eb   ; 0?
	ret z			;49ec   ; si: vuelve
	dec a			;49ed   ; - 1
	ld hl,(0d6a6h)		;49ee   ; 0xD6A6
	jr L_49C3		;49f1   ; 0x49C3
trozo_0d:		; 0x4A75; si 0xD68E no es 2, solo con +0D
	call L_4A75		;49f3   ; 0x4A75
	ld a,(0d68eh)		;49f6   ; 0xD68E
	cp 002h		;49f9   ; 2?
	jr z,L_4A01		;49fb   ; si
	and (ix+00dh)		;49fd   ; con +0D
	ret z			;4a00   ; 0: vuelve
L_4A01:
	ld hl,(0d6a8h)		;4a01   ; HL = 0xD6A8 tc_ficha+8 (trabajo: 10 bytes de la ficha del enemigo)
	jr trozo_4abe		;4a04
bloques_enemigo:		; Con 0x4A77 (B = 5 y 1): rellena la tabla de bloques (0xC318) con dos bytes (C, B) repetidos; con C = 1, 0x4A2A
	ld b,005h		;4a06   ; 5
	call L_4A77		;4a08   ; 0x4A77
	ret c			;4a0b   ; acarreo: vuelve
	push af			;4a0c   ; se guarda
	ld b,001h		;4a0d   ; 1
	call L_4A77		;4a0f   ; 0x4A77
	ld b,a			;4a12   ; B
	pop af			;4a13   ; A
	ld c,a			;4a14   ; C
	ld a,001h		;4a15   ; 1
	cp c			;4a17   ; C?
	jr z,L_4A2A		;4a18   ; si
	ld hl,(0c318h)		;4a1a   ; la tabla de bloques
	push hl			;4a1d   ; se guarda
	ld (hl),c			;4a1e   ; C
	inc hl			;4a1f   ; siguiente
	ld (hl),b			;4a20   ; B
	inc hl			;4a21   ; siguiente
	ex de,hl			;4a22   ; DE
	pop hl			;4a23   ; HL = la tabla
	ld bc,0037eh		;4a24   ; 0x37E mas
	ldir		;4a27   ; repetidos
	ret			;4a29   ; vuelve
L_4A2A:
	push bc			;4a2a   ; se guardan
	push bc			;4a2b
	ld hl,(0c318h)		;4a2c   ; la tabla
	push hl			;4a2f   ; se guarda
	ld (hl),c			;4a30   ; C
	inc hl			;4a31   ; siguiente
	ld (hl),b			;4a32   ; B
	inc hl			;4a33   ; siguiente
	ex de,hl			;4a34   ; DE
	pop hl			;4a35   ; HL
	ld bc,002feh		;4a36   ; 0x2FE mas
	ldir		;4a39   ; repetidos
	inc hl			;4a3b   ; +2
	inc hl			;4a3c
	inc de			;4a3d   ; +2
	inc de			;4a3e
	pop bc			;4a3f   ; BC
	ld (hl),05eh		;4a40   ; 0x5E
	inc hl			;4a42   ; siguiente
	ld (hl),b			;4a43   ; B
	dec hl			;4a44   ; HL
	ld bc,0003eh		;4a45   ; 0x3E mas
	ldir		;4a48   ; repetidos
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
trozo_0:		; 0x4A77 con B = 0 (acarreo: vuelve); 0x4A69 y 0xD685 = A
	ld b,000h		;4a5a   ; B = 0
	call L_4A77		;4a5c   ; 0x4A77
	ret c			;4a5f   ; acarreo: vuelve
	push af			;4a60   ; se guarda
	call L_4A69		;4a61   ; 0x4A69
	pop af			;4a64   ; A
	ld (0d685h),a		;4a65   ; 0xD685
	ret			;4a68   ; vuelve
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
	ld hl,(0d6b7h)		;4a77   ; HL = 0xD6B7 tc_d6b0+7 (trabajo del combate (la paleta del combate o un byte de lista))
	ld a,h			;4a7a
	or l			;4a7b
	jr z,L_4A8B		;4a7c
	ld a,b			;4a7e   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;4a7f   ; -> motor suma_a_hl_m
	ld a,(hl)			;4a82
	ld (0d685h),a		;4a83   ; 0xD685 tc_d685 = A (trabajo del combate)
	ld (0d6b9h),a		;4a86   ; 0xD6B9 tc_d6b0+9 = A (trabajo del combate (la paleta del combate o un byte de lista))
	and a			;4a89
	ret			;4a8a
L_4A8B:
	scf			;4a8b
	ret			;4a8c
enemigo_especial_dibujo:		; HL = la lista de los enemigos 0x45 (0x4AAC), 0x46 (0x4AB2) o 0x47 (0x4AB8); 0 los demas
	ld a,(ix+001h)		;4a8d   ; el enemigo
	ld hl,04aach		;4a90   ; la del 0x45
	cp 045h		;4a93   ; 0x45?
	jr z,L_4AA8		;4a95   ; si
	ld hl,04ab2h		;4a97   ; la del 0x46
	cp 046h		;4a9a   ; 0x46?
	jr z,L_4AA8		;4a9c   ; si
	ld hl,04ab8h		;4a9e   ; la del 0x47
	cp 047h		;4aa1   ; 0x47?
	jr z,L_4AA8		;4aa3   ; si
	ld hl,00000h		;4aa5   ; ninguna
L_4AA8:
	ld (0d6b7h),hl		;4aa8   ; 0xD6B7 tc_d6b0+7 = HL (trabajo del combate (la paleta del combate o un byte de lista))
	ret			;4aab

; ----------------------------------------------------------------------
; DATOS listas_45_47: Las listas de dibujo de los enemigos 0x45 (0x4AAC), 0x46
;   (0x4AB2) y 0x47 (0x4AB8): 6 bytes cada una
;   0x4aac..0x4abe  (18 bytes)
DATA_listas_45_47:
	defb 021h,020h,020h,020h,000h,002h	; 4aac
	defb 000h,000h,000h,000h,000h,002h	; 4ab2
	defb 060h,001h,021h,021h,000h,001h	; 4ab8

; ======================================================================
; CODIGO 0x4abe..0x4e78  (954 bytes)
; ======================================================================


L_4ABE:
	ld (0d6b6h),a		;4abe   ; 0xD6B6 tc_d6b0+6 = A (trabajo del combate (la paleta del combate o un byte de lista))
	ld (0d6b2h),de		;4ac1   ; 0xD6B2 tc_d6b0+2 = DE (trabajo del combate (la paleta del combate o un byte de lista))
lista_4cee:		; Cada byte de HL hasta 0xFF a 0xD6B0 y 0x4CEE
	ld a,(hl)			;4ac5   ; el byte
	cp 0ffh		;4ac6   ; 0xFF?
	ret z			;4ac8   ; el final
	push hl			;4ac9   ; se guarda
	ld (0d6b0h),a		;4aca   ; 0xD6B0
	call L_4CEE		;4acd   ; 0x4CEE
	pop hl			;4ad0   ; HL
	inc hl			;4ad1   ; siguiente
	jr lista_4cee		;4ad2   ; otro
L_4AD4:
	ld b,a			;4ad4
	ld a,(0d6b6h)		;4ad5   ; A = 0xD6B6 tc_d6b0+6 (trabajo del combate (la paleta del combate o un byte de lista))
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
	ld a,(0d6b9h)		;4aeb   ; A = 0xD6B9 tc_d6b0+9 (trabajo del combate (la paleta del combate o un byte de lista))
	jr L_4AF3		;4aee
L_4AF0:
	ld a,(0d685h)		;4af0   ; A = 0xD685 tc_d685 (trabajo del combate)
L_4AF3:
	or b			;4af3
	ld (0d6b4h),a		;4af4   ; 0xD6B4 tc_d6b0+4 = A (trabajo del combate (la paleta del combate o un byte de lista))
	jr L_4AFF		;4af7
L_4AF9:
	ld a,(0d685h)		;4af9   ; A = 0xD685 tc_d685 (trabajo del combate)
	ld (0d6b4h),a		;4afc   ; 0xD6B4 tc_d6b0+4 = A (trabajo del combate (la paleta del combate o un byte de lista))
L_4AFF:
	call L_4B12		;4aff   ; uno
	inc de			;4b02   ; +2...
	inc de			;4b03   ; ...en DE
	call L_4B12		;4b04   ; otro
	ex de,hl			;4b07   ; HL = DE
	ld bc,0003eh		;4b08   ; +62: la fila siguiente
	add hl,bc			;4b0b   ; sumado
	ex de,hl			;4b0c   ; DE
	call L_4B12		;4b0d   ; otro
	inc de			;4b10   ; +2...
	inc de			;4b11   ; ...en DE
L_4B12:
	call L_4B32		;4b12
	jr c,L_4B22		;4b15
	ld a,(hl)			;4b17
	and a			;4b18
	jr z,L_4B22		;4b19
	ld (de),a			;4b1b
	inc de			;4b1c
	ld a,(0d6b4h)		;4b1d   ; A = 0xD6B4 tc_d6b0+4 (trabajo del combate (la paleta del combate o un byte de lista))
	ld (de),a			;4b20
	dec de			;4b21
L_4B22:
	ld a,(0d6b4h)		;4b22   ; A = 0xD6B4 tc_d6b0+4 (trabajo del combate (la paleta del combate o un byte de lista))
	ld b,a			;4b25
	and 01eh		;4b26
	jr z,L_4B30		;4b28
	ld a,b			;4b2a
	add a,002h		;4b2b
	ld (0d6b4h),a		;4b2d   ; 0xD6B4 tc_d6b0+4 = A (trabajo del combate (la paleta del combate o un byte de lista))
L_4B30:
	inc hl			;4b30
	ret			;4b31
L_4B32:
	push hl			;4b32
	and a			;4b33
	ld hl,(0c318h)		;4b34   ; HL = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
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
	call rejilla_sitio		;4b4c
	ld de,(0c318h)		;4b4f   ; DE = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	add hl,de			;4b53
	ld (0d68ch),hl		;4b54
	ret			;4b57
sitio_d68c:		; DE = 0xD68C + 2 x lo que da 0x4B63
	call rejilla_sitio		;4b58   ; 0x4B63
	add hl,hl			;4b5b   ; x 2
	ld de,(0d68ch)		;4b5c   ; 0xD68C
	add hl,de			;4b60   ; sumado
	ex de,hl			;4b61   ; DE
	ret			;4b62   ; vuelve
rejilla_sitio:		; HL = (E x 32 + D) x 2
	ld a,d			;4b63   ; A = lo que se suma a HL (suma_a_hl)
	ld l,e			;4b64   ; L = E
	ld h,000h		;4b65   ; H = 0
	add hl,hl			;4b67   ; x 32
	add hl,hl			;4b68
	add hl,hl			;4b69
	add hl,hl			;4b6a
	add hl,hl			;4b6b
	call 009f5h		;4b6c   ; -> motor suma_a_hl_m | + D
	add hl,hl			;4b6f   ; x 2
	ret			;4b70   ; vuelve
L_4B71:
	and a			;4b71
	ret z			;4b72
	push hl			;4b73
	dec a			;4b74   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0d690h		;4b75
	call 009f5h		;4b78   ; -> motor suma_a_hl_m
	ld a,(hl)			;4b7b
	pop hl			;4b7c
	and a			;4b7d
	ret			;4b7e
L_4B7F:
	ld e,(ix+00eh)		;4b7f
	ld d,(ix+00fh)		;4b82
	ld hl,0d690h		;4b85
	ld b,010h		;4b88
bits_a_bytes:		; Los B bits de DE (del 0 en adelante) a B bytes de HL (0 o 1)
	ld a,e			;4b8a   ; E
	and 001h		;4b8b   ; el bit 0
	ld (hl),a			;4b8d   ; a HL
	inc hl			;4b8e   ; siguiente
	rr d		;4b8f   ; DE...
	rr e		;4b91   ; ...a la derecha
	djnz bits_a_bytes		;4b93   ; quedan
	ret			;4b95   ; vuelve
L_4B96:
	ld a,0ffh		;4b96
L_4B98:
	cp (hl)			;4b98
	inc hl			;4b99
	jr nz,L_4B98		;4b9a
	ret			;4b9c
L_4B9D:
	push af			;4b9d
	call L_4BD4		;4b9e
	pop af			;4ba1
parte_dibujo:		; Dibuja la parte A (0x4909, 0x4916): con 0x2020 en BC alterno, 0x4BEB; si 0x492D lo pide, tambien la otra mitad (0x491B)
	push af			;4ba2   ; se guarda
	call enemigo_area		;4ba3   ; 0x4909
	push hl			;4ba6   ; se guarda
	call L_4916		;4ba7   ; 0x4916
	pop bc			;4baa   ; BC
	pop af			;4bab   ; A
	ld d,000h		;4bac   ; D = 0
	exx			;4bae   ; los alternos
	ld bc,02020h		;4baf   ; 0x2020
	exx			;4bb2   ; los normales
	push af			;4bb3   ; se guardan
	push bc			;4bb4
	call dibuja_trozos		;4bb5   ; dibuja
	pop bc			;4bb8   ; se recuperan
	pop af			;4bb9
	push af			;4bba   ; se guardan
	push bc			;4bbb
	call L_492D		;4bbc   ; 0x492D
	pop bc			;4bbf   ; se recuperan
	pop hl			;4bc0
	ld a,h			;4bc1   ; A
	jr z,L_4BD0		;4bc2   ; no: ya esta
	push af			;4bc4   ; se guardan
	push bc			;4bc5
	call L_491B		;4bc6   ; 0x491B
	pop bc			;4bc9   ; se recuperan
	pop af			;4bca
	ld d,000h		;4bcb   ; D = 0
	call dibuja_trozos		;4bcd   ; dibuja
L_4BD0:
	call sitio_trozo		;4bd0
	ret			;4bd3
L_4BD4:
	ld a,(ix+008h)		;4bd4
	bit 0,a		;4bd7
	jr nz,L_4BDC		;4bd9
	dec a			;4bdb
L_4BDC:
	ld e,a			;4bdc
	ld a,(ix+009h)		;4bdd
	bit 0,a		;4be0
	jr nz,L_4BE5		;4be2
	dec a			;4be4
L_4BE5:
	ld d,a			;4be5
	ld (0c2fch),de		;4be6
	ret			;4bea
dibuja_trozos:		; Busca los trozos (0x4CB7) y dibuja cada uno (0x4C29) hasta que no quedan
	push af			;4beb   ; se guardan
	push bc			;4bec
	exx			;4bed   ; los alternos
	push bc			;4bee   ; se guarda
	exx			;4bef   ; los normales
	call trozo_busca		;4bf0   ; el siguiente
	exx			;4bf3   ; los alternos
	pop bc			;4bf4   ; se recupera
	exx			;4bf5   ; los normales
	jr c,L_4BFF		;4bf6   ; no hay: acaba
	call trozo_dibuja		;4bf8   ; se dibuja
	pop bc			;4bfb   ; se recuperan
	pop af			;4bfc
	jr dibuja_trozos		;4bfd   ; otro
L_4BFF:
	pop af			;4bff
	pop af			;4c00
	ret			;4c01
sitio_trozo:		; HL = el sitio del trozo: si BC' es 0x2020, la mitad de 0xC2FC (0x4C18) y acarreo
	exx			;4c02   ; los alternos
	and a			;4c03   ; sin acarreo
	ld hl,02020h		;4c04   ; 0x2020
	sbc hl,bc		;4c07   ; igual?
	jr nz,sitio_de		;4c09   ; no
	ld bc,(0c2fch)		;4c0b   ; 0xC2FC
	srl c		;4c0f   ; la mitad
	srl b		;4c11   ; la mitad
	call sitio_de		;4c13   ; el sitio
	scf			;4c16   ; acarreo
	ret			;4c17   ; vuelve
sitio_de:		; HL = el sitio del enemigo (+6/+7) + 2 x (C, B)
	and a			;4c18   ; sin acarreo
	rl b		;4c19   ; x 2
	rl c		;4c1b   ; x 2
	ld a,(ix+006h)		;4c1d   ; +6...
	add a,c			;4c20   ; ...+ C
	ld l,a			;4c21   ; L
	ld a,(ix+007h)		;4c22   ; +7...
	add a,b			;4c25   ; ...+ B
	ld h,a			;4c26   ; H
	and a			;4c27   ; sin acarreo
	ret			;4c28   ; vuelve
trozo_dibuja:		; Dibuja un trozo: con 0xC2FC, x 2, las dos mitades (0x4C67) comparadas y 0x4C50
	push hl			;4c29   ; se guardan
	push de			;4c2a
	push bc			;4c2b
	exx			;4c2c   ; los alternos
	pop hl			;4c2d   ; HL = BC
	ld de,(0c2fch)		;4c2e   ; 0xC2FC
	push hl			;4c32   ; se guardan
	push bc			;4c33
	add hl,hl			;4c34   ; x 2
	and a			;4c35   ; sin acarreo
	rl b		;4c36   ; B x 2
	and a			;4c38   ; sin acarreo
	rl c		;4c39   ; C x 2
	push bc			;4c3b   ; se guarda
	call L_4C67		;4c3c   ; una
	pop hl			;4c3f   ; HL
	ld b,a			;4c40   ; B
	push bc			;4c41   ; se guarda
	call L_4C67		;4c42   ; otra
	pop bc			;4c45   ; BC
	cp b			;4c46   ; compara
	pop bc			;4c47   ; BC
	pop hl			;4c48   ; HL
	call L_4C50		;4c49   ; 0x4C50
	exx			;4c4c   ; los normales
	pop de			;4c4d   ; se recuperan
	pop hl			;4c4e
	ret			;4c4f   ; vuelve
L_4C50:
	call z,azar_r		;4c50
	ret c			;4c53
	ld c,l			;4c54
	ld b,h			;4c55
	ret			;4c56
azar_r:		; A = R + B + H + L (al reves si es impar)
	ld a,r		;4c57   ; el registro R
	add a,b			;4c59   ; + B
	add a,h			;4c5a   ; + H
	add a,l			;4c5b   ; + L
	bit 0,a		;4c5c   ; impar?
	jr z,L_4C62		;4c5e   ; no
	neg		;4c60   ; al reves
L_4C62:
	and 007h		;4c62
	cp 005h		;4c64
	ret			;4c66
L_4C67:
	push de			;4c67
	ld a,h			;4c68
	sub d			;4c69
	jr nc,L_4C6E		;4c6a
	neg		;4c6c
L_4C6E:
	ld d,a			;4c6e
	ld a,l			;4c6f
	sub e			;4c70
	jr nc,L_4C75		;4c71
	neg		;4c73
L_4C75:
	add a,d			;4c75
	pop de			;4c76
	ret			;4c77
L_4C78:
	ld (0c2fch),de		;4c78
	jp parte_dibujo		;4c7c
L_4C7F:
	push hl			;4c7f
	call L_4916		;4c80
	ex de,hl			;4c83
	pop hl			;4c84
	jr rejilla_byte		;4c85
parte_en:		; La parte que hay en el punto HL del enemigo (0x492D, 0x491B)
	push hl			;4c87   ; se guarda
	call L_492D		;4c88   ; 0x492D
	pop hl			;4c8b   ; HL
	jr z,L_4CB5		;4c8c   ; no
	push hl			;4c8e   ; se guarda
	call L_491B		;4c8f   ; 0x491B
	ex de,hl			;4c92   ; DE
	pop hl			;4c93   ; HL
rejilla_byte:		; El byte de la rejilla DE en el punto HL / 2 (fila x ancho + columna) si cae dentro del enemigo (+8 alto, +9 ancho)
	srl h		;4c94   ; / 2
	srl l		;4c96   ; / 2
	ld a,l			;4c98   ; la fila
	cp (ix+008h)		;4c99   ; dentro?
	jr nc,L_4CB5		;4c9c   ; no
	ld a,h			;4c9e   ; la columna
	cp (ix+009h)		;4c9f   ; dentro?
	jr nc,L_4CB5		;4ca2   ; no
	push de			;4ca4   ; se guardan
	push hl			;4ca5
	ld h,(ix+009h)		;4ca6   ; el ancho
	call 00a3ah		;4ca9   ; -> motor multiplica | x la fila
	pop af			;4cac   ; A = la columna
	call 009f5h		;4cad   ; -> motor suma_a_hl_m | + la columna
	pop de			;4cb0   ; DE
	add hl,de			;4cb1   ; + la rejilla
	ld a,(hl)			;4cb2   ; el byte
	and a			;4cb3   ; 0?
	ret			;4cb4   ; vuelve
L_4CB5:
	xor a			;4cb5
	ret			;4cb6
trozo_busca:		; Busca en la rejilla HL (B x C) la casilla con el numero E (bits 0-4) por D-esima vez: BC = su columna y fila, D + 1 y sin acarreo; acarreo si no
	push de			;4cb7   ; se guardan
	push hl			;4cb8
	push bc			;4cb9
	exx			;4cba   ; los alternos
	pop bc			;4cbb   ; BC'
	exx			;4cbc   ; los normales
	ld e,a			;4cbd   ; E = el numero
	inc d			;4cbe   ; D + 1
L_4CBF:
	push bc			;4cbf
L_4CC0:
	ld a,(hl)			;4cc0   ; la casilla
	and 01fh		;4cc1   ; el numero
	cp e			;4cc3   ; E?
	jr nz,L_4CC9		;4cc4   ; no
	dec d			;4cc6   ; una menos
	jr z,L_4CD4		;4cc7   ; esta
L_4CC9:
	inc hl			;4cc9   ; siguiente
	djnz L_4CC0		;4cca   ; quedan
	pop bc			;4ccc   ; BC
	dec c			;4ccd   ; una fila menos
	jr nz,L_4CBF		;4cce   ; quedan
	pop hl			;4cd0   ; se recuperan
	pop de			;4cd1
	scf			;4cd2   ; acarreo
	ret			;4cd3   ; vuelve
L_4CD4:
	ld a,(hl)			;4cd4   ; la casilla
	pop de			;4cd5   ; se quita
	pop de			;4cd6   ; DE = el principio
	and a			;4cd7   ; sin acarreo
	sbc hl,de		;4cd8   ; el sitio
	ex de,hl			;4cda   ; DE
	push af			;4cdb   ; se guarda
	exx			;4cdc   ; los alternos
	ld a,c			;4cdd   ; C'
	exx			;4cde   ; los normales
	sub c			;4cdf   ; - C
	ld c,a			;4ce0   ; C = la columna
	exx			;4ce1   ; los alternos
	ld a,b			;4ce2   ; B'
	exx			;4ce3   ; los normales
	sub b			;4ce4   ; - B
	ld b,a			;4ce5   ; B = la fila
	pop af			;4ce6   ; A
	ex af,af'			;4ce7   ; A'
	pop af			;4ce8   ; D
	ld d,a			;4ce9   ; D
	ex af,af'			;4cea   ; A
	inc d			;4ceb   ; + 1
	and a			;4cec   ; sin acarreo
	ret			;4ced   ; vuelve
L_4CEE:
	ld hl,(0d680h)		;4cee   ; HL = 0xD680 tc_d680 (trabajo del combate (un sitio o un puntero))
	ld a,(0d6b0h)		;4cf1   ; A = 0xD6B0 tc_d6b0 (trabajo del combate (la paleta del combate o un byte de lista))
	bit 7,a		;4cf4
	jr nz,L_4D30		;4cf6
	ld a,(0d6b6h)		;4cf8   ; A = 0xD6B6 tc_d6b0+6 (trabajo del combate (la paleta del combate o un byte de lista))
	and a			;4cfb
	jr nz,L_4D08		;4cfc
	ld a,(0d6b0h)		;4cfe   ; A = 0xD6B0 tc_d6b0 (trabajo del combate (la paleta del combate o un byte de lista))
	and 07fh		;4d01
	call L_4B71		;4d03
	jr nz,L_4D30		;4d06
L_4D08:
	ld bc,(0d683h)		;4d08   ; BC = 0xD683 tc_d683 (trabajo del combate)
	call L_4D56		;4d0c
L_4D0F:
	ld a,(0d6b0h)		;4d0f   ; A = 0xD6B0 tc_d6b0 (trabajo del combate (la paleta del combate o un byte de lista))
	and 07fh		;4d12
	ld bc,(0d683h)		;4d14   ; BC = 0xD683 tc_d683 (trabajo del combate)
	call L_4D5E		;4d18
	ret c			;4d1b
	push hl			;4d1c
	push af			;4d1d
	ld d,b			;4d1e
	ld e,c			;4d1f
	call sitio_d68c		;4d20
	ld hl,(0d6b2h)		;4d23   ; HL = 0xD6B2 tc_d6b0+2 (trabajo del combate (la paleta del combate o un byte de lista))
	pop af			;4d26
	call L_4AD4		;4d27
	pop hl			;4d2a
	call L_4D49		;4d2b
	jr L_4D0F		;4d2e
L_4D30:
	ld bc,(0d683h)		;4d30   ; BC = 0xD683 tc_d683 (trabajo del combate)
	call L_4D56		;4d34
L_4D37:
	ld a,(0d6b0h)		;4d37   ; A = 0xD6B0 tc_d6b0 (trabajo del combate (la paleta del combate o un byte de lista))
	and 07fh		;4d3a
	ld bc,(0d683h)		;4d3c   ; BC = 0xD683 tc_d683 (trabajo del combate)
	call L_4D5E		;4d40
	ret c			;4d43
	call L_4D49		;4d44
	jr L_4D37		;4d47
L_4D49:
	push hl			;4d49
	ld hl,(0d6b2h)		;4d4a   ; HL = 0xD6B2 tc_d6b0+2 (trabajo del combate (la paleta del combate o un byte de lista))
	inc hl			;4d4d
	inc hl			;4d4e
	inc hl			;4d4f
	inc hl			;4d50
	ld (0d6b2h),hl		;4d51   ; 0xD6B2 tc_d6b0+2 = HL (trabajo del combate (la paleta del combate o un byte de lista))
	pop hl			;4d54
	ret			;4d55
L_4D56:
	ld (0d6bah),hl		;4d56   ; 0xD6BA tc_d6b0+10 = HL (trabajo del combate (la paleta del combate o un byte de lista))
	ld (0d6bch),bc		;4d59   ; 0xD6BC tc_d6b0+12 = BC (trabajo del combate (la paleta del combate o un byte de lista))
	ret			;4d5d
L_4D5E:
	push hl			;4d5e
	ld hl,(0d6bah)		;4d5f   ; HL = 0xD6BA tc_d6b0+10 (trabajo del combate (la paleta del combate o un byte de lista))
	push bc			;4d62
	exx			;4d63
	pop bc			;4d64
	exx			;4d65
	ld e,a			;4d66
	ld a,(0d6bch)		;4d67   ; A = 0xD6BC tc_d6b0+12 (trabajo del combate (la paleta del combate o un byte de lista))
	and a			;4d6a
	jr z,L_4D83		;4d6b
	ld c,a			;4d6d
	push bc			;4d6e
	ld a,(0d6bdh)		;4d6f   ; A = 0xD6BD tc_d6b0+13 (trabajo del combate (la paleta del combate o un byte de lista))
	ld b,a			;4d72
	jr L_4D76		;4d73
L_4D75:
	push bc			;4d75
L_4D76:
	ld a,(hl)			;4d76   ; la casilla
	and 01fh		;4d77   ; el numero
	cp e			;4d79   ; E?
	jr z,L_4D86		;4d7a   ; si
	inc hl			;4d7c   ; siguiente
	djnz L_4D76		;4d7d   ; quedan
	pop bc			;4d7f   ; BC
	dec c			;4d80   ; una fila menos
	jr nz,L_4D75		;4d81   ; quedan
L_4D83:
	pop hl			;4d83
	scf			;4d84
	ret			;4d85
L_4D86:
	ld a,(hl)			;4d86
	pop de			;4d87
	dec b			;4d88
	ld (0d6bch),bc		;4d89   ; 0xD6BC tc_d6b0+12 = BC (trabajo del combate (la paleta del combate o un byte de lista))
	jr nz,L_4D94		;4d8d
	dec e			;4d8f
	ld (0d6bch),de		;4d90   ; 0xD6BC tc_d6b0+12 = DE (trabajo del combate (la paleta del combate o un byte de lista))
L_4D94:
	inc b			;4d94   ; B + 1
	inc hl			;4d95   ; siguiente
	ld (0d6bah),hl		;4d96   ; 0xD6BA = HL
	push af			;4d99   ; se guarda
	exx			;4d9a   ; los alternos
	ld a,c			;4d9b   ; C'
	exx			;4d9c   ; los normales
	sub c			;4d9d   ; - C
	ld c,a			;4d9e   ; C
	exx			;4d9f   ; los alternos
	ld a,b			;4da0   ; B'
	exx			;4da1   ; los normales
	sub b			;4da2   ; - B
	ld b,a			;4da3   ; B
	pop af			;4da4   ; A
	pop hl			;4da5   ; HL
	and a			;4da6   ; sin acarreo
	ret			;4da7   ; vuelve
L_4DA8:
	ret			;4da8
L_4DA9:
	call 02c54h		;4da9   ; -> motor L_2C54
	call L_4DCC		;4dac
	call L_4E1B		;4daf
	call L_4DB6		;4db2
	ret			;4db5
L_4DB6:
	call ventanas_combate		;4db6
	xor a			;4db9
	ld (0c160h),a		;4dba   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	call L_4DC5		;4dbd
	ld a,001h		;4dc0
	ld (0c160h),a		;4dc2   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
L_4DC5:
	call L_4E72		;4dc5
	call L_4E97		;4dc8
	ret			;4dcb
L_4DCC:
	ld hl,00000h		;4dcc
	ld bc,00080h		;4dcf
	ld a,0ffh		;4dd2
	jp fb6_y_fc9		;4dd4
L_4DD7:
	ld a,(0c028h)		;4dd7   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;4dda
	ld (0c160h),a		;4ddc   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	ld hl,00000h		;4ddf
	ld de,00080h		;4de2
	jp L_4FB9		;4de5
ventanas_combate:		; 0x4E10 en las paginas 0 y 1, 0x4E07 y dos lineas (0x2F9C) en (0, 0xBA) de 0x1A y (0, 0xA1) de 0x18
	ld d,000h		;4de8   ; la pagina 0
	call L_4E10		;4dea   ; 0x4E10
	ld d,001h		;4ded   ; la pagina 1
	call L_4E10		;4def   ; 0x4E10
	call L_4E07		;4df2   ; 0x4E07
	ld hl,000bah		;4df5   ; (0, 0xBA)
	ld bc,0001ah		;4df8   ; 0x1A
	call 02f9ch		;4dfb   ; -> motor cifras_b | 0x2F9C
	ld hl,000a1h		;4dfe   ; (0, 0xA1)
	ld bc,00018h		;4e01   ; 0x18
	jp 02f9ch		;4e04   ; -> motor cifras_b | 0x2F9C
L_4E07:
	ld hl,00081h		;4e07
	ld bc,0001fh		;4e0a
	jp 02f9ch		;4e0d   ; -> motor cifras_b
L_4E10:
	ld hl,00080h		;4e10   ; HL = el sitio (x, y) (rellena)
	ld bc,00054h		;4e13   ; BC = ancho x alto (rellena)
	ld a,0ffh		;4e16   ; A = el byte de color (dos puntos) (rellena)
	jp 00ed0h		;4e18   ; -> motor rellena
L_4E1B:
	xor a			;4e1b
	call L_4E21		;4e1c
	ld a,001h		;4e1f
L_4E21:
	ld (0c160h),a		;4e21   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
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
	ld (0d680h),hl		;4e39   ; 0xD680 tc_d680 = HL (trabajo del combate (un sitio o un puntero))
	ld hl,0d682h		;4e3c   ; HL apunta a 0xD682 tc_d682 (trabajo del combate)
	ld de,0d683h		;4e3f   ; DE apunta a 0xD683 tc_d683 (trabajo del combate)
	ld bc,0001fh		;4e42
	ld (hl),a			;4e45
	ldir		;4e46
	ld a,000h		;4e48
	ld (de),a			;4e4a
	ld hl,0d680h		;4e4b   ; HL apunta a 0xD680 tc_d680 (trabajo del combate (un sitio o un puntero))
	jp 02f50h		;4e4e   ; -> motor L_2F50
L_4E51:
	ld de,00078h		;4e51
	ld b,020h		;4e54
L_4E56:
	push de			;4e56
	push bc			;4e57
	ld hl,0f838h		;4e58   ; HL = desde (x, y) (copia_hmmm)
	ld bc,00808h		;4e5b   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c160h)		;4e5e   ; A = 0xC160 pagina_cifras (la pagina donde se escriben las cifras)
	add a,a			;4e61
	add a,a			;4e62
	or 002h		;4e63   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;4e65   ; -> motor copia_hmmm_nucleo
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
; DATOS texto_4e78: Texto que escribe 0x4E72 (letras del juego y 0x01 de
;   separador)
;   0x4e78..0x4e97  (31 bytes)
DATA_texto_4e78:
	defb 0beh,008h,0f1h,0e8h,0e5h,001h,0beh,028h,0e8h,0eah,0ebh,0e7h,001h,0c9h,00ch,0edh	; 4e78  .......(........
	defb 0eeh,0efh,001h,0c9h,048h,0f0h,0e7h,0ebh,001h,0c9h,084h,0edh,0f1h,0f0h,000h	; 4e88  ....H..........

; ======================================================================
; CODIGO 0x4e97..0x4e9d  (6 bytes)
; ======================================================================


L_4E97:
	ld hl,04e9dh		;4e97
	jp 02f50h		;4e9a   ; -> motor L_2F50

; ----------------------------------------------------------------------
; DATOS texto_4e9d: Texto que escribe 0x4E97 (letras del juego y 0x01 de
;   separador)
;   0x4e9d..0x4ec2  (37 bytes)
DATA_texto_4e9d:
	defb 0a4h,008h,0e7h,0e4h,0e7h,001h,0a4h,028h,0e8h,0eah,0ebh,0e7h,001h,0aeh,00ch,0edh	; 4e9d  .......(........
	defb 0eeh,0efh,001h,0aeh,048h,0f0h,0e7h,0ebh,001h,0aeh,084h,0edh,0f1h,0f0h,001h,0aeh	; 4ead  ....H...........
	defb 0c0h,0e5h,0f2h,0f2h,000h	; 4ebd

; ======================================================================
; CODIGO 0x4ec2..0x51f2  (816 bytes)
; ======================================================================


L_4EC2:
	call L_4EFF		;4ec2
	call 034e6h		;4ec5   ; -> motor str_de_nivel
	call 00b65h		;4ec8   ; -> motor a_bcd
	ld (0c0b9h),de		;4ecb   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4ecf
	ld de,028c9h		;4ed2
	call 02fc5h		;4ed5   ; -> motor L_2FC5
	ld a,(0c2c7h)		;4ed8
	call 00b65h		;4edb   ; -> motor a_bcd
	ld (0c0b9h),de		;4ede   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4ee2
	ld de,064c9h		;4ee5
	call 02fc5h		;4ee8   ; -> motor L_2FC5
	call 03506h		;4eeb   ; -> motor spd_de_nivel
	call 00b65h		;4eee   ; -> motor a_bcd
	ld (0c0b9h),de		;4ef1   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4ef5
	ld de,0a0c9h		;4ef8
	call 02fc5h		;4efb   ; -> motor L_2FC5
	ret			;4efe
L_4EFF:
	ld a,(0ce81h)		;4eff   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	call 00b65h		;4f02   ; -> motor a_bcd
	ld (0c0b9h),de		;4f05   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4f09
	ld de,0d8beh		;4f0c
	jp 02fc5h		;4f0f   ; -> motor L_2FC5
L_4F12:
	ld a,(ix+020h)		;4f12
	call 00b65h		;4f15   ; -> motor a_bcd
	ld (0c0b9h),de		;4f18   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4f1c
	ld de,0d8a4h		;4f1f
	call 02fc5h		;4f22   ; -> motor L_2FC5
	call arma_enemigo_mayor		;4f25
	call 00b65h		;4f28   ; -> motor a_bcd
	ld (0c0b9h),de		;4f2b   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4f2f
	ld hl,0c0bah		;4f32
	ld de,028aeh		;4f35
	call 02fc5h		;4f38   ; -> motor L_2FC5
	ld a,(ix+023h)		;4f3b
	call 00b65h		;4f3e   ; -> motor a_bcd
	ld (0c0b9h),de		;4f41   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4f45
	ld de,064aeh		;4f48
	call 02fc5h		;4f4b   ; -> motor L_2FC5
	ld a,(ix+021h)		;4f4e
	call 00b65h		;4f51   ; -> motor a_bcd
	ld (0c0b9h),de		;4f54   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4f58
	ld de,0a0aeh		;4f5b
	call 02fc5h		;4f5e   ; -> motor L_2FC5
	ld a,(ix+022h)		;4f61
	call 00b65h		;4f64   ; -> motor a_bcd
	ld (0c0b9h),de		;4f67   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld hl,0c0bah		;4f6b
	ld de,0dcaeh		;4f6e
	call 02fc5h		;4f71   ; -> motor L_2FC5
	ret			;4f74
arma_enemigo_mayor:		; A = el mayor de lo que dan las armas 1, 2 y 3 del enemigo (0x9270)
	ld a,001h		;4f75   ; la 1
	call 09270h		;4f77   ; -> combate arma_enemigo | su valor
	push af			;4f7a   ; se guarda
	ld a,002h		;4f7b   ; la 2
	call 09270h		;4f7d   ; -> combate arma_enemigo | su valor
	pop bc			;4f80   ; el de la 1
	cp b			;4f81   ; mayor?
	jr nc,arma_3_mayor		;4f82   ; si
	ld a,b			;4f84   ; el de la 1
arma_3_mayor:		; El mayor con el de la arma 3
	push af			;4f85   ; se guarda
	ld a,003h		;4f86   ; la 3
	call 09270h		;4f88   ; -> combate arma_enemigo | su valor
	pop bc			;4f8b   ; el de antes
	cp b			;4f8c   ; mayor?
	jr nc,L_4F90		;4f8d   ; si
	ld a,b			;4f8f   ; el de antes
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
fb6_y_fc9:		; 0x4FB6 y 0x4FC9 (DE y HL guardados)
	push hl			;4fad   ; se guardan
	push bc			;4fae
	call L_4FB6		;4faf   ; 0x4FB6
	pop de			;4fb2   ; DE
	pop hl			;4fb3   ; HL
	jr L_4FC9		;4fb4   ; 0x4FC9
L_4FB6:
	jp 00dfbh		;4fb6   ; -> motor hmmc_dos
L_4FB9:
	ld a,(0c2f9h)		;4fb9
	or a			;4fbc
	ld c,003h		;4fbd
	jr z,L_4FC3		;4fbf
	ld c,001h		;4fc1
L_4FC3:
	ld a,(0c160h)		;4fc3   ; A = la pagina (marco)
	jp 00ea2h		;4fc6   ; -> motor marco_nucleo
L_4FC9:
	ld a,(0c2f9h)		;4fc9
	or a			;4fcc
	ld c,003h		;4fcd
	jr z,L_4FD3		;4fcf
	ld c,001h		;4fd1
L_4FD3:
	jp 00e18h		;4fd3   ; -> motor marco_dos
L_4FD6:
	ld (0c2a8h),a		;4fd6
	jr cuadro_combate		;4fd9
L_4FDB:
	ld (0c2a8h),a		;4fdb
	call L_5191		;4fde
cuadro_combate:		; Un cuadro del combate segun 0xC2A8: 0xC2F9 baja; bit 7: 0x5019, cambio de pagina y 0x5029; bit 0: 0x1080 y 0x107A; sin el bit 7, espera un cuadro
	push hl			;4fe1   ; se guardan
	push de			;4fe2
	push bc			;4fe3
	push ix		;4fe4
	call c2f9_baja		;4fe6   ; 0xC2F9
	ld a,(0c2a8h)		;4fe9   ; 0xC2A8
	rla			;4fec   ; bit 7?
	call c,campo_pinta		;4fed   ; si: 0x5019
	ld a,(0c2a8h)		;4ff0   ; 0xC2A8
	rra			;4ff3   ; bit 0?
	call c,01080h		;4ff4   ; -> motor L_1080 | si: 0x1080
	ld a,(0c2a8h)		;4ff7   ; 0xC2A8
	rra			;4ffa   ; bit 0?
	call c,0107ah		;4ffb   ; -> motor L_107A | si: 0x107A
	ld a,(0c2a8h)		;4ffe   ; 0xC2A8
	rla			;5001   ; bit 7?
	call c,0375fh		;5002   ; -> motor cambia_pagina | si: cambia de pagina
	ld a,(0c2a8h)		;5005   ; 0xC2A8
	rla			;5008   ; bit 7?
	call nc,005bdh		;5009   ; -> motor espera_cuadro_m | no: un cuadro
	ld a,(0c2a8h)		;500c   ; 0xC2A8
	rla			;500f   ; bit 7?
	call c,L_5029		;5010   ; si: 0x5029
	pop ix		;5013
	pop bc			;5015
	pop de			;5016
	pop hl			;5017
	ret			;5018
campo_pinta:		; 0x5035, la tabla de bloques del fondo, los enemigos, 0x505B y espera al VDP
	call L_5035		;5019   ; 0x5035
	call fondo_bloques		;501c   ; el fondo
	call enemigos_dibujan		;501f   ; los enemigos
	call L_505B		;5022   ; 0x505B
	call 00dc2h		;5025   ; -> motor L_0DC2 | espera al VDP
	ret			;5028   ; vuelve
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
	ld a,(0c028h)		;503a   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;503d
	jp L_4E21		;503f
c2f9_baja:		; Si 0xC2F9 esta puesto y 0xC767 es 0, 0xC2F9 = 0
	ld hl,0c2f9h		;5042   ; 0xC2F9
	ld a,(hl)			;5045   ; A
	or a			;5046   ; 0?
	ret z			;5047   ; si: vuelve
	ld a,(0c767h)		;5048   ; 0xC767
	or a			;504b   ; 0?
	ret nz			;504c   ; no: vuelve
	ld (hl),a			;504d   ; 0xC2F9 = 0
	ret			;504e   ; vuelve
L_504F:
	ld a,080h		;504f
	ld (0c2a8h),a		;5051
	call campo_pinta		;5054
	call L_5191		;5057
	ret			;505a
L_505B:
	call L_50F6		;505b
	ld hl,(0c318h)		;505e   ; HL = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	ld de,(0c31ch)		;5061   ; DE = 0xC31C bloques_pagina (la tabla de bloques que hay pintada en la pagina que se pinta ahora (la de hace dos cuadros))
	ld bc,0200fh		;5065
L_5068:
	push bc			;5068
rejilla_cambia:		; Por cada casilla de las dos rejillas (B x C palabras): 0x5080; al acabar 0x4DD7
	push hl			;5069   ; se guardan
	push de			;506a
	push bc			;506b
	call casilla_cambia		;506c   ; la casilla
	pop bc			;506f   ; se recuperan
	pop de			;5070
	pop hl			;5071
	inc de			;5072   ; siguiente...
	inc de			;5073   ; ...palabra
	inc hl			;5074   ; siguiente...
	inc hl			;5075   ; ...palabra
	djnz rejilla_cambia		;5076   ; quedan
	pop bc			;5078   ; BC
	dec c			;5079   ; una fila menos
	jr nz,L_5068		;507a   ; quedan
	call L_4DD7		;507c   ; 0x4DD7
	ret			;507f   ; vuelve
casilla_cambia:		; Si la palabra de HL no es la de DE: 0x5136 y la copia segun sus bits 5-6...
	ex de,hl			;5080   ; DE
	ld c,(hl)			;5081   ; C
	inc hl			;5082   ; siguiente
	ld b,(hl)			;5083   ; B
	ex de,hl			;5084   ; HL
	ld e,(hl)			;5085   ; E
	inc hl			;5086   ; siguiente
	ld d,(hl)			;5087   ; D
	dec hl			;5088   ; HL
	ex de,hl			;5089   ; HL = la palabra
	and a			;508a   ; sin acarreo
	sbc hl,bc		;508b   ; igual?
	ret z			;508d   ; si: vuelve
	add hl,bc			;508e   ; HL otra vez
	call bloque_sitio		;508f   ; 0x5136
	ld a,h			;5092   ; H
	bit 5,a		;5093   ; bit 5?
	jr z,L_5099		;5095   ; no
	res 6,a		;5097   ; sin el bit 6
L_5099:
	and 0deh		;5099
	jr z,L_50C3		;509b
	and 0c0h		;509d
	jr z,llama_50c3_50dd		;509f
	rlca			;50a1
	rlca			;50a2
	and 003h		;50a3
	dec a			;50a5   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,001d6h		;50a6
	call 009f5h		;50a9   ; -> motor suma_a_hl_m
	call bloque_mas_80		;50ac
	ld bc,00808h		;50af   ; BC = ancho x alto (copia_hmmm)
	ld a,(0d681h)		;50b2   ; A = 0xD681 tc_d680+1 (trabajo del combate (un sitio o un puntero))
	and 0fch		;50b5   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;50b7   ; -> motor copia_hmmm_nucleo
llama_50c3_50dd:		; 0x50C3 y 0x50DD (DE y HL guardados)
	push de			;50ba   ; se guardan
	push hl			;50bb
	call L_50C3		;50bc   ; 0x50C3
	pop hl			;50bf   ; HL
	pop de			;50c0   ; DE
	jr L_50DD		;50c1   ; 0x50DD
L_50C3:
	ld a,h			;50c3
	bit 5,a		;50c4
	jr nz,L_50CA		;50c6
	res 6,a		;50c8
L_50CA:
	and 061h		;50ca
	ld h,a			;50cc
	call bloque_pagina		;50cd
	ld b,a			;50d0
	ld a,(0d681h)		;50d1   ; A = 0xD681 tc_d680+1 (trabajo del combate (un sitio o un puntero))
	and 0fch		;50d4
	or b			;50d6   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld bc,00808h		;50d7   ; BC = ancho x alto (copia_hmmm)
	jp 00f0ch		;50da   ; -> motor copia_hmmm_nucleo
L_50DD:
	ld a,h			;50dd
	rra			;50de
	and 00fh		;50df
	dec a			;50e1   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,001d8h		;50e2
	call 009f5h		;50e5   ; -> motor suma_a_hl_m
	call bloque_mas_80		;50e8
	ld bc,00808h		;50eb   ; BC = ancho x alto (copia_lmmm)
	ld a,(0d680h)		;50ee   ; A = 0xD680 tc_d680 (trabajo del combate (un sitio o un puntero))
	and 03fh		;50f1   ; A = paginas y operacion logica (copia_lmmm)
	jp 00f92h		;50f3   ; -> motor copia_lmmm_nucleo
L_50F6:
	ld a,(0c028h)		;50f6   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and a			;50f9
	ld hl,00698h		;50fa
	jr z,L_5102		;50fd
	ld hl,00288h		;50ff
L_5102:
	ld (0d680h),hl		;5102   ; 0xD680 tc_d680 = HL (trabajo del combate (un sitio o un puntero))
	ret			;5105
bloque_pagina:		; DE = el origen del bloque HL por los bits 6-7 de H (0: 0x8002, 1: 0x0002, otros: 0x0003); H = su bit 0
	push de			;5106   ; se guarda
	ld d,h			;5107   ; D = H
	ld a,h			;5108   ; H
	and 001h		;5109   ; bit 0
	ld h,a			;510b   ; H
	ld a,d			;510c   ; D
	rlca			;510d   ; los bits 5-7...
	rlca			;510e
	rlca			;510f
	and 003h		;5110   ; ...los 6-7
	and a			;5112   ; 0?
	ld de,08002h		;5113   ; 0x8002
	jr z,bloque_mas_d		;5116   ; si
	dec a			;5118   ; 1?
	ld de,00002h		;5119   ; 0x0002
	jr z,bloque_mas_d		;511c   ; si
	ld de,00003h		;511e   ; 0x0003
bloque_mas_d:		; L = el bloque (0x3320) + D; A = E
	push de			;5121   ; se guarda
	call 03320h		;5122   ; -> motor punto_a_bloque | a bloque
	pop de			;5125   ; DE
	ld a,l			;5126   ; L...
	add a,d			;5127   ; ...+ D
	ld l,a			;5128   ; L
	ld a,e			;5129   ; E
	pop de			;512a   ; DE
	ret			;512b   ; vuelve
bloque_mas_80:		; L = el bloque (0x3320) + 0x80
	push de			;512c   ; se guarda
	call 03320h		;512d   ; -> motor punto_a_bloque | a bloque
	pop de			;5130   ; DE
	ld a,l			;5131   ; L...
	add a,080h		;5132   ; ...+ 0x80
	ld l,a			;5134   ; L
	ret			;5135   ; vuelve
bloque_sitio:		; DE = el bloque (fila, columna) del sitio HL de la tabla de bloques (0xC318) / 2 (0x3320)
	push hl			;5136   ; se guarda
	and a			;5137   ; sin acarreo
	ex de,hl			;5138   ; HL = el sitio
	ld de,(0c318h)		;5139   ; la tabla
	sbc hl,de		;513d   ; menos
	srl h		;513f   ; / 2
	rr l		;5141
	call 03320h		;5143   ; -> motor punto_a_bloque | a fila y columna
	ex de,hl			;5146   ; DE
	pop hl			;5147   ; HL
	ret			;5148   ; vuelve
fondo_bloques:		; La tabla de bloques del combate segun el fondo (0xC2A9): 1 con 0x4000 entera, 2 con 0x20FF solo abajo (0x516F), los demas con 0x8000
	ld a,(0c2a9h)		;5149   ; el fondo
	and 07fh		;514c   ; sin el bit 7
	ld bc,04000h		;514e   ; 0x4000
	cp 001h		;5151   ; 1?
	jr z,bloques_relleno		;5153   ; si
	ld bc,020ffh		;5155   ; 0x20FF
	cp 002h		;5158   ; 2?
	jr z,bloques_abajo		;515a   ; si
	ld bc,08000h		;515c   ; 0x8000
bloques_relleno:		; La tabla de bloques (0xC318) entera con la palabra BC
	ld hl,(0c318h)		;515f   ; la tabla
	push hl			;5162   ; se guarda
	ld (hl),c			;5163   ; C
	inc hl			;5164   ; siguiente
	ld (hl),b			;5165   ; B
	inc hl			;5166   ; siguiente
	ex de,hl			;5167   ; DE
	pop hl			;5168   ; HL
	ld bc,003beh		;5169   ; 0x3BE mas
	ldir		;516c   ; repetida
	ret			;516e   ; vuelve
bloques_abajo:		; Las filas de abajo de la tabla de bloques (desde +0x340) con la palabra BC
	ld hl,(0c318h)		;516f   ; la tabla
	ld de,00340h		;5172   ; +0x340
	add hl,de			;5175   ; sumado
	push hl			;5176   ; se guarda
	ld (hl),c			;5177   ; C
	inc hl			;5178   ; siguiente
	ld (hl),b			;5179   ; B
	inc hl			;517a   ; siguiente
	ex de,hl			;517b   ; DE
	pop hl			;517c   ; HL
	ld bc,0007eh		;517d   ; 0x7E mas
	ldir		;5180   ; repetida
	ret			;5182   ; vuelve
L_5183:
	ld hl,0d600h		;5183
	ld b,020h		;5186
sprites_fuera:		; B sprites (4 bytes) con la y 0xD4: fuera de la pantalla
	ld (hl),0d4h		;5188   ; 0xD4
	inc hl			;518a   ; siguiente
	inc hl			;518b
	inc hl			;518c
	inc hl			;518d
	djnz sprites_fuera		;518e   ; quedan
	ret			;5190   ; vuelve
L_5191:
	push hl			;5191
	push de			;5192
	push bc			;5193
	push af			;5194
	xor a			;5195
	ld (0c31eh),a		;5196   ; 0xC31E bloques_turno = A (cual de las tres tablas toca (0-2))
	ld hl,0b800h		;5199
	ld (0c318h),hl		;519c   ; 0xC318 bloques_ahora = HL (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	ld hl,0d000h		;519f
	ld (0c31ah),hl		;51a2   ; 0xC31A bloques_antes = HL (la tabla de bloques del cuadro anterior)
	ld hl,0bbc0h		;51a5
	ld (0c31ch),hl		;51a8   ; 0xC31C bloques_pagina = HL (la tabla de bloques que hay pintada en la pagina que se pinta ahora (la de hace dos cuadros))
	call tablas_a_ff		;51ab
	pop af			;51ae
	pop bc			;51af
	pop de			;51b0
	pop hl			;51b1
	ret			;51b2
tablas_a_ff:		; 0xB800-0xBF7F y 0xD000-0xD3BF a 0xFF
	ld hl,0b800h		;51b3   ; 0xB800...
	ld de,0b801h		;51b6   ; DE = HL + 1
	ld bc,0077fh		;51b9   ; ...0x780
	ld (hl),0ffh		;51bc   ; 0xFF
	ldir		;51be   ; relleno
	ld hl,0d000h		;51c0   ; 0xD000...
	ld de,0d001h		;51c3   ; DE = HL + 1
	ld bc,003bfh		;51c6   ; ...0x3C0
	ld (hl),0ffh		;51c9   ; 0xFF
	ldir		;51cb   ; relleno
	ret			;51cd   ; vuelve
L_51CE:
	ld hl,0c31eh		;51ce   ; HL apunta a 0xC31E bloques_turno (cual de las tres tablas toca (0-2))
	ld a,(hl)			;51d1
	inc a			;51d2
	cp 003h		;51d3
	jr c,L_51D8		;51d5
	xor a			;51d7
L_51D8:
	ld (hl),a			;51d8
	ld hl,(0c31ah)		;51d9   ; HL = 0xC31A bloques_antes (la tabla de bloques del cuadro anterior)
	ld (0c31ch),hl		;51dc   ; 0xC31C bloques_pagina = HL (la tabla de bloques que hay pintada en la pagina que se pinta ahora (la de hace dos cuadros))
	ld hl,(0c318h)		;51df   ; HL = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	ld (0c31ah),hl		;51e2   ; 0xC31A bloques_antes = HL (la tabla de bloques del cuadro anterior)
	ld a,(0c31eh)		;51e5   ; A = la entrada (palabra_de_tabla)
	ld hl,051f2h		;51e8   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;51eb   ; -> motor palabra_de_tabla_m
	ld (0c318h),hl		;51ee   ; 0xC318 bloques_ahora = HL (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	ret			;51f1

; ----------------------------------------------------------------------
; DATOS tabla_51f2: 3 palabras (tabla de 0x51E8)
;   0x51f2..0x51f8  (6 bytes)
DATA_tabla_51f2:
	defw 0b800h,0bbc0h,0d000h	; 51f2

; ======================================================================
; CODIGO 0x51f8..0x5234  (60 bytes)
; ======================================================================


L_51F8:
	call L_5222		;51f8
	jr casilla_mira		;51fb
casilla_libre:		; 0x5222; acarreo si la casilla (0x520A) o la de 64 mas alla lo permiten (0x5214)
	call L_5222		;51fd   ; 0x5222
	push hl			;5200   ; se guarda
	call casilla_mira		;5201   ; esta
	pop hl			;5204   ; HL
	ret nc			;5205   ; no: vuelve
	ld de,00040h		;5206   ; 64 mas...
	add hl,de			;5209   ; ...alla
casilla_mira:		; Las dos palabras de la casilla HL + 1 por 0x5214
	inc hl			;520a   ; siguiente
	ld a,(hl)			;520b   ; el byte
	inc hl			;520c   ; siguiente
	call L_5214		;520d   ; 0x5214
	ret nc			;5210   ; no: vuelve
	inc hl			;5211   ; siguiente
	ld a,(hl)			;5212   ; el byte
	inc hl			;5213   ; siguiente
L_5214:
	bit 5,a		;5214
	jr z,casilla_bits		;5216
	res 6,a		;5218
casilla_bits:		; Acarreo si A tiene alguno de los bits 6-7 (y alguno de 0xDE)
	and 0deh		;521a   ; los bits 0xDE
	ret z			;521c   ; ninguno: vuelve
	and 0c0h		;521d   ; los bits 6-7
	ret z			;521f   ; ninguno: vuelve
	scf			;5220   ; acarreo
	ret			;5221   ; vuelve
L_5222:
	ld a,h			;5222   ; A = lo que se suma a HL (suma_a_hl)
	ld h,000h		;5223
	add hl,hl			;5225
	add hl,hl			;5226
	add hl,hl			;5227
	add hl,hl			;5228
	add hl,hl			;5229
	call 009f5h		;522a   ; -> motor suma_a_hl_m
	add hl,hl			;522d
	ld de,(0c31ah)		;522e   ; DE = 0xC31A bloques_antes (la tabla de bloques del cuadro anterior)
	add hl,de			;5232
	ret			;5233

; ----------------------------------------------------------------------
; DATOS paletas_combate: Los 4 colores (8 bytes) de la paleta del combate por
;   0xC1C9 (0x42A5): 27 entradas
;   0x5234..0x530c  (216 bytes)
DATA_paletas_combate:
	defb 022h,002h,000h,004h,007h,003h,070h,003h	; 5234  ".....p.
	defb 022h,002h,024h,004h,036h,006h,003h,003h	; 523c  ".$.6...
	defb 002h,001h,004h,002h,006h,004h,006h,003h	; 5244  ........
	defb 012h,002h,024h,004h,007h,003h,035h,005h	; 524c  ..$...5.
	defb 012h,002h,024h,004h,007h,003h,035h,005h	; 5254  ..$...5.
	defb 002h,001h,004h,002h,006h,004h,006h,003h	; 525c  ........
	defb 022h,002h,006h,004h,007h,003h,007h,002h	; 5264  ".......
	defb 002h,001h,004h,002h,006h,004h,006h,003h	; 526c  ........
	defb 022h,002h,024h,004h,007h,003h,012h,002h	; 5274  ".$.....
	defb 022h,002h,024h,004h,035h,006h,012h,002h	; 527c  ".$.5...
	defb 003h,001h,005h,002h,006h,003h,006h,004h	; 5284  ........
	defb 011h,002h,003h,003h,003h,004h,004h,006h	; 528c  ........
	defb 022h,002h,044h,004h,005h,005h,007h,003h	; 5294  ".D.....
	defb 022h,003h,003h,004h,005h,006h,007h,003h	; 529c  ".......
	defb 022h,002h,044h,004h,007h,003h,071h,004h	; 52a4  ".D...q.
	defb 013h,002h,005h,002h,027h,005h,007h,003h	; 52ac  ....'...
	defb 003h,002h,005h,003h,006h,005h,007h,004h	; 52b4  ........
	defb 011h,002h,023h,003h,034h,005h,045h,006h	; 52bc  ..#.4.E.
	defb 022h,002h,074h,007h,007h,004h,007h,002h	; 52c4  ".t.....
	defb 013h,002h,005h,003h,027h,005h,006h,004h	; 52cc  ....'...
	defb 022h,002h,074h,007h,007h,004h,007h,003h	; 52d4  ".t.....
	defb 013h,002h,024h,003h,035h,004h,057h,006h	; 52dc  ..$.5.W.
	defb 013h,002h,024h,003h,035h,004h,057h,006h	; 52e4  ..$.5.W.
	defb 050h,003h,070h,004h,022h,002h,007h,003h	; 52ec  P.p."...
	defb 022h,002h,050h,002h,072h,005h,007h,003h	; 52f4  ".P.r...
	defb 022h,002h,007h,005h,007h,004h,007h,003h	; 52fc  ".......
	defb 022h,002h,004h,002h,005h,003h,006h,004h	; 5304  ".......

; ======================================================================
; CODIGO 0x530c..0x531f  (19 bytes)
; ======================================================================


menu_jugador_c:		; El menu del jugador: si 0x53E4 decide solo, vuelve; si no, 0x541E y otra vez mientras 0x5319 lo pida
	call decide_solo		;530c   ; solo?
	ret c			;530f   ; si: vuelve
	call menu_elige		;5310   ; el menu
	call L_5319		;5313   ; otra vez?
	jr c,menu_jugador_c		;5316   ; si
	ret			;5318   ; vuelve
L_5319:
	ld a,(0c2aah)		;5319   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;531c   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_531F: Tabla de saltos (5 destinos de codigo), tras el call de
;   0x531C
;   0x531f..0x5329  (10 bytes)
DATA_saltos_531F:
	defw 05334h,05370h,05517h,05329h,053b6h	; 531f

; ======================================================================
; CODIGO 0x5329..0x54ce  (421 bytes)
; ======================================================================


L_5329:
	call L_555C		;5329
	ret c			;532c
	call L_57F2		;532d
	call L_5514		;5330
	ret			;5333
menu_c2c8:		; Sin 0xC2C8: si 0x559C da acarreo vuelve; si no, 0x57F2 y 0x5354
	ld a,(0c2c8h)		;5334   ; 0xC2C8
	and a			;5337   ; 0?
	jr nz,L_5343		;5338   ; no
	call L_559C		;533a   ; 0x559C
	ret c			;533d   ; acarreo: vuelve
	call L_57F2		;533e   ; 0x57F2
	jr L_5354		;5341   ; 0x5354
L_5343:
	call L_57F2		;5343
	call L_5502		;5346
	ld a,(0c01bh)		;5349   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	bit 5,a		;534c
	scf			;534e
	jr nz,L_536A		;534f
	call arma_menu		;5351
L_5354:
	call L_5514		;5354
	jr c,L_536A		;5357
L_5359:
	ld a,(0c230h)		;5359
	ld hl,0c150h		;535c
	call L_550F		;535f
	ld de,020aah		;5362   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;5365   ; -> motor pon_variable
	and a			;5368
	ret			;5369
L_536A:
	ld hl,0c2c8h		;536a
	ld (hl),000h		;536d
	ret			;536f
apunta_elige_p:		; Sin la bandera 0x106F y con el fondo 0: el objetivo (0x9D2A); con un arma en sus casillas (0x53D0), 0xC230 = la casilla, 0x55A7, 0x57F2, 0x55D3...
	ld de,0106fh		;5370   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;5373   ; -> motor lee_variable
	or a			;5376   ; puesta?
	jr nz,L_53B3		;5377   ; si
	ld a,(0c2a9h)		;5379   ; el fondo
	and a			;537c   ; 0?
	jr nz,L_53AE		;537d   ; no
	call 09d2ah		;537f   ; -> combate objetivo_elige | el objetivo
	ld a,(0c701h)		;5382   ; 0xC701
	cp 0ffh		;5385   ; 0xFF?
	jr z,L_53AE		;5387   ; si
	cp 0feh		;5389   ; 0xFE?
	jr z,L_53A7		;538b   ; si
	call arma_casilla		;538d   ; su casilla
	ld a,b			;5390   ; B
	cp 004h		;5391   ; 4?
	jr z,L_53AE		;5393   ; si
	ld (0c230h),a		;5395   ; 0xC230
	call L_55A7		;5398   ; 0x55A7
	jr c,L_536A		;539b   ; acarreo
	call L_57F2		;539d   ; 0x57F2
	call L_55D3		;53a0
	jr c,L_536A		;53a3
	jr L_5359		;53a5
L_53A7:
	ld a,032h		;53a7
	call L_53E1		;53a9
	jr L_53B3		;53ac
L_53AE:
	ld a,016h		;53ae
	call L_53E1		;53b0
L_53B3:
	scf			;53b3
	jr L_536A		;53b4
L_53B6:
	and a			;53b6
	ret			;53b7
L_53B8:
	ld a,02ah		;53b8
	call L_53E1		;53ba
	scf			;53bd
	jr L_536A		;53be
L_53C0:
	ld a,014h		;53c0
	call L_53E1		;53c2
	scf			;53c5
	jr L_536A		;53c6
L_53C8:
	ld a,02ch		;53c8
	call L_53E1		;53ca
	scf			;53cd
	jr L_536A		;53ce
arma_casilla:		; B = la casilla de arma (0-2) que tiene el arma A (3 si ninguna)
	ld b,000h		;53d0   ; B = 0
	ld hl,0c150h		;53d2   ; las armas
	cp (hl)			;53d5   ; esta?
	ret z			;53d6   ; si
	inc hl			;53d7   ; siguiente
	inc b			;53d8   ; B = 1
	cp (hl)			;53d9   ; esta?
	ret z			;53da   ; si
	inc hl			;53db   ; siguiente
	inc b			;53dc   ; B = 2
	cp (hl)			;53dd   ; esta?
	ret z			;53de   ; si
	inc b			;53df   ; B = 3
	ret			;53e0   ; vuelve
L_53E1:
	jp aviso		;53e1
decide_solo:		; Con 0xC765 el jugador no elige: 0x549D, 0x53F1 y acarreo
	ld a,(0c765h)		;53e4   ; 0xC765
	and a			;53e7   ; 0?
	ret z			;53e8   ; si: vuelve
	call L_549D		;53e9   ; 0x549D
	call L_53F1		;53ec   ; 0x53F1
	scf			;53ef   ; acarreo
	ret			;53f0   ; vuelve
L_53F1:
	ld de,0106fh		;53f1   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;53f4   ; -> motor lee_variable
	or a			;53f7
	jr nz,huir_pon		;53f8
	ld a,018h		;53fa
	call 03531h		;53fc   ; -> motor entrada_c3a0
	inc hl			;53ff
	ld a,(hl)			;5400
	and a			;5401
	jr nz,L_5413		;5402
huir_pon:		; La accion 5 con 0xFF y el aviso 0x29 (0x53E1)
	ld a,005h		;5404   ; 5
	ld (0c2aah),a		;5406   ; 0xC2AA
	ld a,0ffh		;5409   ; 0xFF
	ld (0c2a5h),a		;540b   ; 0xC2A5
	ld a,029h		;540e   ; el aviso 0x29
	jp L_53E1		;5410   ; a 0x53E1
L_5413:
	ld a,002h		;5413
	ld (0c2aah),a		;5415
	ld a,018h		;5418
	ld (0c2a5h),a		;541a
	ret			;541d
menu_elige:		; El menu de acciones: 0x57C4; la accion (0xC2AA) de 5 en adelante a 0; 0x546F; sin 0xC2C8: 0xC2AB = 0, 0x4E07, 0x54BF, 0x54A2 y el bucle (0x5502, 0x576F, 0x57C4)
	call L_57C4		;541e   ; 0x57C4
	ld hl,0c2aah		;5421   ; la accion
	ld a,(hl)			;5424   ; A
	cp 005h		;5425   ; 5 o mas?
	jr c,L_542B		;5427   ; no
	ld (hl),000h		;5429   ; a 0
L_542B:
	call accion_repite		;542b   ; 0x546F
	ld a,(0c2c8h)		;542e   ; 0xC2C8
	and a			;5431   ; 0?
	ret nz			;5432   ; no: vuelve
	xor a			;5433   ; 0
	ld (0c2abh),a		;5434   ; 0xC2AB
	call L_4E07		;5437   ; 0x4E07
	call L_54BF		;543a   ; 0x54BF
	call L_54A2		;543d   ; 0x54A2
L_5440:
	call L_5502		;5440   ; 0x5502
	jr nz,menu_vale		;5443   ; NZ
	ld hl,0c2aah		;5445   ; la accion
	ld a,(hl)			;5448   ; A
	ld (0c2abh),a		;5449   ; 0xC2AB
	call flechas_menu		;544c   ; 0x576F
	jr c,L_5456		;544f   ; acarreo
	call L_57C4		;5451   ; 0x57C4
	jr L_5440		;5454   ; otra
L_5456:
	call L_546A		;5456
	call L_54A2		;5459
	jr L_5440		;545c
menu_vale:		; El sonido 0x65, 0x5A31 con 0x1E y sin acarreo
	ld a,065h		;545e   ; el sonido 0x65
	call 00257h		;5460   ; -> motor L_0257 | se pide
	ld a,01eh		;5463   ; 0x1E
	call L_5A31		;5465   ; 0x5A31
	and a			;5468   ; sin acarreo
	ret			;5469   ; vuelve
L_546A:
	ld a,064h		;546a
	jp 00257h		;546c   ; -> motor L_0257
accion_repite:		; Con 0xC2C8 y la accion 0 o 1, lo suyo
	ld a,(0c2c8h)		;546f   ; 0xC2C8
	and a			;5472   ; 0?
	ret z			;5473   ; si: vuelve
	ld a,(0c2aah)		;5474   ; la accion
	and a			;5477   ; 0?
	jr z,arma_con_balas		;5478   ; si
	cp 001h		;547a   ; 1?
	jr z,L_547F		;547c   ; si
	ret			;547e   ; vuelve
L_547F:
	call L_5502		;547f
	ld a,(0c01bh)		;5482   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	bit 5,a		;5485
	ret z			;5487
	jr L_549D		;5488
arma_con_balas:		; El arma de la casilla 0xC230: NZ si tiene balas; si no, 0x549D
	ld a,(0c230h)		;548a   ; la casilla
	ld hl,0c150h		;548d   ; las armas
	call L_550F		;5490   ; el arma
	cp 0ffh		;5493   ; vacia?
	jr z,L_549D		;5495   ; si
	call 0839fh		;5497   ; -> combate objeto_palabra | sus balas
	ld a,d			;549a   ; D...
	or e			;549b   ; ...o E?
	ret nz			;549c   ; tiene: vuelve
L_549D:
	xor a			;549d
	ld (0c2c8h),a		;549e
	ret			;54a1
L_54A2:
	ld a,(0c2abh)		;54a2
	ld b,00fh		;54a5
	call L_54AF		;54a7
	ld a,(0c2aah)		;54aa
	ld b,001h		;54ad
L_54AF:
	cp 005h		;54af
	jr nz,L_54B4		;54b1
	xor a			;54b3
L_54B4:
	ld c,002h		;54b4
	ld hl,054ceh		;54b6   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;54b9   ; -> motor palabra_de_tabla_m
	jp 037e3h		;54bc   ; -> motor texto_3800
L_54BF:
	ld bc,00500h		;54bf
colores_b:		; B veces 0x54AF con C y 15 (C + 1 cada vez)
	push bc			;54c2   ; se guarda
	ld a,c			;54c3   ; A = C
	ld b,00fh		;54c4   ; 15
	call L_54AF		;54c6   ; 0x54AF
	pop bc			;54c9   ; BC
	inc c			;54ca   ; + 1
	djnz colores_b		;54cb   ; quedan
	ret			;54cd   ; vuelve

; ----------------------------------------------------------------------
; DATOS menus_54ce: La tabla de los menus del combate (palabras, 0x54B6) y sus
;   textos en la letra del juego
;   0x54ce..0x5502  (52 bytes)
DATA_menus_54ce:
	defb 0d8h,054h,0e1h,054h,0e9h,054h,0f0h,054h,0f9h,054h,03ch,087h,05ah,06dh,06dh,05ah	; 54ce  .T.T.T.T.T<.ZmmZ
	defb 05ch,064h,0ffh,074h,087h,066h,05eh,06dh,05ah,065h,0ffh,0a4h,087h,05dh,06bh,06eh	; 54de  \d.t.f^mZe...]kn
	defb 060h,0ffh,03ch,093h,068h,069h,06dh,062h,068h,067h,0ffh,074h,093h,05eh,06ch,05ch	; 54ee  `.<.himbhg.t.^l\
	defb 05ah,069h,05eh,0ffh	; 54fe

; ======================================================================
; CODIGO 0x5502..0x5520  (30 bytes)
; ======================================================================


L_5502:
	push hl			;5502
	push de			;5503
	call 00b81h		;5504   ; -> motor lee_mandos_m
	pop de			;5507
	pop hl			;5508
	ld a,(0c01ah)		;5509   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	bit 4,a		;550c
	ret			;550e
L_550F:
	call 009f5h		;550f   ; -> motor suma_a_hl_m
	ld a,(hl)			;5512
	ret			;5513
L_5514:
	jp ataque_jugador		;5514
L_5517:
	ld hl,05520h		;5517
	call L_55D6		;551a
	jr nc,$+9		;551d
	ret			;551f

; ----------------------------------------------------------------------
; DATOS menu_5520: Los 6 bytes de un menu (0x55F2): sitio en 0xC2xx, tamano y
;   lista
;   0x5520..0x5526  (6 bytes)
DATA_menu_5520:
	defb 033h,0c2h,010h,010h,0cah,0c2h	; 5520

; ======================================================================
; CODIGO 0x5526..0x5565  (63 bytes)
; ======================================================================


medicina_elige:		; Lo elegido (0xC2A5): 0x16, 0x17 y 0x18 a lo suyo; lo demas, acarreo
	ld a,(0c2a5h)		;5526   ; lo elegido
	cp 016h		;5529   ; 0x16?
	jr z,L_5537		;552b   ; si
	cp 017h		;552d   ; 0x17?
	jr z,L_554A		;552f   ; si
	cp 018h		;5531   ; 0x18?
	jr z,L_5553		;5533   ; si
	scf			;5535   ; acarreo
	ret			;5536   ; vuelve
L_5537:
	ld a,(0c218h)		;5537
	and a			;553a
	jp nz,L_53C8		;553b
	call 034c4h		;553e   ; -> motor vida_maxima
	ld hl,0ce81h		;5541   ; HL apunta a 0xCE81 vida (la vida que le queda (LIFE))
	cp (hl)			;5544
	jp z,L_53B8		;5545
	and a			;5548
	ret			;5549
L_554A:
	ld a,(0c218h)		;554a
	and a			;554d
	jp z,L_53B8		;554e
	and a			;5551
	ret			;5552
L_5553:
	ld a,(0c765h)		;5553
	and a			;5556
	jp z,L_53B8		;5557
	and a			;555a
	ret			;555b
L_555C:
	ld hl,05565h		;555c
	call L_55D6		;555f
	jr nc,$+9		;5562
	ret			;5564

; ----------------------------------------------------------------------
; DATOS menu_5565: Los 6 bytes de un menu (0x55F2)
;   0x5565..0x556b  (6 bytes)
DATA_menu_5565:
	defb 055h,0c1h,010h,010h,0cah,0c2h	; 5565

; ======================================================================
; CODIGO 0x556b..0x55a1  (54 bytes)
; ======================================================================


opcion_dos:		; Con las opciones 0x0F-0x11: si hay dos enemigos iguales o los dos disparos (0xC7A0 y 0xC7C0), 0x53C0
	ld a,(0c2a5h)		;556b   ; lo elegido
	cp 012h		;556e   ; 0x12 o mas?
	ret nc			;5570   ; si: vuelve
	cp 00fh		;5571   ; 0x0F?
	ccf			;5573   ; al reves
	ret nc			;5574   ; menos: vuelve
	ld a,(0c766h)		;5575   ; dos iguales?
	and a			;5578   ; 0?
	jp nz,L_53C0		;5579   ; no: 0x53C0
	ld a,(0c7a0h)		;557c   ; el primer disparo
	or a			;557f   ; existe?
	ret z			;5580   ; no: vuelve
	ld a,(0c7c0h)		;5581   ; el segundo
	or a			;5584   ; existe?
	ret z			;5585   ; no: vuelve
	jp L_53C0		;5586   ; 0x53C0
arma_menu:		; La lista de armas (0x55A1, 0x55F2) y el arma elegida (0xC230 en las casillas 0xC150) a 0xC2A5
	ld hl,055a1h		;5589   ; la lista
	call menu_prepara		;558c   ; la prepara
	ld hl,0c150h		;558f   ; las armas
	ld a,(0c230h)		;5592   ; la casilla
	call L_550F		;5595   ; el arma
	ld (0c2a5h),a		;5598   ; 0xC2A5
	ret			;559b   ; vuelve
L_559C:
	ld hl,055a1h		;559c
	jr $+55		;559f

; ----------------------------------------------------------------------
; DATOS menu_armas: Los 6 bytes del menu de las armas (0x5589)
;   0x55a1..0x55a7  (6 bytes)
DATA_menu_armas:
	defb 050h,0c1h,010h,018h,030h,0c2h	; 55a1

; ======================================================================
; CODIGO 0x55a7..0x56ae  (263 bytes)
; ======================================================================


L_55A7:
	ld hl,055a1h		;55a7
	call menu_prepara		;55aa
	ld b,005h		;55ad
menu_espera:		; B cuadros: los mandos (0x5502), GRAPH sale (0x564A); al acabar, el arma de la casilla 0xC230 (acarreo si esta vacia)
	push bc			;55af   ; se guarda
	call L_5502		;55b0   ; los mandos
	ld a,(0c01bh)		;55b3   ; lo pulsado
	bit 5,a		;55b6   ; GRAPH?
	jp nz,L_564A		;55b8   ; si: sale
	call L_57C4		;55bb   ; un cuadro
	pop bc			;55be   ; la cuenta
	djnz menu_espera		;55bf   ; quedan
	ld a,(0c230h)		;55c1   ; la casilla
	ld hl,0c150h		;55c4   ; las armas
	call L_550F		;55c7   ; el arma
	cp 0ffh		;55ca   ; vacia?
	scf			;55cc   ; acarreo
	ret z			;55cd   ; si: vuelve
	ld (0c2a5h),a		;55ce   ; 0xC2A5
	and a			;55d1   ; sin acarreo
	ret			;55d2   ; vuelve
L_55D3:
	jp ataque_jugador		;55d3
L_55D6:
	call menu_prepara		;55d6
menu_bucle:		; El menu (0xC2B1, 0xC2B5) hasta que se elige algo (0x560B), un cuadro cada vuelta
	ld hl,(0c2b1h)		;55d9   ; el menu
	ld de,(0c2b5h)		;55dc   ; sus datos
	call menu_mandos		;55e0   ; los mandos
	jr c,L_55EA		;55e3   ; elegido: acaba
	call L_57C4		;55e5   ; un cuadro
	jr menu_bucle		;55e8   ; otra
L_55EA:
	call L_546A		;55ea
	call menu_pinta_c		;55ed
	jr menu_bucle		;55f0
menu_prepara:		; Los 6 bytes del menu de HL a 0xC2B1; 0xC2AB y 0xC2CA a 0, 0x4E07, 0x566B y se pinta (0x564D)
	ld de,0c2b1h		;55f2   ; a 0xC2B1
	ld bc,00006h		;55f5   ; 6 bytes
	ldir		;55f8   ; copia
	xor a			;55fa   ; 0
	ld (0c2abh),a		;55fb   ; la opcion 0
	ld (0c2cah),a		;55fe   ; 0xC2CA = 0
	call L_4E07		;5601   ; 0x4E07
	call L_566B		;5604   ; 0x566B
	call menu_pinta_c		;5607   ; se pinta
	ret			;560a   ; vuelve
menu_mandos:		; Los mandos del menu: con el disparo, el elegido (0x561D); GRAPH sale (0x564A); si no, la opcion de (DE) y las flechas (0x579F)
	call L_5502		;560b   ; los mandos
	jr nz,menu_elegido		;560e   ; disparo
	bit 5,a		;5610   ; GRAPH?
	jr nz,L_564A		;5612   ; si: sale
	ex de,hl			;5614   ; HL = DE
	ld a,(hl)			;5615   ; la opcion
	ld (0c2abh),a		;5616   ; 0xC2AB
	call flechas_lado		;5619   ; las flechas
	ret			;561c   ; vuelve
menu_elegido:		; El objeto de la opcion (DE): si esta y tiene cuenta, 0xC2A5 = el y a 0x545E
	ld a,(de)			;561d   ; la opcion
	call L_550F		;561e   ; su objeto
	cp 0ffh		;5621   ; vacia?
	jr z,menu_no_vale		;5623   ; si
	push de			;5625   ; se guardan
	push af			;5626
	call 0839fh		;5627   ; -> combate objeto_palabra | su cuenta
	ld a,e			;562a   ; E...
	or d			;562b   ; ...o D?
	pop bc			;562c   ; BC
	pop de			;562d   ; DE
	jr z,menu_no_vale		;562e   ; 0: no vale
	ld a,b			;5630   ; el objeto
	ld (0c2a5h),a		;5631   ; 0xC2A5
	pop de			;5634   ; DE
	jp menu_vale		;5635   ; 0x545E
menu_no_vale:		; El sonido 0x92, 0x5A31 con 0x14 y 0xC2AB = la opcion de (DE)
	ld a,092h		;5638   ; el sonido 0x92
	call 00257h		;563a   ; -> motor L_0257 | se pide
	push de			;563d   ; se guarda
	ld a,014h		;563e   ; 0x14
	call L_5A31		;5640   ; 0x5A31
	pop de			;5643   ; DE
	ld a,(de)			;5644   ; la opcion
	ld (0c2abh),a		;5645   ; 0xC2AB
	or a			;5648   ; 0?
	ret			;5649   ; vuelve
L_564A:
	pop de			;564a
	scf			;564b
	ret			;564c
menu_pinta_c:		; Pinta el menu: sus opciones (0x5689) desde 0xC2B1 con 0xC2B3 en 0xC2AF, la elegida (0xC2AB), 0x56E4 y 0x5697
	ld hl,(0c2b5h)		;564d   ; los datos
	ld a,(hl)			;5650   ; cuantas
	ld hl,(0c2b1h)		;5651   ; el menu
	ld de,(0c2b3h)		;5654   ; el tamano
	ld (0c2afh),de		;5658   ; 0xC2AF
	push hl			;565c   ; se guardan
	push af			;565d
	ld a,(0c2abh)		;565e   ; la elegida
	call L_5689		;5661   ; su sitio
	call L_56E4		;5664   ; 0x56E4
	pop af			;5667   ; se recuperan
	pop hl			;5668
	jr L_5697		;5669   ; 0x5697
L_566B:
	ld hl,(0c2b1h)		;566b
	ld de,(0c2b3h)		;566e
	ld (0c2afh),de		;5672
	ld b,003h		;5676
	ld c,000h		;5678
opciones_pinta:		; B opciones desde la C (0x5689 y 0x56B4)
	push bc			;567a   ; se guardan
	push hl			;567b
	ld a,c			;567c   ; la opcion
	call L_5689		;567d   ; su sitio
	call L_56B4		;5680   ; se pinta
	pop hl			;5683   ; se recuperan
	pop bc			;5684
	inc c			;5685   ; la siguiente
	djnz opciones_pinta		;5686   ; quedan
	ret			;5688   ; vuelve
L_5689:
	ld c,a			;5689
	call L_550F		;568a
	ld b,a			;568d
	ld a,c			;568e   ; A = la entrada (palabra_de_tabla)
	ld hl,056aeh		;568f   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;5692   ; -> motor palabra_de_tabla_m
	ld a,b			;5695
	ret			;5696
L_5697:
	ld d,a			;5697
	call L_550F		;5698
	call objeto_tamano		;569b
	ld a,d			;569e   ; A = la entrada (palabra_de_tabla)
	push bc			;569f
	ld hl,056aeh		;56a0   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;56a3   ; -> motor palabra_de_tabla_m
	ld de,0080ah		;56a6
	add hl,de			;56a9
	pop de			;56aa
	jp dos_576a		;56ab

; ----------------------------------------------------------------------
; DATOS menu_sitios: Los sitios de las 3 opciones (palabras, 0x568F)
;   0x56ae..0x56b4  (6 bytes)
DATA_menu_sitios:
	defw 00c84h,05c84h,0ac84h	; 56ae

; ======================================================================
; CODIGO 0x56b4..0x56bf  (11 bytes)
; ======================================================================


L_56B4:
	call L_5722		;56b4
	call objeto_nombre		;56b7
	call L_56C2		;56ba
	jr $+42		;56bd

; ----------------------------------------------------------------------
; DATOS sin_trazar_56BF: call 0x5722 que el trazado no alcanza
;   0x56bf..0x56c2  (3 bytes)
DATA_sin_trazar_56BF:
	defb 0cdh,022h,057h	; 56bf

; ======================================================================
; CODIGO 0x56c2..0x5790  (206 bytes)
; ======================================================================


L_56C2:
	ld a,(0c2ach)		;56c2
	cp 0ffh		;56c5
	ret z			;56c7
	call 0839fh		;56c8   ; -> combate objeto_palabra
	call 00b68h		;56cb   ; -> motor hl_a_bcd
	ld (0c0b9h),de		;56ce   ; 0xC0B9 cifras = DE (el numero en decimal que se escribe)
	ld a,c			;56d2
	ld (0c0bbh),a		;56d3   ; 0xC0BB cifras+2 = A (el numero en decimal que se escribe)
	ld hl,(0c2adh)		;56d6
	ld de,02c11h		;56d9
	add hl,de			;56dc
	ex de,hl			;56dd
	ld hl,0c0bah		;56de
	jp 02fc5h		;56e1   ; -> motor L_2FC5
L_56E4:
	call L_5722		;56e4
objeto_pinta:		; Si hay objeto (0xC2AC): su dibujo (0x353B) en 0xC2AD + (0x0A, 8) con su tamano (0x5712) y su cuenta (0x5742); si no, 0x5729
	ld a,(0c2ach)		;56e7   ; el objeto
	cp 0ffh		;56ea   ; 0xFF?
	jr z,L_5729		;56ec   ; si
	call 0353bh		;56ee   ; -> motor L_353B | su dibujo
	push hl			;56f1   ; se guarda
	ld hl,(0c2adh)		;56f2   ; el sitio
	ld de,0080ah		;56f5   ; + 0x080A
	add hl,de			;56f8   ; sumado
	ex de,hl			;56f9   ; DE
	pop hl			;56fa   ; HL
	ld a,(0c2ach)		;56fb   ; el objeto
	call objeto_tamano		;56fe   ; su tamano
	jr objeto_marco_c		;5701   ; la cuenta
objeto_nombre:		; Si hay objeto (0xC2AC): 0x3561 y 0x5734 con 0xC2AD
	ld a,(0c2ach)		;5703   ; el objeto
	cp 0ffh		;5706   ; 0xFF?
	ret z			;5708   ; si: vuelve
	call 03561h		;5709   ; -> motor L_3561 | 0x3561
	ld de,(0c2adh)		;570c   ; el sitio
	jr L_5734		;5710   ; 0x5734
objeto_tamano:		; BC = 0xC2AF si no hay objeto; 24 x 16 para las armas; 16 x 16 lo demas
	ld bc,(0c2afh)		;5712   ; 0xC2AF
	cp 0ffh		;5716   ; 0xFF?
	ret z			;5718   ; si: vuelve
	cp 00ch		;5719   ; un arma?
	ld bc,01810h		;571b   ; 24 x 16
	ret c			;571e   ; si: vuelve
	ld b,010h		;571f   ; 16 x 16
	ret			;5721   ; vuelve
L_5722:
	ld (0c2ach),a		;5722
	ld (0c2adh),hl		;5725
	ret			;5728
L_5729:
	ld de,0080ah		;5729
	add hl,de			;572c
	ld bc,(0c2afh)		;572d
	jp 02faeh		;5731   ; -> motor L_2FAE
L_5734:
	xor a			;5734
	call llama_380f		;5735
	ld a,001h		;5738
llama_380f:		; 0x380F guardando HL y DE
	push hl			;573a   ; se guardan
	push de			;573b
	call 0380fh		;573c   ; -> motor L_380F | 0x380F
	pop de			;573f   ; se recuperan
	pop hl			;5740
	ret			;5741   ; vuelve
objeto_marco_c:		; El fondo (0x2FAE, 24 x 16) y las dos esquinas (0x5756 con 0xC8 y 0xD8)
	push hl			;5742   ; se guardan
	push bc			;5743
	push de			;5744
	ex de,hl			;5745   ; HL = DE
	ld bc,01810h		;5746   ; 24 x 16
	call 02faeh		;5749   ; -> motor L_2FAE | 0x2FAE
	pop de			;574c   ; se recuperan
	pop bc			;574d
	pop hl			;574e
	ld a,0c8h		;574f   ; 0xC8
	call lmmm_guarda		;5751   ; 0x5756
	ld a,0d8h		;5754   ; 0xD8
lmmm_guarda:		; 0x0F92 (LMMM) guardando HL, DE y BC
	push hl			;5756   ; se guardan
	push de			;5757
	push bc			;5758
	call 00f92h		;5759   ; -> motor copia_lmmm_nucleo | la copia
	pop bc			;575c   ; se recuperan
	pop de			;575d
	pop hl			;575e
	ret			;575f   ; vuelve
dos_576a:		; 0x576A con 0 y luego con 1
	push hl			;5760   ; se guardan
	push de			;5761
	xor a			;5762   ; 0
	call L_576A		;5763   ; 0x576A
	pop de			;5766   ; se recuperan
	pop hl			;5767
	ld a,001h		;5768   ; 1
L_576A:
	ld c,005h		;576a   ; C = color (marco)
	jp 00ea2h		;576c   ; -> motor marco_nucleo
flechas_menu:		; Una flecha recien pulsada: arriba o abajo (0x579A), izquierda (0x5795) o derecha (0x5790) a 0x5788
	ld a,(0c01ah)		;576f   ; lo recien pulsado
	and 00fh		;5772   ; las flechas
	ret z			;5774   ; ninguna: vuelve
	ld b,a			;5775   ; B
	and 003h		;5776   ; arriba o abajo?
	ld de,0579ah		;5778   ; su tabla
	jr nz,flecha_va		;577b   ; si
	ld a,b			;577d   ; B
	and 004h		;577e   ; izquierda?
	ld de,05795h		;5780   ; su tabla
	jr nz,flecha_va		;5783   ; si
	ld de,05790h		;5785   ; la derecha
flecha_va:		; (HL) = el byte de DE + (HL) y acarreo
	ld a,(hl)			;5788   ; la opcion
	call 009fah		;5789   ; -> motor suma_a_de_m | + DE
	ld a,(de)			;578c   ; la nueva
	ld (hl),a			;578d   ; guardada
	scf			;578e   ; acarreo
	ret			;578f   ; vuelve

; ----------------------------------------------------------------------
; DATOS flechas_tablas: Las tablas de las flechas del menu (0x5790 derecha,
;   0x5795 izquierda, 0x579A arriba y abajo): 5 bytes
;   0x5790..0x579f  (15 bytes)
DATA_flechas_tablas:
	defb 001h,002h,000h,004h,003h	; 5790
	defb 002h,000h,001h,004h,003h	; 5795
	defb 003h,004h,004h,000h,001h	; 579a

; ======================================================================
; CODIGO 0x579f..0x57d8  (57 bytes)
; ======================================================================


flechas_lado:		; Izquierda o derecha mueven la opcion (HL) una atras o adelante entre 0 y C
	ld c,003h		;579f   ; C = 3
	ld a,(0c01ah)		;57a1   ; lo recien pulsado
	and 00ch		;57a4   ; izquierda o derecha?
	ret z			;57a6   ; no: vuelve
	ld b,a			;57a7   ; B
	ld a,(hl)			;57a8   ; la opcion
	rr b		;57a9   ; los bits...
	rr b		;57ab
	rr b		;57ad   ; ...de las flechas
	jr nc,L_57B2		;57af   ; sin izquierda
	dec a			;57b1   ; una menos
L_57B2:
	rr b		;57b2
	jr nc,L_57B7		;57b4
	inc a			;57b6
L_57B7:
	cp 0ffh		;57b7
	jr nz,L_57BD		;57b9
	ld a,c			;57bb
	dec a			;57bc
L_57BD:
	cp c			;57bd
	jr c,L_57C1		;57be
	xor a			;57c0
L_57C1:
	ld (hl),a			;57c1
	scf			;57c2
	ret			;57c3
L_57C4:
	call L_5863		;57c4
L_57C7:
	ld a,(0c7ffh)		;57c7
	or a			;57ca
	call nz,L_67C2		;57cb
	ld a,081h		;57ce
	jp L_4FD6		;57d0
L_57D3:
	call L_5842		;57d3
	jr L_57C7		;57d6

; ----------------------------------------------------------------------
; DATOS sin_trazar_57D8: call 0x5888; jr atras: codigo que el trazado no
;   alcanza
;   0x57d8..0x57dd  (5 bytes)
DATA_sin_trazar_57D8:
	defb 0cdh,088h,058h,018h,0eah	; 57d8

; ======================================================================
; CODIGO 0x57dd..0x57fb  (30 bytes)
; ======================================================================


L_57DD:
	call L_57D3		;57dd
	call L_5800		;57e0
	jr nz,L_57DD		;57e3
	ret			;57e5
L_57E6:
	call L_57C4		;57e6
	call L_5800		;57e9
	jr nz,L_57E6		;57ec
	call L_57F2		;57ee
	ret			;57f1
L_57F2:
	call enemigos_se_mueven		;57f2
	ret z			;57f5
	call L_57C7		;57f6
	jr L_57F2		;57f9

; ----------------------------------------------------------------------
; DATOS sin_trazar_57FB: call 0x58A1; jr atras: codigo que el trazado no
;   alcanza
;   0x57fb..0x5800  (5 bytes)
DATA_sin_trazar_57FB:
	defb 0cdh,0a1h,058h,018h,0c7h	; 57fb

; ======================================================================
; CODIGO 0x5800..0x581f  (31 bytes)
; ======================================================================


L_5800:
	ld ix,0c800h		;5800
	call enemigo_en_sitio		;5804
	ret nz			;5807
	ld ix,0ca40h		;5808
enemigo_en_sitio:		; Z si el enemigo existe y +2/+3 son +6/+7 (ya esta donde va)
	ld a,(ix+000h)		;580c   ; existe?
	and a			;580f   ; 0?
	ret z			;5810   ; no: vuelve
	ld a,(ix+002h)		;5811   ; +2
	cp (ix+006h)		;5814   ; = +6?
	ret nz			;5817   ; no: vuelve
	ld a,(ix+003h)		;5818   ; +3
	cp (ix+007h)		;581b   ; = +7?
	ret			;581e   ; vuelve

; ----------------------------------------------------------------------
; DATOS ret_581F: Un ret suelto
;   0x581f..0x5820  (1 bytes)
DATA_ret_581F:
	defb 0c9h	; 581f

; ======================================================================
; CODIGO 0x5820..0x5888  (104 bytes)
; ======================================================================


enemigos_se_mueven:		; A = 0x5832 del primero or el del segundo
	ld ix,0c800h		;5820   ; el primero
	call enemigo_se_mueve		;5824   ; se mueve
	push af			;5827   ; se guarda
	ld ix,0ca40h		;5828   ; el segundo
	call enemigo_se_mueve		;582c   ; se mueve
	pop bc			;582f   ; el del primero
	or b			;5830   ; or
	ret			;5831   ; vuelve
enemigo_se_mueve:		; Si existe y 0x58F2 no da 0: 0x5893 y A = 1
	ld a,(ix+000h)		;5832   ; existe?
	and a			;5835   ; 0?
	ret z			;5836   ; no: vuelve
	call animacion_espera		;5837   ; 0x58F2
	and a			;583a   ; 0?
	ret z			;583b   ; si: vuelve
	call enemigo_anima_ya		;583c   ; 0x5893
	ld a,001h		;583f   ; 1
	ret			;5841   ; vuelve
L_5842:
	ld ix,0c800h		;5842
	call enemigo_avanza		;5846
	ld ix,0ca40h		;5849
enemigo_avanza:		; Si existe: un paso (0x5883) y 0x6FB2 con lo que cambio su columna (+3)
	ld a,(ix+000h)		;584d   ; existe?
	and a			;5850   ; 0?
	ret z			;5851   ; no: vuelve
	ld a,(ix+003h)		;5852   ; la columna
	push af			;5855   ; se guarda
	call L_5883		;5856   ; un paso
	pop af			;5859   ; la de antes
	sub (ix+003h)		;585a   ; - la nueva
	neg		;585d   ; al reves
	call disparos_corre		;585f   ; 0x6FB2
	ret			;5862   ; vuelve
L_5863:
	ld ix,0c800h		;5863
	call enemigo_anima		;5867
	ld ix,0ca40h		;586a
enemigo_anima:		; Si existe: con +17 un paso (0x5883); si no, la cuenta +15 (0x58E2 al acabar) y una menos
	ld a,(ix+000h)		;586e   ; existe?
	and a			;5871   ; 0?
	ret z			;5872   ; no: vuelve
	ld a,(ix+017h)		;5873   ; +17
	or a			;5876   ; 0?
	jr nz,L_5883		;5877   ; no: un paso
	ld a,(ix+015h)		;5879   ; +15
	and a			;587c   ; 0?
	call z,cuadro_siguiente		;587d   ; si: 0x58E2
	dec (ix+015h)		;5880   ; una menos
L_5883:
	call paso_fila		;5883
	jr $+56		;5886

; ----------------------------------------------------------------------
; DATOS sin_trazar_5888: ld ix,0xC800; call 0x5893; ld ix,0xCA40: codigo que
;   el trazado no alcanza
;   0x5888..0x5893  (11 bytes)
DATA_sin_trazar_5888:
	defb 0ddh,021h,000h,0c8h,0cdh,093h,058h,0ddh,021h,040h,0cah	; 5888  .!....X.!@.

; ======================================================================
; CODIGO 0x5893..0x5c27  (916 bytes)
; ======================================================================


enemigo_anima_ya:		; Si existe: +15 = 0, 0x58E2 y sigue
	ld a,(ix+000h)		;5893   ; existe?
	and a			;5896   ; 0?
	ret z			;5897   ; no: vuelve
	ld (ix+015h),000h		;5898   ; +15 = 0
	call cuadro_siguiente		;589c   ; 0x58E2
	jr $-28		;589f   ; y sigue
L_58A1:
	ld ix,0c800h		;58a1
	call enemigo_llega		;58a5
	ld ix,0ca40h		;58a8
enemigo_llega:		; Si existe: +2/+3 = +6/+7 (al sitio de una vez)
	ld a,(ix+000h)		;58ac   ; existe?
	and a			;58af   ; 0?
	ret z			;58b0   ; no: vuelve
	ld a,(ix+007h)		;58b1   ; +7
	ld (ix+003h),a		;58b4   ; a +3
	ld a,(ix+006h)		;58b7   ; +6
	ld (ix+002h),a		;58ba   ; a +2
	ret			;58bd   ; vuelve
paso_columna:		; +3 un paso hacia +7
	ld a,(ix+003h)		;58be   ; +3
	cp (ix+007h)		;58c1   ; = +7?
	ret z			;58c4   ; si: vuelve
	inc (ix+003h)		;58c5   ; + 1
	ret c			;58c8   ; era menor: vuelve
	dec (ix+003h)		;58c9   ; si no...
	dec (ix+003h)		;58cc   ; ...- 1
	ret			;58cf   ; vuelve
paso_fila:		; +2 un paso hacia +6
	ld a,(ix+002h)		;58d0   ; +2
	cp (ix+006h)		;58d3   ; = +6?
	ret z			;58d6   ; si: vuelve
	inc (ix+002h)		;58d7   ; + 1
	ret c			;58da   ; era menor: vuelve
	dec (ix+002h)		;58db   ; si no...
	dec (ix+002h)		;58de   ; ...- 1
	ret			;58e1   ; vuelve
cuadro_siguiente:		; +0B + 1 (el cuadro); +15 = la espera de 0x58F2 + 1; si 0x58F2 da 0xFF, +0B = 0
	inc (ix+00bh)		;58e2   ; el cuadro + 1
	call animacion_espera		;58e5   ; 0x58F2
	inc b			;58e8   ; + 1
	ld (ix+015h),b		;58e9   ; +15
	inc a			;58ec   ; 0xFF?
	ret nz			;58ed   ; no: vuelve
	ld (ix+00bh),a		;58ee   ; +0B = 0
	ret			;58f1   ; vuelve
animacion_espera:		; A = el byte +0B de la lista de la palabra +4 de la ficha; B = el primer byte de la lista
	call ficha_de_ix		;58f2   ; la ficha
	ld bc,00004h		;58f5   ; +4
	add hl,bc			;58f8   ; sumado
	ld a,(hl)			;58f9   ; la lista...
	inc hl			;58fa
	ld h,(hl)			;58fb   ; ...en HL
	ld l,a			;58fc
	ld b,(hl)			;58fd   ; B = el primero
	inc hl			;58fe   ; siguiente
	ld a,(ix+00bh)		;58ff   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;5902   ; -> motor suma_a_hl_m | sumado
	ld a,(hl)			;5905   ; el byte
	ret			;5906   ; vuelve
L_5907:
	ld a,(0c762h)		;5907
	and a			;590a
	ld ix,0c800h		;590b
	jr z,ataque_ensena		;590f
	ld ix,0ca40h		;5911
ataque_ensena:		; El ataque del enemigo (0xC760): 1-7 y 11 por 0x5925; los demas a 0x6221
	ld a,(0c760h)		;5915   ; el ataque
	and a			;5918   ; 0?
	ret z			;5919   ; si: vuelve
	cp 008h		;591a   ; 8 o mas?
	jr c,L_5925		;591c   ; no
	cp 00bh		;591e   ; 11?
	jr z,L_5925		;5920   ; si
	jp ataque_dibuja		;5922   ; 0x6221
L_5925:
	push af			;5925   ; se guarda
	call L_57C7		;5926   ; 0x57C7
	pop af			;5929   ; A
	cp 004h		;592a   ; 4 o mas?
	jr c,L_5930		;592c   ; no
	ld a,004h		;592e   ; 4
L_5930:
	ld b,000h		;5930
L_5932:
	call animacion_paso		;5932   ; el siguiente
	inc c			;5935   ; 0xFF?
	jr z,L_5946		;5936   ; si: acaba
	dec c			;5938   ; C
	push af			;5939   ; se guardan
	push bc			;593a
	push ix		;593b
	call ataque_paso		;593d   ; se hace
	pop ix		;5940   ; se recuperan
	pop bc			;5942
	pop af			;5943
	jr L_5932		;5944   ; otro
L_5946:
	ld (ix+00ch),000h		;5946
	ld (ix+00dh),001h		;594a
	call L_57C7		;594e
	ret			;5951
ataque_paso:		; Un paso de la animacion del ataque C: 0xFD a 0x598F, 0xFC a 0x598A, 0xFE el disparo (0x5973); otro, +0C = C y +0D = 0, y 0x57C7 (0xFE detras: 0x4FD6)
	ld a,0fdh		;5952   ; 0xFD
	cp c			;5954   ; C?
	jr z,L_598F		;5955   ; si
	ld a,0fch		;5957   ; 0xFC
	cp c			;5959   ; C?
	jr z,L_598A		;595a   ; si
	ld a,0feh		;595c   ; 0xFE
	cp c			;595e   ; C?
	jr z,disparo_sitio		;595f   ; si
	ld (ix+00dh),000h		;5961   ; +0D = 0
	ld (ix+00ch),c		;5965   ; +0C = C
	ld a,(hl)			;5968   ; el siguiente
	cp 0feh		;5969   ; 0xFE?
	jp nz,L_57C7		;596b   ; no: 0x57C7
	ld a,001h		;596e   ; 1
	jp L_4FD6		;5970   ; 0x4FD6
disparo_sitio:		; 0xC7ED = +2 x 8 + L y 0xC7EE = +3 x 8 + H (el punto del disparo) y 0x6221
	ld a,(ix+002h)		;5973   ; +2...
	add a,a			;5976   ; ...x 8
	add a,a			;5977
	add a,a			;5978
	add a,l			;5979   ; + L
	ld (0c7edh),a		;597a   ; 0xC7ED
	ld a,(ix+003h)		;597d   ; +3...
	add a,a			;5980   ; ...x 8
	add a,a			;5981
	add a,a			;5982
	add a,h			;5983   ; + H
	ld (0c7eeh),a		;5984   ; 0xC7EE
	jp ataque_dibuja		;5987   ; 0x6221
L_598A:
	ld a,0aeh		;598a
	jp 00257h		;598c   ; -> motor L_0257
L_598F:
	ld a,093h		;598f
	jp 00257h		;5991   ; -> motor L_0257
animacion_paso:		; El paso B de la animacion A del enemigo (la palabra +0A de su ficha, tabla de palabras): C = el byte; con 0xFE, la palabra (0x59BC)
	push af			;5994   ; se guardan
	push bc			;5995
	dec a			;5996   ; desde 0
	push af			;5997   ; se guarda
	call ficha_de_ix		;5998   ; la ficha
	ld de,0000ah		;599b   ; +0A
	add hl,de			;599e   ; sumado
	ld e,(hl)			;599f   ; la palabra...
	inc hl			;59a0
	ld d,(hl)			;59a1   ; ...en DE
	ex de,hl			;59a2   ; HL
	pop af			;59a3   ; A
	call 00a10h		;59a4   ; -> motor palabra_de_tabla_m | HL = la animacion
	pop bc			;59a7   ; BC
	ld a,b			;59a8   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;59a9   ; -> motor suma_a_hl_m | sumado
	ld c,(hl)			;59ac   ; C = el byte
	inc hl			;59ad   ; siguiente
	inc b			;59ae   ; B + 1
	pop af			;59af   ; A
	inc c			;59b0   ; 0xFF?
	jr z,L_59BA		;59b1   ; si
	inc c			;59b3   ; 0xFE?
	call z,palabra_b2		;59b4   ; si: la palabra
	dec c			;59b7   ; C...
	dec c			;59b8   ; ...otra vez
	ret			;59b9   ; vuelve
L_59BA:
	dec c			;59ba
	ret			;59bb
palabra_b2:		; HL = la palabra de HL y B + 2
	ld e,(hl)			;59bc   ; E
	inc hl			;59bd   ; siguiente
	inc b			;59be   ; B + 1
	ld d,(hl)			;59bf   ; D
	inc b			;59c0   ; B + 1
	ex de,hl			;59c1   ; HL
	ret			;59c2   ; vuelve
aviso:		; El aviso A (sin la bandera 0x106F): el texto por 0x11A2 (lejos), 0x59E2 y, si 0xC06E es 0, 0x59F7
	ld b,a			;59c3   ; B = el aviso
	push bc			;59c4   ; se guarda
	ld de,0106fh		;59c5   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;59c8   ; -> motor lee_variable
	pop bc			;59cb   ; BC
	or a			;59cc   ; puesta?
	ret nz			;59cd   ; si: vuelve
	ld a,b			;59ce   ; el aviso
	push bc			;59cf   ; se guarda
	call 011a2h		;59d0   ; -> motor llama_lejos_pagina | el texto
	call L_59E2		;59d3   ; 0x59E2
	pop bc			;59d6   ; BC
	ld a,(0c06eh)		;59d7   ; 0xC06E
	and a			;59da   ; 0?
	jr nz,L_59E1		;59db   ; no
	call L_59F7		;59dd   ; 0x59F7
	ret			;59e0   ; vuelve
L_59E1:
	ret			;59e1
L_59E2:
	ld a,(0c028h)		;59e2   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;59e5
	xor 001h		;59e6
	add a,a			;59e8
	add a,a			;59e9
	or b			;59ea   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00081h		;59eb   ; HL = desde (x, y) (copia_hmmm)
	ld de,00081h		;59ee   ; DE = a (x, y) (copia_hmmm)
	ld bc,0001fh		;59f1   ; BC = ancho x alto (copia_hmmm)
	jp 00f0ch		;59f4   ; -> motor copia_hmmm_nucleo
L_59F7:
	ld a,b			;59f7   ; B
	cp 002h		;59f8   ; 2?
	jr z,L_5A0B		;59fa   ; si
	cp 00eh		;59fc   ; 0x0E?
	jr z,L_5A0B		;59fe   ; si
	cp 008h		;5a00   ; 8?
	jr z,L_5A0B		;5a02   ; si
	ld a,(0c2aah)		;5a04   ; la accion
	cp 001h		;5a07   ; 1?
	jr z,L_5A56		;5a09   ; si
L_5A0B:
	ld a,0f0h		;5a0b
	ld (0c0a5h),a		;5a0d
	call 01ec4h		;5a10   ; -> motor L_1EC4
L_5A13:
	call L_5A69		;5a13
	jr nz,L_5A1D		;5a16
	call L_57C4		;5a18
	jr L_5A13		;5a1b
L_5A1D:
	ld a,065h		;5a1d
	call 00257h		;5a1f   ; -> motor L_0257
	ld a,01eh		;5a22
	call L_5A31		;5a24
	call 01ed4h		;5a27   ; -> motor L_1ED4
	ld a,(0c01bh)		;5a2a   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	rla			;5a2d
	rla			;5a2e
	rla			;5a2f
	ret			;5a30
L_5A31:
	ld (0c042h),a		;5a31   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
L_5A34:
	call L_57C4		;5a34
	ei			;5a37
	ld a,(0c042h)		;5a38   ; A = 0xC042 cuenta_n_m (cuenta de cuadros que baja)
	or a			;5a3b
	jr nz,L_5A34		;5a3c
	ret			;5a3e
L_5A3F:
	ld (0c042h),a		;5a3f   ; 0xC042 cuenta_n_m = A (cuenta de cuadros que baja)
L_5A42:
	ld a,(0c7ffh)		;5a42
	or a			;5a45
	call nz,L_67CC		;5a46
	ld a,001h		;5a49
	call L_4FD6		;5a4b
	ei			;5a4e
	ld a,(0c042h)		;5a4f   ; A = 0xC042 cuenta_n_m (cuenta de cuadros que baja)
	or a			;5a52
	jr nz,L_5A42		;5a53
	ret			;5a55
L_5A56:
	ld b,008h		;5a56
espera_5a69:		; B cuadros mientras 0x5A69 no de NZ
	push bc			;5a58   ; se guarda
	call L_5A69		;5a59   ; 0x5A69
	pop bc			;5a5c   ; BC
	jr nz,L_5A67		;5a5d   ; NZ: acaba
	push bc			;5a5f   ; se guarda
	call L_57C4		;5a60   ; un cuadro
	pop bc			;5a63   ; BC
	djnz espera_5a69		;5a64   ; quedan
	ret			;5a66   ; vuelve
L_5A67:
	and a			;5a67
	ret			;5a68
L_5A69:
	call 00b81h		;5a69   ; -> motor lee_mandos_m
	ld a,(0c01bh)		;5a6c   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	and 030h		;5a6f
	ret			;5a71
L_5A72:
	ld c,007h		;5a72
	call L_7F5D		;5a74
	ld a,001h		;5a77   ; A = el valor (pon_variable)
	ld de,010abh		;5a79   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;5a7c   ; -> motor pon_variable
	ld a,(ix+001h)		;5a7f
	ld (0c2a7h),a		;5a82
	ld a,(ix+000h)		;5a85
	cp 010h		;5a88
	jr nc,enemigo_quita_c		;5a8a
	call 03350h		;5a8c   ; -> motor actor
	ld (hl),008h		;5a8f
enemigo_quita_c:		; Si no estan acabados los dos (0x45D8), el enemigo IX se quita (+0, +1 y +20 a 0)
	push ix		;5a91   ; se guarda
	call enemigos_acabados		;5a93   ; acabados?
	pop ix		;5a96   ; IX
	jr c,L_5AA7		;5a98   ; si
	ld (ix+000h),000h		;5a9a   ; +0 = 0
	ld (ix+001h),000h		;5a9e   ; +1 = 0
	ld (ix+020h),000h		;5aa2   ; +20 = 0
	ret			;5aa6   ; vuelve
L_5AA7:
	ld (ix+020h),000h		;5aa7
	ret			;5aab
L_5AAC:
	ld a,(0c801h)		;5aac
	sub 013h		;5aaf
	or a			;5ab1
	ret nz			;5ab2
	ld a,(0c824h)		;5ab3
	cp 014h		;5ab6
	jr c,combate_ganado		;5ab8
	ld a,(0ca64h)		;5aba
	cp 014h		;5abd
	jr c,combate_ganado		;5abf
	ld a,(0c218h)		;5ac1
	ld b,a			;5ac4
	push bc			;5ac5
	ld a,(0ce81h)		;5ac6   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	ld b,a			;5ac9
	ld a,(0c2c7h)		;5aca
	ld c,a			;5acd
	push bc			;5ace
	ld a,(0c761h)		;5acf
	ld b,a			;5ad2
	ld a,(0c0e1h)		;5ad3   ; A = 0xC0E1 destello_cuenta (cuadros que quedan de destello)
	ld c,a			;5ad6
	push bc			;5ad7
	call 09229h		;5ad8   ; -> combate L_9229
	ld a,(0ce81h)		;5adb   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	cp 00ah		;5ade
	pop bc			;5ae0
	ld a,b			;5ae1
	ld (0c761h),a		;5ae2
	ld a,c			;5ae5
	ld (0c0e1h),a		;5ae6   ; 0xC0E1 destello_cuenta = A (cuadros que quedan de destello)
	pop bc			;5ae9
	ld a,b			;5aea
	ld (0ce81h),a		;5aeb   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ld a,c			;5aee
	ld (0c2c7h),a		;5aef
	pop bc			;5af2
	ld a,b			;5af3
	ld (0c218h),a		;5af4
	ret nc			;5af7
combate_ganado:		; El aviso 0x2F, 0x5B1D, 0x5CCD, el sonido 0x5B, 0x5B65, 0x5B22, 0x5B39, 0xC2BB = 1 (se acaba), 0xC2A7 = 0x13 y acarreo
	ld a,02fh		;5af8   ; el aviso 0x2F
	call aviso		;5afa   ; se ensena
	call L_5B1D		;5afd   ; 0x5B1D
	call ganado_sprites		;5b00   ; 0x5CCD
	ld a,05bh		;5b03   ; el sonido 0x5B
	call 00257h		;5b05   ; -> motor L_0257 | se pide
	call L_5B65		;5b08   ; 0x5B65
	call L_5B22		;5b0b   ; 0x5B22
	call L_5B39		;5b0e   ; 0x5B39
	ld a,001h		;5b11   ; 1
	ld (0c2bbh),a		;5b13   ; 0xC2BB: se acaba
	ld a,013h		;5b16   ; 0x13
	ld (0c2a7h),a		;5b18   ; 0xC2A7
	scf			;5b1b   ; acarreo
	ret			;5b1c   ; vuelve
L_5B1D:
	ld a,(0c028h)		;5b1d   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	jr L_5B27		;5b20
L_5B22:
	ld a,(0c028h)		;5b22   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;5b25
L_5B27:
	ld c,a			;5b27
	xor 001h		;5b28
	add a,a			;5b2a
	add a,a			;5b2b
	add a,c			;5b2c   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00000h		;5b2d   ; HL = desde (x, y) (copia_hmmm)
	ld de,00000h		;5b30   ; DE = a (x, y) (copia_hmmm)
	ld bc,00080h		;5b33   ; BC = ancho x alto (copia_hmmm)
	jp 00f0ch		;5b36   ; -> motor copia_hmmm_nucleo
L_5B39:
	call L_5B43		;5b39
	call L_77BF		;5b3c
	call parte_bit7_quita		;5b3f
	ret			;5b42
L_5B43:
	ld ix,0c800h		;5b43
	call tres_marca		;5b47
	ld ix,0ca40h		;5b4a
tres_marca:		; El bit 7 de +1C del enemigo IX, de la parte +0xA0 y de la +0xC0
	set 7,(ix+01ch)		;5b4e   ; el enemigo
	ld de,000a0h		;5b52   ; +0xA0
	add ix,de		;5b55   ; sumado
	set 7,(ix+01ch)		;5b57   ; esa
	ld de,00020h		;5b5b   ; +0x20
	add ix,de		;5b5e   ; sumado
	set 7,(ix+01ch)		;5b60   ; esa
	ret			;5b64   ; vuelve
L_5B65:
	ld hl,00fa6h		;5b65
	ld (0d680h),hl		;5b68   ; 0xD680 tc_d680 = HL (trabajo del combate (un sitio o un puntero))
	ld hl,0101eh		;5b6b
	ld (0d682h),hl		;5b6e   ; 0xD682 tc_d682 = HL (trabajo del combate)
	ld b,036h		;5b71
L_5B73:
	push bc			;5b73
	call L_5B98		;5b74
	call L_5B86		;5b77
	ld bc,00001h		;5b7a
L_5B7D:
	dec bc			;5b7d   ; una menos
	ld a,b			;5b7e   ; B...
	or c			;5b7f   ; ...o C?
	jr nz,L_5B7D		;5b80   ; quedan
	pop bc			;5b82   ; BC
	djnz L_5B73		;5b83   ; otra
	ret			;5b85   ; vuelve
L_5B86:
	ld de,00007h		;5b86
	ld hl,(0d680h)		;5b89   ; HL = 0xD680 tc_d680 (trabajo del combate (un sitio o un puntero))
	add hl,de			;5b8c
	ld (0d680h),hl		;5b8d   ; 0xD680 tc_d680 = HL (trabajo del combate (un sitio o un puntero))
	ld hl,(0d682h)		;5b90   ; HL = 0xD682 tc_d682 (trabajo del combate)
	add hl,de			;5b93
	ld (0d682h),hl		;5b94   ; 0xD682 tc_d682 = HL (trabajo del combate)
	ret			;5b97
L_5B98:
	ld de,(0d682h)		;5b98   ; DE = 0xD682 tc_d682 (trabajo del combate)
	push de			;5b9c
	xor a			;5b9d
	ld (0d688h),a		;5b9e   ; 0xD688 tc_d688 = A (trabajo del combate)
	ld hl,01000h		;5ba1
	ld de,(0d680h)		;5ba4   ; DE = 0xD680 tc_d680 (trabajo del combate (un sitio o un puntero))
	ld (0d682h),de		;5ba8   ; 0xD682 tc_d682 = DE (trabajo del combate)
	call L_5BC0		;5bac
	pop de			;5baf
	ld (0d682h),de		;5bb0   ; 0xD682 tc_d682 = DE (trabajo del combate)
	ld hl,(0d680h)		;5bb4   ; HL = 0xD680 tc_d680 (trabajo del combate (un sitio o un puntero))
	ld a,001h		;5bb7
	ld (0d688h),a		;5bb9   ; 0xD688 tc_d688 = A (trabajo del combate)
	call L_5BC0		;5bbc
	ret			;5bbf
L_5BC0:
	ld (0d684h),hl		;5bc0   ; 0xD684 tc_d683+1 = HL (trabajo del combate)
L_5BC3:
	call L_5C43		;5bc3
	ret c			;5bc6
	call L_5C6D		;5bc7
	ret c			;5bca
	call L_5BD8		;5bcb
	ret c			;5bce
	ld hl,(0d686h)		;5bcf   ; HL = 0xD686 tc_d686 (trabajo del combate)
	inc hl			;5bd2
	ld (0d684h),hl		;5bd3   ; 0xD684 tc_d683+1 = HL (trabajo del combate)
	jr L_5BC3		;5bd6
L_5BD8:
	ld hl,(0d684h)		;5bd8   ; HL = 0xD684 tc_d683+1 (trabajo del combate)
	call h_es_16		;5bdb
	ret c			;5bde
	ld d,a			;5bdf
	push de			;5be0
	ld hl,(0d686h)		;5be1   ; HL = 0xD686 tc_d686 (trabajo del combate)
	call h_es_16		;5be4
	pop de			;5be7
	ret c			;5be8
	ld e,a			;5be9
	ld a,d			;5bea
	sub e			;5beb
	ccf			;5bec
	ret c			;5bed
	neg		;5bee
	ld b,a			;5bf0
	ld e,01ch		;5bf1
	ex de,hl			;5bf3
	call L_5C1B		;5bf4
	ld c,003h		;5bf7
lineas_lista:		; Lineas horizontales (0x0E27) en la pagina que se ve con los colores de DE hasta 0xFF, una fila abajo cada una
	ld a,(de)			;5bf9   ; el color
	inc de			;5bfa   ; siguiente
	cp 0ffh		;5bfb   ; 0xFF?
	ld c,a			;5bfd   ; C
	ld a,(0c028h)		;5bfe   ; la pagina
	push af			;5c01   ; se guarda
	inc l			;5c02   ; la fila siguiente
	push hl			;5c03   ; se guardan
	push bc			;5c04
	push de			;5c05
	call h_al_reves		;5c06   ; H al reves
	call 00e27h		;5c09   ; -> motor linea_h_pagina_nucleo | la linea
	pop de			;5c0c   ; se recuperan
	pop bc			;5c0d
	pop hl			;5c0e
	pop af			;5c0f   ; A
	jr nz,lineas_lista		;5c10   ; no era 0xFF: otra
	or a			;5c12   ; sin acarreo
	ret			;5c13   ; vuelve
h_al_reves:		; H = not H - B
	push af			;5c14   ; se guarda
	ld a,h			;5c15   ; H
	cpl			;5c16   ; al reves
	sub b			;5c17   ; - B
	ld h,a			;5c18   ; H
	pop af			;5c19   ; A
	ret			;5c1a   ; vuelve
L_5C1B:
	ld a,(0d688h)		;5c1b   ; A = 0xD688 tc_d688 (trabajo del combate)
	ld de,05c27h		;5c1e
	or a			;5c21
	ret nz			;5c22
	ld de,05c2dh		;5c23
	ret			;5c26

; ----------------------------------------------------------------------
; DATOS colores_5c27: Listas de colores de lineas (0x5BF9, desde 0x5C1E)
;   acabadas en 0xFF
;   0x5c27..0x5c3b  (20 bytes)
DATA_colores_5c27:
	defb 004h,005h,001h,005h,004h,0ffh,002h,002h,002h,002h,002h,0ffh,002h,002h,002h,002h	; 5c27  ................
	defb 002h,002h,002h,0ffh	; 5c37

; ======================================================================
; CODIGO 0x5c3b..0x5cff  (196 bytes)
; ======================================================================


h_es_16:		; Acarreo si H no es 16; si lo es, Z con L = 0
	ld a,h			;5c3b   ; H
	cp 010h		;5c3c   ; 16?
	scf			;5c3e   ; acarreo
	ret nz			;5c3f   ; no: vuelve
	ld a,l			;5c40   ; L
	or a			;5c41   ; 0?
	ret			;5c42   ; vuelve
L_5C43:
	ld hl,(0d684h)		;5c43   ; HL = 0xD684 tc_d683+1 (trabajo del combate)
	call L_5C53		;5c46
	ret c			;5c49
	or a			;5c4a
	ld (0d684h),hl		;5c4b   ; 0xD684 tc_d683+1 = HL (trabajo del combate)
	ld a,l			;5c4e
	ld (0d68ah),a		;5c4f
	ret			;5c52
L_5C53:
	exx			;5c53
	ld de,0d694h		;5c54
	exx			;5c57
punto_en_lista:		; Busca HL en la lista de puntos de DE' (4 bytes: x, y, C, ...) hasta 0x80 (0x5CAD, 0x5CC3)
	call punto_lee		;5c58   ; el siguiente
	ret c			;5c5b   ; el final: vuelve
	call hl_es_de		;5c5c   ; es HL?
	exx			;5c5f   ; los alternos
	inc de			;5c60   ; +4
	inc de			;5c61
	inc de			;5c62
	inc de			;5c63
	exx			;5c64   ; los normales
	jr nc,punto_en_lista		;5c65   ; no: otro
	or a			;5c67   ; sin acarreo
	bit 0,c		;5c68   ; bit 0 de C?
	ret z			;5c6a   ; no: vuelve
	jr L_5CC9		;5c6b   ; 0x5CC9
L_5C6D:
	ld hl,(0d684h)		;5c6d   ; HL = 0xD684 tc_d683+1 (trabajo del combate)
	call L_5C7C		;5c70
	ret c			;5c73
	ld (0d686h),hl		;5c74   ; 0xD686 tc_d686 = HL (trabajo del combate)
	ld a,l			;5c77
	ld (0d68bh),a		;5c78
	ret			;5c7b
L_5C7C:
	exx			;5c7c
	ld de,0d694h		;5c7d
	exx			;5c80
L_5C81:
	call punto_lee		;5c81
	ret c			;5c84
	exx			;5c85
	inc de			;5c86
	inc de			;5c87
	inc de			;5c88
	inc de			;5c89
	exx			;5c8a
	call hl_es_de		;5c8b
	jr nc,L_5C81		;5c8e
	bit 0,c		;5c90
	jr z,L_5CA3		;5c92
	push hl			;5c94
	ld hl,(0d682h)		;5c95   ; HL = 0xD682 tc_d682 (trabajo del combate)
	call hl_es_de		;5c98
	pop hl			;5c9b
	jr nc,L_5C81		;5c9c
	scf			;5c9e
	ld hl,(0d682h)		;5c9f   ; HL = 0xD682 tc_d682 (trabajo del combate)
	ret			;5ca2
L_5CA3:
	ld hl,(0d682h)		;5ca3   ; HL = 0xD682 tc_d682 (trabajo del combate)
	call hl_es_de		;5ca6
	jr nc,L_5CC9		;5ca9
	or a			;5cab
	ret			;5cac
punto_lee:		; DE = el punto de DE' (y, x) y C = su tercer byte; acarreo con 0x80 (el final)
	exx			;5cad   ; los alternos
	ld a,(de)			;5cae   ; el primero
	inc de			;5caf   ; siguiente
	ex af,af'			;5cb0   ; A'
	ld a,(de)			;5cb1   ; el segundo
	inc de			;5cb2   ; siguiente
	exx			;5cb3   ; los normales
	cp 080h		;5cb4   ; 0x80?
	scf			;5cb6   ; acarreo
	ret z			;5cb7   ; el final
	ld d,a			;5cb8   ; D
	ex af,af'			;5cb9   ; A'
	ld e,a			;5cba   ; E
	exx			;5cbb   ; los alternos
	ld a,(de)			;5cbc   ; el tercero
	dec de			;5cbd   ; atras...
	dec de			;5cbe   ; ...dos
	exx			;5cbf   ; los normales
	ld c,a			;5cc0   ; C
	or a			;5cc1   ; sin acarreo
	ret			;5cc2   ; vuelve
hl_es_de:		; Z si HL = DE
	ld a,h			;5cc3   ; H
	cp d			;5cc4   ; = D?
	ret nz			;5cc5   ; no: vuelve
	ld a,l			;5cc6   ; L
	cp e			;5cc7   ; = E?
	ret			;5cc8   ; vuelve
L_5CC9:
	ld h,d			;5cc9
	ld l,e			;5cca
	or a			;5ccb
	ret			;5ccc
ganado_sprites:		; Los 32 bytes de sprites de 0x5CFF a 0xD690, colocados por la columna del segundo enemigo (0xCA43)...
	ld hl,05cffh		;5ccd   ; los sprites
	ld de,0d690h		;5cd0   ; a 0xD690
	ld bc,00020h		;5cd3   ; 32 bytes
	ldir		;5cd6   ; copia
	ld a,(0ca43h)		;5cd8   ; la columna del segundo
	add a,a			;5cdb   ; x 8...
	add a,a			;5cdc
	add a,a			;5cdd
	add a,028h		;5cde   ; ...+ 40
	cpl			;5ce0   ; al reves
	ld (0d6a4h),a		;5ce1   ; 0xD6A4
	cpl			;5ce4   ; al reves
	add a,010h		;5ce5   ; + 16
	cpl			;5ce7   ; al reves
	ld (0d6a0h),a		;5ce8   ; 0xD6A0
	ld a,(0c803h)		;5ceb
	add a,a			;5cee
	add a,a			;5cef
	add a,a			;5cf0
	add a,028h		;5cf1
	cpl			;5cf3
	ld (0d69ch),a		;5cf4
	cpl			;5cf7
	add a,010h		;5cf8
	cpl			;5cfa
	ld (0d698h),a		;5cfb
	ret			;5cfe

; ----------------------------------------------------------------------
; DATOS sprites_ganado: 8 sprites (y, x, dibujo, color) que 0x5CCD copia a
;   0xD690
;   0x5cff..0x5d1f  (32 bytes)
DATA_sprites_ganado:
	defb 000h,080h,001h,000h	; 5cff
	defb 000h,010h,001h,000h	; 5d03
	defb 080h,010h,000h,000h	; 5d07
	defb 080h,010h,001h,000h	; 5d0b
	defb 080h,010h,000h,000h	; 5d0f
	defb 080h,010h,001h,000h	; 5d13
	defb 0ffh,010h,000h,000h	; 5d17
	defb 000h,080h,001h,000h	; 5d1b

; ======================================================================
; CODIGO 0x5d1f..0x5d8a  (107 bytes)
; ======================================================================


tras_ataque:		; 0x6DAC, las partes 0x40, dos iguales, 0x5D77, 0x7F5D con 9, 0x77AB, 0x7F5D con 0x0A
	call L_6DAC		;5d1f   ; 0x6DAC
	ld c,c			;5d22   ; ld c,c
	call 083bch		;5d23   ; -> combate partes_marca_40 | las partes 0x40
	ld c,c			;5d26   ; ld c,c
	call 08086h		;5d27   ; -> combate gemelo_copia | dos iguales
	ld c,c			;5d2a   ; ld c,c
	call L_5D77		;5d2b   ; 0x5D77
	ld c,c			;5d2e   ; ld c,c
	ld c,009h		;5d2f   ; C = 9
	call L_7F5D		;5d31   ; 0x7F5D
	ld c,c			;5d34   ; ld c,c
	call L_77AB		;5d35   ; 0x77AB
	ld c,c			;5d38   ; ld c,c
	ld c,00ah		;5d39   ; C = 0x0A
	call L_7F5D		;5d3b   ; 0x7F5D
tras_disparo_2:		; 0x6DAC, las partes 0xA0, dos iguales, 0x77AF, 0x7F5D con 0x0B, 0x7B0B y las partes a 0
	call L_6DAC		;5d3e   ; 0x6DAC
	ld c,c			;5d41   ; ld c,c
	call 083c4h		;5d42   ; -> combate partes_marca_a0 | las partes 0xA0
	ld c,c			;5d45   ; ld c,c
	call 08086h		;5d46   ; -> combate gemelo_copia | dos iguales
	ld c,c			;5d49   ; ld c,c
	call tocado_borra		;5d4a   ; 0x77AF
	ld c,c			;5d4d   ; ld c,c
	call 0807bh		;5d4e   ; -> combate gemelo_mira | dos iguales
	ld c,c			;5d51   ; ld c,c
	ld c,00bh		;5d52   ; C = 0x0B
	call L_7F5D		;5d54   ; 0x7F5D
	ld c,c			;5d57   ; ld c,c
	call parte_bit7_quita		;5d58   ; 0x7B0B
	ld c,c			;5d5b   ; ld c,c
	call 083c0h		;5d5c   ; -> combate partes_marca_0 | las partes a 0
	ld c,c			;5d5f   ; ld c,c
	ret			;5d60   ; vuelve
disparos_borra:		; 0x6E85 y los disparos (0xC780-0xC7FF) a 0; 0xC7EB = 30
	call L_6E85		;5d61   ; 0x6E85
	ld hl,0c780h		;5d64   ; 0xC780...
	ld de,0c781h		;5d67   ; DE = HL + 1
	ld bc,0007fh		;5d6a   ; ...128 bytes
	ld (hl),000h		;5d6d   ; a 0
	ldir		;5d6f   ; borrado
	ld a,01eh		;5d71   ; 30
	ld (0c7ebh),a		;5d73   ; 0xC7EB
	ret			;5d76   ; vuelve
L_5D77:
	call L_61C4		;5d77
	call L_5D81		;5d7a
	call punto_arma		;5d7d
	ret			;5d80
L_5D81:
	ld a,(0c2a5h)		;5d81
	cp 016h		;5d84
	ret nc			;5d86
	call 009ffh		;5d87   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_5D8A: Tabla de saltos (22 destinos de codigo), tras el call de
;   0x5D87
;   0x5d8a..0x5db6  (44 bytes)
DATA_saltos_5D8A:
	defw 05dd0h,05ddch,05de8h,05df0h,05e10h,05e1bh,05e27h,05e43h	; 5d8a
	defw 05e52h,05e5dh,05e6ch,05e74h,05e83h,05e8bh,05e93h,05ec3h	; 5d9a
	defw 05ed0h,05eddh,0672dh,06731h,068e5h,05f2ch	; 5daa

; ======================================================================
; CODIGO 0x5db6..0x5dcf  (25 bytes)
; ======================================================================


punto_arma:		; Con un arma (menos de 0x0C): 0xC2FE = 1 y 0xC2FF = el punto 0xC7E4 + su tamano - 1 (0x8EB2)
	ld hl,0c2feh		;5db6   ; 0xC2FE
	ld (hl),000h		;5db9   ; = 0
	ld a,(0c2a5h)		;5dbb   ; lo elegido
	cp 00ch		;5dbe   ; un arma?
	ret nc			;5dc0   ; no: vuelve
	inc (hl)			;5dc1   ; = 1
	call 08eb2h		;5dc2   ; -> combate arma_tamano | B y C
	dec b			;5dc5   ; - 1
	dec c			;5dc6   ; - 1
	ld hl,(0c7e4h)		;5dc7   ; el punto
	add hl,bc			;5dca   ; + BC
	ld (0c2ffh),hl		;5dcb   ; 0xC2FF
	ret			;5dce   ; vuelve

; ----------------------------------------------------------------------
; DATOS ret_5DCF: Un ret suelto
;   0x5dcf..0x5dd0  (1 bytes)
DATA_ret_5DCF:
	defb 0c9h	; 5dcf

; ======================================================================
; CODIGO 0x5dd0..0x5f1f  (335 bytes)
; ======================================================================


L_5DD0:
	ld a,08ch		;5dd0
	call L_5FBF		;5dd2
	xor a			;5dd5
	ld (0c796h),a		;5dd6
	jp L_60AA		;5dd9
L_5DDC:
	ld a,0a4h		;5ddc
	call L_5FBF		;5dde
	xor a			;5de1
	ld (0c796h),a		;5de2
	jp L_60AA		;5de5
L_5DE8:
	ld a,0bch		;5de8
	call L_5FBF		;5dea
	jp efecto_5ff5		;5ded
disparo_98:		; El dibujo 0x98 (0x5FBF), 0xC2F4 = 1 si el punto (0xC7E4) esta a la izquierda (menos de 15), 0xC796 = 1 y el disparo (0x60AA)
	ld a,098h		;5df0   ; 0x98
	call L_5FBF		;5df2   ; el dibujo
	ld hl,(0c7e4h)		;5df5   ; el punto
	ld a,h			;5df8   ; la columna
	cp 00fh		;5df9   ; 15?
	ld a,001h		;5dfb   ; 1
	jr c,L_5E00		;5dfd   ; menos
	dec a			;5dff   ; 0
L_5E00:
	ld (0c2f4h),a		;5e00   ; 0xC2F4
	ld a,001h		;5e03   ; 1
	ld (0c796h),a		;5e05   ; 0xC796
	call L_60AA		;5e08   ; el disparo
	xor a			;5e0b   ; 0
	ld (0c2f4h),a		;5e0c   ; 0xC2F4
	ret			;5e0f   ; vuelve
L_5E10:
	ld a,0c8h		;5e10
	call L_5FBF		;5e12
	ld hl,061ebh		;5e15
	jp L_5FCF		;5e18
L_5E1B:
	ld a,0b0h		;5e1b
	call L_5FBF		;5e1d
	xor a			;5e20
	ld (0c796h),a		;5e21
	jp L_60AA		;5e24
disparo_8c:		; El dibujo 0x8C, 0xC2F4 al azar, 0xC796 = 1 y el recorrido 0x61EB (0x5F99)
	ld a,08ch		;5e27   ; 0x8C
	call L_5FBF		;5e29   ; el dibujo
	ld a,r		;5e2c   ; el registro R
	and 001h		;5e2e   ; 0 o 1
	ld (0c2f4h),a		;5e30   ; 0xC2F4
	ld a,001h		;5e33   ; 1
	ld (0c796h),a		;5e35   ; 0xC796
	ld hl,061ebh		;5e38   ; el recorrido
	call L_5F99		;5e3b   ; se hace
	xor a			;5e3e   ; 0
	ld (0c2f4h),a		;5e3f   ; 0xC2F4
	ret			;5e42   ; vuelve
disparo_a4:		; El dibujo 0xA4, 0xC796 = 0 y el recorrido 0x61EB
	ld a,0a4h		;5e43   ; 0xA4
	call L_5FBF		;5e45   ; el dibujo
	xor a			;5e48   ; 0
	ld (0c796h),a		;5e49   ; 0xC796
	ld hl,061ebh		;5e4c   ; el recorrido
	jp L_5F99		;5e4f   ; se hace
L_5E52:
	ld a,0bch		;5e52
	call L_5FBF		;5e54
	ld hl,06201h		;5e57
	jp L_5FCF		;5e5a
disparo_b0:		; El dibujo 0xB0, 0xC796 = 0 y el recorrido 0x61F4
	ld a,0b0h		;5e5d   ; 0xB0
	call L_5FBF		;5e5f   ; el dibujo
	xor a			;5e62   ; 0
	ld (0c796h),a		;5e63   ; 0xC796
	ld hl,061f4h		;5e66   ; el recorrido
	jp L_5F99		;5e69   ; se hace
L_5E6C:
	ld a,0d4h		;5e6c
	call L_5FBF		;5e6e
	jp efecto_5ff5		;5e71
disparo_98b:		; El dibujo 0x98, 0xC796 = 0 y el recorrido 0x620E
	ld a,098h		;5e74   ; 0x98
	call L_5FBF		;5e76   ; el dibujo
	xor a			;5e79   ; 0
	ld (0c796h),a		;5e7a   ; 0xC796
	ld hl,0620eh		;5e7d   ; el recorrido
	jp L_5F99		;5e80   ; se hace
L_5E83:
	ld hl,00f0ch		;5e83
	ld de,08060h		;5e86
	jr efecto_5e99		;5e89
L_5E8B:
	ld hl,00f09h		;5e8b
	ld de,08048h		;5e8e
	jr efecto_5e99		;5e91
L_5E93:
	ld hl,00f07h		;5e93
	ld de,08038h		;5e96
efecto_5e99:		; El dibujo 0x8C, 0xC796 = 2, 0x60AD, 0x6E99 con 0x20 en (0, 0x6C), 0xC2A8 = 1, 0x7C76, sprites fuera y 60 de espera
	push de			;5e99   ; se guardan
	push hl			;5e9a
	ld a,08ch		;5e9b   ; 0x8C
	call L_5FBF		;5e9d   ; el dibujo
	ld a,002h		;5ea0   ; 2
	ld (0c796h),a		;5ea2   ; 0xC796
	pop hl			;5ea5   ; HL
	call disparo_vuela		;5ea6   ; 0x60AD
	ld l,06ch		;5ea9   ; L = 0x6C
	ld h,000h		;5eab   ; H = 0
	ld a,020h		;5ead   ; 0x20
	call L_6E99		;5eaf   ; 0x6E99
	ld a,001h		;5eb2   ; 1
	ld (0c2a8h),a		;5eb4   ; 0xC2A8
	pop de			;5eb7   ; DE
	call L_7C76		;5eb8   ; 0x7C76
	call sprites_0_7_fuera		;5ebb   ; sprites fuera
	ld a,03ch		;5ebe   ; A = cuadros que se espera (espera_n)
	jp 005a6h		;5ec0   ; -> motor espera_n_m
disparo_11:		; Con un disparo libre (0x5F0D): +1E = 12 y el arma 0x11 (0x5EE8)
	call disparo_libre		;5ec3   ; libre?
	ret nz			;5ec6   ; no: vuelve
	ld a,00ch		;5ec7   ; 12
	ld (ix+01eh),a		;5ec9   ; +1E
	ld a,011h		;5ecc   ; 0x11
	jr disparo_sale		;5ece   ; 0x5EE8
disparo_12:		; Con un disparo libre: +1E = 12 y el arma 0x12
	call disparo_libre		;5ed0   ; libre?
	ret nz			;5ed3   ; no: vuelve
	ld a,00ch		;5ed4   ; 12
	ld (ix+01eh),a		;5ed6   ; +1E
	ld a,012h		;5ed9   ; 0x12
	jr disparo_sale		;5edb   ; 0x5EE8
L_5EDD:
	call disparo_libre		;5edd
	ret nz			;5ee0
	ld a,008h		;5ee1
	ld (ix+01eh),a		;5ee3
	ld a,013h		;5ee6
disparo_sale:		; El disparo IX: +3 = A, +0 y +0F = 1, +10 = el arma; su sitio (0x8423), 0x6E99 con 9 en (0x22, 0x0A), el sonido 0xAF y se pintan (0x6FDB)
	ld (ix+003h),a		;5ee8   ; +3
	ld a,001h		;5eeb   ; 1
	ld (ix+000h),a		;5eed   ; +0
	ld (ix+00fh),a		;5ef0   ; +0F
	ld a,(0c2a5h)		;5ef3   ; el arma
	ld (ix+010h),a		;5ef6   ; +10
	call 08423h		;5ef9   ; -> combate sitio_busca | su sitio
	ld l,00ah		;5efc   ; L = 0x0A
	ld h,022h		;5efe   ; H = 0x22
	ld a,009h		;5f00   ; 9
	call L_6E99		;5f02   ; 0x6E99
	ld a,0afh		;5f05   ; el sonido 0xAF
	call 00257h		;5f07   ; -> motor L_0257 | se pide
	jp L_6FDB		;5f0a   ; se pintan
disparo_libre:		; IX = el primer disparo libre de 0xC7A0 y 0xC7C0 (Z si hay)
	ld ix,0c7a0h		;5f0d   ; el primero
	ld a,(ix+000h)		;5f11   ; +0
	or a			;5f14   ; 0?
	ret z			;5f15   ; libre: vuelve
	ld ix,0c7c0h		;5f16   ; el segundo
	ld a,(ix+000h)		;5f1a   ; +0
	or a			;5f1d   ; 0?
	ret			;5f1e   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_5F1F: El dibujo 0x8C, 0xC796 = 2 y jp 0x60AA: codigo que el
;   trazado no alcanza
;   0x5f1f..0x5f2c  (13 bytes)
DATA_sin_trazar_5F1F:
	defb 03eh,08ch,0cdh,0bfh,05fh,03eh,002h,032h,096h,0c7h,0c3h,0aah,060h	; 5f1f  >..._>.2....`

; ======================================================================
; CODIGO 0x5f2c..0x5fc7  (155 bytes)
; ======================================================================


disparo_8c_2:		; El dibujo 0x8C, 0xC796 = 2, 0x60AD con 0x0F00, el sonido 0x7B, 0x6E99 con 8 y (0, 0x20), 0xC2A8 = 1 y 3 vueltas
	ld a,08ch		;5f2c   ; 0x8C
	call L_5FBF		;5f2e   ; el dibujo
	ld a,002h		;5f31   ; 2
	ld (0c796h),a		;5f33   ; 0xC796
	ld hl,00f00h		;5f36   ; 0x0F00
	call disparo_vuela		;5f39   ; 0x60AD
	ld a,07bh		;5f3c   ; el sonido 0x7B
	call 00257h		;5f3e   ; -> motor L_0257 | se pide
	ld l,020h		;5f41   ; L = 0x20
	ld h,000h		;5f43   ; H = 0
	ld a,008h		;5f45   ; 8
	call L_6E99		;5f47   ; 0x6E99
	ld a,001h		;5f4a   ; 1
	ld (0c2a8h),a		;5f4c   ; 0xC2A8
	ld b,003h		;5f4f   ; 3
efecto_5f51:		; B pasos del sprite 0x74 - B en (0x80, 8) con 2 cuadros; 0x6171, un cuadro, 10 de espera, destello, 0x6171 y 60 de espera
	push bc			;5f51   ; se guarda
	call sprites_0_3_fuera		;5f52   ; sprites fuera
	ld a,074h		;5f55   ; 0x74...
	sub b			;5f57   ; ...- B
	ld e,008h		;5f58   ; E = 8
	ld d,080h		;5f5a   ; D = 0x80
	ld c,000h		;5f5c   ; C = 0
	call sprite_pon_c		;5f5e   ; el sprite
	call cuadro_combate		;5f61   ; un cuadro
	call cuadro_combate		;5f64   ; un cuadro
	pop bc			;5f67   ; BC
	djnz efecto_5f51		;5f68   ; quedan
	call L_6171		;5f6a   ; 0x6171
	call cuadro_combate		;5f6d   ; un cuadro
	ld a,00ah		;5f70   ; A = cuadros que se espera (espera_n)
	call 005a6h		;5f72   ; -> motor espera_n_m
	call paleta_destello_2		;5f75   ; destello
	call L_6171		;5f78   ; 0x6171
	ld a,03ch		;5f7b   ; A = cuadros que se espera (espera_n)
	call 005a6h		;5f7d   ; -> motor espera_n_m
	ld a,(0c2a9h)		;5f80   ; el fondo
	and 07fh		;5f83   ; sin el bit 7
	or a			;5f85
	jr z,L_5F96		;5f86
	cp 002h		;5f88
	jr z,L_5F96		;5f8a
	ld a,080h		;5f8c
	ld (0c2a9h),a		;5f8e
	ld a,080h		;5f91
	call L_4FD6		;5f93
L_5F96:
	jp paleta_pon_2		;5f96
L_5F99:
	ld de,(0c7e4h)		;5f99
	push de			;5f9d
	ld b,(hl)			;5f9e
	inc hl			;5f9f
recorrido:		; B pasos: el punto 0xC7E4/0xC7E5 + los dos bytes de HL y el disparo (0x60AA); al acabar, el punto vuelve a DE
	push bc			;5fa0   ; se guarda
	ld a,(0c7e4h)		;5fa1   ; x
	add a,(hl)			;5fa4   ; + el paso
	ld (0c7e4h),a		;5fa5   ; guardada
	inc hl			;5fa8   ; siguiente
	ld a,(0c7e5h)		;5fa9   ; y
	add a,(hl)			;5fac   ; + el paso
	ld (0c7e5h),a		;5fad   ; guardada
	inc hl			;5fb0   ; siguiente
	push hl			;5fb1   ; se guarda
	call L_60AA		;5fb2   ; el disparo
	pop hl			;5fb5   ; HL
	pop bc			;5fb6   ; BC
	djnz recorrido		;5fb7   ; quedan
	pop de			;5fb9   ; el punto de antes
	ld (0c7e4h),de		;5fba   ; otra vez
	ret			;5fbe   ; vuelve
L_5FBF:
	ld l,a			;5fbf
	ld h,00ch		;5fc0
	ld a,00ch		;5fc2
	jp L_6E99		;5fc4

; ----------------------------------------------------------------------
; DATOS sin_trazar_5FC7: ld l,a; ld h,0; ld a,0x0C; jp 0x6E99: codigo que el
;   trazado no alcanza
;   0x5fc7..0x5fcf  (8 bytes)
DATA_sin_trazar_5FC7:
	defb 06fh,026h,000h,03eh,00ch,0c3h,099h,06eh	; 5fc7  o&.>...n

; ======================================================================
; CODIGO 0x5fcf..0x604e  (127 bytes)
; ======================================================================


L_5FCF:
	ld de,(0c7e4h)		;5fcf
	push de			;5fd3
	ld b,(hl)			;5fd4
	inc hl			;5fd5
recorrido_b:		; Como 0x5FA0 con 0x5FF5 en cada paso
	push bc			;5fd6   ; se guarda
	ld a,(0c7e4h)		;5fd7   ; x
	add a,(hl)			;5fda   ; + el paso
	ld (0c7e4h),a		;5fdb   ; guardada
	inc hl			;5fde   ; siguiente
	ld a,(0c7e5h)		;5fdf   ; y
	add a,(hl)			;5fe2   ; + el paso
	ld (0c7e5h),a		;5fe3   ; guardada
	inc hl			;5fe6   ; siguiente
	push hl			;5fe7   ; se guarda
	call efecto_5ff5		;5fe8   ; 0x5FF5
	pop hl			;5feb   ; HL
	pop bc			;5fec   ; BC
	djnz recorrido_b		;5fed   ; quedan
	pop de			;5fef   ; el punto de antes
	ld (0c7e4h),de		;5ff0   ; otra vez
	ret			;5ff4   ; vuelve
efecto_5ff5:		; 0x6E99 con 6 y (0x18, 0x58), 0xC2A8 = 1 y 6 vueltas
	ld l,058h		;5ff5   ; L = 0x58
	ld h,018h		;5ff7   ; H = 0x18
	ld a,006h		;5ff9   ; 6
	call L_6E99		;5ffb   ; 0x6E99
	ld a,001h		;5ffe   ; 1
	ld (0c2a8h),a		;6000   ; 0xC2A8
	ld b,006h		;6003   ; 6
L_6005:
	push bc			;6005
	ld a,061h		;6006
	call 00257h		;6008   ; -> motor L_0257
	ld c,b			;600b
	ld b,006h		;600c
L_600E:
	push bc			;600e   ; se guarda
	ld hl,(0c7e4h)		;600f   ; el punto
	call a_puntos		;6012   ; 0x6FA3
	ld e,076h		;6015   ; E = 0x76
	ld d,h			;6017   ; D = H
	ld a,(0c2a5h)		;6018   ; el arma
	ld c,a			;601b   ; C
	cp 00ah		;601c   ; 0x0A?
	ld a,044h		;601e   ; 0x44
	jr z,efecto_pinta		;6020   ; si
	ld a,c			;6022   ; el arma
	cp 004h		;6023   ; 4?
	ld a,03dh		;6025   ; 0x3D
	jr z,efecto_pinta		;6027   ; si
	ld a,036h		;6029   ; 0x36
efecto_pinta:		; El sprite A - B (0x6EDA), 0x605E, los sprites 0xD600-0xD60C fuera (0xE0)
	sub b			;602b   ; - B
	ld c,000h		;602c   ; C = 0
	call sprite_pon_c		;602e   ; el sprite
	pop bc			;6031   ; BC
	push bc			;6032   ; se guarda
	ld a,b			;6033   ; B
	cp 005h		;6034   ; 5?
	call disparo_parte		;6036   ; 0x605E
	ld a,0e0h		;6039   ; 0xE0
	ld (0d600h),a		;603b   ; fuera
	ld (0d604h),a		;603e   ; fuera
	ld (0d608h),a		;6041   ; fuera
	ld (0d60ch),a		;6044   ; fuera
	pop bc			;6047   ; BC
	djnz L_600E		;6048   ; quedan
	pop bc			;604a   ; BC
	djnz L_6005		;604b   ; otra vuelta
	ret			;604d   ; vuelve

; ----------------------------------------------------------------------
; DATOS pasos_604e: 8 palabras: los pasos de 0x605E (con signo)
;   0x604e..0x605e  (16 bytes)
DATA_pasos_604e:
	defw 00000h,006fch,0fcfdh,00301h,000fbh,0fe03h,00202h,0fdfeh	; 604e

; ======================================================================
; CODIGO 0x605e..0x6186  (296 bytes)
; ======================================================================


disparo_parte:		; Si el punto toca una parte (0x8C0E) con +6 o con el bit 7 de +1C: el dibujo de la parte (0x6088); tabla 0x604E por C - 1
	jr nc,L_60A7		;605e   ; sin acarreo
	dec a			;6060   ; - 1
	jp z,L_60A2		;6061   ; 0
	dec b			;6064   ; B - 1
	ld a,c			;6065   ; C
	dec a			;6066   ; A = la entrada (palabra_de_tabla)
	ld hl,0604eh		;6067   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;606a   ; -> motor palabra_de_tabla_m
	ex de,hl			;606d   ; DE
	ld hl,(0c7e4h)		;606e   ; el punto
	push hl			;6071   ; se guardan
	push de			;6072
	push bc			;6073
	call 08c0eh		;6074   ; -> combate parte_en_punto | la parte alli
	pop bc			;6077   ; se recuperan
	pop de			;6078
	pop hl			;6079
	jr c,L_60A7		;607a   ; ninguna
	ld a,(ix+006h)		;607c   ; +6
	or a			;607f   ; 0?
	jr nz,sprite_parte		;6080   ; no
	bit 7,(ix+01ch)		;6082   ; bit 7 de +1C?
	jr z,L_60A7		;6086
sprite_parte:		; HL = 0x6FA3 + DE; el sprite 0x30 (si la parte es de tipo 1) o 0x2D
	call a_puntos		;6088   ; 0x6FA3
	add hl,de			;608b   ; + DE
	ex de,hl			;608c   ; DE
	ld c,008h		;608d   ; C = 8
	ld a,(ix+01ch)		;608f   ; +1C...
	and 007h		;6092   ; ...el tipo
	cp 001h		;6094   ; 1?
	ld a,030h		;6096   ; 0x30
	jr z,L_609C		;6098   ; si
	ld a,02dh		;609a   ; 0x2D
L_609C:
	sub b			;609c
	call sprite_pon_c		;609d
	jr L_60A7		;60a0
L_60A2:
	ld a,0e0h		;60a2
	ld (0d620h),a		;60a4
L_60A7:
	jp cuadro_combate		;60a7
L_60AA:
	ld hl,(0c7e4h)		;60aa
disparo_vuela:		; El sonido 0x61, 0xC2A8 = 1, desde el punto (0x6FA3) hacia (0x80, 0x78) en 32 pasos
	ld a,061h		;60ad   ; el sonido 0x61
	call 00257h		;60af   ; -> motor L_0257 | se pide
	ld a,001h		;60b2   ; 1
	ld (0c2a8h),a		;60b4   ; 0xC2A8
	call a_puntos		;60b7   ; a puntos
	ex de,hl			;60ba   ; DE
	ld l,078h		;60bb   ; L = 0x78
	ld h,080h		;60bd   ; H = 0x80
	ld b,020h		;60bf   ; 32 pasos
disparo_paso:		; Un paso del disparo: 0x65C5, el desvio (0x619C) y los sprites por B
	push hl			;60c1   ; se guardan
	push de			;60c2
	push bc			;60c3
	ld a,020h		;60c4   ; 32...
	sub b			;60c6   ; ...- B
	push af			;60c7   ; se guarda
	call seno_tabla		;60c8   ; 0x65C5
	pop af			;60cb   ; A
	call desvio		;60cc   ; el desvio
	ex de,hl			;60cf   ; DE
	pop bc			;60d0   ; BC
	push bc			;60d1   ; se guarda
	ld c,005h		;60d2   ; C = 5
	ld a,b			;60d4   ; B
	dec a			;60d5   ; - 1
	sub 007h		;60d6   ; - 7
	jr c,disparo_sprite		;60d8   ; menos
L_60DA:
	dec c			;60da
	sub 005h		;60db
	jr nc,L_60DA		;60dd
disparo_sprite:		; El sprite del arma (tabla 0x6186 + C), un cuadro; con 0xC78C, B baja 1 o 3
	ld a,(0c2a5h)		;60df   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06186h		;60e2   ; la tabla
	call 009f5h		;60e5   ; -> motor suma_a_hl_m
	ld a,(hl)			;60e8   ; el dibujo
	add a,c			;60e9   ; + C
	ld c,000h		;60ea   ; C = 0
	call sprite_pon_c		;60ec   ; el sprite
	call cuadro_combate		;60ef   ; un cuadro
	pop bc			;60f2   ; se recuperan
	pop de			;60f3
	pop hl			;60f4
	ld a,(0c78ch)		;60f5   ; 0xC78C
	or a			;60f8   ; 0?
	jr z,disparo_toca		;60f9   ; si
	dec b			;60fb   ; B - 1
	dec a			;60fc   ; 1?
	jr z,disparo_toca		;60fd   ; si
	dec b			;60ff   ; B - 2
	dec b			;6100
disparo_toca:		; Otra vuelta; al acabar, con un arma: si el punto toca una parte viva (0x8C0E), lo de 0x611D
	djnz disparo_paso		;6101   ; otra
	ld a,(0c2a5h)		;6103   ; lo elegido
	cp 00ch		;6106   ; un arma?
	ret nc			;6108   ; no: vuelve
	ld hl,(0c7e4h)		;6109   ; el punto
	call 08c0eh		;610c   ; -> combate parte_en_punto | la parte alli
	jr c,L_6171		;610f   ; ninguna
	ld a,(ix+006h)		;6111   ; +6
	or a			;6114   ; 0?
	jr nz,impacto		;6115   ; no
	bit 7,(ix+01ch)		;6117   ; bit 7 de +1C?
	jr z,L_6171		;611b   ; no
impacto:		; El estallido en la parte: 0x6E99 con 6 y (0x18, 0x58), el sonido segun su tipo (0x81 o 0xA7 con 0xC2F8) y 3 dibujos (0x6EDA)
	ld l,058h		;611d   ; L = 0x58
	ld h,018h		;611f   ; H = 0x18
	ld a,006h		;6121   ; 6
	call L_6E99		;6123   ; 0x6E99
	ld a,(ix+01ch)		;6126   ; +1C...
	and 007h		;6129   ; ...el tipo
	cp 001h		;612b   ; 1?
	jr z,L_613C		;612d   ; si
	ld a,(0c2f8h)		;612f   ; 0xC2F8
	or a			;6132   ; 0?
	ld a,081h		;6133   ; 0x81
	jr z,L_6139		;6135   ; si
	ld a,0a7h		;6137   ; 0xA7
L_6139:
	call 00257h		;6139   ; -> motor L_0257
L_613C:
	ld a,001h		;613c   ; 1
	ld (0c2a8h),a		;613e   ; 0xC2A8
	ld b,003h		;6141   ; 3
	ld hl,(0c7e4h)		;6143   ; el punto
	call a_puntos		;6146   ; 0x6FA3
	ex de,hl			;6149   ; DE
L_614A:
	push bc			;614a   ; se guardan
	push de			;614b
	ld c,008h		;614c   ; C = 8
	ld a,(ix+01ch)		;614e   ; +1C...
	and 007h		;6151   ; ...el tipo
	cp 001h		;6153   ; 1?
	ld a,030h		;6155   ; 0x30
	jr z,L_615B		;6157   ; si
	ld a,02dh		;6159   ; 0x2D
L_615B:
	sub b			;615b   ; - B
	call sprite_pon_c		;615c   ; el sprite
	call cuadro_combate		;615f   ; un cuadro
	call cuadro_combate		;6162   ; otro
	pop de			;6165   ; se recuperan
	pop bc			;6166
	djnz L_614A		;6167   ; quedan
	ld a,0e0h		;6169   ; 0xE0
	ld (0d620h),a		;616b   ; fuera
	call cuadro_combate		;616e   ; un cuadro
L_6171:
	call sprites_0_3_fuera		;6171
	jp cuadro_combate		;6174
sprites_0_3_fuera:		; Los sprites de 0xD600-0xD60C fuera (y 0xE0)
	ld a,0e0h		;6177   ; 0xE0
	ld (0d600h),a		;6179   ; fuera
	ld (0d604h),a		;617c   ; fuera
	ld (0d608h),a		;617f   ; fuera
	ld (0d60ch),a		;6182   ; fuera
	ret			;6185   ; vuelve

; ----------------------------------------------------------------------
; DATOS dibujo_arma: El dibujo del disparo de cada arma (0x60DF)
;   0x6186..0x619c  (22 bytes)
DATA_dibujo_arma:
	defb 01eh,04dh,01eh,047h,01eh,04dh,01eh,04dh,01eh,04dh,01eh,047h,01eh,089h,08fh,01eh	; 6186  .M.G.M.M.M.G....
	defb 01eh,01eh,01eh,01eh,082h,07ch	; 6196

; ======================================================================
; CODIGO 0x619c..0x61d2  (54 bytes)
; ======================================================================


desvio:		; HL = HL + el desvio del paso B: con 0xC796 = 1 por 0x6640 y 0x6508; con 2 por 0x66D8
	ld b,a			;619c   ; B
	ld a,(0c796h)		;619d   ; 0xC796
	cp 001h		;61a0   ; 1?
	jr nz,desvio_2		;61a2   ; no
	push hl			;61a4   ; se guarda
	ld a,b			;61a5   ; B
	call desvio_tabla_b		;61a6   ; 0x6640
	pop de			;61a9   ; DE
	call L_6508		;61aa   ; 0x6508
	ld a,h			;61ad   ; H...
	add a,d			;61ae   ; ...+ D
	ld h,a			;61af   ; H
	ld a,l			;61b0   ; L...
	add a,e			;61b1   ; ...+ E
	ld l,a			;61b2   ; L
	ret			;61b3   ; vuelve
desvio_2:		; Con 0xC796 = 2: HL + 0x66D8
	cp 002h		;61b4   ; 2?
	ret nz			;61b6   ; no: vuelve
	push hl			;61b7   ; se guarda
	ld a,b			;61b8   ; B
	call desvio_d		;61b9   ; 0x66D8
	pop de			;61bc   ; DE
	ld a,h			;61bd   ; H...
	add a,d			;61be   ; ...+ D
	ld h,a			;61bf   ; H
	ld a,l			;61c0   ; L...
	add a,e			;61c1   ; ...+ E
	ld l,a			;61c2   ; L
	ret			;61c3   ; vuelve
L_61C4:
	ld a,(0c2a5h)		;61c4   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,061d2h		;61c7
	call 009f5h		;61ca   ; -> motor suma_a_hl_m
	ld a,(hl)			;61cd
	ld (0c78ch),a		;61ce
	ret			;61d1

; ----------------------------------------------------------------------
; DATOS tabla_61d2: 79 bytes de datos (valores 0, 1, 2) de las animaciones
;   0x61d2..0x6221  (79 bytes)
DATA_tabla_61d2:
	defb 001h,000h,000h,000h,000h,002h,001h,002h,000h,002h,000h,002h,001h,000h,000h,000h	; 61d2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,002h,002h,0feh,000h	; 61e2  ................
	defb 002h,0feh,006h,000h,002h,002h,002h,0feh,0fch,002h,002h,0feh,002h,002h,0fch,006h	; 61f2  ................
	defb 002h,000h,002h,002h,0fch,0feh,002h,002h,002h,0feh,0fch,002h,009h,002h,002h,002h	; 6202  ................
	defb 0feh,0feh,004h,0feh,0feh,004h,002h,0fch,0fch,004h,002h,0fch,002h,002h,0fch	; 6212  ...............

; ======================================================================
; CODIGO 0x6221..0x6236  (21 bytes)
; ======================================================================


ataque_dibuja:		; 0xC7EC = 0, 0xC7E3 = 0x28 y salta a la animacion del ataque 0xC760 (1-12, tabla detras)
	xor a			;6221   ; 0
	ld (0c7ech),a		;6222   ; 0xC7EC
	ld a,028h		;6225   ; 0x28
	ld (0c7e3h),a		;6227   ; 0xC7E3
	ld a,(0c760h)		;622a   ; el ataque
	and 01fh		;622d   ; bits 0-4
	ret z			;622f   ; 0: vuelve
	cp 00dh		;6230   ; 13 o mas?
	ret nc			;6232   ; si: vuelve
	call 009ffh		;6233   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_6236: Tabla de saltos (13 destinos de codigo), tras el call de
;   0x6233
;   0x6236..0x6250  (26 bytes)
DATA_saltos_6236:
	defw 06250h,06255h,0625ah,0625fh,06331h,0634bh,06390h,063f0h	; 6236
	defw 06413h,06413h,06413h,06413h,06413h	; 6246

; ======================================================================
; CODIGO 0x6250..0x6274  (36 bytes)
; ======================================================================


L_6250:
	ld de,0003fh		;6250
	jr L_6262		;6253
L_6255:
	ld de,00039h		;6255
	jr L_6262		;6258
L_625A:
	ld de,0003bh		;625a
	jr L_6262		;625d
L_625F:
	ld de,0003dh		;625f
L_6262:
	ld a,(0c762h)		;6262
	or a			;6265
	ld hl,0c800h		;6266
	jr z,L_626E		;6269
	ld hl,0ca40h		;626b
L_626E:
	add hl,de			;626e
	ld a,(hl)			;626f
	dec a			;6270   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6271   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_6274: Tabla de saltos (10 destinos de codigo), tras el call de
;   0x6271
;   0x6274..0x6288  (20 bytes)
DATA_saltos_6274:
	defw 0628dh,062abh,062bch,062f1h,06288h,062a6h,06303h,062eah	; 6274
	defw 063dch,063e6h	; 6284  -> L_63DC L_63E6

; ======================================================================
; CODIGO 0x6288..0x638b  (259 bytes)
; ======================================================================


L_6288:
	ld a,05ch		;6288
	ld (0c7e3h),a		;628a
ataque_36a:		; El dibujo 0x36 (0x6421), 0xC2F4 al azar, 0xC7EF = 1 y 0x6431
	ld a,036h		;628d   ; 0x36
	call L_6421		;628f   ; el dibujo
	ld a,r		;6292   ; el registro R
	and 001h		;6294   ; 0 o 1
	ld (0c2f4h),a		;6296   ; 0xC2F4
	ld a,001h		;6299   ; 1
	ld (0c7efh),a		;629b   ; 0xC7EF
	call L_6431		;629e   ; 0x6431
	xor a			;62a1   ; 0
	ld (0c2f4h),a		;62a2   ; 0xC2F4
	ret			;62a5   ; vuelve
L_62A6:
	ld a,05ch		;62a6
	ld (0c7e3h),a		;62a8
ataque_36b:		; El dibujo 0x36, 0xC7EC = 1, 0xC7EF = 0 y 0x6431
	ld a,036h		;62ab   ; 0x36
	call L_6421		;62ad   ; el dibujo
	ld a,001h		;62b0   ; 1
	ld (0c7ech),a		;62b2   ; 0xC7EC
	xor a			;62b5   ; 0
	ld (0c7efh),a		;62b6   ; 0xC7EF
	jp L_6431		;62b9   ; 0x6431
L_62BC:
	ld a,040h		;62bc
	call L_6421		;62be
	ld b,006h		;62c1
L_62C3:
	push bc			;62c3
	ld a,063h		;62c4
	call 00257h		;62c6   ; -> motor L_0257
	ld b,004h		;62c9
ataque_sprites_61:		; B pasos: dos sprites fuera, el sprite 0x61 - B en 0xC7ED (0x6EDA) y 0x6414
	push bc			;62cb   ; se guarda
	ld a,0e0h		;62cc   ; 0xE0
	ld (0d600h),a		;62ce   ; fuera
	ld (0d604h),a		;62d1   ; fuera
	ld a,061h		;62d4   ; 0x61...
	sub b			;62d6   ; ...- B
	ld de,(0c7edh)		;62d7   ; el punto
	ld c,000h		;62db   ; C = 0
	call sprite_pon_c		;62dd   ; el sprite
	call cuadro_sprites		;62e0   ; 0x6414
	pop bc			;62e3   ; BC
	djnz ataque_sprites_61		;62e4   ; quedan
	pop bc			;62e6   ; BC
	djnz L_62C3		;62e7   ; otra vuelta
	ret			;62e9   ; vuelve
L_62EA:
	ld a,057h		;62ea
	ld (0c7e3h),a		;62ec
	jr L_62F6		;62ef
L_62F1:
	ld a,078h		;62f1
	ld (0c7e3h),a		;62f3
L_62F6:
	ld a,02ch		;62f6
	call L_6421		;62f8
	ld a,002h		;62fb
	ld (0c7efh),a		;62fd
	jp L_6431		;6300
L_6303:
	ld a,040h		;6303
	call L_6421		;6305
	ld b,005h		;6308
L_630A:
	push bc			;630a
	ld a,063h		;630b
	call 00257h		;630d   ; -> motor L_0257
	ld b,007h		;6310
ataque_sprites_68:		; Lo mismo con el sprite 0x68 - B
	push bc			;6312   ; se guarda
	ld a,0e0h		;6313   ; 0xE0
	ld (0d600h),a		;6315   ; fuera
	ld (0d604h),a		;6318   ; fuera
	ld a,068h		;631b   ; 0x68...
	sub b			;631d   ; ...- B
	ld de,(0c7edh)		;631e   ; el punto
	ld c,000h		;6322   ; C = 0
	call sprite_pon_c		;6324   ; el sprite
	call cuadro_sprites		;6327   ; 0x6414
	pop bc			;632a   ; BC
	djnz ataque_sprites_68		;632b   ; quedan
	pop bc			;632d   ; BC
	djnz L_630A		;632e   ; otra vuelta
	ret			;6330   ; vuelve
ataque_4a:		; El dibujo 0x36, 0x6429 con 0x4A, 0xC7EF = 0 y 0x683E
	ld a,036h		;6331   ; 0x36
	call L_6421		;6333   ; el dibujo
	ld a,04ah		;6336   ; 0x4A
	call L_6429		;6338   ; 0x6429
	xor a			;633b   ; 0
	ld (0c7efh),a		;633c   ; 0xC7EF
	call efecto_683e		;633f   ; 0x683E
	ret			;6342   ; vuelve
L_6343:
	ld a,(0c761h)		;6343
	or a			;6346
	ret z			;6347
	jp destello_1		;6348
ataque_4e:		; El dibujo 0x36, 0xC7EF = 2, 0x6431, 0x6429 con 0x4E y 5 vueltas
	ld a,036h		;634b   ; 0x36
	call L_6421		;634d   ; el dibujo
	ld a,002h		;6350   ; 2
	ld (0c7efh),a		;6352   ; 0xC7EF
	call L_6431		;6355   ; 0x6431
	ld a,04eh		;6358   ; 0x4E
	call L_6429		;635a   ; 0x6429
	ld b,005h		;635d   ; 5
L_635F:
	push bc			;635f
	ld a,005h		;6360
	sub b			;6362   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0638bh		;6363
	call 009f5h		;6366   ; -> motor suma_a_hl_m
	ld c,(hl)			;6369
	ld b,005h		;636a
L_636C:
	push bc			;636c   ; se guarda
	ld a,071h		;636d   ; 0x71...
	sub b			;636f   ; ...- B
	ld e,078h		;6370   ; E = 0x78
	ld d,c			;6372   ; D = C
	ld c,000h		;6373   ; C = 0
	call sprite_pon_c		;6375   ; el sprite
	call cuadro_sprites		;6378   ; 0x6414
	call cuadro_combate		;637b   ; un cuadro
	pop bc			;637e   ; BC
	djnz L_636C		;637f   ; quedan
	pop bc			;6381   ; BC
	djnz L_635F		;6382   ; otra vuelta
	call L_640B		;6384   ; 0x640B
	call L_6343		;6387   ; 0x6343
	ret			;638a   ; vuelve

; ----------------------------------------------------------------------
; DATOS tabla_638b: 5 bytes (0x6363): 0x80, 0x70, 0xA0, 0x50, 0xB0
;   0x638b..0x6390  (5 bytes)
DATA_tabla_638b:
	defb 080h,070h,0a0h,050h,0b0h	; 638b

; ======================================================================
; CODIGO 0x6390..0x6554  (452 bytes)
; ======================================================================


ataque_7b:		; El dibujo 0x36, 0xC7EF = 2, 0x6431, el sonido 0x7B, 0x6429 con 0x4E y 4 vueltas
	ld a,036h		;6390   ; 0x36
	call L_6421		;6392   ; el dibujo
	ld a,002h		;6395   ; 2
	ld (0c7efh),a		;6397   ; 0xC7EF
	call L_6431		;639a   ; 0x6431
	ld a,07bh		;639d   ; el sonido 0x7B
	call 00257h		;639f   ; -> motor L_0257 | se pide
	ld a,04eh		;63a2   ; 0x4E
	call L_6429		;63a4   ; 0x6429
	ld b,004h		;63a7   ; 4
ataque_6c:		; B pasos del sprite 0x6C - B en (0x80, 0x78); 0x640B; con 0xC761: destello, los dos disparos a 0 y 0x6FDB
	push bc			;63a9   ; se guarda
	ld a,06ch		;63aa   ; 0x6C...
	sub b			;63ac   ; ...- B
	ld e,078h		;63ad   ; E = 0x78
	ld d,080h		;63af   ; D = 0x80
	ld c,000h		;63b1   ; C = 0
	call sprite_pon_c		;63b3   ; el sprite
	call cuadro_sprites		;63b6   ; 0x6414
	ld a,0e0h		;63b9   ; 0xE0
	ld (0d608h),a		;63bb   ; fuera
	call cuadro_combate		;63be   ; un cuadro
	pop bc			;63c1   ; BC
	djnz ataque_6c		;63c2   ; quedan
	call L_640B		;63c4   ; 0x640B
	ld a,(0c761h)		;63c7   ; 0xC761
	or a			;63ca   ; 0?
	ret z			;63cb   ; si: vuelve
	call paleta_destello_2		;63cc   ; destello
	xor a			;63cf   ; 0
	ld (0c7a0h),a		;63d0   ; el primer disparo
	ld (0c7c0h),a		;63d3   ; el segundo
	call L_6FDB		;63d6   ; 0x6FDB
	jp paleta_pon_2		;63d9
L_63DC:
	ld a,040h		;63dc
	call L_6421		;63de
	ld b,001h		;63e1
	jp L_62C3		;63e3
L_63E6:
	ld a,040h		;63e6
	call L_6421		;63e8
	ld b,001h		;63eb
	jp L_630A		;63ed
ataque_lento:		; El dibujo 0x36, 0xC7EF = 2, 0x6431, 0xC2F9 y 0xC767 = 1 y 0x4FD6 con 0x81
	ld a,036h		;63f0   ; 0x36
	call L_6421		;63f2   ; el dibujo
	ld a,002h		;63f5   ; 2
	ld (0c7efh),a		;63f7   ; 0xC7EF
	call L_6431		;63fa   ; 0x6431
	ld a,001h		;63fd   ; 1
	ld (0c2f9h),a		;63ff   ; 0xC2F9
	ld (0c767h),a		;6402   ; 0xC767
	ld a,081h		;6405   ; 0x81
	call L_4FD6		;6407   ; 0x4FD6
	ret			;640a   ; vuelve
L_640B:
	call sprites_0_11_fuera		;640b
	ld a,001h		;640e
	jp L_4FD6		;6410
L_6413:
	ret			;6413
cuadro_sprites:		; Con 0xC7FF, 0x67CC; y 0x4FD6 con 1
	ld a,(0c7ffh)		;6414   ; 0xC7FF
	or a			;6417   ; 0?
	call nz,L_67CC		;6418   ; no: 0x67CC
	ld a,001h		;641b   ; 1
	call L_4FD6		;641d   ; 0x4FD6
	ret			;6420   ; vuelve
L_6421:
	ld l,a			;6421
	ld h,02bh		;6422
	ld a,00ah		;6424
	jp L_6E99		;6426
L_6429:
	ld l,a			;6429
	ld h,035h		;642a
	ld a,00ah		;642c
	jp L_6E99		;642e
L_6431:
	ld e,078h		;6431
	ld d,080h		;6433
bala_sale:		; El sonido 0x63, 0xC2A8 = 0x81, desde 0xC7ED y B = 0x20 (0x30 con 0xC7EF = 1) a 0x644D
	ld a,063h		;6435   ; el sonido 0x63
	call 00257h		;6437   ; -> motor L_0257 | se pide
	ld a,081h		;643a   ; 0x81
	ld (0c2a8h),a		;643c   ; 0xC2A8
	ld hl,(0c7edh)		;643f   ; el punto
	ld a,(0c7efh)		;6442   ; 0xC7EF
	cp 001h		;6445   ; 1?
	ld b,020h		;6447   ; 0x20
	jr nz,bala_paso		;6449   ; no
	ld b,030h		;644b   ; 0x30
bala_paso:		; Un paso de la bala: su dibujo (0x20 o 0x30 con 0xC7EF = 1, menos B), 0x64DE, 0x65A4, 0x64F0, 0x64DE, 0x6524; si pasa de 0x7E en y con B menor de 16, acarreo
	push hl			;644d   ; se guardan
	push de			;644e
	push bc			;644f
	ld a,(0c7efh)		;6450   ; 0xC7EF
	cp 001h		;6453   ; 1?
	ld a,020h		;6455   ; 0x20
	jr nz,L_645B		;6457   ; no
	ld a,030h		;6459   ; 0x30
L_645B:
	sub b			;645b   ; - B
	push af			;645c   ; se guarda
	call paso_mitad		;645d   ; 0x64DE
	call seno		;6460   ; 0x65A4
	pop af			;6463   ; A
	push af			;6464   ; se guarda
	call desvio_bala		;6465   ; 0x64F0
	pop af			;6468   ; A
	call paso_mitad		;6469   ; 0x64DE
	call bala_tabla		;646c   ; 0x6524
	ex de,hl			;646f   ; DE
	pop bc			;6470   ; BC
	push bc			;6471   ; se guarda
	ld a,b			;6472   ; B
	cp 010h		;6473   ; 16 o mas?
	jr nc,L_647F		;6475   ; si
	ld a,e			;6477   ; la y
	cp 07eh		;6478   ; 0x7E?
	jr c,L_647F		;647a   ; menos
	scf			;647c   ; acarreo
	jr L_64B8		;647d   ; acaba
L_647F:
	ld a,(0c7efh)		;647f   ; 0xC7EF
	cp 001h		;6482   ; 1?
	jr nz,L_6496		;6484   ; no
	ld a,b			;6486   ; B
	sub 008h		;6487   ; - 8
	jr z,L_648D		;6489   ; 0
	jr nc,L_648F		;648b   ; mas
L_648D:
	ld a,001h		;648d
L_648F:
	cp 020h		;648f
	jr c,L_6495		;6491
	ld a,020h		;6493
L_6495:
	ld b,a			;6495
L_6496:
	ld c,004h		;6496
	ld a,b			;6498
	sub 021h		;6499
	add a,008h		;649b
	jr c,L_64A4		;649d
L_649F:
	dec c			;649f
	add a,006h		;64a0
	jr nc,L_649F		;64a2
L_64A4:
	ld a,(0c7e3h)		;64a4   ; 0xC7E3...
	sub c			;64a7   ; ...- C
	ld c,006h		;64a8   ; C = 6
	call sprite_pon_c		;64aa   ; el sprite
	ld a,(0c7ffh)		;64ad   ; 0xC7FF
	or a			;64b0   ; 0?
	call nz,L_67CC		;64b1   ; no: 0x67CC
	call cuadro_combate		;64b4   ; un cuadro
	and a			;64b7   ; sin acarreo
L_64B8:
	pop bc			;64b8   ; BC
	pop de			;64b9   ; DE
	pop hl			;64ba   ; HL
	jr c,L_64D2		;64bb   ; acarreo: acaba
	ld a,(0c7ech)		;64bd   ; 0xC7EC
	or a			;64c0   ; 0?
	jr z,L_64C9		;64c1   ; si
	dec b			;64c3   ; B - 1
	dec a			;64c4   ; 1?
	jr z,L_64C9		;64c5   ; si
	dec b			;64c7   ; B - 2
	dec b			;64c8
L_64C9:
	ld a,001h		;64c9
	ld (0c2a8h),a		;64cb
	dec b			;64ce
	jp nz,bala_paso		;64cf
L_64D2:
	ld a,0e0h		;64d2
	ld (0d618h),a		;64d4
	ld (0d61ch),a		;64d7
	call cuadro_combate		;64da
	ret			;64dd
paso_mitad:		; Con 0xC7EF = 1 y A menor de 16, A / 2
	ld b,a			;64de   ; B = A
	ld a,(0c7efh)		;64df   ; 0xC7EF
	cp 001h		;64e2   ; 1?
	ld a,b			;64e4   ; A
	ret nz			;64e5   ; no: vuelve
	cp 010h		;64e6   ; 16 o mas?
	jr nc,L_64ED		;64e8   ; si
	srl a		;64ea   ; / 2
	ret			;64ec   ; vuelve
L_64ED:
	sub 008h		;64ed
	ret			;64ef
desvio_bala:		; HL + el desvio del paso A: con 0xC7EF = 1 por 0x6631 y 0x6508; con 2 por 0x66CB
	ld b,a			;64f0   ; B
	ld a,(0c7efh)		;64f1   ; 0xC7EF
	cp 001h		;64f4   ; 1?
	jr nz,desvio_bala_2		;64f6   ; no
	push hl			;64f8   ; se guarda
	ld a,b			;64f9   ; B
	call desvio_tabla		;64fa   ; 0x6631
	pop de			;64fd   ; DE
	call L_6508		;64fe   ; 0x6508
	ld a,h			;6501   ; H...
	add a,d			;6502   ; ...+ D
	ld h,a			;6503   ; H
	ld a,l			;6504   ; L...
	add a,e			;6505   ; ...+ E
	ld l,a			;6506   ; L
	ret			;6507   ; vuelve
L_6508:
	ld a,(0c2f4h)		;6508
	and a			;650b
	jr nz,L_650F		;650c
	ret			;650e
L_650F:
	ld a,h			;650f
	neg		;6510
	ld h,a			;6512
	ret			;6513
desvio_bala_2:		; Con 0xC7EF = 2: HL + 0x66CB
	cp 002h		;6514   ; 2?
	ret nz			;6516   ; no: vuelve
	push hl			;6517   ; se guarda
	ld a,b			;6518   ; B
	call desvio_c		;6519   ; 0x66CB
	pop de			;651c   ; DE
	ld a,h			;651d   ; H...
	add a,d			;651e   ; ...+ D
	ld h,a			;651f   ; H
	ld a,l			;6520   ; L...
	add a,e			;6521   ; ...+ E
	ld l,a			;6522   ; L
	ret			;6523   ; vuelve
bala_tabla:		; Con los ataques 1-3 y sin 0xC761: la tabla de pasos 0x6554 (o 0x657C con 0xC7EF = 2)
	ld c,a			;6524   ; C
	ld a,(0c760h)		;6525   ; el ataque
	cp 004h		;6528   ; 4 o mas?
	ret nc			;652a   ; si: vuelve
	ld a,(0c761h)		;652b   ; 0xC761
	or a			;652e   ; 0?
	ld a,c			;652f   ; A
	ret nz			;6530   ; no: vuelve
	ex de,hl			;6531   ; HL
	ld c,a			;6532   ; C
	ld a,(0c7efh)		;6533   ; 0xC7EF
	cp 002h		;6536   ; 2?
	ld hl,06554h		;6538   ; 0x6554
	jr nz,paso_tabla		;653b   ; no
	ld hl,0657ch		;653d   ; 0x657C
paso_tabla:		; El paso C de la tabla HL; con el bit 1 de 0xC7E5 tal cual, si no al reves
	ld a,c			;6540   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;6541   ; -> motor suma_a_hl_m | sumado
	ld a,(hl)			;6544   ; el paso
	ex de,hl			;6545   ; DE
	ld c,a			;6546   ; C
	ld a,(0c7e5h)		;6547   ; 0xC7E5
	rra			;654a   ; el bit...
	rra			;654b   ; ...1
	ld a,c			;654c   ; C
	jr c,L_6551		;654d   ; puesto
	neg		;654f   ; al reves
L_6551:
	add a,h			;6551
	ld h,a			;6552
	ret			;6553

; ----------------------------------------------------------------------
; DATOS pasos_bala: Las tablas de pasos de la bala (0x6524): 0x6554 y 0x657C,
;   40 bytes cada una
;   0x6554..0x65a4  (80 bytes)
DATA_pasos_bala:
	defb 000h,000h,000h,000h,000h,001h,001h,001h	; 6554  ........
	defb 002h,002h,002h,003h,003h,003h,004h,004h	; 655c  ........
	defb 005h,005h,006h,007h,008h,009h,00bh,00dh	; 6564  ........
	defb 00fh,012h,016h,01bh,022h,02bh,038h,040h	; 656c  ...."+8@
	defb 048h,050h,058h,060h,060h,060h,060h,060h	; 6574  HPX`````
	defb 000h,000h,001h,001h,001h,001h,002h,002h	; 657c  ........
	defb 002h,002h,003h,003h,004h,004h,005h,006h	; 6584  ........
	defb 008h,00ah,00ch,00eh,012h,014h,017h,01ah	; 658c  ........
	defb 01ch,01fh,023h,027h,02dh,034h,03bh,046h	; 6594  ..#'-4.F
	defb 060h,060h,060h,060h,060h,060h,060h,060h	; 659c  ````````

; ======================================================================
; CODIGO 0x65a4..0x660d  (105 bytes)
; ======================================================================


seno:		; Coseno de A (0x65FE, tabla 0x6630 hacia atras, 0x80 - el valor) aplicado (0x65D4)
	call L_65FE		;65a4   ; 0x65FE
	push hl			;65a7   ; se guardan
	push de			;65a8
	ld hl,06630h		;65a9   ; la tabla
	call hl_menos_a		;65ac   ; hacia atras
	ld a,(hl)			;65af   ; el valor
	sub 080h		;65b0   ; - 0x80
	neg		;65b2   ; al reves
	pop de			;65b4   ; se recuperan
	pop hl			;65b5
	jr interpola_2		;65b6   ; 0x65D4
hl_menos_a:		; HL = HL - A
	push hl			;65b8   ; se guarda
	ld e,a			;65b9   ; E = A
	ld d,000h		;65ba   ; D = 0
	ld hl,00000h		;65bc   ; 0
	and a			;65bf   ; sin acarreo
	sbc hl,de		;65c0   ; -A
	pop de			;65c2   ; DE
	add hl,de			;65c3   ; + HL
	ret			;65c4   ; vuelve
seno_tabla:		; El valor A (0-31, 0x6604) de la tabla 0x6611 aplicado (0x65D4)
	call hasta_31		;65c5   ; entre 0 y 31
	push hl			;65c8   ; se guardan
	push de			;65c9
	ld e,a			;65ca   ; E
	ld d,000h		;65cb   ; D = 0
	ld hl,06611h		;65cd   ; la tabla
	add hl,de			;65d0   ; sumado
	ld a,(hl)			;65d1   ; el valor
	pop de			;65d2   ; se recuperan
	pop hl			;65d3
interpola_2:		; Entre los puntos (H, L) y (D, E): H = la x y L = la y al valor A (0x65EA en cada eje)
	ld b,h			;65d4   ; B = H
	ld c,l			;65d5   ; C = L
	ld h,d			;65d6   ; H = D
	ld l,b			;65d7   ; L = B
	ld d,e			;65d8   ; D = E
	ld e,c			;65d9   ; E = C
	push de			;65da   ; se guarda
	push af			;65db   ; se guarda
	call interpola_1		;65dc   ; un eje
	ld b,a			;65df   ; B
	pop af			;65e0   ; A
	pop hl			;65e1   ; HL
	push bc			;65e2   ; se guarda
	call interpola_1		;65e3   ; el otro
	pop bc			;65e6   ; BC
	ld h,b			;65e7   ; H
	ld l,a			;65e8   ; L
	ret			;65e9   ; vuelve
interpola_1:		; A = L + (H - L) x A / 128 (0x6706, redondeado)
	push hl			;65ea   ; se guarda
	ld e,l			;65eb   ; E = L
	ld d,000h		;65ec   ; D = 0
	ld l,h			;65ee   ; L = H
	ld h,000h		;65ef   ; H = 0
	and a			;65f1   ; sin acarreo
	sbc hl,de		;65f2   ; H - L
	call multiplica_signo		;65f4   ; x A
	ld a,h			;65f7   ; H
	rl l		;65f8   ; redondeo
	adc a,a			;65fa   ; x 2
	pop hl			;65fb   ; HL
	add a,l			;65fc   ; + L
	ret			;65fd   ; vuelve
L_65FE:
	cp 023h		;65fe
	ret c			;6600
	ld a,023h		;6601
	ret			;6603
hasta_31:		; A entre 0 y 31 (negativo: 0)
	cp 020h		;6604   ; 32 o mas?
	ret c			;6606   ; no: vuelve
	and a			;6607   ; el signo
	ld a,01fh		;6608   ; 31
	ret p			;660a   ; positivo: 31
	xor a			;660b   ; 0
	ret			;660c   ; vuelve

; ----------------------------------------------------------------------
; DATOS tabla_seno: La tabla 0x6611 de 0x65C5 (y 4 bytes de antes): valores
;   crecientes de 0xF0 a 0x7x
;   0x660d..0x6631  (36 bytes)
DATA_tabla_seno:
	defb 0f0h,0f0h,0f8h,0f8h	; 660d
	defb 000h,008h,014h,024h	; 6611
	defb 030h,037h,03eh,045h	; 6615
	defb 04bh,051h,056h,05bh	; 6619
	defb 060h,065h,06ah,06dh	; 661d
	defb 070h,073h,075h,077h	; 6621
	defb 078h,079h,07ah,07bh	; 6625
	defb 07ch,07dh,07dh,07eh	; 6629
	defb 07eh,07fh,07fh,080h	; 662d

; ======================================================================
; CODIGO 0x6631..0x665d  (44 bytes)
; ======================================================================


desvio_tabla:		; HL = la palabra de la tabla 0x66C7 hacia atras por A (0x6651)
	call a_desde_30		;6631   ; 0x6651
	ld hl,066c7h		;6634   ; la tabla
	add a,a			;6637   ; x 2
	call hl_menos_a		;6638   ; hacia atras
	ld a,(hl)			;663b   ; bajo
	inc hl			;663c   ; siguiente
	ld h,(hl)			;663d   ; alto
	ld l,a			;663e   ; L
	ret			;663f   ; vuelve
desvio_tabla_b:		; 0x665B; la tabla 0x665D (o 0x6687 desde 4)
	call L_665B		;6640   ; 0x665B
	inc a			;6643   ; + 1
	ld hl,06687h		;6644   ; 0x6687
	cp 005h		;6647   ; 5 o mas?
	jr nc,L_664E		;6649   ; si
	ld hl,0665dh		;664b   ; 0x665D
L_664E:
	jp 00a10h		;664e   ; -> motor palabra_de_tabla_m
a_desde_30:		; A de 0x30 en adelante: (A - 0x30) and 15 + 0x20
	cp 030h		;6651   ; 0x30?
	ret c			;6653   ; menos: vuelve
	sub 030h		;6654   ; - 0x30
	and 00fh		;6656   ; 0-15
	add a,020h		;6658   ; + 0x20
	ret			;665a   ; vuelve
L_665B:
	jr $-87		;665b

; ----------------------------------------------------------------------
; DATOS desvios: Las tablas de desvio de 0x6640 (0x665D y 0x6687) y 0x6631
;   (hasta 0x66C7): parejas con signo
;   0x665d..0x66cb  (110 bytes)
DATA_desvios:
	defw 00000h,002ffh,00afbh,010fdh,01400h,000e8h,00cf4h,013f0h	; 665d
	defw 016f9h,01800h,01608h,01310h,00c15h,00018h,0f915h,0f012h	; 666d
	defw 0ea0ah,0e800h,0ebf5h,0f0eeh,0f8eah,000e8h,009eah,010f0h	; 667d
	defw 013f8h,01400h,01105h,00c0ah,0050dh,0000eh,0fb0ch,0f70ah	; 668d
	defw 0f505h,0f400h,0f6fch,0f9f9h,0fcf8h,000f8h,002f9h,004fbh	; 669d
	defw 005fdh,00600h,00502h,00403h,00204h,00004h,0ff03h,0fe03h	; 66ad
	defw 0fe02h,0fe00h,0ffffh,0ffffh,00000h,00000h,00000h	; 66bd

; ======================================================================
; CODIGO 0x66cb..0x66e5  (26 bytes)
; ======================================================================


desvio_c:		; HL = el byte de la tabla 0x6704 hacia atras por A (0-31)
	call hasta_31		;66cb   ; 0-31
	ld hl,06704h		;66ce   ; la tabla
	call hl_menos_a		;66d1   ; hacia atras
	ld l,(hl)			;66d4   ; L
	ld h,000h		;66d5   ; H = 0
	ret			;66d7   ; vuelve
desvio_d:		; HL = el byte A (0-31) de la tabla 0x66E5
	call hasta_31		;66d8   ; 0-31
	ld hl,066e5h		;66db   ; la tabla
	call 009f5h		;66de   ; -> motor suma_a_hl_m | sumado
	ld l,(hl)			;66e1   ; L
	ld h,000h		;66e2   ; H = 0
	ret			;66e4   ; vuelve

; ----------------------------------------------------------------------
; DATOS desvio_d: Los 32 desvios de 0x66D8 (y uno mas)
;   0x66e5..0x6706  (33 bytes)
DATA_desvio_d:
	defb 000h,0efh,0e9h,0e4h,0e3h,0e1h,0e2h,0e2h	; 66e5  ........
	defb 0e2h,0e2h,0e3h,0e3h,0e4h,0e4h,0e6h,0e6h	; 66ed  ........
	defb 0e8h,0e9h,0ebh,0edh,0eeh,0f0h,0f1h,0f3h	; 66f5  ........
	defb 0f5h,0f6h,0f8h,0f9h,0fah,0fbh,0fdh,000h	; 66fd  ........
	defb 000h	; 6705

; ======================================================================
; CODIGO 0x6706..0x6753  (77 bytes)
; ======================================================================


multiplica_signo:		; HL = HL x A con signo (0x6715)
	ld c,a			;6706   ; C = A
	ld a,h			;6707   ; H
	rla			;6708   ; el signo
	push af			;6709   ; se guarda
	res 7,h		;670a   ; sin signo
	ex de,hl			;670c   ; DE
	call L_6715		;670d   ; multiplica
	pop af			;6710   ; el signo
	ret nc			;6711   ; positivo: vuelve
	set 7,h		;6712   ; negativo
	ret			;6714   ; vuelve
L_6715:
	ld hl,00000h		;6715
	xor a			;6718
	ld b,a			;6719
L_671A:
	inc c			;671a   ; C...
	dec c			;671b   ; ...0?
	jr z,L_672C		;671c   ; si: acaba
	srl c		;671e   ; un bit
	jr nc,L_6724		;6720   ; 0
	add hl,de			;6722   ; + DE
	adc a,b			;6723   ; + B
L_6724:
	sla e		;6724
	rl d		;6726
	rl b		;6728
	jr L_671A		;672a
L_672C:
	ret			;672c
L_672D:
	ld a,007h		;672d
	jr L_6733		;672f
L_6731:
	ld a,00eh		;6731
L_6733:
	ld (0c7fbh),a		;6733
	xor a			;6736
	ld (0c7f0h),a		;6737
anima_hasta:		; 0x674D y un cuadro hasta que 0xC7F0 llegue a 2; luego 0x68D6
	call L_674D		;673a   ; 0x674D
	ld a,001h		;673d   ; 1
	call L_4FD6		;673f   ; un cuadro
	ld a,(0c7f0h)		;6742   ; 0xC7F0
	sub 002h		;6745   ; 2?
	jr nz,anima_hasta		;6747   ; no: otra
	call L_68D6		;6749   ; 0x68D6
	ret			;674c   ; vuelve
L_674D:
	ld a,(0c7f0h)		;674d   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6750   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_6753: Tabla de saltos (2 destinos de codigo), tras el call de
;   0x6750
;   0x6753..0x6757  (4 bytes)
DATA_saltos_6753:
	defw 06757h,067aeh	; 6753  -> efecto_6757 crece

; ======================================================================
; CODIGO 0x6757..0x689e  (327 bytes)
; ======================================================================


efecto_6757:		; 0x6770, 0xC796 = 2, 0x60AD con 0x0F00, el sonido 0x7B y 0xC7F0 = 1
	call efecto_6770		;6757   ; 0x6770
	ld a,002h		;675a   ; 2
	ld (0c796h),a		;675c   ; 0xC796
	ld hl,00f00h		;675f   ; 0x0F00
	call disparo_vuela		;6762   ; 0x60AD
	ld a,07bh		;6765   ; el sonido 0x7B
	call 00257h		;6767   ; -> motor L_0257 | se pide
	ld a,001h		;676a   ; 1
	ld (0c7f0h),a		;676c   ; 0xC7F0
	ret			;676f   ; vuelve
efecto_6770:		; 0x67A0, el dibujo 0x8C, 0x6E99 con 2 en (0x20, 0x1E), 0xC7FC = 8, 0xC7FD y 0xC7FA a 0, 0xC7FF = 1 y 0xD520-0xD5FF a 1
	call L_67A0		;6770   ; 0x67A0
	ld a,08ch		;6773   ; 0x8C
	call L_5FBF		;6775   ; el dibujo
	ld l,01eh		;6778   ; L = 0x1E
	ld h,020h		;677a   ; H = 0x20
	ld a,002h		;677c   ; 2
	call L_6E99		;677e   ; 0x6E99
	ld a,008h		;6781   ; 8
	ld (0c7fch),a		;6783   ; 0xC7FC
	xor a			;6786   ; 0
	ld (0c7fdh),a		;6787   ; 0xC7FD
	ld (0c7fah),a		;678a   ; 0xC7FA
	ld a,001h		;678d   ; 1
	ld (0c7ffh),a		;678f   ; 0xC7FF
	ld hl,0d520h		;6792   ; 0xD520...
	ld de,0d521h		;6795   ; DE = HL + 1
	ld bc,000dfh		;6798   ; ...0xE0 bytes
	ld (hl),001h		;679b   ; a 1
	ldir		;679d   ; relleno
	ret			;679f
L_67A0:
	ld b,00eh		;67a0
	ld hl,0d648h		;67a2
sprites_b_fuera:		; B sprites desde HL fuera (y 0xE0)
	ld (hl),0e0h		;67a5   ; 0xE0
	inc hl			;67a7   ; el siguiente...
	inc hl			;67a8
	inc hl			;67a9
	inc hl			;67aa
	djnz sprites_b_fuera		;67ab   ; quedan
	ret			;67ad   ; vuelve
crece:		; 0xC7FD + 1 hasta 16 y 0x67E7
	ld a,(0c7fdh)		;67ae   ; 0xC7FD
	inc a			;67b1   ; + 1
	cp 011h		;67b2   ; 17?
	jr nc,L_67BC		;67b4   ; si
	ld (0c7fdh),a		;67b6   ; guardado
	jp sprites_circulo		;67b9   ; 0x67E7
L_67BC:
	ld a,002h		;67bc
	ld (0c7f0h),a		;67be
	ret			;67c1
L_67C2:
	ld a,(0c7fah)		;67c2
	xor 001h		;67c5
	ld (0c7fah),a		;67c7
	jr sprites_circulo		;67ca
L_67CC:
	ld a,(0c7fch)		;67cc
	cp 009h		;67cf
	jr c,parpadeo		;67d1
	ld a,008h		;67d3
	ld (0c7fch),a		;67d5
parpadeo:		; Cada 8 cuadros (0xC7FC) cambia 0xC7FA y los sprites (0x67E7)
	ld hl,0c7fch		;67d8   ; la cuenta
	dec (hl)			;67db   ; una menos
	ret nz			;67dc   ; aun no
	ld (hl),008h		;67dd   ; 8
	ld a,(0c7fah)		;67df   ; 0xC7FA
	xor 001h		;67e2   ; el otro
	ld (0c7fah),a		;67e4   ; guardado
sprites_circulo:		; Los sprites desde 0xD648 con los puntos de 0x68BA (0x689E con 0xC7FA) escalados por 0xC7FD (0x6821)
	exx			;67e7   ; los alternos
	ld c,001h		;67e8   ; C = 1
	ld a,(0c7fah)		;67ea   ; 0xC7FA
	or a			;67ed   ; 0?
	ld de,0d648h		;67ee   ; los sprites
	ld hl,068bah		;67f1   ; los puntos
	jr z,L_67F9		;67f4   ; si
	ld hl,0689eh		;67f6   ; los otros
L_67F9:
	exx			;67f9
	ld a,(0c7fbh)		;67fa
	ld b,a			;67fd
L_67FE:
	exx			;67fe   ; los alternos
	ld a,(hl)			;67ff   ; la x
	inc hl			;6800   ; siguiente
	call escala		;6801   ; escalada
	ld (de),a			;6804   ; a la tabla
	inc de			;6805   ; siguiente
	ld a,(hl)			;6806   ; la y
	inc hl			;6807   ; siguiente
	sub 080h		;6808   ; - 0x80
	call escala		;680a   ; escalada
	add a,078h		;680d   ; + 0x78
	ld (de),a			;680f   ; a la tabla
	inc de			;6810   ; siguiente
	ld a,(0c7fah)		;6811   ; 0xC7FA...
	add a,a			;6814   ; ...x 4...
	add a,a			;6815
	add a,080h		;6816   ; ...+ 0x80: el dibujo
	ld (de),a			;6818   ; a la tabla
	inc de			;6819   ; siguiente
	ld a,c			;681a   ; el color
	ld (de),a			;681b   ; a la tabla
	inc de			;681c   ; siguiente
	exx			;681d
	djnz L_67FE		;681e
	ret			;6820
escala:		; A = A (con signo) x 16 x 0xC7FD / 256
	push hl			;6821   ; se guardan
	push de			;6822
	ld l,a			;6823   ; L = A
	bit 7,l		;6824   ; negativo?
	ld h,000h		;6826   ; H = 0
	jr z,L_682B		;6828   ; no
	dec h			;682a   ; H = 0xFF
L_682B:
	add hl,hl			;682b   ; x 16
	add hl,hl			;682c
	add hl,hl			;682d
	add hl,hl			;682e
	ex de,hl			;682f   ; DE
	ld hl,00000h		;6830   ; 0
	ld a,(0c7fdh)		;6833   ; 0xC7FD
	ld b,a			;6836   ; B
L_6837:
	add hl,de			;6837   ; + DE
	djnz L_6837		;6838   ; B veces
	ld a,h			;683a   ; A = el alto
	pop de			;683b   ; se recuperan
	pop hl			;683c
	ret			;683d   ; vuelve
efecto_683e:		; 0xD400-0xD4BF a 1, 0xC2A8 = 1, (8, 0x78) y, salvo los enemigos 0x42 y 0x43, 0x6435
	ld hl,0d400h		;683e   ; 0xD400...
	ld de,0d401h		;6841   ; DE = HL + 1
	ld bc,000bfh		;6844   ; ...0xC0
	ld (hl),001h		;6847   ; a 1
	ldir		;6849   ; relleno
	ld a,001h		;684b   ; 1
	ld (0c2a8h),a		;684d   ; 0xC2A8
	ld e,008h		;6850   ; E = 8
	ld d,078h		;6852   ; D = 0x78
	ld a,(ix+001h)		;6854   ; el enemigo
	cp 042h		;6857   ; 0x42?
	jr z,L_6862		;6859   ; si
	cp 043h		;685b   ; 0x43?
	jr z,L_6862		;685d   ; si
	call bala_sale		;685f   ; 0x6435
L_6862:
	ld b,07fh		;6862
circulo_cierra:		; B pasos: los 12 sprites de 0x68BA hacia el centro (0x6883) y un cuadro
	push bc			;6864   ; se guarda
	ld hl,068bah		;6865   ; los puntos
	ld de,0d600h		;6868   ; los sprites
	ld a,b			;686b   ; B...
	sub 07fh		;686c   ; ...- 0x7F...
	neg		;686e   ; ...al reves
	ld c,a			;6870   ; C
	ld b,00ch		;6871   ; 12
L_6873:
	ld a,c			;6873   ; C...
	add a,a			;6874   ; ...x 2...
	sub (hl)			;6875   ; ...- el punto
	call L_6883		;6876   ; el sprite
	inc hl			;6879   ; siguiente
	djnz L_6873		;687a   ; quedan
	call cuadro_combate		;687c   ; un cuadro
	pop bc			;687f   ; BC
	djnz circulo_cierra		;6880   ; quedan
	ret			;6882   ; vuelve
L_6883:
	jr c,L_6889		;6883
	cp 076h		;6885
	jr c,sprite_pon		;6887
L_6889:
	ld a,0e0h		;6889
sprite_pon:		; Un sprite en DE: y = A, x = el punto + 2 C, dibujo 0xD4 + (A and 6) x 2
	ld (de),a			;688b   ; la y
	inc de			;688c   ; siguiente
	push af			;688d   ; se guarda
	inc hl			;688e   ; siguiente
	ld a,(hl)			;688f   ; el punto...
	add a,c			;6890   ; ...+ C...
	add a,c			;6891   ; ...+ C
	ld (de),a			;6892   ; la x
	inc de			;6893   ; siguiente
	pop af			;6894   ; A
	and 006h		;6895   ; bits 1-2
	add a,a			;6897   ; x 2
	add a,0d4h		;6898   ; + 0xD4
	ld (de),a			;689a   ; el dibujo
	inc de			;689b   ; siguiente
	inc de			;689c   ; siguiente
	ret			;689d   ; vuelve

; ----------------------------------------------------------------------
; DATOS puntos_circulo: Los puntos de los sprites en circulo (0x689E y 0x68BA,
;   0x67E7): parejas (x, y)
;   0x689e..0x68d6  (56 bytes)
DATA_puntos_circulo:
	defb 008h,024h	; 689e
	defb 018h,0c8h	; 68a0
	defb 028h,094h	; 68a2
	defb 038h,050h	; 68a4
	defb 054h,0e4h	; 68a6
	defb 058h,014h	; 68a8
	defb 00ch,094h	; 68aa
	defb 010h,068h	; 68ac
	defb 020h,008h	; 68ae
	defb 030h,0f0h	; 68b0
	defb 034h,0b4h	; 68b2
	defb 050h,084h	; 68b4
	defb 010h,0e4h	; 68b6
	defb 024h,034h	; 68b8
	defb 00ch,034h	; 68ba
	defb 014h,0b8h	; 68bc
	defb 02ch,0a4h	; 68be
	defb 034h,040h	; 68c0
	defb 058h,0f4h	; 68c2
	defb 050h,004h	; 68c4
	defb 008h,084h	; 68c6
	defb 010h,060h	; 68c8
	defb 020h,010h	; 68ca
	defb 030h,0e8h	; 68cc
	defb 038h,0c4h	; 68ce
	defb 04ch,07ch	; 68d0
	defb 00ch,0d4h	; 68d2
	defb 028h,044h	; 68d4

; ======================================================================
; CODIGO 0x68d6..0x6902  (44 bytes)
; ======================================================================


L_68D6:
	ld b,030h		;68d6
cuadros_67cc:		; B cuadros con 0x67CC
	push bc			;68d8   ; se guarda
	call L_67CC		;68d9   ; 0x67CC
	ld a,001h		;68dc   ; 1
	call L_4FD6		;68de   ; un cuadro
	pop bc			;68e1   ; BC
	djnz cuadros_67cc		;68e2   ; quedan
	ret			;68e4   ; vuelve
L_68E5:
	xor a			;68e5
	ld (0c7f0h),a		;68e6
anima_hasta_9:		; 0x68FC, un cuadro y 0x6914 hasta que 0xC7F0 llegue a 9
	call L_68FC		;68e9   ; 0x68FC
	ld a,001h		;68ec   ; 1
	call L_4FD6		;68ee   ; un cuadro
	call sprites_0_11_fuera		;68f1   ; los sprites fuera
	ld a,(0c7f0h)		;68f4   ; 0xC7F0
	cp 009h		;68f7   ; 9?
	ret z			;68f9   ; si: vuelve
	jr anima_hasta_9		;68fa   ; otra
L_68FC:
	ld a,(0c7f0h)		;68fc   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;68ff   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_6902: Tabla de saltos (9 destinos de codigo), tras el call de
;   0x68FF
;   0x6902..0x6914  (18 bytes)
DATA_saltos_6902:
	defw 0693bh,06970h,06989h,069dah,06a0eh,06970h,06989h,069dah	; 6902
	defw 06a0eh	; 6912  -> efecto_693b_sigue

; ======================================================================
; CODIGO 0x6914..0x69c8  (180 bytes)
; ======================================================================


sprites_0_11_fuera:		; Los sprites 0-11 (0xD600-0xD62C) fuera
	ld a,0e0h		;6914   ; 0xE0
	ld (0d600h),a		;6916   ; fuera
	ld (0d604h),a		;6919   ; fuera
	ld (0d608h),a		;691c   ; fuera
	ld (0d60ch),a		;691f   ; fuera
	ld (0d610h),a		;6922   ; fuera
	ld (0d614h),a		;6925   ; fuera
	ld (0d618h),a		;6928   ; fuera
	ld (0d61ch),a		;692b   ; fuera
	ld (0d620h),a		;692e   ; fuera
	ld (0d624h),a		;6931   ; fuera
	ld (0d628h),a		;6934   ; fuera
	ld (0d62ch),a		;6937   ; fuera
	ret			;693a   ; vuelve
efecto_693b:		; El primer enemigo vivo (0xC800 o 0xCA40; ninguno: 0x6A86): 0x6AFF, el dibujo 0x8C, 0xC796 = 0, 0x60AD con 0x0F00, 0x6E99 con 12 en (0, 0x13) y 0x6A7E
	ld hl,0c800h		;693b   ; el primero
	ld a,(hl)			;693e   ; existe?
	and a			;693f   ; 0?
	jr nz,L_694A		;6940   ; si
	ld hl,0ca40h		;6942   ; el segundo
	ld a,(hl)			;6945   ; existe?
	and a			;6946   ; 0?
	jp z,L_6A86		;6947   ; ninguno
L_694A:
	push ix		;694a   ; se guarda
	push hl			;694c   ; el enemigo...
	pop ix		;694d   ; ...a IX
	call L_6AFF		;694f   ; 0x6AFF
	pop ix		;6952   ; IX
	ld a,08ch		;6954   ; 0x8C
	call L_5FBF		;6956   ; el dibujo
	xor a			;6959   ; 0
	ld (0c796h),a		;695a   ; 0xC796
	ld h,00fh		;695d   ; H = 0x0F
	ld l,000h		;695f   ; L = 0
	call disparo_vuela		;6961   ; 0x60AD
	ld l,013h		;6964   ; L = 0x13
	ld h,000h		;6966   ; H = 0
	ld a,00ch		;6968   ; 12
	call L_6E99		;696a   ; 0x6E99
	jp L_6A7E		;696d   ; 0x6A7E
efecto_6970:		; 0xC7F6 = 6, 0xC7F1 = 8, 0xC7F2 y 0xC7F7 a 0, el sonido 0xAC y 0x6A7E
	ld a,006h		;6970   ; 6
	ld (0c7f6h),a		;6972   ; 0xC7F6
	ld a,008h		;6975   ; 8
	ld (0c7f1h),a		;6977   ; 0xC7F1
	xor a			;697a   ; 0
	ld (0c7f2h),a		;697b   ; 0xC7F2
	ld (0c7f7h),a		;697e   ; 0xC7F7
	ld a,0ach		;6981   ; el sonido 0xAC
	call 00257h		;6983   ; -> motor L_0257 | se pide
	jp L_6A7E		;6986   ; 0x6A7E
efecto_693b_pinta:		; El punto 0xC7E4 - (12, 8) (0x6FA3), el dibujo de 0xC7F2 (tabla 0x69C8) a 0xC7F3 y el sprite
	ld a,(0c7e4h)		;6989   ; x...
	sub 00ch		;698c   ; ...- 12
	ld l,a			;698e   ; L
	ld a,(0c7e5h)		;698f   ; y
	ld h,a			;6992   ; H
	call a_puntos		;6993   ; 0x6FA3
	ld a,l			;6996   ; L...
	sub 008h		;6997   ; ...- 8
	ld l,a			;6999   ; L
	ex de,hl			;699a   ; DE
	ld c,000h		;699b   ; C = 0
	ld a,(0c7f2h)		;699d   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,069c8h		;69a0   ; la tabla
	call 009f5h		;69a3   ; -> motor suma_a_hl_m | sumado
	ld a,(hl)			;69a6   ; el dibujo
	ld (0c7f3h),a		;69a7   ; 0xC7F3
	call sprite_pon_c		;69aa   ; el sprite
	ld a,(0c7f6h)		;69ad
	ld b,a			;69b0
	add a,a			;69b1
	add a,b			;69b2
	ld b,a			;69b3
	ld a,(0c7f2h)		;69b4
	inc a			;69b7
	cp b			;69b8
	jr z,L_69BF		;69b9
	ld (0c7f2h),a		;69bb
	ret			;69be
L_69BF:
	ld a,(0c7f6h)		;69bf
	ld (0c7f2h),a		;69c2
	jp L_6A7E		;69c5

; ----------------------------------------------------------------------
; DATOS dibujos_69c8: Los dibujos de la animacion de 0x6989
;   0x69c8..0x69da  (18 bytes)
DATA_dibujos_69c8:
	defb 014h,015h,014h,017h,016h,017h,018h,019h,018h,01bh,01ah,01bh,01ch,01dh,01ch,07ah	; 69c8  ...............z
	defb 079h,07ah	; 69d8

; ======================================================================
; CODIGO 0x69da..0x6b10  (310 bytes)
; ======================================================================


efecto_693b_paso:		; El punto - (12, 8); 0xC7F1 - 1 (0: 0x6A7E); el dibujo 0xC7F3 (+1 los impares), 0x6A8C, 0x6AD4 y 0x6EFD con 12
	ld a,(0c7e4h)		;69da   ; x...
	sub 00ch		;69dd   ; ...- 12
	ld l,a			;69df   ; L
	ld a,(0c7e5h)		;69e0   ; y
	ld h,a			;69e3   ; H
	call a_puntos		;69e4   ; 0x6FA3
	ld a,l			;69e7   ; L...
	sub 008h		;69e8   ; ...- 8
	ld l,a			;69ea   ; L
	ex de,hl			;69eb   ; DE
	ld c,000h		;69ec   ; C = 0
	ld a,(0c7f1h)		;69ee   ; 0xC7F1
	dec a			;69f1   ; - 1
	jp z,L_6A7E		;69f2   ; 0: acaba
	ld (0c7f1h),a		;69f5   ; guardado
	and 001h		;69f8   ; impar?
	ld a,(0c7f3h)		;69fa   ; el dibujo
	jr z,L_6A00		;69fd   ; no
	inc a			;69ff   ; + 1
L_6A00:
	call efecto_693b_sprites		;6a00   ; 0x6A8C
	call efecto_693b_sprite11		;6a03   ; 0x6AD4
	ld b,00ch		;6a06   ; 12
	ld c,000h		;6a08   ; C = 0
	call sprites_dibujo		;6a0a   ; 0x6EFD
	ret			;6a0d   ; vuelve
efecto_693b_sigue:		; Sin 0xC7F1: 0xC7F7 + 2 y 0xC7F6 - 2; al acabar, si 0xC7F0 es 8 o no queda enemigo, 0x6A86; si queda el segundo, a el (0xC7F0 = 5); con 0xC7F1, 0x6A50
	ld a,(0c7f1h)		;6a0e   ; 0xC7F1
	or a			;6a11   ; 0?
	ld a,(0c7f7h)		;6a12   ; 0xC7F7
	jr nz,L_6A50		;6a15   ; no
	add a,002h		;6a17   ; + 2
	ld (0c7f7h),a		;6a19   ; guardado
	ld a,(0c7f6h)		;6a1c   ; 0xC7F6
	dec a			;6a1f   ; - 1
	ld (0c7f6h),a		;6a20   ; guardado
	dec a			;6a23   ; - 1
	jr nz,L_6A50		;6a24   ; no 0
	ld a,(0c7f0h)		;6a26   ; 0xC7F0
	cp 008h		;6a29   ; 8?
	jr z,L_6A86		;6a2b   ; si
	ld a,(0c800h)		;6a2d   ; el primero
	and a			;6a30   ; existe?
	jr nz,L_6A39		;6a31   ; si
	ld a,(0ca40h)		;6a33   ; el segundo
	and a			;6a36   ; existe?
	jr nz,L_6A86		;6a37
L_6A39:
	ld a,(0ca40h)		;6a39   ; el segundo
	and a			;6a3c   ; existe?
	jr z,L_6A86		;6a3d   ; no
	push ix		;6a3f   ; se guarda
	ld ix,0ca40h		;6a41   ; el segundo
	call L_6AFF		;6a45   ; 0x6AFF
	pop ix		;6a48   ; IX
	ld a,005h		;6a4a   ; 5
	ld (0c7f0h),a		;6a4c   ; 0xC7F0
	ret			;6a4f   ; vuelve
L_6A50:
	ld a,(0c7e4h)		;6a50   ; x...
	sub 00ch		;6a53   ; ...- 12
	ld l,a			;6a55   ; L
	ld a,(0c7e5h)		;6a56   ; y
	ld h,a			;6a59   ; H
	call a_puntos		;6a5a   ; 0x6FA3
	ld a,l			;6a5d   ; L...
	sub 008h		;6a5e   ; ...- 8
	ld l,a			;6a60   ; L
	ex de,hl			;6a61   ; DE
	ld c,000h		;6a62   ; C = 0
	ld a,(0c7f1h)		;6a64   ; 0xC7F1
	xor 001h		;6a67   ; el otro
	ld (0c7f1h),a		;6a69   ; guardado
	ld hl,0c7f3h		;6a6c   ; 0xC7F3
	or (hl)			;6a6f   ; con el
	call efecto_693b_sprites		;6a70   ; 0x6A8C
	call efecto_693b_sprite11		;6a73   ; 0x6AD4
	ld b,00ch		;6a76   ; 12
	ld c,000h		;6a78   ; C = 0
	call sprites_dibujo		;6a7a
	ret			;6a7d
L_6A7E:
	ld a,(0c7f0h)		;6a7e
	inc a			;6a81
	ld (0c7f0h),a		;6a82
	ret			;6a85
L_6A86:
	ld a,009h		;6a86
	ld (0c7f0h),a		;6a88
	ret			;6a8b
efecto_693b_sprites:		; Los sprites del dibujo A (tabla 0x7020) desde 0xD600 + C x 4, recortados por 0xC7F7
	ld b,a			;6a8c   ; B
	ld hl,07020h		;6a8d   ; la tabla
	call 00a1bh		;6a90   ; -> motor palabra_de_tabla_de_m | DE = el dibujo
	ld a,c			;6a93   ; C
	ld c,e			;6a94   ; C = E
	ld b,d			;6a95   ; B = D
	add a,a			;6a96   ; x 4
	add a,a			;6a97
	ld de,0d600h		;6a98   ; los sprites
	call 009fah		;6a9b   ; -> motor suma_a_de_m | + 4 C
	push de			;6a9e   ; se guardan
	push bc			;6a9f
	ld de,00000h		;6aa0   ; 0
	ld a,(0c7f7h)		;6aa3   ; 0xC7F7
	or a			;6aa6   ; 0?
	jr z,L_6AB5		;6aa7   ; si
	ld a,(0c7f1h)		;6aa9   ; 0xC7F1
	or a			;6aac   ; 0?
	ld de,00104h		;6aad
	jr z,L_6AB5		;6ab0
	ld de,00208h		;6ab2
L_6AB5:
	push hl			;6ab5
	ld hl,00000h		;6ab6
	ld a,(0c7f7h)		;6ab9
	srl a		;6abc
	ld b,a			;6abe
L_6ABF:
	add hl,de			;6abf   ; + DE
	djnz L_6ABF		;6ac0   ; B veces
	ex de,hl			;6ac2   ; DE
	pop hl			;6ac3   ; HL
	ld a,(hl)			;6ac4   ; el valor
	inc hl			;6ac5   ; siguiente
	sub d			;6ac6   ; - D
	jr nc,L_6ACA		;6ac7   ; no baja de 0
	xor a			;6ac9   ; 0
L_6ACA:
	ld d,000h		;6aca   ; D = 0
	add hl,de			;6acc   ; + DE
	pop bc			;6acd   ; BC
	pop de			;6ace   ; DE
	exx			;6acf   ; los alternos
	ld b,a			;6ad0   ; B
	jp sprites_copia		;6ad1   ; 0x6F65
efecto_693b_sprite11:		; El sprite 11 (0xD62C) en el punto - 13 + 0xC7F2 x 16 y 8 mas arriba; HL = 0x0300 o 0x0104 con 0xC7F1
	ld hl,(0c7e4h)		;6ad4   ; el punto
	ld a,l			;6ad7   ; x...
	sub 00dh		;6ad8   ; ...- 13
	ld l,a			;6ada   ; L
	call a_puntos		;6adb   ; 0x6FA3
	ld a,(0c7f2h)		;6ade   ; 0xC7F2...
	add a,a			;6ae1   ; ...x 16
	add a,a			;6ae2
	add a,a			;6ae3
	add a,a			;6ae4
	add a,l			;6ae5   ; + L
	ld (0d62ch),a		;6ae6   ; la x
	ld a,h			;6ae9   ; H...
	sub 008h		;6aea   ; ...- 8
	ld (0d62dh),a		;6aec   ; la y
	ld a,(0c7f1h)		;6aef   ; 0xC7F1
	or a			;6af2   ; 0?
	ld hl,00300h		;6af3   ; 0x0300
	jr z,L_6AFB		;6af6   ; si
	ld hl,00104h		;6af8   ; 0x0104
L_6AFB:
	ld (0d62eh),hl		;6afb
	ret			;6afe
L_6AFF:
	ld a,(ix+001h)		;6aff   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06b10h		;6b02
	call 009f5h		;6b05   ; -> motor suma_a_hl_m
	ld a,(hl)			;6b08
	call L_4B9D		;6b09
	ld (0c7e4h),hl		;6b0c
	ret			;6b0f

; ----------------------------------------------------------------------
; DATOS tabla_6b10: 80 bytes de numeros pequenos (0x6B02)
;   0x6b10..0x6b60  (80 bytes)
DATA_tabla_6b10:
	defb 001h,001h,003h,004h,003h,004h,005h,004h	; 6b10  ........
	defb 002h,004h,007h,002h,003h,008h,001h,008h	; 6b18  ........
	defb 007h,005h,003h,006h,003h,005h,006h,008h	; 6b20  ........
	defb 003h,005h,005h,001h,003h,003h,003h,004h	; 6b28  ........
	defb 007h,00ah,007h,005h,008h,00ch,004h,00ch	; 6b30  ........
	defb 006h,007h,001h,002h,005h,007h,003h,004h	; 6b38  ........
	defb 006h,003h,000h,006h,001h,003h,004h,008h	; 6b40  ........
	defb 004h,005h,005h,001h,003h,006h,006h,004h	; 6b48  ........
	defb 009h,003h,004h,004h,006h,005h,001h,007h	; 6b50  ........
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; 6b58  ........

; ======================================================================
; CODIGO 0x6b60..0x6c98  (312 bytes)
; ======================================================================


ataque_jugador:		; Lo elegido: las opciones 0x0F en adelante a 0x6C50; las 0x0C-0x0E a 0xC790 y 0x6C50; las armas a 0x6B73
	ld a,(0c2a5h)		;6b60   ; lo elegido
	cp 00fh		;6b63   ; 0x0F o mas?
	jp nc,opcion_dispara		;6b65   ; si
	cp 00ch		;6b68   ; un arma?
	jp c,apunta_mueve		;6b6a   ; si
	ld (0c790h),a		;6b6d   ; 0xC790
	jp opcion_dispara		;6b70   ; 0x6C50
apunta_mueve:		; 0xC2C8 = 1; con 0xC7E0 = 2 y la accion 1, el punto (0xC7E4/0xC7E5) se acerca uno al objetivo (0xC2A1/0xC2A2); si no, 0x6C92, 0x6D50 y un cuadro
	ld a,001h		;6b73   ; 1
	ld (0c2c8h),a		;6b75   ; 0xC2C8
	ld a,(0c7e0h)		;6b78   ; 0xC7E0
	cp 002h		;6b7b   ; 2?
	jr nz,L_6BCF		;6b7d   ; no
	ld a,(0c2aah)		;6b7f   ; la accion
	cp 001h		;6b82   ; 1?
	jr nz,L_6BB7		;6b84   ; no
	ld a,(0c2a2h)		;6b86   ; el objetivo y
	ld b,a			;6b89   ; B
	ld a,(0c7e5h)		;6b8a   ; el punto y
	cp b			;6b8d   ; igual?
	jr z,L_6B9D		;6b8e   ; si
	inc a			;6b90   ; + 1
	jr c,L_6B95		;6b91   ; menor
	dec a			;6b93   ; - 1...
	dec a			;6b94   ; ...- 1
L_6B95:
	ld (0c7e5h),a		;6b95
	call 09c8dh		;6b98   ; -> combate apunta_elige
	jr L_6BB0		;6b9b
L_6B9D:
	ld a,(0c2a1h)		;6b9d   ; el objetivo x
	ld b,a			;6ba0   ; B
	ld a,(0c7e4h)		;6ba1   ; el punto x
	cp b			;6ba4   ; igual?
	jp z,L_6C62		;6ba5   ; si
	inc a			;6ba8   ; + 1
	jr c,L_6BAD		;6ba9   ; menor
	dec a			;6bab   ; - 1...
	dec a			;6bac   ; ...- 1
L_6BAD:
	ld (0c7e4h),a		;6bad
L_6BB0:
	ld a,068h		;6bb0
	call 00257h		;6bb2   ; -> motor L_0257
	jr L_6BCF		;6bb5
L_6BB7:
	call 00b81h		;6bb7   ; -> motor lee_mandos_m
	ld a,(0c01ah)		;6bba   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	bit 4,a		;6bbd
	jp nz,L_6C67		;6bbf
	bit 5,a		;6bc2
	jp nz,L_6C8A		;6bc4
	and 00fh		;6bc7
	call nz,L_6BF7		;6bc9
	call L_6BE4		;6bcc
L_6BCF:
	call L_6C92		;6bcf   ; 0x6C92
	call L_6D50		;6bd2   ; 0x6D50
	ld a,(0c7ffh)		;6bd5   ; 0xC7FF
	or a			;6bd8   ; 0?
	call nz,L_67CC		;6bd9   ; no: 0x67CC
	ld a,001h		;6bdc   ; 1
	call L_4FD6		;6bde   ; un cuadro
	jp ataque_jugador		;6be1   ; otra
L_6BE4:
	ld hl,0c7ebh		;6be4
	ld a,(0c01bh)		;6be7   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	and 00fh		;6bea
	ld b,a			;6bec
	jr nz,L_6BF3		;6bed
	ld a,01eh		;6bef
	ld (hl),a			;6bf1
	ret			;6bf2
L_6BF3:
	dec (hl)			;6bf3
	ret nz			;6bf4
	ld (hl),002h		;6bf5
L_6BF7:
	ld b,a			;6bf7
	ld a,(0c7e6h)		;6bf8   ; A = la entrada (palabra_de_tabla)
	ld hl,06e51h		;6bfb   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6bfe   ; -> motor palabra_de_tabla_m
	ld a,b			;6c01
	push af			;6c02
	ld de,(0c7e4h)		;6c03
	push de			;6c07
	call mira_mueve		;6c08
	pop de			;6c0b
	pop af			;6c0c
	or a			;6c0d
	ret z			;6c0e
	ld hl,(0c7e4h)		;6c0f
	sbc hl,de		;6c12
	ret z			;6c14
	ld a,068h		;6c15
	jp 00257h		;6c17   ; -> motor L_0257
mira_mueve:		; El punto de mira (0xC7E4/0xC7E5) se mueve 2 segun los bits de B (0 izquierda, 2 arriba...), sin bajar de 0
	ld a,(0c7e4h)		;6c1a   ; la x
	bit 0,b		;6c1d   ; bit 0?
	jr z,L_6C26		;6c1f   ; no
	or a			;6c21   ; 0?
	jr z,mira_y		;6c22   ; si: se queda
	dec a			;6c24   ; - 2
	dec a			;6c25
L_6C26:
	bit 1,b		;6c26
	jr z,L_6C2C		;6c28
	inc a			;6c2a
	inc a			;6c2b
L_6C2C:
	cp l			;6c2c
	jr c,mira_y		;6c2d
	ld a,l			;6c2f
mira_y:		; Guarda la x; la y igual con el bit 2
	ld (0c7e4h),a		;6c30   ; la x
	ld a,(0c7e5h)		;6c33   ; la y
	bit 2,b		;6c36   ; bit 2?
	jr z,L_6C3F		;6c38   ; no
	or a			;6c3a   ; 0?
	jr z,L_6C49		;6c3b   ; si
	dec a			;6c3d   ; - 2
	dec a			;6c3e
L_6C3F:
	bit 3,b		;6c3f
	jr z,L_6C45		;6c41
	inc a			;6c43
	inc a			;6c44
L_6C45:
	cp h			;6c45
	jr c,L_6C49		;6c46
	ld a,h			;6c48
L_6C49:
	ld (0c7e5h),a		;6c49
	call 09c8dh		;6c4c   ; -> combate apunta_elige
	ret			;6c4f
opcion_dispara:		; Si la mira no esta puesta (0xC7E0), 0x6C9E; 0xC2C8 = 0, 0x6C77 y 0x6DAC
	ld a,(0c7e0h)		;6c50   ; 0xC7E0
	and a			;6c53   ; 0?
	call z,mira_pon		;6c54   ; si: se pone
	xor a			;6c57   ; 0
	ld (0c2c8h),a		;6c58   ; 0xC2C8
	call mira_fija		;6c5b   ; 0x6C77
	call L_6DAC		;6c5e   ; 0x6DAC
	ret			;6c61   ; vuelve
L_6C62:
	ld a,014h		;6c62
	call L_5A3F		;6c64
L_6C67:
	ld hl,(0c7e4h)		;6c67
	ld (0c2a1h),hl		;6c6a
	ld a,065h		;6c6d
	call 00257h		;6c6f   ; -> motor L_0257
L_6C72:
	ld a,01eh		;6c72
	call L_5A3F		;6c74
mira_fija:		; 0xC7E0 = 1, 0xC79E = el punto, 0xC790 = lo elegido
	ld a,001h		;6c77   ; 1
	ld (0c7e0h),a		;6c79   ; 0xC7E0
	ld hl,(0c7e4h)		;6c7c   ; el punto
	ld (0c79eh),hl		;6c7f   ; 0xC79E
	ld a,(0c2a5h)		;6c82   ; lo elegido
	ld (0c790h),a		;6c85   ; 0xC790
	and a			;6c88   ; sin acarreo
	ret			;6c89   ; vuelve
L_6C8A:
	call L_6C72		;6c8a
	call L_6DAC		;6c8d
	scf			;6c90
	ret			;6c91
L_6C92:
	ld a,(0c7e0h)		;6c92   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;6c95   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_6C98: Tabla de saltos (3 destinos de codigo), tras el call de
;   0x6C95
;   0x6c98..0x6c9e  (6 bytes)
DATA_saltos_6C98:
	defw 06c9eh,06cbfh,06ce7h	; 6c98  -> mira_pon mira_ajusta L_6CE7

; ======================================================================
; CODIGO 0x6c9e..0x6d27  (137 bytes)
; ======================================================================


mira_pon:		; La mira en (8, 0x0E): 0xC7E1 = 2, 0xC7E2 y 0xC7E6 a 0, 0xC7E9 = (8, 8), 0xC7E0 = 1
	ld hl,00e08h		;6c9e   ; (8, 0x0E)
	ld (0c7e4h),hl		;6ca1   ; el punto
	ld a,002h		;6ca4   ; 2
	ld (0c7e1h),a		;6ca6   ; 0xC7E1
	ld a,000h		;6ca9   ; 0
	ld (0c7e2h),a		;6cab   ; 0xC7E2
	ld a,000h		;6cae   ; 0
	ld (0c7e6h),a		;6cb0   ; 0xC7E6
	ld hl,00808h		;6cb3   ; (8, 8)
	ld (0c7e9h),hl		;6cb6   ; 0xC7E9
	ld a,001h		;6cb9   ; 1
	ld (0c7e0h),a		;6cbb   ; 0xC7E0
	ret			;6cbe   ; vuelve
mira_ajusta:		; El punto de mira par (0xC7E4), 0x6D47, 0xC7E6 = el valor del arma (tabla 0x6E2E), 0x6BF7 y 0xC7E0 = 2
	ld hl,(0c7e4h)		;6cbf   ; el punto
	ld a,l			;6cc2   ; la x...
	and 0feh		;6cc3   ; ...par
	ld l,a			;6cc5   ; L
	ld a,h			;6cc6   ; la y...
	and 0feh		;6cc7   ; ...par
	ld h,a			;6cc9   ; H
	ld (0c7e4h),hl		;6cca   ; guardado
	call L_6D47		;6ccd   ; 0x6D47
	ld a,(0c2a5h)		;6cd0   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06e2eh		;6cd3   ; la tabla
	call 009f5h		;6cd6   ; -> motor suma_a_hl_m
	ld a,(hl)			;6cd9   ; su valor
	ld (0c7e6h),a		;6cda   ; 0xC7E6
	xor a			;6cdd   ; 0
	call L_6BF7		;6cde   ; 0x6BF7
	ld a,002h		;6ce1   ; 2
	ld (0c7e0h),a		;6ce3   ; 0xC7E0
	ret			;6ce6   ; vuelve
L_6CE7:
	ld hl,0c7e1h		;6ce7
	dec (hl)			;6cea
	ret nz			;6ceb
	ld (hl),002h		;6cec
	ld a,(0c7e6h)		;6cee   ; A = la entrada (palabra_de_tabla)
	ld hl,06dbfh		;6cf1   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6cf4   ; -> motor palabra_de_tabla_m
	ld a,(0c7e2h)		;6cf7
	inc a			;6cfa
	cp (hl)			;6cfb
	jr c,L_6CFF		;6cfc
	xor a			;6cfe
L_6CFF:
	ld (0c7e2h),a		;6cff
	ret			;6d02
mira_tamano:		; HL = (8, 8); con dos iguales, la altura de la tabla 0x6D27 por 0xC7E7 (+ 0x81 cada vez)
	ld a,(0c766h)		;6d03   ; dos iguales?
	or a			;6d06   ; 0?
	ld hl,00808h		;6d07   ; 8 x 8
	jr z,L_6D23		;6d0a   ; si
	ld a,(0c7e7h)		;6d0c   ; 0xC7E7
	add a,081h		;6d0f   ; + 0x81
	ld (0c7e7h),a		;6d11   ; guardado
	rra			;6d14   ; / 8
	rra			;6d15
	rra			;6d16
	and 01fh		;6d17   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06d27h		;6d19   ; la tabla
	call 009f5h		;6d1c   ; -> motor suma_a_hl_m
	ld a,(hl)			;6d1f   ; el valor
	ld h,a			;6d20   ; H
	ld l,008h		;6d21   ; L = 8
L_6D23:
	ld (0c7e9h),hl		;6d23
	ret			;6d26

; ----------------------------------------------------------------------
; DATOS alturas: 32 alturas de 0x6D03: 8, 7... 0, 1... 0x0F
;   0x6d27..0x6d47  (32 bytes)
DATA_alturas:
	defb 008h,007h,006h,005h,004h,003h,002h,001h	; 6d27  ........
	defb 000h,001h,002h,003h,004h,005h,006h,007h	; 6d2f  ........
	defb 008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 6d37  ........
	defb 010h,00fh,00eh,00dh,00ch,00bh,00ah,009h	; 6d3f  ........

; ======================================================================
; CODIGO 0x6d47..0x6dbf  (120 bytes)
; ======================================================================


L_6D47:
	ld l,000h		;6d47
	ld h,000h		;6d49
	ld a,00ah		;6d4b
	jp L_6E99		;6d4d
L_6D50:
	call mira_tamano		;6d50
	ld hl,(0c7e4h)		;6d53
	call a_puntos_e9		;6d56
	ex de,hl			;6d59
	ld c,001h		;6d5a
	ld a,(0c7e6h)		;6d5c
	call sprite_pon_c		;6d5f
	ld a,(0c7e6h)		;6d62   ; A = la entrada (palabra_de_tabla)
	ld hl,06dbfh		;6d65   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6d68   ; -> motor palabra_de_tabla_m
	inc hl			;6d6b
	ld a,(0c7e2h)		;6d6c   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;6d6f   ; -> motor palabra_de_tabla_m
	ex de,hl			;6d72
	ld hl,(0c7e4h)		;6d73
	call a_puntos_e9		;6d76
	ex de,hl			;6d79
	ld a,e			;6d7a
	add a,l			;6d7b
	ld (0d600h),a		;6d7c
	ld a,d			;6d7f
	add a,h			;6d80
	ld (0d601h),a		;6d81
	ld a,024h		;6d84
	ld (0d602h),a		;6d86
	ld a,003h		;6d89
	ld (0d603h),a		;6d8b
	ld b,001h		;6d8e
	ld c,000h		;6d90
	jp sprites_dibujo		;6d92
a_puntos_e9:		; HL = HL x 8 + 0xC7E9/0xC7EA (cada byte)
	sla l		;6d95   ; L x 8...
	sla l		;6d97
	sla l		;6d99
	ld a,(0c7e9h)		;6d9b   ; 0xC7E9
	add a,l			;6d9e   ; + L
	ld l,a			;6d9f   ; L
	sla h		;6da0   ; H x 8...
	sla h		;6da2
	sla h		;6da4
	ld a,(0c7eah)		;6da6   ; 0xC7EA
	add a,h			;6da9   ; + H
	ld h,a			;6daa   ; H
	ret			;6dab   ; vuelve
L_6DAC:
	ld b,009h		;6dac
	ld hl,0d600h		;6dae
	ld de,00004h		;6db1
	ld a,0e0h		;6db4
L_6DB6:
	ld (hl),a			;6db6
	add hl,de			;6db7
	djnz L_6DB6		;6db8
	ld a,001h		;6dba
	jp L_4FD6		;6dbc

; ----------------------------------------------------------------------
; DATOS tablas_6dbf: La tabla de palabras de 0x6CF1/0x6D65 y sus listas
;   0x6dbf..0x6e5b  (156 bytes)
DATA_tablas_6dbf:
	defb 0c9h,06dh,0dah,06dh,0ebh,06dh,000h,06eh,015h,06eh,008h,0f5h,0fbh,0f5h,0f8h,0f5h	; 6dbf  .m.m.m.n.n......
	defb 0f5h,0f8h,0f5h,0fbh,0f5h,0fbh,0f8h,0fbh,0fbh,0f8h,0fbh,008h,0f9h,007h,0f9h,000h	; 6dcf  ................
	defb 0f9h,0f9h,000h,0f9h,007h,0f9h,007h,000h,007h,007h,000h,007h,00ah,0f9h,017h,0f9h	; 6ddf  ................
	defb 00ch,0f9h,002h,0f9h,0f9h,000h,0f9h,007h,0f9h,007h,004h,007h,00eh,007h,017h,000h	; 6def  ................
	defb 017h,00ah,0f9h,007h,0f9h,000h,0f9h,0f9h,004h,0f9h,00eh,0f9h,017h,0f9h,017h,000h	; 6dff  ................
	defb 017h,008h,00ch,007h,002h,007h,00ch,0f9h,017h,0f9h,00ch,0f9h,002h,0f9h,0f9h,004h	; 6e0f  ................
	defb 0f9h,00eh,0f9h,017h,0f9h,017h,004h,017h,00eh,017h,017h,00ch,017h,002h,017h,000h	; 6e1f  ................
	defb 000h,000h,000h,001h,000h,001h,001h,003h,002h,000h,004h,000h,000h,000h,000h,000h	; 6e2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,002h,002h,002h,003h,003h,002h	; 6e3f  ................
	defb 003h,003h,00eh,01eh,00ch,01ch,00ch,01ah,00ah,01ch,00ah,01ah	; 6e4f  ............

; ======================================================================
; CODIGO 0x6e5b..0x6e80  (37 bytes)
; ======================================================================


punto_arma_tabla:		; HL = el objetivo (0xC2A1) con 2 menos en cada eje segun los bits del valor de la tabla 0x6E80 del indice de 0x6E2E (por A)
	ld hl,06e2eh		;6e5b   ; la tabla
	call 009f5h		;6e5e   ; -> motor suma_a_hl_m | sumado
	ld a,(hl)			;6e61   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06e80h		;6e62   ; la otra
	call 009f5h		;6e65   ; -> motor suma_a_hl_m | sumado
	ld b,(hl)			;6e68   ; B = los bits
	ld hl,(0c2a1h)		;6e69   ; el objetivo
	ld a,h			;6e6c   ; H
	call baja_2		;6e6d   ; baja 2?
	ld h,a			;6e70   ; H
	ld a,l			;6e71   ; L
	call baja_2		;6e72   ; baja 2?
	ld l,a			;6e75   ; L
	ret			;6e76   ; vuelve
baja_2:		; Con el acarreo de B: A - 2 si es 2 o mas
	rr b		;6e77   ; el bit
	ret nc			;6e79   ; no: vuelve
	cp 002h		;6e7a   ; 2?
	ret c			;6e7c   ; menos: vuelve
	dec a			;6e7d   ; - 1
	dec a			;6e7e   ; - 1
	ret			;6e7f   ; vuelve

; ----------------------------------------------------------------------
; DATOS tabla_6e80: 5 bytes (0x6E62): 0, 0, 1, 2, 3
;   0x6e80..0x6e85  (5 bytes)
DATA_tabla_6e80:
	defb 000h,000h,001h,002h,003h	; 6e80

; ======================================================================
; CODIGO 0x6e85..0x6e86  (1 bytes)
; ======================================================================


L_6E85:
	ret			;6e85

; ----------------------------------------------------------------------
; DATOS sin_trazar_6E86: Dos llamadas a 0x6E99 con 10 en (0x0A, 0) y (0x14,
;   0): codigo que el trazado no alcanza
;   0x6e86..0x6e99  (19 bytes)
DATA_sin_trazar_6E86:
	defb 02eh,000h,026h,00ah,03eh,00ah,0cdh,099h,06eh,02eh,000h,026h,014h,03eh,00ah,0cdh	; 6e86  ..&.>...n..&.>..
	defb 099h,06eh,0c9h	; 6e96

; ======================================================================
; CODIGO 0x6e99..0x7020  (391 bytes)
; ======================================================================


L_6E99:
	ld b,a			;6e99
sprites_b:		; B veces 0x6EA6 con H y L + 1 cada vez
	push bc			;6e9a   ; se guardan
	push hl			;6e9b
	call linea_copia		;6e9c   ; 0x6EA6
	pop hl			;6e9f   ; se recuperan
	pop bc			;6ea0
	inc l			;6ea1   ; L + 1
	inc h			;6ea2   ; H + 1
	djnz sprites_b		;6ea3   ; quedan
	ret			;6ea5   ; vuelve
linea_copia:		; Copia de 64 x 1 puntos: el origen HL = (los bits 0-1 de L x 64, L / 4 + 0x80) y el destino DE = (los bits 0-1 de H x 64, H / 4 + 0x70)
	ld a,h			;6ea6   ; H
	ld b,a			;6ea7   ; B
	rrca			;6ea8   ; / 4
	rrca			;6ea9
	and 01fh		;6eaa   ; 0-31
	add a,070h		;6eac   ; + 0x70
	ld e,a			;6eae   ; E
	ld a,b			;6eaf   ; B
	rrca			;6eb0   ; los bits 0-1...
	rrca			;6eb1
	and 0c0h		;6eb2   ; ...a 6-7
	ld d,a			;6eb4   ; D
	ld a,l			;6eb5   ; L
	ld b,a			;6eb6   ; B
	rrca			;6eb7   ; / 4
	rrca			;6eb8
	and 03fh		;6eb9   ; 0-63
	add a,080h		;6ebb   ; + 0x80
	ld l,a			;6ebd   ; L
	ld a,b			;6ebe   ; B
	rrca			;6ebf   ; los bits 0-1...
	rrca			;6ec0
	and 0c0h		;6ec1   ; ...a 6-7
	ld h,a			;6ec3   ; HL = desde (x, y) (copia_hmmm)
	ld bc,04001h		;6ec4   ; BC = ancho x alto (copia_hmmm)
	ld a,00fh		;6ec7   ; 0x0F
	di			;6ec9   ; sin interrupciones
	push af			;6eca   ; se guarda
	ld a,001h		;6ecb   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld (0c019h),a		;6ecd
	pop af			;6ed0
	call 00f0ch		;6ed1   ; -> motor copia_hmmm_nucleo
	ei			;6ed4
	xor a			;6ed5
	ld (0c019h),a		;6ed6
	ret			;6ed9
sprite_pon_c:		; Los sprites del dibujo A (tabla 0x7020: el primer byte cuantos) desde 0xD600 + C x 4 en el punto DE (0x6F65)
	ld b,a			;6eda   ; B = el dibujo
	push bc			;6edb   ; se guarda
	ld hl,07020h		;6edc   ; la tabla
	call 00a1bh		;6edf   ; -> motor palabra_de_tabla_de_m | DE = el dibujo
	ld a,c			;6ee2   ; C
	ld c,e			;6ee3   ; C = E
	ld b,d			;6ee4   ; B = D
	add a,a			;6ee5   ; x 4
	add a,a			;6ee6
	ld de,0d600h		;6ee7   ; los sprites
	call 009fah		;6eea   ; -> motor suma_a_de_m | + 4 C
	ld a,(hl)			;6eed   ; cuantos
	inc hl			;6eee   ; siguiente
	exx			;6eef   ; los alternos
	ld b,a			;6ef0   ; B
	call sprites_copia		;6ef1   ; se copian
	pop bc			;6ef4   ; BC
	ld a,b			;6ef5   ; A = la entrada (palabra_de_tabla)
	ld hl,07020h		;6ef6   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6ef9   ; -> motor palabra_de_tabla_m
	ld b,(hl)			;6efc   ; cuantos
sprites_dibujo:		; Los sprites C desde 0xD603 y sus dibujos en 0xD400 + C x 16
	ld a,c			;6efd   ; C
	add a,a			;6efe   ; x 4
	add a,a			;6eff   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0d603h		;6f00   ; 0xD603
	call 009f5h		;6f03   ; -> motor suma_a_hl_m | HL
	ld a,c			;6f06   ; C
	exx			;6f07   ; los alternos
	add a,a			;6f08   ; x 16...
	add a,a			;6f09
	add a,a			;6f0a
	ld l,a			;6f0b   ; L
	ld h,000h		;6f0c   ; H = 0
	add hl,hl			;6f0e   ; x 2
	ld de,0d400h		;6f0f   ; 0xD400
	add hl,de			;6f12   ; sumado
	ld e,l			;6f13   ; DE...
	ld d,h			;6f14   ; ...= HL...
	inc de			;6f15   ; ...+ 1
	exx			;6f16   ; los normales
	ld de,00004h		;6f17   ; 4
dibujos_b:		; B dibujos de 16 bytes: cada uno a 0 y su byte (0x6F2F)
	ld a,(hl)			;6f1a   ; el byte
	exx			;6f1b   ; los alternos
	push bc			;6f1c   ; se guardan
	push hl			;6f1d
	call dibujo_16		;6f1e   ; el dibujo
	pop hl			;6f21   ; HL
	ld de,00010h		;6f22   ; +16
	add hl,de			;6f25   ; sumado
	ld e,l			;6f26   ; DE...
	ld d,h			;6f27   ; ...= HL...
	inc de			;6f28   ; ...+ 1
	pop bc			;6f29   ; BC
	exx			;6f2a   ; los normales
	add hl,de			;6f2b   ; + DE
	djnz dibujos_b		;6f2c   ; quedan
	ret			;6f2e   ; vuelve
dibujo_16:		; 16 bytes de HL a 0 y luego A en los C primeros segun el byte de 3 atras (0xD4 o mas, 0x6E...)
	push hl			;6f2f   ; se guardan
	push de			;6f30
	ld bc,0000fh		;6f31   ; 15 mas
	ld (hl),000h		;6f34   ; a 0
	ldir		;6f36   ; borrado
	pop de			;6f38   ; se recuperan
	pop hl			;6f39
	push af			;6f3a   ; se guarda
	exx			;6f3b   ; los alternos
	dec hl			;6f3c   ; 3 atras
	dec hl			;6f3d
	dec hl			;6f3e
	ld a,(hl)			;6f3f   ; el byte
	inc hl			;6f40   ; otra vez
	inc hl			;6f41
	inc hl			;6f42
	exx			;6f43   ; los normales
	ld c,010h		;6f44   ; C = 16
	cp 0d4h		;6f46   ; 0xD4 o mas?
	jr nc,relleno_c		;6f48   ; si
	cp 06eh		;6f4a   ; 0x6E?
	jr c,relleno_c		;6f4c
	ld c,000h		;6f4e
	cp 07eh		;6f50
	jr nc,relleno_c		;6f52
	sub 07eh		;6f54
	neg		;6f56
	ld c,a			;6f58
relleno_c:		; C bytes de HL con A (si C no es 0)
	pop af			;6f59   ; A
	dec c			;6f5a   ; C...
	inc c			;6f5b   ; ...0?
	ret z			;6f5c   ; si: vuelve
	ld (hl),a			;6f5d   ; el primero
	dec c			;6f5e   ; C - 1
	ret z			;6f5f   ; 0: vuelve
	ld b,000h		;6f60   ; B = 0
	ldir		;6f62   ; los demas
	ret			;6f64   ; vuelve
sprites_copia:		; B sprites de HL' a DE' con C y B sumados (y, x, dibujo, color); los que se salen por arriba se recortan o se corren 32 a la derecha (bit 7 del color)
	ld a,b			;6f65   ; B
	or a			;6f66   ; 0?
	ret z			;6f67   ; si: vuelve
	exx			;6f68   ; los alternos
	ld a,c			;6f69   ; C...
	add a,(hl)			;6f6a   ; ...+ la y
	inc hl			;6f6b   ; siguiente
	ld (de),a			;6f6c   ; la y
	inc de			;6f6d   ; siguiente
	bit 7,(hl)		;6f6e   ; negativa?
	jr z,L_6F7E		;6f70   ; no
	bit 7,b		;6f72   ; B negativo?
	jr nz,L_6F7E		;6f74   ; si
	ld a,(hl)			;6f76   ; el valor...
	neg		;6f77   ; ...al reves
	cp b			;6f79   ; B?
	jr z,L_6F7E		;6f7a   ; igual
	jr nc,L_6F90		;6f7c   ; mayor
L_6F7E:
	ld a,b			;6f7e   ; B...
	add a,(hl)			;6f7f   ; ...+ la x
	inc hl			;6f80   ; siguiente
	ld (de),a			;6f81   ; la x
	inc de			;6f82   ; siguiente
	ld a,(hl)			;6f83   ; el dibujo
	inc hl			;6f84   ; siguiente
	ld (de),a			;6f85   ; copiado
	inc de			;6f86   ; siguiente
	ld a,(hl)			;6f87   ; el color
	inc hl			;6f88   ; siguiente
	ld (de),a			;6f89   ; copiado
	inc de			;6f8a   ; siguiente
L_6F8B:
	exx			;6f8b
	djnz sprites_copia		;6f8c
	exx			;6f8e
	ret			;6f8f
L_6F90:
	ld a,b			;6f90   ; B...
	add a,(hl)			;6f91   ; ...+ la x...
	inc hl			;6f92   ; siguiente
	add a,020h		;6f93   ; ...+ 32
	ld (de),a			;6f95   ; la x
	inc de			;6f96   ; siguiente
	ld a,(hl)			;6f97   ; el dibujo
	inc hl			;6f98   ; siguiente
	ld (de),a			;6f99   ; copiado
	inc de			;6f9a   ; siguiente
	ld a,(hl)			;6f9b   ; el color...
	inc hl			;6f9c   ; siguiente
	or 080h		;6f9d   ; ...con el bit 7 (EC)
	ld (de),a			;6f9f   ; copiado
	inc de			;6fa0   ; siguiente
	jr L_6F8B		;6fa1   ; y sigue
a_puntos:		; HL (columna, fila en el campo) a puntos: x 8 + 8 en cada byte
	ld a,l			;6fa3   ; L
	add a,a			;6fa4   ; x 8...
	add a,a			;6fa5
	add a,a			;6fa6
	add a,008h		;6fa7   ; ...+ 8
	ld l,a			;6fa9   ; L
	ld a,h			;6faa   ; H
	add a,a			;6fab   ; x 8...
	add a,a			;6fac
	add a,a			;6fad
	add a,008h		;6fae   ; ...+ 8
	ld h,a			;6fb0   ; H
	ret			;6fb1   ; vuelve
disparos_corre:		; Los dos disparos de los enemigos (0xC7BF y 0xC7DF) se corren A columnas; el que pasa de 30 se quita
	or a			;6fb2   ; 0?
	ret z			;6fb3   ; si: vuelve
	ld c,a			;6fb4   ; C
	ld a,(0c7bfh)		;6fb5   ; el primero
	add a,c			;6fb8   ; + C
	cp 01fh		;6fb9   ; 31?
	jr c,L_6FC4		;6fbb   ; menos
	xor a			;6fbd   ; 0
	ld (0c7a0h),a		;6fbe   ; se quita
	ld (0c7afh),a		;6fc1   ; 0xC7AF
L_6FC4:
	ld (0c7bfh),a		;6fc4   ; guardado
	ld a,(0c7dfh)		;6fc7   ; el segundo
	add a,c			;6fca   ; + C
	cp 01fh		;6fcb   ; 31?
	jr c,L_6FD6		;6fcd   ; menos
	xor a			;6fcf   ; 0
	ld (0c7c0h),a		;6fd0   ; se quita
	ld (0c7afh),a		;6fd3   ; 0xC7AF
L_6FD6:
	ld (0c7dfh),a		;6fd6
	jr disparos_pinta		;6fd9
L_6FDB:
	call disparos_pinta		;6fdb
	ld a,001h		;6fde
	jp L_4FD6		;6fe0
disparos_pinta:		; Los sprites 12-17 fuera y los dos disparos de los enemigos (0xC7A0, 0xC7C0) en su sitio (0x6FA3) con su dibujo (+3) y su color (12, 15)
	ld a,0e0h		;6fe3   ; 0xE0
	ld (0d630h),a		;6fe5   ; fuera
	ld (0d634h),a		;6fe8   ; fuera
	ld (0d638h),a		;6feb   ; fuera
	ld (0d63ch),a		;6fee   ; fuera
	ld (0d640h),a		;6ff1   ; fuera
	ld (0d644h),a		;6ff4   ; fuera
	ld a,(0c7a0h)		;6ff7   ; el primero
	or a			;6ffa   ; existe?
	jr z,L_700C		;6ffb   ; no
	ld hl,(0c7beh)		;6ffd   ; su sitio
	call a_puntos		;7000   ; a puntos
	ex de,hl			;7003   ; DE
	ld c,00ch		;7004   ; color 12
	ld a,(0c7a3h)		;7006   ; su dibujo
	call sprite_pon_c		;7009   ; el sprite
L_700C:
	ld a,(0c7c0h)		;700c   ; el segundo
	or a			;700f   ; existe?
	ret z			;7010   ; no: vuelve
	ld hl,(0c7deh)		;7011   ; su sitio
	call a_puntos		;7014   ; a puntos
	ex de,hl			;7017   ; DE
	ld c,00fh		;7018   ; color 15
	ld a,(0c7c3h)		;701a   ; su dibujo
	jp sprite_pon_c		;701d   ; el sprite

; ----------------------------------------------------------------------
; DATOS dibujos_sprites: La tabla de los dibujos de sprites del combate
;   (palabras, 0x6EDA: cuantos y 4 bytes por sprite) y sus listas
;   0x7020..0x77ab  (1931 bytes)
DATA_dibujos_sprites:
	defw 07148h,0714dh,0716eh,0718fh,071b0h,071d1h,071f2h,07213h	; 7020
	defw 07234h,07255h,0725eh,07267h,0726ch,07271h,07271h,07271h	; 7030
	defw 07271h,07271h,0727eh,0728bh,07298h,0729dh,072a6h,072afh	; 7040
	defw 072c0h,072cdh,072e6h,072f7h,07318h,0732dh,07394h,0739dh	; 7050
	defw 073a6h,073afh,073b8h,073c1h,073cah,073d3h,073dch,073e5h	; 7060
	defw 073eeh,073f7h,07400h,07405h,0740ah,0740fh,07414h,07419h	; 7070
	defw 0741eh,0742bh,07438h,0743dh,07442h,07447h,0744ch,07451h	; 7080
	defw 07462h,0746bh,0747ch,07481h,07486h,0748bh,07490h,0749dh	; 7090
	defw 074aeh,074bbh,074c4h,074c9h,074ceh,074d3h,074e4h,074f1h	; 70a0
	defw 074fah,07503h,0750ch,07515h,0751eh,07527h,07530h,07539h	; 70b0
	defw 07542h,0754bh,07554h,0755dh,07566h,0756fh,07578h,07581h	; 70c0
	defw 075b7h,075c0h,075c9h,075d2h,075dbh,075e4h,075e9h,075f2h	; 70d0
	defw 075f7h,075fch,07601h,0760ah,0760fh,07614h,07619h,0761eh	; 70e0
	defw 07623h,07628h,07635h,0763eh,07647h,0765ch,07671h,07686h	; 70f0
	defw 0769bh,076b0h,076b9h,076cah,0758ah,07593h,0759ch,075a5h	; 7100
	defw 075aeh,07356h,0736bh,07356h,076d3h,076dch,076e5h,076eeh	; 7110
	defw 076f7h,07700h,07709h,07712h,0771bh,07724h,0772dh,07736h	; 7120
	defw 0773fh,07748h,07751h,0775ah,07763h,0776ch,07775h,0777eh	; 7130
	defw 07787h,07790h,07799h,077a2h,0f701h,000f8h,00801h,0f8f7h	; 7140
	defw 00104h,000f7h,0011ch,008f7h,00108h,0f8ffh,00114h,008ffh	; 7150
	defw 00118h,0f807h,0010ch,00007h,00120h,00807h,00110h,0f708h	; 7160
	defw 004f8h,0f701h,01c08h,0f701h,00818h,0ff01h,014f8h,0ff01h	; 7170
	defw 01818h,00701h,00cf8h,00701h,02008h,00701h,01018h,00801h	; 7180
	defw 0f8f7h,00104h,000f7h,0011ch,008f7h,00108h,0f807h,00114h	; 7190
	defw 00807h,00118h,0f817h,0010ch,00017h,00120h,00817h,00110h	; 71a0
	defw 0f708h,004f8h,0f701h,01c08h,0f701h,00818h,00701h,014f8h	; 71b0
	defw 00701h,01818h,01701h,00cf8h,01701h,02008h,01701h,01018h	; 71c0
	defw 00801h,0f0f0h,00400h,0f0f0h,04108h,000f0h,00404h,000f0h	; 71d0
	defw 0410ch,0f000h,00410h,0f000h,04118h,00000h,00414h,00000h	; 71e0
	defw 0411ch,0f008h,020f0h,0f004h,028f0h,0f041h,02400h,0f004h	; 71f0
	defw 02c00h,00041h,030f0h,00004h,038f0h,00041h,03400h,00004h	; 7200
	defw 03c00h,00841h,0f0f0h,00440h,0f0f0h,04148h,000f0h,00444h	; 7210
	defw 000f0h,0414ch,0f000h,00450h,0f000h,04158h,00000h,00454h	; 7220
	defw 00000h,0415ch,0f008h,060f0h,0f004h,068f0h,0f041h,06400h	; 7230
	defw 0f004h,06c00h,00041h,070f0h,00004h,078f0h,00041h,07400h	; 7240
	defw 00004h,07c00h,00241h,0f8f8h,00500h,0f8f8h,00104h,0f802h	; 7250
	defw 008f8h,0f801h,00cf8h,00144h,0f8f8h,00410h,0f801h,014f8h	; 7260
	defw 00304h,0f8f8h,00188h,0f8f8h,0088ch,0f8f8h,00690h,0f803h	; 7270
	defw 094f8h,0f801h,098f8h,0f808h,09cf8h,00306h,0f8f8h,001a0h	; 7280
	defw 0f8f8h,008a4h,0f8f8h,006a8h,00001h,020f8h,00203h,0f800h	; 7290
	defw 00308h,0f800h,00514h,00002h,020f8h,01003h,024f8h,00403h	; 72a0
	defw 0f800h,00308h,0f800h,00514h,0f810h,0030ch,0f810h,00518h	; 72b0
	defw 00003h,020f8h,01003h,024f8h,02003h,028f8h,00603h,0f800h	; 72c0
	defw 00308h,0f800h,00514h,0f810h,0030ch,0f810h,00518h,0f820h	; 72d0
	defw 00310h,0f820h,0051ch,00004h,024f8h,01003h,028f8h,02003h	; 72e0
	defw 020f8h,03003h,024f8h,00803h,0f800h,0030ch,0f800h,00518h	; 72f0
	defw 0f810h,00310h,0f810h,0051ch,0f820h,00308h,0f820h,00514h	; 7300
	defw 0f830h,0030ch,0f830h,00518h,00005h,028f8h,01003h,020f8h	; 7310
	defw 02003h,024f8h,03003h,028f8h,04003h,020f8h,00a03h,0f800h	; 7320
	defw 00310h,0f800h,0051ch,0f810h,00308h,0f810h,00514h,0f820h	; 7330
	defw 0030ch,0f820h,00518h,0f830h,00310h,0f830h,0051ch,0f840h	; 7340
	defw 00308h,0f840h,00514h,01005h,028f8h,02003h,020f8h,03003h	; 7350
	defw 024f8h,04003h,028f8h,05003h,020f8h,00a03h,0f810h,00310h	; 7360
	defw 0f810h,0051ch,0f820h,00308h,0f820h,00514h,0f830h,0030ch	; 7370
	defw 0f830h,00518h,0f840h,00310h,0f840h,0051ch,0f850h,00308h	; 7380
	defw 0f850h,00514h,0f802h,030f8h,0f805h,034f8h,00209h,0f8f8h	; 7390
	defw 00538h,0f8f8h,0093ch,0f802h,040f8h,0f805h,044f8h,00209h	; 73a0
	defw 0f8f8h,00548h,0f8f8h,0094ch,0f802h,050f8h,0f805h,054f8h	; 73b0
	defw 00209h,00000h,00000h,00000h,00000h,0f802h,0acf8h,0f801h	; 73c0
	defw 0b0f8h,00203h,0f8f8h,001b4h,0f8f8h,003b8h,0f802h,0bcf8h	; 73d0
	defw 0f801h,0c0f8h,00203h,0f8f8h,001c4h,0f8f8h,003c8h,0f802h	; 73e0
	defw 0ccf8h,0f801h,0d0f8h,00203h,00000h,00000h,00000h,00000h	; 73f0
	defw 0f801h,060f8h,00105h,0f8f8h,00164h,0f801h,068f8h,00101h	; 7400
	defw 0f8f8h,0046ch,0f801h,070f8h,00104h,0f8f8h,00474h,0e803h	; 7410
	defw 038f8h,0f803h,030f8h,0f803h,034f8h,00301h,0f8e8h,00544h	; 7420
	defw 0f8f8h,0053ch,0f8f8h,00140h,0f801h,048f8h,00100h,0f8f8h	; 7430
	defw 0054ch,0f801h,050f8h,00100h,0f8f8h,00054h,0f801h,058f8h	; 7440
	defw 00400h,0f8e8h,0053ch,0f0f8h,00530h,0f8f8h,00134h,000f8h	; 7450
	defw 00538h,0f802h,040f8h,0f805h,044f8h,00409h,0f8e8h,0053ch	; 7460
	defw 0f0f8h,00548h,0f8f8h,0014ch,000f8h,00550h,0f801h,054f8h	; 7470
	defw 00105h,0f8f8h,00558h,0f801h,05cf8h,00100h,0f8f8h,0005ch	; 7480
	defw 0e803h,038f8h,0f805h,030f0h,0f805h,03400h,00405h,0f8e8h	; 7490
	defw 00548h,0f0f8h,0053ch,0f8f8h,00144h,000f8h,00540h,0e803h	; 74a0
	defw 050f8h,0f805h,04cf0h,0f805h,05400h,00205h,0f0f8h,00558h	; 74b0
	defw 000f8h,0055ch,0f801h,05cf8h,00100h,0f8f8h,0005ch,0f801h	; 74c0
	defw 000f8h,00404h,0f0f0h,00404h,000f0h,00408h,0f000h,0040ch	; 74d0
	defw 00000h,00410h,0f003h,014f0h,0f004h,01800h,00004h,01cf8h	; 74e0
	defw 00204h,0f8f8h,00130h,0f8f8h,04434h,0f802h,038f8h,0f801h	; 74f0
	defw 03cf8h,00244h,0f8f8h,00140h,0f8f8h,04444h,0f802h,048f8h	; 7500
	defw 0f801h,04cf8h,00244h,0f8f8h,00150h,0f8f8h,04454h,0f802h	; 7510
	defw 058f8h,0f801h,05cf8h,00244h,0f8f8h,00330h,0f8f8h,00134h	; 7520
	defw 0f802h,038f8h,0f803h,03cf8h,00201h,0f8f8h,00340h,0f8f8h	; 7530
	defw 00144h,0f802h,048f8h,0f803h,04cf8h,00201h,0f8f8h,00350h	; 7540
	defw 0f8f8h,00154h,0f802h,058f8h,0f803h,05cf8h,00201h,0f8f8h	; 7550
	defw 002b4h,0f8f8h,041b8h,0f802h,0b4f8h,0f802h,0b8f8h,00241h	; 7560
	defw 0f8f8h,002bch,0f8f8h,041c0h,0f802h,0c4f8h,0f802h,0c8f8h	; 7570
	defw 00241h,0f8f8h,002cch,0f8f8h,041d0h,0f802h,0acf8h,0f804h	; 7580
	defw 0b0f8h,00241h,0f8f8h,004b4h,0f8f8h,041b8h,0f802h,0bcf8h	; 7590
	defw 0f804h,0c0f8h,00241h,0f8f8h,004c4h,0f8f8h,041c8h,0f802h	; 75a0
	defw 0ccf8h,0f804h,0d0f8h,00241h,0f8f8h,005ach,0f8f8h,009b0h	; 75b0
	defw 0f802h,0b4f8h,0f805h,0b8f8h,00209h,0f8f8h,005bch,0f8f8h	; 75c0
	defw 009c0h,0f802h,0c4f8h,0f805h,0c8f8h,00209h,0f8f8h,005cch	; 75d0
	defw 0f8f8h,009d0h,0f801h,0acf8h,00205h,0f8f8h,005b0h,0f8f8h	; 75e0
	defw 001b4h,0f801h,0b8f8h,00105h,0f8f8h,000b8h,0f801h,0bcf8h	; 75f0
	defw 00205h,0f8f8h,005c0h,0f8f8h,001c4h,0f801h,0c8f8h,00105h	; 7600
	defw 0f8f8h,005cch,0f801h,0d0f8h,00105h,0f8f8h,000d0h,0f801h	; 7610
	defw 0d0f8h,00100h,0f8f8h,001e8h,0f803h,0ecf0h,0f805h,0e8f8h	; 7620
	defw 0f801h,0f000h,00205h,0f0f8h,005ech,000f8h,005f0h,0f802h	; 7630
	defw 0f4f0h,0f805h,0f800h,00505h,0b8f8h,008e4h,0d8f8h,008d4h	; 7640
	defw 0f8f8h,008e0h,018f8h,008d8h,038f8h,008dch,0f805h,0d4b8h	; 7650
	defw 0f808h,0d8d8h,0f808h,0e4f8h,0f808h,0dc18h,0f808h,0e038h	; 7660
	defw 00508h,0b8f8h,008d8h,0d8f8h,008dch,0f8f8h,008d4h,018f8h	; 7670
	defw 008e0h,038f8h,008e4h,0f805h,0dcb8h,0f808h,0e0d8h,0f808h	; 7680
	defw 0d8f8h,0f808h,0e418h,0f808h,0d438h,00508h,0b8f8h,008e0h	; 7690
	defw 0d8f8h,008e4h,0f8f8h,008dch,018f8h,008d4h,038f8h,008d8h	; 76a0
	defw 0f802h,000f8h,0f801h,004f8h,00405h,0e8f8h,00508h,0f8f8h	; 76b0
	defw 0010ch,0f8f8h,00510h,008f8h,00514h,0f802h,018f8h,0f801h	; 76c0
	defw 01cf8h,00205h,0f8f8h,00130h,0f8f8h,00534h,0f802h,038f8h	; 76d0
	defw 0f801h,03cf8h,00205h,0f8f8h,00140h,0f8f8h,00544h,0f802h	; 76e0
	defw 048f8h,0f801h,04cf8h,00205h,0f8f8h,00550h,0f8f8h,00954h	; 76f0
	defw 0f802h,058f8h,0f805h,05cf8h,00209h,0f8f8h,00130h,0f8f8h	; 7700
	defw 04334h,0f802h,038f8h,0f801h,03cf8h,00245h,0f8f8h,00340h	; 7710
	defw 0f8f8h,04644h,0f802h,048f8h,0f805h,04cf8h,00249h,0f8f8h	; 7720
	defw 00350h,0f8f8h,04654h,0f802h,058f8h,0f803h,05cf8h,00246h	; 7730
	defw 0f8f8h,00130h,0f8f8h,04334h,0f802h,038f8h,0f801h,03cf8h	; 7740
	defw 00243h,0f8f8h,00140h,0f8f8h,04344h,0f802h,048f8h,0f801h	; 7750
	defw 04cf8h,00243h,0f8f8h,00350h,0f8f8h,04654h,0f802h,058f8h	; 7760
	defw 0f803h,05cf8h,00246h,0f8f8h,00130h,0f8f8h,00834h,0f802h	; 7770
	defw 038f8h,0f801h,03cf8h,00208h,0f8f8h,00140h,0f8f8h,00844h	; 7780
	defw 0f802h,048f8h,0f801h,04cf8h,00208h,0f8f8h,00850h,0f8f8h	; 7790
	defw 00654h,0f802h,058f8h,0f808h,05cf8h	; 77a0
	defb 006h	; 77aa

; ======================================================================
; CODIGO 0x77ab..0x77c5  (26 bytes)
; ======================================================================


L_77AB:
	call L_77CA		;77ab
	ret			;77ae
tocado_borra:		; 0x77BF, los disparos pintados (0x6FDB) y 0xC301-0xC304 a 0
	call L_77BF		;77af   ; 0x77BF
	call L_6FDB		;77b2   ; 0x6FDB
	ld hl,00000h		;77b5   ; 0
	ld (0c301h),hl		;77b8   ; 0xC301
	ld (0c303h),hl		;77bb   ; 0xC303
	ret			;77be   ; vuelve
L_77BF:
	xor a			;77bf
	ld (0c2feh),a		;77c0
	jr $+7		;77c3

; ----------------------------------------------------------------------
; DATOS sin_trazar_77C5: ld a,1; ld (0xC2FE): codigo que el trazado no alcanza
;   0x77c5..0x77ca  (5 bytes)
DATA_sin_trazar_77C5:
	defb 03eh,001h,032h,0feh,0c2h	; 77c5

; ======================================================================
; CODIGO 0x77ca..0x78a0  (214 bytes)
; ======================================================================


L_77CA:
	ld a,00ah		;77ca   ; A = cuadros que se espera (espera_n)
	call 005a6h		;77cc   ; -> motor espera_n_m
	ld l,066h		;77cf
	ld h,000h		;77d1
	ld a,006h		;77d3
	call L_6E99		;77d5
	call primero_acierta		;77d8
	call segundo_acierta		;77db
	ret			;77de
primero_acierta:		; Si existe el primer enemigo: sus +0E/+0F con +1D/+1E; las veces (4 el 0x12, si no de 0 a 3 al azar) de 0x785D y 0x78C8 sobre las partes con el bit 7
	ld a,(0c800h)		;77df   ; el primero
	and a			;77e2   ; existe?
	ret z			;77e3   ; no: vuelve
	ld hl,0c80eh		;77e4   ; +0E
	ld a,(0c81dh)		;77e7   ; +1D...
	or (hl)			;77ea   ; ...or +0E
	ld (hl),a			;77eb   ; guardado
	inc hl			;77ec   ; +0F
	ld a,(0c81eh)		;77ed   ; +1E...
	or (hl)			;77f0   ; ...or +0F
	ld (hl),a			;77f1   ; guardado
	ld a,(0c801h)		;77f2   ; el enemigo
	cp 012h		;77f5   ; 0x12?
	ld a,004h		;77f7   ; 4
	jr z,L_7800		;77f9   ; si
	call 09443h		;77fb   ; -> combate azar_c | al azar
	and 003h		;77fe   ; 0 a 3
L_7800:
	ld (0c2f1h),a		;7800
	ld b,010h		;7803
L_7805:
	push bc			;7805   ; se guarda
	call L_785D		;7806   ; 0x785D
	ld a,080h		;7809   ; el bit 7...
	and (hl)			;780b   ; ...de (HL)
	push hl			;780c   ; se guarda
	exx			;780d   ; los alternos
	pop hl			;780e   ; HL'
	exx			;780f   ; los normales
	ld hl,0c80eh		;7810   ; +0E
	ld ix,0c800h		;7813   ; el primero
	call nz,parte_acierta		;7817   ; con el: 0x78C8
	pop bc			;781a   ; BC
	djnz L_7805		;781b   ; quedan
	ret			;781d   ; vuelve
segundo_acierta:		; Lo mismo con el segundo enemigo (5 el 0x12)
	ld a,(0ca40h)		;781e   ; el segundo
	and a			;7821   ; existe?
	ret z			;7822   ; no: vuelve
	ld hl,0ca4eh		;7823   ; +0E
	ld a,(0ca5dh)		;7826   ; +1D...
	or (hl)			;7829   ; ...or +0E
	ld (hl),a			;782a   ; guardado
	inc hl			;782b   ; +0F
	ld a,(0ca5eh)		;782c   ; +1E...
	or (hl)			;782f   ; ...or +0F
	ld (hl),a			;7830   ; guardado
	ld a,(0ca41h)		;7831   ; el enemigo
	cp 012h		;7834   ; 0x12?
	ld a,005h		;7836   ; 5
	jr z,L_783F		;7838   ; si
	call 09443h		;783a   ; -> combate azar_c | al azar
	and 003h		;783d   ; 0 a 3
L_783F:
	ld (0c2f1h),a		;783f
	ld b,010h		;7842
L_7844:
	push bc			;7844   ; se guarda
	call L_7865		;7845   ; 0x7865
	ld a,080h		;7848   ; el bit 7...
	and (hl)			;784a   ; ...de (HL)
	push hl			;784b   ; se guarda
	exx			;784c   ; los alternos
	pop hl			;784d   ; HL'
	exx			;784e   ; los normales
	ld hl,0ca4eh		;784f   ; +0E
	ld ix,0ca40h		;7852   ; el segundo
	call nz,parte_acierta		;7856   ; con el: 0x78C8
	pop bc			;7859   ; BC
	djnz L_7844		;785a   ; quedan
	ret			;785c   ; vuelve
L_785D:
	call L_7878		;785d
	ld de,0c85ch		;7860
	jr parte_b		;7863
L_7865:
	call L_7878		;7865
	ld de,0ca9ch		;7868
parte_b:		; HL = DE + (16 - B) x 32: la parte 16 - B
	ld a,010h		;786b   ; 16...
	sub b			;786d   ; ...- B
	ld l,a			;786e   ; L
	ld h,000h		;786f   ; H = 0
	add hl,hl			;7871   ; x 32
	add hl,hl			;7872
	add hl,hl			;7873
	add hl,hl			;7874
	add hl,hl			;7875
	add hl,de			;7876   ; + DE
	ret			;7877   ; vuelve
L_7878:
	ld a,(0c2f1h)		;7878
	cp 005h		;787b
	jr c,nibble_tabla		;787d
	xor a			;787f
nibble_tabla:		; El nibble (B - 1) de la fila A de la tabla 0x78A0 (8 bytes por fila; impar: el alto)
	ld l,a			;7880   ; L = A
	ld h,000h		;7881   ; H = 0
	add hl,hl			;7883   ; x 8
	add hl,hl			;7884
	add hl,hl			;7885
	ld de,078a0h		;7886   ; la tabla
	add hl,de			;7889   ; la fila
	dec b			;788a   ; B - 1...
	srl b		;788b   ; .../ 2
	push af			;788d   ; el bit sobrante
	ld c,b			;788e   ; C
	ld b,000h		;788f   ; B = 0
	add hl,bc			;7891   ; el byte
	ld b,(hl)			;7892   ; B
	pop af			;7893   ; el bit
	ld a,b			;7894   ; A = el byte
	jr nc,L_789B		;7895   ; par
	rra			;7897   ; el alto...
	rra			;7898
	rra			;7899
	rra			;789a   ; ...al bajo
L_789B:
	and 00fh		;789b
	inc a			;789d
	ld b,a			;789e
	ret			;789f

; ----------------------------------------------------------------------
; DATOS nibbles_78a0: 5 filas de 8 bytes (0x7880: un nibble por entrada)
;   0x78a0..0x78c8  (40 bytes)
DATA_nibbles_78a0:
	defb 070h,01eh,0c2h,0a4h,083h,0f9h,0b5h,0d6h	; 78a0  p.......
	defb 0f2h,0c7h,030h,0d6h,0b1h,085h,0aeh,049h	; 78a8  ..0....I
	defb 0b4h,0d2h,0a0h,0c3h,0e5h,091h,07fh,086h	; 78b0  ........
	defb 093h,05eh,0bfh,06ch,07ah,002h,048h,01dh	; 78b8  .^.lz.H.
	defb 093h,05eh,0bfh,06ch,07ah,002h,048h,01dh	; 78c0  .^.lz.H.

; ======================================================================
; CODIGO 0x78c8..0x7cfa  (1074 bytes)
; ======================================================================


parte_acierta:		; La parte (HL'): 0xC2FA = su tipo - 1; si no tiene el bit 3, 0x7A51 en las banderas; el sonido 0xA8 (0x7B si 0xC2FA); el punto (0x7953) y lo que pinta (0x7AB3, 0x7A5C o 4 dibujos)
	exx			;78c8   ; los alternos
	ld a,(hl)			;78c9   ; el byte
	exx			;78ca   ; los normales
	and 007h		;78cb   ; bits 0-2
	dec a			;78cd   ; - 1
	ld (0c2fah),a		;78ce   ; 0xC2FA
	push bc			;78d1   ; se guardan
	push hl			;78d2
	exx			;78d3   ; los alternos
	push hl			;78d4   ; HL'
	exx			;78d5   ; los normales
	pop hl			;78d6   ; HL = HL'
	bit 3,(hl)		;78d7   ; bit 3?
	pop hl			;78d9   ; HL
	jr nz,L_78E5		;78da   ; si
	call L_7A51		;78dc   ; 0x7A51
	or (hl)			;78df   ; or (HL)
	ld (hl),a			;78e0   ; guardado
	inc hl			;78e1   ; siguiente
	ld a,c			;78e2   ; C
	or (hl)			;78e3   ; or (HL)
	ld (hl),a			;78e4
L_78E5:
	push ix		;78e5   ; se guarda
	ld a,(0c2fah)		;78e7   ; 0xC2FA
	or a			;78ea   ; 0?
	ld a,07bh		;78eb   ; 0x7B
	jr nz,L_78F1		;78ed   ; no
	ld a,0a8h		;78ef   ; 0xA8
L_78F1:
	call 00257h		;78f1   ; -> motor L_0257 | el sonido
	pop ix		;78f4   ; IX
	pop bc			;78f6   ; BC
	ld a,011h		;78f7   ; 17...
	sub b			;78f9   ; ...- B
	ld b,a			;78fa   ; B
	push bc			;78fb   ; se guarda
	call punto_acierta		;78fc   ; el punto
	pop bc			;78ff   ; BC
	ret c			;7900   ; acarreo: vuelve
	ld a,b			;7901   ; B
	call punto_en_parte		;7902   ; 0x7AB3
	jp c,L_7A34		;7905   ; acarreo
	call a_puntos		;7908   ; a puntos
	ex de,hl			;790b   ; DE
	ld a,(0c2fah)		;790c   ; 0xC2FA
	or a			;790f   ; 0?
	jp z,efecto_7a5c		;7910   ; si
	ld b,004h		;7913   ; 4
L_7915:
	push de			;7915   ; se guardan
	push bc			;7916
	ld a,b			;7917   ; B
	cp 003h		;7918   ; 3?
	ld a,001h		;791a   ; 1
	jr nz,L_7920		;791c   ; no
	ld a,081h		;791e   ; 0x81
L_7920:
	ld (0c2a8h),a		;7920   ; 0xC2A8
	ld a,00dh		;7923   ; 13...
	sub b			;7925   ; ...- B
	ld c,004h		;7926   ; C = 4
	call sprite_pon_c		;7928   ; el sprite
	call cuadro_combate		;792b   ; un cuadro
	ld a,001h		;792e   ; 1
	call L_4FD6		;7930   ; 0x4FD6
	call cuadro_combate		;7933   ; un cuadro
	call cuadro_combate		;7936   ; un cuadro
	call cuadro_combate		;7939   ; un cuadro
	ld a,0e0h		;793c   ; 0xE0
	ld (0d610h),a		;793e   ; fuera
	ld (0d614h),a		;7941   ; fuera
	pop bc			;7944   ; BC
	pop de			;7945   ; DE
	djnz L_7915		;7946   ; quedan
	ld a,0e0h		;7948   ; 0xE0
	ld (0d610h),a		;794a
	ld (0d614h),a		;794d
	jp cuadro_combate		;7950
punto_acierta:		; El punto donde da: 0x798E (acarreo: 0x798B); sin 0xC2FE, 0x4B9D con B; si no, el punto 0xC2FF recortado al enemigo (0x797F) y 0x4C78
	call tocado_mira		;7953   ; 0x798E
	jp c,L_798B		;7956   ; acarreo
	ld a,(0c2feh)		;7959   ; 0xC2FE
	or a			;795c   ; 0?
	ld a,b			;795d   ; B
	jp z,L_4B9D		;795e   ; si: 0x4B9D
	ld de,(0c2ffh)		;7961   ; el punto
L_7965:
	ld a,e			;7965   ; la x
	ld h,(ix+006h)		;7966   ; +6
	ld l,(ix+008h)		;7969   ; +8
	call L_797F		;796c   ; recortada
	ld e,a			;796f   ; E
	ld a,d			;7970   ; la y
	ld h,(ix+007h)		;7971   ; +7
	ld l,(ix+009h)		;7974   ; +9
	call L_797F		;7977   ; recortada
	ld d,a			;797a   ; D
	ld a,b			;797b   ; B
	jp L_4C78		;797c   ; 0x4C78
L_797F:
	sub h			;797f
	jr nc,hasta_2l		;7980
	xor a			;7982
hasta_2l:		; A como mucho 2 L - 1
	or a			;7983   ; sin acarreo
	rl l		;7984   ; L x 2
	dec l			;7986   ; - 1
	cp l			;7987   ; A menor?
	ret c			;7988   ; si: vuelve
	ld a,l			;7989   ; L
	ret			;798a   ; vuelve
L_798B:
	jp L_7965		;798b
tocado_mira:		; 0x7996 guardando BC y HL
	push bc			;798e   ; se guardan
	push hl			;798f
	call tocado_ya		;7990   ; 0x7996
	pop hl			;7993   ; se recuperan
	pop bc			;7994
	ret			;7995   ; vuelve
tocado_ya:		; El enemigo IX (1 el primero, 2 el segundo) contra lo apuntado en 0xC301/0xC303 (0x79BC, 0x79DE); acarreo si coincide alguno
	push ix		;7996   ; IX...
	pop hl			;7998   ; ...a HL
	ld a,0c8h		;7999   ; 0xC8
	cp h			;799b   ; el primero?
	ld a,001h		;799c   ; 1
	jr z,L_79A1		;799e   ; si
	inc a			;79a0   ; 2
L_79A1:
	ld c,a			;79a1   ; C
	exx			;79a2   ; los alternos
	ld b,000h		;79a3   ; B' = 0
	exx			;79a5   ; los normales
	ld hl,0c301h		;79a6   ; 0xC301
	cp (hl)			;79a9   ; este?
	call z,tocado_1		;79aa   ; si: 0x79BC
	ld a,c			;79ad   ; C
	ld hl,0c303h		;79ae   ; 0xC303
	cp (hl)			;79b1   ; este?
	call z,tocado_2		;79b2   ; si: 0x79DE
	exx			;79b5   ; los alternos
	ld a,b			;79b6   ; B'
	exx			;79b7   ; los normales
	or a			;79b8   ; 0?
	ret z			;79b9   ; si: vuelve
	scf			;79ba   ; acarreo
	ret			;79bb   ; vuelve
tocado_1:		; Si la parte (0xC302) es B: 0x7A00, 0xC301/0xC302 a 0, B' + 1 y DE = el sitio del disparo 0xC7BE
	inc hl			;79bc   ; la parte
	ld a,b			;79bd   ; B
	cp (hl)			;79be   ; esa?
	ret nz			;79bf   ; no: vuelve
	ld a,(0c7b0h)		;79c0   ; 0xC7B0
	cp 00fh		;79c3   ; 0x0F?
	push af			;79c5   ; se guarda
	exx			;79c6   ; los alternos
	push bc			;79c7   ; se guarda
	exx			;79c8   ; los normales
	call pinta_sin_1		;79c9   ; 0x7A00
	exx			;79cc   ; los alternos
	pop bc			;79cd   ; se recupera
	exx			;79ce   ; los normales
	ld hl,00000h		;79cf   ; 0
	ld (0c301h),hl		;79d2   ; 0xC301
	pop af			;79d5   ; A
	exx			;79d6   ; los alternos
	inc b			;79d7   ; B' + 1
	exx			;79d8   ; los normales
	ld de,(0c7beh)		;79d9   ; el sitio
	ret			;79dd
tocado_2:		; Lo mismo con 0xC303/0xC304 y el disparo 0xC7DE
	inc hl			;79de   ; la parte
	ld a,b			;79df   ; B
	cp (hl)			;79e0   ; esa?
	ret nz			;79e1   ; no: vuelve
	ld a,(0c7d0h)		;79e2   ; 0xC7D0
	cp 00fh		;79e5   ; 0x0F?
	push af			;79e7   ; se guarda
	exx			;79e8   ; los alternos
	push bc			;79e9   ; se guarda
	exx			;79ea   ; los normales
	call pinta_sin_2		;79eb   ; 0x7A13
	exx			;79ee   ; los alternos
	pop bc			;79ef   ; se recupera
	exx			;79f0   ; los normales
	ld hl,00000h		;79f1   ; 0
	ld (0c303h),hl		;79f4   ; 0xC303
	pop af			;79f7   ; A
	exx			;79f8   ; los alternos
	inc b			;79f9   ; B' + 1
	exx			;79fa   ; los normales
	ld de,(0c7deh)		;79fb   ; el sitio
	ret			;79ff
pinta_sin_1:		; Si hay segundo apuntado: 0xC7C0 = 1 mientras se pintan (0x7A26)
	ld a,(0c303h)		;7a00   ; 0xC303
	or a			;7a03   ; 0?
	jr z,pinta_6fdb		;7a04   ; si: se pintan
	ld a,001h		;7a06   ; 1
	ld (0c7c0h),a		;7a08   ; 0xC7C0
	call pinta_6fdb		;7a0b   ; se pintan
	xor a			;7a0e   ; 0
	ld (0c7c0h),a		;7a0f   ; 0xC7C0
	ret			;7a12   ; vuelve
pinta_sin_2:		; Si hay primero apuntado: 0xC7A0 = 1 mientras se pintan
	ld a,(0c301h)		;7a13   ; 0xC301
	or a			;7a16   ; 0?
	jr z,pinta_6fdb		;7a17   ; si: se pintan
	ld a,001h		;7a19   ; 1
	ld (0c7a0h),a		;7a1b   ; 0xC7A0
	call pinta_6fdb		;7a1e   ; se pintan
	xor a			;7a21   ; 0
	ld (0c7a0h),a		;7a22   ; 0xC7A0
	ret			;7a25   ; vuelve
pinta_6fdb:		; 0x6FDB guardando BC, IX e IY
	push bc			;7a26   ; se guardan
	push ix		;7a27
	push iy		;7a29
	call L_6FDB		;7a2b   ; 0x6FDB
	pop iy		;7a2e   ; se recuperan
	pop ix		;7a30
	pop bc			;7a32
	ret			;7a33   ; vuelve
L_7A34:
	ld b,004h		;7a34
cuatro_dibujos:		; 0xC2A8 = 0x81 en el tercero, 1 en los demas
	push bc			;7a36   ; se guarda
	ld a,b			;7a37   ; B
	cp 003h		;7a38   ; 3?
	ld a,001h		;7a3a   ; 1
	jr nz,L_7A40		;7a3c   ; no
	ld a,081h		;7a3e   ; 0x81
L_7A40:
	ld (0c2a8h),a		;7a40
	call cuadro_combate		;7a43
	ld a,004h		;7a46   ; A = cuadros que se espera (espera_n)
	call 005a6h		;7a48   ; -> motor espera_n_m
	pop bc			;7a4b
	djnz cuatro_dibujos		;7a4c
	jp cuadro_combate		;7a4e
L_7A51:
	ld c,080h		;7a51
	xor a			;7a53
	dec b			;7a54
	ret z			;7a55
L_7A56:
	srl c		;7a56
	rra			;7a58
	djnz L_7A56		;7a59
	ret			;7a5b
efecto_7a5c:		; 0x6E99 con 8 en (0, 0x5E) y 3 dibujos (0x47 - B) con 4 cuadros cada uno
	push de			;7a5c   ; se guarda
	ld l,05eh		;7a5d   ; L = 0x5E
	ld h,000h		;7a5f   ; H = 0
	ld a,008h		;7a61   ; 8
	call L_6E99		;7a63   ; 0x6E99
	pop de			;7a66   ; DE
	ld b,003h		;7a67   ; 3
L_7A69:
	push bc			;7a69   ; se guardan
	push de			;7a6a
	ld c,000h		;7a6b   ; C = 0
	ld a,047h		;7a6d   ; 0x47...
	sub b			;7a6f   ; ...- B
	call sprite_pon_c		;7a70   ; el sprite
	ld a,001h		;7a73   ; 1
	call L_4FD6		;7a75   ; 0x4FD6
	call cuadro_combate		;7a78   ; un cuadro
	call cuadro_combate		;7a7b   ; un cuadro
	call cuadro_combate		;7a7e   ; un cuadro
	call cuadro_combate		;7a81   ; un cuadro
	ld a,0e0h		;7a84   ; 0xE0
	ld (0d600h),a		;7a86   ; fuera
	ld (0d604h),a		;7a89   ; fuera
	ld (0d608h),a		;7a8c   ; fuera
	ld (0d60ch),a		;7a8f   ; fuera
	pop de			;7a92   ; DE
	pop bc			;7a93
	djnz L_7A69		;7a94
	ld a,0e0h		;7a96
	ld (0d600h),a		;7a98
	ld (0d604h),a		;7a9b
	ld (0d608h),a		;7a9e
	ld (0d60ch),a		;7aa1
	ld a,001h		;7aa4
	call L_4FD6		;7aa6
	ld l,066h		;7aa9
	ld h,000h		;7aab
	ld a,006h		;7aad
	call L_6E99		;7aaf
	ret			;7ab2
punto_en_parte:		; Si la parte B se dibuja (0x492D: 2, o con +0D): el punto HL relativo al enemigo / 2 a una casilla de su rejilla (fila x ancho + columna, 0x491B)
	ld b,a			;7ab3   ; B
	push hl			;7ab4   ; se guardan
	push bc			;7ab5
	call L_492D		;7ab6   ; 0x492D
	pop bc			;7ab9   ; se recuperan
	pop hl			;7aba
	cp 002h		;7abb   ; 2?
	jr z,L_7AC4		;7abd   ; si
	and (ix+00dh)		;7abf   ; con +0D
	jr z,L_7AF4		;7ac2   ; 0: no
L_7AC4:
	push hl			;7ac4   ; se guardan
	push bc			;7ac5
	ld a,h			;7ac6   ; H...
	sub (ix+007h)		;7ac7   ; ...- +7...
	srl a		;7aca   ; .../ 2
	ld h,a			;7acc   ; H
	ld a,l			;7acd   ; L...
	sub (ix+006h)		;7ace   ; ...- +6...
	srl a		;7ad1   ; .../ 2
	ld l,a			;7ad3   ; L
	ld a,h			;7ad4   ; H
	push af			;7ad5   ; se guarda
	ld h,(ix+009h)		;7ad6   ; el ancho
	call 00a3ah		;7ad9   ; -> motor multiplica | x
	pop af			;7adc   ; + la columna
	call 009f5h		;7add   ; -> motor suma_a_hl_m
	push hl			;7ae0   ; 0x491B
	call L_491B		;7ae1
	pop de			;7ae4
	pop bc			;7ae5
	add hl,de			;7ae6
	ld a,(hl)			;7ae7
	and a			;7ae8
	jr z,L_7AF2		;7ae9
	cp b			;7aeb
	jr z,L_7AF2		;7aec
	call L_7AF6		;7aee
	ccf			;7af1
L_7AF2:
	pop hl			;7af2
	ret			;7af3
L_7AF4:
	and a			;7af4
	ret			;7af5
L_7AF6:
	cp 009h		;7af6
	ld b,(ix+00eh)		;7af8
	jr c,L_7B02		;7afb
	ld b,(ix+00fh)		;7afd
	sub 008h		;7b00
L_7B02:
	ld c,a			;7b02
	ld a,b			;7b03
	ld b,c			;7b04
	rlca			;7b05
L_7B06:
	rrca			;7b06
	djnz L_7B06		;7b07
	rra			;7b09
	ret			;7b0a
parte_bit7_quita:		; Si el primer enemigo no vuelve (0xA5C9) y tiene el bit 7 de su +1C: se quita y 0x7B46 en su sitio
	ld ix,0c800h		;7b0b   ; el primero
	call 0a5c9h		;7b0f   ; -> combate enemigo_5c9 | vuelve?
	jr c,segundo_bit7_quita		;7b12   ; si
	ld hl,0c81ch		;7b14   ; +1C
	bit 7,(hl)		;7b17   ; bit 7?
	jr z,segundo_bit7_quita		;7b19   ; no
	res 7,(hl)		;7b1b   ; se quita
	ld ix,0c800h		;7b1d   ; el primero
	ld hl,(0c802h)		;7b21   ; su sitio
	ld de,(0c808h)		;7b24   ; su tamano
	call efecto_7b46		;7b28   ; 0x7B46
segundo_bit7_quita:		; Lo mismo que 0x7B0B con el segundo enemigo
	ld ix,0ca40h		;7b2b   ; el segundo
	call 0a5c9h		;7b2f   ; -> combate enemigo_5c9 | vuelve?
	ret c			;7b32   ; si: vuelve
	ld hl,0ca5ch		;7b33   ; +1C
	bit 7,(hl)		;7b36   ; bit 7?
	ret z			;7b38   ; no: vuelve
	res 7,(hl)		;7b39   ; se quita
	ld ix,0ca40h		;7b3b   ; el segundo
	ld hl,(0ca42h)		;7b3f   ; su sitio
	ld de,(0ca48h)		;7b42   ; su tamano
efecto_7b46:		; 0x7CC9, 0x6E99 con 0x20 en (0, 0x6C) y el sprite en la esquina de abajo (HL + DE - 1) a 0x7B81
	call caida_partes		;7b46   ; 0x7CC9
	push hl			;7b49   ; se guardan
	push de			;7b4a
	ld l,06ch		;7b4b   ; L = 0x6C
	ld h,000h		;7b4d   ; H = 0
	ld a,020h		;7b4f   ; 0x20
	call L_6E99		;7b51   ; 0x6E99
	pop de			;7b54   ; se recuperan
	pop hl			;7b55
	ld a,l			;7b56   ; L...
	add a,e			;7b57   ; ...+ E
	ld l,a			;7b58   ; L
	dec l			;7b59   ; - 1
	ld a,h			;7b5a   ; H...
	add a,d			;7b5b   ; ...+ D
	ld h,a			;7b5c   ; H
	dec h			;7b5d   ; - 1
	call a_puntos		;7b5e   ; a puntos
	ex de,hl			;7b61   ; DE
	jr trozos_caen		;7b62   ; 0x7B81
sprites_0_7_fuera:		; Los sprites 0-7 fuera y un cuadro
	ld a,0e0h		;7b64   ; 0xE0
	ld (0d600h),a		;7b66   ; fuera
	ld (0d604h),a		;7b69   ; fuera
	ld (0d608h),a		;7b6c   ; fuera
	ld (0d60ch),a		;7b6f   ; fuera
	ld (0d610h),a		;7b72   ; fuera
	ld (0d614h),a		;7b75   ; fuera
	ld (0d618h),a		;7b78   ; fuera
	ld (0d61ch),a		;7b7b   ; fuera
	jp cuadro_combate		;7b7e   ; un cuadro
trozos_caen:		; La lista de trozos del enemigo (0x7BFA) y A = el menor de 2 y B - 1
	call trozos_lista		;7b81   ; la lista
	ld a,002h		;7b84   ; 2
	cp b			;7b86   ; contra B
	jr c,L_7B8B		;7b87   ; menor
	ld a,b			;7b89   ; B...
	dec a			;7b8a   ; ...- 1
L_7B8B:
	ld (0c2d5h),a		;7b8b
trozos_paso:		; Si quedan trozos (0x7C15; si no, 0x7C44): cada uno de los B (3 bytes: cuenta, x, y) avanza y se pinta mientras su cuenta sea menor de 4; 4 cuadros
	call L_7C15		;7b8e   ; quedan?
	jp c,trozos_acaba		;7b91   ; no: acaba
	push hl			;7b94   ; se guardan
	push de			;7b95
	push bc			;7b96
	xor a			;7b97   ; 0
	ld (0c2d4h),a		;7b98   ; 0xC2D4
	ld c,000h		;7b9b   ; C = 0
L_7B9D:
	push bc			;7b9d   ; se guarda
	ld a,(hl)			;7b9e   ; la cuenta
	push de			;7b9f   ; se guardan
	push hl			;7ba0
	cp 004h		;7ba1   ; 4 o mas?
	jr nc,L_7BDA		;7ba3   ; si: se salta
	ld a,(0c2d5h)		;7ba5   ; 0xC2D5
	cp c			;7ba8   ; este?
	ld a,001h		;7ba9   ; 1
	jr nz,L_7BAF		;7bab   ; no
	ld a,081h		;7bad   ; 0x81
L_7BAF:
	ld (0c2a8h),a		;7baf   ; 0xC2A8
	dec b			;7bb2   ; el ultimo?
	call z,trozo_primero		;7bb3   ; si: 0x7C30
	ld a,(hl)			;7bb6   ; la cuenta
	inc hl			;7bb7   ; siguiente
	ld c,(hl)			;7bb8   ; C = x
	inc hl			;7bb9   ; siguiente
	ld b,(hl)			;7bba   ; B = y
	push af			;7bbb   ; se guarda
	ld a,d			;7bbc   ; D...
	add a,b			;7bbd   ; ...+ y
	ld d,a			;7bbe   ; D
	ld a,e			;7bbf   ; E...
	add a,c			;7bc0   ; ...+ x
	ld e,a			;7bc1   ; E
	pop af			;7bc2   ; A
	ld b,a			;7bc3   ; B
	ld a,004h		;7bc4   ; 4...
	sub b			;7bc6   ; ...- la cuenta
	ld b,a			;7bc7
	ld hl,0c2d4h		;7bc8
	ld a,(hl)			;7bcb
	inc (hl)			;7bcc
	cp 002h		;7bcd
	jr nc,L_7BDA		;7bcf
	and a			;7bd1
	ld c,a			;7bd2
	jr z,L_7BD7		;7bd3
	ld c,012h		;7bd5
L_7BD7:
	call L_7C74		;7bd7
L_7BDA:
	pop hl			;7bda   ; se recuperan
	pop de			;7bdb
	inc (hl)			;7bdc   ; la cuenta + 1
	inc hl			;7bdd   ; el siguiente...
	inc hl			;7bde
	inc hl			;7bdf
	pop bc			;7be0   ; BC
	inc c			;7be1   ; + 1
	djnz L_7B9D		;7be2   ; quedan
	call cuadro_combate		;7be4   ; un cuadro
	ld a,001h		;7be7   ; 1
	call L_4FD6		;7be9   ; 0x4FD6
	call cuadro_combate		;7bec   ; un cuadro
	call cuadro_combate		;7bef   ; un cuadro
	call cuadro_combate		;7bf2   ; un cuadro
	pop bc			;7bf5   ; se recuperan
	pop de			;7bf6
	pop hl			;7bf7
	jr trozos_paso		;7bf8
trozos_lista:		; B = cuantos trozos tiene el enemigo (0x4938, 0x7D03) y sus 3 x B bytes a 0xC2D6 (HL)
	push de			;7bfa   ; se guarda
	call L_4938		;7bfb   ; 0x4938
	call L_7D03		;7bfe   ; 0x7D03
	ld b,(hl)			;7c01   ; cuantos
	push bc			;7c02   ; se guarda
	inc hl			;7c03   ; siguiente
	ld a,b			;7c04   ; B...
	add a,a			;7c05   ; ...x 3
	add a,b			;7c06
	ld c,a			;7c07   ; C
	ld b,000h		;7c08   ; B = 0
	ld de,0c2d6h		;7c0a   ; a 0xC2D6
	ldir		;7c0d   ; copia
	pop bc			;7c0f   ; BC
	ld hl,0c2d6h		;7c10   ; la lista
	pop de			;7c13   ; DE
	ret			;7c14   ; vuelve
L_7C15:
	push hl			;7c15
	push de			;7c16
	push bc			;7c17
trozos_quedan:		; Sin acarreo si alguno de los B trozos sigue (bit 7 o cuenta menor de 4); acarreo si ninguno
	ld a,(hl)			;7c18   ; la cuenta
	bit 7,a		;7c19   ; bit 7?
	jr nz,L_7C2B		;7c1b   ; si: sigue
	cp 004h		;7c1d   ; 4?
	jr c,L_7C2B		;7c1f   ; menos: sigue
	inc hl			;7c21   ; el siguiente...
	inc hl			;7c22
	inc hl			;7c23
	djnz trozos_quedan		;7c24   ; quedan
	pop bc			;7c26   ; se recuperan
	pop de			;7c27
	pop hl			;7c28
	scf			;7c29   ; acarreo
	ret			;7c2a   ; vuelve
L_7C2B:
	pop bc			;7c2b
	pop de			;7c2c
	pop hl			;7c2d
	and a			;7c2e
	ret			;7c2f
trozo_primero:		; Si la cuenta es 0: 0xC2A8 = 0x81 y 0x5A72
	ld a,(hl)			;7c30   ; la cuenta
	and a			;7c31   ; 0?
	ret nz			;7c32   ; no: vuelve
	ld a,081h		;7c33   ; 0x81
	ld (0c2a8h),a		;7c35   ; 0xC2A8
	push de			;7c38   ; se guardan
	push hl			;7c39
	push ix		;7c3a
	call L_5A72		;7c3c   ; 0x5A72
	pop ix		;7c3f   ; se recuperan
	pop hl			;7c41
	pop de			;7c42
	ret			;7c43   ; vuelve
trozos_acaba:		; Los sprites 0-7 y 18-25 fuera; con 0xC7FF, 0x6770, 0xC7FD = 16 y 0x67C2
	ld a,0e0h		;7c44   ; 0xE0
	ld b,008h		;7c46   ; 8
	ld hl,0d600h		;7c48   ; desde el 0
	call b_sprites_y		;7c4b   ; fuera
	ld b,008h		;7c4e   ; 8
	ld hl,0d648h		;7c50   ; desde el 18
	call b_sprites_y		;7c53   ; fuera
	ld a,(0c7ffh)		;7c56   ; 0xC7FF
	or a			;7c59   ; 0?
	jr z,L_7C67		;7c5a   ; si
	call efecto_6770		;7c5c   ; 0x6770
	ld a,010h		;7c5f   ; 16
	ld (0c7fdh),a		;7c61   ; 0xC7FD
	call L_67C2		;7c64   ; 0x67C2
L_7C67:
	ld a,001h		;7c67
	jp L_4FD6		;7c69
b_sprites_y:		; B sprites desde HL con la y = A
	ld (hl),a			;7c6c   ; la y
	inc hl			;7c6d   ; el siguiente...
	inc hl			;7c6e
	inc hl			;7c6f
	inc hl			;7c70
	djnz b_sprites_y		;7c71   ; quedan
	ret			;7c73   ; vuelve
L_7C74:
	jr un_paso		;7c74
L_7C76:
	ld b,004h		;7c76
	ld c,000h		;7c78
cuatro_pasos:		; B pasos: en el 3, el sonido 0x7F (los dos acabados) o 0x7B; el sprite 9 - B y 4 cuadros
	push bc			;7c7a   ; se guardan
	push de			;7c7b
	ld a,b			;7c7c   ; B
	cp 003h		;7c7d   ; 3?
	jr nz,L_7C8D		;7c7f   ; no
	call enemigos_acabados		;7c81   ; acabados?
	ld a,07fh		;7c84   ; 0x7F
	jr c,L_7C8A		;7c86   ; si
	ld a,07bh		;7c88   ; 0x7B
L_7C8A:
	call 00257h		;7c8a   ; -> motor L_0257
L_7C8D:
	ld a,009h		;7c8d   ; 9...
	sub b			;7c8f   ; ...- B
	call sprite_pon_c		;7c90   ; el sprite
	call cuadro_combate		;7c93   ; un cuadro
	ld a,001h		;7c96   ; 1
	call L_4FD6		;7c98   ; 0x4FD6
	call cuadro_combate		;7c9b   ; un cuadro
	call cuadro_combate		;7c9e   ; un cuadro
	call cuadro_combate		;7ca1   ; un cuadro
	pop de			;7ca4   ; se recuperan
	pop bc			;7ca5
	djnz cuatro_pasos		;7ca6   ; quedan
	ret			;7ca8   ; vuelve
un_paso:		; Un paso: en el 3 el sonido 0x7F o 0x7B; el sprite 9 - B
	push bc			;7ca9   ; se guardan
	push de			;7caa
	ld a,b			;7cab   ; B
	cp 003h		;7cac   ; 3?
	jr nz,L_7CC0		;7cae   ; no
	push ix		;7cb0   ; se guarda
	call enemigos_acabados		;7cb2   ; acabados?
	pop ix		;7cb5   ; IX
	ld a,07fh		;7cb7   ; 0x7F
	jr c,L_7CBD		;7cb9   ; si
	ld a,07bh		;7cbb   ; 0x7B
L_7CBD:
	call 00257h		;7cbd   ; -> motor L_0257
L_7CC0:
	ld a,009h		;7cc0   ; 9...
	sub b			;7cc2   ; ...- B
	call sprite_pon_c		;7cc3   ; el sprite
	pop de			;7cc6   ; se recuperan
	pop bc			;7cc7
	ret			;7cc8   ; vuelve
caida_partes:		; Si el enemigo esta en la lista 0x7CFA (3), +0E/+0F con los bits que le tocan (0x7CEC)
	push hl			;7cc9   ; se guardan
	push de			;7cca
	push bc			;7ccb
	ld a,(ix+001h)		;7ccc   ; el enemigo
	ld hl,07cfah		;7ccf   ; la lista
	ld bc,00003h		;7cd2   ; 3
	cpir		;7cd5   ; busca
	call bits_de_lista		;7cd7   ; sus bits
	ld a,(ix+00eh)		;7cda   ; +0E...
	or d			;7cdd   ; ...con D
	ld (ix+00eh),a		;7cde   ; guardado
	ld a,(ix+00fh)		;7ce1   ; +0F...
	or e			;7ce4   ; ...con E
	ld (ix+00fh),a		;7ce5   ; guardado
	pop bc			;7ce8   ; se recuperan
	pop de			;7ce9
	pop hl			;7cea
	ret			;7ceb
bits_de_lista:		; DE = 0xFFFF si no estaba; si estaba, D = el byte 3 mas alla y E el 7 mas alla
	ld de,0ffffh		;7cec   ; todos
	ret nz			;7cef   ; no estaba: vuelve
	dec hl			;7cf0   ; atras
	ld bc,00003h		;7cf1   ; 3...
	add hl,bc			;7cf4   ; ...mas alla
	ld d,(hl)			;7cf5   ; D
	inc bc			;7cf6   ; 4...
	add hl,bc			;7cf7   ; ...mas alla
	ld e,(hl)			;7cf8   ; E
	ret			;7cf9   ; vuelve

; ----------------------------------------------------------------------
; DATOS lista_7cfa: Los enemigos 0x12, 0x42, 0x43 y sus bits (0x7CC9)
;   0x7cfa..0x7d03  (9 bytes)
DATA_lista_7cfa:
	defb 012h,042h,043h,0ffh,0efh,0efh,0efh,0ffh,0ffh	; 7cfa  .BC......

; ======================================================================
; CODIGO 0x7d03..0x7d1b  (24 bytes)
; ======================================================================


L_7D03:
	cp 011h		;7d03
	jr c,numero_2		;7d05
	xor a			;7d07
numero_2:		; Con 2: al azar 2 o 0x0E
	cp 002h		;7d08   ; 2?
	jr nz,L_7D15		;7d0a   ; no
	ld a,r		;7d0c   ; el registro R
	rra			;7d0e   ; un bit
	ld a,002h		;7d0f   ; 2
	jr c,L_7D15		;7d11   ; acarreo: 2
	ld a,00eh		;7d13   ; 0x0E
L_7D15:
	ld hl,07d1bh		;7d15   ; HL = la tabla de palabras (palabra_de_tabla)
	jp 00a10h		;7d18   ; -> motor palabra_de_tabla_m

; ----------------------------------------------------------------------
; DATOS tabla_7d1b: La tabla de palabras de 0x7D15 y sus listas
;   0x7d1b..0x7e35  (282 bytes)
DATA_tabla_7d1b:
	defw 07d3dh,07d44h,07d4eh,07d5bh,07d68h,07d75h,07d88h,07d98h	; 7d1b
	defw 07da5h,07db2h,07dc5h,07dd8h,07debh,07df8h,07e02h,07e0fh	; 7d2b
	defw 07e1ch,00002h,002fdh,002fdh,00304h,00300h,0fd02h,008f8h	; 7d3b
	defw 000f8h,004fah,00200h,0fe01h,0fbfah,0fefah,0f708h,0fa08h	; 7d4b
	defw 00004h,001f9h,0fffch,0fa06h,002f0h,0f6f6h,004f8h,0e000h	; 7d5b
	defw 0fe04h,008ech,0e7f9h,0f6ffh,0fcf0h,00006h,0fefdh,008fdh	; 7d6b
	defw 0f900h,008f8h,00cf8h,0f5f4h,00c0ah,0f6f3h,005f6h,0fa00h	; 7d7b
	defw 0fb01h,0f307h,0ecfbh,0f703h,0f4f4h,003f6h,0040eh,0f200h	; 7d8b
	defw 0fcfdh,007fah,007f8h,0f4fah,0040ch,00004h,0f909h,000ffh	; 7d9b
	defw 0fafbh,001f8h,0fef8h,006f1h,0fb00h,0fddbh,0cc0eh,0fcfah	; 7dab
	defw 0f9c3h,0d2f3h,002f5h,0f3d0h,0dd06h,00006h,026fah,000fch	; 7dbb
	defw 0f830h,034f4h,00ef7h,0f43ch,02808h,0fef0h,0063ch,0fd00h	; 7dcb
	defw 0fffeh,0f2f1h,00cfah,0f70dh,0f40eh,0f0f3h,0f210h,00206h	; 7ddb
	defw 00004h,004f4h,000fch,0f8f9h,00608h,010f4h,003fdh,00000h	; 7deb
	defw 0fc0ah,0100eh,010f8h,00404h,0fe00h,0fbfeh,00603h,0f6f7h	; 7dfb
	defw 0f504h,0fb08h,00004h,00200h,0f4fdh,0f808h,0fff9h,0f0f5h	; 7e0b
	defw 008fch,00800h,0fe00h,0e818h,0fcfbh,0f715h,0fc14h,0e2f3h	; 7e1b
	defw 0f1fah,0ebf4h,0e8ech,0e91ah,00c10h	; 7e2b

; ======================================================================
; CODIGO 0x7e35..0x7e51  (28 bytes)
; ======================================================================


desaparecen:		; 0x7E45 con el primero y (si no son iguales) con el segundo
	ld ix,0c800h		;7e35   ; el primero
	call L_7E45		;7e39   ; 0x7E45
	ld a,(0c766h)		;7e3c   ; dos iguales?
	or a			;7e3f   ; 0?
	ret nz			;7e40   ; si: vuelve
	ld ix,0ca40h		;7e41   ; el segundo
L_7E45:
	ld a,(ix+001h)		;7e45
	or a			;7e48
	ret z			;7e49
	call L_7EC4		;7e4a
	ret c			;7e4d
	call 09475h		;7e4e   ; -> combate cuenta | r3 = funcion 13 de r2

; ----------------------------------------------------------------------
; DATOS arg_7E51: Orden del interprete (0x9475): r3 = funcion 13 de r2
;   0x7e51..0x7e53  (2 bytes)
DATA_arg_7E51:
	defb 0d3h,052h	; 7e51

; ======================================================================
; CODIGO 0x7e53..0x7e60  (13 bytes)
; ======================================================================


	ld a,(ix+001h)		;7e53
	ld c,002h		;7e56
	call 08320h		;7e58   ; -> combate ficha_palabra
	ret c			;7e5b
	ld a,(hl)			;7e5c
	call 095a3h		;7e5d   ; -> combate byte_a_registro | r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_7E60: Registro del interprete: r0 = A (entero)
;   0x7e60..0x7e61  (1 bytes)
DATA_arg_7E60:
	defb 000h	; 7e60

; ======================================================================
; CODIGO 0x7e61..0x7e64  (3 bytes)
; ======================================================================


	call 09475h		;7e61   ; -> combate cuenta | r1 = funcion 0 de r1

; ----------------------------------------------------------------------
; DATOS arg_7E64: Orden del interprete (0x9475): r1 = funcion 0 de r1
;   0x7e64..0x7e66  (2 bytes)
DATA_arg_7E64:
	defb 001h,051h	; 7e64

; ======================================================================
; CODIGO 0x7e66..0x7e69  (3 bytes)
; ======================================================================


	call 09475h		;7e66   ; -> combate cuenta | r2 = r1 + r3

; ----------------------------------------------------------------------
; DATOS arg_7E69: Orden del interprete (0x9475): r2 = r1 + r3
;   0x7e69..0x7e6b  (2 bytes)
DATA_arg_7E69:
	defb 032h,001h	; 7e69

; ======================================================================
; CODIGO 0x7e6b..0x7e71  (6 bytes)
; ======================================================================


	call 09438h		;7e6b   ; -> combate L_9438
	call 09475h		;7e6e   ; -> combate cuenta | r4 = r2 + r8

; ----------------------------------------------------------------------
; DATOS arg_7E71: Orden del interprete (0x9475): r4 = r2 + r8
;   0x7e71..0x7e73  (2 bytes)
DATA_arg_7E71:
	defb 084h,002h	; 7e71

; ======================================================================
; CODIGO 0x7e73..0x7e76  (3 bytes)
; ======================================================================


	call 095afh		;7e73   ; -> combate registro_a_byte | A = r4 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_7E76: Registro del interprete: A = r4 (entero, 255 como mucho)
;   0x7e76..0x7e77  (1 bytes)
DATA_arg_7E76:
	defb 004h	; 7e76

; ======================================================================
; CODIGO 0x7e77..0x7e8c  (21 bytes)
; ======================================================================


	cp 007h		;7e77
	call nc,L_7E80		;7e79
	ld (ix+017h),a		;7e7c
	ret			;7e7f
L_7E80:
	xor a			;7e80
	ret			;7e81
L_7E82:
	call 09245h		;7e82   ; -> combate enemigo_ataca
	call L_7EC4		;7e85
	ret c			;7e88
	call 09475h		;7e89   ; -> combate cuenta | r3 = funcion 12 de r2

; ----------------------------------------------------------------------
; DATOS arg_7E8C: Orden del interprete (0x9475): r3 = funcion 12 de r2
;   0x7e8c..0x7e8e  (2 bytes)
DATA_arg_7E8C:
	defb 0c3h,052h	; 7e8c

; ======================================================================
; CODIGO 0x7e8e..0x7e91  (3 bytes)
; ======================================================================


	call 095afh		;7e8e   ; -> combate registro_a_byte | A = r3 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_7E91: Registro del interprete: A = r3 (entero, 255 como mucho)
;   0x7e91..0x7e92  (1 bytes)
DATA_arg_7E91:
	defb 003h	; 7e91

; ======================================================================
; CODIGO 0x7e92..0x7ea6  (20 bytes)
; ======================================================================


	ld (0c767h),a		;7e92
	ret			;7e95
L_7E96:
	ld a,001h		;7e96
	ld (0c218h),a		;7e98
	ret			;7e9b
L_7E9C:
	call 09245h		;7e9c   ; -> combate enemigo_ataca
	call L_7EC4		;7e9f
	ret c			;7ea2
	call 09475h		;7ea3   ; -> combate cuenta | r3 = funcion 12 de r2

; ----------------------------------------------------------------------
; DATOS arg_7EA6: Orden del interprete (0x9475): r3 = funcion 12 de r2
;   0x7ea6..0x7ea8  (2 bytes)
DATA_arg_7EA6:
	defb 0c3h,052h	; 7ea6

; ======================================================================
; CODIGO 0x7ea8..0x7eab  (3 bytes)
; ======================================================================


	call 095afh		;7ea8   ; -> combate registro_a_byte | A = r3 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_7EAB: Registro del interprete: A = r3 (entero, 255 como mucho)
;   0x7eab..0x7eac  (1 bytes)
DATA_arg_7EAB:
	defb 003h	; 7eab

; ======================================================================
; CODIGO 0x7eac..0x7eba  (14 bytes)
; ======================================================================


	ld (0c765h),a		;7eac
	ret			;7eaf
L_7EB0:
	call 09245h		;7eb0   ; -> combate enemigo_ataca
	call L_7EC4		;7eb3
	ret c			;7eb6
	call 09475h		;7eb7   ; -> combate cuenta | r3 = funcion 12 de r2

; ----------------------------------------------------------------------
; DATOS arg_7EBA: Orden del interprete (0x9475): r3 = funcion 12 de r2
;   0x7eba..0x7ebc  (2 bytes)
DATA_arg_7EBA:
	defb 0c3h,052h	; 7eba

; ======================================================================
; CODIGO 0x7ebc..0x7ebf  (3 bytes)
; ======================================================================


	call 095afh		;7ebc   ; -> combate registro_a_byte | A = r3 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_7EBF: Registro del interprete: A = r3 (entero, 255 como mucho)
;   0x7ebf..0x7ec0  (1 bytes)
DATA_arg_7EBF:
	defb 003h	; 7ebf

; ======================================================================
; CODIGO 0x7ec0..0x7ed1  (17 bytes)
; ======================================================================


	ld (0c766h),a		;7ec0
	ret			;7ec3
L_7EC4:
	ld a,(ix+001h)		;7ec4
	ld c,002h		;7ec7
	call 08320h		;7ec9   ; -> combate ficha_palabra
	ret c			;7ecc
	ld a,(hl)			;7ecd
	call 095a3h		;7ece   ; -> combate byte_a_registro | r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_7ED1: Registro del interprete: r0 = A (entero)
;   0x7ed1..0x7ed2  (1 bytes)
DATA_arg_7ED1:
	defb 000h	; 7ed1

; ======================================================================
; CODIGO 0x7ed2..0x7ed8  (6 bytes)
; ======================================================================


	ld a,(0ce80h)		;7ed2   ; A = 0xCE80 rango (el RANK: el nivel de la vida (LIFE))
	call 095a3h		;7ed5   ; -> combate byte_a_registro | r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_7ED8: Registro del interprete: r1 = A (entero)
;   0x7ed8..0x7ed9  (1 bytes)
DATA_arg_7ED8:
	defb 001h	; 7ed8

; ======================================================================
; CODIGO 0x7ed9..0x7edc  (3 bytes)
; ======================================================================


	call 09475h		;7ed9   ; -> combate cuenta | r2 = r1 - r0

; ----------------------------------------------------------------------
; DATOS arg_7EDC: Orden del interprete (0x9475): r2 = r1 - r0
;   0x7edc..0x7ede  (2 bytes)
DATA_arg_7EDC:
	defb 002h,011h	; 7edc

; ======================================================================
; CODIGO 0x7ede..0x8000  (290 bytes)
; ======================================================================


	or a			;7ede
	ret			;7edf
enemigo_cambia_p:		; 0x7EE0: el enemigo cambia (0x7EF4), 0x504F, 0x7F29, 0xC2CB y 0xC2BC = 0x80 y a quien se apunta
	call enemigo_cambia		;7ee0   ; cambia
	call L_504F		;7ee3   ; 0x504F
	call L_7F29		;7ee6   ; 0x7F29
	ld a,080h		;7ee9   ; 0x80
	ld (0c2cbh),a		;7eeb   ; 0xC2CB
	ld (0c2bch),a		;7eee   ; 0xC2BC
	jp 09c8dh		;7ef1   ; -> combate apunta_elige | a quien
enemigo_cambia:		; El primer enemigo se quita (+0, +1 a 0) y en su sitio sale el enemigo A (0xC21E = 0xFF y 0xC21F = A, 0x4127)
	push de			;7ef4   ; se guarda
	ld ix,0c800h		;7ef5   ; el primero
	ld b,(ix+003h)		;7ef9   ; su columna
	ld c,(ix+002h)		;7efc   ; su fila
	ld (ix+000h),000h		;7eff   ; +0 = 0
	ld (ix+001h),000h		;7f03   ; +1 = 0
	push bc			;7f07   ; se guardan
	push ix		;7f08
	ld hl,0c21eh		;7f0a   ; 0xC21E
	ld (hl),0ffh		;7f0d   ; 0xFF
	inc hl			;7f0f   ; 0xC21F
	ld (hl),a			;7f10   ; = A
	call enemigos_pon		;7f11   ; se pone
	pop ix		;7f14   ; se recuperan
	pop bc			;7f16
	pop de			;7f17
	ld a,b			;7f18
	add a,d			;7f19
	ld (ix+003h),a		;7f1a
	ld (ix+007h),a		;7f1d
	ld a,c			;7f20
	add a,e			;7f21
	ld (ix+002h),a		;7f22
	ld (ix+006h),a		;7f25
	ret			;7f28
L_7F29:
	ld hl,00000h		;7f29
	ld bc,04000h		;7f2c
rejilla_recorre:		; BC veces: HL + 0x3BF (en 0x0000-0x3FFF) y 0x7F40
	ld de,003bfh		;7f2f   ; 0x3BF
	add hl,de			;7f32   ; sumado
	res 7,h		;7f33   ; sin el bit 15
	res 6,h		;7f35   ; sin el bit 14
	call L_7F40		;7f37   ; 0x7F40
	dec bc			;7f3a   ; una menos
	ld a,b			;7f3b   ; B...
	or c			;7f3c   ; ...o C?
	jr nz,rejilla_recorre		;7f3d   ; quedan
	ret			;7f3f   ; vuelve
L_7F40:
	push hl			;7f40
	push bc			;7f41
	push de			;7f42
	add hl,hl			;7f43
	ld d,l			;7f44
	ld e,h			;7f45
	ld h,d			;7f46
	ld l,e			;7f47
	ld a,(0c028h)		;7f48   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;7f4b
	ld c,a			;7f4d
	xor 001h		;7f4e
	add a,a			;7f50
	add a,a			;7f51
	or c			;7f52   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld bc,00201h		;7f53   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;7f56   ; -> motor copia_hmmm_nucleo
	pop de			;7f59
	pop bc			;7f5a
	pop hl			;7f5b
	ret			;7f5c
L_7F5D:
	push ix		;7f5d
	call avisos_enemigos		;7f5f
	pop ix		;7f62
	ret			;7f64
avisos_enemigos:		; Con C = 7, 0x7F83 sin mas; si no, 0x7F83 con el primero (si existe) y el segundo (si no son iguales y existe)
	ld a,c			;7f65   ; C
	cp 007h		;7f66   ; 7?
	jr z,ficha_bc		;7f68   ; si
	ld a,(0c801h)		;7f6a   ; el primero
	ld ix,0c800h		;7f6d   ; IX
	or a			;7f71   ; existe?
	call nz,ficha_bc		;7f72   ; si: 0x7F83
	ld a,(0c766h)		;7f75   ; dos iguales?
	or a			;7f78   ; 0?
	ret nz			;7f79   ; si: vuelve
	ld ix,0ca40h		;7f7a   ; el segundo
	ld a,(0ca41h)		;7f7e   ; existe?
	or a			;7f81   ; 0?
	ret z			;7f82   ; no: vuelve
ficha_bc:		; HL = el BC de la ficha del enemigo A; acarreo si no esta o es 0
	push bc			;7f83   ; se guarda
	call 08333h		;7f84   ; -> combate ficha_enemigo | la ficha
	ld h,b			;7f87   ; H = B
	ld l,c			;7f88   ; L = C
	pop bc			;7f89   ; BC
	ret c			;7f8a   ; no esta
	ld a,h			;7f8b   ; H...
	or l			;7f8c   ; ...o L?
	scf			;7f8d   ; acarreo
	ret z			;7f8e   ; 0: vuelve
lista_c:		; En la lista de HL (byte y palabra, hasta 0xFF): para cada byte C, 0x7FA2 con su palabra
	ld a,(hl)			;7f8f   ; el byte
	inc hl			;7f90   ; siguiente
	cp 0ffh		;7f91   ; 0xFF?
	ret z			;7f93   ; el final
	cp c			;7f94   ; C?
	ld e,(hl)			;7f95   ; la palabra...
	inc hl			;7f96   ; siguiente
	ld d,(hl)			;7f97   ; ...en DE
	inc hl			;7f98   ; siguiente
	push hl			;7f99   ; se guardan
	push bc			;7f9a
	call z,L_7FA2		;7f9b   ; si: 0x7FA2
	pop bc			;7f9e   ; se recuperan
	pop hl			;7f9f
	jr lista_c		;7fa0   ; otra
L_7FA2:
	ex de,hl			;7fa2
	jp (hl)			;7fa3
ficha_5:		; La palabra 5 de la ficha del enemigo IX con IY = IX (0x7FBA)
	push iy		;7fa4   ; se guarda
	ld a,(ix+001h)		;7fa6   ; el enemigo
	push ix		;7fa9   ; IX...
	pop iy		;7fab   ; ...a IY
	ld c,005h		;7fad   ; la palabra 5
	call 08320h		;7faf   ; -> combate ficha_palabra | de la ficha
	ld c,c			;7fb2   ; ld c,c
	call L_7FBA		;7fb3   ; 0x7FBA
	ld c,c			;7fb6   ; ld c,c
	pop iy		;7fb7   ; IY
	ret			;7fb9   ; vuelve
L_7FBA:
	jp (hl)			;7fba
L_7FBB:
	ld c,000h		;7fbb
	jr L_7FC1		;7fbd
L_7FBF:
	ld c,001h		;7fbf
L_7FC1:
	ld a,(0d6e4h)		;7fc1
	or a			;7fc4
	ret z			;7fc5
	call ficha_4		;7fc6
	ret			;7fc9
ficha_4:		; La palabra 4 de la ficha del enemigo IY: B = su nibble bajo y otros tantos punteros (0x7FDB)
	push bc			;7fca   ; se guarda
	ld a,(iy+001h)		;7fcb   ; el enemigo
	ld c,004h		;7fce   ; la palabra 4
	call 08320h		;7fd0   ; -> combate ficha_palabra | de la ficha
	pop bc			;7fd3   ; BC
	ret c			;7fd4   ; no: vuelve
	ld b,(hl)			;7fd5   ; el byte
	ld a,b			;7fd6   ; A
	and 00fh		;7fd7   ; el nibble bajo
	ret z			;7fd9   ; 0: vuelve
	inc hl			;7fda   ; siguiente
punteros_b:		; B veces: la palabra DE (0x7FEB) y 2 bytes mas
	ld e,(hl)			;7fdb   ; E
	inc hl			;7fdc   ; siguiente
	ld d,(hl)			;7fdd   ; D
	inc hl			;7fde   ; siguiente
	push bc			;7fdf   ; se guardan
	push hl			;7fe0
	call parte_de_ix		;7fe1   ; 0x7FEB
	pop hl			;7fe4   ; se recuperan
	pop bc			;7fe5
	inc hl			;7fe6   ; +2
	inc hl			;7fe7
	djnz punteros_b		;7fe8   ; quedan
	ret			;7fea   ; vuelve
parte_de_ix:		; La parte de IX respecto a IY: (IX - IY) / 4...
	ex de,hl			;7feb   ; HL = la palabra
	push hl			;7fec   ; se guardan
	push de			;7fed
	push ix		;7fee   ; IX...
	pop hl			;7ff0   ; ...a HL
	push iy		;7ff1   ; IY...
	pop de			;7ff3   ; ...a DE
	or a			;7ff4   ; sin acarreo
	sbc hl,de		;7ff5   ; la diferencia
	srl h		;7ff7   ; / 2
	rr l		;7ff9
	srl h		;7ffb   ; / 2
	rr l		;7ffd
	ld a,l			;7fff   ; L
