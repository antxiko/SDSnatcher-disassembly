; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sonido (se ejecuta en 0x4400)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04400


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_4553:	equ 0x04553
L_4E07:	equ 0x04e07
L_4F75:	equ 0x04f75
L_4F98:	equ 0x04f98
L_51F8:	equ 0x051f8
L_51FD:	equ 0x051fd
L_58A1:	equ 0x058a1
L_5922:	equ 0x05922
L_59AA:	equ 0x059aa

; ======================================================================
; CODIGO 0x4400..0x4922  (1314 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El controlador de sonido: en el banco 8 del cartucho (0x4400), 8 canales (3 PSG + 5 SCC)  =====
; ----------------------------------------------------------------------
sonido_arranca:		; Entrada 0x4400: pone en marcha el controlador
	jp arranque		;4400
sonido_pide:		; Entrada 0x4403: A = el sonido que se pide (0xF0-0xF9 son ordenes)
	jp pide		;4403
sonido_cuadro:		; Entrada 0x4406: un cuadro de musica y efectos (cada interrupcion)
	jp cuadro		;4406
arranque:		; Todo a cero: prioridades (0x424B = 0xFFFF), 15 canales marcados, el SCC (0x55AC) y el PSG (0x5424 con 0xBF)
	ld hl,0ffffh		;4409   ; 0xFFFF
	ld (0424bh),hl		;440c   ; 0x424B
	ld hl,0424dh		;440f   ; 0x424D...
	ld de,0424eh		;4412
	ld (hl),001h		;4415   ; ...15 bytes a 1
	ld bc,0000eh		;4417
	ldir		;441a
	call registros_scc		;441c   ; el SCC en silencio
	ld a,0bfh		;441f   ; mezclador del PSG: 0xBF
	jp pon_mezclador		;4421
pide:		; El sonido C: las ordenes 0xF0-0xF9; los demas, su entrada en la tabla 0x6631 (tipo y prioridad) y los canales que usa
	ld c,a			;4424
	ld (04261h),a		;4425   ; 0x4261: el ultimo pedido
	cp 0f0h		;4428   ; 0xF0: callar la musica
	jp z,busca_sonido		;442a
	cp 0f3h		;442d   ; 0xF3: quitar los fundidos
	jp z,quita_fundidos		;442f
	cp 0f4h		;4432   ; 0xF4-0xF7: fundidos
	jp z,fundido_4		;4434
	cp 0f5h		;4437
	jp z,fundido_5		;4439
	cp 0f6h		;443c
	jp z,fundido_6		;443e
	cp 0f7h		;4441
	jp z,fundido_7		;4443
	cp 0f9h		;4446   ; 0xF9: volver a sonar
	jp z,vuelve_a_sonar		;4448
	cp 0f8h		;444b   ; 0xF8: silencio total
	jp z,silencio		;444d
	cp 0f1h		;4450   ; 0xF1: recuperar la musica guardada
	jp z,recupera_musica		;4452
	cp 0f2h		;4455   ; 0xF2: guardar la musica (para una melodia corta)
	call z,guarda_musica		;4457
busca_sonido:		; Entrada del sonido C en la tabla de 0x6631 (2 bytes por sonido): tipo (B) y prioridad (C), y los punteros de sus canales
	ld hl,0dd22h		;445a   ; 0xDD22 bit 0: musica guardada
	bit 0,(hl)		;445d
	jp nz,L_4465		;445f
	dec hl			;4462
	res 0,(hl)		;4463
L_4465:
	ld hl,06631h		;4465   ; la tabla
	add a,c			;4468   ; sonido * 2...
	ld e,a			;4469
	ld d,000h		;446a
	jp nc,L_4471		;446c
	ld d,001h		;446f   ; ...mas de 128: +256
L_4471:
	add hl,de			;4471
	ld e,(hl)			;4472   ; el puntero a la entrada
	inc hl			;4473
	ld d,(hl)			;4474
	ex de,hl			;4475
	ld a,(hl)			;4476   ; B = tipo
	ld b,a			;4477
	inc hl			;4478
	ld c,(hl)			;4479   ; C = prioridad
	ex de,hl			;447a
	inc de			;447b
	cp 010h		;447c   ; tipo 0x10: un efecto en el canal 4 (SCC 1)
	jp z,efecto_scc1		;447e
	cp 030h		;4481   ; tipo 0x30: efecto en los canales 3 y 4
	jp nz,L_4495		;4483
	ld a,c			;4486
	ld hl,04081h		;4487   ; prioridad del canal 3
	cp (hl)			;448a   ; menor: no suena
	ret c			;448b
	call pon_canal		;448c
	ld hl,040c1h		;448f
	jp pon_canal		;4492
L_4495:
	ld a,c			;4495   ; musica
	ld hl,04001h		;4496   ; la prioridad del canal 1
	cp (hl)			;4499
	ret c			;449a
	ld a,(04261h)		;449b   ; la musica que suena: 0xDD18
	ld (0dd18h),a		;449e   ; 0xDD18 musica_sonando = A (la musica que suena (para volver a ella))
	call quita_fundidos		;44a1   ; quita los fundidos
	ld a,b			;44a4
	cp 0cfh		;44a5   ; tipo 0xCF: 6 canales (1, 2, 5-8)
	jp nz,L_44CE		;44a7
	ld hl,04001h		;44aa
	call pon_canal		;44ad
	ld hl,04041h		;44b0
	call pon_canal		;44b3
	ld hl,04101h		;44b6
	call pon_canal		;44b9
	ld hl,04141h		;44bc
	call pon_canal		;44bf
	ld hl,04181h		;44c2
	call pon_canal		;44c5
	ld hl,041c1h		;44c8
	jp pon_canal		;44cb
L_44CE:
	ld hl,04001h		;44ce   ; si no, los 8 canales
	call pon_canal		;44d1
	ld hl,04041h		;44d4   ; canal 2
	call pon_canal		;44d7
	ld hl,04081h		;44da   ; canal 3
	call pon_canal		;44dd
	ld hl,040c1h		;44e0   ; canal 4
	call pon_canal		;44e3
	ld hl,04101h		;44e6   ; canal 5
	call pon_canal		;44e9
	ld hl,04141h		;44ec   ; canal 6
	call pon_canal		;44ef
	ld hl,04181h		;44f2   ; canal 7
	call pon_canal		;44f5
	ld hl,041c1h		;44f8   ; canal 8
pon_canal:		; El canal HL empieza: prioridad C, sonido, el puntero de sus datos (DE), en marcha (1) y el resto de sus 64 bytes a cero
	ld (hl),c			;44fb   ; prioridad
	dec hl			;44fc
	ld a,(04261h)		;44fd   ; el sonido
	ld (hl),a			;4500
	inc hl			;4501
	inc hl			;4502
	ld a,(de)			;4503   ; el puntero de los datos del canal
	ld (hl),a			;4504
	inc hl			;4505
	inc de			;4506
	ld a,(de)			;4507
	ld (hl),a			;4508
	inc hl			;4509
	ld a,001h		;450a   ; en marcha
	ld (hl),a			;450c
	inc de			;450d
	inc hl			;450e
	push bc			;450f
	push de			;4510
	ld d,h			;4511   ; los 58 bytes siguientes...
	ld e,l			;4512
	inc de			;4513
	ld bc,0003ah		;4514
	ld (hl),000h		;4517   ; ...a cero
	ldir		;4519
	pop de			;451b
	pop bc			;451c
	ret			;451d
efecto_scc1:		; Tipo 0x10: solo si la prioridad pasa la del canal 4
	ld a,c			;451e
	ld hl,040c1h		;451f
	cp (hl)			;4522
	ret c			;4523
	jp pon_canal		;4524
quita_fundidos:		; 0x4240: sin los bits de fundido (deja 1-3)
	ld a,(04240h)		;4527   ; A = 0x4240 estado_sonido (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	and 00eh		;452a
	ld (04240h),a		;452c   ; 0x4240 estado_sonido = A (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	jp L_4551		;452f
fundido_4:		; Fundido de la orden 0xF4 (0x4240 bit 4)
	ld hl,04240h		;4532   ; HL apunta a 0x4240 estado_sonido (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	set 4,(hl)		;4535
	jp fundido_en_marcha		;4537
fundido_5:		; Fundido de la orden 0xF5 (bit 5)
	ld hl,04240h		;453a   ; HL apunta a 0x4240 estado_sonido (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	set 5,(hl)		;453d
	jp fundido_en_marcha		;453f
fundido_6:		; Fundido de la orden 0xF6 (bit 6)
	ld hl,04240h		;4542   ; HL apunta a 0x4240 estado_sonido (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	set 6,(hl)		;4545
	jp fundido_en_marcha		;4547
fundido_7:		; Fundido de la orden 0xF7 (bit 7)
	ld hl,04240h		;454a   ; HL apunta a 0x4240 estado_sonido (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	set 7,(hl)		;454d
fundido_en_marcha:		; 0x4240 bit 0 y la cuenta (0x4241) a 0
	set 0,(hl)		;454f
L_4551:
	ld hl,00000h		;4551
	ld (04241h),hl		;4554   ; 0x4241 fundido_cuenta = HL (cuadros del paso del fundido (hasta 0x25))
	ret			;4557
recupera_musica:		; Orden 0xF1: vuelve a poner la musica guardada en 0x4200 (canal 4 y volumenes)
	ld hl,0dd22h		;4558   ; sin musica guardada
	res 0,(hl)		;455b
	dec hl			;455d   ; la otra marca
	bit 0,(hl)		;455e
	ret nz			;4560   ; aun no
	ld hl,04240h		;4561   ; sin melodia corta
	res 1,(hl)		;4564
	bit 2,(hl)		;4566   ; habia fundido?
	jp z,L_456F		;4568
	res 2,(hl)		;456b
	set 0,(hl)		;456d   ; otra vez
L_456F:
	ld hl,04200h		;456f   ; el canal 4 guardado...
	ld de,040c0h		;4572   ; ...a su sitio
	ld bc,00040h		;4575
	ldir		;4578
	ld hl,040ebh		;457a   ; la onda por escribir
	set 7,(hl)		;457d
	ld a,(0425dh)		;457f   ; los volumenes de los canales 1-3
	ld (0400fh),a		;4582
	ld a,(0425eh)		;4585   ; A = 0x425E vol_guardados+1 (volumenes de los canales 1-3 guardados (orden 0xF2))
	ld (0404fh),a		;4588
	ld a,(0425fh)		;458b   ; A = 0x425F vol_guardados+2 (volumenes de los canales 1-3 guardados (orden 0xF2))
	ld (0408fh),a		;458e
	ld hl,0ffffh		;4591   ; todos los registros del SCC+ por escribir
	ld (0424bh),hl		;4594   ; 0x424B scc_cambios = HL (bits de los 16 registros del SCC+ por escribir)
	jp registros_scc		;4597
guarda_musica:		; Orden 0xF2: guarda el canal 4 (64 bytes) en 0x4200 y los volumenes de los canales 1-3, los calla y libera el canal para la melodia corta
	ld hl,0dd22h		;459a   ; HL apunta a 0xDD22 musica_guardada_f (bit 0: hay musica guardada)
	set 0,(hl)		;459d   ; musica guardada
	dec hl			;459f
	bit 0,(hl)		;45a0   ; ya la habia
	ret nz			;45a2
	ld hl,04240h		;45a3   ; HL apunta a 0x4240 estado_sonido (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	set 1,(hl)		;45a6   ; melodia corta
	bit 0,(hl)		;45a8   ; fundido en marcha?
	jp z,L_45B1		;45aa
	res 0,(hl)		;45ad
	set 2,(hl)		;45af   ; queda pendiente
L_45B1:
	ld hl,040c0h		;45b1   ; el canal 4...
	ld de,04200h		;45b4   ; ...a 0x4200
	ld bc,00040h		;45b7   ; 64 bytes
	ldir		;45ba
	ld a,(0400fh)		;45bc
	ld (0425dh),a		;45bf   ; 0x425D vol_guardados = A (volumenes de los canales 1-3 guardados (orden 0xF2))
	ld a,(0404fh)		;45c2
	ld (0425eh),a		;45c5   ; 0x425E vol_guardados+1 = A (volumenes de los canales 1-3 guardados (orden 0xF2))
	ld a,(0408fh)		;45c8
	ld (0425fh),a		;45cb   ; 0x425F vol_guardados+2 = A (volumenes de los canales 1-3 guardados (orden 0xF2))
	xor a			;45ce   ; los canales 1-3 callados
	ld (0400fh),a		;45cf
	ld (0404fh),a		;45d2
	ld (0408fh),a		;45d5
L_45D8:
	ld a,(0400eh)		;45d8
	res 4,a		;45db
	ld (0400eh),a		;45dd
	ld a,(0404eh)		;45e0
	res 4,a		;45e3
	ld (0404eh),a		;45e5
	ld a,(0408eh)		;45e8
	res 4,a		;45eb
	ld (0408eh),a		;45ed
	call registros_a_la_vista		;45f0   ; los registros del SCC+
	ld hl,00000h		;45f3   ; frecuencias del canal 4 a 0
	ld (0b8abh),hl		;45f6
	ld (0b8adh),hl		;45f9
	call ram_a_la_vista		;45fc   ; la RAM otra vez
	ld a,003h		;45ff   ; el sonido 3 en el canal 4
	ld (04261h),a		;4601   ; 0x4261 sonido_pedido = A (el ultimo sonido pedido)
	ld c,a			;4604
	ret			;4605
silencio:		; Orden 0xF8: sin fundidos, 0xDD21 = 1 (todo parado), el PSG y el SCC en silencio
	call quita_fundidos		;4606   ; sin fundidos
	ld a,001h		;4609
	ld (0dd21h),a		;460b   ; parado
	ld a,0bfh		;460e   ; mezclador: todo apagado
	call pon_mezclador		;4610
	ld a,008h		;4613   ; registro 8...
	ld e,000h		;4615   ; ...volumen 0
	call psg		;4617
	inc a			;461a   ; registro 9
	call psg		;461b
	inc a			;461e   ; registro 10
	call psg		;461f
	call registros_a_la_vista		;4622   ; los registros del SCC+
	xor a			;4625
	ld (0b8aah),a		;4626   ; volumenes a 0
	ld hl,00000h		;4629
	ld (0b8abh),hl		;462c   ; frecuencias a 0
	ld (0b8adh),hl		;462f
	call ram_a_la_vista		;4632   ; la RAM otra vez
	ret			;4635
vuelve_a_sonar:		; Orden 0xF9: 0xDD21 = 0 y prioridades libres
	xor a			;4636
	ld (0dd21h),a		;4637   ; 0xDD21 sonido_parado = A (1: todo en silencio (orden 0xF8))
	ld hl,0ffffh		;463a
	ld (0424bh),hl		;463d   ; 0x424B scc_cambios = HL (bits de los 16 registros del SCC+ por escribir)
	jp registros_scc		;4640
cuadro:		; Un cuadro: el mezclador del PSG, y si no esta parado, los fundidos y los 8 canales (IX = 0x4000 + n * 0x40; 0x4244 = el bit del canal)
	ld a,(04243h)		;4643   ; el mezclador
	call pon_mezclador		;4646
	ld a,(0dd21h)		;4649   ; parado (0xF8)?
	or a			;464c
	ret nz			;464d
	ld hl,04240h		;464e   ; bit 1: solo el canal 4
	bit 1,(hl)		;4651
	jp nz,cuadro_solo_4		;4653
	bit 0,(hl)		;4656   ; fundido en marcha
	call nz,L_4EC7		;4658
	ld a,001h		;465b   ; canal 1 (PSG A)
	ld (04244h),a		;465d   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,04000h		;4660
	call canal		;4664
	ld a,002h		;4667   ; canal 2 (PSG B)
	ld (04244h),a		;4669   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,04040h		;466c
	call canal		;4670
	ld a,004h		;4673   ; canal 3 (PSG C)
	ld (04244h),a		;4675   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,04080h		;4678
	call canal		;467c
	ld a,008h		;467f   ; canal 4 (SCC 1)
	ld (04244h),a		;4681   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,040c0h		;4684
	call canal		;4688
	ld a,010h		;468b   ; canal 5 (SCC 2)
	ld (04244h),a		;468d   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,04100h		;4690
	call canal		;4694
	ld a,020h		;4697   ; canal 6 (SCC 3)
	ld (04244h),a		;4699   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,04140h		;469c
	call canal		;46a0
	ld a,040h		;46a3   ; canal 7 (SCC 4)
	ld (04244h),a		;46a5   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,04180h		;46a8
	call canal		;46ac
	ld a,080h		;46af   ; canal 8 (SCC 5)
	ld (04244h),a		;46b1   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,041c0h		;46b4
	call canal		;46b8
	jp a_los_chips		;46bb   ; todo a los chips
cuadro_solo_4:		; Solo el canal 4 (la melodia corta) y a los chips
	ld a,008h		;46be
	ld (04244h),a		;46c0   ; 0x4244 canal_bit = A (el bit del canal que se procesa (1, 2, 4... 0x80))
	ld ix,040c0h		;46c3
	call canal		;46c7
	jp a_los_chips		;46ca
canal:		; Un canal (IX): baja su espera (+4/+1F); al acabar, lee los datos siguientes; si no, sigue la nota (0x4A20)
	ld a,(ix+000h)		;46cd   ; en marcha?
	or a			;46d0
	ret z			;46d1
	dec (ix+004h)		;46d2   ; la espera...
	ld a,(ix+004h)		;46d5   ; +04 espera (cuadros que quedan de la nota)
	cp 0ffh		;46d8   ; ...paso de 0 a 0xFF: la parte alta
	jp z,L_46E4		;46da
	or a			;46dd
	jp z,siguiente_dato		;46de   ; 0: la siguiente
	jp nota_viva		;46e1   ; sigue la nota
L_46E4:
	dec (ix+01fh)		;46e4   ; +1F espera_alta (parte alta de la espera)
	jp nota_viva		;46e7
siguiente_dato:		; Lee los datos del canal desde (+2/+3): 0xFF fin, 0xD0-0xFE ordenes (0x4FC5), y una nota
	or (ix+01fh)		;46ea   ; +1F espera_alta (parte alta de la espera)
	jp nz,nota_viva		;46ed
	ld l,(ix+002h)		;46f0   ; por donde va
	ld h,(ix+003h)		;46f3
L_46F6:
	ld a,(hl)			;46f6   ; el byte
	cp 0ffh		;46f7   ; 0xFF: fin o vuelta
	jp z,L_4F77		;46f9
	cp 0d0h		;46fc   ; 0xD0 o mas: una orden
	jp c,nota		;46fe
	ex de,hl			;4701
	call orden		;4702
	ex de,hl			;4705
	inc hl			;4706   ; la siguiente
	jp L_46F6		;4707
nota:		; Una nota: el nibble bajo por el tempo (+15) es la duracion (con la escala de +26); el alto, la nota (0-11) o silencio (12 en adelante)
	ld a,(ix+00bh)		;470a   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	bit 1,a		;470d
	jp nz,nota_directa		;470f
	and 01ch		;4712
	jp nz,arpegio		;4714
L_4717:
	ld a,(hl)			;4717   ; la duracion (nibble bajo)
	and 00fh		;4718
	ld b,a			;471a
	ld a,(ix+015h)		;471b   ; el tempo del canal
	jp z,L_472B		;471e
	ld e,a			;4721
L_4722:
	add a,e			;4722   ; duracion * tempo
	jp nc,L_4729		;4723
	inc (ix+01fh)		;4726   ; +1F espera_alta (parte alta de la espera)
L_4729:
	djnz L_4722		;4729
L_472B:
	ld (ix+004h),a		;472b   ; la espera
	ld c,a			;472e
	push bc			;472f
	ld (ix+029h),004h		;4730   ; 4 bits de la escala (+26)
	ld bc,00000h		;4734
	ld e,000h		;4737
	ld d,(ix+026h)		;4739   ; +26 escala (escala de la duracion (punto de soltar))
L_473C:
	srl d		;473c
	jp nc,L_4749		;473e
	ld a,(ix+004h)		;4741   ; +04 espera (cuadros que quedan de la nota)
	add a,b			;4744
	ld b,a			;4745
	ld a,e			;4746
	adc a,c			;4747
	ld c,a			;4748
L_4749:
	sla (ix+004h)		;4749   ; +04 espera (cuadros que quedan de la nota)
	rl e		;474d
	dec (ix+029h)		;474f   ; +29 soltar (cuando se suelta la nota)
	jp nz,L_473C		;4752
	srl c		;4755   ; / 16
	rr b		;4757
	srl c		;4759
	rr b		;475b
	srl c		;475d
	rr b		;475f
	srl c		;4761
	rr b		;4763
	ld (ix+029h),b		;4765   ; +29 soltar (cuando se suelta la nota)
	pop bc			;4768
	ld (ix+004h),c		;4769   ; +04 espera (cuadros que quedan de la nota)
	ld a,(hl)			;476c   ; la nota (nibble alto)
	and 0f0h		;476d
	rrca			;476f
	rrca			;4770
	rrca			;4771
	rrca			;4772
	inc hl			;4773
	ld (ix+002h),l		;4774   ; el puntero avanza
	ld (ix+003h),h		;4777
	bit 7,(ix+00bh)		;477a   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	ret nz			;477e
	cp 00ch		;477f   ; 12 o mas: silencio
	jp nc,silencio_nota		;4781
	ld hl,04922h		;4784   ; la tabla de notas
	ld e,a			;4787
	ld d,000h		;4788
	add hl,de			;478a
	ld l,(hl)			;478b
	ld h,000h		;478c
	ld a,(ix+017h)		;478e   ; la octava (+17)
	or a			;4791
	jp z,L_4799		;4792
	ld b,a			;4795
L_4796:
	add hl,hl			;4796   ; una octava menos: el periodo * 2
	djnz L_4796		;4797
L_4799:
	bit 4,(ix+03ah)		;4799   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp z,L_47D9		;479d
	bit 3,(ix+03ah)		;47a0   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp z,L_47AE		;47a4
	res 3,(ix+03ah)		;47a7   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp L_47D9		;47ab
L_47AE:
	ld e,(ix+011h)		;47ae   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	ld d,(ix+012h)		;47b1
	ld a,h			;47b4
	cp d			;47b5
	jp c,L_47D5		;47b6
	jp z,L_47C3		;47b9
L_47BC:
	set 7,(ix+03ah)		;47bc   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp L_47D9		;47c0
L_47C3:
	ld a,l			;47c3
	cp e			;47c4
	jp c,L_47D5		;47c5
	jp z,L_47CE		;47c8
	jp L_47BC		;47cb
L_47CE:
	bit 2,(ix+03ah)		;47ce   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp nz,L_47BC		;47d2
L_47D5:
	res 7,(ix+03ah)		;47d5   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
L_47D9:
	ld (ix+011h),l		;47d9   ; el periodo (+11/+12)
	ld (ix+012h),h		;47dc
	bit 1,(ix+010h)		;47df   ; desafinado (+36)
	jp z,L_480D		;47e3
	ld a,(ix+036h)		;47e6   ; +36 desafinado (cuanto se desafina (bit 7 hacia abajo))
	bit 7,a		;47e9
	jp nz,L_47FD		;47eb
	add a,(ix+011h)		;47ee   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	ld (ix+011h),a		;47f1   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	jp nc,L_480D		;47f4
	inc (ix+012h)		;47f7
	jp L_480D		;47fa
L_47FD:
	res 7,a		;47fd
	ld c,a			;47ff
	ld a,(ix+011h)		;4800   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	sub c			;4803
	ld (ix+011h),a		;4804   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	jp nc,L_480D		;4807
	dec (ix+012h)		;480a
L_480D:
	set 1,(ix+00fh)		;480d   ; el periodo a la salida (+0C/+0D)
	ld e,(ix+011h)		;4811   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	ld d,(ix+012h)		;4814
	ld (ix+00ch),e		;4817   ; +0C periodo (el periodo que va a los chips)
	ld (ix+00dh),d		;481a
	bit 5,(ix+03ah)		;481d   ; deslizamiento (+37/+38)
	jp z,L_484D		;4821
	res 6,(ix+03ah)		;4824   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	ld l,(ix+011h)		;4828   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	ld h,(ix+012h)		;482b
	ld b,(ix+038h)		;482e   ; +38 desliza_cuenta (cuadros que quedan de deslizamiento)
	ld d,000h		;4831
	ld e,(ix+037h)		;4833   ; +37 desliza_paso (paso del deslizamiento o portamento)
	bit 7,(ix+03ah)		;4836   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp nz,L_4843		;483a
L_483D:
	add hl,de			;483d
	djnz L_483D		;483e
	jp L_4847		;4840
L_4843:
	sbc hl,de		;4843
	djnz L_4843		;4845
L_4847:
	ld (ix+00ch),l		;4847   ; +0C periodo (el periodo que va a los chips)
	ld (ix+00dh),h		;484a
L_484D:
	res 0,(ix+03ah)		;484d   ; vibrato (+30-+35)
	bit 7,(ix+031h)		;4851   ; +31 vibrato (la tabla de vibrato (bit 7 en marcha))
	jp z,L_4870		;4855
	ld a,(ix+032h)		;4858   ; +32 vib_inicio (la espera inicial del vibrato)
	inc a			;485b
	ld (ix+030h),a		;485c   ; +30 vib_espera (cuadros del paso del vibrato)
	xor a			;485f
	ld (ix+02fh),a		;4860   ; +2F vib_paso (paso del vibrato)
	ld (ix+034h),a		;4863   ; +34 vib_marca (marca de la tabla de vibrato)
	ld (ix+035h),a		;4866   ; +35 vib_cuenta (repeticiones de la tabla de vibrato)
	ld a,(ix+032h)		;4869   ; +32 vib_inicio (la espera inicial del vibrato)
	or a			;486c
	call z,vibrato_paso		;486d
L_4870:
	ld a,(04244h)		;4870   ; el canal 5 con la onda que cambia
	cp 010h		;4873   ; el canal 5?
	jp nz,L_48B5		;4875
	ld a,(0428bh)		;4878   ; A = 0x428B onda_modo (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	bit 0,a		;487b   ; cambio de onda en marcha?
	jp z,L_48B5		;487d
	ld a,(0428bh)		;4880   ; A = 0x428B onda_modo (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	bit 6,a		;4883   ; una vez?
	jp z,L_488F		;4885
	bit 7,a		;4888   ; ya empezado
	jp nz,L_48B5		;488a
	set 7,a		;488d   ; empezado
L_488F:
	res 1,a		;488f   ; empieza el cambio de onda
	res 5,a		;4891
	ld (0428bh),a		;4893   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ld a,(0428ah)		;4896   ; los cuadros por paso
	ld (04289h),a		;4899   ; 0x4289 onda_espera = A (cuadros que quedan del paso)
	ld a,(04288h)		;489c   ; los pasos
	ld (04287h),a		;489f   ; 0x4287 onda_paso = A (paso del cambio de onda (hasta 16))
	set 7,(ix+02bh)		;48a2   ; la onda por escribir
	ld hl,04283h		;48a6   ; la onda de origen...
	ld e,(hl)			;48a9
	inc hl			;48aa
	ld d,(hl)			;48ab
	ex de,hl			;48ac
	ld de,04263h		;48ad   ; ...a la de trabajo
	ld bc,00020h		;48b0   ; 32 bytes
	ldir		;48b3
L_48B5:
	ld a,(ix+03bh)		;48b5   ; la onda (+3B, +3C)
	bit 4,a		;48b8
	jp z,L_48CF		;48ba
	and 01fh		;48bd
	ld (ix+03bh),a		;48bf   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	ld a,(ix+02ah)		;48c2   ; +2A envolvente (la envolvente por tabla (0 = ninguna; bit 7 acabada))
	or a			;48c5
	jp nz,L_48CF		;48c6
	ld a,(ix+03ch)		;48c9   ; +3C onda_empieza (onda al empezar la nota)
	call pon_onda		;48cc
L_48CF:
	ld a,(ix+02ah)		;48cf   ; la envolvente (+2A)
	or a			;48d2
	jp z,L_48EA		;48d3
	ld (ix+022h),000h		;48d6   ; +22 env_paso (paso de la envolvente)
	ld (ix+023h),000h		;48da   ; +23 env_marca (marca de la envolvente)
	ld (ix+024h),000h		;48de   ; +24 env_cuenta (repeticiones de la envolvente)
	call L_4CD2		;48e2
	res 7,(ix+02ah)		;48e5   ; +2A envolvente (la envolvente por tabla (0 = ninguna; bit 7 acabada))
	ret			;48e9
L_48EA:
	res 2,(ix+02bh)		;48ea   ; el volumen (+16), con el fundido
	res 3,(ix+02bh)		;48ee   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld (ix+025h),000h		;48f2   ; +25 env_espera (cuadros del paso de la envolvente)
	ld (ix+024h),000h		;48f6   ; +24 env_cuenta (repeticiones de la envolvente)
	ld e,(ix+016h)		;48fa   ; +16 atenuacion (lo que se le quita al volumen)
	ld a,(04240h)		;48fd   ; A = 0x4240 estado_sonido (bit 0 fundido en marcha, 1 melodia corta, 2 fundido pendiente, 4-7 que fundido)
	and 001h		;4900
	call nz,L_4F3E		;4902
	ld (ix+013h),e		;4905   ; +13 volumen_nota (el volumen de la nota)
	ld (ix+00eh),e		;4908   ; +0E volumen (el volumen que va a los chips)
	bit 5,(ix+02bh)		;490b   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ret z			;490f
	set 1,(ix+02bh)		;4910   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld a,(ix+02eh)		;4914   ; +2E ataque (ritmo del ataque)
	and 00fh		;4917
	ld (ix+00eh),a		;4919   ; +0E volumen (el volumen que va a los chips)
	ret			;491c
silencio_nota:		; Silencio: sin salida de tono (+0F bit 1)
	res 1,(ix+00fh)		;491d   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	ret			;4921

; ----------------------------------------------------------------------
; DATOS tabla_notas: Los periodos de las 12 notas (y uno mas) en la octava mas
;   alta: se doblan una vez por octava
;   0x4922..0x492f  (13 bytes)
DATA_tabla_notas:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h,035h	; 4922  jd^YTOJFB?.85

; ======================================================================
; CODIGO 0x492f..0x5434  (2821 bytes)
; ======================================================================


nota_directa:		; Nota con el periodo y el volumen escritos en los datos (+0F bits 0-1): segun +10 bits 5 y 6, periodo de 12 bits y volumen en un nibble, o solo periodo, o solo volumen
	ld a,(ix+00fh)		;492f   ; que lleva la nota
	and 003h		;4932
	jp z,nota_sigue		;4934   ; nada: la espera
	cp 001h		;4937   ; solo volumen
	jp z,L_4977		;4939
	ld a,(hl)			;493c   ; el primer byte
	bit 6,(ix+010h)		;493d   ; +10 bit 6: solo el periodo bajo
	jp nz,L_4961		;4941
	bit 5,(ix+010h)		;4944   ; +10 bit 5: periodo alto y volumen
	jp nz,L_4967		;4948
	and 0f0h		;494b   ; volumen (nibble alto)...
	ld e,a			;494d
	xor (hl)			;494e   ; ...y periodo alto (bajo)
	ld d,a			;494f
	inc hl			;4950
	ld a,(hl)			;4951   ; el periodo bajo
	ld (ix+00ch),a		;4952   ; +0C periodo (el periodo que va a los chips)
	ld (ix+00dh),d		;4955
	ld a,e			;4958   ; el volumen abajo
	rrca			;4959
	rrca			;495a
	rrca			;495b
	rrca			;495c
	ld e,a			;495d
	jp pon_volumen		;495e
L_4961:
	ld (ix+00ch),a		;4961   ; el periodo bajo
	jp nota_sigue		;4964
L_4967:
	and 0f0h		;4967   ; el volumen
	rrca			;4969
	rrca			;496a
	rrca			;496b
	rrca			;496c
	ld e,a			;496d
	ld a,(hl)			;496e   ; el periodo alto
	and 00fh		;496f
	ld (ix+00dh),a		;4971
	jp pon_volumen		;4974
L_4977:
	ld a,(hl)			;4977   ; solo el volumen
	and 00fh		;4978
	ld e,a			;497a
pon_volumen:		; El volumen E (+2) del canal; los del PSG con la envolvente (+0F bit 2) usan 16; con el fundido
	ld a,(04244h)		;497b   ; el canal
	cp 008h		;497e   ; PSG?
	jp nc,L_498C		;4980
	bit 2,(ix+00fh)		;4983   ; con envolvente...
	jp z,L_498C		;4987
	ld e,010h		;498a   ; ...volumen 16
L_498C:
	inc e			;498c   ; + 2
	inc e			;498d
	ld a,(04240h)		;498e   ; fundido en marcha?
	and 001h		;4991
	push hl			;4993
	call nz,L_4F3E		;4994
	pop hl			;4997
	ld (ix+00eh),e		;4998   ; el volumen a la salida
nota_sigue:		; Si no es un arpegio (+0B bit 7), el puntero avanza y la espera es +14
	bit 7,(ix+00bh)		;499b   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	ret nz			;499f
	inc hl			;49a0   ; el siguiente byte
	ld (ix+002h),l		;49a1   ; +02 datos (por donde van los datos del canal)
	ld (ix+003h),h		;49a4
	ld a,(ix+014h)		;49a7   ; la espera fija
	ld (ix+004h),a		;49aa   ; +04 espera (cuadros que quedan de la nota)
	ret			;49ad
arpegio:		; Una nota de arpegio: la secuencia (tabla 0x5739 o 0x5751 segun la octava) de la nota, que se lee como datos con su propia espera
	set 7,(ix+00bh)		;49ae   ; arpegio en marcha
	call L_4717		;49b2   ; la nota
	ld b,a			;49b5
	call tabla_arpegio		;49b6   ; la tabla de arpegios
	ld a,b			;49b9   ; nota * 2
	add a,a			;49ba
	ld e,a			;49bb
	ld d,000h		;49bc
	add hl,de			;49be
	ld e,(hl)			;49bf   ; el puntero a la secuencia
	inc hl			;49c0
	ld d,(hl)			;49c1
	ex de,hl			;49c2
	ld a,(hl)			;49c3
arpegio_sigue:		; Un paso del arpegio (los datos de HL con +0B bit 1), su espera (+1A) y el puntero (+18/+19)
	set 1,(ix+00bh)		;49c4   ; leer como arpegio
	call L_46F6		;49c8   ; un dato
	res 1,(ix+00bh)		;49cb   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	res 7,(ix+00bh)		;49cf   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	ld a,(ix+014h)		;49d3   ; la espera del paso
	ld (ix+01ah),a		;49d6   ; +1A arpegio_espera (cuadros del paso del arpegio)
	inc hl			;49d9
	ld (ix+018h),l		;49da   ; el puntero
	ld (ix+019h),h		;49dd
	set 0,(ix+010h)		;49e0   ; arpegio en marcha (+10 bit 0)
	ret			;49e4
tabla_arpegio:		; HL = 0x5739 en la octava 0 y 0x5751 en las demas
	bit 3,(ix+00bh)		;49e5   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	jp nz,L_4A02		;49e9
	bit 4,(ix+00bh)		;49ec   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	jp nz,L_4A11		;49f0
	ld a,(ix+017h)		;49f3   ; +17 octava (octava (0 = la mas alta))
	or a			;49f6
	jp nz,L_49FE		;49f7
	ld hl,05739h		;49fa
	ret			;49fd
L_49FE:
	ld hl,05751h		;49fe
	ret			;4a01
L_4A02:
	ld a,(ix+017h)		;4a02   ; +17 octava (octava (0 = la mas alta))
	or a			;4a05
	jp nz,L_4A0D		;4a06
	ld hl,05739h		;4a09
	ret			;4a0c
L_4A0D:
	ld hl,05751h		;4a0d
	ret			;4a10
L_4A11:
	ld a,(ix+017h)		;4a11   ; +17 octava (octava (0 = la mas alta))
	or a			;4a14
	jp nz,L_4A1C		;4a15
	ld hl,05739h		;4a18
	ret			;4a1b
L_4A1C:
	ld hl,05751h		;4a1c
	ret			;4a1f
nota_viva:		; Mientras dura la nota: arpegio, deslizamiento (0x4A8E), portamento (0x4AD8), vibrato (0x4B03), envolvente de volumen (0x4CB5), envolvente propia (0x4BD3) y la onda del canal 5
	bit 1,(ix+00bh)		;4a20   ; leyendo datos: nada
	ret nz			;4a24
	bit 0,(ix+010h)		;4a25   ; arpegio en marcha
	jp nz,arpegio_paso		;4a29
	bit 5,(ix+03ah)		;4a2c   ; deslizamiento
	call nz,deslizamiento		;4a30
	bit 0,(ix+03ah)		;4a33   ; portamento
	call nz,portamento		;4a37
	bit 7,(ix+031h)		;4a3a   ; vibrato
	call nz,vibrato		;4a3e
	ld a,(ix+02ah)		;4a41   ; envolvente de volumen
	or a			;4a44
	call nz,envolvente_tabla		;4a45
	ld a,(ix+02ah)		;4a48   ; +2A envolvente (la envolvente por tabla (0 = ninguna; bit 7 acabada))
	or a			;4a4b
	jp nz,L_4A56		;4a4c
	bit 0,(ix+02bh)		;4a4f   ; envolvente propia
	call nz,envolvente_propia		;4a53
L_4A56:
	ld a,(04244h)		;4a56   ; el canal 5...
	cp 010h		;4a59
	ret nz			;4a5b
	ld a,(0428bh)		;4a5c   ; ...con su onda cambiando
	bit 0,a		;4a5f
	call nz,onda_mueve		;4a61
	ret			;4a64
arpegio_paso:		; Baja la espera del arpegio; al acabar, el paso siguiente (0xFF: fin del arpegio)
	dec (ix+01ah)		;4a65   ; la espera
	ret nz			;4a68
	ld l,(ix+018h)		;4a69   ; por donde va
	ld h,(ix+019h)		;4a6c
	ld a,(hl)			;4a6f
	cp 0ffh		;4a70   ; 0xFF: fin
	jp z,arpegio_fin		;4a72
	set 7,(ix+00bh)		;4a75   ; el paso siguiente
	call arpegio_sigue		;4a79
	ret			;4a7c
arpegio_fin:		; Fin del arpegio: sin volumen ni tono
	res 0,(ix+010h)		;4a7d   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	xor a			;4a81
	ld (ix+00eh),a		;4a82   ; +0E volumen (el volumen que va a los chips)
	ld a,(ix+00fh)		;4a85   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	and 0f0h		;4a88
	ld (ix+00fh),a		;4a8a   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	ret			;4a8d
deslizamiento:		; El periodo (+0C/+0D) baja o sube (+3A bit 7) +37 cada cuadro durante +38 cuadros; al acabar vuelve al periodo de la nota
	bit 6,(ix+03ah)		;4a8e   ; ya acabo
	ret nz			;4a92
	bit 7,(ix+03ah)		;4a93   ; hacia arriba o abajo
	jp nz,L_4AAB		;4a97
	ld a,(ix+00ch)		;4a9a   ; el periodo - el paso
	ld h,(ix+00dh)		;4a9d
	sbc a,(ix+037h)		;4aa0   ; +37 desliza_paso (paso del deslizamiento o portamento)
	ld l,a			;4aa3
	jp nc,L_4AB7		;4aa4
	dec h			;4aa7
	jp L_4AB7		;4aa8
L_4AAB:
	ld l,(ix+00ch)		;4aab   ; el periodo + el paso
	ld h,(ix+00dh)		;4aae
	ld d,000h		;4ab1
	ld e,(ix+037h)		;4ab3   ; +37 desliza_paso (paso del deslizamiento o portamento)
	add hl,de			;4ab6
L_4AB7:
	ld (ix+00ch),l		;4ab7   ; a la salida
	ld (ix+00dh),h		;4aba
	dec (ix+038h)		;4abd   ; un cuadro menos
	ret nz			;4ac0
	set 6,(ix+03ah)		;4ac1   ; acabo
	ld l,(ix+011h)		;4ac5   ; el periodo de la nota
	ld h,(ix+012h)		;4ac8
	ld (ix+00ch),l		;4acb   ; +0C periodo (el periodo que va a los chips)
	ld (ix+00dh),h		;4ace
	ld a,(ix+039h)		;4ad1   ; la cuenta otra vez
	ld (ix+038h),a		;4ad4   ; +38 desliza_cuenta (cuadros que quedan de deslizamiento)
	ret			;4ad7
portamento:		; El periodo sube o baja +37 cada cuadro sin parar
	bit 7,(ix+03ah)		;4ad8   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp nz,L_4AF0		;4adc
	ld a,(ix+00ch)		;4adf   ; +0C periodo (el periodo que va a los chips)
	ld h,(ix+00dh)		;4ae2
	sbc a,(ix+037h)		;4ae5   ; +37 desliza_paso (paso del deslizamiento o portamento)
	ld l,a			;4ae8
	jp nc,L_4AFC		;4ae9
	dec h			;4aec
	jp L_4AFC		;4aed
L_4AF0:
	ld l,(ix+00ch)		;4af0   ; +0C periodo (el periodo que va a los chips)
	ld h,(ix+00dh)		;4af3
	ld d,000h		;4af6
	ld e,(ix+037h)		;4af8   ; +37 desliza_paso (paso del deslizamiento o portamento)
	add hl,de			;4afb
L_4AFC:
	ld (ix+00ch),l		;4afc   ; +0C periodo (el periodo que va a los chips)
	ld (ix+00dh),h		;4aff
	ret			;4b02
vibrato:		; Cada +30 cuadros el paso siguiente del vibrato
	dec (ix+030h)		;4b03   ; +30 vib_espera (cuadros del paso del vibrato)
	ret nz			;4b06
	inc (ix+030h)		;4b07   ; +30 vib_espera (cuadros del paso del vibrato)
vibrato_paso:		; El paso +2F de la tabla de vibrato +31 (0x6497): nibble alto la espera, nibble bajo el desvio (bit 3: hacia abajo); 0xF5-0xFE ordenes de la tabla
	push hl			;4b0a
	ld a,(ix+031h)		;4b0b   ; la tabla de vibrato
	and 07fh		;4b0e
	add a,a			;4b10   ; * 2
	ld hl,06497h		;4b11   ; desde 0x6497
	add a,l			;4b14
	ld l,a			;4b15
	jp nc,L_4B1A		;4b16
	inc h			;4b19
L_4B1A:
	ld e,(hl)			;4b1a
	inc hl			;4b1b
	ld d,(hl)			;4b1c
	ex de,hl			;4b1d
	ld e,(ix+02fh)		;4b1e   ; el paso
	ld d,000h		;4b21
	add hl,de			;4b23
	ld a,(hl)			;4b24   ; el byte
	ld (04262h),a		;4b25   ; 0x4262 byte_tabla = A (el byte leido de una tabla de envolvente o vibrato)
	ex de,hl			;4b28
	pop hl			;4b29
	cp 0f5h		;4b2a   ; 0xF5 o mas: orden
	jp nc,vibrato_orden		;4b2c
	srl a		;4b2f   ; la espera: nibble alto
	srl a		;4b31
	srl a		;4b33
	srl a		;4b35
	ld (ix+030h),a		;4b37   ; +30 vib_espera (cuadros del paso del vibrato)
	inc (ix+02fh)		;4b3a   ; el paso siguiente
	ld a,(04262h)		;4b3d   ; el desvio
	and 00fh		;4b40
	bit 3,a		;4b42   ; bit 3: hacia abajo
	jp nz,L_4B51		;4b44
	call desvio		;4b47   ; desvio * amplitud
	call suma_desvio		;4b4a   ; periodo + desvio
	call pon_vibrato		;4b4d   ; a la salida
	ret			;4b50
L_4B51:
	ld c,a			;4b51   ; hacia abajo: 16 - desvio
	ld a,010h		;4b52
	sub c			;4b54
	call desvio		;4b55
	call resta_desvio		;4b58
	call pon_vibrato		;4b5b
	ret			;4b5e
desvio:		; C = A * la amplitud (+33); D = el periodo alto
	ld c,(ix+033h)		;4b5f   ; +33 vib_amplitud (la amplitud del vibrato)
	ld d,a			;4b62
L_4B63:
	dec c			;4b63
	jp z,L_4B6B		;4b64
	add a,d			;4b67
	jp L_4B63		;4b68
L_4B6B:
	ld c,a			;4b6b
	ld d,(ix+012h)		;4b6c
	ret			;4b6f
suma_desvio:		; DE = el periodo (+11/+12) + C
	ld a,c			;4b70
	add a,(ix+011h)		;4b71   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	ld e,a			;4b74
	ret nc			;4b75
	inc d			;4b76
	ret			;4b77
resta_desvio:		; DE = el periodo - C
	ld a,(ix+011h)		;4b78   ; +11 periodo_nota (el periodo de la nota (sin efectos))
	sub c			;4b7b
	ld e,a			;4b7c
	ret nc			;4b7d
	dec d			;4b7e
	ret			;4b7f
pon_vibrato:		; El periodo DE a la salida, si no lo mueve otro efecto
	ld a,(ix+03ah)		;4b80   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	bit 0,a		;4b83
	ret nz			;4b85
	bit 5,a		;4b86
	jp z,L_4B8E		;4b88
	bit 6,a		;4b8b
	ret z			;4b8d
L_4B8E:
	ld (ix+00ch),e		;4b8e   ; +0C periodo (el periodo que va a los chips)
	ld (ix+00dh),d		;4b91
	ret			;4b94
vibrato_orden:		; En la tabla de vibrato: 0xFB repetir n veces (+35), 0xFC-0xFE otras, 0xF5-0xFA saltar a la marca
	cp 0fbh		;4b95   ; 0xFB
	jp z,L_4BA9		;4b97
	jp nc,vibrato_fin		;4b9a
L_4B9D:
	inc (ix+02fh)		;4b9d   ; marca: el paso siguiente
	ld a,(ix+02fh)		;4ba0   ; +2F vib_paso (paso del vibrato)
	ld (ix+034h),a		;4ba3   ; +34 vib_marca (marca de la tabla de vibrato)
	jp vibrato_paso		;4ba6
L_4BA9:
	inc de			;4ba9   ; repetir: cuantas veces
	inc (ix+024h)		;4baa   ; +24 env_cuenta (repeticiones de la envolvente)
	ld a,(de)			;4bad
	cp (ix+035h)		;4bae   ; ya?
	jp nz,vibrato_vuelve		;4bb1
	ld (ix+035h),000h		;4bb4   ; si: sigue
	ld (ix+034h),000h		;4bb8   ; +34 vib_marca (marca de la tabla de vibrato)
	inc (ix+02fh)		;4bbc   ; +2F vib_paso (paso del vibrato)
	inc (ix+02fh)		;4bbf   ; +2F vib_paso (paso del vibrato)
	jp vibrato_paso		;4bc2
vibrato_vuelve:		; Vuelve a la marca (+34) de la tabla de vibrato
	ld a,(ix+034h)		;4bc5   ; +34 vib_marca (marca de la tabla de vibrato)
	ld (ix+02fh),a		;4bc8   ; +2F vib_paso (paso del vibrato)
	jp vibrato_paso		;4bcb
vibrato_fin:		; Fin de la tabla: la espera a 0xFF (se queda)
	ld (ix+030h),0ffh		;4bce   ; +30 vib_espera (cuadros del paso del vibrato)
	ret			;4bd2
envolvente_propia:		; Si no usa la envolvente del PSG, el volumen de la nota segun la envolvente del canal (0x4BDF)
	bit 2,(ix+00fh)		;4bd3   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	ret nz			;4bd7
	call envolvente_paso		;4bd8
	ld (ix+00eh),e		;4bdb   ; +0E volumen (el volumen que va a los chips)
	ret			;4bde
envolvente_paso:		; Un cuadro de la envolvente del canal: ataque (+2B bit 1, sube cada +2D cuadros hasta +13), caida y sostenido (+22, +23, +2C); al soltar (+29 frente a la espera), relajacion (0x4D63)
	ld e,(ix+00eh)		;4bdf   ; el volumen de ahora
	inc (ix+025h)		;4be2   ; cuadros de la nota
	ld b,(ix+025h)		;4be5   ; +25 env_espera (cuadros del paso de la envolvente)
	ld a,(ix+026h)		;4be8   ; hay escala?
	or a			;4beb
	jp z,L_4BF8		;4bec
	ld a,(ix+029h)		;4bef   ; el punto de soltar...
	cp (ix+004h)		;4bf2   ; ...llego?
	jp nc,suelta		;4bf5
L_4BF8:
	bit 3,(ix+02bh)		;4bf8   ; en el sostenido
	jp nz,L_4C3B		;4bfc
	bit 1,(ix+02bh)		;4bff   ; en el ataque
	jp z,L_4C28		;4c03
	dec (ix+02dh)		;4c06   ; la espera del ataque
	ret nz			;4c09
	ld a,(ix+02eh)		;4c0a   ; el ritmo: nibble alto de +2E
	and 0f0h		;4c0d
	rrca			;4c0f
	rrca			;4c10
	rrca			;4c11
	rrca			;4c12
	ld (ix+02dh),a		;4c13   ; +2D ataque_espera (cuadros del paso de ataque)
	inc e			;4c16   ; sube uno
	ld a,e			;4c17
	cp (ix+013h)		;4c18   ; hasta el volumen de la nota
	ret c			;4c1b
	res 1,(ix+02bh)		;4c1c   ; fin del ataque
	ld e,(ix+013h)		;4c20   ; +13 volumen_nota (el volumen de la nota)
	ld (ix+025h),000h		;4c23   ; +25 env_espera (cuadros del paso de la envolvente)
	ret			;4c27
L_4C28:
	dec e			;4c28   ; baja uno
	call tope_bajo		;4c29
	ld a,(ix+02ch)		;4c2c   ; cuadros de caida
	cp b			;4c2f
	ret nc			;4c30
	ld (ix+025h),001h		;4c31   ; +25 env_espera (cuadros del paso de la envolvente)
	ld b,001h		;4c35
	set 3,(ix+02bh)		;4c37   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
L_4C3B:
	bit 2,(ix+02bh)		;4c3b   ; ya en el final
	jp nz,onda_final		;4c3f
	ld a,(ix+022h)		;4c42   ; pasos de sostenido
	or a			;4c45
	jp z,envolvente_quieta		;4c46
	bit 4,(ix+03bh)		;4c49   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	jp z,L_4C61		;4c4d
	bit 5,(ix+03bh)		;4c50   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	jp nz,L_4C61		;4c54
	set 5,(ix+03bh)		;4c57   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	ld a,(ix+03dh)		;4c5b   ; +3D onda_ataque (onda en el ataque)
	call pon_onda		;4c5e
L_4C61:
	bit 4,(ix+02bh)		;4c61   ; bajada lenta
	jp nz,baja_mas		;4c65
	ld a,b			;4c68   ; cada cuantos cuadros
	cp (ix+022h)		;4c69   ; +22 env_paso (paso de la envolvente)
	ret nz			;4c6c
	dec e			;4c6d   ; uno menos
L_4C6E:
	call tope_bajo		;4c6e
	ld (ix+025h),000h		;4c71   ; +25 env_espera (cuadros del paso de la envolvente)
	inc (ix+024h)		;4c75   ; el paso
	ld a,(ix+024h)		;4c78   ; hasta el ultimo
	cp (ix+023h)		;4c7b   ; +23 env_marca (marca de la envolvente)
	ret nz			;4c7e
envolvente_quieta:		; +2B bit 2: la envolvente ya no se mueve
	set 2,(ix+02bh)		;4c7f   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ret			;4c83
baja_mas:		; Baja el volumen +22 de golpe
	ld d,(ix+022h)		;4c84   ; +22 env_paso (paso de la envolvente)
L_4C87:
	ld a,e			;4c87
	sub d			;4c88
	ld e,a			;4c89
	jp L_4C6E		;4c8a
suelta:		; Al soltar la nota: la relajacion
	call relajacion		;4c8d
	ld e,(ix+00eh)		;4c90   ; +0E volumen (el volumen que va a los chips)
	ret			;4c93
tope_bajo:		; El volumen no baja de +21
	jp m,L_4C9C		;4c94
	ld a,e			;4c97
	cp (ix+021h)		;4c98   ; +21 volumen_minimo (el volumen no baja de aqui)
	ret nc			;4c9b
L_4C9C:
	ld e,(ix+021h)		;4c9c   ; +21 volumen_minimo (el volumen no baja de aqui)
	ret			;4c9f
onda_final:		; Al acabar la envolvente, la onda de +3E en el canal 5 (una vez)
	bit 4,(ix+03bh)		;4ca0   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	ret z			;4ca4
	bit 6,(ix+03bh)		;4ca5   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	ret nz			;4ca9
	set 6,(ix+03bh)		;4caa   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	ld a,(ix+03eh)		;4cae   ; +3E onda_acaba (onda al acabar la envolvente)
	call pon_onda		;4cb1
	ret			;4cb4
envolvente_tabla:		; Envolvente de volumen por tabla (+2A, tabla 0x6450): cada paso, su espera (nibble alto) y su volumen (nibble bajo) menos +16
	ld a,(ix+026h)		;4cb5   ; hay escala?
	or a			;4cb8
	jp z,L_4CC5		;4cb9
	ld a,(ix+029h)		;4cbc   ; el punto de soltar
	cp (ix+004h)		;4cbf   ; +04 espera (cuadros que quedan de la nota)
	jp nc,L_4D5F		;4cc2
L_4CC5:
	bit 7,(ix+02ah)		;4cc5   ; acabada
	ret nz			;4cc9
	dec (ix+025h)		;4cca   ; la espera del paso
	ret nz			;4ccd
	res 7,(ix+02ah)		;4cce   ; +2A envolvente (la envolvente por tabla (0 = ninguna; bit 7 acabada))
L_4CD2:
	push hl			;4cd2
	ld a,(ix+02ah)		;4cd3   ; la envolvente
	and 07fh		;4cd6
	add a,a			;4cd8   ; * 2
	ld hl,06450h		;4cd9   ; desde 0x6450
	add a,l			;4cdc
	ld l,a			;4cdd
	jp nc,L_4CE2		;4cde
	inc h			;4ce1
L_4CE2:
	ld e,(hl)			;4ce2
	inc hl			;4ce3
	ld d,(hl)			;4ce4
	ex de,hl			;4ce5
	ld e,(ix+022h)		;4ce6   ; el paso
	ld d,000h		;4ce9
	add hl,de			;4ceb
	ld a,(hl)			;4cec   ; el byte
	ld (04262h),a		;4ced   ; 0x4262 byte_tabla = A (el byte leido de una tabla de envolvente o vibrato)
	ex de,hl			;4cf0
	pop hl			;4cf1
	cp 0f5h		;4cf2   ; 0xF5 o mas: orden
	jp nc,envolvente_orden		;4cf4
	srl a		;4cf7   ; la espera: nibble alto
	srl a		;4cf9
	srl a		;4cfb
	srl a		;4cfd
	ld (ix+025h),a		;4cff   ; +25 env_espera (cuadros del paso de la envolvente)
	inc (ix+022h)		;4d02   ; el paso siguiente
	ld a,(04262h)		;4d05   ; el volumen: nibble bajo...
	and 00fh		;4d08
	or a			;4d0a
	sbc a,(ix+016h)		;4d0b   ; ...menos la atenuacion del canal
L_4D0E:
	jp c,L_4D1C		;4d0e
	ld b,(ix+021h)		;4d11   ; no baja de +21
	cp b			;4d14
	jp nc,L_4D1D		;4d15
	ld (ix+00eh),b		;4d18   ; +0E volumen (el volumen que va a los chips)
	ret			;4d1b
L_4D1C:
	xor a			;4d1c   ; negativo: 0
L_4D1D:
	ld (ix+00eh),a		;4d1d   ; a la salida
	ret			;4d20
envolvente_orden:		; En la tabla: 0xFB repetir n veces, 0xFC-0xFE acabar, 0xF5-0xFA marca de vuelta
	cp 0fbh		;4d21   ; 0xFB
	jp z,L_4D35		;4d23
	jp nc,envolvente_acaba		;4d26
	inc (ix+022h)		;4d29   ; marca
	ld a,(ix+022h)		;4d2c   ; +22 env_paso (paso de la envolvente)
	ld (ix+023h),a		;4d2f   ; +23 env_marca (marca de la envolvente)
	jp L_4CD2		;4d32
L_4D35:
	inc de			;4d35   ; repetir: cuantas veces
	inc (ix+024h)		;4d36   ; +24 env_cuenta (repeticiones de la envolvente)
	ld a,(de)			;4d39
	cp (ix+024h)		;4d3a   ; ya?
	jp nz,envolvente_vuelve		;4d3d
	ld (ix+024h),000h		;4d40   ; +24 env_cuenta (repeticiones de la envolvente)
	ld (ix+023h),000h		;4d44   ; +23 env_marca (marca de la envolvente)
	inc (ix+022h)		;4d48   ; +22 env_paso (paso de la envolvente)
	inc (ix+022h)		;4d4b   ; +22 env_paso (paso de la envolvente)
	jp L_4CD2		;4d4e
envolvente_vuelve:		; A la marca de la tabla
	ld a,(ix+023h)		;4d51   ; +23 env_marca (marca de la envolvente)
	ld (ix+022h),a		;4d54   ; +22 env_paso (paso de la envolvente)
	jp L_4CD2		;4d57
envolvente_acaba:		; +2A bit 7: acabada
	set 7,(ix+02ah)		;4d5a   ; +2A envolvente (la envolvente por tabla (0 = ninguna; bit 7 acabada))
	ret			;4d5e
L_4D5F:
	res 7,(ix+02ah)		;4d5f   ; +2A envolvente (la envolvente por tabla (0 = ninguna; bit 7 acabada))
relajacion:		; Al soltar: el portamento si toca (+3A bit 1), la onda de +3F, y el volumen baja +28 (nibble bajo) cada +28 (nibble alto) cuadros
	bit 1,(ix+03ah)		;4d63   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp z,L_4D6E		;4d67
	set 0,(ix+03ah)		;4d6a   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
L_4D6E:
	bit 4,(ix+03bh)		;4d6e   ; la onda al soltar
	jp z,L_4D86		;4d72
	bit 7,(ix+03bh)		;4d75   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	jp nz,L_4D86		;4d79
	set 7,(ix+03bh)		;4d7c   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	ld a,(ix+03fh)		;4d80   ; +3F onda_suelta (onda al soltar)
	call pon_onda		;4d83
L_4D86:
	ld a,(ix+028h)		;4d86   ; sin ritmo...
	and 0f0h		;4d89
	jp nz,L_4D97		;4d8b
	ld a,(ix+028h)		;4d8e   ; ...el volumen fijo
	and 00fh		;4d91
	ld (ix+00eh),a		;4d93   ; +0E volumen (el volumen que va a los chips)
	ret			;4d96
L_4D97:
	dec (ix+027h)		;4d97   ; la espera
	ret nz			;4d9a
	ld a,(ix+028h)		;4d9b   ; el ritmo: nibble alto
	and 0f0h		;4d9e
	rrca			;4da0
	rrca			;4da1
	rrca			;4da2
	rrca			;4da3
	ld (ix+027h),a		;4da4   ; +27 relaja_espera (cuadros de la relajacion)
	ld a,(ix+028h)		;4da7   ; lo que baja: nibble bajo
	and 00fh		;4daa
	ld b,a			;4dac
	ld a,(ix+00eh)		;4dad   ; volumen - eso
	sub b			;4db0
	jp L_4D0E		;4db1
onda_mueve:		; El canal 5 cambia de onda poco a poco: cada 0x428A cuadros mezcla un paso mas (0x4287, hasta 16) la onda de 0x4263 hacia la de destino (0x4283/0x4285)
	ld a,(0428bh)		;4db4   ; parado?
	bit 1,a		;4db7
	ret nz			;4db9
	ld a,(04289h)		;4dba   ; la espera
	dec a			;4dbd
	ld (04289h),a		;4dbe   ; 0x4289 onda_espera = A (cuadros que quedan del paso)
	ret nz			;4dc1
	ld a,(0428ah)		;4dc2   ; otra vez
	ld (04289h),a		;4dc5   ; 0x4289 onda_espera = A (cuadros que quedan del paso)
	set 7,(ix+02bh)		;4dc8   ; hay que escribir la onda
	ld a,(04288h)		;4dcc   ; sin pasos: fin
	or a			;4dcf
	jp z,L_4E97		;4dd0
	cp 00fh		;4dd3   ; 15 pasos: otra cosa
	jp z,L_4EAF		;4dd5
	ld a,(04287h)		;4dd8   ; el paso
	inc a			;4ddb
	ld (04287h),a		;4ddc   ; 0x4287 onda_paso = A (paso del cambio de onda (hasta 16))
	cp 010h		;4ddf   ; 16: acabo
	jp z,onda_vuelve		;4de1
	ld a,(0428bh)		;4de4   ; ida y vuelta?
	bit 2,a		;4de7
	jp z,L_4DF7		;4de9
	bit 5,a		;4dec
	jp z,L_4DF7		;4dee
	ld hl,04283h		;4df1   ; hacia la onda de 0x4283
	jp onda_mezcla		;4df4
L_4DF7:
	ld hl,04285h		;4df7   ; hacia la de 0x4285
	jp onda_mezcla		;4dfa
onda_vuelve:		; Al acabar: si es de ida y vuelta, cambia de sentido; si no, se para
	ld a,(0428bh)		;4dfd   ; ida y vuelta?
	bit 2,a		;4e00
	jp z,L_4EAF		;4e02
	ld a,(04288h)		;4e05   ; el paso al final
	ld (04287h),a		;4e08   ; 0x4287 onda_paso = A (paso del cambio de onda (hasta 16))
	ld a,(0428bh)		;4e0b   ; que sentido
	bit 5,a		;4e0e
	jp z,L_4E21		;4e10
	call L_4E9F		;4e13   ; la de origen
	ld hl,04285h		;4e16   ; hacia la de destino
	res 5,a		;4e19
	ld (0428bh),a		;4e1b   ; el otro sentido
	jp onda_mezcla		;4e1e
L_4E21:
	call L_4EB7		;4e21
	ld hl,04283h		;4e24   ; HL apunta a 0x4283 onda_origen (puntero a la onda de origen)
	set 5,a		;4e27
	ld (0428bh),a		;4e29   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
onda_mezcla:		; Los 32 bytes de la onda de 0x4263 hacia la de destino (DE): cada uno se acerca la diferencia escalada por el paso
	push ix		;4e2c
	ld ix,04263h		;4e2e   ; la onda de trabajo
	ld e,(hl)			;4e32   ; la de destino
	inc hl			;4e33
	ld d,(hl)			;4e34
	ld hl,04263h		;4e35   ; HL apunta a 0x4263 onda_trabajo (la onda que cambia poco a poco (canal 5))
	ld b,020h		;4e38   ; 32 bytes
L_4E3A:
	ld a,(hl)			;4e3a   ; el de ahora, sin signo
	add a,080h		;4e3b
	ld c,a			;4e3d
	ld a,(de)			;4e3e   ; el de destino, sin signo
	add a,080h		;4e3f
	cp c			;4e41   ; iguales: nada
	jp z,L_4E83		;4e42
	ld (ix+000h),c		;4e45   ; +00 en_marcha (0 = canal libre)
	jp c,L_4E66		;4e48   ; menor: baja
	sub c			;4e4b   ; la diferencia
	call L_4E8C		;4e4c
	push bc			;4e4f
	ld c,a			;4e50
	ld a,(04288h)		;4e51   ; A = 0x4288 onda_pasos (pasos del cambio)
	ld b,a			;4e54
	ld a,c			;4e55
L_4E56:
	add a,a			;4e56
	djnz L_4E56		;4e57
	pop bc			;4e59
	add a,(ix+000h)		;4e5a   ; +00 en_marcha (0 = canal libre)
	ld c,080h		;4e5d
	sub c			;4e5f
	ld (ix+000h),a		;4e60   ; +00 en_marcha (0 = canal libre)
	jp L_4E83		;4e63
L_4E66:
	sub c			;4e66   ; la diferencia en negativo
	ld c,a			;4e67
	xor a			;4e68
	sub c			;4e69
	call L_4E8C		;4e6a   ; escalada
	push bc			;4e6d
	ld c,a			;4e6e
	ld a,(04288h)		;4e6f   ; los pasos
	ld b,a			;4e72
	ld a,c			;4e73
L_4E74:
	add a,a			;4e74
	djnz L_4E74		;4e75
	pop bc			;4e77
	ld c,a			;4e78
	ld a,(ix+000h)		;4e79   ; +00 en_marcha (0 = canal libre)
	sub c			;4e7c
	ld c,080h		;4e7d
	sub c			;4e7f
	ld (ix+000h),a		;4e80   ; +00 en_marcha (0 = canal libre)
L_4E83:
	inc hl			;4e83   ; el siguiente byte
	inc de			;4e84
	inc ix		;4e85
	djnz L_4E3A		;4e87   ; 32
	pop ix		;4e89
	ret			;4e8b
L_4E8C:
	and 0f0h		;4e8c   ; nibble alto
	rrca			;4e8e
	rrca			;4e8f
	rrca			;4e90
	rrca			;4e91
	or a			;4e92   ; 0: vale 1
	ret nz			;4e93
	ld a,001h		;4e94
	ret			;4e96
L_4E97:
	ld a,(0428bh)		;4e97   ; A = 0x428B onda_modo (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	set 1,a		;4e9a
	ld (0428bh),a		;4e9c   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
L_4E9F:
	ld hl,04283h		;4e9f   ; la onda de origen
	ld e,(hl)			;4ea2
	inc hl			;4ea3
	ld d,(hl)			;4ea4
	ex de,hl			;4ea5
	ld de,04263h		;4ea6   ; a la de trabajo
	ld bc,00020h		;4ea9   ; 32 bytes
	ldir		;4eac
	ret			;4eae
L_4EAF:
	ld a,(0428bh)		;4eaf   ; A = 0x428B onda_modo (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	set 1,a		;4eb2
	ld (0428bh),a		;4eb4   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
L_4EB7:
	ld hl,04285h		;4eb7   ; la de destino
	ld e,(hl)			;4eba
	inc hl			;4ebb
	ld d,(hl)			;4ebc
	ex de,hl			;4ebd
	ld de,04263h		;4ebe   ; a la de trabajo
	ld bc,00020h		;4ec1
	ldir		;4ec4
	ret			;4ec6
L_4EC7:
	ld hl,04241h		;4ec7   ; la cuenta del paso
	inc (hl)			;4eca   ; un cuadro mas
	ld a,(hl)			;4ecb
	cp 025h		;4ecc   ; 0x25 cuadros por paso
	ret nz			;4ece
	ld (hl),000h		;4ecf   ; otra vez 0
	inc hl			;4ed1
	inc (hl)			;4ed2   ; un paso mas
	ld a,(hl)			;4ed3
	cp 00fh		;4ed4   ; 15 pasos: acabado
	ret nz			;4ed6
	ld a,(04240h)		;4ed7   ; que fundido
	bit 7,a		;4eda   ; el de 0xF7
	jp nz,fundido_acaba_7		;4edc
	bit 6,a		;4edf   ; el de 0xF6
	jp nz,fundido_acaba_6		;4ee1
	bit 4,a		;4ee4   ; el de 0xF4
	jp nz,fundido_acaba_4		;4ee6
	ld ix,04080h		;4ee9   ; el de 0xF5: para los canales 3 y 4...
	call L_4F77		;4eed
	ld ix,040c0h		;4ef0   ; ...
	call L_4F77		;4ef4
fundido_acaba_4:		; Al acabar el fundido 0xF4: paran los canales 1 y 7
	ld ix,04000h		;4ef7
	call L_4F77		;4efb
	ld ix,04180h		;4efe
	call L_4F77		;4f02
fundido_acaba_6:		; Al acabar: paran los canales 1, 2, 5, 6 y 8
	ld ix,04000h		;4f05   ; canal 1
	call L_4F77		;4f09
	ld ix,04040h		;4f0c   ; canal 2
	call L_4F77		;4f10
	ld ix,04100h		;4f13   ; canal 5
	call L_4F77		;4f17
	ld ix,04140h		;4f1a   ; canal 6
	call L_4F77		;4f1e
	ld ix,041c0h		;4f21   ; canal 8
	call L_4F77		;4f25
	call quita_fundidos		;4f28   ; sin fundido
	ret			;4f2b
fundido_acaba_7:		; Al acabar el fundido 0xF7: paran los canales 3 y 4
	ld ix,04080h		;4f2c   ; canal 3
	call L_4F77		;4f30
	ld ix,040c0h		;4f33   ; canal 4
	call L_4F77		;4f37
	call quita_fundidos		;4f3a
	ret			;4f3d
L_4F3E:
	ld hl,04240h		;4f3e   ; el fundido
	bit 5,(hl)		;4f41   ; el de 0xF5: todos
	jp nz,L_4F62		;4f43
	ld a,(04244h)		;4f46   ; el canal
	bit 7,(hl)		;4f49   ; el de 0xF7: canales 3 y 4
	jp nz,L_4F59		;4f4b
	bit 6,(hl)		;4f4e   ; el de 0xF6
	jp nz,L_4F5F		;4f50
	and 0f3h		;4f53   ; el de 0xF4: canales que no son 3 ni 4
	ret z			;4f55
	jp L_4F62		;4f56
L_4F59:
	and 00ch		;4f59
	ret z			;4f5b
	jp L_4F62		;4f5c
L_4F5F:
	and 0b3h		;4f5f
	ret z			;4f61
L_4F62:
	bit 2,(ix+00fh)		;4f62   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	jp nz,L_4F74		;4f66
	ld a,(04242h)		;4f69   ; A = 0x4242 fundido_paso (paso del fundido (hasta 15): lo que se resta al volumen)
	ld b,a			;4f6c
	ld a,e			;4f6d
	sub b			;4f6e
	ld e,000h		;4f6f
	ret m			;4f71
	ld e,a			;4f72
	ret			;4f73
L_4F74:
	ld e,000h		;4f74
	ret			;4f76
L_4F77:
	ld a,(04244h)		;4f77   ; A = 0x4244 canal_bit (el bit del canal que se procesa (1, 2, 4... 0x80))
	cp 040h		;4f7a
	jp nz,L_4F84		;4f7c
	ld a,001h		;4f7f
	ld (0dd18h),a		;4f81   ; 0xDD18 musica_sonando = A (la musica que suena (para volver a ella))
L_4F84:
	xor a			;4f84
	ld (ix+000h),a		;4f85   ; +00 en_marcha (0 = canal libre)
	ld (ix+001h),a		;4f88   ; +01 prioridad (la prioridad del sonido que suena)
	ld (ix+005h),a		;4f8b   ; +05 repeticiones (veces hechas de la repeticion 0xFB)
	ld (ix+006h),a		;4f8e   ; +06 saltos (veces hechas del salto 0xFC)
L_4F91:
	ld (ix+00ch),a		;4f91   ; +0C periodo (el periodo que va a los chips)
	ld (ix+00dh),a		;4f94
	ld (ix+00eh),a		;4f97   ; +0E volumen (el volumen que va a los chips)
	ld (ix+00fh),a		;4f9a   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	ld (ix+010h),a		;4f9d   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ld (ix+02bh),a		;4fa0   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld a,(04244h)		;4fa3   ; A = 0x4244 canal_bit (el bit del canal que se procesa (1, 2, 4... 0x80))
	cp 008h		;4fa6
	ret nc			;4fa8
	cp 004h		;4fa9
	ld hl,04247h		;4fab   ; HL apunta a 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	jp nz,L_4FC0		;4fae
	res 0,(hl)		;4fb1
	res 1,(hl)		;4fb3
	bit 3,(hl)		;4fb5
	ret z			;4fb7
	bit 2,(hl)		;4fb8
	ret z			;4fba
	set 2,(hl)		;4fbb
	res 3,(hl)		;4fbd
	ret			;4fbf
L_4FC0:
	res 2,(hl)		;4fc0
	res 3,(hl)		;4fc2
	ret			;4fc4
orden:		; Una orden (A = 0xD0-0xFE, DE = sus datos): salta a su rutina de la tabla 0x4FD6
	sub 0d0h		;4fc5   ; 0-0x2E
	ld hl,L_4FD6		;4fc7   ; la tabla
	add a,a			;4fca
	add a,l			;4fcb
	ld l,a			;4fcc
	jp nc,L_4FD1		;4fcd
	inc h			;4fd0
L_4FD1:
	ld a,(hl)			;4fd1   ; la rutina
	inc hl			;4fd2
	ld h,(hl)			;4fd3
	ld l,a			;4fd4
	jp (hl)			;4fd5   ; a ella
L_4FD6:
	inc (hl)			;4fd6
	ld d,b			;4fd7
	inc (hl)			;4fd8
	ld d,b			;4fd9
	inc (hl)			;4fda
	ld d,b			;4fdb
	inc (hl)			;4fdc
	ld d,b			;4fdd
	inc (hl)			;4fde
	ld d,b			;4fdf
	inc (hl)			;4fe0
	ld d,b			;4fe1
	dec sp			;4fe2
	ld d,b			;4fe3
	ld c,l			;4fe4
	ld d,b			;4fe5
	ld d,h			;4fe6
	ld d,b			;4fe7
	ld e,c			;4fe8
	ld d,b			;4fe9
	ld l,(hl)			;4fea
	ld d,b			;4feb
	add a,e			;4fec
	ld d,b			;4fed
	adc a,c			;4fee
	ld d,b			;4fef
	adc a,(hl)			;4ff0
	ld d,b			;4ff1
	sub e			;4ff2
	ld d,b			;4ff3
	cp b			;4ff4
	ld d,b			;4ff5
	cp l			;4ff6
	ld d,b			;4ff7
	jp nc,0bd50h		;4ff8
	ld d,b			;4ffb
	jp nc,0f150h		;4ffc
	ld d,b			;4fff
	dec de			;5000
	ld d,c			;5001
	dec hl			;5002
	ld d,c			;5003
	scf			;5004
	ld d,c			;5005
	ld c,b			;5006
	ld d,c			;5007
	ld d,(hl)			;5008
	ld d,c			;5009
	ld h,b			;500a
	ld d,c			;500b
	ld l,b			;500c
	ld d,c			;500d
	xor a			;500e
	ld d,c			;500f
	cp b			;5010
	ld d,c			;5011
	rst 0			;5012
	ld d,c			;5013
	pop de			;5014
	ld d,c			;5015
	sub 051h		;5016
	ld c,052h		;5018
	ld d,a			;501a
	ld d,d			;501b
	ld l,h			;501c
	ld d,d			;501d
	add a,c			;501e
	ld d,d			;501f
	sbc a,d			;5020
	ld d,d			;5021
	and c			;5022
	ld d,d			;5023
	and (hl)			;5024
	ld d,d			;5025
	xor a			;5026
	ld d,d			;5027
	call 0d752h		;5028
	ld d,d			;502b
	sbc a,052h		;502c
	rst 30h			;502e
	ld d,d			;502f
	inc d			;5030
	ld d,e			;5031
	rla			;5032
	ld d,e			;5033

; ----------------------------------------------------------------------
; =====  Las ordenes de los datos de musica (0xD0-0xFE)  =====
; ----------------------------------------------------------------------
orden_octava:		; 0xD0-0xD5: la octava (+17) = el nibble bajo del byte
	ld a,(de)			;5034   ; el byte de la orden
	and 00fh		;5035
	ld (ix+017h),a		;5037   ; la octava
	ret			;503a
orden_desliza:		; 0xD6: deslizamiento hacia abajo (+3A = 0x20): paso (+37) y cuadros (+38/+39) en los dos bytes siguientes
	ld (ix+03ah),020h		;503b   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
desliza_datos:		; Lee el paso y los cuadros del deslizamiento
	inc de			;503f
	ld a,(de)			;5040   ; el paso
	ld (ix+037h),a		;5041   ; +37 desliza_paso (paso del deslizamiento o portamento)
	inc de			;5044
	ld a,(de)			;5045   ; los cuadros
	ld (ix+038h),a		;5046   ; +38 desliza_cuenta (cuadros que quedan de deslizamiento)
	ld (ix+039h),a		;5049   ; y su copia
	ret			;504c
orden_desliza_arriba:		; 0xD7: deslizamiento hacia arriba (+3A = 0xA0)
	ld (ix+03ah),0a0h		;504d   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp desliza_datos		;5051
orden_sin_desliza:		; 0xD8: sin deslizamiento
	xor a			;5054
	ld (ix+03ah),a		;5055   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	ret			;5058
orden_desliza_b:		; 0xD9: deslizamiento con otro modo (0x38, o 0xBC si el siguiente byte es 0xD7)
	inc de			;5059
	ld a,(de)			;505a   ; el siguiente
	cp 0d7h		;505b   ; 0xD7: hacia arriba
	jp z,L_5067		;505d
	ld (ix+03ah),038h		;5060   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp desliza_datos		;5064
L_5067:
	ld (ix+03ah),0bch		;5067   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	jp desliza_datos		;506b
orden_portamento:		; 0xDA: portamento (+3A = 2) hacia abajo, o arriba si el siguiente byte no es 0xD6; paso en el otro byte
	ld (ix+03ah),002h		;506e   ; +3A desliza (bits del deslizamiento y portamento (5 en marcha, 6 acabado, 7 hacia arriba, 0 portamento))
	inc de			;5072
	ld a,(de)			;5073   ; el sentido
	cp 0d6h		;5074
	jp z,L_507D		;5076
	set 7,(ix+03ah)		;5079   ; hacia arriba
L_507D:
	inc de			;507d
	ld a,(de)			;507e   ; el paso
	ld (ix+037h),a		;507f   ; +37 desliza_paso (paso del deslizamiento o portamento)
	ret			;5082
orden_volumen_min:		; 0xDB: el volumen minimo (+21) = el byte siguiente
	inc de			;5083
	ld a,(de)			;5084   ; el volumen minimo
	ld (ix+021h),a		;5085   ; +21 volumen_minimo (el volumen no baja de aqui)
	ret			;5088
orden_sin_minimo:		; 0xDC: volumen minimo 0
	xor a			;5089
	ld (ix+021h),a		;508a   ; +21 volumen_minimo (el volumen no baja de aqui)
	ret			;508d
orden_solo_periodo:		; 0xDD: las notas directas llevan solo el periodo bajo (+10 bit 6)
	set 6,(ix+010h)		;508e   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ret			;5092
orden_envolvente:		; 0xDE: envolvente por tabla (+2A) y atenuacion (+16, nibble alto); luego escala y relajacion
	inc de			;5093
	ld a,(de)			;5094   ; la envolvente
	ld (ix+02ah),a		;5095   ; +2A envolvente (la envolvente por tabla (0 = ninguna; bit 7 acabada))
	inc de			;5098
	ld a,(de)			;5099   ; la atenuacion: nibble alto
	and 0f0h		;509a
	rrca			;509c
	rrca			;509d
	rrca			;509e
	rrca			;509f
	ld (ix+016h),a		;50a0   ; +16 atenuacion (lo que se le quita al volumen)
escala_y_relajacion:		; Escala de la nota (+26, nibble bajo) y relajacion (+28; su ritmo, nibble alto, en +27)
	ld a,(de)			;50a3   ; la escala
	and 00fh		;50a4
	ld (ix+026h),a		;50a6   ; +26 escala (escala de la duracion (punto de soltar))
	inc de			;50a9
	ld a,(de)			;50aa   ; la relajacion
	ld (ix+028h),a		;50ab   ; +28 relajacion (ritmo (nibble alto) y bajada (bajo) al soltar)
	and 0f0h		;50ae
	rrca			;50b0
	rrca			;50b1
	rrca			;50b2
	rrca			;50b3
	ld (ix+027h),a		;50b4   ; su ritmo
	ret			;50b7
orden_periodo_volumen:		; 0xDF: las notas directas llevan periodo alto y volumen (+10 bit 5)
	set 5,(ix+010h)		;50b8   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ret			;50bc
orden_directas:		; 0xE0/0xE2: notas directas: que llevan (+0F bits 0-1) y la espera fija (+14)
	res 7,(ix+010h)		;50bd   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ld a,(de)			;50c1   ; bits 0-1
	and 003h		;50c2
	ld (ix+00fh),a		;50c4   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	ld b,a			;50c7
	inc de			;50c8
	ld a,(de)			;50c9   ; la espera fija
	ld (ix+014h),a		;50ca   ; +14 espera_fija (la espera de las notas directas y del arpegio)
	ld a,b			;50cd
	or a			;50ce
	ret nz			;50cf   ; si lleva algo, sigue
	dec de			;50d0
	ret			;50d1
orden_directas_ruido:		; 0xE1/0xE3: como 0xE0 y ademas el ruido del PSG en el canal (0x4247)
	ld a,(04244h)		;50d2   ; que canal
	cp 004h		;50d5   ; el C del PSG?
	ld a,(04247h)		;50d7   ; A = 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	jp nz,L_50E7		;50da
	set 0,a		;50dd   ; el ruido en el canal C
	res 1,a		;50df
	ld (04247h),a		;50e1   ; 0x4247 psg_cambios = A (bits de ruido y envolvente del PSG por escribir)
	jp orden_directas		;50e4
L_50E7:
	set 2,a		;50e7   ; en el B
	res 3,a		;50e9
	ld (04247h),a		;50eb   ; 0x4247 psg_cambios = A (bits de ruido y envolvente del PSG por escribir)
	jp orden_directas		;50ee
orden_ruido:		; 0xE4: el periodo del ruido del PSG (5 bits)
	inc de			;50f1
	ld a,(de)			;50f2   ; 5 bits
	and 01fh		;50f3
	ld b,a			;50f5
	ld a,(04244h)		;50f6   ; que canal
	cp 004h		;50f9
	ld a,b			;50fb
	jp nz,L_510D		;50fc
	ld (04245h),a		;50ff   ; el del canal C
	ld a,(04247h)		;5102   ; A = 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	set 0,a		;5105
	res 1,a		;5107
	ld (04247h),a		;5109   ; 0x4247 psg_cambios = A (bits de ruido y envolvente del PSG por escribir)
	ret			;510c
L_510D:
	ld (04246h),a		;510d   ; el del B
	ld a,(04247h)		;5110   ; A = 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	set 2,a		;5113
	res 3,a		;5115
	ld (04247h),a		;5117   ; 0x4247 psg_cambios = A (bits de ruido y envolvente del PSG por escribir)
	ret			;511a
orden_envolvente_psg:		; 0xE5: la envolvente del PSG (forma, periodo bajo y alto) en el canal
	inc de			;511b
	res 3,(ix+00fh)		;511c   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	ld a,(de)			;5120   ; la forma
	ld (04248h),a		;5121   ; 0x4248 env_forma = A (forma de la envolvente del PSG)
	ld hl,04247h		;5124   ; HL apunta a 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	ld a,(hl)			;5127
	set 5,a		;5128
	ld (hl),a			;512a
orden_env_periodo:		; 0xE6: solo el periodo bajo y alto de la envolvente del PSG
	inc de			;512b
	ld a,(de)			;512c   ; periodo bajo
	ld (0424ah),a		;512d   ; 0x424A env_bajo = A (periodo bajo de la envolvente)
	ld hl,04247h		;5130   ; HL apunta a 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	ld a,(hl)			;5133
	set 6,a		;5134
	ld (hl),a			;5136
orden_env_alto:		; 0xE7: solo el periodo alto
	inc de			;5137
	ld a,(de)			;5138   ; periodo alto
	ld (04249h),a		;5139   ; 0x4249 env_alto = A (periodo alto de la envolvente)
	ld hl,04247h		;513c   ; HL apunta a 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	ld a,(hl)			;513f
	set 7,a		;5140
	ld (hl),a			;5142
	set 2,(ix+00fh)		;5143   ; el canal con la envolvente
	ret			;5147
orden_sin_env:		; 0xE8: sin envolvente ni ruido
	ld hl,04247h		;5148   ; HL apunta a 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	xor a			;514b
	ld (hl),a			;514c
	ld a,(ix+00fh)		;514d   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	and 0f3h		;5150
	ld (ix+00fh),a		;5152   ; +0F salida (bits 0-1 que lleva la nota directa, bit 1 con tono, bit 2 envolvente del PSG)
	ret			;5155
orden_tempo:		; 0xE9: el tempo del canal (+15)
	inc de			;5156
	ld a,(de)			;5157   ; el tempo
	ld (ix+015h),a		;5158   ; +15 tempo (cuadros por unidad de duracion)
	xor a			;515b
	ld (ix+01fh),a		;515c   ; +1F espera_alta (parte alta de la espera)
	ret			;515f
orden_atenua:		; 0xEA: la atenuacion del canal (+16)
	inc de			;5160
	ld a,(de)			;5161
	and 00fh		;5162
	ld (ix+016h),a		;5164   ; +16 atenuacion (lo que se le quita al volumen)
	ret			;5167
orden_envolvente_propia:		; 0xEB: la envolvente propia: ataque (nibble alto; 8 o mas con subida), caida (nibble bajo), sostenido; y escala/relajacion
	inc de			;5168
	ld (ix+02ah),000h		;5169   ; sin envolvente por tabla
	ld a,(ix+02bh)		;516d   ; la propia en marcha (+2B bit 0)
	and 080h		;5170
	or 001h		;5172
	ld (ix+02bh),a		;5174   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld a,(de)			;5177   ; el ataque
	and 0f0h		;5178
	rrca			;517a
	rrca			;517b
	rrca			;517c
	rrca			;517d
	cp 008h		;517e   ; 8 o mas: con subida
	jp c,L_518D		;5180
	set 1,(ix+02bh)		;5183   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	set 5,(ix+02bh)		;5187   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	res 3,a		;518b
L_518D:
	ld (ix+02ch),a		;518d   ; +2C env_caida (cuadros de caida)
	ld a,(de)			;5190   ; la caida
	and 00fh		;5191
	cp 008h		;5193   ; 8 o mas: bajada lenta
	jp c,L_519E		;5195
	set 4,(ix+02bh)		;5198   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	res 3,a		;519c
L_519E:
	ld (ix+022h),a		;519e   ; +22 env_paso (paso de la envolvente)
	inc de			;51a1
	ld a,(de)			;51a2   ; el sostenido
	and 0f0h		;51a3
	rrca			;51a5
	rrca			;51a6
	rrca			;51a7
	rrca			;51a8
	ld (ix+023h),a		;51a9   ; +23 env_marca (marca de la envolvente)
	jp escala_y_relajacion		;51ac
orden_sin_propia:		; 0xEC: sin envolvente propia
	ld a,(ix+02bh)		;51af   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	and 0c0h		;51b2
	ld (ix+02bh),a		;51b4   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ret			;51b7
orden_ataque:		; 0xED: el ritmo del ataque (+2E, +2D)
	inc de			;51b8
	ld a,(de)			;51b9   ; el byte
	ld (ix+02eh),a		;51ba   ; +2E ataque (ritmo del ataque)
	and 0f0h		;51bd   ; su nibble alto: la espera
	rrca			;51bf
	rrca			;51c0
	rrca			;51c1
	rrca			;51c2
	ld (ix+02dh),a		;51c3   ; +2D ataque_espera (cuadros del paso de ataque)
	ret			;51c6
orden_desafina:		; 0xEE: desafinado (+36) en marcha
	inc de			;51c7
	ld a,(de)			;51c8   ; cuanto
	ld (ix+036h),a		;51c9   ; +36 desafinado (cuanto se desafina (bit 7 hacia abajo))
	set 1,(ix+010h)		;51cc   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ret			;51d0
orden_sin_desafinar:		; 0xEF: sin desafinar
	res 1,(ix+010h)		;51d1   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ret			;51d5
orden_vibrato:		; 0xF0: vibrato: la tabla (+31, 0 = ninguno), la espera inicial (nibble alto: 0, 1 tempo, o n * volumen + tempo) y la amplitud (nibble bajo, +33)
	inc de			;51d6
	ld a,(de)			;51d7   ; la tabla
	ld (ix+031h),a		;51d8   ; +31 vibrato (la tabla de vibrato (bit 7 en marcha))
	or a			;51db
	ret z			;51dc   ; 0: sin vibrato
	set 7,(ix+031h)		;51dd   ; en marcha
	inc de			;51e1
	ld a,(de)			;51e2   ; la espera: nibble alto
	srl a		;51e3
	srl a		;51e5
	srl a		;51e7
	srl a		;51e9
	or a			;51eb
	jp z,L_51FE		;51ec
	dec a			;51ef
	jp z,L_5208		;51f0
	ld c,a			;51f3
	ld a,(ix+00eh)		;51f4   ; +0E volumen (el volumen que va a los chips)
L_51F7:
	add a,(ix+015h)		;51f7   ; +15 tempo (cuadros por unidad de duracion)
	dec c			;51fa
	jp nz,L_51F7		;51fb
L_51FE:
	ld (ix+032h),a		;51fe   ; la espera inicial
	ld a,(de)			;5201   ; la amplitud
	and 00fh		;5202
	ld (ix+033h),a		;5204   ; +33 vib_amplitud (la amplitud del vibrato)
	ret			;5207
L_5208:
	ld a,(ix+015h)		;5208   ; +15 tempo (cuadros por unidad de duracion)
	jp L_51FE		;520b
orden_onda_mueve:		; 0xF1: el canal 5 cambia de onda: de la onda (tabla 0x59FE) a la otra, en n pasos (nibble bajo) cada m cuadros; bit 7: ida y vuelta
	res 4,(ix+03bh)		;520e   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	ld a,001h		;5212   ; en marcha
	ld (0428bh),a		;5214   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	inc de			;5217
	ld a,(de)			;5218   ; la primera onda
	bit 7,a		;5219   ; bit 7: ida y vuelta
	jp z,L_5227		;521b
	res 7,a		;521e
	ld c,a			;5220
	ld a,005h		;5221
	ld (0428bh),a		;5223   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ld a,c			;5226
L_5227:
	call onda_puntero		;5227   ; su puntero
	ld a,(hl)			;522a
	ld (04283h),a		;522b   ; 0x4283 onda_origen = A (puntero a la onda de origen)
	inc hl			;522e
	ld a,(hl)			;522f
	ld (04284h),a		;5230   ; 0x4284 onda_origen+1 = A (puntero a la onda de origen)
	inc de			;5233
	ld a,(de)			;5234   ; la segunda onda
	call onda_puntero		;5235
	ld a,(hl)			;5238
	ld (04285h),a		;5239   ; 0x4285 onda_destino = A (puntero a la onda de destino)
	inc hl			;523c
	ld a,(hl)			;523d
	ld (04286h),a		;523e   ; 0x4286 onda_destino+1 = A (puntero a la onda de destino)
	inc de			;5241
	ld a,(de)			;5242   ; los pasos
	and 00fh		;5243
	ld (04288h),a		;5245   ; 0x4288 onda_pasos = A (pasos del cambio)
	inc de			;5248
	ld a,(de)			;5249   ; los cuadros por paso
	ld (0428ah),a		;524a   ; 0x428A onda_cuadros = A (cuadros por paso)
	ret			;524d
onda_puntero:		; HL = 0x59FE + A * 2: el puntero a la onda A
	ld hl,059feh		;524e   ; la tabla de ondas
	add a,a			;5251   ; * 2
	add a,l			;5252
	ld l,a			;5253
	ret nc			;5254
	inc h			;5255
	ret			;5256
orden_onda_modo:		; 0xF2: modo del cambio de onda (0x428B bit 3)
	inc de			;5257
	ld a,(de)			;5258   ; el byte
	or a			;5259
	ld a,(0428bh)		;525a   ; A = 0x428B onda_modo (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	jp z,L_5266		;525d
	set 3,a		;5260   ; tambien el canal 6
	ld (0428bh),a		;5262   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ret			;5265
L_5266:
	res 3,a		;5266
	ld (0428bh),a		;5268   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ret			;526b
orden_onda_ida:		; 0xF3: el cambio de onda va y vuelve (0x428B bit 6) o no
	inc de			;526c
	ld a,(de)			;526d   ; el byte
	or a			;526e
	ld a,(0428bh)		;526f   ; A = 0x428B onda_modo (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	jp z,L_527B		;5272
	set 6,a		;5275   ; una vez
	ld (0428bh),a		;5277   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ret			;527a
L_527B:
	res 6,a		;527b
	ld (0428bh),a		;527d   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ret			;5280
orden_ondas:		; 0xF4: ondas del canal 5 por momentos: al empezar la nota (+3C), en el ataque (+3D), al acabar (+3E) y al soltar (+3F)
	set 4,(ix+03bh)		;5281   ; ondas por momentos
	inc de			;5285
	ld a,(de)			;5286   ; al empezar
	ld (ix+03ch),a		;5287   ; +3C onda_empieza (onda al empezar la nota)
	inc de			;528a
	ld a,(de)			;528b   ; en el ataque
	ld (ix+03dh),a		;528c   ; +3D onda_ataque (onda en el ataque)
	inc de			;528f
	ld a,(de)			;5290   ; al acabar la envolvente
	ld (ix+03eh),a		;5291   ; +3E onda_acaba (onda al acabar la envolvente)
	inc de			;5294
	ld a,(de)			;5295   ; al soltar
	ld (ix+03fh),a		;5296   ; +3F onda_suelta (onda al soltar)
	ret			;5299
orden_marca:		; 0xF5: marca de vuelta (+7/+8) para la repeticion 0xFB
	ld (ix+007h),e		;529a   ; +07 marca (la marca de la repeticion (0xF5))
	ld (ix+008h),d		;529d
	ret			;52a0
orden_onda_para:		; 0xF6: el cambio de onda parado
	xor a			;52a1
	ld (0428bh),a		;52a2   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ret			;52a5
orden_normales:		; 0xF7: notas normales (+10 sin los bits 5 y 6)
	ld a,(ix+010h)		;52a6   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	and 09fh		;52a9
	ld (ix+010h),a		;52ab   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ret			;52ae
orden_onda:		; 0xF8: la onda fija del canal (+1B/+1C de la tabla 0x59FE)
	res 4,(ix+03bh)		;52af   ; +3B ondas (bit 4 ondas por momentos (5, 6, 7 ya puestas))
	inc de			;52b3
	ld a,(de)			;52b4
pon_onda:		; La onda A (tabla 0x59FE) en el canal: +1B/+1C y a escribirla (+2B bit 7)
	set 7,(ix+02bh)		;52b5   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld hl,059feh		;52b9   ; la tabla de ondas
	add a,a			;52bc   ; * 2
	add a,l			;52bd
	ld l,a			;52be
	jp nc,L_52C3		;52bf
	inc h			;52c2
L_52C3:
	ld a,(hl)			;52c3   ; el puntero a la onda
	ld (ix+01bh),a		;52c4   ; +1B onda (la onda del canal (SCC))
	inc hl			;52c7
	ld a,(hl)			;52c8
	ld (ix+01ch),a		;52c9
	ret			;52cc
orden_llama:		; 0xF9: llama a un trozo de datos (la vuelta en +9/+A)
	call salta_datos		;52cd   ; el destino
	ld (ix+009h),l		;52d0   ; la vuelta
	ld (ix+00ah),h		;52d3
	ret			;52d6
orden_vuelve:		; 0xFA: vuelve del trozo
	ld e,(ix+009h)		;52d7   ; +09 vuelta (la vuelta de la llamada 0xF9)
	ld d,(ix+00ah)		;52da
	ret			;52dd
orden_repite:		; 0xFB: repite desde la marca (0xF5) n veces (+5 cuenta)
	inc de			;52de
	ld b,(ix+005h)		;52df   ; las veces hechas...
	inc b			;52e2   ; ...+ 1
	ld a,(de)			;52e3   ; las pedidas
	cp b			;52e4
	jp z,L_52F2		;52e5
	ld (ix+005h),b		;52e8   ; otra vez...
	ld e,(ix+007h)		;52eb   ; ...desde la marca
	ld d,(ix+008h)		;52ee
	ret			;52f1
L_52F2:
	ld (ix+005h),000h		;52f2   ; ya: sigue
	ret			;52f6
orden_repite_salta:		; 0xFC: salta a la direccion n veces (+6 cuenta); despues sigue
	inc de			;52f7
	ld b,(ix+006h)		;52f8   ; las hechas + 1
	inc b			;52fb
	ld a,(de)			;52fc   ; las pedidas
	cp b			;52fd
	jp z,repite_acabo		;52fe
	ld (ix+006h),b		;5301   ; +06 saltos (veces hechas del salto 0xFC)
salta_datos:		; DE = la palabra siguiente (el nuevo sitio de los datos)
	inc de			;5304
	ld a,(de)			;5305   ; la direccion
	ld l,a			;5306
	inc de			;5307
	ld a,(de)			;5308
	ld h,a			;5309
	ex de,hl			;530a   ; DE = la nueva
	dec de			;530b   ; uno antes (la lectura suma uno)
	ret			;530c
repite_acabo:		; Ya: sigue detras de la direccion
	inc de			;530d
	inc de			;530e
	ld (ix+006h),000h		;530f   ; +06 saltos (veces hechas del salto 0xFC)
	ret			;5313
orden_salta:		; 0xFD: salta a la direccion (vuelta sin fin de la musica)
	jp salta_datos		;5314
orden_modo:		; 0xFE: modo del canal (+0B): 1 guarda las banderas (+10, +2B) y las limpia; al volver, las recupera
	inc de			;5317
	ld b,(ix+00bh)		;5318   ; el modo de antes
	ld a,(de)			;531b   ; el nuevo
	ld (ix+00bh),a		;531c   ; +0B modo (modo del canal (bit 7 arpegio, bit 1 leyendo arpegio, 0xFE))
	cp 001h		;531f
	ld a,b			;5321
	jp z,L_533C		;5322
	cp 001h		;5325
	ret nz			;5327
	ld a,(ix+010h)		;5328   ; guarda +10...
	ld (ix+01dh),a		;532b   ; +1D guarda_10 (copia de +10 (orden 0xFE))
	ld a,(ix+02bh)		;532e   ; ...y +2B
	ld (ix+01eh),a		;5331   ; +1E guarda_2b (copia de +2B (orden 0xFE))
	xor a			;5334
	ld (ix+010h),a		;5335   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ld (ix+02bh),a		;5338   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ret			;533b
L_533C:
	cp 001h		;533c
	ret z			;533e
	ld a,(ix+01dh)		;533f   ; recupera
	ld (ix+010h),a		;5342   ; +10 banderas (bit 0 arpegio, 1 desafinado, 5 y 6 tipo de nota directa)
	ld a,(ix+01eh)		;5345   ; +1E guarda_2b (copia de +2B (orden 0xFE))
	ld (ix+02bh),a		;5348   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ret			;534b

; ----------------------------------------------------------------------
; =====  Los chips: lo calculado en los canales al PSG y al SCC  =====
; ----------------------------------------------------------------------
a_los_chips:		; PSG (tonos, ruido, envolvente, mezclador) y SCC (frecuencias, volumenes, ondas, canales en marcha)
	call ruido_c		;534c   ; el ruido del canal C
	call tonos_psg		;534f   ; tonos y volumenes
	call ruido_psg		;5352   ; el ruido
	call envolvente_psg		;5355   ; la envolvente
	call mezclador		;5358   ; el mezclador
	call frecuencias_scc		;535b   ; las frecuencias del SCC
	call canales_scc		;535e   ; volumenes del SCC
	call registros_scc		;5361   ; las ondas
	jp ondas_scc		;5364
ruido_c:		; Si los canales 1 y 3 llevan ruido, el 1 lo deja
	ld a,(0400fh)		;5367   ; el canal 1 con ruido?
	bit 0,a		;536a
	ret z			;536c
	ld a,(0408fh)		;536d   ; el canal 3 con ruido?
	bit 0,a		;5370
	ret z			;5372
	ld hl,0400fh		;5373   ; el 1 lo deja
	res 1,(hl)		;5376
	res 0,(hl)		;5378
	ret			;537a
tonos_psg:		; Periodo y volumen de los canales 1-3 a los registros 0-5 y 8-10 del PSG
	ld b,000h		;537b   ; registro 0
	ld c,008h		;537d   ; registro 8
	ld hl,0400ch		;537f   ; el canal 1
	call tono_psg		;5382
	ld hl,0404ch		;5385   ; el canal 2
	call tono_psg		;5388
	ld hl,0408ch		;538b   ; el canal 3
tono_psg:		; Un canal: periodo bajo y alto a los registros B y B+1, volumen al C (si no va con envolvente ya escrita)
	ld e,(hl)			;538e   ; el periodo bajo
	ld a,b			;538f
	call psg		;5390   ; al PSG
	inc hl			;5393
	inc b			;5394
	ld e,(hl)			;5395   ; el alto
	ld a,b			;5396
	call psg		;5397
	inc hl			;539a
	ld e,(hl)			;539b   ; el volumen
	ld a,c			;539c
	inc b			;539d
	inc c			;539e
	inc hl			;539f
	bit 3,(hl)		;53a0   ; envolvente ya puesta: no
	ret nz			;53a2
	call psg		;53a3   ; al PSG
	bit 2,(hl)		;53a6   ; con envolvente...
	ret z			;53a8
	set 3,(hl)		;53a9   ; ...ya escrita
	ret			;53ab
ruido_psg:		; El periodo del ruido (registro 6) del canal que lo cambio
	ld hl,04247h		;53ac   ; HL apunta a 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	bit 0,(hl)		;53af   ; del canal C
	jp z,L_53C1		;53b1
	res 0,(hl)		;53b4
	set 1,(hl)		;53b6
	ld a,(04245h)		;53b8   ; su periodo
	ld e,a			;53bb
	ld a,006h		;53bc   ; registro 6
	jp L_53D1		;53be
L_53C1:
	bit 1,(hl)		;53c1
	ret nz			;53c3
	bit 2,(hl)		;53c4   ; del canal B
	ret z			;53c6
	res 2,(hl)		;53c7
	set 3,(hl)		;53c9
	ld a,(04246h)		;53cb   ; A = 0x4246 ruido_b (periodo del ruido del canal B)
	ld e,a			;53ce
	ld a,006h		;53cf
L_53D1:
	jp psg		;53d1
envolvente_psg:		; La envolvente del PSG: periodo (registros 11 y 12) y forma (13), lo que haya cambiado
	ld hl,04247h		;53d4   ; HL apunta a 0x4247 psg_cambios (bits de ruido y envolvente del PSG por escribir)
	bit 7,(hl)		;53d7   ; el periodo alto cambio
	ret z			;53d9
	res 7,(hl)		;53da
	ld a,(04249h)		;53dc   ; el valor
	ld e,a			;53df
	ld a,00bh		;53e0   ; registro 11
	call psg		;53e2
	bit 6,(hl)		;53e5   ; el bajo
	ret z			;53e7
	res 6,(hl)		;53e8
	ld a,(0424ah)		;53ea   ; A = 0x424A env_bajo (periodo bajo de la envolvente)
	ld e,a			;53ed
	ld a,00ch		;53ee   ; registro 12
	call psg		;53f0
	bit 5,(hl)		;53f3   ; la forma
	ret z			;53f5
	res 5,(hl)		;53f6
	ld a,(04248h)		;53f8   ; A = 0x4248 env_forma (forma de la envolvente del PSG)
	ld e,a			;53fb
	ld a,00dh		;53fc   ; registro 13
	jp psg		;53fe
mezclador:		; El mezclador (registro 7): tono y ruido de cada canal segun +0F (tablas 0x5434, 0x5438, 0x543C)
	ld hl,0400fh		;5401   ; el canal 1
	ld a,(hl)			;5404
	ld hl,05434h		;5405   ; su tabla
	call tabla_canal		;5408
	ld b,(hl)			;540b
	ld hl,0404fh		;540c   ; el canal 2
	ld a,(hl)			;540f
	ld hl,05438h		;5410
	call tabla_canal		;5413
	ld c,(hl)			;5416
	ld hl,0408fh		;5417   ; el canal 3
	ld a,(hl)			;541a
	ld hl,0543ch		;541b
	call tabla_canal		;541e
	ld a,(hl)			;5421   ; los tres juntos
	or b			;5422
	or c			;5423
pon_mezclador:		; E = A al registro 7 (y en 0x4243)
	ld e,a			;5424
	ld (04243h),a		;5425   ; 0x4243 mezclador = A (lo escrito en el registro 7 del PSG)
	ld a,007h		;5428
	jp psg		;542a
tabla_canal:		; HL + (A y 3)
	and 003h		;542d
	ld e,a			;542f
	ld d,000h		;5430
	add hl,de			;5432
	ret			;5433

; ----------------------------------------------------------------------
; DATOS bits_mezclador: Bits del mezclador para cada canal segun lleve tono,
;   ruido o nada (4 por canal)
;   0x5434..0x5440  (12 bytes)
DATA_bits_mezclador:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 5434  ............

; ======================================================================
; CODIGO 0x5440..0x5739  (761 bytes)
; ======================================================================


frecuencias_scc:		; Las frecuencias de los 5 canales del SCC: solo las que cambiaron (bits en 0x424B/0x424C)
	ld ix,0424bh		;5440   ; bits de cambios
	ld bc,04257h		;5444   ; lo escrito antes (alto)
	ld de,0424dh		;5447   ; lo escrito antes (bajo)
	ld hl,040cch		;544a   ; el canal 4
	ld a,(de)			;544d   ; el de antes
	res 0,(ix+000h)		;544e   ; +00 en_marcha (0 = canal libre)
	cp (hl)			;5452   ; igual?
	jp z,L_545C		;5453
	set 0,(ix+000h)		;5456   ; cambio
	ld a,(hl)			;545a   ; el nuevo
	ld (de),a			;545b
L_545C:
	inc de			;545c   ; el registro siguiente
	inc hl			;545d
	ld a,(de)			;545e   ; el alto
	res 1,(ix+000h)		;545f   ; sin cambio...
	cp (hl)			;5463   ; igual que lo nuevo?
	jp z,L_546D		;5464
	set 1,(ix+000h)		;5467   ; ...cambio: se escribira
	ld a,(hl)			;546b   ; el nuevo
	ld (de),a			;546c   ; apuntado
L_546D:
	inc de			;546d
	inc hl			;546e
	res 2,(ix+001h)		;546f   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(bc)			;5473
	cp (hl)			;5474
	jp z,L_547E		;5475
	set 2,(ix+001h)		;5478   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(hl)			;547c
	ld (bc),a			;547d
L_547E:
	inc bc			;547e
	ld hl,0410ch		;547f   ; el canal 5
	ld a,(de)			;5482
	res 2,(ix+000h)		;5483   ; +00 en_marcha (0 = canal libre)
	cp (hl)			;5487
	jp z,L_5491		;5488
	set 2,(ix+000h)		;548b   ; +00 en_marcha (0 = canal libre)
	ld a,(hl)			;548f
	ld (de),a			;5490
L_5491:
	inc de			;5491   ; el registro siguiente
	inc hl			;5492
	ld a,(de)			;5493   ; lo escrito antes
	res 3,(ix+000h)		;5494   ; sin cambio...
	cp (hl)			;5498   ; igual que lo nuevo?
	jp z,L_54A2		;5499
	set 3,(ix+000h)		;549c   ; ...cambio: se escribira
	ld a,(hl)			;54a0   ; el nuevo
	ld (de),a			;54a1   ; apuntado
L_54A2:
	inc de			;54a2
	inc hl			;54a3
	res 3,(ix+001h)		;54a4   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(bc)			;54a8
	cp (hl)			;54a9
	jp z,L_54B3		;54aa
	set 3,(ix+001h)		;54ad   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(hl)			;54b1
	ld (bc),a			;54b2
L_54B3:
	inc bc			;54b3
	ld hl,0414ch		;54b4   ; el canal 6
	ld a,(de)			;54b7
	res 4,(ix+000h)		;54b8   ; +00 en_marcha (0 = canal libre)
	cp (hl)			;54bc
	jp z,L_54C6		;54bd
	set 4,(ix+000h)		;54c0   ; +00 en_marcha (0 = canal libre)
	ld a,(hl)			;54c4
	ld (de),a			;54c5
L_54C6:
	inc de			;54c6   ; el registro siguiente
	inc hl			;54c7
	ld a,(de)			;54c8   ; lo escrito antes
	res 5,(ix+000h)		;54c9   ; sin cambio...
	cp (hl)			;54cd   ; igual que lo nuevo?
	jp z,L_54D7		;54ce
	set 5,(ix+000h)		;54d1   ; ...cambio: se escribira
	ld a,(hl)			;54d5   ; el nuevo
	ld (de),a			;54d6   ; apuntado
L_54D7:
	inc de			;54d7
	inc hl			;54d8
	res 4,(ix+001h)		;54d9   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(bc)			;54dd
	cp (hl)			;54de
	jp z,L_54E8		;54df
	set 4,(ix+001h)		;54e2   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(hl)			;54e6
	ld (bc),a			;54e7
L_54E8:
	inc bc			;54e8
	ld hl,0418ch		;54e9   ; el canal 7
	ld a,(de)			;54ec
	res 6,(ix+000h)		;54ed   ; +00 en_marcha (0 = canal libre)
	cp (hl)			;54f1
	jp z,L_54FB		;54f2
	set 6,(ix+000h)		;54f5   ; +00 en_marcha (0 = canal libre)
	ld a,(hl)			;54f9
	ld (de),a			;54fa
L_54FB:
	inc de			;54fb   ; el registro siguiente
	inc hl			;54fc
	ld a,(de)			;54fd   ; lo escrito antes
	res 7,(ix+000h)		;54fe   ; sin cambio...
	cp (hl)			;5502   ; igual que lo nuevo?
	jp z,L_550C		;5503
	set 7,(ix+000h)		;5506   ; ...cambio: se escribira
	ld a,(hl)			;550a   ; el nuevo
	ld (de),a			;550b   ; apuntado
L_550C:
	inc de			;550c
	inc hl			;550d
	res 5,(ix+001h)		;550e   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(bc)			;5512
	cp (hl)			;5513
	jp z,L_551D		;5514
	set 5,(ix+001h)		;5517   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(hl)			;551b
	ld (bc),a			;551c
L_551D:
	inc bc			;551d
	ld hl,041cch		;551e   ; el canal 8
	ld a,(de)			;5521
	res 0,(ix+001h)		;5522   ; +01 prioridad (la prioridad del sonido que suena)
	cp (hl)			;5526
	jp z,L_5530		;5527
	set 0,(ix+001h)		;552a   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(hl)			;552e
	ld (de),a			;552f
L_5530:
	inc de			;5530   ; el registro siguiente
	inc hl			;5531
	ld a,(de)			;5532   ; lo escrito antes
	res 1,(ix+001h)		;5533   ; sin cambio...
	cp (hl)			;5537   ; igual que lo nuevo?
	jp z,L_5541		;5538
	set 1,(ix+001h)		;553b   ; ...cambio: se escribira
	ld a,(hl)			;553f   ; el nuevo
	ld (de),a			;5540   ; apuntado
L_5541:
	inc de			;5541
	inc hl			;5542
	res 6,(ix+001h)		;5543   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(bc)			;5547
	cp (hl)			;5548
	jp z,L_5552		;5549
	set 6,(ix+001h)		;554c   ; +01 prioridad (la prioridad del sonido que suena)
	ld a,(hl)			;5550
	ld (bc),a			;5551
L_5552:
	inc bc			;5552
	ret			;5553
canales_scc:		; Los canales del SCC con volumen (+0F distinto de 0) al registro de canales en marcha (0x425C); 0x424C bit 7 si cambio
	ld e,000h		;5554   ; ninguno
	ld hl,040cfh		;5556   ; el canal 4
	ld c,001h		;5559   ; su bit
	ld a,(hl)			;555b
	or a			;555c
	jp z,L_5561		;555d
	ld a,c			;5560
L_5561:
	or e			;5561
	ld e,a			;5562
	ld hl,0410fh		;5563   ; el canal 5
	sla c		;5566   ; el bit siguiente
	ld a,(hl)			;5568
	or a			;5569
	jp z,L_556E		;556a
	ld a,c			;556d
L_556E:
	or e			;556e
	ld e,a			;556f
	ld hl,0414fh		;5570   ; el canal 6
	sla c		;5573
	ld a,(hl)			;5575
	or a			;5576
	jp z,L_557B		;5577
	ld a,c			;557a
L_557B:
	or e			;557b
	ld e,a			;557c
	ld hl,0418fh		;557d   ; el canal 7
	sla c		;5580
	ld a,(hl)			;5582
	or a			;5583
	jp z,L_5588		;5584
	ld a,c			;5587
L_5588:
	or e			;5588
	ld e,a			;5589
	ld hl,041cfh		;558a   ; el canal 8
	sla c		;558d
	ld a,(hl)			;558f
	or a			;5590
	jp z,L_5595		;5591
	ld a,c			;5594
L_5595:
	or e			;5595
	ld e,a			;5596
	ld hl,0425ch		;5597   ; lo escrito antes
	ld a,(hl)			;559a
	cp e			;559b   ; igual: nada
	jp z,L_55A6		;559c
	ld (hl),e			;559f   ; cambio
	ld hl,0424ch		;55a0
	set 7,(hl)		;55a3
	ret			;55a5
L_55A6:
	ld hl,0424ch		;55a6
	res 7,(hl)		;55a9
	ret			;55ab
registros_scc:		; Escribe en el SCC+ los 16 registros que cambiaron (frecuencias, volumenes y canales: 0xB8A0-0xB8AF), con los bits de 0x424B/0x424C
	ld ix,0424bh		;55ac   ; los bits de cambios
	ld hl,0424dh		;55b0   ; los valores
	ld de,0b8a0h		;55b3   ; los registros del SCC+ (0xB8A0)
	bit 0,(ix+000h)		;55b6   ; el registro 0
	call nz,registro_scc		;55ba
	inc hl			;55bd   ; el siguiente
	inc de			;55be
	bit 1,(ix+000h)		;55bf   ; +00 en_marcha (0 = canal libre)
	call nz,registro_scc		;55c3
	inc hl			;55c6
	inc de			;55c7
	bit 2,(ix+000h)		;55c8   ; +00 en_marcha (0 = canal libre)
	call nz,registro_scc		;55cc
	inc hl			;55cf
	inc de			;55d0
	bit 3,(ix+000h)		;55d1   ; +00 en_marcha (0 = canal libre)
	call nz,registro_scc		;55d5
	inc hl			;55d8
	inc de			;55d9
	bit 4,(ix+000h)		;55da   ; +00 en_marcha (0 = canal libre)
	call nz,registro_scc		;55de
	inc hl			;55e1
	inc de			;55e2
	bit 5,(ix+000h)		;55e3   ; +00 en_marcha (0 = canal libre)
	call nz,registro_scc		;55e7
	inc hl			;55ea
	inc de			;55eb
	bit 6,(ix+000h)		;55ec   ; +00 en_marcha (0 = canal libre)
	call nz,registro_scc		;55f0
	inc hl			;55f3
	inc de			;55f4
	bit 7,(ix+000h)		;55f5   ; +00 en_marcha (0 = canal libre)
	call nz,registro_scc		;55f9
	inc hl			;55fc
	inc de			;55fd
	bit 0,(ix+001h)		;55fe   ; +01 prioridad (la prioridad del sonido que suena)
	call nz,registro_scc		;5602
	inc hl			;5605
	inc de			;5606
	bit 1,(ix+001h)		;5607   ; +01 prioridad (la prioridad del sonido que suena)
	call nz,registro_scc		;560b
	inc hl			;560e
	inc de			;560f
	bit 2,(ix+001h)		;5610   ; +01 prioridad (la prioridad del sonido que suena)
	call nz,registro_scc		;5614
	inc hl			;5617
	inc de			;5618
	bit 3,(ix+001h)		;5619   ; +01 prioridad (la prioridad del sonido que suena)
	call nz,registro_scc		;561d
	inc hl			;5620
	inc de			;5621
	bit 4,(ix+001h)		;5622   ; +01 prioridad (la prioridad del sonido que suena)
	call nz,registro_scc		;5626
	inc hl			;5629
	inc de			;562a
	bit 5,(ix+001h)		;562b   ; +01 prioridad (la prioridad del sonido que suena)
	call nz,registro_scc		;562f
	inc hl			;5632
	inc de			;5633
	bit 6,(ix+001h)		;5634   ; +01 prioridad (la prioridad del sonido que suena)
	call nz,registro_scc		;5638
	inc hl			;563b
	inc de			;563c
	bit 7,(ix+001h)		;563d   ; +01 prioridad (la prioridad del sonido que suena)
	ret z			;5641
registro_scc:		; Un registro del SCC+: el banco de registros, el valor y el banco de RAM otra vez
	call registros_a_la_vista		;5642   ; los registros a la vista
	ld a,(hl)			;5645   ; el valor
	ld (de),a			;5646
	call ram_a_la_vista		;5647   ; la RAM otra vez
	ret			;564a
ondas_scc:		; Las ondas de los canales 4-8 que haya que escribir (+2B bit 7) a 0xB800, 0xB820, 0xB840, 0xB860 y 0xB880; el 5 y el 6 pueden llevar la onda que cambia (0x4263)
	ld ix,040c0h		;564b   ; el canal 4
	bit 7,(ix+02bh)		;564f   ; hay que escribirla?
	jp z,L_5666		;5653
	res 7,(ix+02bh)		;5656   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld l,(ix+01bh)		;565a   ; su onda
	ld h,(ix+01ch)		;565d
	ld de,0b800h		;5660   ; a 0xB800
	call escribe_onda		;5663
L_5666:
	ld a,(0428bh)		;5666   ; A = 0x428B onda_modo (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	res 4,a		;5669
	ld (0428bh),a		;566b   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ld ix,04100h		;566e   ; el canal 5
	bit 7,(ix+02bh)		;5672   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	jp z,L_5699		;5676
	res 7,(ix+02bh)		;5679   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	bit 0,a		;567d   ; la onda que cambia?
	jp z,L_568D		;567f
	set 4,a		;5682
	ld (0428bh),a		;5684   ; 0x428B onda_modo = A (bit 0 en marcha, 1 parado, 2 ida y vuelta, 3 tambien el canal 6, 5 sentido, 6 una vez, 7 empezado)
	ld hl,04263h		;5687   ; la de trabajo
	jp L_5693		;568a
L_568D:
	ld l,(ix+01bh)		;568d   ; la suya
	ld h,(ix+01ch)		;5690
L_5693:
	ld de,0b820h		;5693   ; a 0xB820
	call escribe_onda		;5696
L_5699:
	ld a,(0428bh)		;5699   ; el canal 6 con la onda que cambia?
	bit 3,a		;569c
	jp z,L_56AC		;569e
	bit 4,a		;56a1
	jp z,L_56C7		;56a3
	ld hl,04263h		;56a6   ; HL apunta a 0x4263 onda_trabajo (la onda que cambia poco a poco (canal 5))
	jp L_56C1		;56a9
L_56AC:
	ld ix,04140h		;56ac   ; el canal 6
	bit 7,(ix+02bh)		;56b0   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	jp z,L_56C7		;56b4
	res 7,(ix+02bh)		;56b7   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld l,(ix+01bh)		;56bb   ; +1B onda (la onda del canal (SCC))
	ld h,(ix+01ch)		;56be
L_56C1:
	ld de,0b840h		;56c1   ; a 0xB840
	call escribe_onda		;56c4
L_56C7:
	ld ix,04180h		;56c7   ; el canal 7
	bit 7,(ix+02bh)		;56cb   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	jp z,L_56E2		;56cf
	res 7,(ix+02bh)		;56d2   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld l,(ix+01bh)		;56d6   ; +1B onda (la onda del canal (SCC))
	ld h,(ix+01ch)		;56d9
	ld de,0b860h		;56dc   ; a 0xB860
	call escribe_onda		;56df
L_56E2:
	ld ix,041c0h		;56e2   ; el canal 8
	bit 7,(ix+02bh)		;56e6   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ret z			;56ea
	res 7,(ix+02bh)		;56eb   ; +2B env_propia (envolvente propia: bit 0 en marcha, 1 ataque, 2 quieta, 3 sostenido, 4 bajada lenta, 7 onda por escribir)
	ld l,(ix+01bh)		;56ef   ; +1B onda (la onda del canal (SCC))
	ld h,(ix+01ch)		;56f2
	ld de,0b880h		;56f5   ; a 0xB880
escribe_onda:		; 32 bytes de HL a la onda DE del SCC+, con los canales parados mientras (0xB8AF = 0)
	push bc			;56f8
	call registros_a_la_vista		;56f9   ; los registros a la vista
	push bc			;56fc
	xor a			;56fd
	ld (0b8afh),a		;56fe   ; canales parados
	ld b,020h		;5701   ; 32 bytes
L_5703:
	ld a,(hl)			;5703
	ld (de),a			;5704
	inc hl			;5705
	inc de			;5706
	djnz L_5703		;5707
	ld a,(0425ch)		;5709   ; los canales otra vez
	ld (0b8afh),a		;570c
	pop bc			;570f
	call ram_a_la_vista		;5710   ; la RAM otra vez
	pop bc			;5713
	ret			;5714
psg:		; PSG: registro A = E (sin interrupciones)
	di			;5715
	out (0a0h),a		;5716   ; el registro
	ex af,af'			;5718
	ld a,e			;5719
	out (0a1h),a		;571a   ; el valor
	ex af,af'			;571c
	ei			;571d
	ret			;571e
registros_a_la_vista:		; Modo 0x20 y banco 0x80 en 0xA000: los registros del SCC+ en 0xB800-0xB8FF
	di			;571f
	ld a,020h		;5720   ; modo 0x20: SCC+, los registros de banco mandan
	ld (0bffeh),a		;5722
	ld a,080h		;5725   ; banco 0x80: los registros del SCC+
	ld (0b000h),a		;5727
	ei			;572a
	ret			;572b
ram_a_la_vista:		; El banco 3 en 0xA000 otra vez y el modo 0x3F
	di			;572c
	ld a,003h		;572d   ; el banco de antes
	ld (0b000h),a		;572f
	ld a,03fh		;5732   ; toda la RAM escribible
	ld (0bffeh),a		;5734
	ei			;5737
	ret			;5738

; ----------------------------------------------------------------------
; DATOS tablas_arpegio: Dos tablas de 12 punteros (una por nota): los arpegios
;   de la octava 0 (0x5739) y de las demas (0x5751)
;   0x5739..0x5769  (48 bytes)
DATA_tablas_arpegio:
	defw 05769h,05772h,0578bh,057a0h,057b5h,057cah,057e3h,05807h,05818h,05841h,05857h,05875h	; 5739
	defw 05897h,058b8h,058d6h,058efh,05908h,05923h,05940h,05961h,05982h,059a3h,059c4h,059e1h	; 5751

; ----------------------------------------------------------------------
; DATOS arpegios (tramo): Las secuencias de arpegio: datos de nota como los de
;   un canal, acabados en 0xFF
;   0x5769..0x57dd  (116 bytes)  de 0x5769..0x59fe (661 bytes)
DATA_arpegios:
	defb 0e3h,001h,0e4h,000h,070h,00bh,050h,00ah,0ffh,0e3h,001h,0e4h,000h,070h,00ah,050h	; 5769  ....p.P......p.P
	defb 009h,0e2h,008h,000h,000h,0e3h,001h,010h,009h,0e2h,008h,000h,000h,0e3h,001h,000h	; 5779  ................
	defb 009h,0ffh,0e3h,001h,0e4h,003h,080h,00bh,0e3h,004h,0e4h,001h,060h,00ah,050h,00ah	; 5789  ............`.P.
	defb 040h,00ah,030h,00ah,020h,009h,0ffh,0e2h,001h,0e5h,004h,000h,070h,000h,000h,0e8h	; 5799  @.0. .......p...
	defb 0e1h,001h,0e4h,001h,007h,006h,005h,004h,003h,002h,001h,0ffh,0e2h,001h,0e5h,00ah	; 57a9  ................
	defb 000h,070h,000h,000h,0e8h,0e1h,001h,0e4h,004h,007h,006h,005h,004h,003h,002h,001h	; 57b9  .p..............
	defb 0ffh,0e2h,001h,0e5h,00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h	; 57c9  ......B.........
	defb 006h,005h,004h,003h	; 57d9

; ======================================================================
; CODIGO 0x57dd..0x59c9  (492 bytes)
; ======================================================================


L_57DD:
	ld (bc),a			;57dd
	ld (bc),a			;57de
	ld bc,00001h		;57df
	rst 38h			;57e2
	jp po,0e501h		;57e3
	ld a,(bc)			;57e6
	nop			;57e7
	ld (de),a			;57e8
	call nz,0e800h		;57e9
	pop hl			;57ec
	ld bc,008e4h		;57ed
	add hl,bc			;57f0
	ex af,af'			;57f1
	rlca			;57f2
	ld b,005h		;57f3
	call po,0e10ah		;57f5
	ld (bc),a			;57f8
	ld b,005h		;57f9
	inc b			;57fb
	inc bc			;57fc
	ld (bc),a			;57fd
	ld bc,0e100h		;57fe
	ld b,0e4h		;5801
	dec bc			;5803
	ld bc,0ff00h		;5804
	jp po,0a101h		;5807
	add a,b			;580a
	pop hl			;580b
	ld bc,004e4h		;580c
	rlca			;580f
	ld b,005h		;5810
	inc b			;5812
	inc bc			;5813
	ld (bc),a			;5814
	ld bc,0ff00h		;5815
	jp po,0e501h		;5818
	ld a,(bc)			;581b
	nop			;581c
	ld h,b			;581d
	nop			;581e
	nop			;581f
	ret pe			;5820
	pop hl			;5821
	ld bc,008e4h		;5822
	add hl,bc			;5825
	ex (sp),hl			;5826
	ld (bc),a			;5827
	call po,07005h		;5828
	ld c,060h		;582b
	dec c			;582d
	ld d,b			;582e
	inc c			;582f
	ld b,b			;5830
	dec bc			;5831
	jr nc,L_583E		;5832
	jr nz,L_583F		;5834
	djnz L_5840		;5836
	call po,02002h		;5838
	dec bc			;583b
	djnz L_5848		;583c
L_583E:
	nop			;583e
L_583F:
	add hl,bc			;583f
L_5840:
	rst 38h			;5840
	jp po,0e502h		;5841
	add hl,bc			;5844
	nop			;5845
	and b			;5846
	and d			;5847
L_5848:
	add a,b			;5848
	pop hl			;5849
	ld bc,008e4h		;584a
	ld b,0e4h		;584d
	inc bc			;584f
	dec b			;5850
	inc b			;5851
	inc bc			;5852
	ld (bc),a			;5853
	ld bc,0ff00h		;5854
	jp po,0e501h		;5857
	ex af,af'			;585a
	ld bc,00000h		;585b
	ld bc,064e8h		;585e
	nop			;5861
	ld d,h			;5862
	add a,b			;5863
	ld b,l			;5864
	nop			;5865
	jp po,00503h		;5866
	nop			;5869
	jp po,00401h		;586a
	nop			;586d
	inc b			;586e
	add a,b			;586f
	dec b			;5870
	nop			;5871
	ld b,000h		;5872
	rst 38h			;5874
	jp po,0e501h		;5875
	ex af,af'			;5878
	ld bc,09780h		;5879
	nop			;587c
	sbc a,b			;587d
	nop			;587e
	ret pe			;587f
	jp po,06401h		;5880
	nop			;5883
	ld d,h			;5884
	add a,b			;5885
	ld b,l			;5886
	nop			;5887
	jp po,00503h		;5888
	nop			;588b
	jp po,00401h		;588c
	nop			;588f
	inc b			;5890
	add a,b			;5891
	dec b			;5892
	nop			;5893
	ld b,000h		;5894
	rst 38h			;5896
	jp po,09101h		;5897
	ret nz			;589a
	pop hl			;589b
	ld bc,004e4h		;589c
	rlca			;589f
	ld b,005h		;58a0
	inc b			;58a2
	inc bc			;58a3
	pop hl			;58a4
	ld (bc),a			;58a5
	call po,00403h		;58a6
	inc bc			;58a9
	ld (bc),a			;58aa
	ld bc,002e4h		;58ab
	ld (bc),a			;58ae
	ld bc,0e100h		;58af
	inc bc			;58b2
	call po,00101h		;58b3
	nop			;58b6
	rst 38h			;58b7
	jp po,08001h		;58b8
	ld b,(hl)			;58bb
	pop hl			;58bc
	ld bc,001e4h		;58bd
	add hl,bc			;58c0
	ex af,af'			;58c1
	rlca			;58c2
	ld b,005h		;58c3
	inc b			;58c5
	inc bc			;58c6
	ld (bc),a			;58c7
	ld bc,003e1h		;58c8
	inc b			;58cb
L_58CC:
	inc bc			;58cc
	ld (bc),a			;58cd
	ld bc,00ae1h		;58ce
	call po,00100h		;58d1
	nop			;58d4
	rst 38h			;58d5
	jp po,0a101h		;58d6
	ld hl,(04a91h)		;58d9
	add a,c			;58dc
	ld d,l			;58dd
	ld (hl),c			;58de
	ld h,b			;58df
	ld h,c			;58e0
	ld l,d			;58e1
	ld d,c			;58e2
	ld (hl),l			;58e3
	ld b,c			;58e4
	add a,b			;58e5
	ld sp,0218ah		;58e6
	sub l			;58e9
	ld de,001a0h		;58ea
	or b			;58ed
	rst 38h			;58ee
	jp po,0b101h		;58ef
	ld e,d			;58f2
	sub c			;58f3
	add a,b			;58f4
	add a,c			;58f5
	adc a,d			;58f6
	ld (hl),c			;58f7
	sub l			;58f8
	ld h,c			;58f9
	and b			;58fa
	ld d,c			;58fb
	xor d			;58fc
	ld b,c			;58fd
	or l			;58fe
	ld sp,021c0h		;58ff
	jp z,0d511h		;5902
	ld bc,0ffe0h		;5905
	jp po,0b101h		;5908
	sub l			;590b
	and c			;590c
	ret nz			;590d
	sub c			;590e
	jp z,0d5b1h		;590f
	ld (hl),c			;5912
	ret po			;5913
	ld h,c			;5914
	jp pe,0f551h		;5915
	ld b,d			;5918
	nop			;5919
	ld (0220ah),a		;591a
	dec d			;591d
	ld (de),a			;591e
	jr nz,L_5923		;591f
	jr nc,$+1		;5921
L_5923:
	jp po,0c101h		;5923
	ret po			;5926
	or d			;5927
	djnz L_58CC		;5928
	ld a,(de)			;592a
	sub d			;592b
	dec h			;592c
	add a,d			;592d
	jr nc,L_59A2		;592e
	ld a,(04562h)		;5930
	ld d,d			;5933
	ld d,b			;5934
	ld b,d			;5935
	ld e,d			;5936
	ld (02265h),a		;5937
	ld (hl),b			;593a
	ld (de),a			;593b
	ld a,d			;593c
	ld (bc),a			;593d
	add a,l			;593e
	rst 38h			;593f
	jp po,06101h		;5940
	ret m			;5943
	pop hl			;5944
	ld bc,004e4h		;5945
	dec b			;5948
	inc b			;5949
	inc bc			;594a
	ld (bc),a			;594b
	ld bc,002e1h		;594c
	call po,00203h		;594f
	ld bc,00000h		;5952
	call po,00002h		;5955
	nop			;5958
	nop			;5959
	pop hl			;595a
	inc bc			;595b
	call po,00001h		;595c
	nop			;595f
	rst 38h			;5960
	jp po,07101h		;5961
	ret m			;5964
	pop hl			;5965
	ld bc,004e4h		;5966
	dec b			;5969
	inc b			;596a
	inc bc			;596b
	ld (bc),a			;596c
	ld bc,002e1h		;596d
	call po,00203h		;5970
	ld bc,00001h		;5973
	call po,00102h		;5976   ; BIOS UPC - Shifts screen pixel up
	nop			;5979
	nop			;597a
	pop hl			;597b
	inc bc			;597c
	call po,00001h		;597d
	nop			;5980
	rst 38h			;5981
	jp po,08101h		;5982
	ret m			;5985
	pop hl			;5986
	ld bc,004e4h		;5987
	ld b,005h		;598a
	inc b			;598c
	inc bc			;598d
	ld (bc),a			;598e
	pop hl			;598f
	ld (bc),a			;5990
	call po,00303h		;5991
	ld (bc),a			;5994
	ld bc,0e400h		;5995
	ld (bc),a			;5998
	ld bc,00000h		;5999
	pop hl			;599c
	inc bc			;599d
	call po,00001h		;599e
	nop			;59a1
L_59A2:
	rst 38h			;59a2
	jp po,09101h		;59a3
	ret m			;59a6
	pop hl			;59a7
	ld bc,004e4h		;59a8
	rlca			;59ab
	ld b,005h		;59ac
	inc b			;59ae
	inc bc			;59af
	pop hl			;59b0
	ld (bc),a			;59b1
	call po,00403h		;59b2
	inc bc			;59b5
	ld (bc),a			;59b6
	ld bc,002e4h		;59b7
	ld (bc),a			;59ba
	ld bc,0e100h		;59bb
	inc bc			;59be
	call po,00101h		;59bf
	nop			;59c2
L_59C3:
	rst 38h			;59c3
	jp po,07001h		;59c4
	jr $-29		;59c7

; ----------------------------------------------------------------------
; DATOS arpegios (tramo): Las secuencias de arpegio: datos de nota como los de
;   un canal, acabados en 0xFF
;   0x59c9..0x59fe  (53 bytes)  de 0x5769..0x59fe (661 bytes)
DATA_arpegios_59C9:
	defb 001h,0e4h,001h,009h,008h,007h,006h,005h,004h,003h,002h,001h,0e1h,003h,004h,003h	; 59c9  ................
	defb 002h,001h,0e1h,00ah,0e4h,000h,001h,0ffh,0e3h,001h,0e4h,000h,070h,014h,050h,014h	; 59d9  ............p.P.
	defb 040h,013h,030h,016h,020h,014h,010h,015h,000h,013h,000h,016h,000h,014h,000h,015h	; 59e9  @.0. ...........
	defb 000h,013h,000h,016h,0ffh	; 59f9

; ----------------------------------------------------------------------
; DATOS tabla_ondas: 90 punteros a las ondas del SCC (32 bytes cada una): las
;   primeras en este modulo (0x5AB2) y desde la 56 en el banco 9 (0x6012...)
;   0x59fe..0x5ab2  (180 bytes)
DATA_tabla_ondas:
	defw 05ab2h,05ad2h,05ad2h,05af2h,05b12h,05b32h,05b52h,05b72h	; 59fe
	defw 05b92h,05bb2h,05bd2h,05bf2h,05c12h,05c32h,05c52h,05c72h	; 5a0e
	defw 05c72h,05c92h,05cb2h,05cd2h,05cd2h,05cf2h,05d12h,05d32h	; 5a1e
	defw 05d52h,05d52h,05d72h,05d92h,05db2h,05dd2h,05df2h,05e12h	; 5a2e
	defw 05e12h,05e32h,05e32h,05e32h,05e52h,05e72h,05e92h,05eb2h	; 5a3e
	defw 05ed2h,05ef2h,05ef2h,05f12h,05f12h,05f12h,05f12h,05f12h	; 5a4e
	defw 05f12h,05f32h,05f52h,05f72h,05f92h,05fb2h,05fd2h,05ff2h	; 5a5e
	defw 06012h,06032h,06052h,06072h,06092h,060b2h,060d2h,060f2h	; 5a6e
	defw 06112h,06132h,06152h,06172h,06192h,061b2h,061d2h,061f2h	; 5a7e
	defw 06212h,06232h,06252h,06272h,06292h,062b2h,062d2h,062f2h	; 5a8e
	defw 06312h,06332h,06352h,06372h,06392h,063b2h,063d2h,063f2h	; 5a9e
	defw 06412h,06432h	; 5aae

; ----------------------------------------------------------------------
; DATOS ondas: Las ondas del SCC: 32 muestras con signo cada una (la ultima
;   sigue en el banco 9)
;   0x5ab2..0x6000  (1358 bytes)
DATA_ondas:
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 5ab2  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h	; 5ac2  ................
	defb 000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h	; 5ad2  ................
	defb 080h,078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h	; 5ae2  .xph`XPH@80( ...
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h	; 5af2  .........p`P@0 .
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h	; 5b02  .........p`P@0 .
	defb 000h,04eh,062h,06dh,075h,07ah,07dh,07eh,07fh,07eh,07dh,07ah,075h,06dh,062h,04eh	; 5b12  .Nbmuz}~.~}zumbN
	defb 000h,0b1h,09dh,092h,08ah,085h,082h,081h,080h,081h,082h,085h,08ah,092h,09dh,0b1h	; 5b22  ................
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 5b32  ..1GZju}.}ujZG1.
	defb 000h,0e7h,0cfh,0b9h,0a6h,096h,08bh,083h,080h,083h,08bh,096h,0a6h,0b9h,0cfh,0e7h	; 5b42  ................
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h	; 5b52  ................
	defb 000h,010h,020h,030h,040h,050h,060h,070h,07fh,070h,060h,050h,040h,030h,020h,010h	; 5b62  .. 0@P`p.p`P@0 .
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h	; 5b72  ......... @`.`@
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h	; 5b82  ......... @`.`@
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 5b92  ..1GZju}.}ujZG1.
	defb 000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h	; 5ba2  ................
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 5bb2  ..1GZju}.}ujZG1.
	defb 000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h	; 5bc2  ......... @`.`@
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 5bd2  ..1GZju}.}ujZG1.
	defb 080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,000h,010h,020h,030h,040h,050h,060h,070h	; 5be2  .......... 0@P`p
	defb 000h,019h,031h,047h,05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h	; 5bf2  ..1GZju}.}ujZG1.
	defb 080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h	; 5c02  ..... @`..... @`
	defb 001h,02ah,040h,050h,05ch,068h,070h,078h,07fh,078h,070h,068h,05ch,050h,040h,02ah	; 5c12  .*@P\hpx.xph\P@*
	defb 0ffh,0d6h,0c0h,0b0h,0a4h,098h,090h,088h,081h,088h,090h,098h,0a4h,0b0h,0c0h,0d6h	; 5c22  ................
	defb 000h,040h,07fh,040h,001h,0c0h,081h,0c0h,001h,040h,07fh,040h,001h,0c0h,001h,040h	; 5c32  .@.@.....@.@...@
	defb 001h,0e0h,001h,020h,001h,0f0h,001h,010h,001h,0ffh,0ffh,0ffh,0ffh,040h,040h,040h	; 5c42  ... .........@@@
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h	; 5c52  xph`XPH@80( ....
	defb 078h,070h,068h,060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h	; 5c62  xph`XPH@80( ....
	defb 000h,040h,07fh,040h,001h,010h,020h,02dh,037h,044h,04eh,059h,063h,06ch,073h,078h	; 5c72  .@.@.. -7DNYclsx
	defb 07ch,07fh,07ch,078h,073h,06ch,059h,04eh,044h,037h,02dh,020h,010h,003h,002h,001h	; 5c82  |.|xslYND7- ....
	defb 000h,040h,07fh,040h,010h,001h,0eah,0d6h,0c3h,0b9h,0afh,0a4h,09ch,095h,08fh,08ah	; 5c92  .@.@............
	defb 086h,083h,081h,083h,086h,08ah,08fh,095h,09ch,0a4h,0afh,0b9h,0c3h,0d6h,0eah,0ffh	; 5ca2  ................
	defb 000h,040h,07fh,040h,000h,0c0h,0ffh,0c0h,005h,0ebh,0d6h,0c3h,0b9h,0afh,0a4h,09ch	; 5cb2  .@.@............
	defb 095h,08fh,089h,084h,081h,084h,089h,08fh,095h,09ch,0a4h,0afh,0b9h,0c3h,0d6h,0eah	; 5cc2  ................
	defb 000h,030h,050h,060h,070h,060h,050h,030h,000h,0d0h,0b0h,0a0h,090h,0a0h,0b0h,0d0h	; 5cd2  .0P`p`P0........
	defb 000h,040h,060h,070h,060h,040h,000h,0c0h,0a0h,090h,0a0h,0c0h,000h,070h,000h,090h	; 5ce2  .@`p`@.......p..
	defb 030h,050h,050h,030h,000h,000h,010h,040h,060h,070h,060h,030h,0f0h,0e0h,0e0h,000h	; 5cf2  0PP0...@`p`0....
	defb 020h,020h,010h,0c0h,0a0h,090h,0a0h,0c0h,000h,000h,0d0h,0b0h,0b0h,0d0h,000h,000h	; 5d02    ..............
	defb 0a0h,090h,090h,0a0h,0a0h,0b0h,0b0h,0b0h,0c0h,0c0h,0d0h,0d0h,0e0h,0e0h,0f0h,0f0h	; 5d12  ................
	defb 000h,000h,010h,010h,020h,020h,030h,030h,040h,040h,050h,050h,060h,060h,060h,050h	; 5d22  ....  00@@PP```P
	defb 000h,07fh,000h,080h,0a0h,0c0h,0d8h,0f0h,008h,020h,030h,040h,050h,060h,070h,078h	; 5d32  ......... 0@P`px
	defb 07ch,07fh,07ch,078h,070h,060h,050h,040h,030h,020h,008h,0f0h,0d8h,0c0h,0a0h,080h	; 5d42  |.|xp`P@0 ......
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d52  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 5d62  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 5d72  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d82  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h	; 5d92  ................
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 5da2  ................
	defb 080h,08eh,0a0h,0c0h,0e0h,000h,020h,03fh,03eh,03ch,03ah,037h,031h,029h,020h,01ch	; 5db2  ...... ?><:71) .
	defb 010h,000h,0e6h,0c0h,0d0h,000h,020h,03fh,010h,0e0h,080h,0c0h,000h,020h,000h,090h	; 5dc2  ...... ?..... ..
	defb 000h,070h,050h,020h,050h,070h,030h,000h,050h,07fh,060h,010h,030h,040h,000h,0b0h	; 5dd2  .pP Pp0.P.`.0@..
	defb 010h,060h,000h,0e0h,0f0h,000h,0b0h,090h,0c0h,010h,0e0h,0a0h,0c0h,0f0h,0c0h,0a0h	; 5de2  .`..............
	defb 080h,088h,090h,098h,0a0h,0b0h,0b0h,0b8h,0c0h,0c8h,0d0h,0d8h,0e0h,0e8h,0f0h,0f8h	; 5df2  ................
	defb 000h,008h,010h,018h,020h,028h,030h,038h,040h,048h,050h,058h,060h,068h,070h,078h	; 5e02  .... (08@HPX`hpx
	defb 000h,000h,000h,000h,000h,078h,078h,000h,000h,080h,080h,080h,000h,000h,000h,000h	; 5e12  .....xx.........
	defb 078h,078h,078h,000h,080h,080h,000h,000h,000h,000h,078h,078h,000h,000h,080h,080h	; 5e22  xxx.......xx....
	defb 080h,0b0h,0c0h,010h,01ah,02ah,02ch,01ah,000h,0e0h,0d0h,0e0h,022h,053h,070h,075h	; 5e32  .....*,....."Spu
	defb 070h,031h,0eah,080h,088h,08ah,08ch,08eh,000h,07fh,075h,073h,062h,000h,0c0h,090h	; 5e42  p1........usb...
	defb 000h,020h,030h,040h,050h,058h,060h,068h,070h,068h,060h,058h,050h,040h,030h,020h	; 5e52  . 0@PX`hph`XP@0
	defb 000h,0e0h,0d0h,0c0h,0b0h,0a0h,098h,090h,088h,090h,098h,0a0h,0b0h,0c0h,0d0h,0e0h	; 5e62  ................
	defb 000h,000h,000h,000h,000h,070h,070h,000h,000h,080h,080h,080h,000h,000h,000h,000h	; 5e72  .....pp.........
	defb 070h,070h,070h,000h,080h,080h,000h,000h,000h,000h,070h,070h,000h,000h,080h,080h	; 5e82  ppp.......pp....
	defb 000h,000h,000h,080h,000h,070h,070h,070h,000h,000h,000h,080h,000h,000h,000h,080h	; 5e92  .....ppp........
	defb 080h,080h,080h,000h,080h,000h,000h,000h,000h,080h,080h,080h,000h,080h,080h,080h	; 5ea2  ................
	defb 000h,030h,0f0h,030h,040h,050h,060h,060h,070h,079h,070h,078h,040h,000h,000h,00eh	; 5eb2  .0.0@P``pypx@...
	defb 070h,083h,060h,050h,000h,000h,000h,026h,074h,082h,084h,065h,064h,0e4h,093h,084h	; 5ec2  p.`P...&t..ed...
	defb 070h,070h,070h,070h,070h,070h,070h,070h,080h,080h,080h,080h,080h,080h,080h,080h	; 5ed2  pppppppp........
	defb 070h,070h,070h,080h,080h,080h,070h,070h,070h,070h,080h,080h,080h,080h,080h,080h	; 5ee2  ppp...pppp......
	defb 070h,070h,060h,080h,090h,090h,080h,080h,040h,040h,030h,080h,090h,090h,080h,080h	; 5ef2  pp`.....@@0.....
	defb 020h,020h,010h,080h,090h,090h,080h,080h,000h,000h,0f0h,080h,090h,090h,080h,080h	; 5f02    ..............
	defb 000h,00ah,015h,020h,02ah,035h,040h,04ah,055h,060h,06ah,075h,07fh,060h,040h,020h	; 5f12  ... *5@JU`ju.`@
	defb 000h,0e0h,0c0h,0a0h,080h,08ah,095h,0a0h,0aah,0b5h,0c0h,0cah,0d5h,0e0h,0eah,0f5h	; 5f22  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 5f32  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 5f42  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h	; 5f52  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h,080h	; 5f62  ................
	defb 000h,07fh,000h,080h,0a0h,0c0h,0d8h,0f0h,008h,020h,030h,040h,050h,060h,070h,078h	; 5f72  ......... 0@P`px
	defb 07ch,07fh,07ch,078h,070h,060h,050h,040h,030h,020h,008h,0f0h,0d8h,0c0h,0a0h,080h	; 5f82  |.|xp`P@0 ......
	defb 000h,07fh,070h,070h,060h,060h,040h,020h,000h,0e0h,0c0h,0a0h,0a0h,090h,090h,080h	; 5f92  ..pp``@ ........
	defb 000h,07fh,070h,070h,060h,060h,040h,020h,000h,0e0h,0c0h,0a0h,0a0h,090h,090h,000h	; 5fa2  ..pp``@ ........
	defb 080h,07fh,080h,070h,080h,060h,080h,050h,080h,040h,080h,030h,080h,020h,080h,010h	; 5fb2  ...p.`.P.@.0. ..
	defb 080h,000h,080h,0f0h,080h,0e0h,080h,0d0h,080h,0c0h,080h,0b0h,080h,0a0h,080h,090h	; 5fc2  ................
	defb 080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh	; 5fd2  ................
	defb 080h,07fh,080h,060h,080h,040h,080h,010h,080h,0f0h,080h,0d0h,080h,0b0h,080h,090h	; 5fe2  ...`.@..........
	defb 000h,080h,020h,080h,040h,080h,060h,080h,07fh,080h,060h,080h,040h,080h	; 5ff2  .. .@.`...`.@.
