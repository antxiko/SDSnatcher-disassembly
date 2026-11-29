; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - partida (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l8a7ah:	equ 0x08a7a
l8a7fh:	equ 0x08a7f
l8b14h:	equ 0x08b14
l9502h:	equ 0x09502

; ======================================================================
; CODIGO 0x8000..0x802a  (42 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Las entradas de la partida: los jp que llama el motor (y tres sitios vacios)  =====
; ----------------------------------------------------------------------
L_8000:
	jp partida_y_pantalla		;8000
L_8003:
	jp sala_entra		;8003
L_8006:
	jp partida_nueva_p		;8006
L_8009:
	jp tras_combate		;8009
L_800C:
	jp L_9D47		;800c
L_800F:
	jp 00000h		;800f   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
L_8012:
	jp pantalla_quieta		;8012
L_8015:
	jp partida_solo_96AC		;8015
L_8018:
	jp 0291bh		;8018   ; -> motor L_291B
L_801B:
	jp 02966h		;801b   ; -> motor L_2966
L_801E:
	jp L_9AC6		;801e
L_8021:
	jp L_9C2A		;8021
L_8024:
	jp L_9CA2		;8024
L_8027:
	jp L_9429		;8027

; ----------------------------------------------------------------------
; DATOS sin identificar  0x802a..0x802d  (3 bytes)
DATA_802A:
	defb 000h,000h,000h	; 802a

; ======================================================================
; CODIGO 0x802d..0x8051  (36 bytes)
; ======================================================================


L_802D:
	jp L_98B6		;802d
L_8030:
	jp L_905B		;8030
L_8033:
	jp L_9055		;8033
L_8036:
	jp L_9016		;8036
L_8039:
	jp L_9908		;8039
L_803C:
	jp copia_c090		;803c
L_803F:
	jp sala_vuelve		;803f
L_8042:
	jp L_A4D1		;8042
L_8045:
	jp L_A6DC		;8045
L_8048:
	jp L_A6EF		;8048
L_804B:
	jp L_9E9D		;804b
L_804E:
	jp L_A248		;804e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8051..0x8054  (3 bytes)
DATA_8051:
	defb 0c3h,093h,094h	; 8051

; ======================================================================
; CODIGO 0x8054..0x8057  (3 bytes)
; ======================================================================


L_8054:
	jp L_A758		;8054

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8057..0x805a  (3 bytes)
DATA_8057:
	defb 0c3h,016h,0a3h	; 8057

; ======================================================================
; CODIGO 0x805a..0x8060  (6 bytes)
; ======================================================================


L_805A:
	jp L_A77C		;805a
L_805D:
	jp L_9061		;805d

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8060..0x8066  (6 bytes)
DATA_8060:
	defb 0c3h,07eh,099h,0c3h,09ah,0a8h	; 8060

; ======================================================================
; CODIGO 0x8066..0x82a8  (578 bytes)
; ======================================================================


L_8066:
	jp L_A8B1		;8066
sala_prepara:		; Empieza una sala: borra el estado de la sala (0xC237-0xC266), los actores (0x9118), la musica (0x80C2), el jugador quieto y al estado 1 (0xC1B8 = 1)
	xor a			;8069   ; 0
	ld (0c326h),a		;806a   ; 0xC326 = 0
	ld (0c327h),a		;806d   ; 0xC327 = 0
	ld (0c1b9h),a		;8070   ; 0xC1B9 = 0
	ld (0c339h),a		;8073   ; 0xC339 = 0
	dec a			;8076   ; 0xFF
	ld (0c33ah),a		;8077   ; 0xC33A = 0xFF
	ld hl,0c237h		;807a   ; 0xC237...
	ld de,0c238h		;807d   ; DE = HL + 1
	ld bc,0002fh		;8080   ; ...48 bytes...
	ld (hl),000h		;8083   ; ...a cero
	ldir		;8085   ; copia
	call L_9118		;8087   ; los actores de la sala
	call musica_sala_pide		;808a   ; la musica
	ld a,002h		;808d   ; 2
	ld (0c1bbh),a		;808f   ; 0xC1BB = 2
	ld a,001h		;8092
	ld (0c1b8h),a		;8094   ; 0xC1B8 c1b8 = A (2: al estado 1)
	ld hl,00805h		;8097   ; 0x0805
	ld (0c1d2h),hl		;809a   ; 0xC1D2 = 0x0805
	xor a			;809d   ; el jugador (actor 0)...
	ld (0c502h),a		;809e   ; ...+2 = 0
	ld (0c51dh),a		;80a1   ; +1D = 0
	ld (0c503h),a		;80a4   ; +3 = 0
	ld (0c50eh),a		;80a7   ; +0E = 0
	ld (0c505h),a		;80aa   ; +5 = 0
	ld a,002h		;80ad   ; 2
	ld (0c267h),a		;80af   ; 0xC267 = 2
	call partida_cuadro		;80b2   ; un cuadro de la partida
	xor a			;80b5   ; ningun encuentro
	ld (0c1a5h),a		;80b6   ; 0xC1A5 = 0
	ld (0c1a7h),a		;80b9   ; 0xC1A7 = 0: ningun actor con musica
	ld a,0ffh		;80bc   ; 0xFF
	ld (0c502h),a		;80be   ; +2 del jugador = 0xFF
	ret			;80c1   ; vuelve
musica_sala_pide:		; La musica de la sala: 0xC1BA (0xFF: 0x97D4; si no, 0x97D0 con C = 0xC1BA) con HL = 0xC1C3
	ld hl,(0c1c3h)		;80c2   ; HL = 0xC1C3
	ld a,(0c1bah)		;80c5   ; la musica de la sala
	ld c,a			;80c8   ; C = la musica
	inc a			;80c9   ; 0xFF?
	jp z,L_97D4		;80ca   ; 0xFF: 0x97D4
	jp L_97D0		;80cd   ; si no, 0x97D0
partida_cuadro:		; Un cuadro de la partida: 0x96AC, 0x9778; si no se esta empezando (0xC1B8 = 2): 0xA46E y, cada dos cuadros (o siempre con 0xC21B), 0x87B3 y 0x8B9D; luego los choques (0x88F0), 0x91F5, el combate (0x811E) y 0x94EE
	call L_96AC		;80d0
	call L_9778		;80d3
	ld a,(0c1b8h)		;80d6   ; A = 0xC1B8 c1b8 (2: al estado 1)
	cp 002h		;80d9   ; 2: se esta empezando
	jr z,L_80F7		;80db   ; no se mueve nada
	call L_A46E		;80dd
	ld a,(0c21bh)		;80e0   ; 0xC21B
	and a			;80e3   ; 0?
	jr nz,L_8104		;80e4   ; puesto: siempre
	ld a,(0c1c5h)		;80e6   ; 0xC1C5...
	ld hl,0c030h		;80e9   ; HL apunta a 0xC030 cuadro_pintado (cuadros pintados)
	and (hl)			;80ec   ; ...y el cuadro...
	and 001h		;80ed   ; ...impar...
	jr nz,L_80F7		;80ef   ; ...no
	call L_87B3		;80f1   ; en los pares
	call L_8B9D		;80f4
L_80F7:
	call L_88F0		;80f7   ; los choques del jugador con los actores
	call L_91F5		;80fa
	call combate_empieza		;80fd   ; el combate, si toca
	call L_94EE		;8100
	ret			;8103   ; vuelve
L_8104:
	ld a,(0c030h)		;8104   ; A = 0xC030 cuadro_pintado (cuadros pintados)
	rra			;8107   ; el bit 0: impar
	call c,L_87B3		;8108   ; en los impares
	call L_8B9D		;810b
	jr L_80F7		;810e   ; y sigue
partida_quieta:		; 0xA46E, 0x96AC y 0x94EE (sin mover a nadie)
	call L_A46E		;8110
	call L_96AC		;8113
	call L_94EE		;8116
	ret			;8119   ; vuelve
partida_solo_96AC:		; 0x96AC
	call L_96AC		;811a
	ret			;811d   ; vuelve
combate_empieza:		; Si hubo encuentro (0xC1A5) con un actor de tipo 5 o mas y sin el bit 1 de 0xC317: 0xC21C = el actor, 0xC21D y la variable 0x2035 = su +1F (el enemigo), sonido 0x50 y la pausa (al estado 8: el combate). Sin encuentro, el combate pedido por la variable 0x2056 (0x815B)
	ld a,(0c1a5h)		;811e   ; el encuentro
	and a			;8121   ; 0?
	jr z,combate_pedido		;8122   ; ninguno: el pedido
	call 03350h		;8124   ; -> motor actor | HL = el actor
	ld a,(hl)			;8127   ; su tipo
	cp 005h		;8128   ; menos de 5...
	ret c			;812a   ; ...no hay combate
	ld a,(0c317h)		;812b   ; 0xC317
	bit 1,a		;812e   ; bit 1...
	ret nz			;8130   ; ...puesto: no
	push hl			;8131   ; el actor
	ld hl,0c1a5h		;8132   ; el encuentro...
	ld a,(hl)			;8135   ; A
	ld (0c21ch),a		;8136   ; ...a 0xC21C
	pop hl			;8139   ; HL = el actor
	call enemigo_del_actor		;813a   ; A = su +1F (el enemigo)
	ld (0c21dh),a		;813d   ; 0xC21D = el enemigo
	ld hl,0c1a1h		;8140   ; la pausa...
	inc (hl)			;8143   ; ...+1: al combate
	ret			;8144   ; vuelve
enemigo_del_actor:		; A = el byte +1F del actor HL (el enemigo); lo pone en la variable 0x2035 y pide el sonido 0x50 por el canal 2
	ld a,01fh		;8145   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;8147   ; -> motor suma_a_hl_m | HL = +1F
	ld a,(hl)			;814a   ; A = el valor (pon_variable)
	push af			;814b   ; se guarda
	ld de,02035h		;814c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;814f   ; -> motor pon_variable
	ld a,050h		;8152   ; el sonido 0x50...
	ld c,002h		;8154   ; ...por el canal 2
	call 011bdh		;8156   ; -> motor L_11BD | se pide
	pop af			;8159   ; A = el enemigo
	ret			;815a   ; vuelve
combate_pedido:		; Si la variable 0x2056 tiene un enemigo: la pone a 0, 0xC21C = 0xFF, 0xC21D = el enemigo y la pausa (al combate)
	ld de,02056h		;815b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;815e   ; -> motor lee_variable
	or a			;8161   ; 0: ninguno
	ret z			;8162   ; vuelve
	push af			;8163   ; se guarda
	xor a			;8164   ; A = el valor (pon_variable)
	ld de,02056h		;8165   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;8168   ; -> motor pon_variable | la variable 0x2056 a 0
	ld a,0ffh		;816b   ; 0xFF...
	ld (0c21ch),a		;816d   ; ...a 0xC21C: sin actor
	pop af			;8170   ; el enemigo
	ld (0c21dh),a		;8171   ; 0xC21D = el enemigo
	ld hl,0c1a1h		;8174   ; la pausa...
	inc (hl)			;8177   ; ...+1: al combate
	ret			;8178   ; vuelve
copia_c090:		; Copia 0xC090, 0xC092, 0xC094 (+1) y 0xC096 a 0xC214-0xC217 (un byte de cada palabra)
	ld hl,0c090h		;8179   ; desde 0xC090
	ld de,0c214h		;817c   ; a 0xC214
	call L_818B		;817f   ; el primero
	call L_818B		;8182   ; el segundo
	ld a,(hl)			;8185   ; el tercero...
	inc a			;8186   ; ...+1
	ld (de),a			;8187   ; copiado
	inc hl			;8188
	inc hl			;8189
	inc de			;818a
L_818B:
	ld a,(hl)			;818b   ; el byte
	ld (de),a			;818c   ; copiado
	inc hl			;818d   ; se salta uno
	inc hl			;818e
	inc de			;818f   ; el siguiente
	ret			;8190   ; vuelve
partida_nueva_p:		; 0x8006: empieza la partida: 0xA3CF, el jugador de partida nueva (0x8335), pantalla apagada, 0xC1B5 = 1 y 0x2C29
	call L_A3CF		;8191
	call jugador_nuevo		;8194   ; el jugador
	call 00ce6h		;8197   ; -> motor pantalla_off_m | la pantalla apagada
	ld hl,0c1b5h		;819a   ; HL apunta a 0xC1B5 enciende (2: encender la pantalla)
	ld (hl),001h		;819d   ; 0xC1B5 = 1
	call 02c29h		;819f   ; -> motor L_2C29
	ret			;81a2   ; vuelve
sala_entra:		; 0x8003: entra en la sala (0xDD1D = 1 mientras): 0xA3D6, prepara la sala (0x8069), la carga (0x1974) y 0xC267 = 1
	ld a,001h		;81a3   ; 1
	ld (0dd1dh),a		;81a5   ; 0xDD1D = 1
	call L_A3D6		;81a8
	call sala_prepara		;81ab   ; prepara la sala
	call 01974h		;81ae   ; -> motor carga_sala_actual | la carga
	ld a,001h		;81b1   ; 1
	ld (0c267h),a		;81b3   ; 0xC267 = 1
	xor a			;81b6   ; 0
	ld (0dd1dh),a		;81b7   ; 0xDD1D = 0
	ret			;81ba   ; vuelve
sala_vuelve:		; 0x803F: 0xA3D6, 0xA418, carga la sala (0x1974) y pide la paleta
	call L_A3D6		;81bb
	call L_A418		;81be
	call 01974h		;81c1   ; -> motor carga_sala_actual | carga la sala
	ld a,001h		;81c4   ; 1
	ld (0c036h),a		;81c6   ; 0xC036 paleta_pide = A (1: poner la copia de la paleta en el VDP)
	ret			;81c9   ; vuelve
tras_combate:		; 0x8009 (estado 10, al acabar el combate): 0x2C29, 0x83B1, +2 del jugador a 0xFF si era 0, la pantalla (0x81E9), R#8 = 0x0A, 0xC341 = 0 y 0x3051
	call 02c29h		;81ca   ; -> motor L_2C29
	call tras_combate_actores		;81cd
	ld hl,0c502h		;81d0   ; +2 del jugador
	ld a,(hl)			;81d3   ; A
	and a			;81d4   ; 0?
	jr nz,L_81D8		;81d5   ; no
	dec (hl)			;81d7   ; 0xFF
L_81D8:
	call partida_y_pantalla		;81d8   ; el cuadro y la pantalla
	ld bc,00a08h		;81db   ; R#8 = 0x0A
	call 00c93h		;81de   ; -> motor vdp_registro_m
	xor a			;81e1   ; 0
	ld (0c341h),a		;81e2   ; 0xC341 = 0
	call 03051h		;81e5   ; -> motor L_3051
	ret			;81e8   ; vuelve
partida_y_pantalla:		; 0x8000: un cuadro de la partida (0x80D0) y la pantalla: tabla de bloques (0x8206), los bloques cambiados (0x82D2), 0x846E y 0x8746
	call partida_cuadro		;81e9   ; la partida
	call bloques_de_la_sala		;81ec   ; la tabla de bloques
	call pinta_cambiados		;81ef   ; pinta los cambiados
	call actores_pinta		;81f2
	call L_8746		;81f5
	ret			;81f8   ; vuelve
pantalla_quieta:		; 0x8012: sin mover a nadie (0x8110), la tabla de bloques, los cambiados y 0x846E
	call partida_quieta		;81f9
	call bloques_de_la_sala		;81fc   ; la tabla de bloques
	call pinta_cambiados		;81ff   ; pinta los cambiados
	call actores_pinta		;8202
	ret			;8205   ; vuelve
bloques_de_la_sala:		; La tabla de bloques de este cuadro: la borra (0x829A), recorta la sala a lo que se ve (0x820E) y copia ese trozo del mapa (0x8252)
	call bloques_a_cero		;8206   ; a cero
	call sala_recorta		;8209   ; lo que se ve
	jr mapa_a_bloques		;820c   ; se copia
sala_recorta:		; Recorta las filas (0xC322) y columnas (0xC324) de la sala a la vista (0xC320, 18 filas; 0xC321, 30 columnas): HL = esquina en el mapa (x, y), DE = esquina en la pantalla, B = ancho, C = alto
	ld hl,(0c322h)		;820e   ; HL = 0xC322 sala_filas (la primera y la ultima fila de la sala en el mapa (bloques))
	ld de,(0c324h)		;8211   ; DE = 0xC324 sala_columnas (la primera y la ultima columna de la sala en el mapa (bloques))
	push de			;8215   ; se guardan
	ex de,hl			;8216   ; DE = las filas
	ld a,(0c320h)		;8217   ; la vista...
	ld h,a			;821a   ; ...H = la primera fila
	ld l,012h		;821b   ; 18 filas
	call recorta		;821d   ; recortadas
	pop hl			;8220   ; HL = las columnas
	push de			;8221   ; las filas recortadas
	ex de,hl			;8222   ; DE = las columnas
	ld a,(0c321h)		;8223   ; la vista...
	ld h,a			;8226   ; ...H = la primera columna
	ld l,01eh		;8227   ; 30 columnas
	call recorta		;8229   ; recortadas
	pop hl			;822c   ; las filas
	ex de,hl			;822d   ; HL = columnas, DE = filas
	ld b,l			;822e   ; B = la primera columna
	ld c,e			;822f   ; C = la primera fila
	push bc			;8230   ; la esquina
	ld l,d			;8231   ; L = la ultima fila
	ld a,h			;8232   ; la ultima columna...
	sub b			;8233   ; ...menos la primera...
	ld h,a			;8234   ; ...H = ancho
	ld a,l			;8235   ; la ultima fila...
	sub c			;8236   ; ...menos la primera...
	ld l,a			;8237   ; ...L = alto
	push hl			;8238   ; se guardan
	ld hl,0c320h		;8239   ; la vista
	ld a,c			;823c   ; la primera fila...
	sub (hl)			;823d   ; ...menos la de la vista...
	ld e,a			;823e   ; ...E = fila en la pantalla
	inc hl			;823f   ; la columna de la vista
	ld a,b			;8240   ; la primera columna...
	sub (hl)			;8241   ; ...menos la de la vista...
	ld d,a			;8242   ; ...D = columna en la pantalla
	pop bc			;8243   ; BC = ancho y alto
	pop hl			;8244   ; HL = la esquina en el mapa
	ret			;8245   ; vuelve
recorta:		; E = max(E, H); D = min(D, H + L)
	ld a,h			;8246   ; el principio de la vista
	cp e			;8247   ; contra E
	jr c,L_824B		;8248   ; E mayor: se queda
	ld e,h			;824a   ; E = H
L_824B:
	ld a,h			;824b   ; el principio...
	add a,l			;824c   ; ...+ lo que se ve
	cp d			;824d   ; contra D
	jr nc,L_8251		;824e   ; D menor: se queda
	ld d,a			;8250   ; D = el final de la vista
L_8251:
	ret			;8251   ; vuelve
mapa_a_bloques:		; Si hay ancho (B) y alto (C), copia ese trozo del mapa (128 bloques por fila en 0x4000) a la tabla de bloques (32 por fila)
	xor a			;8252   ; 0
	cp b			;8253   ; ancho?
	ret p			;8254   ; nada
	cp c			;8255   ; alto?
	ret p			;8256   ; nada
	call punto_del_mapa		;8257   ; HL = en el mapa, DE = en la tabla
L_825A:
	push bc			;825a   ; el ancho...
	push hl			;825b   ; se guardan
	push de			;825c   ; los dos sitios
	ld c,b			;825d   ; ...a BC
	ld b,000h		;825e   ; B = 0
	ldir		;8260   ; una fila
	pop hl			;8262   ; la fila de la tabla...
	ld bc,00020h		;8263   ; ...+32
	add hl,bc			;8266   ; sumado
	ex de,hl			;8267   ; DE = la siguiente
	pop hl			;8268   ; la fila del mapa...
	ld bc,00080h		;8269   ; ...+128
	add hl,bc			;826c   ; sumado
	pop bc			;826d   ; ancho y alto
	dec c			;826e   ; una fila menos
	jr nz,L_825A		;826f   ; quedan
	ret			;8271   ; vuelve
punto_del_mapa:		; HL = 0x4000 + y * 128 + x (H = x, L = y): el bloque en el mapa; DE = 0xC318 + fila * 32 + columna (D, E): en la tabla de bloques
	ld a,h			;8272   ; A = x
	ld h,l			;8273   ; H = y
	ld l,000h		;8274   ; L = 0
	srl h		;8276   ; y * 128...
	rr l		;8278   ; en HL
	add a,l			;827a   ; ...+ x
	ld l,a			;827b   ; L
	jr nc,L_827F		;827c   ; sin acarreo
	inc h			;827e   ; acarreo
L_827F:
	ld a,040h		;827f   ; el mapa...
	add a,h			;8281   ; ...esta en 0x4000
	ld h,a			;8282   ; H
	push hl			;8283   ; se guarda
	ld l,e			;8284   ; la fila en la pantalla...
	ld h,000h		;8285   ; H = 0
	add hl,hl			;8287   ; ...x 32
	add hl,hl			;8288
	add hl,hl			;8289
	add hl,hl			;828a
	add hl,hl			;828b
	ld a,l			;828c   ; L
	add a,d			;828d   ; + la columna
	ld l,a			;828e   ; L
	jr nc,L_8292		;828f   ; sin acarreo
	inc h			;8291   ; acarreo
L_8292:
	ex de,hl			;8292   ; DE
	ld hl,(0c318h)		;8293   ; la tabla de este cuadro
	add hl,de			;8296   ; + lo de la pantalla
	ex de,hl			;8297   ; DE = en la tabla
	pop hl			;8298   ; HL = en el mapa
	ret			;8299   ; vuelve
bloques_a_cero:		; La tabla de bloques de este cuadro (0xC318) a 0 (32 x 18)
	ld hl,(0c318h)		;829a   ; la tabla
	ld e,l			;829d   ; DE = HL + 1
	ld d,h			;829e
	inc de			;829f
	ld bc,0023fh		;82a0   ; 576 bytes...
	ld (hl),000h		;82a3   ; ...a 0
	ldir		;82a5   ; copia
	ret			;82a7   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin identificar  0x82a8..0x82d2  (42 bytes)
DATA_82A8:
	defb 0afh,0b8h,0f0h,0b9h,0f0h,0cdh,072h,082h,0c5h,0d5h,048h,006h,000h,0cdh,0c3h,082h	; 82a8  ......r...H.....
	defb 0e1h,001h,020h,000h,009h,0ebh,0c1h,00dh,020h,0eeh,0c9h,078h,0b1h,0c8h,0d5h,0e1h	; 82b8  .. ..... ..x....
	defb 013h,00bh,078h,0b1h,036h,000h,0c8h,0edh,0b0h,0c9h	; 82c8  ..x.6.....

; ======================================================================
; CODIGO 0x82d2..0x8385  (179 bytes)
; ======================================================================


pinta_cambiados:		; Compara la tabla de bloques de este cuadro con la de la pagina que se pinta (0xC31C) y copia (HMMM 8 x 8) cada bloque que cambia (0x82F5): 30 columnas x 18 filas
	call paginas_bloques		;82d2   ; la pagina y el origen de los bloques
	ld de,(0c318h)		;82d5   ; la tabla de ahora
	ld hl,(0c31ch)		;82d9   ; la que hay en la pagina
	ld bc,01e12h		;82dc   ; 30 x 18
L_82DF:
	push bc			;82df   ; filas
L_82E0:
	ld a,(de)			;82e0   ; el bloque de ahora
	cp (hl)			;82e1   ; el de la pagina
	call nz,pinta_bloque		;82e2   ; distinto: se pinta
	inc de			;82e5   ; el siguiente
	inc hl			;82e6   ; en las dos
	djnz L_82E0		;82e7   ; la fila
	ld bc,00002h		;82e9   ; las dos columnas...
	ex de,hl			;82ec   ; DE...
	add hl,bc			;82ed   ; ...que no se ven
	ex de,hl			;82ee   ; en las dos
	add hl,bc			;82ef   ; en las dos
	pop bc			;82f0   ; filas
	dec c			;82f1   ; una fila menos
	jr nz,L_82DF		;82f2   ; quedan
	ret			;82f4   ; vuelve
pinta_bloque:		; Copia el bloque (A) de la pagina de los bloques a su sitio de la pantalla (DE en la tabla)
	push hl			;82f5   ; se guardan
	push de			;82f6
	push bc			;82f7
	call 0332ch		;82f8   ; -> motor bloque_a_punto_m | el bloque (A) a su punto en la pagina de bloques
	ld a,(0d682h)		;82fb   ; la fila de los bloques...
	add a,l			;82fe   ; ...se suma
	ld l,a			;82ff   ; L
	push hl			;8300   ; la fuente
	call bloque_a_puntos		;8301   ; DE = el punto en la pantalla
	pop hl			;8304   ; HL = el bloque
	ld bc,00808h		;8305   ; BC = ancho x alto (copia_hmmm)
	ld a,(0d681h)		;8308   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;830b   ; -> motor copia_hmmm_nucleo
	pop bc			;830e   ; se recuperan
	pop de			;830f
	pop hl			;8310
	ret			;8311   ; vuelve
bloque_en_pantalla:		; DE = la columna y la fila en la pantalla del sitio DE de la tabla
	xor a			;8312   ; sin acarreo
	ld hl,(0c318h)		;8313   ; la tabla
	ex de,hl			;8316   ; HL = el sitio
	sbc hl,de		;8317   ; menos la tabla
	call 03320h		;8319   ; -> motor punto_a_bloque | a columna y fila
	ex de,hl			;831c   ; DE
	ret			;831d   ; vuelve
bloque_a_puntos:		; DE = (x, y) en puntos del sitio DE de la tabla, +8 (el borde de la pantalla)
	call bloque_en_pantalla		;831e   ; columna y fila...
	ld a,008h		;8321   ; +8
	add a,d			;8323   ; sumado
	ld d,a			;8324   ; x
	ld a,008h		;8325   ; +8
	add a,e			;8327   ; sumado
	ld e,a			;8328   ; y
	ret			;8329   ; vuelve
paginas_bloques:		; 0xD680/0xD681 = las paginas para la copia y 0xD682/0xD683 = la fila de los bloques (0x871A)
	call paginas_de_ahora		;832a
	ld (0d680h),de		;832d   ; 0xD680 = las paginas
	ld (0d682h),hl		;8331   ; 0xD682 = el origen de los bloques
	ret			;8334   ; vuelve
jugador_nuevo:		; Si no viene de cargar (0xDD1E): el jugador (actor 0) desde la plantilla 0x8385, la vista a 0, la musica (0xC1C3 = 0x83A5) y el resto de la partida nueva
	ld a,(0dd1eh)		;8335   ; 0xDD1E
	or a			;8338   ; 0?
	ret nz			;8339   ; cargada: nada
	ld de,0c500h		;833a   ; el actor 0...
	ld hl,08385h		;833d   ; ...desde la plantilla...
	ld bc,00020h		;8340   ; ...32 bytes
	ldir		;8343   ; copia
	ld hl,00000h		;8345   ; 0
	ld (0c320h),hl		;8348   ; la vista a (0, 0)
	ld a,00fh		;834b   ; 15
	ld (0c337h),a		;834d   ; 0xC337 = 15
	ld a,0ffh		;8350   ; 0xFF
	ld (0c1bah),a		;8352   ; 0xC1BA = 0xFF: sin musica de sala
	ld hl,083a5h		;8355   ; 0x83A5
	ld (0c1c3h),hl		;8358   ; 0xC1C3 = 0x83A5
	xor a			;835b   ; 0
	ld (0c1a2h),a		;835c   ; 0xC1A2 = 0
	ld (0c207h),a		;835f   ; 0xC207 = 0
	dec a			;8362   ; 0xFF
	ld (0c1c6h),a		;8363   ; 0xC1C6 = 0xFF
	ld (0c1c7h),a		;8366   ; 0xC1C7 = 0xFF
	ld a,002h		;8369   ; 2
	ld (0c1b8h),a		;836b   ; 0xC1B8 c1b8 = A (2: al estado 1)
	xor a			;836e   ; 0
	ld (0c21ch),a		;836f   ; 0xC21C = 0
	ld (0c21eh),a		;8372   ; 0xC21E = 0
	ld hl,0c508h		;8375   ; +8 y +9 del jugador...
	ld de,0c1bfh		;8378   ; ...a 0xC1BF
	ld bc,00002h		;837b   ; 2 bytes
	ldir		;837e   ; copia
	ld hl,0c1bfh		;8380   ; 0xC1BF...
	inc (hl)			;8383   ; ...+1
	ret			;8384   ; vuelve

; ----------------------------------------------------------------------
; DATOS jugador_plantilla: El actor 0 (el jugador) de una partida nueva: 32
;   bytes que 0x8335 copia a 0xC500 (tipo 1, +8/+9 = 0x0D/0x04, +0A/+0B =
;   0x0D/0x04, +0F = 2, +15 = 4, +16 = 0x22)
;   0x8385..0x83a5  (32 bytes)
DATA_jugador_plantilla:
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; 8385  ........
	defb 00dh,004h,00dh,004h,000h,000h,000h,002h	; 838d  ........
	defb 000h,000h,000h,000h,000h,004h,022h,000h	; 8395  ......".
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 839d  ........

; ----------------------------------------------------------------------
; DATOS musica_inicial: Lo que 0x8335 pone en 0xC1C3 (la musica de la sala) en
;   una partida nueva: 12 bytes
;   0x83a5..0x83b1  (12 bytes)
DATA_musica_inicial:
	defb 000h,000h,00fh,04bh	; 83a5
	defb 000h,000h,000h,000h	; 83a9
	defb 008h,042h,000h,000h	; 83ad

; ======================================================================
; CODIGO 0x83b1..0x86e2  (817 bytes)
; ======================================================================


tras_combate_actores:		; Al volver del combate: cuenta los actores de tipo 8 (0x83D8), quita del mapa a los enemigos del combate (0x840C); sin la bandera 0x1104: 0x3B98, la variable 0x2035 = 0xC2A7 y el sonido 0x50 por el canal 0
	call cuenta_tipo_8		;83b1   ; los de tipo 8
	call combate_quita		;83b4   ; los del combate
	ld de,01104h		;83b7   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;83ba   ; -> motor lee_variable
	and a			;83bd   ; puesta?
	jr z,L_83C5		;83be   ; no
	xor a			;83c0   ; 0
	ld (0c2a7h),a		;83c1   ; 0xC2A7 = 0
	ret			;83c4   ; vuelve
L_83C5:
	call 03b98h		;83c5   ; -> motor L_3B98 | 0x3B98
	ld a,(0c2a7h)		;83c8   ; A = el valor (pon_variable)
	ld de,02035h		;83cb   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;83ce   ; -> motor pon_variable | la variable 0x2035 = 0xC2A7
	ld a,050h		;83d1   ; el sonido 0x50...
	ld c,000h		;83d3   ; ...por el canal 0
	jp 011bdh		;83d5   ; -> motor L_11BD | se pide
cuenta_tipo_8:		; Pasa los 15 actores (0xC520-): con los de tipo 8 llama 0x9493 y los cuenta en C; si no hay ninguno y 0xC801 no es 0x3C, la bandera 0x103C a 0
	ld ix,0c520h		;83d8   ; IX = el actor 1
	ld b,00fh		;83dc   ; 15 actores
	ld c,000h		;83de   ; C = 0: ninguno
L_83E0:
	ld a,(ix+000h)		;83e0   ; el tipo
	cp 008h		;83e3   ; 8?
	call z,tipo_8_cuenta		;83e5   ; si: 0x9493
	ld de,00020h		;83e8   ; el siguiente...
	add ix,de		;83eb   ; ...+32
	djnz L_83E0		;83ed   ; quedan
	jr tipo_8_ninguno		;83ef   ; acabado
tipo_8_cuenta:		; 0x9493 con el actor IX y C + 1
	push bc			;83f1   ; se guardan
	push ix		;83f2
	call L_9493		;83f4   ; el actor de tipo 8
	pop ix		;83f7   ; se recuperan
	pop bc			;83f9
	inc c			;83fa   ; uno mas
	ret			;83fb   ; vuelve
tipo_8_ninguno:		; Si no hubo ninguno de tipo 8 y 0xC801 no es 0x3C: la bandera 0x103C a 0
	ld a,c			;83fc   ; cuantos
	or a			;83fd   ; 0?
	ret nz			;83fe   ; alguno: vuelve
	ld a,(0c801h)		;83ff   ; 0xC801
	cp 03ch		;8402   ; 0x3C?
	ret z			;8404   ; si: vuelve
	xor a			;8405   ; A = el valor (pon_variable)
	ld de,0103ch		;8406   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;8409   ; -> motor pon_variable | la bandera 0x103C a 0
combate_quita:		; Si el combate tenia enemigos (0xC800 o 0xCA40): el jugador vuelve a su sitio de antes (0x8450) y cada uno de los dos (0x8420) se quita del mapa
	ld a,(0c800h)		;840c   ; el primer enemigo del combate
	ld hl,0ca40h		;840f   ; el segundo
	or (hl)			;8412   ; alguno?
	ret z			;8413   ; ninguno: vuelve
	call jugador_a_antes		;8414   ; el jugador donde estaba
	ld hl,0c800h		;8417   ; el primero
	call enemigo_quita		;841a   ; se quita
	ld hl,0ca40h		;841d   ; el segundo
enemigo_quita:		; HL = un enemigo del combate (0xC800 o 0xCA40): si +0 no es 0 y +20 es 0, los dos primeros bytes a 0; si no, 0xC2A7 (0x8462) y el actor del mapa (+0, menos de 16) con +0E = 16 y, si es de tipo 4 o mas y no 5, el bit 3 de su +2 (ya no choca)
	ld a,(hl)			;8420   ; el actor del mapa
	and a			;8421   ; 0?
	ret z			;8422   ; ninguno: vuelve
	ld bc,00020h		;8423   ; +32...
	add hl,bc			;8426   ; sumado
	ld a,(hl)			;8427   ; A = +20
	and a			;8428   ; 0?
	sbc hl,bc		;8429   ; HL otra vez
	and a			;842b   ; (el and)
	jr z,dos_a_cero		;842c   ; 0: se borran los dos bytes
	call c2a7_pon		;842e   ; 0xC2A7
	ld a,(hl)			;8431   ; el actor del mapa...
	ld (hl),000h		;8432   ; ...y se borra
	cp 010h		;8434   ; 16 o mas...
	ret nc			;8436   ; ...no es un actor
	call 03350h		;8437   ; -> motor actor | HL = el actor
	push hl			;843a   ; IY = el actor
	pop iy		;843b
	ld a,010h		;843d   ; 16
	ld (iy+00eh),a		;843f   ; +0E = 16
	ld a,(iy+000h)		;8442   ; el tipo
	cp 004h		;8445   ; menos de 4...
	ret c			;8447   ; ...nada mas
	cp 005h		;8448   ; 5...
	ret z			;844a   ; ...tampoco
	set 3,(iy+002h)		;844b   ; el bit 3 de +2: ya no choca
	ret			;844f   ; vuelve
jugador_a_antes:		; El sitio de antes del jugador (+10/+11) otra vez en +8/+9
	ld hl,0c510h		;8450   ; +10 del jugador...
	ld de,0c508h		;8453   ; ...a +8
	ld bc,00002h		;8456   ; 2 bytes
	ldir		;8459   ; copia
	ret			;845b   ; vuelve
dos_a_cero:		; (HL) y (HL+1) a 0
	ld (hl),000h		;845c   ; el primero
	inc hl			;845e   ; el segundo
	ld (hl),000h		;845f   ; a 0
	ret			;8461   ; vuelve
c2a7_pon:		; Si 0xC2A7 es 0, toma el byte siguiente a HL
	ld a,(0c2a7h)		;8462   ; 0xC2A7
	and a			;8465   ; 0?
	ret nz			;8466   ; ya tiene: vuelve
	inc hl			;8467   ; HL + 1
	ld a,(hl)			;8468   ; el byte
	ld (0c2a7h),a		;8469   ; 0xC2A7 = el byte
	dec hl			;846c   ; HL
	ret			;846d   ; vuelve
actores_pinta:		; Los actores a la tabla de bloques: paginas (0x870F), la lista de los que se ven ordenada (0x8581) y, si hay alguno, los de detras (0x8494) y cada uno (0x84B8 con A = 0)
	call paginas_actores		;846e   ; paginas y origen
	call actores_lista		;8471   ; la lista ordenada
	ld a,(0d68ch)		;8474   ; cuantos en la lista
	and a			;8477   ; 0?
	ret z			;8478   ; ninguno: vuelve
	push af			;8479   ; se guarda
	call actores_detras		;847a   ; los de detras
	pop af			;847d   ; cuantos
	ld b,a			;847e   ; B = cuantos
	ld hl,0d690h		;847f   ; la lista
L_8482:
	ld e,(hl)			;8482   ; la direccion del actor...
	inc hl			;8483
	ld d,(hl)			;8484   ; ...en DE
	inc hl			;8485
	push hl			;8486   ; se guardan
	push bc			;8487   ; la cuenta
	push de			;8488   ; el actor...
	pop ix		;8489   ; ...a IX
	xor a			;848b   ; A = 0
	call actor_a_bloques		;848c   ; se pinta
	pop bc			;848f   ; la cuenta
	pop hl			;8490   ; la lista
	djnz L_8482		;8491   ; quedan
	ret			;8493   ; vuelve
actores_detras:		; Si 0xC1CA esta puesto: recorre la lista hacia atras y pinta (0x84B8 con A = 1) los actores para los que 0xA4B5 da acarreo
	ld b,a			;8494   ; B = cuantos
	ld a,(0c1cah)		;8495   ; 0xC1CA
	and a			;8498   ; 0?
	ret z			;8499   ; no: vuelve
	ld a,b			;849a   ; cuantos...
	add a,a			;849b   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0d690h		;849c   ; la lista
	call 009f5h		;849f   ; -> motor suma_a_hl_m
L_84A2:
	dec hl			;84a2   ; hacia atras
	ld d,(hl)			;84a3   ; el actor...
	dec hl			;84a4
	ld e,(hl)			;84a5   ; ...en DE
	push hl			;84a6   ; se guardan
	push bc			;84a7   ; la cuenta
	push de			;84a8   ; el actor...
	pop ix		;84a9   ; ...a IX
	call L_A4B5		;84ab   ; toca?
	ld a,001h		;84ae   ; A = 1
	call c,actor_a_bloques		;84b0   ; si: se pinta
	pop bc			;84b3   ; la cuenta
	pop hl			;84b4   ; la lista
	djnz L_84A2		;84b5   ; quedan
	ret			;84b7   ; vuelve
actor_a_bloques:		; Pinta el actor IX en la tabla de bloques, bloque a bloque (B columnas x C filas que da 0x9449): 0xD6E0 = A, la columna en 0xD682 y la fila en 0xD683 relativas
	ld (0d6e0h),a		;84b8   ; 0xD6E0 = A
	ld hl,00000h		;84bb   ; 0
	ld (0d681h),hl		;84be   ; 0xD681/0xD682 = 0
	xor a			;84c1   ; 0
	ld (0d683h),a		;84c2   ; 0xD683 = 0
	call L_9449		;84c5   ; B y C: el tamano en bloques
L_84C8:
	push bc			;84c8   ; se guarda
	call actor_un_bloque		;84c9   ; un bloque
	pop bc			;84cc   ; la cuenta
	ld hl,0d683h		;84cd   ; 0xD683...
	inc (hl)			;84d0   ; ...+1
	ld hl,0d682h		;84d1   ; 0xD682...
	inc (hl)			;84d4   ; ...+1
	djnz L_84C8		;84d5   ; la fila
	ld (hl),000h		;84d7   ; 0xD682 = 0
	dec hl			;84d9   ; 0xD681...
	inc (hl)			;84da   ; ...+1
	call L_9444		;84db   ; B otra vez
	dec c			;84de   ; una fila menos
	jr nz,L_84C8		;84df   ; quedan
	ret			;84e1   ; vuelve
actor_un_bloque:		; Un bloque del actor: 0xD6E1 segun 0xA4BA (con 0xD6E0); si cae en la pantalla (0x8639), su punto (0xD684) y lo pinta (0x8533); marca el sitio en la tabla (0xFF, o 0xFE/0xFF+1 con 0xC1A4)
	ld a,(0d6e0h)		;84e2   ; 0xD6E0
	and a			;84e5   ; 0?
	jr z,L_84F1		;84e6   ; si
	ld hl,(0d681h)		;84e8   ; HL = 0xD681 tr_paginas+1 (trabajo: las paginas y la operacion de la copia de bloques)
	call L_A4BA		;84eb   ; 0xA4BA
	ret nc			;84ee   ; sin acarreo: vuelve
	jr L_8500		;84ef   ; y sigue con 0
L_84F1:
	ld hl,(0d681h)		;84f1   ; HL = 0xD681 tr_paginas+1 (trabajo: las paginas y la operacion de la copia de bloques)
	call L_A4BA		;84f4   ; 0xA4BA
	jr nc,L_8500		;84f7   ; sin acarreo: 0
	ld hl,0d6e1h		;84f9   ; 0xD6E1...
	ld (hl),001h		;84fc   ; ...= 1
	jr L_8505		;84fe   ; y sigue
L_8500:
	ld hl,0d6e1h		;8500   ; 0xD6E1...
	ld (hl),000h		;8503   ; ...= 0
L_8505:
	call bloque_en_vista		;8505   ; en la pantalla?
	ret z			;8508   ; no: vuelve
	ld hl,(0d686h)		;8509   ; columna y fila...
	add hl,hl			;850c   ; ...x 8
	add hl,hl			;850d
	add hl,hl			;850e
	ld bc,00808h		;850f   ; + 8 y 8
	add hl,bc			;8512   ; sumado
	ld (0d684h),hl		;8513   ; 0xD684 = el punto
	call bloque_actor_pinta		;8516   ; se pinta
	ld hl,(0d688h)		;8519   ; el sitio en la tabla
	ld a,(0c1a4h)		;851c   ; 0xC1A4
	and a			;851f   ; 0?
	jr nz,L_8525		;8520   ; no
	ld (hl),0ffh		;8522   ; 0xFF
	ret			;8524   ; vuelve
L_8525:
	call marca_siguiente		;8525   ; B = la marca
	ld (hl),b			;8528   ; en la tabla
	ret			;8529   ; vuelve
marca_siguiente:		; B = 0xFE si (HL) es 0 o 0xFE; si no, 0xFF
	ld a,(hl)			;852a   ; el sitio
	and a			;852b   ; 0?
	ld b,0feh		;852c   ; 0xFE
	ret z			;852e   ; 0: 0xFE
	cp b			;852f   ; 0xFE?
	ret z			;8530   ; si: 0xFE
	inc b			;8531   ; 0xFF
	ret			;8532   ; vuelve
bloque_actor_pinta:		; El bloque de la tabla bajo el actor (0x8668) decide como se pinta: el dibujo del actor encima (0x856C) y el fondo (0x86D4) segun 0xC330, 0xD6E1 y 0xC1A4
	call bloque_de_tabla		;8533   ; el bloque de la tabla
	ld b,a			;8536   ; B = el bloque
	ld a,(0c1a4h)		;8537   ; 0xC1A4
	and a			;853a   ; 0?
	ld a,b			;853b   ; A = el bloque
	jr z,L_854E		;853c   ; 0
	call bloque_contra_c330		;853e   ; contra 0xC330
	jr c,L_8565		;8541   ; acarreo
	cp 0feh		;8543   ; 0xFE o mas?
	jr c,actor_dibujo		;8545   ; no
	inc a			;8547   ; +2: 0xFE da 0
	inc a			;8548
	call nz,bloque_bajo_actor		;8549   ; si no, 0x8683
	jr L_855A		;854c   ; y sigue
L_854E:
	call bloque_contra_c330		;854e   ; contra 0xC330
	jr c,L_8565		;8551   ; acarreo
	cp 0ffh		;8553   ; 0xFF?
	jr nz,actor_dibujo		;8555   ; no
	call bloque_bajo_actor		;8557   ; 0x8683
L_855A:
	ld hl,0c330h		;855a   ; 0xC330
	cp (hl)			;855d   ; contra el bloque
	call actor_dibujo		;855e   ; el dibujo
	call c,fondo_copia		;8561   ; si es menor, el fondo
	ret			;8564   ; vuelve
L_8565:
	call actor_dibujo		;8565   ; el dibujo
	call fondo_copia		;8568   ; el fondo
	ret			;856b   ; vuelve
actor_dibujo:		; El dibujo del bloque del actor (0x8695) copiado a su punto (0x86B9)
	push af			;856c   ; se guarda
	call actor_dibujo_de		;856d   ; el dibujo
	call dibujo_copia		;8570   ; se copia
	pop af			;8573   ; A
	ret			;8574   ; vuelve
bloque_contra_c330:		; Si 0xD6E1 es 0: compara el bloque A con 0xC330 (acarreo si es menor)
	ld b,a			;8575   ; B = el bloque
	ld a,(0d6e1h)		;8576   ; 0xD6E1
	and a			;8579   ; 0?
	ret nz			;857a   ; no: vuelve
	ld a,b			;857b   ; A = el bloque
	ld hl,0c330h		;857c   ; 0xC330
	cp (hl)			;857f   ; compara
	ret			;8580   ; vuelve
actores_lista:		; La lista de los actores que se ven (0x85E8), ordenada por su fila (0x858B) y dejada en parejas (0x85D0)
	call actores_visibles		;8581   ; la lista
	call lista_ordena		;8584   ; ordenada
	call lista_sin_fila		;8587   ; sin la fila
	ret			;858a   ; vuelve
lista_ordena:		; Ordena la lista de 0xD690 (3 bytes: fila, actor) de menor a mayor fila: cuantos - 1 pasadas, cada una lleva el mayor de lo que queda al final (con 0xD68D de intercambio)
	ld a,(0d68ch)		;858b   ; cuantos
	and a			;858e   ; 0?
	ret z			;858f   ; ninguno
	dec a			;8590   ; menos 1
	ret z			;8591   ; uno: ya esta
	ld b,a			;8592   ; B = pasadas
L_8593:
	push bc			;8593   ; se guarda
	ld hl,0d690h		;8594   ; la lista
	ld a,(hl)			;8597   ; la fila del primero
	ld c,001h		;8598   ; C = 1
	ld d,000h		;859a   ; D = 0: el primero
L_859C:
	inc hl			;859c   ; la siguiente entrada...
	inc hl			;859d
	inc hl			;859e
	cp (hl)			;859f   ; ...su fila contra la mayor
	jr nc,L_85A4		;85a0   ; no es mayor
	ld d,c			;85a2   ; D = esta
	ld a,(hl)			;85a3   ; A = su fila
L_85A4:
	inc c			;85a4   ; la siguiente
	djnz L_859C		;85a5   ; quedan
	ld a,d			;85a7   ; la mayor...
	add a,a			;85a8   ; ...x 3
	add a,d			;85a9   ; A = lo que se suma a HL (suma_a_hl)
	ex de,hl			;85aa   ; DE = la ultima mirada
	ld hl,0d690h		;85ab   ; la lista
	call 009f5h		;85ae   ; -> motor suma_a_hl_m | HL = la mayor
	push de			;85b1   ; se guardan
	push hl			;85b2
	push de			;85b3   ; DE = la ultima
	ld de,0d68dh		;85b4   ; la mayor...
	ld bc,00003h		;85b7   ; ...3 bytes...
	ldir		;85ba   ; ...a 0xD68D
	pop hl			;85bc   ; la ultima
	pop de			;85bd   ; a la de la mayor
	ld bc,00003h		;85be   ; 3 bytes
	ldir		;85c1   ; copia
	ld hl,0d68dh		;85c3   ; la mayor...
	pop de			;85c6   ; ...a la ultima
	ld bc,00003h		;85c7   ; 3 bytes
	ldir		;85ca   ; copia
	pop bc			;85cc   ; la cuenta
	djnz L_8593		;85cd   ; otra pasada
	ret			;85cf   ; vuelve
lista_sin_fila:		; Deja en 0xD690 solo las direcciones de los actores (quita la fila de cada entrada de 3 bytes)
	ld hl,0d690h		;85d0   ; desde la lista
	ld de,0d690h		;85d3   ; a la lista
	ld a,(0d68ch)		;85d6   ; cuantos
	and a			;85d9   ; 0?
	ret z			;85da   ; ninguno
	ld b,a			;85db   ; B = cuantos
L_85DC:
	inc hl			;85dc   ; se salta la fila
	ld a,(hl)			;85dd   ; la direccion...
	ld (de),a			;85de   ; ...copiada
	inc hl			;85df   ; el byte alto
	inc de			;85e0
	ld a,(hl)			;85e1
	ld (de),a			;85e2   ; copiado
	inc hl			;85e3
	inc de			;85e4   ; siguiente
	djnz L_85DC		;85e5   ; quedan
	ret			;85e7   ; vuelve
actores_visibles:		; Pasa los 16 actores: los que tienen tipo y no el bit 6 de +1D entran en la lista de 0xD690 con su fila de abajo (+8 mas el alto de +16, menos 1; 0 para los de tipo 7) y su direccion; 0xD68C = cuantos
	xor a			;85e8   ; 0
	ld (0d68ch),a		;85e9   ; 0xD68C = 0
	ld hl,0c500h		;85ec   ; el actor 0
	ld de,0d690h		;85ef   ; la lista
	ld b,010h		;85f2   ; 16 actores
L_85F4:
	push bc			;85f4   ; se guarda
	ld a,(hl)			;85f5   ; el tipo
	and a			;85f6   ; 0?
	jr z,L_862C		;85f7   ; vacio
	push hl			;85f9   ; el actor
	ld bc,0001dh		;85fa   ; +1D...
	add hl,bc			;85fd   ; sumado
	bit 6,(hl)		;85fe   ; ...bit 6
	pop hl			;8600   ; el actor
	jr nz,L_862C		;8601   ; puesto: no se ve
	cp 007h		;8603   ; tipo 7?
	jr z,L_8634		;8605   ; fila 0
	ld bc,00008h		;8607   ; +8...
	add hl,bc			;860a   ; sumado
	ld a,(hl)			;860b   ; la fila
	push af			;860c   ; se guarda
	ld bc,0000eh		;860d   ; +16...
	add hl,bc			;8610   ; sumado
	ld a,(hl)			;8611   ; el tamano...
	and 00fh		;8612   ; ...el alto
	pop bc			;8614   ; B = la fila
	add a,b			;8615   ; fila + alto...
	dec a			;8616   ; ...menos 1
	ld (de),a			;8617   ; a la lista
	inc de			;8618   ; siguiente
	ld bc,00016h		;8619   ; 22...
	xor a			;861c   ; sin acarreo
	sbc hl,bc		;861d   ; ...atras: el actor
L_861F:
	ex de,hl			;861f   ; a HL
	ld (hl),e			;8620   ; la direccion...
	inc hl			;8621
	ld (hl),d			;8622   ; ...a la lista
	inc hl			;8623
	ex de,hl			;8624   ; DE
	ld a,(0d68ch)		;8625   ; cuantos...
	inc a			;8628   ; ...+1
	ld (0d68ch),a		;8629   ; 0xD68C lista_cuantos = A (cuantos actores hay en la lista de 0xD690)
L_862C:
	ld bc,00020h		;862c   ; el siguiente...
	add hl,bc			;862f   ; ...+32
	pop bc			;8630   ; la cuenta
	djnz L_85F4		;8631   ; quedan
	ret			;8633   ; vuelve
L_8634:
	xor a			;8634   ; 0
	ld (de),a			;8635   ; fila 0
	inc de			;8636   ; siguiente
	jr L_861F		;8637   ; y sigue
bloque_en_vista:		; El bloque (0xD681/0xD682) del actor IX (+0A columna, +0B fila): si cae en la pantalla (30 x 18), 0xD686 = columna y fila y NZ; si no, 0xD686 = 0xFFFF y Z
	ld hl,(0d681h)		;8639   ; el bloque relativo
	ld e,(ix+00ah)		;863c   ; +0A: la columna
	ld a,l			;863f   ; L...
	add a,e			;8640   ; ...+ columna
	ld l,a			;8641   ; L
	ld d,(ix+00bh)		;8642   ; +0B: la fila
	ld a,h			;8645   ; H...
	add a,d			;8646   ; ...+ fila
	ld h,a			;8647   ; H
	ld a,h			;8648   ; A = H
	and a			;8649   ; negativo?
	jp m,L_8660		;864a   ; fuera
	cp 01eh		;864d   ; 30 o mas?
	jr nc,L_8660		;864f   ; fuera
	ld a,l			;8651   ; A = L
	and a			;8652   ; negativo?
	jp m,L_8660		;8653   ; fuera
	cp 012h		;8656   ; 18 o mas?
	jr nc,L_8660		;8658   ; fuera
	ld (0d686h),hl		;865a   ; 0xD686 = el sitio
	xor a			;865d   ; 0...
	inc a			;865e   ; ...+1: NZ
	ret			;865f   ; vuelve
L_8660:
	ld hl,0ffffh		;8660   ; 0xFFFF...
	ld (0d686h),hl		;8663   ; ...a 0xD686
	xor a			;8666   ; Z
	ret			;8667   ; vuelve
bloque_de_tabla:		; A = el bloque de la tabla de este cuadro en la fila y columna de 0xD686/0xD687; 0xD688 = su sitio
	ld a,(0d686h)		;8668   ; la fila...
	add a,a			;866b   ; ...x 4
	add a,a			;866c
	ld l,a			;866d   ; L
	ld h,000h		;866e   ; H = 0
	add hl,hl			;8670   ; ...x 32 en total
	add hl,hl			;8671
	add hl,hl			;8672
	ld a,(0d687h)		;8673   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;8676   ; -> motor suma_a_hl_m | + la columna
	ex de,hl			;8679   ; DE
	ld hl,(0c318h)		;867a   ; HL = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	add hl,de			;867d   ; sumado
	ld a,(hl)			;867e   ; el bloque
	ld (0d688h),hl		;867f   ; 0xD688 = su sitio
	ret			;8682   ; vuelve
bloque_bajo_actor:		; El bloque del mapa bajo el bloque del actor (+8/+9 mas 0xD681/0xD682), por 0x939D
	ld hl,0d681h		;8683   ; lo relativo
	ld a,(ix+008h)		;8686   ; +8...
	add a,(hl)			;8689   ; ...+ lo relativo
	ld e,a			;868a   ; E
	inc hl			;868b   ; el otro
	ld a,(ix+009h)		;868c   ; +9...
	add a,(hl)			;868f   ; ...+ lo relativo
	ld d,a			;8690   ; D
	ex de,hl			;8691   ; HL
	jp L_939D		;8692   ; al mapa
actor_dibujo_de:		; HL = el dibujo del bloque 0xD683 del actor: de su lista +13/+14, en la entrada que dan +15 y +0F (la mitad con el bit 7 de +1D) por 0x3347
	bit 7,(ix+01dh)		;8695   ; bit 7 de +1D?
	jr z,L_86A2		;8699   ; no
	ld b,(ix+00fh)		;869b   ; +0F...
	srl b		;869e   ; ...la mitad
	jr L_86A5		;86a0   ; y sigue
L_86A2:
	ld b,(ix+00fh)		;86a2   ; +0F
L_86A5:
	ld a,(ix+015h)		;86a5   ; +15
	call 03347h		;86a8   ; -> motor L_3347 | la entrada
	ld hl,0d683h		;86ab   ; el bloque...
	add a,(hl)			;86ae   ; A = lo que se suma a HL (suma_a_hl)
	ld l,(ix+013h)		;86af   ; la lista...
	ld h,(ix+014h)		;86b2   ; ...+13/+14
	call 009f5h		;86b5   ; -> motor suma_a_hl_m | HL = el dibujo
	ret			;86b8   ; vuelve
dibujo_copia:		; Copia el dibujo HL (bit 7: de la fila 0x80; si no, 0x50 y 2) al punto 0xD684 (8 x 8 con LMMM, 0x86F9)
	bit 7,h		;86b9   ; bit 7?
	ld bc,05002h		;86bb   ; 0x50 y 2
	jr z,L_86C3		;86be   ; no
	ld bc,08000h		;86c0   ; 0x80 y 0
L_86C3:
	res 7,h		;86c3   ; sin el bit 7
	push bc			;86c5   ; se guarda
	call 03320h		;86c6   ; -> motor punto_a_bloque | a su punto
	pop bc			;86c9   ; las filas
	ld a,b			;86ca   ; la fila...
	add a,l			;86cb   ; ...se suma
	ld l,a			;86cc   ; L
	ld a,c			;86cd   ; A = C
	ld de,(0d684h)		;86ce   ; DE = el destino
	jr $+39		;86d2   ; a 0x86F9
fondo_copia:		; El bloque de fondo (A) a su punto: de la fila 0xD6E3, al punto 0xD684 (0x8706)
	call 0332ch		;86d4   ; -> motor bloque_a_punto_m | su punto
	ld a,(0d6e3h)		;86d7   ; la fila...
	add a,l			;86da   ; ...se suma
	ld l,a			;86db   ; L
	ld de,(0d684h)		;86dc   ; DE = el destino
	jr $+38		;86e0   ; a 0x8706

; ----------------------------------------------------------------------
; DATOS sin_trazar_86E2: 23 bytes de codigo que el trazado no alcanza (nadie
;   salta aqui): call 0x332C, ld a,(0xD6E2), add a,l, ld l,a, ld de,(0xD684),
;   jr y una copia HMMM 8 x 8 (jp 0x0F0C): como 0x86D4 pero con HMMM
;   0x86e2..0x86f9  (23 bytes)
DATA_sin_trazar_86E2:
	defb 0cdh,02ch,033h,03ah,0e2h,0d6h,085h,06fh,0edh,05bh,084h,0d6h,018h,000h,03ah,08bh	; 86e2  .,3:...o.[....:.
	defb 0d6h,001h,008h,008h,0c3h,00ch,00fh	; 86f2

; ======================================================================
; CODIGO 0x86f9..0x873e  (69 bytes)
; ======================================================================


copia_8x8_tinta:		; Copia 8 x 8 con LMMM (0x0F92): las paginas de 0xD68A con la de la fuente cambiada por A (bits 0-1 a 6-7)
	rrca			;86f9   ; los bits 0-1...
	rrca			;86fa   ; ...a 6-7
	and 0c0h		;86fb   ; solo esos
	ld c,a			;86fd   ; C
	ld a,(0d68ah)		;86fe   ; las paginas
	and 03fh		;8701   ; sin la fuente
	or c			;8703   ; con la nueva
	jr L_8709		;8704   ; y copia
copia_8x8_fondo:		; Copia 8 x 8 con LMMM y las paginas de 0xD68A
	ld a,(0d68ah)		;8706   ; las paginas
L_8709:
	ld bc,00808h		;8709   ; BC = ancho x alto (copia_lmmm)
	jp 00f92h		;870c   ; -> motor copia_lmmm_nucleo | copia
paginas_actores:		; 0xD68A = las paginas y 0xD6E2 = el origen de los dibujos (0x871A)
	call paginas_de_ahora		;870f
	ld (0d68ah),de		;8712   ; 0xD68A = las paginas
	ld (0d6e2h),hl		;8716   ; 0xD6E2 = el origen
	ret			;8719   ; vuelve
paginas_de_ahora:		; DE = las paginas para copiar (tabla 0x873E por la pagina que se ve, +2 si 0xC326 es 3); HL = el origen de los bloques (0x4000, o 0xF0B0 si 0xC326 es 1)
	ld a,(0c326h)		;871a   ; 0xC326
	cp 003h		;871d   ; 3?
	ld a,002h		;871f   ; 2
	jr z,L_8724		;8721   ; si: 2
	xor a			;8723   ; 0
L_8724:
	ld hl,0c028h		;8724   ; la pagina que se ve
	add a,(hl)			;8727   ; A = la entrada (palabra_de_tabla)
	ld hl,0873eh		;8728   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;872b   ; -> motor palabra_de_tabla_m
	push hl			;872e   ; se guarda
	ld a,(0c326h)		;872f   ; 0xC326
	cp 001h		;8732   ; 1?
	ld hl,04000h		;8734   ; 0x4000
	jr nz,L_873C		;8737   ; no
	ld hl,0f0b0h		;8739   ; 0xF0B0
L_873C:
	pop de			;873c   ; DE = las paginas
	ret			;873d   ; vuelve

; ----------------------------------------------------------------------
; DATOS paginas_copia: Las paginas y la operacion para copiar los bloques, por
;   la pagina que se ve (+2 con 0xC326 = 3): 0x0698, 0x0288, 0x07D8, 0x03C8
;   0x873e..0x8746  (8 bytes)
DATA_paginas_copia:
	defw 00698h,00288h,007d8h,003c8h	; 873e

; ======================================================================
; CODIGO 0x8746..0x88e6  (416 bytes)
; ======================================================================


L_8746:
	ld a,(0c317h)		;8746
	rra			;8749
	ret nc			;874a
	ld hl,(0ae0ah)		;874b
L_874E:
	ld a,(hl)			;874e
	cp 0ffh		;874f
	ret z			;8751
	inc hl			;8752
	inc hl			;8753
	ld e,(hl)			;8754
	inc hl			;8755
	ld d,(hl)			;8756
	inc hl			;8757
	ld c,(hl)			;8758
	inc hl			;8759
	ld b,(hl)			;875a
	inc hl			;875b
	push hl			;875c
	call L_8763		;875d
	pop hl			;8760
	jr L_874E		;8761
L_8763:
	push bc			;8763
	push de			;8764
L_8765:
	push bc			;8765
	push de			;8766
	call L_8776		;8767
	pop de			;876a
	inc d			;876b
	pop bc			;876c
	djnz L_8765		;876d
	pop de			;876f
	inc e			;8770
	pop bc			;8771
	dec c			;8772
	jr nz,L_8763		;8773
	ret			;8775
L_8776:
	ld hl,(0c320h)		;8776   ; HL = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ld a,d			;8779
	sub h			;877a
	ret c			;877b
	ld d,a			;877c
	ld a,e			;877d
	sub l			;877e
	ret c			;877f
	ld e,a			;8780
	cp 012h		;8781
	ret nc			;8783
	ld a,d			;8784
	cp 01eh		;8785
	ret nc			;8787
	ex de,hl			;8788
	push hl			;8789
	add hl,hl			;878a
	add hl,hl			;878b
	add hl,hl			;878c
	ld bc,00808h		;878d
	add hl,bc			;8790
	ex de,hl			;8791
	ld a,(0c028h)		;8792   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;8795
	ld b,a			;8797
	ld a,05ch		;8798
	ld c,00fh		;879a
	call 03783h		;879c   ; -> motor letra_fuente_1_nucleo
	pop hl			;879f
	ld a,h			;87a0   ; A = lo que se suma a HL (suma_a_hl)
	ld h,000h		;87a1
	add hl,hl			;87a3
	add hl,hl			;87a4
	add hl,hl			;87a5
	add hl,hl			;87a6
	add hl,hl			;87a7
	call 009f5h		;87a8   ; -> motor suma_a_hl_m
	ld de,(0c318h)		;87ab   ; DE = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	add hl,de			;87af
	ld (hl),0ffh		;87b0
	ret			;87b2
L_87B3:
	ld ix,0c500h		;87b3
	call L_87BB		;87b7
	ret			;87ba
L_87BB:
	call L_883D		;87bb
	ld (ix+00ch),l		;87be
	ld (ix+00dh),h		;87c1
	bit 5,(ix+01dh)		;87c4
	call z,L_9135		;87c8
	inc (ix+004h)		;87cb
	call L_91C3		;87ce
	ld (0d684h),hl		;87d1   ; 0xD684 tr_punto = HL (trabajo: el punto (x, y) donde se pinta el bloque)
	call L_91D5		;87d4
	call L_87F9		;87d7
	jr nc,L_87E5		;87da
	ld hl,(0d680h)		;87dc   ; HL = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	ld (ix+008h),l		;87df
	ld (ix+009h),h		;87e2
L_87E5:
	call L_87F2		;87e5
	call L_8816		;87e8
	call L_920C		;87eb
	call L_91E2		;87ee
	ret			;87f1
L_87F2:
	ld hl,(0c320h)		;87f2   ; HL = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ld (0c1d0h),hl		;87f5
	ret			;87f8
L_87F9:
	ld hl,(0d684h)		;87f9   ; HL = 0xD684 tr_punto (trabajo: el punto (x, y) donde se pinta el bloque)
	call L_8804		;87fc
	ret nc			;87ff
	ld (0d680h),hl		;8800   ; 0xD680 tr_paginas = HL (trabajo: las paginas y la operacion de la copia de bloques)
	ret			;8803
L_8804:
	ld a,(ix+002h)		;8804
	and a			;8807
	jp nz,L_92A5		;8808
	ld a,(0c317h)		;880b
	bit 1,a		;880e
	jp nz,L_92A5		;8810
	jp L_92AA		;8813
L_8816:
	ld hl,(0c329h)		;8816
	ld a,h			;8819
	or l			;881a
	jr nz,L_8824		;881b
	ld hl,(0d684h)		;881d   ; HL = 0xD684 tr_punto (trabajo: el punto (x, y) donde se pinta el bloque)
	call L_9231		;8820
	ret			;8823
L_8824:
	ld de,0c329h		;8824
	ld hl,0c320h		;8827   ; HL apunta a 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	call L_882F		;882a
	inc de			;882d
	inc hl			;882e
L_882F:
	ld a,(de)			;882f
	and a			;8830
	ret z			;8831
	dec a			;8832
	sub (hl)			;8833
	jr nz,L_8838		;8834
	ld (de),a			;8836
	ret			;8837
L_8838:
	inc (hl)			;8838
	ret nc			;8839
	dec (hl)			;883a
	dec (hl)			;883b
	ret			;883c
L_883D:
	ld hl,00000h		;883d
	ld a,(0c502h)		;8840
	and a			;8843
	jr nz,L_88A0		;8844
	ld a,(0c1d4h)		;8846
	and a			;8849
	jr nz,L_88AB		;884a
	ld de,02008h		;884c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;884f   ; -> motor lee_variable
	and a			;8852
	jr nz,L_88C4		;8853
	ld a,(0c1b8h)		;8855   ; A = 0xC1B8 c1b8 (2: al estado 1)
	and a			;8858
	ret nz			;8859
	ld de,(0c329h)		;885a
	ld a,d			;885e
	or e			;885f
	ret nz			;8860
	ld de,0c03eh		;8861
	ld a,(0c01bh)		;8864   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	ld b,a			;8867
	ld a,(0c01ah)		;8868   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and a			;886b
	jr z,L_8873		;886c
	ld a,001h		;886e
	ld (de),a			;8870
	jr L_887B		;8871
L_8873:
	ld a,(de)			;8873
	and a			;8874
	jr z,L_887B		;8875
	ex de,hl			;8877
	dec (hl)			;8878
	ex de,hl			;8879
	ret			;887a
L_887B:
	call L_8882		;887b
	call L_8891		;887e
	ret			;8881
L_8882:
	ld a,b			;8882
	ld l,0ffh		;8883
	and 001h		;8885
	ret nz			;8887
	ld a,b			;8888
	ld l,001h		;8889
	and 002h		;888b
	ret nz			;888d
	ld l,000h		;888e
	ret			;8890
L_8891:
	ld a,b			;8891
	ld h,001h		;8892
	and 008h		;8894
	ret nz			;8896
	ld a,b			;8897
	ld h,0ffh		;8898
	and 004h		;889a
	ret nz			;889c
	ld h,000h		;889d
	ret			;889f
L_88A0:
	call L_8E0F		;88a0
	ld de,0c502h		;88a3
	ld a,(de)			;88a6
	inc a			;88a7
	ret nz			;88a8
	ld (de),a			;88a9
	ret			;88aa
L_88AB:
	ld b,a			;88ab
	ld hl,00000h		;88ac
	ld a,(0c030h)		;88af   ; A = 0xC030 cuadro_pintado (cuadros pintados)
	and 003h		;88b2
	ret nz			;88b4
	ld a,b			;88b5
	ld hl,0c1d4h		;88b6
	and 07fh		;88b9
	rl b		;88bb
	ld (hl),a			;88bd
	jr c,L_88C2		;88be
	ld (hl),000h		;88c0
L_88C2:
	jr L_88E0		;88c2
L_88C4:
	ld (0c1d4h),a		;88c4
	call L_88D1		;88c7
	xor a			;88ca   ; A = el valor (pon_variable)
	ld de,02008h		;88cb   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;88ce   ; -> motor pon_variable
L_88D1:
	and 07fh		;88d1
	push af			;88d3
	ld hl,0c50fh		;88d4
	ld a,(hl)			;88d7
	and 001h		;88d8
	ld (hl),a			;88da
	pop af			;88db
	dec a			;88dc
	jr z,L_88E0		;88dd
	inc a			;88df
L_88E0:
	ld hl,088e6h		;88e0   ; HL = la tabla de palabras (palabra_de_tabla)
	jp 00a10h		;88e3   ; -> motor palabra_de_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0x88e6..0x88f0  (10 bytes)
DATA_88E6:
	defb 000h,000h,001h,000h,0ffh,000h,000h,001h,000h,0ffh	; 88e6  ..........

; ======================================================================
; CODIGO 0x88f0..0x8aaf  (447 bytes)
; ======================================================================


L_88F0:
	ld ix,0c500h		;88f0
	call L_8904		;88f4
	call L_8A63		;88f7
	call L_8B00		;88fa
	call L_8A9A		;88fd
	call L_8B6B		;8900
	ret			;8903
L_8904:
	ld l,(ix+008h)		;8904
	inc l			;8907
	inc l			;8908
	ld h,(ix+009h)		;8909
	ld b,00fh		;890c
	ld iy,0c520h		;890e
L_8912:
	push bc			;8912
	push hl			;8913
	ld a,(iy+000h)		;8914
	cp 002h		;8917
	jr c,L_893A		;8919
	cp 007h		;891b
	jr z,L_893A		;891d
	cp 004h		;891f
	jr c,L_892D		;8921
	cp 005h		;8923
	jr z,L_892D		;8925
	bit 3,(iy+002h)		;8927
	jr nz,L_893A		;892b
L_892D:
	call L_89B5		;892d
	call c,L_89C3		;8930
	jr c,L_894F		;8933
	call L_8992		;8935
	jr c,L_8948		;8938
L_893A:
	ld bc,00020h		;893a
	add iy,bc		;893d
	pop hl			;893f
	pop bc			;8940
	djnz L_8912		;8941
L_8943:
	xor a			;8943
	ld (0c1a5h),a		;8944   ; 0xC1A5 encuentro = A (el actor con el que se ha chocado (16 - lo que quedaba de la cuenta; 0: ninguno))
	ret			;8947
L_8948:
	ld a,001h		;8948
	ld (0d680h),a		;894a   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	jr L_8953		;894d
L_894F:
	xor a			;894f
	ld (0d680h),a		;8950   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
L_8953:
	pop hl			;8953
	pop bc			;8954
	ld a,(iy+000h)		;8955
	cp 005h		;8958
	ld de,01102h		;895a
	jr c,L_8962		;895d
	ld de,01103h		;895f
L_8962:
	call 018c4h		;8962   ; -> motor lee_variable
	and a			;8965
	jr nz,L_8943		;8966
	push bc			;8968
	call L_8974		;8969
	pop bc			;896c
	ld a,010h		;896d
	sub b			;896f
	ld (0c1a5h),a		;8970   ; 0xC1A5 encuentro = A (el actor con el que se ha chocado (16 - lo que quedaba de la cuenta; 0: ninguno))
	ret			;8973
L_8974:
	ld a,(iy+000h)		;8974
	cp 005h		;8977
	jr nc,L_898B		;8979
	cp 002h		;897b
	ret z			;897d
	call L_8A17		;897e
	call L_89D9		;8981
	call L_89E8		;8984
	call L_8A36		;8987
	ret			;898a
L_898B:
	call L_8A30		;898b
	call L_89D9		;898e
	ret			;8991
L_8992:
	ld de,(0c506h)		;8992
	ld a,e			;8996
	or d			;8997
	ret z			;8998
	ld a,e			;8999
	add a,(iy+006h)		;899a
	and a			;899d
	ret nz			;899e
	ld a,d			;899f
	add a,(iy+007h)		;89a0
	and a			;89a3
	ret nz			;89a4
	ld a,(ix+010h)		;89a5
	inc a			;89a8
	inc a			;89a9
	ld l,a			;89aa
	ld h,(ix+011h)		;89ab
	call L_89B5		;89ae
	call c,L_89C3		;89b1
	ret			;89b4
L_89B5:
	ld a,(iy+016h)		;89b5
	and 00fh		;89b8
	ld b,a			;89ba
	add a,(iy+008h)		;89bb
	cp l			;89be
	scf			;89bf
	ret z			;89c0
	and a			;89c1
	ret			;89c2
L_89C3:
	ld a,(iy+016h)		;89c3
	and 0f0h		;89c6
	rrca			;89c8
	rrca			;89c9
	rrca			;89ca
	rrca			;89cb
	ld c,a			;89cc
	ld b,(iy+009h)		;89cd
	ld a,h			;89d0
	sub c			;89d1
	inc a			;89d2
	ld e,a			;89d3
	inc c			;89d4
	ld a,b			;89d5
	sub e			;89d6
	cp c			;89d7
	ret			;89d8
L_89D9:
	call L_920C		;89d9
	push ix		;89dc
	push iy		;89de
	pop ix		;89e0
	call L_920C		;89e2
	pop ix		;89e5
	ret			;89e7
L_89E8:
	bit 4,(iy+01dh)		;89e8
	ret nz			;89ec
	push ix		;89ed
	push iy		;89ef
	pop ix		;89f1
	call L_9449		;89f3
	pop ix		;89f6
	ld l,(iy+008h)		;89f8
	ld h,(iy+009h)		;89fb
	ld a,l			;89fe
	add a,c			;89ff
	ld l,a			;8a00
	dec l			;8a01
	ld de,(0c508h)		;8a02
	inc e			;8a06
	call L_93C2		;8a07
	ex de,hl			;8a0a
	push ix		;8a0b
	push iy		;8a0d
	pop ix		;8a0f
	call L_9135		;8a11
	pop ix		;8a14
	ret			;8a16
L_8A17:
	call L_8A54		;8a17
	ld hl,(0c506h)		;8a1a
	ld a,h			;8a1d
	or l			;8a1e
	jr z,L_8A47		;8a1f
	ld a,(iy+006h)		;8a21
	or (iy+007h)		;8a24
	jr z,L_8A47		;8a27
	ld a,(0d680h)		;8a29   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	and a			;8a2c
	jr nz,L_8A47		;8a2d
	ret			;8a2f
L_8A30:
	ld a,(0d680h)		;8a30   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	and a			;8a33
	jr nz,L_8A47		;8a34
L_8A36:
	ld a,010h		;8a36
	ld (iy+00eh),a		;8a38
	ld a,(iy+000h)		;8a3b
	cp 003h		;8a3e
	jr z,L_8A46		;8a40
	set 3,(iy+002h)		;8a42
L_8A46:
	ret			;8a46
L_8A47:
	ld a,(iy+010h)		;8a47
	ld (iy+008h),a		;8a4a
	ld a,(iy+011h)		;8a4d
	ld (iy+009h),a		;8a50
	ret			;8a53
L_8A54:
	push hl			;8a54
	ld hl,(0c510h)		;8a55
	ld (0c508h),hl		;8a58
	ld hl,(0c1d0h)		;8a5b
	ld (0c320h),hl		;8a5e   ; 0xC320 vista_y = HL (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	pop hl			;8a61
	ret			;8a62
L_8A63:
	ld de,01102h		;8a63   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;8a66   ; -> motor lee_variable
	and a			;8a69
	ret nz			;8a6a
	ld iy,(0ae0ah)		;8a6b
	ld hl,l8a7ah		;8a6f
	ld de,l8a7fh		;8a72
	ld c,006h		;8a75
	jp L_8AB3		;8a77
L_8A7A:
	xor a			;8a7a
	ld (0c1a7h),a		;8a7b
	ret			;8a7e
L_8A7F:
	ld hl,0c1a7h		;8a7f
	ld a,(iy+000h)		;8a82
	inc a			;8a85
	ld (hl),a			;8a86
	inc hl			;8a87
	ld (hl),b			;8a88
	inc hl			;8a89
	ld a,(iy+001h)		;8a8a
	ld (hl),a			;8a8d
	inc hl			;8a8e
	inc hl			;8a8f
	ld a,(iy+002h)		;8a90
	ld (hl),a			;8a93
	inc hl			;8a94
	ld a,(iy+003h)		;8a95
	ld (hl),a			;8a98
	ret			;8a99
L_8A9A:
	ld a,(ix+00fh)		;8a9a   ; A = lo que se suma a HL (suma_a_hl)
	srl a		;8a9d
	ld (0c1aah),a		;8a9f
	ld hl,08aafh		;8aa2
	call 009f5h		;8aa5   ; -> motor suma_a_hl_m
	ld a,(hl)			;8aa8   ; A = el valor (pon_variable)
	ld de,02034h		;8aa9   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;8aac   ; -> motor pon_variable

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8aaf..0x8ab3  (4 bytes)
DATA_8AAF:
	defb 001h,004h,003h,002h	; 8aaf

; ======================================================================
; CODIGO 0x8ab3..0x8bc3  (272 bytes)
; ======================================================================


L_8AB3:
	push hl			;8ab3
	push de			;8ab4
	ld l,(ix+008h)		;8ab5
	inc l			;8ab8
	ld h,(ix+009h)		;8ab9
	ld b,000h		;8abc
L_8ABE:
	ld a,(iy+000h)		;8abe
	inc a			;8ac1
	jr z,L_8ADA		;8ac2
	push bc			;8ac4
	push hl			;8ac5
	call L_8AE2		;8ac6
	call c,L_8AEA		;8ac9
	jr c,L_8ADD		;8acc
	pop hl			;8ace
	pop bc			;8acf
	ld a,b			;8ad0
	ld b,000h		;8ad1
	add iy,bc		;8ad3
	ld b,a			;8ad5
	inc b			;8ad6
	jp L_8ABE		;8ad7
L_8ADA:
	pop hl			;8ada
	pop hl			;8adb
	jp (hl)			;8adc
L_8ADD:
	pop hl			;8add
	pop bc			;8ade
	pop hl			;8adf
	pop de			;8ae0
	jp (hl)			;8ae1
L_8AE2:
	ld a,l			;8ae2
	sub (iy+002h)		;8ae3
	cp (iy+004h)		;8ae6
	ret			;8ae9
L_8AEA:
	ld b,(iy+005h)		;8aea
	ld c,(iy+003h)		;8aed
	call L_8AF7		;8af0
	ld a,h			;8af3
	sub c			;8af4
	cp b			;8af5
	ret			;8af6
L_8AF7:
	dec b			;8af7
	ret nz			;8af8
	inc b			;8af9
	ld a,c			;8afa
	and a			;8afb
	ret z			;8afc
	dec c			;8afd
	inc b			;8afe
	ret			;8aff
L_8B00:
	ld iy,(0ae06h)		;8b00
	ld hl,L_8B0F		;8b04
	ld de,l8b14h		;8b07
	ld c,00ah		;8b0a
	jp L_8AB3		;8b0c
L_8B0F:
	xor a			;8b0f
	ld (0c1bbh),a		;8b10
	ret			;8b13
L_8B14:
	ld a,(iy+007h)		;8b14
	and 00fh		;8b17
	cp 004h		;8b19
	jr c,L_8B26		;8b1b
	cp 006h		;8b1d
	jr nc,L_8B26		;8b1f
	call L_8B42		;8b21
	jr nz,L_8B0F		;8b24
L_8B26:
	ld hl,0c1bbh		;8b26
	ld (hl),001h		;8b29
	inc hl			;8b2b
	ld (hl),b			;8b2c
	inc hl			;8b2d
	ld a,(iy+000h)		;8b2e
	ld (hl),a			;8b31
	inc hl			;8b32
	ld a,(iy+001h)		;8b33
	ld (hl),a			;8b36
	inc hl			;8b37
	ld a,(iy+002h)		;8b38
	ld (hl),a			;8b3b
	inc hl			;8b3c
	ld a,(iy+003h)		;8b3d
	ld (hl),a			;8b40
	ret			;8b41
L_8B42:
	push bc			;8b42
	ld l,(iy+002h)		;8b43
	ld h,(iy+003h)		;8b46
	call L_939D		;8b49
	push af			;8b4c
	ld l,(iy+002h)		;8b4d
	ld h,(iy+003h)		;8b50
	ld a,(iy+007h)		;8b53
	rra			;8b56
	rra			;8b57
	rra			;8b58
	rra			;8b59
	and 00fh		;8b5a
	call L_96FF		;8b5c
	jr c,L_8B66		;8b5f
	ld b,a			;8b61
	pop af			;8b62
	cp b			;8b63
	pop bc			;8b64
	ret			;8b65
L_8B66:
	pop af			;8b66
	pop bc			;8b67
	xor a			;8b68
	inc a			;8b69
	ret			;8b6a
L_8B6B:
	ld de,(0c315h)		;8b6b
	ld a,e			;8b6f
	and a			;8b70
	ret z			;8b71
	ld hl,00000h		;8b72
	ld (0c315h),hl		;8b75
	ld a,d			;8b78
	cp 0ffh		;8b79
	jr z,L_8B80		;8b7b
	cp 01bh		;8b7d
	ret nc			;8b7f
L_8B80:
	dec e			;8b80
	ld hl,0c1bbh		;8b81
	ld (hl),001h		;8b84
	inc hl			;8b86
	ld (hl),000h		;8b87
	inc hl			;8b89
	call L_8B98		;8b8a
	ld de,(0c508h)		;8b8d
	call L_8B98		;8b91
	dec hl			;8b94
	dec hl			;8b95
	inc (hl)			;8b96
	ret			;8b97
L_8B98:
	ld (hl),e			;8b98
	inc hl			;8b99
	ld (hl),d			;8b9a
	inc hl			;8b9b
	ret			;8b9c
L_8B9D:
	call L_A4C7		;8b9d
	call L_8E25		;8ba0
	call L_8BAA		;8ba3
	call L_9067		;8ba6
	ret			;8ba9
L_8BAA:
	ld ix,0c520h		;8baa
	ld b,00fh		;8bae
L_8BB0:
	push bc			;8bb0
	call L_8BBD		;8bb1
	ld bc,00020h		;8bb4
	add ix,bc		;8bb7
	pop bc			;8bb9
	djnz L_8BB0		;8bba
	ret			;8bbc
L_8BBD:
	ld a,(ix+000h)		;8bbd   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;8bc0   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_8BC3: Tabla de saltos (8 destinos de codigo), tras el call de
;   0x8BC0
;   0x8bc3..0x8bd3  (16 bytes)
DATA_saltos_8BC3:
	defw 08bd3h,08bd3h,08c00h,08c00h,08bd4h,08c00h,08bd4h,08bf3h	; 8bc3

; ======================================================================
; CODIGO 0x8bd3..0x8ce6  (275 bytes)
; ======================================================================


L_8BD3:
	ret			;8bd3
L_8BD4:
	call L_8C1A		;8bd4
	call L_8D99		;8bd7
	call L_8DA7		;8bda
	call L_91D5		;8bdd
	call L_8DAE		;8be0
	jp nc,L_8D43		;8be3
	call L_8DC5		;8be6
	jp nc,L_8D43		;8be9
	bit 4,(ix+002h)		;8bec
	call z,L_8DCF		;8bf0
L_8BF3:
	call L_920C		;8bf3
	call L_91E2		;8bf6
	ld a,(0d6a4h)		;8bf9   ; A = 0xD6A4 lista_actores+20 (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	call L_91A1		;8bfc
	ret			;8bff
L_8C00:
	call L_8C71		;8c00
	ld (ix+00ch),l		;8c03
	ld (ix+00dh),h		;8c06
	call L_8D99		;8c09
	call L_8DA7		;8c0c
	call L_91D5		;8c0f
	call L_8DBB		;8c12
	call L_8DCF		;8c15
	jr L_8BF3		;8c18
L_8C1A:
	ld hl,00000h		;8c1a
	ld a,(ix+00eh)		;8c1d
	inc a			;8c20
	jr z,L_8C4E		;8c21
	dec a			;8c23
	jr z,L_8C2A		;8c24
	dec (ix+00eh)		;8c26
	ret			;8c29
L_8C2A:
	inc a			;8c2a
	bit 3,(ix+002h)		;8c2b
	jr z,L_8C32		;8c2f
	dec a			;8c31
L_8C32:
	push af			;8c32
	ld a,(ix+002h)		;8c33
	and 007h		;8c36
	add a,a			;8c38
	ld (ix+00eh),a		;8c39
	pop af			;8c3c
L_8C3D:
	res 3,(ix+002h)		;8c3d
	call L_8C7C		;8c41
	inc (ix+004h)		;8c44
	ld l,(ix+00ch)		;8c47
	ld h,(ix+00dh)		;8c4a
	ret			;8c4d
L_8C4E:
	push af			;8c4e
	push hl			;8c4f
	call L_8C57		;8c50
	pop hl			;8c53
	pop af			;8c54
	jr L_8C3D		;8c55
L_8C57:
	ld a,(ix+002h)		;8c57
	and 007h		;8c5a
	ld h,a			;8c5c
	call L_8E15		;8c5d
	and 00fh		;8c60
	ld l,a			;8c62
	call 00a3ah		;8c63   ; -> motor multiplica
	ld a,l			;8c66
	srl a		;8c67
	srl a		;8c69
	srl a		;8c6b
	ld (ix+00eh),a		;8c6d
	ret			;8c70
L_8C71:
	ld hl,00000h		;8c71
	ld a,(ix+002h)		;8c74
	and a			;8c77
	call nz,L_8E0F		;8c78
	ret			;8c7b
L_8C7C:
	ld c,a			;8c7c
	dec c			;8c7d
	jr nz,L_8CA4		;8c7e
	ld a,(ix+002h)		;8c80
	rla			;8c83
	jr c,L_8C8E		;8c84
L_8C86:
	call L_8E15		;8c86
	cp 030h		;8c89
	ret nc			;8c8b
	jr L_8CAD		;8c8c
L_8C8E:
	call L_8D1D		;8c8e
	jr nc,L_8C86		;8c91
	srl (ix+00eh)		;8c93
	call L_8D0A		;8c97
	jr z,$+84		;8c9a
	call L_8E15		;8c9c
	cp 0c0h		;8c9f
	ret nc			;8ca1
	jr $+76		;8ca2
L_8CA4:
	ld a,(ix+002h)		;8ca4
	rla			;8ca7
	call c,L_8D1D		;8ca8
	jr c,$+67		;8cab
L_8CAD:
	ld de,00000h		;8cad
	ld a,(ix+01dh)		;8cb0
	and 003h		;8cb3
	cp 003h		;8cb5
	jr z,L_8CCA		;8cb7
	call L_8E15		;8cb9
	and 00fh		;8cbc
	jr z,L_8CCA		;8cbe
	rra			;8cc0
	and 003h		;8cc1
	call L_8CD1		;8cc3
	call 00a10h		;8cc6   ; -> motor palabra_de_tabla_m
	ex de,hl			;8cc9
L_8CCA:
	ld (ix+00ch),e		;8cca
	ld (ix+00dh),d		;8ccd
	ret			;8cd0
L_8CD1:
	ld b,a			;8cd1
	ld hl,08ce6h		;8cd2
	ld a,(ix+01dh)		;8cd5
	and 003h		;8cd8
	jr z,L_8CE4		;8cda
	srl b		;8cdc
	dec a			;8cde
	jr z,L_8CE4		;8cdf
	ld hl,08ceah		;8ce1
L_8CE4:
	ld a,b			;8ce4
	ret			;8ce5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8ce6..0x8cee  (8 bytes)
DATA_8CE6:
	defb 001h,000h,0ffh,000h,000h,0ffh,000h,001h	; 8ce6  ........

; ======================================================================
; CODIGO 0x8cee..0x8dd9  (235 bytes)
; ======================================================================


L_8CEE:
	call L_9449		;8cee
	ld e,(ix+008h)		;8cf1
	ld d,(ix+009h)		;8cf4
	ld a,e			;8cf7
	add a,c			;8cf8
	dec a			;8cf9
	ld e,a			;8cfa
	ld hl,(0c508h)		;8cfb
	inc l			;8cfe
	ex de,hl			;8cff
	call L_93C2		;8d00
	ld (ix+00ch),e		;8d03
	ld (ix+00dh),d		;8d06
	ret			;8d09
L_8D0A:
	call L_9449		;8d0a
	ld hl,(0c508h)		;8d0d
	ld a,(ix+008h)		;8d10
	add a,c			;8d13
	inc l			;8d14
	inc l			;8d15
	cp l			;8d16
	ret z			;8d17
	ld a,(ix+009h)		;8d18
	cp h			;8d1b
	ret			;8d1c
L_8D1D:
	call L_9449		;8d1d
	ld a,c			;8d20
	push af			;8d21
	ld l,(ix+017h)		;8d22
	ld h,(ix+019h)		;8d25
	ld e,(ix+018h)		;8d28
	ld d,(ix+01ah)		;8d2b
	call L_922A		;8d2e
	push de			;8d31
	pop bc			;8d32
	ex de,hl			;8d33
	pop af			;8d34
	ld h,a			;8d35
	add a,e			;8d36
	ld e,a			;8d37
	ld a,c			;8d38
	sub h			;8d39
	ld c,a			;8d3a
	ld hl,(0c508h)		;8d3b
	inc l			;8d3e
	call L_8EC3		;8d3f
	ret			;8d42
L_8D43:
	call L_8D4C		;8d43
	call L_8C57		;8d46
	jp L_8BF3		;8d49
L_8D4C:
	ld a,(ix+002h)		;8d4c
	bit 6,a		;8d4f
	ret nz			;8d51
	ld a,(ix+01dh)		;8d52
	and 003h		;8d55
	jr z,L_8D5E		;8d57
	cp 003h		;8d59
	ret z			;8d5b
	jr L_8D65		;8d5c
L_8D5E:
	call L_8E15		;8d5e
	and 001h		;8d61
	jr z,L_8D75		;8d63
L_8D65:
	ld a,l			;8d65
	neg		;8d66
	jr z,L_8D6D		;8d68
	ld (ix+00ch),a		;8d6a
L_8D6D:
	ld a,h			;8d6d
	neg		;8d6e
	ret z			;8d70
	ld (ix+00dh),a		;8d71
	ret			;8d74
L_8D75:
	ld a,l			;8d75
	and a			;8d76
	jr nz,L_8D81		;8d77
	ld (ix+00dh),a		;8d79
	ld de,0000ch		;8d7c
	jr L_8D88		;8d7f
L_8D81:
	xor a			;8d81
	ld (ix+00ch),a		;8d82
	ld de,0000dh		;8d85
L_8D88:
	push ix		;8d88
	pop hl			;8d8a
	add hl,de			;8d8b
	ld a,(hl)			;8d8c
	and a			;8d8d
	ret nz			;8d8e
	call L_8E15		;8d8f
	rra			;8d92
	jr c,L_8D97		;8d93
	inc (hl)			;8d95
	ret			;8d96
L_8D97:
	dec (hl)			;8d97
	ret			;8d98
L_8D99:
	ld a,(ix+00fh)		;8d99
	ld (0d6a4h),a		;8d9c   ; 0xD6A4 lista_actores+20 = A (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	bit 5,(ix+01dh)		;8d9f
	call z,L_9135		;8da3
	ret			;8da6
L_8DA7:
	call L_91C3		;8da7
	ld (0d6a0h),hl		;8daa   ; 0xD6A0 lista_actores+16 = HL (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	ret			;8dad
L_8DAE:
	ld hl,(0d6a0h)		;8dae   ; HL = 0xD6A0 lista_actores+16 (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	call L_92AA		;8db1
	ld (0d6a2h),hl		;8db4   ; 0xD6A2 lista_actores+18 = HL (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	ld hl,(0d6a0h)		;8db7   ; HL = 0xD6A0 lista_actores+16 (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	ret			;8dba
L_8DBB:
	ld hl,(0d6a0h)		;8dbb   ; HL = 0xD6A0 lista_actores+16 (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	call L_92A5		;8dbe
	ld (0d6a2h),hl		;8dc1   ; 0xD6A2 lista_actores+18 = HL (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	ret			;8dc4
L_8DC5:
	ld hl,(0d6a2h)		;8dc5   ; HL = 0xD6A2 lista_actores+18 (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	call L_8DE8		;8dc8
	ld hl,(0d6a0h)		;8dcb   ; HL = 0xD6A0 lista_actores+16 (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	ret			;8dce
L_8DCF:
	ld hl,(0d6a2h)		;8dcf   ; HL = 0xD6A2 lista_actores+18 (los actores que se ven: fila de abajo y direccion (3 bytes; luego solo la direccion))
	ld (ix+008h),l		;8dd2
	ld (ix+009h),h		;8dd5
	ret			;8dd8

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8dd9..0x8de8  (15 bytes)
DATA_8DD9:
	defb 0ddh,0cbh,01dh,06eh,0c0h,0ddh,0cbh,01dh,05eh,0cah,035h,091h,0c3h,02bh,091h	; 8dd9  ...n....^.5..+.

; ======================================================================
; CODIGO 0x8de8..0x8fcd  (485 bytes)
; ======================================================================


L_8DE8:
	call L_9449		;8de8
	ld a,(ix+017h)		;8deb
	cp l			;8dee
	jr z,L_8E0D		;8def
	ld a,l			;8df1
	add a,c			;8df2
	dec a			;8df3
	ld d,a			;8df4
	ld a,(ix+018h)		;8df5
	cp d			;8df8
	jr z,L_8E0D		;8df9
	ld a,(ix+019h)		;8dfb
	cp h			;8dfe
	jr z,L_8E0D		;8dff
	ld a,h			;8e01
	add a,b			;8e02
	dec a			;8e03
	ld e,a			;8e04
	ld a,(ix+01ah)		;8e05
	cp e			;8e08
	jr z,L_8E0D		;8e09
	scf			;8e0b
	ret			;8e0c
L_8E0D:
	xor a			;8e0d
	ret			;8e0e
L_8E0F:
	ld hl,(0ae0ch)		;8e0f
	jp L_9ADA		;8e12
L_8E15:
	push hl			;8e15
	ld hl,0c236h		;8e16
	inc (hl)			;8e19
	bit 0,(hl)		;8e1a
	ld a,r		;8e1c
	jr z,L_8E21		;8e1e
	cpl			;8e20
L_8E21:
	add a,(hl)			;8e21
	ld (hl),a			;8e22
	pop hl			;8e23
	ret			;8e24
L_8E25:
	ld hl,0c267h		;8e25
	ld a,(hl)			;8e28
	ld (hl),000h		;8e29
	cp 002h		;8e2b
	ret z			;8e2d
	cp 001h		;8e2e
	jr z,L_8E3A		;8e30
	ld a,(0c1b8h)		;8e32   ; A = 0xC1B8 c1b8 (2: al estado 1)
	and a			;8e35
	jr z,L_8E3A		;8e36
	ld a,001h		;8e38
L_8E3A:
	ld (0d688h),a		;8e3a   ; 0xD688 tr_en_tabla = A (trabajo: el sitio del bloque en la tabla de bloques)
	ld a,(0c207h)		;8e3d
	call L_9474		;8e40
	push hl			;8e43
	pop iy		;8e44
	ld hl,0d680h		;8e46   ; HL apunta a 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	ld (hl),c			;8e49
L_8E4A:
	ld a,(iy+000h)		;8e4a
	cp 0ffh		;8e4d
	ret z			;8e4f
	cp 080h		;8e50
	jr z,L_8E72		;8e52
	and a			;8e54
	jr nz,L_8E67		;8e55
	call L_8E83		;8e57
	jr c,L_8E67		;8e5a
	call L_8FAE		;8e5c
	call L_8F88		;8e5f
	jr z,L_8E67		;8e62
	call L_8ED9		;8e64
L_8E67:
	ld hl,0d680h		;8e67   ; HL apunta a 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	inc (hl)			;8e6a
	ld bc,0000ch		;8e6b
	add iy,bc		;8e6e
	jr L_8E4A		;8e70
L_8E72:
	ld (iy+000h),000h		;8e72
	call L_8FAE		;8e76
	call L_8F88		;8e79
	jr z,L_8E67		;8e7c
	call L_8ED9		;8e7e
	jr L_8E67		;8e81
L_8E83:
	ld l,(iy+001h)		;8e83
	ld h,(iy+002h)		;8e86
	ld de,(0c332h)		;8e89
	ld bc,(0c334h)		;8e8d
	inc e			;8e91
	inc c			;8e92
	ld a,d			;8e93
	ld d,c			;8e94
	ld c,a			;8e95
	ld a,b			;8e96
	sub d			;8e97
	ld b,a			;8e98
	ld a,c			;8e99
	sub e			;8e9a
	ld c,a			;8e9b
	call L_8EC3		;8e9c
	ccf			;8e9f
	ret c			;8ea0
	ld de,(0c320h)		;8ea1   ; DE = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ld b,005h		;8ea5
	call L_8ECB		;8ea7
	ld bc,0281ch		;8eaa
	call L_8EC3		;8ead
	ccf			;8eb0
	ret c			;8eb1
	ld a,(0d688h)		;8eb2   ; A = 0xD688 tr_en_tabla (trabajo: el sitio del bloque en la tabla de bloques)
	and a			;8eb5
	ret nz			;8eb6
	ld de,(0c320h)		;8eb7   ; DE = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ld b,001h		;8ebb
	call L_8ECB		;8ebd
	ld bc,02014h		;8ec0
L_8EC3:
	ld a,h			;8ec3
	sub d			;8ec4
	cp b			;8ec5
	ret nc			;8ec6
	ld a,l			;8ec7
	sub e			;8ec8
	cp c			;8ec9
	ret			;8eca
L_8ECB:
	ld a,e			;8ecb
	sub b			;8ecc
	ld e,a			;8ecd
	ld a,d			;8ece
	sub b			;8ecf
	ld d,a			;8ed0
	ret			;8ed1
L_8ED2:
	ld a,0ffh		;8ed2
	ld (0d680h),a		;8ed4   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	jr L_8EDC		;8ed7
L_8ED9:
	inc (iy+000h)		;8ed9
L_8EDC:
	call L_941B		;8edc
	ld a,(iy+001h)		;8edf
	ld (ix+008h),a		;8ee2
	ld (ix+010h),a		;8ee5
	ld a,(iy+002h)		;8ee8
	ld (ix+009h),a		;8eeb
	ld (ix+011h),a		;8eee
	ld a,(iy+003h)		;8ef1
	ld (ix+001h),a		;8ef4
	call L_8FFA		;8ef7
	ld (ix+000h),a		;8efa
	ld (ix+002h),b		;8efd
	ld (ix+01dh),c		;8f00
	ld a,(iy+004h)		;8f03
	ld (ix+017h),a		;8f06
	ld a,(iy+005h)		;8f09
	ld (ix+018h),a		;8f0c
	ld a,(iy+006h)		;8f0f
	ld (ix+019h),a		;8f12
	ld a,(iy+007h)		;8f15
	ld (ix+01ah),a		;8f18
	call L_8F48		;8f1b
	call L_920C		;8f1e
	ld a,(0d680h)		;8f21   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	ld (ix+012h),a		;8f24
	call L_8FE1		;8f27
	ld (ix+015h),c		;8f2a
	ld (ix+013h),l		;8f2d
	ld (ix+014h),h		;8f30
	ld (ix+016h),b		;8f33
	call L_8F3A		;8f36
	ret			;8f39
L_8F3A:
	ld a,(ix+000h)		;8f3a
	cp 004h		;8f3d
	ret c			;8f3f
	cp 005h		;8f40
	ret z			;8f42
	ld (ix+00eh),0ffh		;8f43
	ret			;8f47
L_8F48:
	ld a,(ix+000h)		;8f48
	cp 005h		;8f4b
	jr nc,L_8F6B		;8f4d
	ld a,(iy+008h)		;8f4f
	and a			;8f52
	jr z,L_8F61		;8f53
	ld (ix+002h),a		;8f55
	ld a,(iy+009h)		;8f58
	and a			;8f5b
	jr z,L_8F61		;8f5c
	ld (ix+000h),a		;8f5e
L_8F61:
	ld b,(iy+00ah)		;8f61
	ld c,(iy+00bh)		;8f64
	ld a,000h		;8f67
	jr L_8F7E		;8f69
L_8F6B:
	ld a,(iy+00bh)		;8f6b
	and a			;8f6e
	jr z,L_8F78		;8f6f
	ld (ix+002h),a		;8f71
	ld (ix+000h),005h		;8f74
L_8F78:
	ld bc,0ff00h		;8f78
	ld a,(iy+00ah)		;8f7b
L_8F7E:
	ld (ix+01bh),b		;8f7e
	ld (ix+01ch),c		;8f81
	ld (ix+01fh),a		;8f84
	ret			;8f87
L_8F88:
	ld ix,0c6e0h		;8f88
	ld a,(0c337h)		;8f8c
	and a			;8f8f
	ret z			;8f90
	ld hl,0c337h		;8f91
	dec (hl)			;8f94
	call L_8F9B		;8f95
	xor a			;8f98
	inc a			;8f99
	ret			;8f9a
L_8F9B:
	ld ix,0c520h		;8f9b
	ld b,00fh		;8f9f
L_8FA1:
	ld a,(ix+000h)		;8fa1
	and a			;8fa4
	ret z			;8fa5
	ld de,00020h		;8fa6
	add ix,de		;8fa9
	djnz L_8FA1		;8fab
	ret			;8fad
L_8FAE:
	bit 7,(iy+003h)		;8fae
	ld hl,0a2b4h		;8fb2
	jr nz,L_8FBA		;8fb5
	ld hl,(0ae12h)		;8fb7
L_8FBA:
	ex de,hl			;8fba
	ld a,(iy+003h)		;8fbb
	and 07fh		;8fbe   ; A = lo que se suma a HL (suma_a_hl)
	ld l,a			;8fc0
	ld h,000h		;8fc1
	add hl,hl			;8fc3
	call 009f5h		;8fc4   ; -> motor suma_a_hl_m
	add hl,hl			;8fc7
	add hl,de			;8fc8
	ld (0d681h),hl		;8fc9   ; 0xD681 tr_paginas+1 = HL (trabajo: las paginas y la operacion de la copia de bloques)
	ret			;8fcc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8fcd..0x8fe1  (20 bytes)
DATA_8FCD:
	defb 0cdh,0e1h,08fh,079h,0c9h,02ah,008h,0c5h,0ebh,0ddh,06eh,008h,0ddh,066h,009h,0cdh	; 8fcd  ...y.*....n..f..
	defb 0c2h,093h,0ebh,0c9h	; 8fdd

; ======================================================================
; CODIGO 0x8fe1..0x9051  (112 bytes)
; ======================================================================


L_8FE1:
	ld hl,(0d681h)		;8fe1   ; HL = 0xD681 tr_paginas+1 (trabajo: las paginas y la operacion de la copia de bloques)
	push hl			;8fe4
	ld a,(hl)			;8fe5
	call L_8FF2		;8fe6
	ld c,l			;8fe9
	pop hl			;8fea
	ld b,(hl)			;8feb
	inc hl			;8fec
	ld e,(hl)			;8fed
	inc hl			;8fee
	ld d,(hl)			;8fef
	ex de,hl			;8ff0
	ret			;8ff1
L_8FF2:
	call L_944C		;8ff2
	push bc			;8ff5
	pop hl			;8ff6
	jp 00a3ah		;8ff7   ; -> motor multiplica
L_8FFA:
	ld hl,(0d681h)		;8ffa   ; HL = 0xD681 tr_paginas+1 (trabajo: las paginas y la operacion de la copia de bloques)
	inc hl			;8ffd
	inc hl			;8ffe
	inc hl			;8fff
	ld a,(hl)			;9000
	inc hl			;9001
	ld b,(hl)			;9002
	inc hl			;9003
	ld c,(hl)			;9004
	ret			;9005
L_9006:
	ld de,(0c320h)		;9006   ; DE = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ld b,008h		;900a
	call L_8ECB		;900c
	ld bc,02e22h		;900f
	call L_8EC3		;9012
	ret			;9015
L_9016:
	call L_902A		;9016
	ld iy,0d689h		;9019
	call L_8FAE		;901d
	call L_8F88		;9020
	ret z			;9023
	call L_8ED2		;9024
	xor a			;9027
	inc a			;9028
	ret			;9029
L_902A:
	push hl			;902a
	ld hl,0d689h		;902b
	ld de,0d68ah		;902e   ; DE apunta a 0xD68A tr_paginas_act (trabajo: las paginas para pintar los actores)
	ld bc,0000bh		;9031
	ld (hl),000h		;9034
	ldir		;9036
	pop hl			;9038
	ld de,0d68ah		;9039   ; DE apunta a 0xD68A tr_paginas_act (trabajo: las paginas para pintar los actores)
	ld bc,00003h		;903c
	ldir		;903f
	push hl			;9041
	ld hl,09051h		;9042
	ld bc,00004h		;9045
	ldir		;9048
	pop hl			;904a
	ld bc,00004h		;904b
	ldir		;904e
	ret			;9050

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9051..0x9055  (4 bytes)
DATA_9051:
	defb 0ffh,080h,0ffh,080h	; 9051

; ======================================================================
; CODIGO 0x9055..0x9084  (47 bytes)
; ======================================================================


L_9055:
	call L_945C		;9055
	ld (hl),000h		;9058
	ret			;905a
L_905B:
	call L_945C		;905b
	ld (hl),002h		;905e
	ret			;9060
L_9061:
	call L_945C		;9061
	ld (hl),080h		;9064
	ret			;9066
L_9067:
	ld ix,0c520h		;9067
	ld b,00fh		;906b
L_906D:
	push bc			;906d
	call L_907A		;906e
	ld bc,00020h		;9071
	add ix,bc		;9074
	pop bc			;9076
	djnz L_906D		;9077
	ret			;9079
L_907A:
	ld a,(ix+000h)		;907a
	cp 008h		;907d
	jr nc,$+21		;907f
	call 009ffh		;9081   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_9084: Tabla de saltos (8 destinos de codigo), tras el call de
;   0x9081
;   0x9084..0x9094  (16 bytes)
DATA_saltos_9084:
	defw 09094h,09094h,090a2h,090a2h,09095h,090a2h,09095h,09095h	; 9084

; ======================================================================
; CODIGO 0x9094..0x912b  (151 bytes)
; ======================================================================


L_9094:
	ret			;9094
L_9095:
	ld l,(ix+008h)		;9095
	ld h,(ix+009h)		;9098
	call L_9006		;909b
	call nc,L_90B0		;909e
	ret			;90a1
L_90A2:
	ld a,(ix+002h)		;90a2
	inc a			;90a5
	jr z,L_9095		;90a6
	inc a			;90a8
	ret z			;90a9
	dec a			;90aa
	dec a			;90ab
	call z,L_90B0		;90ac
	ret			;90af
L_90B0:
	ld b,(ix+000h)		;90b0
	ld (ix+000h),000h		;90b3
	call L_90BF		;90b7
	ld hl,0c337h		;90ba
	inc (hl)			;90bd
	ret			;90be
L_90BF:
	push bc			;90bf
	call L_9459		;90c0
	pop bc			;90c3
	ret c			;90c4
	ld a,(hl)			;90c5
	cp 002h		;90c6
	jr z,L_90CC		;90c8
	ld (hl),000h		;90ca
L_90CC:
	inc hl			;90cc
	ld a,b			;90cd
	cp 007h		;90ce
	ret z			;90d0
	cp 004h		;90d1
	jr z,L_90DA		;90d3
	cp 006h		;90d5
	jr z,L_90DA		;90d7
	ret			;90d9
L_90DA:
	ld a,(ix+008h)		;90da
	ld (hl),a			;90dd
	inc hl			;90de
	ld a,(ix+009h)		;90df
	ld (hl),a			;90e2
	ret			;90e3
L_90E4:
	ld hl,0c1a3h		;90e4
	ld b,(hl)			;90e7
	ld (hl),a			;90e8
	push bc			;90e9
	push hl			;90ea
	call L_90F2		;90eb
	pop hl			;90ee
	pop bc			;90ef
	ld (hl),b			;90f0
	ret			;90f1
L_90F2:
	ld ix,0c520h		;90f2
	ld b,00fh		;90f6
L_90F8:
	push bc			;90f8
	call L_9105		;90f9
	ld bc,00020h		;90fc
	add ix,bc		;90ff
	pop bc			;9101
	djnz L_90F8		;9102
	ret			;9104
L_9105:
	ld a,(ix+000h)		;9105
	and a			;9108
	jr z,L_9114		;9109
	cp 004h		;910b
	ret c			;910d
	cp 005h		;910e
	ret z			;9110
	call L_90B0		;9111
L_9114:
	call L_941B		;9114
	ret			;9117
L_9118:
	ld hl,0c520h		;9118
	ld de,0c521h		;911b
	ld bc,001dfh		;911e
	ld (hl),000h		;9121
	ldir		;9123
	ld a,00fh		;9125
	ld (0c337h),a		;9127
	ret			;912a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x912b..0x9135  (10 bytes)
DATA_912B:
	defb 07ch,0b5h,0c8h,0ddh,07eh,00fh,0e6h,0feh,018h,01eh	; 912b  |...~.....

; ======================================================================
; CODIGO 0x9135..0x9191  (92 bytes)
; ======================================================================


L_9135:
	ld a,l			;9135
	and a			;9136
	jr z,L_9149		;9137
	ld a,h			;9139
	and a			;913a
	jr z,L_913F		;913b
	jr L_9174		;913d
L_913F:
	ld a,l			;913f
	and a			;9140
	ld a,006h		;9141
	jp m,L_9153		;9143
	xor a			;9146
	jr L_9153		;9147
L_9149:
	ld a,h			;9149
	and a			;914a
	ret z			;914b
	ld a,002h		;914c
	jp m,L_9153		;914e
	ld a,004h		;9151
L_9153:
	ld c,a			;9153
	ld a,(ix+00fh)		;9154
	ld d,a			;9157
	and 001h		;9158
	ld b,a			;915a
	ld a,d			;915b
	and 0feh		;915c
	cp c			;915e
	jr z,L_916A		;915f
	ld a,c			;9161
	or b			;9162
	ld (ix+00fh),a		;9163
	ld hl,00000h		;9166
	ret			;9169
L_916A:
	ld c,a			;916a
	inc b			;916b
	ld a,b			;916c
	and 001h		;916d
	or c			;916f
	ld (ix+00fh),a		;9170
	ret			;9173
L_9174:
	rlca			;9174
	and 001h		;9175
	ld b,a			;9177
	ld a,l			;9178
	rlca			;9179
	and 001h		;917a
	add a,a			;917c
	add a,b			;917d
	ld b,a			;917e
	ld a,(ix+00fh)		;917f
	and 006h		;9182
	add a,a			;9184
	add a,b			;9185   ; A = lo que se suma a HL (suma_a_hl)
	push hl			;9186
	ld hl,09191h		;9187
	call 009f5h		;918a   ; -> motor suma_a_hl_m
	ld a,(hl)			;918d
	pop hl			;918e
	jr L_9153		;918f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9191..0x91a1  (16 bytes)
DATA_9191:
	defb 000h,000h,004h,002h,004h,002h,004h,002h,004h,002h,004h,002h,004h,002h,006h,006h	; 9191  ................

; ======================================================================
; CODIGO 0x91a1..0x93ac  (523 bytes)
; ======================================================================


L_91A1:
	ld b,a			;91a1
	ld a,(ix+000h)		;91a2
	cp 004h		;91a5
	ret c			;91a7
	cp 007h		;91a8
	ret z			;91aa
	bit 5,(ix+002h)		;91ab
	ret z			;91af
	ld a,(ix+006h)		;91b0
	or (ix+007h)		;91b3
	ret nz			;91b6
	ld a,(ix+00fh)		;91b7
	srl a		;91ba
	rr b		;91bc
	rla			;91be
	ld (ix+00fh),a		;91bf
	ret			;91c2
L_91C3:
	ld a,l			;91c3
	and a			;91c4
	ret z			;91c5
	ld a,h			;91c6
	and a			;91c7
	ret z			;91c8
	ld a,(ix+004h)		;91c9
	rra			;91cc
	jr c,L_91D2		;91cd
	ld h,000h		;91cf
	ret			;91d1
L_91D2:
	ld l,000h		;91d2
	ret			;91d4
L_91D5:
	ld a,(ix+008h)		;91d5
	ld (ix+010h),a		;91d8
	ld a,(ix+009h)		;91db
	ld (ix+011h),a		;91de
	ret			;91e1
L_91E2:
	ld a,(ix+008h)		;91e2
	sub (ix+010h)		;91e5
	ld (ix+006h),a		;91e8
	ld a,(ix+009h)		;91eb
	sub (ix+011h)		;91ee
	ld (ix+007h),a		;91f1
	ret			;91f4
L_91F5:
	ld ix,0c500h		;91f5
	ld b,010h		;91f9
L_91FB:
	push bc			;91fb
	ld a,(ix+000h)		;91fc
	and a			;91ff
	call nz,L_920C		;9200
	ld bc,00020h		;9203
	add ix,bc		;9206
	pop bc			;9208
	djnz L_91FB		;9209
	ret			;920b
L_920C:
	push hl			;920c
	push de			;920d
	ld hl,(0c320h)		;920e   ; HL = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ld e,(ix+008h)		;9211
	ld d,(ix+009h)		;9214
	call L_9223		;9217
	ld (ix+00ah),l		;921a
	ld (ix+00bh),h		;921d
	pop de			;9220
	pop hl			;9221
	ret			;9222
L_9223:
	ld a,e			;9223
	sub l			;9224
	ld l,a			;9225
	ld a,d			;9226
	sub h			;9227
	ld h,a			;9228
	ret			;9229
L_922A:
	ld a,e			;922a
	sub l			;922b
	ld e,a			;922c
	ld a,d			;922d
	sub h			;922e
	ld d,a			;922f
	ret			;9230
L_9231:
	ld a,h			;9231
	push af			;9232
	ld a,l			;9233
	ld hl,(0c320h)		;9234   ; HL = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	call L_923F		;9237
	pop af			;923a
	call L_9272		;923b
	ret			;923e
L_923F:
	push af			;923f
	ld a,(0c1d2h)		;9240
	ld b,a			;9243
	sub 052h		;9244
	neg		;9246
	ld d,a			;9248
	ld a,b			;9249
	add a,040h		;924a
	ld e,a			;924c
	pop af			;924d
	add a,(ix+00ah)		;924e
	add a,040h		;9251
	cp d			;9253
	jr nc,L_925A		;9254
	cp e			;9256
	jr c,L_9267		;9257
	ret			;9259
L_925A:
	inc l			;925a
	ld a,(0c333h)		;925b
	sub 011h		;925e
	cp l			;9260
	ret z			;9261
	ld a,l			;9262
	ld (0c320h),a		;9263   ; 0xC320 vista_y = A (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ret			;9266
L_9267:
	dec l			;9267
	ld a,(0c332h)		;9268
	cp l			;926b
	ret z			;926c
	ld a,l			;926d
	ld (0c320h),a		;926e   ; 0xC320 vista_y = A (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ret			;9271
L_9272:
	push af			;9272
	ld a,(0c1d3h)		;9273
	ld b,a			;9276
	sub 05eh		;9277
	neg		;9279
	ld d,a			;927b
	ld a,b			;927c
	add a,040h		;927d
	ld e,a			;927f
	pop af			;9280
	add a,(ix+00bh)		;9281
	add a,040h		;9284
	cp d			;9286
	jr nc,L_928D		;9287
	cp e			;9289
	jr c,L_929A		;928a
	ret			;928c
L_928D:
	inc h			;928d
	ld a,(0c335h)		;928e
	sub 01dh		;9291
	cp h			;9293
	ret z			;9294
	ld a,h			;9295
	ld (0c321h),a		;9296   ; 0xC321 vista_x = A (la columna del mapa a la izquierda de la pantalla (en bloques; se ven 30))
	ret			;9299
L_929A:
	dec h			;929a
	ld a,(0c334h)		;929b
	cp h			;929e
	ret z			;929f
	ld a,h			;92a0
	ld (0c321h),a		;92a1   ; 0xC321 vista_x = A (la columna del mapa a la izquierda de la pantalla (en bloques; se ven 30))
	ret			;92a4
L_92A5:
	call L_9338		;92a5
	scf			;92a8
	ret			;92a9
L_92AA:
	call L_92AF		;92aa
	jr L_930E		;92ad
L_92AF:
	push hl			;92af
	exx			;92b0
	pop hl			;92b1
	exx			;92b2
	call L_9333		;92b3
	ret nc			;92b6
	call L_9376		;92b7
	ret c			;92ba
	exx			;92bb
	push hl			;92bc
	exx			;92bd
	pop hl			;92be
	ld a,h			;92bf
	or l			;92c0
	ret z			;92c1
	ld a,l			;92c2
	and a			;92c3
	jr z,L_92C9		;92c4
	ld a,h			;92c6
	and a			;92c7
	ret nz			;92c8
L_92C9:
	pop de			;92c9
	call L_931C		;92ca
	ret nc			;92cd
	ld a,h			;92ce
	and a			;92cf
	jr nz,L_92EA		;92d0
	inc h			;92d2
	call L_9307		;92d3
	push af			;92d6
	ex de,hl			;92d7
	dec h			;92d8
	dec h			;92d9
	call L_9307		;92da
	neg		;92dd
	pop bc			;92df
	add a,b			;92e0
	and a			;92e1
	ret z			;92e2
	ld h,a			;92e3
	ld l,000h		;92e4
	call L_92FE		;92e6
	ret			;92e9
L_92EA:
	inc l			;92ea
	call L_9307		;92eb
	push af			;92ee
	ex de,hl			;92ef
	dec l			;92f0
	dec l			;92f1
	call L_9307		;92f2
	neg		;92f5
	pop bc			;92f7
	add a,b			;92f8
	and a			;92f9
	ret z			;92fa
	ld h,000h		;92fb
	ld l,a			;92fd
L_92FE:
	push hl			;92fe
	call L_9333		;92ff
	call c,L_9376		;9302
	pop de			;9305
	ret			;9306
L_9307:
	call L_92FE		;9307
	ld a,000h		;930a
	rla			;930c
	ret			;930d
L_930E:
	push af			;930e
	ld a,(ix+000h)		;930f
	cp 002h		;9312
	jr nc,L_931A		;9314
	ld (ix+01eh),000h		;9316
L_931A:
	pop af			;931a
	ret			;931b
L_931C:
	ld a,(ix+000h)		;931c
	cp 002h		;931f
	ccf			;9321
	ret c			;9322
	inc (ix+01eh)		;9323
	ld a,(ix+01eh)		;9326
	cp 003h		;9329
	ccf			;932b
	ret nc			;932c
	ld (ix+01eh),000h		;932d
	scf			;9331
	ret			;9332
L_9333:
	call L_9338		;9333
	jr L_9346		;9336
L_9338:
	call L_9449		;9338
	ld a,l			;933b
	add a,(ix+008h)		;933c
	ld l,a			;933f
	ld a,h			;9340
	add a,(ix+009h)		;9341
	ld h,a			;9344
	ret			;9345
L_9346:
	ld a,l			;9346
	add a,c			;9347
	dec a			;9348
	ld d,a			;9349
	ld a,(0c332h)		;934a
	cp d			;934d
	jr z,L_9374		;934e
	ld a,(0c333h)		;9350
	cp d			;9353
	jr z,L_9374		;9354
	ld a,d			;9356
	rla			;9357
	jr c,L_9374		;9358
	ld a,h			;935a
	add a,b			;935b
	dec a			;935c
	ld e,a			;935d
	ld a,(0c334h)		;935e
	cp h			;9361
	jr z,L_9374		;9362
	ld a,h			;9364
	rla			;9365
	jr c,L_9374		;9366
	ld a,(0c335h)		;9368
	cp e			;936b
	jr z,L_9374		;936c
	ld a,e			;936e
	rla			;936f
	jr c,L_9374		;9370
	scf			;9372
	ret			;9373
L_9374:
	xor a			;9374
	ret			;9375
L_9376:
	push hl			;9376
	ld a,c			;9377
	dec a			;9378
	add a,l			;9379
	ld l,a			;937a
L_937B:
	push hl			;937b
	call L_938B		;937c
	jr nc,L_9388		;937f
	pop hl			;9381
	inc h			;9382
	djnz L_937B		;9383
	pop hl			;9385
	scf			;9386
	ret			;9387
L_9388:
	pop hl			;9388
	pop hl			;9389
	ret			;938a
L_938B:
	call L_939D		;938b
	ld hl,0c331h		;938e
	cp (hl)			;9391
	ret nc			;9392
	and a			;9393
	ccf			;9394
	ret z			;9395
	dec a			;9396
	ld hl,0c368h		;9397
	cp (hl)			;939a
	ccf			;939b
	ret			;939c
L_939D:
	ld a,h			;939d   ; A = lo que se suma a HL (suma_a_hl)
	ld h,l			;939e
	ld l,000h		;939f
	srl h		;93a1
	rr l		;93a3
	call 009f5h		;93a5   ; -> motor suma_a_hl_m
	set 6,h		;93a8
	ld a,(hl)			;93aa
	ret			;93ab

; ----------------------------------------------------------------------
; DATOS sin identificar  0x93ac..0x93c2  (22 bytes)
DATA_93AC:
	defb 021h,000h,000h,0feh,005h,0d0h,021h,0b8h,093h,0c3h,010h,00ah,000h,000h,001h,000h	; 93ac  !.....!.........
	defb 000h,0ffh,0ffh,000h,000h,001h	; 93bc

; ======================================================================
; CODIGO 0x93c2..0x93df  (29 bytes)
; ======================================================================


L_93C2:
	call L_922A		;93c2
	push de			;93c5
	call L_93F1		;93c6
	pop de			;93c9
	ld l,a			;93ca
	push hl			;93cb
	call L_93F7		;93cc
	pop hl			;93cf
	ld h,a			;93d0
	inc h			;93d1
	inc l			;93d2
	ld a,h			;93d3
	add a,a			;93d4
	add a,h			;93d5
	add a,l			;93d6   ; A = la entrada (palabra_de_tabla)
	ld hl,093dfh		;93d7   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;93da   ; -> motor palabra_de_tabla_m
	ex de,hl			;93dd
	ret			;93de

; ----------------------------------------------------------------------
; DATOS sin identificar  0x93df..0x93f1  (18 bytes)
DATA_93DF:
	defb 000h,0ffh,001h,0ffh,001h,000h,0ffh,0ffh,000h,000h,001h,001h,0ffh,000h,0ffh,001h	; 93df  ................
	defb 000h,001h	; 93ef

; ======================================================================
; CODIGO 0x93f1..0x948d  (156 bytes)
; ======================================================================


L_93F1:
	call L_93FF		;93f1
	add hl,bc			;93f4
	jr L_9410		;93f5
L_93F7:
	call L_93FF		;93f7
	xor a			;93fa
	sbc hl,bc		;93fb
	jr L_9410		;93fd
L_93FF:
	ld h,000h		;93ff
	ld a,d			;9401
	rla			;9402
	jr nc,L_9406		;9403
	dec h			;9405
L_9406:
	ld l,a			;9406
	ld b,000h		;9407
	ld a,e			;9409
	rla			;940a
	jr nc,L_940E		;940b
	dec b			;940d
L_940E:
	ld c,a			;940e
	ret			;940f
L_9410:
	ld a,l			;9410
	or h			;9411
	ret z			;9412
	ld a,h			;9413
	rla			;9414
	ld a,0ffh		;9415
	ret c			;9417
	ld a,001h		;9418
	ret			;941a
L_941B:
	push ix		;941b
	pop hl			;941d
	ld e,l			;941e
	ld d,h			;941f
	inc de			;9420
	ld bc,0001fh		;9421
	ld (hl),000h		;9424
	ldir		;9426
	ret			;9428
L_9429:
	ld ix,0c520h		;9429
	ld de,00020h		;942d
	ld b,00fh		;9430
	ld c,a			;9432
L_9433:
	ld a,(ix+000h)		;9433
	and a			;9436
	jr z,L_943E		;9437
	ld a,c			;9439
	cp (ix+001h)		;943a
	ret z			;943d
L_943E:
	add ix,de		;943e
	djnz L_9433		;9440
	scf			;9442
	ret			;9443
L_9444:
	ld a,(ix+016h)		;9444
	jr L_9451		;9447
L_9449:
	ld a,(ix+016h)		;9449
L_944C:
	ld b,a			;944c
	and 00fh		;944d
	ld c,a			;944f
	ld a,b			;9450
L_9451:
	and 0f0h		;9451
	rrca			;9453
	rrca			;9454
	rrca			;9455
	rrca			;9456
	ld b,a			;9457
	ret			;9458
L_9459:
	ld a,(ix+012h)		;9459
L_945C:
	inc a			;945c
	scf			;945d
	ret z			;945e
	ld b,a			;945f
	ld hl,(0ae02h)		;9460
	ld de,0000ch		;9463
	jr L_9469		;9466
L_9468:
	add hl,de			;9468
L_9469:
	ld a,(hl)			;9469
	inc a			;946a
	jr z,L_9471		;946b
	djnz L_9468		;946d
	and a			;946f
	ret			;9470
L_9471:
	inc hl			;9471
	jr L_9469		;9472
L_9474:
	ld hl,(0ae02h)		;9474
	ld c,000h		;9477
	and a			;9479
	ret z			;947a
	ld b,a			;947b
	ld de,0000ch		;947c
L_947F:
	call L_9486		;947f
	inc hl			;9482
	djnz L_947F		;9483
	ret			;9485
L_9486:
	ld a,(hl)			;9486
	inc a			;9487
	ret z			;9488
	add hl,de			;9489
	inc c			;948a
	jr L_9486		;948b

; ----------------------------------------------------------------------
; DATOS sin identificar  0x948d..0x9493  (6 bytes)
DATA_948D:
	defb 0cdh,050h,033h,0e5h,0ddh,0e1h	; 948d

; ======================================================================
; CODIGO 0x9493..0x957f  (236 bytes)
; ======================================================================


L_9493:
	call L_94DC		;9493
	ld (ix+000h),007h		;9496
	ld a,0ffh		;949a
	ld (ix+001h),a		;949c
	xor a			;949f
	ld (ix+002h),a		;94a0
	ld (ix+01dh),a		;94a3
	ld l,(ix+008h)		;94a6
	ld e,(ix+00ah)		;94a9
	ld a,(ix+016h)		;94ac
	and 00fh		;94af
	sub 002h		;94b1
	ld b,a			;94b3
	add a,l			;94b4
	ld l,a			;94b5
	ld a,b			;94b6
	add a,e			;94b7
	ld e,a			;94b8
	ld (ix+008h),l		;94b9
	ld (ix+00ah),e		;94bc
	ld (ix+010h),l		;94bf
	xor a			;94c2
	ld (ix+00eh),a		;94c3
	ld (ix+00fh),a		;94c6
	ld hl,081e0h		;94c9
	ld (ix+013h),l		;94cc
	ld (ix+014h),h		;94cf
	ld hl,02204h		;94d2
	ld (ix+015h),l		;94d5
	ld (ix+016h),h		;94d8
	ret			;94db
L_94DC:
	call L_9459		;94dc
	ret c			;94df
	push hl			;94e0
	ld a,008h		;94e1   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;94e3   ; -> motor suma_a_hl_m
	pop de			;94e6
	inc de			;94e7
	ld bc,00002h		;94e8
	ldir		;94eb
	ret			;94ed
L_94EE:
	ld hl,0c1c5h		;94ee
	ld (hl),000h		;94f1
	ld hl,l9502h		;94f3
	push hl			;94f6
	ld a,(0c1a4h)		;94f7
	and a			;94fa
	jr z,L_9507		;94fb
	dec a			;94fd
	ret nz			;94fe
	pop hl			;94ff
	jr L_9518		;9500
L_9502:
	xor a			;9502
	ld (0c341h),a		;9503
	ret			;9506
L_9507:
	ld hl,0957fh		;9507
L_950A:
	ld de,0c322h		;950a   ; DE apunta a 0xC322 sala_filas (la primera y la ultima fila de la sala en el mapa (bloques))
	jr L_9512		;950d
L_950F:
	ld de,0c33dh		;950f
L_9512:
	ld bc,00004h		;9512
	ldir		;9515
	ret			;9517
L_9518:
	ld a,(0c341h)		;9518
	and a			;951b
	jr z,L_9539		;951c
	call L_954C		;951e
	jr nc,L_9527		;9521
	call L_9592		;9523
	ret			;9526
L_9527:
	call L_955F		;9527
	ret nc			;952a
	ld a,c			;952b
	ld (0c341h),a		;952c
	call L_950F		;952f
	call L_95CC		;9532
	call L_9592		;9535
	ret			;9538
L_9539:
	call L_955F		;9539
	ld a,c			;953c
	jr c,L_9540		;953d
	xor a			;953f
L_9540:
	ld (0c341h),a		;9540
	push hl			;9543
	call L_950F		;9544
	pop hl			;9547
	call L_950A		;9548
	ret			;954b
L_954C:
	ld hl,(0ae0eh)		;954c
	ld a,(0c341h)		;954f
	dec a			;9552
	add a,a			;9553
	add a,a			;9554   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9555   ; -> motor suma_a_hl_m
	ex de,hl			;9558
	ld hl,(0c508h)		;9559
	ex de,hl			;955c
	jr $+38		;955d
L_955F:
	ld hl,(0ae0eh)		;955f
	ex de,hl			;9562
	ld hl,(0c508h)		;9563
	ex de,hl			;9566
	ld c,001h		;9567
L_9569:
	ld a,(hl)			;9569
	inc a			;956a
	jr z,L_957A		;956b
	push hl			;956d
	call L_9583		;956e
	pop hl			;9571
	ret c			;9572
	inc hl			;9573
	inc hl			;9574
	inc hl			;9575
	inc hl			;9576
	inc c			;9577
	jr L_9569		;9578
L_957A:
	ld hl,0957fh		;957a
	xor a			;957d
	ret			;957e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x957f..0x9583  (4 bytes)
DATA_957F:
	defb 000h,080h,000h,080h	; 957f

; ======================================================================
; CODIGO 0x9583..0x984d  (714 bytes)
; ======================================================================


L_9583:
	ld a,e			;9583
	cp (hl)			;9584
	ccf			;9585
	ret nc			;9586
	inc hl			;9587
	cp (hl)			;9588
	ret nc			;9589
	inc hl			;958a
	ld a,d			;958b
	cp (hl)			;958c
	ccf			;958d
	ret nc			;958e
	inc hl			;958f
	cp (hl)			;9590
	ret			;9591
L_9592:
	ld hl,0c33dh		;9592
	ld de,0c322h		;9595   ; DE apunta a 0xC322 sala_filas (la primera y la ultima fila de la sala en el mapa (bloques))
	ld c,000h		;9598
	call L_95AE		;959a
	call L_95B6		;959d
	call L_95AE		;95a0
	call L_95B6		;95a3
	xor a			;95a6
	cp c			;95a7
	ret z			;95a8
	inc a			;95a9
	ld (0c1c5h),a		;95aa
	ret			;95ad
L_95AE:
	ld a,(de)			;95ae
	cp (hl)			;95af
	call nz,L_95BE		;95b0
	inc hl			;95b3
	inc de			;95b4
	ret			;95b5
L_95B6:
	ld a,(de)			;95b6
	cp (hl)			;95b7
	call nz,L_95C3		;95b8
	inc hl			;95bb
	inc de			;95bc
	ret			;95bd
L_95BE:
	jr c,L_95C9		;95be
	dec a			;95c0
	jr L_95C6		;95c1
L_95C3:
	jr nc,L_95C9		;95c3
	inc a			;95c5
L_95C6:
	ld (de),a			;95c6
	inc c			;95c7
	ret			;95c8
L_95C9:
	ld a,(hl)			;95c9
	ld (de),a			;95ca
	ret			;95cb
L_95CC:
	call L_95E3		;95cc
	ld c,a			;95cf
	ld hl,0c33dh		;95d0
	ld de,0c322h		;95d3   ; DE apunta a 0xC322 sala_filas (la primera y la ultima fila de la sala en el mapa (bloques))
	ld b,004h		;95d6
L_95D8:
	rr c		;95d8
	jr c,L_95DE		;95da
	ld a,(hl)			;95dc
	ld (de),a			;95dd
L_95DE:
	inc hl			;95de
	inc de			;95df
	djnz L_95D8		;95e0
	ret			;95e2
L_95E3:
	ld hl,(0c506h)		;95e3
	ld a,l			;95e6
	and a			;95e7
	ld a,001h		;95e8
	jr nz,L_95EF		;95ea
	ld a,004h		;95ec
	dec h			;95ee
L_95EF:
	ret m			;95ef
	add a,a			;95f0
	ret			;95f1
L_95F2:
	bit 7,h		;95f2
	jp z,L_9635		;95f4
	push bc			;95f7
	push de			;95f8
	ld a,(hl)			;95f9
	call L_9653		;95fa
	jr nc,L_9610		;95fd
L_95FF:
	inc hl			;95ff
	ld b,(hl)			;9600
	ld (ix+000h),b		;9601
	inc hl			;9604
	call 009f5h		;9605   ; -> motor suma_a_hl_m
	ld a,(hl)			;9608
	pop de			;9609
	pop hl			;960a
	call L_9613		;960b
	and a			;960e
	ret			;960f
L_9610:
	pop de			;9610
	pop bc			;9611
	ret			;9612
L_9613:
	ld c,(hl)			;9613
	inc hl			;9614
	ld b,(hl)			;9615
	inc hl			;9616
	call L_9681		;9617
	call 009f5h		;961a   ; -> motor suma_a_hl_m
	jp L_9692		;961d
L_9620:
	bit 7,h		;9620
	jr z,L_9635		;9622
	push bc			;9624
	push de			;9625
	call L_966D		;9626
	jr nc,L_9632		;9629
	cp (hl)			;962b
	ccf			;962c
	jr c,L_9632		;962d
	jp L_95FF		;962f
L_9632:
	pop de			;9632
	pop bc			;9633
	ret			;9634
L_9635:
	push hl			;9635
	push bc			;9636
	pop hl			;9637
	pop bc			;9638
	set 6,h		;9639
	set 6,d		;963b
L_963D:
	push bc			;963d
	push hl			;963e
	push de			;963f
	ld c,b			;9640
	ld b,000h		;9641
	ldir		;9643
	pop hl			;9645
	ld bc,00080h		;9646
	add hl,bc			;9649
	ex de,hl			;964a
	pop hl			;964b
	add hl,bc			;964c
	pop bc			;964d
	dec c			;964e
	jr nz,L_963D		;964f
	scf			;9651
	ret			;9652
L_9653:
	ld b,a			;9653
	ld a,(ix+000h)		;9654
	and a			;9657
	jr z,L_9660		;9658
	inc a			;965a
	ret z			;965b
	dec (ix+000h)		;965c
	ret			;965f
L_9660:
	ld a,(ix+001h)		;9660
	inc a			;9663
	cp b			;9664
	jr c,L_9668		;9665
	xor a			;9667
L_9668:
	ld (ix+001h),a		;9668
	scf			;966b
	ret			;966c
L_966D:
	ld a,(ix+000h)		;966d
	and a			;9670
	jr z,L_9679		;9671
	inc a			;9673
	ret z			;9674
	dec (ix+000h)		;9675
	ret			;9678
L_9679:
	inc (ix+001h)		;9679
	ld a,(ix+001h)		;967c
	scf			;967f
	ret			;9680
L_9681:
	push hl			;9681
	push de			;9682
	push bc			;9683
	ld l,a			;9684
	ld h,b			;9685
	call 00a3ah		;9686   ; -> motor multiplica
	ld h,c			;9689
	call 00a3ah		;968a   ; -> motor multiplica
	ld a,l			;968d
	pop bc			;968e
	pop de			;968f
	pop hl			;9690
	ret			;9691
L_9692:
	push hl			;9692
	ld hl,04000h		;9693
	add hl,de			;9696
	ex de,hl			;9697
	pop hl			;9698
L_9699:
	push bc			;9699
	push de			;969a
	ld c,b			;969b
	ld b,000h		;969c
	ldir		;969e
	pop de			;96a0
	ex de,hl			;96a1
	ld bc,00080h		;96a2
	add hl,bc			;96a5
	ex de,hl			;96a6
	pop bc			;96a7
	dec c			;96a8
	jr nz,L_9699		;96a9
	ret			;96ab
L_96AC:
	call L_96B1		;96ac
	jr L_96CA		;96af
L_96B1:
	ld a,(0c1b9h)		;96b1
	and a			;96b4
	ret z			;96b5
	ld ix,0c339h		;96b6
	call L_96E3		;96ba
	ret nc			;96bd
	xor a			;96be
	ld (0c1b9h),a		;96bf
	ld (0c339h),a		;96c2
	dec a			;96c5
	ld (0c33ah),a		;96c6
	ret			;96c9
L_96CA:
	ld a,(0c338h)		;96ca
	and a			;96cd
	ret z			;96ce
	ld ix,0c33bh		;96cf
	call L_96E3		;96d3
	ret nc			;96d6
	xor a			;96d7
	ld (0c338h),a		;96d8
	ld (0c33bh),a		;96db
	dec a			;96de
	ld (0c33ch),a		;96df
	ret			;96e2
L_96E3:
	push ix		;96e3
	dec a			;96e5
	call L_96F1		;96e6
	call L_A49A		;96e9
	pop ix		;96ec
	jp L_9620		;96ee
L_96F1:
	ld de,(0ae08h)		;96f1
	ld l,a			;96f5
	ld h,000h		;96f6
	add hl,hl			;96f8
	call 009f5h		;96f9   ; -> motor suma_a_hl_m
	add hl,hl			;96fc
	add hl,de			;96fd
	ret			;96fe
L_96FF:
	and a			;96ff
	scf			;9700
	ret z			;9701
	push hl			;9702
	dec a			;9703
	call L_96F1		;9704
	push hl			;9707
	pop ix		;9708
	pop hl			;970a
	call L_971D		;970b
	ret c			;970e
	push af			;970f
	call L_975A		;9710
	call L_9746		;9713
	pop af			;9716
	call 009f5h		;9717   ; -> motor suma_a_hl_m
	ld a,(hl)			;971a
	and a			;971b
	ret			;971c
L_971D:
	push hl			;971d
	call L_9764		;971e
	ld a,l			;9721
	ld l,h			;9722
	ld h,a			;9723
	pop de			;9724
	call L_972C		;9725
	call L_9733		;9728
	ret			;972b
L_972C:
	ld a,d			;972c
	sub h			;972d
	ld d,a			;972e
	ld a,e			;972f
	sub l			;9730
	ld e,a			;9731
	ret			;9732
L_9733:
	push de			;9733
	call L_976B		;9734
	ld a,(hl)			;9737
	inc hl			;9738
	ld b,(hl)			;9739
	pop de			;973a
	cp e			;973b
	ret c			;973c
	ld a,e			;973d
	push de			;973e
	call 03347h		;973f   ; -> motor L_3347
	pop de			;9742
	add a,d			;9743
	and a			;9744
	ret			;9745
L_9746:
	push af			;9746
	call L_976B		;9747
	ld a,(hl)			;974a
	inc hl			;974b
	ld b,(hl)			;974c
	inc hl			;974d
	call 03347h		;974e   ; -> motor L_3347
	ld b,a			;9751
	pop af			;9752
	call 03347h		;9753   ; -> motor L_3347
	call 009f5h		;9756   ; -> motor suma_a_hl_m
	ret			;9759
L_975A:
	call L_9767		;975a
	ld a,(hl)			;975d   ; A = lo que se suma a HL (suma_a_hl)
	inc hl			;975e
	call 009f5h		;975f   ; -> motor suma_a_hl_m
	ld a,(hl)			;9762
	ret			;9763
L_9764:
	xor a			;9764
	jr L_976D		;9765
L_9767:
	ld a,002h		;9767
	jr L_976D		;9769
L_976B:
	ld a,004h		;976b
L_976D:
	push ix		;976d
	pop hl			;976f
	call 009f5h		;9770   ; -> motor suma_a_hl_m
	ld e,(hl)			;9773
	inc hl			;9774
	ld d,(hl)			;9775
	ex de,hl			;9776
	ret			;9777
L_9778:
	ld hl,0c1b8h		;9778   ; HL apunta a 0xC1B8 c1b8 (2: al estado 1)
	ld b,(hl)			;977b
	ld (hl),000h		;977c
	ld hl,0c1bbh		;977e
	ld a,(hl)			;9781
	and a			;9782
	ret z			;9783
	dec a			;9784
	jr nz,L_97B7		;9785
	inc hl			;9787
	ld b,(hl)			;9788
	inc hl			;9789
	ld c,(hl)			;978a
	inc hl			;978b
	ld a,(hl)			;978c
	inc a			;978d
	jr nz,L_97A2		;978e
	ld hl,0c1b8h		;9790   ; HL apunta a 0xC1B8 c1b8 (2: al estado 1)
	ld (hl),001h		;9793
	ld hl,(0c1c3h)		;9795
	inc b			;9798
	jr z,L_97D4		;9799
	dec b			;979b
	ld a,c			;979c
	ld (0c310h),a		;979d
	jr L_97BC		;97a0
L_97A2:
	dec a			;97a2
	ld (0c1a2h),a		;97a3
	ld a,c			;97a6
	ld (0c1bah),a		;97a7
	ld (0c310h),a		;97aa
	ld hl,0c1b8h		;97ad   ; HL apunta a 0xC1B8 c1b8 (2: al estado 1)
	ld (hl),002h		;97b0
	xor a			;97b2
	ld (0c207h),a		;97b3
	ret			;97b6
L_97B7:
	ld hl,0c1b8h		;97b7   ; HL apunta a 0xC1B8 c1b8 (2: al estado 1)
	ld (hl),b			;97ba
	ret			;97bb
L_97BC:
	ld a,c			;97bc
	call L_98A7		;97bd
	ld bc,00006h		;97c0
	add hl,bc			;97c3
	ld a,(hl)			;97c4
	ld de,0c1a3h		;97c5
	ex de,hl			;97c8
	cp (hl)			;97c9
	ex de,hl			;97ca
	jr nz,L_97D9		;97cb
	inc hl			;97cd
	jr L_97E2		;97ce
L_97D0:
	ld a,c			;97d0
	call L_98A7		;97d1
L_97D4:
	ld bc,00006h		;97d4
	add hl,bc			;97d7
	ld a,(hl)			;97d8
L_97D9:
	ld (0c1a3h),a		;97d9
	inc hl			;97dc
	push hl			;97dd
	call L_99B4		;97de
	pop hl			;97e1
L_97E2:
	ld a,(hl)			;97e2
	and 00fh		;97e3
	ld b,a			;97e5
	ld de,0fffbh		;97e6
	add hl,de			;97e9
	ld de,0c508h		;97ea
	call L_9829		;97ed
	ld bc,00004h		;97f0
	add hl,bc			;97f3
	ex de,hl			;97f4
	ld a,(de)			;97f5
	ld b,a			;97f6
	inc b			;97f7
	call z,L_9869		;97f8
	ld (0c320h),a		;97fb   ; 0xC320 vista_y = A (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	inc de			;97fe
	ld a,(de)			;97ff
	ld b,a			;9800
	inc b			;9801
	call z,L_9879		;9802
	ld (0c321h),a		;9805   ; 0xC321 vista_x = A (la columna del mapa a la izquierda de la pantalla (en bloques; se ven 30))
	call L_9861		;9808
	call L_91D5		;980b
L_980E:
	ld hl,(0c50ah)		;980e
	push hl			;9811
	ld hl,00000h		;9812
	ld ix,0c500h		;9815
	call L_9231		;9819
	call L_9861		;981c
	pop de			;981f
	ld hl,(0c50ah)		;9820
	and a			;9823
	sbc hl,de		;9824
	jr nz,L_980E		;9826
	ret			;9828
L_9829:
	call L_9841		;9829
	ld a,(0c1bfh)		;982c
	sub c			;982f
	call L_9837		;9830
	ld a,(0c1c0h)		;9833
	sub b			;9836
L_9837:
	ex de,hl			;9837
	sub (hl)			;9838
	ex de,hl			;9839
	neg		;983a
	add a,(hl)			;983c
	ld (de),a			;983d
	inc hl			;983e
	inc de			;983f
	ret			;9840
L_9841:
	push hl			;9841
	ld a,b			;9842   ; A = la entrada (palabra_de_tabla)
	ld hl,0984dh		;9843   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;9846   ; -> motor palabra_de_tabla_m
	push hl			;9849
	pop bc			;984a
	pop hl			;984b
	ret			;984c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x984d..0x9861  (20 bytes)
DATA_984D:
	defb 0ffh,000h,000h,002h,001h,000h,000h,0feh,0ffh,000h,001h,000h,0feh,000h,000h,003h	; 984d  ................
	defb 002h,000h,000h,0fdh	; 985d

; ======================================================================
; CODIGO 0x9861..0x9979  (280 bytes)
; ======================================================================


L_9861:
	ld ix,0c500h		;9861
	call L_920C		;9865
	ret			;9868
L_9869:
	ld a,(0c508h)		;9869
	ld hl,0c50ah		;986c
	sub (hl)			;986f
	ld hl,(0c332h)		;9870
	ld c,012h		;9873
	call L_9885		;9875
	ret			;9878
L_9879:
	ld a,(0c509h)		;9879
	ld hl,0c50bh		;987c
	sub (hl)			;987f
	ld hl,(0c334h)		;9880
	ld c,01eh		;9883
L_9885:
	push de			;9885
	call L_988B		;9886
	pop de			;9889
	ret			;988a
L_988B:
	inc l			;988b
	ld b,a			;988c
	add a,040h		;988d
	push af			;988f
	ld a,l			;9890
	add a,040h		;9891
	ld e,a			;9893
	ld a,h			;9894
	sub c			;9895
	ld h,a			;9896
	add a,040h		;9897
	ld d,a			;9899
	pop af			;989a
	cp e			;989b
	jr nc,L_98A0		;989c
	ld a,l			;989e
	ret			;989f
L_98A0:
	cp d			;98a0
	jr c,L_98A5		;98a1
	ld a,h			;98a3
	ret			;98a4
L_98A5:
	ld a,b			;98a5
	ret			;98a6
L_98A7:
	ld l,a			;98a7
	ld h,000h		;98a8
	add hl,hl			;98aa
	add hl,hl			;98ab
	call 009f5h		;98ac   ; -> motor suma_a_hl_m
	add hl,hl			;98af
	ld de,(0ae06h)		;98b0
	add hl,de			;98b4
	ret			;98b5
L_98B6:
	ld a,(hl)			;98b6
	inc hl			;98b7
	call L_98E4		;98b8
	push hl			;98bb
	ld hl,0c1bbh		;98bc
	ld (hl),001h		;98bf
	inc hl			;98c1
	ld b,0ffh		;98c2
	cp b			;98c4
	jr z,L_98C8		;98c5
	inc b			;98c7
L_98C8:
	ld (hl),b			;98c8
	inc hl			;98c9
	ld (hl),a			;98ca
	inc hl			;98cb
	pop de			;98cc
	ld (0c1c3h),de		;98cd
	inc de			;98d1
	ld a,(de)			;98d2
	ld (hl),a			;98d3
	ld hl,0c508h		;98d4
	ld de,0c1bfh		;98d7
	ld bc,00002h		;98da
	ldir		;98dd
	ld hl,0c1bfh		;98df
	inc (hl)			;98e2
	ret			;98e3
L_98E4:
	push af			;98e4
	push hl			;98e5
	ld hl,0c208h		;98e6
	ld de,0c209h		;98e9
	ld bc,0000bh		;98ec
	ld (hl),000h		;98ef
	ldir		;98f1
	pop hl			;98f3
	ld de,0c209h		;98f4
	ld bc,00003h		;98f7
	ldir		;98fa
	inc de			;98fc
	inc de			;98fd
	ld bc,00004h		;98fe
	ldir		;9901
	ld hl,0c208h		;9903
	pop af			;9906
	ret			;9907
L_9908:
	ld de,(0c090h)		;9908   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;990c   ; -> motor lee_variable
	and a			;990f
	jr z,L_991E		;9910
	ld a,(0c098h)		;9912
	call 0311ah		;9915   ; -> motor L_311A
	xor a			;9918
	call L_995B		;9919
	jr L_9953		;991c
L_991E:
	ld de,02034h		;991e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;9921   ; -> motor lee_variable
	ld b,a			;9924
	ld a,(0c092h)		;9925
	and 07fh		;9928
	cp b			;992a
	jr nz,L_9953		;992b
	call L_9962		;992d
	jr z,L_9953		;9930
	ld a,(0c094h)		;9932
	call 00257h		;9935   ; -> motor L_0257
	ld a,(0c09ah)		;9938
	call 0313ah		;993b   ; -> motor L_313A
	ld a,(0c096h)		;993e
	call 0311ah		;9941   ; -> motor L_311A
	ld a,001h		;9944
	call L_995B		;9946
	ld de,02008h		;9949   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(0c092h)		;994c   ; A = el valor (pon_variable)
	call 018e1h		;994f   ; -> motor pon_variable
	ret			;9952
L_9953:
	ld a,001h		;9953   ; A = el valor (pon_variable)
	ld de,0177dh		;9955   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;9958   ; -> motor pon_variable
L_995B:
	ld de,(0c090h)		;995b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;995f   ; -> motor pon_variable
L_9962:
	ld hl,09979h		;9962
	call 009f5h		;9965   ; -> motor suma_a_hl_m
	ld b,(hl)			;9968
L_9969:
	push bc			;9969
	call 005bdh		;996a   ; -> motor espera_cuadro_m
	call 00b81h		;996d   ; -> motor lee_mandos_m
	pop bc			;9970
	ld a,(0c01bh)		;9971   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	and a			;9974
	jr z,L_9969		;9975
	and b			;9977
	ret			;9978

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9979..0x99b4  (59 bytes)
DATA_9979:
	defb 00fh,002h,001h,008h,004h,0f5h,0cdh,0a4h,099h,0f1h,004h,005h,0c8h,01fh,021h,010h	; 9979  ..............!.
	defb 0c3h,07eh,038h,008h,03dh,0b8h,038h,002h,078h,03dh,018h,005h,03ch,0b8h,038h,001h	; 9989  .~8.=.8.x=..<.8.
	defb 0afh,077h,03ch,021h,015h,0c3h,077h,023h,036h,0ffh,0c9h,02ah,006h,0aeh,006h,000h	; 9999  .w<!..w#6..*....
	defb 07eh,0feh,0ffh,0c8h,004h,011h,00ah,000h,019h,018h,0f5h	; 99a9  ~..........

; ======================================================================
; CODIGO 0x99b4..0x9a85  (209 bytes)
; ======================================================================


L_99B4:
	ld hl,(0ae00h)		;99b4
	ld a,(0c1a3h)		;99b7
	call L_9AB9		;99ba
	ld a,(hl)			;99bd
	inc hl			;99be
	push hl			;99bf
	call L_99E0		;99c0
	pop hl			;99c3
	call L_9A31		;99c4
	ld a,(0c1c7h)		;99c7
	call L_90E4		;99ca
	ld a,(0c1a3h)		;99cd
	ld (0c1c7h),a		;99d0
	ld a,(0c1a2h)		;99d3
	ld (0c1c6h),a		;99d6
	call L_9A9D		;99d9
	call 032d2h		;99dc   ; -> motor bloques_borra
	ret			;99df
L_99E0:
	ld hl,0ae18h		;99e0
	call L_9AB9		;99e3
	ld a,(hl)			;99e6
	ld b,a			;99e7
	rlca			;99e8
	and 001h		;99e9
	ld (0c1a4h),a		;99eb
	xor a			;99ee
	ld (0c341h),a		;99ef
	ld a,b			;99f2
	and 01fh		;99f3
	call L_9AA8		;99f5
	ld a,b			;99f8
	rlca			;99f9
	rlca			;99fa
	rlca			;99fb
	and 003h		;99fc
	call L_9A3A		;99fe
	inc hl			;9a01
	ld a,(hl)			;9a02
	ld (0c330h),a		;9a03
	inc hl			;9a06
	ld a,(hl)			;9a07
	ld (0c331h),a		;9a08
	inc hl			;9a0b
	ld a,(hl)			;9a0c
	ld (0c368h),a		;9a0d
	inc hl			;9a10
	ld a,(hl)			;9a11
	rlca			;9a12
	rlca			;9a13
	and 003h		;9a14
	call L_9A55		;9a16
	ld a,(hl)			;9a19
	and 03fh		;9a1a
	ld (0c1c9h),a		;9a1c
	ld hl,00000h		;9a1f
	ld (0c1d4h),hl		;9a22
	ld hl,0c0c0h		;9a25
	ld (0c1f5h),hl		;9a28
	ld a,0feh		;9a2b
	ld (0c1f7h),a		;9a2d
	ret			;9a30
L_9A31:
	ld de,0c332h		;9a31
	ld bc,00004h		;9a34
	ldir		;9a37
	ret			;9a39
L_9A3A:
	ld (0c1cah),a		;9a3a
	and a			;9a3d
	ret z			;9a3e
	push hl			;9a3f
	push bc			;9a40
	dec a			;9a41
	add a,a			;9a42
	add a,a			;9a43   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0a466h		;9a44
	call 009f5h		;9a47   ; -> motor suma_a_hl_m
	ld de,0c1cbh		;9a4a
	ld bc,00004h		;9a4d
	ldir		;9a50
	pop bc			;9a52
	pop hl			;9a53
	ret			;9a54
L_9A55:
	push hl			;9a55
	call 00a33h		;9a56   ; -> motor por_8
	ld de,(0ae16h)		;9a59
	add hl,de			;9a5d
	push hl			;9a5e
	ld hl,09a85h		;9a5f
	ld de,0c343h		;9a62   ; DE apunta a 0xC343 copia_paleta_m (copia de la paleta (16 colores x 2 bytes))
	ld bc,00016h		;9a65
	ldir		;9a68
	pop hl			;9a6a
	ld bc,00008h		;9a6b
	ldir		;9a6e
	ld hl,09a9bh		;9a70
	ld bc,00002h		;9a73
	ldir		;9a76
	ld a,(0c219h)		;9a78
	and a			;9a7b
	jr nz,L_9A83		;9a7c
	ld a,001h		;9a7e
	ld (0c363h),a		;9a80
L_9A83:
	pop hl			;9a83
	ret			;9a84

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9a85..0x9a9d  (24 bytes)
DATA_9A85:
	defb 000h,000h,077h,007h,004h,000h,007h,006h,070h,000h,070h,007h,033h,003h,074h,005h	; 9a85  ..w.....p.p.3.t.
	defb 055h,005h,060h,003h,040h,001h,000h,000h	; 9a95  U.`.@...

; ======================================================================
; CODIGO 0x9a9d..0x9b96  (249 bytes)
; ======================================================================


L_9A9D:
	ld hl,0c328h		;9a9d
	ld a,(hl)			;9aa0
	and a			;9aa1
	ret z			;9aa2
	ld (hl),000h		;9aa3
	jp L_A418		;9aa5
L_9AA8:
	push hl			;9aa8
	push bc			;9aa9
	ld hl,0c327h		;9aaa
	cp (hl)			;9aad
	jr z,L_9AB6		;9aae
	ld (hl),a			;9ab0
	ld a,001h		;9ab1
	ld (0c328h),a		;9ab3
L_9AB6:
	pop bc			;9ab6
	pop hl			;9ab7
	ret			;9ab8
L_9AB9:
	push de			;9ab9
	ex de,hl			;9aba
	ld l,a			;9abb
	ld h,000h		;9abc
	add hl,hl			;9abe
	add hl,hl			;9abf
	call 009f5h		;9ac0   ; -> motor suma_a_hl_m
	add hl,de			;9ac3
	pop de			;9ac4
	ret			;9ac5
L_9AC6:
	ld hl,(0ae0ch)		;9ac6
	ld e,(hl)			;9ac9
	inc hl			;9aca
	ld d,(hl)			;9acb
	ex de,hl			;9acc
	bit 7,a		;9acd
	jr z,L_9AD4		;9acf
	ld hl,0a28eh		;9ad1
L_9AD4:
	and 07fh		;9ad4   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;9ad6   ; -> motor palabra_de_tabla_m
	jp (hl)			;9ad9
L_9ADA:
	ld a,(ix+002h)		;9ada
	cp 0feh		;9add
	jr nc,L_9AF3		;9adf
	rla			;9ae1
	jr nc,L_9AE7		;9ae2
	ld hl,0a2a8h		;9ae4
L_9AE7:
	ld a,(ix+00eh)		;9ae7
	and a			;9aea
	jr z,L_9AF7		;9aeb
	inc a			;9aed
	jr z,L_9AF7		;9aee
	dec (ix+00eh)		;9af0
L_9AF3:
	ld hl,00000h		;9af3
	ret			;9af6
L_9AF7:
	ld a,(ix+005h)		;9af7
	and a			;9afa
	jr z,L_9B07		;9afb
	call L_9B6F		;9afd
	dec (ix+005h)		;9b00
	ld (ix+00eh),c		;9b03
	ret			;9b06
L_9B07:
	push hl			;9b07
	call L_9B3A		;9b08
	call L_9B6F		;9b0b
	pop de			;9b0e
	cp 005h		;9b0f
	jr nc,L_9B1D		;9b11
	call L_9B2B		;9b13
	ld (ix+005h),b		;9b16
	ld (ix+00eh),c		;9b19
	ret			;9b1c
L_9B1D:
	cp 0f0h		;9b1d
	jp nc,L_9C0E		;9b1f
	ex de,hl			;9b22
	call L_9BA0		;9b23
	call L_9B2B		;9b26
	jr L_9B07		;9b29
L_9B2B:
	ld a,(ix+003h)		;9b2b
	dec a			;9b2e
	ret nz			;9b2f
	bit 5,(ix+01dh)		;9b30
	ret nz			;9b34
	ld (ix+00fh),000h		;9b35
	ret			;9b39
L_9B3A:
	push hl			;9b3a
	ld a,(ix+002h)		;9b3b
	and 07fh		;9b3e   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;9b40   ; -> motor palabra_de_tabla_m
	inc hl			;9b43
	ld a,(ix+003h)		;9b44
	inc (ix+003h)		;9b47
	and a			;9b4a
	jr z,L_9B59		;9b4b
	dec a			;9b4d   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9b4e   ; -> motor suma_a_hl_m
	ld a,(hl)			;9b51
	cp 080h		;9b52
	jr nc,L_9B59		;9b54
	inc (ix+003h)		;9b56
L_9B59:
	pop hl			;9b59
	ret			;9b5a
L_9B5B:
	ld a,(ix+002h)		;9b5b
	and 07fh		;9b5e   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;9b60   ; -> motor palabra_de_tabla_m
	ld a,(hl)			;9b63
	inc hl			;9b64
	push af			;9b65
	ld a,(ix+003h)		;9b66
	dec a			;9b69   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9b6a   ; -> motor suma_a_hl_m
	pop af			;9b6d
	ret			;9b6e
L_9B6F:
	call L_9B5B		;9b6f
	ld c,a			;9b72
	ld a,(hl)			;9b73
	inc hl			;9b74
	ld b,(hl)			;9b75
	inc hl			;9b76
	cp 0f0h		;9b77
	jr nc,L_9B87		;9b79
	cp 080h		;9b7b
	jr c,L_9B83		;9b7d
	sub 080h		;9b7f
	ld b,000h		;9b81
L_9B83:
	cp 005h		;9b83
	jr c,L_9B8B		;9b85
L_9B87:
	ld hl,00000h		;9b87
	ret			;9b8a
L_9B8B:
	push bc			;9b8b
	push af			;9b8c
	ld hl,09b96h		;9b8d   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;9b90   ; -> motor palabra_de_tabla_m
	pop af			;9b93
	pop bc			;9b94
	ret			;9b95

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9b96..0x9ba0  (10 bytes)
DATA_9B96:
	defb 000h,000h,001h,000h,000h,0ffh,000h,001h,0ffh,000h	; 9b96  ..........

; ======================================================================
; CODIGO 0x9ba0..0x9bae  (14 bytes)
; ======================================================================


L_9BA0:
	push hl			;9ba0
	call L_9BA6		;9ba1
	pop hl			;9ba4
	ret			;9ba5
L_9BA6:
	sub 005h		;9ba6
	cp 00bh		;9ba8
	ret nc			;9baa
	call 009ffh		;9bab   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_9BAE: Tabla de saltos (11 destinos de codigo), tras el call de
;   0x9BAB
;   0x9bae..0x9bc4  (22 bytes)
DATA_saltos_9BAE:
	defw 09bc4h,09bc9h,09bceh,09bd3h,09bd8h,09bdch,09be1h,09be7h	; 9bae
	defw 09bebh,09bf1h,09bf8h	; 9bbe  -> L_9BEB L_9BF1 L_9BF8

; ======================================================================
; CODIGO 0x9bc4..0x9deb  (551 bytes)
; ======================================================================


L_9BC4:
	res 6,(ix+01dh)		;9bc4
	ret			;9bc8
L_9BC9:
	set 6,(ix+01dh)		;9bc9
	ret			;9bcd
L_9BCE:
	set 5,(ix+01dh)		;9bce
	ret			;9bd2
L_9BD3:
	res 5,(ix+01dh)		;9bd3
	ret			;9bd7
L_9BD8:
	ld (ix+003h),b		;9bd8
	ret			;9bdb
L_9BDC:
	ld a,b			;9bdc
	ld (0c311h),a		;9bdd
	ret			;9be0
L_9BE1:
	ld a,b			;9be1
	inc a			;9be2
	ld (0c312h),a		;9be3
	ret			;9be6
L_9BE7:
	ld a,b			;9be7
	jp 00257h		;9be8   ; -> motor L_0257
L_9BEB:
	ld a,0feh		;9beb
	ld (0c502h),a		;9bed
L_9BF0:
	ret			;9bf0
L_9BF1:
	ld a,000h		;9bf1
	ld (0c502h),a		;9bf3
	jr L_9BF0		;9bf6
L_9BF8:
	ld e,b			;9bf8
	bit 7,e		;9bf9
	ld d,000h		;9bfb
	jr z,L_9C00		;9bfd
	dec d			;9bff
L_9C00:
	ld l,(ix+013h)		;9c00
	ld h,(ix+014h)		;9c03
	add hl,de			;9c06
	ld (ix+013h),l		;9c07
	ld (ix+014h),h		;9c0a
	ret			;9c0d
L_9C0E:
	cp 0fdh		;9c0e
	jr nc,L_9C19		;9c10
	sub 0f0h		;9c12
	ld (ix+000h),a		;9c14
	ld a,b			;9c17
	dec a			;9c18
L_9C19:
	inc a			;9c19
	ld (ix+002h),a		;9c1a
	ld hl,00000h		;9c1d
	ld (ix+003h),h		;9c20
	ld (ix+00eh),h		;9c23
	ld (ix+005h),h		;9c26
	ret			;9c29
L_9C2A:
	ld hl,0c206h		;9c2a
	ld b,(hl)			;9c2d
	ld (hl),a			;9c2e
	and a			;9c2f
	jr z,L_9C4C		;9c30
	dec b			;9c32
	inc b			;9c33
	ret nz			;9c34
	ld hl,0c0c4h		;9c35
	ld (hl),000h		;9c38
	call L_9CE8		;9c3a
	push af			;9c3d
	call L_9C6B		;9c3e
	exx			;9c41
	pop bc			;9c42
	rl b		;9c43
	exx			;9c45
	jp nc,L_9D0E		;9c46
	jp L_9D0B		;9c49
L_9C4C:
	ld a,b			;9c4c
	and a			;9c4d
	ret z			;9c4e
	call L_9CE8		;9c4f
	push af			;9c52
	call L_9C63		;9c53
	exx			;9c56
	pop bc			;9c57
	rl b		;9c58
	rl b		;9c5a
	exx			;9c5c
	jp nc,L_9D1B		;9c5d
	jp L_9D24		;9c60
L_9C63:
	ld hl,00000h		;9c63
	call L_9CD0		;9c66
	ex de,hl			;9c69
	ret			;9c6a
L_9C6B:
	and 03fh		;9c6b
	cp 002h		;9c6d
	jr c,L_9C82		;9c6f
	push af			;9c71
	call L_9C87		;9c72
	pop bc			;9c75
	call L_9C8D		;9c76
	call L_9C63		;9c79
	ld de,08050h		;9c7c
	ld a,003h		;9c7f
	ret			;9c81
L_9C82:
	call L_9C87		;9c82
	jr L_9C63		;9c85
L_9C87:
	call 032aah		;9c87   ; -> motor L_32AA
	jp 032d2h		;9c8a   ; -> motor bloques_borra
L_9C8D:
	push ix		;9c8d
	inc ix		;9c8f
	inc ix		;9c91
	inc ix		;9c93
	inc ix		;9c95
	ld hl,08050h		;9c97
	ld c,003h		;9c9a
	call L_9CB2		;9c9c
	pop ix		;9c9f
	ret			;9ca1
L_9CA2:
	ld b,a			;9ca2
	inc b			;9ca3
	ld a,(0c206h)		;9ca4
	and a			;9ca7
	ret z			;9ca8
	call L_9CEA		;9ca9
	ld b,a			;9cac
	ld a,(0c028h)		;9cad   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld c,a			;9cb0
	ex de,hl			;9cb1
L_9CB2:
	xor a			;9cb2
	cp b			;9cb3
	ret z			;9cb4
L_9CB5:
	push bc			;9cb5
	push hl			;9cb6
	push bc			;9cb7
	call L_9CD0		;9cb8
	exx			;9cbb
	pop bc			;9cbc
	ld b,a			;9cbd   ; BC = ancho x alto (copia_hmmm)
	ld a,c			;9cbe
	add a,a			;9cbf
	add a,a			;9cc0
	or b			;9cc1   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	exx			;9cc2
	call 00f0ch		;9cc3   ; -> motor copia_hmmm_nucleo
	ld bc,00007h		;9cc6
	add ix,bc		;9cc9
	pop hl			;9ccb
	pop bc			;9ccc
	djnz L_9CB5		;9ccd
	ret			;9ccf
L_9CD0:
	ld e,(ix+000h)		;9cd0
	ld d,(ix+001h)		;9cd3
	add hl,de			;9cd6
	ex de,hl			;9cd7
	ld c,(ix+002h)		;9cd8
	ld b,(ix+003h)		;9cdb
	ld l,(ix+004h)		;9cde
	ld h,(ix+005h)		;9ce1
	ld a,(ix+006h)		;9ce4
	ret			;9ce7
L_9CE8:
	ld b,000h		;9ce8
L_9CEA:
	push bc			;9cea
	dec a			;9ceb   ; A = la entrada (palabra_de_tabla)
	ld hl,(0ae10h)		;9cec   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;9cef   ; -> motor palabra_de_tabla_m
	pop af			;9cf2
	push hl			;9cf3
	push af			;9cf4
	xor a			;9cf5
	call L_9D05		;9cf6
	ld e,(hl)			;9cf9
	inc hl			;9cfa
	ld d,(hl)			;9cfb
	pop af			;9cfc
	pop hl			;9cfd
	call L_9D05		;9cfe
	push hl			;9d01
	pop ix		;9d02
	ret			;9d04
L_9D05:
	call 00a10h		;9d05   ; -> motor palabra_de_tabla_m
	ld a,(hl)			;9d08
	inc hl			;9d09
	ret			;9d0a
L_9D0B:
	jp L_9D2E		;9d0b
L_9D0E:
	ex de,hl			;9d0e
	push hl			;9d0f
	ld l,a			;9d10   ; HL = desde (x, y) (copia_hmmm)
	ld a,(0c028h)		;9d11   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;9d14
	add a,a			;9d15
	or l			;9d16   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	pop hl			;9d17
	jp 00f0ch		;9d18   ; -> motor copia_hmmm_nucleo
L_9D1B:
	ld a,(0c028h)		;9d1b   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;9d1e
	push hl			;9d20
	pop de			;9d21
	jr L_9D0E		;9d22
L_9D24:
	push hl			;9d24
	pop de			;9d25
	ld a,(0c028h)		;9d26   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;9d29
	jp L_9D34		;9d2b
L_9D2E:
	call L_9D3A		;9d2e
	jp 028eeh		;9d31   ; -> motor L_28EE
L_9D34:
	call L_9D3A		;9d34
	jp 02907h		;9d37   ; -> motor L_2907
L_9D3A:
	ex de,hl			;9d3a
	exx			;9d3b
	ld h,a			;9d3c
	ld a,(0c028h)		;9d3d   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;9d40
	ld c,003h		;9d41
	exx			;9d43
	ld a,002h		;9d44
	ret			;9d46
L_9D47:
	call L_9DAD		;9d47
	call L_9DCA		;9d4a
	call L_9DB1		;9d4d
L_9D50:
	call 00b81h		;9d50   ; -> motor lee_mandos_m
	ld a,(0c01ah)		;9d53   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	bit 5,a		;9d56
	jr nz,L_9D93		;9d58
	bit 4,a		;9d5a
	jr nz,L_9D7E		;9d5c
	and 003h		;9d5e
	jr z,L_9D79		;9d60
	ld a,(0c028h)		;9d62   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld b,a			;9d65
	ld hl,0c1b7h		;9d66
	ld a,(hl)			;9d69
	ld c,a			;9d6a
	xor 001h		;9d6b
	ld (hl),a			;9d6d
	ld hl,09e00h		;9d6e
	call 026c2h		;9d71   ; -> motor L_26C2
	ld a,064h		;9d74
	call 00257h		;9d76   ; -> motor L_0257
L_9D79:
	call 005bdh		;9d79   ; -> motor espera_cuadro_m
	jr L_9D50		;9d7c
L_9D7E:
	ld a,065h		;9d7e
	call 00257h		;9d80   ; -> motor L_0257
	ld a,(0c1b7h)		;9d83
	or a			;9d86
	push af			;9d87
	call z,L_9EC9		;9d88
	pop af			;9d8b
	call nz,L_9E08		;9d8c
	call 032d2h		;9d8f   ; -> motor bloques_borra
	ret			;9d92
L_9D93:
	ld hl,05040h		;9d93
	ld de,05040h		;9d96
	ld bc,06020h		;9d99
	exx			;9d9c
	ld a,(0c028h)		;9d9d   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;9da0
	xor 001h		;9da1
	ld h,a			;9da3
	ld c,003h		;9da4
	exx			;9da6
	ld a,004h		;9da7
	call 02907h		;9da9   ; -> motor L_2907
	ret			;9dac
L_9DAD:
	call 032aah		;9dad   ; -> motor L_32AA
	ret			;9db0
L_9DB1:
	ld hl,00050h		;9db1
	ld de,05040h		;9db4
	ld bc,06020h		;9db7
	exx			;9dba
	ld h,003h		;9dbb
	ld a,(0c028h)		;9dbd   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld l,a			;9dc0
	ld c,003h		;9dc1
	exx			;9dc3
	ld a,004h		;9dc4
	call 028eeh		;9dc6   ; -> motor L_28EE
	ret			;9dc9
L_9DCA:
	ld hl,00050h		;9dca   ; HL = los bytes (hmmc)
	ld bc,06020h		;9dcd   ; BC = ancho x alto (hmmc)
	ld d,003h		;9dd0   ; DE = a (x, y) (hmmc)
	ld a,022h		;9dd2   ; A = la pagina (hmmc)
	call 00ed0h		;9dd4   ; -> motor hmmc_nucleo
	ld hl,09debh		;9dd7
	ld a,003h		;9dda
	call 037deh		;9ddc   ; -> motor L_37DE
	ld hl,0c1b7h		;9ddf
	ld de,09e04h		;9de2
	ld b,003h		;9de5
	call 026e2h		;9de7   ; -> motor L_26E2
	ret			;9dea

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9deb..0x9e08  (29 bytes)
DATA_9DEB:
	defb 012h,056h,062h,067h,06fh,05eh,067h,06dh,068h,06bh,072h,000h,012h,062h,06ch,06dh	; 9deb  .Vbgo^gmhkr..blm
	defb 05ah,06dh,06eh,06ch,0ffh,046h,056h,052h,056h,056h,006h,062h,006h	; 9dfb  Zmnl.FVRVV.b.

; ======================================================================
; CODIGO 0x9e08..0x9e20  (24 bytes)
; ======================================================================


L_9E08:
	ld hl,09e20h		;9e08
	call L_9E9D		;9e0b
	call 02d1eh		;9e0e   ; -> motor pinta_estado
L_9E11:
	call 00b81h		;9e11   ; -> motor lee_mandos_m
	ld a,(0c01ah)		;9e14   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and a			;9e17
	jr z,L_9E11		;9e18
	ld a,065h		;9e1a
	call 00257h		;9e1c   ; -> motor L_0257
	ret			;9e1f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9e20..0x9e9d  (125 bytes)
DATA_9E20:
	defb 008h,020h,090h,0c0h,060h,00ch,0e9h,06ch,06dh,05ah,06dh,06eh,06ch,0eah,000h,028h	; 9e20  . ..`..lmZmnl..(
	defb 020h,065h,062h,05fh,05eh,0e8h,000h,050h,028h,0f5h,000h,028h,034h,06bh,05ah,067h	; 9e30   eb_^..P(..(4kZg
	defb 064h,0e8h,000h,028h,040h,05eh,071h,069h,0feh,0e8h,000h,050h,048h,0f5h,000h,028h	; 9e40  d..(@^qi...PH..(
	defb 05ch,06ch,06dh,06bh,0feh,0e8h,000h,028h,068h,065h,06fh,065h,0feh,0e8h,000h,028h	; 9e50  \lmk...(heoe...(
	defb 074h,05eh,071h,069h,0feh,0e8h,000h,050h,07ch,0f5h,000h,088h,028h,05dh,05eh,05fh	; 9e60  t^qi...P|...(]^_
	defb 0e8h,000h,088h,034h,065h,06fh,065h,0e8h,000h,088h,040h,05eh,071h,069h,0e8h,000h	; 9e70  ...4eoe...@^qi..
	defb 0a8h,048h,0f5h,000h,088h,05ch,06ch,069h,05dh,0e8h,000h,088h,068h,065h,06fh,065h	; 9e80  .H...\li]...heoe
	defb 0e8h,000h,088h,074h,05eh,071h,069h,0e8h,000h,0a8h,07ch,0f5h,0ffh	; 9e90  ...t^qi...|..

; ======================================================================
; CODIGO 0x9e9d..0x9f4b  (174 bytes)
; ======================================================================


L_9E9D:
	push hl			;9e9d
	push de			;9e9e
	ld e,(hl)			;9e9f
	inc hl			;9ea0
	ld d,(hl)			;9ea1
	inc hl			;9ea2
	ld c,(hl)			;9ea3
	inc hl			;9ea4
	ld b,(hl)			;9ea5   ; BC = ancho x alto (hmmc)
	ex de,hl			;9ea6
	pop de			;9ea7
	ld a,(0c028h)		;9ea8   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;9eab   ; DE = a (x, y) (hmmc)
	ld a,022h		;9eac   ; A = la pagina (hmmc)
	push hl			;9eae
	push bc			;9eaf
	call 00ed0h		;9eb0   ; -> motor hmmc_nucleo
	pop de			;9eb3
	pop hl			;9eb4
	ld c,003h		;9eb5   ; C = color (marco)
	ld a,(0c028h)		;9eb7   ; A = la pagina (marco)
	call 00ea2h		;9eba   ; -> motor marco_nucleo
	call 00dc2h		;9ebd   ; -> motor L_0DC2
	pop hl			;9ec0
	ld a,004h		;9ec1   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9ec3   ; -> motor suma_a_hl_m
	jp 037d6h		;9ec6   ; -> motor L_37D6
L_9EC9:
	call 00907h		;9ec9   ; -> motor cartucho_12_13_p1_nucleo
	ei			;9ecc
	call 020d7h		;9ecd   ; -> motor L_20D7
	ld a,(0c028h)		;9ed0   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;9ed3
	ld (0c160h),a		;9ed5   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	xor a			;9ed8
	ld (0c170h),a		;9ed9
	ld (0c171h),a		;9edc
	call L_9EF9		;9edf
	ld hl,09f4bh		;9ee2
	call L_9E9D		;9ee5
	call L_9F86		;9ee8
	call L_9FA1		;9eeb
	call L_A0D4		;9eee
	call 020ddh		;9ef1   ; -> motor L_20DD
	call 00933h		;9ef4   ; -> motor ram_en_1_y_2_nucleo
	ei			;9ef7
	ret			;9ef8
L_9EF9:
	ld de,0c900h		;9ef9
	call L_9F1E		;9efc
	ld b,003h		;9eff
	ld hl,0c150h		;9f01
	call L_9F2B		;9f04
	ld b,003h		;9f07
	ld hl,0c155h		;9f09
	call L_9F2B		;9f0c
	ld b,003h		;9f0f
	ld c,016h		;9f11
	call L_9F32		;9f13
	ld bc,00a0ah		;9f16
	ld hl,0c468h		;9f19
	jr L_9F39		;9f1c
L_9F1E:
	push de			;9f1e
	ld l,e			;9f1f
	ld h,d			;9f20
	inc de			;9f21
	ld (hl),0ffh		;9f22
	ld bc,00020h		;9f24
	ldir		;9f27
	pop de			;9f29
	ret			;9f2a
L_9F2B:
	ld a,(hl)			;9f2b
	inc hl			;9f2c
	ld (de),a			;9f2d
	inc de			;9f2e
	djnz L_9F2B		;9f2f
	ret			;9f31
L_9F32:
	ld a,c			;9f32
	ld (de),a			;9f33
	inc c			;9f34
	inc de			;9f35
	djnz L_9F32		;9f36
	ret			;9f38
L_9F39:
	ld a,(hl)			;9f39
	or a			;9f3a
	jr z,L_9F43		;9f3b
	ld a,c			;9f3d
	sub b			;9f3e
	add a,019h		;9f3f
	ld (de),a			;9f41
	inc de			;9f42
L_9F43:
	ld a,008h		;9f43   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9f45   ; -> motor suma_a_hl_m
	djnz L_9F39		;9f48
	ret			;9f4a

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9f4b..0x9f86  (59 bytes)
DATA_9F4B:
	defb 008h,028h,090h,0b0h,054h,00ch,0e9h,062h,067h,06fh,05eh,067h,06dh,068h,06bh,072h	; 9f4b  .(..T..bgo^gmhkr
	defb 0eah,000h,06ch,01ch,0ech,060h,06eh,067h,0ech,000h,060h,03ah,0ech,068h,069h,06dh	; 9f5b  ..l..`ng..`:.him
	defb 062h,068h,067h,0ech,000h,068h,058h,0ech,05dh,06bh,06eh,060h,0ech,000h,058h,076h	; 9f6b  bhg..hX.]kn`..Xv
	defb 0ech,05eh,06fh,062h,05dh,05eh,067h,05ch,05eh,0ech,0ffh	; 9f7b  .^ob]^g\^..

; ======================================================================
; CODIGO 0x9f86..0xa053  (205 bytes)
; ======================================================================


L_9F86:
	ld hl,0d850h		;9f86   ; HL = los bytes (hmmc)
	ld bc,02810h		;9f89   ; BC = ancho x alto (hmmc)
	ld d,003h		;9f8c   ; DE = a (x, y) (hmmc)
	ld a,022h		;9f8e   ; A = la pagina (hmmc)
	call 00ed0h		;9f90   ; -> motor hmmc_nucleo
	ld hl,0c8e0h		;9f93   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;9f96   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;9f99   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;9f9c   ; A = paginas y operacion logica (copia_lmmm)
	jp 00f92h		;9f9e   ; -> motor copia_lmmm_nucleo
L_9FA1:
	call L_9FA8		;9fa1
	call L_9FFA		;9fa4
	ret			;9fa7
L_9FA8:
	ld hl,0c900h		;9fa8
	ld de,0a053h		;9fab
	ld bc,00e0eh		;9fae
	ld (0c174h),de		;9fb1
L_9FB5:
	push bc			;9fb5
	ld a,c			;9fb6
	sub b			;9fb7   ; A = la entrada (byte_de_tabla)
	push hl			;9fb8
	push af			;9fb9
	call 00a09h		;9fba   ; -> motor byte_de_tabla_m
	cp 0ffh		;9fbd
	jr z,L_9FEC		;9fbf
	call 0353bh		;9fc1   ; -> motor L_353B
L_9FC4:
	pop af			;9fc4
	push af			;9fc5
	push hl			;9fc6
	ld hl,(0c174h)		;9fc7
	call 00a28h		;9fca   ; -> motor palabra_a_de
	pop hl			;9fcd
	pop af			;9fce
	cp 003h		;9fcf
	ld bc,01810h		;9fd1
	jr c,L_9FD9		;9fd4
	ld bc,01010h		;9fd6
L_9FD9:
	ld a,(0c028h)		;9fd9   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;9fdc
	add a,a			;9fdd
	add a,a			;9fde
	add a,a			;9fdf
	and 030h		;9fe0
	or 0c8h		;9fe2   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;9fe4   ; -> motor copia_lmmm_nucleo
	pop hl			;9fe7
	pop bc			;9fe8
	djnz L_9FB5		;9fe9
	ret			;9feb
L_9FEC:
	ld hl,0d850h		;9fec
	pop af			;9fef
	cp 003h		;9ff0
	jr c,L_9FF7		;9ff2
	ld hl,0f050h		;9ff4
L_9FF7:
	push af			;9ff7
	jr L_9FC4		;9ff8
L_9FFA:
	ld bc,00909h		;9ffa
L_9FFD:
	push bc			;9ffd
	ld a,c			;9ffe
	sub b			;9fff
	call L_A007		;a000
	pop bc			;a003
	djnz L_9FFD		;a004
	ret			;a006
L_A007:
	push af			;a007
	ld hl,0c900h		;a008   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a00b   ; -> motor byte_de_tabla_m
	ld (0c173h),a		;a00e
	cp 0ffh		;a011
	jr nz,L_A01A		;a013
	ld de,00000h		;a015
	jr L_A024		;a018
L_A01A:
	call 03531h		;a01a   ; -> motor entrada_c3a0
	inc hl			;a01d
	ld e,(hl)			;a01e
	inc hl			;a01f
	ld d,(hl)			;a020
	call 00b68h		;a021   ; -> motor hl_a_bcd
L_A024:
	ld a,e			;a024
	ld (0d680h),a		;a025   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	ld a,d			;a028   ; A = la entrada (palabra_de_tabla)
	ld (0d681h),a		;a029   ; 0xD681 tr_paginas+1 = A (trabajo: las paginas y la operacion de la copia de bloques)
	pop af			;a02c
	push af			;a02d
	ld hl,0a053h		;a02e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a031   ; -> motor palabra_de_tabla_m
	ld de,01808h		;a034
	pop af			;a037
	push af			;a038
	cp 003h		;a039
	jr c,L_A040		;a03b
	ld de,01008h		;a03d
L_A040:
	add hl,de			;a040
	ex de,hl			;a041
	pop af			;a042
	cp 003h		;a043
	jr c,L_A04D		;a045
	ld hl,0d680h		;a047   ; HL apunta a 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	jp 02fcfh		;a04a   ; -> motor L_2FCF
L_A04D:
	ld hl,0d681h		;a04d
	jp 02fd4h		;a050   ; -> motor L_2FD4

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa053..0xa06f  (28 bytes)
DATA_A053:
	defb 026h,034h,026h,068h,026h,09ch,044h,03ch,044h,070h,044h,0a4h,062h,03ch,062h,070h	; a053  &4&h&.D<DpD.b<bp
	defb 062h,0a4h,080h,03ch,080h,056h,080h,070h,080h,08ah,080h,0a4h	; a063  b..<.V.p....

; ======================================================================
; CODIGO 0xa06f..0xa106  (151 bytes)
; ======================================================================


L_A06F:
	ld a,(0c170h)		;a06f   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c176h)		;a072   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a075   ; -> motor palabra_de_tabla_m
	dec h			;a078
	dec l			;a079
	ld de,0e660h		;a07a   ; DE = a (x, y) (copia_lmmm)
	ld bc,01a12h		;a07d   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;a080   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	rrca			;a083
	rrca			;a084
	and 0c0h		;a085
	or 030h		;a087   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;a089   ; -> motor copia_lmmm_nucleo
L_A08C:
	ld a,(0c170h)		;a08c
	ld de,01a12h		;a08f
	cp 003h		;a092
	jr c,L_A099		;a094
	ld de,01212h		;a096
L_A099:
	ld hl,(0c176h)		;a099   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a09c   ; -> motor palabra_de_tabla_m
	dec h			;a09f
	dec l			;a0a0
	ld c,005h		;a0a1   ; C = color (marco)
	ld a,(0c028h)		;a0a3   ; A = la pagina (marco)
	call 00ea2h		;a0a6   ; -> motor marco_nucleo
	ret			;a0a9
L_A0AA:
	ld a,(0c171h)		;a0aa
	ld hl,(0c176h)		;a0ad
	call 00a28h		;a0b0   ; -> motor palabra_a_de
	dec d			;a0b3
	dec e			;a0b4
	ld hl,0e660h		;a0b5
	ld bc,01a12h		;a0b8
	ld a,(0c171h)		;a0bb
	cp 003h		;a0be
	jr c,L_A0C5		;a0c0
	ld bc,01212h		;a0c2
L_A0C5:
	ld a,(0c028h)		;a0c5   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;a0c8
	add a,a			;a0c9
	add a,a			;a0ca
	add a,a			;a0cb
	and 030h		;a0cc
	or 0c0h		;a0ce   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;a0d0   ; -> motor copia_lmmm_nucleo
	ret			;a0d3
L_A0D4:
	ld hl,0a106h		;a0d4
	ld de,0a053h		;a0d7
	ld (0c174h),hl		;a0da
	ld (0c176h),de		;a0dd
	call L_A06F		;a0e1
	call L_A1FC		;a0e4
L_A0E7:
	call L_A248		;a0e7
	jr nc,L_A0E7		;a0ea
	dec b			;a0ec
	jr z,L_A100		;a0ed
	dec b			;a0ef
	jr z,L_A105		;a0f0
	call L_A0AA		;a0f2
	call L_A06F		;a0f5
	call L_A1FC		;a0f8
	call 005bdh		;a0fb   ; -> motor espera_cuadro_m
	jr L_A0E7		;a0fe
L_A100:
	call L_A13E		;a100
	jr L_A0E7		;a103
L_A105:
	ret			;a105

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa106..0xa13e  (56 bytes)
DATA_A106:
	defb 009h,003h,002h,001h,00bh,004h,000h,002h,00dh,005h,001h,000h,000h,006h,005h,004h	; a106  ................
	defb 001h,007h,003h,005h,002h,008h,004h,003h,003h,009h,008h,007h,004h,00bh,006h,008h	; a116  ................
	defb 005h,00dh,007h,006h,006h,000h,00dh,00ah,007h,001h,009h,00bh,007h,001h,00ah,00ch	; a126  ................
	defb 007h,001h,00bh,00dh,008h,002h,00ch,009h	; a136  ........

; ======================================================================
; CODIGO 0xa13e..0xa227  (233 bytes)
; ======================================================================


L_A13E:
	ld a,(0c170h)		;a13e   ; A = la entrada (byte_de_tabla)
	ld hl,0c900h		;a141   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a144   ; -> motor byte_de_tabla_m
	cp 016h		;a147
	jr z,L_A18C		;a149
	cp 017h		;a14b
	ret nz			;a14d
	ld (0c173h),a		;a14e
	ld a,(0c218h)		;a151
	or a			;a154
	ret z			;a155
	call L_A1CB		;a156
	call L_A182		;a159
	jr nz,L_A165		;a15c
	ld de,07b8ch		;a15e
	call 01ab4h		;a161   ; -> motor L_1AB4
	xor a			;a164
L_A165:
	push af			;a165
	ld a,0a4h		;a166
	call 00257h		;a168   ; -> motor L_0257
	call L_A182		;a16b
	jr nz,L_A176		;a16e
	ld de,07badh		;a170
	call 01ab4h		;a173   ; -> motor L_1AB4
L_A176:
	pop af			;a176
	jr nz,L_A17C		;a177
	call L_A1FC		;a179
L_A17C:
	xor a			;a17c
	ld (0c218h),a		;a17d
	jr L_A1C2		;a180
L_A182:
	push de			;a182
	ld de,0106fh		;a183   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a186   ; -> motor lee_variable
	pop de			;a189
	or a			;a18a
	ret			;a18b
L_A18C:
	ld (0c173h),a		;a18c
	ld de,07bf3h		;a18f
	ld a,(0c218h)		;a192
	or a			;a195
	jr nz,L_A1EF		;a196
	call 034c4h		;a198   ; -> motor valor_nivel_1
	ld b,a			;a19b
	ld a,(0ce81h)		;a19c   ; A = 0xCE81 nivel_antes (el nivel de antes)
	cp b			;a19f
	ret z			;a1a0
	call L_A1CB		;a1a1
	call L_A182		;a1a4
	jr nz,L_A1AF		;a1a7
	ld de,0795eh		;a1a9
	call 01ab4h		;a1ac   ; -> motor L_1AB4
L_A1AF:
	call 020ddh		;a1af   ; -> motor L_20DD
	ld a,001h		;a1b2
	call 026ebh		;a1b4   ; -> motor L_26EB
	ld a,00fh		;a1b7   ; A = cuadros que se espera (espera_n)
	call 005a6h		;a1b9   ; -> motor espera_n_m
	call 020d7h		;a1bc   ; -> motor L_20D7
	call L_A1FC		;a1bf
L_A1C2:
	ld a,(0c028h)		;a1c2   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	and 001h		;a1c5
	ld (0c160h),a		;a1c7   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	ret			;a1ca
L_A1CB:
	ld a,(0c173h)		;a1cb
	call 03531h		;a1ce   ; -> motor entrada_c3a0
	inc hl			;a1d1
	ld c,(hl)			;a1d2
	inc hl			;a1d3
	ld b,(hl)			;a1d4
	ld a,b			;a1d5
	or c			;a1d6
	jr z,L_A1EB		;a1d7
	dec bc			;a1d9
	ld (hl),b			;a1da
	dec hl			;a1db
	ld (hl),c			;a1dc
	ld a,(0c170h)		;a1dd
	call L_A007		;a1e0
	call L_A08C		;a1e3
	ld a,065h		;a1e6
	jp 00257h		;a1e8   ; -> motor L_0257
L_A1EB:
	pop hl			;a1eb
	ld de,079a1h		;a1ec
L_A1EF:
	ld a,092h		;a1ef
	call 00257h		;a1f1   ; -> motor L_0257
	call L_A182		;a1f4
	jr nz,L_A1FC		;a1f7
	call 01ab4h		;a1f9   ; -> motor L_1AB4
L_A1FC:
	call 01d17h		;a1fc   ; -> motor L_1D17
	ld a,(0c170h)		;a1ff   ; A = la entrada (byte_de_tabla)
	ld hl,0c900h		;a202   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a205   ; -> motor byte_de_tabla_m
	cp 0ffh		;a208
	ret z			;a20a
	ld (0c0c9h),a		;a20b
	ld hl,0721eh		;a20e
	call 00a28h		;a211   ; -> motor palabra_a_de
	call 01ab4h		;a214   ; -> motor L_1AB4
	ld a,(0c0c9h)		;a217
	cp 016h		;a21a
	ret c			;a21c
	cp 018h		;a21d
	ret nc			;a21f
	ld de,0a227h		;a220
	call 01ab4h		;a223   ; -> motor L_1AB4
	ret			;a226

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa227..0xa248  (33 bytes)
DATA_A227:
	defb 0ffh,001h,0feh,0ffh,020h,005h,0b7h,0c7h,0fdh,0ech,0b7h,0e7h,0b1h,0ech,0ffh,020h	; a227  .... ..........
	defb 001h,0e9h,0beh,0d2h,0b0h,0fch,0ech,05ah,0eah,086h,0fch,0fah,010h,011h,0fbh,0ffh	; a237  .......Z........
	defb 000h	; a247

; ======================================================================
; CODIGO 0xa248..0xa28e  (70 bytes)
; ======================================================================


L_A248:
	call 00b81h		;a248   ; -> motor lee_mandos_m
	ld a,(0c01ah)		;a24b   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	bit 4,a		;a24e
	jr z,L_A256		;a250
	scf			;a252
	ld b,001h		;a253
	ret			;a255
L_A256:
	bit 5,a		;a256
	jr z,L_A25E		;a258
	scf			;a25a
	ld b,002h		;a25b
	ret			;a25d
L_A25E:
	ld bc,004ffh		;a25e
L_A261:
	inc c			;a261
	rra			;a262
	jr c,L_A269		;a263
	djnz L_A261		;a265
	or a			;a267
	ret			;a268
L_A269:
	ld a,(0c170h)		;a269
	push af			;a26c
	ld (0c171h),a		;a26d
	ld l,a			;a270
	ld h,000h		;a271   ; HL = la tabla de bytes (byte_de_tabla)
	add hl,hl			;a273
	add hl,hl			;a274
	ld de,(0c174h)		;a275
	add hl,de			;a279
	ld a,c			;a27a   ; A = la entrada (byte_de_tabla)
	call 00a09h		;a27b   ; -> motor byte_de_tabla_m
	ld (0c170h),a		;a27e
	ld c,a			;a281
	pop af			;a282
	cp c			;a283
	ret z			;a284
	ld a,064h		;a285
	call 00257h		;a287   ; -> motor L_0257
	ld b,000h		;a28a
	scf			;a28c
	ret			;a28d

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa28e..0xa3cf  (321 bytes)
DATA_A28E:
	defb 0c6h,0a2h,0cch,0a2h,0b7h,0a3h,0bbh,0a3h,0d7h,0a2h,0e0h,0a2h,0afh,0a3h,000h,000h	; a28e  ................
	defb 0e9h,0a2h,005h,0a3h,0fbh,0a2h,0ffh,0a2h,0f2h,0a2h,03ah,0a3h,057h,0a3h,0abh,0a3h	; a29e  ..........:.W...
	defb 077h,0a3h,08ch,0a3h,0b4h,0a3h,042h,0c0h,081h,002h,000h,080h,023h,0d0h,081h,002h	; a2ae  w.....B.....#...
	defb 000h,080h,022h,0e0h,081h,007h,000h,000h,03eh,080h,032h,002h,0c5h,0c9h,021h,01dh	; a2be  ..".....>.2...!.
	defb 0c5h,0cbh,0f6h,03eh,083h,032h,002h,0c5h,0c9h,021h,0dch,0a2h,018h,03ah,001h,022h	; a2ce  ...>.2...!...:."
	defb 080h,081h,021h,0e5h,0a2h,018h,031h,000h,01fh,080h,084h,021h,0eeh,0a2h,018h,028h	; a2de  ..!...1....!...(
	defb 0ffh,000h,081h,082h,021h,0f7h,0a2h,018h,01fh,000h,000h,081h,082h,03eh,082h,018h	; a2ee  ....!........>..
	defb 002h,03eh,083h,0cdh,057h,002h,0c9h,011h,031h,0c2h,021h,015h,0a3h,01ah,077h,013h	; a2fe  .>..W...1.!...w.
	defb 02bh,01ah,077h,0c3h,018h,002h,000h,000h,05eh,023h,056h,023h,04eh,023h,046h,02ah	; a30e  +.w.....^#V#N#F*
	defb 008h,0c5h,07ch,082h,067h,07dh,083h,06fh,022h,033h,0a3h,0edh,043h,035h,0a3h,021h	; a31e  ..|.g}.o"3..C5.!
	defb 033h,0a3h,0c3h,036h,080h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,007h,00bh	; a32e  3..6............
	defb 084h,000h,01fh,001h,001h,083h,003h,002h,084h,00bh,088h,000h,004h,084h,086h,000h	; a33e  ................
	defb 002h,000h,003h,000h,01fh,00bh,089h,080h,0ffh,000h,082h,002h,00fh,00ch,083h,002h	; a34e  ................
	defb 00fh,000h,005h,00ch,09dh,080h,081h,000h,001h,080h,000h,001h,00ch,09eh,080h,082h	; a35e  ................
	defb 000h,003h,002h,001h,00ch,082h,002h,01dh,0ffh,000h,086h,00bh,085h,000h,01fh,000h	; a36e  ................
	defb 004h,00bh,08ch,080h,085h,080h,081h,000h,001h,000h,003h,000h,01fh,0ffh,000h,082h	; a37e  ................
	defb 002h,00fh,00ch,083h,002h,00fh,000h,003h,00ch,09dh,080h,081h,000h,001h,080h,00ch	; a38e  ................
	defb 09eh,080h,082h,080h,000h,003h,002h,001h,00ch,082h,002h,01dh,0ffh,000h,000h,004h	; a39e  ................
	defb 0ffh,03eh,085h,0c3h,0bdh,0a3h,000h,080h,0ffh,03eh,000h,018h,002h,03eh,0feh,0ddh	; a3ae  .>.......>...>..
	defb 021h,000h,0c5h,0ddh,077h,002h,0afh,0ddh,077h,003h,0ddh,077h,00eh,0ddh,077h,005h	; a3be  !...w...w..w..w.
	defb 0c9h	; a3ce

; ======================================================================
; CODIGO 0xa3cf..0xa3e2  (19 bytes)
; ======================================================================


L_A3CF:
	ld hl,0d900h		;a3cf
	call 005cah		;a3d2   ; -> motor carga_grupo
	ret			;a3d5
L_A3D6:
	ld a,(0c1a2h)		;a3d6   ; A = la entrada (palabra_de_tabla)
	ld hl,0a3e2h		;a3d9   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a3dc   ; -> motor palabra_de_tabla_m
	jp 005cah		;a3df   ; -> motor carga_grupo

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa3e2..0xa418  (54 bytes)
DATA_A3E2:
	defb 008h,0d9h,010h,0d9h,018h,0d9h,028h,0d9h,02eh,0d9h,034h,0d9h,044h,0d9h,04ah,0d9h	; a3e2  ......(...4.D.J.
	defb 05dh,0d9h,066h,0d9h,083h,0d9h,09bh,0d9h,0a1h,0d9h,0b5h,0d9h,0c5h,0d9h,0d3h,0d9h	; a3f2  ].f.............
	defb 000h,000h,0e1h,0d9h,04ah,0dah,0e8h,0d9h,0fbh,0d9h,003h,0dah,000h,000h,03fh,0dah	; a402  ....J.........?.
	defb 0cdh,0d9h,0dah,0d9h,0f6h,0d9h	; a412

; ======================================================================
; CODIGO 0xa418..0xa42a  (18 bytes)
; ======================================================================


L_A418:
	ld a,(0c327h)		;a418
	and a			;a41b
	ret z			;a41c
	dec a			;a41d   ; A = la entrada (palabra_de_tabla)
	ld hl,0a42ah		;a41e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a421   ; -> motor palabra_de_tabla_m
	call 005cah		;a424   ; -> motor carga_grupo
	jp 032d2h		;a427   ; -> motor bloques_borra

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa42a..0xa46e  (68 bytes)
DATA_A42A:
	defb 01dh,0d9h,023h,0d9h,03bh,0d9h,03eh,0d9h,041h,0d9h,04fh,0d9h,06ah,0d9h,071h,0d9h	; a42a  ..#...>.A.O.j.q.
	defb 087h,0d9h,08ch,0d9h,0a5h,0d9h,0a9h,0d9h,054h,0d9h,007h,0dah,00ch,0dah,012h,0dah	; a43a  ........T.......
	defb 018h,0dah,0bah,0d9h,0bfh,0d9h,059h,0d9h,092h,0d9h,098h,0d9h,0afh,0d9h,078h,0d9h	; a44a  ......Y.......x.
	defb 0edh,0d9h,0f2h,0d9h,01fh,0dah,023h,0dah,07fh,0d9h,026h,0dah,001h,012h,0cfh,0d1h	; a45a  ......#...&.....
	defb 003h,011h,003h,011h	; a46a

; ======================================================================
; CODIGO 0xa46e..0xa4db  (109 bytes)
; ======================================================================


L_A46E:
	ld a,(0c1cfh)		;a46e
	and a			;a471
	ret nz			;a472
	ld hl,(0ae04h)		;a473
	ld a,(hl)			;a476
	and a			;a477
	ret z			;a478
	ld b,018h		;a479
	cp b			;a47b
	jr c,L_A47F		;a47c
	ld a,b			;a47e
L_A47F:
	ld b,a			;a47f
	ld ix,0c237h		;a480
	inc hl			;a484
L_A485:
	push bc			;a485
	push hl			;a486
	call L_A49A		;a487
	call L_95F2		;a48a
	inc ix		;a48d
	inc ix		;a48f
	pop hl			;a491
	ld bc,00006h		;a492
	add hl,bc			;a495
	pop bc			;a496
	djnz L_A485		;a497
	ret			;a499
L_A49A:
	push af			;a49a
	ld a,(hl)			;a49b
	inc hl			;a49c
	ld d,(hl)			;a49d
	inc hl			;a49e
	ld e,000h		;a49f
	srl d		;a4a1
	rr e		;a4a3
	call 009fah		;a4a5   ; -> motor suma_a_de_m
	push de			;a4a8
	ld e,(hl)			;a4a9
	inc hl			;a4aa
	ld d,(hl)			;a4ab
	inc hl			;a4ac
	ld c,(hl)			;a4ad
	inc hl			;a4ae
	ld b,(hl)			;a4af
	inc hl			;a4b0
	pop hl			;a4b1
	ex de,hl			;a4b2
	pop af			;a4b3
	ret			;a4b4
L_A4B5:
	ld hl,(0ae14h)		;a4b5
	xor a			;a4b8
	jp (hl)			;a4b9
L_A4BA:
	ld b,a			;a4ba
	ld a,(0c1cah)		;a4bb
	and a			;a4be
	ret z			;a4bf
	ex de,hl			;a4c0
	ld hl,(0ae14h)		;a4c1
	ld a,001h		;a4c4
	jp (hl)			;a4c6
L_A4C7:
	ld a,(0c1a2h)		;a4c7
	cp 00fh		;a4ca
	ret nz			;a4cc
	ld hl,(0ae14h)		;a4cd
	jp (hl)			;a4d0
L_A4D1:
	ei			;a4d1
	ld a,(0c090h)		;a4d2
	cp 007h		;a4d5
	ret nc			;a4d7
	call 009ffh		;a4d8   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa4db..0xa4e9  (14 bytes)
DATA_A4DB:
	defb 00bh,0a6h,0e9h,0a4h,040h,0a6h,061h,0a6h,09bh,0a6h,0c7h,0a6h,0cch,0a6h	; a4db  ....@.a.......

; ======================================================================
; CODIGO 0xa4e9..0xa5af  (198 bytes)
; ======================================================================


L_A4E9:
	ld a,(0c092h)		;a4e9
	ld (0d680h),a		;a4ec   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	push af			;a4ef
	call 03531h		;a4f0   ; -> motor entrada_c3a0
	pop af			;a4f3
	cp 00ch		;a4f4
	jr c,L_A506		;a4f6
	cp 016h		;a4f8
	jr c,L_A53F		;a4fa
	cp 019h		;a4fc
	jr c,L_A55F		;a4fe
	cp 023h		;a500
	jp c,L_A5A6		;a502
	ret			;a505
L_A506:
	ld de,020aah		;a506   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a509   ; -> motor lee_variable
	cp 0ffh		;a50c
	jr z,L_A51B		;a50e
	ld (0d680h),a		;a510   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	call 03531h		;a513   ; -> motor entrada_c3a0
	ld a,(hl)			;a516
	cp 001h		;a517
	jr z,L_A521		;a519
L_A51B:
	call L_A5C2		;a51b
	ld (0d680h),a		;a51e   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
L_A521:
	ld a,(0d680h)		;a521   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	push af			;a524
	call 03531h		;a525   ; -> motor entrada_c3a0
	inc hl			;a528
	ld e,(hl)			;a529
	inc hl			;a52a
	ld d,(hl)			;a52b
	pop af			;a52c
	push hl			;a52d
	ld hl,0a5afh		;a52e   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a531   ; -> motor byte_de_tabla_m
	ld (0d681h),a		;a534   ; 0xD681 tr_paginas+1 = A (trabajo: las paginas y la operacion de la copia de bloques)
	call 009fah		;a537   ; -> motor suma_a_de_m
	pop hl			;a53a
	ld a,001h		;a53b
	jr L_A570		;a53d
L_A53F:
	ld a,(0d680h)		;a53f   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	call L_A5F9		;a542
	call c,L_A5BB		;a545
	ld a,(0d680h)		;a548   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	call 03531h		;a54b   ; -> motor entrada_c3a0
	inc hl			;a54e
	ld e,(hl)			;a54f
	inc hl			;a550
	ld d,(hl)			;a551
	ld a,(0c094h)		;a552
	ld (0d681h),a		;a555   ; 0xD681 tr_paginas+1 = A (trabajo: las paginas y la operacion de la copia de bloques)
	call 009fah		;a558   ; -> motor suma_a_de_m
	ld a,001h		;a55b
	jr L_A570		;a55d
L_A55F:
	ld (hl),001h		;a55f
	inc hl			;a561
	ld e,(hl)			;a562
	inc hl			;a563
	ld d,(hl)			;a564
	ld a,(0c094h)		;a565
	ld (0d681h),a		;a568   ; 0xD681 tr_paginas+1 = A (trabajo: las paginas y la operacion de la copia de bloques)
	call 009fah		;a56b   ; -> motor suma_a_de_m
	ld a,002h		;a56e
L_A570:
	push de			;a570
	push hl			;a571
	ld de,020a5h		;a572   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a575   ; -> motor pon_variable
	pop hl			;a578
	pop de			;a579
	ld a,(0d680h)		;a57a   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	call 03549h		;a57d   ; -> motor L_3549
	call L_A605		;a580
	jr nc,L_A590		;a583
	ld e,l			;a585
	ld d,h			;a586
	push de			;a587
	xor a			;a588   ; A = el valor (pon_variable)
	ld de,020a5h		;a589   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a58c   ; -> motor pon_variable
	pop de			;a58f
L_A590:
	ld a,(0d680h)		;a590   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	call 03531h		;a593   ; -> motor entrada_c3a0
	inc hl			;a596
	ld (hl),e			;a597
	inc hl			;a598
	ld (hl),d			;a599
	ld a,(0d681h)		;a59a   ; A = el valor (pon_variable)
	ld de,020a6h		;a59d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a5a0   ; -> motor pon_variable
	jp L_A6F9		;a5a3
L_A5A6:
	ld (hl),001h		;a5a6
	ld de,00001h		;a5a8
	ld a,004h		;a5ab
	jr L_A570		;a5ad

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa5af..0xa5bb  (12 bytes)
DATA_A5AF:
	defb 032h,02dh,02dh,028h,028h,023h,023h,01eh,01eh,019h,019h,014h	; a5af  2--((##.....

; ======================================================================
; CODIGO 0xa5bb..0xa5df  (36 bytes)
; ======================================================================


L_A5BB:
	ld b,003h		;a5bb
	ld hl,0c154h		;a5bd
	jr L_A5C7		;a5c0
L_A5C2:
	ld b,003h		;a5c2
	ld hl,0c14fh		;a5c4
L_A5C7:
	inc hl			;a5c7
	ld a,(hl)			;a5c8
	ld (0d680h),a		;a5c9   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	cp 0ffh		;a5cc
	ret nz			;a5ce
	djnz L_A5C7		;a5cf
	pop hl			;a5d1
	ld a,0ffh		;a5d2
	ld (0d680h),a		;a5d4   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	xor a			;a5d7   ; A = el valor (pon_variable)
	ld de,020a5h		;a5d8   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a5db   ; -> motor pon_variable
	ret			;a5de

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa5df..0xa5eb  (12 bytes)
DATA_A5DF:
	defb 0cdh,0ebh,0a5h,023h,07eh,0feh,0ffh,0c8h,010h,0f9h,037h,0c9h	; a5df  ...#~.....7.

; ======================================================================
; CODIGO 0xa5eb..0xa746  (347 bytes)
; ======================================================================


L_A5EB:
	ld b,003h		;a5eb
	ld hl,0c14fh		;a5ed
	cp 00ch		;a5f0
	ret c			;a5f2
	ld b,003h		;a5f3
	ld hl,0c154h		;a5f5
	ret			;a5f8
L_A5F9:
	ld c,a			;a5f9
	call L_A5EB		;a5fa
L_A5FD:
	inc hl			;a5fd
	ld a,(hl)			;a5fe
	cp c			;a5ff
	ret z			;a600
	djnz L_A5FD		;a601
	scf			;a603
	ret			;a604
L_A605:
	ld a,h			;a605
	cp d			;a606
	ret nz			;a607
	ld a,l			;a608
	cp e			;a609
	ret			;a60a
L_A60B:
	ld a,004h		;a60b   ; A = el valor (pon_variable)
	ld de,020a5h		;a60d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a610   ; -> motor pon_variable
	ld a,(0c092h)		;a613
	ld (0d680h),a		;a616   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
	or a			;a619
	jr z,L_A621		;a61a
	cp 016h		;a61c
	jr z,L_A633		;a61e
	ret			;a620
L_A621:
	xor a			;a621
	ld (0c150h),a		;a622
	ld hl,0c3a0h		;a625
	ld (hl),001h		;a628
	inc hl			;a62a
	ld (hl),0c8h		;a62b
	inc hl			;a62d
	ld (hl),000h		;a62e
	jp L_A6F9		;a630
L_A633:
	ld hl,0c450h		;a633
	ld (hl),001h		;a636
	inc hl			;a638
	ld a,005h		;a639
	add a,(hl)			;a63b
	ld (hl),a			;a63c
	jp L_A6F9		;a63d
L_A640:
	call L_A661		;a640
	ld de,020a7h		;a643   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(0c092h)		;a646   ; A = el valor (pon_variable)
	call 018e1h		;a649   ; -> motor pon_variable
	ld de,020a8h		;a64c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(0c094h)		;a64f   ; A = el valor (pon_variable)
	call 018e1h		;a652   ; -> motor pon_variable
	ret			;a655
L_A656:
	ld a,(bc)			;a656   ; A = el valor (pon_variable)
	call 018e1h		;a657   ; -> motor pon_variable
	inc de			;a65a
	inc bc			;a65b
	ld a,(bc)			;a65c   ; A = el valor (pon_variable)
	call 018e1h		;a65d   ; -> motor pon_variable
	ret			;a660
L_A661:
	ld a,003h		;a661   ; A = el valor (pon_variable)
	ld de,020a5h		;a663   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a666   ; -> motor pon_variable
	ld de,0a746h		;a669
	call 01ab4h		;a66c   ; -> motor L_1AB4
	ld a,(0c092h)		;a66f
	ld e,a			;a672
	ld a,(0c094h)		;a673
	ld d,a			;a676
	ld hl,(0ce8dh)		;a677   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld a,087h		;a67a
	add hl,de			;a67c
	jr nc,L_A68B		;a67d
	ld hl,0ffffh		;a67f
	xor a			;a682   ; A = el valor (pon_variable)
	ld de,020a5h		;a683   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a686   ; -> motor pon_variable
	ld a,092h		;a689
L_A68B:
	call 00257h		;a68b   ; -> motor L_0257
	ld (0ce8dh),hl		;a68e   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	ld bc,0ce8dh		;a691   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;a694
	call L_A656		;a697
	ret			;a69a
L_A69B:
	ld b,003h		;a69b
	ld hl,0c150h		;a69d
L_A6A0:
	push bc			;a6a0
	push hl			;a6a1
	call L_A6AF		;a6a2
	pop hl			;a6a5
	pop bc			;a6a6
	inc hl			;a6a7
	djnz L_A6A0		;a6a8
	ld a,087h		;a6aa
	jp 00257h		;a6ac   ; -> motor L_0257
L_A6AF:
	ld a,(hl)			;a6af
	cp 0ffh		;a6b0
	ret z			;a6b2
	cp 00ch		;a6b3
	ret nc			;a6b5
	push af			;a6b6
	call 03531h		;a6b7   ; -> motor entrada_c3a0
	inc hl			;a6ba
	pop af			;a6bb
	push hl			;a6bc
	call 03549h		;a6bd   ; -> motor L_3549
	ld c,l			;a6c0
	ld b,h			;a6c1
	pop hl			;a6c2
	ld (hl),c			;a6c3
	inc hl			;a6c4
	ld (hl),b			;a6c5
	ret			;a6c6
L_A6C7:
	xor a			;a6c7
	ld (0c218h),a		;a6c8
	ret			;a6cb
L_A6CC:
	ld a,015h		;a6cc
	call L_A5F9		;a6ce
	ld a,001h		;a6d1
	jr nc,L_A6D6		;a6d3
	xor a			;a6d5
L_A6D6:
	ld de,01323h		;a6d6   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;a6d9   ; -> motor pon_variable
L_A6DC:
	ei			;a6dc
	ld a,(0c090h)		;a6dd
	cp 019h		;a6e0
	ret c			;a6e2
	cp 023h		;a6e3
	ret nc			;a6e5
	call 03531h		;a6e6   ; -> motor entrada_c3a0
	ld (hl),000h		;a6e9
	inc hl			;a6eb
	ld (hl),000h		;a6ec
	ret			;a6ee
L_A6EF:
	ei			;a6ef
	ld a,(0c090h)		;a6f0
	cp 023h		;a6f3
	ret nc			;a6f5
	ld (0d680h),a		;a6f6   ; 0xD680 tr_paginas = A (trabajo: las paginas y la operacion de la copia de bloques)
L_A6F9:
	ld de,0a74eh		;a6f9
	call 01ab4h		;a6fc   ; -> motor L_1AB4
	ld de,020a5h		;a6ff   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a702   ; -> motor lee_variable
	or a			;a705
	ld a,087h		;a706
	jr nz,L_A70C		;a708
	ld a,092h		;a70a
L_A70C:
	call 00257h		;a70c   ; -> motor L_0257
	ld a,(0d680h)		;a70f   ; A = 0xD680 tr_paginas (trabajo: las paginas y la operacion de la copia de bloques)
	ld bc,01810h		;a712
	cp 00ch		;a715
	jr c,L_A71B		;a717
	ld b,010h		;a719
L_A71B:
	call 0353bh		;a71b   ; -> motor L_353B
	ld de,011a9h		;a71e
	ld a,(0c028h)		;a721   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	add a,a			;a724
	add a,a			;a725
	add a,a			;a726
	add a,a			;a727
	and 030h		;a728
	or 0c8h		;a72a   ; A = paginas y operacion logica (copia_lmmm)
	push de			;a72c
	push bc			;a72d
	call 00f92h		;a72e   ; -> motor copia_lmmm_nucleo
	pop de			;a731
	pop hl			;a732
	inc d			;a733
	inc d			;a734
	inc e			;a735
	inc e			;a736
	dec h			;a737
	dec l			;a738
	ld a,(0c028h)		;a739   ; A = la pagina (marco)
	ld c,005h		;a73c   ; C = color (marco)
	call 00ea2h		;a73e   ; -> motor marco_nucleo
	ld a,01eh		;a741   ; A = cuadros que se espera (espera_n)
	jp 005a6h		;a743   ; -> motor espera_n_m

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa746..0xa758  (18 bytes)
DATA_A746:
	defb 0ffh,009h,0ffh,00fh,0ffh,006h,0ffh,000h,0ffh,009h,0ffh,006h,0ffh,00ah,000h,004h	; a746  ................
	defb 0ffh,000h	; a756

; ======================================================================
; CODIGO 0xa758..0xa802  (170 bytes)
; ======================================================================


L_A758:
	ld b,016h		;a758
	ld hl,0c3a0h		;a75a
L_A75D:
	ld a,(hl)			;a75d
	cp 001h		;a75e
	jr nz,L_A764		;a760
	ld (hl),002h		;a762
L_A764:
	ld a,008h		;a764   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;a766   ; -> motor suma_a_hl_m
	djnz L_A75D		;a769
	ld hl,0c150h		;a76b
	call L_A774		;a76e
	ld hl,0c155h		;a771
L_A774:
	ld b,003h		;a774
L_A776:
	ld (hl),0ffh		;a776
	inc hl			;a778
	djnz L_A776		;a779
	ret			;a77b
L_A77C:
	ei			;a77c
	ld a,(0c090h)		;a77d
	cp 0ffh		;a780
	jr z,L_A787		;a782
	call 0311ah		;a784   ; -> motor L_311A
L_A787:
	ld a,(0c094h)		;a787
	ld de,01200h		;a78a
	call 009fah		;a78d   ; -> motor suma_a_de_m
	call 018c4h		;a790   ; -> motor lee_variable
	or a			;a793
	jr nz,L_A7ED		;a794
	ld a,001h		;a796   ; A = el valor (pon_variable)
	call 018e1h		;a798   ; -> motor pon_variable
	ld ix,0c090h		;a79b
	ld a,(ix+002h)		;a79f
	ld b,(ix+004h)		;a7a2
	ld c,(ix+006h)		;a7a5
	ld d,(ix+008h)		;a7a8
	ld e,(ix+00ah)		;a7ab
	ld (ix+000h),c		;a7ae
	ld (ix+002h),d		;a7b1
	ld (ix+004h),e		;a7b4
	ld (ix+008h),a		;a7b7
	ld (ix+00ah),b		;a7ba
	call L_A4D1		;a7bd
	ld de,020a5h		;a7c0   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a7c3   ; -> motor lee_variable
	and 003h		;a7c6
	call z,L_A7F2		;a7c8
	ld hl,0a802h		;a7cb
	call 00a28h		;a7ce   ; -> motor palabra_a_de
	ld a,002h		;a7d1
	ld (0c0d2h),a		;a7d3
	ld (0c0cdh),a		;a7d6
	call 01ab4h		;a7d9   ; -> motor L_1AB4
	xor a			;a7dc
	ld (0c0d2h),a		;a7dd
	ld (0c0cdh),a		;a7e0
	ld a,(0c098h)		;a7e3
L_A7E6:
	cp 0ffh		;a7e6
	ret z			;a7e8
	call 0311ah		;a7e9   ; -> motor L_311A
	ret			;a7ec
L_A7ED:
	ld a,(0c092h)		;a7ed
	jr L_A7E6		;a7f0
L_A7F2:
	push af			;a7f2
	ld a,(0c09ah)		;a7f3
	ld de,01200h		;a7f6
	call 009fah		;a7f9   ; -> motor suma_a_de_m
	xor a			;a7fc   ; A = el valor (pon_variable)
	call 018e1h		;a7fd   ; -> motor pon_variable
	pop af			;a800
	ret			;a801

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa802..0xa8b1  (175 bytes)
DATA_A802:
	defb 00ah,0a8h,02eh,0a8h,057h,0a8h,079h,0a8h,0ffh,020h,005h,0ffh,01fh,004h,0f0h,0ach	; a802  ....W.y.. ......
	defb 0e1h,0c4h,0fdh,0ach,086h,0fch,080h,0e6h,0feh,096h,076h,0fah,096h,086h,092h,081h	; a812  ..........v.....
	defb 0a1h,0fbh,0f1h,0ffh,003h,0ffh,01dh,0ffh,020h,001h,0ffh,000h,0ffh,020h,005h,0ffh	; a822  ........ .... ..
	defb 01fh,004h,0f0h,0ffh,012h,0a6h,020h,020h,08fh,0fch,0a1h,08ch,0aeh,0c2h,0d3h,0b1h	; a832  ......  ........
	defb 0fch,0ech,0a0h,0fah,020h,021h,07fh,092h,07fh,083h,0fbh,0f1h,0ffh,003h,0ffh,01dh	; a842  .... !..........
	defb 0ffh,020h,001h,0ffh,000h,0ffh,020h,005h,0ffh,01fh,004h,0f0h,0b2h,0b7h,0d2h,0a0h	; a852  . .... .........
	defb 0fah,0ffh,012h,0a6h,020h,0b4h,020h,021h,07fh,092h,07fh,083h,0fbh,0f1h,0ffh,003h	; a862  .... . !........
	defb 0ffh,01dh,0ffh,020h,001h,0ffh,000h,0ffh,020h,005h,0ffh,01fh,004h,0f0h,078h,001h	; a872  ... .... .....x.
	defb 0e2h,0ffh,018h,0a7h,020h,0a0h,0fah,020h,021h,07fh,092h,07fh,083h,0fbh,0f1h,0ffh	; a882  .... .. !.......
	defb 003h,0ffh,01dh,0ffh,020h,001h,0ffh,000h,0feh,00ch,038h,001h,0afh,021h,0a5h,0a8h	; a892  .... .....8..!..
	defb 0c3h,009h,00ah,004h,006h,00ah,00ch,014h,018h,01eh,028h,030h,03ch,046h,05ah	; a8a2  ..........(0<FZ

; ======================================================================
; CODIGO 0xa8b1..0xa8f3  (66 bytes)
; ======================================================================


L_A8B1:
	call 0328dh		;a8b1   ; -> motor vuelve_pagina0
	ld a,(0c028h)		;a8b4   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld (0c160h),a		;a8b7   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	ld (0c0b7h),a		;a8ba
	call 03034h		;a8bd   ; -> motor L_3034
	call 00ce6h		;a8c0   ; -> motor pantalla_off_m
	call 02c54h		;a8c3   ; -> motor L_2C54
	call 00dc2h		;a8c6   ; -> motor L_0DC2
	ld a,02eh		;a8c9
	call 00257h		;a8cb   ; -> motor L_0257
	call L_A8EA		;a8ce
	call 00ccch		;a8d1   ; -> motor pantalla_on_m
	call 03051h		;a8d4   ; -> motor L_3051
	call L_A928		;a8d7
	call L_A8E5		;a8da
L_A8DD:
	call 00b81h		;a8dd   ; -> motor lee_mandos_m
	and 030h		;a8e0
	jr z,L_A8DD		;a8e2
	ret			;a8e4
L_A8E5:
	ld hl,0a8ffh		;a8e5
	jr L_A8ED		;a8e8
L_A8EA:
	ld hl,0a8f3h		;a8ea
L_A8ED:
	ld bc,0010fh		;a8ed
	jp 037d9h		;a8f0   ; -> motor L_37D9

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa8f3..0xa928  (53 bytes)
DATA_A8F3:
	defb 05ch,030h,060h,05ah,066h,05eh,0feh,068h,06fh,05eh,06bh,0ffh,058h,0a8h,069h,06eh	; a8f3  \0`Zf^.ho^k.X.in
	defb 06ch,061h,0feh,06ch,069h,05ah,05ch,05eh,0ffh,0ffh,020h,005h,0ffh,01fh,004h,0ffh	; a903  la.liZ\^.. .....
	defb 004h,0e7h,0b6h,0ech,0beh,0fch,0ffh,000h,07fh,0fch,0a8h,0a1h,07fh,0a9h,07bh,07fh	; a913  ..............{.
	defb 092h,07fh,083h,0ffh,000h	; a923

; ======================================================================
; CODIGO 0xa928..0xa986  (94 bytes)
; ======================================================================


L_A928:
	ld de,0111eh		;a928   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a92b   ; -> motor lee_variable
	or a			;a92e
	ret nz			;a92f
	ld de,010b9h		;a930   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,001h		;a933   ; A = el valor (pon_variable)
	call 018e1h		;a935   ; -> motor pon_variable
	call L_A964		;a938
	ld d,a			;a93b
	ld e,058h		;a93c
	ld bc,0050fh		;a93e
	ld hl,0a90ch		;a941
	exx			;a944
	ld hl,0f001h		;a945
	exx			;a948
	call 01a6eh		;a949   ; -> motor texto_empieza_m
	ld hl,0a91bh		;a94c
	ld de,05668h		;a94f
	ld bc,0050fh		;a952
	exx			;a955
	ld hl,0f001h		;a956
	exx			;a959
	call 01a6eh		;a95a   ; -> motor texto_empieza_m
	ld de,010b9h		;a95d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	xor a			;a960   ; A = el valor (pon_variable)
	jp 018e1h		;a961   ; -> motor pon_variable
L_A964:
	ld hl,0dd11h		;a964   ; HL apunta a 0xDD11 nombre_jugador (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	ld b,000h		;a967
L_A969:
	ld a,(hl)			;a969
	inc hl			;a96a
	cp 0ffh		;a96b
	jr z,L_A97D		;a96d
	sub 0fch		;a96f
	cp 002h		;a971
	ld a,004h		;a973
	jr c,L_A979		;a975
	ld a,008h		;a977
L_A979:
	add a,b			;a979
	ld b,a			;a97a
	jr L_A969		;a97b
L_A97D:
	ld a,b			;a97d
	add a,024h		;a97e
	rrca			;a980
	sub 080h		;a981
	neg		;a983
	ret			;a985

; ----------------------------------------------------------------------
; DATOS sin identificar  0xa986..0xae00  (1146 bytes)
DATA_A986:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a986  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a996  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9d6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaa6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aab6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aac6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aad6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aae6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaf6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aba6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abe6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abf6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aca6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ace6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acf6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad06  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ada6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; add6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adf6  ..........
