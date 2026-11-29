; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - combate (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8112  (274 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El combate (pagina 2): el titulo lo aparca en la VRAM y el motor 0x1024 lo cambia por la partida al entrar en combate  =====
; ----------------------------------------------------------------------
parte_de_ix_sigue:		; Sigue pagina1_d1 0x7FEB parte_de_ix (cae de 0x7FFF): las partes empiezan en IY + 0x40, asi que (IX - IY) / 32 - 1 = la parte + 1; la mascara (la palabra de la entrada) se corre esas veces: el bit 15 es la parte 0; si sale puesto, salta a la rutina de la entrada (0x801C)
	srl a		;8000   ; / 8 (con el / 4 de 0x7FF7: / 32, una parte)...
	srl a		;8002
	srl a		;8004
	dec a			;8006   ; - 1: la parte + 1
	ld b,a			;8007   ; B = la parte + 1
	pop de			;8008   ; DE = el sitio de la rutina en la entrada
	pop hl			;8009   ; HL = la mascara de partes
L_800A:
	add hl,hl			;800a   ; un bit a la izquierda por parte...
	djnz L_800A		;800b   ; ...B veces: el bit de la parte sale al acarreo
	ret nc			;800d   ; sin el bit de la parte: nada
	ld c,c			;800e   ; ld c,c: marca de depuracion (no hace nada)
	push ix		;800f
	push iy		;8011
	call salta_a_palabra		;8013   ; la rutina de la entrada
	pop iy		;8016
	pop ix		;8018
	ld c,c			;801a   ; ld c,c: marca de depuracion
	ret			;801b   ; vuelve
salta_a_palabra:		; HL = la palabra que hay en (DE) y salta alli
	ex de,hl			;801c
	ld e,(hl)			;801d
	inc hl			;801e   ; la palabra...
	ld d,(hl)			;801f
	ex de,hl			;8020
	jp (hl)			;8021   ; ...y se salta
gemelo_pon:		; Con dos enemigos iguales (0xC766): la x (0x8059), 0x57DD, el segundo copia al primero (0x80BE), 8 de separacion (0x8066 y 0x80D5) y 0x57DD
	ld a,(0c766h)		;8022   ; dos iguales?
	or a			;8025   ; 0?
	ret z			;8026   ; no: nada
	call x_del_primero		;8027   ; la x del primero
	call 057ddh		;802a   ; -> pagina1_d1 L_57DD | 0x57DD
	call segundo_como_primero		;802d   ; el segundo como el primero
	call separacion		;8030   ; A = 8
	call separa		;8033   ; los separa
	call 057ddh		;8036   ; -> pagina1_d1 L_57DD | 0x57DD
	ret			;8039   ; vuelve
gemelo_quita:		; Con dos iguales: el segundo copia lo del primero (0x809B), la x, sin separacion (0x80E7 con 0), 0x57DD y el segundo enemigo a 0 (0xCA40/0xCA41)
	ld a,(0c766h)		;803a   ; dos iguales?
	or a			;803d   ; 0?
	ret z			;803e   ; no: nada
	call gemelo_de_primero		;803f   ; lo del primero
	call x_del_primero		;8042   ; la x
	xor a			;8045   ; 0
	call separa_c		;8046   ; sin separacion
	call 057ddh		;8049   ; -> pagina1_d1 L_57DD | 0x57DD
segundo_cero:		; 0xCA40/0xCA41 = 0: sin segundo enemigo
	ld hl,00000h		;804c   ; 0
	ld (0ca40h),hl		;804f   ; el segundo a 0
	ret			;8052   ; vuelve
gemelo_fin:		; 0xC766 = 0 y sin segundo enemigo
	xor a			;8053   ; 0
	ld (0c766h),a		;8054   ; 0xC766 = 0
	jr segundo_cero		;8057   ; y sin segundo
x_del_primero:		; +7 del primero (0xC807) = 16 - su ancho (0xC809), par
	ld a,(0c809h)		;8059   ; el ancho
	neg		;805c   ; - ancho...
	add a,010h		;805e   ; ...+ 16
	res 0,a		;8060   ; par
	ld (0c807h),a		;8062   ; 0xC807
	ret			;8065   ; vuelve
separacion:		; A = 8
	ld a,008h		;8066   ; 8
	ret			;8068   ; vuelve
gemelo_y:		; Con dos iguales: +2 y +6 del segundo = los del primero
	ld a,(0c766h)		;8069   ; dos iguales?
	or a			;806c   ; 0?
	ret z			;806d   ; no
	ld a,(0c802h)		;806e   ; +2 del primero
	ld (0ca42h),a		;8071   ; al segundo
	ld a,(0c806h)		;8074   ; +6 del primero
	ld (0ca46h),a		;8077   ; al segundo
	ret			;807a   ; vuelve
gemelo_mira:		; Con dos iguales: 0x8091 y 0x57DD
	ld a,(0c766h)		;807b   ; dos iguales?
	or a			;807e   ; 0?
	ret z			;807f   ; no
	call gemelo_sigue		;8080   ; 0x8091
	jp 057ddh		;8083   ; -> pagina1_d1 L_57DD | 0x57DD
gemelo_copia:		; Con dos iguales: 0x809B y 0x57DD
	ld a,(0c766h)		;8086   ; dos iguales?
	or a			;8089   ; 0?
	ret z			;808a   ; no
	call gemelo_de_primero		;808b   ; lo del primero
	jp 057ddh		;808e   ; -> pagina1_d1 L_57DD | 0x57DD
gemelo_sigue:		; Con dos iguales: si 0x45D8 da acarreo se acaban (0x8053); si no, 0x809B
	ld a,(0c766h)		;8091   ; dos iguales?
	or a			;8094   ; 0?
	ret z			;8095   ; no
	call 045d8h		;8096   ; -> pagina1_d1 enemigos_acabados | 0x45D8
	jr c,gemelo_fin		;8099   ; acarreo: se acaban
gemelo_de_primero:		; Con dos iguales: +0E/+0F del segundo = los del primero, +1C a 0 y las partes del segundo a cero (0x80B0)
	ld a,(0c766h)		;809b   ; dos iguales?
	or a			;809e   ; 0?
	ret z			;809f   ; no
	ld a,(0c80eh)		;80a0   ; +0E del primero
	ld (0ca4eh),a		;80a3   ; al segundo
	ld a,(0c80fh)		;80a6   ; +0F
	ld (0ca4fh),a		;80a9   ; al segundo
	xor a			;80ac   ; 0
	ld (0ca5ch),a		;80ad   ; +1C del segundo = 0
segundo_partes_cero:		; Las partes del segundo enemigo (0xCA80, 512 bytes) a 0
	ld hl,0ca80h		;80b0   ; 0xCA80...
	ld de,0ca81h		;80b3   ; DE = HL + 1
	ld bc,001ffh		;80b6   ; ...512 bytes...
	ld (hl),000h		;80b9   ; ...a 0
	ldir		;80bb   ; borradas
	ret			;80bd   ; vuelve
segundo_como_primero:		; Con dos iguales: los 64 primeros bytes del primero (0xC800) al segundo (0xCA40), el bit 1 de su +1C y sus partes a 0
	ld a,(0c766h)		;80be   ; dos iguales?
	or a			;80c1   ; 0?
	ret z			;80c2   ; no
	ld hl,0c800h		;80c3   ; el primero
	ld de,0ca40h		;80c6   ; el segundo
	ld bc,00040h		;80c9   ; 64 bytes
	ldir		;80cc   ; copia
	ld hl,0ca5ch		;80ce   ; +1C del segundo
	set 1,(hl)		;80d1   ; bit 1
	jr segundo_partes_cero		;80d3   ; las partes a 0
separa:		; Separa a los dos (C puntos): al azar (0x9443, la mitad de las veces al reves), +7 de uno + C y +7 del otro - C
	ld c,a			;80d5   ; C = la separacion
	push bc			;80d6   ; se guarda
	call azar_c		;80d7   ; al azar
	cp 080h		;80da   ; 0x80 o mas?
	pop bc			;80dc   ; C
	ld iy,0c800h		;80dd   ; IY = el primero
	ld ix,0ca40h		;80e1   ; IX = el segundo
	jr c,L_80EF		;80e5   ; menos: asi
separa_c:		; IX = el primero, IY = el segundo: +7 de IX + C y +7 de IY = el de antes - C
	ld ix,0c800h		;80e7   ; IX = el primero
	ld iy,0ca40h		;80eb   ; IY = el segundo
L_80EF:
	ld a,(ix+007h)		;80ef   ; +7...
	add a,c			;80f2   ; ...+ C
	ld (ix+007h),a		;80f3   ; a IX
	sub c			;80f6   ; - C...
	sub c			;80f7   ; ...- C
	ld (iy+007h),a		;80f8   ; a IY
	ret			;80fb   ; vuelve
gemelo_x:		; Con dos iguales: +7 del segundo = su +3 + (+3 - +7 del primero)
	ld a,(0c766h)		;80fc   ; dos iguales?
	or a			;80ff   ; 0?
	ret z			;8100   ; no
	ld a,(0c807h)		;8101   ; +7 del primero
	ld c,a			;8104   ; C
	ld a,(0c803h)		;8105   ; +3 del primero...
	sub c			;8108   ; ...- +7
	ld c,a			;8109   ; C
	ld a,(0ca43h)		;810a   ; +3 del segundo...
	add a,c			;810d   ; ...+ C
	ld (0ca47h),a		;810e   ; a +7 del segundo
	ret			;8111   ; vuelve

; ----------------------------------------------------------------------
; DATOS byte_8112: Un byte (0x40)
;   0x8112..0x8113  (1 bytes)
DATA_byte_8112:
	defb 040h	; 8112

; ======================================================================
; CODIGO 0x8113..0x8357  (580 bytes)
; ======================================================================


enemigo_especial:		; 0x4403 con el enemigo (0xC801) y, segun cual sea, las banderas del combate 0xC2EE (todos los de la lista), 0xC2EF, 0xC2F0, 0xC2FB, un texto (0xA6AE) o lo de 0x8212
	ld a,(0c801h)		;8113   ; el enemigo
	push af			;8116   ; se guarda
	call 04403h		;8117   ; -> pagina1_d1 enemigo_c268 | 0x4403
	pop af			;811a   ; el enemigo
	cp 009h		;811b   ; 0x09?
	jp z,enemigo_comun		;811d
	cp 00ah		;8120   ; 0x0A?
	jp z,enemigo_0a		;8122
	cp 012h		;8125   ; 0x12?
	jp z,enemigo_comun		;8127
	cp 013h		;812a   ; 0x13?
	jp z,enemigo_13		;812c
	cp 035h		;812f   ; 0x35?
	jp z,enemigo_35		;8131
	cp 033h		;8134   ; 0x33?
	jp z,enemigo_33		;8136
	cp 027h		;8139   ; 0x27?
	jp z,enemigo_comun		;813b
	cp 028h		;813e   ; 0x28?
	jp z,enemigo_fb		;8140
	cp 029h		;8143   ; 0x29?
	jp z,enemigo_29		;8145
	cp 02ah		;8148   ; 0x2A?
	jp z,enemigo_fb		;814a
	cp 02ch		;814d   ; 0x2C?
	jp z,enemigo_2c		;814f
	cp 02bh		;8152   ; 0x2B?
	jp z,enemigo_2b		;8154
	cp 02eh		;8157   ; 0x2E?
	jp z,enemigo_2e		;8159
	cp 02fh		;815c   ; 0x2F?
	jp z,enemigo_fb		;815e
	cp 030h		;8161   ; 0x30?
	jp z,enemigo_30		;8163
	cp 034h		;8166   ; 0x34?
	jp z,enemigo_34		;8168
	cp 03ah		;816b   ; 0x3A?
	jp z,enemigo_comun		;816d
	cp 03bh		;8170   ; 0x3B?
	jp z,enemigo_comun		;8172
	cp 03ch		;8175   ; 0x3C?
	jp z,enemigo_comun		;8177
	cp 03eh		;817a   ; 0x3E?
	jp z,enemigo_comun		;817c
	cp 043h		;817f   ; 0x43?
	jp z,enemigo_comun		;8181
	cp 045h		;8184   ; 0x45?
	jp z,enemigo_fb		;8186
	cp 047h		;8189   ; 0x47?
	jp z,enemigo_fb		;818b
	cp 02dh		;818e   ; 0x2D?
	jp z,enemigo_comun		;8190
	ret			;8193   ; los demas: nada
enemigo_34:		; El 0x34: 0xC2F0, 0xC2EE y 0xC2FB a 1
	ld a,001h		;8194   ; 1
	ld (0c2f0h),a		;8196   ; 0xC2F0
	ld (0c2eeh),a		;8199   ; 0xC2EE
	ld (0c2fbh),a		;819c   ; 0xC2FB
	ret			;819f   ; vuelve
enemigo_30:		; El 0x30: 0xC2EF y 0xC2EE a 1
	ld a,001h		;81a0   ; 1
	ld (0c2efh),a		;81a2   ; 0xC2EF
	ld (0c2eeh),a		;81a5   ; 0xC2EE
	ret			;81a8   ; vuelve
enemigo_comun:		; 0xC2EE = 1
	ld a,001h		;81a9   ; 1
	ld (0c2eeh),a		;81ab   ; 0xC2EE
	ret			;81ae   ; vuelve
enemigo_fb:		; 0xC2FB y 0xC2EE a 1
	ld a,001h		;81af   ; 1
	ld (0c2fbh),a		;81b1   ; 0xC2FB
	ld (0c2eeh),a		;81b4   ; 0xC2EE
	ret			;81b7   ; vuelve
enemigo_13:		; El 0x13: 0xC2FB y 0xC2EE a 1 y el texto 0x44
	ld a,001h		;81b8   ; 1
	ld (0c2fbh),a		;81ba   ; 0xC2FB
	ld (0c2eeh),a		;81bd   ; 0xC2EE
	ld a,044h		;81c0   ; el texto 0x44
	jp refuerzo_texto		;81c2   ; se escribe
enemigo_2b:		; El 0x2B: 0xC2EE = 1 y el texto 0x2C
	ld a,001h		;81c5   ; 1
	ld (0c2eeh),a		;81c7   ; 0xC2EE
	ld a,02ch		;81ca   ; el texto 0x2C
	jp refuerzo_texto		;81cc   ; se escribe
enemigo_2c:		; El 0x2C: 0xC2EE = 1 y el texto 0x2B
	ld a,001h		;81cf   ; 1
	ld (0c2eeh),a		;81d1   ; 0xC2EE
	ld a,02bh		;81d4   ; el texto 0x2B
	jp refuerzo_texto		;81d6   ; se escribe
enemigo_29:		; El 0x29: 0xC2EE y 0xC2FB a 1 y el texto 0x33
	ld a,001h		;81d9   ; 1
	ld (0c2eeh),a		;81db   ; 0xC2EE
	ld (0c2fbh),a		;81de   ; 0xC2FB
	ld a,033h		;81e1   ; el texto 0x33
	jp refuerzo_texto		;81e3   ; se escribe
enemigo_33:		; El 0x33: 0xC2EE = 1 y el texto 0x29
	ld a,001h		;81e6   ; 1
	ld (0c2eeh),a		;81e8   ; 0xC2EE
	ld a,029h		;81eb   ; el texto 0x29
	jp refuerzo_texto		;81ed   ; se escribe
enemigo_2e:		; El 0x2E: 0xC2EE = 1, 0x8212 con 0x2E y 3, y el texto 0x2E
	ld a,001h		;81f0   ; 1
	ld (0c2eeh),a		;81f2   ; 0xC2EE
	ld bc,02e03h		;81f5   ; 0x2E y 3
	call refuerzo		;81f8   ; se ponen
	ld a,02eh		;81fb   ; el texto 0x2E
	jp refuerzo_texto		;81fd   ; se escribe
enemigo_0a:		; El 0x0A: 0xC2EE = 1 y 0x8212 con 0x0A y 5
	ld a,001h		;8200   ; 1
	ld (0c2eeh),a		;8202   ; 0xC2EE
	ld bc,00a05h		;8205   ; 0x0A y 5
	jr refuerzo		;8208   ; se ponen
enemigo_35:		; El 0x35: 0xC2EE = 1 y 0x8212 con 0x35 y 5
	ld a,001h		;820a   ; 1
	ld (0c2eeh),a		;820c   ; 0xC2EE
	ld bc,03505h		;820f   ; 0x35 y 5
refuerzo:		; El bit 0 de 0xC2CC, 0xC771 = C y 0xC764 = B
	ld hl,0c2cch		;8212   ; 0xC2CC
	set 0,(hl)		;8215   ; bit 0
	ld a,c			;8217   ; C
	ld (0c771h),a		;8218   ; 0xC771
	ld a,b			;821b   ; B
	ld (0c764h),a		;821c   ; 0xC764
	ret			;821f   ; vuelve
enemigo_carga:		; El enemigo A en IX (0xC800 o 0xCA40): su ficha de la tabla de 0xAE00 (0x8333); sus partes (la primera palabra: cuantas y 8 bytes cada una) a IX + 0x40 (32 bytes por parte, 0x82DC y 0x830D) y sus sumas (0x826D); luego 0x4F75 a +34, +24 y +2C
	push iy		;8220   ; se guardan
	push ix		;8222
	call ficha_enemigo		;8224   ; su ficha
	jr c,L_8253		;8227   ; no esta
	ex de,hl			;8229   ; HL = DE
	ld e,(hl)			;822a   ; la lista...
	inc hl			;822b
	ld d,(hl)			;822c   ; ...de partes
	ex de,hl			;822d   ; HL
	ld a,(hl)			;822e   ; cuantas
	inc hl			;822f   ; la primera
	push ix		;8230   ; se guarda
	ld de,00040h		;8232   ; +0x40...
	add ix,de		;8235   ; ...las partes
	push ix		;8237   ; se guarda
	ld b,a			;8239   ; B = cuantas
L_823A:
	push bc			;823a   ; se guarda
	call parte_lee		;823b   ; la parte
	push hl			;823e   ; se guarda
	call parte_guarda		;823f   ; a la copia
	pop hl			;8242   ; la siguiente...
	ld de,00020h		;8243   ; ...+32
	add ix,de		;8246   ; sumado
	pop bc			;8248   ; la cuenta
	djnz L_823A		;8249   ; quedan
	pop iy		;824b   ; IY = las partes
	pop ix		;824d   ; IX = el enemigo
	call partes_suma		;824f   ; las sumas
	or a			;8252   ; sin acarreo
L_8253:
	pop ix		;8253   ; se recuperan
	pop iy		;8255
	push ix		;8257   ; se guardan
	push iy		;8259
	call 04f75h		;825b   ; -> pagina1_d1 arma_enemigo_mayor | 0x4F75
	pop iy		;825e   ; se recuperan
	pop ix		;8260
	ld (ix+034h),a		;8262   ; +34
	ld (ix+024h),a		;8265   ; +24
	ld (ix+02ch),a		;8268   ; +2C
	or a			;826b   ; sin acarreo
	ret			;826c   ; vuelve
partes_suma:		; Suma a +20-+27 del enemigo (y su copia +28-+2F) los valores +0, +1, +2, +3, +4 y +7 de sus 16 partes
	push ix		;826d   ; se guardan
	push iy		;826f
	push ix		;8271   ; IY = el enemigo
	pop iy		;8273
	ld de,00040h		;8275   ; +0x40...
	add ix,de		;8278   ; ...la primera parte
	ld b,010h		;827a   ; 16 partes
L_827C:
	push bc			;827c   ; se guarda
	call parte_suma		;827d   ; se suma
	pop bc			;8280   ; la cuenta
	ld de,00020h		;8281   ; la siguiente...
	add ix,de		;8284   ; ...+32
	djnz L_827C		;8286   ; quedan
	pop iy		;8288   ; se recuperan
	pop ix		;828a
	ret			;828c   ; vuelve
parte_suma:		; Una parte (IX) a las sumas del enemigo (IY): +2 a +22, +0 a +20, +4 a +24, +1 a +21, +3 a +23, +7 a +27 (y a +2A, +28, +2C, +29, +2B, +2F)
	ld a,(ix+002h)		;828d   ; +2 de la parte
	ld b,(iy+022h)		;8290   ; la suma
	add a,b			;8293   ; sumado
	ld (iy+022h),a		;8294   ; +22
	ld (iy+02ah),a		;8297   ; y +2A
	ld a,(ix+000h)		;829a   ; +0
	ld b,(iy+020h)		;829d   ; la suma
	add a,b			;82a0   ; sumado
	ld (iy+020h),a		;82a1   ; +20
	ld (iy+028h),a		;82a4   ; y +28
	ld a,(ix+004h)		;82a7   ; +4
	ld b,(iy+024h)		;82aa   ; la suma
	add a,b			;82ad   ; sumado
	ld (iy+024h),a		;82ae   ; +24
	ld (iy+02ch),a		;82b1   ; y +2C
	ld a,(ix+001h)		;82b4   ; +1
	ld b,(iy+021h)		;82b7   ; la suma
	add a,b			;82ba   ; sumado
	ld (iy+021h),a		;82bb   ; +21
	ld (iy+029h),a		;82be   ; y +29
	ld a,(ix+003h)		;82c1   ; +3
	ld b,(iy+023h)		;82c4   ; la suma
	add a,b			;82c7   ; sumado
	ld (iy+023h),a		;82c8   ; +23
	ld (iy+02bh),a		;82cb   ; y +2B
	ld a,(ix+007h)		;82ce   ; +7
	ld b,(iy+027h)		;82d1   ; la suma
	add a,b			;82d4   ; sumado
	ld (iy+027h),a		;82d5   ; +27
	ld (iy+02fh),a		;82d8   ; y +2F
	ret			;82db   ; vuelve
parte_lee:		; Los 8 bytes de una parte (HL) a la parte IX en este orden: +2, +1, +4, +3, +0, +6, +5, +7
	ld a,(hl)			;82dc   ; el primero
	inc hl			;82dd
	ld (ix+002h),a		;82de   ; a +2
	ld a,(hl)			;82e1   ; el segundo
	inc hl			;82e2
	ld (ix+001h),a		;82e3   ; a +1
	ld a,(hl)			;82e6   ; el tercero
	inc hl			;82e7
	ld (ix+004h),a		;82e8   ; a +4
	ld a,(hl)			;82eb   ; el cuarto
	inc hl			;82ec
	ld (ix+003h),a		;82ed   ; a +3
	ld a,(hl)			;82f0   ; el quinto
	inc hl			;82f1
	ld (ix+000h),a		;82f2   ; a +0
	ld a,(hl)			;82f5   ; el sexto
	inc hl			;82f6
	ld (ix+006h),a		;82f7   ; a +6
	ld a,(hl)			;82fa   ; el septimo
	inc hl			;82fb
	ld (ix+005h),a		;82fc   ; a +5
	ld a,(hl)			;82ff   ; el octavo
	inc hl			;8300
	ld (ix+007h),a		;8301   ; a +7
	ret			;8304   ; vuelve
parte_restaura:		; Los 8 bytes de +10 de la parte IX a +0
	ld hl,00010h		;8305   ; desde +10
	ld de,00000h		;8308   ; a +0
	jr L_8313		;830b   ; copia
parte_guarda:		; Los 8 bytes de +0 de la parte IX a +8
	ld hl,00000h		;830d   ; desde +0
	ld de,00008h		;8310   ; a +8
L_8313:
	push ix		;8313   ; IX...
	pop bc			;8315   ; ...a BC
	add hl,bc			;8316   ; + el desde
	ex de,hl			;8317   ; DE
	add hl,bc			;8318   ; + el a
	ld bc,00008h		;8319   ; 8 bytes
	ex de,hl			;831c   ; HL = desde, DE = a
	ldir		;831d   ; copia
	ret			;831f   ; vuelve
ficha_palabra:		; HL = la palabra C de la lista DE de la ficha del enemigo A; DE = la lista; acarreo si no esta
	push bc			;8320   ; se guarda
	call ficha_enemigo		;8321   ; la ficha
	pop bc			;8324   ; C
	ret c			;8325   ; no esta
	ex de,hl			;8326   ; HL = DE
	push hl			;8327   ; se guarda
	ld b,000h		;8328   ; B = 0
	add hl,bc			;832a   ; + C...
	add hl,bc			;832b   ; ...x 2
	ld e,(hl)			;832c   ; la palabra...
	inc hl			;832d
	ld d,(hl)			;832e   ; ...en DE
	ex de,hl			;832f   ; HL
	pop de			;8330   ; DE = la lista
	or a			;8331   ; sin acarreo
	ret			;8332   ; vuelve
ficha_enemigo:		; La ficha del enemigo A en la tabla de 0xAE00 (7 bytes: numero, DE, BC, HL; un 0 al final): DE, BC y HL; acarreo si no esta (o si A es 0)
	or a			;8333   ; 0?
	scf			;8334   ; acarreo
	ret z			;8335   ; si: vuelve
	ld hl,0ae00h		;8336   ; la tabla
	ld de,00007h		;8339   ; 7 bytes
L_833C:
	cp (hl)			;833c   ; el numero?
	jr z,L_8348		;833d   ; encontrado
	ex af,af'			;833f   ; se guarda A
	ld a,(hl)			;8340   ; el numero
	or a			;8341   ; 0: el final?
	scf			;8342   ; acarreo
	ret z			;8343   ; no esta
	ex af,af'			;8344   ; A otra vez
	add hl,de			;8345   ; la siguiente
	jr L_833C		;8346   ; otra
L_8348:
	inc hl			;8348   ; +1
	ld e,(hl)			;8349   ; E
	inc hl			;834a   ; +2
	ld d,(hl)			;834b   ; D
	inc hl			;834c   ; +3
	ld c,(hl)			;834d   ; C
	inc hl			;834e   ; +4
	ld b,(hl)			;834f   ; B
	inc hl			;8350   ; +5
	ld a,(hl)			;8351   ; L...
	inc hl			;8352   ; +6
	ld h,(hl)			;8353   ; H
	ld l,a			;8354   ; L
	or a			;8355   ; sin acarreo
	ret			;8356   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_8357: 57 bytes de codigo que el trazado no alcanza:
;   llamadas con argumento en linea (call 0x95A3 / 0x95BF / 0x9475 y su byte
;   detras)
;   0x8357..0x8390  (57 bytes)
DATA_sin_trazar_8357:
	defb 0cdh,090h,083h,03eh,064h,0cdh,0a3h,095h,001h,0cdh,075h,094h,021h,031h,0cdh,0afh	; 8357  ...>d.....u.!1..
	defb 095h,001h,0c9h,0c9h,0cdh,0abh,083h,013h,07ah,0b3h,020h,001h,01bh,072h,02bh,073h	; 8367  ........z. ..r+s
	defb 0e5h,0cdh,094h,083h,021h,000h,064h,0cdh,0bfh,095h,003h,0cdh,075h,094h,034h,032h	; 8377  ....!.d.....u.42
	defb 0cdh,0afh,095h,004h,0e1h,023h,023h,077h,0c9h	; 8387  .....##w.

; ======================================================================
; CODIGO 0x8390..0x8391  (1 bytes)
; ======================================================================


nada_8390:		; ret
	ret			;8390

; ----------------------------------------------------------------------
; DATOS sin_trazar_8391: 14 bytes de codigo que el trazado no alcanza: call
;   0x83AB, ex de,hl, call 0x95BF (y su byte), call 0x9475 (y su palabra)
;   0x8391..0x839f  (14 bytes)
DATA_sin_trazar_8391:
	defb 0cdh,0abh,083h,0ebh,0cdh,0bfh,095h,001h,0cdh,075h,094h,032h,051h,0c9h	; 8391  .........u.2Q.

; ======================================================================
; CODIGO 0x839f..0x84ac  (269 bytes)
; ======================================================================


objeto_palabra:		; DE = la palabra +1/+2 del objeto A (0xC3A0 + A x 8: su cuenta)
	push hl			;839f   ; se guarda
	ld l,a			;83a0   ; L = A
	ld h,000h		;83a1   ; H = 0
	ld de,0c3a1h		;83a3   ; 0xC3A1
	call palabra_x8		;83a6   ; la palabra
	pop hl			;83a9   ; HL
	ret			;83aa   ; vuelve
objeto_elegido:		; DE = la palabra +3/+4 del objeto 0xC2A5 (0xC3A3 + A x 8)
	ld a,(0c2a5h)		;83ab   ; el objeto
	ld l,a			;83ae   ; L
	ld h,000h		;83af   ; H = 0
	ld de,0c3a3h		;83b1   ; 0xC3A3
palabra_x8:		; DE = la palabra de DE + HL x 8
	add hl,hl			;83b4   ; x 8
	add hl,hl			;83b5
	add hl,hl			;83b6
	add hl,de			;83b7   ; + DE
	ld e,(hl)			;83b8   ; E
	inc hl			;83b9   ; siguiente
	ld d,(hl)			;83ba   ; D
	ret			;83bb   ; vuelve
partes_marca_40:		; Las partes de los enemigos con C = 0x40 (0x83C6)
	ld c,040h		;83bc   ; 0x40
	jr partes_marca		;83be   ; a marcar
partes_marca_0:		; Con C = 0
	ld c,000h		;83c0   ; 0
	jr partes_marca		;83c2   ; a marcar
partes_marca_a0:		; Con C = 0xA0
	ld c,0a0h		;83c4   ; 0xA0
partes_marca:		; Las banderas +1C de las 16 partes del primero y (si no son iguales) del segundo: con C, los bits de C que tengan (y bit 4: nada) dan 0x90; con C = 0 se quitan los bits 5 y 6 y, si tenia el 3, todo; el bit 7 de C pone el 7 si tiene el 3
	ld ix,0c800h		;83c6   ; el primero
	call L_83D6		;83ca   ; sus partes
	ld a,(0c766h)		;83cd   ; dos iguales?
	or a			;83d0   ; 0?
	ret nz			;83d1   ; si: ya esta
	ld ix,0ca40h		;83d2   ; el segundo
L_83D6:
	ld de,00040h		;83d6   ; +0x40...
	add ix,de		;83d9   ; ...la primera parte
	ld b,010h		;83db   ; 16 partes
L_83DD:
	ld a,c			;83dd   ; C
	or a			;83de   ; 0?
	jr z,L_83F1		;83df   ; si
	res 7,(ix+01ch)		;83e1   ; sin el bit 7
	ld a,(ix+01ch)		;83e5   ; +1C
	bit 4,a		;83e8   ; bit 4?
	jr nz,L_841B		;83ea   ; si: nada
	and c			;83ec   ; los bits de C?
	jr nz,L_8413		;83ed   ; si: 0x90
	jr L_8403		;83ef   ; no
L_83F1:
	res 6,(ix+01ch)		;83f1   ; sin el bit 6
	res 5,(ix+01ch)		;83f5   ; sin el bit 5
	bit 3,(ix+01ch)		;83f9   ; bit 3?
	jr z,L_841B		;83fd   ; no: nada
	ld (ix+01ch),000h		;83ff   ; todo a 0
L_8403:
	bit 7,c		;8403   ; bit 7 de C?
	jr z,L_841B		;8405   ; no
	bit 3,(ix+01ch)		;8407   ; bit 3?
	jr z,L_841B		;840b   ; no
	set 7,(ix+01ch)		;840d   ; el bit 7
	jr L_841B		;8411   ; y sigue
L_8413:
	ld a,(ix+01ch)		;8413   ; +1C...
	or 090h		;8416   ; ...con 0x90
	ld (ix+01ch),a		;8418   ; a +1C
L_841B:
	ld de,00020h		;841b   ; la siguiente...
	add ix,de		;841e   ; ...+32
	djnz L_83DD		;8420   ; quedan
	ret			;8422   ; vuelve
sitio_busca:		; Busca un sitio libre en el campo: 4 intentos en orden y 4 mas, luego 15 al azar (0x8476); si no, 0x8492 con 20
	call azar_c		;8423   ; al azar
	ld bc,00400h		;8426   ; 4 intentos
L_8429:
	push bc			;8429   ; se guarda
	call sitio_prueba		;842a   ; este
	pop bc			;842d   ; la cuenta
	ret c			;842e   ; encontrado
	djnz L_8429		;842f   ; quedan
	ld bc,00401h		;8431   ; 4 mas, C = 1
L_8434:
	push bc			;8434   ; se guarda
	call sitio_prueba		;8435   ; este
	pop bc			;8438   ; la cuenta
	ret c			;8439   ; encontrado
	djnz L_8434		;843a   ; quedan
	call azar_c		;843c   ; al azar
	and 01eh		;843f   ; par, de 0 a 30
	ld d,a			;8441   ; D
	ld b,00fh		;8442   ; 15 intentos
L_8444:
	push bc			;8444   ; se guardan
	push de			;8445
	inc b			;8446   ; B + 4
	inc b			;8447
	inc b			;8448
	inc b			;8449
	call sitio_libre		;844a   ; este
	pop de			;844d   ; se recuperan
	pop bc			;844e
	ret c			;844f   ; encontrado
	inc d			;8450   ; dos mas...
	inc d			;8451
	ld a,d			;8452   ; ...de 0 a 30
	and 01eh		;8453
	ld d,a			;8455   ; D
	djnz L_8444		;8456   ; quedan
	ld b,014h		;8458   ; 20
	call sitio_pon		;845a   ; se queda
	ret			;845d   ; vuelve
sitio_prueba:		; Prueba el sitio B (tabla 0x84AC por 0xC270): libre de enemigos (0x84BC, 0x84F3) y su fila (0x84D6) menor que 31; luego 0x8476
	call sitio_de		;845e   ; B = el sitio
	dec b			;8461   ; desde 0
	push bc			;8462   ; se guarda
	call hay_enemigo		;8463   ; hay enemigo?
	pop bc			;8466   ; B
	ret nc			;8467   ; no
	push bc			;8468   ; se guarda
	call sitio_c		;8469   ; 0x84F3
	pop bc			;846c   ; B
	ret nc			;846d   ; no
	push bc			;846e   ; se guarda
	call fila_del_sitio		;846f   ; la fila
	pop bc			;8472   ; B
	cp 01fh		;8473   ; 31 o mas?
	ret nc			;8475   ; no vale
sitio_libre:		; Si la fila D esta libre de los dos enemigos (0x850B) y del otro de 0xC7A0/0xC7C0 (0x852C): +18 = B, +1F = D y acarreo
	push de			;8476   ; se guardan
	push iy		;8477
	push bc			;8479
	call fila_libre		;847a   ; los enemigos
	pop bc			;847d   ; se recuperan
	pop iy		;847e
	pop de			;8480
	ret nc			;8481   ; ocupado
	push ix		;8482   ; se guardan
	push iy		;8484
	push bc			;8486
	push de			;8487
	call otro_fila		;8488   ; el otro
	pop de			;848b   ; se recuperan
	pop bc			;848c
	pop iy		;848d
	pop ix		;848f
	ret nc			;8491   ; ocupado
sitio_pon:		; +18 = B y +1F = D; acarreo
	ld (ix+018h),b		;8492   ; +18
	ld (ix+01fh),d		;8495   ; +1F
	scf			;8498   ; acarreo
	ret			;8499   ; vuelve
sitio_de:		; B = el sitio B - 1 de la tabla 0x84AC (por los bits 2-3 de 0xC270)
	ld a,(0c270h)		;849a   ; 0xC270
	and 00ch		;849d   ; bits 2-3
	ld hl,084ach		;849f   ; la tabla
	call 009f5h		;84a2   ; -> motor suma_a_hl_m | + 0, 4, 8 o 12
	ld a,b			;84a5   ; B...
	dec a			;84a6   ; ...- 1
	call 009f5h		;84a7   ; -> motor suma_a_hl_m | la entrada
	ld b,(hl)			;84aa   ; B
	ret			;84ab   ; vuelve

; ----------------------------------------------------------------------
; DATOS sitios_orden: El orden de los 4 sitios por los bits 2-3 de 0xC270: 4 x
;   4
;   0x84ac..0x84bc  (16 bytes)
DATA_sitios_orden:
	defb 004h,002h,003h,001h	; 84ac
	defb 003h,001h,004h,002h	; 84b0
	defb 002h,004h,001h,003h	; 84b4
	defb 001h,003h,002h,004h	; 84b8

; ======================================================================
; CODIGO 0x84bc..0x8576  (186 bytes)
; ======================================================================


hay_enemigo:		; Acarreo si el enemigo del sitio B (bit 1: 0xCA40; si no, 0xC800) existe (+1)
	push ix		;84bc   ; se guarda
	call enemigo_del_sitio		;84be   ; IX = el del sitio
	ld a,(ix+001h)		;84c1   ; el enemigo
	or a			;84c4   ; 0?
	pop ix		;84c5   ; IX
	ret z			;84c7   ; no hay
	scf			;84c8   ; acarreo
	ret			;84c9   ; vuelve
enemigo_del_sitio:		; IX = 0xC800 si el bit 1 de B es 0, 0xCA40 si no
	bit 1,b		;84ca   ; bit 1?
	ld ix,0c800h		;84cc   ; el primero
	ret z			;84d0   ; 0: ese
	ld ix,0ca40h		;84d1   ; el segundo
	ret			;84d5   ; vuelve
fila_del_sitio:		; D = la fila junto al enemigo del sitio B: su +3 - 2 o, con el bit 0, +3 + 2 x ancho (+9) + 2... (detras)
	push ix		;84d6   ; se guarda
	push bc			;84d8   ; B
	call enemigo_del_sitio		;84d9   ; el enemigo
	pop bc			;84dc   ; B
	ld a,(ix+003h)		;84dd   ; su +3
	sub 002h		;84e0   ; - 2
	ld d,a			;84e2   ; D
	bit 0,b		;84e3   ; bit 0?
	jr nz,L_84F0		;84e5   ; si: delante
	add a,(ix+009h)		;84e7   ; + el ancho...
	add a,(ix+009h)		;84ea   ; ...x 2...
	add a,002h		;84ed   ; ...+ 2
	ld d,a			;84ef   ; D
L_84F0:
	pop ix		;84f0   ; IX
	ret			;84f2   ; vuelve
sitio_c:		; Con C no 0: acarreo; si no, acarreo salvo que el otro (0xC7A0/0xC7C0, 0x853B) este en el sitio B
	ld a,c			;84f3   ; C
	or a			;84f4   ; 0?
	scf			;84f5   ; acarreo
	ret nz			;84f6   ; no 0: vuelve
	push ix		;84f7   ; se guarda
	call el_otro		;84f9   ; el otro?
	jr nc,L_8507		;84fc   ; no hay
	ld a,b			;84fe   ; B
	cp (ix+018h)		;84ff   ; su sitio?
	pop ix		;8502   ; IX
	ret z			;8504   ; el mismo: no
	scf			;8505   ; acarreo
	ret			;8506   ; vuelve
L_8507:
	pop ix		;8507   ; IX
	scf			;8509   ; acarreo
	ret			;850a   ; vuelve
fila_libre:		; Acarreo si la fila D no cae en ninguno de los dos enemigos (0x8517)
	ld iy,0c800h		;850b   ; el primero
	call fila_libre_de		;850f   ; libre?
	ret nc			;8512   ; no
	ld iy,0ca40h		;8513   ; el segundo
fila_libre_de:		; Acarreo si el enemigo IY no existe o la fila D no esta entre su +3 y +3 + 2 x ancho
	ld a,(iy+001h)		;8517   ; el enemigo
	or a			;851a   ; 0?
	scf			;851b   ; acarreo
	ret z			;851c   ; no hay
	ld a,(iy+009h)		;851d   ; el ancho...
	add a,a			;8520   ; ...x 2
	ld c,a			;8521   ; C
	ld a,(iy+003h)		;8522   ; +3
	ld e,a			;8525   ; E
	ld a,d			;8526   ; la fila...
	sub e			;8527   ; ...- +3
	ret c			;8528   ; antes: libre
	cp c			;8529   ; contra el ancho
	ccf			;852a   ; al reves
	ret			;852b   ; vuelve
otro_fila:		; Acarreo si el otro (0x853B) no esta o su +1F no es D
	push de			;852c   ; se guarda
	call el_otro		;852d   ; el otro
	pop de			;8530   ; D
	ccf			;8531   ; al reves
	ret c			;8532   ; no hay: acarreo
	ld a,(ix+01fh)		;8533   ; su +1F
	cp d			;8536   ; D?
	scf			;8537   ; acarreo
	ret nz			;8538   ; distinto
	or a			;8539   ; igual
	ret			;853a   ; vuelve
el_otro:		; IX = el otro de la pareja 0xC7A0/0xC7C0 (0x8545); acarreo si existe (+0)
	call otro_de		;853b   ; el otro
	ld a,(ix+000h)		;853e   ; +0
	or a			;8541   ; 0?
	ret z			;8542   ; no existe
	scf			;8543   ; acarreo
	ret			;8544   ; vuelve
otro_de:		; IX = 0xC7C0 si IX era 0xC7A0; si no, 0xC7A0
	push ix		;8545   ; IX...
	pop hl			;8547   ; ...a HL
	ld ix,0c7a0h		;8548   ; 0xC7A0
	push de			;854c   ; se guarda
	ld de,0c7a0h		;854d   ; 0xC7A0
	or a			;8550   ; sin acarreo
	sbc hl,de		;8551   ; era el?
	pop de			;8553   ; DE
	ret nz			;8554   ; no: ese
	ld ix,0c7c0h		;8555   ; si: 0xC7C0
	ret			;8559   ; vuelve
tres_de:		; A, B y C = los 3 bytes de la entrada A (menos de 18) de la tabla 0x8576; con 18 o mas, 0
	cp 012h		;855a   ; 18 o mas?
	jr nc,L_8572		;855c   ; si: 0
	push hl			;855e   ; se guardan
	push de			;855f
	ld c,a			;8560   ; C = A
	add a,a			;8561   ; x 2
	add a,c			;8562   ; + A: x 3
	ld hl,08576h		;8563   ; la tabla
	ld e,a			;8566   ; E
	ld d,000h		;8567   ; D = 0
	add hl,de			;8569   ; la entrada
	ld a,(hl)			;856a   ; A
	inc hl			;856b   ; siguiente
	ld b,(hl)			;856c   ; B
	inc hl			;856d   ; siguiente
	ld c,(hl)			;856e   ; C
	pop de			;856f   ; se recuperan
	pop hl			;8570
	ret			;8571   ; vuelve
L_8572:
	xor a			;8572   ; 0
	ld b,a			;8573   ; B = 0
	ld c,a			;8574   ; C = 0
	ret			;8575   ; vuelve

; ----------------------------------------------------------------------
; DATOS tres_tabla: Los 3 bytes (A, B, C) de cada una de las 18 entradas de
;   0x855A
;   0x8576..0x85ac  (54 bytes)
DATA_tres_tabla:
	defb 004h,000h,000h	; 8576
	defb 000h,002h,001h	; 8579
	defb 000h,000h,002h	; 857c
	defb 000h,004h,000h	; 857f
	defb 000h,000h,002h	; 8582
	defb 000h,008h,001h	; 8585
	defb 000h,000h,000h	; 8588
	defb 000h,00ah,001h	; 858b
	defb 000h,000h,002h	; 858e
	defb 000h,00ah,001h	; 8591
	defb 000h,000h,002h	; 8594
	defb 000h,00ah,000h	; 8597
	defb 005h,000h,000h	; 859a
	defb 00ah,000h,000h	; 859d
	defb 014h,000h,000h	; 85a0
	defb 005h,000h,000h	; 85a3
	defb 00ah,000h,000h	; 85a6
	defb 014h,000h,000h	; 85a9

; ======================================================================
; CODIGO 0x85ac..0x867f  (211 bytes)
; ======================================================================


parte_viva_g:		; 0x85BE guardando los registros
	push ix		;85ac   ; se guardan
	push iy		;85ae
	push bc			;85b0
	push hl			;85b1
	push de			;85b2
	call parte_viva		;85b3   ; la parte
	pop de			;85b6   ; se recuperan
	pop hl			;85b7
	pop bc			;85b8
	pop iy		;85b9
	pop ix		;85bb
	ret			;85bd   ; vuelve
parte_viva:		; IY = la parte A + 1 del enemigo IX (IX + (A + 1) x 32); acarreo si su +6 es 0
	ld c,a			;85be   ; C = A
	inc c			;85bf   ; + 1
	ld l,c			;85c0   ; L
	ld h,000h		;85c1   ; H = 0
	add hl,hl			;85c3   ; x 32
	add hl,hl			;85c4
	add hl,hl			;85c5
	add hl,hl			;85c6
	add hl,hl			;85c7
	push ix		;85c8   ; el enemigo...
	pop de			;85ca   ; ...a DE
	add hl,de			;85cb   ; + el enemigo
	push hl			;85cc   ; la parte...
	pop iy		;85cd   ; ...a IY
	ld a,(iy+006h)		;85cf   ; +6
	or a			;85d2   ; 0?
	scf			;85d3   ; acarreo
	ret z			;85d4   ; si: vuelve
	xor a			;85d5   ; sin acarreo
	ret			;85d6   ; vuelve
sube_niveles:		; Al acabar el combate: 0x4E07; sin la bandera 0x1132, cada cualidad sube de nivel (hasta 64) mientras su experiencia llegue a la del nivel siguiente: la bandera 0x1093-0x1096 y el aviso 0x0E (0x59C3)
	call 04e07h		;85d7   ; -> pagina1_d1 L_4E07 | 0x4E07
	ld de,01132h		;85da   ; la bandera 0x1132
	call 018c4h		;85dd   ; -> motor lee_variable
	or a			;85e0   ; puesta?
	ret nz			;85e1   ; si: nada
L_85E2:
	ld a,(0ce80h)		;85e2   ; el RANK
	cp 040h		;85e5   ; 64?
	jr z,L_8609		;85e7   ; si: el ultimo
	call 034dah		;85e9   ; -> motor exp_siguiente_vida | la experiencia que pide el siguiente
	ld de,(0ce82h)		;85ec   ; la que tiene
	or a			;85f0   ; sin acarreo
	ex de,hl			;85f1   ; HL = la que tiene
	sbc hl,de		;85f2   ; menos la que pide
	jr c,L_8609		;85f4   ; no llega
	ld hl,0ce80h		;85f6   ; el RANK...
	inc (hl)			;85f9   ; ...+ 1
	ld de,01093h		;85fa   ; la bandera 0x1093
	ld a,001h		;85fd   ; 1
	call 018e1h		;85ff   ; -> motor pon_variable
	ld a,00eh		;8602   ; el aviso 0x0E
	call 059c3h		;8604   ; -> pagina1_d1 aviso | se ensena
	jr L_85E2		;8607   ; otra vez
L_8609:
	ld a,(0ce84h)		;8609   ; STR
	cp 040h		;860c   ; 64?
	jr z,L_8630		;860e   ; si
	call 034eeh		;8610   ; -> motor exp_siguiente_str | la que pide
	ld de,(0ce85h)		;8613   ; la que tiene
	or a			;8617   ; sin acarreo
	ex de,hl			;8618   ; HL
	sbc hl,de		;8619   ; menos
	jr c,L_8630		;861b   ; no llega
	ld hl,0ce84h		;861d   ; STR...
	inc (hl)			;8620   ; ...+ 1
	ld de,01094h		;8621   ; la bandera 0x1094
	ld a,001h		;8624   ; 1
	call 018e1h		;8626   ; -> motor pon_variable
	ld a,00eh		;8629   ; el aviso 0x0E
	call 059c3h		;862b   ; -> pagina1_d1 aviso | se ensena
	jr L_8609		;862e   ; otra vez
L_8630:
	ld a,(0ce87h)		;8630   ; DEF
	cp 040h		;8633   ; 64?
	jr z,L_8657		;8635   ; si
	call 034feh		;8637   ; -> motor exp_siguiente_def | la que pide
	ld de,(0ce88h)		;863a   ; la que tiene
	or a			;863e   ; sin acarreo
	ex de,hl			;863f   ; HL
	sbc hl,de		;8640   ; menos
	jr c,L_8657		;8642   ; no llega
	ld hl,0ce87h		;8644   ; DEF...
	inc (hl)			;8647   ; ...+ 1
	ld de,01095h		;8648   ; la bandera 0x1095
	ld a,001h		;864b   ; 1
	call 018e1h		;864d   ; -> motor pon_variable
	ld a,00eh		;8650   ; el aviso 0x0E
	call 059c3h		;8652   ; -> pagina1_d1 aviso | se ensena
	jr L_8630		;8655   ; otra vez
L_8657:
	ld a,(0ce8ah)		;8657   ; SPD
	cp 040h		;865a   ; 64?
	jr z,L_867E		;865c   ; si
	call 0350eh		;865e   ; -> motor exp_siguiente_spd | la que pide
	ld de,(0ce8bh)		;8661   ; la que tiene
	or a			;8665   ; sin acarreo
	ex de,hl			;8666   ; HL
	sbc hl,de		;8667   ; menos
	jr c,L_867E		;8669   ; no llega
	ld hl,0ce8ah		;866b   ; SPD...
	inc (hl)			;866e   ; ...+ 1
	ld de,01096h		;866f   ; la bandera 0x1096
	ld a,001h		;8672   ; 1
	call 018e1h		;8674   ; -> motor pon_variable
	ld a,00eh		;8677   ; el aviso 0x0E
	call 059c3h		;8679   ; -> pagina1_d1 aviso | se ensena
	jr L_8657		;867c   ; otra vez
L_867E:
	ret			;867e   ; vuelve

; ----------------------------------------------------------------------
; DATOS ret_867F: Un ret suelto (0xC9)
;   0x867f..0x8680  (1 bytes)
DATA_ret_867F:
	defb 0c9h	; 867f

; ======================================================================
; CODIGO 0x8680..0x878a  (266 bytes)
; ======================================================================


cualidades:		; STR, DEF y SPD de sus niveles a 0xC2C5, 0xC2C7 y 0xC2C6
	ld a,(0ce84h)		;8680   ; nivel de STR
	call 034e6h		;8683   ; -> motor str_de_nivel | STR
	ld (0c2c5h),a		;8686   ; 0xC2C5
	ld a,(0ce87h)		;8689   ; nivel de DEF
	call 034f6h		;868c   ; -> motor def_de_nivel | DEF
	ld (0c2c7h),a		;868f   ; 0xC2C7
	ld a,(0ce8ah)		;8692   ; nivel de SPD
	call 03506h		;8695   ; -> motor spd_de_nivel | SPD
	ld (0c2c6h),a		;8698   ; 0xC2C6
	ret			;869b   ; vuelve
niveles_pedidos:		; Las variables 0x2052-0x2055 ponen el RANK, STR, DEF y SPD (si no son 0, y vuelven a 0); si cambio alguno, las cualidades (0x8680)
	ld c,000h		;869c   ; C = 0: nada
	ld de,02052h		;869e   ; 0x2052
	call 018c4h		;86a1   ; -> motor lee_variable
	or a			;86a4   ; 0?
	jr z,L_86B0		;86a5   ; si
	ld c,001h		;86a7   ; C = 1
	ld (0ce80h),a		;86a9   ; el RANK
	xor a			;86ac   ; 0
	call 018e1h		;86ad   ; -> motor pon_variable | la variable a 0
L_86B0:
	inc de			;86b0   ; 0x2053
	call 018c4h		;86b1   ; -> motor lee_variable
	or a			;86b4   ; 0?
	jr z,L_86C0		;86b5   ; si
	ld c,001h		;86b7   ; C = 1
	ld (0ce84h),a		;86b9   ; STR
	xor a			;86bc   ; 0
	call 018e1h		;86bd   ; -> motor pon_variable | la variable a 0
L_86C0:
	inc de			;86c0   ; 0x2054
	call 018c4h		;86c1   ; -> motor lee_variable
	or a			;86c4   ; 0?
	jr z,L_86D0		;86c5   ; si
	ld c,001h		;86c7   ; C = 1
	ld (0ce87h),a		;86c9   ; DEF
	xor a			;86cc   ; 0
	call 018e1h		;86cd   ; -> motor pon_variable | la variable a 0
L_86D0:
	inc de			;86d0   ; 0x2055
	call 018c4h		;86d1   ; -> motor lee_variable
	or a			;86d4   ; 0?
	jr z,L_86E0		;86d5   ; si
	ld c,001h		;86d7   ; C = 1
	ld (0ce8ah),a		;86d9   ; SPD
	xor a			;86dc   ; 0
	call 018e1h		;86dd   ; -> motor pon_variable | la variable a 0
L_86E0:
	inc de			;86e0   ; siguiente
	ld a,c			;86e1   ; cambio?
	or a			;86e2   ; 0?
	ret z			;86e3   ; no: vuelve
	call cualidades		;86e4   ; las cualidades
	ret			;86e7   ; vuelve
accion_hace:		; Lo que eligio el jugador (0xC2AA): 0 un arma (la variable 0x20AA = 0xC2A5, 0x87CF), 1 el arma (0x87D8), 2 una medicina (0x870F), 3 una opcion (0x87A5); antes, los danos a 0 y 0xC2C9 = 0; con 0xC2F0 no hace las que no son medicina
	call danos_cero		;86e8   ; los danos a 0
	xor a			;86eb   ; 0
	ld (0c2c9h),a		;86ec   ; 0xC2C9 = 0
	call segundo_marca		;86ef   ; el segundo igual
	ld a,(0c2aah)		;86f2   ; lo elegido
	cp 002h		;86f5   ; 2: medicina?
	jr z,medicina_usa		;86f7   ; si
	ld a,(0c2f0h)		;86f9   ; 0xC2F0
	or a			;86fc   ; 0?
	ret nz			;86fd   ; no: nada
	ld a,(0c2aah)		;86fe   ; lo elegido
	or a			;8701   ; 0?
	jp z,arma_elige		;8702   ; arma
	dec a			;8705   ; 1?
	jp z,dispara		;8706   ; el arma
	dec a			;8709   ; 2...
	dec a			;870a   ; ...3?
	jp z,opcion_usa		;870b   ; opcion
	ret			;870e   ; vuelve
medicina_usa:		; La medicina 0xC2A5: 0x16 la vida (una menos, la barra y 0x4F91), 0x17 0xC218 = 0, 0x18 0xC765 = 0
	ld a,(0c2a5h)		;870f   ; el objeto
	cp 016h		;8712   ; 0x16?
	jr z,L_872F		;8714   ; si
	cp 017h		;8716   ; 0x17?
	jr z,L_8727		;8718   ; si
	cp 018h		;871a   ; 0x18?
	jr z,L_871F		;871c   ; si
	ret			;871e   ; vuelve
L_871F:
	call gasta_c		;871f   ; una menos
	xor a			;8722   ; 0
	ld (0c765h),a		;8723   ; 0xC765 = 0
	ret			;8726   ; vuelve
L_8727:
	call gasta_c		;8727   ; una menos
	xor a			;872a   ; 0
	ld (0c218h),a		;872b   ; 0xC218 = 0
	ret			;872e   ; vuelve
L_872F:
	call gasta_c		;872f   ; una menos
	ld a,001h		;8732   ; 1
	call 026ebh		;8734   ; -> motor barra_vida_tope | la barra
	call 04f91h		;8737   ; -> pagina1_d1 L_4F91 | 0x4F91
	ret			;873a   ; vuelve
gasta_c:		; Una menos del objeto 0xC2A5 (su +1/+2, sin bajar de 0); Z si queda a 0
	call objeto_elegido		;873b   ; HL = su +4
	dec hl			;873e   ; +3...
	dec hl			;873f   ; ...+2
	ld d,(hl)			;8740   ; la cuenta...
	dec hl			;8741   ; +1
	ld e,(hl)			;8742   ; ...en DE
	ld a,e			;8743   ; E...
	or d			;8744   ; ...o D?
	jr z,L_8748		;8745   ; 0: se queda
	dec de			;8747   ; una menos
L_8748:
	ld (hl),e			;8748   ; la cuenta...
	inc hl			;8749
	ld (hl),d			;874a   ; ...guardada
	ld a,d			;874b   ; 0?
	or e			;874c
	ret			;874d   ; vuelve
sin_ninguno:		; Si quedo a 0 (Z): +0 del objeto a 0 (ya no lo tiene)
	ret nz			;874e   ; no: vuelve
	dec hl			;874f   ; +1...
	dec hl			;8750   ; ...+0
	ld (hl),000h		;8751   ; ya no lo tiene
	ret			;8753   ; vuelve
opcion_quita:		; La opcion 0xC2A5 sale de sus casillas (0xC155-0xC157 a 0xFF) y la bandera 0x1400 + opcion a 0
	ld a,(0c2a5h)		;8754   ; la opcion
	push af			;8757   ; se guarda
	ld hl,0c155h		;8758   ; las casillas de opcion
	ld b,003h		;875b   ; 3
L_875D:
	cp (hl)			;875d   ; esta?
	call z,casilla_vacia		;875e   ; si: vacia
	inc hl			;8761   ; la siguiente
	djnz L_875D		;8762   ; quedan
	inc hl			;8764   ; HL + 1
	pop af			;8765   ; la opcion
	push af			;8766   ; se guarda
	ld l,a			;8767   ; L
	ld h,000h		;8768   ; H = 0
	ld de,01400h		;876a   ; 0x1400...
	add hl,de			;876d   ; ...+ la opcion
	ex de,hl			;876e   ; DE = la bandera
	xor a			;876f   ; 0
	call 018e1h		;8770   ; -> motor pon_variable | la bandera a 0
	pop af			;8773   ; A
	ret			;8774   ; vuelve
casilla_vacia:		; (HL) = 0xFF
	ld (hl),0ffh		;8775   ; vacia
	ret			;8777   ; vuelve
arma_uso:		; El arma 0xC2A5 suma un uso (+3/+4, sin pasarse de 0xFFFF) y su +6 = curva 3 de (usos / 256) x 100
	ld a,(0c2a5h)		;8778   ; el arma
	call objeto_elegido		;877b   ; DE = sus usos, HL = su +4
	inc de			;877e   ; uno mas
	ld a,d			;877f   ; D...
	or e			;8780   ; ...o E?
	ret z			;8781   ; se paso: nada
	ld (hl),d			;8782   ; los usos...
	dec hl			;8783
	ld (hl),e			;8784   ; ...guardados
	push hl			;8785   ; se guarda
	ex de,hl			;8786   ; HL = los usos
	call hl_a_registro		;8787   ; r0 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_878A: Registro del interprete: r0 = HL / 256
;   0x878a..0x878b  (1 bytes)
DATA_arg_878A:
	defb 000h	; 878a

; ======================================================================
; CODIGO 0x878b..0x878e  (3 bytes)
; ======================================================================


	call cuenta		;878b   ; r1 = funcion 3 de r0

; ----------------------------------------------------------------------
; DATOS arg_878E: Orden del interprete (0x9475): r1 = funcion 3 de r0
;   0x878e..0x8790  (2 bytes)
DATA_arg_878E:
	defb 031h,050h	; 878e

; ======================================================================
; CODIGO 0x8790..0x8796  (6 bytes)
; ======================================================================


	ld hl,06400h		;8790
	call hl_a_registro		;8793   ; r2 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_8796: Registro del interprete: r2 = HL / 256
;   0x8796..0x8797  (1 bytes)
DATA_arg_8796:
	defb 002h	; 8796

; ======================================================================
; CODIGO 0x8797..0x879a  (3 bytes)
; ======================================================================


	call cuenta		;8797   ; r3 = r1 x r2

; ----------------------------------------------------------------------
; DATOS arg_879A: Orden del interprete (0x9475): r3 = r1 x r2
;   0x879a..0x879c  (2 bytes)
DATA_arg_879A:
	defb 023h,031h	; 879a

; ======================================================================
; CODIGO 0x879c..0x879f  (3 bytes)
; ======================================================================


	call registro_a_byte		;879c   ; A = r3 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_879F: Registro del interprete: A = r3 (entero, 255 como mucho)
;   0x879f..0x87a0  (1 bytes)
DATA_arg_879F:
	defb 003h	; 879f

; ======================================================================
; CODIGO 0x87a0..0x8868  (200 bytes)
; ======================================================================


	pop hl			;87a0   ; HL = +4
	inc hl			;87a1   ; +5...
	inc hl			;87a2   ; ...+6
	ld (hl),a			;87a3   ; = el resultado
	ret			;87a4   ; vuelve
opcion_usa:		; La opcion 0xC2A5: gasta una (0x873B) y si no quedan sale (0x874E, 0x8754); las 0x0C-0x0E: 0xC2C9 = 1 y 0x87E9; las 0x12 y 0x13: 0xC2F2 = 0 o 1 (0x8815); la 0x14: 0x7E35
	ld a,(0c2a5h)		;87a5   ; la opcion
	push af			;87a8   ; se guarda
	call gasta_c		;87a9   ; una menos
	call sin_ninguno		;87ac   ; ninguna?
	call z,opcion_quita		;87af   ; sale
	pop af			;87b2   ; la opcion
	cp 00fh		;87b3   ; menos de 0x0F?
	jr c,L_87C8		;87b5   ; si
	cp 012h		;87b7   ; menos de 0x12?
	ret c			;87b9   ; si: nada
	cp 014h		;87ba   ; 0x12 o 0x13?
	call c,opcion_12		;87bc   ; 0xC2F2
	cp 014h		;87bf   ; 0x14?
	jr z,L_87C4		;87c1   ; si
	ret			;87c3   ; vuelve
L_87C4:
	call 07e35h		;87c4   ; -> pagina1_d1 desaparecen | 0x7E35
	ret			;87c7   ; vuelve
L_87C8:
	ld a,001h		;87c8   ; 1
	ld (0c2c9h),a		;87ca   ; 0xC2C9 = 1
	jr disparo_hace		;87cd   ; y 0x87E9
arma_elige:		; La variable 0x20AA = el arma 0xC2A5 y dispara (0x87D8)
	ld a,(0c2a5h)		;87cf   ; el arma
	ld de,020aah		;87d2   ; la variable 0x20AA
	call 018e1h		;87d5   ; -> motor pon_variable
dispara:		; 0xC2C9 = 0, una bala menos (0x873B), 0x87E9 y el uso del arma (0x8778)
	xor a			;87d8   ; 0
	ld (0c2c9h),a		;87d9   ; 0xC2C9 = 0
	ld a,(0c2a5h)		;87dc   ; el arma
	call gasta_c		;87df   ; una bala menos
	call disparo_hace		;87e2   ; el disparo
	call arma_uso		;87e5   ; un uso mas
	ret			;87e8   ; vuelve
disparo_hace:		; 0xD6E4 = 0x40 y 0x89D2 con IY = 0xC780; luego 0x87F5
	ld a,040h		;87e9   ; 0x40
	ld (0d6e4h),a		;87eb   ; 0xD6E4
	ld iy,0c780h		;87ee   ; IY = 0xC780
	call disparo_resuelve		;87f2   ; 0x89D2
disparo_otros:		; 0xC2C9 = 0, 0xD6E4 = 0x20 y 0x89D2 con 0xC7A0 y con 0xC7C0 si existen
	xor a			;87f5   ; 0
	ld (0c2c9h),a		;87f6   ; 0xC2C9 = 0
	ld a,020h		;87f9   ; 0x20
	ld (0d6e4h),a		;87fb   ; 0xD6E4
	ld iy,0c7a0h		;87fe   ; IY = 0xC7A0
	ld a,(0c7a0h)		;8802   ; existe?
	or a			;8805   ; 0?
	call nz,disparo_resuelve		;8806   ; si: 0x89D2
	ld iy,0c7c0h		;8809   ; IY = 0xC7C0
	ld a,(0c7c0h)		;880d   ; existe?
	or a			;8810   ; 0?
	ret z			;8811   ; no: vuelve
	jp disparo_resuelve		;8812   ; 0x89D2
opcion_12:		; 0xC2F2 = A - 0x12
	sub 012h		;8815   ; - 0x12
	ld (0c2f2h),a		;8817   ; 0xC2F2
	ret			;881a   ; vuelve
segundo_marca:		; Con dos iguales, 0xCA5C = 1
	ld a,(0c766h)		;881b   ; dos iguales?
	or a			;881e   ; 0?
	ret z			;881f   ; no
	ld a,001h		;8820   ; 1
	ld (0ca5ch),a		;8822   ; 0xCA5C = 1
	ret			;8825   ; vuelve
menor_de_dos:		; 0xD6E0 = el menor de lo que da 0x883E para el primero y el segundo enemigo
	ld ix,0c800h		;8826   ; el primero
	call valor_enemigo		;882a   ; su valor
	push af			;882d   ; se guarda
	ld ix,0ca40h		;882e   ; el segundo
	call valor_enemigo		;8832   ; su valor
	pop bc			;8835   ; B = el del primero
	cp b			;8836   ; menor?
	jr c,L_883A		;8837   ; si
	ld a,b			;8839   ; el del primero
L_883A:
	ld (0d6e0h),a		;883a   ; 0xD6E0
	ret			;883d   ; vuelve
valor_enemigo:		; A = 0xFF si el enemigo IX no existe; si existe, lo que calcula 0x884C (0xD6E0)
	ld a,(ix+001h)		;883e   ; el enemigo
	or a			;8841   ; 0?
	ld a,0ffh		;8842   ; 0xFF
	ret z			;8844   ; no existe
	call acierto_calcula		;8845   ; la cuenta
	ld a,(0d6e0h)		;8848   ; el resultado
	ret			;884b   ; vuelve
acierto_calcula:		; 0xD6E0 = la cuenta de un disparo (IY: el que dispara, su arma en +10) contra el enemigo IX: con el bit 5 de 0xD6E4 o las armas 0x0C-0x0E, por la tabla 0x898F (0x890D); si no, con los tres bytes del arma (0x855A), STR, la distancia (0x8EB2) y la ficha del enemigo
	ld a,(0d6e4h)		;884c   ; 0xD6E4
	and 020h		;884f   ; bit 5?
	jp nz,acierto_tabla		;8851   ; si
	ld a,(iy+010h)		;8854   ; el arma
	sub 00ch		;8857   ; - 0x0C
	cp 003h		;8859   ; 0x0C-0x0E?
	jp c,acierto_por_tabla		;885b   ; si
	ld a,(iy+010h)		;885e   ; el arma
	push af			;8861   ; se guarda
	call tres_de		;8862   ; sus tres bytes
	call byte_a_registro		;8865   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8868: Registro del interprete: r0 = A (entero)
;   0x8868..0x8869  (1 bytes)
DATA_arg_8868:
	defb 000h	; 8868

; ======================================================================
; CODIGO 0x8869..0x8870  (7 bytes)
; ======================================================================


	pop af			;8869   ; el arma
	call nada_8390		;886a   ; nada
	call byte_a_registro		;886d   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8870: Registro del interprete: r1 = A (entero)
;   0x8870..0x8871  (1 bytes)
DATA_arg_8870:
	defb 001h	; 8870

; ======================================================================
; CODIGO 0x8871..0x8874  (3 bytes)
; ======================================================================


	call cuenta		;8871   ; r4 = funcion 11 de r1

; ----------------------------------------------------------------------
; DATOS arg_8874: Orden del interprete (0x9475): r4 = funcion 11 de r1
;   0x8874..0x8876  (2 bytes)
DATA_arg_8874:
	defb 0b4h,051h	; 8874

; ======================================================================
; CODIGO 0x8876..0x8879  (3 bytes)
; ======================================================================


	call cuenta		;8876   ; r5 = r0 x r4

; ----------------------------------------------------------------------
; DATOS arg_8879: Orden del interprete (0x9475): r5 = r0 x r4
;   0x8879..0x887b  (2 bytes)
DATA_arg_8879:
	defb 045h,030h	; 8879

; ======================================================================
; CODIGO 0x887b..0x8881  (6 bytes)
; ======================================================================


	ld a,(0c2c5h)		;887b   ; STR
	call byte_a_registro		;887e   ; r2 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8881: Registro del interprete: r2 = A (entero)
;   0x8881..0x8882  (1 bytes)
DATA_arg_8881:
	defb 002h	; 8881

; ======================================================================
; CODIGO 0x8882..0x8885  (3 bytes)
; ======================================================================


	call cuenta		;8882   ; r3 = r5 + r2

; ----------------------------------------------------------------------
; DATOS arg_8885: Orden del interprete (0x9475): r3 = r5 + r2
;   0x8885..0x8887  (2 bytes)
DATA_arg_8885:
	defb 023h,005h	; 8885

; ======================================================================
; CODIGO 0x8887..0x88b2  (43 bytes)
; ======================================================================


	ld a,(iy+010h)		;8887   ; el arma
	call arma_tamano		;888a   ; B y C: la distancia
	ld a,b			;888d   ; B...
	add a,c			;888e   ; ...+ C
	cp 002h		;888f   ; 2?
	ld h,004h		;8891   ; 1
	jr z,L_88A5		;8893   ; si
	cp 004h		;8895   ; 4?
	ld h,006h		;8897   ; 1,5
	jr z,L_88A5		;8899   ; si
	cp 005h		;889b   ; 5?
	ld h,007h		;889d   ; 1,75
	jr z,L_88A5		;889f   ; si
	cp 006h		;88a1   ; 6?
	ld h,008h		;88a3   ; 2
L_88A5:
	ld l,000h		;88a5   ; HL = H x 256...
	srl h		;88a7   ; .../ 4
	rr l		;88a9
	srl h		;88ab
	rr l		;88ad
	call hl_a_registro		;88af   ; r5 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_88B2: Registro del interprete: r5 = HL / 256
;   0x88b2..0x88b3  (1 bytes)
DATA_arg_88B2:
	defb 005h	; 88b2

; ======================================================================
; CODIGO 0x88b3..0x88b6  (3 bytes)
; ======================================================================


	call cuenta		;88b3   ; r3 = r3 / r5

; ----------------------------------------------------------------------
; DATOS arg_88B6: Orden del interprete (0x9475): r3 = r3 / r5
;   0x88b6..0x88b8  (2 bytes)
DATA_arg_88B6:
	defb 053h,043h	; 88b6

; ======================================================================
; CODIGO 0x88b8..0x88bb  (3 bytes)
; ======================================================================


	call registro_a_byte		;88b8   ; A = r3 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_88BB: Registro del interprete: A = r3 (entero, 255 como mucho)
;   0x88bb..0x88bc  (1 bytes)
DATA_arg_88BB:
	defb 003h	; 88bb

; ======================================================================
; CODIGO 0x88bc..0x88c5  (9 bytes)
; ======================================================================


	ld (0d6e0h),a		;88bc   ; 0xD6E0
L_88BF:
	ld a,(0d6e0h)		;88bf   ; 0xD6E0
	call byte_a_registro		;88c2   ; r3 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_88C5: Registro del interprete: r3 = A (entero)
;   0x88c5..0x88c6  (1 bytes)
DATA_arg_88C5:
	defb 003h	; 88c5

; ======================================================================
; CODIGO 0x88c6..0x88ed  (39 bytes)
; ======================================================================


	ld a,(iy+010h)		;88c6   ; el arma
	call tres_de		;88c9   ; sus tres bytes
	push bc			;88cc   ; se guardan
	ld a,(ix+001h)		;88cd   ; el enemigo
	ld c,003h		;88d0   ; la palabra 3 de su ficha
	call ficha_palabra		;88d2   ; HL
	pop bc			;88d5   ; C
	ret c			;88d6   ; no tiene: vuelve
	ld b,000h		;88d7   ; B = 0
	add hl,bc			;88d9   ; + C
	ld a,(hl)			;88da   ; el byte
	push af			;88db   ; se guarda
	ex af,af'			;88dc   ; A'
	ld a,(iy+010h)		;88dd   ; el arma
	cp 00ch		;88e0   ; 0x0C o mas?
	jr nc,L_88E9		;88e2   ; si
	ex af,af'			;88e4   ; el byte
	inc a			;88e5   ; + 1
	ld (0c2f8h),a		;88e6   ; 0xC2F8
L_88E9:
	pop af			;88e9   ; el byte
	call byte_a_registro		;88ea   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_88ED: Registro del interprete: r0 = A (entero)
;   0x88ed..0x88ee  (1 bytes)
DATA_arg_88ED:
	defb 000h	; 88ed

; ======================================================================
; CODIGO 0x88ee..0x88f1  (3 bytes)
; ======================================================================


	call cuenta		;88ee   ; r1 = r3 x r0

; ----------------------------------------------------------------------
; DATOS arg_88F1: Orden del interprete (0x9475): r1 = r3 x r0
;   0x88f1..0x88f3  (2 bytes)
DATA_arg_88F1:
	defb 001h,033h	; 88f1

; ======================================================================
; CODIGO 0x88f3..0x88f8  (5 bytes)
; ======================================================================


	ld a,0ffh		;88f3
	call byte_a_registro		;88f5   ; r2 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_88F8: Registro del interprete: r2 = A (entero)
;   0x88f8..0x88f9  (1 bytes)
DATA_arg_88F8:
	defb 002h	; 88f8

; ======================================================================
; CODIGO 0x88f9..0x88fc  (3 bytes)
; ======================================================================


	call cuenta		;88f9   ; r4 = r1 / r2

; ----------------------------------------------------------------------
; DATOS arg_88FC: Orden del interprete (0x9475): r4 = r1 / r2
;   0x88fc..0x88fe  (2 bytes)
DATA_arg_88FC:
	defb 024h,041h	; 88fc

; ======================================================================
; CODIGO 0x88fe..0x8901  (3 bytes)
; ======================================================================


	call registro_a_byte		;88fe   ; A = r4 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_8901: Registro del interprete: A = r4 (entero, 255 como mucho)
;   0x8901..0x8902  (1 bytes)
DATA_arg_8901:
	defb 004h	; 8901

; ======================================================================
; CODIGO 0x8902..0x891c  (26 bytes)
; ======================================================================


	ld (0d6e0h),a		;8902   ; 0xD6E0 = el resultado
	ret			;8905   ; vuelve
acierto_tabla:		; Con el bit 5 de 0xD6E4: la entrada arma - 0x0C de la tabla 0x898F (0x890D)
	ld a,(iy+010h)		;8906   ; el arma
	sub 00ch		;8909   ; - 0x0C
	jr acierto_por_tabla		;890b   ; a la tabla
acierto_por_tabla:		; Con la entrada A de la tabla 0x898F (4 bytes: D, E, B, C): la cuenta de 0x8978 y 0x8957, sin pasar de r8; luego con la palabra 0 y 2 de la ficha del enemigo (0x8926, 0x89C7): r4 = curva 15 de su diferencia x r7 a 0xD6E0
	call tabla_898f		;890d   ; D, E, B y C
	push bc			;8910   ; se guardan
	push de			;8911
	call L_8978		;8912   ; 0x8978
	pop de			;8915   ; DE
	call acierto_cuenta		;8916   ; 0x8957
	call cuenta		;8919   ; compara r7 con r8

; ----------------------------------------------------------------------
; DATOS arg_891C: Orden del interprete (0x9475): compara r7 con r8
;   0x891c..0x891e  (2 bytes)
DATA_arg_891C:
	defb 080h,067h	; 891c

; ======================================================================
; CODIGO 0x891e..0x8924  (6 bytes)
; ======================================================================


	jp p,L_8926		;891e
	call cuenta		;8921   ; r7 = r8

; ----------------------------------------------------------------------
; DATOS arg_8924: Orden del interprete (0x9475): r7 = r8
;   0x8924..0x8926  (2 bytes)
DATA_arg_8924:
	defb 007h,028h	; 8924

; ======================================================================
; CODIGO 0x8926..0x8938  (18 bytes)
; ======================================================================


L_8926:
	ld c,000h		;8926   ; la palabra 0...
	call ficha_palabra		;8928   ; ...de la ficha
	jr c,L_8932		;892b   ; no tiene
	ld a,(hl)			;892d   ; su byte
	or a			;892e   ; 0?
	jr nz,L_8932		;892f   ; no
	inc a			;8931   ; 1
L_8932:
	call ficha_byte_2		;8932   ; la palabra 2
	call byte_a_registro		;8935   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8938: Registro del interprete: r0 = A (entero)
;   0x8938..0x8939  (1 bytes)
DATA_arg_8938:
	defb 000h	; 8938

; ======================================================================
; CODIGO 0x8939..0x893d  (4 bytes)
; ======================================================================


	pop af			;8939   ; el otro
	call byte_a_registro		;893a   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_893D: Registro del interprete: r1 = A (entero)
;   0x893d..0x893e  (1 bytes)
DATA_arg_893D:
	defb 001h	; 893d

; ======================================================================
; CODIGO 0x893e..0x8941  (3 bytes)
; ======================================================================


	call cuenta		;893e   ; r2 = r0 - r1

; ----------------------------------------------------------------------
; DATOS arg_8941: Orden del interprete (0x9475): r2 = r0 - r1
;   0x8941..0x8943  (2 bytes)
DATA_arg_8941:
	defb 012h,010h	; 8941

; ======================================================================
; CODIGO 0x8943..0x8946  (3 bytes)
; ======================================================================


	call cuenta		;8943   ; r3 = funcion 15 de r2

; ----------------------------------------------------------------------
; DATOS arg_8946: Orden del interprete (0x9475): r3 = funcion 15 de r2
;   0x8946..0x8948  (2 bytes)
DATA_arg_8946:
	defb 0f3h,052h	; 8946

; ======================================================================
; CODIGO 0x8948..0x894b  (3 bytes)
; ======================================================================


	call cuenta		;8948   ; r4 = r3 x r7

; ----------------------------------------------------------------------
; DATOS arg_894B: Orden del interprete (0x9475): r4 = r3 x r7
;   0x894b..0x894d  (2 bytes)
DATA_arg_894B:
	defb 074h,033h	; 894b

; ======================================================================
; CODIGO 0x894d..0x8950  (3 bytes)
; ======================================================================


	call registro_a_byte		;894d   ; A = r4 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_8950: Registro del interprete: A = r4 (entero, 255 como mucho)
;   0x8950..0x8951  (1 bytes)
DATA_arg_8950:
	defb 004h	; 8950

; ======================================================================
; CODIGO 0x8951..0x895b  (10 bytes)
; ======================================================================


	ld (0d6e0h),a		;8951   ; 0xD6E0
	jp L_88BF		;8954   ; y sigue
acierto_cuenta:		; r3 = D, 0x89AD (acarreo: no sigue), r4 = r2 + r3, r5 = curva 14 de r4, r6 = STR, r7 = r5 x r6...
	ld a,d			;8957   ; D
	call byte_a_registro		;8958   ; r3 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_895B: Registro del interprete: r3 = A (entero)
;   0x895b..0x895c  (1 bytes)
DATA_arg_895B:
	defb 003h	; 895b

; ======================================================================
; CODIGO 0x895c..0x8963  (7 bytes)
; ======================================================================


	call L_89AD		;895c   ; 0x89AD
	ret c			;895f   ; acarreo: vuelve
	call cuenta		;8960   ; r4 = r2 + r3

; ----------------------------------------------------------------------
; DATOS arg_8963: Orden del interprete (0x9475): r4 = r2 + r3
;   0x8963..0x8965  (2 bytes)
DATA_arg_8963:
	defb 034h,002h	; 8963

; ======================================================================
; CODIGO 0x8965..0x8968  (3 bytes)
; ======================================================================


	call cuenta		;8965   ; r5 = funcion 14 de r4

; ----------------------------------------------------------------------
; DATOS arg_8968: Orden del interprete (0x9475): r5 = funcion 14 de r4
;   0x8968..0x896a  (2 bytes)
DATA_arg_8968:
	defb 0e5h,054h	; 8968

; ======================================================================
; CODIGO 0x896a..0x8970  (6 bytes)
; ======================================================================


	call 034e6h		;896a   ; -> motor str_de_nivel | STR
	call byte_a_registro		;896d   ; r6 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8970: Registro del interprete: r6 = A (entero)
;   0x8970..0x8971  (1 bytes)
DATA_arg_8970:
	defb 006h	; 8970

; ======================================================================
; CODIGO 0x8971..0x8974  (3 bytes)
; ======================================================================


	call cuenta		;8971   ; r7 = r5 x r6

; ----------------------------------------------------------------------
; DATOS arg_8974: Orden del interprete (0x9475): r7 = r5 x r6
;   0x8974..0x8976  (2 bytes)
DATA_arg_8974:
	defb 067h,035h	; 8974

; ======================================================================
; CODIGO 0x8976..0x897c  (6 bytes)
; ======================================================================


	or a			;8976
	ret			;8977
L_8978:
	ld a,e			;8978
	call byte_a_registro		;8979   ; r8 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_897C: Registro del interprete: r8 = A (entero)
;   0x897c..0x897d  (1 bytes)
DATA_arg_897C:
	defb 008h	; 897c

; ======================================================================
; CODIGO 0x897d..0x898f  (18 bytes)
; ======================================================================


	ret			;897d
tabla_898f:		; D, E, B y C = los 4 bytes de la entrada A de la tabla 0x898F
	add a,a			;897e   ; x 4
	add a,a			;897f
	ld l,a			;8980   ; L
	ld h,000h		;8981   ; H = 0
	ld de,0898fh		;8983   ; la tabla
	add hl,de			;8986   ; la entrada
	ld d,(hl)			;8987   ; D
	inc hl			;8988   ; siguiente
	ld e,(hl)			;8989   ; E
	inc hl			;898a   ; siguiente
	ld b,(hl)			;898b   ; B
	inc hl			;898c   ; siguiente
	ld c,(hl)			;898d   ; C
	ret			;898e   ; vuelve

; ----------------------------------------------------------------------
; DATOS tabla_898f: Los 4 bytes (D, E, B, C) de 6 entradas que usa 0x890D
;   0x898f..0x89a7  (24 bytes)
DATA_tabla_898f:
	defb 004h,012h,007h,000h	; 898f
	defb 008h,024h,00fh,000h	; 8993
	defb 00ch,038h,019h,000h	; 8997
	defb 00ch,024h,00fh,000h	; 899b
	defb 00ch,038h,023h,000h	; 899f
	defb 00ch,038h,023h,000h	; 89a3

; ----------------------------------------------------------------------
; DATOS sin_trazar_89A7: 6 bytes de codigo que el trazado no alcanza: ld
;   a,0xFF; ld (0xD6E0),a; ret
;   0x89a7..0x89ad  (6 bytes)
DATA_sin_trazar_89A7:
	defb 03eh,0ffh,032h,0e0h,0d6h,0c9h	; 89a7

; ======================================================================
; CODIGO 0x89ad..0x89b1  (4 bytes)
; ======================================================================


L_89AD:
	xor a			;89ad
	call byte_a_registro		;89ae   ; r2 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_89B1: Registro del interprete: r2 = A (entero)
;   0x89b1..0x89b2  (1 bytes)
DATA_arg_89B1:
	defb 002h	; 89b1

; ======================================================================
; CODIGO 0x89b2..0x89b8  (6 bytes)
; ======================================================================


	call ficha_byte_2		;89b2
	call byte_a_registro		;89b5   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_89B8: Registro del interprete: r0 = A (entero)
;   0x89b8..0x89b9  (1 bytes)
DATA_arg_89B8:
	defb 000h	; 89b8

; ======================================================================
; CODIGO 0x89b9..0x89bf  (6 bytes)
; ======================================================================


	ld a,(0ce84h)		;89b9   ; A = 0xCE84 nivel_str (el nivel de STR (la fuerza))
	call byte_a_registro		;89bc   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_89BF: Registro del interprete: r1 = A (entero)
;   0x89bf..0x89c0  (1 bytes)
DATA_arg_89BF:
	defb 001h	; 89bf

; ======================================================================
; CODIGO 0x89c0..0x89c3  (3 bytes)
; ======================================================================


	call cuenta		;89c0   ; r2 = r1 - r0

; ----------------------------------------------------------------------
; DATOS arg_89C3: Orden del interprete (0x9475): r2 = r1 - r0
;   0x89c3..0x89c5  (2 bytes)
DATA_arg_89C3:
	defb 002h,011h	; 89c3

; ======================================================================
; CODIGO 0x89c5..0x8ba5  (480 bytes)
; ======================================================================


	or a			;89c5
	ret			;89c6
ficha_byte_2:		; A = el primer byte de la palabra 2 de la ficha del enemigo IX (acarreo si no tiene)
	ld a,(ix+001h)		;89c7   ; el enemigo
	ld c,002h		;89ca   ; la palabra 2
	call ficha_palabra		;89cc   ; HL
	ret c			;89cf   ; no tiene
	ld a,(hl)			;89d0   ; el byte
	ret			;89d1   ; vuelve
disparo_resuelve:		; Un disparo de IY: el menor de los dos (0x8826), 0x8A40; cada enemigo recibe (0x8A2A); si 0xA5B8 no da acarreo: 0x8A56, los danos (0x9BC0), las partes del primero y del segundo vuelven (0x8AC0) y 0x9C6F
	push ix		;89d2   ; se guardan
	push iy		;89d4
	call menor_de_dos		;89d6   ; el menor
	call sumas_1		;89d9   ; 0x8A40
	pop iy		;89dc   ; se recuperan
	pop ix		;89de
	ld a,(0d6e0h)		;89e0   ; el resultado
	push af			;89e3   ; se guarda
	ld ix,0c800h		;89e4   ; el primero
	call enemigo_recibe		;89e8   ; recibe
	pop af			;89eb   ; el resultado
	ld (0d6e0h),a		;89ec   ; otra vez
	ld a,(0c766h)		;89ef   ; dos iguales?
	or a			;89f2   ; 0?
	ld ix,0ca40h		;89f3   ; el segundo
	call z,enemigo_recibe		;89f7   ; no: recibe
	call alguno_5c9		;89fa   ; 0xA5B8
	ret c			;89fd   ; acarreo: vuelve
	call sumas_2		;89fe   ; 0x8A56
	call danos_suma		;8a01   ; los danos
	ld ix,0c800h		;8a04   ; el primero
	call partes_vuelven		;8a08   ; sus partes
	ld a,(0c766h)		;8a0b   ; dos iguales?
	or a			;8a0e   ; 0?
	ld ix,0ca40h		;8a0f   ; el segundo
	ret nz			;8a13   ; si: vuelve
	call partes_vuelven		;8a14   ; sus partes
	call danos_bit6		;8a17   ; el bit 6
	ret			;8a1a   ; vuelve
disparo_menor:		; El menor de los dos (0x8826) y 0xD6E4 = 0
	push iy		;8a1b   ; se guardan
	push ix		;8a1d
	call menor_de_dos		;8a1f   ; el menor
	pop ix		;8a22   ; se recuperan
	pop iy		;8a24
	xor a			;8a26   ; 0
	ld (0d6e4h),a		;8a27   ; 0xD6E4 = 0
enemigo_recibe:		; Si el enemigo IX existe y no tiene el bit 0 de +1C: 0x8B17, 0x8B54, 0x8D88 y 0x8E38
	ld a,(ix+000h)		;8a2a   ; existe?
	or a			;8a2d   ; 0?
	ret z			;8a2e   ; no: vuelve
	bit 0,(ix+01ch)		;8a2f   ; bit 0 de +1C?
	ret nz			;8a33   ; si: vuelve
	call L_8B17		;8a34   ; 0x8B17
	call dano_reparte		;8a37   ; 0x8B54
	call partes_8da8		;8a3a   ; 0x8D88
	jp sumas_3x		;8a3d   ; 0x8E38
sumas_1:		; 0x8A7E con C = 1 en el primero y (si no son iguales) en el segundo
	ld ix,0c800h		;8a40   ; el primero
	ld c,001h		;8a44   ; C = 1
	call partes_suma4		;8a46   ; sumas
	ld a,(0c766h)		;8a49   ; dos iguales?
	or a			;8a4c   ; 0?
	ret nz			;8a4d   ; si: vuelve
	ld ix,0ca40h		;8a4e   ; el segundo
	ld c,001h		;8a52   ; C = 1
	jr partes_suma4		;8a54   ; sumas
sumas_2:		; 0x8A66 en el primero y (si no son iguales) en el segundo
	ld ix,0c800h		;8a56   ; el primero
	call resta_sumas		;8a5a   ; 0x8A66
	ld a,(0c766h)		;8a5d   ; dos iguales?
	or a			;8a60   ; 0?
	ret nz			;8a61   ; si: vuelve
	ld ix,0ca40h		;8a62   ; el segundo
resta_sumas:		; +1A/+1B del enemigo = lo que tenia menos lo que da 0x8A7E con C = 2
	ld h,(ix+01ah)		;8a66   ; +1A
	ld l,(ix+01bh)		;8a69   ; +1B
	push hl			;8a6c   ; se guarda
	ld c,002h		;8a6d   ; C = 2
	call partes_suma4		;8a6f   ; la suma
	ex de,hl			;8a72   ; DE = la suma
	pop hl			;8a73   ; lo de antes
	or a			;8a74   ; sin acarreo
	sbc hl,de		;8a75   ; menos
	ld (ix+01ah),h		;8a77   ; +1A
	ld (ix+01bh),l		;8a7a   ; +1B
	ret			;8a7d   ; vuelve
partes_suma4:		; +1A/+1B del enemigo IX = la suma de +4 (C con el bit 0) o +14 de sus 16 partes (0x8AA6); HL = la suma
	push iy		;8a7e   ; se guardan
	push ix		;8a80
	push ix		;8a82   ; IY = el enemigo
	pop iy		;8a84
	ld (iy+01ah),000h		;8a86   ; +1A = 0
	ld (iy+01bh),000h		;8a8a   ; +1B = 0
	ld de,00040h		;8a8e   ; +0x40...
	add ix,de		;8a91   ; ...las partes
	ld b,010h		;8a93   ; 16
L_8A95:
	push bc			;8a95   ; se guarda
	call parte_suma4		;8a96   ; esta
	pop bc			;8a99   ; la cuenta
	ld de,00020h		;8a9a   ; la siguiente...
	add ix,de		;8a9d   ; ...+32
	djnz L_8A95		;8a9f   ; quedan
	pop ix		;8aa1   ; se recuperan
	pop iy		;8aa3
	ret			;8aa5   ; vuelve
parte_suma4:		; +1A/+1B del enemigo + el +4 (o +14) de la parte
	ld h,(iy+01ah)		;8aa6   ; +1A
	ld l,(iy+01bh)		;8aa9   ; +1B
	ld e,(ix+004h)		;8aac   ; +4
	bit 0,c		;8aaf   ; bit 0 de C?
	jr nz,L_8AB6		;8ab1   ; si
	ld e,(ix+014h)		;8ab3   ; +14
L_8AB6:
	ld d,000h		;8ab6
	add hl,de			;8ab8
	ld (iy+01ah),h		;8ab9
	ld (iy+01bh),l		;8abc
	ret			;8abf
partes_vuelven:		; Si el enemigo existe: sus 17 bloques de 32 desde +0x20 vuelven a lo guardado (0x8305), 0x4F75 a +34 y +24; si +28 x 0x4C / 256 no llega a +20, 0x7FA4 y, sin el bit 6 de +1C, los bits 6 y 7 y 0x9026
	ld a,(ix+000h)		;8ac0   ; existe?
	or a			;8ac3   ; 0?
	ret z			;8ac4   ; no: vuelve
	push ix		;8ac5   ; se guarda
	ld de,00020h		;8ac7   ; +32
	add ix,de		;8aca   ; sumado
	ld b,011h		;8acc   ; 17
L_8ACE:
	push bc			;8ace   ; se guarda
	call parte_restaura		;8acf   ; vuelve a lo guardado
	pop bc			;8ad2   ; la cuenta
	ld de,00020h		;8ad3   ; el siguiente...
	add ix,de		;8ad6   ; ...+32
	djnz L_8ACE		;8ad8   ; quedan
	pop ix		;8ada   ; IX
	push ix		;8adc   ; se guardan
	push iy		;8ade
	call 04f75h		;8ae0   ; -> pagina1_d1 arma_enemigo_mayor | 0x4F75
	pop iy		;8ae3   ; se recuperan
	pop ix		;8ae5
	ld (ix+034h),a		;8ae7   ; +34
	ld (ix+024h),a		;8aea   ; +24
	ld a,(ix+028h)		;8aed   ; +28
	ld l,a			;8af0   ; L
	ld h,04ch		;8af1   ; x 0x4C
	call 00a3ah		;8af3   ; -> motor multiplica | HL = +28 x 0x4C
	ld a,h			;8af6   ; / 256
	cp (ix+020h)		;8af7   ; contra +20
	ret c			;8afa   ; menos: vuelve
	push ix		;8afb   ; se guardan
	push iy		;8afd
	call 07fa4h		;8aff   ; -> pagina1_d1 ficha_5 | 0x7FA4
	pop iy		;8b02   ; se recuperan
	pop ix		;8b04
	bit 6,(ix+01ch)		;8b06   ; bit 6 de +1C?
	ret nz			;8b0a   ; si: vuelve
	ld a,(ix+01ch)		;8b0b   ; +1C...
	or 0c0h		;8b0e   ; ...con los bits 6 y 7
	ld (ix+01ch),a		;8b10   ; guardado
	call L_9026		;8b13   ; 0x9026
	ret			;8b16   ; vuelve
L_8B17:
	push ix		;8b17
	ld de,00020h		;8b19
	add ix,de		;8b1c
	ld b,011h		;8b1e
partes_guarda_b:		; B partes (0x8B2F)
	push bc			;8b20   ; se guarda
	call parte_a_10		;8b21   ; esta
	pop bc			;8b24   ; la cuenta
	ld de,00020h		;8b25   ; la siguiente...
	add ix,de		;8b28   ; ...+32
	djnz partes_guarda_b		;8b2a   ; quedan
	pop ix		;8b2c   ; IX
	ret			;8b2e   ; vuelve
parte_a_10:		; +0, +6, +3, +2, +4 y +1 de la parte a +10, +16, +13, +12, +14 y +11
	ld a,(ix+000h)		;8b2f   ; +0
	ld (ix+010h),a		;8b32   ; a +10
	ld a,(ix+006h)		;8b35   ; +6
	ld (ix+016h),a		;8b38   ; a +16
	ld a,(ix+003h)		;8b3b   ; +3
	ld (ix+013h),a		;8b3e   ; a +13
	ld a,(ix+002h)		;8b41   ; +2
	ld (ix+012h),a		;8b44   ; a +12
	ld a,(ix+004h)		;8b47   ; +4
	ld (ix+014h),a		;8b4a   ; a +14
	ld a,(ix+001h)		;8b4d   ; +1
	ld (ix+011h),a		;8b50   ; a +11
	ret			;8b53   ; vuelve
dano_reparte:		; El dano del disparo IY en el enemigo IX: 0xD6E5 = IY, 0xD6E0 = 0x8B9F de +23; con 0xC2C9 = 1 a todas las partes (0x8B7C); si no, a las B x C del sitio que da la distancia (0x8EB2, 0x8BDC)
	ld (0d6e5h),iy		;8b54   ; IY
	ld a,(ix+023h)		;8b58   ; +23
	call L_8B9F		;8b5b   ; la cuenta
	ld (0d6e0h),a		;8b5e   ; 0xD6E0
	ld a,(0c2c9h)		;8b61   ; 0xC2C9
	dec a			;8b64   ; 1?
	jp z,dano_todas		;8b65   ; si: a todas
	ld a,(iy+010h)		;8b68   ; el arma
	call arma_tamano		;8b6b   ; B y C
L_8B6E:
	push bc			;8b6e
L_8B6F:
	push bc			;8b6f   ; se guarda
	call dano_en		;8b70   ; una
	pop bc			;8b73   ; la cuenta
	dec b			;8b74   ; una menos
	jr nz,L_8B6F		;8b75   ; quedan
	pop bc			;8b77   ; C
	dec c			;8b78   ; una fila menos
	jr nz,L_8B6E		;8b79   ; quedan
	ret			;8b7b   ; vuelve
dano_todas:		; A las 16 partes del enemigo (0x8C78, IY = el enemigo) y luego 0x8BCD
	push iy		;8b7c   ; se guarda
	push ix		;8b7e   ; IY = el enemigo...
	pop iy		;8b80   ; ...de IX
	push ix		;8b82   ; se guarda
	ld de,00040h		;8b84   ; +0x40...
	add ix,de		;8b87   ; ...las partes
	ld b,010h		;8b89   ; 16
L_8B8B:
	push bc			;8b8b   ; se guarda
	call parte_recibe		;8b8c   ; esta
	pop bc			;8b8f   ; la cuenta
	ld de,00020h		;8b90   ; la siguiente...
	add ix,de		;8b93   ; ...+32
	djnz L_8B8B		;8b95   ; quedan
	pop ix		;8b97   ; IX
	call dano_33		;8b99   ; 0x8BCD
	pop iy		;8b9c   ; IY
	ret			;8b9e   ; vuelve
L_8B9F:
	or a			;8b9f
	jr z,$+41		;8ba0
	call byte_a_registro		;8ba2   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8BA5: Registro del interprete: r0 = A (entero)
;   0x8ba5..0x8ba6  (1 bytes)
DATA_arg_8BA5:
	defb 000h	; 8ba5

; ======================================================================
; CODIGO 0x8ba6..0x8bac  (6 bytes)
; ======================================================================


	ld a,(0d6e0h)		;8ba6
	call byte_a_registro		;8ba9   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8BAC: Registro del interprete: r1 = A (entero)
;   0x8bac..0x8bad  (1 bytes)
DATA_arg_8BAC:
	defb 001h	; 8bac

; ======================================================================
; CODIGO 0x8bad..0x8bb0  (3 bytes)
; ======================================================================


	call cuenta		;8bad   ; r2 = r1 / r0

; ----------------------------------------------------------------------
; DATOS arg_8BB0: Orden del interprete (0x9475): r2 = r1 / r0
;   0x8bb0..0x8bb2  (2 bytes)
DATA_arg_8BB0:
	defb 002h,041h	; 8bb0

; ======================================================================
; CODIGO 0x8bb2..0x8bb5  (3 bytes)
; ======================================================================


	call cuenta		;8bb2   ; r3 = funcion 2 de r2

; ----------------------------------------------------------------------
; DATOS arg_8BB5: Orden del interprete (0x9475): r3 = funcion 2 de r2
;   0x8bb5..0x8bb7  (2 bytes)
DATA_arg_8BB5:
	defb 023h,052h	; 8bb5

; ======================================================================
; CODIGO 0x8bb7..0x8bba  (3 bytes)
; ======================================================================


	call cuenta		;8bb7   ; r4 = r3 x r0

; ----------------------------------------------------------------------
; DATOS arg_8BBA: Orden del interprete (0x9475): r4 = r3 x r0
;   0x8bba..0x8bbc  (2 bytes)
DATA_arg_8BBA:
	defb 004h,033h	; 8bba

; ======================================================================
; CODIGO 0x8bbc..0x8bc2  (6 bytes)
; ======================================================================


	call L_9438		;8bbc
	call cuenta		;8bbf   ; r5 = r4 + r8

; ----------------------------------------------------------------------
; DATOS arg_8BC2: Orden del interprete (0x9475): r5 = r4 + r8
;   0x8bc2..0x8bc4  (2 bytes)
DATA_arg_8BC2:
	defb 085h,004h	; 8bc2

; ======================================================================
; CODIGO 0x8bc4..0x8bc7  (3 bytes)
; ======================================================================


	call registro_a_byte		;8bc4   ; A = r5 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_8BC7: Registro del interprete: A = r5 (entero, 255 como mucho)
;   0x8bc7..0x8bc8  (1 bytes)
DATA_arg_8BC7:
	defb 005h	; 8bc7

; ======================================================================
; CODIGO 0x8bc8..0x8d80  (440 bytes)
; ======================================================================


	ret			;8bc8
L_8BC9:
	ld a,(0d6e0h)		;8bc9
	ret			;8bcc
dano_33:		; +33 del enemigo = +23 - 0xD6E0 (0 si no llega, 0x8D86)
	ld a,(0d6e0h)		;8bcd   ; 0xD6E0
	ld c,a			;8bd0   ; C
	ld a,(ix+023h)		;8bd1   ; +23
	sub c			;8bd4   ; - C
	call c,L_8D86		;8bd5   ; no llega: 0
	ld (ix+033h),a		;8bd8   ; +33
	ret			;8bdb   ; vuelve
dano_en:		; El punto del disparo (IY +1E/+1F) menos el enemigo (+6/+7), mas B y C: si cae en una parte (0x8C41), la parte (0x8C67) recibe (0x8C78) y +33 (0x8BCD)
	ld a,(iy+01fh)		;8bdc   ; +1F del disparo...
	sub (ix+007h)		;8bdf   ; ...- +7
	ld d,a			;8be2   ; D
	ld a,(iy+01eh)		;8be3   ; +1E...
	sub (ix+006h)		;8be6   ; ...- +6
	ld e,a			;8be9   ; E
	dec b			;8bea   ; B - 1
	dec c			;8beb   ; C - 1
	ld a,d			;8bec   ; D...
	add a,b			;8bed   ; ...+ 2 B
	add a,b			;8bee
	ld h,a			;8bef   ; H
	ld a,e			;8bf0   ; E...
	add a,c			;8bf1   ; ...+ 2 C
	add a,c			;8bf2
	ld l,a			;8bf3   ; L
	call parte_alli		;8bf4   ; la parte alli
	ret z			;8bf7   ; ninguna: vuelve
	push iy		;8bf8   ; se guardan
	push ix		;8bfa
	push ix		;8bfc
	call parte_n		;8bfe   ; la parte
	pop iy		;8c01   ; IY = la parte
	call parte_recibe		;8c03   ; recibe
	pop ix		;8c06   ; se recuperan
	pop iy		;8c08
	call dano_33		;8c0a   ; +33
	ret			;8c0d   ; vuelve
parte_en_punto:		; La parte en el punto HL del primero o del segundo enemigo (0x8C20); sin acarreo si hay una
	ld ix,0c800h		;8c0e   ; el primero
	push hl			;8c12   ; se guarda
	call parte_en_enemigo		;8c13   ; alli?
	pop hl			;8c16   ; HL
	ret nc			;8c17   ; si: vuelve
	ld ix,0ca40h		;8c18   ; el segundo
	call parte_en_enemigo		;8c1c   ; alli?
	ret			;8c1f   ; vuelve
parte_en_enemigo:		; Si el enemigo IX existe y HL cae en el: la parte alli (0x8C41); IY = la parte y sin acarreo; acarreo si no
	ld a,(ix+001h)		;8c20   ; existe?
	or a			;8c23   ; 0?
	scf			;8c24   ; acarreo
	ret z			;8c25   ; no: vuelve
	ld a,h			;8c26   ; H...
	sub (ix+007h)		;8c27   ; ...- +7
	ret c			;8c2a   ; antes: no
	ld h,a			;8c2b   ; H
	ld a,l			;8c2c   ; L...
	sub (ix+006h)		;8c2d   ; ...- +6
	ret c			;8c30   ; antes: no
	ld l,a			;8c31   ; L
	call parte_alli		;8c32   ; la parte
	or a			;8c35   ; 0?
	scf			;8c36   ; acarreo
	ret z			;8c37   ; ninguna
	push ix		;8c38   ; se guarda
	call parte_n		;8c3a   ; la parte
	pop iy		;8c3d   ; IY = la parte
	or a			;8c3f   ; sin acarreo
	ret			;8c40   ; vuelve
parte_alli:		; A = la parte del enemigo en el punto HL (0x4C87); 0 si ninguna
	push hl			;8c41   ; se guarda
	call 04c87h		;8c42   ; -> pagina1_d1 parte_en | 0x4C87
	pop hl			;8c45   ; HL
	or a			;8c46   ; 0?
	jr z,L_8C60		;8c47   ; ninguna
	push ix		;8c49   ; se guardan
	push af			;8c4b
	push hl			;8c4c
	call parte_n		;8c4d   ; la parte
	pop hl			;8c50   ; HL
	bit 7,(ix+01ch)		;8c51   ; bit 7 de +1C?
	jr nz,L_8C5B		;8c55   ; si
	ld a,(ix+006h)		;8c57   ; +6
	or a			;8c5a   ; 0?
L_8C5B:
	pop bc			;8c5b
	pop ix		;8c5c
	ld a,b			;8c5e
	ret nz			;8c5f
L_8C60:
	push hl			;8c60
	call 04c7fh		;8c61   ; -> pagina1_d1 L_4C7F
	pop hl			;8c64
	or a			;8c65
	ret			;8c66
parte_n:		; IX = la parte A (IX + (A + 1) x 32)
	inc a			;8c67   ; + 1
	ld l,a			;8c68   ; L
	ld h,000h		;8c69   ; H = 0
	add hl,hl			;8c6b   ; x 32
	add hl,hl			;8c6c
	add hl,hl			;8c6d
	add hl,hl			;8c6e
	add hl,hl			;8c6f
	push ix		;8c70   ; el enemigo...
	pop de			;8c72   ; ...a DE
	add hl,de			;8c73   ; sumado
	push hl			;8c74   ; la parte...
	pop ix		;8c75   ; ...a IX
	ret			;8c77   ; vuelve
parte_recibe:		; La parte IX recibe el disparo si tiene +0E: con el bit 5 de 0xD6E4, 0x8CC7; si no, con +6: 0x7FBB, el bit 7 de +1D, +16 (0x8CA1) y, si queda, las banderas de 0xD6E4 en +1C y 0x7FBF
	ld a,(ix+00eh)		;8c78   ; +0E
	or a			;8c7b   ; 0?
	ret z			;8c7c   ; si: nada
	ld a,(0d6e4h)		;8c7d   ; 0xD6E4
	and 020h		;8c80   ; bit 5?
	jr nz,parte_tocada		;8c82   ; si
	ld a,(ix+006h)		;8c84   ; +6
	or a			;8c87   ; 0?
	ret z			;8c88   ; si: nada
	call 07fbbh		;8c89   ; -> pagina1_d1 L_7FBB | 0x7FBB
	set 7,(ix+01dh)		;8c8c   ; el bit 7 de +1D
	call parte_16		;8c90   ; +16
	ret nz			;8c93   ; NZ: vuelve
	ld a,(0d6e4h)		;8c94   ; 0xD6E4...
	or (ix+01ch)		;8c97   ; ...con +1C
	ld (ix+01ch),a		;8c9a   ; a +1C
	call 07fbfh		;8c9d   ; -> pagina1_d1 L_7FBF | 0x7FBF
	ret			;8ca0   ; vuelve
parte_16:		; Si la parte tiene +0E: +16 = +6 - 0xD6E0 (0 si no llega)
	ld a,(ix+00eh)		;8ca1   ; +0E
	or a			;8ca4   ; 0?
	jr z,L_8CB6		;8ca5   ; si
	ld a,(0d6e0h)		;8ca7   ; 0xD6E0
	ld c,a			;8caa   ; C
	ld a,(ix+006h)		;8cab   ; +6
	sub c			;8cae   ; - C
	call c,L_8D86		;8caf   ; no llega: 0
	ld (ix+016h),a		;8cb2   ; +16
	ret			;8cb5   ; vuelve
L_8CB6:
	or 0ffh		;8cb6
	ret			;8cb8
L_8CB9:
	ld a,(0d6e4h)		;8cb9
	or (ix+01ch)		;8cbc
	res 4,a		;8cbf
	ld (ix+01ch),a		;8cc1
	jp 07fbfh		;8cc4   ; -> pagina1_d1 L_7FBF
parte_tocada:		; La parte IX tocada: si su +6 es 0, 0x8FEA (acarreo: vuelve); si no, 0x7FBB; el bit 7 de +1D, 0x8D23, y si 0x8CFF lo deja, +16 (0x8CA1) y las banderas +1C (0xD6E4, bit 3, sin el 4)
	ld a,(ix+006h)		;8cc7   ; +6
	or a			;8cca   ; 0?
	call z,disparo_especial		;8ccb   ; si: 0x8FEA
	ret c			;8cce   ; acarreo: vuelve
	ld a,(ix+006h)		;8ccf   ; +6
	or a			;8cd2   ; 0?
	call nz,07fbbh		;8cd3   ; -> pagina1_d1 L_7FBB | no: 0x7FBB
	set 7,(ix+01dh)		;8cd6   ; el bit 7 de +1D
	call tocado_apunta		;8cda   ; 0x8D23
	ld b,(iy+001h)		;8cdd   ; B = +1 de IY
	push iy		;8ce0   ; se guarda
	ld iy,(0d6e5h)		;8ce2   ; el disparo
	call disparo_deja		;8ce6   ; lo deja?
	pop iy		;8ce9   ; IY
	ret nc			;8ceb   ; no: vuelve
	call parte_16		;8cec   ; +16
	jr z,L_8CB9		;8cef   ; 0: 0x8CB9
	ld a,(0d6e4h)		;8cf1   ; 0xD6E4...
	or (ix+01ch)		;8cf4   ; ...con +1C...
	or 008h		;8cf7   ; ...y el bit 3
	res 4,a		;8cf9   ; sin el bit 4
	ld (ix+01ch),a		;8cfb   ; +1C
	ret			;8cfe   ; vuelve
disparo_deja:		; Con el arma 0x0F del disparo (IY +10): segun 0x8D76, +9 y +1 de la parte
	ld a,(iy+010h)		;8cff   ; el arma
	cp 00fh		;8d02   ; 0x0F?
	jr nz,L_8D17		;8d04   ; no
	call L_8D76		;8d06   ; 0x8D76
	jr nz,L_8D1D		;8d09   ; NZ
	ld a,(ix+009h)		;8d0b   ; +9
	or a			;8d0e   ; 0?
	jr z,L_8D1D		;8d0f   ; si
	ld a,(ix+001h)		;8d11   ; +1
	or a			;8d14   ; 0?
	jr z,L_8D1D		;8d15   ; si
L_8D17:
	ld (iy+000h),000h		;8d17
	scf			;8d1b
	ret			;8d1c
L_8D1D:
	ld (iy+000h),000h		;8d1d
	or a			;8d21
	ret			;8d22
tocado_apunta:		; Apunta que enemigo (0xC301: 1 o 2) y que parte (0xC302) toco el disparo 0xC7A0 (0x8D50, 0x8D63)
	push iy		;8d23   ; IY...
	pop hl			;8d25   ; ...a HL
	ld de,0c800h		;8d26   ; menos 0xC800
	or a			;8d29   ; sin acarreo
	sbc hl,de		;8d2a   ; HL - 0xC800
	ld a,h			;8d2c   ; el alto...
	srl a		;8d2d   ; .../ 2...
	inc a			;8d2f   ; ...+ 1: 1 o 2
	call tocado_enemigo		;8d30   ; 0xC301
	push ix		;8d33   ; la parte...
	pop hl			;8d35   ; ...a HL
	push iy		;8d36   ; el enemigo...
	pop de			;8d38   ; ...a DE
	or a			;8d39   ; sin acarreo
	sbc hl,de		;8d3a   ; la diferencia
	srl h		;8d3c   ; / 32...
	rr l		;8d3e
	srl h		;8d40
	rr l		;8d42
	ld a,l			;8d44   ; L = la diferencia / 32
	srl a		;8d45
	srl a		;8d47
	srl a		;8d49
	dec a			;8d4b   ; - 1
	call tocado_parte		;8d4c   ; 0xC302
	ret			;8d4f   ; vuelve
tocado_enemigo:		; Si el disparo (0xD6E5) es 0xC7A0: 0xC301 = A
	ld hl,(0d6e5h)		;8d50   ; el disparo
	ld de,0c7a0h		;8d53   ; 0xC7A0?
	or a			;8d56   ; sin acarreo
	sbc hl,de		;8d57   ; compara
	jr nz,L_8D5F		;8d59   ; no
	ld (0c301h),a		;8d5b   ; 0xC301
	ret			;8d5e   ; vuelve
L_8D5F:
	ld (0c303h),a		;8d5f
	ret			;8d62
tocado_parte:		; Si el disparo (0xD6E5) es 0xC7A0: 0xC302 = A
	ld hl,(0d6e5h)		;8d63   ; el disparo
	ld de,0c7a0h		;8d66   ; 0xC7A0?
	or a			;8d69   ; sin acarreo
	sbc hl,de		;8d6a   ; compara
	jr nz,L_8D72		;8d6c   ; no
	ld (0c302h),a		;8d6e   ; 0xC302
	ret			;8d71   ; vuelve
L_8D72:
	ld (0c304h),a		;8d72
	ret			;8d75
L_8D76:
	ld a,b			;8d76
	ld hl,08d80h		;8d77
	ld bc,00006h		;8d7a
	cpir		;8d7d
	ret			;8d7f

; ----------------------------------------------------------------------
; DATOS lista_8d80: 6 bytes: 6, 7, 0x15, 0x12, 0x0B, 0x2A
;   0x8d80..0x8d86  (6 bytes)
DATA_lista_8d80:
	defb 006h,007h,015h,012h,00bh,02ah	; 8d80

; ======================================================================
; CODIGO 0x8d86..0x8dbb  (53 bytes)
; ======================================================================


L_8D86:
	xor a			;8d86
	ret			;8d87
partes_8da8:		; Las 16 partes del enemigo IX (IY = el enemigo) por 0x8DA8
	push iy		;8d88   ; se guardan
	push ix		;8d8a
	push ix		;8d8c   ; IY = el enemigo...
	pop iy		;8d8e   ; ...de IX
	ld de,00040h		;8d90   ; +0x40...
	add ix,de		;8d93   ; ...las partes
	ld b,010h		;8d95   ; 16
L_8D97:
	push bc			;8d97   ; se guarda
	call L_8DA8		;8d98   ; esta
	pop bc			;8d9b   ; la cuenta
	ld de,00020h		;8d9c   ; la siguiente...
	add ix,de		;8d9f   ; ...+32
	djnz L_8D97		;8da1   ; quedan
	pop ix		;8da3   ; se recuperan
	pop iy		;8da5
	ret			;8da7   ; vuelve
L_8DA8:
	ld a,(ix+00eh)		;8da8
	or a			;8dab
	ret z			;8dac
	bit 7,(ix+01dh)		;8dad
	jp z,parte_a_1x		;8db1
	res 7,(ix+01dh)		;8db4
	call byte_a_registro		;8db8   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8DBB: Registro del interprete: r1 = A (entero)
;   0x8dbb..0x8dbc  (1 bytes)
DATA_arg_8DBB:
	defb 001h	; 8dbb

; ======================================================================
; CODIGO 0x8dbc..0x8dc2  (6 bytes)
; ======================================================================


	ld a,(ix+016h)		;8dbc
	call byte_a_registro		;8dbf   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8DC2: Registro del interprete: r0 = A (entero)
;   0x8dc2..0x8dc3  (1 bytes)
DATA_arg_8DC2:
	defb 000h	; 8dc2

; ======================================================================
; CODIGO 0x8dc3..0x8dc6  (3 bytes)
; ======================================================================


	call cuenta		;8dc3   ; r2 = r0 / r1

; ----------------------------------------------------------------------
; DATOS arg_8DC6: Orden del interprete (0x9475): r2 = r0 / r1
;   0x8dc6..0x8dc8  (2 bytes)
DATA_arg_8DC6:
	defb 012h,040h	; 8dc6

; ======================================================================
; CODIGO 0x8dc8..0x8dcb  (3 bytes)
; ======================================================================


	call cuenta		;8dc8   ; r3 = funcion 6 de r2

; ----------------------------------------------------------------------
; DATOS arg_8DCB: Orden del interprete (0x9475): r3 = funcion 6 de r2
;   0x8dcb..0x8dcd  (2 bytes)
DATA_arg_8DCB:
	defb 063h,052h	; 8dcb

; ======================================================================
; CODIGO 0x8dcd..0x8dfe  (49 bytes)
; ======================================================================


	ld a,(ix+00ah)		;8dcd   ; +0A
	call L_8DFB		;8dd0   ; 0x8DFB
	ld (ix+012h),a		;8dd3   ; a +12
	ld a,(ix+008h)		;8dd6   ; +8
	call L_8DFB		;8dd9   ; 0x8DFB
	ld (ix+010h),a		;8ddc   ; a +10
	ld a,(ix+00ch)		;8ddf   ; +0C
	call L_8DFB		;8de2   ; 0x8DFB
	ld (ix+014h),a		;8de5   ; a +14
	ld a,(ix+009h)		;8de8   ; +9
	call L_8DFB		;8deb   ; 0x8DFB
	ld (ix+011h),a		;8dee   ; a +11
	ld a,(ix+00fh)		;8df1   ; +0F
	call L_8DFB		;8df4   ; 0x8DFB
	ld (ix+017h),a		;8df7   ; a +17
	ret			;8dfa   ; vuelve
L_8DFB:
	call byte_a_registro		;8dfb   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8DFE: Registro del interprete: r0 = A (entero)
;   0x8dfe..0x8dff  (1 bytes)
DATA_arg_8DFE:
	defb 000h	; 8dfe

; ======================================================================
; CODIGO 0x8dff..0x8e02  (3 bytes)
; ======================================================================


	call cuenta		;8dff   ; r1 = r0 x r3

; ----------------------------------------------------------------------
; DATOS arg_8E02: Orden del interprete (0x9475): r1 = r0 x r3
;   0x8e02..0x8e04  (2 bytes)
DATA_arg_8E02:
	defb 031h,030h	; 8e02

; ======================================================================
; CODIGO 0x8e04..0x8e0a  (6 bytes)
; ======================================================================


	call L_8E11		;8e04
	call cuenta		;8e07   ; r1 = r1 + r8

; ----------------------------------------------------------------------
; DATOS arg_8E0A: Orden del interprete (0x9475): r1 = r1 + r8
;   0x8e0a..0x8e0c  (2 bytes)
DATA_arg_8E0A:
	defb 081h,001h	; 8e0a

; ======================================================================
; CODIGO 0x8e0c..0x8e0f  (3 bytes)
; ======================================================================


	call registro_a_byte		;8e0c   ; A = r1 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_8E0F: Registro del interprete: A = r1 (entero, 255 como mucho)
;   0x8e0f..0x8e10  (1 bytes)
DATA_arg_8E0F:
	defb 001h	; 8e0f

; ======================================================================
; CODIGO 0x8e10..0x8e17  (7 bytes)
; ======================================================================


	ret			;8e10
L_8E11:
	ld hl,000ffh		;8e11
	call hl_a_registro		;8e14   ; r8 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_8E17: Registro del interprete: r8 = HL / 256
;   0x8e17..0x8e18  (1 bytes)
DATA_arg_8E17:
	defb 008h	; 8e17

; ======================================================================
; CODIGO 0x8e18..0x8ec4  (172 bytes)
; ======================================================================


	ret			;8e18
parte_a_1x:		; +2, +7, +0, +4 y +1 de la parte a +12, +17, +10, +14 y +11
	ld a,(ix+002h)		;8e19   ; +2
	ld (ix+012h),a		;8e1c   ; a +12
	ld a,(ix+007h)		;8e1f   ; +7
	ld (ix+017h),a		;8e22   ; a +17
	ld a,(ix+000h)		;8e25   ; +0
	ld (ix+010h),a		;8e28   ; a +10
	ld a,(ix+004h)		;8e2b   ; +4
	ld (ix+014h),a		;8e2e   ; a +14
	ld a,(ix+001h)		;8e31   ; +1
	ld (ix+011h),a		;8e34   ; a +11
	ret			;8e37   ; vuelve
sumas_3x:		; +30, +31, +32, +34 y +37 del enemigo = la suma de +10, +11, +12, +14 y +17 de sus 16 partes (0x8E70, hasta 255); al acabar IX e IY se cambian
	xor a			;8e38   ; 0
	ld (ix+032h),a		;8e39   ; +32
	ld (ix+037h),a		;8e3c   ; +37
	ld (ix+030h),a		;8e3f   ; +30
	ld (ix+034h),a		;8e42   ; +34
	ld (ix+031h),a		;8e45   ; +31
	push ix		;8e48   ; se guardan
	push iy		;8e4a
	push ix		;8e4c   ; IY = el enemigo...
	pop iy		;8e4e   ; ...de IX
	ld de,00040h		;8e50   ; +0x40...
	add ix,de		;8e53   ; ...las partes
	ld b,010h		;8e55   ; 16
L_8E57:
	push bc			;8e57   ; se guarda
	call parte_suma_3x		;8e58   ; esta
	pop bc			;8e5b   ; la cuenta
	ld de,00020h		;8e5c   ; la siguiente...
	add ix,de		;8e5f   ; ...+32
	djnz L_8E57		;8e61   ; quedan
	pop iy		;8e63   ; se recuperan
	pop ix		;8e65
	push ix		;8e67   ; se cambian...
	push iy		;8e69
	pop iy		;8e6b
	pop ix		;8e6d
	ret			;8e6f   ; vuelve
parte_suma_3x:		; Una parte a las sumas: +17 a +37, +12 a +32, +10 a +30, +11 a +31 y +14 a +34 (255 como mucho, 0x8F58)
	ld a,(ix+017h)		;8e70   ; +17
	ld b,(iy+037h)		;8e73   ; la suma
	add a,b			;8e76   ; sumado
	call c,L_8F58		;8e77   ; pasado: 255
	ld (iy+037h),a		;8e7a   ; +37
	ld a,(ix+012h)		;8e7d   ; +12
	ld b,(iy+032h)		;8e80   ; la suma
	add a,b			;8e83   ; sumado
	call c,L_8F58		;8e84   ; pasado: 255
	ld (iy+032h),a		;8e87   ; +32
	ld a,(ix+010h)		;8e8a   ; +10
	ld b,(iy+030h)		;8e8d   ; la suma
	add a,b			;8e90   ; sumado
	call c,L_8F58		;8e91   ; pasado: 255
	ld (iy+030h),a		;8e94   ; +30
	ld a,(ix+011h)		;8e97   ; +11
	ld b,(iy+031h)		;8e9a   ; la suma
	add a,b			;8e9d   ; sumado
	call c,L_8F58		;8e9e   ; pasado: 255
	ld (iy+031h),a		;8ea1   ; +31
	ld a,(ix+014h)		;8ea4   ; +14
	ld b,(iy+034h)		;8ea7   ; la suma
	add a,b			;8eaa   ; sumado
	call c,L_8F58		;8eab   ; pasado: 255
	ld (iy+034h),a		;8eae   ; +34
	ret			;8eb1   ; vuelve
arma_tamano:		; B y C del arma A (tabla 0x8EC4, 2 bytes por arma; 1 y 1 de 0x0C en adelante): las partes que toca su disparo
	cp 00ch		;8eb2   ; 0x0C o mas?
	ld bc,00101h		;8eb4   ; 1 y 1
	ret nc			;8eb7   ; si: vuelve
	add a,a			;8eb8   ; x 2
	ld l,a			;8eb9   ; L
	ld h,000h		;8eba   ; H = 0
	ld de,08ec4h		;8ebc   ; la tabla
	add hl,de			;8ebf   ; la entrada
	ld b,(hl)			;8ec0   ; B
	inc hl			;8ec1   ; siguiente
	ld c,(hl)			;8ec2   ; C
	ret			;8ec3   ; vuelve

; ----------------------------------------------------------------------
; DATOS armas_tamano: B y C de cada una de las 12 armas (0x8EB2): las partes
;   que toca su disparo
;   0x8ec4..0x8edc  (24 bytes)
DATA_armas_tamano:
	defb 001h,001h	; 8ec4
	defb 001h,001h	; 8ec6
	defb 001h,001h	; 8ec8
	defb 001h,001h	; 8eca
	defb 002h,002h	; 8ecc
	defb 001h,001h	; 8ece
	defb 002h,002h	; 8ed0
	defb 002h,002h	; 8ed2
	defb 002h,003h	; 8ed4
	defb 003h,002h	; 8ed6
	defb 001h,001h	; 8ed8
	defb 003h,003h	; 8eda

; ======================================================================
; CODIGO 0x8edc..0x8ee4  (8 bytes)
; ======================================================================


L_8EDC:
	ld a,(ix+021h)		;8edc
	or a			;8edf
	ret z			;8ee0
	call byte_a_registro		;8ee1   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8EE4: Registro del interprete: r0 = A (entero)
;   0x8ee4..0x8ee5  (1 bytes)
DATA_arg_8EE4:
	defb 000h	; 8ee4

; ======================================================================
; CODIGO 0x8ee5..0x8eeb  (6 bytes)
; ======================================================================


	ld a,(ix+02ah)		;8ee5
	call byte_a_registro		;8ee8   ; r8 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8EEB: Registro del interprete: r8 = A (entero)
;   0x8eeb..0x8eec  (1 bytes)
DATA_arg_8EEB:
	defb 008h	; 8eeb

; ======================================================================
; CODIGO 0x8eec..0x8ef2  (6 bytes)
; ======================================================================


	ld a,(ix+022h)		;8eec
	call byte_a_registro		;8eef   ; r7 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8EF2: Registro del interprete: r7 = A (entero)
;   0x8ef2..0x8ef3  (1 bytes)
DATA_arg_8EF2:
	defb 007h	; 8ef2

; ======================================================================
; CODIGO 0x8ef3..0x8ef6  (3 bytes)
; ======================================================================


	call cuenta		;8ef3   ; r6 = r7 / r8

; ----------------------------------------------------------------------
; DATOS arg_8EF6: Orden del interprete (0x9475): r6 = r7 / r8
;   0x8ef6..0x8ef8  (2 bytes)
DATA_arg_8EF6:
	defb 086h,047h	; 8ef6

; ======================================================================
; CODIGO 0x8ef8..0x8efe  (6 bytes)
; ======================================================================


	ld hl,0004ch		;8ef8
	call hl_a_registro		;8efb   ; r7 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_8EFE: Registro del interprete: r7 = HL / 256
;   0x8efe..0x8eff  (1 bytes)
DATA_arg_8EFE:
	defb 007h	; 8efe

; ======================================================================
; CODIGO 0x8eff..0x8f02  (3 bytes)
; ======================================================================


	call cuenta		;8eff   ; compara r6 con r7

; ----------------------------------------------------------------------
; DATOS arg_8F02: Orden del interprete (0x9475): compara r6 con r7
;   0x8f02..0x8f04  (2 bytes)
DATA_arg_8F02:
	defb 070h,066h	; 8f02

; ======================================================================
; CODIGO 0x8f04..0x8f0d  (9 bytes)
; ======================================================================


	jp p,velocidad_jugador		;8f04
	ld hl,00080h		;8f07
	call hl_a_registro		;8f0a   ; r7 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_8F0D: Registro del interprete: r7 = HL / 256
;   0x8f0d..0x8f0e  (1 bytes)
DATA_arg_8F0D:
	defb 007h	; 8f0d

; ======================================================================
; CODIGO 0x8f0e..0x8f11  (3 bytes)
; ======================================================================


	call cuenta		;8f0e   ; r0 = r7 x r0

; ----------------------------------------------------------------------
; DATOS arg_8F11: Orden del interprete (0x9475): r0 = r7 x r0
;   0x8f11..0x8f13  (2 bytes)
DATA_arg_8F11:
	defb 000h,037h	; 8f11

; ======================================================================
; CODIGO 0x8f13..0x8f3a  (39 bytes)
; ======================================================================


velocidad_jugador:		; r1 = el primer byte del arma (0x855A) + 0xC2F2 x 16 (con 0xC7FF) + SPD (0xC2C6), hasta 255
	ld a,(0c7ffh)		;8f13   ; 0xC7FF
	or a			;8f16   ; 0?
	jr z,velocidad_suma		;8f17   ; si: 0
	ld a,(0c2f2h)		;8f19   ; 0xC2F2...
	inc a			;8f1c   ; ...+ 1...
	add a,a			;8f1d   ; ...x 16
	add a,a			;8f1e
	add a,a			;8f1f
	add a,a			;8f20
velocidad_suma:		; B = A; + el primer byte del arma 0xC2A5 y + SPD
	ld b,a			;8f21   ; B
	push bc			;8f22   ; se guarda
	ld a,(0c2a5h)		;8f23   ; el arma
	call tres_de		;8f26   ; sus tres bytes
	ld a,b			;8f29   ; el primero
	pop bc			;8f2a   ; B
	add a,b			;8f2b   ; sumado
	call c,L_8F58		;8f2c   ; pasado: 255
	ld c,a			;8f2f   ; C
	ld a,(0c2c6h)		;8f30   ; SPD
	add a,c			;8f33   ; sumado
	call c,L_8F58		;8f34   ; pasado: 255
	call byte_a_registro		;8f37   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8F3A: Registro del interprete: r1 = A (entero)
;   0x8f3a..0x8f3b  (1 bytes)
DATA_arg_8F3A:
	defb 001h	; 8f3a

; ======================================================================
; CODIGO 0x8f3b..0x8f3e  (3 bytes)
; ======================================================================


	call cuenta		;8f3b   ; r2 = r0 / r1

; ----------------------------------------------------------------------
; DATOS arg_8F3E: Orden del interprete (0x9475): r2 = r0 / r1
;   0x8f3e..0x8f40  (2 bytes)
DATA_arg_8F3E:
	defb 012h,040h	; 8f3e

; ======================================================================
; CODIGO 0x8f40..0x8f43  (3 bytes)
; ======================================================================


	call cuenta		;8f40   ; r3 = funcion 5 de r2

; ----------------------------------------------------------------------
; DATOS arg_8F43: Orden del interprete (0x9475): r3 = funcion 5 de r2
;   0x8f43..0x8f45  (2 bytes)
DATA_arg_8F43:
	defb 053h,052h	; 8f43

; ======================================================================
; CODIGO 0x8f45..0x8f4e  (9 bytes)
; ======================================================================


	call azar_c		;8f45
	ld l,a			;8f48
	ld h,000h		;8f49
	call hl_a_registro		;8f4b   ; r4 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_8F4E: Registro del interprete: r4 = HL / 256
;   0x8f4e..0x8f4f  (1 bytes)
DATA_arg_8F4E:
	defb 004h	; 8f4e

; ======================================================================
; CODIGO 0x8f4f..0x8f52  (3 bytes)
; ======================================================================


	call cuenta		;8f4f   ; compara r3 con r4

; ----------------------------------------------------------------------
; DATOS arg_8F52: Orden del interprete (0x9475): compara r3 con r4
;   0x8f52..0x8f54  (2 bytes)
DATA_arg_8F52:
	defb 040h,063h	; 8f52

; ======================================================================
; CODIGO 0x8f54..0x8f73  (31 bytes)
; ======================================================================


	scf			;8f54
	ret p			;8f55
	or a			;8f56
	ret			;8f57
L_8F58:
	ld a,0ffh		;8f58
	ret			;8f5a
velocidad_enemigos:		; El mayor de lo que dan los dos enemigos (0x8FBB)
	ld ix,0c800h		;8f5b   ; el primero
	call enemigo_velocidad		;8f5f   ; su valor
	ld c,a			;8f62   ; C
	ld ix,0ca40h		;8f63   ; el segundo
	call enemigo_velocidad		;8f67   ; su valor
	cp c			;8f6a   ; contra el primero
	jr nc,L_8F6E		;8f6b   ; mayor: ese
	ld a,c			;8f6d   ; el del primero
L_8F6E:
	or a			;8f6e
	ret z			;8f6f
	call byte_a_registro		;8f70   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8F73: Registro del interprete: r0 = A (entero)
;   0x8f73..0x8f74  (1 bytes)
DATA_arg_8F73:
	defb 000h	; 8f73

; ======================================================================
; CODIGO 0x8f74..0x8fa0  (44 bytes)
; ======================================================================


	ld a,(0c7ffh)		;8f74   ; 0xC7FF
	or a			;8f77   ; 0?
	jr z,velocidad_c		;8f78   ; si
	ld a,(0c2f2h)		;8f7a   ; 0xC2F2...
	inc a			;8f7d   ; ...+ 1...
	add a,a			;8f7e   ; ...x 8
	add a,a			;8f7f
	add a,a			;8f80
velocidad_c:		; C = A; A = SPD (la mitad con 0xC767)
	ld c,a			;8f81   ; C
	ld a,(0c767h)		;8f82   ; 0xC767
	or a			;8f85   ; 0?
	ld a,(0c2c6h)		;8f86   ; SPD
	jr z,L_8F8D		;8f89   ; si
	srl a		;8f8b   ; la mitad
L_8F8D:
	add a,c			;8f8d
	call c,L_8F58		;8f8e
	ld c,a			;8f91
	ld a,(0c305h)		;8f92
	inc a			;8f95
	ld (0c305h),a		;8f96
	add a,c			;8f99
	call c,L_8F58		;8f9a
	call byte_a_registro		;8f9d   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_8FA0: Registro del interprete: r1 = A (entero)
;   0x8fa0..0x8fa1  (1 bytes)
DATA_arg_8FA0:
	defb 001h	; 8fa0

; ======================================================================
; CODIGO 0x8fa1..0x8fa4  (3 bytes)
; ======================================================================


	call cuenta		;8fa1   ; r2 = r1 - r0

; ----------------------------------------------------------------------
; DATOS arg_8FA4: Orden del interprete (0x9475): r2 = r1 - r0
;   0x8fa4..0x8fa6  (2 bytes)
DATA_arg_8FA4:
	defb 002h,011h	; 8fa4

; ======================================================================
; CODIGO 0x8fa6..0x8fa9  (3 bytes)
; ======================================================================


	call cuenta		;8fa6   ; r3 = funcion 9 de r2

; ----------------------------------------------------------------------
; DATOS arg_8FA9: Orden del interprete (0x9475): r3 = funcion 9 de r2
;   0x8fa9..0x8fab  (2 bytes)
DATA_arg_8FA9:
	defb 093h,052h	; 8fa9

; ======================================================================
; CODIGO 0x8fab..0x8fb4  (9 bytes)
; ======================================================================


	call azar_c		;8fab
	ld l,a			;8fae
	ld h,000h		;8faf
	call hl_a_registro		;8fb1   ; r4 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_8FB4: Registro del interprete: r4 = HL / 256
;   0x8fb4..0x8fb5  (1 bytes)
DATA_arg_8FB4:
	defb 004h	; 8fb4

; ======================================================================
; CODIGO 0x8fb5..0x8fb8  (3 bytes)
; ======================================================================


	call cuenta		;8fb5   ; compara r3 con r4

; ----------------------------------------------------------------------
; DATOS arg_8FB8: Orden del interprete (0x9475): compara r3 con r4
;   0x8fb8..0x8fba  (2 bytes)
DATA_arg_8FB8:
	defb 040h,063h	; 8fb8

; ======================================================================
; CODIGO 0x8fba..0x900e  (84 bytes)
; ======================================================================


	ret			;8fba
enemigo_velocidad:		; A = +21 del enemigo (0 si no existe o si tiene +17)
	ld a,(ix+000h)		;8fbb   ; existe?
	or a			;8fbe   ; 0?
	ret z			;8fbf   ; no: 0
	ld a,(ix+017h)		;8fc0   ; +17
	or a			;8fc3   ; 0?
	ld a,000h		;8fc4   ; 0
	ret nz			;8fc6   ; no: 0
	ld a,(ix+021h)		;8fc7   ; +21
	ret			;8fca   ; vuelve
azar_c7ff:		; Con 0xC7FF: acarreo si el azar es menor que 0xA0 (0xE0 con 0xC2F2)
	ld a,(0c7ffh)		;8fcb   ; 0xC7FF
	or a			;8fce   ; 0?
	jr z,L_8FE3		;8fcf   ; si
	ld a,(0c2f2h)		;8fd1   ; 0xC2F2
	and a			;8fd4   ; 0?
	ld a,0a0h		;8fd5   ; 0xA0
	jr z,L_8FDB		;8fd7   ; si
	ld a,0e0h		;8fd9   ; 0xE0
L_8FDB:
	push af			;8fdb   ; se guarda
	call azar_c		;8fdc   ; al azar
	pop bc			;8fdf   ; B = el limite
	cp b			;8fe0   ; contra el limite
	ccf			;8fe1   ; al reves
	ret nc			;8fe2   ; menor: vuelve
L_8FE3:
	ld a,(ix+027h)		;8fe3
	or a			;8fe6
	ret z			;8fe7
	scf			;8fe8
	ret			;8fe9
disparo_especial:		; Con el disparo 0xD6E5 (+1E/+1F, el arma +10): las armas 0x0F y 0x10 van a 0x51F8 con la fila + 1, la 0x11 a 0x51FD; las demas, acarreo
	push iy		;8fea   ; se guarda
	ld iy,(0d6e5h)		;8fec   ; el disparo
	ld l,(iy+01eh)		;8ff0   ; x
	ld h,(iy+01fh)		;8ff3   ; y
	ld a,(iy+010h)		;8ff6   ; el arma
	pop iy		;8ff9   ; IY
	inc l			;8ffb   ; + 1
	cp 00fh		;8ffc   ; 0x0F?
	jp z,051f8h		;8ffe   ; -> pagina1_d1 L_51F8 | si
	cp 010h		;9001   ; 0x10?
	jp z,051f8h		;9003   ; -> pagina1_d1 L_51F8 | si
	dec l			;9006   ; - 1
	cp 011h		;9007   ; 0x11?
	jp z,051fdh		;9009   ; -> pagina1_d1 casilla_libre | si
	scf			;900c   ; acarreo
	ret			;900d   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_900E: 20 bytes de codigo que el trazado no alcanza:
;   0xC2BD-0xC2C4 a 0 y 0xC2CD/0xC2CE a 0
;   0x900e..0x9022  (20 bytes)
DATA_sin_trazar_900E:
	defb 021h,0bdh,0c2h,011h,0beh,0c2h,001h,007h,000h,036h,000h,0edh,0b0h,021h,000h,000h	; 900e  !........6...!..
	defb 022h,0cdh,0c2h,0c9h	; 901e

; ======================================================================
; CODIGO 0x9022..0x9093  (113 bytes)
; ======================================================================


L_9022:
	ld c,001h		;9022
	jr L_9028		;9024
L_9026:
	ld c,000h		;9026
L_9028:
	push bc			;9028
	push ix		;9029
	ld a,(ix+001h)		;902b
	push af			;902e
	call L_9EDC		;902f
	pop af			;9032
	call L_A6E1		;9033
	pop ix		;9036
	ld a,(ix+001h)		;9038
	ld c,001h		;903b
	call ficha_palabra		;903d
	call L_910B		;9040
	ex de,hl			;9043
	pop bc			;9044
	ret z			;9045
	ld a,c			;9046
	or a			;9047
	jr nz,L_9088		;9048
	ld a,(0ce80h)		;904a   ; A = 0xCE80 rango (el RANK: el nivel de la vida (LIFE))
	call guarda_90b1		;904d
	ld hl,(0c2bdh)		;9050
	call suma_de_tabla		;9053
	ld (0c2bdh),hl		;9056
	ld a,(0ce8ah)		;9059   ; A = 0xCE8A nivel_spd (el nivel de SPD (la velocidad))
	call guarda_90b1		;905c
	ld hl,(0c2bfh)		;905f
	call suma_de_tabla		;9062
	ld (0c2bfh),hl		;9065
	ld a,(0ce87h)		;9068   ; A = 0xCE87 nivel_def (el nivel de DEF (la defensa))
	call guarda_90b1		;906b
	ld hl,(0c2c1h)		;906e
	call suma_de_tabla		;9071
	ld (0c2c1h),hl		;9074
	ld a,(0ce84h)		;9077   ; A = 0xCE84 nivel_str (el nivel de STR (la fuerza))
	call guarda_90b1		;907a
	ld hl,(0c2c3h)		;907d
	call suma_de_tabla		;9080
	ld (0c2c3h),hl		;9083
	jr L_908C		;9086
L_9088:
	inc de			;9088
	inc de			;9089
	inc de			;908a
	inc de			;908b
L_908C:
	push de			;908c
	ld hl,00180h		;908d
	call hl_a_registro		;9090   ; r3 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_9093: Registro del interprete: r3 = HL / 256
;   0x9093..0x9094  (1 bytes)
DATA_arg_9093:
	defb 003h	; 9093

; ======================================================================
; CODIGO 0x9094..0x90b8  (36 bytes)
; ======================================================================


	pop de			;9094
	ld hl,(0c2cdh)		;9095
	call suma_de_tabla		;9098
	ld (0c2cdh),hl		;909b
	ret			;909e
guarda_90b1:		; 0x90B1 guardando los registros
	push ix		;909f   ; se guardan
	push iy		;90a1
	push hl			;90a3
	push de			;90a4
	push bc			;90a5
	call L_90B1		;90a6   ; 0x90B1
	pop bc			;90a9   ; se recuperan
	pop de			;90aa
	pop hl			;90ab
	pop iy		;90ac
	pop ix		;90ae
	ret			;90b0   ; vuelve
L_90B1:
	cp 040h		;90b1
	jr z,$+30		;90b3
	call byte_a_registro		;90b5   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_90B8: Registro del interprete: r1 = A (entero)
;   0x90b8..0x90b9  (1 bytes)
DATA_arg_90B8:
	defb 001h	; 90b8

; ======================================================================
; CODIGO 0x90b9..0x90c5  (12 bytes)
; ======================================================================


	ld a,(ix+001h)		;90b9
	ld c,002h		;90bc
	call ficha_palabra		;90be
	ld a,(hl)			;90c1
	call byte_a_registro		;90c2   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_90C5: Registro del interprete: r0 = A (entero)
;   0x90c5..0x90c6  (1 bytes)
DATA_arg_90C5:
	defb 000h	; 90c5

; ======================================================================
; CODIGO 0x90c6..0x90c9  (3 bytes)
; ======================================================================


	call cuenta		;90c6   ; r2 = r0 - r1

; ----------------------------------------------------------------------
; DATOS arg_90C9: Orden del interprete (0x9475): r2 = r0 - r1
;   0x90c9..0x90cb  (2 bytes)
DATA_arg_90C9:
	defb 012h,010h	; 90c9

; ======================================================================
; CODIGO 0x90cb..0x90ce  (3 bytes)
; ======================================================================


	call cuenta		;90cb   ; r3 = funcion 7 de r2

; ----------------------------------------------------------------------
; DATOS arg_90CE: Orden del interprete (0x9475): r3 = funcion 7 de r2
;   0x90ce..0x90d0  (2 bytes)
DATA_arg_90CE:
	defb 073h,052h	; 90ce

; ======================================================================
; CODIGO 0x90d0..0x90d5  (5 bytes)
; ======================================================================


	ret			;90d0
L_90D1:
	xor a			;90d1
	call byte_a_registro		;90d2   ; r3 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_90D5: Registro del interprete: r3 = A (entero)
;   0x90d5..0x90d6  (1 bytes)
DATA_arg_90D5:
	defb 003h	; 90d5

; ======================================================================
; CODIGO 0x90d6..0x90f7  (33 bytes)
; ======================================================================


	ret			;90d6
suma_de_tabla:		; Si (DE) es 0, 0x90F1; HL + lo que da 0x90F3 (y 0x90EC si se pasa); DE + 1
	ld a,(de)			;90d7   ; (DE)
	or a			;90d8   ; 0?
	call z,L_90F1		;90d9   ; si
	inc de			;90dc   ; siguiente
	push de			;90dd   ; se guardan
	push hl			;90de
	call L_90F3		;90df   ; el valor
	pop hl			;90e2   ; HL
	ld e,a			;90e3   ; E = el valor
	ld d,000h		;90e4   ; D = 0
	add hl,de			;90e6   ; sumado
	call c,L_90EC		;90e7   ; se pasa
	pop de			;90ea   ; DE
	ret			;90eb   ; vuelve
L_90EC:
	or a			;90ec
	ld hl,0ffffh		;90ed
	ret			;90f0
L_90F1:
	inc a			;90f1
	ret			;90f2
L_90F3:
	push bc			;90f3
	call byte_a_registro		;90f4   ; r5 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_90F7: Registro del interprete: r5 = A (entero)
;   0x90f7..0x90f8  (1 bytes)
DATA_arg_90F7:
	defb 005h	; 90f7

; ======================================================================
; CODIGO 0x90f8..0x90fe  (6 bytes)
; ======================================================================


	call L_8E11		;90f8
	call cuenta		;90fb   ; r6 = r5 x r3

; ----------------------------------------------------------------------
; DATOS arg_90FE: Orden del interprete (0x9475): r6 = r5 x r3
;   0x90fe..0x9100  (2 bytes)
DATA_arg_90FE:
	defb 036h,035h	; 90fe

; ======================================================================
; CODIGO 0x9100..0x9103  (3 bytes)
; ======================================================================


	call cuenta		;9100   ; r7 = r6 + r8

; ----------------------------------------------------------------------
; DATOS arg_9103: Orden del interprete (0x9475): r7 = r6 + r8
;   0x9103..0x9105  (2 bytes)
DATA_arg_9103:
	defb 087h,006h	; 9103

; ======================================================================
; CODIGO 0x9105..0x9108  (3 bytes)
; ======================================================================


	call registro_a_byte		;9105   ; A = r7 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_9108: Registro del interprete: A = r7 (entero, 255 como mucho)
;   0x9108..0x9109  (1 bytes)
DATA_arg_9108:
	defb 007h	; 9108

; ======================================================================
; CODIGO 0x9109..0x92fc  (499 bytes)
; ======================================================================


	pop bc			;9109
	ret			;910a
L_910B:
	push hl			;910b
	push bc			;910c
	xor a			;910d
	ld b,004h		;910e
o_de_b:		; A = A or los B bytes de HL
	or (hl)			;9110   ; or
	inc hl			;9111   ; siguiente
	djnz o_de_b		;9112   ; quedan
	pop bc			;9114   ; se recuperan
	pop hl			;9115
	ret			;9116   ; vuelve
L_9117:
	xor a			;9117
	ld hl,0c2bdh		;9118
	ld b,008h		;911b
o_de_b_c2cd:		; A = A or los B bytes de HL or 0xC2CD/0xC2CE; Z si todo es 0
	or (hl)			;911d   ; or
	inc hl			;911e   ; siguiente
	djnz o_de_b_c2cd		;911f   ; quedan
	ld hl,(0c2cdh)		;9121   ; 0xC2CD
	or h			;9124   ; or
	or l			;9125
	ret			;9126   ; vuelve
variable_por:		; HL = la variable DE x HL / 16 (0x0FFF si se pasa de 16 bits)
	push hl			;9127   ; se guarda
	call 018c4h		;9128   ; -> motor lee_variable | la variable
	ld e,a			;912b   ; E
	ld d,000h		;912c   ; D = 0
	pop hl			;912e   ; HL
	call 00a47h		;912f   ; -> motor multiplica_32 | multiplica
	ex de,hl			;9132   ; HL = la alta
	ld a,h			;9133   ; 0?
	or l			;9134
	ld hl,00fffh		;9135   ; 0x0FFF
	ret nz			;9138   ; no: se pasa
	ex de,hl			;9139   ; la baja
	srl h		;913a   ; / 16
	rr l		;913c
	srl h		;913e
	rr l		;9140
	srl h		;9142
	rr l		;9144
	srl h		;9146
	rr l		;9148
	ret			;914a   ; vuelve
L_914B:
	call L_9117		;914b
	ret z			;914e
	ld hl,(0c2bdh)		;914f
	ld de,02050h		;9152
	call variable_por		;9155
	call hasta_9999		;9158
	ld (0cef2h),hl		;915b
	ld de,(0ce82h)		;915e   ; DE = 0xCE82 exp_vida (la experiencia de la vida)
	add hl,de			;9162
	call c,L_90EC		;9163
	ld (0ce82h),hl		;9166   ; 0xCE82 exp_vida = HL (la experiencia de la vida)
	ld de,08a28h		;9169
	or a			;916c
	sbc hl,de		;916d
	jr c,L_9175		;916f
	ld (0ce82h),de		;9171   ; 0xCE82 exp_vida = DE (la experiencia de la vida)
L_9175:
	ld hl,(0c2bfh)		;9175
	ld de,02050h		;9178
	call variable_por		;917b
	call hasta_9999		;917e
	ld (0cef8h),hl		;9181
	ld de,(0ce8bh)		;9184   ; DE = 0xCE8B exp_spd (la experiencia de SPD)
	add hl,de			;9188
	call c,L_90EC		;9189
	ld (0ce8bh),hl		;918c   ; 0xCE8B exp_spd = HL (la experiencia de SPD)
	ld de,08a28h		;918f
	or a			;9192
	sbc hl,de		;9193
	jr c,L_919B		;9195
	ld (0ce8bh),de		;9197   ; 0xCE8B exp_spd = DE (la experiencia de SPD)
L_919B:
	ld hl,(0c2c1h)		;919b
	ld de,02050h		;919e
	call variable_por		;91a1
	call hasta_9999		;91a4
	ld (0cef6h),hl		;91a7
	ld de,(0ce88h)		;91aa   ; DE = 0xCE88 exp_def (la experiencia de DEF)
	add hl,de			;91ae
	call c,L_90EC		;91af
	ld (0ce88h),hl		;91b2   ; 0xCE88 exp_def = HL (la experiencia de DEF)
	ld de,08a28h		;91b5
	or a			;91b8
	sbc hl,de		;91b9
	jr c,L_91C1		;91bb
	ld (0ce88h),de		;91bd   ; 0xCE88 exp_def = DE (la experiencia de DEF)
L_91C1:
	ld hl,(0c2c3h)		;91c1
	ld de,02050h		;91c4
	call variable_por		;91c7
	call hasta_9999		;91ca
	ld (0cef4h),hl		;91cd
	ld de,(0ce85h)		;91d0   ; DE = 0xCE85 exp_str (la experiencia de STR)
	add hl,de			;91d4
	call c,L_90EC		;91d5
	ld (0ce85h),hl		;91d8   ; 0xCE85 exp_str = HL (la experiencia de STR)
	ld de,08a28h		;91db
	or a			;91de
	sbc hl,de		;91df
	jr c,L_91E7		;91e1
	ld (0ce85h),de		;91e3   ; 0xCE85 exp_str = DE (la experiencia de STR)
L_91E7:
	ld hl,(0c2cdh)		;91e7
	ld de,02051h		;91ea
	call variable_por		;91ed
	call hasta_9999		;91f0
	ld (0cef0h),hl		;91f3
	ld de,(0ce8dh)		;91f6   ; DE = 0xCE8D dinero (el dinero (16 bits y uno mas))
	add hl,de			;91fa
	call c,L_90EC		;91fb
	ld (0ce8dh),hl		;91fe   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	ld hl,0c2bdh		;9201
	xor a			;9204
	ld b,008h		;9205
premio_avisa:		; Si hay algo (B bytes de HL o 0xC2CD/0xC2CE): el aviso 2 (0x59C3) y la subida de niveles (0x85D7)
	or (hl)			;9207   ; or
	inc hl			;9208   ; siguiente
	djnz premio_avisa		;9209   ; quedan
	ld hl,(0c2cdh)		;920b   ; 0xC2CD
	or h			;920e   ; or
	or l			;920f
	ret z			;9210   ; nada: vuelve
	ld a,002h		;9211   ; el aviso 2
	call 059c3h		;9213   ; -> pagina1_d1 aviso | se ensena
	call sube_niveles		;9216   ; los niveles
	ret			;9219   ; vuelve
hasta_9999:		; HL = 9999 como mucho
	push bc			;921a   ; se guardan
	push hl			;921b
	ld bc,0270fh		;921c   ; 9999
	or a			;921f   ; sin acarreo
	sbc hl,bc		;9220   ; compara
	pop hl			;9222   ; HL
	pop bc			;9223   ; BC
	ret c			;9224   ; menos: vuelve
	ld hl,0270fh		;9225   ; 9999
	ret			;9228   ; vuelve
L_9229:
	call turno_enemigo		;9229
	ret nc			;922c
	call L_9241		;922d
	ret			;9230
turno_enemigo:		; El enemigo que ataca (0x9245; acarreo: ninguno): 0x9256 y, si 0x92B4 lo deja, 0x9367 y acarreo
	call enemigo_ataca		;9231   ; cual
	ret c			;9234   ; ninguno
	call ataque_valor		;9235   ; 0x9256
	call ataque_puede		;9238   ; 0x92B4
	ret nc			;923b   ; no: vuelve
	call defensa_cuenta		;923c   ; 0x9367
	scf			;923f   ; acarreo
	ret			;9240   ; vuelve
L_9241:
	call L_940E		;9241
	ret			;9244
enemigo_ataca:		; IX = el enemigo 0xC762 (0 el primero, 1 el segundo); acarreo si es otro
	ld a,(0c762h)		;9245   ; cual
	or a			;9248   ; 0?
	ld ix,0c800h		;9249   ; el primero
	ret z			;924d   ; si
	dec a			;924e   ; 1?
	ld ix,0ca40h		;924f   ; el segundo
	ret z			;9253   ; si
	scf			;9254   ; acarreo
	ret			;9255   ; vuelve
ataque_valor:		; 0xD6E0 = lo que da 0x9265
	push ix		;9256   ; se guardan
	push iy		;9258
	call L_9265		;925a   ; 0x9265
	pop iy		;925d   ; se recuperan
	pop ix		;925f
	ld (0d6e0h),a		;9261   ; 0xD6E0
	ret			;9264   ; vuelve
L_9265:
	ld a,(0c762h)		;9265
	call enemigo_a		;9268
	ccf			;926b
	ret nc			;926c
	ld a,(0c760h)		;926d
arma_enemigo:		; La parte que lleva el arma A del enemigo (0x9292); IY = la parte, A = su +4; acarreo si no tiene o su +6 es 0
	call arma_parte		;9270   ; la parte del arma
	ld a,000h		;9273   ; 0
	ccf			;9275   ; al reves
	ret nc			;9276   ; no tiene: vuelve
	inc c			;9277   ; + 1
	ld l,c			;9278   ; L
	ld h,000h		;9279   ; H = 0
	add hl,hl			;927b   ; x 32
	add hl,hl			;927c
	add hl,hl			;927d
	add hl,hl			;927e
	add hl,hl			;927f
	push ix		;9280   ; el enemigo...
	pop de			;9282   ; ...a DE
	add hl,de			;9283   ; sumado
	push hl			;9284   ; la parte...
	pop iy		;9285   ; ...a IY
	ld a,(iy+006h)		;9287   ; +6
	or a			;928a   ; 0?
	scf			;928b   ; acarreo
	ret z			;928c   ; si: vuelve
	ld a,(iy+004h)		;928d   ; +4
	scf			;9290   ; acarreo
	ret			;9291   ; vuelve
arma_parte:		; C = la parte del arma A (1-3: +38, +3A, +3C del enemigo); acarreo si A no es 1-3
	or a			;9292   ; sin acarreo
	ld c,(ix+038h)		;9293   ; la del arma 1
	dec a			;9296   ; 1?
	ret z			;9297   ; si
	ld c,(ix+03ah)		;9298   ; la del arma 2
	dec a			;929b   ; 2?
	ret z			;929c   ; si
	ld c,(ix+03ch)		;929d   ; la del arma 3
	dec a			;92a0   ; 3?
	ret z			;92a1   ; si
	ld c,000h		;92a2   ; ninguna
	scf			;92a4   ; acarreo
	ret			;92a5   ; vuelve
enemigo_a:		; IX = el enemigo A (0 el primero, 1 el segundo); acarreo si es otro
	ld ix,0c800h		;92a6   ; el primero
	or a			;92aa   ; 0?
	ret z			;92ab   ; si
	ld ix,0ca40h		;92ac   ; el segundo
	dec a			;92b0   ; 1?
	ret z			;92b1   ; si
	scf			;92b2   ; acarreo
	ret			;92b3   ; vuelve
ataque_puede:		; Acarreo con el enemigo 0x2A; si no, segun 0xC760
	ld a,(0c801h)		;92b4   ; el enemigo
	cp 02ah		;92b7   ; 0x2A?
	scf			;92b9   ; acarreo
	ret z			;92ba   ; si
	ld a,(0c760h)		;92bb   ; 0xC760
	or a			;92be   ; 0?
	jr z,L_92EF		;92bf   ; si
	cp 004h		;92c1   ; menos de 4?
	jr c,L_92DA		;92c3   ; si
	cp 008h		;92c5   ; menos de 8?
	jr c,L_92E3		;92c7   ; si
	jr z,L_92EF		;92c9   ; 8
	dec a			;92cb   ; 9?
	jr z,L_92E7		;92cc   ; si
	dec a			;92ce   ; 10?
	jr z,L_92EF		;92cf   ; si
	dec a			;92d1   ; 11?
	jr z,L_92EF		;92d2   ; si
	dec a			;92d4   ; 12?
	jr z,L_92EF		;92d5   ; si
	jp L_92EF		;92d7   ; los demas
L_92DA:
	call L_92F7		;92da
	jp p,L_92E8		;92dd
	jp L_92EF		;92e0
L_92E3:
	call L_92E8		;92e3
	ret			;92e6
L_92E7:
	ret			;92e7
L_92E8:
	ld a,001h		;92e8
	ld (0c761h),a		;92ea
	scf			;92ed
	ret			;92ee
L_92EF:
	xor a			;92ef
	ld (0d6e0h),a		;92f0
	ld (0c761h),a		;92f3
	ret			;92f6
L_92F7:
	ld a,001h		;92f7
	call byte_a_registro		;92f9   ; r5 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_92FC: Registro del interprete: r5 = A (entero)
;   0x92fc..0x92fd  (1 bytes)
DATA_arg_92FC:
	defb 005h	; 92fc

; ======================================================================
; CODIGO 0x92fd..0x9302  (5 bytes)
; ======================================================================


	ld a,001h		;92fd
	call byte_a_registro		;92ff   ; r6 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_9302: Registro del interprete: r6 = A (entero)
;   0x9302..0x9303  (1 bytes)
DATA_arg_9302:
	defb 006h	; 9302

; ======================================================================
; CODIGO 0x9303..0x9319  (22 bytes)
; ======================================================================


	ld a,(0c7ffh)		;9303   ; 0xC7FF
	or a			;9306   ; 0?
	jr z,$+25		;9307
	ld a,(0c2f2h)		;9309   ; 0xC2F2
	or a			;930c   ; 0?
	jr z,L_9313		;930d   ; si
	ld a,003h		;930f   ; 3
	jr L_9315		;9311   ; y sigue
L_9313:
	ld a,004h		;9313
L_9315:
	push af			;9315
	call byte_a_registro		;9316   ; r5 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_9319: Registro del interprete: r5 = A (entero)
;   0x9319..0x931a  (1 bytes)
DATA_arg_9319:
	defb 005h	; 9319

; ======================================================================
; CODIGO 0x931a..0x931f  (5 bytes)
; ======================================================================


	pop af			;931a
	inc a			;931b
	call byte_a_registro		;931c   ; r6 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_931F: Registro del interprete: r6 = A (entero)
;   0x931f..0x9320  (1 bytes)
DATA_arg_931F:
	defb 006h	; 931f

; ======================================================================
; CODIGO 0x9320..0x9326  (6 bytes)
; ======================================================================


L_9320:
	ld a,(ix+022h)		;9320
	call byte_a_registro		;9323   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_9326: Registro del interprete: r0 = A (entero)
;   0x9326..0x9327  (1 bytes)
DATA_arg_9326:
	defb 000h	; 9326

; ======================================================================
; CODIGO 0x9327..0x932a  (3 bytes)
; ======================================================================


	call cuenta		;9327   ; r0 = r0 x r5

; ----------------------------------------------------------------------
; DATOS arg_932A: Orden del interprete (0x9475): r0 = r0 x r5
;   0x932a..0x932c  (2 bytes)
DATA_arg_932A:
	defb 050h,030h	; 932a

; ======================================================================
; CODIGO 0x932c..0x932f  (3 bytes)
; ======================================================================


	call cuenta		;932c   ; r0 = r0 / r6

; ----------------------------------------------------------------------
; DATOS arg_932F: Orden del interprete (0x9475): r0 = r0 / r6
;   0x932f..0x9331  (2 bytes)
DATA_arg_932F:
	defb 060h,040h	; 932f

; ======================================================================
; CODIGO 0x9331..0x9346  (21 bytes)
; ======================================================================


	ld a,(0c2efh)		;9331   ; 0xC2EF
	or a			;9334   ; 0?
	ret nz			;9335   ; no: vuelve
	ld a,(0c2c6h)		;9336   ; SPD
	ld c,a			;9339   ; C
	ld a,(0c767h)		;933a   ; 0xC767
	or a			;933d   ; 0?
	ld a,c			;933e   ; A = SPD
	jr z,L_9343		;933f   ; si
	ld a,001h		;9341   ; 1
L_9343:
	call byte_a_registro		;9343   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_9346: Registro del interprete: r1 = A (entero)
;   0x9346..0x9347  (1 bytes)
DATA_arg_9346:
	defb 001h	; 9346

; ======================================================================
; CODIGO 0x9347..0x934a  (3 bytes)
; ======================================================================


	call cuenta		;9347   ; r2 = r0 / r1

; ----------------------------------------------------------------------
; DATOS arg_934A: Orden del interprete (0x9475): r2 = r0 / r1
;   0x934a..0x934c  (2 bytes)
DATA_arg_934A:
	defb 012h,040h	; 934a

; ======================================================================
; CODIGO 0x934c..0x934f  (3 bytes)
; ======================================================================


	call cuenta		;934c   ; r3 = funcion 8 de r2

; ----------------------------------------------------------------------
; DATOS arg_934F: Orden del interprete (0x9475): r3 = funcion 8 de r2
;   0x934f..0x9351  (2 bytes)
DATA_arg_934F:
	defb 083h,052h	; 934f

; ======================================================================
; CODIGO 0x9351..0x935a  (9 bytes)
; ======================================================================


	call azar_c		;9351
	ld l,a			;9354
	ld h,000h		;9355
	call hl_a_registro		;9357   ; r4 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_935A: Registro del interprete: r4 = HL / 256
;   0x935a..0x935b  (1 bytes)
DATA_arg_935A:
	defb 004h	; 935a

; ======================================================================
; CODIGO 0x935b..0x935e  (3 bytes)
; ======================================================================


	call cuenta		;935b   ; compara r3 con r4

; ----------------------------------------------------------------------
; DATOS arg_935E: Orden del interprete (0x9475): compara r3 con r4
;   0x935e..0x9360  (2 bytes)
DATA_arg_935E:
	defb 040h,063h	; 935e

; ======================================================================
; CODIGO 0x9360..0x93a9  (73 bytes)
; ======================================================================


	ret			;9360
L_9361:
	jr L_938E		;9361
L_9363:
	ld a,001h		;9363
	jr L_938E		;9365
defensa_cuenta:		; Con el enemigo 0x2A, 0x939C; si no, con DEF (0xC2C7, 0x93A3): (+15) / 16...
	ld a,(0c801h)		;9367   ; el enemigo
	cp 02ah		;936a   ; 0x2A?
	jr z,L_939C		;936c   ; si
	ld a,(0c2c7h)		;936e   ; DEF
	call L_93A3		;9371   ; 0x93A3
	push af			;9374   ; se guarda
	add a,00fh		;9375   ; + 15
	call c,L_9399		;9377   ; pasado
	srl a		;937a   ; / 16
	srl a		;937c
	srl a		;937e
	srl a		;9380
	ld b,a			;9382   ; B
L_9383:
	ld a,(0c2c7h)		;9383
	sub b			;9386
	call c,L_9397		;9387
	ld (0c2c7h),a		;938a
	pop af			;938d
L_938E:
	push af			;938e
	call destello_vida		;938f
	pop af			;9392
	call L_940F		;9393
	ret			;9396
L_9397:
	xor a			;9397
	ret			;9398
L_9399:
	ld a,0ffh		;9399
	ret			;939b
L_939C:
	ld a,001h		;939c
	push af			;939e
	ld b,001h		;939f
	jr L_9383		;93a1
L_93A3:
	or a			;93a3
	jr z,$+46		;93a4
	call byte_a_registro		;93a6   ; r0 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_93A9: Registro del interprete: r0 = A (entero)
;   0x93a9..0x93aa  (1 bytes)
DATA_arg_93A9:
	defb 000h	; 93a9

; ======================================================================
; CODIGO 0x93aa..0x93b2  (8 bytes)
; ======================================================================


	ld a,(0d6e0h)		;93aa
	or a			;93ad
	ret z			;93ae
	call byte_a_registro		;93af   ; r1 = A (entero)

; ----------------------------------------------------------------------
; DATOS arg_93B2: Registro del interprete: r1 = A (entero)
;   0x93b2..0x93b3  (1 bytes)
DATA_arg_93B2:
	defb 001h	; 93b2

; ======================================================================
; CODIGO 0x93b3..0x93b6  (3 bytes)
; ======================================================================


	call cuenta		;93b3   ; r2 = r1 / r0

; ----------------------------------------------------------------------
; DATOS arg_93B6: Orden del interprete (0x9475): r2 = r1 / r0
;   0x93b6..0x93b8  (2 bytes)
DATA_arg_93B6:
	defb 002h,041h	; 93b6

; ======================================================================
; CODIGO 0x93b8..0x93bb  (3 bytes)
; ======================================================================


	call cuenta		;93b8   ; r3 = funcion 2 de r2

; ----------------------------------------------------------------------
; DATOS arg_93BB: Orden del interprete (0x9475): r3 = funcion 2 de r2
;   0x93bb..0x93bd  (2 bytes)
DATA_arg_93BB:
	defb 023h,052h	; 93bb

; ======================================================================
; CODIGO 0x93bd..0x93c0  (3 bytes)
; ======================================================================


	call cuenta		;93bd   ; r4 = r3 x r0

; ----------------------------------------------------------------------
; DATOS arg_93C0: Orden del interprete (0x9475): r4 = r3 x r0
;   0x93c0..0x93c2  (2 bytes)
DATA_arg_93C0:
	defb 004h,033h	; 93c0

; ======================================================================
; CODIGO 0x93c2..0x93c8  (6 bytes)
; ======================================================================


	call L_9438		;93c2
	call cuenta		;93c5   ; r5 = r4 + r8

; ----------------------------------------------------------------------
; DATOS arg_93C8: Orden del interprete (0x9475): r5 = r4 + r8
;   0x93c8..0x93ca  (2 bytes)
DATA_arg_93C8:
	defb 085h,004h	; 93c8

; ======================================================================
; CODIGO 0x93ca..0x93cd  (3 bytes)
; ======================================================================


	call registro_a_byte		;93ca   ; A = r5 (entero, 255 como mucho)

; ----------------------------------------------------------------------
; DATOS arg_93CD: Registro del interprete: A = r5 (entero, 255 como mucho)
;   0x93cd..0x93ce  (1 bytes)
DATA_arg_93CD:
	defb 005h	; 93cd

; ======================================================================
; CODIGO 0x93ce..0x9441  (115 bytes)
; ======================================================================


	or a			;93ce
	ret nz			;93cf
	inc a			;93d0
	ret			;93d1
L_93D2:
	ld a,(0d6e0h)		;93d2
	ret			;93d5
destello_vida:		; 0xC0E1 = 16 + (A x 256 / (vida | 1)) / 4 (255 como mucho): cuanto dura el destello del dano
	ld h,a			;93d6   ; H = A
	ld l,000h		;93d7   ; L = 0
	ld a,(0ce81h)		;93d9   ; la vida
	or 001h		;93dc   ; impar
	ld e,a			;93de   ; E
	ld d,000h		;93df   ; D = 0
	call 00ab2h		;93e1   ; -> motor divide_16 | divide
	ld a,h			;93e4   ; el alto
	or a			;93e5   ; 0?
	jr z,L_93EA		;93e6   ; si
	ld l,0ffh		;93e8   ; 255
L_93EA:
	ld a,l			;93ea   ; L
	srl a		;93eb   ; / 4
	srl a		;93ed
	add a,010h		;93ef   ; + 16
	ld (0c0e1h),a		;93f1   ; 0xC0E1 = la cuenta
	ret			;93f4   ; vuelve
L_93F5:
	ld a,(0c0e1h)		;93f5   ; A = 0xC0E1 destello_cuenta (cuadros que quedan de destello)
	or a			;93f8
	ret z			;93f9
	ld a,062h		;93fa
	call 00257h		;93fc   ; -> motor L_0257
	ld a,001h		;93ff
	ld (0c0e0h),a		;9401   ; 0xC0E0 destello = A (destello del borde en marcha)
L_9404:
	ld a,(0c0e1h)		;9404   ; A = 0xC0E1 destello_cuenta (cuadros que quedan de destello)
	or a			;9407
	jr nz,L_9404		;9408
	call 04f91h		;940a   ; -> pagina1_d1 L_4F91
	ret			;940d
L_940E:
	ret			;940e
L_940F:
	push af			;940f
	call L_9431		;9410
	pop af			;9413
	or a			;9414
	ret z			;9415
	ld b,a			;9416
	ld a,(0ce81h)		;9417   ; A = 0xCE81 vida (la vida que le queda (LIFE))
	sub b			;941a
	ld (0ce81h),a		;941b   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ret nc			;941e
	ld a,(0c801h)		;941f
	cp 013h		;9422
	jr nz,L_942C		;9424
	ld a,001h		;9426
	ld (0ce81h),a		;9428   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ret			;942b
L_942C:
	xor a			;942c
	ld (0ce81h),a		;942d   ; 0xCE81 vida = A (la vida que le queda (LIFE))
	ret			;9430
L_9431:
	ld de,020fah		;9431   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;9434   ; -> motor pon_variable
	ret			;9437
L_9438:
	call azar_c		;9438
	ld l,a			;943b
	ld h,000h		;943c
	call hl_a_registro		;943e   ; r8 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_9441: Registro del interprete: r8 = HL / 256
;   0x9441..0x9442  (1 bytes)
DATA_arg_9441:
	defb 008h	; 9441

; ======================================================================
; CODIGO 0x9442..0x94be  (124 bytes)
; ======================================================================


	ret			;9442

; ----------------------------------------------------------------------
; =====  El azar del combate y el interprete de cuentas: 16 registros de coma flotante en 0xD6A0 (4 bytes: mantisa de 16 bits con signo, la extension en 0xD692 al operar, y el exponente) y ordenes de 2 bytes detras de call 0x9475  =====
; ----------------------------------------------------------------------
azar_c:		; A = un numero al azar (0xC270 y 0xC272): el registro R + 0xC270 pasado dos veces por 0x945B
	push hl			;9443   ; se guardan
	push bc			;9444
	ld a,r		;9445   ; el registro R
	ld b,a			;9447   ; B
	ld a,(0c270h)		;9448   ; la semilla...
	add a,b			;944b   ; ...+ R
	call azar_vuelta		;944c   ; una vuelta
	call azar_vuelta		;944f   ; otra
	ld (0c270h),a		;9452   ; la semilla nueva
	ld (0c272h),a		;9455   ; y 0xC272
	pop bc			;9458   ; se recuperan
	pop hl			;9459
	ret			;945a   ; vuelve
azar_vuelta:		; Mezcla A con la cuenta 0xC271 (+1) y un byte del cartucho en 0x4000 + (A + cuenta) y lo gira a la derecha (los bits 0-2 de 0xC270) veces
	ld b,a			;945b   ; B = A
	ld a,(0c271h)		;945c   ; la cuenta...
	inc a			;945f   ; ...+ 1
	ld (0c271h),a		;9460   ; guardada
	add a,b			;9463   ; + A
	ld h,040h		;9464   ; 0x40..
	ld l,a			;9466   ; ...HL = 0x4000 + A
	add a,(hl)			;9467   ; + el byte de alli
	xor b			;9468   ; xor A
	ld c,a			;9469   ; C
	ld a,(0c270h)		;946a   ; la semilla
	and 007h		;946d   ; los bits 0-2
	ld b,a			;946f   ; B = las vueltas
	ld a,c			;9470   ; A = C
L_9471:
	rrca			;9471   ; gira
	djnz L_9471		;9472   ; las vueltas
	ret			;9474   ; vuelve
cuenta:		; Ejecuta la orden de 2 bytes que va detras del call (0x948E): primer byte, nibble bajo = el registro destino (0xD682), alto = el segundo operando (0xD681); segundo byte, nibble bajo = el primer operando (0xD680), alto = la orden (0x94A2); HL y A (0xD684, 0xD686) se conservan
	ld (0d684h),hl		;9475   ; HL se guarda
	ex (sp),hl			;9478   ; HL = la orden
	push de			;9479   ; se guardan
	push bc			;947a
	ld e,(hl)			;947b   ; E = el primer byte
	inc hl			;947c
	ld d,(hl)			;947d   ; D = el segundo
	inc hl			;947e   ; detras de la orden
	push hl			;947f   ; se guarda
	call cuenta_guarda		;9480   ; se hace
	pop hl			;9483   ; la vuelta
	pop bc			;9484   ; se recuperan
	pop de			;9485
	ex (sp),hl			;9486   ; la vuelta a la pila
	ld hl,(0d684h)		;9487   ; HL como estaba
	ld a,(0d686h)		;948a   ; A = 0xD686
	ret			;948d   ; vuelve
cuenta_guarda:		; 0x94A2 guardando los registros alternos
	exx			;948e   ; los alternos
	ex af,af'			;948f   ; AF'
	push af			;9490   ; se guardan
	push bc			;9491
	push de			;9492
	push hl			;9493
	ex af,af'			;9494   ; AF
	exx			;9495   ; los normales
	call cuenta_hace		;9496   ; la orden
	exx			;9499   ; los alternos
	ex af,af'			;949a   ; AF'
	pop hl			;949b   ; se recuperan
	pop de			;949c
	pop bc			;949d
	pop af			;949e
	ex af,af'			;949f   ; AF
	exx			;94a0   ; los normales
	ret			;94a1   ; vuelve
cuenta_hace:		; Separa los cuatro nibbles de DE (destino, operandos y orden) y salta a la orden (tabla 0x94BE): 0 suma, 1 resta, 2 copia, 3 multiplica, 4 divide, 5 una funcion, 6 compara, 7 lee de la memoria, 8 escribe en la memoria
	ld a,e			;94a2   ; E
	and 00fh		;94a3   ; el nibble bajo
	ld (0d682h),a		;94a5   ; 0xD682 = el destino
	xor e			;94a8   ; el alto...
	rrca			;94a9   ; ...al bajo
	rrca			;94aa
	rrca			;94ab
	rrca			;94ac
	ld (0d681h),a		;94ad   ; 0xD681 = el segundo operando
	ld a,d			;94b0   ; D
	and 00fh		;94b1   ; el nibble bajo
	ld (0d680h),a		;94b3   ; 0xD680 = el primer operando
	xor d			;94b6   ; el alto...
	rrca			;94b7   ; ...al bajo: la orden
	rrca			;94b8
	rrca			;94b9
	rrca			;94ba
	call 009ffh		;94bb   ; -> motor salta_tabla_m | salta

; ----------------------------------------------------------------------
; DATOS saltos_94BE: Tabla de saltos (9 destinos de codigo), tras el call de
;   0x94BB
;   0x94be..0x94d0  (18 bytes)
DATA_saltos_94BE:
	defw 094d0h,094d9h,094e2h,094ebh,094f4h,09525h,09544h,094fdh	; 94be
	defw 09511h	; 94ce  -> orden_escribe

; ======================================================================
; CODIGO 0x94d0..0x9735  (613 bytes)
; ======================================================================


orden_suma:		; Orden 0: destino = primero + segundo
	call dos_operandos		;94d0   ; los dos operandos
	call suma_hace		;94d3   ; suma
	jp cuenta_al_destino		;94d6   ; al destino
orden_resta:		; Orden 1: destino = primero - segundo
	call dos_operandos		;94d9   ; los dos operandos
	call resta_hace		;94dc   ; resta
	jp cuenta_al_destino		;94df   ; al destino
orden_copia:		; Orden 2: destino = primero
	ld a,(0d680h)		;94e2   ; el primero
	call a_cuenta_a		;94e5   ; a la cuenta
	jp cuenta_al_destino		;94e8   ; al destino
orden_multiplica:		; Orden 3: destino = primero x segundo
	call dos_operandos		;94eb   ; los dos operandos
	call multiplica_hace		;94ee   ; multiplica
	jp cuenta_al_destino		;94f1   ; al destino
orden_divide:		; Orden 4: destino = primero / segundo
	call dos_operandos		;94f4   ; los dos operandos
	call divide_hace		;94f7   ; divide
	jp cuenta_al_destino		;94fa   ; al destino
orden_lee:		; Orden 7: el registro 0 = los 3 bytes de la memoria en 0x1000 + (los dos operandos como una direccion: 0xD680/0xD681)
	ld hl,(0d680h)		;94fd   ; la direccion
	ld de,01000h		;9500   ; + 0x1000
	add hl,de			;9503   ; sumado
	ld e,(hl)			;9504   ; la mantisa...
	inc hl			;9505
	ld d,(hl)			;9506   ; ...en DE
	inc hl			;9507   ; el exponente
	ld a,(hl)			;9508   ; A
	ex de,hl			;9509   ; HL = la mantisa
	call hl_a_cuenta_a		;950a   ; a la cuenta
	xor a			;950d   ; el registro 0
	jp cuenta_a_registro		;950e   ; guardado
orden_escribe:		; Orden 8: el registro 0 a los 3 bytes de la memoria en 0x1000 + la direccion
	ld hl,(0d680h)		;9511   ; la direccion
	ld de,01000h		;9514   ; + 0x1000
	add hl,de			;9517   ; sumado
	push hl			;9518   ; se guarda
	xor a			;9519   ; el registro 0
	call a_cuenta_a		;951a   ; a la cuenta
	ex de,hl			;951d   ; DE = la mantisa
	pop hl			;951e   ; la direccion
	ld (hl),e			;951f   ; la mantisa
	inc hl			;9520
	ld (hl),d			;9521
	inc hl			;9522   ; el exponente
	ld (hl),a			;9523   ; escrito
	ret			;9524   ; vuelve
orden_funcion:		; Orden 5: destino = la funcion del segundo nibble (tabla 0x988A, 0x97D1) del primer operando (guardando 0xD680-0xD683)
	ld hl,(0d680h)		;9525   ; los nibbles
	push hl			;9528   ; se guardan
	ld hl,(0d682h)		;9529   ; los otros
	push hl			;952c   ; se guardan
	ld a,(0d680h)		;952d   ; el operando
	call a_cuenta_a		;9530   ; a la cuenta
	ld a,(0d681h)		;9533   ; la funcion
	call funcion		;9536   ; se hace
	pop hl			;9539   ; los nibbles...
	ld (0d682h),hl		;953a   ; ...otra vez
	pop hl			;953d   ; los otros...
	ld (0d680h),hl		;953e   ; ...otra vez
	jp cuenta_al_destino		;9541   ; al destino
orden_compara:		; Orden 6: primero - segundo sin guardarlo: los indicadores (signo y cero) dicen cual es mayor
	call dos_operandos		;9544   ; los dos operandos
	jp compara_hace		;9547   ; compara
dos_operandos:		; El primer operando (0xD680) a la cuenta A (0xD690) y el segundo (0xD681) a la cuenta B (0xD698)
	ld a,(0d680h)		;954a   ; el primero
	call a_cuenta_a		;954d   ; a la cuenta A
	ld a,(0d681h)		;9550   ; el segundo
	jr a_cuenta_b		;9553   ; a la cuenta B
a_cuenta_a:		; El registro A a la cuenta A (0xD690: mantisa, extension 0 y exponente en 0xD694)
	call registro_lee		;9555   ; el registro
hl_a_cuenta_a:		; HL y A (mantisa y exponente) a la cuenta A
	ld (0d690h),hl		;9558   ; la mantisa
	ld hl,00000h		;955b   ; sin extension
	ld (0d692h),hl		;955e   ; 0
	ld (0d694h),a		;9561   ; el exponente
	ret			;9564   ; vuelve
a_cuenta_b:		; El registro A a la cuenta B (0xD698, exponente en 0xD69C)
	call registro_lee		;9565   ; el registro
	ld (0d698h),hl		;9568   ; la mantisa
	ld hl,00000h		;956b   ; sin extension
	ld (0d69ah),hl		;956e   ; 0
	ld (0d69ch),a		;9571   ; el exponente
	ret			;9574   ; vuelve
registro_lee:		; HL = la mantisa y A = el exponente del registro A (0xD6A0 + A x 4); C = A
	ld hl,0d6a0h		;9575   ; los registros
	ld c,a			;9578   ; C = A
	add a,a			;9579   ; x 4
	add a,a			;957a
	ld e,a			;957b   ; E
	ld d,000h		;957c   ; D = 0
	add hl,de			;957e   ; el registro
	ld e,(hl)			;957f   ; la mantisa...
	inc hl			;9580
	ld d,(hl)			;9581   ; ...en DE
	inc hl			;9582   ; +2
	ld a,(hl)			;9583   ; el exponente
	ex de,hl			;9584   ; HL = la mantisa
	ret			;9585   ; vuelve
cuenta_al_destino:		; Normaliza la cuenta A (0x96C0) y la guarda en el registro destino (0xD682)
	call normaliza_dos		;9586   ; normaliza
	ld a,(0d682h)		;9589   ; el destino
cuenta_a_registro:		; La cuenta A (mantisa 0xD690 y exponente 0xD694) al registro A
	ld hl,0d6a0h		;958c   ; los registros
	ld c,a			;958f   ; C
	add a,a			;9590   ; x 4
	add a,a			;9591
	ld e,a			;9592   ; E
	ld d,000h		;9593   ; D = 0
	add hl,de			;9595   ; el registro
	ld bc,(0d690h)		;9596   ; la mantisa
	ld (hl),c			;959a   ; guardada
	inc hl			;959b
	ld (hl),b			;959c   ; alta
	inc hl			;959d   ; +2
	ld a,(0d694h)		;959e   ; el exponente
	ld (hl),a			;95a1   ; guardado
	ret			;95a2   ; vuelve
byte_a_registro:		; El registro (el byte detras del call) = A como numero entero (exponente 14)
	pop hl			;95a3   ; la vuelta
	ld c,(hl)			;95a4   ; C = el registro
	inc hl			;95a5   ; detras
	push hl			;95a6   ; la vuelta
	ld l,a			;95a7   ; L = A
	ld h,000h		;95a8   ; H = 0
	ld b,00eh		;95aa   ; exponente 14: entero
	jp entero_a_registro		;95ac   ; al registro
registro_a_byte:		; A = el registro (el byte detras del call) como entero (0xFF si pasa de 255)
	pop hl			;95af   ; la vuelta
	ld c,(hl)			;95b0   ; C = el registro
	inc hl			;95b1   ; detras
	push hl			;95b2   ; la vuelta
	ld b,00eh		;95b3   ; exponente 14
	call registro_a_entero		;95b5   ; HL = el entero
	ld a,h			;95b8   ; alto...
	or a			;95b9   ; ...0?
	ld a,l			;95ba   ; A = el bajo
	ret z			;95bb   ; si: ya esta
	ld a,0ffh		;95bc   ; si no, 255
	ret			;95be   ; vuelve
hl_a_registro:		; El registro (el byte detras del call) = HL con exponente 6 (HL / 256)
	ex de,hl			;95bf   ; DE = HL
	pop hl			;95c0   ; la vuelta
	ld c,(hl)			;95c1   ; C = el registro
	inc hl			;95c2   ; detras
	push hl			;95c3   ; la vuelta
	ex de,hl			;95c4   ; HL otra vez
	ld b,006h		;95c5   ; exponente 6
	jp entero_a_registro		;95c7   ; al registro
registro_a_hl:		; HL = el registro (el byte detras del call) con exponente 6
	pop hl			;95ca   ; la vuelta
	ld c,(hl)			;95cb   ; C = el registro
	inc hl			;95cc   ; detras
	push hl			;95cd   ; la vuelta
	ld b,006h		;95ce   ; exponente 6
	jp registro_a_entero		;95d0   ; HL
desborde:		; Nada (el desborde de la cuenta no se trata)
	ld b,b			;95d3   ; nada
	ret			;95d4   ; vuelve
compara_hace:		; Las dos cuentas normalizadas e igualadas (0x963C) y restadas: los indicadores (0x972A)
	call normaliza_dos		;95d5   ; normaliza
	call iguala		;95d8   ; iguala los exponentes
	or a			;95db   ; sin acarreo
	sbc hl,de		;95dc   ; resta
	jp indicadores		;95de   ; los indicadores
suma_hace:		; Cuenta A = A + B (igualando los exponentes; si se desborda, una vuelta a la derecha, 0x964E)
	call normaliza_dos		;95e1   ; normaliza
	call iguala		;95e4   ; iguala
	or a			;95e7   ; sin acarreo
	adc hl,de		;95e8   ; suma
	jr desborde_ajusta		;95ea   ; el desborde
resta_hace:		; Cuenta A = A - B
	call normaliza_dos		;95ec   ; normaliza
	call iguala		;95ef   ; iguala
	or a			;95f2   ; sin acarreo
	sbc hl,de		;95f3   ; resta
	ccf			;95f5   ; el acarreo al reves
	jr desborde_ajusta		;95f6   ; el desborde
multiplica_hace:		; Cuenta A = A x B: los signos (0x96A1), las mantisas (0x967F), el signo del resultado y los exponentes sumados (+1)
	call normaliza_dos		;95f8   ; normaliza
	call signos		;95fb   ; sin signo
	push af			;95fe   ; el signo
	call mantisas_multiplica		;95ff   ; multiplica
	pop af			;9602   ; el signo
	call m,cambia_signo		;9603   ; negativo
	ld a,(0d69ch)		;9606   ; el exponente de B
	ld b,a			;9609   ; B
	ld a,(0d694h)		;960a   ; el de A
	add a,b			;960d   ; sumados
	call pe,desborde		;960e   ; desborde
	add a,001h		;9611   ; + 1
	call pe,desborde		;9613   ; desborde
	ld (0d694h),a		;9616   ; el exponente
	ret			;9619   ; vuelve
divide_hace:		; Cuenta A = A / B: los signos, las mantisas (0x9664), el signo y los exponentes restados (+14)
	call normaliza_dos		;961a   ; normaliza
	call signos		;961d   ; sin signo
	push af			;9620   ; el signo
	call mantisas_divide		;9621   ; divide
	pop af			;9624   ; el signo
	call m,cambia_signo		;9625   ; negativo
	ld a,(0d69ch)		;9628   ; el exponente de B
	ld b,a			;962b   ; B
	ld a,(0d694h)		;962c   ; el de A
	sub b			;962f   ; restados
	call pe,desborde		;9630   ; desborde
	add a,00eh		;9633   ; + 14
	call pe,desborde		;9635   ; desborde
	ld (0d694h),a		;9638   ; el exponente
	ret			;963b   ; vuelve
iguala:		; HL y B = la cuenta A, DE y C = la B, con los exponentes igualados (0x96FF)
	ld hl,(0d690h)		;963c   ; la mantisa A
	ld a,(0d694h)		;963f   ; su exponente
	ld b,a			;9642   ; B
	ld de,(0d698h)		;9643   ; la mantisa B
	ld a,(0d69ch)		;9647   ; su exponente
	ld c,a			;964a   ; C
	jp exponentes_iguala		;964b   ; iguala
desborde_ajusta:		; Si la suma se desbordo, una vuelta a la derecha y el exponente + 1; la cuenta A = HL con exponente B
	jp po,L_9656		;964e   ; sin desborde
	rr h		;9651   ; una vuelta...
	rr l		;9653   ; ...a la derecha
	inc b			;9655   ; exponente + 1
L_9656:
	ld a,b			;9656   ; el exponente
	ld (0d690h),hl		;9657   ; la mantisa
	ld hl,00000h		;965a   ; sin extension
	ld (0d692h),hl		;965d   ; 0
	ld (0d694h),a		;9660   ; el exponente
	ret			;9663   ; vuelve
mantisas_divide:		; Las mantisas (x 2, 0x9696) divididas con la division de 32 bits del motor (0x0AEC): la cuenta A
	call mantisas_x2		;9664   ; x 2
	push de			;9667   ; se guarda
	exx			;9668   ; los alternos
	pop de			;9669   ; DE' = el divisor
	ld bc,00000h		;966a   ; 0
	exx			;966d   ; los normales
	ld b,h			;966e   ; BC = el dividendo...
	ld c,l			;966f
	ld de,00000h		;9670   ; ...en 32 bits
	call 00aech		;9673   ; -> motor divide_32 | divide
	ld (0d690h),bc		;9676   ; la parte alta
	ld (0d692h),de		;967a   ; la baja
	ret			;967e   ; vuelve
mantisas_multiplica:		; Las mantisas (x 2) multiplicadas (0x0A47, 32 bits) y una vuelta a la derecha: la cuenta A
	call mantisas_x2		;967f   ; x 2
	call 00a47h		;9682   ; -> motor multiplica_32 | multiplica
	ex de,hl			;9685   ; DE
	srl h		;9686   ; una vuelta...
	rr l		;9688   ; ...a la derecha...
	rr d		;968a   ; ...los 32...
	rr e		;968c   ; ...bits
	ld (0d690h),hl		;968e   ; la parte alta
	ld (0d692h),de		;9691   ; la baja
	ret			;9695   ; vuelve
mantisas_x2:		; HL = la mantisa A x 2 y DE = la B x 2
	ld de,(0d690h)		;9696   ; la A
	ld hl,(0d698h)		;969a   ; la B
	add hl,hl			;969d   ; x 2
	ex de,hl			;969e   ; se cambian
	add hl,hl			;969f   ; x 2
	ret			;96a0   ; vuelve
signos:		; A = el signo de A xor el de B; las dos cuentas pasan a positivas (0x96B8, cambiandolas con 0x9759)
	ld a,(0d691h)		;96a1   ; el signo de A
	ld b,a			;96a4   ; B
	ld a,(0d699h)		;96a5   ; el de B
	xor b			;96a8   ; xor
	push af			;96a9   ; se guarda
	call positiva		;96aa   ; A positiva
	call cuentas_cambia		;96ad   ; se cambian
	call positiva		;96b0   ; B positiva
	call cuentas_cambia		;96b3   ; se cambian
	pop af			;96b6   ; el signo
	ret			;96b7   ; vuelve
positiva:		; Si la cuenta A es negativa, le cambia el signo (0x9742)
	ld a,(0d691h)		;96b8   ; el byte alto
	or a			;96bb   ; positivo?
	ret p			;96bc   ; si
	jp cambia_signo		;96bd   ; cambia el signo
normaliza_dos:		; Normaliza las dos cuentas (0x96CC, cambiandolas con 0x9759)
	call normaliza		;96c0   ; la A
	call cuentas_cambia		;96c3   ; se cambian
	call normaliza		;96c6   ; la B
	jp cuentas_cambia		;96c9   ; se cambian
normaliza:		; Normaliza la cuenta A: 0 queda 0; si no, sin signo se corre a la izquierda hasta el bit 6 (0x96F4) y se le devuelve el signo
	call cuenta_a_lee		;96cc   ; la cuenta
	ld a,h			;96cf   ; todo...
	or l			;96d0
	or d			;96d1
	or e			;96d2
	jr z,L_96E3		;96d3   ; ...0?
	ld a,h			;96d5   ; el signo
	or a			;96d6
	push af			;96d7   ; se guarda
	call m,cambia_signo		;96d8   ; negativa: positiva
	call normaliza_corre		;96db   ; normaliza
	pop af			;96de   ; el signo
	ret p			;96df   ; positiva: ya esta
	jp cambia_signo		;96e0   ; negativa otra vez
L_96E3:
	xor a			;96e3   ; 0
	ld h,a			;96e4
	ld l,a			;96e5
	ld d,a			;96e6
	ld e,a			;96e7
	jp cuenta_a_pon		;96e8   ; la cuenta a 0
normaliza_corre:		; La cuenta A corrida a la izquierda hasta el bit 6 (0x96F4)
	call cuenta_a_lee		;96eb   ; la cuenta
	call hasta_bit6		;96ee   ; se corre
	jp cuenta_a_pon		;96f1   ; guardada
hasta_bit6:		; HL:DE a la izquierda (y A - 1 cada vez) hasta que el bit 6 de H se pone
	bit 6,h		;96f4   ; el bit 6?
	ret nz			;96f6   ; si: ya esta
	ex de,hl			;96f7   ; DE...
	add hl,hl			;96f8   ; ...x 2
	ex de,hl			;96f9   ; HL...
	adc hl,hl		;96fa   ; ...x 2 con el acarreo
	dec a			;96fc   ; el exponente - 1
	jr hasta_bit6		;96fd   ; otra
exponentes_iguala:		; Si una mantisa es 0 toma el exponente de la otra; la del exponente menor se corre a la derecha (0x971D)
	ld a,h			;96ff   ; HL...
	or l			;9700   ; ...0?
	jr nz,L_9704		;9701   ; no
	ld b,c			;9703   ; B = C
L_9704:
	ld a,d			;9704   ; DE...
	or e			;9705   ; ...0?
	jr nz,L_9709		;9706   ; no
	ld c,b			;9708   ; C = B
L_9709:
	ld a,b			;9709   ; B...
	cp c			;970a   ; ...contra C
	call indicadores		;970b   ; los indicadores
	jp p,corre_de		;970e   ; B mayor: se corre DE
	ex de,hl			;9711   ; se cambian
	ld a,b			;9712   ; B...
	ld b,c			;9713   ; ...y C...
	ld c,a			;9714   ; ...se cambian
	call corre_de		;9715   ; se corre
	ex de,hl			;9718   ; se cambian
	ld a,b			;9719   ; B...
	ld b,c			;971a   ; ...y C...
	ld c,a			;971b   ; ...otra vez
	ret			;971c   ; vuelve
corre_de:		; DE a la derecha (con signo) B - C veces; C = B
	ld a,b			;971d   ; B...
	sub c			;971e   ; ...- C
	or a			;971f   ; 0?
	ret z			;9720   ; si: nada
L_9721:
	sra d		;9721   ; DE...
	rr e		;9723   ; ...a la derecha
	dec a			;9725   ; una menos
	jr nz,L_9721		;9726   ; quedan
	ld c,b			;9728   ; C = B
	ret			;9729   ; vuelve
indicadores:		; Con desborde, el signo al reves y no cero
	ret po			;972a   ; sin desborde: vuelve
	jp p,L_9732		;972b   ; positivo
	ld a,001h		;972e   ; 1...
	or a			;9730   ; ...no cero, positivo
	ret			;9731   ; vuelve
L_9732:
	or 080h		;9732   ; negativo, no cero
	ret			;9734   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_9735: 13 bytes de codigo que el trazado no alcanza: cambia
;   el signo de las dos cuentas (call 0x9742 y 0x9759 dos veces)
;   0x9735..0x9742  (13 bytes)
DATA_sin_trazar_9735:
	defb 0cdh,042h,097h,0cdh,059h,097h,0cdh,042h,097h,0cdh,059h,097h,0c9h	; 9735  .B..Y..B..Y..

; ======================================================================
; CODIGO 0x9742..0x97ee  (172 bytes)
; ======================================================================


cambia_signo:		; La cuenta A cambiada de signo (0x976C); si se desborda, el exponente + 1
	call cuenta_a_mantisa		;9742   ; la cuenta
	call complemento		;9745   ; cambia el signo
	call cuenta_a_pon_mantisa		;9748   ; guardada
	ret nc			;974b   ; sin desborde: vuelve
	ld a,(0d694h)		;974c   ; el exponente...
	add a,001h		;974f   ; ...+ 1
	ld (0d694h),a		;9751   ; guardado
	ret po			;9754   ; vuelve
	call desborde		;9755   ; desborde
	ret			;9758   ; vuelve
cuentas_cambia:		; Cambia la cuenta A (0xD690) con la B (0xD698): 5 bytes
	ld hl,0d690h		;9759   ; la A
	ld de,0d698h		;975c   ; la B
	ld b,005h		;975f   ; 5 bytes
L_9761:
	ld c,(hl)			;9761   ; de la A
	ld a,(de)			;9762   ; de la B
	ex de,hl			;9763   ; a HL la B
	ld (hl),c			;9764   ; la A a la B
	ld (de),a			;9765   ; la B a la A
	ex de,hl			;9766   ; otra vez
	inc hl			;9767   ; siguiente
	inc de			;9768
	djnz L_9761		;9769   ; quedan
	ret			;976b   ; vuelve
complemento:		; HL:DE = -HL:DE (complemento a dos de 32 bits); con desborde, una vuelta a la derecha y acarreo
	scf			;976c   ; el 1 de mas
	ld a,e			;976d   ; E...
	cpl			;976e   ; ...al reves...
	adc a,000h		;976f   ; ...+ 1
	ld e,a			;9771   ; E
	ld a,d			;9772   ; D...
	cpl			;9773   ; ...al reves...
	adc a,000h		;9774   ; ...+ el acarreo
	ld d,a			;9776   ; D
	ld a,l			;9777   ; L...
	cpl			;9778   ; ...al reves...
	adc a,000h		;9779   ; ...+ el acarreo
	ld l,a			;977b   ; L
	ld a,h			;977c   ; H...
	cpl			;977d   ; ...al reves...
	adc a,000h		;977e   ; ...+ el acarreo
	ld h,a			;9780   ; H
	ret po			;9781   ; sin desborde: vuelve
	srl h		;9782   ; una vuelta...
	rr l		;9784   ; ...a la derecha...
	rr d		;9786
	rr e		;9788   ; ...los 32 bits
	scf			;978a   ; acarreo
	ret			;978b   ; vuelve
cuenta_a_lee:		; A = el exponente, HL:DE = la mantisa de la cuenta A
	ld a,(0d694h)		;978c   ; el exponente
cuenta_a_mantisa:		; HL:DE = la mantisa de la cuenta A
	ld hl,(0d690h)		;978f   ; la alta
	ld de,(0d692h)		;9792   ; la baja
	ret			;9796   ; vuelve
cuenta_a_pon:		; La cuenta A = HL:DE con exponente A
	ld (0d694h),a		;9797   ; el exponente
cuenta_a_pon_mantisa:		; La mantisa de la cuenta A = HL:DE
	ld (0d690h),hl		;979a   ; la alta
	ld (0d692h),de		;979d   ; la baja
	ret			;97a1   ; vuelve
entero_a_registro:		; El registro C = HL con exponente B
	push bc			;97a2   ; se guarda
	ld a,b			;97a3   ; A = el exponente
	ld de,00000h		;97a4   ; sin extension
	call cuenta_a_pon		;97a7   ; a la cuenta A
	pop bc			;97aa   ; C
	ld a,c			;97ab   ; el registro
	jp cuenta_a_registro		;97ac   ; guardado
registro_a_entero:		; HL = el registro C pasado a exponente B (normalizado y corrido a la derecha; 0 si no cabe)
	push bc			;97af   ; se guarda
	ld a,c			;97b0   ; el registro
	call a_cuenta_a		;97b1   ; a la cuenta A
	call normaliza		;97b4   ; normalizado
	call cuenta_a_lee		;97b7   ; HL = la mantisa
	pop bc			;97ba   ; B
	sub b			;97bb   ; el exponente - B
	call pe,L_97CD		;97bc   ; desborde: 0
	ret z			;97bf   ; igual: ya esta
	jp p,L_97CD		;97c0   ; mayor: no cabe
	neg		;97c3   ; las vueltas
L_97C5:
	sra h		;97c5   ; a la derecha...
	rr l		;97c7   ; ...con signo
	dec a			;97c9   ; una menos
	jr nz,L_97C5		;97ca   ; quedan
	ret			;97cc   ; vuelve
L_97CD:
	xor a			;97cd   ; 0
	ld h,a			;97ce
	ld l,a			;97cf
	ret			;97d0   ; vuelve
funcion:		; La funcion A (tabla 0x988A) con el operando en el registro 9 (0x97E5 y 0x9856)
	push af			;97d1   ; se guarda
	ld a,009h		;97d2   ; el registro 9
	call cuenta_a_registro		;97d4   ; = el operando
	pop af			;97d7   ; la funcion
	ld hl,0988ah		;97d8   ; la tabla
	call 00a10h		;97db   ; -> motor palabra_de_tabla_m | HL = la funcion
	call curva_busca		;97de   ; se prepara
	call curva_valor		;97e1   ; se hace
	ret			;97e4   ; vuelve
curva_busca:		; Recorre los puntos (x, y en 1/256) de la curva HL hasta el tramo donde cae r9: r10/r11 = el punto de despues, r12/r13 = el de antes; una x de 0x8000 acaba la curva (r15 = 128)
	ld (0d6e2h),hl		;97e5   ; 0xD6E2 = la curva
	ld hl,08000h		;97e8   ; 0x8000
	call hl_a_registro		;97eb   ; r15 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_97EE: Registro del interprete: r15 = HL / 256
;   0x97ee..0x97ef  (1 bytes)
DATA_arg_97EE:
	defb 00fh	; 97ee

; ======================================================================
; CODIGO 0x97ef..0x97f5  (6 bytes)
; ======================================================================


	call punto_lee		;97ef   ; el primer punto
	call cuenta		;97f2   ; r9 antes del primero?

; ----------------------------------------------------------------------
; DATOS arg_97F5: Orden del interprete (0x9475): compara r9 con r10
;   0x97f5..0x97f7  (2 bytes)
DATA_arg_97F5:
	defb 0a0h,069h	; 97f5

; ======================================================================
; CODIGO 0x97f7..0x9803  (12 bytes)
; ======================================================================


	jp m,curva_primero		;97f7   ; si: se queda en el primero
L_97FA:
	call punto_antes		;97fa   ; el de antes = este
	call punto_lee		;97fd   ; el siguiente
	call cuenta		;9800   ; el final?

; ----------------------------------------------------------------------
; DATOS arg_9803: Orden del interprete (0x9475): compara r15 con r10
;   0x9803..0x9805  (2 bytes)
DATA_arg_9803:
	defb 0a0h,06fh	; 9803

; ======================================================================
; CODIGO 0x9805..0x980a  (5 bytes)
; ======================================================================


	jr z,$+11		;9805   ; si
	call cuenta		;9807   ; r9 aun mas alla?

; ----------------------------------------------------------------------
; DATOS arg_980A: Orden del interprete (0x9475): compara r9 con r10
;   0x980a..0x980c  (2 bytes)
DATA_arg_980A:
	defb 0a0h,069h	; 980a

; ======================================================================
; CODIGO 0x980c..0x9813  (7 bytes)
; ======================================================================


	jp p,L_97FA		;980c   ; si: otro
	ret			;980f   ; vuelve
curva_ultimo:		; Pasado el final: el ultimo punto en r10/r11 y r10 = 0x7FFF
	call cuenta		;9810   ; r10 = r12

; ----------------------------------------------------------------------
; DATOS arg_9813: Orden del interprete (0x9475): r10 = r12
;   0x9813..0x9815  (2 bytes)
DATA_arg_9813:
	defb 00ah,02ch	; 9813

; ======================================================================
; CODIGO 0x9815..0x9818  (3 bytes)
; ======================================================================


	call cuenta		;9815   ; r11 = r13

; ----------------------------------------------------------------------
; DATOS arg_9818: Orden del interprete (0x9475): r11 = r13
;   0x9818..0x981a  (2 bytes)
DATA_arg_9818:
	defb 00bh,02dh	; 9818

; ======================================================================
; CODIGO 0x981a..0x9820  (6 bytes)
; ======================================================================


	ld hl,07fffh		;981a   ; 0x7FFF
	call hl_a_registro		;981d   ; r10 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_9820: Registro del interprete: r10 = HL / 256
;   0x9820..0x9821  (1 bytes)
DATA_arg_9820:
	defb 00ah	; 9820

; ======================================================================
; CODIGO 0x9821..0x982a  (9 bytes)
; ======================================================================


curva_primero:		; El punto de antes = el de despues y r12 = 0x8001
	call punto_antes		;9821   ; antes = despues
	ld hl,08001h		;9824   ; 0x8001
	call hl_a_registro		;9827   ; r12 = HL / 256

; ----------------------------------------------------------------------
; DATOS arg_982A: Registro del interprete: r12 = HL / 256
;   0x982a..0x982b  (1 bytes)
DATA_arg_982A:
	defb 00ch	; 982a

; ======================================================================
; CODIGO 0x982b..0x982f  (4 bytes)
; ======================================================================


	ret			;982b   ; vuelve
punto_antes:		; r12/r13 = r10/r11
	call cuenta		;982c   ; r12 = r10

; ----------------------------------------------------------------------
; DATOS arg_982F: Orden del interprete (0x9475): r12 = r10
;   0x982f..0x9831  (2 bytes)
DATA_arg_982F:
	defb 00ch,02ah	; 982f

; ======================================================================
; CODIGO 0x9831..0x9834  (3 bytes)
; ======================================================================


	call cuenta		;9831   ; r13 = r11

; ----------------------------------------------------------------------
; DATOS arg_9834: Orden del interprete (0x9475): r13 = r11
;   0x9834..0x9836  (2 bytes)
DATA_arg_9834:
	defb 00dh,02bh	; 9834

; ======================================================================
; CODIGO 0x9836..0x9843  (13 bytes)
; ======================================================================


	ret			;9836   ; vuelve
punto_lee:		; r10 = x y r11 = y del punto siguiente de la curva (0xD6E2, dos palabras)
	ld hl,(0d6e2h)		;9837   ; la curva
	ld e,(hl)			;983a   ; la x...
	inc hl			;983b
	ld d,(hl)			;983c   ; ...en DE
	inc hl			;983d   ; siguiente
	ex de,hl			;983e   ; HL = x
	push de			;983f   ; se guarda
	call hl_a_registro		;9840   ; r10 = x

; ----------------------------------------------------------------------
; DATOS arg_9843: Registro del interprete: r10 = HL / 256
;   0x9843..0x9844  (1 bytes)
DATA_arg_9843:
	defb 00ah	; 9843

; ======================================================================
; CODIGO 0x9844..0x984e  (10 bytes)
; ======================================================================


	pop de			;9844   ; la curva
	ex de,hl			;9845   ; HL
	ld e,(hl)			;9846   ; la y...
	inc hl			;9847
	ld d,(hl)			;9848   ; ...en DE
	ex de,hl			;9849   ; HL = y
	push de			;984a   ; se guarda
	call hl_a_registro		;984b   ; r11 = y

; ----------------------------------------------------------------------
; DATOS arg_984E: Registro del interprete: r11 = HL / 256
;   0x984e..0x984f  (1 bytes)
DATA_arg_984E:
	defb 00bh	; 984e

; ======================================================================
; CODIGO 0x984f..0x985c  (13 bytes)
; ======================================================================


	pop de			;984f   ; la curva
	ex de,hl			;9850   ; HL
	inc hl			;9851   ; siguiente
	ld (0d6e2h),hl		;9852   ; 0xD6E2
	ret			;9855   ; vuelve
curva_valor:		; HL = el valor de la curva en r9 (0x985E) x 256
	call interpola		;9856   ; interpola
	call registro_a_hl		;9859   ; HL = r15

; ----------------------------------------------------------------------
; DATOS arg_985C: Registro del interprete: HL = r15 x 256
;   0x985c..0x985d  (1 bytes)
DATA_arg_985C:
	defb 00fh	; 985c

; ======================================================================
; CODIGO 0x985d..0x9861  (4 bytes)
; ======================================================================


	ret			;985d   ; vuelve
interpola:		; r15 = r13 + (r11 - r13) / (r10 - r12) x (r9 - r12): la recta entre los dos puntos (si son iguales, r11)
	call cuenta		;985e   ; iguales?

; ----------------------------------------------------------------------
; DATOS arg_9861: Orden del interprete (0x9475): compara r11 con r13
;   0x9861..0x9863  (2 bytes)
DATA_arg_9861:
	defb 0d0h,06bh	; 9861

; ======================================================================
; CODIGO 0x9863..0x9868  (5 bytes)
; ======================================================================


	jr z,$+33		;9863   ; si: r11
	call cuenta		;9865   ; r14 = r11 - r13

; ----------------------------------------------------------------------
; DATOS arg_9868: Orden del interprete (0x9475): r14 = r11 - r13
;   0x9868..0x986a  (2 bytes)
DATA_arg_9868:
	defb 0deh,01bh	; 9868

; ======================================================================
; CODIGO 0x986a..0x986d  (3 bytes)
; ======================================================================


	call cuenta		;986a   ; r15 = r10 - r12

; ----------------------------------------------------------------------
; DATOS arg_986D: Orden del interprete (0x9475): r15 = r10 - r12
;   0x986d..0x986f  (2 bytes)
DATA_arg_986D:
	defb 0cfh,01ah	; 986d

; ======================================================================
; CODIGO 0x986f..0x9872  (3 bytes)
; ======================================================================


	call cuenta		;986f   ; r14 = r14 / r15

; ----------------------------------------------------------------------
; DATOS arg_9872: Orden del interprete (0x9475): r14 = r14 / r15
;   0x9872..0x9874  (2 bytes)
DATA_arg_9872:
	defb 0feh,04eh	; 9872

; ======================================================================
; CODIGO 0x9874..0x9877  (3 bytes)
; ======================================================================


	call cuenta		;9874   ; r15 = r9 - r12

; ----------------------------------------------------------------------
; DATOS arg_9877: Orden del interprete (0x9475): r15 = r9 - r12
;   0x9877..0x9879  (2 bytes)
DATA_arg_9877:
	defb 0cfh,019h	; 9877

; ======================================================================
; CODIGO 0x9879..0x987c  (3 bytes)
; ======================================================================


	call cuenta		;9879   ; r14 = r14 x r15

; ----------------------------------------------------------------------
; DATOS arg_987C: Orden del interprete (0x9475): r14 = r14 x r15
;   0x987c..0x987e  (2 bytes)
DATA_arg_987C:
	defb 0feh,03eh	; 987c

; ======================================================================
; CODIGO 0x987e..0x9881  (3 bytes)
; ======================================================================


	call cuenta		;987e   ; r15 = r14 + r13

; ----------------------------------------------------------------------
; DATOS arg_9881: Orden del interprete (0x9475): r15 = r14 + r13
;   0x9881..0x9883  (2 bytes)
DATA_arg_9881:
	defb 0dfh,00eh	; 9881

; ======================================================================
; CODIGO 0x9883..0x9887  (4 bytes)
; ======================================================================


	ret			;9883   ; vuelve
curva_igual:		; r15 = r11
	call cuenta		;9884   ; r15 = r11

; ----------------------------------------------------------------------
; DATOS arg_9887: Orden del interprete (0x9475): r15 = r11
;   0x9887..0x9889  (2 bytes)
DATA_arg_9887:
	defb 00fh,02bh	; 9887

; ======================================================================
; CODIGO 0x9889..0x988a  (1 bytes)
; ======================================================================


	ret			;9889   ; vuelve

; ----------------------------------------------------------------------
; DATOS funciones: Las 16 funciones del interprete (orden 5, el nibble del
;   segundo operando): curvas de puntos (x, y en 1/256, la x 0x8000 acaba)
;   0x988a..0x98aa  (32 bytes)
DATA_funciones:
	defw 098b0h,098d0h,098f0h,09908h,0992ch,0994ch,09978h,09988h	; 988a
	defw 099a8h,099c8h,099e0h,099f4h,09a00h,09a20h,09a30h,09a44h	; 989a

; ----------------------------------------------------------------------
; DATOS funciones_mas: Tres palabras mas detras de la tabla (0x9A10 la
;   primera)
;   0x98aa..0x98b0  (6 bytes)
DATA_funciones_mas:
	defw 09a10h,08000h,08000h	; 98aa  -> 0x9a10 parte_de_ix_sigue parte_de_ix_sigue

; ----------------------------------------------------------------------
; DATOS curvas: Los puntos de las 16 curvas (palabras x, y): por ejemplo la 0
;   baja de 1 en x = 0 a 0 en x = 2; la 3 sube de 0,125 a 1
;   0x98b0..0x9a5c  (428 bytes)
DATA_curvas:
	defw 00000h,00100h,00080h,000f8h,000c0h,000e0h,000e0h,000a0h	; 98b0
	defw 00100h,00080h,00180h,00020h,00200h,00000h,08000h,08000h	; 98c0
	defw 00000h,00100h,00080h,000f8h,000c0h,000e0h,000e0h,000a0h	; 98d0
	defw 00100h,00080h,00180h,00020h,00200h,00000h,08000h,08000h	; 98e0
	defw 00000h,00000h,000c0h,00040h,00140h,00080h,00200h,00100h	; 98f0
	defw 07000h,07000h,08000h,08000h,00000h,00020h,00060h,00080h	; 9900
	defw 00070h,00092h,000a0h,000a4h,000b8h,000b0h,000c8h,000c8h	; 9910
	defw 000d8h,000ech,00100h,00100h,08000h,08000h,00000h,00100h	; 9920
	defw 00080h,000f8h,000c0h,000e0h,000e0h,000a0h,00100h,00080h	; 9930
	defw 00180h,00020h,00200h,00000h,08000h,08000h,00020h,0000ch	; 9940
	defw 00040h,00019h,00080h,00033h,000c0h,0004ch,00100h,00066h	; 9950
	defw 00120h,00080h,00140h,000b3h,00180h,000d9h,00200h,000e6h	; 9960
	defw 00400h,000f3h,08000h,08000h,00000h,00000h,00080h,00090h	; 9970
	defw 00100h,00100h,08000h,08000h,0f800h,00020h,0fc00h,00080h	; 9980
	defw 00000h,00100h,00200h,00180h,00400h,00200h,00600h,00400h	; 9990
	defw 00800h,00800h,08000h,08000h,00000h,00000h,00020h,00010h	; 99a0
	defw 00040h,00020h,00080h,00040h,00100h,00080h,00200h,000b0h	; 99b0
	defw 00400h,000f0h,08000h,08000h,0f800h,00010h,0fe00h,00040h	; 99c0
	defw 00000h,00080h,00200h,000c0h,00800h,000f0h,08000h,08000h	; 99d0
	defw 00000h,00040h,00100h,00080h,00200h,00100h,07000h,07000h	; 99e0
	defw 08000h,08000h,00000h,00080h,00100h,00100h,08000h,08000h	; 99f0
	defw 0f900h,00100h,00000h,00300h,00700h,00600h,08000h,08000h	; 9a00
	defw 00100h,00200h,02000h,00100h,04000h,0fe00h,08000h,08000h	; 9a10
	defw 0f900h,00200h,00000h,00300h,00700h,00500h,08000h,08000h	; 9a20
	defw 0f800h,00080h,00000h,00400h,00400h,00800h,00c00h,01000h	; 9a30
	defw 08000h,08000h,0fc00h,00200h,00000h,00100h,00400h,00080h	; 9a40
	defw 00800h,00040h,01000h,00010h,08000h,08000h	; 9a50

; ----------------------------------------------------------------------
; DATOS patron_9A5C: 320 bytes que repiten 0x31 0x37 0x74 0x87 0x56 (un patron
;   repetido; el trazado no ve quien los lea)
;   0x9a5c..0x9b9c  (320 bytes)
DATA_patron_9A5C:
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9a5c  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9a6c  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9a7c  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9a8c  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9a9c  V17t.V17t.V17t.V
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9aac  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9abc  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9acc  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9adc  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9aec  V17t.V17t.V17t.V
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9afc  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9b0c  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9b1c  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9b2c  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9b3c  V17t.V17t.V17t.V
	defb 031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h	; 9b4c  17t.V17t.V17t.V1
	defb 037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h	; 9b5c  7t.V17t.V17t.V17
	defb 074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h	; 9b6c  t.V17t.V17t.V17t
	defb 087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h	; 9b7c  .V17t.V17t.V17t.
	defb 056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h,031h,037h,074h,087h,056h	; 9b8c  V17t.V17t.V17t.V

; ======================================================================
; CODIGO 0x9b9c..0x9d08  (364 bytes)
; ======================================================================


danos_cero:		; Las variables 0x2090-0x2094 a 0 (lo que cada parte del cuerpo lleva de dano)
	xor a			;9b9c   ; 0
	ld de,02090h		;9b9d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;9ba0   ; -> motor pon_variable | 0x2090 = 0
	xor a			;9ba3   ; 0
	ld de,02094h		;9ba4   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;9ba7   ; -> motor pon_variable | 0x2094 = 0
	xor a			;9baa   ; 0
	ld de,02092h		;9bab   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;9bae   ; -> motor pon_variable | 0x2092 = 0
	xor a			;9bb1   ; 0
	ld de,02093h		;9bb2   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;9bb5   ; -> motor pon_variable | 0x2093 = 0
	xor a			;9bb8   ; 0
	ld de,02091h		;9bb9   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;9bbc   ; -> motor pon_variable | 0x2091 = 0
	ret			;9bbf   ; vuelve
danos_suma:		; Suma a las variables 0x2090-0x2094 lo perdido por el enemigo de ahora (0x9C7C) en +20, +1B, +22, +23 y +21 (+20 - +30 ...), hasta 255; B = si alguna se paso; 0xC2CF = 1 si hubo y el enemigo no tiene el bit 6 de +1C
	call enemigo_ahora		;9bc0   ; IX = el enemigo
	ld b,000h		;9bc3   ; B = 0
	ld de,02090h		;9bc5   ; 0x2090
	push bc			;9bc8   ; se guarda
	call 018c4h		;9bc9   ; -> motor lee_variable | lo que lleva
	pop bc			;9bcc   ; B
	ld c,a			;9bcd   ; C
	ld a,(ix+020h)		;9bce   ; +20...
	sub (ix+030h)		;9bd1   ; ...- +30
	add a,c			;9bd4   ; + lo que llevaba
	call c,a_255		;9bd5   ; pasado: 255
	push af			;9bd8   ; se guarda
	or b			;9bd9   ; con B
	ld b,a			;9bda   ; B
	pop af			;9bdb   ; A
	ld de,02090h		;9bdc   ; 0x2090
	push bc			;9bdf   ; se guarda
	call 018e1h		;9be0   ; -> motor pon_variable | guardado
	pop bc			;9be3   ; B
	ld de,02094h		;9be4   ; 0x2094
	push bc			;9be7   ; se guarda
	call 018c4h		;9be8   ; -> motor lee_variable | lo que lleva
	pop bc			;9beb   ; B
	ld c,a			;9bec   ; C
	ld a,(ix+01bh)		;9bed   ; +1B...
	add a,c			;9bf0   ; ...+ lo que llevaba
	call c,a_255		;9bf1   ; pasado: 255
	push af			;9bf4   ; se guarda
	or b			;9bf5   ; con B
	ld b,a			;9bf6   ; B
	pop af			;9bf7   ; A
	ld de,02094h		;9bf8   ; 0x2094
	push bc			;9bfb   ; se guarda
	call 018e1h		;9bfc   ; -> motor pon_variable | guardado
	pop bc			;9bff   ; B
	ld de,02092h		;9c00   ; 0x2092
	push bc			;9c03   ; se guarda
	call 018c4h		;9c04   ; -> motor lee_variable | lo que lleva
	pop bc			;9c07   ; B
	ld c,a			;9c08   ; C
	ld a,(ix+022h)		;9c09   ; +22...
	sub (ix+032h)		;9c0c   ; ...- +32
	add a,c			;9c0f   ; + lo que llevaba
	call c,a_255		;9c10   ; pasado: 255
	push af			;9c13   ; se guarda
	or b			;9c14   ; con B
	ld b,a			;9c15   ; B
	pop af			;9c16   ; A
	ld de,02092h		;9c17   ; 0x2092
	push bc			;9c1a   ; se guarda
	call 018e1h		;9c1b   ; -> motor pon_variable | guardado
	pop bc			;9c1e   ; B
	ld de,02093h		;9c1f   ; 0x2093
	push bc			;9c22   ; se guarda
	call 018c4h		;9c23   ; -> motor lee_variable | lo que lleva
	pop bc			;9c26   ; B
	ld c,a			;9c27   ; C
	ld a,(ix+023h)		;9c28   ; +23...
	sub (ix+033h)		;9c2b   ; ...- +33
	add a,c			;9c2e   ; + lo que llevaba
	call c,a_255		;9c2f   ; pasado: 255
	push af			;9c32   ; se guarda
	or b			;9c33   ; con B
	ld b,a			;9c34   ; B
	pop af			;9c35   ; A
	ld de,02093h		;9c36   ; 0x2093
	push bc			;9c39   ; se guarda
	call 018e1h		;9c3a   ; -> motor pon_variable | guardado
	pop bc			;9c3d   ; B
	ld de,02091h		;9c3e   ; 0x2091
	push bc			;9c41   ; se guarda
	call 018c4h		;9c42   ; -> motor lee_variable | lo que lleva
	pop bc			;9c45   ; B
	ld c,a			;9c46   ; C
	ld a,(ix+021h)		;9c47   ; +21...
	sub (ix+031h)		;9c4a   ; ...- +31
	add a,c			;9c4d   ; + lo que llevaba
	call c,a_255		;9c4e   ; pasado: 255
	push af			;9c51   ; se guarda
	or b			;9c52   ; con B
	ld b,a			;9c53   ; B
	pop af			;9c54   ; A
	ld de,02091h		;9c55   ; 0x2091
	push bc			;9c58   ; se guarda
	call 018e1h		;9c59   ; -> motor pon_variable | guardado
	pop bc			;9c5c   ; B
	xor a			;9c5d   ; 0
	ld (0c2cfh),a		;9c5e   ; 0xC2CF = 0
	ld a,b			;9c61   ; alguna?
	or a			;9c62   ; 0?
	ret z			;9c63   ; no: vuelve
	bit 6,(ix+01ch)		;9c64   ; bit 6 de +1C?
	ret nz			;9c68   ; si: vuelve
	ld a,001h		;9c69   ; 1
	ld (0c2cfh),a		;9c6b   ; 0xC2CF = 1
	ret			;9c6e   ; vuelve
danos_bit6:		; Si el enemigo de ahora tiene el bit 6 de +1C, 0xC2CF = 0
	call enemigo_ahora		;9c6f   ; IX = el enemigo
	bit 6,(ix+01ch)		;9c72   ; bit 6?
	ret z			;9c76   ; no: vuelve
	xor a			;9c77   ; 0
	ld (0c2cfh),a		;9c78   ; 0xC2CF = 0
	ret			;9c7b   ; vuelve
enemigo_ahora:		; IX = el enemigo al que se apunta (0xC2BC: 0 el primero 0xC800, 1 el segundo 0xCA40)
	ld a,(0c2bch)		;9c7c   ; cual
	ld ix,0c800h		;9c7f   ; el primero
	or a			;9c83   ; 0?
	ret z			;9c84   ; si
	ld ix,0ca40h		;9c85   ; el segundo
	ret			;9c89   ; vuelve
a_255:		; A = 255
	ld a,0ffh		;9c8a   ; 255
	ret			;9c8c   ; vuelve
apunta_elige:		; 0x9C9D guardando los registros
	push hl			;9c8d   ; se guardan
	push de			;9c8e
	push bc			;9c8f
	push ix		;9c90
	push af			;9c92
	call apunta		;9c93   ; elige
	pop af			;9c96   ; se recuperan
	pop ix		;9c97
	pop bc			;9c99
	pop de			;9c9a
	pop hl			;9c9b
	ret			;9c9c   ; vuelve
apunta:		; Elige a que enemigo se apunta (0xC2BC): el unico que haya; con dos, por el arma (0x9CE4) y su sitio (0x9D14); si cambia, 0x4F98 lo ensena
	ld a,(0c766h)		;9c9d   ; dos iguales?
	or a			;9ca0   ; 0?
	ld ix,0c800h		;9ca1   ; el primero
	ld c,000h		;9ca5   ; C = 0
	jr nz,L_9CD2		;9ca7   ; dos iguales: el primero
	ld a,(0c800h)		;9ca9   ; el primero
	or a			;9cac   ; existe?
	ld ix,0ca40h		;9cad   ; el segundo
	inc bc			;9cb1   ; C = 1
	jr z,L_9CD2		;9cb2   ; no: el segundo
	ld a,(0ca40h)		;9cb4   ; el segundo
	or a			;9cb7   ; existe?
	ld ix,0c800h		;9cb8   ; el primero
	dec bc			;9cbc   ; C = 0
	jr nz,L_9CCA		;9cbd   ; si: los dos
	push bc			;9cbf   ; se guardan
	push ix		;9cc0
	call arma_llega		;9cc2   ; cual llega
	pop ix		;9cc5   ; se recuperan
	pop bc			;9cc7
	jr L_9CD2		;9cc8   ; y sigue
L_9CCA:
	call arma_llega		;9cca   ; cual llega
	ret nc			;9ccd   ; no cambia: vuelve
	ld c,d			;9cce   ; C = D
	call apunta_sitio		;9ccf   ; cual
L_9CD2:
	ld a,(ix+001h)		;9cd2   ; el enemigo
	or a			;9cd5   ; 0?
	ret z			;9cd6   ; no hay: vuelve
	ld a,(0c2bch)		;9cd7   ; el de antes
	cp c			;9cda   ; el mismo?
	ret z			;9cdb   ; si: vuelve
	ld a,c			;9cdc   ; el nuevo
	ld (0c2bch),a		;9cdd   ; 0xC2BC
	call 04f98h		;9ce0   ; -> pagina1_d1 L_4F98 | se ensena
	ret			;9ce3   ; vuelve
arma_llega:		; D = 1 si el jugador (0xC7E5) esta en 16 o mas; si no, D = 0 solo si su sitio + el valor del arma (0xC2A5, tabla 0x9D08) no llega a 15 (si llega, vuelve sin cambiar); acarreo si 0xC2CB cambia
	ld a,(0c2a5h)		;9ce4   ; el arma
	ld e,a			;9ce7   ; E
	ld d,000h		;9ce8   ; D = 0
	ld hl,09d08h		;9cea   ; la tabla
	add hl,de			;9ced   ; la suya
	ld b,(hl)			;9cee   ; B = su valor
	ld a,(0c7e5h)		;9cef   ; el jugador
	cp 010h		;9cf2   ; 16 o mas?
	ld d,001h		;9cf4   ; D = 1
	jr nc,L_9CFD		;9cf6   ; si
	add a,b			;9cf8   ; + el valor
	cp 00fh		;9cf9   ; 15 o mas?
	ret nc			;9cfb   ; si: vuelve
	dec d			;9cfc   ; D = 0
L_9CFD:
	ld a,(0c2cbh)		;9cfd   ; 0xC2CB
	cp d			;9d00   ; igual?
	ret z			;9d01   ; si: vuelve
	ld a,d			;9d02   ; D
	ld (0c2cbh),a		;9d03   ; 0xC2CB
	scf			;9d06   ; acarreo
	ret			;9d07   ; vuelve

; ----------------------------------------------------------------------
; DATOS armas_9d08: Un valor por arma (12) que 0x9CE4 suma al sitio del
;   jugador: 1, 1, 1, 1, 2, 1, 2, 2, 2, 3, 1, 3
;   0x9d08..0x9d14  (12 bytes)
DATA_armas_9d08:
	defb 001h,001h,001h,001h,002h,001h,002h,002h,002h,003h,001h,003h	; 9d08  ............

; ======================================================================
; CODIGO 0x9d14..0x9fda  (710 bytes)
; ======================================================================


apunta_sitio:		; IX = el segundo (C = 1) o el primero (C = 0) segun la columna del primero (0xC803) y C
	ld a,(0c803h)		;9d14   ; la columna del primero
	cp 010h		;9d17   ; 16?
	ld a,c			;9d19   ; C
	ld b,000h		;9d1a   ; B = 0
	sbc a,b			;9d1c   ; - el acarreo
	ld ix,0ca40h		;9d1d   ; el segundo
	ld c,001h		;9d21   ; C = 1
	ret z			;9d23   ; 0: ese
	ld ix,0c800h		;9d24   ; el primero
	dec c			;9d28   ; C = 0
	ret			;9d29   ; vuelve
objetivo_elige:		; 0x9E44 (Z: nada); IX = HL; si 0x9EA9 no lo deja, 0x9DE6 con 0xFF; si no: la parte (0x9EFE), 0xC700/0xC705 = la parte, el sitio (0x4B9D a 0xC2A1), 0xC702 (0x9E19), y la lista de armas con balas (0xC150 a 0xC708)
	call enemigos_hay		;9d2a   ; 0x9E44
	ret z			;9d2d   ; 0: nada
	push hl			;9d2e   ; HL...
	pop ix		;9d2f   ; ...a IX
	call enemigo_vale		;9d31   ; 0x9EA9
	ld a,0ffh		;9d34   ; 0xFF
	jp nc,L_9DE6		;9d36   ; no
	call L_9EFE		;9d39   ; C = la parte
	ld b,040h		;9d3c   ; 0x40
	ld a,(0c705h)		;9d3e   ; la de antes
	cp c			;9d41   ; la misma?
	jr nz,L_9D49		;9d42   ; no
	call L_9EFA		;9d44   ; 0x9EFA
	ld b,046h		;9d47   ; 0x46
L_9D49:
	ld a,c			;9d49   ; la parte
	ld (0c700h),a		;9d4a   ; 0xC700
	ld (0c705h),a		;9d4d   ; 0xC705
	call 04b9dh		;9d50   ; -> pagina1_d1 L_4B9D | el sitio
	ld (0c2a1h),hl		;9d53   ; 0xC2A1
	call enemigo_num		;9d56   ; 0x9E19
	ld (0c702h),a		;9d59   ; 0xC702
	push ix		;9d5c
	pop de			;9d5e
	ld l,c			;9d5f
	ld h,000h		;9d60
	add hl,hl			;9d62
	add hl,hl			;9d63
	add hl,hl			;9d64
	add hl,hl			;9d65
	add hl,hl			;9d66
	add hl,de			;9d67
	ex de,hl			;9d68
	ld a,b			;9d69
	call 009fah		;9d6a   ; -> motor suma_a_de_m
	push de			;9d6d
	ld hl,0c150h		;9d6e
	ld bc,00300h		;9d71
	ld de,0c708h		;9d74
L_9D77:
	ld a,(hl)			;9d77   ; la casilla
	inc a			;9d78   ; vacia?
	jr z,L_9D8B		;9d79   ; si
	ld a,(hl)			;9d7b   ; el arma
	push de			;9d7c   ; se guardan
	push hl			;9d7d
	call objeto_palabra		;9d7e   ; DE = sus balas
	ld a,d			;9d81   ; D...
	or e			;9d82   ; ...o E?
	pop hl			;9d83   ; se recuperan
	pop de			;9d84
	jr z,L_9D8B		;9d85   ; sin balas
	inc c			;9d87   ; una mas
	ld a,(hl)			;9d88   ; el arma
	ld (de),a			;9d89   ; a la lista
	inc de			;9d8a   ; siguiente
L_9D8B:
	inc hl			;9d8b   ; la casilla siguiente
	djnz L_9D77		;9d8c   ; quedan
	pop de			;9d8e   ; DE
	ld a,c			;9d8f   ; cuantas
	and a			;9d90   ; 0?
	jr z,L_9DF2		;9d91   ; ninguna
	dec a			;9d93   ; una?
	ld a,(0c708h)		;9d94   ; la primera
	jr z,L_9DE6		;9d97   ; si: esa
	ld b,c			;9d99   ; B = cuantas
	ld hl,0c708h		;9d9a   ; la lista
	exx			;9d9d   ; los alternos
	ld hl,0c720h		;9d9e   ; los valores
	ld de,0c740h		;9da1   ; los numeros
	ld c,000h		;9da4   ; C = 0
	exx			;9da6   ; los normales
L_9DA7:
	push bc			;9da7   ; se guarda
	ld a,(hl)			;9da8   ; el arma
	push hl			;9da9   ; se guarda
	call arma_valor		;9daa   ; su valor
	exx			;9dad   ; los alternos
	ld (hl),a			;9dae   ; el valor
	inc hl			;9daf   ; siguiente
	ld a,c			;9db0   ; el numero
	ld (de),a			;9db1   ; guardado
	inc de			;9db2   ; siguiente
	inc c			;9db3   ; + 1
	exx			;9db4   ; los normales
	pop hl			;9db5   ; la lista
	inc hl			;9db6   ; siguiente
	pop bc			;9db7   ; la cuenta
	djnz L_9DA7		;9db8   ; quedan
	push bc			;9dba   ; se guarda
	call L_9F57		;9dbb   ; ordena
	pop bc			;9dbe   ; la cuenta
	ld hl,0c720h		;9dbf   ; los valores
	ld de,0c740h		;9dc2   ; los numeros
	ld b,c			;9dc5   ; B = cuantas
	dec b			;9dc6   ; - 1
	ld a,(de)			;9dc7   ; el primero
	ld c,a			;9dc8   ; C
	ld a,(hl)			;9dc9   ; su valor
L_9DCA:
	inc hl			;9dca   ; el siguiente
	inc de			;9dcb   ; siguiente
	cp (hl)			;9dcc   ; igual?
	jr z,L_9E25		;9dcd   ; si
	jr c,L_9DD4		;9dcf   ; menor
	ld a,(de)			;9dd1   ; el numero
	ld c,a			;9dd2   ; C
	ld a,(hl)			;9dd3   ; el valor
L_9DD4:
	djnz L_9DCA		;9dd4
	ld a,c			;9dd6   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0c708h		;9dd7
	call 009f5h		;9dda   ; -> motor suma_a_hl_m
	ld a,(hl)			;9ddd
	push af			;9dde
	call 06e5bh		;9ddf   ; -> pagina1_d1 punto_arma_tabla
	ld (0c2a1h),hl		;9de2
	pop af			;9de5
L_9DE6:
	ld (0c701h),a		;9de6
	cp 0feh		;9de9
	jr nz,L_9DEE		;9deb
	inc a			;9ded
L_9DEE:
	ld (0c2a5h),a		;9dee
	ret			;9df1
L_9DF2:
	ld a,0feh		;9df2
	jr L_9DE6		;9df4
arma_valor:		; El arma A en 0xC2A5 y en el disparo 0xC780 (+10), su punto (0x6E5B con 0xC2A1) a +1E/+1F, el menor (0x8A1B) y A = +30 del enemigo
	ld (0c2a5h),a		;9df6   ; 0xC2A5
	ld iy,0c780h		;9df9   ; el disparo del jugador
	ld (iy+010h),a		;9dfd   ; su arma
	ld hl,(0c2a1h)		;9e00   ; el sitio
	call 06e5bh		;9e03   ; -> pagina1_d1 punto_arma_tabla | 0x6E5B
	ld (iy+01eh),l		;9e06   ; x
	ld (iy+01fh),h		;9e09   ; y
	call disparo_menor		;9e0c   ; el menor
	push ix		;9e0f   ; el enemigo...
	pop hl			;9e11   ; ...a HL
	ld a,030h		;9e12   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9e14   ; -> motor suma_a_hl_m | sumado
	ld a,(hl)			;9e17   ; A = +30
	ret			;9e18   ; vuelve
enemigo_num:		; A = 0 si IX es el primero (0xC800), 1 si no
	push ix		;9e19   ; IX...
	pop hl			;9e1b   ; ...a HL
	ld de,0c800h		;9e1c   ; el primero
	xor a			;9e1f   ; 0
	sbc hl,de		;9e20   ; compara
	ret z			;9e22   ; el: 0
	inc a			;9e23   ; 1
	ret			;9e24   ; vuelve
L_9E25:
	push hl			;9e25
	push de			;9e26
	ld a,c			;9e27   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0c708h		;9e28
	call 009f5h		;9e2b   ; -> motor suma_a_hl_m
	ld a,(hl)			;9e2e
	push af			;9e2f
	ld a,(de)			;9e30   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0c708h		;9e31
	call 009f5h		;9e34   ; -> motor suma_a_hl_m
	ld a,(hl)			;9e37
	pop hl			;9e38
	cp h			;9e39
	pop de			;9e3a
	pop hl			;9e3b
	jr c,L_9E41		;9e3c
	ld a,(de)			;9e3e
	ld c,a			;9e3f
	ld a,(hl)			;9e40
L_9E41:
	jp L_9DD4		;9e41
enemigos_hay:		; Cuantos enemigos hay (0x9E7D, 0xC703 = B) y cuales (C): ninguno, Z; los dos (3), 0x9E58; uno solo...
	call enemigos_cuenta		;9e44   ; cuantos
	ld a,b			;9e47   ; B
	ld (0c703h),a		;9e48   ; 0xC703
	ld a,c			;9e4b   ; cuales
	and a			;9e4c   ; 0?
	ret z			;9e4d   ; ninguno
	cp 003h		;9e4e   ; los dos?
	jr z,parte_elige_azar		;9e50   ; si
	rra			;9e52   ; el primero?
	ret c			;9e53   ; si: acarreo
L_9E54:
	ex de,hl			;9e54
	or 001h		;9e55
	ret			;9e57
parte_elige_azar:		; Compara +20 de HL y DE: si DE es mayor, 0x9E54; una vez de cada 4 al azar, 0x9E54; si son iguales, al azar
	push hl			;9e58   ; se guardan
	push de			;9e59
	ld a,020h		;9e5a   ; +20...
	call 009f5h		;9e5c   ; -> motor suma_a_hl_m | ...en HL
	ld a,020h		;9e5f   ; +20...
	call 009fah		;9e61   ; -> motor suma_a_de_m | ...en DE
	ld a,(de)			;9e64   ; el de DE
	cp (hl)			;9e65   ; contra el de HL
	pop de			;9e66   ; se recuperan
	pop hl			;9e67
	jr z,L_9E75		;9e68   ; iguales
	call nc,L_9E54		;9e6a   ; mayor: 0x9E54
	call azar_c		;9e6d   ; al azar
	and 003h		;9e70   ; 0 a 3
	ret nz			;9e72   ; no 0: vuelve
	jr L_9E54		;9e73   ; 0x9E54
L_9E75:
	call azar_c		;9e75   ; al azar
	or a			;9e78   ; sin acarreo
	rra			;9e79   ; un bit
	ret c			;9e7a   ; 1: vuelve
	jr L_9E54		;9e7b
enemigos_cuenta:		; 0x9E8D sin contar a los dos iguales como uno (0xC766 a 0 mientras)
	ld a,(0c766h)		;9e7d   ; dos iguales
	push af			;9e80   ; se guarda
	xor a			;9e81   ; 0
	ld (0c766h),a		;9e82   ; 0xC766 = 0
	call enemigos_que		;9e85   ; la cuenta
	pop af			;9e88   ; lo de antes
	ld (0c766h),a		;9e89   ; otra vez
	ret			;9e8c   ; vuelve
enemigos_que:		; B = cuantos enemigos hay y C = cuales (bit 0 el primero, bit 1 el segundo; con dos iguales, solo el primero)
	ld hl,0c800h		;9e8d   ; el primero
	ld de,0ca40h		;9e90   ; el segundo
	ld bc,00000h		;9e93   ; B = C = 0
	ld a,(hl)			;9e96   ; el primero
	and a			;9e97   ; existe?
	jr z,L_9E9D		;9e98   ; no
	inc b			;9e9a   ; uno mas
	set 0,c		;9e9b   ; el bit 0
L_9E9D:
	ld a,(0c766h)		;9e9d   ; dos iguales?
	or a			;9ea0   ; 0?
	ret nz			;9ea1   ; si: vuelve
	ld a,(de)			;9ea2   ; el segundo
	and a			;9ea3   ; existe?
	ret z			;9ea4   ; no: vuelve
	inc b			;9ea5   ; uno mas
	set 1,c		;9ea6   ; el bit 1
	ret			;9ea8   ; vuelve
enemigo_vale:		; 0x9ED1 (acarreo: vale); si no y hay dos (0xC703), prueba con el otro
	call L_9ED1		;9ea9   ; 0x9ED1
	ret c			;9eac   ; vale: vuelve
	ld a,(0c703h)		;9ead   ; cuantos
	dec a			;9eb0   ; uno?
	jr z,L_9ECA		;9eb1   ; si
	push ix		;9eb3   ; IX...
	pop hl			;9eb5   ; ...a HL
	ld de,0c800h		;9eb6   ; el primero
	or a			;9eb9   ; sin acarreo
	sbc hl,de		;9eba   ; es el?
	ld ix,0ca40h		;9ebc   ; el segundo
	jr z,L_9EC6		;9ec0   ; si: el segundo
	ld ix,0c800h		;9ec2   ; el primero
L_9EC6:
	call L_9ED1		;9ec6
	ret c			;9ec9
L_9ECA:
	ld a,001h		;9eca
	ld (0c704h),a		;9ecc
	or a			;9ecf
	ret			;9ed0
L_9ED1:
	ld a,(ix+001h)		;9ed1
	call c220_de		;9ed4
	ld a,(hl)			;9ed7
L_9ED8:
	rra			;9ed8
	djnz L_9ED8		;9ed9
	ret			;9edb
L_9EDC:
	call c220_de		;9edc
	xor a			;9edf
	scf			;9ee0
L_9EE1:
	rla			;9ee1
	djnz L_9EE1		;9ee2
	or (hl)			;9ee4
	ld (hl),a			;9ee5
	ret			;9ee6
c220_de:		; A - 1: HL = 0xC220 + los bits 3-6 y B = los bits 0-2 + 1
	dec a			;9ee7   ; - 1
	ld c,a			;9ee8   ; C
	rrca			;9ee9   ; los bits 3-6...
	rrca			;9eea
	rrca			;9eeb
	and 00fh		;9eec   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0c220h		;9eee   ; 0xC220
	call 009f5h		;9ef1   ; -> motor suma_a_hl_m | + eso
	ld a,c			;9ef4   ; C
	and 007h		;9ef5   ; bits 0-2
	inc a			;9ef7   ; + 1
	ld b,a			;9ef8   ; B
	ret			;9ef9   ; vuelve
L_9EFA:
	ld a,046h		;9efa
	jr partes_lista		;9efc
L_9EFE:
	ld a,040h		;9efe
partes_lista:		; Las partes del enemigo IX desde +16 (B de ellas) que tienen algo: sus valores a 0xC720 y sus numeros (desde 1) a 0xC740 (antes, 64 bytes a 0)
	ld hl,0c720h		;9f00   ; 0xC720...
	ld de,0c721h		;9f03   ; DE = HL + 1
	ld bc,0003fh		;9f06   ; ...64 bytes...
	ld (hl),000h		;9f09   ; ...a 0
	ldir		;9f0b   ; borrado
	ld b,(ix+016h)		;9f0d   ; B = +16
	push ix		;9f10   ; el enemigo...
	pop de			;9f12   ; ...a DE
	call 009fah		;9f13   ; -> motor suma_a_de_m | + B
	ld hl,0c720h		;9f16   ; los valores
	exx			;9f19   ; los alternos
	ld hl,0c740h		;9f1a   ; los numeros
	exx			;9f1d   ; los normales
	ld c,001h		;9f1e   ; C = 1
L_9F20:
	ld a,(de)			;9f20   ; el valor
	and a			;9f21   ; 0?
	jr z,partes_lista_sigue		;9f22   ; si: se salta
	ld (hl),a			;9f24   ; a la lista
	inc hl			;9f25   ; siguiente
	ld a,c			;9f26   ; el numero
	exx			;9f27   ; los alternos
	ld (hl),a			;9f28   ; a la lista
	inc hl			;9f29   ; siguiente
	exx			;9f2a   ; los normales
partes_lista_sigue:		; +32 a DE, C + 1, otra parte; al acabar, ordena (0x9F3C) y C = el numero de la primera
	ld a,020h		;9f2b   ; +32
	call 009fah		;9f2d   ; -> motor suma_a_de_m | sumado
	inc c			;9f30   ; + 1
	djnz L_9F20		;9f31   ; quedan
	dec c			;9f33   ; C - 1
	call ordena_lista		;9f34   ; ordena
	ld a,(0c740h)		;9f37   ; la primera
	ld c,a			;9f3a   ; C
	ret			;9f3b   ; vuelve
ordena_lista:		; Ordena la lista de 0xC720 (con sus numeros en 0xC740) de mayor a menor: los punteros en 0xD680-0xD687 y 0xD688 = 0
	ld hl,0c721h		;9f3c   ; 0xC721
	ld (0d680h),hl		;9f3f   ; 0xD680 = 0xC721
	ld hl,0c720h		;9f42   ; 0xC720
	ld (0d682h),hl		;9f45   ; 0xD682 = 0xC720
	ld hl,0c741h		;9f48   ; 0xC741
	ld (0d684h),hl		;9f4b   ; 0xD684 = 0xC741
	ld hl,0c740h		;9f4e   ; 0xC740
	ld (0d686h),hl		;9f51   ; 0xD686 = 0xC740
	xor a			;9f54   ; 0
	jr L_9F71		;9f55   ; y sigue
L_9F57:
	ld hl,0c741h		;9f57
	ld (0d680h),hl		;9f5a   ; 0xD680 op_primero = HL (la orden en curso: el primer operando (nibble))
	ld hl,0c740h		;9f5d
	ld (0d682h),hl		;9f60   ; 0xD682 op_destino = HL (la orden en curso: el registro destino (nibble))
	ld hl,0c721h		;9f63
	ld (0d684h),hl		;9f66   ; 0xD684 op_hl = HL (HL guardado mientras se hace la orden)
	ld hl,0c720h		;9f69
	ld (0d686h),hl		;9f6c
	ld a,001h		;9f6f
L_9F71:
	ld (0d688h),a		;9f71
	ld b,c			;9f74
	dec b			;9f75
	ret z			;9f76
L_9F77:
	push bc			;9f77
	ld hl,(0d680h)		;9f78   ; HL = 0xD680 op_primero (la orden en curso: el primer operando (nibble))
	ld de,(0d682h)		;9f7b   ; DE = 0xD682 op_destino (la orden en curso: el registro destino (nibble))
	exx			;9f7f
	ld hl,(0d684h)		;9f80   ; HL = 0xD684 op_hl (HL guardado mientras se hace la orden)
	ld de,(0d686h)		;9f83
	exx			;9f87
	ld b,c			;9f88
	dec b			;9f89
L_9F8A:
	call compara_cambia		;9f8a   ; compara y cambia
	inc hl			;9f8d   ; siguiente
	inc de			;9f8e   ; siguiente
	exx			;9f8f   ; los alternos
	inc hl			;9f90   ; siguiente
	inc de			;9f91   ; siguiente
	exx			;9f92   ; los normales
	djnz L_9F8A		;9f93   ; quedan
	pop bc			;9f95   ; la pasada
	djnz L_9F77		;9f96   ; otra
	ret			;9f98   ; vuelve
compara_cambia:		; Con 0xD688 a 0, si (DE) es menor que (HL) los cambia (y sus numeros); con 0xD688, al reves
	ld a,(0d688h)		;9f99   ; 0xD688
	and a			;9f9c   ; 0?
	ld a,(de)			;9f9d   ; (DE)
	jr nz,L_9FAB		;9f9e   ; no: al reves
	cp (hl)			;9fa0   ; contra (HL)
	ret nc			;9fa1   ; mayor o igual: nada
L_9FA2:
	call cambia		;9fa2
	exx			;9fa5
	call cambia		;9fa6
	exx			;9fa9
	ret			;9faa
L_9FAB:
	cp (hl)			;9fab
	ret c			;9fac
	jr L_9FA2		;9fad
cambia:		; Cambia (HL) y (DE)
	ld c,(hl)			;9faf   ; C = (HL)
	ld a,(de)			;9fb0   ; (DE)
	ld (hl),a			;9fb1   ; a (HL)
	ld a,c			;9fb2   ; C
	ld (de),a			;9fb3   ; a (DE)
	ret			;9fb4   ; vuelve
turno_ataca:		; El enemigo que ataca (0x9245): si su +17 (la espera) es 0, elige (0xA039) y hace (0xA2B4); si no, una menos (0 con 0xC2FB)
	call enemigo_ataca		;9fb5   ; el enemigo
	ld a,(ix+017h)		;9fb8   ; +17
	or a			;9fbb   ; 0?
	jr nz,L_9FC5		;9fbc   ; no: espera
	call ataque_elige		;9fbe   ; elige
	call ataque_hace		;9fc1   ; hace
	ret			;9fc4   ; vuelve
L_9FC5:
	dec a			;9fc5   ; una menos
	ld (ix+017h),a		;9fc6   ; +17
	ld a,(0c2fbh)		;9fc9   ; 0xC2FB
	or a			;9fcc   ; 0?
	jr z,L_9FD3		;9fcd   ; si
	xor a			;9fcf   ; 0
	ld (ix+017h),a		;9fd0   ; +17 = 0
L_9FD3:
	ld (0c760h),a		;9fd3
	ld (0c761h),a		;9fd6
	ret			;9fd9

; ----------------------------------------------------------------------
; DATOS sin_trazar_9FDA: 34 bytes de codigo que el trazado no alcanza: call
;   0x4471 y comparaciones con +28/+2C del enemigo; 0xC760 = 0x0C
;   0x9fda..0x9ffc  (34 bytes)
DATA_sin_trazar_9FDA:
	defb 0cdh,071h,044h,038h,017h,0ddh,07eh,028h,0cbh,03fh,0cbh,03fh,0ddh,0beh,020h,030h	; 9fda  .qD8..~(.?.?.. 0
	defb 00bh,0ddh,07eh,02ch,0cbh,03fh,0cbh,03fh,0ddh,0beh,024h,0d0h,03eh,00ch,032h,060h	; 9fea  ..~,.?.?..$.>.2`
	defb 0c7h,0c9h	; 9ffa

; ======================================================================
; CODIGO 0x9ffc..0xa194  (408 bytes)
; ======================================================================


quien_ataca:		; Cual de los dos ataca (0xC762): si hay uno, ese; si hay dos, la primera vez al azar (0xC763) y luego por turnos
	call enemigos_que		;9ffc   ; cuantos
	ld a,b			;9fff   ; B
	dec a			;a000   ; uno?
	jr z,L_A011		;a001   ; si
	ld hl,0c763h		;a003   ; 0xC763
	ld a,(hl)			;a006   ; ya empezo?
	and a			;a007   ; 0?
	jr nz,quien_turno		;a008   ; si: por turnos
	ld (hl),001h		;a00a   ; empieza
	call azar_c		;a00c   ; al azar
	jr quien_azar		;a00f   ; y sigue
L_A011:
	ld a,c			;a011
quien_azar:		; IX = el primero (acarreo de A) o el segundo, y A = 0 o 1
	ld ix,0c800h		;a012   ; el primero
	rra			;a016   ; un bit
	ld a,000h		;a017   ; 0
	jr c,L_A020		;a019   ; acarreo: el primero
	ld ix,0ca40h		;a01b   ; el segundo
	inc a			;a01f   ; 1
L_A020:
	ld (0c762h),a		;a020
	ret			;a023
quien_turno:		; 0xC762 cambia de uno al otro; IX = el que toca
	ld hl,0c762h		;a024   ; el de antes
	ld a,(hl)			;a027   ; A
	xor 001h		;a028   ; el otro
	ld (hl),a			;a02a   ; guardado
	ld ix,0c800h		;a02b   ; el primero
	jr z,L_A035		;a02f   ; 0: el primero
	ld ix,0ca40h		;a031   ; el segundo
L_A035:
	inc hl			;a035
	ld (hl),000h		;a036
	ret			;a038
ataque_elige:		; Lo que hace el enemigo IX: los enemigos 0x2A, 0x28/0x29 (cada 0xC770 turnos el 0x0A) y 0x2F tienen lo suyo; los demas por su ficha (0xA156, 0xA1E0): un ataque fijo (bit 7), una de sus armas (0xA0AA) o lo de 0xA0DF
	ld a,(ix+001h)		;a039   ; el enemigo
	cp 02ah		;a03c   ; 0x2A?
	jr z,L_A072		;a03e   ; si
	cp 028h		;a040   ; 0x28?
	jr z,ataque_cada		;a042   ; si
	cp 029h		;a044   ; 0x29?
	jr z,ataque_cada		;a046   ; si
	cp 02fh		;a048   ; 0x2F?
	jr z,L_A09E		;a04a   ; si
	call ataque_fijo		;a04c   ; 0xA156
	ret c			;a04f   ; acarreo: vuelve
	ld a,(ix+013h)		;a050   ; +13
	and a			;a053   ; 0?
	ld a,000h		;a054   ; 0
	jp nz,L_A18F		;a056   ; no: ese
L_A059:
	call L_A1E0		;a059   ; la ficha
	ld a,(hl)			;a05c   ; el byte
	rla			;a05d   ; bit 7?
	jr c,L_A077		;a05e   ; si
	rla			;a060   ; bit 6?
	jp c,L_A10A		;a061   ; si
	ld a,(hl)			;a064   ; el byte
	and 03fh		;a065   ; bits 0-5
	ld c,a			;a067   ; C
	cp 004h		;a068   ; 4 o mas?
	jr nc,ataque_4		;a06a   ; si
	call arma_prueba		;a06c   ; un arma
	jp L_A18F		;a06f   ; se hace
L_A072:
	ld a,00bh		;a072
	jp L_A18F		;a074
L_A077:
	call azar_c		;a077
	and 003h		;a07a
	jr nz,menor_de_armas		;a07c
	inc a			;a07e
menor_de_armas:		; B = el menor de A y las armas que tiene (0xA138)
	ld b,a			;a07f   ; B = A
	call armas_cuantas		;a080   ; las armas
	ld a,c			;a083   ; cuantas
	cp b			;a084   ; contra B
	jr nc,L_A088		;a085   ; mas: se queda
	ld b,c			;a087   ; B = cuantas
L_A088:
	ld a,b			;a088
	call arma_prueba		;a089
	jp L_A18F		;a08c
ataque_cada:		; Los 0x28/0x29: la cuenta 0xC770; al llegar a 0, el ataque 0x0A
	ld hl,0c770h		;a08f   ; la cuenta
	ld a,(hl)			;a092   ; A
	and a			;a093   ; 0?
	jr z,L_A059		;a094   ; si: lo normal
	dec (hl)			;a096   ; una menos
	jr nz,L_A059		;a097   ; aun no: lo normal
	ld a,00ah		;a099   ; el 0x0A
	jp L_A18F		;a09b   ; se hace
L_A09E:
	ld a,(ix+020h)		;a09e
	cp 010h		;a0a1
	jr nc,L_A059		;a0a3
	ld a,00ah		;a0a5
	jp L_A18F		;a0a7
arma_prueba:		; Prueba el arma B (0xA0C7); si no vale, las otras dos que tenga en orden (0xA0D7); NZ si alguna vale
	ld b,a			;a0aa   ; B
	call arma_vale		;a0ab   ; vale?
	ret nz			;a0ae   ; si: vuelve
	push bc			;a0af   ; se guarda
	call armas_cuantas		;a0b0   ; cuantas armas
	ld a,c			;a0b3   ; C
	pop bc			;a0b4   ; B
	dec a			;a0b5   ; una sola?
	ret z			;a0b6   ; si: vuelve
	call arma_siguiente		;a0b7   ; la siguiente
	call arma_vale		;a0ba   ; vale?
	ret nz			;a0bd   ; si: vuelve
	call arma_siguiente		;a0be   ; la siguiente
	call arma_vale		;a0c1   ; vale?
	ret nz			;a0c4   ; si: vuelve
	xor a			;a0c5   ; ninguna
	ret			;a0c6   ; vuelve
arma_vale:		; 0xC760 = B y lo que da 0x9265 (NZ si vale)
	push bc			;a0c7   ; se guardan
	push ix		;a0c8
	ld a,b			;a0ca   ; B
	ld (0c760h),a		;a0cb   ; 0xC760
	call L_9265		;a0ce   ; 0x9265
	pop ix		;a0d1   ; se recuperan
	pop bc			;a0d3
	and a			;a0d4   ; 0?
	ld a,b			;a0d5   ; A = B
	ret			;a0d6   ; vuelve
arma_siguiente:		; B + 1 (de 1 a 3)
	inc b			;a0d7   ; + 1
	ld a,b			;a0d8   ; A
	cp 004h		;a0d9   ; 4?
	ret c			;a0db   ; no: vuelve
	ld b,001h		;a0dc   ; 1
	ret			;a0de   ; vuelve
ataque_4:		; Los ataques 4-7 de la ficha: con su parte +3E viva (0x85AC)...
	ld a,c			;a0df   ; el ataque
	sub 004h		;a0e0   ; - 4
	cp 004h		;a0e2   ; 4 o mas?
	jr nc,L_A0EE		;a0e4   ; si
	ld a,(ix+03eh)		;a0e6   ; la parte +3E
	call parte_viva_g		;a0e9   ; viva?
	jr c,L_A077		;a0ec   ; no
L_A0EE:
	ld a,(hl)			;a0ee
	sub 003h		;a0ef
	ld b,a			;a0f1
	ld a,(ix+010h)		;a0f2
L_A0F5:
	rra			;a0f5   ; el bit
	djnz L_A0F5		;a0f6   ; quedan
	jp nc,L_A077		;a0f8   ; sin el
	ld a,(hl)			;a0fb   ; el byte
	push hl			;a0fc   ; se guarda
	call L_A234		;a0fd   ; 0xA234
	pop hl			;a100   ; HL
	jp nz,L_A077		;a101   ; no vale
	ld a,(hl)			;a104   ; el byte
	and 07fh		;a105   ; sin el bit 7
	jp L_A18F		;a107   ; se hace
L_A10A:
	ld a,(ix+03eh)		;a10a
	call parte_viva_g		;a10d
	jp c,L_A077		;a110
	ld a,(ix+010h)		;a113
	ld c,004h		;a116
	ld b,005h		;a118
	ld hl,0d680h		;a11a   ; HL apunta a 0xD680 op_primero (la orden en curso: el primer operando (nibble))
	ld d,000h		;a11d
L_A11F:
	rra			;a11f
	jr nc,L_A125		;a120
	ld (hl),c			;a122
	inc d			;a123
	inc hl			;a124
L_A125:
	inc c			;a125   ; + 1
	djnz L_A11F		;a126   ; quedan
	ld a,d			;a128   ; D
	dec a			;a129   ; - 1
	ld hl,0d680h		;a12a   ; 0xD680
	jr z,L_A0EE		;a12d   ; 0
	call azar_c		;a12f   ; al azar
	rra			;a132   ; un bit
	jr c,L_A0EE		;a133   ; acarreo
	inc hl			;a135   ; el siguiente
	jr L_A0EE		;a136   ; y sigue
armas_cuantas:		; C = cuantas armas tiene el enemigo (+38, +3A, +3C no 0) y D = cuales (bits 0-2)
	ld c,000h		;a138   ; C = 0
	ld d,c			;a13a   ; D = 0
	ld a,(ix+038h)		;a13b   ; la 1
	and a			;a13e   ; 0?
	jr z,L_A144		;a13f   ; si
	inc c			;a141   ; una mas
	set 0,d		;a142   ; bit 0
L_A144:
	ld a,(ix+03ah)		;a144
	and a			;a147
	jr z,arma_3		;a148
	inc c			;a14a
	set 1,d		;a14b
arma_3:		; Con la 3 (+3C): C + 1 y el bit 1 de D
	ld a,(ix+03ch)		;a14d   ; la 3
	and a			;a150   ; 0?
	ret z			;a151   ; si: vuelve
	inc c			;a152   ; una mas
	set 1,d		;a153   ; bit 1
	ret			;a155   ; vuelve
ataque_fijo:		; Si el enemigo tiene +13, 0xA188; si no, con +24 a 0: ...
	ld a,(ix+013h)		;a156   ; +13
	and a			;a159   ; 0?
	jr nz,L_A188		;a15a   ; no
	ld a,(ix+024h)		;a15c   ; +24
	and a			;a15f   ; 0?
	ret nz			;a160   ; no: vuelve
	ld a,(ix+001h)		;a161   ; el enemigo
	cp 002h		;a164   ; 2?
	ld b,007h		;a166   ; 7
	jr nz,ataque_azar		;a168   ; no
	ld b,001h		;a16a   ; 1
ataque_azar:		; +13 del enemigo = la tabla 0xA197 + B + (al azar and B; 6 pasa a 3 y 7 a 4)
	ld hl,0a197h		;a16c   ; la tabla
	call 009f5h		;a16f   ; -> motor suma_a_hl_m | + B
	call azar_c		;a172   ; al azar
	and b			;a175   ; con B
	cp 006h		;a176   ; 6?
	jr nz,L_A17C		;a178   ; no
	ld a,003h		;a17a   ; 3
L_A17C:
	cp 007h		;a17c   ; 7?
	jr nz,L_A182		;a17e   ; no
	ld a,004h		;a180   ; 4
L_A182:
	add a,(hl)			;a182   ; + la tabla
	ld (ix+013h),a		;a183   ; +13
	or a			;a186   ; sin acarreo
	ret			;a187   ; vuelve
L_A188:
	or a			;a188
	dec (ix+013h)		;a189
	ret nz			;a18c
	ld a,009h		;a18d
L_A18F:
	ld (0c760h),a		;a18f
	scf			;a192
	ret			;a193

; ----------------------------------------------------------------------
; DATOS sin_trazar_A194: 4 bytes de codigo que el trazado no alcanza: ld
;   a,0x0A; jr atras
;   0xa194..0xa198  (4 bytes)
DATA_sin_trazar_A194:
	defb 03eh,00ah,018h,0f7h	; a194

; ----------------------------------------------------------------------
; DATOS tabla_a198: 72 bytes de valores 1, 2 o 3
;   0xa198..0xa1e0  (72 bytes)
DATA_tabla_a198:
	defb 001h,001h,001h,002h,001h,002h,001h,001h,001h,001h,002h,001h,001h,001h,002h,001h	; a198  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,001h,001h,001h,001h,001h,001h	; a1a8  ................
	defb 001h,001h,001h,001h,002h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a1b8  ................
	defb 001h,001h,001h,001h,001h,001h,001h,002h,002h,001h,001h,001h,001h,001h,002h,002h	; a1c8  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; a1d8  ........

; ======================================================================
; CODIGO 0xa1e0..0xa23c  (92 bytes)
; ======================================================================


L_A1E0:
	ld a,(ix+001h)		;a1e0   ; A = la entrada (palabra_de_tabla)
	ld hl,0a718h		;a1e3   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a1e6   ; -> motor palabra_de_tabla_m
	ld a,(ix+011h)		;a1e9   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;a1ec   ; -> motor suma_a_hl_m
	ld a,(ix+011h)		;a1ef
	inc a			;a1f2
	cp (ix+012h)		;a1f3
	jr c,L_A1F9		;a1f6
	xor a			;a1f8
L_A1F9:
	ld (ix+011h),a		;a1f9
	ret			;a1fc
enemigo_tamano_azar:		; +12 del enemigo = el byte de antes de su lista (tabla 0xA71A por el enemigo); luego un numero al azar menor que ese (con 1, 3, 7 o 15 de mascara)
	ld a,(ix+001h)		;a1fd   ; el enemigo
	dec a			;a200   ; desde 0
	ld hl,0a71ah		;a201   ; la tabla
	ld e,a			;a204   ; E
	ld d,000h		;a205   ; D = 0
	add hl,de			;a207   ; x 2
	add hl,de			;a208
	ld e,(hl)			;a209   ; la lista...
	inc hl			;a20a
	ld d,(hl)			;a20b   ; ...en DE
	dec de			;a20c   ; el byte de antes
	ld a,(de)			;a20d   ; A
	ld (ix+012h),a		;a20e   ; +12
	cp 009h		;a211   ; 9 o mas?
	ld d,00fh		;a213   ; 15
	jr nc,L_A225		;a215   ; si
	cp 004h		;a217   ; 4 o mas?
	ld d,007h		;a219   ; 7
	jr nc,L_A225		;a21b   ; si
	cp 002h		;a21d   ; 2 o mas?
	ld d,003h		;a21f   ; 3
	jr nc,L_A225		;a221   ; si
	ld d,001h		;a223   ; 1
L_A225:
	push af			;a225   ; se guarda
	call azar_c		;a226   ; al azar
	pop bc			;a229   ; B = el limite
	and d			;a22a   ; con la mascara
	cp b			;a22b   ; menor?
	jr c,L_A230		;a22c   ; si
	ld a,b			;a22e   ; el limite...
	dec a			;a22f   ; ...- 1
L_A230:
	ld (ix+011h),a		;a230
	ret			;a233
L_A234:
	sub 004h		;a234
	cp 005h		;a236
	ret nc			;a238
	call 009ffh		;a239   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_A23C: Tabla de saltos (5 destinos de codigo), tras el call de
;   0xA239
;   0xa23c..0xa246  (10 bytes)
DATA_saltos_A23C:
	defw 0a246h,0a24eh,0a256h,0a25bh,0a260h	; a23c

; ======================================================================
; CODIGO 0xa246..0xa2dd  (151 bytes)
; ======================================================================


c218_lee:		; NZ si 0xC218 no es 0
	ld hl,0c218h		;a246   ; 0xC218
	ld a,(hl)			;a249   ; A
	and a			;a24a   ; 0?
	ret nz			;a24b   ; no: vuelve
	xor a			;a24c   ; 0
	ret			;a24d   ; vuelve
L_A24E:
	ld hl,0c765h		;a24e
L_A251:
	ld a,(hl)			;a251
	or a			;a252
	ret nz			;a253
	xor a			;a254
	ret			;a255
L_A256:
	ld hl,0c766h		;a256
	jr L_A251		;a259
L_A25B:
	ld hl,0c767h		;a25b
	jr L_A251		;a25e
alguno_vivo:		; Mira si queda el primero o el segundo enemigo
	ld a,(0c800h)		;a260   ; el primero
	and a			;a263   ; existe?
	jr z,L_A26B		;a264   ; no
	ld a,(0ca40h)		;a266   ; el segundo
	and a			;a269   ; existe?
	ret nz			;a26a   ; si: vuelve
L_A26B:
	ld a,(ix+001h)		;a26b   ; A = la entrada (palabra_de_tabla)
	ld hl,0a876h		;a26e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a271   ; -> motor palabra_de_tabla_m
	ld a,(hl)			;a274
	ld b,a			;a275
	dec a			;a276
	inc hl			;a277
	ld a,(hl)			;a278
	jr z,L_A288		;a279
	call azar_c		;a27b
	and 003h		;a27e
	cp b			;a280
	jr c,L_A284		;a281
	xor a			;a283
L_A284:
	call 009f5h		;a284   ; -> motor suma_a_hl_m
	ld a,(hl)			;a287
L_A288:
	ld (0c764h),a		;a288
	xor a			;a28b
	ret			;a28c
cuentas_baja:		; Las cuentas 0xC765, 0xC766 y 0xC767 bajan una (0xA2AD); si 0xC767 llega a 0, 0xA2A3
	ld hl,0c765h		;a28d   ; 0xC765
	call cuenta_baja		;a290   ; baja
	ld hl,0c766h		;a293   ; 0xC766
	call cuenta_baja		;a296   ; baja
	ld hl,0c767h		;a299   ; 0xC767
	call cuenta_baja		;a29c   ; baja
	call c,L_A2A3		;a29f   ; llego: 0xA2A3
	ret			;a2a2   ; vuelve
L_A2A3:
	ld a,02bh		;a2a3
	call 059c3h		;a2a5   ; -> pagina1_d1 aviso
	ld a,081h		;a2a8
	jp 04fd6h		;a2aa   ; -> pagina1_d1 L_4FD6
cuenta_baja:		; (HL) - 1 si no era 0; acarreo si llega a 0
	ld a,(hl)			;a2ad   ; la cuenta
	and a			;a2ae   ; 0?
	ret z			;a2af   ; si: vuelve
	dec (hl)			;a2b0   ; una menos
	ret nz			;a2b1   ; no llego: vuelve
	scf			;a2b2   ; acarreo
	ret			;a2b3   ; vuelve
ataque_hace:		; Segun el ataque elegido (0xC760): el 9, el 8 y los 4-8...
	ld a,(0c760h)		;a2b4   ; el ataque
	cp 009h		;a2b7   ; 9?
	jp z,L_A2D7		;a2b9   ; si
	sub 004h		;a2bc   ; - 4
	cp 005h		;a2be   ; 5 o mas?
	jp nc,L_A2D7		;a2c0   ; si
	ld a,(0c760h)		;a2c3   ; el ataque
	cp 008h		;a2c6   ; 8?
	jp z,L_A2CE		;a2c8   ; si
	jp L_A2D7		;a2cb   ; los demas
L_A2CE:
	call azar_c7ff		;a2ce
	ret c			;a2d1
	xor a			;a2d2
	ld (0c764h),a		;a2d3
	ret			;a2d6
L_A2D7:
	ld a,001h		;a2d7
	ld (0c761h),a		;a2d9
	ret			;a2dc

; ----------------------------------------------------------------------
; DATOS sin_trazar_A2DD: 21 bytes de codigo que el trazado no alcanza: C =
;   cuantos de 0xC800 y 0xCA40 existen
;   0xa2dd..0xa2f2  (21 bytes)
DATA_sin_trazar_A2DD:
	defb 00eh,000h,03ah,000h,0c8h,0a7h,028h,001h,00ch,03ah,040h,0cah,0a7h,028h,001h,00ch	; a2dd  ..:...(..:@..(..
	defb 0cbh,019h,0cbh,019h,0c9h	; a2ed

; ======================================================================
; CODIGO 0xa2f2..0xa4c0  (462 bytes)
; ======================================================================


refuerzo_cuenta:		; Si falta alguno de los dos enemigos, la cuenta 0xC771 baja una (acarreo) si no era 0
	ld a,(0c800h)		;a2f2   ; el primero
	and a			;a2f5   ; existe?
	jr z,L_A2FD		;a2f6   ; no
	ld a,(0ca40h)		;a2f8   ; el segundo
	and a			;a2fb   ; existe?
	ret nz			;a2fc   ; los dos: vuelve
L_A2FD:
	ld hl,0c771h		;a2fd   ; la cuenta
	ld a,(hl)			;a300   ; A
	and a			;a301   ; 0?
	ret z			;a302   ; si: vuelve
	dec (hl)			;a303   ; una menos
	scf			;a304   ; acarreo
	ret			;a305   ; vuelve
enemigos_mueven:		; Con las acciones 0 y 1 (0xC2AA): el primero y (si no son iguales) el segundo se mueven (0xA31C)
	ld a,(0c2aah)		;a306   ; la accion
	cp 002h		;a309   ; 2 o mas?
	ret nc			;a30b   ; si: nada
	ld ix,0c800h		;a30c   ; el primero
	call enemigo_mueve		;a310   ; se mueve
	ld a,(0c766h)		;a313   ; dos iguales?
	or a			;a316   ; 0?
	ret nz			;a317   ; si: vuelve
	ld ix,0ca40h		;a318   ; el segundo
enemigo_mueve:		; El enemigo IX (si existe y no espera +17): el 0x34 a lo suyo (0xA625); los demas: su sitio (+2/+3) a 0xC768 y, segun 0x8EDC, 0xA5E1 y 0xA54F, a donde va
	ld a,(ix+001h)		;a31c   ; existe?
	and a			;a31f   ; 0?
	ret z			;a320   ; no: vuelve
	ld a,(ix+017h)		;a321   ; espera?
	or a			;a324   ; 0?
	ret nz			;a325   ; si: vuelve
	ld a,(ix+001h)		;a326   ; el enemigo
	cp 034h		;a329   ; 0x34?
	jp z,mueve_34		;a32b   ; si
	ld h,(ix+003h)		;a32e   ; +3
	ld l,(ix+002h)		;a331   ; +2
	ld (0c768h),hl		;a334   ; 0xC768 = el sitio
	push ix		;a337   ; se guardan
	push iy		;a339
	call L_8EDC		;a33b   ; 0x8EDC
	pop iy		;a33e   ; se recuperan
	pop ix		;a340
	jp nc,L_A3EC		;a342   ; no
	call sitio_prueba_disparo		;a345   ; 0xA5E1
	jp nc,L_A3EC		;a348   ; no
	call L_A54F		;a34b   ; 0xA54F
	ld b,002h		;a34e   ; 2
	ld de,0c728h		;a350   ; 0xC728
	ld a,004h		;a353
	call enemigo_prueba		;a355
	ld b,0feh		;a358
	ld de,0c730h		;a35a
	ld a,002h		;a35d
	call enemigo_prueba		;a35f
	ld b,000h		;a362
	ld de,0c738h		;a364
	ld a,001h		;a367
	call enemigo_prueba		;a369
	push ix		;a36c
	pop hl			;a36e
	ld a,028h		;a36f   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;a371   ; -> motor suma_a_hl_m
	ld de,0c748h		;a374
	ld bc,00008h		;a377
	ldir		;a37a
	push ix		;a37c
	pop de			;a37e
	ld a,020h		;a37f
	call 009fah		;a381   ; -> motor suma_a_de_m
	ld b,003h		;a384
	ld hl,0c728h		;a386
L_A389:
	push bc			;a389
	push de			;a38a
	ld b,008h		;a38b
L_A38D:
	ld a,004h		;a38d   ; 4?
	cp b			;a38f   ; contra B
	jr z,L_A395		;a390   ; si
	ld a,(de)			;a392   ; el de DE...
	sub (hl)			;a393   ; ...- el de HL
	ld (hl),a			;a394   ; a HL
L_A395:
	inc hl			;a395   ; siguiente
	inc de			;a396   ; siguiente
	djnz L_A38D		;a397   ; quedan
	pop de			;a399   ; DE
	pop bc			;a39a   ; BC
	djnz L_A389		;a39b   ; quedan
	ld hl,0c728h		;a39d   ; 0xC728
	ld de,0c76ah		;a3a0   ; a 0xC76A
	ld b,002h		;a3a3   ; B = 2
	call menor_pon		;a3a5   ; el menor
	ld hl,0c730h		;a3a8   ; 0xC730
	ld de,0c76ch		;a3ab   ; a 0xC76C
	ld b,001h		;a3ae   ; B = 1
	call menor_pon		;a3b0   ; el menor
	ld hl,0c738h		;a3b3   ; 0xC738
	ld de,0c76eh		;a3b6   ; a 0xC76E
	ld b,000h		;a3b9   ; B = 0
	call menor_pon		;a3bb   ; el menor
	call sitio_elige		;a3be   ; el elegido
	ld b,a			;a3c1   ; B
	ld c,a			;a3c2   ; C
	ld a,(ix+014h)		;a3c3   ; +14
	inc b			;a3c6   ; + 1
L_A3C7:
	rra			;a3c7
	djnz L_A3C7		;a3c8
	ld a,c			;a3ca
	jr c,paso_x		;a3cb
	xor a			;a3cd
paso_x:		; DE = -2, 0 o 2 en x segun A (1, menos, mas)
	cp 001h		;a3ce   ; 1?
	ld de,0fe00h		;a3d0   ; -2
	jr z,enemigo_al_sitio		;a3d3   ; si
	ld d,000h		;a3d5   ; 0
	jr c,enemigo_al_sitio		;a3d7   ; menos
	ld d,002h		;a3d9   ; 2
enemigo_al_sitio:		; +2/+3 = el sitio 0xC768 y +6/+7 = el sitio + DE
	ld hl,(0c768h)		;a3db   ; el sitio
	ld (ix+002h),l		;a3de   ; +2
	ld (ix+003h),h		;a3e1   ; +3
	add hl,de			;a3e4   ; + DE
	ld (ix+006h),l		;a3e5   ; +6
	ld (ix+007h),h		;a3e8   ; +7
	ret			;a3eb   ; vuelve
L_A3EC:
	ld de,00000h		;a3ec
	jr enemigo_al_sitio		;a3ef
enemigo_prueba:		; Prueba el sitio 0xC768 + B: si vale (A y +14), lo pone y mira lo que tapa con el disparo 0xC780...
	ld c,000h		;a3f1   ; C = 0
	ld hl,(0c768h)		;a3f3   ; el sitio
	add hl,bc			;a3f6   ; + B
	and (ix+014h)		;a3f7   ; vale?
	jr z,ocho_a_cero		;a3fa   ; no
	ld (ix+002h),l		;a3fc   ; +2
	ld (ix+003h),h		;a3ff   ; +3
	ld (ix+006h),l		;a402   ; +6
	ld (ix+007h),h		;a405   ; +7
	push de			;a408   ; se guardan
	push ix		;a409
	push iy		;a40b
	ld iy,0c780h		;a40d   ; el disparo del jugador
	ld c,001h		;a411   ; C = 1
	call partes_suma4		;a413   ; sumas
	call disparo_menor		;a416   ; el menor
	call resta_sumas		;a419   ; resta
	pop iy		;a41c   ; se recuperan
	pop ix		;a41e
	push ix		;a420   ; el enemigo...
	pop hl			;a422   ; ...a HL
	ld a,030h		;a423   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;a425   ; -> motor suma_a_hl_m
	pop de			;a428
	ld bc,00006h		;a429
	ldir		;a42c
	dec de			;a42e
	dec de			;a42f
	ld a,(ix+01ah)		;a430
	or a			;a433
	ld a,0ffh		;a434
	jr nz,L_A43B		;a436
	ld a,(ix+01bh)		;a438
L_A43B:
	ld (de),a			;a43b
	ret			;a43c
ocho_a_cero:		; 8 bytes de DE a 0
	ld h,d			;a43d   ; HL = DE
	ld l,e			;a43e
	inc de			;a43f   ; DE + 1
	ld bc,00007h		;a440   ; 7 mas
	ld (hl),000h		;a443   ; a 0
	ldir		;a445   ; borrado
	ret			;a447   ; vuelve
menor_pon:		; (DE) = lo que da 0xA453 con HL y (DE + 1) = B
	push bc			;a448   ; se guardan
	push de			;a449
	call ordena_5		;a44a   ; el valor
	pop hl			;a44d   ; HL = DE
	pop bc			;a44e   ; B
	ld (hl),a			;a44f   ; el valor
	inc hl			;a450   ; siguiente
	ld (hl),b			;a451   ; B
	ret			;a452   ; vuelve
ordena_5:		; 0xA479 y 0xA49E y ordena los 5 bytes de HL de mayor a menor; A = el primero
	push hl			;a453   ; se guarda
	call L_A479		;a454   ; 0xA479
	pop de			;a457   ; DE
	push de			;a458   ; se guarda
	call L_A49E		;a459   ; 0xA49E
	pop hl			;a45c   ; HL
	ld b,005h		;a45d   ; 5
	ld c,b			;a45f   ; C = 5
L_A460:
	push hl			;a460   ; se guardan
	push bc			;a461
	ld d,h			;a462   ; DE = HL
	ld e,l			;a463
	inc hl			;a464   ; el siguiente
	ld b,c			;a465   ; B = C
L_A466:
	ld a,(de)			;a466   ; (DE)
	cp (hl)			;a467   ; contra (HL)
	jr nc,L_A46F		;a468   ; mayor o igual: nada
	ld a,(de)			;a46a   ; (DE)
	ld c,(hl)			;a46b   ; C = (HL)
	ld (hl),a			;a46c   ; a (HL)
	ld a,c			;a46d   ; C
	ld (de),a			;a46e   ; a (DE)
L_A46F:
	inc hl			;a46f   ; siguiente
	inc de			;a470   ; siguiente
	djnz L_A466		;a471   ; quedan
	pop bc			;a473   ; se recuperan
	pop hl			;a474
	djnz L_A460		;a475   ; otra pasada
	ld a,(hl)			;a477   ; el primero
	ret			;a478   ; vuelve
L_A479:
	ld de,0c748h		;a479
	ld b,006h		;a47c
divide_b:		; B veces: (HL) = (HL) x 256 / (DE) (0x0AB2), 255 como mucho y 0 si es 0
	push hl			;a47e   ; se guardan
	push de			;a47f
	push bc			;a480
	ld h,(hl)			;a481   ; H = (HL)
	ld l,000h		;a482   ; L = 0
	ld a,(de)			;a484   ; (DE)
	ld e,a			;a485   ; E
	ld d,l			;a486   ; D = 0
	call 00ab2h		;a487   ; -> motor divide_16 | divide
	ld a,000h		;a48a   ; 0
	jr z,L_A495		;a48c   ; 0: ese
	ld a,h			;a48e   ; el alto
	and a			;a48f   ; 0?
	ld a,l			;a490   ; el bajo
	jr z,L_A495		;a491   ; si
	ld a,0ffh		;a493   ; 255
L_A495:
	pop bc			;a495   ; se recuperan
	pop de			;a496
	pop hl			;a497
	ld (hl),a			;a498   ; guardado
	inc hl			;a499   ; siguiente
	inc de			;a49a   ; siguiente
	djnz divide_b		;a49b   ; quedan
	ret			;a49d   ; vuelve
L_A49E:
	ld hl,0a4c0h		;a49e
	ld b,006h		;a4a1
mitad_b:		; B veces: si (HL) no es 0, (DE) = la mitad de (DE) redondeada...; si es 0, (DE) = 0
	push bc			;a4a3   ; se guarda
	ld b,(hl)			;a4a4   ; B = (HL)
	ld a,b			;a4a5   ; A
	and a			;a4a6   ; 0?
	jr z,L_A4B9		;a4a7   ; si: 0
	ld a,(de)			;a4a9   ; (DE)
	srl a		;a4aa   ; la mitad
	adc a,000h		;a4ac   ; redondeada
	ld c,a			;a4ae   ; C
	xor a			;a4af   ; 0
L_A4B0:
	add a,c			;a4b0
	jr c,L_A4B7		;a4b1
	djnz L_A4B0		;a4b3
	jr L_A4B9		;a4b5
L_A4B7:
	ld a,0ffh		;a4b7
L_A4B9:
	ld (de),a			;a4b9   ; a (DE)
	inc de			;a4ba   ; siguiente
	inc hl			;a4bb   ; siguiente
	pop bc			;a4bc   ; B
	djnz mitad_b		;a4bd   ; quedan
	ret			;a4bf   ; vuelve

; ----------------------------------------------------------------------
; DATOS tabla_a4c0: 8 bytes: 2, 1, 0x20, 1, 8, 0, 1, 2
;   0xa4c0..0xa4c8  (8 bytes)
DATA_tabla_a4c0:
	defb 002h,001h,020h,001h,008h,000h,001h,002h	; a4c0  .. .....

; ======================================================================
; CODIGO 0xa4c8..0xa532  (106 bytes)
; ======================================================================


sitio_elige:		; Los 3 valores de 0xC76A (y sus segundos bytes) a 0xC720/0xC740, ordenados (0x9F3C); elige uno (empates al azar)
	ld hl,0c76ah		;a4c8   ; los valores
	ld de,0c720h		;a4cb   ; a 0xC720
	exx			;a4ce   ; los alternos
	ld de,0c740h		;a4cf   ; a 0xC740
	exx			;a4d2   ; los normales
	ld bc,00300h		;a4d3   ; 3
L_A4D6:
	ld a,(hl)			;a4d6   ; el valor
	ld (de),a			;a4d7   ; copiado
	inc hl			;a4d8   ; siguiente
	ld a,(hl)			;a4d9   ; el otro
	exx			;a4da   ; los alternos
	ld (de),a			;a4db   ; copiado
	inc de			;a4dc   ; siguiente
	exx			;a4dd   ; los normales
	inc hl			;a4de   ; siguiente
	inc de			;a4df   ; siguiente
	djnz L_A4D6		;a4e0   ; quedan
	ld c,003h		;a4e2   ; 3
	call ordena_lista		;a4e4   ; ordena
	ld hl,0c720h		;a4e7   ; los valores
	ld d,h			;a4ea   ; DE = HL
	ld e,l			;a4eb
	inc hl			;a4ec   ; siguiente
	ld bc,00200h		;a4ed   ; 2
L_A4F0:
	ld a,(de)			;a4f0
	cp (hl)			;a4f1
	jr z,L_A4F7		;a4f2
	or a			;a4f4
	jr L_A4F8		;a4f5
L_A4F7:
	scf			;a4f7
L_A4F8:
	rl c		;a4f8   ; el bit
	inc hl			;a4fa   ; siguiente
	djnz L_A4F0		;a4fb   ; quedan
	ld a,c			;a4fd   ; los iguales
	and a			;a4fe   ; 0?
	jr nz,L_A50C		;a4ff   ; no
	ld a,(0c721h)		;a501   ; el segundo
	ld hl,0c722h		;a504   ; el tercero
	cp (hl)			;a507   ; iguales?
	jr nz,L_A50C		;a508   ; no
	ld c,001h		;a50a   ; 1
L_A50C:
	ld a,c			;a50c   ; los iguales
	cp 004h		;a50d   ; 4 o mas?
	ld hl,0c742h		;a50f   ; 0xC742
	jr nc,L_A529		;a512   ; si
	and a			;a514   ; 0?
	jr z,L_A529		;a515   ; si
	dec a			;a517   ; 1?
	jr z,$+36		;a518   ; si
	dec a			;a51a   ; 2?
	jr z,L_A529		;a51b   ; si
	call azar_c		;a51d   ; al azar
	and 001h		;a520   ; un bit
	ret z			;a522   ; 0: vuelve
	jr L_A52B		;a523   ; el otro
L_A525:
	ld b,a			;a525
	ld a,l			;a526
	sub b			;a527
	ld l,a			;a528
L_A529:
	ld a,(hl)			;a529
	ret			;a52a
L_A52B:
	call azar_c		;a52b
	and 001h		;a52e
	inc a			;a530
	ret			;a531

; ----------------------------------------------------------------------
; DATOS sin_trazar_A532: 10 bytes de codigo que el trazado no alcanza: el
;   primer byte no 0 de los tres de antes de HL
;   0xa532..0xa53c  (10 bytes)
DATA_sin_trazar_A532:
	defb 07eh,0a7h,0c0h,02bh,07eh,0a7h,0c0h,02bh,07eh,0c9h	; a532  ~..+~..+~.

; ======================================================================
; CODIGO 0xa53c..0xa701  (453 bytes)
; ======================================================================


L_A53C:
	ld a,(0c740h)		;a53c   ; el primero
	and a			;a53f   ; 0?
	jr nz,L_A549		;a540   ; no
	call azar_c		;a542   ; al azar
	and 001h		;a545   ; un bit
	jr $-34		;a547   ; y sigue
L_A549:
	ld a,(hl)			;a549   ; el elegido
	and a			;a54a   ; 0?
	ret nz			;a54b   ; no: vuelve
	dec hl			;a54c   ; el de antes
	ld a,(hl)			;a54d   ; A
	ret			;a54e   ; vuelve
L_A54F:
	call enemigos_que		;a54f
	ld a,b			;a552
	dec a			;a553
	jr nz,lados_mitad		;a554
	ld de,0001fh		;a556
lados_libres:		; C = los lados (bits 0-2) a los que puede ir el enemigo segun su columna (+3) y su ancho entre D y E
	ld c,007h		;a559   ; los tres
	ld a,(ix+003h)		;a55b   ; la columna
	ld b,a			;a55e   ; B
	cp d			;a55f   ; D?
	jr z,L_A564		;a560   ; igual
	jr nc,lado_derecho		;a562   ; mayor
L_A564:
	res 1,c		;a564
lado_derecho:		; Si la columna + 2 x ancho llega a E, sin el bit 2
	ld a,(ix+009h)		;a566   ; el ancho...
	add a,a			;a569   ; ...x 2
	add a,b			;a56a   ; + la columna
	cp e			;a56b   ; contra E
	jr c,L_A570		;a56c   ; menos: vale
	res 2,c		;a56e   ; sin el bit 2
L_A570:
	ld (ix+014h),c		;a570
	ret			;a573
lados_mitad:		; C = 3; los limites segun la mitad del campo en que este (columna 16)
	ld c,003h		;a574   ; 3
	ld a,(ix+003h)		;a576   ; la columna
	cp 010h		;a579   ; 16 o mas?
	jr nc,L_A582		;a57b   ; si
	ld de,0000fh		;a57d   ; 0 y 15
	jr lados_libres		;a580   ; los lados
L_A582:
	ld de,0101fh		;a582
	jr lados_libres		;a585
enemigos_vuelven:		; El primero y (si no son iguales) el segundo vuelven a su sitio (0xA599); con dos iguales, 0x8069
	ld ix,0c800h		;a587   ; el primero
	call enemigo_vuelve		;a58b   ; vuelve
	ld a,(0c766h)		;a58e   ; dos iguales?
	or a			;a591   ; 0?
	jp nz,gemelo_y		;a592   ; si: 0x8069
	ld ix,0ca40h		;a595   ; el segundo
enemigo_vuelve:		; Si 0xA5C9 lo pide: +0A a 0 y +6/+7 = +2 + 2 x +0A y +3
	call enemigo_5c9		;a599   ; lo pide?
	ret nc			;a59c   ; no: vuelve
	ld a,(ix+00ah)		;a59d   ; +0A
	and 07fh		;a5a0   ; sin el bit 7
	ld b,a			;a5a2   ; B
	and a			;a5a3   ; 0?
	ret z			;a5a4   ; si: vuelve
	ld (ix+00ah),000h		;a5a5   ; +0A = 0
	ld a,(ix+003h)		;a5a9   ; +3
	ld (ix+007h),a		;a5ac   ; a +7
	ld a,(ix+002h)		;a5af   ; +2...
	add a,b			;a5b2   ; ...+ 2 x B
	add a,b			;a5b3
	ld (ix+006h),a		;a5b4   ; a +6
	ret			;a5b7   ; vuelve
alguno_5c9:		; 0xA5C9 del primero; si no, del segundo (si no son iguales)
	ld ix,0c800h		;a5b8   ; el primero
	call enemigo_5c9		;a5bc   ; 0xA5C9
	ret c			;a5bf   ; acarreo: vuelve
	ld a,(0c766h)		;a5c0   ; dos iguales?
	or a			;a5c3   ; 0?
	ret nz			;a5c4   ; si: vuelve
	ld ix,0ca40h		;a5c5   ; el segundo
enemigo_5c9:		; Acarreo si el enemigo existe, tiene +0A y (+21 es 0 o tiene el bit 7 de +1C)
	ld a,(ix+001h)		;a5c9   ; existe?
	and a			;a5cc   ; 0?
	ret z			;a5cd   ; no: vuelve
	ld a,(ix+00ah)		;a5ce   ; +0A
	and a			;a5d1   ; 0?
	ret z			;a5d2   ; si: vuelve
	ld a,(ix+021h)		;a5d3   ; +21
	and a			;a5d6   ; 0?
	scf			;a5d7   ; acarreo
	ret z			;a5d8   ; si: vuelve
	or a			;a5d9   ; sin acarreo
	bit 7,(ix+01ch)		;a5da   ; bit 7 de +1C?
	ret z			;a5de   ; no: vuelve
	scf			;a5df   ; acarreo
	ret			;a5e0   ; vuelve
sitio_prueba_disparo:		; Con el disparo del jugador (0xC780): las sumas de +4 (0x8A7E), el menor (0x8A1B) y la resta (0x8A66); luego compara 6 bytes de +20 con los de +30 del enemigo (0xA60C)
	ld iy,0c780h		;a5e1   ; el disparo del jugador
	ld hl,(0c768h)		;a5e5   ; el sitio
	push ix		;a5e8   ; se guardan
	push iy		;a5ea
	ld c,001h		;a5ec   ; C = 1
	call partes_suma4		;a5ee   ; las sumas
	call disparo_menor		;a5f1   ; el menor
	call resta_sumas		;a5f4   ; la resta
	pop iy		;a5f7   ; se recuperan
	pop ix		;a5f9
	push ix		;a5fb   ; el enemigo...
	pop hl			;a5fd   ; ...a HL
	ld d,h			;a5fe   ; DE = HL
	ld e,l			;a5ff
	ld a,020h		;a600   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;a602   ; -> motor suma_a_hl_m | HL = +20
	ld a,030h		;a605   ; +30
	call 009fah		;a607   ; -> motor suma_a_de_m | DE = +30
	ld b,006h		;a60a   ; 6 bytes
compara_6:		; Compara (DE) con (HL) salvo en el tercero: NZ si son distintos
	ld a,002h		;a60c   ; 2?
	cp b			;a60e   ; contra B
	jr z,compara_sigue		;a60f   ; si
	ld a,(de)			;a611   ; (DE)
	cp (hl)			;a612   ; contra (HL)
	jr nz,L_A623		;a613   ; distinto
compara_sigue:		; El siguiente; al acabar, NZ si +1A/+1B no son 0
	inc hl			;a615   ; siguiente
	inc de			;a616   ; siguiente
	djnz compara_6		;a617   ; quedan
	ld a,(ix+01ah)		;a619   ; +1A...
	or (ix+01bh)		;a61c   ; ...o +1B?
	jr nz,L_A623		;a61f   ; si
	or a			;a621   ; sin acarreo
	ret			;a622   ; vuelve
L_A623:
	scf			;a623
	ret			;a624
mueve_34:		; El 0x34: segun la columna del jugador (0xC2A2) y la suya (+3)...
	ld a,(0c2a2h)		;a625   ; el jugador
	cp 00fh		;a628   ; 15?
	ld a,(ix+003h)		;a62a   ; la columna
	jr c,L_A63B		;a62d   ; menos
	cp 00fh		;a62f   ; 15?
	ret c			;a631   ; menos: vuelve
	ld a,004h		;a632   ; 4
L_A634:
	ld (ix+007h),a		;a634
	ld (ix+003h),a		;a637
	ret			;a63a
L_A63B:
	cp 00fh		;a63b
	ret nc			;a63d
	ld a,014h		;a63e
	jr L_A634		;a640
combate_rehace:		; A quien se apunta, 0xA69E, 0xA65F, 0x57DD, 0x4127, 0x4553, 0xC2CB y 0xC2BC = 0x80 y otra vez a quien se apunta
	call apunta_elige		;a642   ; a quien
	call c21f_baja		;a645   ; 0xA69E
	call L_A65F		;a648   ; 0xA65F
	call 057ddh		;a64b   ; -> pagina1_d1 L_57DD | 0x57DD
	call 04127h		;a64e   ; -> pagina1_d1 enemigos_pon | 0x4127
	call 04553h		;a651   ; -> pagina1_d1 tras_disparo | 0x4553
	ld a,080h		;a654   ; 0x80
	ld (0c2cbh),a		;a656   ; 0xC2CB
	ld (0c2bch),a		;a659   ; 0xC2BC
	jp apunta_elige		;a65c   ; a quien
L_A65F:
	ld ix,0c800h		;a65f
	call enemigo_x		;a663
	ld ix,0ca40h		;a666
enemigo_x:		; Si existe: +7 = la columna que da 0xA67C y +6 = +2
	ld a,(ix+001h)		;a66a   ; existe?
	and a			;a66d   ; 0?
	ret z			;a66e   ; no
	call columna_lado		;a66f   ; la columna
	ld (ix+007h),a		;a672   ; +7
	ld a,(ix+002h)		;a675   ; +2
	ld (ix+006h),a		;a678   ; +6
	ret			;a67b   ; vuelve
columna_lado:		; A = 8 (o 24 si su columna + ancho pasa de 16) menos el ancho, par; si queda del lado de la columna, la columna
	ld a,(ix+009h)		;a67c   ; el ancho...
	add a,(ix+003h)		;a67f   ; ...+ la columna
	cp 010h		;a682   ; 16?
	ld a,008h		;a684   ; 8
	jr c,L_A68A		;a686   ; menos
	ld a,018h		;a688   ; 24
L_A68A:
	sub (ix+009h)		;a68a   ; - el ancho
	and 0feh		;a68d   ; par
	ld b,(ix+003h)		;a68f   ; la columna
	cp 010h		;a692   ; 16 o mas?
	jr nc,L_A69A		;a694   ; si
	cp b			;a696   ; contra la columna
	ret c			;a697   ; menor: vuelve
	ld a,b			;a698   ; la columna
	ret			;a699   ; vuelve
L_A69A:
	cp b			;a69a
	ret nc			;a69b
	ld a,b			;a69c
	ret			;a69d
c21f_baja:		; Sin 0xC771 y con 0xC21F = 0x2E: 0xC21F = 0x2D
	ld a,(0c771h)		;a69e   ; 0xC771
	or a			;a6a1   ; 0?
	ret nz			;a6a2   ; no: vuelve
	ld a,(0c21fh)		;a6a3   ; 0xC21F
	cp 02eh		;a6a6   ; 0x2E?
	ret nz			;a6a8   ; no: vuelve
	dec a			;a6a9   ; 0x2D
	ld (0c21fh),a		;a6aa   ; 0xC21F
	ret			;a6ad   ; vuelve
refuerzo_texto:		; 0xC21E = 0xFF, 0xC21F = A; rehace (0xA642, 0xA65F, 0x4127) y 0x58A1
	ld hl,0c21eh		;a6ae   ; 0xC21E
	ld (hl),0ffh		;a6b1   ; 0xFF
	inc hl			;a6b3   ; 0xC21F
	ld (hl),a			;a6b4   ; = A
	call combate_rehace		;a6b5   ; rehace
	call L_A65F		;a6b8   ; 0xA65F
	call 04127h		;a6bb   ; -> pagina1_d1 enemigos_pon | 0x4127
	call 058a1h		;a6be   ; -> pagina1_d1 L_58A1 | 0x58A1
	ret			;a6c1   ; vuelve
L_A6C2:
	ld hl,0c7afh		;a6c2
	call L_A6CB		;a6c5
	ld hl,0c7cfh		;a6c8
L_A6CB:
	ld a,(hl)			;a6cb
	and a			;a6cc
	ret z			;a6cd
	inc hl			;a6ce
	ld a,(hl)			;a6cf
	ld b,a			;a6d0
	ld de,020a9h		;a6d1   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a6d4   ; -> motor lee_variable
	cp b			;a6d7
	ret nc			;a6d8
	ld a,b			;a6d9   ; A = el valor (pon_variable)
	ld de,020a9h		;a6da   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a6dd   ; -> motor pon_variable
	ret			;a6e0
L_A6E1:
	ld b,a			;a6e1
	ld hl,0a701h		;a6e2
lista_busca:		; Busca B en la lista de parejas de HL (0xFF al final)
	ld a,(hl)			;a6e5   ; el byte
	inc a			;a6e6   ; 0xFF?
	jr z,L_A6FA		;a6e7   ; el final
	ld a,(hl)			;a6e9   ; el byte
	cp b			;a6ea   ; B?
	inc hl			;a6eb   ; siguiente
	jr z,L_A6F1		;a6ec   ; si
	inc hl			;a6ee   ; se salta el otro
	jr lista_busca		;a6ef   ; otra
L_A6F1:
	call azar_c		;a6f1
	cp (hl)			;a6f4
	ld a,001h		;a6f5
	jr c,L_A6FA		;a6f7
	xor a			;a6f9
L_A6FA:
	ld de,0103ch		;a6fa   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a6fd   ; -> motor pon_variable
	ret			;a700

; ----------------------------------------------------------------------
; DATOS pares_a701: Parejas (numero, valor) hasta 0xFF: 3/0x4C, 7/0x66,
;   0x0E/0x40, 0x10/0x33, 0x15/0x4C, 0x1A/0x4C, 0x1C/0x66, 0x1F/0x80,
;   0x21/0x80, 0x23/0x33, 0x3C/0x80, 0x16/0x4C
;   0xa701..0xa71a  (25 bytes)
DATA_pares_a701:
	defb 003h,04ch	; a701
	defb 007h,066h	; a703
	defb 00eh,040h	; a705
	defb 010h,033h	; a707
	defb 015h,04ch	; a709
	defb 01ah,04ch	; a70b
	defb 01ch,066h	; a70d
	defb 01fh,080h	; a70f
	defb 021h,080h	; a711
	defb 023h,033h	; a713
	defb 03ch,080h	; a715
	defb 016h,04ch	; a717
	defb 0ffh	; a719

; ----------------------------------------------------------------------
; DATOS enemigos_listas: La tabla por enemigo de 0xA1FD (palabras: el byte de
;   antes de cada lista es su cuenta) y las listas
;   0xa71a..0xade7  (1741 bytes)
DATA_enemigos_listas:
	defw 0a7a9h,0a7a9h,0a81bh,0a7abh,0a7a9h,0a7a9h,0a7a9h,0a7a9h	; a71a
	defw 0a7abh,0a7c9h,0a840h,0a7a9h,0a7cch,0a7a9h,0a7a9h,0a7c9h	; a72a
	defw 0a7a9h,0a7a9h,0a7c9h,0a7a9h,0a7deh,0a7c9h,0a84eh,0a857h	; a73a
	defw 0a7c9h,0a824h,0a7bdh,0a7a9h,0a7a9h,0a7a9h,0a861h,0a7fdh	; a74a
	defw 0a807h,0a857h,0a7c9h,0a857h,0a7e8h,0a86dh,0a7d5h,0a7a9h	; a75a
	defw 0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h	; a76a
	defw 0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7b1h,0a7cch,0a7a9h	; a77a
	defw 0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a7a9h,0a811h	; a78a
	defw 0a7a9h,0a7a9h,0a7a9h,0a82dh,0a82fh,0a82fh,0a838h,00101h	; a79a
	defw 00205h,00202h,00102h,0020bh,00201h,00204h,08001h,00201h	; a7aa
	defw 00202h,0010bh,00701h,00201h,00180h,00207h,00101h,00102h	; a7ba
	defw 00802h,08080h,00201h,00101h,00802h,00308h,00203h,00201h	; a7ca
	defw 00302h,00901h,00303h,00302h,00302h,00301h,01402h,00303h	; a7da
	defw 00302h,00302h,00301h,00702h,00303h,00302h,00302h,00301h	; a7ea
	defw 00802h,00309h,00203h,00801h,00302h,00203h,00109h,00301h	; a7fa
	defw 00301h,00201h,00301h,00109h,00201h,00201h,00301h,00201h	; a80a
	defw 00108h,00108h,00101h,00101h,00801h,00801h,00301h,00101h	; a81a
	defw 00102h,00401h,00108h,00402h,00201h,00104h,00704h,00201h	; a82a
	defw 00103h,00102h,00d04h,00101h,00101h,00101h,00101h,00101h	; a83a
	defw 00101h,00804h,00201h,00201h,00102h,00106h,00209h,00202h	; a84a
	defw 00201h,00202h,00502h,0020bh,00202h,00106h,00202h,00202h	; a85a
	defw 08080h,0010bh,00102h,00207h,00102h,00201h,00101h,0a906h	; a86a
	defw 0a908h,0a90ah,0a90eh,0a910h,0a912h,0a914h,0a916h,0a918h	; a87a
	defw 0a91ah,0a91ch,0a91eh,0a922h,0a927h,0a929h,0a92bh,0a92dh	; a88a
	defw 0a92fh,0a931h,0a933h,0a935h,0a937h,0a939h,0a93bh,0a93dh	; a89a
	defw 0a93fh,0a943h,0a945h,0a947h,0a949h,0a94bh,0a94dh,0a94fh	; a8aa
	defw 0a951h,0a953h,0a955h,0a957h,0a95dh,0a95fh,0a961h,0a963h	; a8ba
	defw 0a965h,0a967h,0a969h,0a96bh,0a96dh,0a96fh,0a971h,0a973h	; a8ca
	defw 0a975h,0a977h,0a979h,0a97bh,0a97dh,0a97fh,0a983h,0a985h	; a8da
	defw 0a987h,0a989h,0a98bh,0a98dh,0a98fh,0a991h,0a993h,0a995h	; a8ea
	defw 0a997h,0a999h,0a99bh,0a99bh,0a99bh,0a99bh,00101h,00201h	; a8fa
	defw 00103h,00302h,00401h,00501h,00601h,00701h,00801h,00901h	; a90a
	defw 00a01h,00b01h,00a03h,00c0bh,00e04h,00e0eh,0010dh,0010eh	; a91a
	defw 0010fh,00110h,00111h,00112h,00113h,00114h,00115h,00116h	; a92a
	defw 00117h,00118h,00319h,0191ah,00119h,0011bh,0011ch,0011dh	; a93a
	defw 0011eh,0011fh,00120h,00121h,00122h,00123h,00524h,02424h	; a94a
	defw 02424h,00125h,00126h,00127h,00128h,00129h,0012ah,0012bh	; a95a
	defw 0012ch,0012dh,0012eh,0012fh,00130h,00131h,00132h,00133h	; a96a
	defw 00134h,00135h,00336h,0370fh,0010fh,00138h,00139h,0013ah	; a97a
	defw 0013bh,0013ch,0013dh,0013eh,0013fh,00140h,00141h,00142h	; a98a
	defw 00443h,00201h,00403h,00000h,00000h,00000h,00000h,00000h	; a99a
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; a9aa
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; a9ba
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; a9ca
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; a9da
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; a9ea
	defw 00000h,00000h,00000h,0aab6h,0aba2h,0ac8eh,0ad5bh,0adc7h	; a9fa
	defw 0adc8h,00b07h,00010h,00000h,01001h,00702h,00604h,0040dh	; aa0a
	defw 00203h,00000h,00101h,00302h,00403h,00505h,00000h,00100h	; aa1a
	defw 00201h,00303h,00504h,00005h,00600h,00606h,00707h,00808h	; aa2a
	defw 00900h,00009h,0000ah,00c00h,00d0dh,00e0eh,00f0fh,00a0ah	; aa3a
	defw 00b00h,00c0ch,00e0eh,00010h,00000h,00000h,0000bh,00000h	; aa4a
	defw 01000h,00000h,00000h,00b0bh,00000h,00000h,01010h,00000h	; aa5a
	defw 00100h,00201h,00303h,00504h,00005h,00000h,00101h,00302h	; aa6a
	defw 00403h,00505h,00009h,00606h,00706h,00807h,00508h,00909h	; aa7a
	defw 00a0ah,00c06h,00d0ch,00e0dh,00f0eh,00a0fh,00b0ah,00c0bh	; aa8a
	defw 00e0ch,0100eh,00f0fh,00000h,00b0bh,0000ch,00000h,00010h	; aa9a
	defw 00000h,00b00h,00c0bh,0000ch,01000h,00010h,00302h,00b0ah	; aaaa
	defw 00504h,00d0ch,01312h,01b1ah,01514h,01d1ch,00706h,00f0eh	; aaba
	defw 01716h,01f1eh,00908h,01110h,06766h,06f6eh,01918h,02120h	; aaca
	defw 07776h,0807fh,06968h,07170h,07978h,08281h,06b6ah,07372h	; aada
	defw 06d6ch,07574h,07b7ah,08483h,07d7ch,08685h,08d8ch,00101h	; aaea
	defw 02201h,02c2bh,02423h,02e2dh,02625h,0302fh,00137h,0013eh	; aafa
	defw 02827h,03231h,02a29h,03433h,08988h,09392h,08b8ah,09594h	; ab0a
	defw 0017eh,00187h,08f8eh,09601h,09190h,09897h,00101h,03b01h	; ab1a
	defw 03635h,03d3ch,04544h,0504fh,04746h,05101h,00148h,05201h	; ab2a
	defw 04a49h,05453h,05801h,00101h,05a59h,05d5ch,05f5eh,06463h	; ab3a
	defw 06160h,06265h,00101h,03f01h,03801h,04140h,04c4bh,05655h	; ab4a
	defw 04e4dh,05701h,0015bh,00101h,05e5eh,06262h,05e5eh,06262h	; ab5a
	defw 03a39h,04342h,09a99h,0a3a2h,09c9bh,0a5a4h,09e9dh,0a7a6h	; ab6a
	defw 0adach,0b7b6h,0afaeh,0b9b8h,09f01h,0a9a8h,0a1a0h,0abaah	; ab7a
	defw 0b3b2h,00101h,0b5b4h,00101h,0b1b0h,0bbbah,0bdbch,0bfbeh	; ab8a
	defw 0c1c0h,0c3c2h,05e5eh,0c5c4h,00201h,00a09h,00403h,00c0bh	; ab9a
	defw 01211h,01a19h,01413h,01c1bh,00605h,00e0dh,01615h,01e1dh	; abaa
	defw 00807h,0100fh,05d5ch,06463h,01817h,0201fh,06c6bh,07574h	; abba
	defw 05f5eh,06665h,06e6dh,07776h,06160h,06867h,00162h,06a69h	; abca
	defw 0706fh,07978h,07271h,07b7ah,08101h,00101h,02101h,02b2ah	; abda
	defw 02322h,02d2ch,02524h,0012eh,00135h,0013ch,02726h,0302fh	; abea
	defw 02928h,03231h,07e7dh,08685h,0807fh,08887h,00173h,0017ch	; abfa
	defw 08382h,08901h,00184h,08b8ah,00101h,03901h,03433h,03b3ah	; ac0a
	defw 04201h,00101h,04443h,00101h,00101h,00101h,04645h,04d4ch	; ac1a
	defw 00101h,00101h,05251h,05453h,05655h,05a59h,05857h,0595bh	; ac2a
	defw 00101h,03d01h,03601h,03f3eh,04847h,0014eh,04a49h,00101h	; ac3a
	defw 00101h,00101h,05555h,05959h,05555h,05959h,03837h,04140h	; ac4a
	defw 08d8ch,09695h,08f8eh,09897h,09190h,09a99h,0a09fh,001a9h	; ac5a
	defw 0a2a1h,0ab01h,09201h,09c9bh,09493h,09e9dh,0a6a5h,00101h	; ac6a
	defw 001a7h,00101h,0a4a3h,0adach,0afaeh,0b1b0h,0b3b2h,0b5b4h	; ac7a
	defw 05555h,059b6h,00000h,00201h,0ff03h,0ac9ah,0ace0h,0ad26h	; ac8a
	defw 00703h,00a08h,0ff0fh,0b0afh,0b8b7h,0b2b1h,0bab9h,0c0bfh	; ac9a
	defw 0c3a2h,0c2c1h,0a5c4h,09f9eh,0abaah,083a0h,0ac92h,0a184h	; acaa
	defw 095adh,08786h,0ae96h,0cbcbh,0efcbh,0cdcch,0f1f0h,0f6cbh	; acba
	defw 0fdcbh,0f8f7h,0fecbh,0cecbh,0d9d8h,0d0cfh,0dbdah,0e5e4h	; acca
	defw 0cbcbh,0e7e6h,0cbcbh,00703h,00a08h,0ff0fh,0b0afh,0b8b7h	; acda
	defw 0b2b1h,0bab9h,0c0bfh,0c3a2h,0c2c1h,0a5c4h,08180h,09190h	; acea
	defw 08382h,09392h,08584h,09594h,08786h,09796h,0cbcbh,0efcbh	; acfa
	defw 0cdcch,0f1f0h,0f6cbh,0fdcbh,0f8f7h,0fecbh,0edcbh,0f3f2h	; ad0a
	defw 0d0eeh,0f5f4h,0faf9h,0cbcbh,0fcfbh,0cbcbh,00807h,00f0ah	; ad1a
	defw 09effh,0aa9fh,0a0abh,09283h,084ach,0ada1h,08695h,09687h	; ad2a
	defw 0cbaeh,0cbcbh,0ccd5h,0d6cdh,0e0d7h,0eae1h,0e2ebh,0cbe3h	; ad3a
	defw 0cbech,0d8ceh,0cfd9h,0dad0h,0e4dbh,0cbe5h,0e6cbh,0cbe7h	; ad4a
	defw 069cbh,073adh,07dadh,087adh,091adh,0a3adh,0b5adh,00dadh	; ad5a
	defw 07cffh,08c7dh,07e8dh,08e7fh,00d8fh,09cffh,0a67dh,07ea7h	; ad6a
	defw 0a89dh,00da9h,0b3ffh,0bbb4h,0b5bch,0bdb6h,00dbeh,0b3ffh	; ad7a
	defw 0bbb4h,0b5c5h,0c6b6h,003beh,078ffh,08879h,07a89h,08a7bh	; ad8a
	defw 0988bh,0a299h,09aa3h,0a49bh,003a5h,0afffh,0b7b0h,0b1b8h	; ad9a
	defw 0b9b2h,0bfbah,0a2c0h,0c1c3h,0c4c2h,003a5h,0c7ffh,0d1c8h	; adaa
	defw 0c9d2h,0d3cah,0dcd4h,0a2ddh,0dee8h,0e9dfh,0ffa5h,0add0h	; adba
	defw 0add4h,0add8h,0addfh,016feh,0ff49h,016feh,0ff76h,00302h	; adca
	defw 0fe04h,0603ah,006ffh,007fdh,0fe07h,06016h	; adda
	defb 0ffh	; ade6

; ----------------------------------------------------------------------
; DATOS ceros_ADE7: 25 bytes a cero hasta 0xAE00
;   0xade7..0xae00  (25 bytes)
DATA_ceros_ADE7:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; adf7  .........
