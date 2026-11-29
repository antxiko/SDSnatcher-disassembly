; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - ev8A (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x60e1  (225 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  Acontecimiento 0x8A: la pantalla de equipar (WEAPON STOCKER / EQUIPMENT SELECT): armas u opciones a las tres ranuras (0xC150-0xC152 y 0xC155-0xC157)  =====
; ----------------------------------------------------------------------
ev8A_entra_1:		; Entrada 1: no hace nada (ei y vuelve)
	ei			;6000
	jp L_6008		;6001
ev8A_entra_2:		; Entrada 2: la pantalla de equipar (0x600A)
	ei			;6004
	jp ev8A_equipar		;6005
L_6008:
	ei			;6008
	ret			;6009
ev8A_equipar:		; Borra 0xC800-0xC8FF y 0xC170-0xC177, la franja de abajo, y el menu GUN / OPTION / END (0x6033) hasta END o GRAPH (0x60D4)
	ei			;600a
	call ev8A_borra_c800		;600b   ; 0xC800-0xC8FF a 0
	xor a			;600e   ; 0
	ld hl,0c170h		;600f   ; 0xC170...
	ld de,0c171h		;6012   ; DE = HL + 1
	ld bc,00007h		;6015   ; ...8 bytes
	ldir		;6018   ; a 0
	ld a,(0c028h)		;601a   ; la pagina que se ve
	ld (0c160h),a		;601d   ; la de las cifras
	call 032aah		;6020   ; -> motor L_32AA | 0x32AA
	ld hl,00058h		;6023   ; HL = el sitio (x, y) (rellena)
	ld bc,00020h		;6026   ; BC = ancho x alto (rellena)
	ld a,022h		;6029   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;602b   ; D = la pagina (rellena)
	call 00ed0h		;602d   ; -> motor rellena | se rellena
	call 020d7h		;6030   ; -> motor L_20D7 | el texto 0x20E3
ev8A_menu:		; La ventana, los titulos 0x60E1 y 0x60F6, el menu de 0x6109 (0x64E8); GUN o OPTION: la lista (0x61D1), las ranuras y la ficha; luego el cursor (0x6097)
	call 01d17h		;6033   ; -> motor L_1D17 | la ventana
	call 00dc2h		;6036   ; -> motor L_0DC2 | espera al VDP
	ld hl,060e1h		;6039   ; WEAPON STOCKER
	call 037d6h		;603c   ; -> motor L_37D6 | se escribe
	ld hl,060f6h		;603f   ; EQUIPMENT SELECT
	ld bc,00502h		;6042   ; colores
	call 037d9h		;6045   ; -> motor L_37D9 | se escribe
	ld hl,06109h		;6048   ; GUN / OPTION / END
	ld de,040bch		;604b   ; el sitio
	ld b,003h		;604e   ; 3 entradas
	ld c,080h		;6050   ; el ancho
	call ev8A_menu_elige		;6052   ; el menu
	ld a,(0c800h)		;6055   ; lo elegido
	cp 002h		;6058   ; END?
	jp nc,ev8A_sale		;605a   ; si: sale
	ld hl,0612ah		;605d   ; el cursor de las armas
	or a			;6060   ; GUN?
	jr z,L_6066		;6061   ; si
	ld hl,0613ch		;6063   ; el de las opciones
L_6066:
	call 0804bh		;6066   ; -> partida L_804B | el cursor de la partida
	call ev8A_lista		;6069   ; la lista
	xor a			;606c   ; 0
	ld (0c170h),a		;606d   ; el cursor
	ld (0c171h),a		;6070   ; el de antes
	ld (0c0c9h),a		;6073   ; el objeto
	call ev8A_cursor_pinta		;6076   ; el cursor se pinta
	ld a,(0c800h)		;6079   ; lo elegido
	and 001h		;607c   ; OPTION?
	ld hl,06151h		;607e   ; los vecinos de las armas
	jr z,L_608B		;6081   ; no
	ld hl,06185h		;6083   ; los de las opciones
	ld a,00ch		;6086   ; la primera opcion
	ld (0c0c9h),a		;6088   ; el objeto
L_608B:
	ld (0c174h),hl		;608b   ; 0xC174
	call ev8A_ranuras_pinta		;608e   ; las ranuras
	call ev8A_marcas		;6091   ; las marcas
	call ev8A_ficha		;6094   ; la ficha
ev8A_cursor:		; Cada cuadro el parpadeo (0x62ED) y el cursor de la partida (0x804E): B = 1 elige (0x60B0), 2 vuelve al menu (0x60CB); si se mueve, el cursor y la ficha
	call ev8A_parpadeo		;6097   ; el parpadeo
	call ev8A_marcas		;609a   ; las marcas
	call 0804eh		;609d   ; -> partida L_804E | el cursor
	jr nc,ev8A_cursor		;60a0   ; nada: otra
	dec b			;60a2   ; 1?
	jr z,ev8A_elige		;60a3   ; elige
	dec b			;60a5   ; 2?
	jr z,ev8A_al_menu		;60a6   ; vuelve
	call ev8A_cursor_pinta		;60a8   ; el cursor se pinta
	call ev8A_ficha		;60ab   ; la ficha
	jr ev8A_cursor		;60ae   ; otra
ev8A_elige:		; En la ultima casilla (0xC811) vuelve al menu; si no, pone o quita el objeto (0x63D5), ordena las ranuras y las repinta
	ld a,(0c170h)		;60b0   ; el cursor
	ld b,a			;60b3   ; B
	ld a,(0c811h)		;60b4   ; la ultima
	cp b			;60b7   ; es ella?
	jr z,ev8A_al_menu		;60b8   ; si: al menu
	call ev8A_pon_o_quita		;60ba   ; pone o quita
	call ev8A_ordena		;60bd   ; ordena
	call ev8A_ranuras_pinta		;60c0   ; las ranuras
	call ev8A_marcas		;60c3   ; las marcas
	call ev8A_ficha		;60c6   ; la ficha
	jr ev8A_cursor		;60c9   ; otra
ev8A_al_menu:		; La ventana y la pantalla de antes (0x61B1); otra vez el menu
	call 01d17h		;60cb   ; -> motor L_1D17 | la ventana
	call ev8A_restaura		;60ce   ; la pantalla de antes
	jp ev8A_menu		;60d1   ; el menu
ev8A_sale:		; La pantalla de antes, borra los bloques, el texto 0x20E9 y un cuadro
	call ev8A_restaura		;60d4   ; la pantalla de antes
	call 032d2h		;60d7   ; -> motor bloques_borra | los bloques
	call 020ddh		;60da   ; -> motor L_20DD | el texto 0x20E9
	call 005bdh		;60dd   ; -> motor espera_cuadro_m | un cuadro
	ret			;60e0   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev8A_titulos: WEAPON STOCKER y EQUIPMENT SELECT en la letra del juego
;   (dos bytes de sitio delante)
;   0x60e1..0x6109  (40 bytes)
DATA_ev8A_titulos:
	defb 038h,0a8h,0ech,0feh,070h,05eh,05ah,069h,068h,067h,0feh,06ch,06dh,068h,05ch,064h	; 60e1  8...p^Zihg.lmh\d
	defb 05eh,06bh,0feh,0ech,0ffh,040h,0b2h,05eh,06ah,06eh,062h,069h,066h,05eh,067h,06dh	; 60f1  ^k...@.^jnbif^gm
	defb 0feh,06ch,05eh,065h,05eh,05ch,06dh,0ffh	; 6101  .l^e^\m.

; ----------------------------------------------------------------------
; DATOS ev8A_menu_textos: Las 4 palabras del menu (0x6111 GUN, 0x6118 OPTION,
;   0x6122 END, 0x6128 vacia) y sus textos
;   0x6109..0x612a  (33 bytes)
DATA_ev8A_menu_textos:
	defb 011h,061h,018h,061h,022h,061h,028h,061h,040h,0bch,060h,06eh,067h,0feh,0ffh,068h	; 6109  .a.a"a(a@.`ng..h
	defb 0bch,068h,069h,06dh,062h,068h,067h,0feh,0ffh,0a8h,0bch,05eh,067h,05dh,0ffh,0ffh	; 6119  .himbhg....^g]..
	defb 0ffh	; 6129

; ----------------------------------------------------------------------
; DATOS ev8A_cursores: Los dos cursores que se dan a 0x804B: 0x612A armas,
;   0x613C opciones
;   0x612a..0x6151  (39 bytes)
DATA_ev8A_cursores:
	defb 010h,028h,080h,0b0h,06ch,018h,0ech,060h,06eh,067h,0ech,000h,030h,07ch,05eh,067h	; 612a  .(..l..`ng..0|^g
	defb 05dh,0ffh,018h,040h,06ch,080h,060h,020h,0ech,068h,069h,06dh,062h,068h,067h,0ech	; 613a  ]..@l.` .himbhg.
	defb 000h,070h,070h,05eh,067h,05dh,0ffh	; 614a

; ----------------------------------------------------------------------
; DATOS ev8A_vecinos: Por casilla, 4 bytes con la casilla de al lado en cada
;   direccion: 0x6151 armas (13 casillas), 0x6185 opciones (11)
;   0x6151..0x61b1  (96 bytes)
DATA_ev8A_vecinos:
	defb 00ch,003h,002h,001h,00ah,004h,000h,002h,00bh,005h,001h,000h,000h,006h,005h,004h	; 6151  ................
	defb 001h,007h,003h,005h,002h,008h,004h,003h,003h,009h,008h,007h,004h,00ah,006h,008h	; 6161  ................
	defb 005h,00bh,007h,006h,006h,00ch,00bh,00ah,007h,001h,009h,00bh,008h,002h,00ah,009h	; 6171  ................
	defb 009h,000h,00ch,00ch,009h,003h,002h,001h,00ah,004h,000h,002h,008h,005h,001h,000h	; 6181  ................
	defb 000h,006h,005h,004h,001h,007h,003h,005h,002h,008h,004h,003h,003h,009h,008h,007h	; 6191  ................
	defb 004h,00ah,006h,008h,005h,002h,007h,006h,006h,000h,00ah,00ah,007h,001h,009h,009h	; 61a1  ................

; ======================================================================
; CODIGO 0x61b1..0x62e1  (304 bytes)
; ======================================================================


ev8A_restaura:		; HMMM de 240 x 144 en (8, 8) de la otra pagina a la que se ve, y espera al VDP y un cuadro
	ld a,(0c028h)		;61b1   ; la que se ve
	and 001h		;61b4   ; 0 o 1
	push af			;61b6   ; se guarda
	add a,a			;61b7   ; x 4...
	add a,a			;61b8   ; ...destino
	ld b,a			;61b9   ; B
	pop af			;61ba   ; la que se ve
	xor 001h		;61bb   ; la otra: fuente
	or b			;61bd   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;61be   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;61c1   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;61c4   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;61c7   ; -> motor copia_hmmm_nucleo | HMMM
	call 00dc2h		;61ca   ; -> motor L_0DC2 | espera al VDP
	call 005bdh		;61cd   ; -> motor espera_cuadro_m | un cuadro
	ret			;61d0   ; vuelve
ev8A_lista:		; 12 armas (sitios 0x64AA) o 10 opciones (0x64C4): 0xC811 = cuantas, 0xC808 = los sitios; pinta cada casilla (0x61FB)
	ld b,00ch		;61d1   ; 12 armas
	ld de,064aah		;61d3   ; sus sitios
	ld a,(0c800h)		;61d6   ; lo elegido
	and 001h		;61d9   ; OPTION?
	jr z,L_61E2		;61db   ; no
	ld b,00ah		;61dd   ; 10 opciones
	ld de,064c4h		;61df   ; sus sitios
L_61E2:
	ld a,b			;61e2   ; cuantas
	ld (0c811h),a		;61e3   ; 0xC811
	ld (0c808h),de		;61e6   ; 0xC808
	ld c,b			;61ea   ; C
L_61EB:
	push bc			;61eb
	ld a,c			;61ec   ; la casilla...
	sub b			;61ed   ; ...C - B
	ld (0c170h),a		;61ee   ; el cursor
	call ev8A_objeto		;61f1   ; su objeto
	call ev8A_casilla		;61f4   ; se pinta
	pop bc			;61f7   ; BC
	djnz L_61EB		;61f8   ; otra
	ret			;61fa   ; vuelve
ev8A_casilla:		; La casilla del objeto 0xC0C9: si lo tiene (1 o 2), su figura y la cuenta (0x6206); con 0, vacia (0x6241)
	call 03531h		;61fb   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;61fe   ; el estado
	cp 002h		;61ff   ; 2?
	jr z,ev8A_figura		;6201   ; si
	or a			;6203   ; 0?
	jr z,ev8A_vacia		;6204   ; si: vacia
ev8A_figura:		; La figura del objeto (0x353B) en su casilla y debajo la cuenta (+1/+2) en decimal: 3 cifras en las armas, 2 en las opciones
	call ev8A_sitio		;6206   ; el sitio y el tamano
	ld a,(0c0c9h)		;6209   ; el objeto
	call 0353bh		;620c   ; -> motor L_353B | de donde
	call ev8A_copia		;620f   ; se copia
	push bc			;6212   ; se guardan
	push de			;6213
	ld a,(0c0c9h)		;6214   ; el objeto
	call 03531h		;6217   ; -> motor entrada_c3a0 | su entrada
	inc hl			;621a   ; +1
	ld e,(hl)			;621b   ; el bajo
	inc hl			;621c   ; +2
	ld d,(hl)			;621d   ; el alto
	call 00b68h		;621e   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6221   ; E
	ld (0c80ah),a		;6222   ; 0xC80A
	ld a,d			;6225   ; D
	ld (0c80bh),a		;6226   ; 0xC80B
	pop de			;6229   ; el sitio
	ex de,hl			;622a   ; a HL
	pop bc			;622b   ; BC
	ld c,008h		;622c   ; + ancho, + 8...
	add hl,bc			;622e   ; ...abajo
	ex de,hl			;622f   ; a DE
	ld hl,0c80bh		;6230   ; las cifras
	ld a,(0c0c9h)		;6233   ; el objeto
	cp 00ch		;6236   ; un arma?
	jr c,L_623E		;6238   ; si
	dec hl			;623a   ; 0xC80A
	jp 02fcfh		;623b   ; -> motor L_2FCF | 2 cifras
L_623E:
	jp 02fd4h		;623e   ; -> motor L_2FD4 | 3 cifras
ev8A_vacia:		; La casilla vacia: el hueco de (0xD8, 0x50) en las armas o (0xF0, 0x50) en las opciones
	call ev8A_sitio		;6241   ; el sitio
	ld hl,0d850h		;6244   ; el hueco
	ld a,(0c0c9h)		;6247   ; el objeto
	cp 00ch		;624a   ; un arma?
	jr c,ev8A_copia		;624c   ; si
	ld h,0f0h		;624e   ; el de las opciones
ev8A_copia:		; copia_lmmm de la pagina 3 a la que se ve (0xC8 | pagina x 16), con BC y DE guardados
	ld a,(0c028h)		;6250   ; la que se ve
	add a,a			;6253   ; x 16
	add a,a			;6254
	add a,a			;6255
	add a,a			;6256
	and 030h		;6257   ; bits 4-5
	or 0c8h		;6259   ; A = paginas y operacion logica (copia_lmmm)
	push bc			;625b   ; se guardan
	push de			;625c
	call 00f92h		;625d   ; -> motor copia_lmmm_nucleo | la copia
	pop de			;6260   ; se recuperan
	pop bc			;6261
	ret			;6262   ; vuelve
ev8A_objeto:		; 0xC0C9 = el objeto de la casilla del cursor (0x626D)
	ld a,(0c170h)		;6263   ; el cursor
	call ev8A_objeto_de		;6266   ; su objeto
	ld (0c0c9h),a		;6269   ; 0xC0C9
	ret			;626c   ; vuelve
ev8A_objeto_de:		; A = la casilla A + 0 (armas) o + 0x0C (opciones); DE = su sitio
	push af			;626d   ; se guarda
	ld hl,(0c808h)		;626e   ; los sitios
	call 00a28h		;6271   ; -> motor palabra_a_de | DE = el sitio
	ld b,000h		;6274   ; 0
	ld a,(0c800h)		;6276   ; lo elegido
	and 001h		;6279   ; OPTION?
	jr z,L_627F		;627b   ; no
	ld b,00ch		;627d   ; 0x0C
L_627F:
	pop af			;627f   ; la casilla
	add a,b			;6280   ; + B
	ret			;6281   ; vuelve
ev8A_sitio:		; DE = el sitio de la casilla del cursor; BC = 24 x 16 (armas) o 16 x 16 (opciones)
	ld a,(0c170h)		;6282   ; el cursor
L_6285:
	ld hl,(0c808h)		;6285   ; los sitios
	call 00a28h		;6288   ; -> motor palabra_a_de | DE = el sitio
	ld bc,01810h		;628b   ; 24 x 16
	ld a,(0c0c9h)		;628e   ; el objeto
	cp 00ch		;6291   ; un arma?
	ret c			;6293   ; si: vuelve
	ld b,010h		;6294   ; 16 de ancho
	ret			;6296   ; vuelve
ev8A_marcas:		; Sobre cada objeto puesto en las 3 ranuras, en su casilla, el recuadro de su ranura (0x62BC)
	ld bc,00303h		;6297   ; 3 ranuras
	ld hl,0c14fh		;629a   ; las armas - 1
	ld a,(0c800h)		;629d   ; lo elegido
	or a			;62a0   ; GUN?
	jr z,L_62A6		;62a1   ; si
	ld hl,0c154h		;62a3   ; las opciones - 1
L_62A6:
	push bc			;62a6   ; se guarda
	inc hl			;62a7   ; la ranura
	ld a,(hl)			;62a8   ; el objeto
	cp 0ffh		;62a9   ; vacia?
	jr z,L_62B8		;62ab   ; si: la siguiente
	cp 00ch		;62ad   ; una opcion?
	jr c,L_62B3		;62af   ; no
	sub 00ch		;62b1   ; - 0x0C: la casilla
L_62B3:
	push hl			;62b3   ; se guarda
	call ev8A_marca		;62b4   ; se marca
	pop hl			;62b7   ; HL
L_62B8:
	pop bc			;62b8   ; BC
	djnz L_62A6		;62b9   ; la siguiente
	ret			;62bb   ; vuelve
ev8A_marca:		; La ranura 3 - B (de 0x62E1 o 0x62E7, hecha en la pagina 3) a la casilla A
	push bc			;62bc   ; se guarda
	call L_6285		;62bd   ; DE = la casilla
	pop bc			;62c0   ; BC
	ld hl,062e1h		;62c1   ; las ranuras de las armas
	ld a,(0c800h)		;62c4   ; lo elegido
	or a			;62c7   ; GUN?
	jr z,L_62CD		;62c8   ; si
	ld hl,062e7h		;62ca   ; las de las opciones
L_62CD:
	ld a,c			;62cd   ; la ranura...
	sub b			;62ce   ; A = la entrada (palabra_de_tabla)
	call 00a10h		;62cf   ; -> motor palabra_de_tabla_m | HL = su sitio
	ld bc,01810h		;62d2   ; 24 x 16
	ld a,(0c800h)		;62d5   ; lo elegido
	or a			;62d8   ; GUN?
	jr z,L_62DD		;62d9   ; si
	ld b,010h		;62db   ; 16 de ancho
L_62DD:
	call ev8A_copia		;62dd   ; se copia
	ret			;62e0   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev8A_ranuras: Los sitios (x, y) de las 3 ranuras en la pagina 3: armas
;   (0x88, 0x60) (0xB0, 0x60) (0xD8, 0x60), opciones (0xA0, 0x60) (0xC8, 0x60)
;   (0xF0, 0x60)
;   0x62e1..0x62ed  (12 bytes)
DATA_ev8A_ranuras:
	defb 060h,088h,060h,0b0h,060h,0d8h,060h,0a0h,060h,0c8h,060h,0f0h	; 62e1  `.`.`.`.`.`.

; ======================================================================
; CODIGO 0x62ed..0x649a  (429 bytes)
; ======================================================================


ev8A_parpadeo:		; 0xC812 + 1; cada 16 cuadros las ranuras otra vez (0x62F7)
	ld hl,0c812h		;62ed   ; la cuenta
	inc (hl)			;62f0   ; + 1
	ld a,(hl)			;62f1   ; A
	ld b,a			;62f2   ; B
	and 0f0h		;62f3   ; los bits 0-3...
	cp b			;62f5   ; ...a 0?
	ret nz			;62f6   ; no: vuelve
ev8A_ranuras_pinta:		; Ordena, borra la franja (0x637E) y en la pagina 3 los 3 fondos de ranura de armas (0x649A) y de opciones (0x64A2) segun la fase (bits 4-5 de 0xC812); encima los objetos puestos (0x634E)
	call ev8A_ordena		;62f7   ; ordena
	call ev8A_franja		;62fa   ; la franja
	ld hl,0c812h		;62fd   ; la cuenta
	ld a,(hl)			;6300   ; A
	rra			;6301   ; / 16
	rra			;6302
	rra			;6303
	rra			;6304
	and 003h		;6305   ; A = la entrada (palabra_de_tabla)
	push af			;6307   ; se guarda
	ld hl,0649ah		;6308   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;630b   ; -> motor palabra_de_tabla_m | HL = el de la fase
	ld de,08860h		;630e   ; (0x88, 0x60)
	ld b,003h		;6311   ; 3
L_6313:
	push bc			;6313   ; se guarda
	ld bc,01810h		;6314   ; 24 x 16
	call ev8A_copia_38		;6317   ; se copia
	ld a,d			;631a   ; x...
	add a,028h		;631b   ; ...+ 40
	ld d,a			;631d   ; D
	pop bc			;631e   ; BC
	djnz L_6313		;631f   ; otra
	pop af			;6321   ; la fase
	ld hl,064a2h		;6322   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6325   ; -> motor palabra_de_tabla_m | HL = el de la fase
	ld de,0a060h		;6328   ; (0xA0, 0x60)
	ld b,003h		;632b   ; 3
L_632D:
	push bc			;632d   ; se guarda
	ld bc,01010h		;632e   ; 16 x 16
	call ev8A_copia_38		;6331   ; se copia
	ld a,d			;6334   ; x...
	add a,028h		;6335   ; ...+ 40
	ld d,a			;6337   ; D
	pop bc			;6338   ; BC
	djnz L_632D		;6339   ; otra
	ld hl,0c150h		;633b   ; las armas puestas
	ld de,08860h		;633e   ; (0x88, 0x60)
	ld c,000h		;6341   ; armas
	call ev8A_puestos		;6343   ; se pintan
	ld hl,0c155h		;6346   ; las opciones puestas
	ld de,0a060h		;6349   ; (0xA0, 0x60)
	ld c,001h		;634c   ; opciones
ev8A_puestos:		; Las 3 ranuras desde HL: la figura de cada objeto (0x353B) en (D, E), 40 a la derecha cada una
	ld b,003h		;634e   ; 3
L_6350:
	push bc			;6350   ; se guardan
	push de			;6351
	push hl			;6352
	ld a,(hl)			;6353   ; el objeto
	cp 0ffh		;6354   ; vacia?
	jr z,L_6369		;6356   ; si
	call 0353bh		;6358   ; -> motor L_353B | de donde
	ld a,c			;635b   ; armas
	or a			;635c   ; u opciones?
	ld bc,01810h		;635d   ; 24 x 16
	jr z,L_6364		;6360   ; armas
	ld b,010h		;6362   ; 16 de ancho
L_6364:
	ld a,0f8h		;6364   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6366   ; -> motor copia_lmmm_nucleo | se copia
L_6369:
	pop hl			;6369   ; HL
	inc hl			;636a   ; la siguiente
	pop de			;636b   ; DE
	ld a,d			;636c   ; x...
	add a,028h		;636d   ; ...+ 40
	ld d,a			;636f   ; D
	pop bc			;6370   ; BC
	djnz L_6350		;6371   ; otra
	ret			;6373   ; vuelve
ev8A_copia_38:		; copia_lmmm con A = 0x38, HL y DE guardados
	push hl			;6374   ; se guardan
	push de			;6375
	ld a,038h		;6376   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6378   ; -> motor copia_lmmm_nucleo | se copia
	pop de			;637b   ; se recuperan
	pop hl			;637c
	ret			;637d   ; vuelve
ev8A_franja:		; Rellena con 0x22 los 120 x 16 de (0x88, 0x60) en la pagina 3 (las ranuras)
	ld hl,08860h		;637e   ; HL = el sitio (x, y) (rellena)
	ld bc,07810h		;6381   ; BC = ancho x alto (rellena)
	ld a,022h		;6384   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6386   ; D = la pagina (rellena)
	call 00ed0h		;6388   ; -> motor rellena | se rellena
	ret			;638b   ; vuelve
ev8A_cursor_pinta:		; El objeto del cursor; el recuadro con color 2 en la casilla de antes (0xC171) y con color 5 en la del cursor (0xC170); un cuadro
	call ev8A_objeto		;638c   ; el objeto
	ld a,(0c171h)		;638f   ; la casilla de antes
	ld c,002h		;6392   ; color 2
	call ev8A_recuadro		;6394   ; el recuadro
	ld a,(0c170h)		;6397   ; la del cursor
	ld c,005h		;639a   ; color 5
	call ev8A_recuadro		;639c   ; el recuadro
	call 005bdh		;639f   ; -> motor espera_cuadro_m | un cuadro
	ret			;63a2   ; vuelve
ev8A_recuadro:		; El marco (0x0EA2) de la casilla A con el color C: 26 x 9 en la ultima casilla, 24 x 16 en las armas, 16 x 16 en las opciones; 2 mas de ancho y alto
	push af			;63a3   ; se guarda
	call ev8A_es_ultima		;63a4   ; la ultima?
	ld de,01a09h		;63a7   ; 26 x 9
	jr z,L_63B7		;63aa   ; si
	ld a,(0c800h)		;63ac   ; lo elegido
	ld de,01810h		;63af   ; 24 x 16
	or a			;63b2   ; GUN?
	jr z,L_63B7		;63b3   ; si
	ld d,010h		;63b5   ; 16 de ancho
L_63B7:
	pop af			;63b7   ; la casilla
	ld hl,(0c808h)		;63b8   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;63bb   ; -> motor palabra_de_tabla_m
	inc d			;63be   ; + 2...
	inc d			;63bf
	inc e			;63c0   ; ...de tamano
	inc e			;63c1
	dec h			;63c2   ; - 1...
	dec l			;63c3   ; ...de sitio
	push hl			;63c4   ; se guardan
	push de			;63c5
	ld a,(0c028h)		;63c6   ; A = la pagina (marco)
	call 00ea2h		;63c9   ; -> motor marco_nucleo | el marco
	pop de			;63cc   ; se recuperan
	pop hl			;63cd
	ret			;63ce   ; vuelve
ev8A_es_ultima:		; Z si A es la ultima casilla (0xC811)
	ld b,a			;63cf   ; B
	ld a,(0c811h)		;63d0   ; la ultima
	cp b			;63d3   ; comparadas
	ret			;63d4   ; vuelve
ev8A_pon_o_quita:		; El objeto del cursor: con 0 nada; 1 (puesto) pasa a 2 y sale de su ranura (0x63E8); 2 (sin poner) entra en una ranura libre (0x646B)
	call ev8A_objeto		;63d5   ; el objeto
	call 03531h		;63d8   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;63db   ; el estado
	or a			;63dc   ; 0?
	ret z			;63dd   ; si: vuelve
	cp 001h		;63de   ; 1?
	jr z,ev8A_quita		;63e0   ; si: lo quita
	cp 002h		;63e2   ; 2?
	jp z,ev8A_pon		;63e4   ; si: lo pone
	ret			;63e7   ; vuelve
ev8A_quita:		; Estado 2; busca su ranura (0x6410) y la deja a 0xFF; borra y repinta la casilla, el cursor, ordena y el sonido 0x65
	ld (hl),002h		;63e8   ; sin poner
	call ev8A_busca		;63ea   ; su ranura
	ret c			;63ed   ; no esta: vuelve
	ld (hl),0ffh		;63ee   ; vacia
	call ev8A_borra		;63f0   ; borra la casilla
	call ev8A_figura		;63f3   ; la figura
	call ev8A_cursor_pinta		;63f6   ; el cursor
	call ev8A_ordena		;63f9   ; ordena
	ld a,065h		;63fc   ; el sonido 0x65
	call 00257h		;63fe   ; -> motor L_0257 | se pide
	ret			;6401   ; vuelve
ev8A_borra:		; Rellena con 0x22 la casilla del cursor en la pagina que se ve
	call ev8A_sitio		;6402   ; el sitio y el tamano
	ex de,hl			;6405   ; a HL
	ld a,(0c028h)		;6406   ; la que se ve
	ld d,a			;6409   ; D = la pagina (rellena)
	ld a,022h		;640a   ; A = el byte de color (dos puntos) (rellena)
	call 00ed0h		;640c   ; -> motor rellena | se rellena
	ret			;640f   ; vuelve
ev8A_busca:		; HL = la ranura donde esta el objeto 0xC0C9 (acarreo si no esta); las dos ramas de 0x6418 dan B = 3
	call ev8A_ranuras_hl		;6410   ; las ranuras - 1
	ld a,(0c0c9h)		;6413   ; el objeto
	ld b,003h		;6416   ; 3
	cp 00ch		;6418   ; una opcion?
	jr c,L_641E		;641a   ; no
	ld b,003h		;641c   ; 3 tambien
L_641E:
	inc hl			;641e   ; la siguiente
	cp (hl)			;641f   ; es el?
	ret z			;6420   ; si: vuelve
	djnz L_641E		;6421   ; otra
	scf			;6423   ; acarreo: no esta
	ret			;6424   ; vuelve
ev8A_ranuras_hl:		; HL = 0xC14F (armas) o 0xC154 (opciones): la ranura de antes de la primera
	ld hl,0c14fh		;6425   ; armas
	ld a,(0c800h)		;6428   ; lo elegido
	or a			;642b   ; GUN?
	ret z			;642c   ; si: vuelve
	ld hl,0c154h		;642d   ; opciones
	ret			;6430   ; vuelve
ev8A_ordena:		; 4 pasadas de 0x644F sobre los 4 bytes de despues de HL (las 3 ranuras y el de detras): de menor a mayor, los huecos (0xFF) al final
	ld b,004h		;6431   ; 4 pasadas
L_6433:
	push bc			;6433   ; se guarda
	call ev8A_ranuras_hl		;6434   ; las ranuras - 1
	inc hl			;6437   ; la primera
	push hl			;6438   ; se guarda
	ld c,(hl)			;6439   ; C
	inc hl			;643a
	ld b,(hl)			;643b   ; B
	inc hl			;643c
	ld e,(hl)			;643d   ; E
	inc hl			;643e
	ld d,(hl)			;643f   ; D
	call ev8A_pasada		;6440   ; una pasada
	pop hl			;6443   ; la primera
	ld (hl),c			;6444   ; C
	inc hl			;6445
	ld (hl),b			;6446   ; B
	inc hl			;6447
	ld (hl),e			;6448   ; E
	inc hl			;6449
	ld (hl),d			;644a   ; D
	pop bc			;644b   ; BC
	djnz L_6433		;644c   ; otra
	ret			;644e   ; vuelve
ev8A_pasada:		; Una pasada de burbuja sobre C, B, E, D
	ld a,c			;644f   ; C
	cp b			;6450   ; >= B?
	call nc,ev8A_cambia_cb		;6451   ; se cambian
	ld a,b			;6454   ; B
	cp e			;6455   ; >= E?
	call nc,ev8A_cambia_be		;6456   ; se cambian
	ld a,e			;6459   ; E
	cp d			;645a   ; >= D?
	call nc,ev8A_cambia_ed		;645b   ; se cambian
	ret			;645e   ; vuelve
ev8A_cambia_cb:		; C y B se cambian
	ld a,c			;645f
	ld c,b			;6460
	ld b,a			;6461
	ret			;6462
ev8A_cambia_be:		; B y E se cambian
	ld a,b			;6463
	ld b,e			;6464
	ld e,a			;6465
	ret			;6466
ev8A_cambia_ed:		; E y D se cambian
	ld a,e			;6467
	ld e,d			;6468
	ld d,a			;6469
	ret			;646a
ev8A_pon:		; Busca una ranura libre (0x6487, acarreo si no hay); el sonido 0x65, el objeto a la ranura, estado 1, el cursor y ordena
	call ev8A_ranuras_hl		;646b   ; las ranuras - 1
	call ev8A_libre		;646e   ; una libre
	ret c			;6471   ; no hay: vuelve
	ld a,065h		;6472   ; el sonido 0x65
	call 00257h		;6474   ; -> motor L_0257 | se pide
	ld a,(0c0c9h)		;6477   ; el objeto
	ld (hl),a			;647a   ; a la ranura
	call 03531h		;647b   ; -> motor entrada_c3a0 | su entrada
	ld (hl),001h		;647e   ; puesto
	call ev8A_cursor_pinta		;6480   ; el cursor
	call ev8A_ordena		;6483   ; ordena
	ret			;6486   ; vuelve
ev8A_libre:		; HL = la primera ranura a 0xFF (acarreo si no hay); las dos ramas dan B = 3
	ld b,003h		;6487   ; 3
	ld a,(0c800h)		;6489   ; lo elegido
	or a			;648c   ; GUN?
	jr z,L_6491		;648d   ; si
	ld b,003h		;648f   ; 3 tambien
L_6491:
	inc hl			;6491   ; la siguiente
	ld a,(hl)			;6492   ; el objeto
	cp 0ffh		;6493   ; libre?
	ret z			;6495   ; si: vuelve
	djnz L_6491		;6496   ; otra
	scf			;6498   ; acarreo: no hay
	ret			;6499   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev8A_sitios: Los fondos de ranura por fase (0x649A armas, 0x64A2
;   opciones, 4 cada una) y los sitios (x, y) de las casillas: 0x64AA las 12
;   armas y la ultima, 0x64C4 las 10 opciones y la ultima
;   0x649a..0x64da  (64 bytes)
DATA_ev8A_sitios:
	defb 0e0h,048h,0e0h,030h,0e0h,018h,0e0h,000h,0e0h,090h,0e0h,080h,0e0h,070h,0e0h,060h	; 649a  .H.0.........p.`
	defb 028h,030h,028h,068h,028h,0a0h,03ch,030h,03ch,068h,03ch,0a0h,050h,030h,050h,068h	; 64aa  (0(h(.<0<h<.P0Ph
	defb 050h,0a0h,064h,030h,064h,068h,064h,0a0h,07ch,030h,030h,048h,030h,070h,030h,098h	; 64ba  P.d0dhd.|00H0p0.
	defb 044h,048h,044h,070h,044h,098h,058h,048h,058h,070h,058h,098h,06ch,048h,070h,070h	; 64ca  DHDpD.XHXpX.lHpp

; ======================================================================
; CODIGO 0x64da..0x65d9  (255 bytes)
; ======================================================================


ev8A_borra_c800:		; 0xC800-0xC8FF a 0
	xor a			;64da   ; 0
	ld hl,0c800h		;64db   ; 0xC800
	ld (hl),a			;64de   ; a 0
	ld de,0c801h		;64df   ; DE = HL + 1
	ld bc,000ffh		;64e2   ; 255 mas
	ldir		;64e5   ; borrado
	ret			;64e7   ; vuelve
ev8A_menu_elige:		; Un menu: 0xC802 = las palabras de los textos (HL), 0xC804 = el sitio (DE), 0xC806 = cuantos (B), 0xC807 = el ancho (C); se pinta (0x64FE) y se elige (0x653F); lo elegido en 0xC800
	ld (0c802h),hl		;64e8   ; los textos
	ld (0c804h),de		;64eb   ; el sitio
	ld a,b			;64ef   ; cuantos
	ld (0c806h),a		;64f0   ; 0xC806
	ld a,c			;64f3   ; el ancho
	ld (0c807h),a		;64f4   ; 0xC807
	call ev8A_menu_pinta		;64f7   ; se pinta
	call ev8A_menu_mandos		;64fa   ; se elige
	ret			;64fd   ; vuelve
ev8A_menu_pinta:		; En la pagina 3 borra (0, 0x50) 256 x 16, copia (0xC8, 0xE0) 40 x 16 a (0xD8, 0x50) y escribe los textos 8 a la derecha cada uno; luego a la pantalla (0x658A)
	ld hl,00050h		;64fe   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;6501   ; BC = ancho x alto (rellena)
	ld a,022h		;6504   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6506   ; D = la pagina (rellena)
	call 00ed0h		;6508   ; -> motor rellena | se rellena
	ld hl,0c8e0h		;650b   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;650e   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;6511   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;6514   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6516   ; -> motor copia_lmmm_nucleo | se copia
	ld de,00050h		;6519   ; (0, 0x50)
	ld a,(0c806h)		;651c   ; cuantos
	ld b,a			;651f   ; B
	ld c,a			;6520   ; C
L_6521:
	push bc			;6521   ; se guarda
	ld a,c			;6522   ; C...
	sub b			;6523   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6524   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6527   ; -> motor palabra_de_tabla_m | HL = el texto
	inc hl			;652a   ; los 2 bytes...
	inc hl			;652b   ; ...de sitio, fuera
	ld a,003h		;652c   ; tipo 3
	ld bc,00f02h		;652e   ; fuente 0x0F, colores 2
	call 0381dh		;6531   ; -> motor L_381D | se escribe
	ld a,d			;6534   ; D...
	add a,008h		;6535   ; ...+ 8
	ld d,a			;6537   ; D
	pop bc			;6538   ; BC
	djnz L_6521		;6539   ; otro
	call ev8A_menu_a_pantalla		;653b   ; a la pantalla
	ret			;653e   ; vuelve
ev8A_menu_mandos:		; Izquierda (0x655B) o derecha (0x6566) mueven 0xC800 con vuelta; el disparo elige (sonido 0x65, sin acarreo); GRAPH: el ultimo y acarreo
	call 00b81h		;653f   ; -> motor lee_mandos_m | los mandos
	ld hl,0c800h		;6542   ; lo elegido
	ld a,(0c01ah)		;6545   ; lo recien pulsado
	rra			;6548   ; los bits...
	rra			;6549
	rra			;654a   ; ...de las flechas
	jr c,ev8A_menu_izquierda		;654b   ; izquierda
	rra			;654d   ; derecha?
	jr c,ev8A_menu_derecha		;654e   ; si
	rra			;6550   ; el disparo?
	jr c,ev8A_menu_disparo		;6551   ; si
	rra			;6553   ; GRAPH?
	jr c,ev8A_menu_graph		;6554   ; si
	call 005bdh		;6556   ; -> motor espera_cuadro_m | un cuadro
	jr ev8A_menu_mandos		;6559   ; otra
ev8A_menu_izquierda:		; 0xC800 - 1; desde 0, el ultimo
	ld a,(hl)			;655b   ; el elegido
	or a			;655c   ; 0?
	jr nz,L_6563		;655d   ; no
	ld a,(0c806h)		;655f   ; cuantos
	ld (hl),a			;6562   ; a 0xC800
L_6563:
	dec (hl)			;6563   ; - 1
	jr L_6572		;6564   ; y sigue
ev8A_menu_derecha:		; 0xC800 + 1; desde el ultimo, 0
	ld a,(0c806h)		;6566   ; cuantos...
	dec a			;6569   ; ...- 1
	ld b,a			;656a   ; B
	ld a,(hl)			;656b   ; el elegido
	cp b			;656c   ; menos?
	jr c,L_6571		;656d   ; si
	ld (hl),0ffh		;656f   ; 0xFF
L_6571:
	inc (hl)			;6571   ; + 1
L_6572:
	ld a,064h		;6572   ; el sonido 0x64
	call 00257h		;6574   ; -> motor L_0257 | se pide
	call ev8A_menu_a_pantalla		;6577   ; a la pantalla
	jr ev8A_menu_mandos		;657a   ; otra
ev8A_menu_disparo:		; El sonido 0x65 y vuelve sin acarreo
	ld a,065h		;657c   ; el sonido 0x65
	call 00257h		;657e   ; -> motor L_0257 | se pide
	or a			;6581   ; sin acarreo
	ret			;6582   ; vuelve
ev8A_menu_graph:		; 0xC800 = el ultimo (END) y acarreo
	ld a,(0c806h)		;6583   ; cuantos...
	dec a			;6586   ; ...- 1
	ld (hl),a			;6587   ; el elegido
	scf			;6588   ; acarreo
	ret			;6589   ; vuelve
ev8A_menu_a_pantalla:		; La franja del menu de la pagina 3 (0, 0x50) a su sitio (0xC804) en la que se ve; espera al VDP; el elegido otra vez con color 0x0102
	ld a,(0c807h)		;658a   ; el ancho
	ld b,a			;658d   ; B
	ld c,008h		;658e   ; 8 de alto
	ld hl,00050h		;6590   ; (0, 0x50)
	ld de,(0c804h)		;6593   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;6597   ; la que se ve
	add a,a			;659a   ; x 16
	add a,a			;659b
	add a,a			;659c
	add a,a			;659d
	and 030h		;659e   ; bits 4-5
	or 0c0h		;65a0   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;65a2   ; -> motor copia_lmmm_nucleo | se copia
	call 00dc2h		;65a5   ; -> motor L_0DC2 | espera al VDP
	ld a,(0c800h)		;65a8   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;65ab   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;65ae   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld bc,00102h		;65b1   ; colores
	call 037d9h		;65b4   ; -> motor L_37D9 | se escribe
	ret			;65b7   ; vuelve
ev8A_ficha:		; La ventana y, si el objeto 0xC0C9 se tiene y el cursor no esta en la ultima casilla, su ficha: el texto de la tabla 0x721E (0x1AB4)
	call 01d17h		;65b8   ; -> motor L_1D17 | la ventana
	ld a,(0c0c9h)		;65bb   ; el objeto
	ld b,a			;65be   ; B
	call 03531h		;65bf   ; -> motor entrada_c3a0 | su entrada
	ld a,(hl)			;65c2   ; el estado
	or a			;65c3   ; 0?
	ret z			;65c4   ; si: vuelve
	ld a,(0c811h)		;65c5   ; la ultima
	ld c,a			;65c8   ; C
	ld a,(0c170h)		;65c9   ; el cursor
	cp c			;65cc
	ret nc			;65cd   ; si: vuelve
	ld a,b			;65ce   ; el objeto
	ld hl,0721eh		;65cf   ; las fichas
	call 00a28h		;65d2   ; -> motor palabra_a_de | DE = la suya
	call 01ab4h		;65d5   ; -> motor L_1AB4 | se escribe
	ret			;65d8   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev8A_ceros: El resto del fichero a cero
;   0x65d9..0x6800  (551 bytes)
DATA_ev8A_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6609  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6619  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6629  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6639  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6649  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6659  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6669  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6679  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6689  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6699  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66f9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6709  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6719  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6729  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6739  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6749  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6759  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6769  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6779  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6789  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6799  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; 67f9
