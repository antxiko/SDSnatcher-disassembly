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



; ----------------------------------------------------------------------
; =====  Acontecimiento 0x74: la tragaperras (BET / START / END): tres rodillos de 8 figuras, se apuesta de 5 en 5 con el dinero (0xCE8D) y el premio sale de la tabla 0x6605  =====
; ----------------------------------------------------------------------
ev74_tragaperras:		; Prepara (0x6089) con el sonido 0x9B; cada cuadro los mandos y la fase (0x61AA) hasta 0xC900; con 0xC94C = 2, 0x6038; las figuras y 0xC94D + 1
	ei			;6000   ; la pagina que se ve
	ld a,(0c028h)		;6001   ; A = 0xC028 pagina (la pagina que se ve (0 o 1))
L_6004:
	ld (0c160h),a		;6004   ; la de las cifras
	call 032aah		;6007   ; -> motor L_32AA | 0x32AA
	call 020d7h		;600a   ; -> motor L_20D7 | el texto 0x20E3
	call 01d17h		;600d   ; -> motor L_1D17 | la ventana
	ld a,09bh		;6010   ; el sonido 0x9B
	call 00257h		;6012   ; -> motor L_0257 | se pide
	call ev74_prepara		;6015   ; prepara
L_6018:
	call 00b81h		;6018   ; -> motor lee_mandos_m | los mandos
	call ev74_fase		;601b   ; la fase
	ld a,(0c900h)		;601e   ; acabar?
	or a			;6021   ; 0?
	jr nz,ev74_sale		;6022   ; no: sale
	ld a,(0c94ch)		;6024   ; 0xC94C
	cp 002h		;6027   ; 2?
	call z,ev74_especial		;6029   ; si: 0x6038
	call ev74_figuras		;602c   ; las figuras
	call 005bdh		;602f   ; -> motor espera_cuadro_m | un cuadro
	ld hl,0c94dh		;6032   ; la cuenta
	inc (hl)			;6035   ; + 1
	jr L_6018		;6036   ; otra
ev74_especial:		; Si la variable 0x11AC es 0: a 1, el sonido 0x80, 144 cuadros, el sonido 0x30 y sale (quita la vuelta de la pila)
	ld de,011ach		;6038   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;603b   ; -> motor lee_variable | se lee
	or a			;603e   ; 0?
	ret nz			;603f   ; no: vuelve
	pop hl			;6040   ; fuera la vuelta
	ld de,011ach		;6041   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,001h		;6044   ; A = el valor (pon_variable)
	call 018e1h		;6046   ; -> motor pon_variable | se pone
	ld a,080h		;6049   ; el sonido 0x80
	call 00257h		;604b   ; -> motor L_0257 | se pide
	ld a,090h		;604e   ; A = cuadros que se espera (espera_n)
	call 005a6h		;6050   ; -> motor espera_n_m | se esperan
	ld a,030h		;6053   ; el sonido 0x30
	call 00257h		;6055   ; -> motor L_0257 | se pide
ev74_sale:		; El texto 0x20E9, el dinero (0xCE8D, 0xCE8E) a las variables 0x208D y 0x208E y la pantalla de antes (0x606F)
	call 020ddh		;6058   ; -> motor L_20DD | el texto 0x20E9
	ld bc,0ce8dh		;605b   ; el dinero
	ld de,0208dh		;605e   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (pon_variable)
	ld a,(bc)			;6061   ; A = el valor (pon_variable)
	call 018e1h		;6062   ; -> motor pon_variable | se pone
	inc bc			;6065   ; el alto
	inc de			;6066   ; 0x208E
	ld a,(bc)			;6067   ; A = el valor (pon_variable)
	call 018e1h		;6068   ; -> motor pon_variable | se pone
	call ev74_restaura		;606b   ; la pantalla de antes
	ret			;606e   ; vuelve
ev74_restaura:		; HMMM de 240 x 144 en (8, 8) de la otra pagina a la que se ve
	ld a,(0c028h)		;606f   ; la que se ve
	and 001h		;6072   ; 0 o 1
	push af			;6074   ; se guarda
	xor 001h		;6075   ; la otra
	ld b,a			;6077   ; B: fuente
	pop af			;6078   ; la que se ve
	add a,a			;6079   ; x 4...
	add a,a			;607a   ; ...destino
	or b			;607b   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	ld hl,00808h		;607c   ; HL = desde (x, y) (copia_hmmm)
	ld de,00808h		;607f   ; DE = a (x, y) (copia_hmmm)
	ld bc,0f090h		;6082   ; BC = ancho x alto (copia_hmmm)
	call 00f0ch		;6085   ; -> motor copia_hmmm_nucleo | HMMM
	ret			;6088   ; vuelve
ev74_prepara:		; 0xC900-0xCAFF y 0xC800 a 0, 0xC94A y 0xC94B = las variables 0x11AA y 0x11AB; el fondo, las figuras, la maquina (dos HMMM de la pagina 2), la palanca, y la semilla 0xC905 = el cuadro
	xor a			;6089   ; 0
	ld hl,0c900h		;608a   ; 0xC900...
	ld de,0c901h		;608d   ; DE = HL + 1
	ld bc,001ffh		;6090   ; ...512 bytes
	ld (hl),a			;6093   ; a 0
	ldir		;6094   ; borrado
	ld (0c800h),a		;6096   ; lo elegido
	ld de,011aah		;6099   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;609c   ; -> motor lee_variable | se lee
	ld (0c94ah),a		;609f   ; 0xC94A
	ld de,011abh		;60a2   ; DE = la variable (0x00nn valor, 0x1000-0x17FF bandera, 0x2000-0x217F byte de 0xCE00) (lee_variable)
	call 018c4h		;60a5   ; -> motor lee_variable | se lee
	ld (0c94bh),a		;60a8   ; 0xC94B
	call ev74_fondo		;60ab   ; el fondo
	call ev74_figuras_de		;60ae   ; las figuras
	ld hl,00080h		;60b1   ; HL = desde (x, y) (copia_hmmm)
	ld de,04808h		;60b4   ; DE = a (x, y) (copia_hmmm)
	ld bc,07048h		;60b7   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;60ba   ; la que se ve
	add a,a			;60bd   ; x 4
	add a,a			;60be
	and 00ch		;60bf   ; destino
	or 002h		;60c1   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;60c3   ; -> motor copia_hmmm_nucleo | HMMM
	ld hl,07080h		;60c6   ; HL = desde (x, y) (copia_hmmm)
	ld de,04850h		;60c9   ; DE = a (x, y) (copia_hmmm)
	ld bc,07048h		;60cc   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;60cf   ; la que se ve
	add a,a			;60d2   ; x 4
	add a,a			;60d3
	and 00ch		;60d4   ; destino
	or 002h		;60d6   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;60d8   ; -> motor copia_hmmm_nucleo | HMMM
	call ev74_palanca		;60db   ; la palanca
	call ev74_figuras		;60de   ; las figuras
	ld a,(0c03ch)		;60e1   ; el cuadro
	ld (0c905h),a		;60e4   ; la semilla
	ret			;60e7   ; vuelve
ev74_fondo:		; Rellena con 0x88 los 144 x 144 de (0x40, 0x08) en la pagina que se ve
	ld hl,04008h		;60e8   ; HL = el sitio (x, y) (rellena)
	ld bc,09090h		;60eb   ; BC = ancho x alto (rellena)
	ld a,(0c028h)		;60ee   ; la que se ve
	ld d,a			;60f1   ; D = la pagina (rellena)
	ld a,088h		;60f2   ; A = el byte de color (dos puntos) (rellena)
	jp 00ed0h		;60f4   ; -> motor rellena | se rellena
ev74_figuras:		; Las 9 figuras de 0xC910: por rodillo (x = 0x50, 0x70, 0x90) la de en medio entera en y = 0x30, la de arriba su mitad de abajo en 0x28 y la de abajo su mitad de arriba en 0x40
	ld ix,0c910h		;60f7   ; las figuras
	ld a,(ix+000h)		;60fb   ; rodillo 1, en medio
	ld de,05030h		;60fe   ; (0x50, 0x30)
	call ev74_entera		;6101   ; entera
	ld a,(ix+001h)		;6104   ; arriba
	ld de,05028h		;6107   ; (0x50, 0x28)
	call ev74_media_baja		;610a   ; media de abajo
	ld a,(ix+002h)		;610d   ; abajo
	ld de,05040h		;6110   ; (0x50, 0x40)
	call ev74_media_alta		;6113   ; media de arriba
	ld a,(ix+003h)		;6116   ; rodillo 2, en medio
	ld de,07030h		;6119   ; (0x70, 0x30)
	call ev74_entera		;611c   ; entera
	ld a,(ix+004h)		;611f   ; arriba
	ld de,07028h		;6122   ; (0x70, 0x28)
	call ev74_media_baja		;6125   ; media de abajo
	ld a,(ix+005h)		;6128   ; abajo
	ld de,07040h		;612b   ; (0x70, 0x40)
	call ev74_media_alta		;612e   ; media de arriba
	ld a,(ix+006h)		;6131   ; rodillo 3, en medio
	ld de,09030h		;6134   ; (0x90, 0x30)
	call ev74_entera		;6137   ; entera
	ld a,(ix+007h)		;613a   ; arriba
	ld de,09028h		;613d   ; (0x90, 0x28)
	call ev74_media_baja		;6140   ; media de abajo
	ld a,(ix+008h)		;6143   ; abajo
	ld de,09040h		;6146   ; (0x90, 0x40)
	call ev74_media_alta		;6149   ; media de arriba
	ret			;614c   ; vuelve
ev74_media_baja:		; La figura A de 0x619A, sus 8 lineas de abajo (32 x 8), en DE
	push de			;614d   ; se guarda
	ld bc,02008h		;614e   ; 32 x 8
	ld hl,0619ah		;6151   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6154   ; -> motor palabra_de_tabla_m | HL = la suya
	ld a,008h		;6157   ; 8...
	add a,l			;6159   ; ...mas abajo
	ld l,a			;615a   ; L
	pop de			;615b   ; DE
	jr ev74_copia		;615c   ; se copia
ev74_media_alta:		; La figura A, sus 8 lineas de arriba (32 x 8), en DE
	push de			;615e   ; se guarda
	ld bc,02008h		;615f   ; 32 x 8
	jr L_6168		;6162   ; y sigue
ev74_entera:		; La figura A entera (32 x 16) en DE
	push de			;6164   ; se guarda
	ld bc,02010h		;6165   ; 32 x 16
L_6168:
	ld hl,0619ah		;6168   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;616b   ; -> motor palabra_de_tabla_m | HL = la suya
	pop de			;616e   ; DE
ev74_copia:		; HMMM de la pagina 2 a la que se ve
	ld a,(0c028h)		;616f   ; la que se ve
	add a,a			;6172   ; x 4
	add a,a			;6173
	and 00ch		;6174   ; destino
	or 002h		;6176   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	jp 00f0ch		;6178   ; -> motor copia_hmmm_nucleo | HMMM
ev74_palanca:		; La palanca, 16 x 72 en (0xB8, 0x28): arriba (0xE0, 0x80) o, con 0xC948, abajo (0xF0, 0x80)
	ld hl,0e080h		;617b   ; arriba
	ld a,(0c948h)		;617e   ; 0xC948
	or a			;6181   ; 0?
	jr z,L_6187		;6182   ; si
	ld hl,0f080h		;6184   ; abajo
L_6187:
	ld de,0b828h		;6187   ; DE = a (x, y) (copia_hmmm)
	ld bc,01048h		;618a   ; BC = ancho x alto (copia_hmmm)
	ld a,(0c028h)		;618d   ; la que se ve
	add a,a			;6190   ; x 4
	add a,a			;6191
	and 00ch		;6192   ; destino
	or 002h		;6194   ; A = paginas (bits 0-1 fuente, 2-3 destino) (copia_hmmm)
	call 00f0ch		;6196   ; -> motor copia_hmmm_nucleo | HMMM
	ret			;6199   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev74_figuras_sitios: Los sitios (x, y) de las 8 figuras en la pagina
;   2: (0x00, 0xC8), (0x20, 0xC8)... (0xE0, 0xC8), 32 x 16 cada una
;   0x619a..0x61aa  (16 bytes)
DATA_ev74_figuras_sitios:
	defb 0c8h,000h,0c8h,020h,0c8h,040h,0c8h,060h,0c8h,080h,0c8h,0a0h,0c8h,0c0h,0c8h,0e0h	; 619a  ... .@.`........

; ======================================================================
; CODIGO 0x61aa..0x61b0  (6 bytes)
; ======================================================================


ev74_fase:		; Salta por la fase 0xC901 (la tabla 0x61B0)
	ld a,(0c901h)		;61aa   ; A = la entrada de la tabla (salta_tabla)
	call 009ffh		;61ad   ; -> motor salta_tabla_m | se salta

; ----------------------------------------------------------------------
; DATOS ev74_fases: Las 7 fases: 0x61C3 empieza, 0x61D3 el menu, 0x6202 tira,
;   0x6213 giran, 0x6239 espera, 0x6247 paga, 0x625A acaba la tirada
;   0x61b0..0x61be  (14 bytes)
DATA_ev74_fases:
	defb 0c3h,061h,0d3h,061h,002h,062h,013h,062h,039h,062h,047h,062h,05ah,062h	; 61b0  .a.a.b.b9bGbZb

; ======================================================================
; CODIGO 0x61be..0x628d  (207 bytes)
; ======================================================================


ev74_siguiente:		; La fase siguiente
	ld hl,0c901h		;61be   ; la fase
	inc (hl)			;61c1   ; + 1
	ret			;61c2   ; vuelve
ev74_empieza:		; Fase 0: apuesta y premio a 0, 0xC950 = 32 (la repeticion del disparo) y el menu en BET
	call ev74_a_cero		;61c3   ; todo a 0
	ld a,020h		;61c6   ; 32
	ld (0c950h),a		;61c8   ; 0xC950
	xor a			;61cb   ; 0
	ld (0c800h),a		;61cc   ; BET
	call ev74_siguiente		;61cf   ; la siguiente
	ret			;61d2   ; vuelve
ev74_menu:		; Fase 1: las cifras y el menu; BET apuesta 5 (0x62D5) y otra vez; START con apuesta tira (si no, el sonido 0x92); END: 0xC900 = 1
	call L_65A6		;61d3   ; premio y ganancia a 0
	call ev74_apuesta_pinta		;61d6   ; la apuesta
	call L_6573		;61d9   ; el premio
	call L_658C		;61dc   ; la ganancia
	call ev74_pinta_menu		;61df   ; el menu
	ld a,(0c800h)		;61e2   ; lo elegido
	or a			;61e5   ; BET?
	jr z,L_61FD		;61e6   ; si
	dec a			;61e8   ; START?
	jr z,L_61F1		;61e9   ; si
	ld a,001h		;61eb   ; END: 1
	ld (0c900h),a		;61ed   ; acabar
	ret			;61f0   ; vuelve
L_61F1:
	ld a,(0c942h)		;61f1   ; la apuesta
	or a			;61f4   ; 0?
	jr nz,ev74_siguiente		;61f5   ; no: tira
	ld a,092h		;61f7   ; el sonido 0x92
	call 00257h		;61f9   ; -> motor L_0257 | se pide
	ret			;61fc   ; vuelve
L_61FD:
	call ev74_apuesta		;61fd   ; apuesta
	jr ev74_menu		;6200   ; otra vez
ev74_tira:		; Fase 2: una tirada mas (0xC907), los resultados amanados (0x64D1), la palanca abajo (0x632F) y los rodillos a girar (0x63F6)
	ld hl,0c907h		;6202   ; las tiradas
	inc (hl)			;6205   ; + 1
	call ev74_amana		;6206   ; amanados?
	call ev74_palanca_baja		;6209   ; la palanca
	call ev74_giran_ya		;620c   ; los rodillos
	call ev74_siguiente		;620f   ; la siguiente
	ret			;6212   ; vuelve
ev74_giran:		; Fase 3: la palanca, los rodillos (0x6449), sus figuras y sus sonidos; con los tres parados (bits 0-2 de 0xC902), el premio (0x6570), la ganancia (0x6589) y 128 cuadros de espera
	call ev74_palanca_sube		;6213   ; la palanca
	call ev74_ruedan		;6216   ; los rodillos
	call ev74_figuras_de		;6219   ; las figuras
	call ev74_sonidos		;621c   ; los sonidos
	ld a,(0c902h)		;621f   ; los parados
	and 007h		;6222   ; bits 0-2
	cp 007h		;6224   ; los tres?
	ret nz			;6226   ; no: vuelve
	call ev74_apuesta_pinta		;6227   ; la apuesta
	call ev74_premio_pinta		;622a   ; el premio
	call ev74_ganancia_pinta		;622d   ; la ganancia
	ld a,080h		;6230   ; 128 cuadros
	ld (0c902h),a		;6232   ; 0xC902
	call ev74_siguiente		;6235   ; la siguiente
	ret			;6238   ; vuelve
ev74_espera:		; Fase 4: 0xC902 - 1 hasta 0; el sonido 0xAD
	ld hl,0c902h		;6239   ; la cuenta
	dec (hl)			;623c   ; - 1
	ret nz			;623d   ; quedan: vuelve
	ld a,0adh		;623e   ; el sonido 0xAD
	call 00257h		;6240   ; -> motor L_0257 | se pide
	call ev74_siguiente		;6243   ; la siguiente
	ret			;6246   ; vuelve
ev74_paga:		; Fase 5: con 0xC94A (la variable 0x11AA) a 0, la ganancia al dinero (0x695D) y apuesta a 0; con ella puesta no se paga
	ld a,(0c94ah)		;6247   ; 0xC94A
	or a			;624a   ; 0?
	jr nz,L_6256		;624b   ; no: no paga
	ld hl,0c944h		;624d   ; la ganancia
	call ev74_cobra		;6250   ; al dinero
	call ev74_a_cero		;6253   ; a 0
L_6256:
	call ev74_siguiente		;6256   ; la siguiente
	ret			;6259   ; vuelve
ev74_acaba_tirada:		; Fase 6: 0xC94C sube de 1 a 3 (no desde 0); la fase a 0
	ld hl,0c94ch		;625a   ; 0xC94C
	ld a,(hl)			;625d   ; A
	or a			;625e   ; 0?
	jr z,L_6266		;625f   ; si
	cp 003h		;6261   ; 3?
	jr nc,L_6266		;6263   ; si: se queda
	inc (hl)			;6265   ; + 1
L_6266:
	xor a			;6266   ; 0
	ld (0c901h),a		;6267   ; la fase 0
	ret			;626a   ; vuelve
ev74_pinta_menu:		; Espera al VDP; los textos 0x62A7 y 0x62C4, el dinero (0x6917) y el menu BET / START / END (0x6835)
	call 00dc2h		;626b   ; -> motor L_0DC2 | espera al VDP
	ld hl,062a7h		;626e   ; el titulo y 1BET
	call 037d6h		;6271   ; -> motor L_37D6 | se escribe
	ld hl,062c4h		;6274   ; INSERT COINS
	ld bc,00502h		;6277   ; colores
	call 037d9h		;627a   ; -> motor L_37D9 | se escribe
	call ev74_dinero		;627d   ; el dinero
	ld hl,0628dh		;6280   ; BET / START / END
	ld de,048c6h		;6283   ; el sitio
	ld bc,00368h		;6286   ; 3 y el ancho
	call ev74_menu_elige		;6289   ; el menu
	ret			;628c   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev74_textos: Las 3 palabras del menu (0x6293 BET, 0x6299 START, 0x62A1
;   END), el titulo y 1BET = 05 (0x62A7) e INSERT COINS (0x62C4), en la letra
;   del juego con su sitio delante
;   0x628d..0x62d5  (72 bytes)
DATA_ev74_textos:
	defb 093h,062h,099h,062h,0a1h,062h,048h,0c6h,05bh,05eh,06dh,0ffh,068h,0c6h,06ch,06dh	; 628d  .b.b.bH.[^m.h.lm
	defb 05ah,06bh,06dh,0ffh,098h,0c6h,05eh,067h,05dh,0ffh,040h,0a8h,075h,092h,0fah,000h	; 629d  Zkm...^g].@.u...
	defb 088h,0a8h,078h,096h,084h,086h,0fch,080h,0fbh,000h,050h,0bch,051h,05bh,05eh,06dh	; 62ad  ..x.......P.Q[^m
	defb 0feh,0efh,0feh,0e2h,050h,055h,0ffh,040h,0b2h,0ech,062h,067h,06ch,05eh,06bh,06dh	; 62bd  ....PU.@..bgl^km
	defb 0feh,05ch,068h,062h,067h,06ch,0ech,0ffh	; 62cd  .\hbgl..

; ======================================================================
; CODIGO 0x62d5..0x639c  (199 bytes)
; ======================================================================


ev74_apuesta:		; BET: con 5 o mas de dinero (0x694C) y apuesta menor de 0x5F: apuesta + 5, dinero - 5, el sonido 0x91; sin dinero, el sonido 0x92
	ld de,00005h		;62d5   ; 5
	call ev74_hay_dinero		;62d8   ; hay dinero?
	ld a,(0c810h)		;62db   ; 0xC810
	or a			;62de   ; 0?
	jr nz,L_6303		;62df   ; no: no hay
	ld hl,0c942h		;62e1   ; la apuesta
	ld a,(hl)			;62e4   ; A
	cp 05fh		;62e5   ; 0x5F o mas?
	ret nc			;62e7   ; si: vuelve
	add a,005h		;62e8   ; + 5
	ld (hl),a			;62ea   ; guardada
	call ev74_apuesta_pinta		;62eb   ; se pinta
	ld hl,(0ce8dh)		;62ee   ; el dinero
	ld bc,00005h		;62f1   ; 5
	or a			;62f4   ; sin acarreo
	sbc hl,bc		;62f5   ; - 5
	ld (0ce8dh),hl		;62f7   ; guardado
	call ev74_dinero		;62fa   ; se pinta
	ld a,091h		;62fd   ; el sonido 0x91
	call 00257h		;62ff   ; -> motor L_0257 | se pide
	ret			;6302   ; vuelve
L_6303:
	ld a,092h		;6303   ; el sonido 0x92
	call 00257h		;6305   ; -> motor L_0257 | se pide
	ret			;6308   ; vuelve
ev74_azar:		; A = la semilla 0xC905 mas R, 0xC951, la cuenta 0xC94D / 4; se guarda en 0xC905 (la suma con 0xC03C de 0x6319 no se usa)
	ld a,r		;6309   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,(0c951h)		;630b   ; 0xC951
	call 009f5h		;630e   ; -> motor suma_a_hl_m | + R
	ld (0c951h),hl		;6311   ; guardado
	ld a,h			;6314   ; H...
	add a,l			;6315   ; ...+ L
	and 007h		;6316   ; bits 0-2
	ld b,a			;6318   ; B
	ld a,(0c03ch)		;6319   ; el cuadro
	rra			;631c   ; / 8
	rra			;631d
	rra			;631e
	add a,b			;631f   ; + B (no se usa)
	ld a,(0c905h)		;6320   ; la semilla
	ld c,a			;6323   ; C
	ld a,(0c94dh)		;6324   ; la cuenta
	rra			;6327   ; / 4
	rra			;6328
	add a,b			;6329   ; + B
	add a,c			;632a   ; + la semilla
	ld (0c905h),a		;632b   ; la nueva
	ret			;632e   ; vuelve
ev74_palanca_baja:		; 0xC949 = 48 cuadros, 0xC948 = 1 (abajo) y se pinta; las marcas de parado (+6) a 0 y el sonido 0x8E
	ld a,030h		;632f   ; 48 cuadros
	ld (0c949h),a		;6331   ; 0xC949
	ld a,001h		;6334   ; 1
	ld (0c948h),a		;6336   ; abajo
	call ev74_palanca		;6339   ; se pinta
	xor a			;633c   ; 0
	ld (0c926h),a		;633d   ; rodillo 1
	ld (0c92eh),a		;6340   ; rodillo 2
	ld (0c936h),a		;6343   ; rodillo 3
	ld a,08eh		;6346   ; el sonido 0x8E
	call 00257h		;6348   ; -> motor L_0257 | se pide
	ret			;634b   ; vuelve
ev74_palanca_sube:		; 0xC949 - 1; al llegar a 0, la palanca arriba
	ld hl,0c949h		;634c   ; la cuenta
	ld a,(hl)			;634f   ; A
	or a			;6350   ; 0?
	ret z			;6351   ; si: vuelve
	dec (hl)			;6352   ; - 1
	ret nz			;6353   ; quedan: vuelve
	xor a			;6354   ; 0
	ld (0c948h),a		;6355   ; arriba
	call ev74_palanca		;6358   ; se pinta
	ret			;635b   ; vuelve
ev74_figuras_de:		; Las 9 figuras de 0xC910 desde la posicion de cada rodillo (0xC920, 0xC928, 0xC930) y su tira (0x639C, 0x63A4, 0x63AC)
	ld a,(0c920h)		;635c   ; rodillo 1
	ld hl,0639ch		;635f   ; su tira
	ld bc,0c910h		;6362   ; a 0xC910
	call ev74_tres		;6365   ; tres
	ld a,(0c928h)		;6368   ; rodillo 2
	ld hl,063a4h		;636b   ; su tira
	ld bc,0c913h		;636e   ; a 0xC913
	call ev74_tres		;6371   ; tres
	ld a,(0c930h)		;6374   ; rodillo 3
	ld hl,063ach		;6377   ; su tira
	ld bc,0c916h		;637a   ; a 0xC916
	call ev74_tres		;637d   ; tres
	ret			;6380   ; vuelve
ev74_tres:		; A (BC), la de antes y la de despues (las 8 de la tira con vuelta)
	call ev74_de_la_tira		;6381   ; la de en medio
	ld a,e			;6384   ; la posicion
	dec a			;6385   ; - 1
	call ev74_de_la_tira		;6386   ; la de arriba
	ld a,e			;6389   ; la posicion
	inc a			;638a   ; + 2...
	inc a			;638b   ; ...: + 1
	call ev74_de_la_tira		;638c   ; la de abajo
	ret			;638f   ; vuelve
ev74_de_la_tira:		; (BC) = la figura A (0-7) de la tira HL; BC + 1
	push hl			;6390   ; se guarda
	and 007h		;6391   ; 0-7
	ld e,a			;6393   ; E
	ld d,000h		;6394   ; D = 0
	add hl,de			;6396   ; + la tira
	ld a,(hl)			;6397   ; la figura
	ld (bc),a			;6398   ; a (BC)
	inc bc			;6399   ; siguiente
	pop hl			;639a   ; HL
	ret			;639b   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev74_tiras: Las tiras de los tres rodillos, 8 figuras cada una
;   (0x639C, 0x63A4, 0x63AC)
;   0x639c..0x63b4  (24 bytes)
DATA_ev74_tiras:
	defb 000h,004h,002h,005h,001h,007h,003h,006h,005h,004h,000h,007h,006h,002h,001h,003h	; 639c  ................
	defb 003h,007h,000h,006h,005h,002h,004h,001h	; 63ac  ........

; ======================================================================
; CODIGO 0x63b4..0x64cd  (281 bytes)
; ======================================================================


ev74_sonidos:		; Por rodillo, al pararse (+1 a 0), una vez (+6): el sonido 0x8F (rodillos 1 y 2) o 0x90 (el 3); si con un 0x8F ya estan los tres, tambien 0x90
	ld b,08fh		;63b4   ; 0x8F
	ld ix,0c920h		;63b6   ; rodillo 1
	call L_63CC		;63ba   ; se mira
	ld b,08fh		;63bd   ; 0x8F
	ld ix,0c928h		;63bf   ; rodillo 2
	call L_63CC		;63c3   ; se mira
	ld b,090h		;63c6   ; 0x90
	ld ix,0c930h		;63c8   ; rodillo 3
L_63CC:
	ld a,(ix+001h)		;63cc   ; los pasos
	or a			;63cf   ; 0?
	ret nz			;63d0   ; no: vuelve
	ld a,(ix+006h)		;63d1   ; ya sono?
	or a			;63d4   ; si: vuelve
	ret nz			;63d5   ; sonado
	ld (ix+006h),001h		;63d6
	ld a,b			;63da   ; el sonido
	call 00257h		;63db   ; -> motor L_0257 | se pide
	ld a,b			;63de   ; B
	cp 08fh		;63df   ; 0x8F?
	ret nz			;63e1   ; no: vuelve
	ld ix,0c920h		;63e2   ; rodillo 1
	ld a,(ix+006h)		;63e6   ; el 1...
	and (ix+00eh)		;63e9   ; ...y el 2...
	and (ix+016h)		;63ec   ; ...y el 3
	ret z			;63ef   ; no: vuelve
	ld a,090h		;63f0   ; el sonido 0x90
	call 00257h		;63f2   ; -> motor L_0257 | se pide
	ret			;63f5   ; vuelve
ev74_giran_ya:		; 0xC902 (los parados) a 0; cada rodillo: pasos = azar (0-7) + 0x20, 0x3C o 0x58; cuenta 1, retardo 1 y su bit (1, 2, 4)
	xor a			;63f6   ; 0
	ld (0c902h),a		;63f7   ; ninguno parado
	ld ix,0c920h		;63fa   ; rodillo 1
	call ev74_azar		;63fe   ; azar
	and 007h		;6401   ; 0-7
	add a,020h		;6403   ; + 0x20
	ld (ix+001h),a		;6405   ; los pasos
	ld (ix+002h),001h		;6408   ; la cuenta
	ld (ix+003h),001h		;640c   ; el retardo
	ld (ix+004h),001h		;6410   ; bit 0
	ld ix,0c928h		;6414   ; rodillo 2
	call ev74_azar		;6418   ; azar
	and 007h		;641b   ; 0-7
	add a,03ch		;641d   ; + 0x3C
	ld (ix+001h),a		;641f   ; los pasos
	ld (ix+002h),001h		;6422   ; la cuenta
	ld (ix+003h),001h		;6426   ; el retardo
	ld (ix+004h),002h		;642a   ; bit 1
	ld ix,0c930h		;642e   ; rodillo 3
	call ev74_azar		;6432   ; azar
	and 007h		;6435   ; 0-7
	add a,058h		;6437   ; + 0x58
	ld (ix+001h),a		;6439   ; los pasos
	ld (ix+002h),001h		;643c   ; la cuenta
	ld (ix+003h),001h		;6440   ; el retardo
	ld (ix+004h),004h		;6444   ; bit 2
	ret			;6448   ; vuelve
ev74_ruedan:		; Un paso de los tres rodillos (0x6468) con su tira
	ld ix,0c920h		;6449   ; rodillo 1
	ld bc,0639ch		;644d   ; su tira
	call ev74_rueda		;6450   ; un paso
	ld ix,0c928h		;6453   ; rodillo 2
	ld bc,063a4h		;6457   ; su tira
	call ev74_rueda		;645a   ; un paso
	ld ix,0c930h		;645d   ; rodillo 3
	ld bc,063ach		;6461   ; su tira
	call ev74_rueda		;6464   ; un paso
	ret			;6467   ; vuelve
ev74_rueda:		; El rodillo IX (si no esta parado): cada +3 cuadros baja una figura; acabados los pasos, retardo + 1 y pasos nuevos (retardo + 0x64CD); con retardo 6 se para; en el 5 y con 0xC906, los pasos se alargan hasta la figura +5
	ld a,(0c902h)		;6468   ; los parados
	and (ix+004h)		;646b   ; este?
	ret nz			;646e   ; si: vuelve
	dec (ix+002h)		;646f   ; la cuenta - 1
	ret nz			;6472   ; quedan: vuelve
	ld a,(ix+003h)		;6473   ; el retardo
	ld (ix+002h),a		;6476   ; a la cuenta
	dec (ix+000h)		;6479   ; la posicion - 1
	dec (ix+001h)		;647c   ; los pasos - 1
	ret nz			;647f   ; quedan: vuelve
	inc (ix+003h)		;6480   ; retardo + 1
	ld a,(ix+003h)		;6483   ; el nuevo
	cp 006h		;6486   ; 6?
	jr z,L_64C3		;6488   ; si: se para
	ld (ix+002h),a		;648a   ; la cuenta
	ld e,a			;648d   ; E
	ld d,000h		;648e   ; D = 0
	ld hl,064cbh		;6490   ; 0x64CB...
	add hl,de			;6493   ; ...+ el retardo (2-5): 0x64CD
	add a,(hl)			;6494   ; + el retardo
	ld (ix+001h),a		;6495   ; los pasos
	ld a,e			;6498   ; el retardo
	cp 005h		;6499   ; 5?
	ret nz			;649b   ; no: vuelve
	ld a,(0c906h)		;649c   ; amanado?
	or a			;649f   ; no: vuelve
	ret z			;64a0
	ld a,(ix+000h)		;64a1   ; la posicion...
	sub (ix+001h)		;64a4   ; ...- los pasos: donde para
	ld d,a			;64a7   ; D
	ld e,000h		;64a8   ; E = 0
L_64AA:
	ld a,d			;64aa   ; la posicion
	and 007h		;64ab   ; 0-7
	ld l,a			;64ad   ; L
	ld h,000h		;64ae   ; H = 0
	add hl,bc			;64b0   ; + la tira
	ld a,(hl)			;64b1   ; la figura
	cp (ix+005h)		;64b2   ; la buscada?
	jr z,L_64BB		;64b5   ; si
	dec d			;64b7   ; una mas abajo
	inc e			;64b8   ; un paso mas
	jr L_64AA		;64b9   ; otra
L_64BB:
	ld a,e			;64bb   ; los de mas
	add a,(ix+001h)		;64bc   ; + los pasos
	ld (ix+001h),a		;64bf   ; guardados
	ret			;64c2   ; vuelve
L_64C3:
	ld a,(0c902h)		;64c3   ; los parados
	or (ix+004h)		;64c6   ; + este
	ld (0c902h),a		;64c9   ; guardados
	ret			;64cc   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev74_pasos: Los pasos que se suman al retardo al frenar (retardos 2 a
;   5): 4, 4, 4, 12
;   0x64cd..0x64d1  (4 bytes)
DATA_ev74_pasos:
	defb 004h,004h,004h,00ch	; 64cd

; ======================================================================
; CODIGO 0x64d1..0x6605  (308 bytes)
; ======================================================================


ev74_amana:		; Con las variables 0x11AA y 0x11AB puestas, 0xC906 = 1 y las tres figuras de parada (+5) de la entrada (tiradas + cuadro) & 15 de 0x6805 (la 15 en la tirada 15); las 14 y 15 ponen 0xC94C = 1
	ld a,(0c94ah)		;64d1   ; 0xC94A
	or a			;64d4   ; 0?
	jr z,L_64DD		;64d5   ; si: no
	ld a,(0c94bh)		;64d7   ; 0xC94B
	or a			;64da   ; 0?
	jr nz,L_64E2		;64db   ; no: si
L_64DD:
	xor a			;64dd   ; 0
	ld (0c906h),a		;64de   ; no amanado
	ret			;64e1   ; vuelve
L_64E2:
	ld a,001h		;64e2   ; 1
	ld (0c906h),a		;64e4   ; amanado
	ld a,(0c907h)		;64e7   ; las tiradas
	cp 00fh		;64ea   ; 15?
	jr z,L_6512		;64ec   ; si
	ld b,a			;64ee   ; B
	ld a,(0c03ch)		;64ef   ; el cuadro
	add a,b			;64f2   ; + las tiradas
	and 00fh		;64f3   ; 0-15
	cp 00eh		;64f5   ; 14 o 15?
	call nc,ev74_marca_c94c		;64f7   ; si: 0x6519
L_64FA:
	ld b,a			;64fa   ; B
	add a,a			;64fb   ; x 2...
	add a,b			;64fc   ; A = lo que se suma a HL (suma_a_hl)
	ld hl,06805h		;64fd   ; las paradas
	call 009f5h		;6500   ; -> motor suma_a_hl_m | la entrada
	ld a,(hl)			;6503   ; rodillo 1
	ld (0c925h),a		;6504   ; +5
	inc hl			;6507   ; siguiente
	ld a,(hl)			;6508   ; rodillo 2
	ld (0c92dh),a		;6509   ; +5
	inc hl			;650c   ; siguiente
	ld a,(hl)			;650d   ; rodillo 3
	ld (0c935h),a		;650e   ; +5
	ret			;6511   ; vuelve
L_6512:
	call ev74_marca_c94c		;6512   ; 0xC94C
	ld a,00fh		;6515   ; la 15
	jr L_64FA		;6517   ; y sigue
ev74_marca_c94c:		; Con 0xC94B, 0xC94C = 1; A se guarda
	push af			;6519   ; se guarda
	ld a,(0c94bh)		;651a   ; 0xC94B
	or a			;651d   ; 0?
	jr z,L_6527		;651e   ; si
	ld a,001h		;6520   ; 1
	ld (0c94ch),a		;6522   ; 0xC94C
	pop af			;6525   ; A
	ret			;6526   ; vuelve
L_6527:
	pop af			;6527   ; A
	xor a			;6528   ; 0 (no se usa)
	ret			;6529   ; vuelve
ev74_cifras:		; B bytes en BCD desde HL hacia atras, dos cifras cada uno (0x653E)
	ld a,(hl)			;652a   ; el byte
	and 0f0h		;652b   ; el nibble alto...
	rrca			;652d   ; ...al bajo
	rrca			;652e
	rrca			;652f
	rrca			;6530
	call ev74_cifra		;6531   ; la cifra
	ld a,(hl)			;6534   ; el byte
	and 00fh		;6535   ; el nibble bajo
	call ev74_cifra		;6537   ; la cifra
	dec hl			;653a   ; el de antes
	djnz ev74_cifras		;653b   ; otro
	ret			;653d   ; vuelve
ev74_cifra:		; La cifra A (letra 0x50 + A) y D + 8
	add a,050h		;653e   ; + 0x50
	call ev74_letra		;6540   ; se pinta
	ld a,008h		;6543   ; 8...
	add a,d			;6545   ; ...+ D
	ld d,a			;6546   ; D
	ret			;6547   ; vuelve
ev74_letra:		; La letra A (fuente 1, color 0x0F) en la pagina que se ve, con HL, DE y BC guardados
	push hl			;6548   ; se guardan
	push de			;6549
	push bc			;654a
	ld c,a			;654b   ; C
	ld a,(0c028h)		;654c   ; la que se ve
	ld b,a			;654f   ; B
	ld a,c			;6550   ; la letra
	ld c,00fh		;6551   ; color 0x0F
	call 03783h		;6553   ; -> motor letra_fuente_1_nucleo | se pinta
	pop bc			;6556   ; se recuperan
	pop de			;6557
	pop hl			;6558
	ret			;6559   ; vuelve
ev74_apuesta_pinta:		; La apuesta (0xC942) en 2 cifras en (0x6C, 0x60)
	ld a,(0c942h)		;655a   ; la apuesta
	ld c,a			;655d   ; C
	call ev74_bcd8		;655e   ; a BCD
	ld (0c943h),a		;6561   ; 0xC943
	ld hl,0c943h		;6564   ; el byte
	ld de,06c60h		;6567   ; (0x6C, 0x60)
	ld b,001h		;656a   ; 1 byte
	call ev74_cifras		;656c   ; se pinta
	ret			;656f   ; vuelve
ev74_premio_pinta:		; El premio de las figuras (0x65E1) y, desde 0x6573, el premio (0xC940) en 2 cifras en (0x84, 0x60)
	call ev74_premio		;6570   ; el premio
L_6573:
	ld a,(0c940h)		;6573   ; 0xC940
	ld c,a			;6576   ; C
	call ev74_bcd8		;6577   ; a BCD
	ld (0c941h),a		;657a   ; 0xC941
	ld hl,0c941h		;657d   ; el byte
	ld de,08460h		;6580   ; (0x84, 0x60)
	ld b,001h		;6583   ; 1 byte
	call ev74_cifras		;6585   ; se pinta
	ret			;6588   ; vuelve
ev74_ganancia_pinta:		; La ganancia = premio x apuesta (0x65D2) y, desde 0x658C, la ganancia (0xC944) en 4 cifras en (0x70, 0x70)
	call ev74_ganancia		;6589   ; premio x apuesta
L_658C:
	ld hl,(0c944h)		;658c   ; la ganancia
	call ev74_bcd16		;658f   ; a BCD
	ld (0c946h),de		;6592   ; 0xC946
	ld hl,0c947h		;6596   ; el byte alto
	ld de,07070h		;6599   ; (0x70, 0x70)
	ld b,002h		;659c   ; 2 bytes
	call ev74_cifras		;659e   ; se pinta
	ret			;65a1   ; vuelve
ev74_a_cero:		; La apuesta a 0 y, desde 0x65A6, el premio y la ganancia a 0 y pintados
	xor a			;65a2   ; 0
	ld (0c942h),a		;65a3   ; la apuesta
L_65A6:
	xor a			;65a6   ; 0
	ld (0c940h),a		;65a7   ; el premio
	call L_6573		;65aa   ; se pinta
	ld hl,00000h		;65ad   ; 0
	ld (0c944h),hl		;65b0   ; la ganancia
	call L_658C		;65b3   ; se pinta
	ret			;65b6   ; vuelve
ev74_bcd8:		; A = C en BCD (dos cifras: de 100 para arriba se pierden)
	xor a			;65b7   ; 0
	ld b,008h		;65b8   ; 8 bits
L_65BA:
	rl c		;65ba   ; el bit alto de C...
	adc a,a			;65bc   ; ...al doble de A
	daa			;65bd   ; en decimal
	djnz L_65BA		;65be   ; otro
	ret			;65c0   ; vuelve
ev74_bcd16:		; DE = HL en BCD (cuatro cifras)
	ld de,00000h		;65c1   ; 0
	ld b,010h		;65c4   ; 16 bits
L_65C6:
	add hl,hl			;65c6   ; el bit alto de HL
	ld a,e			;65c7   ; E...
	adc a,a			;65c8   ; ...doble y el bit
	daa			;65c9   ; en decimal
	ld e,a			;65ca   ; E
	ld a,d			;65cb   ; D...
	adc a,a			;65cc   ; ...doble y el acarreo
	daa			;65cd   ; en decimal
	ld d,a			;65ce   ; D
	djnz L_65C6		;65cf   ; otro
	ret			;65d1   ; vuelve
ev74_ganancia:		; 0xC944 = el premio (0xC940) x la apuesta (0xC942)
	ld a,(0c940h)		;65d2   ; el premio
	ld l,a			;65d5   ; L
	ld a,(0c942h)		;65d6   ; la apuesta
	ld h,a			;65d9   ; H
	call 00a3ah		;65da   ; -> motor multiplica | se multiplican
	ld (0c944h),hl		;65dd   ; la ganancia
	ret			;65e0   ; vuelve
ev74_premio:		; 0xC940 = el byte 0x6605 + figura1 x 64 + figura2 x 8 + figura3 (las de en medio)
	ld a,(0c910h)		;65e1   ; la figura 1
	ld l,a			;65e4   ; L
	ld h,000h		;65e5   ; H = 0
	add hl,hl			;65e7   ; x 64
	add hl,hl			;65e8
	add hl,hl			;65e9
	add hl,hl			;65ea
	add hl,hl			;65eb
	add hl,hl			;65ec
	ld a,(0c913h)		;65ed   ; la figura 2
	add a,a			;65f0   ; x 8
	add a,a			;65f1
	add a,a			;65f2
	ld e,a			;65f3   ; E
	ld d,000h		;65f4   ; D = 0
	add hl,de			;65f6   ; sumada
	ld a,(0c916h)		;65f7   ; la figura 3
	ld e,a			;65fa   ; E
	add hl,de			;65fb   ; sumada
	ld de,06605h		;65fc   ; la tabla
	add hl,de			;65ff   ; sumada
	ld a,(hl)			;6600   ; el premio
	ld (0c940h),a		;6601   ; 0xC940
	ret			;6604   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev74_premios: El premio por moneda de cada jugada: 512 bytes, figura1
;   x 64 + figura2 x 8 + figura3
;   0x6605..0x6805  (512 bytes)
DATA_ev74_premios:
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

; ----------------------------------------------------------------------
; DATOS ev74_paradas: Las 16 jugadas amanadas: 3 figuras de parada cada una
;   (rodillo 1, 2 y 3)
;   0x6805..0x6835  (48 bytes)
DATA_ev74_paradas:
	defb 002h,000h,000h,002h,001h,002h,003h,002h,000h,004h,000h,005h,006h,002h,002h,007h	; 6805  ................
	defb 007h,007h,000h,001h,003h,002h,002h,004h,005h,007h,007h,005h,001h,003h,002h,004h	; 6815  ................
	defb 002h,002h,001h,006h,003h,002h,007h,001h,000h,007h,002h,002h,002h,002h,002h,002h	; 6825  ................

; ======================================================================
; CODIGO 0x6835..0x69b1  (380 bytes)
; ======================================================================


ev74_menu_elige:		; Un menu como el de 0x8A: 0xC802 = los textos (HL), 0xC804 = el sitio (DE), 0xC806 = cuantos (B), 0xC807 = el ancho (C); se pinta (0x684B) y se elige (0x688C)
	ld (0c802h),hl		;6835   ; los textos
	ld (0c804h),de		;6838   ; el sitio
	ld a,b			;683c   ; cuantos
	ld (0c806h),a		;683d   ; 0xC806
	ld a,c			;6840   ; el ancho
	ld (0c807h),a		;6841   ; 0xC807
	call ev74_menu_pinta		;6844   ; se pinta
	call ev74_menu_mandos		;6847   ; se elige
	ret			;684a   ; vuelve
ev74_menu_pinta:		; En la pagina 3 borra (0, 0x50) 256 x 16, copia (0xC8, 0xE0) 40 x 16 a (0xD8, 0x50) y escribe los textos 8 a la derecha cada uno; luego a la pantalla (0x68E9)
	ld hl,00050h		;684b   ; HL = el sitio (x, y) (rellena)
	ld bc,00010h		;684e   ; BC = ancho x alto (rellena)
	ld a,022h		;6851   ; A = el byte de color (dos puntos) (rellena)
	ld d,003h		;6853   ; D = la pagina (rellena)
	call 00ed0h		;6855   ; -> motor rellena | se rellena
	ld hl,0c8e0h		;6858   ; HL = desde (x, y) (copia_lmmm)
	ld de,0d850h		;685b   ; DE = a (x, y) (copia_lmmm)
	ld bc,02810h		;685e   ; BC = ancho x alto (copia_lmmm)
	ld a,038h		;6861   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6863   ; -> motor copia_lmmm_nucleo | se copia
	ld de,00050h		;6866   ; (0, 0x50)
	ld a,(0c806h)		;6869   ; cuantos
	ld b,a			;686c   ; B
	ld c,a			;686d   ; C
L_686E:
	push bc			;686e   ; se guarda
	ld a,c			;686f   ; C...
	sub b			;6870   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;6871   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;6874   ; -> motor palabra_de_tabla_m | HL = el texto
	inc hl			;6877   ; los 2 bytes...
	inc hl			;6878   ; ...de sitio, fuera
	ld a,003h		;6879   ; tipo 3
	ld bc,00f02h		;687b   ; fuente 0x0F, colores 2
	call 0381dh		;687e   ; -> motor L_381D | se escribe
	ld a,d			;6881   ; D...
	add a,008h		;6882   ; ...+ 8
	ld d,a			;6884   ; D
	pop bc			;6885   ; BC
	djnz L_686E		;6886   ; otro
	call ev74_menu_a_pantalla		;6888   ; a la pantalla
	ret			;688b   ; vuelve
ev74_menu_mandos:		; Izquierda o derecha mueven 0xC800; el disparo elige; GRAPH: el ultimo y acarreo; con el disparo apretado, a los 0xC950 cuadros elige solo (y luego cada cuadro)
	call 00b81h		;688c   ; -> motor lee_mandos_m | los mandos
	ld hl,0c800h		;688f   ; lo elegido
	ld a,(0c01ah)		;6892   ; lo recien pulsado
	rra			;6895   ; los bits...
	rra			;6896
	rra			;6897   ; ...de las flechas
	jr c,ev74_menu_izquierda		;6898   ; izquierda
	rra			;689a   ; derecha?
	jr c,ev74_menu_derecha		;689b   ; si
	rra			;689d   ; el disparo?
	jr c,ev74_menu_disparo		;689e   ; si
	rra			;68a0   ; GRAPH?
	jr c,ev74_menu_graph		;68a1   ; si
	ld a,(0c01bh)		;68a3   ; lo apretado
	and 010h		;68a6   ; el disparo?
	jr z,L_68B5		;68a8   ; no
	ld hl,0c950h		;68aa   ; la cuenta
	dec (hl)			;68ad   ; - 1
	jr nz,L_68B5		;68ae   ; quedan
	ld a,001h		;68b0   ; 1: cada cuadro
	ld (hl),a			;68b2   ; guardada
	jr ev74_menu_disparo		;68b3   ; elige
L_68B5:
	call 005bdh		;68b5   ; -> motor espera_cuadro_m | un cuadro
	jr ev74_menu_mandos		;68b8   ; otra
ev74_menu_izquierda:		; 0xC800 - 1; desde 0, el ultimo
	ld a,(hl)			;68ba   ; el elegido
	or a			;68bb   ; 0?
	jr nz,L_68C2		;68bc   ; no
	ld a,(0c806h)		;68be   ; cuantos
	ld (hl),a			;68c1   ; a 0xC800
L_68C2:
	dec (hl)			;68c2   ; - 1
	jr L_68D1		;68c3   ; y sigue
ev74_menu_derecha:		; 0xC800 + 1; desde el ultimo, 0; el sonido 0x64 y la cuenta otra vez a 32
	ld a,(0c806h)		;68c5   ; cuantos...
	dec a			;68c8   ; ...- 1
	ld b,a			;68c9   ; B
	ld a,(hl)			;68ca   ; el elegido
	cp b			;68cb   ; menos?
	jr c,L_68D0		;68cc   ; si
	ld (hl),0ffh		;68ce   ; 0xFF
L_68D0:
	inc (hl)			;68d0   ; + 1
L_68D1:
	ld a,064h		;68d1   ; el sonido 0x64
	call 00257h		;68d3   ; -> motor L_0257 | se pide
	call ev74_menu_a_pantalla		;68d6   ; a la pantalla
	ld a,020h		;68d9   ; 32
	ld (0c950h),a		;68db   ; la cuenta
	jr ev74_menu_mandos		;68de   ; otra
ev74_menu_disparo:		; Sin acarreo: elegido
	or a			;68e0   ; sin acarreo
	ret			;68e1   ; vuelve
ev74_menu_graph:		; 0xC800 = el ultimo (END) y acarreo
	ld a,(0c806h)		;68e2   ; cuantos...
	dec a			;68e5   ; ...- 1
	ld (hl),a			;68e6   ; el elegido
	scf			;68e7   ; acarreo
	ret			;68e8   ; vuelve
ev74_menu_a_pantalla:		; La franja del menu de la pagina 3 a su sitio (0xC804) en la que se ve; espera al VDP; el elegido otra vez con color 0x0102
	ld a,(0c807h)		;68e9   ; el ancho
	ld b,a			;68ec   ; B
	ld c,008h		;68ed   ; 8 de alto
	ld hl,00050h		;68ef   ; (0, 0x50)
	ld de,(0c804h)		;68f2   ; DE = a (x, y) (copia_lmmm)
	ld a,(0c028h)		;68f6   ; la que se ve
	add a,a			;68f9   ; x 16
	add a,a			;68fa
	add a,a			;68fb
	add a,a			;68fc
	and 030h		;68fd   ; bits 4-5
	or 0c0h		;68ff   ; A = paginas y operacion logica (copia_lmmm)
	call 00f92h		;6901   ; -> motor copia_lmmm_nucleo | se copia
	call 00dc2h		;6904   ; -> motor L_0DC2 | espera al VDP
	ld a,(0c800h)		;6907   ; A = la entrada (palabra_de_tabla)
	ld hl,(0c802h)		;690a   ; HL = la tabla de palabras (palabra_de_tabla)
	call 00a10h		;690d   ; -> motor palabra_de_tabla_m | HL = el suyo
	ld bc,00102h		;6910   ; colores
	call 037d9h		;6913   ; -> motor L_37D9 | se escribe
	ret			;6916   ; vuelve
ev74_dinero:		; El dinero (0xCE8D) en decimal (0xC808-0xC80A) en (0x58, 0xA8), detras de la letra 0xE2
	ld hl,(0ce8dh)		;6917   ; el dinero
	ld de,058a8h		;691a   ; (0x58, 0xA8)
	push de			;691d   ; se guarda
	ex de,hl			;691e   ; a HL
	call 00b68h		;691f   ; -> motor hl_a_bcd | en decimal
	ld a,e			;6922   ; E
	ld (0c808h),a		;6923   ; 0xC808
	ld a,d			;6926   ; D
	ld (0c809h),a		;6927   ; 0xC809
	ld a,c			;692a   ; C
	ld (0c80ah),a		;692b   ; 0xC80A
	pop de			;692e   ; el sitio
	call ev74_letra_e2		;692f   ; la letra 0xE2
	ld hl,0c80ah		;6932   ; las cifras
	call 02fdeh		;6935   ; -> motor L_2FDE | se escriben
	ret			;6938   ; vuelve
ev74_letra_e2:		; Espera al VDP; la letra 0xE2 con color 2 en DE y D + 8
	call 00dc2h		;6939   ; -> motor L_0DC2 | espera al VDP
	ld a,(0c028h)		;693c   ; la que se ve
	ld b,a			;693f   ; B
	ld a,0e2h		;6940   ; la letra 0xE2
	ld c,002h		;6942   ; color 2
	call 03783h		;6944   ; -> motor letra_fuente_1_nucleo | se pinta
	ld a,d			;6947   ; D...
	add a,008h		;6948   ; ...+ 8
	ld d,a			;694a   ; D
	ret			;694b   ; vuelve
ev74_hay_dinero:		; 0xC810 = 1 si el dinero es menor que DE (0x69AB); si no, 0
	ld hl,(0ce8dh)		;694c   ; el dinero
	call ev74_compara		;694f   ; contra DE
	ld a,001h		;6952   ; 1
	ld (0c810h),a		;6954   ; no hay
	ret c			;6957   ; menos: vuelve
	xor a			;6958   ; 0
	ld (0c810h),a		;6959   ; hay
	ret			;695c   ; vuelve
ev74_cobra:		; La cuenta (HL) pasa al dinero de 50 en 50 (desde 1000) o de 5 en 5, con el dinero, la ganancia y el sonido 0x91 cada cuadro; para cuando sus dos bytes son iguales (0x0000); el dinero no pasa de 0xFFFF
	push hl			;695d   ; la cuenta...
	pop ix		;695e   ; ...a IX
L_6960:
	call ev74_bytes_iguales		;6960   ; bytes iguales?
	ret z			;6963   ; si: vuelve
	ld l,(ix+000h)		;6964   ; el bajo
	ld h,(ix+001h)		;6967   ; el alto
	call ev74_paso		;696a   ; el paso
	or a			;696d   ; sin acarreo
	sbc hl,bc		;696e   ; - el paso
	ld (ix+000h),l		;6970   ; guardado
	ld (ix+001h),h		;6973
	ld hl,(0ce8dh)		;6976   ; el dinero
	add hl,bc			;6979   ; + el paso
	jr nc,L_697F		;697a   ; sin pasar
	ld hl,0ffffh		;697c   ; 0xFFFF
L_697F:
	ld (0ce8dh),hl		;697f   ; guardado
	push ix		;6982   ; se guarda
	call ev74_dinero		;6984   ; el dinero
	call L_658C		;6987   ; la ganancia
	call 005bdh		;698a   ; -> motor espera_cuadro_m | un cuadro
	pop ix		;698d   ; IX
	ld a,091h		;698f   ; el sonido 0x91
	call 00257h		;6991   ; -> motor L_0257 | se pide
	jr L_6960		;6994   ; otra
ev74_paso:		; BC = 50 si HL >= 1000; si no, 5
	ld de,003e8h		;6996   ; 1000
	ld bc,00032h		;6999   ; 50
	call ev74_compara		;699c   ; contra HL
	ret nc			;699f   ; 1000 o mas: vuelve
	ld bc,00005h		;69a0   ; 5
	ret			;69a3   ; vuelve
ev74_bytes_iguales:		; Z si los dos bytes de (IX) son iguales
	ld a,(ix+000h)		;69a4   ; el bajo
	cp (ix+001h)		;69a7   ; el alto?
	ret			;69aa   ; vuelve
ev74_compara:		; HL contra DE: Z si son iguales, acarreo si HL es menor
	ld a,h			;69ab   ; H
	cp d			;69ac   ; contra D
	ret nz			;69ad   ; distintos: vuelve
	ld a,l			;69ae   ; L
	cp e			;69af   ; contra E
	ret			;69b0   ; vuelve

; ----------------------------------------------------------------------
; DATOS ev74_ceros: El resto del fichero a cero
;   0x69b1..0x7000  (1615 bytes)
DATA_ev74_ceros:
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
