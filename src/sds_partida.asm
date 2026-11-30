; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - partida (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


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
	jp menu_jugador		;800c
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
	jp guion_llama		;801e
L_8021:
	jp cuadro_sala		;8021
L_8024:
	jp cuadro_otra		;8024
L_8027:
	jp actor_con_1		;8027

; ----------------------------------------------------------------------
; DATOS entrada_vacia: Un hueco de la tabla de entradas: 3 bytes a cero
;   (0x802A)
;   0x802a..0x802d  (3 bytes)
DATA_entrada_vacia:
	defb 000h,000h,000h	; 802a

; ======================================================================
; CODIGO 0x802d..0x82a8  (635 bytes)
; ======================================================================


L_802D:
	jp salida_guion		;802d
L_8030:
	jp lista_salio		;8030
L_8033:
	jp lista_vuelve		;8033
L_8036:
	jp actor_suelto		;8036
L_8039:
	jp objeto_usa		;8039
L_803C:
	jp copia_c090		;803c
L_803F:
	jp sala_vuelve		;803f
L_8042:
	jp objeto_recibe		;8042
L_8045:
	jp prueba_quita		;8045
L_8048:
	jp objeto_ensena_p		;8048
L_804B:
	jp ventana_rotulos		;804b
L_804E:
	jp flechas_lee		;804e
entrada_8051:		; jp 0x9493 (tipo 8 a 7)
	jp tipo_8_a_7		;8051
L_8054:
	jp armas_fuera		;8054
entrada_8057:		; jp 0xA316 (actor suelto junto al jugador)
	jp suelto_junto		;8057
L_805A:
	jp objeto_caja		;805a
L_805D:
	jp lista_fuerza		;805d
entrada_8060:		; jp 0x997E
	jp salida_cicla		;8060
entrada_8063:		; jp 0xA89A
	jp valor_de_12		;8063
L_8066:
	jp fin_partida		;8066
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
	call actores_borra		;8087   ; los actores de la sala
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
	ld (0c1a7h),a		;80b9   ; 0xC1A7 = 0: en ninguna zona
	ld a,0ffh		;80bc   ; 0xFF
	ld (0c502h),a		;80be   ; +2 del jugador = 0xFF
	ret			;80c1   ; vuelve
musica_sala_pide:		; La musica de la sala: 0xC1BA (0xFF: 0x97D4; si no, 0x97D0 con C = 0xC1BA) con HL = 0xC1C3
	ld hl,(0c1c3h)		;80c2   ; HL = 0xC1C3
	ld a,(0c1bah)		;80c5   ; la musica de la sala
	ld c,a			;80c8   ; C = la musica
	inc a			;80c9   ; 0xFF?
	jp z,punto_parte		;80ca   ; 0xFF: 0x97D4
	jp punto_entrada		;80cd   ; si no, 0x97D0
partida_cuadro:		; Un cuadro de la partida: 0x96AC, 0x9778; si no se esta empezando (0xC1B8 = 2): 0xA46E y, cada dos cuadros (o siempre con 0xC21B), 0x87B3 y 0x8B9D; luego los choques (0x88F0), 0x91F5, el combate (0x811E) y 0x94EE
	call cambios_mapa		;80d0
	call salida_toma		;80d3
	ld a,(0c1b8h)		;80d6   ; A = 0xC1B8 c1b8 (2: al estado 1)
	cp 002h		;80d9   ; 2: se esta empezando
	jr z,L_80F7		;80db   ; no se mueve nada
	call cambios_fijos		;80dd
	ld a,(0c21bh)		;80e0   ; 0xC21B
	and a			;80e3   ; 0?
	jr nz,L_8104		;80e4   ; puesto: siempre
	ld a,(0c1c5h)		;80e6   ; 0xC1C5...
	ld hl,0c030h		;80e9   ; HL apunta a 0xC030 cuadro_pintado (cuadros pintados)
	and (hl)			;80ec   ; ...y el cuadro...
	and 001h		;80ed   ; ...impar...
	jr nz,L_80F7		;80ef   ; ...no
	call jugador_mueve		;80f1   ; en los pares
	call actores_mueve		;80f4
L_80F7:
	call jugador_choques		;80f7   ; los choques del jugador con los actores
	call actores_en_pantalla		;80fa
	call combate_empieza		;80fd   ; el combate, si toca
	call tramo_de_sala		;8100
	ret			;8103   ; vuelve
L_8104:
	ld a,(0c030h)		;8104   ; A = 0xC030 cuadro_pintado (cuadros pintados)
	rra			;8107   ; el bit 0: impar
	call c,jugador_mueve		;8108   ; en los impares
	call actores_mueve		;810b
	jr L_80F7		;810e   ; y sigue
partida_quieta:		; 0xA46E, 0x96AC y 0x94EE (sin mover a nadie)
	call cambios_fijos		;8110
	call cambios_mapa		;8113
	call tramo_de_sala		;8116
	ret			;8119   ; vuelve
partida_solo_96AC:		; 0x96AC
	call cambios_mapa		;811a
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
	call carga_inicial		;8191
	call jugador_nuevo		;8194   ; el jugador
	call 00ce6h		;8197   ; -> motor pantalla_off_m | la pantalla apagada
	ld hl,0c1b5h		;819a   ; HL apunta a 0xC1B5 enciende (2: encender la pantalla)
	ld (hl),001h		;819d   ; 0xC1B5 = 1
	call 02c29h		;819f   ; -> motor L_2C29
	ret			;81a2   ; vuelve
sala_entra:		; 0x8003: entra en la sala (0xDD1D = 1 mientras): 0xA3D6, prepara la sala (0x8069), la carga (0x1974) y 0xC267 = 1
	ld a,001h		;81a3   ; 1
	ld (0dd1dh),a		;81a5   ; 0xDD1D = 1
	call carga_area		;81a8
	call sala_prepara		;81ab   ; prepara la sala
	call 01974h		;81ae   ; -> motor carga_sala_actual | la carga
	ld a,001h		;81b1   ; 1
	ld (0c267h),a		;81b3   ; 0xC267 = 1
	xor a			;81b6   ; 0
	ld (0dd1dh),a		;81b7   ; 0xDD1D = 0
	ret			;81ba   ; vuelve
sala_vuelve:		; 0x803F: 0xA3D6, 0xA418, carga la sala (0x1974) y pide la paleta
	call carga_area		;81bb
	call carga_parte		;81be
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
	call 03051h		;81e5   ; -> motor fundido_quita
	ret			;81e8   ; vuelve
partida_y_pantalla:		; 0x8000: un cuadro de la partida (0x80D0) y la pantalla: tabla de bloques (0x8206), los bloques cambiados (0x82D2), 0x846E y 0x8746
	call partida_cuadro		;81e9   ; la partida
	call bloques_de_la_sala		;81ec   ; la tabla de bloques
	call pinta_cambiados		;81ef   ; pinta los cambiados
	call actores_pinta		;81f2
	call marcas_sala		;81f5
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
; DATOS sin_trazar_82A8: 42 bytes de codigo que el trazado no alcanza: otra
;   copia de 0x8252/0x8272 (xor a; cp b; ret p; cp c; ret p; call 0x8272 ...)
;   con un ldir propio
;   0x82a8..0x82d2  (42 bytes)
DATA_sin_trazar_82A8:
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
	call tipo_8_a_7		;83f4   ; el actor de tipo 8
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
	call sala_rutina_0		;84ab   ; toca?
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
	call tamano_del_actor		;84c5   ; B y C: el tamano en bloques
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
	call ancho_del_actor		;84db   ; B otra vez
	dec c			;84de   ; una fila menos
	jr nz,L_84C8		;84df   ; quedan
	ret			;84e1   ; vuelve
actor_un_bloque:		; Un bloque del actor: 0xD6E1 segun 0xA4BA (con 0xD6E0); si cae en la pantalla (0x8639), su punto (0xD684) y lo pinta (0x8533); marca el sitio en la tabla (0xFF, o 0xFE/0xFF+1 con 0xC1A4)
	ld a,(0d6e0h)		;84e2   ; 0xD6E0
	and a			;84e5   ; 0?
	jr z,L_84F1		;84e6   ; si
	ld hl,(0d681h)		;84e8   ; HL = 0xD681 tr_fila (trabajo: la fila del bloque dentro del actor (o las paginas de la copia))
	call sala_rutina_1		;84eb   ; 0xA4BA
	ret nc			;84ee   ; sin acarreo: vuelve
	jr L_8500		;84ef   ; y sigue con 0
L_84F1:
	ld hl,(0d681h)		;84f1   ; HL = 0xD681 tr_fila (trabajo: la fila del bloque dentro del actor (o las paginas de la copia))
	call sala_rutina_1		;84f4   ; 0xA4BA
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
bloque_en_vista:		; El bloque (0xD681 fila, 0xD682 columna) del actor IX (+0A fila y +0B columna en la pantalla): si cae en la pantalla (18 x 30), 0xD686 = fila y columna y NZ; si no, 0xD686 = 0xFFFF y Z
	ld hl,(0d681h)		;8639   ; la fila y la columna dentro del actor
	ld e,(ix+00ah)		;863c   ; +0A: la fila en la pantalla
	ld a,l			;863f   ; L...
	add a,e			;8640   ; ...+ la fila
	ld l,a			;8641   ; L
	ld d,(ix+00bh)		;8642   ; +0B: la columna en la pantalla
	ld a,h			;8645   ; H...
	add a,d			;8646   ; ...+ la columna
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
bloque_de_tabla:		; A = el bloque de la tabla de este cuadro en la fila 0xD686 y la columna 0xD687; 0xD688 = su sitio
	ld a,(0d686h)		;8668   ; la fila...
	add a,a			;866b   ; ...x 4
	add a,a			;866c
	ld l,a			;866d   ; L
	ld h,000h		;866e   ; H = 0
	add hl,hl			;8670   ; ...x 32 en total
	add hl,hl			;8671
	add hl,hl			;8672
	ld a,(0d687h)		;8673   ; + la columna
	call 009f5h		;8676   ; -> motor suma_a_hl_m | + la columna
	ex de,hl			;8679   ; DE
	ld hl,(0c318h)		;867a   ; HL = 0xC318 bloques_ahora (la tabla de bloques de la pantalla que se esta haciendo (32 x 18))
	add hl,de			;867d   ; sumado
	ld a,(hl)			;867e   ; el bloque
	ld (0d688h),hl		;867f   ; 0xD688 = su sitio
	ret			;8682   ; vuelve
bloque_bajo_actor:		; El bloque del mapa bajo el bloque del actor: fila +8 + 0xD681, columna +9 + 0xD682 (0x939D)
	ld hl,0d681h		;8683   ; la fila y columna dentro del actor
	ld a,(ix+008h)		;8686   ; +8 la fila...
	add a,(hl)			;8689   ; ...+ lo relativo
	ld e,a			;868a   ; E
	inc hl			;868b   ; el otro
	ld a,(ix+009h)		;868c   ; +9 la columna...
	add a,(hl)			;868f   ; ...+ lo relativo
	ld d,a			;8690   ; D
	ex de,hl			;8691   ; HL
	jp bloque_mapa		;8692   ; al mapa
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


marcas_sala:		; Con el bit 0 de 0xC317: pinta la letra 0x5C (color 15) en cada bloque de los rectangulos de la lista de (0xAE0A) que se ve, y marca el sitio con 0xFF en la tabla de bloques
	ld a,(0c317h)		;8746   ; 0xC317
	rra			;8749   ; bit 0...
	ret nc			;874a   ; ...sin el: vuelve
	ld hl,(0ae0ah)		;874b   ; la lista de la sala
L_874E:
	ld a,(hl)			;874e   ; el primero
	cp 0ffh		;874f   ; 0xFF: el final
	ret z			;8751   ; vuelve
	inc hl			;8752   ; se saltan 2
	inc hl			;8753
	ld e,(hl)			;8754   ; E = fila
	inc hl			;8755
	ld d,(hl)			;8756   ; D = columna
	inc hl			;8757
	ld c,(hl)			;8758   ; C = alto
	inc hl			;8759
	ld b,(hl)			;875a   ; B = ancho
	inc hl			;875b   ; siguiente
	push hl			;875c   ; se guarda
	call rectangulo_marca		;875d   ; el rectangulo
	pop hl			;8760   ; la lista
	jr L_874E		;8761   ; el siguiente
rectangulo_marca:		; Recorre el rectangulo (D columna, E fila, B ancho, C alto) con 0x8776 en cada bloque
	push bc			;8763   ; alto y ancho
	push de			;8764   ; la esquina
L_8765:
	push bc			;8765   ; se guardan
	push de			;8766
	call bloque_marca		;8767   ; un bloque
	pop de			;876a   ; el sitio
	inc d			;876b   ; la columna siguiente
	pop bc			;876c   ; la cuenta
	djnz L_8765		;876d   ; quedan
	pop de			;876f   ; el principio de la fila
	inc e			;8770   ; la fila siguiente
	pop bc			;8771   ; alto
	dec c			;8772   ; una menos
	jr nz,rectangulo_marca		;8773   ; quedan
	ret			;8775   ; vuelve
bloque_marca:		; Si el bloque (D columna, E fila del mapa) se ve: pinta la letra 0x5C en la otra pagina en su punto y pone 0xFF en su sitio de la tabla de bloques
	ld hl,(0c320h)		;8776   ; HL = 0xC320 vista_y (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ld a,d			;8779   ; la columna...
	sub h			;877a   ; ...menos la de la vista
	ret c			;877b   ; a la izquierda: fuera
	ld d,a			;877c   ; D = columna en la pantalla
	ld a,e			;877d   ; la fila...
	sub l			;877e   ; ...menos la de la vista
	ret c			;877f   ; arriba: fuera
	ld e,a			;8780   ; E = fila en la pantalla
	cp 012h		;8781   ; 18 o mas?
	ret nc			;8783   ; fuera
	ld a,d			;8784   ; la columna
	cp 01eh		;8785   ; 30 o mas?
	ret nc			;8787   ; fuera
	ex de,hl			;8788   ; HL = el sitio
	push hl			;8789   ; se guarda
	add hl,hl			;878a   ; x 8
	add hl,hl			;878b
	add hl,hl			;878c
	ld bc,00808h		;878d   ; + 8 y 8
	add hl,bc			;8790   ; sumado
	ex de,hl			;8791   ; DE = el punto
	ld a,(0c028h)		;8792   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	xor 001h		;8795   ; la otra
	ld b,a			;8797   ; B = la pagina
	ld a,05ch		;8798   ; la letra 0x5C...
	ld c,00fh		;879a   ; ...color 15
	call 03783h		;879c   ; -> motor letra_fuente_1_nucleo | pintada
	pop hl			;879f   ; el sitio
	ld a,h			;87a0   ; A = lo que se suma a HL (suma_a_hl)
	ld h,000h		;87a1   ; H = 0
	add hl,hl			;87a3   ; la fila x 32
	add hl,hl			;87a4
	add hl,hl			;87a5
	add hl,hl			;87a6
	add hl,hl			;87a7
	call 009f5h		;87a8   ; -> motor suma_a_hl_m | + la columna
	ld de,(0c318h)		;87ab   ; la tabla
	add hl,de			;87af   ; sumado
	ld (hl),0ffh		;87b0   ; 0xFF: ya pintado
	ret			;87b2   ; vuelve
jugador_mueve:		; El jugador (actor 0) da su paso (0x87BB)
	ld ix,0c500h		;87b3   ; IX = el jugador
	call actor_paso		;87b7   ; su paso
	ret			;87ba   ; vuelve
actor_paso:		; Un paso del actor IX: hacia donde va (0x883D a +0C/+0D), su postura (0x9135 sin el bit 5 de +1D), +4 + 1, a donde iria (0x91C3); si el mapa le deja (0x87F9), +8/+9 = ahi; la vista (0x87F2, 0x8816), 0x920C y 0x91E2
	call jugador_hacia		;87bb   ; hacia donde
	ld (ix+00ch),l		;87be   ; +0C mueve_y (hacia donde va en y (-1, 0, 1))
	ld (ix+00dh),h		;87c1   ; +0D mueve_x (hacia donde va en x (-1, 0, 1))
	bit 5,(ix+01dh)		;87c4   ; bit 5 de +1D?
	call z,postura		;87c8   ; sin el: la postura
	inc (ix+004h)		;87cb   ; un paso mas
	call paso_recto		;87ce   ; HL = a donde iria
	ld (0d684h),hl		;87d1   ; se guarda
	call sitio_guarda		;87d4   ; y 0x91D5
	call mapa_deja		;87d7   ; le deja el mapa?
	jr nc,L_87E5		;87da   ; no
	ld hl,(0d680h)		;87dc   ; el sitio que vale
	ld (ix+008h),l		;87df   ; a +8...
	ld (ix+009h),h		;87e2   ; ...y +9
L_87E5:
	call vista_guarda		;87e5   ; la vista de antes
	call vista_sigue		;87e8   ; la vista sigue
	call en_pantalla		;87eb
	call lo_movido		;87ee
	ret			;87f1   ; vuelve
vista_guarda:		; 0xC1D0 = la vista (0xC320/0xC321)
	ld hl,(0c320h)		;87f2   ; la vista
	ld (0c1d0h),hl		;87f5   ; 0xC1D0 = la vista
	ret			;87f8   ; vuelve
mapa_deja:		; Si el actor puede ir al sitio 0xD684 (0x8804, acarreo), 0xD680 = el sitio
	ld hl,(0d684h)		;87f9   ; a donde iria
	call mapa_puede		;87fc   ; puede?
	ret nc			;87ff   ; no: vuelve
	ld (0d680h),hl		;8800   ; 0xD680 = el sitio
	ret			;8803   ; vuelve
mapa_puede:		; Con +2 del actor o el bit 1 de 0xC317: 0x92A5; si no, 0x92AA
	ld a,(ix+002h)		;8804   ; +2
	and a			;8807   ; 0?
	jp nz,paso_libre		;8808   ; no: 0x92A5
	ld a,(0c317h)		;880b   ; 0xC317
	bit 1,a		;880e   ; bit 1?
	jp nz,paso_libre		;8810   ; si: 0x92A5
	jp paso_mapa		;8813   ; 0x92AA
vista_sigue:		; Si no hay una vista pedida (0xC329) la vista sigue al sitio 0xD684 (0x9231); si la hay, la vista se acerca un bloque por cuadro a ella en cada eje (0x882F)
	ld hl,(0c329h)		;8816   ; la vista pedida
	ld a,h			;8819   ; H...
	or l			;881a   ; ...o L?
	jr nz,L_8824		;881b   ; si: hacia ella
	ld hl,(0d684h)		;881d   ; el sitio del actor
	call vista_sigue_actor		;8820   ; la vista lo sigue
	ret			;8823   ; vuelve
L_8824:
	ld de,0c329h		;8824   ; la pedida
	ld hl,0c320h		;8827   ; la de ahora
	call vista_hacia		;882a   ; la fila
	inc de			;882d   ; la columna
	inc hl			;882e
vista_hacia:		; (DE) = la vista pedida + 1 (0: nada); (HL) se acerca un paso; al llegar, (DE) = 0
	ld a,(de)			;882f   ; la pedida
	and a			;8830   ; 0?
	ret z			;8831   ; nada
	dec a			;8832   ; menos 1
	sub (hl)			;8833   ; menos la de ahora
	jr nz,L_8838		;8834   ; aun no
	ld (de),a			;8836   ; llego: (DE) = 0
	ret			;8837   ; vuelve
L_8838:
	inc (hl)			;8838   ; un paso mas...
	ret nc			;8839   ; ...si la pedida es mayor
	dec (hl)			;883a   ; si no...
	dec (hl)			;883b   ; ...uno menos
	ret			;883c   ; vuelve
jugador_hacia:		; HL = hacia donde va el jugador (L en y, H en x: -1, 0, 1): de los mandos (0x8882, 0x8891) si nada lo impide; si el jugador esta ocupado (+2), 0x8E0F; con 0xC1D4 o la variable 0x2008 va solo (0x88AB, 0x88C4)
	ld hl,00000h		;883d   ; quieto
	ld a,(0c502h)		;8840   ; +2 del jugador
	and a			;8843   ; 0?
	jr nz,jugador_ocupado		;8844   ; no: 0x8E0F
	ld a,(0c1d4h)		;8846   ; 0xC1D4
	and a			;8849   ; 0?
	jr nz,jugador_solo		;884a   ; no: va solo
	ld de,02008h		;884c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;884f   ; -> motor lee_variable
	and a			;8852   ; 0?
	jr nz,jugador_va		;8853   ; no: va solo
	ld a,(0c1b8h)		;8855   ; A = 0xC1B8 c1b8 (2: al estado 1)
	and a			;8858   ; 0?
	ret nz			;8859   ; no: quieto
	ld de,(0c329h)		;885a   ; la vista pedida
	ld a,d			;885e   ; D...
	or e			;885f   ; ...o E?
	ret nz			;8860   ; si: quieto
	ld de,0c03eh		;8861   ; 0xC03E: la espera
	ld a,(0c01bh)		;8864   ; A = 0xC01B pulsado_m (lo pulsado en este cuadro)
	ld b,a			;8867   ; B = lo pulsado
	ld a,(0c01ah)		;8868   ; A = 0xC01A recien_pulsado_m (lo que se acaba de pulsar)
	and a			;886b   ; algo nuevo?
	jr z,L_8873		;886c   ; no
	ld a,001h		;886e   ; 1...
	ld (de),a			;8870   ; ...a la espera
	jr L_887B		;8871   ; y se mueve
L_8873:
	ld a,(de)			;8873   ; la espera
	and a			;8874   ; 0?
	jr z,L_887B		;8875   ; si: se mueve
	ex de,hl			;8877   ; HL = la espera
	dec (hl)			;8878   ; menos 1
	ex de,hl			;8879   ; HL = quieto
	ret			;887a   ; vuelve
L_887B:
	call mando_y		;887b   ; L = en y
	call mando_x		;887e   ; H = en x
	ret			;8881   ; vuelve
mando_y:		; L = -1 con arriba (bit 0), 1 con abajo (bit 1), 0 sin ninguno
	ld a,b			;8882   ; lo pulsado
	ld l,0ffh		;8883   ; -1
	and 001h		;8885   ; arriba?
	ret nz			;8887   ; si
	ld a,b			;8888   ; lo pulsado
	ld l,001h		;8889   ; 1
	and 002h		;888b   ; abajo?
	ret nz			;888d   ; si
	ld l,000h		;888e   ; 0
	ret			;8890   ; vuelve
mando_x:		; H = 1 con derecha (bit 3), -1 con izquierda (bit 2), 0 sin ninguno
	ld a,b			;8891   ; lo pulsado
	ld h,001h		;8892   ; 1
	and 008h		;8894   ; derecha?
	ret nz			;8896   ; si
	ld a,b			;8897   ; lo pulsado
	ld h,0ffh		;8898   ; -1
	and 004h		;889a   ; izquierda?
	ret nz			;889c   ; si
	ld h,000h		;889d   ; 0
	ret			;889f   ; vuelve
jugador_ocupado:		; 0x8E0F y +2 del jugador + 1 si no se pasa de 0xFF
	call guion_sala		;88a0   ; 0x8E0F
	ld de,0c502h		;88a3   ; +2 del jugador
	ld a,(de)			;88a6   ; A
	inc a			;88a7   ; + 1
	ret nz			;88a8   ; no llega a 0: vuelve
	ld (de),a			;88a9   ; se queda
	ret			;88aa   ; vuelve
jugador_solo:		; Con 0xC1D4 (bit 7: sigue; bits 0-6: la direccion 1-4), cada 4 cuadros un paso en esa direccion (tabla 0x88E6); sin el bit 7, 0xC1D4 = 0 despues
	ld b,a			;88ab   ; B = 0xC1D4
	ld hl,00000h		;88ac   ; quieto
	ld a,(0c030h)		;88af   ; el cuadro
	and 003h		;88b2   ; uno de cada 4
	ret nz			;88b4   ; los otros: quieto
	ld a,b			;88b5   ; A = 0xC1D4
	ld hl,0c1d4h		;88b6   ; 0xC1D4
	and 07fh		;88b9   ; la direccion
	rl b		;88bb   ; el bit 7 al acarreo
	ld (hl),a			;88bd   ; 0xC1D4 = la direccion
	jr c,L_88C2		;88be   ; sigue
	ld (hl),000h		;88c0   ; si no, 0xC1D4 = 0
L_88C2:
	jr L_88E0		;88c2   ; el paso
jugador_va:		; La variable 0x2008 dice hacia donde va el jugador: a 0xC1D4, el paso (0x88D1) y la variable a 0
	ld (0c1d4h),a		;88c4   ; 0xC1D4 = la direccion
	call paso_de_direccion		;88c7   ; el paso
	xor a			;88ca   ; A = el valor (pon_variable)
	ld de,02008h		;88cb   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;88ce   ; -> motor pon_variable | la variable 0x2008 a 0
paso_de_direccion:		; HL = el paso de la direccion A (bits 0-6; 1 = 0): de la tabla 0x88E6; +0F del jugador se queda en su bit 0
	and 07fh		;88d1   ; sin el bit 7
	push af			;88d3   ; se guarda
	ld hl,0c50fh		;88d4   ; +0F del jugador
	ld a,(hl)			;88d7   ; A
	and 001h		;88d8   ; solo el bit 0
	ld (hl),a			;88da   ; a +0F
	pop af			;88db   ; la direccion
	dec a			;88dc   ; menos 1
	jr z,L_88E0		;88dd   ; 1: la entrada 0
	inc a			;88df   ; si no, la misma
L_88E0:
	ld hl,088e6h		;88e0   ; HL = la tabla de palabras (palabra_de_tabla)
	jp 00a10h		;88e3   ; -> motor palabra_de_tabla_m | HL = el paso

; ----------------------------------------------------------------------
; DATOS pasos: El paso de cada direccion: L en y y H en x (0, 0), (1, 0), (-1,
;   0), (0, 1), (0, -1)
;   0x88e6..0x88f0  (10 bytes)
DATA_pasos:
	defw 00000h,00001h,000ffh,00100h,0ff00h	; 88e6

; ======================================================================
; CODIGO 0x88f0..0x8aaf  (447 bytes)
; ======================================================================


jugador_choques:		; El jugador contra los actores (0x8904) y 0x8A63, 0x8B00, 0x8A9A, 0x8B6B
	ld ix,0c500h		;88f0   ; IX = el jugador
	call choque_actores		;88f4   ; contra los actores
	call zonas_mira		;88f7
	call salidas_mira		;88fa
	call jugador_mira		;88fd
	call salida_pedida		;8900
	ret			;8903   ; vuelve
choque_actores:		; Pasa los 15 actores (IY) contra el jugador (su fila + 2, su columna): los de tipo 2 o mas, menos el 7 (y los de tipo 4 o 6+ con el bit 3 de +2, que ya no chocan); si choca por 0x89B5/0x89C3 o por 0x8992, el encuentro (0x8953); si ninguno, 0xC1A5 = 0
	ld l,(ix+008h)		;8904   ; la fila del jugador...
	inc l			;8907   ; ...+2
	inc l			;8908
	ld h,(ix+009h)		;8909   ; su columna
	ld b,00fh		;890c   ; 15 actores
	ld iy,0c520h		;890e   ; IY = el actor 1
L_8912:
	push bc			;8912   ; la cuenta
	push hl			;8913   ; el sitio
	ld a,(iy+000h)		;8914   ; el tipo
	cp 002h		;8917   ; menos de 2?
	jr c,L_893A		;8919   ; no choca
	cp 007h		;891b   ; 7?
	jr z,L_893A		;891d   ; no choca
	cp 004h		;891f   ; menos de 4?
	jr c,L_892D		;8921   ; chocan
	cp 005h		;8923   ; 5?
	jr z,L_892D		;8925   ; choca
	bit 3,(iy+002h)		;8927   ; bit 3 de +2?
	jr nz,L_893A		;892b   ; ya no choca
L_892D:
	call choque_fila		;892d   ; cerca?
	call c,choque_columna		;8930   ; si: encima?
	jr c,L_894F		;8933   ; si: encuentro con 0xD680 = 0
	call choque_de_frente		;8935   ; 0x8992?
	jr c,L_8948		;8938   ; si: encuentro con 0xD680 = 1
L_893A:
	ld bc,00020h		;893a   ; el siguiente...
	add iy,bc		;893d   ; ...+32
	pop hl			;893f   ; el sitio
	pop bc			;8940   ; la cuenta
	djnz L_8912		;8941   ; quedan
L_8943:
	xor a			;8943   ; 0
	ld (0c1a5h),a		;8944   ; 0xC1A5 encuentro = A (el actor con el que se ha chocado (16 - lo que quedaba de la cuenta; 0: ninguno))
	ret			;8947   ; vuelve
L_8948:
	ld a,001h		;8948   ; 1
	ld (0d680h),a		;894a   ; 0xD680 = 1
	jr L_8953		;894d   ; y sigue
L_894F:
	xor a			;894f   ; 0
	ld (0d680h),a		;8950   ; 0xD680 = 0
L_8953:
	pop hl			;8953   ; el sitio
	pop bc			;8954   ; la cuenta
	ld a,(iy+000h)		;8955   ; el tipo
	cp 005h		;8958   ; menos de 5?
	ld de,01102h		;895a   ; la bandera 0x1102
	jr c,L_8962		;895d   ; si
	ld de,01103h		;895f   ; si no, la 0x1103
L_8962:
	call 018c4h		;8962   ; -> motor lee_variable
	and a			;8965   ; puesta?
	jr nz,L_8943		;8966   ; si: no hay encuentro
	push bc			;8968   ; la cuenta
	call choque_hace		;8969   ; que pasa al chocar
	pop bc			;896c   ; la cuenta
	ld a,010h		;896d   ; 16...
	sub b			;896f   ; ...menos lo que quedaba: el actor
	ld (0c1a5h),a		;8970   ; 0xC1A5 encuentro = A (el actor con el que se ha chocado (16 - lo que quedaba de la cuenta; 0: ninguno))
	ret			;8973   ; vuelve
choque_hace:		; Al chocar con el actor IY: de tipo 5 o mas, 0x8A30 y 0x89D9; de tipo 3 o 4, 0x8A17, 0x89D9, 0x89E8 y 0x8A36; de tipo 2, nada
	ld a,(iy+000h)		;8974   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 005h		;8977   ; 5 o mas?
	jr nc,L_898B		;8979   ; si
	cp 002h		;897b   ; 2?
	ret z			;897d   ; nada
	call choque_quieto		;897e   ; 0x8A17
	call dos_en_pantalla		;8981   ; los dos en la pantalla
	call empuja		;8984   ; lo empuja
	call ya_no_choca		;8987   ; cuenta y bit 3
	ret			;898a   ; vuelve
L_898B:
	call choque_enemigo		;898b   ; 0x8A30
	call dos_en_pantalla		;898e   ; los dos en la pantalla
	ret			;8991   ; vuelve
choque_de_frente:		; Si el jugador se mueve (0xC506/0xC507) justo en contra del actor IY (+6/+7 al reves), mira el choque desde el sitio de antes del jugador (0x89B5, 0x89C3)
	ld de,(0c506h)		;8992   ; el paso del jugador
	ld a,e			;8996   ; E...
	or d			;8997   ; ...o D?
	ret z			;8998   ; quieto: no
	ld a,e			;8999   ; el paso en y...
	add a,(iy+006h)		;899a   ; ...+ el del actor
	and a			;899d   ; 0?
	ret nz			;899e   ; no: no es de frente
	ld a,d			;899f   ; el paso en x...
	add a,(iy+007h)		;89a0   ; ...+ el del actor
	and a			;89a3   ; 0?
	ret nz			;89a4   ; no
	ld a,(ix+010h)		;89a5   ; +10 fila_antes (la fila de antes)
	inc a			;89a8   ; +2
	inc a			;89a9
	ld l,a			;89aa   ; L = la fila de antes + 2
	ld h,(ix+011h)		;89ab   ; H = la columna de antes
	call choque_fila		;89ae   ; la fila?
	call c,choque_columna		;89b1   ; y la columna?
	ret			;89b4   ; vuelve
choque_fila:		; Acarreo si la fila L es justo la de debajo del actor IY (+8 + su alto)
	ld a,(iy+016h)		;89b5   ; +16 tamano (nibble bajo: el alto en bloques; alto: el ancho)
	and 00fh		;89b8   ; el alto
	ld b,a			;89ba   ; B = el alto
	add a,(iy+008h)		;89bb   ; + la fila
	cp l			;89be   ; contra L
	scf			;89bf   ; acarreo
	ret z			;89c0   ; igual: si
	and a			;89c1   ; no
	ret			;89c2   ; vuelve
choque_columna:		; Acarreo si la columna H cae en el ancho del actor IY (nibble alto de +16) con un bloque de margen a cada lado
	ld a,(iy+016h)		;89c3   ; +16 tamano (nibble bajo: el alto en bloques; alto: el ancho)
	and 0f0h		;89c6   ; el ancho...
	rrca			;89c8   ; ...al nibble bajo
	rrca			;89c9
	rrca			;89ca
	rrca			;89cb
	ld c,a			;89cc   ; C = el ancho
	ld b,(iy+009h)		;89cd   ; B = la columna del actor
	ld a,h			;89d0   ; la columna H...
	sub c			;89d1   ; ...menos el ancho...
	inc a			;89d2   ; ...+1
	ld e,a			;89d3   ; E
	inc c			;89d4   ; ancho + 1
	ld a,b			;89d5   ; la columna del actor...
	sub e			;89d6   ; ...menos E
	cp c			;89d7   ; menor que ancho + 1: acarreo
	ret			;89d8   ; vuelve
dos_en_pantalla:		; 0x920C con el jugador (IX) y con el actor IY
	call en_pantalla		;89d9   ; el jugador
	push ix		;89dc   ; se guarda
	push iy		;89de   ; IX = el actor...
	pop ix		;89e0   ; ...de IY
	call en_pantalla		;89e2   ; el actor
	pop ix		;89e5   ; IX otra vez
	ret			;89e7   ; vuelve
empuja:		; Sin el bit 4 de +1D del actor IY: su tamano (0x9449), la fila de su pie y el sitio del jugador (0xC508 + 1) por 0x93C2, y su postura (0x9135)
	bit 4,(iy+01dh)		;89e8   ; bit 4 de +1D?
	ret nz			;89ec   ; puesto: nada
	push ix		;89ed   ; se guarda
	push iy		;89ef   ; IX = el actor...
	pop ix		;89f1   ; ...de IY
	call tamano_del_actor		;89f3   ; B y C: el tamano
	pop ix		;89f6   ; IX otra vez
	ld l,(iy+008h)		;89f8   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld h,(iy+009h)		;89fb   ; +09 columna (la columna (x) en el mapa, en bloques)
	ld a,l			;89fe   ; la fila...
	add a,c			;89ff   ; ...+ el alto...
	ld l,a			;8a00   ; L
	dec l			;8a01   ; ...- 1: la de su pie
	ld de,(0c508h)		;8a02   ; el sitio del jugador
	inc e			;8a06   ; una fila mas
	call paso_hacia		;8a07   ; hacia donde
	ex de,hl			;8a0a   ; DE
	push ix		;8a0b   ; se guarda
	push iy		;8a0d   ; IX = el actor...
	pop ix		;8a0f   ; ...de IY
	call postura		;8a11   ; su postura
	pop ix		;8a14   ; IX otra vez
	ret			;8a16   ; vuelve
choque_quieto:		; El jugador vuelve atras (0x8A54); si el jugador o el actor estan quietos, o con 0xD680, el actor tambien (0x8A47)
	call jugador_atras		;8a17   ; el jugador atras
	ld hl,(0c506h)		;8a1a   ; el paso del jugador
	ld a,h			;8a1d   ; H...
	or l			;8a1e   ; ...o L?
	jr z,actor_atras		;8a1f   ; quieto: el actor atras
	ld a,(iy+006h)		;8a21   ; el paso del actor...
	or (iy+007h)		;8a24   ; ...en y o en x?
	jr z,actor_atras		;8a27   ; quieto: atras
	ld a,(0d680h)		;8a29   ; 0xD680
	and a			;8a2c   ; 0?
	jr nz,actor_atras		;8a2d   ; no: atras
	ret			;8a2f   ; vuelve
choque_enemigo:		; Con 0xD680 el actor vuelve atras (0x8A47); si no, cuenta 16 y el bit 3 de +2 (0x8A36)
	ld a,(0d680h)		;8a30   ; 0xD680
	and a			;8a33   ; 0?
	jr nz,actor_atras		;8a34   ; no: atras
ya_no_choca:		; +0E del actor IY = 16 y, salvo los de tipo 3, el bit 3 de +2
	ld a,010h		;8a36   ; 16
	ld (iy+00eh),a		;8a38   ; +0E cuenta (lo que espera quieto (16 tras un choque o un combate; 0xFF: una espera al azar))
	ld a,(iy+000h)		;8a3b   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 003h		;8a3e   ; 3?
	jr z,L_8A46		;8a40   ; si: sin el bit
	set 3,(iy+002h)		;8a42   ; ya no choca
L_8A46:
	ret			;8a46   ; vuelve
actor_atras:		; El actor IY vuelve a su sitio de antes (+10/+11 a +8/+9)
	ld a,(iy+010h)		;8a47   ; +10 fila_antes (la fila de antes)
	ld (iy+008h),a		;8a4a   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld a,(iy+011h)		;8a4d   ; +11 columna_antes (la columna de antes)
	ld (iy+009h),a		;8a50   ; +09 columna (la columna (x) en el mapa, en bloques)
	ret			;8a53   ; vuelve
jugador_atras:		; El jugador vuelve a su sitio de antes (0xC510 a 0xC508) y la vista a la de antes (0xC1D0)
	push hl			;8a54   ; se guarda
	ld hl,(0c510h)		;8a55   ; el sitio de antes...
	ld (0c508h),hl		;8a58   ; ...a +8/+9
	ld hl,(0c1d0h)		;8a5b   ; la vista de antes
	ld (0c320h),hl		;8a5e   ; 0xC320 vista_y = HL (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	pop hl			;8a61   ; HL
	ret			;8a62   ; vuelve
zonas_mira:		; Sin la bandera 0x1102: en que zona de la sala (lista de (0xAE0A), 6 bytes) esta el jugador (0x8AB3): 0x8A7F si esta en una, 0x8A7A si no
	ld de,01102h		;8a63   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;8a66   ; -> motor lee_variable
	and a			;8a69   ; puesta?
	ret nz			;8a6a   ; si: nada
	ld iy,(0ae0ah)		;8a6b   ; IY = las zonas
	ld hl,fuera_de_zona		;8a6f   ; fuera: 0x8A7A
	ld de,en_zona		;8a72   ; dentro: 0x8A7F
	ld c,006h		;8a75   ; 6 bytes cada una
	jp rectangulo_busca		;8a77   ; a buscar
fuera_de_zona:		; 0xC1A7 = 0: el jugador no esta en ninguna zona
	xor a			;8a7a   ; 0
	ld (0c1a7h),a		;8a7b   ; 0xC1A7 = 0
	ret			;8a7e   ; vuelve
en_zona:		; El jugador esta en la zona B (IY): 0xC1A7 = su byte 0 + 1, 0xC1A8 = B, 0xC1A9 = su byte 1, 0xC1AB/0xC1AC = su fila y columna
	ld hl,0c1a7h		;8a7f   ; 0xC1A7
	ld a,(iy+000h)		;8a82   ; el byte 0 de la zona
	inc a			;8a85   ; + 1
	ld (hl),a			;8a86   ; 0xC1A7
	inc hl			;8a87   ; 0xC1A8...
	ld (hl),b			;8a88   ; ...= la zona
	inc hl			;8a89   ; 0xC1A9...
	ld a,(iy+001h)		;8a8a   ; el byte 1
	ld (hl),a			;8a8d   ; ...= byte 1
	inc hl			;8a8e   ; 0xC1AB
	inc hl			;8a8f
	ld a,(iy+002h)		;8a90   ; la fila de la zona
	ld (hl),a			;8a93   ; 0xC1AB = la fila
	inc hl			;8a94   ; 0xC1AC
	ld a,(iy+003h)		;8a95   ; la columna de la zona
	ld (hl),a			;8a98   ; 0xC1AC = la columna
	ret			;8a99   ; vuelve
jugador_mira:		; La variable 0x2034 = hacia donde mira el jugador (tabla 0x8AAF por la mitad de su +0F); 0xC1AA = esa mitad
	ld a,(ix+00fh)		;8a9a   ; A = lo que se suma a HL (suma_a_hl)
	srl a		;8a9d   ; la mitad
	ld (0c1aah),a		;8a9f   ; 0xC1AA = la mitad
	ld hl,08aafh		;8aa2   ; la tabla
	call 009f5h		;8aa5   ; -> motor suma_a_hl_m
	ld a,(hl)			;8aa8   ; A = el valor (pon_variable)
	ld de,02034h		;8aa9   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;8aac   ; -> motor pon_variable

; ----------------------------------------------------------------------
; DATOS mira_tabla: Lo que va a la variable 0x2034 por la mitad de +0F del
;   jugador: 1, 4, 3, 2
;   0x8aaf..0x8ab3  (4 bytes)
DATA_mira_tabla:
	defb 001h,004h,003h,002h	; 8aaf

; ======================================================================
; CODIGO 0x8ab3..0x8bc3  (272 bytes)
; ======================================================================


rectangulo_busca:		; Busca en la lista IY (entradas de C bytes, 0xFF al final; +2 fila, +3 columna, +4 alto, +5 ancho) la primera que tiene dentro al jugador (fila + 1, columna): salta a DE con B = la entrada, o a HL si no hay ninguna
	push hl			;8ab3   ; fuera
	push de			;8ab4   ; dentro
	ld l,(ix+008h)		;8ab5   ; la fila del jugador...
	inc l			;8ab8   ; ...+ 1: sus pies
	ld h,(ix+009h)		;8ab9   ; su columna
	ld b,000h		;8abc   ; B = la entrada 0
L_8ABE:
	ld a,(iy+000h)		;8abe   ; el primer byte de la entrada
	inc a			;8ac1   ; 0xFF?
	jr z,L_8ADA		;8ac2   ; el final: fuera
	push bc			;8ac4   ; se guardan
	push hl			;8ac5
	call en_filas		;8ac6   ; en la fila?
	call c,en_columnas		;8ac9   ; y en la columna?
	jr c,L_8ADD		;8acc   ; si: dentro
	pop hl			;8ace   ; se recuperan
	pop bc			;8acf
	ld a,b			;8ad0   ; la entrada
	ld b,000h		;8ad1   ; BC = el largo
	add iy,bc		;8ad3   ; la siguiente
	ld b,a			;8ad5   ; B = la entrada
	inc b			;8ad6   ; + 1
	jp L_8ABE		;8ad7   ; otra
L_8ADA:
	pop hl			;8ada   ; se quita DE
	pop hl			;8adb   ; HL = fuera
	jp (hl)			;8adc   ; salta
L_8ADD:
	pop hl			;8add   ; se quita lo guardado
	pop bc			;8ade
	pop hl			;8adf   ; se quita HL
	pop de			;8ae0   ; DE = dentro
	jp (hl)			;8ae1   ; salta
en_filas:		; Acarreo si la fila L esta entre la +2 de la entrada y +2 + su alto (+4)
	ld a,l			;8ae2   ; la fila
	sub (iy+002h)		;8ae3   ; menos la fila de la entrada
	cp (iy+004h)		;8ae6   ; contra su alto
	ret			;8ae9   ; vuelve
en_columnas:		; Acarreo si la columna H esta entre la +3 de la entrada y +3 + su ancho (+5) (0x8AF7 ajusta el ancho 1)
	ld b,(iy+005h)		;8aea   ; B = el ancho
	ld c,(iy+003h)		;8aed   ; C = la columna
	call ancho_ajusta		;8af0   ; el ajuste
	ld a,h			;8af3   ; la columna H...
	sub c			;8af4   ; ...menos la de la entrada
	cp b			;8af5   ; contra el ancho
	ret			;8af6   ; vuelve
ancho_ajusta:		; Con ancho 1 (y columna no 0): un bloque a la izquierda y ancho 2
	dec b			;8af7   ; ancho - 1
	ret nz			;8af8   ; no era 1: vuelve
	inc b			;8af9   ; otra vez 1
	ld a,c			;8afa   ; la columna
	and a			;8afb   ; 0?
	ret z			;8afc   ; si: vuelve
	dec c			;8afd   ; una a la izquierda
	inc b			;8afe   ; ancho 2
	ret			;8aff   ; vuelve
salidas_mira:		; En que salida de la sala (lista de (0xAE06), 10 bytes) esta el jugador (0x8AB3): 0x8B14 si esta en una, 0x8B0F si no
	ld iy,(0ae06h)		;8b00   ; IY = las salidas
	ld hl,fuera_de_salida		;8b04   ; fuera: 0x8B0F
	ld de,en_salida		;8b07   ; dentro: 0x8B14
	ld c,00ah		;8b0a   ; 10 bytes cada una
	jp rectangulo_busca		;8b0c   ; a buscar
fuera_de_salida:		; 0xC1BB = 0
	xor a			;8b0f   ; 0
	ld (0c1bbh),a		;8b10   ; 0xC1BB = 0
	ret			;8b13   ; vuelve
en_salida:		; El jugador esta en la salida B (IY): si el nibble bajo de su byte 7 es 4 o 5 y 0x8B42 da NZ, no vale; si vale: 0xC1BB = 1, 0xC1BC = B y 0xC1BD-0xC1C0 = sus bytes 0-3
	ld a,(iy+007h)		;8b14   ; el byte 7 de la salida
	and 00fh		;8b17   ; nibble bajo
	cp 004h		;8b19   ; menos de 4?
	jr c,L_8B26		;8b1b   ; vale
	cp 006h		;8b1d   ; 6 o mas?
	jr nc,L_8B26		;8b1f   ; vale
	call salida_cerrada		;8b21   ; 4 o 5: se mira
	jr nz,fuera_de_salida		;8b24   ; NZ: no vale
L_8B26:
	ld hl,0c1bbh		;8b26   ; 0xC1BB
	ld (hl),001h		;8b29   ; = 1
	inc hl			;8b2b   ; 0xC1BC
	ld (hl),b			;8b2c   ; = la salida
	inc hl			;8b2d   ; 0xC1BD
	ld a,(iy+000h)		;8b2e   ; el byte 0 de la salida
	ld (hl),a			;8b31   ; 0xC1BD
	inc hl			;8b32   ; 0xC1BE
	ld a,(iy+001h)		;8b33   ; el byte 1
	ld (hl),a			;8b36   ; 0xC1BE
	inc hl			;8b37   ; 0xC1BF
	ld a,(iy+002h)		;8b38   ; el byte 2 de la salida
	ld (hl),a			;8b3b   ; 0xC1BF
	inc hl			;8b3c   ; 0xC1C0
	ld a,(iy+003h)		;8b3d   ; el byte 3
	ld (hl),a			;8b40   ; 0xC1C0
	ret			;8b41   ; vuelve
salida_cerrada:		; Para las salidas de tipo 4 y 5: el bloque del mapa en su sitio (bytes 2/3, 0x939D) contra el que da el nibble alto del byte 7 (0x96FF): Z si es el mismo
	push bc			;8b42   ; se guarda
	ld l,(iy+002h)		;8b43   ; la fila de la salida
	ld h,(iy+003h)		;8b46   ; la columna
	call bloque_mapa		;8b49   ; el bloque del mapa
	push af			;8b4c   ; se guarda
	ld l,(iy+002h)		;8b4d   ; la fila
	ld h,(iy+003h)		;8b50   ; la columna
	ld a,(iy+007h)		;8b53   ; el byte 7...
	rra			;8b56   ; ...el nibble alto
	rra			;8b57
	rra			;8b58
	rra			;8b59
	and 00fh		;8b5a   ; solo ese
	call cambio_bloque		;8b5c   ; el bloque que tocaria
	jr c,L_8B66		;8b5f   ; acarreo: vale
	ld b,a			;8b61   ; B = ese bloque
	pop af			;8b62   ; el del mapa
	cp b			;8b63   ; iguales?
	pop bc			;8b64   ; se recupera
	ret			;8b65   ; vuelve
L_8B66:
	pop af			;8b66   ; se quitan
	pop bc			;8b67
	xor a			;8b68   ; 0...
	inc a			;8b69   ; ...+1: NZ
	ret			;8b6a   ; vuelve
salida_pedida:		; Si 0xC315 pide una salida (E = salida + 1, D = 0xFF o menos de 0x1B): 0xC315 = 0 y 0xC1BB = 1, 0xC1BC = 0, 0xC1BD/0xC1BE = DE - 1, 0xC1BF/0xC1C0 = el sitio del jugador (con la fila + 1)
	ld de,(0c315h)		;8b6b   ; la pedida
	ld a,e			;8b6f   ; E
	and a			;8b70   ; 0?
	ret z			;8b71   ; ninguna
	ld hl,00000h		;8b72   ; 0
	ld (0c315h),hl		;8b75   ; 0xC315 = 0
	ld a,d			;8b78   ; D
	cp 0ffh		;8b79   ; 0xFF?
	jr z,L_8B80		;8b7b   ; si
	cp 01bh		;8b7d   ; 0x1B o mas?
	ret nc			;8b7f   ; no vale
L_8B80:
	dec e			;8b80   ; la salida
	ld hl,0c1bbh		;8b81   ; 0xC1BB
	ld (hl),001h		;8b84   ; = 1
	inc hl			;8b86   ; 0xC1BC
	ld (hl),000h		;8b87   ; = 0
	inc hl			;8b89   ; 0xC1BD
	call pon_de		;8b8a   ; = DE
	ld de,(0c508h)		;8b8d   ; el sitio del jugador
	call pon_de		;8b91   ; 0xC1BF = el sitio
	dec hl			;8b94   ; la fila...
	dec hl			;8b95
	inc (hl)			;8b96   ; ...+ 1
	ret			;8b97   ; vuelve
pon_de:		; (HL) = DE y HL + 2
	ld (hl),e			;8b98   ; E
	inc hl			;8b99   ; siguiente
	ld (hl),d			;8b9a   ; D
	inc hl			;8b9b   ; siguiente
	ret			;8b9c   ; vuelve
actores_mueve:		; Cada dos cuadros: 0xA4C7, 0x8E25, los actores 1-15 segun su tipo (0x8BAA) y 0x9067
	call sala_rutina_area15		;8b9d
	call aparecen		;8ba0
	call actores_tipo		;8ba3   ; los actores
	call actores_despues		;8ba6
	ret			;8ba9   ; vuelve
actores_tipo:		; Los actores 1-15: cada uno hace lo de su tipo (0x8BBD)
	ld ix,0c520h		;8baa   ; IX = el actor 1
	ld b,00fh		;8bae   ; 15
L_8BB0:
	push bc			;8bb0   ; se guarda
	call actor_tipo		;8bb1   ; lo de su tipo
	ld bc,00020h		;8bb4   ; el siguiente...
	add ix,bc		;8bb7   ; ...+32
	pop bc			;8bb9   ; la cuenta
	djnz L_8BB0		;8bba   ; quedan
	ret			;8bbc   ; vuelve
actor_tipo:		; Salta segun el tipo del actor (tabla 0x8BC3): 0 y 1 nada, 2, 3 y 5 andan (0x8C00), 4 y 6 persiguen (0x8BD4), 7 solo se pinta (0x8BF3)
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


tipo_nada:		; Tipos 0 y 1: nada
	ret			;8bd3
tipo_persigue:		; Tipos 4 y 6: 0x8C1A, 0x8D99, 0x8DA7, 0x91D5; si 0x8DAE o 0x8DC5 no le dejan, 0x8D43; sin el bit 4 de +2, 0x8DCF; y se pinta (0x8BF3)
	call persigue_cuenta		;8bd4
	call actor_postura		;8bd7
	call actor_destino		;8bda
	call sitio_guarda		;8bdd
	call destino_mapa		;8be0   ; le deja?
	jp nc,no_puede		;8be3   ; no
	call destino_terreno		;8be6   ; le deja?
	jp nc,no_puede		;8be9   ; no
	bit 4,(ix+002h)		;8bec   ; bit 4 de +2?
	call z,destino_pon		;8bf0   ; sin el
tipo_pinta:		; En la pantalla (0x920C), 0x91E2 y 0x91A1 con 0xD6A4
	call en_pantalla		;8bf3   ; en la pantalla
	call lo_movido		;8bf6
	ld a,(0d6a4h)		;8bf9   ; 0xD6A4
	call postura_quieto		;8bfc
	ret			;8bff   ; vuelve
tipo_anda:		; Tipos 2, 3 y 5: hacia donde (0x8C71) a +0C/+0D, 0x8D99, 0x8DA7, 0x91D5, 0x8DBB, 0x8DCF y se pinta (0x8BF3)
	call anda_hacia		;8c00   ; hacia donde
	ld (ix+00ch),l		;8c03   ; +0C mueve_y (hacia donde va en y (-1, 0, 1))
	ld (ix+00dh),h		;8c06   ; +0D mueve_x (hacia donde va en x (-1, 0, 1))
	call actor_postura		;8c09
	call actor_destino		;8c0c
	call sitio_guarda		;8c0f
	call destino_mapa_2		;8c12
	call destino_pon		;8c15
	jr tipo_pinta		;8c18   ; se pinta
persigue_cuenta:		; HL = el paso del actor: mientras +0E cuenta, quieto (HL = 0, +0E - 1); con +0E = 0, otra cuenta (nibble bajo de +2 x 2) y decide (0x8C3D); con +0E = 0xFF, una espera al azar (0x8C57) y decide
	ld hl,00000h		;8c1a   ; quieto
	ld a,(ix+00eh)		;8c1d   ; la cuenta
	inc a			;8c20   ; 0xFF?
	jr z,L_8C4E		;8c21   ; si: espera al azar
	dec a			;8c23   ; 0?
	jr z,L_8C2A		;8c24   ; si: decide
	dec (ix+00eh)		;8c26   ; una menos
	ret			;8c29   ; vuelve quieto
L_8C2A:
	inc a			;8c2a   ; A = 1
	bit 3,(ix+002h)		;8c2b   ; bit 3 de +2?
	jr z,L_8C32		;8c2f   ; no
	dec a			;8c31   ; A = 0
L_8C32:
	push af			;8c32   ; se guarda
	ld a,(ix+002h)		;8c33   ; +2...
	and 007h		;8c36   ; ...los bits 0-2...
	add a,a			;8c38   ; ...x 2
	ld (ix+00eh),a		;8c39   ; la cuenta
	pop af			;8c3c   ; A
L_8C3D:
	res 3,(ix+002h)		;8c3d   ; vuelve a chocar
	call decide		;8c41   ; decide hacia donde
	inc (ix+004h)		;8c44   ; un paso mas
	ld l,(ix+00ch)		;8c47   ; L = en y
	ld h,(ix+00dh)		;8c4a   ; H = en x
	ret			;8c4d   ; vuelve
L_8C4E:
	push af			;8c4e   ; se guardan
	push hl			;8c4f
	call espera_azar		;8c50   ; la espera
	pop hl			;8c53   ; se recuperan
	pop af			;8c54
	jr L_8C3D		;8c55   ; y decide
espera_azar:		; +0E = (bits 0-2 de +2) x (numero al azar de 0 a 15) / 8
	ld a,(ix+002h)		;8c57   ; +2...
	and 007h		;8c5a   ; ...los bits 0-2
	ld h,a			;8c5c   ; H
	call azar		;8c5d   ; al azar
	and 00fh		;8c60   ; de 0 a 15
	ld l,a			;8c62   ; L
	call 00a3ah		;8c63   ; -> motor multiplica | HL = H x L
	ld a,l			;8c66   ; el resultado...
	srl a		;8c67   ; .../ 8
	srl a		;8c69
	srl a		;8c6b
	ld (ix+00eh),a		;8c6d   ; la cuenta
	ret			;8c70   ; vuelve
anda_hacia:		; HL = 0 (quieto) si +2 es 0; si no, lo que da el guion de la sala (0x8E0F)
	ld hl,00000h		;8c71   ; quieto
	ld a,(ix+002h)		;8c74   ; +2
	and a			;8c77   ; 0?
	call nz,guion_sala		;8c78   ; si no, el guion
	ret			;8c7b   ; vuelve
decide:		; El paso del actor (+0C/+0D). Con el bit 7 de +2 persigue al jugador si esta en su terreno (+17-+1A, 0x8D1D): hacia el (0x8CEE). Si no, al azar (0x8CAD): con A = 1 solo cambia una vez de cada 5 (al azar menor que 0x30)
	ld c,a			;8c7c   ; C = A
	dec c			;8c7d   ; 1?
	jr nz,L_8CA4		;8c7e   ; no
	ld a,(ix+002h)		;8c80   ; +2...
	rla			;8c83   ; ...bit 7
	jr c,L_8C8E		;8c84   ; persigue
L_8C86:
	call azar		;8c86   ; al azar
	cp 030h		;8c89   ; 0x30 o mas...
	ret nc			;8c8b   ; ...sigue igual
	jr L_8CAD		;8c8c   ; otro paso al azar
L_8C8E:
	call en_terreno		;8c8e   ; el jugador en su terreno?
	jr nc,L_8C86		;8c91   ; no
	srl (ix+00eh)		;8c93   ; la cuenta a la mitad
	call alineado		;8c97   ; alineado con el jugador?
	jr z,$+84		;8c9a   ; si: hacia el
	call azar		;8c9c   ; al azar
	cp 0c0h		;8c9f   ; 0xC0 o mas...
	ret nc			;8ca1   ; ...sigue igual
	jr $+76		;8ca2   ; hacia el
L_8CA4:
	ld a,(ix+002h)		;8ca4   ; +2...
	rla			;8ca7   ; ...bit 7
	call c,en_terreno		;8ca8   ; si: el jugador en su terreno?
	jr c,$+67		;8cab   ; si: hacia el
L_8CAD:
	ld de,00000h		;8cad   ; quieto
	ld a,(ix+01dh)		;8cb0   ; +1D...
	and 003h		;8cb3   ; ...bits 0-1
	cp 003h		;8cb5   ; 3: no se mueve
	jr z,L_8CCA		;8cb7   ; quieto
	call azar		;8cb9   ; al azar
	and 00fh		;8cbc   ; de 0 a 15
	jr z,L_8CCA		;8cbe   ; 0: quieto
	rra			;8cc0   ; / 2...
	and 003h		;8cc1   ; ...de 0 a 3
	call pasos_del_actor		;8cc3   ; la tabla de sus pasos
	call 00a10h		;8cc6   ; -> motor palabra_de_tabla_m | HL = el paso
	ex de,hl			;8cc9   ; DE
L_8CCA:
	ld (ix+00ch),e		;8cca   ; en y
	ld (ix+00dh),d		;8ccd   ; en x
	ret			;8cd0   ; vuelve
pasos_del_actor:		; HL = la tabla de pasos segun los bits 0-1 de +1D: 0 los cuatro (0x8CE6), 1 solo arriba y abajo (0x8CE6, entrada / 2), 2 solo a los lados (0x8CEA)
	ld b,a			;8cd1   ; B = la entrada
	ld hl,08ce6h		;8cd2   ; los cuatro
	ld a,(ix+01dh)		;8cd5   ; +1D...
	and 003h		;8cd8   ; ...bits 0-1
	jr z,L_8CE4		;8cda   ; 0: los cuatro
	srl b		;8cdc   ; la entrada / 2
	dec a			;8cde   ; 1?
	jr z,L_8CE4		;8cdf   ; si: arriba y abajo
	ld hl,08ceah		;8ce1   ; a los lados
L_8CE4:
	ld a,b			;8ce4   ; A = la entrada
	ret			;8ce5   ; vuelve

; ----------------------------------------------------------------------
; DATOS pasos_azar: Los pasos al azar (y, x): abajo (1, 0), arriba (-1, 0),
;   izquierda (0, -1), derecha (0, 1)
;   0x8ce6..0x8cee  (8 bytes)
DATA_pasos_azar:
	defw 00001h,000ffh,0ff00h,00100h	; 8ce6

; ======================================================================
; CODIGO 0x8cee..0x8dd9  (235 bytes)
; ======================================================================


hacia_jugador:		; +0C/+0D = el paso hacia el jugador desde la fila del pie del actor (0x93C2)
	call tamano_del_actor		;8cee   ; el tamano
	ld e,(ix+008h)		;8cf1   ; E = la fila
	ld d,(ix+009h)		;8cf4   ; D = la columna
	ld a,e			;8cf7   ; la fila...
	add a,c			;8cf8   ; ...+ el alto...
	dec a			;8cf9   ; ...- 1: el pie
	ld e,a			;8cfa   ; E
	ld hl,(0c508h)		;8cfb   ; el jugador
	inc l			;8cfe   ; su pie
	ex de,hl			;8cff   ; HL = el actor, DE = el jugador
	call paso_hacia		;8d00   ; el paso hacia el
	ld (ix+00ch),e		;8d03   ; en y
	ld (ix+00dh),d		;8d06   ; en x
	ret			;8d09   ; vuelve
alineado:		; Z si el pie del actor esta en la fila del jugador + 2 o en su columna
	call tamano_del_actor		;8d0a   ; el tamano
	ld hl,(0c508h)		;8d0d   ; el jugador
	ld a,(ix+008h)		;8d10   ; la fila del actor...
	add a,c			;8d13   ; ...+ su alto
	inc l			;8d14   ; la del jugador...
	inc l			;8d15   ; ...+ 2
	cp l			;8d16   ; igual?
	ret z			;8d17   ; si: Z
	ld a,(ix+009h)		;8d18   ; la columna del actor
	cp h			;8d1b   ; contra la del jugador
	ret			;8d1c   ; vuelve
en_terreno:		; Acarreo si el jugador esta dentro del terreno del actor (filas +17-+18, columnas +19-+1A, recortado a su tamano; 0x922A y 0x8EC3)
	call tamano_del_actor		;8d1d   ; el tamano
	ld a,c			;8d20   ; el alto
	push af			;8d21   ; se guarda
	ld l,(ix+017h)		;8d22   ; la primera fila
	ld h,(ix+019h)		;8d25   ; la primera columna
	ld e,(ix+018h)		;8d28   ; la ultima fila
	ld d,(ix+01ah)		;8d2b   ; la ultima columna
	call menos_de		;8d2e   ; el terreno recortado
	push de			;8d31   ; BC = DE
	pop bc			;8d32
	ex de,hl			;8d33   ; intercambia
	pop af			;8d34   ; el alto
	ld h,a			;8d35   ; H
	add a,e			;8d36   ; + E
	ld e,a			;8d37   ; E
	ld a,c			;8d38   ; C...
	sub h			;8d39   ; ...- el alto
	ld c,a			;8d3a   ; C
	ld hl,(0c508h)		;8d3b   ; el jugador
	inc l			;8d3e   ; su pie
	call en_rectangulo		;8d3f   ; dentro?
	ret			;8d42   ; vuelve
no_puede:		; El actor no puede seguir: se da la vuelta (0x8D4C), otra espera al azar (0x8C57) y se pinta
	call da_la_vuelta		;8d43   ; se da la vuelta
	call espera_azar		;8d46   ; espera
	jp tipo_pinta		;8d49   ; se pinta
da_la_vuelta:		; Sin el bit 6 de +2: segun los bits 0-1 de +1D, invierte el paso (1 y 2, o al azar con 0) o lo gira 90 grados al azar (0x8D75)
	ld a,(ix+002h)		;8d4c   ; +2
	bit 6,a		;8d4f   ; bit 6?
	ret nz			;8d51   ; si: nada
	ld a,(ix+01dh)		;8d52   ; +1D...
	and 003h		;8d55   ; ...bits 0-1
	jr z,L_8D5E		;8d57   ; 0: al azar
	cp 003h		;8d59   ; 3?
	ret z			;8d5b   ; no se mueve
	jr L_8D65		;8d5c   ; invierte
L_8D5E:
	call azar		;8d5e   ; al azar
	and 001h		;8d61   ; par o impar
	jr z,L_8D75		;8d63   ; par: gira
L_8D65:
	ld a,l			;8d65   ; el paso en y...
	neg		;8d66   ; ...al reves
	jr z,L_8D6D		;8d68   ; 0: se queda
	ld (ix+00ch),a		;8d6a   ; en y
L_8D6D:
	ld a,h			;8d6d   ; el paso en x...
	neg		;8d6e   ; ...al reves
	ret z			;8d70   ; 0: se queda
	ld (ix+00dh),a		;8d71   ; en x
	ret			;8d74   ; vuelve
L_8D75:
	ld a,l			;8d75   ; el paso en y
	and a			;8d76   ; 0?
	jr nz,L_8D81		;8d77   ; no: iba en y
	ld (ix+00dh),a		;8d79   ; x = 0
	ld de,0000ch		;8d7c   ; ahora en y (+0C)
	jr L_8D88		;8d7f   ; y sigue
L_8D81:
	xor a			;8d81   ; 0
	ld (ix+00ch),a		;8d82   ; y = 0
	ld de,0000dh		;8d85   ; ahora en x (+0D)
L_8D88:
	push ix		;8d88   ; el actor...
	pop hl			;8d8a   ; ...a HL
	add hl,de			;8d8b   ; + el campo
	ld a,(hl)			;8d8c   ; el paso
	and a			;8d8d   ; 0?
	ret nz			;8d8e   ; ya tiene: vuelve
	call azar		;8d8f   ; al azar
	rra			;8d92   ; un bit
	jr c,L_8D97		;8d93   ; 1: -1
	inc (hl)			;8d95   ; 0: +1
	ret			;8d96   ; vuelve
L_8D97:
	dec (hl)			;8d97   ; -1
	ret			;8d98   ; vuelve
actor_postura:		; 0xD6A4 = +0F; sin el bit 5 de +1D, su postura (0x9135)
	ld a,(ix+00fh)		;8d99   ; +0F mira (bits 1-2: hacia donde mira (0 abajo, 2 izquierda, 4 derecha, 6 arriba); bit 0: el paso; es el dibujo que toca)
	ld (0d6a4h),a		;8d9c   ; 0xD6A4 tr_dibujos = A (trabajo: +0F del actor)
	bit 5,(ix+01dh)		;8d9f   ; bit 5 de +1D?
	call z,postura		;8da3   ; sin el: la postura
	ret			;8da6   ; vuelve
actor_destino:		; 0xD6A0 = a donde iria (0x91C3)
	call paso_recto		;8da7   ; a donde iria
	ld (0d6a0h),hl		;8daa   ; 0xD6A0 = el destino
	ret			;8dad   ; vuelve
destino_mapa:		; 0xD6A2 = el destino que deja el mapa (0x92AA); HL = 0xD6A0
	ld hl,(0d6a0h)		;8dae   ; el destino
	call paso_mapa		;8db1   ; el mapa
	ld (0d6a2h),hl		;8db4   ; 0xD6A2 = lo que vale
	ld hl,(0d6a0h)		;8db7   ; HL = el destino
	ret			;8dba   ; vuelve
destino_mapa_2:		; 0xD6A2 = el destino que deja el mapa (0x92A5)
	ld hl,(0d6a0h)		;8dbb   ; el destino
	call paso_libre		;8dbe   ; el mapa
	ld (0d6a2h),hl		;8dc1   ; 0xD6A2 = lo que vale
	ret			;8dc4   ; vuelve
destino_terreno:		; Acarreo si el destino 0xD6A2 no toca el borde de su terreno (0x8DE8); HL = 0xD6A0
	ld hl,(0d6a2h)		;8dc5   ; lo que vale
	call dentro_de_terreno		;8dc8   ; en el terreno?
	ld hl,(0d6a0h)		;8dcb   ; HL = el destino
	ret			;8dce   ; vuelve
destino_pon:		; El actor va al destino 0xD6A2 (+8/+9)
	ld hl,(0d6a2h)		;8dcf   ; el destino
	ld (ix+008h),l		;8dd2   ; la fila
	ld (ix+009h),h		;8dd5   ; la columna
	ret			;8dd8   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_8DD9: 15 bytes de codigo que el trazado no alcanza: bit
;   5,(ix+1D); ret nz; bit 3,(ix+1D); jp z,...
;   0x8dd9..0x8de8  (15 bytes)
DATA_sin_trazar_8DD9:
	defb 0ddh,0cbh,01dh,06eh,0c0h,0ddh,0cbh,01dh,05eh,0cah,035h,091h,0c3h,02bh,091h	; 8dd9  ...n....^.5..+.

; ======================================================================
; CODIGO 0x8de8..0x8fcd  (485 bytes)
; ======================================================================


dentro_de_terreno:		; Acarreo si el sitio HL (con el tamano del actor) no toca ninguno de los cuatro bordes de su terreno (+17 fila de arriba, +18 de abajo, +19 columna izquierda, +1A derecha)
	call tamano_del_actor		;8de8   ; el tamano
	ld a,(ix+017h)		;8deb   ; la fila de arriba del terreno
	cp l			;8dee   ; igual: toca
	jr z,L_8E0D		;8def
	ld a,l			;8df1   ; la fila...
	add a,c			;8df2   ; ...+ el alto...
	dec a			;8df3   ; ...- 1
	ld d,a			;8df4   ; D = la de abajo
	ld a,(ix+018h)		;8df5   ; la de abajo del terreno
	cp d			;8df8   ; igual: toca
	jr z,L_8E0D		;8df9   ; si
	ld a,(ix+019h)		;8dfb   ; la columna izquierda
	cp h			;8dfe   ; igual: toca
	jr z,L_8E0D		;8dff   ; si
	ld a,h			;8e01   ; la columna...
	add a,b			;8e02   ; ...+ el ancho...
	dec a			;8e03   ; ...- 1
	ld e,a			;8e04   ; E = la derecha
	ld a,(ix+01ah)		;8e05   ; la derecha del terreno
	cp e			;8e08   ; igual: toca
	jr z,L_8E0D		;8e09   ; si
	scf			;8e0b   ; dentro: acarreo
	ret			;8e0c   ; vuelve
L_8E0D:
	xor a			;8e0d   ; toca: sin acarreo
	ret			;8e0e   ; vuelve
guion_sala:		; El guion de la sala (0xAE0C) con 0x9ADA
	ld hl,(0ae0ch)		;8e0f   ; el guion
	jp guion_actor		;8e12   ; a 0x9ADA
azar:		; A = un numero al azar: 0xC236 + 1 y, con el registro R (al reves en los impares), se suma a 0xC236
	push hl			;8e15   ; se guarda
	ld hl,0c236h		;8e16   ; la semilla
	inc (hl)			;8e19   ; + 1
	bit 0,(hl)		;8e1a   ; par o impar
	ld a,r		;8e1c   ; el registro R
	jr z,L_8E21		;8e1e   ; par: tal cual
	cpl			;8e20   ; impar: al reves
L_8E21:
	add a,(hl)			;8e21   ; + la semilla
	ld (hl),a			;8e22   ; la nueva semilla
	pop hl			;8e23   ; HL
	ret			;8e24   ; vuelve
aparecen:		; Saca a los actores de la sala (lista 0x9474 de 0xC207, 12 bytes por actor) que tocan: los que aun no salieron (+0 = 0) y estan cerca de la pantalla pero fuera de ella (0x8E83), y los forzados (+0 = 0x80); a cada uno, un hueco (0x8F88) y sus datos (0x8ED9). 0xC267: 2 nada, 1 todos de golpe
	ld hl,0c267h		;8e25   ; 0xC267
	ld a,(hl)			;8e28   ; A
	ld (hl),000h		;8e29   ; a 0
	cp 002h		;8e2b   ; 2?
	ret z			;8e2d   ; si: nada
	cp 001h		;8e2e   ; 1?
	jr z,L_8E3A		;8e30   ; si
	ld a,(0c1b8h)		;8e32   ; A = 0xC1B8 c1b8 (2: al estado 1)
	and a			;8e35   ; 0?
	jr z,L_8E3A		;8e36   ; si
	ld a,001h		;8e38   ; 1
L_8E3A:
	ld (0d688h),a		;8e3a   ; 0xD688 = 0, 1: tambien en la pantalla
	ld a,(0c207h)		;8e3d   ; la sala
	call parte_de_lista		;8e40   ; HL = su lista de actores, C = el primero
	push hl			;8e43   ; la lista...
	pop iy		;8e44   ; ...a IY
	ld hl,0d680h		;8e46   ; 0xD680...
	ld (hl),c			;8e49   ; ...= el numero del primero
L_8E4A:
	ld a,(iy+000h)		;8e4a   ; +0 de la entrada: si ya salio
	cp 0ffh		;8e4d   ; 0xFF: el final
	ret z			;8e4f   ; vuelve
	cp 080h		;8e50   ; 0x80?
	jr z,L_8E72		;8e52   ; forzado
	and a			;8e54   ; 0?
	jr nz,L_8E67		;8e55   ; ya salio
	call cerca_de_la_vista		;8e57   ; cerca?
	jr c,L_8E67		;8e5a   ; no
	call clase		;8e5c   ; su clase
	call hueco		;8e5f   ; un hueco
	jr z,L_8E67		;8e62   ; ninguno
	call sale		;8e64   ; sale
L_8E67:
	ld hl,0d680h		;8e67   ; el numero...
	inc (hl)			;8e6a   ; ...+1
	ld bc,0000ch		;8e6b   ; la siguiente...
	add iy,bc		;8e6e   ; ...+12
	jr L_8E4A		;8e70   ; otra
L_8E72:
	ld (iy+000h),000h		;8e72   ; +0 de la entrada = 0
	call clase		;8e76   ; su clase
	call hueco		;8e79   ; un hueco
	jr z,L_8E67		;8e7c   ; ninguno
	call sale		;8e7e   ; sale
	jr L_8E67		;8e81   ; la siguiente
cerca_de_la_vista:		; Acarreo si la entrada IY (+1 fila, +2 columna) no esta dentro de la sala (0xC332-0xC335) o esta a menos de 5 bloques de la pantalla (y con 0xD688 = 0, si esta en la pantalla): no sale
	ld l,(iy+001h)		;8e83   ; la fila
	ld h,(iy+002h)		;8e86   ; la columna
	ld de,(0c332h)		;8e89   ; la sala: desde
	ld bc,(0c334h)		;8e8d   ; hasta
	inc e			;8e91   ; +1
	inc c			;8e92   ; +1
	ld a,d			;8e93   ; el rectangulo...
	ld d,c			;8e94
	ld c,a			;8e95
	ld a,b			;8e96
	sub d			;8e97   ; ...ancho...
	ld b,a			;8e98
	ld a,c			;8e99
	sub e			;8e9a
	ld c,a			;8e9b   ; ...y alto
	call en_rectangulo		;8e9c   ; dentro?
	ccf			;8e9f   ; al reves
	ret c			;8ea0   ; fuera de la sala: no
	ld de,(0c320h)		;8ea1   ; la vista
	ld b,005h		;8ea5   ; 5 bloques de margen
	call rectangulo_margen		;8ea7   ; restados
	ld bc,0281ch		;8eaa   ; 40 x 28
	call en_rectangulo		;8ead   ; dentro?
	ccf			;8eb0   ; al reves
	ret c			;8eb1   ; lejos: no
	ld a,(0d688h)		;8eb2   ; 0xD688
	and a			;8eb5   ; 0?
	ret nz			;8eb6   ; no: sale
	ld de,(0c320h)		;8eb7   ; la vista
	ld b,001h		;8ebb   ; 1 bloque de margen
	call rectangulo_margen		;8ebd   ; restados
	ld bc,02014h		;8ec0   ; 32 x 20
en_rectangulo:		; Acarreo si HL (H columna, L fila) esta en el rectangulo que empieza en DE con B columnas y C filas
	ld a,h			;8ec3   ; la columna...
	sub d			;8ec4   ; ...menos la del rectangulo
	cp b			;8ec5   ; contra el ancho
	ret nc			;8ec6   ; fuera
	ld a,l			;8ec7   ; la fila...
	sub e			;8ec8   ; ...menos la del rectangulo
	cp c			;8ec9   ; contra el alto
	ret			;8eca   ; vuelve
rectangulo_margen:		; DE - B en las dos partes (un margen de B bloques)
	ld a,e			;8ecb   ; E...
	sub b			;8ecc   ; ...- B
	ld e,a			;8ecd   ; E
	ld a,d			;8ece   ; D...
	sub b			;8ecf   ; ...- B
	ld d,a			;8ed0   ; D
	ret			;8ed1   ; vuelve
sale_sin_numero:		; Sale el actor de la entrada IY con 0xD680 = 0xFF (no es de la lista de la sala)
	ld a,0ffh		;8ed2   ; 0xFF
	ld (0d680h),a		;8ed4   ; 0xD680 = 0xFF
	jr L_8EDC		;8ed7   ; y sale
sale:		; El actor de la entrada IY sale en el hueco IX: +0 de la entrada + 1; su sitio (+1, +2), +1, tipo, +2 y +1D (de su clase, 0x8FFA), su terreno (+4-+7), lo de su tipo (0x8F48), su numero en la lista (+12), sus dibujos y tamano (0x8FE1) y la espera (0x8F3A)
	inc (iy+000h)		;8ed9   ; +0 de la entrada: ya salio
L_8EDC:
	call actor_a_cero		;8edc   ; el hueco a cero
	ld a,(iy+001h)		;8edf   ; +1 de la entrada: la fila
	ld (ix+008h),a		;8ee2   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld (ix+010h),a		;8ee5   ; +10 fila_antes (la fila de antes)
	ld a,(iy+002h)		;8ee8   ; +2: la columna
	ld (ix+009h),a		;8eeb   ; +09 columna (la columna (x) en el mapa, en bloques)
	ld (ix+011h),a		;8eee   ; +11 columna_antes (la columna de antes)
	ld a,(iy+003h)		;8ef1   ; +3
	ld (ix+001h),a		;8ef4   ; a +1
	call clase_tipo		;8ef7   ; de su clase
	ld (ix+000h),a		;8efa   ; el tipo
	ld (ix+002h),b		;8efd   ; +2
	ld (ix+01dh),c		;8f00   ; +1D
	ld a,(iy+004h)		;8f03   ; +4 de la entrada
	ld (ix+017h),a		;8f06   ; +17 terreno_arriba (su terreno: la fila de arriba)
	ld a,(iy+005h)		;8f09   ; +5
	ld (ix+018h),a		;8f0c   ; +18 terreno_abajo (su terreno: la fila de abajo)
	ld a,(iy+006h)		;8f0f   ; +6
	ld (ix+019h),a		;8f12   ; +19 terreno_izq (su terreno: la columna izquierda)
	ld a,(iy+007h)		;8f15   ; +7
	ld (ix+01ah),a		;8f18   ; +1A terreno_der (su terreno: la columna derecha)
	call sale_tipo		;8f1b   ; lo de su tipo
	call en_pantalla		;8f1e   ; en la pantalla
	ld a,(0d680h)		;8f21   ; su numero en la lista
	ld (ix+012h),a		;8f24   ; a +12
	call clase_dibujos		;8f27   ; dibujos y tamano
	ld (ix+015h),c		;8f2a   ; +15 = los bloques de un dibujo
	ld (ix+013h),l		;8f2d   ; +13 dibujos_lo (la lista de sus dibujos (byte bajo))
	ld (ix+014h),h		;8f30   ; +14 dibujos_hi (la lista de sus dibujos (byte alto))
	ld (ix+016h),b		;8f33   ; +16 tamano (nibble bajo: el alto en bloques; alto: el ancho)
	call espera_inicial		;8f36   ; la espera
	ret			;8f39   ; vuelve
espera_inicial:		; Los de tipo 4 y 6 o mas empiezan con +0E = 0xFF (una espera al azar)
	ld a,(ix+000h)		;8f3a   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 004h		;8f3d   ; menos de 4?
	ret c			;8f3f   ; nada
	cp 005h		;8f40   ; 5?
	ret z			;8f42   ; nada
	ld (ix+00eh),0ffh		;8f43   ; 0xFF
	ret			;8f47   ; vuelve
sale_tipo:		; Lo de la entrada IY por el tipo: menos de 5, +8 (si no es 0) a +2 y +9 (si no es 0) a +0, y +0A/+0B a +1B/+1C; de 5 en adelante, +0B (si no es 0) a +2 con tipo 5, +1B = 0xFF y +0A a +1F (el enemigo)
	ld a,(ix+000h)		;8f48   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 005h		;8f4b   ; 5 o mas?
	jr nc,L_8F6B		;8f4d   ; si
	ld a,(iy+008h)		;8f4f   ; +8 de la entrada
	and a			;8f52   ; 0?
	jr z,L_8F61		;8f53   ; si: se queda
	ld (ix+002h),a		;8f55   ; a +2
	ld a,(iy+009h)		;8f58   ; +9 de la entrada
	and a			;8f5b   ; 0?
	jr z,L_8F61		;8f5c   ; si: se queda
	ld (ix+000h),a		;8f5e   ; el tipo
L_8F61:
	ld b,(iy+00ah)		;8f61   ; +0A de la entrada
	ld c,(iy+00bh)		;8f64   ; +0B de la entrada
	ld a,000h		;8f67   ; enemigo 0
	jr L_8F7E		;8f69   ; y sigue
L_8F6B:
	ld a,(iy+00bh)		;8f6b   ; +0B de la entrada
	and a			;8f6e   ; 0?
	jr z,L_8F78		;8f6f   ; si
	ld (ix+002h),a		;8f71   ; a +2
	ld (ix+000h),005h		;8f74   ; tipo 5
L_8F78:
	ld bc,0ff00h		;8f78   ; B = 0xFF, C = 0
	ld a,(iy+00ah)		;8f7b   ; +0A de la entrada: el enemigo
L_8F7E:
	ld (ix+01bh),b		;8f7e   ; +1B
	ld (ix+01ch),c		;8f81   ; +1C
	ld (ix+01fh),a		;8f84   ; el enemigo
	ret			;8f87   ; vuelve
hueco:		; Si quedan huecos (0xC337, uno menos): IX = el primer actor libre (0x8F9B; 0xC6E0 si no hay) y NZ; si no, Z
	ld ix,0c6e0h		;8f88   ; el ultimo
	ld a,(0c337h)		;8f8c   ; los huecos
	and a			;8f8f   ; 0?
	ret z			;8f90   ; ninguno: Z
	ld hl,0c337h		;8f91   ; los huecos...
	dec (hl)			;8f94   ; ...uno menos
	call primer_libre		;8f95   ; el primero libre
	xor a			;8f98   ; 0...
	inc a			;8f99   ; ...+1: NZ
	ret			;8f9a   ; vuelve
primer_libre:		; IX = el primer actor 1-15 sin tipo (o se queda en el ultimo mirado)
	ld ix,0c520h		;8f9b   ; el actor 1
	ld b,00fh		;8f9f   ; 15
L_8FA1:
	ld a,(ix+000h)		;8fa1   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	and a			;8fa4   ; 0?
	ret z			;8fa5   ; libre: vuelve
	ld de,00020h		;8fa6   ; el siguiente...
	add ix,de		;8fa9   ; ...+32
	djnz L_8FA1		;8fab   ; quedan
	ret			;8fad   ; vuelve
clase:		; 0xD681 = la clase del actor de la entrada IY: la entrada +3 (sin el bit 7) de la tabla de la sala (0xAE12) o, con el bit 7, de la del juego (0xA2B4); 6 bytes por clase
	bit 7,(iy+003h)		;8fae   ; el bit 7 de +3 de la entrada?
	ld hl,0a2b4h		;8fb2   ; la del juego
	jr nz,L_8FBA		;8fb5   ; si
	ld hl,(0ae12h)		;8fb7   ; la de la sala
L_8FBA:
	ex de,hl			;8fba   ; DE = la tabla
	ld a,(iy+003h)		;8fbb   ; +3 de la entrada
	and 07fh		;8fbe   ; A = lo que se suma a HL (suma_a_hl)
	ld l,a			;8fc0   ; L
	ld h,000h		;8fc1   ; H = 0
	add hl,hl			;8fc3   ; x 2
	call 009f5h		;8fc4   ; -> motor suma_a_hl_m | + la clase: x 3
	add hl,hl			;8fc7   ; x 6
	add hl,de			;8fc8   ; + la tabla
	ld (0d681h),hl		;8fc9   ; 0xD681 = la clase
	ret			;8fcc   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_8FCD: 20 bytes de codigo que el trazado no alcanza: call
;   0x8FE1, ld a,c, ret; ld hl,(0xC508), ex de,hl, ld e,(ix+..)...
;   0x8fcd..0x8fe1  (20 bytes)
DATA_sin_trazar_8FCD:
	defb 0cdh,0e1h,08fh,079h,0c9h,02ah,008h,0c5h,0ebh,0ddh,06eh,008h,0ddh,066h,009h,0cdh	; 8fcd  ...y.*....n..f..
	defb 0c2h,093h,0ebh,0c9h	; 8fdd

; ======================================================================
; CODIGO 0x8fe1..0x9051  (112 bytes)
; ======================================================================


clase_dibujos:		; De la clase (0xD681): B = su tamano (+0), HL = su lista de dibujos (+1/+2) y C = los bloques de un dibujo (ancho x alto, 0x8FF2)
	ld hl,(0d681h)		;8fe1   ; la clase
	push hl			;8fe4   ; se guarda
	ld a,(hl)			;8fe5   ; el tamano
	call bloques_de_tamano		;8fe6   ; ancho x alto
	ld c,l			;8fe9   ; C = los bloques
	pop hl			;8fea   ; la clase
	ld b,(hl)			;8feb   ; B = el tamano
	inc hl			;8fec   ; +1
	ld e,(hl)			;8fed   ; la lista...
	inc hl			;8fee
	ld d,(hl)			;8fef   ; ...de dibujos
	ex de,hl			;8ff0   ; HL = la lista
	ret			;8ff1   ; vuelve
bloques_de_tamano:		; HL = ancho x alto del tamano A (0x944C)
	call tamano_de		;8ff2   ; B y C
	push bc			;8ff5   ; BC...
	pop hl			;8ff6   ; ...a HL
	jp 00a3ah		;8ff7   ; -> motor multiplica | H x L
clase_tipo:		; De la clase (0xD681): A = el tipo (+3), B = +2 del actor (+4) y C = +1D (+5)
	ld hl,(0d681h)		;8ffa   ; la clase
	inc hl			;8ffd   ; +3
	inc hl			;8ffe
	inc hl			;8fff   ; A = el tipo
	ld a,(hl)			;9000   ; +4
	inc hl			;9001
	ld b,(hl)			;9002   ; B
	inc hl			;9003   ; +5
	ld c,(hl)			;9004   ; C
	ret			;9005   ; vuelve
cerca_8:		; Acarreo si HL esta en la pantalla con 8 bloques de margen (46 x 34)
	ld de,(0c320h)		;9006   ; la vista
	ld b,008h		;900a   ; 8 de margen
	call rectangulo_margen		;900c   ; restados
	ld bc,02e22h		;900f   ; 46 x 34
	call en_rectangulo		;9012   ; dentro?
	ret			;9015   ; vuelve
actor_suelto:		; 0x8036: saca un actor fuera de la lista de la sala con los 7 bytes de HL (0x902A, entrada en 0xD689): clase, un hueco y sale (0x8ED2); NZ si salio
	call entrada_suelta		;9016   ; la entrada
	ld iy,0d689h		;9019   ; IY = la entrada
	call clase		;901d   ; su clase
	call hueco		;9020   ; un hueco
	ret z			;9023   ; ninguno
	call sale_sin_numero		;9024   ; sale
	xor a			;9027   ; 0...
	inc a			;9028   ; ...+1: NZ
	ret			;9029   ; vuelve
entrada_suelta:		; Hace una entrada de 12 bytes en 0xD689: a cero, 3 bytes de HL, el terreno 0xFF 0x80 0xFF 0x80 (todo) y 4 bytes mas de HL
	push hl			;902a   ; se guarda
	ld hl,0d689h		;902b   ; la entrada...
	ld de,0d68ah		;902e   ; DE = HL + 1
	ld bc,0000bh		;9031   ; ...12 bytes...
	ld (hl),000h		;9034   ; ...a 0
	ldir		;9036   ; borrada
	pop hl			;9038   ; lo que se pasa
	ld de,0d68ah		;9039   ; +1
	ld bc,00003h		;903c   ; 3 bytes
	ldir		;903f   ; copiados
	push hl			;9041   ; se guarda
	ld hl,09051h		;9042   ; el terreno...
	ld bc,00004h		;9045   ; ...4 bytes
	ldir		;9048   ; copiado
	pop hl			;904a   ; lo que se pasa
	ld bc,00004h		;904b   ; 4 bytes
	ldir		;904e   ; copiados
	ret			;9050   ; vuelve

; ----------------------------------------------------------------------
; DATOS terreno_todo: El terreno de un actor suelto: filas 0xFF-0x80, columnas
;   0xFF-0x80 (sin limites)
;   0x9051..0x9055  (4 bytes)
DATA_terreno_todo:
	defb 0ffh,080h,0ffh,080h	; 9051

; ======================================================================
; CODIGO 0x9055..0x9084  (47 bytes)
; ======================================================================


lista_vuelve:		; 0x8033: la entrada A de la lista de la sala vuelve a poder salir (+0 = 0)
	call entrada_n		;9055   ; la entrada
	ld (hl),000h		;9058   ; 0
	ret			;905a   ; vuelve
lista_salio:		; 0x8030: la entrada A de la lista de la sala, +0 = 2
	call entrada_n		;905b   ; la entrada
	ld (hl),002h		;905e   ; 2
	ret			;9060   ; vuelve
lista_fuerza:		; 0x805D: la entrada A de la lista de la sala sale en cuanto pueda (+0 = 0x80)
	call entrada_n		;9061   ; la entrada
	ld (hl),080h		;9064   ; 0x80
	ret			;9066   ; vuelve
actores_despues:		; Los actores 1-15: lo de despues de moverse segun su tipo (0x907A)
	ld ix,0c520h		;9067   ; el actor 1
	ld b,00fh		;906b   ; 15
L_906D:
	push bc			;906d   ; se guarda
	call actor_despues		;906e   ; segun su tipo
	ld bc,00020h		;9071   ; el siguiente...
	add ix,bc		;9074   ; ...+32
	pop bc			;9076   ; la cuenta
	djnz L_906D		;9077   ; quedan
	ret			;9079   ; vuelve
actor_despues:		; Segun el tipo (tabla 0x9084; 8 o mas, 0x9094)
	ld a,(ix+000h)		;907a   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 008h		;907d   ; 8 o mas?
	jr nc,$+21		;907f   ; si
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


tipo_despues_nada:		; Tipos 0 y 1: nada
	ret			;9094
lejos_se_va:		; Tipos 4 y 6 (y los de +2 = 0xFF): si el actor esta a mas de 8 bloques de la pantalla, se va (0x90B0)
	ld l,(ix+008h)		;9095   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld h,(ix+009h)		;9098   ; +09 columna (la columna (x) en el mapa, en bloques)
	call cerca_8		;909b   ; cerca?
	call nc,se_va		;909e   ; no: se va
	ret			;90a1   ; vuelve
tipo_despues:		; Tipos 2, 3 y 5: con +2 = 0xFF como 0x9095; con +2 = 0xFE nada; con +2 = 0 se va (0x90B0)
	ld a,(ix+002h)		;90a2   ; +02 estado (bits 0-2: lo que espera; bit 3: ya no choca; bit 6: no se da la vuelta; bit 7: persigue al jugador)
	inc a			;90a5   ; 0xFF?
	jr z,lejos_se_va		;90a6   ; si: lejos se va
	inc a			;90a8   ; 0xFE?
	ret z			;90a9   ; si: nada
	dec a			;90aa   ; otra vez +2...
	dec a			;90ab   ; ...0?
	call z,se_va		;90ac   ; si: se va
	ret			;90af   ; vuelve
se_va:		; El actor IX deja su hueco (tipo 0, 0xC337 + 1) y su entrada de la lista se entera (0x90BF)
	ld b,(ix+000h)		;90b0   ; B = el tipo
	ld (ix+000h),000h		;90b3   ; tipo 0: libre
	call entrada_se_va		;90b7   ; su entrada
	ld hl,0c337h		;90ba   ; los huecos...
	inc (hl)			;90bd   ; ...+1
	ret			;90be   ; vuelve
entrada_se_va:		; La entrada de la lista del actor (0x9459): vuelve a poder salir (+0 = 0) salvo si era 2; los de tipo 4 y 6 dejan alli su sitio (+1/+2) para salir donde se quedaron
	push bc			;90bf   ; se guarda
	call entrada_del_actor		;90c0   ; HL = su entrada
	pop bc			;90c3   ; el tipo
	ret c			;90c4   ; no tiene: vuelve
	ld a,(hl)			;90c5   ; +0 de la entrada
	cp 002h		;90c6   ; 2?
	jr z,L_90CC		;90c8   ; si: se queda
	ld (hl),000h		;90ca   ; 0: puede volver a salir
L_90CC:
	inc hl			;90cc   ; +1
	ld a,b			;90cd   ; el tipo
	cp 007h		;90ce   ; 7?
	ret z			;90d0   ; nada
	cp 004h		;90d1   ; 4?
	jr z,L_90DA		;90d3   ; si: su sitio
	cp 006h		;90d5   ; 6?
	jr z,L_90DA		;90d7   ; si: su sitio
	ret			;90d9   ; vuelve
L_90DA:
	ld a,(ix+008h)		;90da   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld (hl),a			;90dd   ; a +1 de la entrada
	inc hl			;90de   ; +2
	ld a,(ix+009h)		;90df   ; +09 columna (la columna (x) en el mapa, en bloques)
	ld (hl),a			;90e2   ; a +2 de la entrada
	ret			;90e3   ; vuelve
quita_enemigos:		; 0xC1A3 = A mientras se quitan los actores de tipo 4 y 6 o mas (0x90F2); luego vuelve lo que habia
	ld hl,0c1a3h		;90e4   ; 0xC1A3
	ld b,(hl)			;90e7   ; B = lo de antes
	ld (hl),a			;90e8   ; = A
	push bc			;90e9   ; se guardan
	push hl			;90ea
	call quita_actores		;90eb   ; los quita
	pop hl			;90ee   ; 0xC1A3
	pop bc			;90ef   ; lo de antes
	ld (hl),b			;90f0   ; otra vez
	ret			;90f1   ; vuelve
quita_actores:		; Los actores 1-15 (0x9105)
	ld ix,0c520h		;90f2   ; el actor 1
	ld b,00fh		;90f6   ; 15
L_90F8:
	push bc			;90f8   ; se guarda
	call quita_actor		;90f9   ; este
	ld bc,00020h		;90fc   ; el siguiente...
	add ix,bc		;90ff   ; ...+32
	pop bc			;9101   ; la cuenta
	djnz L_90F8		;9102   ; quedan
	ret			;9104   ; vuelve
quita_actor:		; Si el actor es de tipo 4 o 6 en adelante se va (0x90B0); los vacios y los que se van quedan a cero (0x941B)
	ld a,(ix+000h)		;9105   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	and a			;9108   ; 0?
	jr z,L_9114		;9109   ; vacio: a cero
	cp 004h		;910b   ; menos de 4?
	ret c			;910d   ; se queda
	cp 005h		;910e   ; 5?
	ret z			;9110   ; se queda
	call se_va		;9111   ; se va
L_9114:
	call actor_a_cero		;9114   ; a cero
	ret			;9117   ; vuelve
actores_borra:		; Los actores 1-15 a cero (0xC520-0xC6FF) y 15 huecos (0xC337)
	ld hl,0c520h		;9118   ; el actor 1...
	ld de,0c521h		;911b   ; DE = HL + 1
	ld bc,001dfh		;911e   ; ...480 bytes...
	ld (hl),000h		;9121   ; ...a 0
	ldir		;9123   ; borrados
	ld a,00fh		;9125   ; 15
	ld (0c337h),a		;9127   ; 0xC337 = 15 huecos
	ret			;912a   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_912B: 10 bytes de codigo que el trazado no alcanza: ld a,h;
;   or l; ret z; ld a,(ix+0F); and 0xFE; jr...
;   0x912b..0x9135  (10 bytes)
DATA_sin_trazar_912B:
	defb 07ch,0b5h,0c8h,0ddh,07eh,00fh,0e6h,0feh,018h,01eh	; 912b  |...~.....

; ======================================================================
; CODIGO 0x9135..0x9191  (92 bytes)
; ======================================================================


postura:		; Hacia donde mira el actor segun su paso (L en y, H en x): +0F bits 1-2 = 0 abajo, 2 izquierda, 4 derecha, 6 arriba (en diagonal, tabla 0x9191). Si cambia de lado, se gira sin andar (HL = 0); si sigue, el bit 0 de +0F alterna (el paso)
	ld a,l			;9135   ; en y
	and a			;9136   ; 0?
	jr z,L_9149		;9137   ; solo en x
	ld a,h			;9139   ; en x
	and a			;913a   ; 0?
	jr z,L_913F		;913b   ; solo en y
	jr L_9174		;913d   ; en diagonal
L_913F:
	ld a,l			;913f   ; en y
	and a			;9140   ; hacia arriba?
	ld a,006h		;9141   ; 6: arriba
	jp m,L_9153		;9143   ; si
	xor a			;9146   ; 0: abajo
	jr L_9153		;9147   ; y sigue
L_9149:
	ld a,h			;9149   ; en x
	and a			;914a   ; 0?
	ret z			;914b   ; quieto: vuelve
	ld a,002h		;914c   ; 2: izquierda
	jp m,L_9153		;914e   ; si
	ld a,004h		;9151   ; 4: derecha
L_9153:
	ld c,a			;9153   ; C = hacia donde
	ld a,(ix+00fh)		;9154   ; +0F mira (bits 1-2: hacia donde mira (0 abajo, 2 izquierda, 4 derecha, 6 arriba); bit 0: el paso; es el dibujo que toca)
	ld d,a			;9157   ; D = +0F
	and 001h		;9158   ; el bit 0...
	ld b,a			;915a   ; ...B = el paso
	ld a,d			;915b   ; +0F
	and 0feh		;915c   ; hacia donde mira
	cp c			;915e   ; el mismo?
	jr z,L_916A		;915f   ; si: el paso
	ld a,c			;9161   ; el nuevo...
	or b			;9162   ; ...con el paso
	ld (ix+00fh),a		;9163   ; a +0F
	ld hl,00000h		;9166   ; se gira sin andar
	ret			;9169   ; vuelve
L_916A:
	ld c,a			;916a   ; C = hacia donde
	inc b			;916b   ; el paso...
	ld a,b			;916c   ; ...siguiente
	and 001h		;916d   ; 0 o 1
	or c			;916f   ; con la direccion
	ld (ix+00fh),a		;9170   ; a +0F
	ret			;9173   ; vuelve
L_9174:
	rlca			;9174   ; el signo de x...
	and 001h		;9175   ; ...al bit 0
	ld b,a			;9177   ; B
	ld a,l			;9178   ; el signo de y...
	rlca			;9179
	and 001h		;917a   ; ...al bit 0
	add a,a			;917c   ; x 2
	add a,b			;917d   ; + el de x
	ld b,a			;917e   ; B = los dos signos
	ld a,(ix+00fh)		;917f   ; hacia donde miraba...
	and 006h		;9182   ; ...bits 1-2...
	add a,a			;9184   ; ...x 2
	add a,b			;9185   ; A = lo que se suma a HL (suma_a_hl)
	push hl			;9186   ; se guarda
	ld hl,09191h		;9187   ; la tabla
	call 009f5h		;918a   ; -> motor suma_a_hl_m | la entrada
	ld a,(hl)			;918d   ; hacia donde
	pop hl			;918e   ; el paso
	jr L_9153		;918f   ; y sigue

; ----------------------------------------------------------------------
; DATOS postura_diagonal: En diagonal, hacia donde mira por lo que miraba (4
;   entradas de 4: abajo, izquierda, derecha, arriba) y los signos de y y x
;   0x9191..0x91a1  (16 bytes)
DATA_postura_diagonal:
	defb 000h,000h,004h,002h	; 9191
	defb 004h,002h,004h,002h	; 9195
	defb 004h,002h,004h,002h	; 9199
	defb 004h,002h,006h,006h	; 919d

; ======================================================================
; CODIGO 0x91a1..0x93ac  (523 bytes)
; ======================================================================


postura_quieto:		; Los de tipo 4-6 con el bit 5 de +2 que no se han movido (+6 y +7 a 0): el bit 0 de +0F = el bit 0 de B (0xD6A4)
	ld b,a			;91a1   ; B
	ld a,(ix+000h)		;91a2   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 004h		;91a5   ; menos de 4?
	ret c			;91a7   ; nada
	cp 007h		;91a8   ; 7?
	ret z			;91aa   ; nada
	bit 5,(ix+002h)		;91ab   ; bit 5 de +2?
	ret z			;91af   ; sin el: nada
	ld a,(ix+006h)		;91b0   ; lo que se movio...
	or (ix+007h)		;91b3   ; ...en y o en x
	ret nz			;91b6   ; se movio: nada
	ld a,(ix+00fh)		;91b7   ; +0F mira (bits 1-2: hacia donde mira (0 abajo, 2 izquierda, 4 derecha, 6 arriba); bit 0: el paso; es el dibujo que toca)
	srl a		;91ba   ; sin el bit 0...
	rr b		;91bc   ; ...el bit 0 de B...
	rla			;91be   ; ...en su sitio
	ld (ix+00fh),a		;91bf   ; +0F mira (bits 1-2: hacia donde mira (0 abajo, 2 izquierda, 4 derecha, 6 arriba); bit 0: el paso; es el dibujo que toca)
	ret			;91c2   ; vuelve
paso_recto:		; En diagonal (L y H no 0) el paso va en y o en x segun el bit 0 de +4 (los pasos): uno en cada eje
	ld a,l			;91c3   ; en y
	and a			;91c4   ; 0?
	ret z			;91c5   ; recto: vuelve
	ld a,h			;91c6   ; en x
	and a			;91c7   ; 0?
	ret z			;91c8   ; recto: vuelve
	ld a,(ix+004h)		;91c9   ; los pasos
	rra			;91cc   ; impar?
	jr c,L_91D2		;91cd   ; si: en x
	ld h,000h		;91cf   ; en y
	ret			;91d1   ; vuelve
L_91D2:
	ld l,000h		;91d2   ; en x
	ret			;91d4   ; vuelve
sitio_guarda:		; +10/+11 = el sitio de ahora (+8/+9)
	ld a,(ix+008h)		;91d5   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld (ix+010h),a		;91d8   ; +10 fila_antes (la fila de antes)
	ld a,(ix+009h)		;91db   ; +09 columna (la columna (x) en el mapa, en bloques)
	ld (ix+011h),a		;91de   ; +11 columna_antes (la columna de antes)
	ret			;91e1   ; vuelve
lo_movido:		; +6/+7 = lo que se ha movido (el sitio menos el de antes)
	ld a,(ix+008h)		;91e2   ; +08 fila (la fila (y) en el mapa, en bloques)
	sub (ix+010h)		;91e5   ; menos la de antes
	ld (ix+006h),a		;91e8   ; +6 = en y
	ld a,(ix+009h)		;91eb   ; +09 columna (la columna (x) en el mapa, en bloques)
	sub (ix+011h)		;91ee   ; menos la de antes
	ld (ix+007h),a		;91f1   ; +7 = en x
	ret			;91f4   ; vuelve
actores_en_pantalla:		; Los 16 actores con tipo: su sitio en la pantalla (0x920C)
	ld ix,0c500h		;91f5   ; el jugador
	ld b,010h		;91f9   ; 16
L_91FB:
	push bc			;91fb   ; se guarda
	ld a,(ix+000h)		;91fc   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	and a			;91ff   ; 0?
	call nz,en_pantalla		;9200   ; si no: en la pantalla
	ld bc,00020h		;9203   ; el siguiente...
	add ix,bc		;9206   ; ...+32
	pop bc			;9208   ; la cuenta
	djnz L_91FB		;9209   ; quedan
	ret			;920b   ; vuelve
en_pantalla:		; +0A/+0B del actor = su sitio menos la vista
	push hl			;920c   ; se guardan
	push de			;920d
	ld hl,(0c320h)		;920e   ; la vista
	ld e,(ix+008h)		;9211   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld d,(ix+009h)		;9214   ; +09 columna (la columna (x) en el mapa, en bloques)
	call menos_hl		;9217   ; menos la vista
	ld (ix+00ah),l		;921a   ; +0A
	ld (ix+00bh),h		;921d   ; +0B
	pop de			;9220   ; se recuperan
	pop hl			;9221
	ret			;9222   ; vuelve
menos_hl:		; HL = DE - HL (en cada byte)
	ld a,e			;9223   ; E...
	sub l			;9224   ; ...- L
	ld l,a			;9225   ; L
	ld a,d			;9226   ; D...
	sub h			;9227   ; ...- H
	ld h,a			;9228   ; H
	ret			;9229   ; vuelve
menos_de:		; DE = DE - HL (en cada byte)
	ld a,e			;922a   ; E...
	sub l			;922b   ; ...- L
	ld e,a			;922c   ; E
	ld a,d			;922d   ; D...
	sub h			;922e   ; ...- H
	ld d,a			;922f   ; D
	ret			;9230   ; vuelve
vista_sigue_actor:		; La vista se mueve una fila (0x923F) y una columna (0x9272) si el sitio HL del actor pasa de los margenes de 0xC1D2 (filas) y 0xC1D3 (columnas), sin salir de la sala
	ld a,h			;9231   ; la columna
	push af			;9232   ; se guarda
	ld a,l			;9233   ; A = la fila
	ld hl,(0c320h)		;9234   ; la vista
	call vista_filas		;9237   ; las filas
	pop af			;923a   ; la columna
	call vista_columnas		;923b   ; las columnas
	ret			;923e   ; vuelve
vista_filas:		; Si la fila del actor en la pantalla (+0A + A) llega a 18 - margen (0xC1D2), la vista baja una fila (sin pasar de 0xC333 - 17); si queda por encima del margen, sube (sin pasar de 0xC332)
	push af			;923f   ; se guarda
	ld a,(0c1d2h)		;9240   ; el margen de filas
	ld b,a			;9243   ; B
	sub 052h		;9244   ; 0x52...
	neg		;9246   ; ...- el margen: D
	ld d,a			;9248
	ld a,b			;9249   ; el margen...
	add a,040h		;924a   ; ...+ 0x40: E
	ld e,a			;924c
	pop af			;924d   ; lo que se mueve
	add a,(ix+00ah)		;924e   ; + la fila en la pantalla
	add a,040h		;9251   ; + 0x40 (para comparar sin signo)
	cp d			;9253   ; abajo del margen?
	jr nc,L_925A		;9254   ; si: baja
	cp e			;9256   ; arriba del margen?
	jr c,L_9267		;9257   ; si: sube
	ret			;9259   ; vuelve
L_925A:
	inc l			;925a   ; una fila mas
	ld a,(0c333h)		;925b   ; la ultima de la sala...
	sub 011h		;925e   ; ...- 17
	cp l			;9260   ; llego?
	ret z			;9261   ; si: no baja
	ld a,l			;9262   ; la nueva
	ld (0c320h),a		;9263   ; 0xC320 vista_y = A (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ret			;9266   ; vuelve
L_9267:
	dec l			;9267   ; una fila menos
	ld a,(0c332h)		;9268   ; la primera de la sala
	cp l			;926b   ; llego?
	ret z			;926c   ; si: no sube
	ld a,l			;926d   ; la nueva
	ld (0c320h),a		;926e   ; 0xC320 vista_y = A (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	ret			;9271   ; vuelve
vista_columnas:		; Lo mismo con las columnas: si la columna en la pantalla llega a 30 - margen (0xC1D3) o queda por debajo del margen, la vista se mueve una columna
	push af			;9272   ; se guarda
	ld a,(0c1d3h)		;9273   ; el margen de columnas
	ld b,a			;9276   ; B
	sub 05eh		;9277   ; 0x5E...
	neg		;9279   ; ...- el margen: D
	ld d,a			;927b
	ld a,b			;927c   ; el margen...
	add a,040h		;927d   ; ...+ 0x40: E
	ld e,a			;927f
	pop af			;9280   ; lo que se mueve
	add a,(ix+00bh)		;9281   ; + la columna en la pantalla
	add a,040h		;9284   ; + 0x40
	cp d			;9286   ; a la derecha del margen?
	jr nc,L_928D		;9287   ; si
	cp e			;9289   ; a la izquierda?
	jr c,L_929A		;928a   ; si
	ret			;928c   ; vuelve
L_928D:
	inc h			;928d   ; una columna mas
	ld a,(0c335h)		;928e   ; la ultima de la sala...
	sub 01dh		;9291   ; ...- 29
	cp h			;9293   ; llego?
	ret z			;9294   ; si: no se mueve
	ld a,h			;9295   ; la nueva
	ld (0c321h),a		;9296   ; 0xC321 vista_x = A (la columna del mapa a la izquierda de la pantalla (en bloques; se ven 30))
	ret			;9299   ; vuelve
L_929A:
	dec h			;929a   ; una columna menos
	ld a,(0c334h)		;929b   ; la primera de la sala
	cp h			;929e   ; llego?
	ret z			;929f   ; si: no se mueve
	ld a,h			;92a0   ; la nueva
	ld (0c321h),a		;92a1   ; 0xC321 vista_x = A (la columna del mapa a la izquierda de la pantalla (en bloques; se ven 30))
	ret			;92a4   ; vuelve
paso_libre:		; HL = el sitio a donde va (sin mirar el mapa) y acarreo
	call destino		;92a5   ; el sitio
	scf			;92a8   ; acarreo: vale
	ret			;92a9   ; vuelve
paso_mapa:		; HL = a donde puede ir el actor con el paso HL (0x92AF; acarreo si puede) y, si no es un actor que anda solo (tipo 0 o 1), +1E a 0 (0x930E)
	call paso_mira		;92aa   ; mira el mapa
	jr intentos_cero		;92ad   ; y +1E
paso_mira:		; Si el sitio de destino esta en la sala (0x9333) y el mapa le deja (0x9376): acarreo. Si no, y el paso es recto: tras 3 intentos del jugador (0x931C) prueba a deslizarse a un lado (una fila o columna a cada lado, 0x9307) hacia donde hay hueco
	push hl			;92af   ; el paso...
	exx			;92b0   ; ...al HL alterno
	pop hl			;92b1
	exx			;92b2   ; HL = el destino
	call en_sala		;92b3   ; en la sala?
	ret nc			;92b6   ; no: no puede
	call suelo_libre		;92b7   ; deja el mapa?
	ret c			;92ba   ; si: vale
	exx			;92bb   ; el paso...
	push hl			;92bc   ; ...a HL
	exx			;92bd
	pop hl			;92be
	ld a,h			;92bf   ; quieto?
	or l			;92c0
	ret z			;92c1   ; si: vuelve
	ld a,l			;92c2   ; en y
	and a			;92c3   ; 0?
	jr z,L_92C9		;92c4   ; si: recto en x
	ld a,h			;92c6   ; en x
	and a			;92c7   ; 0?
	ret nz			;92c8   ; en diagonal: no
L_92C9:
	pop de			;92c9   ; DE = el destino
	call tres_intentos		;92ca   ; tres intentos?
	ret nc			;92cd   ; aun no
	ld a,h			;92ce   ; en x?
	and a			;92cf   ; 0?
	jr nz,L_92EA		;92d0   ; no: se desliza en y
	inc h			;92d2   ; una columna a la derecha
	call hay_hueco		;92d3   ; hay hueco?
	push af			;92d6   ; se guarda
	ex de,hl			;92d7   ; HL = el destino
	dec h			;92d8   ; una columna...
	dec h			;92d9   ; ...a la izquierda
	call hay_hueco		;92da   ; hay hueco?
	neg		;92dd   ; al reves
	pop bc			;92df   ; B = el de la derecha
	add a,b			;92e0   ; los dos juntos
	and a			;92e1   ; 0?
	ret z			;92e2   ; ninguno o los dos: no
	ld h,a			;92e3   ; H = hacia el lado libre
	ld l,000h		;92e4   ; L = 0
	call prueba_paso		;92e6   ; se desliza
	ret			;92e9   ; vuelve
L_92EA:
	inc l			;92ea   ; una fila abajo
	call hay_hueco		;92eb   ; hay hueco?
	push af			;92ee   ; se guarda
	ex de,hl			;92ef   ; HL = el destino
	dec l			;92f0   ; una fila...
	dec l			;92f1   ; ...arriba
	call hay_hueco		;92f2   ; hay hueco?
	neg		;92f5   ; al reves
	pop bc			;92f7   ; B = el de abajo
	add a,b			;92f8   ; los dos juntos
	and a			;92f9   ; 0?
	ret z			;92fa   ; ninguno o los dos: no
	ld h,000h		;92fb   ; H = 0
	ld l,a			;92fd   ; L = hacia el lado libre
prueba_paso:		; Acarreo si el actor puede ir con el paso HL (en la sala y el mapa le deja); DE = el destino
	push hl			;92fe   ; se guarda
	call en_sala		;92ff   ; en la sala?
	call c,suelo_libre		;9302   ; si: el mapa
	pop de			;9305   ; DE
	ret			;9306   ; vuelve
hay_hueco:		; A = 1 si el actor puede ir con el paso HL, 0 si no
	call prueba_paso		;9307   ; puede?
	ld a,000h		;930a   ; 0
	rla			;930c   ; + el acarreo
	ret			;930d   ; vuelve
intentos_cero:		; Los actores de tipo 0 y 1 (el jugador): +1E = 0
	push af			;930e   ; se guarda
	ld a,(ix+000h)		;930f   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 002h		;9312   ; 2 o mas?
	jr nc,L_931A		;9314   ; si: nada
	ld (ix+01eh),000h		;9316   ; +1E = 0
L_931A:
	pop af			;931a   ; A
	ret			;931b   ; vuelve
tres_intentos:		; Acarreo si el actor no es el jugador o si el jugador lleva 3 intentos de avanzar contra la pared (+1E, que vuelve a 0)
	ld a,(ix+000h)		;931c   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	cp 002h		;931f   ; 2 o mas?
	ccf			;9321   ; al reves
	ret c			;9322   ; si: acarreo
	inc (ix+01eh)		;9323   ; un intento mas
	ld a,(ix+01eh)		;9326   ; los intentos
	cp 003h		;9329   ; 3?
	ccf			;932b   ; al reves
	ret nc			;932c   ; menos: sin acarreo
	ld (ix+01eh),000h		;932d   ; a 0
	scf			;9331   ; acarreo
	ret			;9332   ; vuelve
en_sala:		; HL = el destino del actor con el paso HL (0x9338); acarreo si cabe en la sala sin tocar su borde (0x9346)
	call destino		;9333   ; el destino
	jr cabe_en_sala		;9336   ; en la sala?
destino:		; HL = el paso HL + el sitio del actor; B y C su tamano (0x9449)
	call tamano_del_actor		;9338   ; el tamano
	ld a,l			;933b   ; el paso en y...
	add a,(ix+008h)		;933c   ; ...+ la fila
	ld l,a			;933f   ; L
	ld a,h			;9340   ; el paso en x...
	add a,(ix+009h)		;9341   ; ...+ la columna
	ld h,a			;9344   ; H
	ret			;9345   ; vuelve
cabe_en_sala:		; Acarreo si el actor (HL, tamano B x C) no toca los bordes de la sala (0xC332-0xC335) ni pasa de 127
	ld a,l			;9346   ; la fila...
	add a,c			;9347   ; ...+ el alto...
	dec a			;9348   ; ...- 1
	ld d,a			;9349   ; D = la de abajo
	ld a,(0c332h)		;934a   ; la primera fila
	cp d			;934d   ; toca?
	jr z,L_9374		;934e   ; no cabe
	ld a,(0c333h)		;9350   ; la ultima fila
	cp d			;9353   ; toca?
	jr z,L_9374		;9354   ; no cabe
	ld a,d			;9356   ; la de abajo...
	rla			;9357   ; ...pasa de 127?
	jr c,L_9374		;9358   ; no cabe
	ld a,h			;935a   ; la columna...
	add a,b			;935b   ; ...+ el ancho...
	dec a			;935c   ; ...- 1
	ld e,a			;935d   ; E = la derecha
	ld a,(0c334h)		;935e   ; la primera columna
	cp h			;9361   ; toca?
	jr z,L_9374		;9362   ; no cabe
	ld a,h			;9364   ; la columna...
	rla			;9365   ; ...pasa de 127?
	jr c,L_9374		;9366   ; no cabe
	ld a,(0c335h)		;9368   ; la ultima columna
	cp e			;936b   ; toca?
	jr z,L_9374		;936c   ; no cabe
	ld a,e			;936e   ; la derecha...
	rla			;936f   ; ...pasa de 127?
	jr c,L_9374		;9370   ; no cabe
	scf			;9372   ; cabe: acarreo
	ret			;9373   ; vuelve
L_9374:
	xor a			;9374   ; no cabe
	ret			;9375   ; vuelve
suelo_libre:		; Acarreo si los B bloques de la fila del pie del actor (HL + alto - 1) se pueden pisar (0x938B)
	push hl			;9376   ; se guarda
	ld a,c			;9377   ; el alto...
	dec a			;9378   ; ...- 1...
	add a,l			;9379   ; ...+ la fila
	ld l,a			;937a   ; L = la fila del pie
L_937B:
	push hl			;937b   ; se guarda
	call se_pisa		;937c   ; se pisa?
	jr nc,L_9388		;937f   ; no
	pop hl			;9381   ; el sitio
	inc h			;9382   ; la columna siguiente
	djnz L_937B		;9383   ; quedan
	pop hl			;9385   ; HL
	scf			;9386   ; todos: acarreo
	ret			;9387   ; vuelve
L_9388:
	pop hl			;9388   ; se quitan
	pop hl			;9389
	ret			;938a   ; vuelve
se_pisa:		; Acarreo si el bloque del mapa en HL se pisa: menor que 0xC331 y, si no es 0, que el bloque - 1 sea 0xC368 o mas
	call bloque_mapa		;938b   ; el bloque
	ld hl,0c331h		;938e   ; el primero que no se pisa
	cp (hl)			;9391   ; contra el bloque
	ret nc			;9392   ; mayor o igual: no se pisa
	and a			;9393   ; 0?
	ccf			;9394   ; acarreo
	ret z			;9395   ; 0: se pisa
	dec a			;9396   ; - 1
	ld hl,0c368h		;9397   ; 0xC368
	cp (hl)			;939a   ; contra el bloque
	ccf			;939b   ; al reves
	ret			;939c   ; vuelve
bloque_mapa:		; A = el bloque del mapa en H columna, L fila: 0x4000 + fila x 128 + columna
	ld a,h			;939d   ; A = lo que se suma a HL (suma_a_hl)
	ld h,l			;939e   ; H = la fila
	ld l,000h		;939f   ; L = 0
	srl h		;93a1   ; fila x 128...
	rr l		;93a3   ; en HL
	call 009f5h		;93a5   ; -> motor suma_a_hl_m | + la columna
	set 6,h		;93a8   ; + 0x4000
	ld a,(hl)			;93aa   ; el bloque
	ret			;93ab   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_93AC: 22 bytes que el trazado no alcanza: un trozo de
;   codigo (ld hl,0; cp 5; ret nc; ld hl,0x93B8; jp ...) y una tabla de pasos
;   0xFF/0/1
;   0x93ac..0x93c2  (22 bytes)
DATA_sin_trazar_93AC:
	defb 021h,000h,000h,0feh,005h,0d0h,021h,0b8h,093h,0c3h,010h,00ah,000h,000h,001h,000h	; 93ac  !.....!.........
	defb 000h,0ffh,0ffh,000h,000h,001h	; 93bc

; ======================================================================
; CODIGO 0x93c2..0x93df  (29 bytes)
; ======================================================================


paso_hacia:		; DE = el paso (y, x: -1, 0, 1) para ir de HL hacia DE (por los signos de la resta, tabla 0x93DF)
	call menos_de		;93c2   ; DE = DE - HL
	push de			;93c5   ; se guarda
	call signo_suma		;93c6   ; signo de la suma
	pop de			;93c9   ; DE
	ld l,a			;93ca   ; L
	push hl			;93cb   ; se guarda
	call signo_resta		;93cc   ; signo de la resta
	pop hl			;93cf   ; HL
	ld h,a			;93d0   ; H
	inc h			;93d1   ; de -1..1...
	inc l			;93d2   ; ...a 0..2
	ld a,h			;93d3   ; H...
	add a,a			;93d4   ; ...x 3...
	add a,h			;93d5
	add a,l			;93d6   ; A = la entrada (palabra_de_tabla)
	ld hl,093dfh		;93d7   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;93da   ; -> motor palabra_de_tabla_m
	ex de,hl			;93dd   ; DE = el paso
	ret			;93de   ; vuelve

; ----------------------------------------------------------------------
; DATOS pasos_hacia: Los 9 pasos (y, x) por los signos de la suma y la resta
;   de las diferencias (diagonales de la rejilla)
;   0x93df..0x93f1  (18 bytes)
DATA_pasos_hacia:
	defw 0ff00h,0ff01h,00001h,0ffffh,00000h,00101h,000ffh,001ffh,00100h	; 93df

; ======================================================================
; CODIGO 0x93f1..0x948d  (156 bytes)
; ======================================================================


signo_suma:		; A = el signo (-1, 0, 1) de dy + dx (D y E con su signo)
	call con_signo		;93f1   ; HL y BC con signo
	add hl,bc			;93f4   ; suma
	jr signo		;93f5   ; el signo
signo_resta:		; A = el signo de dy - dx
	call con_signo		;93f7   ; HL y BC con signo
	xor a			;93fa   ; sin acarreo
	sbc hl,bc		;93fb   ; resta
	jr signo		;93fd   ; el signo
con_signo:		; HL = D y BC = E con su signo a 16 bits
	ld h,000h		;93ff   ; H = 0
	ld a,d			;9401   ; D
	rla			;9402   ; negativo?
	jr nc,L_9406		;9403   ; no
	dec h			;9405   ; H = 0xFF
L_9406:
	ld l,a			;9406   ; L = D
	ld b,000h		;9407   ; B = 0
	ld a,e			;9409   ; E
	rla			;940a   ; negativo?
	jr nc,L_940E		;940b   ; no
	dec b			;940d   ; B = 0xFF
L_940E:
	ld c,a			;940e   ; C = E
	ret			;940f   ; vuelve
signo:		; A = 0 si HL es 0, 0xFF si es negativo, 1 si es positivo
	ld a,l			;9410   ; 0?
	or h			;9411
	ret z			;9412   ; si: 0
	ld a,h			;9413   ; el signo...
	rla			;9414   ; ...al acarreo
	ld a,0ffh		;9415   ; -1
	ret c			;9417   ; negativo
	ld a,001h		;9418   ; 1
	ret			;941a   ; vuelve
actor_a_cero:		; Los 32 bytes del actor IX a 0
	push ix		;941b   ; IX...
	pop hl			;941d   ; ...a HL
	ld e,l			;941e   ; DE = HL + 1
	ld d,h			;941f
	inc de			;9420
	ld bc,0001fh		;9421   ; 31 bytes mas
	ld (hl),000h		;9424   ; a 0
	ldir		;9426   ; borrado
	ret			;9428   ; vuelve
actor_con_1:		; 0x8027: IX = el actor 1-15 con tipo cuyo +1 es A; acarreo si no hay
	ld ix,0c520h		;9429   ; el actor 1
	ld de,00020h		;942d   ; 32
	ld b,00fh		;9430   ; 15
	ld c,a			;9432   ; C = lo buscado
L_9433:
	ld a,(ix+000h)		;9433   ; +00 tipo (0 vacio, 1 el jugador; de 5 en adelante dan combate al chocar)
	and a			;9436   ; 0?
	jr z,L_943E		;9437   ; vacio
	ld a,c			;9439   ; lo buscado
	cp (ix+001h)		;943a   ; el +1
	ret z			;943d   ; encontrado: vuelve
L_943E:
	add ix,de		;943e   ; el siguiente
	djnz L_9433		;9440   ; quedan
	scf			;9442   ; no: acarreo
	ret			;9443   ; vuelve
ancho_del_actor:		; B = el ancho del actor (nibble alto de +16)
	ld a,(ix+016h)		;9444   ; +16 tamano (nibble bajo: el alto en bloques; alto: el ancho)
	jr L_9451		;9447   ; el ancho
tamano_del_actor:		; B = el ancho y C = el alto del actor (+16)
	ld a,(ix+016h)		;9449   ; +16 tamano (nibble bajo: el alto en bloques; alto: el ancho)
tamano_de:		; B = el ancho (nibble alto) y C = el alto (nibble bajo) del tamano A
	ld b,a			;944c   ; B
	and 00fh		;944d   ; el alto
	ld c,a			;944f   ; C
	ld a,b			;9450   ; A
L_9451:
	and 0f0h		;9451   ; el ancho...
	rrca			;9453   ; ...al nibble bajo
	rrca			;9454
	rrca			;9455
	rrca			;9456
	ld b,a			;9457   ; B
	ret			;9458   ; vuelve
entrada_del_actor:		; HL = la entrada de la lista de actores de la sala del actor IX (+12); acarreo si no tiene (0xFF)
	ld a,(ix+012h)		;9459   ; +12 en_lista (su entrada en la lista de actores de la sala (0xFF: suelto))
entrada_n:		; HL = la entrada A de la lista de actores de la sala (0xAE02, 12 bytes, los 0xFF separan las partes); acarreo si A es 0xFF
	inc a			;945c   ; 0xFF?
	scf			;945d   ; acarreo
	ret z			;945e   ; si: vuelve
	ld b,a			;945f   ; B = A + 1
	ld hl,(0ae02h)		;9460   ; la lista de la sala
	ld de,0000ch		;9463   ; 12 bytes
	jr L_9469		;9466   ; a contar
L_9468:
	add hl,de			;9468   ; la siguiente
L_9469:
	ld a,(hl)			;9469   ; el primer byte
	inc a			;946a   ; 0xFF?
	jr z,L_9471		;946b   ; un separador: se salta
	djnz L_9468		;946d   ; una menos
	and a			;946f   ; sin acarreo
	ret			;9470   ; vuelve
L_9471:
	inc hl			;9471   ; el separador
	jr L_9469		;9472   ; y sigue
parte_de_lista:		; HL = la parte A de la lista de actores de la sala (A separadores 0xFF) y C = el numero de su primera entrada
	ld hl,(0ae02h)		;9474   ; la lista
	ld c,000h		;9477   ; C = 0
	and a			;9479   ; A = 0?
	ret z			;947a   ; si: la primera
	ld b,a			;947b   ; B = A
	ld de,0000ch		;947c   ; 12 bytes
L_947F:
	call hasta_separador		;947f   ; hasta el separador
	inc hl			;9482   ; se salta
	djnz L_947F		;9483   ; quedan
	ret			;9485   ; vuelve
hasta_separador:		; HL avanza de 12 en 12 hasta un 0xFF; C cuenta las entradas
	ld a,(hl)			;9486   ; el primer byte
	inc a			;9487   ; 0xFF?
	ret z			;9488   ; si: vuelve
	add hl,de			;9489   ; la siguiente
	inc c			;948a   ; una mas
	jr hasta_separador		;948b   ; otra

; ----------------------------------------------------------------------
; DATOS sin_trazar_948D: 6 bytes de codigo que el trazado no alcanza: call
;   0x3350; push hl; pop ix
;   0x948d..0x9493  (6 bytes)
DATA_sin_trazar_948D:
	defb 0cdh,050h,033h,0e5h,0ddh,0e1h	; 948d

; ======================================================================
; CODIGO 0x9493..0x957f  (236 bytes)
; ======================================================================


tipo_8_a_7:		; Un actor de tipo 8 (al volver del combate) pasa a tipo 7: su sitio se guarda en su entrada (0x94DC), +1 = 0xFF, +2 y +1D = 0, baja alto - 2 filas, +0E y +0F a 0, dibujos 0x81E0, 0x22 bloques por dibujo y tamano 4
	call sitio_a_entrada		;9493   ; su sitio en la lista
	ld (ix+000h),007h		;9496   ; tipo 7
	ld a,0ffh		;949a   ; 0xFF
	ld (ix+001h),a		;949c   ; +1 = 0xFF
	xor a			;949f   ; 0
	ld (ix+002h),a		;94a0   ; +2 = 0
	ld (ix+01dh),a		;94a3   ; +1D = 0
	ld l,(ix+008h)		;94a6   ; L = la fila
	ld e,(ix+00ah)		;94a9   ; E = la fila en la pantalla
	ld a,(ix+016h)		;94ac   ; el tamano...
	and 00fh		;94af   ; ...el alto...
	sub 002h		;94b1   ; ...- 2
	ld b,a			;94b3   ; B
	add a,l			;94b4   ; + la fila
	ld l,a			;94b5   ; L
	ld a,b			;94b6   ; B
	add a,e			;94b7   ; + la de la pantalla
	ld e,a			;94b8   ; E
	ld (ix+008h),l		;94b9   ; +08 fila (la fila (y) en el mapa, en bloques)
	ld (ix+00ah),e		;94bc   ; +0A fila_vista (la fila en la pantalla, en bloques)
	ld (ix+010h),l		;94bf   ; +10 fila_antes (la fila de antes)
	xor a			;94c2   ; 0
	ld (ix+00eh),a		;94c3   ; +0E cuenta (lo que espera quieto (16 tras un choque o un combate; 0xFF: una espera al azar))
	ld (ix+00fh),a		;94c6   ; +0F mira (bits 1-2: hacia donde mira (0 abajo, 2 izquierda, 4 derecha, 6 arriba); bit 0: el paso; es el dibujo que toca)
	ld hl,081e0h		;94c9   ; 0x81E0
	ld (ix+013h),l		;94cc   ; sus dibujos
	ld (ix+014h),h		;94cf   ; +14 dibujos_hi (la lista de sus dibujos (byte alto))
	ld hl,02204h		;94d2   ; 0x22 y 4
	ld (ix+015h),l		;94d5   ; bloques por dibujo
	ld (ix+016h),h		;94d8   ; el tamano
	ret			;94db   ; vuelve
sitio_a_entrada:		; Si el actor tiene entrada en la lista de la sala: su fila y columna (+8/+9) a +1/+2 de la entrada
	call entrada_del_actor		;94dc   ; su entrada
	ret c			;94df   ; no tiene: vuelve
	push hl			;94e0   ; se guarda
	ld a,008h		;94e1   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;94e3   ; -> motor suma_a_hl_m | HL = la fila del actor
	pop de			;94e6   ; la entrada
	inc de			;94e7   ; +1
	ld bc,00002h		;94e8   ; 2 bytes
	ldir		;94eb   ; copia
	ret			;94ed   ; vuelve
tramo_de_sala:		; Las filas y columnas de la sala que se ven (0xC322) segun el modo 0xC1A4: con 0, toda la sala (0x957F: 0-0x80); con 1, el tramo de la lista de (0xAE0E) donde esta el jugador (0x9518); con otro, nada. Al acabar, 0xC341 = 0
	ld hl,0c1c5h		;94ee   ; 0xC1C5...
	ld (hl),000h		;94f1   ; ...= 0
	ld hl,tramo_cero		;94f3   ; al acabar...
	push hl			;94f6   ; ...0x9502
	ld a,(0c1a4h)		;94f7   ; el modo
	and a			;94fa   ; 0?
	jr z,L_9507		;94fb   ; toda la sala
	dec a			;94fd   ; 1?
	ret nz			;94fe   ; otro: nada
	pop hl			;94ff   ; sin 0x9502
	jr tramo_sigue		;9500   ; por tramos
tramo_cero:		; 0xC341 = 0
	xor a			;9502   ; 0
	ld (0c341h),a		;9503   ; 0xC341 = 0
	ret			;9506   ; vuelve
L_9507:
	ld hl,0957fh		;9507   ; toda la sala
tramo_pon:		; Los 4 bytes de HL a 0xC322 (filas y columnas que se ven)
	ld de,0c322h		;950a   ; a 0xC322
	jr copia_4		;950d   ; copia
tramo_destino:		; Los 4 bytes de HL a 0xC33D (el tramo hacia el que se va)
	ld de,0c33dh		;950f   ; a 0xC33D
copia_4:		; Copia 4 bytes de HL a DE
	ld bc,00004h		;9512   ; 4 bytes
	ldir		;9515   ; copia
	ret			;9517   ; vuelve
tramo_sigue:		; Por tramos: si ya hay uno (0xC341) y el jugador sigue en el, 0xC322 se acerca a el (0x9592); si no, busca el nuevo (0x955F), lo pone de destino (0xC33D), deja fijos los bordes hacia los que no va (0x95CC) y se acerca
	ld a,(0c341h)		;9518   ; el tramo
	and a			;951b   ; 0?
	jr z,L_9539		;951c   ; ninguno
	call en_tramo		;951e   ; sigue en el?
	jr nc,L_9527		;9521   ; no
	call tramo_acerca		;9523   ; se acerca
	ret			;9526   ; vuelve
L_9527:
	call tramo_busca		;9527   ; el nuevo
	ret nc			;952a   ; ninguno: vuelve
	ld a,c			;952b   ; el numero...
	ld (0c341h),a		;952c   ; ...a 0xC341
	call tramo_destino		;952f   ; destino
	call bordes_fijos		;9532   ; los bordes fijos
	call tramo_acerca		;9535   ; se acerca
	ret			;9538   ; vuelve
L_9539:
	call tramo_busca		;9539   ; en que tramo
	ld a,c			;953c   ; su numero
	jr c,L_9540		;953d   ; encontrado
	xor a			;953f   ; si no, 0
L_9540:
	ld (0c341h),a		;9540   ; 0xC341
	push hl			;9543   ; se guarda
	call tramo_destino		;9544   ; destino
	pop hl			;9547   ; el tramo
	call tramo_pon		;9548   ; y ya
	ret			;954b   ; vuelve
en_tramo:		; Acarreo si el jugador (0xC508) esta en el tramo 0xC341 de la lista de (0xAE0E) (4 bytes: fila desde, hasta, columna desde, hasta)
	ld hl,(0ae0eh)		;954c   ; la lista
	ld a,(0c341h)		;954f   ; el tramo
	dec a			;9552   ; - 1
	add a,a			;9553   ; x 4
	add a,a			;9554   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9555   ; -> motor suma_a_hl_m
	ex de,hl			;9558   ; DE = el tramo
	ld hl,(0c508h)		;9559   ; el jugador
	ex de,hl			;955c   ; HL = el tramo, DE = el jugador
	jr $+38		;955d   ; a 0x9583
tramo_busca:		; Busca el tramo de la lista de (0xAE0E) donde esta el jugador: acarreo, HL = el tramo y C = su numero (desde 1); si no hay, HL = 0x957F (toda la sala)
	ld hl,(0ae0eh)		;955f   ; la lista
	ex de,hl			;9562   ; DE
	ld hl,(0c508h)		;9563   ; el jugador
	ex de,hl			;9566   ; DE = el jugador
	ld c,001h		;9567   ; el 1
L_9569:
	ld a,(hl)			;9569   ; el primer byte
	inc a			;956a   ; 0xFF?
	jr z,L_957A		;956b   ; el final
	push hl			;956d   ; se guarda
	call dentro_tramo		;956e   ; dentro?
	pop hl			;9571   ; el tramo
	ret c			;9572   ; si: vuelve
	inc hl			;9573   ; el siguiente...
	inc hl			;9574
	inc hl			;9575
	inc hl			;9576   ; ...+4
	inc c			;9577   ; uno mas
	jr L_9569		;9578   ; otro
L_957A:
	ld hl,0957fh		;957a   ; toda la sala
	xor a			;957d   ; sin acarreo
	ret			;957e   ; vuelve

; ----------------------------------------------------------------------
; DATOS sala_entera: Filas 0-0x80 y columnas 0-0x80: toda la sala
;   0x957f..0x9583  (4 bytes)
DATA_sala_entera:
	defb 000h,080h,000h,080h	; 957f

; ======================================================================
; CODIGO 0x9583..0x984d  (714 bytes)
; ======================================================================


dentro_tramo:		; Acarreo si E (fila) y D (columna) estan dentro del tramo HL (desde incluido, hasta no)
	ld a,e			;9583   ; la fila
	cp (hl)			;9584   ; contra la de arriba
	ccf			;9585   ; al reves
	ret nc			;9586   ; menor: fuera
	inc hl			;9587   ; la de abajo
	cp (hl)			;9588   ; contra la fila
	ret nc			;9589   ; mayor o igual: fuera
	inc hl			;958a   ; la columna izquierda
	ld a,d			;958b   ; la columna
	cp (hl)			;958c   ; contra la izquierda
	ccf			;958d   ; al reves
	ret nc			;958e   ; menor: fuera
	inc hl			;958f   ; la derecha
	cp (hl)			;9590   ; menor: dentro
	ret			;9591   ; vuelve
tramo_acerca:		; 0xC322-0xC325 se acercan un bloque a 0xC33D-0xC340 (el principio de cada eje sube o baja, el final al reves); si alguno se movio, 0xC1C5 = 1
	ld hl,0c33dh		;9592   ; el destino
	ld de,0c322h		;9595   ; lo que se ve
	ld c,000h		;9598   ; C = 0: nada movido
	call acerca_desde		;959a   ; la fila de arriba
	call acerca_hasta		;959d   ; la de abajo
	call acerca_desde		;95a0   ; la columna izquierda
	call acerca_hasta		;95a3   ; la derecha
	xor a			;95a6   ; 0
	cp c			;95a7   ; movido algo?
	ret z			;95a8   ; no
	inc a			;95a9   ; 1
	ld (0c1c5h),a		;95aa   ; 0xC1C5 = 1
	ret			;95ad   ; vuelve
acerca_desde:		; Un borde de principio hacia el destino: si es mayor, baja uno; si es menor, salta al destino
	ld a,(de)			;95ae   ; el de ahora
	cp (hl)			;95af   ; contra el destino
	call nz,baja_uno		;95b0   ; distinto: se mueve
	inc hl			;95b3   ; el siguiente
	inc de			;95b4
	ret			;95b5   ; vuelve
acerca_hasta:		; Un borde de final hacia el destino: si es menor, sube uno; si es mayor, salta al destino
	ld a,(de)			;95b6   ; el de ahora
	cp (hl)			;95b7   ; contra el destino
	call nz,sube_uno		;95b8   ; distinto: se mueve
	inc hl			;95bb   ; el siguiente
	inc de			;95bc
	ret			;95bd   ; vuelve
baja_uno:		; Menor: al destino; si no, uno menos
	jr c,L_95C9		;95be   ; menor: al destino
	dec a			;95c0   ; uno menos
	jr L_95C6		;95c1   ; y se pone
sube_uno:		; Mayor o igual: al destino; si no, uno mas
	jr nc,L_95C9		;95c3   ; mayor: al destino
	inc a			;95c5   ; uno mas
L_95C6:
	ld (de),a			;95c6   ; se pone
	inc c			;95c7   ; movido
	ret			;95c8   ; vuelve
L_95C9:
	ld a,(hl)			;95c9   ; el destino
	ld (de),a			;95ca   ; de golpe
	ret			;95cb   ; vuelve
bordes_fijos:		; Los bordes del tramo nuevo hacia los que no va el jugador (0x95E3) pasan de golpe a 0xC322
	call hacia_que_borde		;95cc   ; hacia donde va
	ld c,a			;95cf   ; C = los bits
	ld hl,0c33dh		;95d0   ; el destino
	ld de,0c322h		;95d3   ; lo que se ve
	ld b,004h		;95d6   ; 4 bordes
L_95D8:
	rr c		;95d8   ; el bit de este borde
	jr c,L_95DE		;95da   ; hacia el: se deja
	ld a,(hl)			;95dc   ; el destino...
	ld (de),a			;95dd   ; ...de golpe
L_95DE:
	inc hl			;95de   ; el siguiente
	inc de			;95df
	djnz L_95D8		;95e0   ; quedan
	ret			;95e2   ; vuelve
hacia_que_borde:		; A = el bit del borde hacia el que va el jugador (0xC506/0xC507): en y 1 (arriba) o 2 (abajo); en x 4 (izquierda) u 8 (derecha)
	ld hl,(0c506h)		;95e3   ; el paso del jugador
	ld a,l			;95e6   ; en y
	and a			;95e7   ; 0?
	ld a,001h		;95e8   ; 1
	jr nz,L_95EF		;95ea   ; se mueve en y
	ld a,004h		;95ec   ; 4
	dec h			;95ee   ; el signo de x
L_95EF:
	ret m			;95ef   ; hacia arriba o a la izquierda: ese
	add a,a			;95f0   ; si no, el doble
	ret			;95f1   ; vuelve
cambio_mapa_paso:		; Un paso de un cambio del mapa (IX = su estado de 2 bytes, HL = su guion): si HL tiene el bit 7, cuenta (0x9653) y copia al mapa el trozo del cuadro que toca (0x9613); si no, copia un trozo del mapa a otro sitio (0x9635)
	bit 7,h		;95f2   ; bit 7?
	jp z,mapa_a_mapa		;95f4   ; no: copia dentro del mapa
	push bc			;95f7   ; se guardan
	push de			;95f8
	ld a,(hl)			;95f9   ; cuantos cuadros
	call cuadro_cuenta		;95fa   ; toca?
	jr nc,L_9610		;95fd   ; no
L_95FF:
	inc hl			;95ff   ; el guion
	ld b,(hl)			;9600   ; la espera...
	ld (ix+000h),b		;9601   ; ...al primer byte del estado
	inc hl			;9604   ; + 1
	call 009f5h		;9605   ; -> motor suma_a_hl_m | HL = el cuadro
	ld a,(hl)			;9608   ; A = su numero
	pop de			;9609   ; DE
	pop hl			;960a   ; HL
	call cuadro_al_mapa		;960b   ; se copia
	and a			;960e   ; sin acarreo
	ret			;960f   ; vuelve
L_9610:
	pop de			;9610   ; se recuperan
	pop bc			;9611
	ret			;9612   ; vuelve
cuadro_al_mapa:		; Copia al mapa (DE + 0x4000, 128 por fila) el cuadro A de la lista HL (C x B bloques cada uno, tras sus 2 bytes de tamano)
	ld c,(hl)			;9613   ; C = alto
	inc hl			;9614
	ld b,(hl)			;9615   ; B = ancho
	inc hl			;9616
	call cuadro_desde		;9617   ; A = cuadro x ancho x alto
	call 009f5h		;961a   ; -> motor suma_a_hl_m | HL = el cuadro
	jp al_mapa		;961d   ; al mapa
cambio_mapa_uno:		; Como 0x95F2 pero el cuadro sigue mientras no pase del ultimo (0x966D)
	bit 7,h		;9620   ; bit 7?
	jr z,mapa_a_mapa		;9622   ; no: copia dentro del mapa
	push bc			;9624   ; se guardan
	push de			;9625
	call cuadro_avanza		;9626   ; el siguiente
	jr nc,L_9632		;9629   ; no toca
	cp (hl)			;962b   ; pasa del ultimo?
	ccf			;962c   ; al reves
	jr c,L_9632		;962d   ; si: se acaba
	jp L_95FF		;962f   ; se copia
L_9632:
	pop de			;9632   ; se recuperan
	pop bc			;9633
	ret			;9634   ; vuelve
mapa_a_mapa:		; Copia un trozo del mapa (B de ancho, C de alto) de HL a DE (los dos + 0x4000, 128 por fila); acarreo
	push hl			;9635   ; HL...
	push bc			;9636   ; ...y BC...
	pop hl			;9637   ; ...se cambian
	pop bc			;9638
	set 6,h		;9639   ; + 0x4000
	set 6,d		;963b   ; + 0x4000
L_963D:
	push bc			;963d   ; se guardan
	push hl			;963e
	push de			;963f
	ld c,b			;9640   ; el ancho...
	ld b,000h		;9641   ; ...a BC
	ldir		;9643   ; una fila
	pop hl			;9645   ; el destino
	ld bc,00080h		;9646   ; + 128
	add hl,bc			;9649   ; sumado
	ex de,hl			;964a   ; DE = el siguiente
	pop hl			;964b   ; la fuente
	add hl,bc			;964c   ; + 128
	pop bc			;964d   ; ancho y alto
	dec c			;964e   ; una fila menos
	jr nz,L_963D		;964f   ; quedan
	scf			;9651   ; acarreo
	ret			;9652   ; vuelve
cuadro_cuenta:		; Si +0 del estado (la espera) no es 0 ni 0xFF, uno menos y sin acarreo; con 0, el cuadro siguiente (+1 + 1, vuelve a 0 al llegar a B) y acarreo
	ld b,a			;9653   ; B = cuantos cuadros
	ld a,(ix+000h)		;9654   ; la espera
	and a			;9657   ; 0?
	jr z,L_9660		;9658   ; si: el siguiente
	inc a			;965a   ; 0xFF?
	ret z			;965b   ; si: nada
	dec (ix+000h)		;965c   ; una menos
	ret			;965f   ; vuelve
L_9660:
	ld a,(ix+001h)		;9660   ; el cuadro
	inc a			;9663   ; + 1
	cp b			;9664   ; menos que cuantos?
	jr c,L_9668		;9665   ; si
	xor a			;9667   ; si no, el 0
L_9668:
	ld (ix+001h),a		;9668   ; el cuadro
	scf			;966b   ; acarreo
	ret			;966c   ; vuelve
cuadro_avanza:		; Como 0x9653 pero sin dar la vuelta: A = el cuadro siguiente
	ld a,(ix+000h)		;966d   ; la espera
	and a			;9670   ; 0?
	jr z,L_9679		;9671   ; si: el siguiente
	inc a			;9673   ; 0xFF?
	ret z			;9674   ; si: nada
	dec (ix+000h)		;9675   ; una menos
	ret			;9678   ; vuelve
L_9679:
	inc (ix+001h)		;9679   ; el siguiente
	ld a,(ix+001h)		;967c   ; A = el cuadro
	scf			;967f   ; acarreo
	ret			;9680   ; vuelve
cuadro_desde:		; A = A x B x C (el principio del cuadro A de B x C bloques)
	push hl			;9681   ; se guardan
	push de			;9682
	push bc			;9683
	ld l,a			;9684   ; L = el cuadro
	ld h,b			;9685   ; H = el ancho
	call 00a3ah		;9686   ; -> motor multiplica | x
	ld h,c			;9689   ; H = el alto
	call 00a3ah		;968a   ; -> motor multiplica | x
	ld a,l			;968d   ; A
	pop bc			;968e   ; se recuperan
	pop de			;968f
	pop hl			;9690
	ret			;9691   ; vuelve
al_mapa:		; Copia C filas de B bloques de HL al mapa en DE + 0x4000 (128 por fila)
	push hl			;9692   ; se guarda
	ld hl,04000h		;9693   ; 0x4000
	add hl,de			;9696   ; + DE
	ex de,hl			;9697   ; DE = en el mapa
	pop hl			;9698   ; HL
L_9699:
	push bc			;9699   ; se guardan
	push de			;969a
	ld c,b			;969b   ; el ancho...
	ld b,000h		;969c   ; ...a BC
	ldir		;969e   ; una fila
	pop de			;96a0   ; el destino
	ex de,hl			;96a1   ; a HL
	ld bc,00080h		;96a2   ; + 128
	add hl,bc			;96a5   ; sumado
	ex de,hl			;96a6   ; DE
	pop bc			;96a7   ; ancho y alto
	dec c			;96a8   ; una fila menos
	jr nz,L_9699		;96a9   ; quedan
	ret			;96ab   ; vuelve
cambios_mapa:		; Los dos cambios del mapa en curso: 0xC1B9 (estado 0xC339, 0x96B1) y 0xC338 (estado 0xC33B, 0x96CA); cada uno se apaga al acabar
	call cambio_1		;96ac   ; el primero
	jr cambio_2		;96af   ; el segundo
cambio_1:		; El cambio 0xC1B9 (estado en 0xC339): un paso (0x96E3); al acabar, 0xC1B9 = 0 y el estado a 0 / 0xFF
	ld a,(0c1b9h)		;96b1   ; el cambio
	and a			;96b4   ; 0?
	ret z			;96b5   ; ninguno
	ld ix,0c339h		;96b6   ; su estado
	call cambio_paso		;96ba   ; un paso
	ret nc			;96bd   ; sigue
	xor a			;96be   ; 0
	ld (0c1b9h),a		;96bf   ; se apaga
	ld (0c339h),a		;96c2   ; la espera a 0
	dec a			;96c5   ; 0xFF
	ld (0c33ah),a		;96c6   ; el cuadro a 0xFF
	ret			;96c9   ; vuelve
cambio_2:		; El cambio 0xC338 (estado en 0xC33B), igual que 0x96B1
	ld a,(0c338h)		;96ca   ; el cambio
	and a			;96cd   ; 0?
	ret z			;96ce   ; ninguno
	ld ix,0c33bh		;96cf   ; su estado
	call cambio_paso		;96d3   ; un paso
	ret nc			;96d6   ; sigue
	xor a			;96d7   ; 0
	ld (0c338h),a		;96d8   ; se apaga
	ld (0c33bh),a		;96db   ; la espera a 0
	dec a			;96de   ; 0xFF
	ld (0c33ch),a		;96df   ; el cuadro a 0xFF
	ret			;96e2   ; vuelve
cambio_paso:		; El cambio A de la lista de la sala (0x96F1) da un paso (0xA49A, 0x9620)
	push ix		;96e3   ; se guarda
	dec a			;96e5   ; desde 0
	call cambio_entrada		;96e6   ; HL = su entrada
	call cambio_datos		;96e9   ; los datos
	pop ix		;96ec   ; el estado
	jp cambio_mapa_uno		;96ee   ; un paso
cambio_entrada:		; HL = la entrada A de la lista de cambios del mapa de la sala ((0xAE08), 6 bytes)
	ld de,(0ae08h)		;96f1   ; la lista
	ld l,a			;96f5   ; L = A
	ld h,000h		;96f6   ; H = 0
	add hl,hl			;96f8   ; x 2
	call 009f5h		;96f9   ; -> motor suma_a_hl_m | + A: x 3
	add hl,hl			;96fc   ; x 6
	add hl,de			;96fd   ; + la lista
	ret			;96fe   ; vuelve
cambio_bloque:		; El bloque que deja en el sitio HL el cambio A (0: acarreo, ninguno): si el sitio no esta en el cambio (0x971D), acarreo; si esta, A = el bloque de su ultimo cuadro (0x975A, 0x9746)
	and a			;96ff   ; 0?
	scf			;9700   ; acarreo
	ret z			;9701   ; si: vuelve
	push hl			;9702   ; se guarda
	dec a			;9703   ; desde 0
	call cambio_entrada		;9704   ; la entrada
	push hl			;9707   ; la entrada...
	pop ix		;9708   ; ...a IX
	pop hl			;970a   ; el sitio
	call en_cambio		;970b   ; esta en el cambio?
	ret c			;970e   ; no
	push af			;970f   ; el bloque dentro del cuadro
	call ultimo_cuadro		;9710   ; el ultimo cuadro
	call cuadro_n		;9713   ; HL = ese cuadro
	pop af			;9716   ; el bloque
	call 009f5h		;9717   ; -> motor suma_a_hl_m | + el bloque
	ld a,(hl)			;971a   ; A = el bloque
	and a			;971b   ; sin acarreo
	ret			;971c   ; vuelve
en_cambio:		; Si el sitio HL esta en el rectangulo del cambio IX (+0/+1 su esquina, +4 su tamano): sin acarreo y A = el bloque dentro (fila x ancho + columna)
	push hl			;971d   ; se guarda
	call cambio_esquina		;971e   ; la esquina
	ld a,l			;9721   ; se cambian...
	ld l,h			;9722
	ld h,a			;9723   ; ...H y L
	pop de			;9724   ; DE = el sitio
	call resta_de		;9725   ; DE - la esquina
	call dentro_cambio		;9728   ; dentro?
	ret			;972b   ; vuelve
resta_de:		; DE = DE - HL (en cada byte)
	ld a,d			;972c   ; D...
	sub h			;972d   ; ...- H
	ld d,a			;972e   ; D
	ld a,e			;972f   ; E...
	sub l			;9730   ; ...- L
	ld e,a			;9731   ; E
	ret			;9732   ; vuelve
dentro_cambio:		; El tamano del cambio (+4: alto, ancho): si la fila E es menor que el alto, A = E x ancho + D (sin acarreo); si no, acarreo
	push de			;9733   ; se guarda
	call cambio_tamano		;9734   ; el tamano
	ld a,(hl)			;9737   ; el alto
	inc hl			;9738   ; +1
	ld b,(hl)			;9739   ; el ancho
	pop de			;973a   ; DE
	cp e			;973b   ; la fila contra el alto
	ret c			;973c   ; dentro
	ld a,e			;973d   ; la fila
	push de			;973e   ; se guarda
	call 03347h		;973f   ; -> motor L_3347 | x el ancho
	pop de			;9742   ; DE
	add a,d			;9743   ; + la columna
	and a			;9744   ; sin acarreo
	ret			;9745   ; vuelve
cuadro_n:		; HL = el cuadro A del cambio (sus datos +4: alto x ancho por cuadro)
	push af			;9746   ; se guarda
	call cambio_tamano		;9747   ; el tamano
	ld a,(hl)			;974a   ; el alto
	inc hl			;974b   ; +1
	ld b,(hl)			;974c   ; el ancho
	inc hl			;974d   ; los cuadros
	call 03347h		;974e   ; -> motor L_3347 | alto x ancho
	ld b,a			;9751   ; B
	pop af			;9752   ; el cuadro
	call 03347h		;9753   ; -> motor L_3347 | x B
	call 009f5h		;9756   ; -> motor suma_a_hl_m | HL = el cuadro
	ret			;9759   ; vuelve
ultimo_cuadro:		; A = el ultimo cuadro de la lista del cambio (+2)
	call cambio_lista		;975a   ; la lista
	ld a,(hl)			;975d   ; A = lo que se suma a HL (suma_a_hl)
	inc hl			;975e   ; +1
	call 009f5h		;975f   ; -> motor suma_a_hl_m | + cuantos
	ld a,(hl)			;9762   ; el ultimo
	ret			;9763   ; vuelve
cambio_esquina:		; HL = la palabra +0 del cambio IX (la esquina)
	xor a			;9764   ; +0
	jr cambio_palabra		;9765   ; a leer
cambio_lista:		; HL = la palabra +2 del cambio IX
	ld a,002h		;9767   ; +2
	jr cambio_palabra		;9769   ; a leer
cambio_tamano:		; HL = la palabra +4 del cambio IX
	ld a,004h		;976b   ; +4
cambio_palabra:		; HL = la palabra +A del cambio IX
	push ix		;976d   ; IX...
	pop hl			;976f   ; ...a HL
	call 009f5h		;9770   ; -> motor suma_a_hl_m | + A
	ld e,(hl)			;9773   ; la palabra
	inc hl			;9774
	ld d,(hl)			;9775
	ex de,hl			;9776   ; HL
	ret			;9777   ; vuelve
salida_toma:		; Si el jugador esta en una salida (0xC1BB = 1): con el byte 1 de la salida = 0xFF, a otro punto de la misma parte (0xC1B8 = 1, 0x97D4 o 0x97BC con el byte 0); si no, a otra area (0xC1A2 = el byte 1: el inc de 0x978D y el dec de 0x97A2 se anulan; MEDIDO con tools/fotos_zonas.py), a la entrada del byte 0 (0xC1BA, 0xC310), 0xC1B8 = 2 (se carga) y 0xC207 = 0. Con 0xC1BB = 2, 0xC1B8 vuelve a lo que era
	ld hl,0c1b8h		;9778   ; 0xC1B8
	ld b,(hl)			;977b   ; B = lo que era
	ld (hl),000h		;977c   ; a 0
	ld hl,0c1bbh		;977e   ; en una salida?
	ld a,(hl)			;9781
	and a			;9782   ; 0?
	ret z			;9783   ; no: vuelve
	dec a			;9784   ; 1?
	jr nz,L_97B7		;9785   ; 2: como estaba
	inc hl			;9787   ; 0xC1BC
	ld b,(hl)			;9788   ; B = la salida
	inc hl			;9789   ; 0xC1BD
	ld c,(hl)			;978a   ; C = su byte 0: a donde
	inc hl			;978b   ; 0xC1BE
	ld a,(hl)			;978c   ; su byte 1
	inc a			;978d   ; +1: era 0xFF?
	jr nz,L_97A2		;978e   ; no: a otra area
	ld hl,0c1b8h		;9790   ; 0xC1B8...
	ld (hl),001h		;9793   ; ...= 1
	ld hl,(0c1c3h)		;9795   ; la musica de la sala
	inc b			;9798   ; la salida 0xFF?
	jr z,punto_parte		;9799   ; si
	dec b			;979b   ; B
	ld a,c			;979c   ; a donde
	ld (0c310h),a		;979d   ; 0xC310 = a donde
	jr punto_misma		;97a0   ; y sigue
L_97A2:
	dec a			;97a2   ; -1: vuelve a ser el byte 1 (el area)
	ld (0c1a2h),a		;97a3   ; 0xC1A2 = el area
	ld a,c			;97a6   ; a donde
	ld (0c1bah),a		;97a7   ; 0xC1BA = a donde
	ld (0c310h),a		;97aa   ; 0xC310 = a donde
	ld hl,0c1b8h		;97ad   ; 0xC1B8...
	ld (hl),002h		;97b0   ; ...= 2: se carga
	xor a			;97b2   ; 0
	ld (0c207h),a		;97b3   ; 0xC207 = 0
	ret			;97b6   ; vuelve
L_97B7:
	ld hl,0c1b8h		;97b7   ; 0xC1B8...
	ld (hl),b			;97ba   ; ...como estaba
	ret			;97bb   ; vuelve
punto_misma:		; Al punto C de la misma parte: su entrada de salidas (0x98A7); si su parte (+6) es la de ahora (0xC1A3), solo el sitio (0x97E2); si no, la cambia (0x97D9)
	ld a,c			;97bc   ; A = el punto
	call salida_n		;97bd   ; HL = su entrada
	ld bc,00006h		;97c0   ; +6
	add hl,bc			;97c3   ; sumado
	ld a,(hl)			;97c4   ; su parte
	ld de,0c1a3h		;97c5   ; la de ahora
	ex de,hl			;97c8   ; HL = la de ahora
	cp (hl)			;97c9   ; la misma?
	ex de,hl			;97ca   ; HL = la entrada
	jr nz,L_97D9		;97cb   ; no: se cambia
	inc hl			;97cd   ; +7
	jr L_97E2		;97ce   ; y sigue
punto_entrada:		; Al punto C: su entrada (0x98A7) y su musica (0x97D4)
	ld a,c			;97d0   ; A = el punto
	call salida_n		;97d1   ; HL = su entrada
punto_parte:		; La parte de la sala de la entrada HL (+6) a 0xC1A3 y se prepara (0x99B4); luego el jugador en el punto y la vista (0x97E2)
	ld bc,00006h		;97d4   ; +6
	add hl,bc			;97d7   ; sumado
	ld a,(hl)			;97d8   ; su parte
L_97D9:
	ld (0c1a3h),a		;97d9   ; 0xC1A3 = la parte
	inc hl			;97dc   ; +7
	push hl			;97dd   ; se guarda
	call parte_prepara		;97de   ; la prepara
	pop hl			;97e1   ; la entrada
L_97E2:
	ld a,(hl)			;97e2   ; +7
	and 00fh		;97e3   ; nibble bajo
	ld b,a			;97e5   ; B
	ld de,0fffbh		;97e6   ; -5...
	add hl,de			;97e9   ; ...+2 de la entrada
	ld de,0c508h		;97ea   ; el jugador
	call jugador_al_punto		;97ed   ; su sitio
	ld bc,00004h		;97f0   ; +4...
	add hl,bc			;97f3   ; ...+8 de la entrada
	ex de,hl			;97f4   ; DE = la vista de la entrada
	ld a,(de)			;97f5   ; la fila
	ld b,a			;97f6   ; B
	inc b			;97f7   ; 0xFF?
	call z,vista_fila_calcula		;97f8   ; si: se calcula
	ld (0c320h),a		;97fb   ; 0xC320 vista_y = A (la fila del mapa en lo alto de la pantalla (en bloques; se ven 18))
	inc de			;97fe   ; la columna
	ld a,(de)			;97ff
	ld b,a			;9800   ; B
	inc b			;9801   ; 0xFF?
	call z,vista_columna_calcula		;9802   ; si: se calcula
	ld (0c321h),a		;9805   ; 0xC321 vista_x = A (la columna del mapa a la izquierda de la pantalla (en bloques; se ven 30))
	call jugador_pantalla		;9808   ; el jugador en la pantalla
	call sitio_guarda		;980b   ; su sitio de antes
vista_asienta:		; Repite la vista que sigue al jugador (0x9231) hasta que su sitio en la pantalla (0xC50A) no cambia
	ld hl,(0c50ah)		;980e   ; en la pantalla
	push hl			;9811   ; se guarda
	ld hl,00000h		;9812   ; sin paso
	ld ix,0c500h		;9815   ; el jugador
	call vista_sigue_actor		;9819   ; la vista lo sigue
	call jugador_pantalla		;981c   ; en la pantalla
	pop de			;981f   ; el de antes
	ld hl,(0c50ah)		;9820   ; el de ahora
	and a			;9823   ; sin acarreo
	sbc hl,de		;9824   ; igual?
	jr nz,vista_asienta		;9826   ; no: otra vez
	ret			;9828   ; vuelve
jugador_al_punto:		; El jugador (DE = 0xC508) en el punto de la salida (HL): punto + lo que tenia dentro de la salida (0xC1BF/0xC1C0) con el ajuste de la direccion B (tabla 0x984D)
	call ajuste_direccion		;9829   ; BC = el ajuste
	ld a,(0c1bfh)		;982c   ; la fila de dentro...
	sub c			;982f   ; ...- el ajuste
	call L_9837		;9830   ; la fila
	ld a,(0c1c0h)		;9833   ; la columna de dentro...
	sub b			;9836   ; ...- el ajuste
L_9837:
	ex de,hl			;9837   ; DE
	sub (hl)			;9838   ; - lo de antes
	ex de,hl			;9839   ; HL
	neg		;983a   ; al reves
	add a,(hl)			;983c   ; + el punto
	ld (de),a			;983d   ; al jugador
	inc hl			;983e   ; el siguiente
	inc de			;983f
	ret			;9840   ; vuelve
ajuste_direccion:		; BC = el ajuste de la direccion B (tabla 0x984D)
	push hl			;9841   ; se guarda
	ld a,b			;9842   ; A = la entrada (palabra_de_tabla)
	ld hl,0984dh		;9843   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;9846   ; -> motor palabra_de_tabla_m
	push hl			;9849   ; BC...
	pop bc			;984a   ; ...= el ajuste
	pop hl			;984b   ; HL
	ret			;984c   ; vuelve

; ----------------------------------------------------------------------
; DATOS ajustes: El ajuste (fila, columna) de cada direccion de salida: 10
;   palabras
;   0x984d..0x9861  (20 bytes)
DATA_ajustes:
	defw 000ffh,00200h,00001h,0fe00h,000ffh,00001h,000feh,00300h,00002h,0fd00h	; 984d

; ======================================================================
; CODIGO 0x9861..0x9979  (280 bytes)
; ======================================================================


jugador_pantalla:		; El jugador en la pantalla (0x920C)
	ld ix,0c500h		;9861   ; el jugador
	call en_pantalla		;9865
	ret			;9868   ; vuelve
vista_fila_calcula:		; A = la fila de la vista para el jugador (su fila - su fila en la pantalla), entre la de la sala y su ultima - 18 (0x9885)
	ld a,(0c508h)		;9869   ; la fila...
	ld hl,0c50ah		;986c   ; ...menos la de la pantalla
	sub (hl)			;986f
	ld hl,(0c332h)		;9870   ; las filas de la sala
	ld c,012h		;9873   ; 18
	call entre		;9875   ; entre los dos
	ret			;9878   ; vuelve
vista_columna_calcula:		; Lo mismo con las columnas (30)
	ld a,(0c509h)		;9879   ; la columna...
	ld hl,0c50bh		;987c   ; ...menos la de la pantalla
	sub (hl)			;987f
	ld hl,(0c334h)		;9880   ; las columnas de la sala
	ld c,01eh		;9883   ; 30
entre:		; A entre L + 1 y H - C (comparando con 0x40 de mas para el signo)
	push de			;9885   ; se guarda
	call L_988B		;9886   ; entre
	pop de			;9889   ; DE
	ret			;988a   ; vuelve
L_988B:
	inc l			;988b   ; la primera + 1
	ld b,a			;988c   ; B = A
	add a,040h		;988d   ; + 0x40
	push af			;988f   ; se guarda
	ld a,l			;9890   ; la primera
	add a,040h		;9891   ; + 0x40
	ld e,a			;9893   ; E
	ld a,h			;9894   ; la ultima...
	sub c			;9895   ; ...- lo que se ve
	ld h,a			;9896   ; H
	add a,040h		;9897   ; + 0x40
	ld d,a			;9899   ; D
	pop af			;989a   ; A + 0x40
	cp e			;989b   ; menos que la primera?
	jr nc,L_98A0		;989c   ; no
	ld a,l			;989e   ; la primera
	ret			;989f   ; vuelve
L_98A0:
	cp d			;98a0   ; mas que la ultima?
	jr c,L_98A5		;98a1   ; no
	ld a,h			;98a3   ; la ultima
	ret			;98a4   ; vuelve
L_98A5:
	ld a,b			;98a5   ; A
	ret			;98a6   ; vuelve
salida_n:		; HL = la entrada A de la lista de salidas de la sala ((0xAE06), 10 bytes)
	ld l,a			;98a7   ; L = A
	ld h,000h		;98a8   ; H = 0
	add hl,hl			;98aa   ; x 4
	add hl,hl			;98ab
	call 009f5h		;98ac   ; -> motor suma_a_hl_m | + A: x 5
	add hl,hl			;98af   ; x 10
	ld de,(0ae06h)		;98b0   ; la lista
	add hl,de			;98b4   ; sumado
	ret			;98b5   ; vuelve
salida_guion:		; 0x802D: una salida pedida por un guion (HL): sus bytes a 0xC208 (0x98E4), 0xC1BB = 1, 0xC1BC = 0xFF (0 si A no es 0xFF), 0xC1BD = A, 0xC1C3 = 0xC208, 0xC1BE = el byte siguiente y 0xC1BF = el sitio del jugador (fila + 1)
	ld a,(hl)			;98b6   ; A = el primer byte
	inc hl			;98b7   ; siguiente
	call salida_hecha		;98b8   ; la entrada a 0xC208
	push hl			;98bb   ; se guarda
	ld hl,0c1bbh		;98bc   ; 0xC1BB
	ld (hl),001h		;98bf   ; = 1
	inc hl			;98c1   ; 0xC1BC
	ld b,0ffh		;98c2   ; 0xFF
	cp b			;98c4   ; A es 0xFF?
	jr z,L_98C8		;98c5   ; si
	inc b			;98c7   ; 0
L_98C8:
	ld (hl),b			;98c8   ; 0xC1BC
	inc hl			;98c9   ; 0xC1BD
	ld (hl),a			;98ca   ; = A
	inc hl			;98cb   ; 0xC1BE
	pop de			;98cc   ; DE = 0xC208
	ld (0c1c3h),de		;98cd   ; 0xC1C3 = 0xC208
	inc de			;98d1   ; +1
	ld a,(de)			;98d2   ; el byte
	ld (hl),a			;98d3   ; 0xC1BE
	ld hl,0c508h		;98d4   ; el sitio del jugador...
	ld de,0c1bfh		;98d7   ; ...a 0xC1BF
	ld bc,00002h		;98da   ; 2 bytes
	ldir		;98dd   ; copia
	ld hl,0c1bfh		;98df   ; la fila...
	inc (hl)			;98e2   ; ...+ 1
	ret			;98e3   ; vuelve
salida_hecha:		; Hace una entrada de salida en 0xC208 (12 bytes a cero): 3 bytes de HL en 0xC209 y 4 mas en 0xC20E; HL = 0xC208
	push af			;98e4   ; se guardan
	push hl			;98e5
	ld hl,0c208h		;98e6   ; 0xC208...
	ld de,0c209h		;98e9   ; DE = HL + 1
	ld bc,0000bh		;98ec   ; ...12 bytes...
	ld (hl),000h		;98ef   ; ...a 0
	ldir		;98f1   ; borrada
	pop hl			;98f3   ; lo que se pasa
	ld de,0c209h		;98f4   ; a 0xC209
	ld bc,00003h		;98f7   ; 3 bytes
	ldir		;98fa   ; copia
	inc de			;98fc   ; se saltan...
	inc de			;98fd   ; ...dos
	ld bc,00004h		;98fe   ; 4 bytes
	ldir		;9901   ; copia
	ld hl,0c208h		;9903   ; HL = la entrada
	pop af			;9906   ; A
	ret			;9907   ; vuelve
objeto_usa:		; 0x8039: si la bandera de 0xC090 ya esta, 0x311A con 0xC098 y la bandera a 0; si el jugador mira hacia 0xC092 (variable 0x2034) y pulsa lo que pide (0x9962): el sonido 0xC094, 0x313A con 0xC09A, 0x311A con 0xC096, la bandera a 1 y la variable 0x2008 = 0xC092. Al acabar, la bandera 0x177D a 1
	ld de,(0c090h)		;9908   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;990c   ; -> motor lee_variable
	and a			;990f   ; puesta?
	jr z,L_991E		;9910   ; no
	ld a,(0c098h)		;9912   ; 0xC098
	call 0311ah		;9915   ; -> motor L_311A | 0x311A
	xor a			;9918   ; 0
	call bandera_c090		;9919   ; la bandera a 0
	jr L_9953		;991c   ; y acaba
L_991E:
	ld de,02034h		;991e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;9921   ; -> motor lee_variable
	ld b,a			;9924   ; B = hacia donde mira
	ld a,(0c092h)		;9925   ; 0xC092...
	and 07fh		;9928   ; ...sin el bit 7
	cp b			;992a   ; la misma?
	jr nz,L_9953		;992b   ; no: acaba
	call espera_tecla		;992d   ; pulsa lo que toca?
	jr z,L_9953		;9930   ; no: acaba
	ld a,(0c094h)		;9932   ; el sonido
	call 00257h		;9935   ; -> motor L_0257 | se pide
	ld a,(0c09ah)		;9938   ; 0xC09A
	call 0313ah		;993b   ; -> motor L_313A | 0x313A
	ld a,(0c096h)		;993e   ; 0xC096
	call 0311ah		;9941   ; -> motor L_311A | 0x311A
	ld a,001h		;9944   ; 1
	call bandera_c090		;9946   ; la bandera a 1
	ld de,02008h		;9949   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(0c092h)		;994c   ; A = el valor (pon_variable)
	call 018e1h		;994f   ; -> motor pon_variable
	ret			;9952   ; vuelve
L_9953:
	ld a,001h		;9953   ; A = el valor (pon_variable)
	ld de,0177dh		;9955   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;9958   ; -> motor pon_variable | la bandera 0x177D a 1
bandera_c090:		; La bandera de 0xC090 = A
	ld de,(0c090h)		;995b   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;995f   ; -> motor pon_variable | se pone
espera_tecla:		; Espera a que se pulse algo y da Z si no es lo que pide la direccion A (tabla 0x9979: 0x0F cualquiera, 2 abajo, 1 arriba, 8 derecha, 4 izquierda)
	ld hl,09979h		;9962   ; la tabla
	call 009f5h		;9965   ; -> motor suma_a_hl_m | la entrada
	ld b,(hl)			;9968   ; B = lo que vale
L_9969:
	push bc			;9969   ; se guarda
	call 005bdh		;996a   ; -> motor espera_cuadro_m | un cuadro
	call 00b81h		;996d   ; -> motor lee_mandos_m | los mandos
	pop bc			;9970   ; B
	ld a,(0c01bh)		;9971   ; lo pulsado
	and a			;9974   ; nada?
	jr z,L_9969		;9975   ; espera
	and b			;9977   ; lo que vale
	ret			;9978   ; vuelve

; ----------------------------------------------------------------------
; DATOS teclas_mira: Lo que vale pulsar por hacia donde se mira: 0x0F, 2, 1,
;   8, 4
;   0x9979..0x997e  (5 bytes)
DATA_teclas_mira:
	defb 00fh,002h,001h,008h,004h	; 9979

; ======================================================================
; CODIGO 0x997e..0x9a85  (263 bytes)
; ======================================================================


salida_cicla:		; 0x8060: pide pasar a la salida siguiente (A impar) o a la anterior (A par) de la de ahora (0xC310), dando la vuelta entre las B salidas de la sala (0x99A4): 0xC315 = la nueva + 1 y 0xC316 = 0xFF
	push af			;997e   ; se guarda
	call salidas_cuenta		;997f   ; B = cuantas salidas
	pop af			;9982   ; A
	inc b			;9983   ; B...
	dec b			;9984   ; ...0?
	ret z			;9985   ; ninguna
	rra			;9986   ; impar?
	ld hl,0c310h		;9987   ; la de ahora
	ld a,(hl)			;998a   ; A
	jr c,L_9995		;998b   ; si: la siguiente
	dec a			;998d   ; la anterior
	cp b			;998e   ; dentro?
	jr c,L_9993		;998f   ; si
	ld a,b			;9991   ; la ultima...
	dec a			;9992   ; ...B - 1
L_9993:
	jr L_999A		;9993   ; y se pone
L_9995:
	inc a			;9995   ; la siguiente
	cp b			;9996   ; dentro?
	jr c,L_999A		;9997   ; si
	xor a			;9999   ; la primera
L_999A:
	ld (hl),a			;999a   ; 0xC310 = la nueva
	inc a			;999b   ; + 1
	ld hl,0c315h		;999c   ; la salida pedida
	ld (hl),a			;999f   ; = la nueva + 1
	inc hl			;99a0   ; +1
	ld (hl),0ffh		;99a1   ; 0xFF
	ret			;99a3   ; vuelve
salidas_cuenta:		; B = cuantas salidas tiene la sala (lista de (0xAE06) hasta 0xFF, 10 bytes cada una)
	ld hl,(0ae06h)		;99a4   ; la lista
	ld b,000h		;99a7   ; B = 0
L_99A9:
	ld a,(hl)			;99a9   ; el primer byte
	cp 0ffh		;99aa   ; 0xFF?
	ret z			;99ac   ; el final
	inc b			;99ad   ; una mas
	ld de,0000ah		;99ae   ; 10 bytes
	add hl,de			;99b1   ; la siguiente
	jr L_99A9		;99b2   ; otra
parte_prepara:		; Prepara la parte 0xC1A3 de la sala (lista de (0xAE00), 5 bytes: el modo y los limites): su modo (0x99E0, tabla 0xAE18 de 5 bytes), los limites a 0xC332 (0x9A31), quita los enemigos de la parte de antes (0x90E4 con 0xC1C7), 0xC1C7/0xC1C6 = la parte y el area de ahora, 0x9A9D y las tablas de bloques a 0xFF
	ld hl,(0ae00h)		;99b4   ; la lista
	ld a,(0c1a3h)		;99b7   ; la parte
	call entrada_5		;99ba   ; su entrada
	ld a,(hl)			;99bd   ; el primer byte
	inc hl			;99be   ; siguiente
	push hl			;99bf   ; se guarda
	call parte_modo		;99c0   ; su modo
	pop hl			;99c3   ; HL
	call parte_limites		;99c4   ; 0x9A31
	ld a,(0c1c7h)		;99c7   ; la parte de antes
	call quita_enemigos		;99ca   ; se quitan sus enemigos
	ld a,(0c1a3h)		;99cd   ; la de ahora
	ld (0c1c7h),a		;99d0   ; 0xC1C7 = la parte
	ld a,(0c1a2h)		;99d3   ; el area
	ld (0c1c6h),a		;99d6   ; 0xC1C6 = el area
	call parte_cambio		;99d9   ; 0x9A9D
	call 032d2h		;99dc   ; -> motor bloques_borra | las tablas de bloques
	ret			;99df   ; vuelve
parte_modo:		; La entrada A de la lista 0xAE18: bit 7 = 0xC1A4 (por tramos), bits 0-4 (0x9AA8), bits 5-6 (0x9A3A); luego 0xC330 (el primer bloque que tapa), 0xC331 (el primero que no se pisa), 0xC368, los bits 6-7 del siguiente (0x9A55) y sus bits 0-5 a 0xC1C9
	ld hl,0ae18h		;99e0   ; la lista
	call entrada_5		;99e3   ; la entrada
	ld a,(hl)			;99e6   ; el byte
	ld b,a			;99e7   ; B
	rlca			;99e8   ; el bit 7...
	and 001h		;99e9   ; ...al 0
	ld (0c1a4h),a		;99eb   ; 0xC1A4 = por tramos
	xor a			;99ee   ; 0
	ld (0c341h),a		;99ef   ; 0xC341 = 0
	ld a,b			;99f2   ; B
	and 01fh		;99f3   ; bits 0-4
	call parte_c327		;99f5   ; 0x9AA8
	ld a,b			;99f8   ; B
	rlca			;99f9   ; los bits 5-6...
	rlca			;99fa
	rlca			;99fb
	and 003h		;99fc   ; ...a 0-1
	call parte_c1ca		;99fe   ; 0x9A3A
	inc hl			;9a01   ; siguiente
	ld a,(hl)			;9a02   ; el byte
	ld (0c330h),a		;9a03   ; 0xC330 = el primer bloque que tapa
	inc hl			;9a06   ; siguiente
	ld a,(hl)			;9a07   ; el byte
	ld (0c331h),a		;9a08   ; 0xC331 = el primero que no se pisa
	inc hl			;9a0b   ; siguiente
	ld a,(hl)			;9a0c   ; el byte
	ld (0c368h),a		;9a0d   ; 0xC368
	inc hl			;9a10   ; siguiente
	ld a,(hl)			;9a11   ; el byte
	rlca			;9a12   ; los bits 6-7...
	rlca			;9a13
	and 003h		;9a14   ; ...a 0-1
	call parte_paleta		;9a16   ; 0x9A55
	ld a,(hl)			;9a19   ; el byte
	and 03fh		;9a1a   ; bits 0-5
	ld (0c1c9h),a		;9a1c   ; 0xC1C9
	ld hl,00000h		;9a1f   ; 0
	ld (0c1d4h),hl		;9a22   ; 0xC1D4 = 0: el jugador no va solo
	ld hl,0c0c0h		;9a25   ; 0xC0C0
	ld (0c1f5h),hl		;9a28   ; 0xC1F5 = 0xC0C0
	ld a,0feh		;9a2b   ; 0xFE
	ld (0c1f7h),a		;9a2d   ; 0xC1F7 = 0xFE
	ret			;9a30   ; vuelve
parte_limites:		; Los 4 bytes de HL (filas y columnas de la sala) a 0xC332
	ld de,0c332h		;9a31   ; a 0xC332
	ld bc,00004h		;9a34   ; 4 bytes
	ldir		;9a37   ; copia
	ret			;9a39   ; vuelve
parte_c1ca:		; 0xC1CA = A; si no es 0, los 4 bytes de la entrada A - 1 de la tabla 0xA466 a 0xC1CB
	ld (0c1cah),a		;9a3a   ; 0xC1CA = A
	and a			;9a3d   ; 0?
	ret z			;9a3e   ; nada mas
	push hl			;9a3f   ; se guardan
	push bc			;9a40
	dec a			;9a41   ; desde 0
	add a,a			;9a42   ; x 4
	add a,a			;9a43   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,0a466h		;9a44   ; la tabla
	call 009f5h		;9a47   ; -> motor suma_a_hl_m | la entrada
	ld de,0c1cbh		;9a4a   ; a 0xC1CB
	ld bc,00004h		;9a4d   ; 4 bytes
	ldir		;9a50   ; copia
	pop bc			;9a52   ; se recuperan
	pop hl			;9a53
	ret			;9a54   ; vuelve
parte_paleta:		; La paleta de la parte (A, 0-3): 11 colores fijos (0x9A85) a la copia 0xC343, 8 de la lista de la sala ((0xAE16) + A x 8) y 2 fijos (0x9A9B); si 0xC219 es 0, 0xC363 = 1 (se pone)
	push hl			;9a55   ; se guarda
	call 00a33h		;9a56   ; -> motor por_8 | A x 8
	ld de,(0ae16h)		;9a59   ; la lista de la sala
	add hl,de			;9a5d   ; sumado
	push hl			;9a5e   ; se guarda
	ld hl,09a85h		;9a5f   ; los fijos...
	ld de,0c343h		;9a62   ; ...a la copia de la paleta
	ld bc,00016h		;9a65   ; 22 bytes
	ldir		;9a68   ; copia
	pop hl			;9a6a   ; los de la sala
	ld bc,00008h		;9a6b   ; 8 bytes
	ldir		;9a6e   ; copia
	ld hl,09a9bh		;9a70   ; los dos ultimos
	ld bc,00002h		;9a73   ; 2 bytes
	ldir		;9a76   ; copia
	ld a,(0c219h)		;9a78   ; 0xC219
	and a			;9a7b   ; 0?
	jr nz,L_9A83		;9a7c   ; no: nada
	ld a,001h		;9a7e   ; 1
	ld (0c363h),a		;9a80   ; 0xC363 = 1: se pone
L_9A83:
	pop hl			;9a83   ; HL
	ret			;9a84   ; vuelve

; ----------------------------------------------------------------------
; DATOS paleta_fija: Los colores fijos de la paleta de la sala: 11 palabras
;   (0RRR0BBB 00000GGG) y las 2 ultimas
;   0x9a85..0x9a9d  (24 bytes)
DATA_paleta_fija:
	defw 00000h,00777h,00004h,00607h,00070h,00770h,00333h,00574h	; 9a85
	defw 00555h,00360h,00140h,00000h	; 9a95

; ======================================================================
; CODIGO 0x9a9d..0x9b96  (249 bytes)
; ======================================================================


parte_cambio:		; Si 0xC328 esta puesto, a 0 y 0xA418
	ld hl,0c328h		;9a9d   ; 0xC328
	ld a,(hl)			;9aa0
	and a			;9aa1   ; 0?
	ret z			;9aa2   ; no
	ld (hl),000h		;9aa3   ; a 0
	jp carga_parte		;9aa5   ; 0xA418
parte_c327:		; Si A no es 0xC327, 0xC327 = A y 0xC328 = 1
	push hl			;9aa8   ; se guardan
	push bc			;9aa9
	ld hl,0c327h		;9aaa   ; 0xC327
	cp (hl)			;9aad   ; el mismo?
	jr z,L_9AB6		;9aae   ; si
	ld (hl),a			;9ab0   ; 0xC327 = A
	ld a,001h		;9ab1   ; 1
	ld (0c328h),a		;9ab3   ; 0xC328 = 1
L_9AB6:
	pop bc			;9ab6   ; se recuperan
	pop hl			;9ab7
	ret			;9ab8   ; vuelve
entrada_5:		; HL = HL + A x 5
	push de			;9ab9   ; se guarda
	ex de,hl			;9aba   ; DE = la lista
	ld l,a			;9abb   ; L = A
	ld h,000h		;9abc   ; H = 0
	add hl,hl			;9abe   ; x 4
	add hl,hl			;9abf
	call 009f5h		;9ac0   ; -> motor suma_a_hl_m | + A: x 5...
	add hl,de			;9ac3   ; + la lista
	pop de			;9ac4   ; DE
	ret			;9ac5   ; vuelve
guion_llama:		; 0x801E: salta a la rutina A de la tabla de la sala ((0xAE0C) +0) o, con el bit 7, de la del juego (0xA28E)
	ld hl,(0ae0ch)		;9ac6   ; los guiones de la sala
	ld e,(hl)			;9ac9   ; su primera palabra...
	inc hl			;9aca
	ld d,(hl)			;9acb   ; ...la tabla de rutinas
	ex de,hl			;9acc   ; HL = la tabla
	bit 7,a		;9acd   ; bit 7?
	jr z,L_9AD4		;9acf   ; no
	ld hl,0a28eh		;9ad1   ; la del juego
L_9AD4:
	and 07fh		;9ad4   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;9ad6   ; -> motor palabra_de_tabla_m | HL = la rutina
	jp (hl)			;9ad9   ; salta
guion_actor:		; HL = el paso del actor IX por su guion (+2: el guion; bit 7, de la tabla del juego 0xA2A8; si no, de la sala HL): mientras espera (+0E), quieto; con repeticiones (+5), el mismo paso; si no, la orden siguiente (0x9B3A): 0-4 andar (B veces, C de espera), 5-0x0F ordenes (0x9BA0), 0xF0 o mas, otro tipo o el final (0x9C0E)
	ld a,(ix+002h)		;9ada   ; el guion
	cp 0feh		;9add   ; 0xFE o 0xFF?
	jr nc,L_9AF3		;9adf   ; quieto
	rla			;9ae1   ; bit 7?
	jr nc,L_9AE7		;9ae2   ; no: la tabla de la sala
	ld hl,0a2a8h		;9ae4   ; la del juego
L_9AE7:
	ld a,(ix+00eh)		;9ae7   ; la espera
	and a			;9aea   ; 0?
	jr z,L_9AF7		;9aeb   ; anda
	inc a			;9aed   ; 0xFF?
	jr z,L_9AF7		;9aee   ; anda
	dec (ix+00eh)		;9af0   ; una menos
L_9AF3:
	ld hl,00000h		;9af3   ; quieto
	ret			;9af6   ; vuelve
L_9AF7:
	ld a,(ix+005h)		;9af7   ; repeticiones
	and a			;9afa   ; 0?
	jr z,L_9B07		;9afb   ; la orden siguiente
	call orden_lee		;9afd   ; el mismo paso
	dec (ix+005h)		;9b00   ; una menos
	ld (ix+00eh),c		;9b03   ; la espera
	ret			;9b06   ; vuelve
L_9B07:
	push hl			;9b07   ; la tabla
	call orden_siguiente		;9b08   ; la orden siguiente
	call orden_lee		;9b0b   ; el paso y sus datos
	pop de			;9b0e   ; DE = la tabla
	cp 005h		;9b0f   ; 5 o mas?
	jr nc,L_9B1D		;9b11   ; si: no es andar
	call postura_primera		;9b13   ; la postura
	ld (ix+005h),b		;9b16   ; repeticiones
	ld (ix+00eh),c		;9b19   ; la espera
	ret			;9b1c   ; vuelve
L_9B1D:
	cp 0f0h		;9b1d   ; 0xF0 o mas?
	jp nc,orden_final		;9b1f   ; si: el final
	ex de,hl			;9b22   ; HL = la tabla
	call orden_hace		;9b23   ; la orden
	call postura_primera		;9b26   ; la postura
	jr L_9B07		;9b29   ; otra
postura_primera:		; En la primera orden (+3 = 1) y sin postura fija (bit 5 de +1D): +0F = 0 (mira abajo)
	ld a,(ix+003h)		;9b2b   ; la orden
	dec a			;9b2e   ; 1?
	ret nz			;9b2f   ; no: vuelve
	bit 5,(ix+01dh)		;9b30   ; postura fija?
	ret nz			;9b34   ; si: vuelve
	ld (ix+00fh),000h		;9b35   ; mira abajo
	ret			;9b39   ; vuelve
orden_siguiente:		; +3 = la orden siguiente del guion (+2) en la tabla HL: una orden de 2 bytes, o de 1 si su byte es 0x80 o mas
	push hl			;9b3a   ; se guarda
	ld a,(ix+002h)		;9b3b   ; el guion
	and 07fh		;9b3e   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;9b40   ; -> motor palabra_de_tabla_m | HL = el guion
	inc hl			;9b43   ; se salta la espera
	ld a,(ix+003h)		;9b44   ; la orden
	inc (ix+003h)		;9b47   ; + 1
	and a			;9b4a   ; 0?
	jr z,L_9B59		;9b4b   ; la primera: ya esta
	dec a			;9b4d   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9b4e   ; -> motor suma_a_hl_m | HL = la orden
	ld a,(hl)			;9b51   ; su byte
	cp 080h		;9b52   ; 0x80 o mas?
	jr nc,L_9B59		;9b54   ; si: un byte
	inc (ix+003h)		;9b56   ; dos bytes
L_9B59:
	pop hl			;9b59   ; HL
	ret			;9b5a   ; vuelve
orden_de:		; HL = la orden +3 - 1 del guion +2 (tabla HL); A = la espera del guion (su primer byte)
	ld a,(ix+002h)		;9b5b   ; el guion
	and 07fh		;9b5e   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;9b60   ; -> motor palabra_de_tabla_m | HL = el guion
	ld a,(hl)			;9b63   ; la espera
	inc hl			;9b64   ; siguiente
	push af			;9b65   ; se guarda
	ld a,(ix+003h)		;9b66   ; la orden
	dec a			;9b69   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9b6a   ; -> motor suma_a_hl_m | HL = la orden
	pop af			;9b6d   ; A = la espera
	ret			;9b6e   ; vuelve
orden_lee:		; La orden: C = la espera, A = el codigo, B = el argumento (0x80-0x84: el codigo - 0x80, sin argumento); con un codigo de andar (0-4) HL = el paso (tabla 0x9B96); si no, HL = 0
	call orden_de		;9b6f   ; la orden
	ld c,a			;9b72   ; C = la espera
	ld a,(hl)			;9b73   ; el codigo
	inc hl			;9b74   ; siguiente
	ld b,(hl)			;9b75   ; B = el argumento
	inc hl			;9b76   ; siguiente
	cp 0f0h		;9b77   ; 0xF0 o mas?
	jr nc,L_9B87		;9b79   ; si: quieto
	cp 080h		;9b7b   ; 0x80 o mas?
	jr c,L_9B83		;9b7d   ; no
	sub 080h		;9b7f   ; sin el bit 7
	ld b,000h		;9b81   ; sin argumento
L_9B83:
	cp 005h		;9b83   ; andar?
	jr c,L_9B8B		;9b85   ; si
L_9B87:
	ld hl,00000h		;9b87   ; quieto
	ret			;9b8a   ; vuelve
L_9B8B:
	push bc			;9b8b   ; se guardan
	push af			;9b8c
	ld hl,09b96h		;9b8d   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;9b90   ; -> motor palabra_de_tabla_m | HL = el paso
	pop af			;9b93   ; se recuperan
	pop bc			;9b94
	ret			;9b95   ; vuelve

; ----------------------------------------------------------------------
; DATOS pasos_guion: Los pasos del guion (y, x): 0 quieto, 1 abajo, 2
;   izquierda, 3 derecha, 4 arriba
;   0x9b96..0x9ba0  (10 bytes)
DATA_pasos_guion:
	defw 00000h,00001h,0ff00h,00100h,000ffh	; 9b96

; ======================================================================
; CODIGO 0x9ba0..0x9bae  (14 bytes)
; ======================================================================


orden_hace:		; Las ordenes 5-0x0F del guion (0x9BA6), guardando HL
	push hl			;9ba0   ; se guarda
	call orden_salta		;9ba1   ; la orden
	pop hl			;9ba4   ; HL
	ret			;9ba5   ; vuelve
orden_salta:		; Salta a la orden A - 5 (tabla 0x9BAE)
	sub 005h		;9ba6   ; - 5
	cp 00bh		;9ba8   ; 0x0B o mas?
	ret nc			;9baa   ; no es orden
	call 009ffh		;9bab   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS saltos_9BAE: Tabla de saltos (11 destinos de codigo), tras el call de
;   0x9BAB
;   0x9bae..0x9bc4  (22 bytes)
DATA_saltos_9BAE:
	defw 09bc4h,09bc9h,09bceh,09bd3h,09bd8h,09bdch,09be1h,09be7h	; 9bae
	defw 09bebh,09bf1h,09bf8h	; 9bbe  -> orden_0D orden_0E orden_0F

; ======================================================================
; CODIGO 0x9bc4..0x9deb  (551 bytes)
; ======================================================================


orden_5:		; Se ve (bit 6 de +1D a 0)
	res 6,(ix+01dh)		;9bc4   ; +1D banderas (bits 0-1: 0 anda a los cuatro lados, 1 arriba y abajo, 2 a los lados, 3 quieto; bit 4: no se empuja; bit 5: postura fija; bit 6: no se ve; bit 7: la mitad de los dibujos)
	ret			;9bc8   ; vuelve
orden_6:		; No se ve (bit 6 de +1D)
	set 6,(ix+01dh)		;9bc9   ; +1D banderas (bits 0-1: 0 anda a los cuatro lados, 1 arriba y abajo, 2 a los lados, 3 quieto; bit 4: no se empuja; bit 5: postura fija; bit 6: no se ve; bit 7: la mitad de los dibujos)
	ret			;9bcd   ; vuelve
orden_7:		; Postura fija (bit 5 de +1D)
	set 5,(ix+01dh)		;9bce   ; +1D banderas (bits 0-1: 0 anda a los cuatro lados, 1 arriba y abajo, 2 a los lados, 3 quieto; bit 4: no se empuja; bit 5: postura fija; bit 6: no se ve; bit 7: la mitad de los dibujos)
	ret			;9bd2   ; vuelve
orden_8:		; Postura libre (bit 5 de +1D a 0)
	res 5,(ix+01dh)		;9bd3   ; +1D banderas (bits 0-1: 0 anda a los cuatro lados, 1 arriba y abajo, 2 a los lados, 3 quieto; bit 4: no se empuja; bit 5: postura fija; bit 6: no se ve; bit 7: la mitad de los dibujos)
	ret			;9bd7   ; vuelve
orden_9:		; Salta a la orden B del guion (+3 = B)
	ld (ix+003h),b		;9bd8   ; +3 = B
	ret			;9bdb   ; vuelve
orden_0A:		; 0xC311 = B
	ld a,b			;9bdc   ; B
	ld (0c311h),a		;9bdd   ; 0xC311
	ret			;9be0   ; vuelve
orden_0B:		; 0xC312 = B + 1
	ld a,b			;9be1   ; B
	inc a			;9be2   ; + 1
	ld (0c312h),a		;9be3   ; 0xC312
	ret			;9be6   ; vuelve
orden_0C:		; El sonido B
	ld a,b			;9be7   ; B
	jp 00257h		;9be8   ; -> motor L_0257 | se pide
orden_0D:		; El jugador quieto (+2 = 0xFE)
	ld a,0feh		;9beb   ; 0xFE
	ld (0c502h),a		;9bed   ; +2 del jugador
orden_vuelve:		; Vuelve
	ret			;9bf0   ; vuelve
orden_0E:		; El jugador libre (+2 = 0)
	ld a,000h		;9bf1   ; 0
	ld (0c502h),a		;9bf3   ; +2 del jugador
	jr orden_vuelve		;9bf6   ; vuelve
orden_0F:		; Los dibujos del actor (+13/+14) + B (con su signo)
	ld e,b			;9bf8   ; E = B
	bit 7,e		;9bf9   ; negativo?
	ld d,000h		;9bfb   ; D = 0
	jr z,L_9C00		;9bfd   ; no
	dec d			;9bff   ; D = 0xFF
L_9C00:
	ld l,(ix+013h)		;9c00   ; +13 dibujos_lo (la lista de sus dibujos (byte bajo))
	ld h,(ix+014h)		;9c03   ; +14 dibujos_hi (la lista de sus dibujos (byte alto))
	add hl,de			;9c06   ; + B
	ld (ix+013h),l		;9c07   ; +13 dibujos_lo (la lista de sus dibujos (byte bajo))
	ld (ix+014h),h		;9c0a   ; +14 dibujos_hi (la lista de sus dibujos (byte alto))
	ret			;9c0d   ; vuelve
orden_final:		; 0xF0-0xFC: el actor pasa a tipo codigo - 0xF0 con el guion B (+2 = B); 0xFD-0xFF: +2 = 0xFE, 0xFF o 0; y empieza de nuevo (+3, +0E y +5 a 0)
	cp 0fdh		;9c0e   ; 0xFD o mas?
	jr nc,L_9C19		;9c10   ; si
	sub 0f0h		;9c12   ; - 0xF0
	ld (ix+000h),a		;9c14   ; el tipo nuevo
	ld a,b			;9c17   ; el guion...
	dec a			;9c18   ; ...- 1
L_9C19:
	inc a			;9c19   ; + 1
	ld (ix+002h),a		;9c1a   ; +2
	ld hl,00000h		;9c1d   ; 0
	ld (ix+003h),h		;9c20   ; +3 = 0
	ld (ix+00eh),h		;9c23   ; +0E = 0
	ld (ix+005h),h		;9c26   ; +5 = 0
	ret			;9c29   ; vuelve
cuadro_sala:		; 0x8021: pone (A no 0) o quita (A = 0) el cuadro A de la sala (lista de (0xAE10)): 0xC206 = A. Al ponerlo, si no habia otro: 0xC0C4 = 0, sus piezas (0x9C6B) y lo abre (0x9D2E) o lo copia (0x9D0E) segun su bit 7. Al quitarlo, lo cierra (0x9D24) o lo copia de la otra pagina (0x9D1B) segun su bit 6
	ld hl,0c206h		;9c2a   ; el cuadro de ahora
	ld b,(hl)			;9c2d   ; B = el de antes
	ld (hl),a			;9c2e   ; 0xC206 = A
	and a			;9c2f   ; quitar?
	jr z,L_9C4C		;9c30   ; si
	dec b			;9c32   ; habia...
	inc b			;9c33   ; ...otro?
	ret nz			;9c34   ; si: nada
	ld hl,0c0c4h		;9c35   ; 0xC0C4...
	ld (hl),000h		;9c38   ; ...= 0
	call cuadro_de		;9c3a   ; IX = sus piezas, A = sus bits
	push af			;9c3d   ; se guarda
	call cuadro_piezas		;9c3e   ; se pintan
	exx			;9c41   ; los alternos
	pop bc			;9c42   ; los bits
	rl b		;9c43   ; bit 7 al acarreo
	exx			;9c45   ; los normales
	jp nc,pieza_copia		;9c46   ; sin el: se copia
	jp cuadro_abre		;9c49   ; con el: se abre
L_9C4C:
	ld a,b			;9c4c   ; el de antes
	and a			;9c4d   ; 0?
	ret z			;9c4e   ; ninguno: nada
	call cuadro_de		;9c4f   ; IX = sus piezas, A = sus bits
	push af			;9c52   ; se guarda
	call pieza_primera		;9c53   ; la primera pieza
	exx			;9c56   ; los alternos
	pop bc			;9c57   ; los bits
	rl b		;9c58   ; bit 7...
	rl b		;9c5a   ; ...bit 6 al acarreo
	exx			;9c5c   ; los normales
	jp nc,cuadro_quita		;9c5d   ; sin el: se copia
	jp cuadro_cierra		;9c60   ; con el: se cierra
pieza_primera:		; HL = el destino, DE = el origen, BC = el tamano y A = la pagina de la primera pieza (0x9CD0 sin desplazamiento)
	ld hl,00000h		;9c63   ; sin desplazamiento
	call pieza		;9c66   ; la pieza
	ex de,hl			;9c69   ; HL = el origen
	ret			;9c6a   ; vuelve
cuadro_piezas:		; Con 2 o mas piezas (bits 0-5): la pantalla (0x9C87), las piezas de la 2a en adelante a la pagina 3 en 0x8050 (0x9C8D) y la primera (0x9C63) con destino 0x8050 en la pagina 3; con menos, solo la pantalla y la primera
	and 03fh		;9c6b   ; cuantas piezas
	cp 002h		;9c6d   ; menos de 2?
	jr c,L_9C82		;9c6f   ; si
	push af			;9c71   ; se guarda
	call cuadro_pantalla		;9c72   ; la pantalla
	pop bc			;9c75   ; B = cuantas
	call piezas_resto		;9c76   ; las demas
	call pieza_primera		;9c79   ; la primera
	ld de,08050h		;9c7c   ; a 0x8050...
	ld a,003h		;9c7f   ; ...de la pagina 3
	ret			;9c81   ; vuelve
L_9C82:
	call cuadro_pantalla		;9c82   ; la pantalla
	jr pieza_primera		;9c85   ; la primera
cuadro_pantalla:		; 0x32AA y las tablas de bloques a 0xFF
	call 032aah		;9c87   ; -> motor L_32AA | 0x32AA
	jp 032d2h		;9c8a   ; -> motor bloques_borra | los bloques
piezas_resto:		; Las piezas que van detras de la primera (IX + 4... de 7 en 7) a la pagina 3 con desplazamiento 0x8050
	push ix		;9c8d   ; se guarda
	inc ix		;9c8f   ; la siguiente pieza
	inc ix		;9c91
	inc ix		;9c93
	inc ix		;9c95
	ld hl,08050h		;9c97   ; desplazamiento 0x8050
	ld c,003h		;9c9a   ; pagina 3
	call piezas_pinta		;9c9c   ; las piezas
	pop ix		;9c9f   ; IX
	ret			;9ca1   ; vuelve
cuadro_otra:		; 0x8024: si hay cuadro (0xC206), pinta sus A + 1 primeras piezas en la pagina que se ve
	ld b,a			;9ca2   ; B = A...
	inc b			;9ca3   ; ...+ 1
	ld a,(0c206h)		;9ca4   ; el cuadro
	and a			;9ca7   ; 0?
	ret z			;9ca8   ; ninguno
	call cuadro_de_b		;9ca9   ; sus piezas
	ld b,a			;9cac   ; B = cuantas
	ld a,(0c028h)		;9cad   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld c,a			;9cb0   ; C = la pagina
	ex de,hl			;9cb1   ; HL = el desplazamiento
piezas_pinta:		; Pinta B piezas desde IX (7 bytes cada una: destino, tamano, origen y pagina) con el desplazamiento HL a la pagina C (HMMM)
	xor a			;9cb2   ; 0
	cp b			;9cb3   ; ninguna?
	ret z			;9cb4   ; vuelve
L_9CB5:
	push bc			;9cb5   ; se guardan
	push hl			;9cb6
	push bc			;9cb7
	call pieza		;9cb8   ; la pieza
	exx			;9cbb   ; los alternos
	pop bc			;9cbc   ; B y C
	ld b,a			;9cbd   ; BC = ancho x alto (copia_hmmm)
	ld a,c			;9cbe   ; la de destino...
	add a,a			;9cbf   ; ...x 4...
	add a,a			;9cc0
	or b			;9cc1   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	exx			;9cc2   ; los normales
	call 00f0ch		;9cc3   ; -> motor copia_hmmm_nucleo | se copia
	ld bc,00007h		;9cc6   ; la siguiente...
	add ix,bc		;9cc9   ; ...+7
	pop hl			;9ccb   ; se recuperan
	pop bc			;9ccc
	djnz L_9CB5		;9ccd   ; quedan
	ret			;9ccf   ; vuelve
pieza:		; La pieza IX: DE = su destino (+0/+1) + HL, BC = su tamano (+2/+3), HL = su origen (+4/+5), A = su pagina (+6)
	ld e,(ix+000h)		;9cd0   ; el destino x
	ld d,(ix+001h)		;9cd3   ; y
	add hl,de			;9cd6   ; + el desplazamiento
	ex de,hl			;9cd7   ; DE
	ld c,(ix+002h)		;9cd8   ; el ancho
	ld b,(ix+003h)		;9cdb   ; el alto
	ld l,(ix+004h)		;9cde   ; el origen x
	ld h,(ix+005h)		;9ce1   ; y
	ld a,(ix+006h)		;9ce4   ; la pagina
	ret			;9ce7   ; vuelve
cuadro_de:		; IX = las piezas del cuadro A (lista de (0xAE10)) y A = sus bits (bit 7 abre, bit 6 cierra, 0-5 cuantas); B = 0
	ld b,000h		;9ce8   ; B = 0
cuadro_de_b:		; IX = la pieza B del cuadro A y A = los bits del cuadro
	push bc			;9cea   ; se guarda
	dec a			;9ceb   ; A = la entrada (palabra_de_tabla)
	ld hl,(0ae10h)		;9cec   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;9cef   ; -> motor palabra_de_tabla_m | HL = el cuadro
	pop af			;9cf2   ; A = B
	push hl			;9cf3   ; se guarda
	push af			;9cf4   ; B
	xor a			;9cf5   ; la entrada 0...
	call palabra_y_byte		;9cf6   ; ...los bits
	ld e,(hl)			;9cf9   ; E
	inc hl			;9cfa
	ld d,(hl)			;9cfb   ; D
	pop af			;9cfc   ; B
	pop hl			;9cfd   ; el cuadro
	call palabra_y_byte		;9cfe   ; la entrada B
	push hl			;9d01   ; la pieza...
	pop ix		;9d02   ; ...a IX
	ret			;9d04   ; vuelve
palabra_y_byte:		; HL = la palabra A de la tabla HL; A = su primer byte y HL + 1
	call 00a10h		;9d05   ; -> motor palabra_de_tabla_m | la palabra
	ld a,(hl)			;9d08   ; el byte
	inc hl			;9d09   ; siguiente
	ret			;9d0a   ; vuelve
cuadro_abre:		; Se abre la ventana del cuadro (0x9D2E)
	jp ventana_abre_cuadro		;9d0b   ; a abrir
pieza_copia:		; Copia la pieza (HL origen, DE destino) de la pagina A a la que se ve (HMMM)
	ex de,hl			;9d0e   ; HL = el destino...
	push hl			;9d0f   ; ...se guarda
	ld l,a			;9d10   ; HL = desde (x, y) (copia_hmmm)
	ld a,(0c028h)		;9d11   ; la que se ve...
	add a,a			;9d14   ; ...x 4
	add a,a			;9d15
	or l			;9d16   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	pop hl			;9d17   ; HL
	jp 00f0ch		;9d18   ; -> motor copia_hmmm_nucleo | se copia
cuadro_quita:		; Copia el sitio del cuadro desde la otra pagina (sin el)
	ld a,(0c028h)		;9d1b   ; la otra pagina
	xor 001h		;9d1e   ; de origen
	push hl			;9d20   ; el sitio...
	pop de			;9d21   ; ...es el origen
	jr pieza_copia		;9d22   ; se copia
cuadro_cierra:		; Se cierra la ventana del cuadro (0x9D34) desde la otra pagina
	push hl			;9d24   ; el sitio...
	pop de			;9d25   ; ...es el origen
	ld a,(0c028h)		;9d26   ; la otra pagina
	xor 001h		;9d29
	jp ventana_cierra_cuadro		;9d2b   ; se cierra
ventana_abre_cuadro:		; La ventana que se abre (0x28EE) con los datos de 0x9D3A
	call ventana_datos		;9d2e   ; los datos
	jp 028eeh		;9d31   ; -> motor ventana_abre_c | se abre
ventana_cierra_cuadro:		; La ventana que se cierra (0x2907) con los datos de 0x9D3A
	call ventana_datos		;9d34   ; los datos
	jp 02907h		;9d37   ; -> motor ventana_cierra_c | se cierra
ventana_datos:		; Los datos de la ventana: HL origen, DE destino; alternos H = pagina de origen, L = la que se ve, C = 3; A = 2
	ex de,hl			;9d3a   ; DE
	exx			;9d3b   ; los alternos
	ld h,a			;9d3c   ; H = de origen
	ld a,(0c028h)		;9d3d   ; la que se ve
	ld l,a			;9d40   ; L
	ld c,003h		;9d41   ; C = 3
	exx			;9d43   ; los normales
	ld a,002h		;9d44   ; A = 2
	ret			;9d46   ; vuelve
menu_jugador:		; 0x800C (estado 7: espacio sin enemigos): ventana con dos opciones (0x9DCA, 0x9DB1); arriba o abajo cambia (0xC1B7, sonido 0x64), el disparo elige (sonido 0x65): el inventario (0x9EC9) o el estado (0x9E08); GRAPH cierra (0x9D93)
	call menu_pantalla		;9d47   ; la pantalla
	call menu_pinta		;9d4a   ; el menu
	call menu_abre		;9d4d   ; se abre
L_9D50:
	call 00b81h		;9d50   ; -> motor lee_mandos_m | los mandos
	ld a,(0c01ah)		;9d53   ; lo recien pulsado
	bit 5,a		;9d56   ; GRAPH?
	jr nz,menu_cierra		;9d58   ; cierra
	bit 4,a		;9d5a   ; el disparo?
	jr nz,L_9D7E		;9d5c   ; elige
	and 003h		;9d5e   ; arriba o abajo?
	jr z,L_9D79		;9d60   ; no
	ld a,(0c028h)		;9d62   ; la pagina
	ld b,a			;9d65   ; B
	ld hl,0c1b7h		;9d66   ; la opcion
	ld a,(hl)			;9d69   ; A
	ld c,a			;9d6a   ; C = la de antes
	xor 001h		;9d6b   ; la otra
	ld (hl),a			;9d6d   ; se guarda
	ld hl,09e00h		;9d6e   ; el cursor
	call 026c2h		;9d71   ; -> motor L_26C2 | se mueve
	ld a,064h		;9d74   ; el sonido 0x64
	call 00257h		;9d76   ; -> motor L_0257 | se pide
L_9D79:
	call 005bdh		;9d79   ; -> motor espera_cuadro_m | un cuadro
	jr L_9D50		;9d7c   ; otra vuelta
L_9D7E:
	ld a,065h		;9d7e   ; el sonido 0x65
	call 00257h		;9d80   ; -> motor L_0257 | se pide
	ld a,(0c1b7h)		;9d83   ; la opcion
	or a			;9d86   ; 0?
	push af			;9d87   ; se guarda
	call z,inventario		;9d88   ; 0: el inventario
	pop af			;9d8b   ; A
	call nz,estado_ver		;9d8c   ; 1: el estado
	call 032d2h		;9d8f   ; -> motor bloques_borra | los bloques
	ret			;9d92   ; vuelve
menu_cierra:		; Cierra la ventana del menu (0x2907): 0x60 x 0x20 en (0x40, 0x50), de la otra pagina
	ld hl,05040h		;9d93   ; el sitio
	ld de,05040h		;9d96   ; el mismo
	ld bc,06020h		;9d99   ; 96 x 32
	exx			;9d9c   ; los alternos
	ld a,(0c028h)		;9d9d   ; la pagina
	ld l,a			;9da0   ; L = la que se ve
	xor 001h		;9da1   ; la otra
	ld h,a			;9da3   ; H
	ld c,003h		;9da4   ; C = 3
	exx			;9da6   ; los normales
	ld a,004h		;9da7   ; A = 4
	call 02907h		;9da9   ; -> motor ventana_cierra_c | se cierra
	ret			;9dac   ; vuelve
menu_pantalla:		; 0x32AA
	call 032aah		;9dad   ; -> motor L_32AA | 0x32AA
	ret			;9db0   ; vuelve
menu_abre:		; Abre la ventana del menu (0x28EE): 96 x 32 de (0, 0x50) de la pagina 3 a (0x40, 0x50)
	ld hl,00050h		;9db1   ; el origen
	ld de,05040h		;9db4   ; el destino
	ld bc,06020h		;9db7   ; 96 x 32
	exx			;9dba   ; los alternos
	ld h,003h		;9dbb   ; H = 3
	ld a,(0c028h)		;9dbd   ; la que se ve
	ld l,a			;9dc0   ; L
	ld c,003h		;9dc1   ; C = 3
	exx			;9dc3   ; los normales
	ld a,004h		;9dc4   ; A = 4
	call 028eeh		;9dc6   ; -> motor ventana_abre_c | se abre
	ret			;9dc9   ; vuelve
menu_pinta:		; El menu en la pagina 3: el fondo (relleno con 0x22), los textos de 0x9DEB (0x37DE) y el cursor (0x26E2 con 0xC1B7 y 0x9E04)
	ld hl,00050h		;9dca   ; HL = el sitio (x, y) (rellena)
	ld bc,06020h		;9dcd   ; BC = ancho x alto (rellena)
	ld d,003h		;9dd0   ; D = la pagina (rellena)
	ld a,022h		;9dd2   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;9dd4   ; -> motor rellena | el fondo
	ld hl,09debh		;9dd7   ; los textos
	ld a,003h		;9dda   ; 3
	call 037deh		;9ddc   ; -> motor L_37DE | se escriben
	ld hl,0c1b7h		;9ddf   ; la opcion
	ld de,09e04h		;9de2   ; el cursor
	ld b,003h		;9de5   ; 3
	call 026e2h		;9de7   ; -> motor L_26E2 | se pinta
	ret			;9dea   ; vuelve

; ----------------------------------------------------------------------
; DATOS menu_textos: Los textos del menu: 0x12 y la posicion, y "INVENTORY" y
;   "STATUS" en la letra del juego (0x5A es la A); 0x00 y 0xFF acaban
;   0x9deb..0x9e00  (21 bytes)
DATA_menu_textos:
	defb 012h,056h,062h,067h,06fh,05eh,067h,06dh,068h,06bh,072h,000h,012h,062h,06ch,06dh	; 9deb  .Vbgo^gmhkr..blm
	defb 05ah,06dh,06eh,06ch,0ffh	; 9dfb

; ----------------------------------------------------------------------
; DATOS menu_cursor: El sitio del cursor de cada opcion
;   0x9e00..0x9e08  (8 bytes)
DATA_menu_cursor:
	defb 046h,056h,052h,056h,056h,006h,062h,006h	; 9e00  FVRVV.b.

; ======================================================================
; CODIGO 0x9e08..0x9e20  (24 bytes)
; ======================================================================


estado_ver:		; La opcion de estado: los rotulos (0x9E9D con 0x9E20), las cifras (0x2D1E) y espera a que se pulse algo (sonido 0x65)
	ld hl,09e20h		;9e08   ; los rotulos
	call ventana_rotulos		;9e0b   ; se escriben
	call 02d1eh		;9e0e   ; -> motor pinta_estado | las cifras
L_9E11:
	call 00b81h		;9e11   ; -> motor lee_mandos_m | los mandos
	ld a,(0c01ah)		;9e14   ; lo recien pulsado
	and a			;9e17   ; nada?
	jr z,L_9E11		;9e18   ; espera
	ld a,065h		;9e1a   ; el sonido 0x65
	call 00257h		;9e1c   ; -> motor L_0257 | se pide
	ret			;9e1f   ; vuelve

; ----------------------------------------------------------------------
; DATOS estado_rotulos: Los rotulos de la pantalla de estado: posicion y texto
;   en la letra del juego (life, str, def, spd, exp, ...)
;   0x9e20..0x9e9d  (125 bytes)
DATA_estado_rotulos:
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


ventana_rotulos:		; Una ventana con rotulos (HL: x, y, ancho, alto y los textos): el fondo (relleno con 0x22) y el marco (color 3) en la pagina que se ve, y los textos de HL + 4 (0x37D6)
	push hl			;9e9d   ; se guardan
	push de			;9e9e
	ld e,(hl)			;9e9f   ; E = x
	inc hl			;9ea0
	ld d,(hl)			;9ea1   ; D = y
	inc hl			;9ea2
	ld c,(hl)			;9ea3   ; C = ancho
	inc hl			;9ea4
	ld b,(hl)			;9ea5   ; BC = ancho x alto (rellena)
	ex de,hl			;9ea6   ; HL = el sitio
	pop de			;9ea7   ; DE
	ld a,(0c028h)		;9ea8   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
	ld d,a			;9eab   ; D = la pagina (rellena)
	ld a,022h		;9eac   ; A = el byte de color (dos puntos) (rellena)
	push hl			;9eae   ; se guardan
	push bc			;9eaf
	call 00ed0h		;9eb0   ; -> motor rellena | el fondo (relleno 0x22)
	pop de			;9eb3   ; D y E: el tamano
	pop hl			;9eb4   ; el sitio
	ld c,003h		;9eb5   ; C = color (marco)
	ld a,(0c028h)		;9eb7   ; A = la pagina (marco)
	call 00ea2h		;9eba   ; -> motor marco_nucleo | el marco
	call 00dc2h		;9ebd   ; -> motor L_0DC2 | espera al VDP
	pop hl			;9ec0   ; los datos
	ld a,004h		;9ec1   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9ec3   ; -> motor suma_a_hl_m
	jp 037d6h		;9ec6   ; -> motor L_37D6 | los textos
inventario:		; El inventario: con los bancos 12-13 en la pagina 1, 0x20D7, la pagina de las cifras, la lista de lo que lleva (0x9EF9), la ventana (0x9E9D con 0x9F4B), el cursor (0x9F86), los dibujos y las cuentas (0x9FA1), el manejo (0xA0D4), 0x20DD y la RAM otra vez en las paginas 1 y 2
	call 00907h		;9ec9   ; -> motor cartucho_12_13_p1_nucleo | los bancos 12-13
	ei			;9ecc   ; interrupciones
	call 020d7h		;9ecd   ; -> motor L_20D7 | 0x20D7
	ld a,(0c028h)		;9ed0   ; la pagina...
	and 001h		;9ed3   ; ...0 o 1
	ld (0c160h),a		;9ed5   ; para las cifras
	xor a			;9ed8   ; 0
	ld (0c170h),a		;9ed9   ; 0xC170 = 0: la casilla
	ld (0c171h),a		;9edc   ; 0xC171 = 0
	call inventario_lista		;9edf   ; lo que lleva
	ld hl,09f4bh		;9ee2   ; la ventana
	call ventana_rotulos		;9ee5   ; se pinta
	call inventario_not		;9ee8   ; el cursor
	call inventario_pinta		;9eeb   ; los dibujos y las cuentas
	call inventario_maneja		;9eee   ; el manejo
	call 020ddh		;9ef1   ; -> motor L_20DD | 0x20DD
	call 00933h		;9ef4   ; -> motor ram_en_1_y_2_nucleo | la RAM
	ei			;9ef7   ; interrupciones
	ret			;9ef8   ; vuelve
inventario_lista:		; Las 14 casillas del inventario en 0xC900 (0xFF vacia): las 3 armas (0xC150), las 3 opciones (0xC155), las 3 medicinas (objetos 0x16-0x18) y las pruebas que tiene (de las 10 de 0xC468, 8 bytes cada una: objeto 0x19 + n)
	ld de,0c900h		;9ef9   ; las casillas
	call casillas_vacias		;9efc   ; a 0xFF
	ld b,003h		;9eff   ; 3
	ld hl,0c150h		;9f01   ; las armas
	call copia_b		;9f04   ; copiadas
	ld b,003h		;9f07   ; 3
	ld hl,0c155h		;9f09   ; las opciones
	call copia_b		;9f0c   ; copiadas
	ld b,003h		;9f0f   ; 3
	ld c,016h		;9f11   ; desde el 0x16
	call cuenta_b		;9f13   ; las medicinas
	ld bc,00a0ah		;9f16   ; 10 pruebas, contando desde 10
	ld hl,0c468h		;9f19   ; la lista de pruebas
	jr pruebas_lista		;9f1c   ; las que tiene
casillas_vacias:		; 33 bytes desde DE a 0xFF
	push de			;9f1e   ; se guarda
	ld l,e			;9f1f   ; HL = DE
	ld h,d			;9f20
	inc de			;9f21   ; DE + 1
	ld (hl),0ffh		;9f22   ; 0xFF
	ld bc,00020h		;9f24   ; 32 mas
	ldir		;9f27   ; copia
	pop de			;9f29   ; DE
	ret			;9f2a   ; vuelve
copia_b:		; Copia B bytes de HL a DE
	ld a,(hl)			;9f2b   ; el byte
	inc hl			;9f2c   ; siguiente
	ld (de),a			;9f2d   ; copiado
	inc de			;9f2e   ; siguiente
	djnz copia_b		;9f2f   ; quedan
	ret			;9f31   ; vuelve
cuenta_b:		; B bytes C, C + 1... a DE
	ld a,c			;9f32   ; C
	ld (de),a			;9f33   ; a DE
	inc c			;9f34   ; + 1
	inc de			;9f35   ; siguiente
	djnz cuenta_b		;9f36   ; quedan
	ret			;9f38   ; vuelve
pruebas_lista:		; De las B pruebas de HL (8 bytes cada una), las que tienen su primer byte puesto van a DE como objeto 0x19 + n
	ld a,(hl)			;9f39   ; la tiene?
	or a			;9f3a
	jr z,L_9F43		;9f3b   ; no
	ld a,c			;9f3d   ; el numero...
	sub b			;9f3e   ; ...C - B...
	add a,019h		;9f3f   ; ...+ 0x19
	ld (de),a			;9f41   ; a la casilla
	inc de			;9f42   ; siguiente
L_9F43:
	ld a,008h		;9f43   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;9f45   ; -> motor suma_a_hl_m | ...+8
	djnz pruebas_lista		;9f48   ; quedan
	ret			;9f4a   ; vuelve

; ----------------------------------------------------------------------
; DATOS inventario_rotulos: La ventana del inventario: sitio (8, 0x28), tamano
;   (0x90, 0xB0) y los rotulos (INVENTORY, GUN, OPTION, DRUG, EVIDENCE) en la
;   letra del juego
;   0x9f4b..0x9f86  (59 bytes)
DATA_inventario_rotulos:
	defb 008h,028h,090h,0b0h,054h,00ch,0e9h,062h,067h,06fh,05eh,067h,06dh,068h,06bh,072h	; 9f4b  .(..T..bgo^gmhkr
	defb 0eah,000h,06ch,01ch,0ech,060h,06eh,067h,0ech,000h,060h,03ah,0ech,068h,069h,06dh	; 9f5b  ..l..`ng..`:.him
	defb 062h,068h,067h,0ech,000h,068h,058h,0ech,05dh,06bh,06eh,060h,0ech,000h,058h,076h	; 9f6b  bhg..hX.]kn`..Xv
	defb 0ech,05eh,06fh,062h,05dh,05eh,067h,05ch,05eh,0ech,0ffh	; 9f7b  .^ob]^g\^..

; ======================================================================
; CODIGO 0x9f86..0xa053  (205 bytes)
; ======================================================================


inventario_not:		; El dibujo de la casilla vacia: rellena 40 x 16 en (0x50, 0xD8) de la pagina 3 con el color 2 y le copia encima (LMMM con transparencia) lo de (0xE0, 0xC8)
	ld hl,0d850h		;9f86   ; HL = el sitio (x, y) (rellena)
	ld bc,02810h		;9f89   ; BC = ancho x alto (rellena)
	ld d,003h		;9f8c   ; D = la pagina (rellena)
	ld a,022h		;9f8e   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;9f90   ; -> motor rellena
	ld hl,0c8e0h		;9f93   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;9f96   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;9f99   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;9f9c   ; A = paginas y operacion logica (copia_lmmm)
	jp 00f92h		;9f9e   ; -> motor copia_lmmm_nucleo | se copia
inventario_pinta:		; Los dibujos (0x9FA8) y las cuentas (0x9FFA) de las casillas
	call inventario_dibujos		;9fa1   ; los dibujos
	call inventario_cuentas		;9fa4   ; las cuentas
	ret			;9fa7   ; vuelve
inventario_dibujos:		; Las 14 casillas: el dibujo de cada objeto (0x353B; vacia: NOT, de (0x50, 0xD8) o (0x50, 0xF0)) en su sitio (tabla 0xA053), 24 x 16 las armas y 16 x 16 las demas
	ld hl,0c900h		;9fa8   ; las casillas
	ld de,0a053h		;9fab   ; los sitios
	ld bc,00e0eh		;9fae   ; 14 casillas
	ld (0c174h),de		;9fb1   ; 0xC174 = los sitios
L_9FB5:
	push bc			;9fb5   ; se guarda
	ld a,c			;9fb6   ; la casilla...
	sub b			;9fb7   ; A = la entrada (byte_de_tabla)
	push hl			;9fb8   ; se guardan
	push af			;9fb9
	call 00a09h		;9fba   ; -> motor byte_de_tabla_m | A = el objeto
	cp 0ffh		;9fbd   ; vacia?
	jr z,L_9FEC		;9fbf   ; si: NOT
	call 0353bh		;9fc1   ; -> motor L_353B | HL = su dibujo
L_9FC4:
	pop af			;9fc4   ; la casilla
	push af			;9fc5   ; se guarda
	push hl			;9fc6   ; el dibujo
	ld hl,(0c174h)		;9fc7   ; los sitios
	call 00a28h		;9fca   ; -> motor palabra_a_de | DE = el sitio
	pop hl			;9fcd   ; HL = el dibujo
	pop af			;9fce   ; la casilla
	cp 003h		;9fcf   ; un arma?
	ld bc,01810h		;9fd1   ; 24 x 16
	jr c,L_9FD9		;9fd4   ; si
	ld bc,01010h		;9fd6   ; 16 x 16
L_9FD9:
	ld a,(0c028h)		;9fd9   ; la pagina...
	add a,a			;9fdc   ; ...a los bits 4-5
	add a,a			;9fdd
	add a,a			;9fde
	add a,a			;9fdf
	and 030h		;9fe0   ; la de destino
	or 0c8h		;9fe2   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;9fe4   ; -> motor copia_lmmm_nucleo | se copia
	pop hl			;9fe7   ; la casilla
	pop bc			;9fe8   ; la cuenta
	djnz L_9FB5		;9fe9   ; quedan
	ret			;9feb   ; vuelve
L_9FEC:
	ld hl,0d850h		;9fec   ; el NOT de las armas
	pop af			;9fef   ; la casilla
	cp 003h		;9ff0   ; un arma?
	jr c,L_9FF7		;9ff2   ; si
	ld hl,0f050h		;9ff4   ; el NOT pequeno
L_9FF7:
	push af			;9ff7   ; se guarda
	jr L_9FC4		;9ff8   ; y sigue
inventario_cuentas:		; Las cuentas de las 9 primeras casillas (0xA007)
	ld bc,00909h		;9ffa   ; 9 casillas
L_9FFD:
	push bc			;9ffd   ; se guarda
	ld a,c			;9ffe   ; la casilla...
	sub b			;9fff   ; ...9 - B
	call inventario_cuenta		;a000   ; su cuenta
	pop bc			;a003   ; la cuenta
	djnz L_9FFD		;a004   ; quedan
	ret			;a006   ; vuelve
inventario_cuenta:		; La cuenta de la casilla A (+1/+2 de su objeto, 0x3531) en decimal, a la derecha de su dibujo: 3 cifras las armas, 2 las demas; vacia, 0
	push af			;a007   ; se guarda
	ld hl,0c900h		;a008   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a00b   ; -> motor byte_de_tabla_m | el objeto
	ld (0c173h),a		;a00e   ; 0xC173 = el objeto
	cp 0ffh		;a011   ; vacia?
	jr nz,L_A01A		;a013   ; no
	ld de,00000h		;a015   ; 0
	jr L_A024		;a018   ; y sigue
L_A01A:
	call 03531h		;a01a   ; -> motor entrada_c3a0 | HL = su entrada
	inc hl			;a01d   ; +1
	ld e,(hl)			;a01e   ; la cuenta...
	inc hl			;a01f
	ld d,(hl)			;a020   ; ...en DE
	call 00b68h		;a021   ; -> motor hl_a_bcd | en decimal
L_A024:
	ld a,e			;a024   ; las cifras bajas
	ld (0d680h),a		;a025   ; a 0xD680
	ld a,d			;a028   ; A = la entrada (palabra_de_tabla)
	ld (0d681h),a		;a029   ; a 0xD681
	pop af			;a02c   ; la casilla
	push af			;a02d   ; se guarda
	ld hl,0a053h		;a02e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a031   ; -> motor palabra_de_tabla_m | HL = su sitio
	ld de,01808h		;a034   ; + 24 en x
	pop af			;a037   ; la casilla
	push af			;a038   ; se guarda
	cp 003h		;a039   ; un arma?
	jr c,L_A040		;a03b   ; si
	ld de,01008h		;a03d   ; + 16 en x
L_A040:
	add hl,de			;a040   ; sumado
	ex de,hl			;a041   ; DE = donde
	pop af			;a042   ; la casilla
	cp 003h		;a043   ; un arma?
	jr c,L_A04D		;a045   ; si: 3 cifras
	ld hl,0d680h		;a047   ; 2 cifras
	jp 02fcfh		;a04a   ; -> motor L_2FCF | se escriben
L_A04D:
	ld hl,0d681h		;a04d   ; 3 cifras
	jp 02fd4h		;a050   ; -> motor L_2FD4 | se escriben

; ----------------------------------------------------------------------
; DATOS inventario_sitios: El sitio (y, x) de cada una de las 14 casillas
;   0xa053..0xa06f  (28 bytes)
DATA_inventario_sitios:
	defw 03426h,06826h,09c26h,03c44h,07044h,0a444h,03c62h	; a053
	defw 07062h,0a462h,03c80h,05680h,07080h,08a80h,0a480h	; a061

; ======================================================================
; CODIGO 0xa06f..0xa106  (151 bytes)
; ======================================================================


casilla_marca:		; Guarda el fondo de la casilla 0xC170 (26 x 18 a (0x60, 0xE6)) y le pone el marco (0xA08C)
	ld a,(0c170h)		;a06f   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c176h)		;a072   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a075   ; -> motor palabra_de_tabla_m | HL = su sitio
	dec h			;a078   ; una fila...
	dec l			;a079   ; ...y una columna antes
	ld de,0e660h		;a07a   ; DE = a (x, y) (copia_lmmm)
	ld bc,01a12h		;a07d   ; BC = ancho x alto (copia_lmmm)
	ld a,(0c028h)		;a080   ; la pagina...
	rrca			;a083   ; ...a los bits 6-7
	rrca			;a084
	and 0c0h		;a085
	or 030h		;a087   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;a089   ; -> motor copia_lmmm_nucleo | se guarda
casilla_marco:		; El marco (color 5) de la casilla 0xC170: 26 x 18 las armas, 18 x 18 las demas
	ld a,(0c170h)		;a08c   ; la casilla
	ld de,01a12h		;a08f   ; 26 x 18
	cp 003h		;a092   ; un arma?
	jr c,L_A099		;a094   ; si
	ld de,01212h		;a096   ; 18 x 18
L_A099:
	ld hl,(0c176h)		;a099   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a09c   ; -> motor palabra_de_tabla_m | HL = su sitio
	dec h			;a09f   ; una fila...
	dec l			;a0a0   ; ...y una columna antes
	ld c,005h		;a0a1   ; C = color (marco)
	ld a,(0c028h)		;a0a3   ; A = la pagina (marco)
	call 00ea2h		;a0a6   ; -> motor marco_nucleo | el marco
	ret			;a0a9   ; vuelve
casilla_suelta:		; Devuelve el fondo guardado (0x60, 0xE6) a la casilla 0xC171 (la de antes): quita su marco
	ld a,(0c171h)		;a0aa   ; la casilla de antes
	ld hl,(0c176h)		;a0ad   ; los sitios
	call 00a28h		;a0b0   ; -> motor palabra_a_de | DE = su sitio
	dec d			;a0b3   ; una fila...
	dec e			;a0b4   ; ...y una columna antes
	ld hl,0e660h		;a0b5   ; el fondo guardado
	ld bc,01a12h		;a0b8   ; 26 x 18
	ld a,(0c171h)		;a0bb   ; la casilla
	cp 003h		;a0be   ; un arma?
	jr c,L_A0C5		;a0c0   ; si
	ld bc,01212h		;a0c2   ; 18 x 18
L_A0C5:
	ld a,(0c028h)		;a0c5   ; la pagina...
	add a,a			;a0c8   ; ...a los bits 4-5
	add a,a			;a0c9
	add a,a			;a0ca
	add a,a			;a0cb
	and 030h		;a0cc   ; solo esos
	or 0c0h		;a0ce   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;a0d0   ; -> motor copia_lmmm_nucleo | se copia
	ret			;a0d3   ; vuelve
inventario_maneja:		; El cursor del inventario: las flechas mueven de casilla (tabla 0xA106, 0xA248), el disparo usa lo elegido (0xA13E), GRAPH sale; en cada cambio el marco y el texto de lo elegido (0xA1FC)
	ld hl,0a106h		;a0d4   ; a donde lleva cada flecha
	ld de,0a053h		;a0d7   ; los sitios
	ld (0c174h),hl		;a0da   ; 0xC174
	ld (0c176h),de		;a0dd   ; 0xC176
	call casilla_marca		;a0e1   ; el marco
	call objeto_texto		;a0e4   ; el texto
L_A0E7:
	call flechas_lee		;a0e7   ; los mandos
	jr nc,L_A0E7		;a0ea   ; nada
	dec b			;a0ec   ; 1: el disparo
	jr z,L_A100		;a0ed   ; usar
	dec b			;a0ef   ; 2: GRAPH
	jr z,L_A105		;a0f0   ; sale
	call casilla_suelta		;a0f2   ; quita el marco de antes
	call casilla_marca		;a0f5   ; el nuevo
	call objeto_texto		;a0f8   ; el texto
	call 005bdh		;a0fb   ; -> motor espera_cuadro_m | un cuadro
	jr L_A0E7		;a0fe   ; otra
L_A100:
	call inventario_usa		;a100   ; usar
	jr L_A0E7		;a103   ; otra
L_A105:
	ret			;a105   ; vuelve

; ----------------------------------------------------------------------
; DATOS inventario_flechas: A donde lleva cada flecha desde cada casilla: 14 x
;   4 bytes (arriba, abajo, izquierda, derecha)
;   0xa106..0xa13e  (56 bytes)
DATA_inventario_flechas:
	defb 009h,003h,002h,001h	; a106
	defb 00bh,004h,000h,002h	; a10a
	defb 00dh,005h,001h,000h	; a10e
	defb 000h,006h,005h,004h	; a112
	defb 001h,007h,003h,005h	; a116
	defb 002h,008h,004h,003h	; a11a
	defb 003h,009h,008h,007h	; a11e
	defb 004h,00bh,006h,008h	; a122
	defb 005h,00dh,007h,006h	; a126
	defb 006h,000h,00dh,00ah	; a12a
	defb 007h,001h,009h,00bh	; a12e
	defb 007h,001h,00ah,00ch	; a132
	defb 007h,001h,00bh,00dh	; a136
	defb 008h,002h,00ch,009h	; a13a

; ======================================================================
; CODIGO 0xa13e..0xa227  (233 bytes)
; ======================================================================


inventario_usa:		; Usar lo elegido: la medicina 0x16 (0xA18C) o la 0x17; con 0xC218 (se puede usar) gasta una (0xA1CB), sonido 0xA4 y los textos 0x7B8C / 0x7BAD (sin la bandera 0x106F); al acabar 0xC218 = 0
	ld a,(0c170h)		;a13e   ; A = la entrada (byte_de_tabla)
	ld hl,0c900h		;a141   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a144   ; -> motor byte_de_tabla_m | el objeto
	cp 016h		;a147   ; 0x16?
	jr z,medicina_16		;a149   ; si
	cp 017h		;a14b   ; 0x17?
	ret nz			;a14d   ; no: nada
	ld (0c173h),a		;a14e   ; 0xC173 = el objeto
	ld a,(0c218h)		;a151   ; 0xC218
	or a			;a154   ; 0?
	ret z			;a155   ; no se puede: vuelve
	call gasta_una		;a156   ; gasta una
	call bandera_106F		;a159   ; la bandera 0x106F?
	jr nz,L_A165		;a15c   ; puesta
	ld de,07b8ch		;a15e   ; el texto 0x7B8C
	call 01ab4h		;a161   ; -> motor L_1AB4 | se escribe
	xor a			;a164   ; 0
L_A165:
	push af			;a165   ; se guarda
	ld a,0a4h		;a166   ; el sonido 0xA4
	call 00257h		;a168   ; -> motor L_0257 | se pide
	call bandera_106F		;a16b   ; la bandera?
	jr nz,L_A176		;a16e   ; puesta
	ld de,07badh		;a170   ; el texto 0x7BAD
	call 01ab4h		;a173   ; -> motor L_1AB4 | se escribe
L_A176:
	pop af			;a176   ; A
	jr nz,L_A17C		;a177   ; NZ
	call objeto_texto		;a179   ; el texto de lo elegido
L_A17C:
	xor a			;a17c   ; 0
	ld (0c218h),a		;a17d   ; 0xC218 = 0
	jr L_A1C2		;a180   ; y la pagina
bandera_106F:		; A = la bandera 0x106F (NZ si esta)
	push de			;a182   ; se guarda
	ld de,0106fh		;a183   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a186   ; -> motor lee_variable
	pop de			;a189   ; DE
	or a			;a18a   ; Z o NZ
	ret			;a18b   ; vuelve
medicina_16:		; La medicina 0x16: con 0xC218 puesto, el sonido 0x92 y el texto 0x7BF3; si no, solo si la vida (0xCE81) no llega a la maxima (0x34C4): gasta una (0xA1CB), el texto 0x795E (sin la bandera 0x106F), la barra (0x26EB) y el texto de lo elegido
	ld (0c173h),a		;a18c   ; 0xC173 = el objeto
	ld de,07bf3h		;a18f   ; el texto 0x7BF3
	ld a,(0c218h)		;a192   ; 0xC218
	or a			;a195   ; 0?
	jr nz,L_A1EF		;a196   ; no: el sonido y el texto
	call 034c4h		;a198   ; -> motor vida_maxima | la vida maxima
	ld b,a			;a19b   ; B
	ld a,(0ce81h)		;a19c   ; la de ahora
	cp b			;a19f   ; llena?
	ret z			;a1a0   ; si: nada
	call gasta_una		;a1a1   ; gasta una
	call bandera_106F		;a1a4   ; la bandera?
	jr nz,L_A1AF		;a1a7   ; puesta
	ld de,0795eh		;a1a9   ; el texto 0x795E
	call 01ab4h		;a1ac   ; -> motor L_1AB4 | se escribe
L_A1AF:
	call 020ddh		;a1af   ; -> motor L_20DD | 0x20DD
	ld a,001h		;a1b2   ; 1
	call 026ebh		;a1b4   ; -> motor barra_vida_tope | la barra
	ld a,00fh		;a1b7   ; A = cuadros que se espera (espera_n)
	call 005a6h		;a1b9   ; -> motor espera_n_m | espera
	call 020d7h		;a1bc   ; -> motor L_20D7 | 0x20D7
	call objeto_texto		;a1bf   ; el texto de lo elegido
L_A1C2:
	ld a,(0c028h)		;a1c2   ; la pagina...
	and 001h		;a1c5   ; ...0 o 1
	ld (0c160h),a		;a1c7   ; para las cifras
	ret			;a1ca   ; vuelve
gasta_una:		; Una menos de lo elegido (0xC173: +1/+2 de su entrada, 0x3531), su cuenta y su marco otra vez y el sonido 0x65; si no quedaba ninguna, el sonido 0x92 y el texto 0x79A1 (y no vuelve a quien llamo)
	ld a,(0c173h)		;a1cb   ; el objeto
	call 03531h		;a1ce   ; -> motor entrada_c3a0 | su entrada
	inc hl			;a1d1   ; +1
	ld c,(hl)			;a1d2   ; la cuenta...
	inc hl			;a1d3
	ld b,(hl)			;a1d4   ; ...en BC
	ld a,b			;a1d5   ; B...
	or c			;a1d6   ; ...o C?
	jr z,L_A1EB		;a1d7   ; 0: ninguna
	dec bc			;a1d9   ; una menos
	ld (hl),b			;a1da   ; se guarda
	dec hl			;a1db
	ld (hl),c			;a1dc
	ld a,(0c170h)		;a1dd   ; la casilla
	call inventario_cuenta		;a1e0   ; su cuenta
	call casilla_marco		;a1e3   ; su marco
	ld a,065h		;a1e6   ; el sonido 0x65
	jp 00257h		;a1e8   ; -> motor L_0257 | se pide
L_A1EB:
	pop hl			;a1eb   ; sin volver
	ld de,079a1h		;a1ec   ; el texto 0x79A1
L_A1EF:
	ld a,092h		;a1ef   ; el sonido 0x92
	call 00257h		;a1f1   ; -> motor L_0257 | se pide
	call bandera_106F		;a1f4   ; la bandera?
	jr nz,objeto_texto		;a1f7   ; puesta: sin texto
	call 01ab4h		;a1f9   ; -> motor L_1AB4 | se escribe
objeto_texto:		; Borra el texto (0x1D17) y escribe el nombre del objeto de la casilla (tabla 0x721E, 0xC0C9 = el objeto) y, en las medicinas 0x16 y 0x17, ademas el texto 0xA227
	call 01d17h		;a1fc   ; -> motor L_1D17 | borra
	ld a,(0c170h)		;a1ff   ; A = la entrada (byte_de_tabla)
	ld hl,0c900h		;a202   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a205   ; -> motor byte_de_tabla_m | el objeto
	cp 0ffh		;a208   ; vacia?
	ret z			;a20a   ; si
	ld (0c0c9h),a		;a20b   ; 0xC0C9 = el objeto
	ld hl,0721eh		;a20e   ; los nombres
	call 00a28h		;a211   ; -> motor palabra_a_de | DE = el suyo
	call 01ab4h		;a214   ; -> motor L_1AB4 | se escribe
	ld a,(0c0c9h)		;a217   ; el objeto
	cp 016h		;a21a   ; menos de 0x16?
	ret c			;a21c   ; si: ya esta
	cp 018h		;a21d   ; 0x18 o mas?
	ret nc			;a21f   ; si: ya esta
	ld de,0a227h		;a220   ; el texto de las medicinas
	call 01ab4h		;a223   ; -> motor L_1AB4 | se escribe
	ret			;a226   ; vuelve

; ----------------------------------------------------------------------
; DATOS texto_medicina: Texto de las medicinas 0x16 y 0x17 en la letra del
;   juego (0xFF ordenes, 0x00 al final)
;   0xa227..0xa248  (33 bytes)
DATA_texto_medicina:
	defb 0ffh,001h,0feh,0ffh,020h,005h,0b7h,0c7h,0fdh,0ech,0b7h,0e7h,0b1h,0ech,0ffh,020h	; a227  .... ..........
	defb 001h,0e9h,0beh,0d2h,0b0h,0fch,0ech,05ah,0eah,086h,0fch,0fah,010h,011h,0fbh,0ffh	; a237  .......Z........
	defb 000h	; a247

; ======================================================================
; CODIGO 0xa248..0xa28e  (70 bytes)
; ======================================================================


flechas_lee:		; Los mandos del inventario: acarreo y B = 1 con el disparo, B = 2 con GRAPH; con una flecha (bits 0-3), la casilla siguiente de la tabla (0xC174) a 0xC170 (la de antes a 0xC171), el sonido 0x64, acarreo y B = 0; sin nada, sin acarreo
	call 00b81h		;a248   ; -> motor lee_mandos_m | los mandos
	ld a,(0c01ah)		;a24b   ; lo recien pulsado
	bit 4,a		;a24e   ; el disparo?
	jr z,L_A256		;a250   ; no
	scf			;a252   ; acarreo
	ld b,001h		;a253   ; B = 1
	ret			;a255   ; vuelve
L_A256:
	bit 5,a		;a256   ; GRAPH?
	jr z,L_A25E		;a258   ; no
	scf			;a25a   ; acarreo
	ld b,002h		;a25b   ; B = 2
	ret			;a25d   ; vuelve
L_A25E:
	ld bc,004ffh		;a25e   ; 4 flechas, C = -1
L_A261:
	inc c			;a261   ; C = la flecha
	rra			;a262   ; el bit
	jr c,L_A269		;a263   ; pulsada
	djnz L_A261		;a265   ; quedan
	or a			;a267   ; nada
	ret			;a268   ; vuelve
L_A269:
	ld a,(0c170h)		;a269   ; la casilla
	push af			;a26c   ; se guarda
	ld (0c171h),a		;a26d   ; 0xC171 = la de antes
	ld l,a			;a270   ; L
	ld h,000h		;a271   ; HL = la tabla de bytes (byte_de_tabla)
	add hl,hl			;a273   ; x 4
	add hl,hl			;a274
	ld de,(0c174h)		;a275   ; la tabla
	add hl,de			;a279   ; sumado
	ld a,c			;a27a   ; A = la entrada (byte_de_tabla)
	call 00a09h		;a27b   ; -> motor byte_de_tabla_m | la casilla a la que lleva
	ld (0c170h),a		;a27e   ; 0xC170
	ld c,a			;a281   ; C
	pop af			;a282   ; la de antes
	cp c			;a283   ; la misma?
	ret z			;a284   ; si: vuelve
	ld a,064h		;a285   ; el sonido 0x64
	call 00257h		;a287   ; -> motor L_0257 | se pide
	ld b,000h		;a28a   ; B = 0
	scf			;a28c   ; acarreo
	ret			;a28d   ; vuelve

; ----------------------------------------------------------------------
; DATOS guiones_juego_rutinas: Las rutinas de guion del juego (0x9AC6 con el
;   bit 7): 13 palabras (la 8 es 0)
;   0xa28e..0xa2a8  (26 bytes)
DATA_guiones_juego_rutinas:
	defw 0a2c6h,0a2cch,0a3b7h,0a3bbh,0a2d7h,0a2e0h,0a3afh	; a28e
	defw 00000h,0a2e9h,0a305h,0a2fbh,0a2ffh,0a2f2h	; a29c

; ----------------------------------------------------------------------
; DATOS guiones_juego_actores: Los guiones de actor del juego (0x9ADA con el
;   bit 7 de +2): 6 palabras
;   0xa2a8..0xa2b4  (12 bytes)
DATA_guiones_juego_actores:
	defw 0a33ah,0a357h,0a3abh,0a377h,0a38ch,0a3b4h	; a2a8

; ----------------------------------------------------------------------
; DATOS clases_juego: Las clases de actor del juego (0x8FAE con el bit 7): 3
;   de 6 bytes (tamano, dibujos, tipo, +2, +1D)
;   0xa2b4..0xa2c6  (18 bytes)
DATA_clases_juego:
	defb 042h,0c0h,081h,002h,000h,080h	; a2b4
	defb 023h,0d0h,081h,002h,000h,080h	; a2ba
	defb 022h,0e0h,081h,007h,000h,000h	; a2c0

; ======================================================================
; CODIGO 0xa2c6..0xa2dc  (22 bytes)
; ======================================================================


rutina_jugador_80:		; Rutina 0 del juego: +2 del jugador = 0x80
	ld a,080h		;a2c6   ; 0x80
	ld (0c502h),a		;a2c8   ; +2 del jugador
	ret			;a2cb   ; vuelve
rutina_jugador_83:		; Rutina 1: el jugador no se ve (bit 6 de +1D) y +2 = 0x83
	ld hl,0c51dh		;a2cc   ; +1D del jugador
	set 6,(hl)		;a2cf   ; no se ve
	ld a,083h		;a2d1   ; 0x83
	ld (0c502h),a		;a2d3   ; +2 del jugador
	ret			;a2d6   ; vuelve
rutina_suelto_1:		; Rutina 4: un actor suelto junto al jugador con los datos 0xA2DC (0xA316)
	ld hl,0a2dch		;a2d7   ; los datos
	jr $+60		;a2da   ; a 0xA316

; ----------------------------------------------------------------------
; DATOS suelto_1: Fila y columna junto al jugador y 2 bytes del actor
;   0xa2dc..0xa2e0  (4 bytes)
DATA_suelto_1:
	defb 001h,022h,080h,081h	; a2dc

; ======================================================================
; CODIGO 0xa2e0..0xa2e5  (5 bytes)
; ======================================================================


rutina_suelto_2:		; Rutina 5: lo mismo con 0xA2E5
	ld hl,0a2e5h		;a2e0   ; los datos
	jr $+51		;a2e3   ; a 0xA316

; ----------------------------------------------------------------------
; DATOS suelto_2: Fila y columna junto al jugador y 2 bytes del actor
;   0xa2e5..0xa2e9  (4 bytes)
DATA_suelto_2:
	defb 000h,01fh,080h,084h	; a2e5

; ======================================================================
; CODIGO 0xa2e9..0xa2ee  (5 bytes)
; ======================================================================


rutina_suelto_3:		; Rutina 8: lo mismo con 0xA2EE
	ld hl,0a2eeh		;a2e9   ; los datos
	jr $+42		;a2ec   ; a 0xA316

; ----------------------------------------------------------------------
; DATOS suelto_3: Fila y columna junto al jugador y 2 bytes del actor
;   0xa2ee..0xa2f2  (4 bytes)
DATA_suelto_3:
	defb 0ffh,000h,081h,082h	; a2ee

; ======================================================================
; CODIGO 0xa2f2..0xa2f7  (5 bytes)
; ======================================================================


rutina_suelto_4:		; Rutina 12: lo mismo con 0xA2F7
	ld hl,0a2f7h		;a2f2   ; los datos
	jr $+33		;a2f5   ; a 0xA316

; ----------------------------------------------------------------------
; DATOS suelto_4: Fila y columna junto al jugador y 2 bytes del actor
;   0xa2f7..0xa2fb  (4 bytes)
DATA_suelto_4:
	defb 000h,000h,081h,082h	; a2f7

; ======================================================================
; CODIGO 0xa2fb..0xa314  (25 bytes)
; ======================================================================


rutina_sonido_82:		; Rutina 10: el sonido 0x82
	ld a,082h		;a2fb   ; 0x82
	jr L_A301		;a2fd   ; se pide
rutina_sonido_83:		; Rutina 11: el sonido 0x83
	ld a,083h		;a2ff   ; 0x83
L_A301:
	call 00257h		;a301   ; -> motor L_0257 | se pide
	ret			;a304   ; vuelve
rutina_0218:		; Rutina 9: los dos bytes de 0xC231 al reves en 0xA314/0xA315 y salta a 0x0218 del motor
	ld de,0c231h		;a305   ; 0xC231
	ld hl,0a315h		;a308   ; 0xA315
	ld a,(de)			;a30b   ; el primero
	ld (hl),a			;a30c   ; a 0xA315
	inc de			;a30d   ; el segundo
	dec hl			;a30e   ; 0xA314
	ld a,(de)			;a30f   ; el segundo
	ld (hl),a			;a310   ; a 0xA314
	jp 00218h		;a311   ; -> motor L_0218 | al motor

; ----------------------------------------------------------------------
; DATOS rutina_0218_datos: Los dos bytes que pone 0xA305
;   0xa314..0xa316  (2 bytes)
DATA_rutina_0218_datos:
	defb 000h,000h	; a314

; ======================================================================
; CODIGO 0xa316..0xa333  (29 bytes)
; ======================================================================


suelto_junto:		; Saca un actor suelto (0x8036) en el sitio del jugador + (E, D) de HL con los 2 bytes siguientes (B, C), montando su entrada en 0xA333
	ld e,(hl)			;a316   ; E = la fila
	inc hl			;a317
	ld d,(hl)			;a318   ; D = la columna
	inc hl			;a319
	ld c,(hl)			;a31a   ; C
	inc hl			;a31b
	ld b,(hl)			;a31c   ; B
	ld hl,(0c508h)		;a31d   ; el sitio del jugador
	ld a,h			;a320   ; la columna...
	add a,d			;a321   ; ...+ D
	ld h,a			;a322   ; H
	ld a,l			;a323   ; la fila...
	add a,e			;a324   ; ...+ E
	ld l,a			;a325   ; L
	ld (0a333h),hl		;a326   ; el sitio
	ld (0a335h),bc		;a329   ; los 2 bytes
	ld hl,0a333h		;a32d   ; la entrada
	jp L_8036		;a330   ; sale

; ----------------------------------------------------------------------
; DATOS suelto_entrada: La entrada del actor suelto que monta 0xA316 (sitio, 2
;   bytes, y el resto fijo)
;   0xa333..0xa33a  (7 bytes)
DATA_suelto_entrada:
	defb 000h,000h,000h,000h,000h,0ffh,000h	; a333

; ----------------------------------------------------------------------
; DATOS guiones_juego: Los guiones de actor del juego (tabla 0xA2A8): una
;   espera y ordenes de 2 bytes (codigo, argumento) o de 1 (0x80 o mas)
;   0xa33a..0xa3af  (117 bytes)
DATA_guiones_juego:
	defb 000h,000h,007h,00bh,084h,000h,01fh,001h,001h,083h,003h,002h,084h,00bh,088h,000h	; a33a  ................
	defb 004h,084h,086h,000h,002h,000h,003h,000h,01fh,00bh,089h,080h,0ffh,000h,082h,002h	; a34a  ................
	defb 00fh,00ch,083h,002h,00fh,000h,005h,00ch,09dh,080h,081h,000h,001h,080h,000h,001h	; a35a  ................
	defb 00ch,09eh,080h,082h,000h,003h,002h,001h,00ch,082h,002h,01dh,0ffh,000h,086h,00bh	; a36a  ................
	defb 085h,000h,01fh,000h,004h,00bh,08ch,080h,085h,080h,081h,000h,001h,000h,003h,000h	; a37a  ................
	defb 01fh,0ffh,000h,082h,002h,00fh,00ch,083h,002h,00fh,000h,003h,00ch,09dh,080h,081h	; a38a  ................
	defb 000h,001h,080h,00ch,09eh,080h,082h,080h,000h,003h,002h,001h,00ch,082h,002h,01dh	; a39a  ................
	defb 0ffh,000h,000h,004h,0ffh	; a3aa

; ======================================================================
; CODIGO 0xa3af..0xa3b4  (5 bytes)
; ======================================================================


rutina_jugador_85:		; Rutina 6: el guion del jugador 0x85 (0xA3BD)
	ld a,085h		;a3af   ; 0x85
	jp jugador_guion		;a3b1   ; se pone

; ----------------------------------------------------------------------
; DATOS guion_juego_6: El ultimo guion de actor del juego (3 bytes)
;   0xa3b4..0xa3b7  (3 bytes)
DATA_guion_juego_6:
	defb 000h,080h,0ffh	; a3b4

; ======================================================================
; CODIGO 0xa3b7..0xa3e2  (43 bytes)
; ======================================================================


rutina_jugador_libre:		; Rutina 2: el jugador libre (+2 = 0)
	ld a,000h		;a3b7   ; 0
	jr jugador_guion		;a3b9   ; se pone
rutina_jugador_quieto:		; Rutina 3: el jugador quieto (+2 = 0xFE)
	ld a,0feh		;a3bb   ; 0xFE
jugador_guion:		; +2 del jugador = A y su guion desde el principio (+3, +0E y +5 a 0)
	ld ix,0c500h		;a3bd   ; el jugador
	ld (ix+002h),a		;a3c1   ; +2
	xor a			;a3c4   ; 0
	ld (ix+003h),a		;a3c5   ; +3 = 0
	ld (ix+00eh),a		;a3c8   ; +0E = 0
	ld (ix+005h),a		;a3cb   ; +5 = 0
	ret			;a3ce   ; vuelve
carga_inicial:		; Carga el grupo de ficheros de 0xD900 (0x05CA)
	ld hl,0d900h		;a3cf   ; la lista
	call 005cah		;a3d2   ; -> motor carga_grupo | se carga
	ret			;a3d5   ; vuelve
carga_area:		; Carga el grupo de ficheros del area 0xC1A2 (tabla 0xA3E2 de listas en 0xD9xx)
	ld a,(0c1a2h)		;a3d6   ; A = la entrada (palabra_de_tabla)
	ld hl,0a3e2h		;a3d9   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a3dc   ; -> motor palabra_de_tabla_m | HL = su lista
	jp 005cah		;a3df   ; -> motor carga_grupo | se carga

; ----------------------------------------------------------------------
; DATOS listas_area: La lista de ficheros de cada area (27 punteros a 0xD9xx)
;   0xa3e2..0xa418  (54 bytes)
DATA_listas_area:
	defw 0d908h,0d910h,0d918h,0d928h,0d92eh,0d934h,0d944h,0d94ah,0d95dh	; a3e2
	defw 0d966h,0d983h,0d99bh,0d9a1h,0d9b5h,0d9c5h,0d9d3h,00000h,0d9e1h	; a3f4
	defw 0da4ah,0d9e8h,0d9fbh,0da03h,00000h,0da3fh,0d9cdh,0d9dah,0d9f6h	; a406

; ======================================================================
; CODIGO 0xa418..0xa42a  (18 bytes)
; ======================================================================


carga_parte:		; Si la parte pide un grupo (0xC327), lo carga (tabla 0xA42A) y las tablas de bloques a 0xFF
	ld a,(0c327h)		;a418   ; el grupo
	and a			;a41b   ; 0?
	ret z			;a41c   ; ninguno
	dec a			;a41d   ; A = la entrada (palabra_de_tabla)
	ld hl,0a42ah		;a41e   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;a421   ; -> motor palabra_de_tabla_m | HL = su lista
	call 005cah		;a424   ; -> motor carga_grupo | se carga
	jp 032d2h		;a427   ; -> motor bloques_borra | los bloques

; ----------------------------------------------------------------------
; DATOS listas_parte: La lista de ficheros de cada grupo de parte (30 punteros
;   a 0xD9xx)
;   0xa42a..0xa466  (60 bytes)
DATA_listas_parte:
	defw 0d91dh,0d923h,0d93bh,0d93eh,0d941h,0d94fh,0d96ah,0d971h,0d987h,0d98ch	; a42a
	defw 0d9a5h,0d9a9h,0d954h,0da07h,0da0ch,0da12h,0da18h,0d9bah,0d9bfh,0d959h	; a43e
	defw 0d992h,0d998h,0d9afh,0d978h,0d9edh,0d9f2h,0da1fh,0da23h,0d97fh,0da26h	; a452

; ----------------------------------------------------------------------
; DATOS c1cb_tabla: Lo que 0x9A3A copia a 0xC1CB (2 entradas de 4 bytes)
;   0xa466..0xa46e  (8 bytes)
DATA_c1cb_tabla:
	defb 001h,012h,0cfh,0d1h	; a466
	defb 003h,011h,003h,011h	; a46a

; ======================================================================
; CODIGO 0xa46e..0xa4db  (109 bytes)
; ======================================================================


cambios_fijos:		; Sin 0xC1CF: los cambios del mapa que siempre corren de la sala (lista de (0xAE04): cuantos, hasta 24, y 6 bytes cada uno), cada uno con su estado de 2 bytes desde 0xC237 (0xA49A y 0x95F2)
	ld a,(0c1cfh)		;a46e   ; 0xC1CF
	and a			;a471   ; 0?
	ret nz			;a472   ; no: nada
	ld hl,(0ae04h)		;a473   ; la lista
	ld a,(hl)			;a476   ; cuantos
	and a			;a477   ; 0?
	ret z			;a478   ; ninguno
	ld b,018h		;a479   ; 24 como mucho
	cp b			;a47b   ; mas?
	jr c,L_A47F		;a47c   ; no
	ld a,b			;a47e   ; 24
L_A47F:
	ld b,a			;a47f   ; B = cuantos
	ld ix,0c237h		;a480   ; los estados
	inc hl			;a484   ; el primero
L_A485:
	push bc			;a485   ; se guardan
	push hl			;a486
	call cambio_datos		;a487   ; sus datos
	call cambio_mapa_paso		;a48a   ; un paso
	inc ix		;a48d   ; el estado...
	inc ix		;a48f   ; ...siguiente
	pop hl			;a491   ; la entrada
	ld bc,00006h		;a492   ; +6
	add hl,bc			;a495   ; sumado
	pop bc			;a496   ; la cuenta
	djnz L_A485		;a497   ; quedan
	ret			;a499   ; vuelve
cambio_datos:		; Los 6 bytes de un cambio del mapa (HL): DE = el sitio en el mapa (columna + fila x 128), HL = su guion, BC = el tamano o el sitio de origen
	push af			;a49a   ; se guarda
	ld a,(hl)			;a49b   ; la columna
	inc hl			;a49c   ; siguiente
	ld d,(hl)			;a49d   ; la fila...
	inc hl			;a49e   ; siguiente
	ld e,000h		;a49f   ; ...x 128...
	srl d		;a4a1
	rr e		;a4a3
	call 009fah		;a4a5   ; -> motor suma_a_de_m | ...+ la columna
	push de			;a4a8   ; se guarda
	ld e,(hl)			;a4a9   ; el guion
	inc hl			;a4aa   ; siguiente
	ld d,(hl)			;a4ab
	inc hl			;a4ac   ; siguiente
	ld c,(hl)			;a4ad   ; C
	inc hl			;a4ae   ; siguiente
	ld b,(hl)			;a4af   ; B
	inc hl			;a4b0   ; siguiente
	pop hl			;a4b1   ; el sitio
	ex de,hl			;a4b2   ; HL = el guion, DE = el sitio
	pop af			;a4b3   ; A
	ret			;a4b4   ; vuelve
sala_rutina_0:		; La rutina de la sala (0xAE14) con A = 0
	ld hl,(0ae14h)		;a4b5   ; la rutina
	xor a			;a4b8   ; A = 0
	jp (hl)			;a4b9   ; salta
sala_rutina_1:		; Con 0xC1CA: la rutina de la sala (0xAE14) con A = 1, B = A y DE = HL
	ld b,a			;a4ba   ; B = A
	ld a,(0c1cah)		;a4bb   ; 0xC1CA
	and a			;a4be   ; 0?
	ret z			;a4bf   ; no: vuelve
	ex de,hl			;a4c0   ; DE = HL
	ld hl,(0ae14h)		;a4c1   ; la rutina
	ld a,001h		;a4c4   ; A = 1
	jp (hl)			;a4c6   ; salta
sala_rutina_area15:		; En el area 15 (0xC1A2), la rutina de la sala (0xAE14)
	ld a,(0c1a2h)		;a4c7   ; el area
	cp 00fh		;a4ca   ; 15?
	ret nz			;a4cc   ; no
	ld hl,(0ae14h)		;a4cd   ; la rutina
	jp (hl)			;a4d0   ; salta
objeto_recibe:		; 0x8042: lo que pide 0xC090 (0-6, tabla 0xA4DB): 0 vacia el arma (0xA60B), 1 coge un objeto (0xA4E9), 2 y 3 dinero (0xA640, 0xA661), 4 recarga las armas (0xA69B), 5 0xC218 = 0, 6 la bandera 0x1323 si tiene el objeto 0x15
	ei			;a4d1   ; interrupciones
	ld a,(0c090h)		;a4d2   ; que se pide
	cp 007h		;a4d5   ; 7 o mas?
	ret nc			;a4d7   ; nada
	call 009ffh		;a4d8   ; -> motor salta_tabla_m

; ----------------------------------------------------------------------
; DATOS objeto_rutinas: Las rutinas de 0xA4D1: 7 palabras
;   0xa4db..0xa4e9  (14 bytes)
DATA_objeto_rutinas:
	defw 0a60bh,0a4e9h,0a640h,0a661h,0a69bh,0a6c7h,0a6cch	; a4db

; ======================================================================
; CODIGO 0xa4e9..0xa5af  (198 bytes)
; ======================================================================


objeto_coge:		; Coge el objeto 0xC092 (0xD680): armas (menos de 0x0C) con su municion (la de la variable 0x20AA o la primera libre, 0xA5C2; por la tabla 0xA5AF), opciones (0x0C-0x15) con 0xC094 de mas, medicinas (0x16-0x18) y pruebas (0x19-0x22); la variable 0x20A5 dice como fue y se ensena (0xA6F9)
	ld a,(0c092h)		;a4e9
	ld (0d680h),a		;a4ec   ; 0xD680 = el objeto
	push af			;a4ef   ; se guarda
	call 03531h		;a4f0   ; -> motor entrada_c3a0 | su entrada
	pop af			;a4f3   ; el objeto
	cp 00ch		;a4f4   ; un arma?
	jr c,L_A506		;a4f6   ; si
	cp 016h		;a4f8   ; una opcion?
	jr c,L_A53F		;a4fa   ; si
	cp 019h		;a4fc   ; una medicina?
	jr c,L_A55F		;a4fe   ; si
	cp 023h		;a500   ; una prueba?
	jp c,L_A5A6		;a502   ; si
	ret			;a505   ; otra cosa: nada
L_A506:
	ld de,020aah		;a506   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a509   ; -> motor lee_variable | el arma de la variable 0x20AA
	cp 0ffh		;a50c   ; 0xFF?
	jr z,L_A51B		;a50e   ; si: la primera libre
	ld (0d680h),a		;a510   ; 0xD680 = el arma
	call 03531h		;a513   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;a516   ; +0
	cp 001h		;a517   ; 1: la tiene?
	jr z,L_A521		;a519   ; si
L_A51B:
	call arma_libre		;a51b   ; la primera casilla de arma libre
	ld (0d680h),a		;a51e   ; 0xD680 = esa
L_A521:
	ld a,(0d680h)		;a521   ; el arma
	push af			;a524   ; se guarda
	call 03531h		;a525   ; -> motor entrada_c3a0 | su entrada
	inc hl			;a528   ; +1
	ld e,(hl)			;a529   ; la municion...
	inc hl			;a52a
	ld d,(hl)			;a52b   ; ...en DE
	pop af			;a52c   ; el arma
	push hl			;a52d   ; se guarda
	ld hl,0a5afh		;a52e   ; HL = la tabla de bytes (byte_de_tabla)
	call 00a09h		;a531   ; -> motor byte_de_tabla_m | la de esta
	ld (0d681h),a		;a534   ; 0xD681 = lo que se suma
	call 009fah		;a537   ; -> motor suma_a_de_m | DE + A
	pop hl			;a53a   ; la entrada
	ld a,001h		;a53b   ; 1: arma
	jr L_A570		;a53d   ; y sigue
L_A53F:
	ld a,(0d680h)		;a53f   ; la opcion
	call tiene		;a542   ; ya la tiene?
	call c,opcion_libre		;a545   ; no: la primera casilla libre
	ld a,(0d680h)		;a548   ; la opcion
	call 03531h		;a54b   ; -> motor entrada_c3a0 | su entrada
	inc hl			;a54e   ; +1
	ld e,(hl)			;a54f   ; la cuenta...
	inc hl			;a550
	ld d,(hl)			;a551   ; ...en DE
	ld a,(0c094h)		;a552   ; cuantas
	ld (0d681h),a		;a555   ; 0xD681 = cuantas
	call 009fah		;a558   ; -> motor suma_a_de_m | DE + A
	ld a,001h		;a55b   ; 1
	jr L_A570		;a55d   ; y sigue
L_A55F:
	ld (hl),001h		;a55f   ; la tiene
	inc hl			;a561   ; +1
	ld e,(hl)			;a562   ; la cuenta...
	inc hl			;a563
	ld d,(hl)			;a564   ; ...en DE
	ld a,(0c094h)		;a565   ; cuantas
	ld (0d681h),a		;a568   ; 0xD681 = cuantas
	call 009fah		;a56b   ; -> motor suma_a_de_m | DE + A
	ld a,002h		;a56e   ; 2: medicina
L_A570:
	push de			;a570   ; se guardan
	push hl			;a571
	ld de,020a5h		;a572   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a575   ; -> motor pon_variable | la variable 0x20A5 = como fue
	pop hl			;a578   ; se recuperan
	pop de			;a579
	ld a,(0d680h)		;a57a   ; el objeto
	call 03549h		;a57d   ; -> motor L_3549 | HL = lo maximo
	call hl_igual_de		;a580   ; se pasa?
	jr nc,L_A590		;a583   ; no
	ld e,l			;a585   ; DE = lo maximo
	ld d,h			;a586
	push de			;a587   ; se guarda
	xor a			;a588   ; A = el valor (pon_variable)
	ld de,020a5h		;a589   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a58c   ; -> motor pon_variable | la variable 0x20A5 = 0: lleno
	pop de			;a58f   ; DE
L_A590:
	ld a,(0d680h)		;a590   ; el objeto
	call 03531h		;a593   ; -> motor entrada_c3a0 | su entrada
	inc hl			;a596   ; +1
	ld (hl),e			;a597   ; la cuenta
	inc hl			;a598   ; +2
	ld (hl),d			;a599   ; nueva
	ld a,(0d681h)		;a59a   ; lo que se suma
	ld de,020a6h		;a59d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a5a0   ; -> motor pon_variable | la variable 0x20A6
	jp objeto_ensena		;a5a3   ; se ensena
L_A5A6:
	ld (hl),001h		;a5a6   ; la tiene
	ld de,00001h		;a5a8   ; 1
	ld a,004h		;a5ab   ; 4: prueba
	jr L_A570		;a5ad   ; y sigue

; ----------------------------------------------------------------------
; DATOS municion_arma: La municion que trae cada arma al cogerla (12 armas):
;   50, 45, 45, 40, 40, 35, 35, 30, 30, 25, 25, 20
;   0xa5af..0xa5bb  (12 bytes)
DATA_municion_arma:
	defb 032h,02dh,02dh,028h,028h,023h,023h,01eh,01eh,019h,019h,014h	; a5af  2--((##.....

; ======================================================================
; CODIGO 0xa5bb..0xa5df  (36 bytes)
; ======================================================================


opcion_libre:		; La primera casilla de opcion libre (0xC155-0xC157) en 0xD680 (0xA5C7)
	ld b,003h		;a5bb   ; 3
	ld hl,0c154h		;a5bd   ; las opciones - 1
	jr L_A5C7		;a5c0   ; a buscar
arma_libre:		; La primera casilla de arma libre (0xC150-0xC152) en 0xD680; si no hay, 0xD680 = 0xFF, la variable 0x20A5 = 0 y no vuelve a quien llamo
	ld b,003h		;a5c2   ; 3
	ld hl,0c14fh		;a5c4   ; las armas - 1
L_A5C7:
	inc hl			;a5c7   ; la siguiente
	ld a,(hl)			;a5c8   ; lo que hay
	ld (0d680h),a		;a5c9   ; 0xD680
	cp 0ffh		;a5cc   ; 0xFF: libre?
	ret nz			;a5ce   ; no...
	djnz L_A5C7		;a5cf   ; quedan
	pop hl			;a5d1   ; sin volver
	ld a,0ffh		;a5d2   ; 0xFF
	ld (0d680h),a		;a5d4   ; 0xD680 = 0xFF
	xor a			;a5d7   ; A = el valor (pon_variable)
	ld de,020a5h		;a5d8   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a5db   ; -> motor pon_variable | la variable 0x20A5 = 0
	ret			;a5de   ; vuelve

; ----------------------------------------------------------------------
; DATOS sin_trazar_A5DF: 12 bytes de codigo que el trazado no alcanza: call
;   0xA5EB y busca 0xFF en B casillas
;   0xa5df..0xa5eb  (12 bytes)
DATA_sin_trazar_A5DF:
	defb 0cdh,0ebh,0a5h,023h,07eh,0feh,0ffh,0c8h,010h,0f9h,037h,0c9h	; a5df  ...#~.....7.

; ======================================================================
; CODIGO 0xa5eb..0xa746  (347 bytes)
; ======================================================================


casillas_de:		; HL = las casillas (menos 1) del tipo del objeto A: armas (0xC150) si es menor que 0x0C, opciones (0xC155) si no; B = 3
	ld b,003h		;a5eb   ; 3
	ld hl,0c14fh		;a5ed   ; las armas - 1
	cp 00ch		;a5f0   ; un arma?
	ret c			;a5f2   ; si
	ld b,003h		;a5f3   ; 3
	ld hl,0c154h		;a5f5   ; las opciones - 1
	ret			;a5f8   ; vuelve
tiene:		; Sin acarreo si el objeto A esta en sus casillas (0xA5EB); acarreo si no
	ld c,a			;a5f9   ; C = el objeto
	call casillas_de		;a5fa   ; sus casillas
L_A5FD:
	inc hl			;a5fd   ; la siguiente
	ld a,(hl)			;a5fe   ; lo que hay
	cp c			;a5ff   ; el objeto?
	ret z			;a600   ; si
	djnz L_A5FD		;a601   ; quedan
	scf			;a603   ; no: acarreo
	ret			;a604   ; vuelve
hl_igual_de:		; Z si HL = DE (acarreo si H o L es menor)
	ld a,h			;a605   ; H
	cp d			;a606   ; contra D
	ret nz			;a607   ; distinto
	ld a,l			;a608   ; L
	cp e			;a609   ; contra E
	ret			;a60a   ; vuelve
arma_vacia:		; Rutina 0: la variable 0x20A5 = 4; con el objeto 0: casilla de arma 0 = 0, el arma 0 (0xC3A0) con 200 balas; con el 0x16: +5 de la medicina 0x16 (0xC450); y se ensena
	ld a,004h		;a60b   ; A = el valor (pon_variable)
	ld de,020a5h		;a60d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a610   ; -> motor pon_variable
	ld a,(0c092h)		;a613   ; el objeto
	ld (0d680h),a		;a616   ; 0xD680 = el objeto
	or a			;a619   ; 0?
	jr z,L_A621		;a61a   ; si
	cp 016h		;a61c   ; 0x16?
	jr z,L_A633		;a61e   ; si
	ret			;a620   ; vuelve
L_A621:
	xor a			;a621   ; 0
	ld (0c150h),a		;a622   ; la primera casilla de arma = el arma 0
	ld hl,0c3a0h		;a625   ; el arma 0
	ld (hl),001h		;a628   ; la tiene
	inc hl			;a62a
	ld (hl),0c8h		;a62b   ; 200 balas
	inc hl			;a62d
	ld (hl),000h		;a62e   ; (y 0)
	jp objeto_ensena		;a630   ; se ensena
L_A633:
	ld hl,0c450h		;a633   ; la medicina 0x16
	ld (hl),001h		;a636   ; la tiene
	inc hl			;a638   ; cuantas
	ld a,005h		;a639   ; 5...
	add a,(hl)			;a63b   ; ...mas
	ld (hl),a			;a63c   ; nuevas
	jp objeto_ensena		;a63d   ; se ensena
dinero_y_variables:		; Rutina 2: el dinero (0xA661) y las variables 0x20A7/0x20A8 = 0xC092/0xC094
	call dinero_suma		;a640   ; el dinero
	ld de,020a7h		;a643   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(0c092h)		;a646   ; A = el valor (pon_variable)
	call 018e1h		;a649   ; -> motor pon_variable
	ld de,020a8h		;a64c   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(0c094h)		;a64f   ; A = el valor (pon_variable)
	call 018e1h		;a652   ; -> motor pon_variable
	ret			;a655   ; vuelve
variables_dos:		; Las variables DE y DE + 1 = los dos bytes de BC
	ld a,(bc)			;a656   ; A = el valor (pon_variable)
	call 018e1h		;a657   ; -> motor pon_variable | a la variable DE
	inc de			;a65a   ; la siguiente
	inc bc			;a65b   ; el segundo byte
	ld a,(bc)			;a65c   ; A = el valor (pon_variable)
	call 018e1h		;a65d   ; -> motor pon_variable | a la variable
	ret			;a660   ; vuelve
dinero_suma:		; Rutina 3: la variable 0x20A5 = 3, el texto 0xA746, el dinero + (0xC094, 0xC092) hasta 0xFFFF (lleno: la variable 0x20A5 = 0 y el sonido 0x92; si no, el 0x87) y el dinero a las variables 0x208D/0x208E
	ld a,003h		;a661   ; A = el valor (pon_variable)
	ld de,020a5h		;a663   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a666   ; -> motor pon_variable
	ld de,0a746h		;a669   ; el texto
	call 01ab4h		;a66c   ; -> motor L_1AB4 | se escribe
	ld a,(0c092h)		;a66f   ; lo que se suma: bajo...
	ld e,a			;a672   ; E
	ld a,(0c094h)		;a673   ; ...alto
	ld d,a			;a676
	ld hl,(0ce8dh)		;a677   ; HL = 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld a,087h		;a67a   ; el sonido 0x87
	add hl,de			;a67c   ; + lo que se suma
	jr nc,L_A68B		;a67d   ; sin pasarse
	ld hl,0ffffh		;a67f   ; 0xFFFF
	xor a			;a682   ; A = el valor (pon_variable)
	ld de,020a5h		;a683   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	call 018e1h		;a686   ; -> motor pon_variable
	ld a,092h		;a689   ; el sonido 0x92
L_A68B:
	call 00257h		;a68b   ; -> motor L_0257 | se pide
	ld (0ce8dh),hl		;a68e   ; 0xCE8D dinero = HL (el dinero (16 bits y uno mas))
	ld bc,0ce8dh		;a691   ; BC apunta a 0xCE8D dinero (el dinero (16 bits y uno mas))
	ld de,0208dh		;a694   ; a las variables 0x208D y 0x208E
	call variables_dos		;a697   ; se ponen
	ret			;a69a   ; vuelve
armas_recarga:		; Rutina 4: las tres armas que lleva (0xC150) con la municion al maximo (0xA6AF) y el sonido 0x87
	ld b,003h		;a69b   ; 3
	ld hl,0c150h		;a69d   ; las armas
L_A6A0:
	push bc			;a6a0   ; se guardan
	push hl			;a6a1
	call arma_al_maximo		;a6a2   ; esta
	pop hl			;a6a5   ; se recuperan
	pop bc			;a6a6
	inc hl			;a6a7   ; la siguiente
	djnz L_A6A0		;a6a8   ; quedan
	ld a,087h		;a6aa   ; el sonido 0x87
	jp 00257h		;a6ac   ; -> motor L_0257 | se pide
arma_al_maximo:		; Si la casilla HL tiene un arma: su municion (+1/+2 de su entrada) = el maximo (0x3549)
	ld a,(hl)			;a6af   ; el objeto
	cp 0ffh		;a6b0   ; vacia?
	ret z			;a6b2   ; si
	cp 00ch		;a6b3   ; un arma?
	ret nc			;a6b5   ; no
	push af			;a6b6   ; se guarda
	call 03531h		;a6b7   ; -> motor entrada_c3a0 | su entrada
	inc hl			;a6ba   ; +1
	pop af			;a6bb   ; el objeto
	push hl			;a6bc   ; se guarda
	call 03549h		;a6bd   ; -> motor L_3549 | HL = el maximo
	ld c,l			;a6c0   ; C
	ld b,h			;a6c1   ; B
	pop hl			;a6c2   ; +1
	ld (hl),c			;a6c3   ; la municion
	inc hl			;a6c4   ; +2
	ld (hl),b			;a6c5   ; al maximo
	ret			;a6c6   ; vuelve
rutina_c218:		; Rutina 5: 0xC218 = 0
	xor a			;a6c7   ; 0
	ld (0c218h),a		;a6c8   ; 0xC218 = 0
	ret			;a6cb   ; vuelve
tiene_15:		; Rutina 6: la bandera 0x1323 = 1 si tiene el objeto 0x15, 0 si no
	ld a,015h		;a6cc   ; el 0x15
	call tiene		;a6ce   ; lo tiene?
	ld a,001h		;a6d1   ; 1
	jr nc,L_A6D6		;a6d3   ; si
	xor a			;a6d5   ; 0
L_A6D6:
	ld de,01323h		;a6d6   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	jp 018e1h		;a6d9   ; -> motor pon_variable | la bandera 0x1323
prueba_quita:		; 0x8045: quita la prueba 0xC090 (0x19-0x22): +0 y +1 de su entrada a 0
	ei			;a6dc   ; interrupciones
	ld a,(0c090h)		;a6dd   ; la prueba
	cp 019h		;a6e0   ; menos de 0x19?
	ret c			;a6e2   ; no es prueba
	cp 023h		;a6e3   ; 0x23 o mas?
	ret nc			;a6e5   ; no es prueba
	call 03531h		;a6e6   ; -> motor entrada_c3a0 | su entrada
	ld (hl),000h		;a6e9   ; no la tiene
	inc hl			;a6eb   ; +1
	ld (hl),000h		;a6ec   ; a 0
	ret			;a6ee   ; vuelve
objeto_ensena_p:		; 0x8048: ensena el objeto 0xC090 (menos de 0x23)
	ei			;a6ef   ; interrupciones
	ld a,(0c090h)		;a6f0   ; el objeto
	cp 023h		;a6f3   ; 0x23 o mas?
	ret nc			;a6f5   ; nada
	ld (0d680h),a		;a6f6   ; 0xD680 = el objeto
objeto_ensena:		; El texto 0xA74E, el sonido (0x87 si la variable 0x20A5 no es 0, 0x92 si es 0), el dibujo del objeto 0xD680 (24 x 16 las armas, 16 x 16 lo demas) en (0xA9, 0x11) con su marco (color 5) y 30 cuadros de espera
	ld de,0a74eh		;a6f9   ; el texto
	call 01ab4h		;a6fc   ; -> motor L_1AB4 | se escribe
	ld de,020a5h		;a6ff   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a702   ; -> motor lee_variable | la variable 0x20A5
	or a			;a705   ; 0?
	ld a,087h		;a706   ; el sonido 0x87
	jr nz,L_A70C		;a708   ; no
	ld a,092h		;a70a   ; el sonido 0x92
L_A70C:
	call 00257h		;a70c   ; -> motor L_0257 | se pide
	ld a,(0d680h)		;a70f   ; el objeto
	ld bc,01810h		;a712   ; 24 x 16
	cp 00ch		;a715   ; un arma?
	jr c,L_A71B		;a717   ; si
	ld b,010h		;a719   ; 16 x 16
L_A71B:
	call 0353bh		;a71b   ; -> motor L_353B | HL = su dibujo
	ld de,011a9h		;a71e   ; en (0xA9, 0x11)
	ld a,(0c028h)		;a721   ; la pagina...
	add a,a			;a724   ; ...a los bits 4-5
	add a,a			;a725
	add a,a			;a726
	add a,a			;a727
	and 030h		;a728   ; solo esos
	or 0c8h		;a72a   ; A = paginas y operacion logica (copia_lmmm)
	push de			;a72c   ; se guardan
	push bc			;a72d
	call 00f92h		;a72e   ; -> motor copia_lmmm_nucleo | se copia
	pop de			;a731   ; DE = el tamano
	pop hl			;a732   ; HL = el sitio
	inc d			;a733   ; dos mas...
	inc d			;a734
	inc e			;a735   ; ...de ancho y alto
	inc e			;a736
	dec h			;a737   ; un punto antes...
	dec l			;a738   ; ...en x e y
	ld a,(0c028h)		;a739   ; A = la pagina (marco)
	ld c,005h		;a73c   ; C = color (marco)
	call 00ea2h		;a73e   ; -> motor marco_nucleo | el marco
	ld a,01eh		;a741   ; A = cuadros que se espera (espera_n)
	jp 005a6h		;a743   ; -> motor espera_n_m | espera

; ----------------------------------------------------------------------
; DATOS textos_objeto: Los textos 0xA746 y 0xA74E: ordenes 0xFF del texto
;   (pausas y avisos)
;   0xa746..0xa758  (18 bytes)
DATA_textos_objeto:
	defb 0ffh,009h,0ffh,00fh,0ffh,006h,0ffh,000h,0ffh,009h,0ffh,006h,0ffh,00ah,000h,004h	; a746  ................
	defb 0ffh,000h	; a756

; ======================================================================
; CODIGO 0xa758..0xa802  (170 bytes)
; ======================================================================


armas_fuera:		; 0x8054: las 22 entradas de objetos de 0xC3A0 (8 bytes) con +0 = 1 pasan a 2, y las casillas de armas y opciones a 0xFF (vacias)
	ld b,016h		;a758   ; 22
	ld hl,0c3a0h		;a75a   ; los objetos
L_A75D:
	ld a,(hl)			;a75d   ; +0
	cp 001h		;a75e   ; 1?
	jr nz,L_A764		;a760   ; no
	ld (hl),002h		;a762   ; 2
L_A764:
	ld a,008h		;a764   ; A = lo que se suma a HL (suma_a_hl)
	call 009f5h		;a766   ; -> motor suma_a_hl_m | ...+8
	djnz L_A75D		;a769   ; quedan
	ld hl,0c150h		;a76b   ; las armas
	call tres_vacias		;a76e   ; vacias
	ld hl,0c155h		;a771   ; las opciones
tres_vacias:		; 3 bytes de HL a 0xFF
	ld b,003h		;a774   ; 3
L_A776:
	ld (hl),0ffh		;a776   ; 0xFF
	inc hl			;a778   ; siguiente
	djnz L_A776		;a779   ; quedan
	ret			;a77b   ; vuelve
objeto_caja:		; 0x805A: un objeto de una caja (bandera 0x1200 + 0xC094): si ya se cogio, 0x311A con 0xC092; si no, la bandera, los datos de 0xC090 reordenados para 0xA4D1 (lo recibe), el texto de lo recibido (tabla 0xA802 por la variable 0x20A5) y 0x311A con 0xC098
	ei			;a77c   ; interrupciones
	ld a,(0c090h)		;a77d   ; 0xC090
	cp 0ffh		;a780   ; 0xFF?
	jr z,L_A787		;a782   ; si
	call 0311ah		;a784   ; -> motor L_311A | 0x311A
L_A787:
	ld a,(0c094h)		;a787   ; la caja
	ld de,01200h		;a78a   ; las banderas 0x1200...
	call 009fah		;a78d   ; -> motor suma_a_de_m | ...+ la caja
	call 018c4h		;a790   ; -> motor lee_variable | cogida?
	or a			;a793   ; puesta?
	jr nz,L_A7ED		;a794   ; si
	ld a,001h		;a796   ; A = el valor (pon_variable)
	call 018e1h		;a798   ; -> motor pon_variable | la bandera a 1
	ld ix,0c090h		;a79b   ; los datos
	ld a,(ix+002h)		;a79f   ; 0xC092
	ld b,(ix+004h)		;a7a2   ; 0xC094
	ld c,(ix+006h)		;a7a5   ; 0xC096
	ld d,(ix+008h)		;a7a8   ; 0xC098
	ld e,(ix+00ah)		;a7ab   ; 0xC09A
	ld (ix+000h),c		;a7ae   ; 0xC090 = 0xC096
	ld (ix+002h),d		;a7b1   ; 0xC092 = 0xC098
	ld (ix+004h),e		;a7b4   ; 0xC094 = 0xC09A
	ld (ix+008h),a		;a7b7   ; 0xC098 = 0xC092
	ld (ix+00ah),b		;a7ba   ; 0xC09A = 0xC094
	call objeto_recibe		;a7bd   ; lo recibe
	ld de,020a5h		;a7c0   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a7c3   ; -> motor lee_variable
	and 003h		;a7c6   ; 0 a 3
	call z,caja_vuelve		;a7c8   ; 0: la bandera de 0xC09A a 0
	ld hl,0a802h		;a7cb   ; los textos
	call 00a28h		;a7ce   ; -> motor palabra_a_de | DE = el suyo
	ld a,002h		;a7d1   ; 2
	ld (0c0d2h),a		;a7d3   ; 0xC0D2 = 2
	ld (0c0cdh),a		;a7d6   ; 0xC0CD = 2
	call 01ab4h		;a7d9   ; -> motor L_1AB4 | se escribe
	xor a			;a7dc   ; 0
	ld (0c0d2h),a		;a7dd   ; 0xC0D2 = 0
	ld (0c0cdh),a		;a7e0   ; 0xC0CD = 0
	ld a,(0c098h)		;a7e3   ; 0xC098
L_A7E6:
	cp 0ffh		;a7e6   ; 0xFF?
	ret z			;a7e8   ; si: vuelve
	call 0311ah		;a7e9   ; -> motor L_311A | 0x311A
	ret			;a7ec   ; vuelve
L_A7ED:
	ld a,(0c092h)		;a7ed   ; 0xC092
	jr L_A7E6		;a7f0   ; y sigue
caja_vuelve:		; La bandera 0x1200 + 0xC09A a 0 (la caja se puede volver a abrir)
	push af			;a7f2   ; se guarda
	ld a,(0c09ah)		;a7f3   ; 0xC09A
	ld de,01200h		;a7f6   ; las banderas 0x1200...
	call 009fah		;a7f9   ; -> motor suma_a_de_m | ...+ 0xC09A
	xor a			;a7fc   ; A = el valor (pon_variable)
	call 018e1h		;a7fd   ; -> motor pon_variable | la bandera a 0
	pop af			;a800   ; A
	ret			;a801   ; vuelve

; ----------------------------------------------------------------------
; DATOS textos_caja: Los 4 textos de lo recibido (tabla de 4 palabras por la
;   variable 0x20A5)
;   0xa802..0xa89a  (152 bytes)
DATA_textos_caja:
	defb 00ah,0a8h,02eh,0a8h,057h,0a8h,079h,0a8h,0ffh,020h,005h,0ffh,01fh,004h,0f0h,0ach	; a802  ....W.y.. ......
	defb 0e1h,0c4h,0fdh,0ach,086h,0fch,080h,0e6h,0feh,096h,076h,0fah,096h,086h,092h,081h	; a812  ..........v.....
	defb 0a1h,0fbh,0f1h,0ffh,003h,0ffh,01dh,0ffh,020h,001h,0ffh,000h,0ffh,020h,005h,0ffh	; a822  ........ .... ..
	defb 01fh,004h,0f0h,0ffh,012h,0a6h,020h,020h,08fh,0fch,0a1h,08ch,0aeh,0c2h,0d3h,0b1h	; a832  ......  ........
	defb 0fch,0ech,0a0h,0fah,020h,021h,07fh,092h,07fh,083h,0fbh,0f1h,0ffh,003h,0ffh,01dh	; a842  .... !..........
	defb 0ffh,020h,001h,0ffh,000h,0ffh,020h,005h,0ffh,01fh,004h,0f0h,0b2h,0b7h,0d2h,0a0h	; a852  . .... .........
	defb 0fah,0ffh,012h,0a6h,020h,0b4h,020h,021h,07fh,092h,07fh,083h,0fbh,0f1h,0ffh,003h	; a862  .... . !........
	defb 0ffh,01dh,0ffh,020h,001h,0ffh,000h,0ffh,020h,005h,0ffh,01fh,004h,0f0h,078h,001h	; a872  ... .... .....x.
	defb 0e2h,0ffh,018h,0a7h,020h,0a0h,0fah,020h,021h,07fh,092h,07fh,083h,0fbh,0f1h,0ffh	; a882  .... .. !.......
	defb 003h,0ffh,01dh,0ffh,020h,001h,0ffh,000h	; a892  .... ...

; ======================================================================
; CODIGO 0xa89a..0xa8a5  (11 bytes)
; ======================================================================


valor_de_12:		; 0x8063: A = el byte A (menos de 12; si no, el 0) de la tabla 0xA8A5
	cp 00ch		;a89a   ; 12 o mas?
	jr c,L_A89F		;a89c   ; no
	xor a			;a89e   ; 0
L_A89F:
	ld hl,0a8a5h		;a89f   ; la tabla
	jp 00a09h		;a8a2   ; -> motor byte_de_tabla_m | A = su byte

; ----------------------------------------------------------------------
; DATOS tabla_a8a5: 12 valores: 4, 6, 10, 12, 20, 24, 30, 40, 48, 60, 70, 90
;   0xa8a5..0xa8b1  (12 bytes)
DATA_tabla_a8a5:
	defb 004h,006h,00ah,00ch,014h,018h,01eh,028h,030h,03ch,046h,05ah	; a8a5  .......(0<FZ

; ======================================================================
; CODIGO 0xa8b1..0xa8f3  (66 bytes)
; ======================================================================


fin_partida:		; 0x8066 (estado 6): la pagina 0, la pantalla apagada, 0x2C54, la musica 0x2E, "GAME OVER" (0xA8EA), la pantalla, 0x3051, el texto del nombre (0xA928), el otro texto (0xA8E5) y espera al disparo o GRAPH
	call 0328dh		;a8b1   ; -> motor vuelve_pagina0 | la pagina 0
	ld a,(0c028h)		;a8b4   ; la que se ve
	ld (0c160h),a		;a8b7   ; 0xC160 pagina_cifras = A (la pagina donde se escriben las cifras)
	ld (0c0b7h),a		;a8ba   ; 0xC0B7
	call 03034h		;a8bd   ; -> motor L_3034 | 0x3034
	call 00ce6h		;a8c0   ; -> motor pantalla_off_m | la pantalla apagada
	call 02c54h		;a8c3   ; -> motor L_2C54 | 0x2C54
	call 00dc2h		;a8c6   ; -> motor L_0DC2 | espera al VDP
	ld a,02eh		;a8c9   ; la musica 0x2E
	call 00257h		;a8cb   ; -> motor L_0257 | se pide
	call texto_game_over		;a8ce   ; GAME OVER
	call 00ccch		;a8d1   ; -> motor pantalla_on_m | la pantalla encendida
	call 03051h		;a8d4   ; -> motor fundido_quita | 0x3051
	call fin_nombre		;a8d7   ; el nombre
	call texto_a8ff		;a8da   ; el otro texto
L_A8DD:
	call 00b81h		;a8dd   ; -> motor lee_mandos_m | los mandos
	and 030h		;a8e0   ; disparo o GRAPH?
	jr z,L_A8DD		;a8e2   ; espera
	ret			;a8e4   ; vuelve
texto_a8ff:		; El texto 0xA8FF (0x37D9)
	ld hl,0a8ffh		;a8e5   ; el texto
	jr rotulo		;a8e8   ; se escribe
texto_game_over:		; El texto 0xA8F3: GAME OVER
	ld hl,0a8f3h		;a8ea   ; el texto
rotulo:		; Escribe el rotulo HL con B = 1 y C = 15 (0x37D9)
	ld bc,0010fh		;a8ed   ; B = 1, C = 15
	jp 037d9h		;a8f0   ; -> motor L_37D9 | se escribe

; ----------------------------------------------------------------------
; DATOS textos_fin: "GAME OVER" (posicion 0x5C, 0x30) y los otros rotulos del
;   final de la partida en la letra del juego
;   0xa8f3..0xa928  (53 bytes)
DATA_textos_fin:
	defb 05ch,030h,060h,05ah,066h,05eh,0feh,068h,06fh,05eh,06bh,0ffh,058h,0a8h,069h,06eh	; a8f3  \0`Zf^.ho^k.X.in
	defb 06ch,061h,0feh,06ch,069h,05ah,05ch,05eh,0ffh,0ffh,020h,005h,0ffh,01fh,004h,0ffh	; a903  la.liZ\^.. .....
	defb 004h,0e7h,0b6h,0ech,0beh,0fch,0ffh,000h,07fh,0fch,0a8h,0a1h,07fh,0a9h,07bh,07fh	; a913  ..............{.
	defb 092h,07fh,083h,0ffh,000h	; a923

; ======================================================================
; CODIGO 0xa928..0xa986  (94 bytes)
; ======================================================================


fin_nombre:		; Sin la bandera 0x111E: con la bandera 0x10B9 puesta mientras, escribe los dos textos de 0xA90C y 0xA91B centrados por el largo del nombre (0xA964)
	ld de,0111eh		;a928   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;a92b   ; -> motor lee_variable
	or a			;a92e   ; puesta?
	ret nz			;a92f   ; si: nada
	ld de,010b9h		;a930   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,001h		;a933   ; A = el valor (pon_variable)
	call 018e1h		;a935   ; -> motor pon_variable
	call nombre_centra		;a938   ; donde empieza
	ld d,a			;a93b   ; D = x
	ld e,058h		;a93c   ; E = y
	ld bc,0050fh		;a93e   ; 5 y 15
	ld hl,0a90ch		;a941   ; el texto
	exx			;a944   ; los alternos
	ld hl,0f001h		;a945   ; 0xF001
	exx			;a948   ; los normales
	call 01a6eh		;a949   ; -> motor texto_empieza_m | se escribe
	ld hl,0a91bh		;a94c   ; el otro
	ld de,05668h		;a94f   ; en (0x56, 0x68)
	ld bc,0050fh		;a952   ; 5 y 15
	exx			;a955   ; los alternos
	ld hl,0f001h		;a956   ; 0xF001
	exx			;a959   ; los normales
	call 01a6eh		;a95a   ; -> motor texto_empieza_m | se escribe
	ld de,010b9h		;a95d   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	xor a			;a960   ; A = el valor (pon_variable)
	jp 018e1h		;a961   ; -> motor pon_variable
nombre_centra:		; A = la x para centrar el nombre del jugador (0xDD11): 4 puntos por letra 0xFC/0xFD, 8 por las demas
	ld hl,0dd11h		;a964   ; el nombre
	ld b,000h		;a967   ; B = 0
L_A969:
	ld a,(hl)			;a969   ; la letra
	inc hl			;a96a   ; siguiente
	cp 0ffh		;a96b   ; 0xFF: el final?
	jr z,L_A97D		;a96d   ; si
	sub 0fch		;a96f   ; 0xFC...
	cp 002h		;a971   ; ...o 0xFD?
	ld a,004h		;a973   ; 4
	jr c,L_A979		;a975   ; si
	ld a,008h		;a977   ; 8
L_A979:
	add a,b			;a979   ; + el ancho
	ld b,a			;a97a   ; B
	jr L_A969		;a97b   ; la siguiente
L_A97D:
	ld a,b			;a97d   ; el ancho
	add a,024h		;a97e   ; + 36
	rrca			;a980   ; / 2
	sub 080h		;a981   ; - 128
	neg		;a983   ; al reves: 128 - la mitad
	ret			;a985   ; vuelve

; ----------------------------------------------------------------------
; DATOS ceros_A986: 1146 bytes a cero: el resto del fichero hasta 0xAE00
;   (donde se lee el fichero de la sala)
;   0xa986..0xae00  (1146 bytes)
DATA_ceros_A986:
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
