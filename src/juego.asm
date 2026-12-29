; ==========================================================================
; MAD MIX GAME - MSX (Topo Soft) - el programa, los dibujos y la musica
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08400


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l87b6h:	equ 0x087b6
l87bch:	equ 0x087bc
l87c2h:	equ 0x087c2
l87c8h:	equ 0x087c8
l87ceh:	equ 0x087ce
l87d4h:	equ 0x087d4

; ======================================================================
; CODIGO 0x8400..0x8424  (36 bytes)
; ======================================================================


arranque:		; La pila, y salta al principio de verdad
	ld sp,0fff0h		;8400
	jp empieza_el_programa		;8403   ; la portada, con la musica
a_pinta_una_figura:		; Tabla de saltos: el otro bloque llama aqui
	jp pinta_una_figura		;8406   ; 24 por 24 puntos, con mascara, en cualquier punto
a_olvida_las_figuras:		; Tabla de saltos; por esta no llama nadie
	jp olvida_las_figuras		;8409   ; empieza una escena nueva
a_espera_un_cuadro:		; Tabla de saltos
	jp espera_un_cuadro		;840c   ; avisa de que la escena esta lista y espera a que se vea
a_pon_la_interrupcion:		; Tabla de saltos
	jp pon_la_interrupcion		;840f   ; un jp a la nuestra en 0x0038
a_lee_el_mando:		; Tabla de saltos
	jp lee_el_mando		;8412   ; E, las cinco teclas y la pausa
a_suma_puntos:		; Tabla de saltos
	jp suma_puntos		;8415   ; DE cientos, y los escribe
a_corre_la_ventana:		; Tabla de saltos
	jp corre_la_ventana		;8418   ; cuatro puntos hacia donde ande Mad Mix
a_monta_la_ventana:		; Tabla de saltos
	jp monta_la_ventana		;841b   ; entera, y el marcador
a_pinta_una_loseta:		; Tabla de saltos
	jp pinta_una_loseta		;841e   ; en el bufer, sin esperar a que vuelva a entrar
a_loseta_del_mapa:		; Tabla de saltos
	jp loseta_del_mapa		;8421   ; HL, la que hay en B, C

; ----------------------------------------------------------------------
; DATOS suelto_8424: Tres bytes que nadie usa
;   0x8424..0x8427  (3 bytes)
DATA_suelto_8424:
	defb 0c3h,0dah,08ch	; 8424

; ----------------------------------------------------------------------
; DATOS variables_de_las_figuras: Donde se pinta, que dibujo y cuantas van
;   0x8427..0x8440  (25 bytes)
DATA_variables_de_las_figuras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8427  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8437  .........

; ======================================================================
; CODIGO 0x8440..0x86b9  (633 bytes)
; ======================================================================


pinta_una_figura:		; 24 por 24 puntos, con mascara, en cualquier punto; guarda lo que tapa
	bit 7,e		;8440   ; bit 7 de E?
	ret nz			;8442   ; sale de pinta_una_figura si no es cero
	push af			;8443   ; guarda A y banderas: hace falta para otra cosa (cuantas figuras hay pintadas)
	ld a,(08437h)		;8444   ; cuantas figuras hay pintadas
	cp 00ah		;8447   ; cuantas figuras hay pintadas: 0x0A?
	jr nc,fuera_de_la_ventana		;8449   ; no: no la pinta
	ld a,b			;844b
	cp 040h		;844c   ; 0x40?
	jr nc,fuera_de_la_ventana		;844e   ; no: no la pinta
	ld a,e			;8450
	cp 004h		;8451   ; 4?
	jr nc,fuera_de_la_ventana_1		;8453   ; no: adelante, a 0x8457
fuera_de_la_ventana:		; No la pinta
	pop af			;8455   ; A y banderas otra vez, como en 0x8443
	ret			;8456   ; fin de fuera_de_la_ventana
fuera_de_la_ventana_1:
	cp 074h		;8457   ; 0x74?
	jr nc,fuera_de_la_ventana		;8459   ; no: no la pinta
	pop af			;845b   ; saca A y banderas, que se guardo antes de llegar aqui
	push af			;845c   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;845d   ; guarda HL: se saca mas adelante, en otra parte
	push de			;845e   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;845f   ; guarda BC: se saca mas adelante, en otra parte
	push af			;8460   ; guarda A y banderas mientras llama a linea_del_bufer
	push bc			;8461   ; guarda BC mientras llama a linea_del_bufer
	bit 5,a		;8462   ; bit 5 de A?
	ld hl,0843eh		;8464   ; hasta que linea se ve
	ld (hl),090h		;8467   ; 0x90, en hasta que linea se ve
	jr z,fuera_de_la_ventana_2		;8469   ; si: adelante, a 0x846D: el sitio de la figura
	ld (hl),0b0h		;846b   ; 0xB0, en hasta que linea se ve
fuera_de_la_ventana_2:
	sla e		;846d   ; E: x 2
	res 0,d		;846f   ; quita el bit 0 de D
	ld (08431h),de		;8471   ; guarda el sitio de la figura
	ld a,(08437h)		;8475   ; cuantas figuras hay pintadas
	ld l,a			;8478   ; cuantas figuras hay pintadas, a L
	ld h,000h		;8479   ; H a cero, para multiplicar solo L
	add hl,hl			;847b   ; x 4: cuantas figuras hay pintadas
	add hl,hl			;847c   ; x 4: cuantas figuras hay pintadas
	ld c,l			;847d   ; cuantas figuras hay pintadas, a C
	ld b,h			;847e   ; H a cero, para multiplicar solo L, a B
	add hl,hl			;847f   ; HL x 2, y ya esta
	add hl,bc			;8480   ; HL + BC
	ld bc,092e3h		;8481
	add hl,bc			;8484   ; HL + diez
	push hl			;8485   ; HL pasa a IX
	pop ix		;8486   ; y ya esta en IX
	ld a,e			;8488
	ld hl,087fbh		;8489   ; por que columna se ve la figura
	and 0f8h		;848c   ; A: solo los bits de 0xF8
	rrca			;848e   ; A: gira a la derecha
	rrca			;848f   ; A: gira a la derecha
	rrca			;8490   ; A: gira a la derecha
	add a,l			;8491   ; A + por que columna se ve la figura
	ld l,a			;8492
	ld a,(hl)			;8493   ; lee el byte que toca: la mascara de la primera columna
	ld (ix+007h),a		;8494   ; guarda la mascara de la primera columna
	inc hl			;8497   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8498   ; lee el byte que toca: la mascara de la segunda
	ld (ix+008h),a		;8499   ; guarda la mascara de la segunda
	inc hl			;849c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;849d   ; lee el byte que toca: la mascara de la tercera
	ld (ix+009h),a		;849e   ; guarda la mascara de la tercera
	ld hl,0843eh		;84a1   ; hasta que linea se ve
	ld a,d			;84a4
	cp (hl)			;84a5   ; A, contra hasta que linea se ve
	jr c,fuera_de_la_ventana_3		;84a6   ; si: adelante, a 0x84A9: HL = 0xDC00 mas 32 por B mas C entre 8
	xor a			;84a8   ; A a cero, para HL = 0xDC00 mas 32 por B mas C entre 8
fuera_de_la_ventana_3:
	ld c,e			;84a9
	add a,010h		;84aa   ; A + 0x10
	ld b,a			;84ac
	call linea_del_bufer		;84ad   ; HL = 0xDC00 mas 32 por B mas C entre 8
	ld (ix+002h),l		;84b0   ; guarda donde se pinta
	ld (ix+003h),h		;84b3   ; guarda donde se pinta, byte alto
	pop bc			;84b6   ; BC otra vez, como en 0x8461
	ld l,b			;84b7
	ld h,000h		;84b8   ; H a cero, para multiplicar solo L
	add hl,hl			;84ba   ; x 4: donde se pinta, byte alto
	add hl,hl			;84bb   ; x 4: donde se pinta, byte alto
	ld bc,091c3h		;84bc
	add hl,bc			;84bf   ; HL + sesenta y cuatro
	ld c,(hl)			;84c0   ; C, byte bajo: el dibujo
	inc hl			;84c1   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;84c2   ; B, byte alto: el dibujo
	ld (08433h),bc		;84c3   ; guarda el dibujo
	inc hl			;84c7   ; HL al byte siguiente, que es el que toca
	push hl			;84c8   ; guarda HL: hace falta para otra cosa (el pico del dibujo)
	ld a,(hl)			;84c9   ; lee el byte que toca
	and 007h		;84ca   ; sesenta y cuatro: solo los bits de 7
	ld (0843fh),a		;84cc   ; guarda el pico del dibujo
	ld a,003h		;84cf   ; 3, para el ancho del dibujo
	ld (08435h),a		;84d1   ; guarda el ancho del dibujo
	inc hl			;84d4   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;84d5   ; lee el byte que toca: el alto del dibujo
	ld (08436h),a		;84d6   ; guarda el alto del dibujo
	ld l,000h		;84d9
	ld e,a			;84db   ; sesenta y cuatro, a E
	ld a,(08432h)		;84dc
	ld d,a			;84df
	add a,e			;84e0   ; A + sesenta y cuatro
	jr nc,fuera_de_la_ventana_4		;84e1   ; no: adelante, a 0x84EE: hasta que linea se ve
	ld h,a			;84e3
	ld a,e			;84e4   ; sesenta y cuatro, a A
	sub h			;84e5   ; sesenta y cuatro - H
	ld l,a			;84e6
	add a,a			;84e7   ; el paso por dos
	add a,l			;84e8
	add a,a			;84e9   ; por seis bytes cada linea
	ld l,a			;84ea
	ld a,h			;84eb
	jr recorta_por_abajo		;84ec   ; las lineas que quepan
fuera_de_la_ventana_4:
	push hl			;84ee   ; guarda HL: hace falta para otra cosa (hasta que linea se ve)
	ld hl,0843eh		;84ef   ; hasta que linea se ve
	sub (hl)			;84f2   ; A - hasta que linea se ve
	pop hl			;84f3   ; HL otra vez, como en 0x84EE
	ld h,a			;84f4
	ld a,e			;84f5   ; sesenta y cuatro, a A
	jr c,recorta_por_abajo		;84f6   ; si: las lineas que quepan
	sub h			;84f8   ; sesenta y cuatro - H
	jr z,fuera_de_la_ventana_5		;84f9   ; si: adelante, a 0x84FD
	jr nc,recorta_por_abajo		;84fb   ; no: las lineas que quepan
fuera_de_la_ventana_5:
	pop hl			;84fd   ; HL otra vez, como en 0x84C8
	pop af			;84fe   ; A y banderas otra vez, como en 0x8460
	jp fin_de_la_figura		;84ff   ; repone los registros
recorta_por_abajo:		; Las lineas que quepan
	ld h,000h		;8502   ; 0, para su dibujo, byte alto
	add hl,bc			;8504   ; HL + BC
	ld (ix+000h),l		;8505   ; guarda su dibujo
	ld (ix+001h),h		;8508   ; guarda su dibujo, byte alto
	srl a		;850b   ; A: entre 2
	jr nz,recorta_por_abajo_1		;850d   ; no: adelante, a 0x8510: cuantas lineas
	inc a			;850f
recorta_por_abajo_1:
	ld (ix+004h),a		;8510   ; guarda cuantas lineas
	ld hl,08437h		;8513   ; cuantas figuras hay pintadas
	ld a,(hl)			;8516   ; lee cuantas figuras hay pintadas
	and a			;8517   ; mira si A es cero
	jr nz,recorta_por_abajo_2		;8518   ; no: adelante, a 0x851F: lo que tapan
	ld de,00500h		;851a
	jr recorta_por_abajo_3		;851d   ; adelante, a 0x8523: lo que tapa
recorta_por_abajo_2:
	ld de,(08438h)		;851f   ; lo que tapan
recorta_por_abajo_3:
	ld (ix+005h),e		;8523   ; guarda lo que tapa
	ld (ix+006h),d		;8526   ; guarda lo que tapa, byte alto
	inc (hl)			;8529   ; cuantas figuras hay pintadas + 1
	call guarda_lo_que_tapa		;852a   ; tres casillas de ancho
	ld a,(08436h)		;852d   ; el alto del dibujo
	add a,a			;8530   ; x 2: el alto del dibujo
	ld b,a			;8531   ; seis bytes por linea: los de mascara y los de dibujo
	pop hl			;8532   ; saca HL, que se guardo antes de llegar aqui
	pop af			;8533   ; saca A y banderas, que se guardo antes de llegar aqui
	and 0c0h		;8534   ; A: solo los bits de 0xC0
	ld d,a			;8536
	ld a,(hl)			;8537   ; lee el byte que toca
	and 0c0h		;8538   ; A: solo los bits de 0xC0
	xor d			;853a
	ld d,a			;853b
	and 080h		;853c   ; A: solo los bits de 0x80
	jr z,recorta_por_abajo_4		;853e   ; si: adelante, a 0x8545
	xor (hl)			;8540
	ld (hl),a			;8541   ; lo guarda donde apunta HL
	call gira_el_dibujo_de_lado		;8542   ; dentro de la propia memoria
recorta_por_abajo_4:
	ld a,d			;8545
	and 040h		;8546   ; A: solo los bits de 0x40
	jr z,recorta_por_abajo_5		;8548   ; si: adelante, a 0x854F: el sitio de la figura
	xor (hl)			;854a
	ld (hl),a			;854b   ; lo guarda donde apunta HL
	call gira_el_dibujo_de_arriba_abajo		;854c   ; dentro de la propia memoria
recorta_por_abajo_5:
	ld a,(08431h)		;854f   ; el sitio de la figura
	bit 7,(hl)		;8552   ; bit 7 de lo que hay en HL?
	ld iy,corre_a_la_derecha		;8554   ; la rutina: los puntos que hagan falta, y tres bytes
	jr z,recorta_por_abajo_6		;8558   ; si: adelante, a 0x856D: cuantas lineas
	ld l,a			;855a   ; el sitio de la figura, a L
	ld a,(0843fh)		;855b   ; el pico del dibujo
	and a			;855e   ; es cero? (el pico del dibujo)
	ld a,l			;855f   ; el sitio de la figura, a A
	jr z,recorta_por_abajo_6		;8560   ; si: adelante, a 0x856D: cuantas lineas
	cpl			;8562
	ld l,a			;8563   ; el sitio de la figura, a L
	ld iy,corre_a_la_izquierda		;8564   ; la rutina: los puntos que hagan falta, y tres bytes
	ld a,(0843fh)		;8568   ; el pico del dibujo
	add a,l			;856b   ; el pico del dibujo + el sitio de la figura
	inc a			;856c   ; uno menos, al ir girada
recorta_por_abajo_6:
	and 007h		;856d   ; el pico del dibujo + el sitio de la figura: solo los bits de 7
	exx			;856f   ; cambia al otro juego de registros: cuantas lineas
	ld c,a			;8570   ; el pico del dibujo + el sitio de la figura, a C
	exx			;8571   ; vuelve a los de antes: cuantas lineas
	ld a,(ix+004h)		;8572   ; cuantas lineas
	ld l,(ix+000h)		;8575   ; su dibujo
	ld h,(ix+001h)		;8578   ; su dibujo, byte alto
	ld (0843ch),hl		;857b   ; guarda el sitio en el dibujo
	ld l,(ix+002h)		;857e   ; donde se pinta
	ld h,(ix+003h)		;8581   ; donde se pinta, byte alto
linea_siguiente_hacia_la_izquierda:		; Saca de la pila la mascara y el dibujo
	ex af,af'			;8584   ; guarda A en el otro juego: la pila, mientras se pinta con ella
	di			;8585   ; sin interrupciones mientras: la pila, mientras se pinta con ella
	ld (0843ah),sp		;8586   ; guarda la pila, mientras se pinta con ella
	ld sp,(0843ch)		;858a   ; el sitio en el dibujo
	pop de			;858e   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;858f   ; saca BC, que se guardo antes de llegar aqui
	exx			;8590   ; cambia al otro juego de registros: el sitio en el dibujo
	pop hl			;8591   ; saca HL, que se guardo antes de llegar aqui
	ld (0843ch),sp		;8592   ; guarda el sitio en el dibujo
	ld sp,(0843ah)		;8596   ; la pila, mientras se pinta con ella
	ei			;859a   ; vuelven las interrupciones, y con ellas la musica
	ld a,c			;859b
	ld b,a			;859c
	and a			;859d   ; mira si A es cero
	exx			;859e   ; vuelve a los de antes
	ld a,b			;859f
	jp (iy)		;85a0
pon_tres_bytes_al_reves:		; De derecha a izquierda
	ld b,a			;85a2
	ld a,(hl)			;85a3   ; lee el byte que toca
	and c			;85a4
	exx			;85a5   ; cambia al otro juego de registros
	or h			;85a6
	exx			;85a7   ; vuelve a los de antes
	ld (hl),a			;85a8   ; lo guarda donde apunta HL
	dec l			;85a9
	ld a,(hl)			;85aa   ; lee el byte que toca
	and d			;85ab
	exx			;85ac   ; cambia al otro juego de registros
	or l			;85ad
	exx			;85ae   ; vuelve a los de antes
	ld (hl),a			;85af   ; lo guarda donde apunta HL
	dec l			;85b0
	ld a,(hl)			;85b1   ; lee el byte que toca
	and e			;85b2
	or b			;85b3
	ld (hl),a			;85b4   ; lo guarda donde apunta HL
	ld bc,00020h		;85b5   ; 32: para sumarlo
	add hl,bc			;85b8   ; HL + 32: para sumarlo
	ex af,af'			;85b9   ; guarda A en el otro juego
	dec a			;85ba
	jp nz,linea_siguiente_hacia_la_izquierda		;85bb   ; no: saca de la pila la mascara y el dibujo
	jp fin_de_la_figura		;85be   ; repone los registros
corre_a_la_derecha:		; Los puntos que hagan falta, y tres bytes
	jr z,corre_a_la_derecha_2		;85c1   ; si: adelante, a 0x85D8
	ex de,hl			;85c3   ; HL pasa a DE, y al reves
	exx			;85c4   ; cambia al otro juego de registros
corre_a_la_derecha_1:
	and a			;85c5   ; mira si A es cero
	rra			;85c6   ; A: a la derecha: el bit 0 sale al acarreo
	rr l		;85c7   ; L: a la derecha, con el acarreo
	rr h		;85c9   ; H: a la derecha, con el acarreo
	exx			;85cb   ; vuelve a los de antes
	scf			;85cc   ; acarreo: corre_a_la_derecha dice que no
	rr l		;85cd   ; L: a la derecha, con el acarreo
	rr h		;85cf   ; H: a la derecha, con el acarreo
	rr c		;85d1   ; C: a la derecha, con el acarreo
	exx			;85d3   ; cambia al otro juego de registros
	djnz corre_a_la_derecha_1		;85d4   ; repite desde 0x85C5, B vueltas
	exx			;85d6   ; vuelve a los de antes
	ex de,hl			;85d7   ; HL pasa a DE, y al reves
corre_a_la_derecha_2:
	ld b,a			;85d8
	ld a,(hl)			;85d9   ; lee el byte que toca
	and e			;85da
	or b			;85db
	ld (hl),a			;85dc   ; lo guarda donde apunta HL
	inc l			;85dd
	ld a,(hl)			;85de   ; lee el byte que toca
	and d			;85df
	exx			;85e0   ; cambia al otro juego de registros
	or l			;85e1
	exx			;85e2   ; vuelve a los de antes
	ld (hl),a			;85e3   ; lo guarda donde apunta HL
	inc l			;85e4
	ld a,(hl)			;85e5   ; lee el byte que toca
	and c			;85e6
	exx			;85e7   ; cambia al otro juego de registros
	or h			;85e8
	exx			;85e9   ; vuelve a los de antes
	ld (hl),a			;85ea   ; lo guarda donde apunta HL
	ld bc,00020h		;85eb   ; 32: para sumarlo
	add hl,bc			;85ee   ; HL + 32: para sumarlo
	di			;85ef   ; sin interrupciones mientras: la pila, mientras se pinta con ella
	ld (0843ah),sp		;85f0   ; guarda la pila, mientras se pinta con ella
	ld sp,(0843ch)		;85f4   ; el sitio en el dibujo
	pop de			;85f8   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;85f9   ; saca BC, que se guardo antes de llegar aqui
	exx			;85fa   ; cambia al otro juego de registros: el sitio en el dibujo
	pop hl			;85fb   ; saca HL, que se guardo antes de llegar aqui
	ld (0843ch),sp		;85fc   ; guarda el sitio en el dibujo
otra_linea_a_la_derecha:		; La siguiente
	ld sp,(0843ah)		;8600   ; la pila, mientras se pinta con ella
	ei			;8604   ; vuelven las interrupciones, y con ellas la musica
	ld a,c			;8605
	ld b,a			;8606
	and a			;8607   ; mira si A es cero
	exx			;8608   ; cambia al otro juego de registros
	ld a,b			;8609
	jr z,otra_linea_a_la_derecha_2		;860a   ; si: adelante, a 0x8621: de derecha a izquierda
	ex de,hl			;860c   ; HL pasa a DE, y al reves
	exx			;860d   ; vuelve a los de antes
otra_linea_a_la_derecha_1:
	and a			;860e   ; mira si A es cero
	rra			;860f   ; A: a la derecha: el bit 0 sale al acarreo
	rr l		;8610   ; L: a la derecha, con el acarreo
	rr h		;8612   ; H: a la derecha, con el acarreo
	exx			;8614   ; cambia al otro juego de registros
	scf			;8615   ; acarreo: otra_linea_a_la_derecha dice que no
	rr l		;8616   ; L: a la derecha, con el acarreo
	rr h		;8618   ; H: a la derecha, con el acarreo
	rr c		;861a   ; C: a la derecha, con el acarreo
	exx			;861c   ; vuelve a los de antes
	djnz otra_linea_a_la_derecha_1		;861d   ; repite desde 0x860E, B vueltas
	exx			;861f   ; cambia al otro juego de registros
	ex de,hl			;8620   ; HL pasa a DE, y al reves
otra_linea_a_la_derecha_2:
	jp pon_tres_bytes_al_reves		;8621   ; de derecha a izquierda
corre_a_la_izquierda:		; Los puntos que hagan falta, y tres bytes
	jr z,corre_a_la_izquierda_2		;8624   ; si: adelante, a 0x863B
	ex de,hl			;8626   ; HL pasa a DE, y al reves
	exx			;8627   ; cambia al otro juego de registros
corre_a_la_izquierda_1:
	and a			;8628   ; mira si A es cero
	rl h		;8629   ; H: a la izquierda, con el acarreo
	rl l		;862b   ; L: a la izquierda, con el acarreo
	rla			;862d   ; A: a la izquierda, con el acarreo
	exx			;862e   ; vuelve a los de antes
	scf			;862f   ; acarreo: corre_a_la_izquierda dice que no
	rl c		;8630   ; C: a la izquierda, con el acarreo
	rl h		;8632   ; H: a la izquierda, con el acarreo
	rl l		;8634   ; L: a la izquierda, con el acarreo
	exx			;8636   ; cambia al otro juego de registros
	djnz corre_a_la_izquierda_1		;8637   ; repite desde 0x8628, B vueltas
	exx			;8639   ; vuelve a los de antes
	ex de,hl			;863a   ; HL pasa a DE, y al reves
corre_a_la_izquierda_2:
	ld b,a			;863b
	ld a,(hl)			;863c   ; lee el byte que toca
	and e			;863d
	or b			;863e
	ld (hl),a			;863f   ; lo guarda donde apunta HL
	inc l			;8640
	ld a,(hl)			;8641   ; lee el byte que toca
	and d			;8642
	exx			;8643   ; cambia al otro juego de registros
	or l			;8644
	exx			;8645   ; vuelve a los de antes
	ld (hl),a			;8646   ; lo guarda donde apunta HL
	inc l			;8647
	ld a,(hl)			;8648   ; lee el byte que toca
	and c			;8649
	exx			;864a   ; cambia al otro juego de registros
	or h			;864b
	exx			;864c   ; vuelve a los de antes
	ld (hl),a			;864d   ; lo guarda donde apunta HL
	ld bc,00020h		;864e   ; 32: para sumarlo
	add hl,bc			;8651   ; HL + 32: para sumarlo
	di			;8652   ; sin interrupciones mientras: la pila, mientras se pinta con ella
	ld (0843ah),sp		;8653   ; guarda la pila, mientras se pinta con ella
	ld sp,(0843ch)		;8657   ; el sitio en el dibujo
	pop de			;865b   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;865c   ; saca BC, que se guardo antes de llegar aqui
	exx			;865d   ; cambia al otro juego de registros: el sitio en el dibujo
	pop hl			;865e   ; saca HL, que se guardo antes de llegar aqui
	ld (0843ch),sp		;865f   ; guarda el sitio en el dibujo
otra_linea_a_la_izquierda:		; La siguiente
	ld sp,(0843ah)		;8663   ; la pila, mientras se pinta con ella
	ei			;8667   ; vuelven las interrupciones, y con ellas la musica
	ld a,c			;8668
	ld b,a			;8669
	and a			;866a   ; mira si A es cero
	exx			;866b   ; cambia al otro juego de registros
	ld a,b			;866c
	jr z,otra_linea_a_la_izquierda_2		;866d   ; si: adelante, a 0x8684: de derecha a izquierda
	ex de,hl			;866f   ; HL pasa a DE, y al reves
	exx			;8670   ; vuelve a los de antes
otra_linea_a_la_izquierda_1:
	and a			;8671   ; mira si A es cero
	rl h		;8672   ; H: a la izquierda, con el acarreo
	rl l		;8674   ; L: a la izquierda, con el acarreo
	rla			;8676   ; A: a la izquierda, con el acarreo
	exx			;8677   ; cambia al otro juego de registros
	scf			;8678   ; acarreo: otra_linea_a_la_izquierda dice que no
	rl c		;8679   ; C: a la izquierda, con el acarreo
	rl h		;867b   ; H: a la izquierda, con el acarreo
	rl l		;867d   ; L: a la izquierda, con el acarreo
	exx			;867f   ; vuelve a los de antes
	djnz otra_linea_a_la_izquierda_1		;8680   ; repite desde 0x8671, B vueltas
	exx			;8682   ; cambia al otro juego de registros
	ex de,hl			;8683   ; HL pasa a DE, y al reves
otra_linea_a_la_izquierda_2:
	jp pon_tres_bytes_al_reves		;8684   ; de derecha a izquierda
guarda_lo_que_tapa:		; Tres casillas de ancho
	ld l,(ix+005h)		;8687   ; lo que tapa
	ld h,(ix+006h)		;868a   ; lo que tapa, byte alto
	ld e,(ix+002h)		;868d   ; donde se pinta
	ld d,(ix+003h)		;8690   ; donde se pinta, byte alto
	ex de,hl			;8693   ; HL pasa a DE: donde se pinta, byte alto
	ld a,(ix+004h)		;8694   ; cuantas lineas
	ld bc,000ffh		;8697   ; 255: para sumarlo
guarda_lo_que_tapa_1:
	ldi		;869a   ; copia un byte
	ldi		;869c   ; copia un byte
	ldi		;869e   ; copia un byte
	ld c,01dh		;86a0
	add hl,bc			;86a2   ; HL + BC
	ldi		;86a3   ; copia un byte
	ldi		;86a5   ; copia un byte
	ldi		;86a7   ; copia un byte
	ld c,01dh		;86a9
	add hl,bc			;86ab   ; HL + BC
	dec a			;86ac   ; cuantas lineas - 1
	jp nz,guarda_lo_que_tapa_1		;86ad   ; no: atras, a 0x869A
	ld (08438h),de		;86b0   ; guarda lo que tapan
	ld (086b9h),ix		;86b4   ; guarda la ficha de la ultima figura
	ret			;86b8   ; fin de guarda_lo_que_tapa

; ----------------------------------------------------------------------
; DATOS ficha_de_la_ultima_figura: Para reponer lo que tapa
;   0x86b9..0x86bb  (2 bytes)
DATA_ficha_de_la_ultima_figura:
	defb 000h,000h	; 86b9

; ======================================================================
; CODIGO 0x86bb..0x8779  (190 bytes)
; ======================================================================


repon_lo_tapado:		; Las figuras, de la ultima a la primera
	ld ix,(086b9h)		;86bb   ; la ficha de la ultima figura
repon_lo_tapado_1:
	ld hl,08437h		;86bf   ; cuantas figuras hay pintadas
	ld a,(hl)			;86c2   ; lee cuantas figuras hay pintadas
	dec (hl)			;86c3   ; cuantas figuras hay pintadas - 1
	and a			;86c4   ; mira si A es cero
	ret z			;86c5   ; sale de repon_lo_tapado si es cero
	ld l,(ix+005h)		;86c6   ; lo que tapa
	ld h,(ix+006h)		;86c9   ; lo que tapa, byte alto
	ld e,(ix+002h)		;86cc   ; donde se pinta
	ld d,(ix+003h)		;86cf   ; donde se pinta, byte alto
	ex de,hl			;86d2   ; HL pasa a DE: cuantas figuras hay pintadas
	ld a,(ix+004h)		;86d3   ; cuantas lineas
	ld bc,000ffh		;86d6
repon_lo_tapado_2:
	ex de,hl			;86d9   ; HL pasa a DE, y al reves
	ldi		;86da   ; copia un byte
	ldi		;86dc   ; copia un byte
	ldi		;86de   ; copia un byte
	ex de,hl			;86e0   ; HL pasa a DE, y al reves
	ld c,01dh		;86e1
	add hl,bc			;86e3   ; HL + BC
	ex de,hl			;86e4   ; HL pasa a DE, y al reves
	ldi		;86e5   ; copia un byte
	ldi		;86e7   ; copia un byte
	ldi		;86e9   ; copia un byte
	ex de,hl			;86eb   ; HL pasa a DE, y al reves
	ld c,01dh		;86ec
	add hl,bc			;86ee   ; HL + BC
	dec a			;86ef   ; cuantas lineas - 1
	jp nz,repon_lo_tapado_2		;86f0   ; no: atras, a 0x86D9
	ld de,0fff4h		;86f3   ; 12 menos, al sumarlo
	add ix,de		;86f6   ; IX, 12 menos: a lo que sigue
	jr repon_lo_tapado_1		;86f8   ; atras, a 0x86BF: cuantas figuras hay pintadas
gira_el_dibujo_de_lado:		; Dentro de la propia memoria: queda girado hasta que haga falta al reves
	push af			;86fa   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;86fb   ; guarda HL: se saca mas adelante, en otra parte
	push de			;86fc   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;86fd   ; guarda BC: se saca mas adelante, en otra parte
	ld b,030h		;86fe   ; 48 vueltas
	ld a,(08435h)		;8700   ; el ancho del dibujo
	ld c,a			;8703   ; el ancho del dibujo, a C
	ld hl,(08433h)		;8704   ; el dibujo
gira_el_dibujo_de_lado_1:
	push bc			;8707   ; guarda BC: el bucle lo gasta
	push hl			;8708   ; guarda HL: el bucle lo gasta
	ld b,c			;8709   ; el ancho del dibujo, a B
	push bc			;870a   ; guarda BC: el bucle lo gasta
	ld de,0842fh		;870b
gira_el_dibujo_de_lado_2:
	ld c,(hl)			;870e   ; C, del dibujo
	rlc c		;870f   ; el dibujo: gira a la izquierda
	rra			;8711   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	rlc c		;8712   ; el dibujo: gira a la izquierda
	rra			;8714   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	rlc c		;8715   ; el dibujo: gira a la izquierda
	rra			;8717   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	rlc c		;8718   ; el dibujo: gira a la izquierda
	rra			;871a   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	rlc c		;871b   ; el dibujo: gira a la izquierda
	rra			;871d   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	rlc c		;871e   ; el dibujo: gira a la izquierda
	rra			;8720   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	rlc c		;8721   ; el dibujo: gira a la izquierda
	rra			;8723   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	rlc c		;8724   ; el dibujo: gira a la izquierda
	rra			;8726   ; el ancho del dibujo: a la derecha: el bit 0 sale al acarreo
	ld (de),a			;8727   ; lo guarda donde apunta DE
	inc hl			;8728   ; HL al byte siguiente de el dibujo
	dec de			;8729   ; DE, al byte de antes
	djnz gira_el_dibujo_de_lado_2		;872a   ; repite desde 0x870E, B vueltas
	pop bc			;872c   ; BC otra vez: 0 vueltas
	pop hl			;872d   ; HL otra vez: 0 vueltas
	inc de			;872e   ; DE al byte siguiente, para la proxima
	ld b,000h		;872f   ; 0 vueltas
	ex de,hl			;8731   ; HL pasa a DE: 0 vueltas
	ldir		;8732   ; copia BC bytes de HL a DE
	ex de,hl			;8734   ; HL pasa a DE, y al reves
	pop bc			;8735   ; BC otra vez, como en 0x8707
	djnz gira_el_dibujo_de_lado_1		;8736   ; repite desde 0x8707, 48 vueltas
	jr fin_de_la_figura		;8738   ; repone los registros
gira_el_dibujo_de_arriba_abajo:		; Dentro de la propia memoria
	push af			;873a   ; guarda A y banderas: el bucle lo gasta
	push hl			;873b   ; guarda HL: el bucle lo gasta
	push de			;873c   ; guarda DE: el bucle lo gasta
	push bc			;873d   ; guarda BC: el bucle lo gasta
	ld de,(08433h)		;873e   ; el dibujo
	ld a,(08436h)		;8742   ; el alto del dibujo
	add a,a			;8745   ; x 2: el alto del dibujo
	ld c,a			;8746   ; dos bytes por linea y por columna
	ld b,000h		;8747   ; 0 vueltas
	ld l,c			;8749   ; para llegar a la ultima linea
	ld h,b			;874a   ; 0 vueltas, a H
	add hl,hl			;874b   ; x 2: para llegar a la ultima linea
	add hl,bc			;874c   ; HL + BC
	add hl,de			;874d   ; HL + el dibujo
gira_el_dibujo_de_arriba_abajo_1:
	ld b,000h		;874e   ; 0 vueltas
	ld a,(08435h)		;8750   ; el ancho del dibujo
	add a,a			;8753   ; x 2: el ancho del dibujo
	ld c,a			;8754   ; una linea entera
	and a			;8755   ; quita el acarreo antes de restar
	sbc hl,bc		;8756   ; el dibujo - BC
	ld a,d			;8758   ; el dibujo, byte alto, a A
	xor h			;8759   ; el dibujo, byte alto, comparado, bit a bit, con el dibujo, byte alto
	jr nz,gira_el_dibujo_de_arriba_abajo_2		;875a   ; no: adelante, a 0x8760: para cambiar una linea por otra
	ld a,e			;875c   ; el dibujo, byte bajo, a A
	xor l			;875d   ; el dibujo, byte bajo, comparado, bit a bit, con el dibujo, byte bajo
	jr z,fin_de_la_figura		;875e   ; si: repone los registros
gira_el_dibujo_de_arriba_abajo_2:
	push hl			;8760   ; guarda HL: el bucle lo gasta
	ld b,c			;8761   ; para cambiar una linea por otra
gira_el_dibujo_de_arriba_abajo_3:
	ld a,(de)			;8762   ; lee el dibujo
	ld c,(hl)			;8763   ; C, del dibujo
	ld (hl),a			;8764   ; lo guarda donde apunta HL
	ld a,c			;8765   ; el dibujo, a A
	ld (de),a			;8766   ; lo guarda en el dibujo
	inc de			;8767   ; DE al byte siguiente de el dibujo
	inc hl			;8768   ; HL al byte siguiente, para la proxima
	djnz gira_el_dibujo_de_arriba_abajo_3		;8769   ; repite desde 0x8762, B vueltas
	pop hl			;876b   ; HL otra vez, como en 0x8760
	ld a,d			;876c   ; el dibujo, byte alto, a A
	xor h			;876d   ; el dibujo, byte alto, comparado, bit a bit, con H
	jr nz,gira_el_dibujo_de_arriba_abajo_1		;876e   ; no: atras, a 0x874E: 0 vueltas
	ld a,e			;8770   ; el dibujo, byte bajo, a A
	xor l			;8771   ; el dibujo, byte bajo, comparado, bit a bit, con L
	jr nz,gira_el_dibujo_de_arriba_abajo_1		;8772   ; no: atras, a 0x874E: 0 vueltas
fin_de_la_figura:		; Repone los registros
	pop bc			;8774   ; BC otra vez, como en 0x873D
	pop de			;8775   ; DE otra vez, como en 0x873C
	pop hl			;8776   ; HL otra vez, como en 0x873B
	pop af			;8777   ; A y banderas otra vez, como en 0x873A
	ret			;8778   ; fin de fin_de_la_figura

; ----------------------------------------------------------------------
; DATOS suelto_8779: 5 bytes que nadie usa
;   0x8779..0x877e  (5 bytes)
DATA_suelto_8779:
	defb 03ah,037h,084h,0a7h,0c8h	; 8779

; ======================================================================
; CODIGO 0x877e..0x87fb  (125 bytes)
; ======================================================================


suelto_repinta_las_figuras:		; Todas de una vez, con la pila; nadie la llama
	ld ix,092e3h		;877e   ; diez, de diez bytes, para reponer lo que tapan
	ld (0843ah),sp		;8782   ; guarda la pila, mientras se pinta con ella
suelto_repinta_las_figuras_1:
	ex af,af'			;8786   ; guarda A en el otro juego: la mascara de la primera columna
	ld a,(ix+007h)		;8787   ; la mascara de la primera columna
	ld (l87b6h),a		;878a   ; lo escribe dentro de la instruccion de 0x87B6
	ld (l87d4h),a		;878d   ; lo escribe dentro de la instruccion de 0x87D4
	ld a,(ix+008h)		;8790   ; la mascara de la segunda
	ld (l87bch),a		;8793   ; lo escribe dentro de la instruccion de 0x87BC
	ld (l87ceh),a		;8796   ; lo escribe dentro de la instruccion de 0x87CE
	ld a,(ix+009h)		;8799   ; la mascara de la tercera
	ld (l87c2h),a		;879c   ; lo escribe dentro de la instruccion de 0x87C2
	ld (l87c8h),a		;879f   ; lo escribe dentro de la instruccion de 0x87C8
	ld l,(ix+005h)		;87a2   ; lo que tapa
	ld h,(ix+006h)		;87a5   ; lo que tapa, byte alto
	ld sp,hl			;87a8
	ld l,(ix+002h)		;87a9   ; donde se pinta
	ld h,(ix+003h)		;87ac   ; donde se pinta, byte alto
	ld b,(ix+004h)		;87af   ; cuantas lineas
suelto_repinta_las_figuras_2:
	pop de			;87b2   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;87b3   ; lee el byte que toca
	and e			;87b4
	or d			;87b5
L_87B6:
	ld (hl),a			;87b6   ; lo guarda donde apunta HL
	inc l			;87b7   ; donde se pinta + 1
	pop de			;87b8   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;87b9   ; lee el byte que toca
	and e			;87ba
	or d			;87bb
L_87BC:
	ld (hl),a			;87bc   ; lo guarda donde apunta HL
	inc l			;87bd   ; donde se pinta + 1
	pop de			;87be   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;87bf   ; lee el byte que toca
	and e			;87c0
	or d			;87c1
L_87C2:
	ld (hl),a			;87c2   ; lo guarda donde apunta HL
	inc h			;87c3   ; donde se pinta, byte alto + 1
	pop de			;87c4   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;87c5   ; lee el byte que toca
	and e			;87c6
	or d			;87c7
L_87C8:
	ld (hl),a			;87c8   ; lo guarda donde apunta HL
	dec l			;87c9   ; donde se pinta - 1
	pop de			;87ca   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;87cb   ; lee el byte que toca
	and e			;87cc
	or d			;87cd
L_87CE:
	ld (hl),a			;87ce   ; lo guarda donde apunta HL
	dec l			;87cf   ; donde se pinta - 1
	pop de			;87d0   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;87d1   ; lee el byte que toca
	and e			;87d2
	or d			;87d3
L_87D4:
	ld (hl),a			;87d4   ; lo guarda donde apunta HL
	inc h			;87d5   ; donde se pinta, byte alto + 1
	ld a,h			;87d6   ; donde se pinta, byte alto, a A
	and 006h		;87d7   ; donde se pinta, byte alto: solo los bits de 6
	jp nz,suelto_repinta_las_figuras_3		;87d9   ; no: adelante, a 0x87E6
	ld a,l			;87dc   ; donde se pinta, a A
	add a,020h		;87dd   ; donde se pinta + 0x20
	ld l,a			;87df   ; donde se pinta, a L
	jr c,suelto_repinta_las_figuras_3		;87e0   ; si: adelante, a 0x87E6
	ld a,h			;87e2   ; donde se pinta, byte alto, a A
	sub 008h		;87e3   ; donde se pinta, byte alto - 8
	ld h,a			;87e5   ; donde se pinta, byte alto, a H
suelto_repinta_las_figuras_3:
	djnz suelto_repinta_las_figuras_2		;87e6   ; repite desde 0x87B2, B vueltas
	ld de,0000ah		;87e8   ; 10: para sumarlo
	add ix,de		;87eb   ; IX, 10 mas: a lo que sigue
	ex af,af'			;87ed   ; recupera el A guardado: la pila, mientras se pinta con ella
	dec a			;87ee
	jp nz,suelto_repinta_las_figuras_1		;87ef   ; no: atras, a 0x8786: la mascara de la primera columna
	ld sp,(0843ah)		;87f2   ; la pila, mientras se pinta con ella
	xor a			;87f6   ; A a cero, para cuantas figuras hay pintadas
	ld (08437h),a		;87f7   ; guarda cuantas figuras hay pintadas
	ret			;87fa   ; fin de suelto_repinta_las_figuras

; ----------------------------------------------------------------------
; DATOS mascaras_de_recorte: Por que columna se ve la figura
;   0x87fb..0x881b  (32 bytes)
DATA_mascaras_de_recorte:
	defb 000h,000h,000h,000h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; 87fb  ....wwwwwwwwwwww
	defb 077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,000h,000h,000h,000h	; 880b  wwwwwwwwwwww....

; ======================================================================
; CODIGO 0x881b..0x8888  (109 bytes)
; ======================================================================


pon_la_interrupcion:		; Un jp a la nuestra en 0x0038
	ld a,0c3h		;881b
	ld hl,interrupcion		;881d   ; la rutina: guarda los registros, la ventana, el sonido y el registro 1
	ld (00038h),a		;8820
	ld (00039h),hl		;8823
	im 1		;8826
	ei			;8828   ; vuelven las interrupciones, y con ellas la musica
	ret			;8829   ; fin de pon_la_interrupcion
interrupcion:		; Guarda los registros, la ventana, el sonido y el registro 1
	di			;882a   ; sin interrupciones mientras: al VDP
	push af			;882b   ; guarda A y banderas mientras llama a en_cada_cuadro
	in a,(099h)		;882c   ; al VDP
	and a			;882e   ; es cero? (al VDP)
	jp p,interrupcion_1		;882f   ; no era la del reloj: vuelve sin hacer nada
	push hl			;8832   ; guarda HL mientras llama a en_cada_cuadro
	push de			;8833   ; guarda DE mientras llama a en_cada_cuadro
	push bc			;8834   ; guarda BC mientras llama a en_cada_cuadro
	exx			;8835   ; cambia al otro juego de registros
	ex af,af'			;8836   ; guarda A en el otro juego
	push af			;8837   ; guarda A y banderas mientras llama a en_cada_cuadro
	push hl			;8838   ; guarda HL mientras llama a en_cada_cuadro
	push de			;8839   ; guarda DE mientras llama a en_cada_cuadro
	push bc			;883a   ; guarda BC mientras llama a en_cada_cuadro
	push ix		;883b   ; guarda IX mientras llama a en_cada_cuadro
	push iy		;883d   ; guarda IY mientras llama a en_cada_cuadro
	call en_cada_cuadro		;883f   ; si hay una escena nueva, la ensenia y borra las figuras
	call 060dch		;8842
	pop iy		;8845   ; IY otra vez, como en 0x883D
	pop ix		;8847   ; IX otra vez, como en 0x883B
	pop bc			;8849   ; BC otra vez, como en 0x883A
	pop de			;884a   ; DE otra vez, como en 0x8839
	pop hl			;884b   ; HL otra vez, como en 0x8838
	pop af			;884c   ; A y banderas otra vez, como en 0x8837
	ex af,af'			;884d   ; recupera el A guardado
	exx			;884e   ; vuelve a los de antes: al VDP
	pop bc			;884f   ; BC otra vez: al VDP
	pop de			;8850   ; DE otra vez: al VDP
	pop hl			;8851   ; HL otra vez: al VDP
	in a,(099h)		;8852   ; al VDP
	ld a,(010e4h)		;8854   ; el registro 1 que se quiere
	out (099h),a		;8857   ; al VDP
	ld a,081h		;8859
	out (099h),a		;885b   ; al VDP
interrupcion_1:
	pop af			;885d   ; A y banderas otra vez, como en 0x882B
	ei			;885e   ; vuelven las interrupciones, y con ellas la musica
	ret			;885f   ; fin de interrupcion
en_cada_cuadro:		; Si hay una escena nueva, la ensenia y borra las figuras
	ld a,00fh		;8860
	call suelto_color_del_borde		;8862   ; aqui estaba el que cambiaba el color del borde
	ld a,(08430h)		;8865   ; si la escena esta lista
	ld b,a			;8868   ; si la escena esta lista, a B
	xor a			;8869   ; A a cero, para si la escena esta lista
	ld (08430h),a		;886a   ; guarda si la escena esta lista
	inc a			;886d
	cp b			;886e   ; A, contra si la escena esta lista
	jr nz,en_cada_cuadro_1		;886f   ; no: adelante, a 0x8882: aqui estaba el que cambiaba el color
	call ensenia_la_ventana		;8871   ; primero el color, si ha cambiado, y luego los puntos
	ld a,001h		;8874
	call suelto_color_del_borde		;8876   ; aqui estaba el que cambiaba el color del borde
	call repon_lo_tapado		;8879   ; las figuras, de la ultima a la primera
	call olvida_las_figuras		;887c   ; empieza una escena nueva
	call pinta_las_apuntadas		;887f   ; las que han cambiado en esta vuelta
en_cada_cuadro_1:
	ld a,001h		;8882
	call suelto_color_del_borde		;8884   ; aqui estaba el que cambiaba el color del borde
	ret			;8887   ; fin de en_cada_cuadro

; ----------------------------------------------------------------------
; DATOS color_que_se_ve: El del laberinto, ya mandado
;   0x8888..0x8889  (1 bytes)
DATA_color_que_se_ve:
	defb 000h	; 8888

; ======================================================================
; CODIGO 0x8889..0x8973  (234 bytes)
; ======================================================================


suelto_color_del_borde:		; Aqui estaba el que cambiaba el color del borde; ahora solo vuelve
	ret			;8889   ; quien llama cree que cambia el borde, pero no hace nada
color_del_borde:		; Registro 7
	out (099h),a		;888a   ; al VDP
	ld a,087h		;888c
	out (099h),a		;888e   ; al VDP
	ret			;8890   ; fin de color_del_borde
ensenia_la_ventana:		; Primero el color, si ha cambiado, y luego los puntos
	di			;8891   ; sin interrupciones mientras: si hay que ensenar la ventana
	ld hl,02c19h		;8892   ; si hay que ensenar la ventana
	ld a,(hl)			;8895   ; lee si hay que ensenar la ventana
	ld (hl),000h		;8896   ; 0, en si hay que ensenar la ventana
	and a			;8898   ; mira si A es cero
	ld a,(02c04h)		;8899   ; el color del laberinto
	ld hl,08888h		;889c   ; el color que se ve
	jr nz,ensenia_la_ventana_1		;889f   ; no: adelante, a 0x88A4: A, el del MSX
	cp (hl)			;88a1   ; el color del laberinto, contra el color que se ve
	jr z,gasta_el_mismo_tiempo		;88a2   ; si: copia la memoria sobre si misma para ir siempre igual de deprisa
ensenia_la_ventana_1:
	ld (hl),a			;88a4   ; lo guarda en el color que se ve
	call color_de_la_fase		;88a5   ; A, el del MSX
	ld hl,02220h		;88a8
	ld d,012h		;88ab
ensenia_la_ventana_2:
	ld bc,000c0h		;88ad
	push hl			;88b0   ; guarda HL mientras llama a llena_la_vram
	call llena_la_vram		;88b1   ; BC veces A
	di			;88b4   ; sin interrupciones: va a usar la pila o el VDP
	pop hl			;88b5   ; HL otra vez, como en 0x88B0
	inc h			;88b6
	dec d			;88b7
	jr nz,ensenia_la_ventana_2		;88b8   ; no: atras, a 0x88AD: BC veces A
	jr manda_la_ventana		;88ba   ; 24 columnas por 18 filas
gasta_el_mismo_tiempo:		; Copia la memoria sobre si misma para ir siempre igual de deprisa
	ld hl,04000h		;88bc
	ld d,h			;88bf
	ld e,l			;88c0
	ld bc,0052bh		;88c1   ; 1323 bytes
	ldir		;88c4   ; copia BC bytes de HL a DE
	ld a,006h		;88c6
	call suelto_color_del_borde		;88c8   ; aqui estaba el que cambiaba el color del borde
manda_la_ventana:		; 24 columnas por 18 filas
	ld a,(02c24h)		;88cb   ; el color de Mad Mix
	call color_de_la_fase		;88ce   ; A, el del MSX
	ld hl,02a80h		;88d1
	ld bc,00010h		;88d4
	call llena_la_vram		;88d7   ; BC veces A
	di			;88da   ; sin interrupciones mientras: BC veces A
	ld hl,02b80h		;88db
	ld bc,00010h		;88de
	call llena_la_vram		;88e1   ; BC veces A
	di			;88e4   ; sin interrupciones mientras: la ventana, en la memoria
	ld de,00220h		;88e5
	ld hl,0de04h		;88e8   ; la ventana, en la memoria
	ld b,012h		;88eb   ; 18 vueltas
manda_la_ventana_1:
	push bc			;88ed   ; guarda BC mientras llama a apunta_para_escribir
	push hl			;88ee   ; guarda HL mientras llama a apunta_para_escribir
	push de			;88ef   ; guarda DE mientras llama a apunta_para_escribir
	ex de,hl			;88f0   ; HL pasa a DE: la ventana, en la memoria
	call apunta_para_escribir		;88f1   ; HL, la direccion de la VRAM
	ex de,hl			;88f4   ; HL pasa a DE: HL, la direccion de la VRAM
	ld d,020h		;88f5
	ld a,l			;88f7
	ld c,098h		;88f8
	ld e,018h		;88fa
manda_la_ventana_2:
	ld l,a			;88fc
	ld b,(hl)			;88fd
	out (c),b		;88fe
	add a,d			;8900
	ld l,a			;8901
	ld b,(hl)			;8902
	out (c),b		;8903
	add a,d			;8905
	ld l,a			;8906
	ld b,(hl)			;8907
	out (c),b		;8908
	add a,d			;890a
	ld l,a			;890b
	ld b,(hl)			;890c
	out (c),b		;890d
	add a,d			;890f
	ld l,a			;8910
	ld b,(hl)			;8911
	out (c),b		;8912
	add a,d			;8914
	ld l,a			;8915
	ld b,(hl)			;8916
	out (c),b		;8917
	add a,d			;8919
	ld l,a			;891a
	ld b,(hl)			;891b
	out (c),b		;891c
	add a,d			;891e
	ld l,a			;891f
	ld b,(hl)			;8920
	out (c),b		;8921
	add a,d			;8923
	inc a			;8924
	dec e			;8925
	jp nz,manda_la_ventana_2		;8926   ; no: atras, a 0x88FC
	pop de			;8929   ; DE otra vez, como en 0x88EF
	inc d			;892a
	pop hl			;892b   ; HL otra vez, como en 0x88EE
	inc h			;892c
	pop bc			;892d   ; BC otra vez, como en 0x88ED
	djnz manda_la_ventana_1		;892e   ; repite desde 0x88ED, 18 vueltas: HL, la direccion de la VRAM
	ret			;8930   ; fin de manda_la_ventana
llena_la_vram:		; BC veces A
	di			;8931   ; sin interrupciones mientras: HL, la direccion de la VRAM
	push af			;8932   ; guarda A y banderas mientras llama a apunta_para_escribir
	call apunta_para_escribir		;8933   ; HL, la direccion de la VRAM
	pop af			;8936   ; A y banderas otra vez: a la VRAM
	inc b			;8937
llena_la_vram_1:
	out (098h),a		;8938   ; a la VRAM
	dec c			;893a
	jr nz,llena_la_vram_1		;893b   ; no: atras, a 0x8938: a la VRAM
	dec b			;893d
	jr nz,llena_la_vram_1		;893e   ; no: atras, a 0x8938: a la VRAM
	ei			;8940   ; vuelven las interrupciones, y con ellas la musica
	ret			;8941   ; fin de llena_la_vram
a_la_vram:		; BC bytes de DE en HL
	di			;8942   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;8943   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;8944   ; HL, la direccion de la VRAM
	ex de,hl			;8947   ; HL pasa a DE: HL, la direccion de la VRAM
a_la_vram_1:
	ld a,(hl)			;8948   ; lee el byte que toca: a la VRAM
	out (098h),a		;8949   ; a la VRAM
	inc hl			;894b   ; HL al byte siguiente, para la proxima
	dec bc			;894c   ; BC, una vuelta menos
	ld a,b			;894d   ; queda algo en BC?
	or c			;894e   ; cero si los dos bytes de BC lo son
	jp nz,a_la_vram_1		;894f   ; no: atras, a 0x8948: a la VRAM
	ei			;8952   ; vuelven las interrupciones, y con ellas la musica
	ret			;8953   ; fin de a_la_vram
apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;8954
	out (099h),a		;8955   ; al VDP
	ld a,h			;8957
	and 03fh		;8958   ; solo 14 bits de direccion
	or 040h		;895a   ; bit 6: es para escribir
	out (099h),a		;895c   ; al VDP
	ex (sp),hl			;895e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;895f   ; tiempo muerto: el VDP no va mas deprisa
	ret			;8960   ; fin de apunta_para_escribir
color_de_la_fase:		; A, el del MSX
	ld hl,08978h		;8961
	and 078h		;8964   ; A: solo los bits de 0x78
	rrca			;8966   ; A: gira a la derecha
	rrca			;8967   ; A: gira a la derecha
	rrca			;8968   ; A: gira a la derecha
	add a,l			;8969
	ld l,a			;896a
	ld a,h			;896b
	adc a,000h		;896c   ; A + 0, con el acarreo
	ld h,a			;896e
	ld a,(hl)			;896f   ; lee el byte que toca
	or 010h		;8970   ; A, con los bits de 0x10 puestos
	ret			;8972   ; fin de color_de_la_fase

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El color del MSX para cada uno
;   0x8973..0x8988  (21 bytes)
DATA_colores_del_spectrum:
	defb 000h,000h,000h,000h,000h,001h,004h,006h,00dh,00ch,005h,00ah,00eh,001h,004h,006h	; 8973  ................
	defb 008h,002h,007h,00bh,00fh	; 8983

; ======================================================================
; CODIGO 0x8988..0x8d5f  (983 bytes)
; ======================================================================


linea_del_bufer:		; HL = 0xDC00 mas 32 por B mas C entre 8
	push bc			;8988   ; guarda BC: hace falta para otra cosa
	srl b		;8989   ; B: entre 2
	rr c		;898b   ; C: a la derecha, con el acarreo
	srl b		;898d   ; B: entre 2
	rr c		;898f   ; C: a la derecha, con el acarreo
	srl b		;8991   ; B: entre 2
	rr c		;8993   ; C: a la derecha, con el acarreo
	ld hl,0dc00h		;8995   ; 0xDC00: a lo que se suma
	add hl,bc			;8998   ; 0xDC00: a lo que se suma + BC
	pop bc			;8999   ; BC otra vez, como en 0x8988
	ret			;899a   ; fin de linea_del_bufer
olvida_las_figuras:		; Empieza una escena nueva
	xor a			;899b   ; A a cero, para cuantas figuras hay pintadas
	ld (08437h),a		;899c   ; guarda cuantas figuras hay pintadas
	ret			;899f   ; fin de olvida_las_figuras
espera_un_cuadro:		; Avisa de que la escena esta lista y espera a que se vea
	ld a,001h		;89a0   ; 1, para si la escena esta lista
	ld (08430h),a		;89a2   ; guarda si la escena esta lista
	ei			;89a5   ; vuelven las interrupciones, y con ellas la musica
espera_un_cuadro_1:
	ld a,(08430h)		;89a6   ; si la escena esta lista
	and a			;89a9   ; es cero? (si la escena esta lista)
	jr nz,espera_un_cuadro_1		;89aa   ; no: atras, a 0x89A6: si la escena esta lista
	ret			;89ac   ; fin de espera_un_cuadro
corre_la_ventana:		; Cuatro puntos hacia donde ande Mad Mix
	ld hl,(02c02h)		;89ad   ; el sitio de la ventana
	ld c,a			;89b0
	ld a,l			;89b1   ; el sitio de la ventana, byte bajo, a A
	and 003h		;89b2   ; el sitio de la ventana, byte bajo: solo los bits de 3
	jr z,corre_la_ventana_1		;89b4   ; si: adelante, a 0x89BA
	ld a,c			;89b6
	and 003h		;89b7   ; A: solo los bits de 3
	ld c,a			;89b9
corre_la_ventana_1:
	ld a,h			;89ba   ; el sitio de la ventana, byte alto, a A
	and 003h		;89bb   ; el sitio de la ventana, byte alto: solo los bits de 3
	ld a,c			;89bd
	jr z,corre_la_ventana_2		;89be   ; si: adelante, a 0x89C2
	and 00ch		;89c0   ; A: solo los bits de 0x0C
corre_la_ventana_2:
	rra			;89c2   ; A: a la derecha: el bit 0 sale al acarreo
	jp c,corre_hacia_la_izquierda		;89c3   ; si: medio byte cada vez
	rra			;89c6   ; A: a la derecha: el bit 0 sale al acarreo
	jp c,corre_hacia_la_derecha		;89c7   ; si: medio byte cada vez
	rra			;89ca   ; A: a la derecha: el bit 0 sale al acarreo
	jp c,corre_hacia_abajo		;89cb   ; si: cuatro lineas
	rra			;89ce   ; A: a la derecha: el bit 0 sale al acarreo
	ret nc			;89cf   ; sale de corre_la_ventana si no hay acarreo
	ld hl,00400h		;89d0
	ld (02c25h),hl		;89d3   ; guarda el sitio de la ventana en el bufer
	ld hl,0de04h		;89d6   ; la ventana, en la memoria
	push hl			;89d9   ; guarda HL: se saca mas adelante, en otra parte
	exx			;89da   ; cambia al otro juego de registros
	ld c,000h		;89db
	exx			;89dd   ; vuelve a los de antes
	ld a,0ffh		;89de
	ld bc,0ffe0h		;89e0   ; 32 menos, al sumarlo
	ld de,0efe4h		;89e3
	ld l,e			;89e6
	ld h,d			;89e7
	add hl,bc			;89e8   ; HL + 32 menos, al sumarlo
	add hl,bc			;89e9   ; 32 menos, al sumarlo + 32 menos, al sumarlo
	add hl,bc			;89ea   ; 32 menos, al sumarlo + 32 menos, al sumarlo
	add hl,bc			;89eb   ; 32 menos, al sumarlo + 32 menos, al sumarlo
	jr copia_la_ventana		;89ec   ; linea a linea, 140
corre_hacia_abajo:		; Cuatro lineas
	ld hl,0fc00h		;89ee
	ld (02c25h),hl		;89f1   ; guarda el sitio de la ventana en el bufer
	ld hl,0ef84h		;89f4
	push hl			;89f7   ; guarda HL, que saldra en DE
	exx			;89f8   ; cambia al otro juego de registros
	ld c,023h		;89f9
	exx			;89fb   ; vuelve a los de antes: la ventana, en la memoria
	ld a,001h		;89fc
	ld bc,00020h		;89fe   ; 32: para sumarlo
	ld de,0de04h		;8a01   ; la ventana, en la memoria
	ld l,e			;8a04   ; la ventana, en la memoria, byte bajo, a L
	ld h,d			;8a05   ; la ventana, en la memoria, byte alto, a H
	add hl,bc			;8a06   ; HL + 32: para sumarlo
	add hl,bc			;8a07   ; 32: para sumarlo + 32: para sumarlo
	add hl,bc			;8a08   ; 32: para sumarlo + 32: para sumarlo
	add hl,bc			;8a09   ; 32: para sumarlo + 32: para sumarlo
copia_la_ventana:		; Linea a linea, 140
	push af			;8a0a   ; guarda A y banderas: hace falta para otra cosa
	ld a,08ch		;8a0b
copia_la_ventana_1:
	push hl			;8a0d   ; guarda HL: hace falta para otra cosa
	push de			;8a0e   ; guarda DE, que saldra en HL
	push bc			;8a0f   ; guarda BC: hace falta para otra cosa
	ldi		;8a10   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a12   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a14   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a16   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a18   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a1a   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a1c   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a1e   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a20   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a22   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a24   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a26   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a28   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a2a   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a2c   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a2e   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a30   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a32   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a34   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a36   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a38   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a3a   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a3c   ; copia un byte de 32 menos, al sumarlo
	ldi		;8a3e   ; copia un byte de 32 menos, al sumarlo
	pop bc			;8a40   ; BC otra vez, como en 0x8A0F
	pop hl			;8a41   ; HL, con lo que habia en DE
	add hl,bc			;8a42   ; HL + BC
	ex de,hl			;8a43   ; HL pasa a DE, y al reves
	pop hl			;8a44   ; HL otra vez, como en 0x8A0D
	add hl,bc			;8a45   ; HL + BC
	dec a			;8a46
	jp nz,copia_la_ventana_1		;8a47   ; no: atras, a 0x8A0D
	exx			;8a4a   ; cambia al otro juego de registros: el sitio de la ventana
	ld hl,(02c02h)		;8a4b   ; el sitio de la ventana
	pop af			;8a4e   ; A y banderas otra vez: el sitio de la ventana
	add a,h			;8a4f   ; A + el sitio de la ventana, byte alto
	ld h,a			;8a50
	res 0,l		;8a51   ; quita el bit 0 de L
	ld (02c02h),hl		;8a53   ; guarda el sitio de la ventana
	add a,c			;8a56
	ld h,a			;8a57
	exx			;8a58   ; vuelve a los de antes: HL, el dibujo de la que toca
	pop de			;8a59   ; DE, con lo que habia en HL
pinta_la_fila_que_entra:		; Por arriba o por abajo
	call dibujo_de_la_loseta_del_mapa		;8a5a   ; HL, el dibujo de la que toca
	ld b,020h		;8a5d
	ld c,0ffh		;8a5f
	ld a,00ch		;8a61
pinta_la_fila_que_entra_1:
	ex af,af'			;8a63   ; guarda A en el otro juego
	ld a,e			;8a64
	ldi		;8a65   ; copia un byte
	ldi		;8a67   ; copia un byte
	add a,b			;8a69
	ld e,a			;8a6a
	ldi		;8a6b   ; copia un byte
	ldi		;8a6d   ; copia un byte
	add a,b			;8a6f
	ld e,a			;8a70
	ldi		;8a71   ; copia un byte
	ldi		;8a73   ; copia un byte
	add a,b			;8a75
	ld e,a			;8a76
	ldi		;8a77   ; copia un byte
	ldi		;8a79   ; copia un byte
	add a,0a2h		;8a7b   ; A + 0xA2
	ld e,a			;8a7d
	exx			;8a7e   ; cambia al otro juego de registros
	ld a,004h		;8a7f
	add a,l			;8a81
	ld l,a			;8a82
	exx			;8a83   ; vuelve a los de antes: HL, el dibujo de la que toca
	call dibujo_de_la_loseta_del_mapa		;8a84   ; HL, el dibujo de la que toca
	ex af,af'			;8a87   ; recupera el A guardado: el sitio de la ventana en el bufer
	dec a			;8a88
	jr nz,pinta_la_fila_que_entra_1		;8a89   ; no: atras, a 0x8A63
	ld de,(02c25h)		;8a8b   ; el sitio de la ventana en el bufer
	ret			;8a8f   ; fin de pinta_la_fila_que_entra
corre_hacia_la_derecha:		; Medio byte cada vez
	ld hl,00004h		;8a90
	ld (02c25h),hl		;8a93   ; guarda el sitio de la ventana en el bufer
	exx			;8a96   ; cambia al otro juego de registros
	ld c,000h		;8a97
	ld d,0f0h		;8a99
	exx			;8a9b   ; vuelve a los de antes: la ventana, en la memoria
	ld a,0ffh		;8a9c
	ld hl,0de04h		;8a9e   ; la ventana, en la memoria
	push hl			;8aa1   ; guarda HL: se saca mas adelante, en otra parte
	push af			;8aa2   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld de,00020h		;8aa3
	ld c,090h		;8aa6
corre_hacia_la_derecha_1:
	push hl			;8aa8   ; guarda HL: el bucle lo gasta
	xor a			;8aa9   ; A a cero, y sin acarreo
	ld b,002h		;8aaa   ; 2 vueltas
corre_hacia_la_derecha_2:
	rrd		;8aac
	inc l			;8aae   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8aaf
	inc l			;8ab1   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8ab2
	inc l			;8ab4   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8ab5
	inc l			;8ab7   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8ab8
	inc l			;8aba   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8abb
	inc l			;8abd   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8abe
	inc l			;8ac0   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8ac1
	inc l			;8ac3   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8ac4
	inc l			;8ac6   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8ac7
	inc l			;8ac9   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8aca
	inc l			;8acc   ; la ventana, en la memoria, byte bajo + 1
	rrd		;8acd
	inc l			;8acf   ; la ventana, en la memoria, byte bajo + 1
	djnz corre_hacia_la_derecha_2		;8ad0   ; repite desde 0x8AAC, 2 vueltas
	pop hl			;8ad2   ; HL otra vez, como en 0x8AA8
	add hl,de			;8ad3   ; HL + DE
	dec c			;8ad4
	jr nz,corre_hacia_la_derecha_1		;8ad5   ; no: atras, a 0x8AA8: 2 vueltas
	jr pinta_la_columna_que_entra		;8ad7   ; por la derecha o por la izquierda
corre_hacia_la_izquierda:		; Medio byte cada vez
	ld hl,000fch		;8ad9
	ld (02c25h),hl		;8adc   ; guarda el sitio de la ventana en el bufer
	exx			;8adf   ; cambia al otro juego de registros
	ld c,02fh		;8ae0
	ld d,00fh		;8ae2
	exx			;8ae4   ; vuelve a los de antes
	ld a,001h		;8ae5
	ld hl,0de1bh		;8ae7
	push hl			;8aea   ; guarda HL, que saldra en DE
	push af			;8aeb   ; guarda A y banderas: el bucle lo gasta
	ld de,00020h		;8aec
	ld c,090h		;8aef
corre_hacia_la_izquierda_1:
	push hl			;8af1   ; guarda HL: el bucle lo gasta
	xor a			;8af2   ; A a cero, y sin acarreo
	ld b,002h		;8af3   ; 2 vueltas
corre_hacia_la_izquierda_2:
	rld		;8af5
	dec l			;8af7
	rld		;8af8
	dec l			;8afa
	rld		;8afb
	dec l			;8afd
	rld		;8afe
	dec l			;8b00
	rld		;8b01
	dec l			;8b03
	rld		;8b04
	dec l			;8b06
	rld		;8b07
	dec l			;8b09
	rld		;8b0a
	dec l			;8b0c
	rld		;8b0d
	dec l			;8b0f
	rld		;8b10
	dec l			;8b12
	rld		;8b13
	dec l			;8b15
	rld		;8b16
	dec l			;8b18
	djnz corre_hacia_la_izquierda_2		;8b19   ; repite desde 0x8AF5, 2 vueltas
	pop hl			;8b1b   ; HL otra vez, como en 0x8AF1
	add hl,de			;8b1c   ; HL + DE
	dec c			;8b1d
	jp nz,corre_hacia_la_izquierda_1		;8b1e   ; no: atras, a 0x8AF1: 2 vueltas
pinta_la_columna_que_entra:		; Por la derecha o por la izquierda
	exx			;8b21   ; cambia al otro juego de registros: el sitio de la ventana
	ld hl,(02c02h)		;8b22   ; el sitio de la ventana
	pop af			;8b25   ; A y banderas otra vez: el sitio de la ventana
	add a,l			;8b26   ; A + el sitio de la ventana, byte bajo
	ld l,a			;8b27
	res 0,h		;8b28   ; quita el bit 0 de H
	ld (02c02h),hl		;8b2a   ; guarda el sitio de la ventana
	add a,c			;8b2d
	ld l,a			;8b2e
	xor d			;8b2f
	and 001h		;8b30   ; A: solo los bits de 1
	ld ix,media_loseta_a_la_derecha		;8b32   ; la rutina: el medio byte tal cual
	jr z,pinta_la_columna_que_entra_1		;8b36   ; si: adelante, a 0x8B3C: la rutina: hasta nueve
	ld ix,media_loseta_a_la_izquierda		;8b38   ; la rutina: el medio byte, cruzado
pinta_la_columna_que_entra_1:
	ld iy,otra_loseta_de_la_columna		;8b3c   ; la rutina: hasta nueve
	ld a,d			;8b40
	exx			;8b41   ; vuelve a los de antes: 9 vueltas
	pop de			;8b42   ; DE, con lo que habia en HL
	ld c,a			;8b43
	ld b,009h		;8b44   ; 9 vueltas
pinta_la_columna_que_entra_2:
	push bc			;8b46   ; guarda BC mientras llama a dibujo_de_la_loseta_del_mapa
	call dibujo_de_la_loseta_del_mapa		;8b47   ; HL, el dibujo de la que toca
	ex de,hl			;8b4a   ; HL pasa a DE: HL, el dibujo de la que toca
	jp (ix)		;8b4b
otra_loseta_de_la_columna:		; Hasta nueve
	ex de,hl			;8b4d   ; HL pasa a DE, y al reves
	exx			;8b4e   ; cambia al otro juego de registros
	ld a,004h		;8b4f
	add a,h			;8b51
	ld h,a			;8b52
	exx			;8b53   ; vuelve a los de antes: el sitio de la ventana en el bufer
	pop bc			;8b54   ; BC otra vez: el sitio de la ventana en el bufer
	djnz pinta_la_columna_que_entra_2		;8b55   ; repite desde 0x8B46, 9 vueltas: HL, el dibujo de la que toca
	ld de,(02c25h)		;8b57   ; el sitio de la ventana en el bufer
	ret			;8b5b   ; fin de otra_loseta_de_la_columna
media_loseta_a_la_derecha:		; El medio byte tal cual
	ex de,hl			;8b5c   ; HL pasa a DE, y al reves
	ld c,0ffh		;8b5d
	ld b,020h		;8b5f
	ld a,004h		;8b61
media_loseta_a_la_derecha_1:
	ex af,af'			;8b63   ; guarda A en el otro juego
	ld a,e			;8b64
	ldi		;8b65   ; copia un byte
	inc l			;8b67
	add a,b			;8b68
	ld e,a			;8b69
	ldi		;8b6a   ; copia un byte
	inc l			;8b6c
	add a,b			;8b6d
	ld e,a			;8b6e
	ldi		;8b6f   ; copia un byte
	inc l			;8b71
	add a,b			;8b72
	ld e,a			;8b73
	ldi		;8b74   ; copia un byte
	inc l			;8b76
	add a,b			;8b77
	ld e,a			;8b78
	ld a,d			;8b79
	adc a,000h		;8b7a   ; A + 0, con el acarreo
	ld d,a			;8b7c
	ex af,af'			;8b7d   ; recupera el A guardado
	dec a			;8b7e
	jp nz,media_loseta_a_la_derecha_1		;8b7f   ; no: atras, a 0x8B63
	ex de,hl			;8b82   ; HL pasa a DE, y al reves
	jp (iy)		;8b83
media_loseta_a_la_izquierda:		; El medio byte, cruzado
	ld b,020h		;8b85
	ld a,004h		;8b87
media_loseta_a_la_izquierda_1:
	ex af,af'			;8b89   ; guarda A en el otro juego
	ld a,(de)			;8b8a   ; lee el byte que toca
	rrca			;8b8b   ; A: gira a la derecha
	rrca			;8b8c   ; A: gira a la derecha
	rrca			;8b8d   ; A: gira a la derecha
	rrca			;8b8e   ; A: gira a la derecha
	and c			;8b8f
	or (hl)			;8b90
	ld (hl),a			;8b91   ; lo guarda donde apunta HL
	inc e			;8b92
	inc e			;8b93
	ld a,l			;8b94
	add a,b			;8b95
	ld l,a			;8b96
	ld a,(de)			;8b97   ; lee el byte que toca
	rrca			;8b98   ; A: gira a la derecha
	rrca			;8b99   ; A: gira a la derecha
	rrca			;8b9a   ; A: gira a la derecha
	rrca			;8b9b   ; A: gira a la derecha
	and c			;8b9c
	or (hl)			;8b9d
	ld (hl),a			;8b9e   ; lo guarda donde apunta HL
	inc e			;8b9f
	inc e			;8ba0
	ld a,l			;8ba1
	add a,b			;8ba2
	ld l,a			;8ba3
	ld a,(de)			;8ba4   ; lee el byte que toca
	rrca			;8ba5   ; A: gira a la derecha
	rrca			;8ba6   ; A: gira a la derecha
	rrca			;8ba7   ; A: gira a la derecha
	rrca			;8ba8   ; A: gira a la derecha
	and c			;8ba9
	or (hl)			;8baa
	ld (hl),a			;8bab   ; lo guarda donde apunta HL
	inc e			;8bac
	inc e			;8bad
	ld a,l			;8bae
	add a,b			;8baf
	ld l,a			;8bb0
	ld a,(de)			;8bb1   ; lee el byte que toca
	rrca			;8bb2   ; A: gira a la derecha
	rrca			;8bb3   ; A: gira a la derecha
	rrca			;8bb4   ; A: gira a la derecha
	rrca			;8bb5   ; A: gira a la derecha
	and c			;8bb6
	or (hl)			;8bb7
	ld (hl),a			;8bb8   ; lo guarda donde apunta HL
	inc e			;8bb9
	inc e			;8bba
	ld a,l			;8bbb
	add a,b			;8bbc
	ld l,a			;8bbd
	ld a,h			;8bbe
	adc a,000h		;8bbf   ; A + 0, con el acarreo
	ld h,a			;8bc1
	ex af,af'			;8bc2   ; recupera el A guardado
	dec a			;8bc3
	jp nz,media_loseta_a_la_izquierda_1		;8bc4   ; no: atras, a 0x8B89
	jp (iy)		;8bc7
dibujo_de_la_loseta_del_mapa:		; HL, el dibujo de la que toca
	push af			;8bc9   ; guarda A y banderas: hace falta para otra cosa
	push de			;8bca   ; guarda DE: hace falta para otra cosa
	push bc			;8bcb   ; guarda BC: hace falta para otra cosa
	exx			;8bcc   ; cambia al otro juego de registros
	ld a,h			;8bcd
	and 07ch		;8bce   ; A: solo los bits de 0x7C
	rrca			;8bd0   ; A: gira a la derecha
	rrca			;8bd1   ; A: gira a la derecha
	ld b,a			;8bd2
	ld a,l			;8bd3
	and 07ch		;8bd4   ; A: solo los bits de 0x7C
	rlca			;8bd6   ; A: gira a la izquierda
	rr b		;8bd7   ; B: a la derecha, con el acarreo
	rra			;8bd9   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;8bda   ; B: a la derecha, con el acarreo
	rra			;8bdc   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;8bdd   ; B: a la derecha, con el acarreo
	rra			;8bdf   ; A: a la derecha: el bit 0 sale al acarreo
	ld c,a			;8be0
	push bc			;8be1   ; guarda BC: hace falta para otra cosa (el mapa de la fase, en la memoria)
	exx			;8be2   ; vuelve a los de antes: el mapa de la fase, en la memoria
	pop bc			;8be3   ; BC otra vez: el mapa de la fase, en la memoria
	ld hl,0fc60h		;8be4   ; el mapa de la fase, en la memoria
	add hl,bc			;8be7   ; el mapa de la fase, en la memoria + BC
	ld a,(hl)			;8be8   ; lee el mapa de la fase, en la memoria
	ld b,a			;8be9   ; el mapa de la fase, en la memoria, a B
	and 07fh		;8bea   ; el mapa de la fase, en la memoria: solo los bits de 0x7F
	ld l,000h		;8bec
	rra			;8bee   ; el mapa de la fase, en la memoria: a la derecha: el bit 0 sale al acarreo
	rr l		;8bef   ; L: a la derecha, con el acarreo
	rra			;8bf1   ; el mapa de la fase, en la memoria: a la derecha: el bit 0 sale al acarreo
	rr l		;8bf2   ; L: a la derecha, con el acarreo
	rra			;8bf4   ; el mapa de la fase, en la memoria: a la derecha: el bit 0 sale al acarreo
	rr l		;8bf5   ; L: a la derecha, con el acarreo
	ld h,a			;8bf7   ; el mapa de la fase, en la memoria, a H
	ld de,0b940h		;8bf8   ; de 16 por 16 puntos, noventa y una
	add hl,de			;8bfb   ; HL + de 16 por 16 puntos, noventa y una
	ld (08433h),hl		;8bfc   ; guarda el dibujo
	exx			;8bff   ; cambia al otro juego de registros: que cuarto de la loseta: la linea
	ld a,h			;8c00   ; de 16 por 16 puntos, noventa y una, byte alto, a A
	and 003h		;8c01   ; que cuarto de la loseta: la linea
	add a,a			;8c03   ; la linea dentro de la loseta, por dos
	add a,a			;8c04   ; por cuatro
	ld e,a			;8c05   ; y se guarda
	ld a,l			;8c06   ; de 16 por 16 puntos, noventa y una, byte bajo, a A
	rrca			;8c07   ; de 16 por 16 puntos, noventa y una, byte bajo: gira a la derecha
	rrca			;8c08   ; de 16 por 16 puntos, noventa y una, byte bajo: gira a la derecha
	ld a,e			;8c09   ; cuatro lineas por paso
	rla			;8c0a   ; dos bytes por linea, y uno mas si es la mitad derecha
	exx			;8c0b   ; vuelve a los de antes: dentro del dibujo
	add a,l			;8c0c   ; dentro del dibujo
	ld l,a			;8c0d   ; y la parte baja de la direccion
	push hl			;8c0e   ; guarda HL: hace falta para otra cosa (el ancho del dibujo)
	ld a,002h		;8c0f   ; 2, para el ancho del dibujo
	ld (08435h),a		;8c11   ; guarda el ancho del dibujo
	ld a,b			;8c14   ; el mapa de la fase, en la memoria, a A
	and 03fh		;8c15   ; el mapa de la fase, en la memoria: solo los bits de 0x3F
	ld hl,08ec7h		;8c17   ; una por loseta
	add a,l			;8c1a   ; el mapa de la fase, en la memoria + una por loseta, byte bajo
	ld l,a			;8c1b   ; el mapa de la fase + una por loseta, byte bajo, a L
	ld a,h			;8c1c
	adc a,000h		;8c1d   ; A + 0, con el acarreo
	ld h,a			;8c1f
	ld a,b			;8c20   ; el mapa de la fase, en la memoria, a A
	ld b,010h		;8c21   ; 16 vueltas
	and 080h		;8c23   ; el mapa de la fase, en la memoria: solo los bits de 0x80
	ld d,a			;8c25   ; el mapa de la fase, en la memoria, a D
	ld a,(hl)			;8c26   ; lee el byte que toca
	and 000h		;8c27   ; A: solo los bits de 0
	xor d			;8c29   ; A, comparado, bit a bit, con el mapa de la fase, en la memoria
	ld d,a			;8c2a
	jr z,dibujo_de_la_loseta_del_mapa_1		;8c2b   ; si: adelante, a 0x8C2F
	xor (hl)			;8c2d
	ld (hl),a			;8c2e   ; lo guarda donde apunta HL
dibujo_de_la_loseta_del_mapa_1:
	pop hl			;8c2f   ; HL otra vez, como en 0x8C0E
	pop bc			;8c30   ; BC otra vez, como en 0x8BCB
	pop de			;8c31   ; DE otra vez, como en 0x8BCA
	pop af			;8c32   ; A y banderas otra vez, como en 0x8BC9
	ret			;8c33   ; fin de dibujo_de_la_loseta_del_mapa
monta_la_ventana:		; Entera, y el marcador
	ld b,024h		;8c34   ; 36 vueltas
	ld de,0de04h		;8c36   ; la ventana, en la memoria
	exx			;8c39   ; cambia al otro juego de registros: el sitio de la ventana
	ld hl,(02c02h)		;8c3a   ; el sitio de la ventana
	exx			;8c3d   ; vuelve a los de antes
monta_la_ventana_1:
	push bc			;8c3e   ; guarda BC mientras llama a pinta_la_fila_que_entra
	exx			;8c3f   ; cambia al otro juego de registros: por arriba o por abajo
	push hl			;8c40   ; guarda HL mientras llama a pinta_la_fila_que_entra
	exx			;8c41   ; vuelve a los de antes: por arriba o por abajo
	push de			;8c42   ; guarda DE, que saldra en HL
	call pinta_la_fila_que_entra		;8c43   ; por arriba o por abajo
	pop hl			;8c46   ; HL, con lo que habia en DE
	ld bc,00080h		;8c47   ; 128: para sumarlo
	add hl,bc			;8c4a   ; HL + 128: para sumarlo
	ex de,hl			;8c4b   ; HL pasa a DE, y al reves
	exx			;8c4c   ; cambia al otro juego de registros
	pop hl			;8c4d   ; HL otra vez, como en 0x8C40
	inc h			;8c4e
	exx			;8c4f   ; vuelve a los de antes: DE cientos, y los escribe
	pop bc			;8c50   ; BC otra vez: DE cientos, y los escribe
	djnz monta_la_ventana_1		;8c51   ; repite desde 0x8C3E, 36 vueltas
	ld hl,00000h		;8c53
	call suma_puntos		;8c56   ; DE cientos, y los escribe
	ld hl,01648h		;8c59
	push hl			;8c5c   ; guarda HL mientras llama a llena_la_vram
	ld a,0ffh		;8c5d
	ld bc,00060h		;8c5f
	call llena_la_vram		;8c62   ; BC veces A
	pop hl			;8c65   ; HL otra vez: BC veces A
	inc h			;8c66
	ld bc,00060h		;8c67
	call llena_la_vram		;8c6a   ; BC veces A
	ld a,(02c27h)		;8c6d   ; las vidas
	and a			;8c70   ; es cero? (las vidas)
	ret z			;8c71   ; sale de monta_la_ventana si es cero: las vidas
	ld b,a			;8c72
	ld e,048h		;8c73
monta_la_ventana_2:
	push bc			;8c75   ; guarda BC mientras llama a dibujo_al_reves
	ld d,016h		;8c76
	ld hl,092c3h		;8c78   ; 16 por 16 puntos
	ld bc,00010h		;8c7b
	call dibujo_al_reves		;8c7e   ; A la VRAM, cambiando blanco por negro
	inc d			;8c81
	ld bc,00010h		;8c82
	call dibujo_al_reves		;8c85   ; A la VRAM, cambiando blanco por negro
	ld a,018h		;8c88
	add a,e			;8c8a
	ld e,a			;8c8b
	pop bc			;8c8c   ; BC otra vez, como en 0x8C75
	djnz monta_la_ventana_2		;8c8d   ; repite desde 0x8C75, B vueltas: 16 por 16 puntos
	ld hl,08de9h		;8c8f
	ld (hl),030h		;8c92
	ld de,08deah		;8c94
	ld bc,00005h		;8c97   ; 5 bytes
	ldir		;8c9a   ; copia BC bytes de HL a DE
	ld hl,00000h		;8c9c
	call suma_puntos		;8c9f   ; DE cientos, y los escribe
	ret			;8ca2   ; fin de monta_la_ventana
dibujo_al_reves:		; A la VRAM, cambiando blanco por negro
	di			;8ca3   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;8ca4   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;8ca5   ; HL, la direccion de la VRAM
	ex de,hl			;8ca8   ; HL pasa a DE: HL, la direccion de la VRAM
dibujo_al_reves_1:
	ld a,(hl)			;8ca9   ; lee el byte que toca
	cpl			;8caa
	out (098h),a		;8cab   ; a la VRAM
	inc hl			;8cad   ; HL al byte siguiente, para la proxima
	dec bc			;8cae   ; BC, una vuelta menos
	ld a,b			;8caf   ; queda algo en BC?
	or c			;8cb0   ; cero si los dos bytes de BC lo son
	jp nz,dibujo_al_reves_1		;8cb1   ; no: atras, a 0x8CA9: a la VRAM
	ei			;8cb4   ; vuelven las interrupciones, y con ellas la musica
	ret			;8cb5   ; fin de dibujo_al_reves
loseta_del_mapa:		; HL, la que hay en B, C
	push af			;8cb6   ; guarda A y banderas: hace falta para otra cosa (el sitio de la ventana)
	push bc			;8cb7   ; guarda BC: hace falta para otra cosa (el sitio de la ventana)
	ld hl,(02c02h)		;8cb8   ; el sitio de la ventana
	ld d,h			;8cbb   ; el sitio de la ventana, byte alto, a D
	ld e,l			;8cbc   ; el sitio de la ventana, byte bajo, a E
	ld a,h			;8cbd   ; el sitio de la ventana, byte alto, a A
	add a,b			;8cbe   ; el sitio de la ventana, byte alto + B
	and 07ch		;8cbf   ; A: solo los bits de 0x7C
	rrca			;8cc1   ; A: gira a la derecha
	rrca			;8cc2   ; A: gira a la derecha
	ld b,a			;8cc3
	ld a,l			;8cc4   ; el sitio de la ventana, byte bajo, a A
	add a,c			;8cc5   ; el sitio de la ventana, byte bajo + C
	and 07ch		;8cc6   ; A: solo los bits de 0x7C
	rlca			;8cc8   ; A: gira a la izquierda
	rr b		;8cc9   ; B: a la derecha, con el acarreo
	rra			;8ccb   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;8ccc   ; B: a la derecha, con el acarreo
	rra			;8cce   ; A: a la derecha: el bit 0 sale al acarreo
	rr b		;8ccf   ; B: a la derecha, con el acarreo
	rra			;8cd1   ; A: a la derecha: el bit 0 sale al acarreo
	ld c,a			;8cd2
	ld hl,0fc60h		;8cd3   ; el mapa de la fase, en la memoria
	add hl,bc			;8cd6   ; el mapa de la fase, en la memoria + BC
	pop bc			;8cd7   ; BC otra vez, como en 0x8CB7
	pop af			;8cd8   ; A y banderas otra vez, como en 0x8CB6
	ret			;8cd9   ; fin de loseta_del_mapa
clase_de_la_loseta:		; Las quince que hacen algo
	push hl			;8cda   ; guarda HL: hace falta para otra cosa (una por loseta)
	push de			;8cdb   ; guarda DE: hace falta para otra cosa (una por loseta)
	ld a,(hl)			;8cdc   ; lee el byte que toca
	and 07fh		;8cdd   ; A: solo los bits de 0x7F
	ld hl,08ec7h		;8cdf   ; una por loseta
	add a,l			;8ce2   ; A + una por loseta, byte bajo
	ld l,a			;8ce3
	ld a,h			;8ce4
	adc a,000h		;8ce5   ; A + 0, con el acarreo
	ld h,a			;8ce7
	ld a,(hl)			;8ce8   ; lee el byte que toca
	and 01fh		;8ce9   ; A: solo los bits de 0x1F
	pop de			;8ceb   ; DE otra vez, como en 0x8CDB
	pop hl			;8cec   ; HL otra vez, como en 0x8CDA
	ret			;8ced   ; fin de clase_de_la_loseta
apunta_una_loseta:		; Para pintarla luego: ha cambiado
	push hl			;8cee   ; guarda HL: hace falta para otra cosa (el final de las losetas apuntadas)
	ld hl,(08d5fh)		;8cef   ; el final de las losetas apuntadas
	ld (hl),c			;8cf2   ; guarda C en el final de las losetas apuntadas
	inc hl			;8cf3   ; HL al byte siguiente de el final de las losetas apuntadas
	ld (hl),b			;8cf4   ; guarda B en el final de las losetas apuntadas
	inc hl			;8cf5   ; HL al byte siguiente de el final de las losetas apuntadas
	ld (hl),a			;8cf6   ; lo guarda en el final de las losetas apuntadas
	inc hl			;8cf7   ; HL al byte siguiente de el final de las losetas apuntadas
	ld (hl),0ffh		;8cf8   ; 0xFF, en el final de las losetas apuntadas
	ld (08d5fh),hl		;8cfa   ; guarda el final de las losetas apuntadas
	pop hl			;8cfd   ; HL otra vez, como en 0x8CEE
	ret			;8cfe   ; fin de apunta_una_loseta
pinta_las_apuntadas:		; Las que han cambiado en esta vuelta
	ld hl,08d61h		;8cff   ; las losetas apuntadas
pinta_las_apuntadas_1:
	ld a,(hl)			;8d02   ; lee las losetas apuntadas
	cp 0ffh		;8d03   ; es 0xFF?
	jr nz,pinta_las_apuntadas_2		;8d05   ; no: adelante, a 0x8D10
	ld hl,08d61h		;8d07   ; las losetas apuntadas
	ld (hl),0ffh		;8d0a   ; 0xFF, en las losetas apuntadas
	ld (08d5fh),hl		;8d0c   ; guarda el final de las losetas apuntadas
	ret			;8d0f   ; fin de pinta_las_apuntadas
pinta_las_apuntadas_2:
	ld c,a			;8d10   ; las losetas apuntadas, a C
	inc hl			;8d11   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8d12   ; B, de las losetas apuntadas
	inc hl			;8d13   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8d14   ; lee el byte que toca
	inc hl			;8d15   ; HL al byte siguiente, para la proxima
	call pinta_una_loseta		;8d16   ; en el bufer, sin esperar a que vuelva a entrar
	jr pinta_las_apuntadas_1		;8d19   ; atras, a 0x8D02: las losetas apuntadas
pinta_una_loseta:		; En el bufer, sin esperar a que vuelva a entrar
	push hl			;8d1b   ; guarda HL: el bucle lo gasta
	push de			;8d1c   ; guarda DE: el bucle lo gasta
	push af			;8d1d   ; guarda A y banderas: hace falta para otra cosa (el sitio de la ventana)
	ld hl,(02c02h)		;8d1e   ; el sitio de la ventana
	ld a,h			;8d21   ; el sitio de la ventana, byte alto, a A
	and 003h		;8d22   ; el sitio de la ventana, byte alto: solo los bits de 3
	ld h,a			;8d24   ; el sitio de la ventana, byte alto, a H
	ld a,l			;8d25
	and 002h		;8d26   ; A: solo los bits de 2
	rr h		;8d28   ; el sitio de la ventana, byte alto: a la derecha, con el acarreo
	rra			;8d2a   ; A: a la derecha: el bit 0 sale al acarreo
	ld l,a			;8d2b
	ld a,b			;8d2c
	add a,a			;8d2d   ; la fila, por dos
	add a,h			;8d2e   ; A + el sitio de la ventana, byte alto
	ld h,a			;8d2f
	ld a,c			;8d30
	add a,a			;8d31   ; la columna, por dos
	add a,l			;8d32
	ld l,a			;8d33
	ld bc,0de04h		;8d34   ; la ventana, en la memoria
	add hl,bc			;8d37   ; HL + la ventana, en la memoria
	ex de,hl			;8d38   ; HL pasa a DE: la ventana, en la memoria
	pop af			;8d39   ; A y banderas otra vez, como en 0x8D1D
	and 07fh		;8d3a   ; A: solo los bits de 0x7F
	ld l,000h		;8d3c
	rra			;8d3e   ; A: a la derecha: el bit 0 sale al acarreo
	rr l		;8d3f   ; L: a la derecha, con el acarreo
	rra			;8d41   ; A: a la derecha: el bit 0 sale al acarreo
	rr l		;8d42   ; L: a la derecha, con el acarreo
	rra			;8d44   ; A: a la derecha: el bit 0 sale al acarreo
	rr l		;8d45   ; L: a la derecha, con el acarreo
	ld h,a			;8d47
	ld bc,0b940h		;8d48
	add hl,bc			;8d4b   ; HL + de 16 por 16 puntos, noventa y una
	ld b,010h		;8d4c   ; 16 vueltas
pinta_una_loseta_1:
	push bc			;8d4e   ; guarda BC: hace falta para otra cosa
	ldi		;8d4f   ; copia un byte de de 16 por 16 puntos, noventa y una a la ventana, en la memoria
	ldi		;8d51   ; copia un byte de de 16 por 16 puntos, noventa y una a la ventana, en la memoria
	ld bc,0001eh		;8d53   ; 30: para sumarlo
	ex de,hl			;8d56   ; HL pasa a DE, y al reves
	add hl,bc			;8d57   ; la ventana, en la memoria + 30: para sumarlo
	ex de,hl			;8d58   ; HL pasa a DE, y al reves
	pop bc			;8d59   ; BC otra vez, como en 0x8D4E
	djnz pinta_una_loseta_1		;8d5a   ; repite desde 0x8D4E, 16 vueltas
	pop de			;8d5c   ; DE otra vez, como en 0x8D1C
	pop hl			;8d5d   ; HL otra vez, como en 0x8D1B
	ret			;8d5e   ; fin de pinta_una_loseta

; ----------------------------------------------------------------------
; DATOS losetas_apuntadas: Las que han cambiado en esta vuelta
;   0x8d5f..0x8d70  (17 bytes)
DATA_losetas_apuntadas:
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d5f  ................
	defb 0ffh	; 8d6f

; ======================================================================
; CODIGO 0x8d70..0x8de3  (115 bytes)
; ======================================================================


suma_puntos:		; DE cientos, y los escribe; desde un millon pone BESTIA
	push af			;8d70   ; guarda A y banderas mientras llama a a_cifras y escribe_en_el_marcador
	push hl			;8d71   ; guarda HL mientras llama a a_cifras y escribe_en_el_marcador
	push de			;8d72   ; guarda DE mientras llama a a_cifras y escribe_en_el_marcador
	push bc			;8d73   ; guarda BC mientras llama a a_cifras y escribe_en_el_marcador
	push ix		;8d74   ; guarda IX mientras llama a a_cifras y escribe_en_el_marcador
	ld a,(060cah)		;8d76   ; la fase de demostracion
	and a			;8d79   ; es cero? (la fase de demostracion)
	ld ix,08df7h		;8d7a
	jr nz,suma_puntos_1		;8d7e   ; no: adelante, a 0x8D9F: hasta un 255
	ex de,hl			;8d80   ; HL pasa a DE, y al reves
	ld hl,(02c29h)		;8d81   ; los puntos
	add hl,de			;8d84   ; los puntos + DE
	ld (02c29h),hl		;8d85   ; guarda los puntos
	ld a,h			;8d88   ; los puntos, byte alto, a A
	ld de,02710h		;8d89   ; 10000: para restarlo
	sbc hl,de		;8d8c   ; los puntos - 10000: para restarlo
	ld ix,08df0h		;8d8e
	jr nc,suma_puntos_1		;8d92   ; no: adelante, a 0x8D9F: hasta un 255
	add hl,de			;8d94   ; los puntos + 10000: para restarlo
	ld de,08de9h		;8d95
	call a_cifras		;8d98   ; cuatro, por restas
	ld ix,08de9h		;8d9b
suma_puntos_1:
	ld hl,016b0h		;8d9f
	call escribe_en_el_marcador		;8da2   ; hasta un 255
	pop ix		;8da5   ; IX otra vez, como en 0x8D74
	pop bc			;8da7   ; BC otra vez, como en 0x8D73
	pop de			;8da8   ; DE otra vez, como en 0x8D72
	pop hl			;8da9   ; HL otra vez, como en 0x8D71
	pop af			;8daa   ; A y banderas otra vez, como en 0x8D70
	ret			;8dab   ; fin de suma_puntos
a_cifras:		; Cuatro, por restas
	push de			;8dac   ; guarda DE: hace falta para otra cosa (mil, cien y diez)
	exx			;8dad   ; cambia al otro juego de registros: mil, cien y diez
	pop de			;8dae   ; DE otra vez: mil, cien y diez
	exx			;8daf   ; vuelve a los de antes: mil, cien y diez
	ld ix,08de3h		;8db0   ; mil, cien y diez
	ld de,00000h		;8db4
a_cifras_1:
	xor a			;8db7   ; A a cero, y sin acarreo
	ld c,(ix+000h)		;8db8   ; lo que vale esa cifra
	ld b,(ix+001h)		;8dbb   ; lo que vale, byte alto
	inc ix		;8dbe   ; IX al byte siguiente
	inc ix		;8dc0   ; IX al byte siguiente
a_cifras_2:
	inc a			;8dc2
	sbc hl,bc		;8dc3   ; HL - BC
	jr nc,a_cifras_2		;8dc5   ; no: atras, a 0x8DC2: en el texto
	dec a			;8dc7
	call pon_una_cifra		;8dc8   ; en el texto
	add hl,bc			;8dcb   ; HL + BC
	ld a,b			;8dcc   ; BC es cero? (en el texto)
	or c			;8dcd   ; cero si los dos bytes de BC lo son
	cp 00ah		;8dce   ; 0x0A?
	jr nz,a_cifras_1		;8dd0   ; no: atras, a 0x8DB7: lo que vale esa cifra
	ld a,l			;8dd2
	call pon_una_cifra		;8dd3   ; en el texto
	ret			;8dd6   ; fin de a_cifras
pon_una_cifra:		; En el texto
	push hl			;8dd7   ; guarda HL: hace falta para otra cosa
	exx			;8dd8   ; cambia al otro juego de registros
	push de			;8dd9   ; guarda DE, que saldra en HL
	exx			;8dda   ; vuelve a los de antes
	pop hl			;8ddb   ; HL, con lo que habia en DE
	add hl,de			;8ddc   ; HL + DE
	add a,030h		;8ddd   ; A + 0x30
	ld (hl),a			;8ddf   ; lo guarda donde apunta HL
	pop hl			;8de0   ; HL otra vez, como en 0x8DD7
	inc e			;8de1
	ret			;8de2   ; fin de pon_una_cifra

; ----------------------------------------------------------------------
; DATOS marcador_de_puntos: Mil, cien y diez; las cifras, BESTIA y DEMO
;   0x8de3..0x8dfe  (27 bytes)
DATA_marcador_de_puntos:
	defb 0e8h,003h,064h,000h,00ah,000h,030h,030h,030h,030h,030h,030h,0ffh,042h,045h,053h	; 8de3  ..d...000000.BES
	defb 054h,049h,041h,0ffh,020h,044h,045h,04dh,04fh,020h,0ffh	; 8df3  TIA. DEMO .

; ======================================================================
; CODIGO 0x8dfe..0x8e88  (138 bytes)
; ======================================================================


escribe_en_el_marcador:		; Hasta un 255
	ex de,hl			;8dfe   ; HL pasa a DE, y al reves
escribe_en_el_marcador_1:
	ld a,(ix+000h)		;8dff   ; la letra
	inc ix		;8e02   ; IX al byte siguiente
	cp 0ffh		;8e04   ; es 0xFF? (la letra)
	ret z			;8e06   ; sale de escribe_en_el_marcador si es igual (la letra)
	push de			;8e07   ; guarda DE mientras llama a apunta_para_escribir
	ld l,a			;8e08   ; la letra, a L
	ld h,000h		;8e09   ; H a cero, para multiplicar solo L
	add hl,hl			;8e0b   ; x 8: es 0xFF? (la letra)
	add hl,hl			;8e0c   ; x 8: es 0xFF? (la letra)
	add hl,hl			;8e0d   ; HL x 2, y ya esta
	dec h			;8e0e   ; H a cero, para multiplicar solo L - 1
	ld bc,0935bh		;8e0f
	add hl,bc			;8e12   ; HL + de la 32 a la 91
	ld b,008h		;8e13   ; 8 vueltas
	di			;8e15   ; sin interrupciones mientras: HL, la direccion de la VRAM
escribe_en_el_marcador_2:
	ex de,hl			;8e16   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;8e17   ; HL, la direccion de la VRAM
	ex de,hl			;8e1a   ; HL pasa a DE: HL, la direccion de la VRAM
	ld a,(hl)			;8e1b   ; lee el byte que toca
	cpl			;8e1c
	out (098h),a		;8e1d   ; a la VRAM
	nop			;8e1f
	nop			;8e20
	nop			;8e21
	inc e			;8e22
	out (098h),a		;8e23   ; a la VRAM
	inc e			;8e25
	inc hl			;8e26   ; HL al byte siguiente, para la proxima
	ld a,e			;8e27
	and 006h		;8e28   ; A: solo los bits de 6
	jp nz,escribe_en_el_marcador_3		;8e2a   ; no: adelante, a 0x8E32
	ld a,e			;8e2d
	sub 008h		;8e2e   ; A - 8
	ld e,a			;8e30
	inc d			;8e31
escribe_en_el_marcador_3:
	djnz escribe_en_el_marcador_2		;8e32   ; repite desde 0x8E16, 8 vueltas: HL, la direccion de la VRAM
	ei			;8e34   ; vuelven las interrupciones, y con ellas la musica
	pop de			;8e35   ; DE otra vez, como en 0x8E07
	ld a,e			;8e36
	add a,008h		;8e37   ; A + 8
	ld e,a			;8e39
	jr escribe_en_el_marcador_1		;8e3a   ; atras, a 0x8DFF: la letra
lee_el_mando:		; E, las cinco teclas y la pausa
	ld hl,08ec6h		;8e3c   ; si nadie se mueve
	bit 0,(hl)		;8e3f   ; bit 0 de si nadie se mueve?
	ret nz			;8e41   ; sale de lee_el_mando si no es cero: si nadie se mueve
	ld hl,08ec4h		;8e42   ; las teclas pulsadas
	and a			;8e45   ; mira si A es cero
	jr nz,lee_el_mando_1		;8e46   ; no: adelante, a 0x8E49: si se juega con la palanca
	ld (hl),a			;8e48   ; lo guarda en las teclas pulsadas
lee_el_mando_1:
	ld a,(08427h)		;8e49   ; si se juega con la palanca
	and a			;8e4c   ; es cero? (si se juega con la palanca)
	jr z,lee_el_teclado		;8e4d   ; si: las cinco, y la pausa
	jp lee_la_palanca		;8e4f   ; E, igual que el teclado
lee_el_teclado:		; Las cinco, y la pausa
	ld ix,08e88h		;8e52   ; fila y bit de las seis
	ld e,000h		;8e56
	ld b,005h		;8e58   ; 5 vueltas
una_del_mando:		; De cinco
	call mira_una_tecla		;8e5a   ; Z si esta pulsada
	jr nz,una_del_mando_1		;8e5d   ; no: adelante, a 0x8E65
	scf			;8e5f   ; acarreo: una_del_mando dice que no
	rl e		;8e60   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;8e62   ; adelante, a 0x8E68: Z si esta pulsada
una_del_mando_1:
	and a			;8e65   ; mira si A es cero
	rl e		;8e66   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;8e68   ; IX al byte siguiente
	inc ix		;8e6a   ; IX al byte siguiente
	djnz una_del_mando		;8e6c   ; repite desde 0x8E5A, 5 vueltas: Z si esta pulsada
una_del_mando_3:
	ld ix,08e92h		;8e6e
	call mira_una_tecla		;8e72   ; Z si esta pulsada
	jr nz,una_del_mando_4		;8e75   ; no: adelante, a 0x8E79
	set 5,e		;8e77   ; pone el bit 5 de E
una_del_mando_4:
	ld a,e			;8e79
	or (hl)			;8e7a
	ld (hl),a			;8e7b   ; lo guarda donde apunta HL
	ret			;8e7c   ; fin de una_del_mando
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;8e7d   ; la fila de la tecla
	out (0aah),a		;8e80
	in a,(0a9h)		;8e82
	and (ix+001h)		;8e84   ; el bit de la tecla
	ret			;8e87   ; fin de mira_una_tecla

; ----------------------------------------------------------------------
; DATOS teclas_elegidas: Fila y bit de las seis: espacio, Q, A, O, P y H
;   0x8e88..0x8e94  (12 bytes)
DATA_teclas_elegidas:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h,0f3h,020h	; 8e88  ...@.@... . 

; ======================================================================
; CODIGO 0x8e94..0x8ec4  (48 bytes)
; ======================================================================


lee_la_palanca:		; E, igual que el teclado
	ld a,007h		;8e94
	out (0a0h),a		;8e96   ; elige el registro del PSG
	in a,(0a2h)		;8e98
	or 0c0h		;8e9a   ; A, con los bits de 0xC0 puestos
	push af			;8e9c   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;8e9d
	out (0a0h),a		;8e9f   ; elige el registro del PSG
	pop af			;8ea1   ; A y banderas otra vez: el registro 14 del PSG
	call lee_un_puerto_de_la_palanca		;8ea2   ; el registro 14 del PSG
	nop			;8ea5
	ld e,000h		;8ea6
	rra			;8ea8   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_1		;8ea9   ; si: adelante, a 0x8EAD
	set 3,e		;8eab   ; pone el bit 3 de E
lee_la_palanca_1:
	rra			;8ead   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_2		;8eae   ; si: adelante, a 0x8EB2
	set 2,e		;8eb0   ; pone el bit 2 de E
lee_la_palanca_2:
	rra			;8eb2   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_3		;8eb3   ; si: adelante, a 0x8EB7
	set 1,e		;8eb5   ; pone el bit 1 de E
lee_la_palanca_3:
	rra			;8eb7   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_4		;8eb8   ; si: adelante, a 0x8EBC
	set 0,e		;8eba   ; pone el bit 0 de E
lee_la_palanca_4:
	rra			;8ebc   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_5		;8ebd   ; si: adelante, a 0x8EC1
	set 4,e		;8ebf   ; pone el bit 4 de E
lee_la_palanca_5:
	ld a,e			;8ec1
	jr $-84		;8ec2   ; atras, a 0x8E6E: Z si esta pulsada

; ----------------------------------------------------------------------
; DATOS teclas_pulsadas: Y si nadie se mueve
;   0x8ec4..0x8ec7  (3 bytes)
DATA_teclas_pulsadas:
	defb 000h,000h,000h	; 8ec4

; ----------------------------------------------------------------------
; DATOS clases_de_las_losetas: Una por loseta: 0 no se pasa; con el resto,
;   algo ocurre
;   0x8ec7..0x8f22  (91 bytes)
DATA_clases_de_las_losetas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ec7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ed7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h	; 8ee7  ................
	defb 002h,002h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 8ef7  ................
	defb 00fh,00fh,010h,000h,011h,000h,00fh,000h,000h,012h,000h,000h,000h,000h,013h,013h	; 8f07  ................
	defb 000h,000h,00ah,00ah,000h,000h,000h,000h,000h,000h,000h	; 8f17  ...........

; ----------------------------------------------------------------------
; DATOS relleno_8F22: Relleno entre rutinas
;   0x8f22..0x8f24  (2 bytes)
DATA_relleno_8F22:
	defb 000h,000h	; 8f22

; ======================================================================
; CODIGO 0x8f24..0x9100  (476 bytes)
; ======================================================================


empieza_el_programa:		; La portada, con la musica
	ld sp,00fffh		;8f24
	call pon_la_interrupcion		;8f27   ; un jp a la nuestra en 0x0038
	di			;8f2a   ; sin interrupciones mientras: las tres, a una partitura vacia
	call 01000h		;8f2b
	call calla_las_tres_voces		;8f2e   ; las tres, a una partitura vacia
	xor a			;8f31   ; A a cero, para la que se pida, o la primera que este callada
	ld de,0cdcbh		;8f32   ; la partitura, primera voz
	call toca_en_una_voz_libre		;8f35   ; la que se pida, o la primera que este callada
	ld a,001h		;8f38
	ld de,0cdffh		;8f3a   ; la partitura, segunda voz
	call toca_en_una_voz_libre		;8f3d   ; la que se pida, o la primera que este callada
	ld a,002h		;8f40
	ld de,0ce0ch		;8f42   ; la partitura, tercera voz
	call toca_en_una_voz_libre		;8f45   ; la que se pida, o la primera que este callada
empieza_el_programa_1:
	call 05d0ah		;8f48
	jr z,empieza_el_programa_1		;8f4b   ; si: atras, a 0x8F48: las tres, a una partitura vacia
	call calla_las_tres_voces		;8f4d   ; las tres, a una partitura vacia
	call 06429h		;8f50
	ei			;8f53   ; vuelven las interrupciones, y con ellas la musica
partida_nueva:		; Menu, tres vidas y la fase 1
	call calla_las_tres_voces		;8f54   ; las tres, a una partitura vacia
	call 05b56h		;8f57
	call calla_las_tres_voces		;8f5a   ; las tres, a una partitura vacia
	ld a,003h		;8f5d   ; 3, para las vidas
	ld (02c27h),a		;8f5f   ; guarda las vidas
	ld hl,00000h		;8f62
	ld (02c29h),hl		;8f65   ; guarda los puntos
	ld a,001h		;8f68   ; 1, para la fase
	ld (02c07h),a		;8f6a   ; guarda la fase
	xor a			;8f6d   ; A a cero, para las pasadas al juego entero
	ld (02c2ch),a		;8f6e   ; guarda las pasadas al juego entero
empieza_una_fase:		; El cartel, y si hay vida de regalo
	call calla_las_tres_voces		;8f71   ; las tres, a una partitura vacia
	ld a,001h		;8f74   ; 1, para si hay que ensenar la ventana
	ld (02c19h),a		;8f76   ; guarda si hay que ensenar la ventana
	call espera_un_cuadro		;8f79   ; avisa de que la escena esta lista y espera a que se vea
	call 05904h		;8f7c
	ld a,(02c07h)		;8f7f   ; la fase
	add a,a			;8f82   ; x 2: la fase
	ld hl,09153h		;8f83
	add a,l			;8f86   ; dos bytes por numero
	ld l,a			;8f87
	ld a,h			;8f88
	adc a,000h		;8f89   ; A + 0, con el acarreo
	ld h,a			;8f8b
	ld de,09151h		;8f8c
	ldi		;8f8f   ; copia un byte
	ldi		;8f91   ; copia un byte
	ld hl,00a60h		;8f93
	ld de,09149h		;8f96   ; FASE, y los numeros del 0 al 15
	call 05cd1h		;8f99
	ld hl,02c2bh		;8f9c   ; la vida de regalo
	ld a,(hl)			;8f9f   ; lee la vida de regalo
	ld (hl),000h		;8fa0   ; 0, en la vida de regalo
	and a			;8fa2   ; mira si A es cero
	jr z,empieza_una_fase_1		;8fa3   ; si: adelante, a 0x8FB7: si la fase regala una vida
	ld hl,02c27h		;8fa5   ; las vidas
	add a,(hl)			;8fa8   ; A + las vidas
	cp 005h		;8fa9   ; 5?
	jr nc,empieza_una_fase_1		;8fab   ; no: adelante, a 0x8FB7: si la fase regala una vida
	ld (hl),a			;8fad   ; lo guarda en las vidas
	ld hl,00e70h		;8fae
	ld de,0918bh		;8fb1
	call 05cd1h		;8fb4
empieza_una_fase_1:
	ld a,(02bfah)		;8fb7   ; si la fase regala una vida
	cp 001h		;8fba   ; si la fase regala una vida: 1?
	jr nz,empieza_una_fase_2		;8fbc   ; no: adelante, a 0x8FCE: 80 vueltas
	ld a,(02c27h)		;8fbe   ; las vidas
	cp 004h		;8fc1   ; las vidas: 4?
	jr nc,empieza_una_fase_2		;8fc3   ; no: adelante, a 0x8FCE: 80 vueltas
	ld hl,01228h		;8fc5
	ld de,09173h		;8fc8   ; EN LA PROXIMA
	call 05cd1h		;8fcb
empieza_una_fase_2:
	ei			;8fce   ; vuelven las interrupciones, y con ellas la musica
	ld b,050h		;8fcf   ; 80 vueltas
empieza_una_fase_3:
	halt			;8fd1
	djnz empieza_una_fase_3		;8fd2   ; repite desde 0x8FD1, 80 vueltas: las tres, a una partitura vacia
vida_nueva:		; Todos a su sitio, y READY?
	call calla_las_tres_voces		;8fd4   ; las tres, a una partitura vacia
	call 05885h		;8fd7
	call monta_la_ventana		;8fda   ; entera, y el marcador
	call 06454h		;8fdd
	ld a,(02c2dh)		;8fe0   ; en que esta convertido
	cp 003h		;8fe3   ; en que esta convertido: 3?
	ld a,00eh		;8fe5   ; 0x0E, para el dibujo de Mad Mix
	jr z,vida_nueva_1		;8fe7   ; si: adelante, a 0x8FEA: el dibujo de Mad Mix
	xor a			;8fe9   ; A a cero, para el dibujo de Mad Mix
vida_nueva_1:
	ld (02c11h),a		;8fea   ; guarda el dibujo de Mad Mix
	xor a			;8fed   ; A a cero, para hacia donde va
	ld (02c10h),a		;8fee   ; guarda hacia donde va
	ld (02c1ah),a		;8ff1   ; guarda hacia donde obliga a ir
	ld (02c1bh),a		;8ff4   ; guarda lo que queda de esa obligacion
	ld (02c0ch),a		;8ff7   ; guarda el parpadeo de la puerta
	call monta_la_ventana		;8ffa   ; entera, y el marcador
	ld a,001h		;8ffd   ; 1, para si nadie se mueve
	ld (08ec6h),a		;8fff   ; guarda si nadie se mueve
	ld hl,09136h		;9002
	ld a,(09148h)		;9005   ; el color de Mad Mix
	ld (02c24h),a		;9008   ; guarda el color de Mad Mix
	ld a,(09147h)		;900b   ; el color de la fase
	ld c,a			;900e   ; el color de la fase, a C
se_enciende_la_fase:		; Ocho colores, de oscuro al suyo
	push bc			;900f   ; guarda BC: hace falta para otra cosa
	push hl			;9010   ; guarda HL: hace falta para otra cosa
	call 02c36h		;9011
	pop hl			;9014   ; HL otra vez, como en 0x9010
	pop bc			;9015   ; BC otra vez, como en 0x900F
	ld a,c			;9016
	and 078h		;9017   ; A: solo los bits de 0x78
	cp (hl)			;9019
	ld a,(hl)			;901a   ; lee el byte que toca: el color del laberinto
	ld (02c04h),a		;901b   ; guarda el color del laberinto
	push af			;901e   ; guarda A y banderas mientras llama a espera_un_cuadro
	call espera_un_cuadro		;901f   ; avisa de que la escena esta lista y espera a que se vea
	pop af			;9022   ; A y banderas otra vez: el paso del color
	ld (09145h),hl		;9023   ; guarda el paso del color
	inc hl			;9026   ; HL al byte siguiente, para la proxima
	jr nz,se_enciende_la_fase		;9027   ; no: ocho colores, de oscuro al suyo
	xor a			;9029   ; A a cero, para si nadie se mueve
	ld (08ec6h),a		;902a   ; guarda si nadie se mueve
	ld a,c			;902d
	and 048h		;902e   ; A: solo los bits de 0x48
	xor 05fh		;9030   ; A, con los bits de 0x5F del reves
	call 06484h		;9032
	ld (09193h),a		;9035
	ld (0919fh),a		;9038
	ld (091abh),a		;903b
	ld hl,00c60h		;903e
	ld de,09192h		;9041
	call 05cd1h		;9044
	ld hl,00d60h		;9047
	ld de,0919eh		;904a
	call 05cd1h		;904d
	ld hl,00e60h		;9050
	ld de,091aah		;9053
	call 05cd1h		;9056
	ld a,001h		;9059   ; 1, para si hay que ensenar la ventana
	ld (02c19h),a		;905b   ; guarda si hay que ensenar la ventana
	ld a,000h		;905e
	ld de,0cef0h		;9060
	call prepara_la_voz		;9063   ; borra la ficha de la voz A y le apunta la partitura DE
	ld a,001h		;9066
	ld de,0cef7h		;9068
	call prepara_la_voz		;906b   ; borra la ficha de la voz A y le apunta la partitura DE
	ld a,002h		;906e
	ld de,0cefeh		;9070
	call prepara_la_voz		;9073   ; borra la ficha de la voz A y le apunta la partitura DE
	jr mira_la_pausa_1		;9076   ; adelante, a 0x90EC: 50 vueltas
vuelta_de_la_partida:		; Una vuelta, y mira si ha muerto o ha acabado
	call 02c36h		;9078
	call espera_un_cuadro		;907b   ; avisa de que la escena esta lista y espera a que se vea
	ld hl,02c0fh		;907e   ; los pasos de la muerte
	ld a,(hl)			;9081   ; lee los pasos de la muerte
	and a			;9082   ; mira si A es cero
	jr z,mira_si_ha_acabado		;9083   ; si: todas las bolas
	dec (hl)			;9085   ; los pasos de la muerte - 1
	jr nz,mira_si_ha_acabado		;9086   ; no: todas las bolas
	call se_apaga_la_fase		;9088   ; ocho colores, hasta el negro
	ld hl,(02c02h)		;908b   ; el sitio de la ventana
	ld a,l			;908e   ; el sitio de la ventana, byte bajo, a A
	and 0fch		;908f   ; el sitio de la ventana, byte bajo: solo los bits de 0xFC
	ld l,a			;9091   ; el sitio de la ventana, byte bajo, a L
	ld (02c02h),hl		;9092   ; guarda el sitio de la ventana
	ld hl,02c27h		;9095   ; las vidas
	ld a,(hl)			;9098   ; lee las vidas
	sub 001h		;9099   ; este uno es el que ESC y STOP cambian por un cero
	ld (hl),a			;909b   ; lo guarda en las vidas
	jp nc,vida_nueva		;909c   ; no: todos a su sitio, y READY?
	call 05b8ch		;909f
	call espera_un_cuadro		;90a2   ; avisa de que la escena esta lista y espera a que se vea
	ld hl,00c58h		;90a5
	ld de,091b6h		;90a8
	call 05cd1h		;90ab
	ei			;90ae   ; vuelven las interrupciones, y con ellas la musica
	ld b,096h		;90af   ; 150 vueltas
vuelta_de_la_partida_1:
	halt			;90b1
	djnz vuelta_de_la_partida_1		;90b2   ; repite desde 0x90B1, 150 vueltas
	jp partida_nueva		;90b4   ; menu, tres vidas y la fase 1
mira_si_ha_acabado:		; Todas las bolas; tras la quince, la uno
	call parpadea_la_puerta		;90b7   ; de la casa de los fantasmas
	ld hl,(02c08h)		;90ba   ; las bolas comidas
	ld de,(02c05h)		;90bd   ; las bolas que hay que comer
	and a			;90c1   ; quita el acarreo antes de restar
	sbc hl,de		;90c2   ; las bolas comidas - las bolas que hay que comer
	jr nz,mira_la_pausa		;90c4   ; no: H, y otra tecla para seguir
	ld hl,02c07h		;90c6   ; la fase
	inc (hl)			;90c9   ; la fase + 1
	ld a,(hl)			;90ca   ; lee la fase
	cp 010h		;90cb   ; la fase: 0x10?
	jr nz,mira_si_ha_acabado_1		;90cd   ; no: adelante, a 0x90D8: ocho colores, hasta el negro
	ld (hl),001h		;90cf   ; 1, en la fase
	ld a,(02c2ch)		;90d1   ; las pasadas al juego entero
	inc a			;90d4   ; las pasadas al juego entero + 1
	ld (02c2ch),a		;90d5   ; guarda las pasadas al juego entero
mira_si_ha_acabado_1:
	call se_apaga_la_fase		;90d8   ; ocho colores, hasta el negro
	ld a,(02bfah)		;90db   ; si la fase regala una vida
	ld (02c2bh),a		;90de   ; guarda la vida de regalo
	jp empieza_una_fase		;90e1   ; el cartel, y si hay vida de regalo
mira_la_pausa:		; H, y otra tecla para seguir
	xor a			;90e4   ; A a cero, para E, las cinco teclas y la pausa
	call lee_el_mando		;90e5   ; E, las cinco teclas y la pausa
	bit 5,a		;90e8   ; bit 5 de A?
	jr z,mira_la_pausa_4		;90ea   ; no: adelante, a 0x90FD: una vuelta, y mira si ha muerto o ha acabado
mira_la_pausa_1:
	ei			;90ec   ; vuelven las interrupciones, y con ellas la musica
	ld b,032h		;90ed   ; 50 vueltas
mira_la_pausa_2:
	halt			;90ef
	djnz mira_la_pausa_2		;90f0   ; repite desde 0x90EF, 50 vueltas: E, las cinco teclas y la pausa
mira_la_pausa_3:
	xor a			;90f2   ; A a cero, para E, las cinco teclas y la pausa
	call lee_el_mando		;90f3   ; E, las cinco teclas y la pausa
	and 03fh		;90f6   ; A: solo los bits de 0x3F
	jr z,mira_la_pausa_3		;90f8   ; si: atras, a 0x90F2: E, las cinco teclas y la pausa
	call calla_las_tres_voces		;90fa   ; las tres, a una partitura vacia
mira_la_pausa_4:
	jp vuelta_de_la_partida		;90fd   ; una vuelta, y mira si ha muerto o ha acabado

; ----------------------------------------------------------------------
; DATOS resto_9100: Un trozo de programa que nadie ejecuta
;   0x9100..0x9106  (6 bytes)
DATA_resto_9100:
	defb 0cdh,08bh,0cfh,0c3h,040h,000h	; 9100

; ======================================================================
; CODIGO 0x9106..0x9135  (47 bytes)
; ======================================================================


parpadea_la_puerta:		; De la casa de los fantasmas
	ld hl,02c0ch		;9106   ; el parpadeo de la puerta
	inc (hl)			;9109   ; el parpadeo de la puerta + 1
	ld a,(hl)			;910a   ; lee el parpadeo de la puerta
	and 040h		;910b   ; el parpadeo de la puerta: solo los bits de 0x40
	rlca			;910d   ; el parpadeo de la puerta: gira a la izquierda
	rlca			;910e   ; el parpadeo de la puerta: gira a la izquierda
	add a,038h		;910f   ; el parpadeo de la puerta + 0x38
	ld hl,(02c0ah)		;9111   ; la puerta de los fantasmas
	ld (hl),a			;9114   ; lo guarda en la puerta de los fantasmas
	ret			;9115   ; fin de parpadea_la_puerta
se_apaga_la_fase:		; Ocho colores, hasta el negro
	ld a,(02c24h)		;9116   ; el color de Mad Mix
	ld (09148h),a		;9119   ; guarda el color de Mad Mix
	ld hl,(09145h)		;911c   ; el paso del color
se_apaga_la_fase_1:
	push bc			;911f   ; guarda BC: hace falta para otra cosa
	push hl			;9120   ; HL pasa a HL
	pop hl			;9121   ; y ya esta en HL
	pop bc			;9122   ; BC otra vez: el color del laberinto
	ld a,(hl)			;9123   ; lee el byte que toca
	and a			;9124   ; mira si A es cero
	ld (02c04h),a		;9125   ; guarda el color del laberinto
	ld (02c24h),a		;9128   ; guarda el color de Mad Mix
	push af			;912b   ; guarda A y banderas mientras llama a espera_un_cuadro
	call espera_un_cuadro		;912c   ; avisa de que la escena esta lista y espera a que se vea
	pop af			;912f   ; A y banderas otra vez, como en 0x912B
	dec hl			;9130   ; HL, al byte de antes
	jp nz,se_apaga_la_fase_1		;9131   ; no: atras, a 0x911F
	ret			;9134   ; fin de se_apaga_la_fase

; ----------------------------------------------------------------------
; DATOS colores_del_encendido: De negro al de la fase, y por donde va
;   0x9135..0x9149  (20 bytes)
DATA_colores_del_encendido:
	defb 000h,008h,048h,010h,050h,018h,058h,020h,060h,028h,068h,030h,070h,038h,078h,040h	; 9135  ..H.P.X `(h0p8x@
	defb 000h,000h,000h,000h	; 9145

; ----------------------------------------------------------------------
; DATOS cartel_de_la_fase: FASE, y los numeros del 0 al 15
;   0x9149..0x9173  (42 bytes)
DATA_cartel_de_la_fase:
	defb 008h,0b0h,020h,046h,041h,053h,045h,020h,030h,030h,020h,030h,020h,031h,020h,032h	; 9149  .. FASE 00 0 1 2
	defb 020h,033h,020h,034h,020h,035h,020h,036h,020h,037h,020h,038h,020h,039h,031h,030h	; 9159   3 4 5 6 7 8 910
	defb 031h,031h,031h,032h,031h,033h,031h,034h,031h,035h	; 9169  1112131415

; ----------------------------------------------------------------------
; DATOS carteles: EN LA PROXIMA... EXTRA, EXTRA, READY? y ESTAS FRITO
;   0x9173..0x91c3  (80 bytes)
DATA_carteles:
	defb 016h,0f0h,045h,04eh,020h,04ch,041h,020h,050h,052h,04fh,058h,049h,04dh,041h,02eh	; 9173  ..EN LA PROXIMA.
	defb 02eh,02eh,020h,045h,058h,054h,052h,041h,005h,060h,045h,058h,054h,052h,041h,00ah	; 9183  .. EXTRA.`EXTRA.
	defb 000h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,00ah,000h,020h,020h,052h	; 9193  .          ..  R
	defb 045h,041h,044h,059h,03fh,020h,020h,00ah,000h,020h,020h,020h,020h,020h,020h,020h	; 91a3  EADY?  ..       
	defb 020h,020h,020h,00bh,060h,045h,053h,054h,041h,053h,020h,046h,052h,049h,054h,04fh	; 91b3     .`ESTAS FRITO

; ----------------------------------------------------------------------
; DATOS tabla_de_figuras: Sesenta y cuatro: donde esta, como esta girada y su
;   alto
;   0x91c3..0x92c3  (256 bytes)
DATA_tabla_de_figuras:
	defb 03bh,095h,006h,018h,0cbh,095h,006h,018h,05bh,096h,006h,018h,0ebh,096h,000h,018h	; 91c3  ;.......[.......
	defb 07bh,097h,000h,018h,00bh,098h,000h,018h,09bh,098h,000h,018h,02bh,099h,006h,018h	; 91d3  {...........+...
	defb 0bbh,099h,006h,018h,04bh,09ah,006h,018h,0dbh,09ah,000h,018h,06bh,09bh,000h,018h	; 91e3  ....K.......k...
	defb 0fbh,09bh,000h,018h,08bh,09ch,004h,018h,01bh,09dh,000h,018h,0abh,09dh,000h,018h	; 91f3  ................
	defb 03bh,09eh,000h,018h,0cbh,09eh,000h,018h,05bh,09fh,000h,018h,0ebh,09fh,000h,018h	; 9203  ;.......[.......
	defb 07bh,0a0h,000h,018h,00bh,0a1h,000h,018h,09bh,0a1h,000h,018h,02bh,0a2h,000h,018h	; 9213  {...........+...
	defb 0bbh,0a2h,000h,018h,04bh,0a3h,000h,018h,0dbh,0a3h,000h,018h,06bh,0a4h,000h,018h	; 9223  ....K.......k...
	defb 0fbh,0a4h,000h,018h,08bh,0a5h,000h,018h,01bh,0a6h,000h,018h,0abh,0a6h,000h,018h	; 9233  ................
	defb 03bh,0a7h,000h,018h,0cbh,0a7h,000h,018h,05bh,0a8h,000h,018h,0ebh,0a8h,000h,018h	; 9243  ;.......[.......
	defb 07bh,0a9h,000h,018h,00bh,0aah,000h,018h,09bh,0aah,000h,018h,02bh,0abh,006h,018h	; 9253  {...........+...
	defb 0bbh,0abh,000h,018h,04bh,0ach,000h,018h,0dbh,0ach,000h,018h,06bh,0adh,000h,018h	; 9263  ....K.......k...
	defb 0fbh,0adh,000h,018h,08bh,0aeh,006h,018h,01bh,0afh,006h,018h,0abh,0afh,006h,018h	; 9273  ................
	defb 03bh,0b0h,000h,018h,0cbh,0b0h,000h,018h,05bh,0b1h,000h,018h,0ebh,0b1h,000h,018h	; 9283  ;.......[.......
	defb 07bh,0b2h,000h,018h,00bh,0b3h,000h,018h,09bh,0b3h,000h,018h,02bh,0b4h,000h,018h	; 9293  {...........+...
	defb 0bbh,0b4h,000h,018h,04bh,0b5h,000h,018h,0dbh,0b5h,000h,018h,06bh,0b6h,000h,018h	; 92a3  ....K.......k...
	defb 0fbh,0b6h,000h,018h,08bh,0b7h,000h,018h,01bh,0b8h,000h,018h,0abh,0b8h,000h,018h	; 92b3  ................

; ----------------------------------------------------------------------
; DATOS dibujo_de_una_vida: 16 por 16 puntos
;   0x92c3..0x92e3  (32 bytes)
DATA_dibujo_de_una_vida:
	defb 007h,01fh,039h,076h,074h,0f9h,0ffh,0ffh,060h,048h,09ch,0feh,0feh,0ffh,0feh,0fdh	; 92c3  ..9vt...`H......
	defb 0ffh,0feh,07fh,07fh,03fh,01fh,007h,000h,0f3h,00fh,0feh,0feh,0fch,0f8h,0e0h,000h	; 92d3  ....?...........

; ----------------------------------------------------------------------
; DATOS figuras_pintadas: Diez, de diez bytes, para reponer lo que tapan
;   0x92e3..0x9347  (100 bytes)
DATA_figuras_pintadas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9303  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9313  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9323  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9333  ................
	defb 000h,000h,000h,000h	; 9343

; ----------------------------------------------------------------------
; DATOS relleno_9347: Relleno entre rutinas
;   0x9347..0x935b  (20 bytes)
DATA_relleno_9347:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9347  ................
	defb 000h,000h,000h,000h	; 9357

; ----------------------------------------------------------------------
; DATOS letras: De la 32 a la 91
;   0x935b..0x953b  (480 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,03ch,03ch,03ch,018h,000h,018h,018h	; 935b  .........<<<....
	defb 018h,018h,000h,018h,03ch,03ch,03ch,018h,000h,06ch,0feh,0feh,0feh,07ch,038h,010h	; 936b  ....<<<..l...|8.
	defb 000h,06ch,0fah,0f2h,0ceh,05ch,018h,010h,000h,000h,000h,018h,018h,000h,000h,000h	; 937b  .l...\..........
	defb 000h,000h,018h,034h,03ch,018h,000h,000h,000h,03ch,072h,07ah,07eh,07eh,03ch,000h	; 938b  ...4<....<rz~~<.
	defb 00ch,01ch,038h,038h,038h,038h,01ch,00ch,030h,038h,01ch,01ch,01ch,01ch,038h,030h	; 939b  ..8888..08....80
	defb 000h,000h,024h,018h,07eh,018h,024h,000h,038h,038h,0feh,0feh,0feh,038h,038h,000h	; 93ab  ..$.~.$.88...88.
	defb 000h,000h,000h,000h,018h,018h,018h,030h,000h,000h,0feh,0feh,0feh,000h,000h,000h	; 93bb  .......0........
	defb 000h,000h,000h,000h,000h,018h,018h,000h,002h,006h,00eh,01ch,038h,070h,0e0h,0c0h	; 93cb  ............8p..
	defb 07ch,0feh,0feh,0eeh,0eeh,0feh,0feh,07ch,03ch,07ch,07ch,03ch,03ch,03ch,07eh,07eh	; 93db  |......|<||<<<~~
	defb 07ch,0feh,0feh,0deh,03ch,078h,0feh,0feh,07ch,0feh,0ceh,03ch,03eh,0ceh,0feh,07ch	; 93eb  |...<x..|..<>..|
	defb 01ch,03ch,07ch,0fch,0fch,0feh,0feh,01ch,0feh,0feh,0f0h,0fch,0feh,03eh,0feh,0fch	; 93fb  .<|..........>..
	defb 07ch,0feh,0feh,0f0h,0fch,0feh,0feh,07ch,0feh,0feh,0feh,03eh,03ch,078h,078h,078h	; 940b  |......|...><xxx
	defb 07ch,0feh,0feh,07ch,0feh,0feh,0feh,07ch,07ch,0feh,0feh,0feh,07eh,08eh,0feh,07ch	; 941b  |..|...||...~..|
	defb 000h,018h,018h,000h,000h,018h,018h,000h,000h,018h,018h,000h,000h,018h,018h,030h	; 942b  ...............0
	defb 000h,00ch,01ch,038h,070h,038h,01ch,00ch,000h,0feh,0feh,000h,000h,0feh,0feh,000h	; 943b  ...8p8..........
	defb 000h,060h,070h,038h,01ch,038h,070h,060h,07ch,0feh,0ceh,01ch,018h,000h,018h,018h	; 944b  .`p8.8p`|.......
	defb 030h,030h,000h,030h,070h,0e6h,0feh,07ch,010h,038h,038h,07ch,07ch,0feh,0feh,0eeh	; 945b  00.0p..|.88||...
	defb 0fch,0feh,0feh,0feh,0fch,0feh,0feh,0fch,03ch,07eh,0fch,0f8h,0f0h,0f8h,07eh,03ch	; 946b  ........<~....~<
	defb 0f8h,0fch,0fch,0feh,0feh,0fch,0fch,0f8h,0feh,0feh,0f8h,0fch,0fch,0f8h,0feh,0feh	; 947b  ................
	defb 0feh,0feh,0f8h,0f8h,0fch,0fch,0f8h,0f8h,03ch,07eh,0feh,0f8h,0feh,0feh,07eh,03ch	; 948b  ........<~....~<
	defb 0eeh,0eeh,0feh,0feh,0feh,0feh,0eeh,0eeh,07eh,07eh,03ch,03ch,03ch,03ch,07eh,07eh	; 949b  ........~~<<<<~~
	defb 00eh,00eh,00eh,00eh,0eeh,0feh,0feh,07ch,0f6h,0f6h,0f6h,0feh,0f8h,0fch,0f6h,0f6h	; 94ab  .......|........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0feh,0feh,0c6h,0c6h,0eeh,0eeh,0feh,0feh,0feh,0feh	; 94bb  ................
	defb 0c6h,0e6h,0f6h,0feh,0feh,0feh,0feh,0feh,07ch,0feh,0feh,0feh,0feh,0feh,0feh,07ch	; 94cb  ........|......|
	defb 0fch,0feh,0feh,0feh,0feh,0fch,0f0h,0f0h,07ch,0feh,0feh,0feh,0feh,0f4h,0feh,07ah	; 94db  ........|......z
	defb 0fch,0feh,0feh,0feh,0feh,0fch,0f6h,0f6h,07ch,0feh,0feh,0fch,07eh,0feh,0feh,07ch	; 94eb  ........|...~..|
	defb 0feh,0feh,0feh,07ch,07ch,07ch,07ch,07ch,0eeh,0eeh,0eeh,0feh,0feh,0feh,0feh,07ch	; 94fb  ...|||||.......|
	defb 0eeh,0eeh,0eeh,0eeh,0feh,0feh,07ch,038h,0c6h,0c6h,0d6h,0d6h,0feh,0feh,0feh,06ch	; 950b  ......|8.......l
	defb 0eeh,0feh,0feh,0feh,07ch,0feh,0feh,0eeh,0eeh,0eeh,0feh,07ch,07ch,038h,038h,038h	; 951b  ....|......||888
	defb 0feh,0feh,0feh,03eh,07ch,0f8h,0feh,0feh,038h,0c6h,0e6h,0f6h,0feh,0feh,0feh,0feh	; 952b  ...>|...8.......

; ----------------------------------------------------------------------
; DATOS figuras: Sesenta y cuatro, de 24 por 24 puntos: en cada linea, tres
;   bytes de mascara y tres de dibujo
;   0x953b..0xb93b  (9216 bytes)
DATA_figuras:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 953b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 954b  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0fbh,0ffh,003h,0f8h,000h	; 955b  ................
	defb 0eeh,025h,0ffh,00eh,024h,000h,0d8h,02eh,0ffh,018h,02eh,000h,0b1h,099h,07fh,031h	; 956b  .%..$..........1
	defb 099h,000h,0a2h,041h,07fh,022h,041h,000h,062h,0c0h,0bfh,062h,0c0h,080h,041h,080h	; 957b  ...A."A.b..b..A.
	defb 0bfh,041h,080h,080h,040h,001h,0bfh,040h,001h,080h,040h,002h,0bfh,040h,002h,080h	; 958b  .A..@..@..@..@..
	defb 040h,00ch,0bfh,040h,00ch,080h,061h,0f0h,0bfh,061h,0f0h,080h,0a0h,001h,07fh,020h	; 959b  @..@..a..a..... 
	defb 001h,000h,0b0h,001h,07fh,030h,001h,000h,0d8h,002h,0ffh,018h,002h,000h,0eeh,00dh	; 95ab  .....0..........
	defb 0ffh,00eh,00ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 95bb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 95cb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 95db  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0fbh,0ffh,003h,0f8h,000h	; 95eb  ................
	defb 0eeh,025h,0ffh,00eh,024h,000h,0d8h,02eh,0ffh,018h,02eh,000h,0b1h,099h,07fh,031h	; 95fb  .%..$..........1
	defb 099h,000h,0a2h,041h,07fh,022h,041h,000h,062h,0c3h,07fh,062h,0c3h,000h,041h,086h	; 960b  ...A."A.b..b..A.
	defb 0ffh,041h,086h,000h,040h,009h,07fh,040h,009h,000h,040h,030h,0bfh,040h,030h,080h	; 961b  .A..@..@..@0.@0.
	defb 040h,0c0h,0bfh,040h,0c0h,080h,061h,080h,0bfh,061h,080h,080h,0a0h,061h,07fh,020h	; 962b  @..@..a..a...a. 
	defb 061h,000h,0b0h,01fh,07fh,030h,01fh,000h,0d8h,002h,0ffh,018h,002h,000h,0eeh,00dh	; 963b  a....0..........
	defb 0ffh,00eh,00ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 964b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 965b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0e7h	; 966b  ................
	defb 0ffh,000h,000h,000h,0fch,01bh,0ffh,000h,018h,000h,0f3h,0e5h,0ffh,003h,0e4h,000h	; 967b  ................
	defb 0eeh,02dh,0ffh,00eh,02ch,000h,0d9h,09ah,0ffh,019h,09ah,000h,0b2h,041h,07fh,032h	; 968b  .-..,........A.2
	defb 041h,000h,0a2h,0c7h,07fh,022h,0c7h,000h,061h,08ah,0ffh,061h,08ah,000h,040h,015h	; 969b  A...."..a..a..@.
	defb 0ffh,040h,014h,000h,040h,02bh,0ffh,040h,028h,000h,040h,045h,0ffh,040h,044h,000h	; 96ab  .@..@+.@(.@E.@D.
	defb 040h,082h,0ffh,040h,082h,000h,061h,001h,07fh,061h,001h,000h,0a0h,081h,07fh,020h	; 96bb  @..@..a..a..... 
	defb 081h,000h,0b0h,041h,07fh,030h,041h,000h,0d8h,032h,0ffh,018h,032h,000h,0eeh,00dh	; 96cb  ...A.0A..2..2...
	defb 0ffh,00eh,00ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 96db  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 96eb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 96fb  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0fbh,0ffh,003h,0f8h,000h	; 970b  ................
	defb 0eeh,00dh,0ffh,00eh,00ch,000h,0d8h,006h,0ffh,018h,006h,000h,0b3h,01bh,07fh,033h	; 971b  ...............3
	defb 01bh,000h,0a4h,0a5h,07fh,024h,0a5h,000h,067h,0bdh,0bfh,067h,0bdh,080h,043h,018h	; 972b  .....$..g..g..C.
	defb 0bfh,043h,018h,080h,040h,000h,0bfh,040h,000h,080h,050h,002h,0bfh,050h,002h,080h	; 973b  .C..@..@..P..P..
	defb 04ch,00ch,0bfh,04ch,00ch,080h,063h,0f1h,0bfh,063h,0f1h,080h,0a0h,001h,07fh,020h	; 974b  L..L..c..c..... 
	defb 001h,000h,0b0h,003h,07fh,030h,003h,000h,0d8h,006h,0ffh,018h,006h,000h,0eeh,01dh	; 975b  .....0..........
	defb 0ffh,00eh,01ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 976b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 977b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 978b  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0fbh,0ffh,003h,0f8h,000h	; 979b  ................
	defb 0eeh,00dh,0ffh,00eh,00ch,000h,0d8h,006h,0ffh,018h,006h,000h,0b3h,01bh,07fh,033h	; 97ab  ...............3
	defb 01bh,000h,0a4h,0a5h,07fh,024h,0a5h,000h,067h,0bdh,0bfh,067h,0bdh,080h,043h,018h	; 97bb  .....$..g..g..C.
	defb 0bfh,043h,018h,080h,050h,002h,0bfh,050h,002h,080h,05ch,00eh,0bfh,05ch,00eh,080h	; 97cb  .C..P..P..\..\..
	defb 04bh,0f4h,0bfh,04bh,0f4h,080h,064h,009h,0bfh,064h,009h,080h,0a3h,031h,07fh,023h	; 97db  K..K..d..d...1.#
	defb 031h,000h,0b0h,0c3h,07fh,030h,0c3h,000h,0d8h,006h,0ffh,018h,006h,000h,0eeh,01dh	; 97eb  1....0..........
	defb 0ffh,00eh,01ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 97fb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 980b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 981b  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0fbh,0ffh,003h,0f8h,000h	; 982b  ................
	defb 0eeh,00dh,0ffh,00eh,00ch,000h,0dbh,01eh,0ffh,01bh,01eh,000h,0b4h,0a7h,07fh,034h	; 983b  ...............4
	defb 0a7h,000h,0a7h,0bdh,07fh,027h,0bdh,000h,063h,019h,0bfh,063h,019h,080h,040h,000h	; 984b  .....'..c..c..@.
	defb 0bfh,040h,000h,080h,058h,006h,0bfh,058h,006h,080h,057h,0fah,0bfh,057h,0fah,080h	; 985b  .@..X..X..W..W..
	defb 050h,002h,0bfh,050h,002h,080h,068h,005h,0bfh,068h,005h,080h,0a8h,005h,07fh,028h	; 986b  P..P..h..h.....(
	defb 005h,000h,0b6h,01bh,07fh,036h,01bh,000h,0d9h,0e6h,0ffh,019h,0e6h,000h,0eeh,01dh	; 987b  .....6..........
	defb 0ffh,00eh,01ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 988b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 989b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 98ab  ................
	defb 0ffh,000h,000h,000h,0fch,00fh,0ffh,000h,000h,000h,0f3h,0f3h,0ffh,003h,0f0h,000h	; 98bb  ................
	defb 0eeh,09dh,0ffh,00eh,09ch,000h,0dah,006h,0ffh,01ah,006h,000h,0b4h,003h,07fh,034h	; 98cb  ...............4
	defb 003h,000h,0a8h,001h,07fh,028h,001h,000h,070h,001h,0bfh,070h,001h,080h,068h,000h	; 98db  .....(..p..p..h.
	defb 0bfh,068h,000h,080h,050h,000h,0bfh,050h,000h,080h,068h,000h,0bfh,068h,000h,080h	; 98eb  .h..P..P..h..h..
	defb 050h,000h,0bfh,050h,000h,080h,068h,001h,0bfh,068h,001h,080h,0b4h,001h,07fh,034h	; 98fb  P..P..h..h.....4
	defb 001h,000h,0bah,003h,07fh,03ah,003h,000h,0ddh,046h,0ffh,01dh,046h,000h,0eeh,09dh	; 990b  .....:...F..F...
	defb 0ffh,00eh,09ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 991b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 992b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 993b  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0f3h,0ffh,003h,0f0h,000h	; 994b  ................
	defb 0eeh,00dh,0ffh,00eh,00ch,000h,0d8h,00ah,0ffh,018h,00ah,000h,0b0h,007h,07fh,030h	; 995b  ...............0
	defb 007h,000h,0a7h,001h,07fh,027h,001h,000h,062h,0c0h,0bfh,062h,0c0h,080h,041h,080h	; 996b  .....'..b..b..A.
	defb 0bfh,041h,080h,080h,040h,000h,0bfh,040h,000h,080h,040h,001h,0bfh,040h,001h,080h	; 997b  .A..@..@..@..@..
	defb 040h,00eh,0bfh,040h,00eh,080h,060h,0f0h,0bfh,060h,0f0h,080h,0a0h,001h,07fh,020h	; 998b  @..@..`..`..... 
	defb 001h,000h,0b0h,001h,07fh,030h,001h,000h,0d8h,002h,0ffh,018h,002h,000h,0eeh,00dh	; 999b  .....0..........
	defb 0ffh,00eh,00ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 99ab  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 99bb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 99cb  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0f3h,0ffh,003h,0f0h,000h	; 99db  ................
	defb 0eeh,00dh,0ffh,00eh,00ch,000h,0d8h,00ah,0ffh,018h,00ah,000h,0b0h,007h,07fh,030h	; 99eb  ...............0
	defb 007h,000h,0a7h,001h,07fh,027h,001h,000h,062h,0c3h,07fh,062h,0c3h,000h,041h,086h	; 99fb  .....'..b..b..A.
	defb 0ffh,041h,086h,000h,040h,009h,07fh,040h,009h,000h,040h,030h,0bfh,040h,030h,080h	; 9a0b  .A..@..@..@0.@0.
	defb 040h,0c0h,0bfh,040h,0c0h,080h,061h,080h,0bfh,061h,080h,080h,0a0h,061h,07fh,020h	; 9a1b  @..@..a..a...a. 
	defb 061h,000h,0b0h,01fh,07fh,030h,01fh,000h,0d8h,002h,0ffh,018h,002h,000h,0eeh,00dh	; 9a2b  a....0..........
	defb 0ffh,00eh,00ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 9a3b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9a4b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 9a5b  ................
	defb 0ffh,000h,000h,000h,0fch,007h,0ffh,000h,000h,000h,0f3h,0fbh,0ffh,003h,0f8h,000h	; 9a6b  ................
	defb 0eeh,015h,0ffh,00eh,014h,000h,0d8h,00eh,0ffh,018h,00eh,000h,0b7h,001h,07fh,037h	; 9a7b  ...............7
	defb 001h,000h,0a2h,0c7h,07fh,022h,0c7h,000h,061h,08ah,0ffh,061h,08ah,000h,040h,015h	; 9a8b  ....."..a..a..@.
	defb 0ffh,040h,014h,000h,040h,02bh,0ffh,040h,028h,000h,040h,045h,0ffh,040h,044h,000h	; 9a9b  .@..@+.@(.@E.@D.
	defb 040h,082h,0ffh,040h,082h,000h,061h,001h,07fh,061h,001h,000h,0a0h,081h,07fh,020h	; 9aab  @..@..a..a..... 
	defb 081h,000h,0b0h,041h,07fh,030h,041h,000h,0d8h,032h,0ffh,018h,032h,000h,0eeh,00dh	; 9abb  ...A.0A..2..2...
	defb 0ffh,00eh,00ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 9acb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9adb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 9aeb  ................
	defb 0ffh,000h,000h,000h,0fch,00fh,0ffh,000h,000h,000h,0f3h,0f3h,0ffh,003h,0f0h,000h	; 9afb  ................
	defb 0eeh,01dh,0ffh,00eh,01ch,000h,0d8h,006h,0ffh,018h,006h,000h,0b0h,003h,07fh,030h	; 9b0b  ...............0
	defb 003h,000h,0aeh,00fh,07fh,02eh,00fh,000h,065h,0b5h,0bfh,065h,0b5h,080h,043h,018h	; 9b1b  ........e..e..C.
	defb 0bfh,043h,018h,080h,040h,000h,0bfh,040h,000h,080h,050h,002h,0bfh,050h,002h,080h	; 9b2b  .C..@..@..P..P..
	defb 04ch,00ch,0bfh,04ch,00ch,080h,063h,0f1h,0bfh,063h,0f1h,080h,0a0h,001h,07fh,020h	; 9b3b  L..L..c..c..... 
	defb 001h,000h,0b0h,003h,07fh,030h,003h,000h,0d8h,006h,0ffh,018h,006h,000h,0eeh,01dh	; 9b4b  .....0..........
	defb 0ffh,00eh,01ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 9b5b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9b6b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 9b7b  ................
	defb 0ffh,000h,000h,000h,0fch,00fh,0ffh,000h,000h,000h,0f3h,0f3h,0ffh,003h,0f0h,000h	; 9b8b  ................
	defb 0eeh,01dh,0ffh,00eh,01ch,000h,0d8h,006h,0ffh,018h,006h,000h,0beh,00fh,07fh,03eh	; 9b9b  ...............>
	defb 00fh,000h,0a5h,0b5h,07fh,025h,0b5h,000h,063h,019h,0bfh,063h,019h,080h,040h,000h	; 9bab  .....%..c..c..@.
	defb 0bfh,040h,000h,080h,058h,006h,0bfh,058h,006h,080h,057h,0fah,0bfh,057h,0fah,080h	; 9bbb  .@..X..X..W..W..
	defb 050h,002h,0bfh,050h,002h,080h,068h,005h,0bfh,068h,005h,080h,0a8h,005h,07fh,028h	; 9bcb  P..P..h..h.....(
	defb 005h,000h,0b6h,01bh,07fh,036h,01bh,000h,0d9h,0e6h,0ffh,019h,0e6h,000h,0eeh,01dh	; 9bdb  .....6..........
	defb 0ffh,00eh,01ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; 9beb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9bfb  ................
	defb 000h,000h,0ffh,0e7h,0ffh,000h,000h,000h,0ffh,0dbh,0ffh,000h,018h,000h,0ffh,0dbh	; 9c0b  ................
	defb 0ffh,000h,018h,000h,0ffh,0a5h,0ffh,000h,024h,000h,0ffh,0a5h,0ffh,000h,024h,000h	; 9c1b  ........$.....$.
	defb 0ffh,0a5h,0ffh,000h,024h,000h,0ffh,0a5h,0ffh,000h,024h,000h,0ffh,06dh,0ffh,000h	; 9c2b  ....$.....$..m..
	defb 06ch,000h,0fdh,04eh,0ffh,000h,04eh,000h,0fah,0cah,0bfh,002h,0cah,000h,0f5h,04bh	; 9c3b  l..N..N........K
	defb 05fh,005h,04bh,040h,0f6h,042h,0afh,006h,042h,0a0h,094h,041h,067h,004h,041h,060h	; 9c4b  _.K@.B..B..Ag.A`
	defb 0a8h,0c3h,02bh,028h,0c3h,028h,0b0h,0aah,09bh,030h,0aah,098h,0a0h,0aah,08bh,020h	; 9c5b  ..+(.(...0..... 
	defb 0aah,088h,0a0h,0aah,08bh,020h,0aah,088h,0a7h,0b6h,0ebh,027h,0b6h,0e8h,0b8h,077h	; 9c6b  ..... .....'...w
	defb 01bh,038h,077h,018h,087h,09ch,0e7h,000h,01ch,000h,0ffh,0e3h,0ffh,000h,000h,000h	; 9c7b  .8w.............
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9c8b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0fch,007h	; 9c9b  ................
	defb 0cfh,000h,000h,000h,0f3h,0fbh,0b7h,003h,0f8h,030h,0eeh,025h,057h,00eh,024h,050h	; 9cab  .........0.%W.$P
	defb 0d8h,02eh,0b7h,018h,02eh,0b0h,0b1h,099h,077h,031h,099h,070h,0a2h,042h,0f7h,022h	; 9cbb  ........w1.p.B."
	defb 042h,0f0h,062h,0c5h,0efh,062h,0c5h,0e0h,041h,087h,0afh,041h,087h,0a0h,040h,00fh	; 9ccb  B.b..b..A..A..@.
	defb 06fh,040h,00fh,060h,040h,00eh,0afh,040h,00eh,0a0h,040h,00dh,02fh,040h,00dh,020h	; 9cdb  o@.`@..@..@./@. 
	defb 061h,0fah,017h,061h,0fah,010h,0a0h,01ch,02bh,020h,01ch,028h,0b0h,028h,057h,030h	; 9ceb  a..a....+ .(.(W0
	defb 028h,050h,0d8h,054h,0afh,018h,054h,0a0h,0eeh,085h,05fh,00eh,085h,040h,0f3h,006h	; 9cfb  (P.T..T..._..@..
	defb 0bfh,003h,006h,080h,0fdh,0ffh,07fh,001h,0ffh,000h,0feh,000h,07fh,000h,000h,000h	; 9d0b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9d1b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 9d2b  ................
	defb 0ffh,000h,000h,000h,0feh,003h,0ffh,000h,000h,000h,0f9h,0f9h,0ffh,001h,0f8h,000h	; 9d3b  ................
	defb 0f7h,00eh,0ffh,007h,00eh,000h,0ech,003h,07fh,00ch,003h,000h,099h,08dh,09fh,019h	; 9d4b  ................
	defb 08dh,080h,07fh,0ffh,0efh,07fh,0ffh,0e0h,040h,000h,02fh,040h,000h,020h,0bfh,0ffh	; 9d5b  ........@./@. ..
	defb 0dfh,03fh,0ffh,0c0h,0bfh,0ffh,0dfh,03fh,0ffh,0c0h,0dfh,0fdh,0bfh,01fh,0fdh,080h	; 9d6b  .?.....?........
	defb 0dfh,0aah,0bfh,01fh,0aah,080h,0d5h,050h,0bfh,015h,050h,080h,0dah,000h,0bfh,01ah	; 9d7b  .......P..P.....
	defb 000h,080h,0a0h,000h,05fh,020h,000h,040h,0bfh,0ffh,0dfh,03fh,0ffh,0c0h,040h,000h	; 9d8b  ...._ .@...?..@.
	defb 02fh,040h,000h,020h,07fh,0ffh,0efh,07fh,0ffh,0e0h,080h,000h,01fh,000h,000h,000h	; 9d9b  /@. ............
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; 9dab  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; 9dbb  ................
	defb 0ffh,000h,000h,000h,0feh,007h,0ffh,000h,000h,000h,0f9h,0f9h,0ffh,001h,0f8h,000h	; 9dcb  ................
	defb 0f7h,04eh,0ffh,007h,04eh,000h,0cdh,003h,03fh,00dh,003h,000h,0bah,001h,0dfh,03ah	; 9ddb  .N..N...?......:
	defb 001h,0c0h,0b4h,000h,0dfh,034h,000h,0c0h,0b8h,000h,0efh,038h,000h,0e0h,054h,000h	; 9deb  .....4.....8..T.
	defb 06fh,054h,000h,060h,068h,000h,06fh,068h,000h,060h,074h,000h,06fh,074h,000h,060h	; 9dfb  oT.`h.oh.`t.ot.`
	defb 068h,000h,06fh,068h,000h,060h,074h,000h,0efh,074h,000h,0e0h,05ah,000h,0afh,05ah	; 9e0b  h.oh.`t..t..Z..Z
	defb 000h,0a0h,07dh,001h,0bfh,07dh,001h,0a0h,0aeh,0a3h,05fh,02eh,0a3h,040h,0b7h,04eh	; 9e1b  ..}..}...._..@.N
	defb 05fh,037h,04eh,040h,09fh,0ffh,0bfh,01fh,0ffh,080h,0e0h,000h,07fh,000h,000h,000h	; 9e2b  _7N@............
	defb 0fch,01fh,0ffh,000h,000h,000h,0f3h,0e7h,0ffh,003h,0e0h,000h,0ech,01bh,0ffh,00ch	; 9e3b  ................
	defb 018h,000h,0d0h,005h,0ffh,010h,004h,000h,0d0h,002h,09fh,010h,002h,000h,0a0h,002h	; 9e4b  ................
	defb 06fh,020h,002h,060h,0a0h,003h,097h,020h,003h,090h,0a0h,004h,0b3h,020h,004h,0b0h	; 9e5b  o .`... ..... ..
	defb 040h,007h,01dh,040h,007h,01ch,040h,006h,062h,040h,006h,062h,040h,000h,086h,040h	; 9e6b  @..@..@.b@.b@..@
	defb 000h,086h,040h,010h,012h,040h,010h,012h,040h,010h,006h,040h,010h,006h,040h,008h	; 9e7b  ..@..@..@..@..@.
	defb 04ah,040h,008h,04ah,040h,001h,035h,040h,001h,034h,0a0h,000h,08bh,020h,000h,088h	; 9e8b  J@.J@.5@.4... ..
	defb 0a0h,000h,077h,020h,000h,070h,0a1h,022h,08fh,021h,022h,080h,0a1h,0e1h,07fh,021h	; 9e9b  ..w .p.".!"....!
	defb 0e1h,000h,071h,031h,07fh,071h,031h,000h,073h,031h,0bfh,073h,031h,080h,075h,03ah	; 9eab  ..q1.q1.s1.s1.u:
	defb 0bfh,075h,03ah,080h,08fh,04fh,0bfh,00fh,00fh,080h,0f0h,0f0h,07fh,000h,000h,000h	; 9ebb  .u:..O..........
	defb 0fch,01fh,0ffh,000h,000h,000h,0f3h,0e7h,0ffh,003h,0e0h,000h,0ech,01bh,0ffh,00ch	; 9ecb  ................
	defb 018h,000h,0d0h,005h,0ffh,010h,004h,000h,0d0h,002h,0ffh,010h,002h,000h,0a0h,002h	; 9edb  ................
	defb 09fh,020h,002h,000h,0a0h,001h,06fh,020h,001h,060h,0a0h,003h,097h,020h,003h,090h	; 9eeb  . ....o .`... ..
	defb 040h,004h,0b3h,040h,004h,0b0h,040h,007h,01dh,040h,007h,01ch,040h,006h,062h,040h	; 9efb  @..@..@..@..@.b@
	defb 006h,062h,040h,000h,086h,040h,000h,086h,040h,010h,012h,040h,010h,012h,040h,010h	; 9f0b  .b@..@..@..@..@.
	defb 006h,040h,010h,006h,040h,000h,04ah,040h,000h,04ah,040h,001h,035h,040h,001h,034h	; 9f1b  .@..@.J@.J@.5@.4
	defb 0a0h,000h,08bh,020h,000h,088h,0a1h,021h,077h,021h,021h,070h,0a1h,0e1h,0cfh,021h	; 9f2b  ... ...!w!!p...!
	defb 0e1h,0c0h,0a3h,091h,0dfh,023h,091h,0c0h,0a7h,093h,0dfh,027h,093h,0c0h,0abh,095h	; 9f3b  .....#.....'....
	defb 0dfh,02bh,095h,0c0h,0beh,05eh,03fh,03eh,01eh,000h,0c1h,0e1h,0ffh,000h,000h,000h	; 9f4b  .+...^?>........
	defb 0fch,01fh,0ffh,000h,000h,000h,0f3h,0e7h,0ffh,003h,0e0h,000h,0ech,01bh,0ffh,00ch	; 9f5b  ................
	defb 018h,000h,0d0h,005h,0ffh,010h,004h,000h,0d0h,002h,0ffh,010h,002h,000h,0a0h,002h	; 9f6b  ................
	defb 0ffh,020h,002h,000h,0a0h,001h,01fh,020h,001h,000h,0a0h,001h,06fh,020h,001h,060h	; 9f7b  . ..... ....o .`
	defb 040h,003h,097h,040h,003h,090h,040h,004h,0b3h,040h,004h,0b0h,040h,007h,01dh,040h	; 9f8b  @..@..@..@..@..@
	defb 007h,01ch,040h,006h,062h,040h,006h,062h,040h,000h,086h,040h,000h,086h,040h,010h	; 9f9b  ..@.b@.b@..@..@.
	defb 012h,040h,010h,012h,040h,000h,006h,040h,000h,006h,040h,010h,04ah,040h,010h,04ah	; 9fab  .@..@..@..@.J@.J
	defb 0a1h,021h,035h,021h,021h,034h,0a1h,020h,08bh,021h,020h,088h,043h,0e1h,077h,043h	; 9fbb  .!5!!4. .! .C.wC
	defb 0e1h,070h,042h,0c3h,0cfh,042h,0c3h,0c0h,04ch,0cdh,0efh,04ch,0cdh,0e0h,055h,055h	; 9fcb  .pB..B..L..L..UU
	defb 0efh,054h,055h,0e0h,07bh,07ah,01fh,078h,078h,000h,087h,087h,0ffh,000h,000h,000h	; 9fdb  .TU.{z.xx.......
	defb 0fch,00fh,0ffh,000h,000h,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0eeh,00dh,0ffh,00eh	; 9feb  ................
	defb 00ch,000h,0d8h,002h,0ffh,018h,002h,000h,0b0h,001h,07fh,030h,001h,000h,0a3h,018h	; 9ffb  ...........0....
	defb 0bfh,023h,018h,080h,064h,0e4h,0bfh,064h,0e4h,080h,06fh,0beh,05fh,06fh,0beh,040h	; a00b  .#..d..d..o._o.@
	defb 04bh,01ah,05fh,04bh,01ah,040h,050h,0e1h,05fh,050h,0e1h,040h,053h,019h,05fh,053h	; a01b  K._K.@P._P.@S._S
	defb 019h,040h,055h,0b5h,05fh,055h,0b5h,040h,055h,0b5h,05fh,055h,0b5h,040h,068h,002h	; a02b  .@U._U.@U._U.@h.
	defb 05fh,068h,002h,040h,0a8h,0e2h,05fh,028h,0e2h,040h,0b9h,012h,05fh,039h,012h,040h	; a03b  _h.@.._(.@.._9.@
	defb 0aeh,00ch,0bfh,02eh,00ch,080h,0b7h,0f8h,0bfh,037h,0f8h,080h,0bfh,0f8h,0bfh,03fh	; a04b  .........7.....?
	defb 0f8h,080h,0a7h,03ah,0bfh,027h,03ah,080h,0beh,0bdh,0bfh,03eh,03dh,080h,0c1h,0c8h	; a05b  ...:.':....>=...
	defb 0bfh,000h,008h,080h,0ffh,0efh,0bfh,000h,00fh,080h,0ffh,0f0h,07fh,000h,000h,000h	; a06b  ................
	defb 0feh,007h,0ffh,000h,000h,000h,0f9h,0f9h,0ffh,001h,0f8h,000h,0f7h,006h,0ffh,007h	; a07b  ................
	defb 006h,000h,0ech,001h,07fh,00ch,001h,000h,0d8h,000h,0bfh,018h,000h,080h,0b3h,018h	; a08b  ................
	defb 0bfh,033h,018h,080h,0a4h,0e4h,05fh,024h,0e4h,040h,06fh,0beh,05fh,06fh,0beh,040h	; a09b  .3...._$.@o._o.@
	defb 04bh,01ah,05fh,04bh,01ah,040h,050h,0e1h,05fh,050h,0e1h,040h,053h,019h,05fh,053h	; a0ab  K._K.@P._P.@S._S
	defb 019h,040h,055h,0b5h,05fh,055h,0b5h,040h,055h,0b5h,05fh,055h,0b5h,040h,048h,002h	; a0bb  .@U._U.@U._U.@H.
	defb 05fh,048h,002h,040h,048h,0e3h,0bfh,048h,0e3h,080h,069h,013h,0bfh,069h,013h,080h	; a0cb  _H.@H..H..i..i..
	defb 0b6h,00eh,0bfh,036h,00eh,080h,0a3h,0fdh,0bfh,023h,0fdh,080h,0b3h,0ffh,0bfh,033h	; a0db  ...6.....#.....3
	defb 0ffh,080h,0abh,09ch,0bfh,03bh,09ch,080h,0b7h,0afh,0bfh,037h,08fh,080h,0a2h,070h	; a0eb  .....;.....7...p
	defb 07fh,022h,000h,000h,0beh,0ffh,0ffh,03eh,000h,000h,0c1h,0ffh,0ffh,000h,000h,000h	; a0fb  .".....>........
	defb 0feh,00fh,0ffh,000h,000h,000h,0f9h,0f3h,0ffh,001h,0f0h,000h,0f6h,00dh,0ffh,006h	; a10b  ................
	defb 00ch,000h,0e9h,0f2h,0ffh,009h,0f2h,000h,0deh,01dh,07fh,01eh,01dh,000h,0d0h,007h	; a11b  ................
	defb 07fh,010h,007h,000h,0a0h,041h,07fh,020h,041h,000h,0a0h,040h,0bfh,020h,040h,080h	; a12b  .....A. A..@. @.
	defb 040h,040h,0bfh,040h,040h,080h,040h,020h,05fh,040h,020h,040h,040h,020h,05fh,040h	; a13b  @@.@@.@ _@ @@ _@
	defb 020h,040h,040h,000h,05fh,040h,000h,040h,040h,040h,05fh,040h,040h,040h,041h,0e0h	; a14b   @@._@.@@@_@@@A.
	defb 05fh,041h,0e0h,040h,04ah,0e0h,05fh,04ah,0e0h,040h,0a5h,0dah,0dfh,025h,0dah,0c0h	; a15b  _A.@J._J.@...%..
	defb 0a0h,0f4h,05fh,020h,0f4h,040h,0a1h,0a0h,0bfh,021h,0a0h,080h,0a3h,0b1h,0bfh,023h	; a16b  .._ .@...!.....#
	defb 0b1h,080h,0a1h,02eh,0bfh,021h,02eh,080h,0bfh,039h,0bfh,03fh,039h,080h,0c0h,0d0h	; a17b  .....!...9.?9...
	defb 0bfh,000h,010h,080h,0ffh,0dfh,0bfh,000h,01fh,080h,0ffh,0e0h,07fh,000h,000h,000h	; a18b  ................
	defb 0feh,00fh,0ffh,000h,000h,000h,0f9h,0f3h,0ffh,001h,0f0h,000h,0f6h,00dh,0ffh,006h	; a19b  ................
	defb 00ch,000h,0e9h,0f2h,0ffh,009h,0f2h,000h,0d7h,00fh,07fh,017h,00fh,000h,0dch,001h	; a1ab  ................
	defb 07fh,01ch,001h,000h,0d0h,040h,0bfh,010h,040h,080h,0a0h,040h,0bfh,020h,040h,080h	; a1bb  .....@..@..@. @.
	defb 0a0h,040h,05fh,020h,040h,040h,040h,080h,05fh,040h,080h,040h,040h,080h,05fh,040h	; a1cb  .@_ @@@._@.@@._@
	defb 080h,040h,040h,000h,05fh,040h,000h,040h,040h,040h,05fh,040h,040h,040h,040h,0f0h	; a1db  .@@._@.@@@_@@@@.
	defb 05fh,040h,0f0h,040h,040h,0eah,05fh,040h,0eah,040h,06bh,074h,0bfh,06bh,074h,080h	; a1eb  _@.@@._@.@kt.kt.
	defb 045h,0e0h,0bfh,045h,0e0h,080h,0a0h,0b0h,0bfh,020h,0b0h,080h,0b1h,0b8h,0bfh,031h	; a1fb  E..E..... .....1
	defb 0b8h,080h,0aeh,090h,0bfh,02eh,090h,080h,0b3h,09fh,0bfh,033h,09fh,080h,0a1h,060h	; a20b  ...........3...`
	defb 07fh,021h,000h,000h,0bfh,07fh,0ffh,03fh,000h,000h,0c0h,0ffh,0ffh,000h,000h,000h	; a21b  .!.....?........
	defb 0f1h,068h,0ffh,000h,000h,000h,0eeh,097h,07fh,00eh,007h,000h,0d9h,068h,0bfh,019h	; a22b  .h...........h..
	defb 068h,080h,0dfh,09fh,0bfh,01fh,09fh,080h,0b5h,072h,0dfh,035h,072h,0c0h,0beh,0a9h	; a23b  h........r.5r...
	defb 0dfh,03eh,0a9h,0c0h,0b5h,040h,05fh,035h,040h,040h,0abh,0f0h,041h,02bh,0f0h,040h	; a24b  .>...@_5@@..A+.@
	defb 0b7h,04fh,0feh,037h,04fh,0feh,05fh,012h,002h,05fh,012h,002h,056h,08fh,0feh,056h	; a25b  .O.7O._.._..V..V
	defb 08fh,0feh,05eh,0c4h,0a1h,05eh,0c4h,0a0h,056h,0c4h,0a1h,056h,0c4h,0a0h,0aeh,08fh	; a26b  ..^..^..V..V....
	defb 0feh,02eh,08fh,0feh,0b7h,012h,002h,037h,012h,002h,0abh,04fh,0feh,02bh,04fh,0feh	; a27b  .......7...O.+O.
	defb 0b5h,0f0h,0c1h,035h,0f0h,0c0h,0bah,001h,0dfh,03ah,001h,0c0h,0bdh,091h,05fh,03dh	; a28b  ...5.....:...._=
	defb 091h,040h,0afh,0ffh,0dfh,02fh,0ffh,0c0h,0bbh,00dh,05fh,03bh,00dh,040h,0ddh,099h	; a29b  .@.../...._;.@..
	defb 0bfh,01dh,099h,080h,0e7h,0feh,07fh,007h,0feh,000h,0f8h,001h,0ffh,000h,000h,000h	; a2ab  ................
	defb 0fch,007h,0ffh,000h,000h,000h,0f3h,0f9h,0ffh,003h,0f8h,000h,0eeh,006h,0ffh,00eh	; a2bb  ................
	defb 006h,000h,0d8h,001h,07fh,018h,001h,000h,0b0h,000h,0bfh,030h,000h,080h,0a3h,018h	; a2cb  ...........0....
	defb 0bfh,023h,018h,080h,064h,0e4h,05fh,064h,0e4h,040h,06fh,0beh,05fh,06fh,0beh,040h	; a2db  .#..d._d.@o._o.@
	defb 04bh,01ah,05fh,04bh,01ah,040h,050h,0e1h,05fh,050h,0e1h,040h,053h,019h,05fh,053h	; a2eb  K._K.@P._P.@S._S
	defb 019h,040h,055h,0b5h,05fh,055h,0b5h,040h,055h,0b5h,05fh,055h,0b5h,040h,048h,002h	; a2fb  .@U._U.@U._U.@H.
	defb 05fh,048h,002h,040h,048h,0e2h,05fh,048h,0e2h,040h,0a9h,0f2h,0bfh,029h,0f2h,080h	; a30b  _H.@H._H.@...)..
	defb 0a7h,01ch,0bfh,027h,01ch,080h,0a4h,004h,0bfh,024h,004h,080h,0abh,0feh,0bfh,02bh	; a31b  ...'.....$.....+
	defb 0feh,080h,0b7h,09dh,0bfh,037h,09dh,080h,0a2h,068h,0bfh,022h,008h,080h,0beh,0efh	; a32b  .....7...h."....
	defb 0bfh,03eh,00fh,080h,0c1h,0f0h,07fh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; a33b  .>..............
	defb 0feh,00fh,0ffh,000h,000h,000h,0f9h,0f3h,0ffh,001h,0f0h,000h,0f6h,00dh,0ffh,006h	; a34b  ................
	defb 00ch,000h,0e8h,0e2h,0ffh,008h,0e2h,000h,0d3h,01dh,07fh,013h,01dh,000h,0dch,003h	; a35b  ................
	defb 07fh,01ch,003h,000h,0d0h,040h,0bfh,010h,040h,080h,0a0h,040h,0bfh,020h,040h,080h	; a36b  .....@..@..@. @.
	defb 0a0h,020h,0bfh,020h,020h,080h,0a0h,060h,05fh,020h,060h,040h,040h,040h,05fh,040h	; a37b  . .  ..`_ `@@@_@
	defb 040h,040h,040h,000h,05fh,040h,000h,040h,040h,040h,05fh,040h,040h,040h,040h,0e0h	; a38b  @@@._@.@@@_@@@@.
	defb 05fh,040h,0e0h,040h,040h,065h,05fh,040h,065h,040h,0aah,0eah,05fh,02ah,0eah,040h	; a39b  _@.@@e_@e@.._*.@
	defb 0a0h,0e0h,0bfh,020h,0e0h,080h,0a0h,0b0h,0bfh,020h,0b0h,080h,0a0h,0b0h,0bfh,020h	; a3ab  ... ..... ..... 
	defb 0b0h,080h,0aeh,096h,0bfh,02eh,096h,080h,0b1h,099h,0bfh,031h,099h,080h,0bfh,05fh	; a3bb  ...........1..._
	defb 0bfh,03fh,01fh,080h,0c0h,0e0h,07fh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; a3cb  .?..............
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a3db  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; a3eb  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; a3fb  ................
	defb 0ffh,099h,0ffh,000h,000h,000h,0ffh,066h,0ffh,000h,066h,000h,0ffh,066h,0ffh,000h	; a40b  .......f..f..f..
	defb 066h,000h,0ffh,099h,0ffh,000h,000h,000h,0ffh,099h,0ffh,000h,000h,000h,0ffh,066h	; a41b  f..............f
	defb 0ffh,000h,066h,000h,0ffh,066h,0ffh,000h,066h,000h,0ffh,099h,0ffh,000h,000h,000h	; a42b  ..f..f..f.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a43b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; a44b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; a45b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a46b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f1h	; a47b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ceh,0ffh,000h,00eh,000h,0ffh,0b1h,07fh,000h,031h,000h	; a48b  ..............1.
	defb 0ffh,040h,0bfh,000h,040h,080h,0ffh,050h,0dfh,000h,050h,0c0h,0feh,099h,05fh,000h	; a49b  .@..@..P..P..._.
	defb 099h,040h,0feh,094h,0afh,000h,094h,0a0h,0fdh,008h,02fh,001h,008h,020h,0fdh,000h	; a4ab  .@......../.. ..
	defb 02fh,001h,000h,020h,0fdh,004h,06fh,001h,004h,060h,0fah,003h,0afh,002h,003h,0a0h	; a4bb  /.. ..o..`......
	defb 0fah,000h,05fh,002h,000h,040h,0fah,000h,05fh,002h,000h,040h,0f4h,080h,05fh,004h	; a4cb  .._..@.._..@.._.
	defb 080h,040h,0f7h,020h,0bfh,007h,020h,080h,0f9h,045h,07fh,001h,045h,000h,0feh,0d5h	; a4db  .@. .. ..E..E...
	defb 07fh,000h,0d5h,000h,0ffh,02eh,0ffh,000h,02eh,000h,0ffh,0d1h,0ffh,000h,000h,000h	; a4eb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a4fb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f1h	; a50b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ceh,0ffh,000h,00eh,000h,0ffh,0b1h,07fh,000h,031h,000h	; a51b  ..............1.
	defb 0ffh,040h,0bfh,000h,040h,080h,0ffh,050h,0dfh,000h,050h,0c0h,0feh,099h,05fh,000h	; a52b  .@..@..P..P..._.
	defb 099h,040h,0feh,094h,0afh,000h,094h,0a0h,0feh,088h,02fh,000h,088h,020h,0fdh,000h	; a53b  .@......../.. ..
	defb 02fh,001h,000h,020h,0fdh,004h,06fh,001h,004h,060h,0fah,003h,0afh,002h,003h,0a0h	; a54b  /.. ..o..`......
	defb 0fah,000h,05fh,002h,000h,040h,0f4h,000h,05fh,004h,000h,040h,0f5h,000h,0bfh,005h	; a55b  .._..@.._..@....
	defb 000h,080h,0f6h,008h,0bfh,006h,008h,080h,0f5h,049h,07fh,005h,049h,000h,0f9h,092h	; a56b  .........I..I...
	defb 0ffh,001h,092h,000h,0feh,06dh,0ffh,000h,06ch,000h,0ffh,093h,0ffh,000h,000h,000h	; a57b  .....m..l.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a58b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; a59b  ................
	defb 0ffh,000h,000h,000h,0ffh,039h,0ffh,000h,038h,000h,0feh,0c6h,0ffh,000h,0c6h,000h	; a5ab  .....9..8.......
	defb 0fdh,001h,07fh,001h,001h,000h,0fdh,001h,07fh,001h,001h,000h,0fah,082h,0bfh,002h	; a5bb  ................
	defb 082h,080h,0fah,0c6h,0bfh,002h,0c6h,080h,0fah,0aah,0bfh,002h,0aah,080h,0fah,044h	; a5cb  ...............D
	defb 0bfh,002h,044h,080h,0f4h,000h,05fh,004h,000h,040h,0f4h,000h,05fh,004h,000h,040h	; a5db  ..D..._..@.._..@
	defb 0f4h,044h,05fh,004h,044h,040h,0f4h,038h,05fh,004h,038h,040h,0f4h,000h,02fh,004h	; a5eb  .D_.D@.8_.8@../.
	defb 000h,020h,0e8h,088h,02fh,008h,088h,020h,0ebh,024h,0afh,00bh,024h,0a0h,0edh,024h	; a5fb  . ../.. .$..$..$
	defb 0dfh,00dh,024h,0c0h,0f2h,0dbh,05fh,000h,0dbh,040h,0ffh,024h,0bfh,000h,000h,000h	; a60b  ..$..._..@.$....
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a61b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; a62b  ................
	defb 0ffh,000h,000h,000h,0ffh,039h,0ffh,000h,038h,000h,0feh,0c6h,0ffh,000h,0c6h,000h	; a63b  .....9..8.......
	defb 0fdh,001h,07fh,001h,001h,000h,0fdh,001h,07fh,001h,001h,000h,0fah,082h,0bfh,002h	; a64b  ................
	defb 082h,080h,0fah,0c6h,0bfh,002h,0c6h,080h,0fah,0aah,0bfh,002h,0aah,080h,0fah,044h	; a65b  ...............D
	defb 0bfh,002h,044h,080h,0fah,000h,05fh,002h,000h,040h,0fah,000h,05fh,002h,000h,040h	; a66b  ..D..._..@.._..@
	defb 0f4h,044h,05fh,004h,044h,040h,0f4h,038h,05fh,004h,038h,040h,0f4h,000h,05fh,004h	; a67b  .D_.D@.8_.8@.._.
	defb 000h,040h,0f4h,000h,02fh,004h,000h,020h,0f5h,025h,02fh,005h,025h,020h,0e9h,094h	; a68b  .@../.. .%/.% ..
	defb 0afh,009h,094h,0a0h,0f6h,06bh,06fh,006h,06bh,060h,0f9h,094h,09fh,000h,000h,000h	; a69b  .....ko.k`......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a6ab  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; a6bb  ................
	defb 0ffh,000h,000h,000h,0ffh,039h,0ffh,000h,038h,000h,0feh,0c6h,0ffh,000h,0c6h,000h	; a6cb  .....9..8.......
	defb 0fdh,001h,07fh,001h,001h,000h,0fdh,001h,07fh,001h,001h,000h,0fah,000h,0bfh,002h	; a6db  ................
	defb 000h,080h,0fah,000h,0bfh,002h,000h,080h,0fah,000h,0bfh,002h,000h,080h,0fah,000h	; a6eb  ................
	defb 0bfh,002h,000h,080h,0f4h,000h,05fh,004h,000h,040h,0f4h,000h,05fh,004h,000h,040h	; a6fb  ......_..@.._..@
	defb 0f4h,000h,05fh,004h,000h,040h,0f4h,000h,05fh,004h,000h,040h,0f4h,000h,02fh,004h	; a70b  .._..@.._..@../.
	defb 000h,020h,0e8h,088h,02fh,008h,088h,020h,0ebh,024h,0afh,00bh,024h,0a0h,0edh,024h	; a71b  . ../.. .$..$..$
	defb 0dfh,00dh,024h,0c0h,0f2h,0dbh,05fh,000h,0dbh,040h,0ffh,024h,0bfh,000h,000h,000h	; a72b  ..$..._..@.$....
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a73b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; a74b  ................
	defb 0ffh,000h,000h,000h,0ffh,039h,0ffh,000h,038h,000h,0feh,0c6h,0ffh,000h,0c6h,000h	; a75b  .....9..8.......
	defb 0fdh,001h,07fh,001h,001h,000h,0fdh,001h,07fh,001h,001h,000h,0fah,000h,0bfh,002h	; a76b  ................
	defb 000h,080h,0fah,000h,0bfh,002h,000h,080h,0fah,000h,0bfh,002h,000h,080h,0fah,000h	; a77b  ................
	defb 0bfh,002h,000h,080h,0fah,000h,05fh,002h,000h,040h,0fah,000h,05fh,002h,000h,040h	; a78b  ......_..@.._..@
	defb 0f4h,000h,05fh,004h,000h,040h,0f4h,000h,05fh,004h,000h,040h,0f4h,000h,05fh,004h	; a79b  .._..@.._..@.._.
	defb 000h,040h,0f4h,000h,02fh,004h,000h,020h,0f5h,025h,02fh,005h,025h,020h,0e9h,094h	; a7ab  .@../.. .%/.% ..
	defb 0afh,009h,094h,0a0h,0f6h,06bh,06fh,006h,06bh,060h,0f9h,094h,09fh,000h,000h,000h	; a7bb  .....ko.k`......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a7cb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f1h	; a7db  ................
	defb 0ffh,000h,000h,000h,0ffh,0ceh,0ffh,000h,00eh,000h,0ffh,0b1h,07fh,000h,031h,000h	; a7eb  ..............1.
	defb 0ffh,040h,0bfh,000h,040h,080h,0ffh,040h,09fh,000h,040h,080h,0feh,089h,05fh,000h	; a7fb  .@..@..@..@..._.
	defb 089h,040h,0feh,095h,05fh,000h,095h,040h,0fdh,014h,0afh,001h,014h,0a0h,0fdh,008h	; a80b  .@.._..@........
	defb 02fh,001h,008h,020h,0fdh,000h,02fh,001h,000h,020h,0fah,004h,0afh,002h,004h,0a0h	; a81b  /.. ../.. ......
	defb 0fah,00bh,05fh,002h,00bh,040h,0fah,000h,05fh,002h,000h,040h,0f4h,080h,05fh,004h	; a82b  .._..@.._..@.._.
	defb 080h,040h,0f7h,020h,0bfh,007h,020h,080h,0f9h,045h,07fh,001h,045h,000h,0feh,0d5h	; a83b  .@. .. ..E..E...
	defb 07fh,000h,0d5h,000h,0ffh,02eh,0ffh,000h,02eh,000h,0ffh,0d1h,0ffh,000h,000h,000h	; a84b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a85b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0f1h	; a86b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ceh,0ffh,000h,00eh,000h,0ffh,0b1h,07fh,000h,031h,000h	; a87b  ..............1.
	defb 0ffh,040h,0bfh,000h,040h,080h,0ffh,040h,0bfh,000h,040h,080h,0feh,089h,05fh,000h	; a88b  .@..@..@..@..._.
	defb 089h,040h,0feh,095h,05fh,000h,095h,040h,0feh,094h,0afh,000h,094h,0a0h,0fdh,008h	; a89b  .@.._..@........
	defb 02fh,001h,008h,020h,0fdh,000h,02fh,001h,000h,020h,0fah,003h,02fh,002h,003h,020h	; a8ab  /.. ../.. ../.. 
	defb 0fah,00ch,0dfh,002h,00ch,0c0h,0f4h,000h,05fh,004h,000h,040h,0f5h,000h,0bfh,005h	; a8bb  ........_..@....
	defb 000h,080h,0f6h,008h,0bfh,006h,008h,080h,0f5h,049h,07fh,005h,049h,000h,0f9h,092h	; a8cb  .........I..I...
	defb 0ffh,001h,092h,000h,0feh,06dh,0ffh,000h,06ch,000h,0ffh,093h,0ffh,000h,000h,000h	; a8db  .....m..l.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a8eb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; a8fb  ................
	defb 0ffh,000h,000h,000h,0ffh,039h,0ffh,000h,038h,000h,0feh,0c6h,0ffh,000h,0c6h,000h	; a90b  .....9..8.......
	defb 0fdh,001h,07fh,001h,001h,000h,0fdh,001h,07fh,001h,001h,000h,0fah,000h,0bfh,002h	; a91b  ................
	defb 000h,080h,0fah,044h,0bfh,002h,044h,080h,0fah,0aah,0bfh,002h,0aah,080h,0fah,0aah	; a92b  ...D..D.........
	defb 0bfh,002h,0aah,080h,0f4h,044h,05fh,004h,044h,040h,0f4h,000h,05fh,004h,000h,040h	; a93b  .....D_.D@.._..@
	defb 0f4h,098h,05fh,004h,098h,040h,0f4h,064h,05fh,004h,064h,040h,0f4h,000h,02fh,004h	; a94b  .._..@.d_.d@../.
	defb 000h,020h,0e8h,088h,02fh,008h,088h,020h,0ebh,024h,0afh,00bh,024h,0a0h,0edh,024h	; a95b  . ../.. .$..$..$
	defb 0dfh,00dh,024h,0c0h,0f2h,0dbh,05fh,000h,0dbh,040h,0ffh,024h,0bfh,000h,000h,000h	; a96b  ..$..._..@.$....
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; a97b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; a98b  ................
	defb 0ffh,000h,000h,000h,0ffh,039h,0ffh,000h,038h,000h,0feh,0c6h,0ffh,000h,0c6h,000h	; a99b  .....9..8.......
	defb 0fdh,001h,07fh,001h,001h,000h,0fdh,001h,07fh,001h,001h,000h,0fah,000h,0bfh,002h	; a9ab  ................
	defb 000h,080h,0fah,044h,0bfh,002h,044h,080h,0fah,0aah,0bfh,002h,0aah,080h,0fah,0aah	; a9bb  ...D..D.........
	defb 0bfh,002h,0aah,080h,0fah,044h,05fh,002h,044h,040h,0fah,000h,05fh,002h,000h,040h	; a9cb  .....D_.D@.._..@
	defb 0f4h,064h,05fh,004h,064h,040h,0f4h,098h,05fh,004h,098h,040h,0f4h,000h,05fh,004h	; a9db  .d_.d@.._..@.._.
	defb 000h,040h,0f4h,000h,02fh,004h,000h,020h,0f5h,025h,02fh,005h,025h,020h,0e9h,094h	; a9eb  .@../.. .%/.% ..
	defb 0afh,009h,094h,0a0h,0f6h,06bh,06fh,006h,06bh,060h,0f9h,094h,09fh,000h,000h,000h	; a9fb  .....ko.k`......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; aa0b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; aa1b  ................
	defb 0ffh,000h,000h,000h,0ffh,0c7h,0ffh,000h,000h,000h,0ffh,039h,0ffh,000h,038h,000h	; aa2b  ...........9..8.
	defb 0feh,0f6h,0ffh,000h,0f6h,000h,0fdh,097h,07fh,001h,097h,000h,0fbh,012h,0bfh,003h	; aa3b  ................
	defb 012h,080h,0fbh,0c0h,0bfh,003h,0c0h,080h,0f6h,0d0h,05fh,006h,0d0h,040h,0f6h,016h	; aa4b  .........._..@..
	defb 05fh,006h,016h,040h,0f6h,006h,05fh,006h,006h,040h,0f6h,0c0h,05fh,006h,0c0h,040h	; aa5b  _..@.._..@.._..@
	defb 0fbh,0d0h,0bfh,003h,0d0h,080h,0fbh,016h,0bfh,003h,016h,080h,0fdh,0bfh,07fh,001h	; aa6b  ................
	defb 0bfh,000h,0feh,0c6h,0ffh,000h,0c6h,000h,0ffh,045h,0ffh,000h,044h,000h,0ffh,06dh	; aa7b  .........E..D..m
	defb 0ffh,000h,06ch,000h,0ffh,0bbh,0ffh,000h,038h,000h,0ffh,0c7h,0ffh,000h,000h,000h	; aa8b  ..l.....8.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; aa9b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; aaab  ................
	defb 0ffh,000h,000h,000h,0ffh,0c7h,0ffh,000h,000h,000h,0ffh,0bbh,0ffh,000h,038h,000h	; aabb  ..............8.
	defb 0ffh,06dh,0ffh,000h,06ch,000h,0ffh,045h,0ffh,000h,044h,000h,0feh,0c6h,0ffh,000h	; aacb  .m..l..E..D.....
	defb 0c6h,000h,0fdh,0bfh,07fh,001h,0bfh,000h,0fbh,016h,0bfh,003h,016h,080h,0fbh,0d0h	; aadb  ................
	defb 0bfh,003h,0d0h,080h,0f6h,0c0h,05fh,006h,0c0h,040h,0f6h,006h,05fh,006h,006h,040h	; aaeb  ......_..@.._..@
	defb 0f6h,016h,05fh,006h,016h,040h,0f6h,0d0h,05fh,006h,0d0h,040h,0fbh,0c0h,0bfh,003h	; aafb  .._..@.._..@....
	defb 0c0h,080h,0fbh,012h,0bfh,003h,012h,080h,0fdh,097h,07fh,001h,097h,000h,0feh,0f6h	; ab0b  ................
	defb 0ffh,000h,0f6h,000h,0ffh,039h,0ffh,000h,038h,000h,0ffh,0c7h,0ffh,000h,000h,000h	; ab1b  .....9..8.......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; ab2b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; ab3b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0feh,01fh,0ffh,000h,000h,000h	; ab4b  ................
	defb 0f9h,0e7h,0ffh,001h,0e0h,000h,0f7h,0fbh,0ffh,007h,0f8h,000h,0eeh,01dh,0ffh,00eh	; ab5b  ................
	defb 01ch,000h,0dbh,036h,07fh,01bh,036h,000h,0d3h,033h,0bfh,013h,033h,080h,0b0h,004h	; ab6b  ...6..6..3..3...
	defb 0dfh,030h,004h,0c0h,0bdh,09ch,05fh,03dh,09ch,040h,0a0h,004h,0dfh,020h,004h,0c0h	; ab7b  .0...._=.@... ..
	defb 0d8h,0cfh,0bfh,018h,0cfh,080h,0dch,0ceh,07fh,01ch,0ceh,000h,0e8h,005h,0ffh,008h	; ab8b  ................
	defb 004h,000h,0f6h,01bh,0ffh,006h,018h,000h,0f9h,0e7h,0ffh,001h,0e0h,000h,0feh,01fh	; ab9b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; abab  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; abbb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; abcb  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; abdb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,08fh,0ffh,000h,000h,000h,0ffh,077h,0ffh,000h	; abeb  .............w..
	defb 070h,000h,0feh,08bh,0ffh,000h,088h,000h,0fdh,005h,0ffh,001h,004h,000h,0fah,002h	; abfb  p...............
	defb 0ffh,002h,002h,000h,0fah,002h,0ffh,002h,002h,000h,0fah,002h,0ffh,002h,002h,000h	; ac0b  ................
	defb 0fdh,005h,0ffh,001h,004h,000h,0feh,08bh,0ffh,000h,088h,000h,0ffh,077h,0ffh,000h	; ac1b  .............w..
	defb 070h,000h,0ffh,08fh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; ac2b  p...............
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; ac3b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; ac4b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,007h	; ac5b  ................
	defb 0ffh,000h,000h,000h,0fch,0f9h,0ffh,000h,0f8h,000h,0fbh,006h,0ffh,003h,006h,000h	; ac6b  ................
	defb 0f4h,001h,07fh,004h,001h,000h,0e8h,000h,0bfh,008h,000h,080h,0e8h,000h,0bfh,008h	; ac7b  ................
	defb 000h,080h,0d0h,000h,05fh,010h,000h,040h,0d0h,000h,05fh,010h,000h,040h,0d0h,000h	; ac8b  ...._..@.._..@..
	defb 05fh,010h,000h,040h,0d0h,000h,05fh,010h,000h,040h,0d0h,000h,05fh,010h,000h,040h	; ac9b  _..@.._..@.._..@
	defb 0e8h,000h,0bfh,008h,000h,080h,0e8h,000h,0bfh,008h,000h,080h,0f4h,001h,07fh,004h	; acab  ................
	defb 001h,000h,0fbh,006h,0ffh,003h,006h,000h,0fch,0f9h,0ffh,000h,0f8h,000h,0ffh,007h	; acbb  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; accb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; acdb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,007h,0ffh,000h,000h,000h,0fch,0f9h	; aceb  ................
	defb 0ffh,000h,0f8h,000h,0fbh,006h,0ffh,003h,006h,000h,0f4h,001h,07fh,004h,001h,000h	; acfb  ................
	defb 0e8h,000h,0bfh,008h,000h,080h,0d0h,000h,05fh,010h,000h,040h,0d0h,000h,05fh,010h	; ad0b  ........_..@.._.
	defb 000h,040h,0a0h,000h,02fh,020h,000h,020h,0a0h,000h,02fh,020h,000h,020h,0a0h,000h	; ad1b  .@../ . ../ . ..
	defb 02fh,020h,000h,020h,0a0h,000h,02fh,020h,000h,020h,0a3h,0e0h,02fh,023h,0e0h,020h	; ad2b  / . ../ . ../#. 
	defb 0d4h,010h,05fh,014h,010h,040h,0dbh,0e8h,05fh,018h,008h,040h,0efh,0f4h,0bfh,008h	; ad3b  .._..@.._..@....
	defb 004h,080h,0fbh,0f5h,07fh,000h,005h,000h,0f5h,0e6h,0ffh,004h,006h,000h,0fbh,0d9h	; ad4b  ................
	defb 0ffh,000h,018h,000h,0ffh,0e7h,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; ad5b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; ad6b  ................
	defb 000h,000h,0ffh,007h,0ffh,000h,000h,000h,0fch,0f9h,0ffh,000h,0f8h,000h,0fbh,006h	; ad7b  ................
	defb 0ffh,003h,006h,000h,0f4h,001h,07fh,004h,001h,000h,0e8h,000h,0bfh,008h,000h,080h	; ad8b  ................
	defb 0d0h,000h,05fh,010h,000h,040h,0a3h,0e0h,02fh,023h,0e0h,020h,0ach,018h,02fh,02ch	; ad9b  .._..@../#. ../,
	defb 018h,020h,053h,0e4h,017h,050h,004h,010h,06fh,0fah,017h,060h,002h,010h,06fh,0fah	; adab  . S..P..o..`..o.
	defb 017h,060h,002h,010h,05fh,0fdh,017h,040h,001h,010h,05fh,0fdh,017h,040h,001h,010h	; adbb  .`.._..@.._..@..
	defb 05fh,0fdh,02fh,040h,001h,020h,0afh,0fdh,02fh,020h,001h,020h,0dfh,0fdh,05fh,000h	; adcb  _./@. ../ . .._.
	defb 001h,040h,0ffh,0fah,0bfh,000h,002h,080h,0ffh,0fbh,07fh,000h,003h,000h,0ffh,0f4h	; addb  .@..............
	defb 0ffh,000h,004h,000h,0ffh,0fbh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; adeb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; adfb  ................
	defb 000h,000h,0ffh,007h,0ffh,000h,000h,000h,0fch,0f9h,0ffh,000h,0f8h,000h,0fbh,006h	; ae0b  ................
	defb 0ffh,003h,006h,000h,0f5h,0f1h,07fh,005h,0f1h,000h,0eeh,00ch,0bfh,00eh,00ch,080h	; ae1b  ................
	defb 0d1h,0f2h,05fh,010h,002h,040h,0cfh,0fdh,02fh,000h,001h,020h,0afh,0feh,0afh,020h	; ae2b  .._..@../.. ... 
	defb 000h,0a0h,0afh,0ffh,057h,020h,000h,050h,0dfh,0ffh,057h,000h,000h,050h,0ffh,0ffh	; ae3b  ....W .P..W..P..
	defb 0b7h,000h,000h,030h,0ffh,0ffh,0afh,000h,000h,020h,0ffh,0ffh,0dfh,000h,000h,000h	; ae4b  ...0..... ......
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,05fh,000h,000h,040h,0ffh,0ffh,05fh,000h	; ae5b  ........_..@.._.
	defb 000h,040h,0ffh,0feh,0bfh,000h,000h,080h,0ffh,0ffh,07fh,000h,000h,000h,0ffh,0ffh	; ae6b  .@..............
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; ae7b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; ae8b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; ae9b  ................
	defb 0ffh,000h,000h,000h,0ffh,017h,0ffh,000h,010h,000h,0f8h,0abh,0ffh,000h,0a8h,000h	; aeab  ................
	defb 0f7h,065h,0ffh,007h,064h,000h,0edh,01dh,0ffh,00dh,01ch,000h,0d8h,0beh,0ffh,018h	; aebb  .e..d...........
	defb 0beh,000h,0d0h,061h,07fh,010h,061h,000h,0a8h,008h,0bfh,028h,008h,080h,0b0h,00ch	; aecb  ...a..a....(....
	defb 0bfh,030h,00ch,080h,0a8h,007h,07fh,028h,007h,000h,0b0h,01ch,0ffh,030h,01ch,000h	; aedb  .0.....(.....0..
	defb 0d8h,02fh,07fh,018h,02fh,000h,0d4h,030h,0bfh,014h,010h,080h,0e8h,0c0h,0bfh,008h	; aeeb  ./../..0........
	defb 0a0h,080h,0d4h,003h,07fh,014h,043h,000h,0d2h,00ch,0ffh,012h,00ch,000h,0eeh,033h	; aefb  ......C........3
	defb 0ffh,00eh,030h,000h,0f3h,0cfh,0ffh,003h,0c0h,000h,0fch,03fh,0ffh,000h,000h,000h	; af0b  ..0........?....
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; af1b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; af2b  ................
	defb 0ffh,000h,000h,000h,0ffh,017h,0ffh,000h,010h,000h,0f8h,0abh,0ffh,000h,0a8h,000h	; af3b  ................
	defb 0f7h,065h,0ffh,007h,064h,000h,0edh,01dh,0ffh,00dh,01ch,000h,0d8h,0beh,0ffh,018h	; af4b  .e..d...........
	defb 0beh,000h,0d0h,061h,07fh,010h,061h,000h,0a8h,008h,0bfh,028h,008h,080h,0b0h,00ch	; af5b  ...a..a....(....
	defb 0bfh,030h,00ch,080h,0a8h,007h,07fh,028h,007h,000h,0b0h,01ch,0ffh,030h,01ch,000h	; af6b  .0.....(.....0..
	defb 0d8h,025h,0ffh,018h,024h,000h,0d4h,009h,0ffh,014h,008h,000h,0e8h,03eh,0ffh,008h	; af7b  .%..$........>..
	defb 03eh,000h,0f5h,0c1h,07fh,005h,0c1h,000h,0e8h,000h,0bfh,008h,000h,080h,0e8h,000h	; af8b  >...............
	defb 0bfh,008h,000h,080h,0efh,0ffh,07fh,00fh,0ffh,000h,0f0h,000h,0ffh,000h,000h,000h	; af9b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; afab  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0c7h	; afbb  ................
	defb 0ffh,000h,000h,000h,0ffh,017h,0ffh,000h,010h,000h,0f8h,0abh,0ffh,000h,0a8h,000h	; afcb  ................
	defb 0f7h,065h,0ffh,007h,064h,000h,0edh,01dh,0ffh,00dh,01ch,000h,0d8h,0beh,0ffh,018h	; afdb  .e..d...........
	defb 0beh,000h,0d0h,061h,07fh,010h,061h,000h,0a8h,008h,0bfh,028h,008h,080h,0b0h,00ch	; afeb  ...a..a....(....
	defb 0bfh,030h,00ch,080h,0a8h,007h,07fh,028h,007h,000h,0b8h,01fh,0bfh,038h,01fh,080h	; affb  .0.....(.....8..
	defb 0a4h,024h,05fh,024h,024h,040h,0a1h,008h,05fh,021h,008h,040h,0a3h,0b1h,0bfh,023h	; b00b  .$_$$@.._!.@...#
	defb 0b1h,080h,0d0h,066h,07fh,010h,066h,000h,0d0h,019h,0ffh,010h,018h,000h,0e8h,017h	; b01b  ...f..f.........
	defb 0ffh,008h,010h,000h,0f7h,0efh,0ffh,007h,0e0h,000h,0f8h,01fh,0ffh,000h,000h,000h	; b02b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b03b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b04b  ................
	defb 0ffh,000h,000h,000h,0feh,007h,0ffh,000h,000h,000h,0fdh,06bh,0ffh,001h,068h,000h	; b05b  ...........k..h.
	defb 0fah,095h,0ffh,002h,094h,000h,0f6h,066h,0ffh,006h,066h,000h,0eah,095h,07fh,00ah	; b06b  .......f..f.....
	defb 095h,000h,0e9h,0d9h,07fh,009h,0d9h,000h,0d8h,040h,0bfh,018h,040h,080h,0d0h,091h	; b07b  .........@..@...
	defb 0bfh,010h,091h,080h,0d8h,090h,0bfh,018h,090h,080h,0d0h,091h,0bfh,010h,091h,080h	; b08b  ................
	defb 0e8h,063h,07fh,008h,063h,000h,0ech,0f1h,0bfh,00ch,0f1h,080h,0f7h,00ah,05fh,007h	; b09b  .c..c........._.
	defb 00ah,040h,0e9h,057h,0dfh,009h,057h,0c0h,0d0h,0f8h,03fh,010h,0f8h,000h,0d0h,087h	; b0ab  .@.W..W...?.....
	defb 0ffh,010h,080h,000h,0dfh,0bfh,0ffh,01fh,080h,000h,0e0h,07fh,0ffh,000h,000h,000h	; b0bb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b0cb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b0db  ................
	defb 0ffh,000h,000h,000h,0feh,007h,0ffh,000h,000h,000h,0fdh,06bh,0ffh,001h,068h,000h	; b0eb  ...........k..h.
	defb 0fah,095h,0ffh,002h,094h,000h,0f6h,066h,0ffh,006h,066h,000h,0eah,095h,07fh,00ah	; b0fb  .......f..f.....
	defb 095h,000h,0e9h,0d9h,07fh,009h,0d9h,000h,0d8h,040h,0bfh,018h,040h,080h,0d0h,091h	; b10b  .........@..@...
	defb 0bfh,010h,091h,080h,0d8h,090h,0bfh,018h,090h,080h,0d0h,091h,0bfh,010h,091h,080h	; b11b  ................
	defb 0e8h,063h,07fh,008h,063h,000h,0ech,0f1h,07fh,00ch,0f1h,000h,0edh,00bh,07fh,00dh	; b12b  .c..c...........
	defb 00bh,000h,0d2h,054h,0bfh,012h,054h,080h,0a1h,0f8h,05fh,021h,0f8h,040h,0bfh,00fh	; b13b  ...T..T..._!.@..
	defb 0dfh,03fh,00fh,0c0h,0c0h,0f0h,03fh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b14b  .?....?.........
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b15b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b16b  ................
	defb 0ffh,000h,000h,000h,0feh,007h,0ffh,000h,000h,000h,0fdh,06bh,0ffh,001h,068h,000h	; b17b  ...........k..h.
	defb 0fah,095h,0ffh,002h,094h,000h,0f6h,066h,0ffh,006h,066h,000h,0eah,095h,07fh,00ah	; b18b  .......f..f.....
	defb 095h,000h,0e9h,0d9h,07fh,009h,0d9h,000h,0d8h,040h,0bfh,018h,040h,080h,0d0h,091h	; b19b  .........@..@...
	defb 0bfh,010h,091h,080h,0d8h,090h,0bfh,018h,090h,080h,0d0h,091h,0bfh,010h,091h,080h	; b1ab  ................
	defb 0e8h,063h,07fh,008h,063h,000h,0d8h,0f1h,07fh,018h,0f1h,000h,0a5h,00eh,0ffh,025h	; b1bb  .c..c..........%
	defb 00eh,000h,0beh,059h,07fh,03eh,059h,000h,0c1h,0f0h,0bfh,001h,0f0h,080h,0feh,010h	; b1cb  ...Y.>Y.........
	defb 0bfh,000h,010h,080h,0ffh,0dfh,0bfh,000h,01fh,080h,0ffh,0e0h,07fh,000h,000h,000h	; b1db  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b1eb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b1fb  ................
	defb 0ffh,000h,000h,000h,0feh,007h,0ffh,000h,000h,000h,0fdh,06bh,0ffh,001h,068h,000h	; b20b  ...........k..h.
	defb 0fbh,0ddh,0ffh,003h,0dch,000h,0f6h,0a6h,0ffh,006h,0a6h,000h,0edh,00bh,07fh,00dh	; b21b  ................
	defb 00bh,000h,0e8h,001h,07fh,008h,001h,000h,0d4h,002h,0bfh,014h,002h,080h,0d8h,001h	; b22b  ................
	defb 0bfh,018h,001h,080h,0d4h,002h,0bfh,014h,002h,080h,0d8h,001h,0bfh,018h,001h,080h	; b23b  ................
	defb 0ech,003h,07fh,00ch,003h,000h,0eah,085h,0bfh,00ah,085h,080h,0f7h,052h,05fh,007h	; b24b  .............R_.
	defb 052h,040h,0e9h,0afh,0dfh,009h,0afh,0c0h,0d0h,0f8h,03fh,010h,0f8h,000h,0d0h,0c7h	; b25b  R@........?.....
	defb 0ffh,010h,0c0h,000h,0dfh,0bfh,0ffh,01fh,080h,000h,0e0h,07fh,0ffh,000h,000h,000h	; b26b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b27b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b28b  ................
	defb 0ffh,000h,000h,000h,0feh,007h,0ffh,000h,000h,000h,0fdh,06bh,0ffh,001h,068h,000h	; b29b  ...........k..h.
	defb 0fbh,0ddh,0ffh,003h,0dch,000h,0f6h,0a6h,0ffh,006h,0a6h,000h,0edh,00bh,07fh,00dh	; b2ab  ................
	defb 00bh,000h,0e8h,001h,07fh,008h,001h,000h,0d4h,002h,0bfh,014h,002h,080h,0d8h,001h	; b2bb  ................
	defb 0bfh,018h,001h,080h,0d4h,002h,0bfh,014h,002h,080h,0d8h,001h,0bfh,018h,001h,080h	; b2cb  ................
	defb 0ech,003h,07fh,00ch,003h,000h,0eah,085h,07fh,00ah,085h,000h,0f5h,052h,0ffh,005h	; b2db  .............R..
	defb 052h,000h,0eah,0adh,07fh,00ah,0adh,000h,0d1h,0f8h,0bfh,011h,0f8h,080h,0dfh,09fh	; b2eb  R...............
	defb 0bfh,01fh,09fh,080h,0e0h,060h,07fh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b2fb  .....`..........
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b30b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b31b  ................
	defb 0ffh,000h,000h,000h,0feh,007h,0ffh,000h,000h,000h,0fdh,06bh,0ffh,001h,068h,000h	; b32b  ...........k..h.
	defb 0fbh,0ddh,0ffh,003h,0dch,000h,0f6h,0a6h,0ffh,006h,0a6h,000h,0edh,00bh,07fh,00dh	; b33b  ................
	defb 00bh,000h,0e8h,001h,07fh,008h,001h,000h,0d4h,002h,0bfh,014h,002h,080h,0d8h,001h	; b34b  ................
	defb 0bfh,018h,001h,080h,0d4h,002h,0bfh,014h,002h,080h,0d8h,001h,0bfh,018h,001h,080h	; b35b  ................
	defb 0ech,003h,07fh,00ch,003h,000h,0dah,085h,07fh,01ah,085h,000h,0a5h,056h,0ffh,025h	; b36b  .............V.%
	defb 056h,000h,0beh,0b9h,07fh,03eh,0b9h,000h,0c1h,0f0h,0bfh,001h,0f0h,080h,0feh,030h	; b37b  V....>.........0
	defb 0bfh,000h,030h,080h,0ffh,0dfh,0bfh,000h,01fh,080h,0ffh,0e0h,07fh,000h,000h,000h	; b38b  ..0.............
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b39b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b3ab  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0dfh,0ffh,000h,020h,000h	; b3bb  .............. .
	defb 0f7h,0ffh,0bfh,009h,08ch,040h,0feh,073h,01fh,002h,052h,0e0h,0bfh,077h,0bfh,047h	; b3cb  .....@.s..R..w.G
	defb 076h,040h,019h,0cfh,0ffh,0a9h,0cfh,000h,0bch,041h,0dfh,04ch,041h,020h,0f8h,091h	; b3db  v@.......A.LA ..
	defb 0ffh,018h,091h,080h,0f4h,092h,0efh,014h,092h,090h,0f0h,090h,0ffh,010h,090h,080h	; b3eb  ................
	defb 0f8h,061h,0ffh,078h,061h,080h,090h,000h,0ffh,090h,000h,0e0h,088h,0a1h,01fh,088h	; b3fb  .a.xa...........
	defb 0a1h,010h,0d5h,052h,03fh,0d5h,052h,030h,0f0h,008h,0ffh,070h,008h,0e0h,0fdh,0fbh	; b40b  ...R?.R0...p....
	defb 0ffh,01dh,0fbh,080h,0ffh,0ffh,0ffh,007h,00eh,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b41b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b42b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b43b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b44b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b45b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0f0h,084h	; b46b  ................
	defb 03fh,000h,000h,000h,0e6h,073h,09fh,006h,073h,080h,0cdh,0ceh,05fh,00dh,0ceh,040h	; b47b  ?....s..s..._..@
	defb 09dh,0adh,04fh,01dh,0adh,040h,035h,0d6h,0afh,035h,0d6h,0a0h,06dh,0d6h,0afh,06dh	; b48b  ..O..@5..5..m..m
	defb 0d6h,0a0h,064h,0d6h,0afh,064h,0d6h,0a0h,03dh,0adh,04fh,03dh,0adh,040h,085h,0ceh	; b49b  ..d..d..=.O=.@..
	defb 05fh,005h,0ceh,040h,0f6h,073h,09fh,006h,073h,080h,0f0h,084h,03fh,000h,000h,000h	; b4ab  _..@.s..s...?...
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b4bb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b4cb  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b4db  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b4eb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0c2h,010h	; b4fb  ................
	defb 0ffh,000h,000h,000h,099h,0ceh,07fh,019h,0ceh,000h,027h,039h,07fh,027h,039h,000h	; b50b  ..........'9.'9.
	defb 05ah,0b5h,03fh,05ah,0b5h,000h,05fh,05ah,0bfh,05fh,05ah,080h,047h,05ah,0bfh,047h	; b51b  Z.?Z.._Z._Z.GZ.G
	defb 05ah,080h,05bh,05ah,0bfh,05bh,05ah,080h,05ah,0b5h,03fh,05ah,0b5h,000h,027h,039h	; b52b  Z.[Z.[Z.Z.?Z..'9
	defb 07fh,027h,039h,000h,099h,0ceh,07fh,019h,0ceh,000h,0c2h,010h,0ffh,000h,000h,000h	; b53b  .'9.............
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b54b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b55b  ................
	defb 0ffh,000h,000h,000h,0fch,00fh,0ffh,000h,000h,000h,0f3h,0f3h,0ffh,003h,0f0h,000h	; b56b  ................
	defb 0eeh,01dh,0ffh,00eh,01ch,000h,0d8h,006h,0ffh,018h,006h,000h,0b0h,003h,07fh,030h	; b57b  ...............0
	defb 003h,000h,0aeh,00fh,07fh,02eh,00fh,000h,065h,0b5h,0bfh,065h,0b5h,080h,043h,018h	; b58b  ........e..e..C.
	defb 0bfh,043h,018h,080h,050h,002h,0bfh,050h,002h,080h,05ch,00eh,0bfh,05ch,00eh,080h	; b59b  .C..P..P..\..\..
	defb 04bh,0f4h,0bfh,04bh,0f4h,080h,064h,009h,0bfh,064h,009h,080h,0a3h,031h,07fh,023h	; b5ab  K..K..d..d...1.#
	defb 031h,000h,0b0h,0c3h,07fh,030h,0c3h,000h,0d8h,006h,0ffh,018h,006h,000h,0eeh,01dh	; b5bb  1....0..........
	defb 0ffh,00eh,01ch,000h,0f3h,0f3h,0ffh,003h,0f0h,000h,0fch,00fh,0ffh,000h,000h,000h	; b5cb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b5db  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b5eb  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b5fb  ................
	defb 0feh,01fh,0ffh,000h,000h,000h,0f9h,0e7h,0ffh,001h,0e0h,000h,0f6h,01bh,0ffh,006h	; b60b  ................
	defb 018h,000h,0e8h,005h,0ffh,008h,004h,000h,0d3h,01ah,0ffh,013h,01ah,000h,0d4h,0a6h	; b61b  ................
	defb 0ffh,014h,0a6h,000h,0a7h,0bdh,07fh,027h,0bdh,000h,0a3h,019h,07fh,023h,019h,000h	; b62b  .......'.....#..
	defb 0a0h,001h,07fh,020h,001h,000h,0a1h,0e1h,07fh,021h,0e1h,000h,0d2h,012h,0ffh,012h	; b63b  ... .....!......
	defb 012h,000h,0d0h,002h,0ffh,010h,002h,000h,0e8h,005h,0ffh,008h,004h,000h,0f6h,01bh	; b64b  ................
	defb 0ffh,006h,018h,000h,0f9h,0e7h,0ffh,001h,0e0h,000h,0feh,01fh,0ffh,000h,000h,000h	; b65b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b66b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b67b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b68b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0feh,01fh,0ffh,000h	; b69b  ................
	defb 000h,000h,0f9h,0e7h,0ffh,001h,0e0h,000h,0f6h,01bh,0ffh,006h,018h,000h,0e8h,055h	; b6ab  ...............U
	defb 0ffh,008h,054h,000h,0e8h,0adh,0ffh,008h,0ach,000h,0d0h,042h,0ffh,010h,042h,000h	; b6bb  ..T........B..B.
	defb 0d0h,002h,0ffh,010h,002h,000h,0d0h,01eh,0ffh,010h,01eh,000h,0d0h,062h,0ffh,010h	; b6cb  .............b..
	defb 062h,000h,0e8h,085h,0ffh,008h,084h,000h,0e8h,005h,0ffh,008h,004h,000h,0f6h,01bh	; b6db  b...............
	defb 0ffh,006h,018h,000h,0f9h,0e7h,0ffh,001h,0e0h,000h,0feh,01fh,0ffh,000h,000h,000h	; b6eb  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b6fb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b70b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b71b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b72b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0feh,01fh,0ffh,000h,000h,000h,0f9h,0e7h	; b73b  ................
	defb 0ffh,001h,0e0h,000h,0f7h,05bh,0ffh,007h,058h,000h,0f6h,00bh,0ffh,006h,008h,000h	; b74b  .....[..X.......
	defb 0ech,005h,0ffh,00ch,004h,000h,0eah,005h,0ffh,00ah,004h,000h,0ech,005h,0ffh,00ch	; b75b  ................
	defb 004h,000h,0eeh,005h,0ffh,00eh,004h,000h,0f5h,00bh,0ffh,005h,008h,000h,0f7h,05bh	; b76b  ...............[
	defb 0ffh,007h,058h,000h,0f9h,0e7h,0ffh,001h,0e0h,000h,0feh,01fh,0ffh,000h,000h,000h	; b77b  ..X.............
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b78b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b79b  ................
	defb 0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h	; b7ab  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b7bb  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh	; b7cb  ................
	defb 0ffh,000h,000h,000h,0feh,01fh,0ffh,000h,000h,000h,0fdh,0efh,0ffh,001h,0e0h,000h	; b7db  ................
	defb 0fbh,017h,0ffh,003h,010h,000h,0f4h,04bh,0ffh,004h,048h,000h,0f4h,0cbh,0ffh,004h	; b7eb  .......K..H.....
	defb 0c8h,000h,0f7h,00bh,0ffh,007h,008h,000h,0f4h,08bh,0ffh,004h,088h,000h,0fah,017h	; b7fb  ................
	defb 0ffh,002h,010h,000h,0fdh,0efh,0ffh,001h,0e0h,000h,0feh,01fh,0ffh,000h,000h,000h	; b80b  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h	; b81b  ................
	defb 000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0fdh,0ffh,000h,000h,000h,0efh,002h	; b82b  ................
	defb 0dfh,000h,002h,000h,0d4h,0f9h,0afh,010h,0f8h,020h,0abh,006h,077h,02bh,006h,070h	; b83b  ......... ..w+.p
	defb 0d4h,001h,02fh,014h,001h,020h,0e4h,001h,05fh,004h,001h,000h,0e9h,08ch,09fh,009h	; b84b  ../.. .._.......
	defb 08ch,080h,0cah,05eh,0afh,00ah,05eh,0a0h,0aah,0d6h,09fh,02ah,0d6h,080h,0cbh,0d2h	; b85b  ...^..^....*....
	defb 05fh,00bh,0d2h,040h,0d1h,08ch,05fh,011h,08ch,040h,0d0h,000h,05fh,010h,000h,040h	; b86b  _..@.._..@.._..@
	defb 0d1h,098h,05fh,011h,098h,040h,0d2h,064h,05fh,012h,064h,040h,0d0h,000h,02fh,010h	; b87b  .._..@.d_.d@../.
	defb 000h,020h,0a0h,000h,02fh,020h,000h,020h,0a6h,049h,02fh,026h,049h,020h,0aah,06bh	; b88b  . ../ . .I/&I .k
	defb 0afh,02ah,06bh,0a0h,0b5h,094h,06fh,031h,094h,060h,0ceh,06bh,09fh,000h,000h,000h	; b89b  .*k...o1.`.k....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b90b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b91b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b92b  ................

; ----------------------------------------------------------------------
; DATOS suelto_B93B: 5 bytes que nadie usa
;   0xb93b..0xb940  (5 bytes)
DATA_suelto_B93B:
	defb 000h,0ffh,0ffh,0ffh,0ffh	; b93b

; ----------------------------------------------------------------------
; DATOS losetas: De 16 por 16 puntos, noventa y una
;   0xb940..0xc4a0  (2912 bytes)
DATA_losetas:
	defb 080h,001h,040h,002h,0e0h,004h,070h,008h,0f8h,010h,07fh,0e0h,0fdh,060h,07ch,0a0h	; b940  ..@...p......`|.
	defb 0fdh,060h,07ch,020h,0fbh,0e0h,077h,0f0h,0efh,0f8h,05fh,0fch,0bfh,0feh,055h,055h	; b950  .`| ..w..._...UU
	defb 080h,001h,040h,002h,0e0h,004h,070h,008h,0f8h,010h,07fh,0e0h,0fdh,060h,07ch,0a0h	; b960  ..@...p......`|.
	defb 0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h	; b970  .`|..`|..`|..`|.
	defb 0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h	; b980  .`|..`|..`|..`|.
	defb 0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h	; b990  .`|..`|..`|..`|.
	defb 0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h,0fdh,060h,07ch,0a0h	; b9a0  .`|..`|..`|..`|.
	defb 0fdh,060h,07ch,020h,0fbh,0e0h,077h,0f0h,0efh,0f8h,05fh,0fch,0bfh,0feh,055h,055h	; b9b0  .`| ..w..._...UU
	defb 080h,000h,040h,000h,0e0h,000h,070h,000h,0f8h,000h,07fh,0ffh,0fdh,055h,07ch,0aah	; b9c0  ..@...p......U|.
	defb 0fdh,055h,07ch,000h,0fbh,0ffh,077h,0ffh,0efh,0ffh,05fh,0ffh,0bfh,0ffh,055h,055h	; b9d0  .U|...w..._...UU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,055h,055h,0aah,0aah	; b9e0  ............UU..
	defb 055h,055h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,055h	; b9f0  UU............UU
	defb 000h,001h,000h,002h,000h,004h,000h,008h,000h,010h,0ffh,0e0h,055h,060h,0aah,0a0h	; ba00  ............U`..
	defb 055h,060h,000h,020h,0ffh,0e0h,0ffh,0f0h,0ffh,0f8h,0ffh,0fch,0ffh,0feh,055h,055h	; ba10  U`. ..........UU
	defb 0fdh,061h,07ch,0a2h,0fdh,064h,07ch,0a8h,0fdh,070h,07ch,0bfh,0fdh,055h,07ch,0aah	; ba20  .a|..d|..p|..U|.
	defb 0fdh,055h,07ch,000h,0fbh,0ffh,077h,0ffh,0efh,0ffh,05fh,0ffh,0bfh,0ffh,055h,055h	; ba30  .U|...w..._...UU
	defb 0fdh,060h,07ch,0a0h,03dh,060h,01ch,0a0h,00dh,060h,0feh,0a0h,055h,060h,0aah,0a0h	; ba40  .`|.=`...`..U`..
	defb 055h,060h,000h,020h,0ffh,0e0h,0ffh,0f0h,0ffh,0f8h,0ffh,0fch,0ffh,0feh,055h,055h	; ba50  U`. ..........UU
	defb 080h,000h,040h,000h,0e0h,000h,070h,000h,0f8h,000h,07fh,0ffh,0fdh,055h,07ch,0aah	; ba60  ..@...p......U|.
	defb 0fdh,055h,07ch,080h,0fdh,07fh,07ch,0bfh,0fdh,06fh,07ch,0a7h,0fdh,063h,07ch,0a1h	; ba70  .U|...|..o|..c|.
	defb 000h,001h,000h,002h,000h,004h,000h,008h,000h,010h,0ffh,0e0h,055h,060h,0aah,0a0h	; ba80  ............U`..
	defb 055h,060h,000h,0a0h,0fdh,060h,0f4h,0a0h,0edh,060h,0dch,0a0h,0bdh,060h,07ch,0a0h	; ba90  U`...`...`...`|.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,055h,055h,0aah,0aah	; baa0  ............UU..
	defb 055h,055h,000h,080h,0fdh,07fh,0f4h,0bfh,0edh,06fh,0dch,0a7h,0bdh,063h,07ch,0a1h	; bab0  UU.......o...c|.
	defb 07dh,061h,03ch,0a2h,01dh,064h,00ch,0a8h,005h,070h,0fch,0bfh,055h,055h,0aah,0aah	; bac0  }a<..d...p..UU..
	defb 055h,055h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,055h	; bad0  UU............UU
	defb 0fdh,061h,07ch,0a2h,0fdh,064h,07ch,0a8h,0fdh,070h,07ch,0bfh,0fdh,055h,07ch,0aah	; bae0  .a|..d|..p|..U|.
	defb 0fdh,055h,07ch,080h,0fdh,07fh,07ch,0bfh,0fdh,06fh,07ch,0a7h,0fdh,063h,07ch,0a1h	; baf0  .U|...|..o|..c|.
	defb 0fdh,060h,07ch,0a0h,03dh,060h,01ch,0a0h,00dh,060h,0fch,0a0h,055h,060h,0aah,0a0h	; bb00  .`|.=`...`..U`..
	defb 055h,060h,000h,0a0h,0fdh,060h,0f4h,0a0h,0edh,060h,0dch,0a0h,0bdh,060h,07ch,0a0h	; bb10  U`...`...`...`|.
	defb 0fdh,061h,07ch,0a2h,03dh,064h,01ch,0a8h,00dh,070h,0fch,0bfh,055h,055h,0aah,0aah	; bb20  .a|.=d...p..UU..
	defb 055h,055h,000h,080h,0fdh,07fh,0f4h,0bfh,0edh,06fh,0dch,0a7h,0bdh,063h,07ch,0a1h	; bb30  UU.......o...c|.
	defb 083h,0c0h,0dfh,0f4h,0bdh,04ah,0fah,004h,0f4h,002h,0f8h,002h,0f4h,001h,0e8h,001h	; bb40  .....J..........
	defb 0f4h,001h,0f8h,001h,0f4h,002h,0fah,08ah,0bdh,056h,0dfh,0ach,0afh,0fah,0ffh,0ffh	; bb50  .........V......
	defb 083h,0c0h,0dfh,0f4h,0bdh,04ah,0fah,004h,0f4h,002h,0fah,002h,0f4h,001h,0fah,001h	; bb60  .....J..........
	defb 0f4h,001h,0fah,001h,0fdh,001h,0fah,001h,0fdh,001h,0fah,001h,0f4h,001h,0fah,001h	; bb70  ................
	defb 0f4h,001h,0fah,001h,0f4h,001h,0fah,001h,0fdh,001h,0fah,001h,0f4h,001h,0fah,001h	; bb80  ................
	defb 0fch,001h,0fah,001h,0fdh,001h,0fah,001h,0f4h,001h,0fah,001h,0f5h,001h,0fah,001h	; bb90  ................
	defb 0f4h,001h,0fah,001h,0f4h,001h,0fah,001h,0fdh,001h,0fah,001h,0f4h,001h,0fah,001h	; bba0  ................
	defb 0fch,003h,0fah,003h,0fdh,046h,0feh,0aeh,0bfh,0feh,0dfh,0fch,0afh,0fah,0ffh,0ffh	; bbb0  .....F..........
	defb 083h,0ffh,0deh,000h,0b8h,000h,0f0h,000h,0f0h,000h,0e8h,000h,0f0h,000h,0e8h,000h	; bbc0  ................
	defb 0f4h,040h,0fah,0aah,0f5h,055h,0ffh,0aeh,0bfh,0ffh,0dfh,0ffh,0afh,0ffh,0ffh,0ffh	; bbd0  .@...U..........
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbe0  ................
	defb 044h,010h,0aah,0aah,055h,055h,0bah,0aeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf0  D...UU..........
	defb 0ffh,0c0h,000h,034h,000h,00ah,000h,004h,000h,006h,000h,002h,000h,003h,000h,003h	; bc00  ...4............
	defb 040h,007h,0a8h,00fh,055h,056h,0bah,0beh,0ffh,0feh,0ffh,0fch,0ffh,0fah,0ffh,0ffh	; bc10  @...UV..........
	defb 0f4h,000h,0fah,000h,0f4h,000h,0fah,000h,0fdh,000h,0fah,000h,0f5h,000h,0fah,000h	; bc20  ................
	defb 0fdh,000h,0fah,082h,0fdh,055h,0feh,0aah,0bfh,0dfh,0dfh,0ffh,0afh,0ffh,0ffh,0ffh	; bc30  .....U..........
	defb 0f4h,001h,008h,001h,000h,001h,000h,001h,000h,001h,000h,003h,000h,001h,000h,003h	; bc40  ................
	defb 040h,007h,0aah,02bh,055h,056h,0bah,0beh,0ffh,0feh,0ffh,0fch,0ffh,0fah,0ffh,0ffh	; bc50  @..+UV..........
	defb 003h,0ffh,02fh,0e0h,05fh,000h,03eh,000h,07ch,000h,07ah,000h,0fch,000h,0f8h,000h	; bc60  ../._.>.|.z.....
	defb 0f4h,000h,0f8h,001h,0f4h,002h,0fah,001h,0f4h,001h,0f8h,001h,0fch,001h,0fah,001h	; bc70  ................
	defb 0ffh,0c0h,000h,034h,000h,00ah,000h,004h,000h,002h,000h,002h,000h,001h,000h,001h	; bc80  ...4............
	defb 040h,001h,0a8h,001h,054h,001h,0aah,001h,0f4h,001h,0fah,001h,0fdh,001h,0fah,001h	; bc90  @...T...........
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bca0  ................
	defb 000h,000h,080h,000h,050h,001h,0a8h,002h,074h,001h,0fah,001h,0f4h,001h,0fah,001h	; bcb0  ....P...t.......
	defb 0f4h,001h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcc0  ................
	defb 044h,010h,0aah,0aah,055h,055h,0bah,0aeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd0  D...UU..........
	defb 0f4h,000h,0fah,000h,0f4h,000h,0fah,000h,0fdh,000h,0fah,000h,0f4h,000h,0fah,000h	; bce0  ................
	defb 0fch,000h,0fah,000h,0fdh,001h,0fah,002h,0f4h,001h,0fah,003h,0f5h,003h,0fah,003h	; bcf0  ................
	defb 0f4h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h,000h,001h	; bd00  ................
	defb 000h,001h,000h,001h,040h,001h,0a8h,001h,0d4h,001h,0fah,001h,0f4h,001h,0fah,001h	; bd10  ....@...........
	defb 0f4h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd20  ................
	defb 000h,000h,000h,000h,040h,001h,0a8h,002h,0d4h,001h,0fah,001h,0f4h,001h,0fah,001h	; bd30  ....@...........
	defb 080h,001h,0c0h,002h,0ffh,0fch,0e0h,004h,0eah,0a5h,0f5h,056h,0ffh,0fch,0e0h,084h	; bd40  ...........V....
	defb 0eah,0a5h,0f4h,0d6h,0ffh,0fch,0e0h,004h,0eah,0ach,0ffh,0fch,0bfh,0feh,0ffh,0ffh	; bd50  ................
	defb 080h,000h,0c0h,001h,0e0h,002h,0ffh,0fch,0e1h,004h,0f5h,054h,0e9h,0a4h,0f5h,055h	; bd60  ...........T...U
	defb 0e9h,0a6h,0ffh,0fch,0e0h,004h,0f5h,054h,0eah,0a4h,0f5h,055h,0eah,0a6h,0ffh,0fch	; bd70  .......T...U....
	defb 0e0h,004h,0eah,0a4h,0f5h,055h,0eah,0a6h,0ffh,0fch,0e1h,004h,0e9h,0a4h,0f5h,054h	; bd80  .....U.........T
	defb 0e9h,0a5h,0f5h,056h,0ffh,0fch,0e0h,004h,0eah,0a4h,0f5h,055h,0eah,0a6h,0ffh,0fch	; bd90  ...V.......U....
	defb 0e0h,004h,0eah,0a4h,0f5h,055h,0eah,0a6h,0f5h,054h,0ffh,0fch,0e9h,0a4h,0f5h,054h	; bda0  .....U...T.....T
	defb 0e9h,0a5h,0f5h,056h,0e9h,0ach,0f5h,054h,0ffh,0fch,0dfh,0fch,0bfh,0feh,07fh,0ffh	; bdb0  ...V...T........
	defb 084h,000h,0c2h,000h,0ffh,0ffh,0e1h,000h,0e9h,0aah,0f5h,055h,0e9h,0aah,0ffh,0ffh	; bdc0  ...........U....
	defb 0e0h,008h,0f5h,04dh,0eah,0aah,0f5h,04dh,0eah,0aah,0dfh,0ffh,0bfh,0ffh,0ffh,0ffh	; bdd0  ...M...M........
	defb 004h,000h,002h,000h,0ffh,0ffh,0c0h,000h,0aah,0aah,0d5h,054h,0aah,0aah,0ffh,0ffh	; bde0  ...........T....
	defb 000h,080h,054h,0d5h,0aah,0aah,054h,0d5h,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf0  ..T...T.........
	defb 004h,001h,002h,002h,0ffh,0fch,080h,004h,0aah,0a4h,0d5h,054h,0aah,0a4h,0ffh,0fch	; be00  ...........T....
	defb 000h,084h,054h,0d4h,0aah,0a4h,054h,0d4h,0aah,0a4h,0ffh,0fch,0ffh,0feh,0ffh,0ffh	; be10  ..T...T.........
	defb 0e0h,005h,0eah,0a6h,0f5h,057h,0eah,0a0h,0f5h,054h,0eah,0aah,0f5h,054h,0ffh,0ffh	; be20  .....W...T...T..
	defb 0e0h,080h,0f4h,0d5h,0eah,0aah,0f4h,0d5h,0eah,0aah,0dfh,0ffh,0bfh,0ffh,0ffh,0ffh	; be30  ................
	defb 0e0h,004h,075h,054h,0eah,0a4h,095h,054h,0aah,0a4h,0d5h,055h,0aah,0a6h,0ffh,0fch	; be40  ..uT...T...U....
	defb 001h,004h,055h,0ach,0a9h,054h,055h,0ach,0a9h,054h,0ffh,0fch,0ffh,0feh,0ffh,0ffh	; be50  ..U..TU..T......
	defb 080h,000h,0c0h,000h,0ffh,0ffh,0e0h,000h,0f5h,054h,0eah,0aah,0f5h,054h,0ffh,0ffh	; be60  .........T...T..
	defb 0e0h,001h,0f5h,055h,0eah,0a9h,0f5h,055h,0eah,0a9h,0f5h,057h,0eah,0a7h,0ffh,0f5h	; be70  ...U...U...W....
	defb 000h,001h,000h,002h,0ffh,0fch,080h,004h,0aah,0a4h,0d5h,055h,0aah,0a6h,0ffh,0fch	; be80  ...........U....
	defb 020h,004h,02ah,0a4h,0b5h,054h,02ah,0a4h,0b5h,054h,0eah,0a4h,0f5h,054h,0ffh,0fch	; be90   .*..T*..T...T..
	defb 004h,000h,002h,000h,0ffh,0ffh,0c0h,000h,0aah,0aah,0d5h,054h,0aah,0aah,0ffh,0ffh	; bea0  ...........T....
	defb 000h,004h,055h,055h,0aah,0a4h,055h,054h,0aah,0a4h,0f5h,057h,0eah,0a7h,0ffh,0fdh	; beb0  ..UU..UT...W....
	defb 0e0h,004h,06ah,0a4h,0f5h,057h,0aah,0a0h,0d5h,054h,0aah,0aah,0d5h,054h,0ffh,0ffh	; bec0  ..j..W...T...T..
	defb 000h,040h,055h,055h,0aah,06ah,055h,055h,0aah,06ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed0  .@UU.jUU.j......
	defb 080h,000h,0d5h,054h,0aah,0aah,0d7h,0d4h,0ach,06ah,0d9h,0b4h,0ach,0aah,0dch,034h	; bee0  ...T.....j.....4
	defb 0aeh,06ah,0d7h,0d4h,0aah,0aah,0d7h,0d4h,0afh,0eah,0d7h,0d4h,0aah,0aah,0ffh,0ffh	; bef0  .j..............
	defb 02ah,0a9h,095h,053h,0cah,0a6h,067h,0cdh,0b4h,05ah,059h,0b5h,0a8h,0aah,058h,035h	; bf00  *..S..g..ZY...X5
	defb 0ach,06ah,057h,0d5h,0a6h,0cah,04fh,0e5h,09fh,0f2h,037h,0d9h,06ah,0ach,0d5h,056h	; bf10  .jW...O...7.j..V
	defb 0aah,0aah,095h,095h,0aah,0aah,097h,0d4h,0cch,049h,069h,0a3h,0b8h,0a6h,058h,02dh	; bf20  .........Ii...X-
	defb 0ach,04ah,057h,0d9h,0aeh,0eah,04fh,0e9h,09fh,0fch,037h,0f6h,06bh,06bh,0d5h,0d5h	; bf30  .JW...O...7.kk..
	defb 080h,000h,0b6h,054h,0cbh,0fah,0a5h,0f4h,04bh,0fah,087h,0fch,008h,0fah,093h,07ch	; bf40  ...T....K......|
	defb 011h,07ah,0d0h,074h,088h,0fah,0c7h,0f4h,082h,0fah,0d1h,0d4h,0aah,0aah,0ffh,0ffh	; bf50  .z.t............
	defb 02ah,0a9h,095h,053h,0cbh,0a6h,06fh,0fdh,0b5h,0fah,05bh,0f5h,084h,07ah,049h,0bdh	; bf60  *..S..o...[..zI.
	defb 0a8h,0beh,048h,035h,0a4h,07ah,073h,0a5h,090h,072h,031h,059h,06ah,02ch,0d5h,056h	; bf70  ..H5.zs..r1Yj,.V
	defb 0aah,0aah,095h,095h,0aah,02ah,094h,0d4h,0c2h,0f9h,071h,07bh,0a3h,0f6h,042h,03dh	; bf80  .....*....q{..B=
	defb 084h,0dah,054h,05fh,0a4h,01eh,052h,039h,099h,0fch,030h,0b6h,06bh,07bh,0d5h,0d5h	; bf90  ..T_..R9..0.k{..
	defb 0ffh,0ffh,080h,001h,0a0h,005h,09ch,001h,0b2h,011h,0bah,039h,0beh,07dh,09ch,0ffh	; bfa0  ...........9.}..
	defb 080h,039h,09ch,039h,0beh,039h,09ch,001h,080h,001h,0a0h,005h,080h,001h,0ffh,0ffh	; bfb0  .9.9.9..........
	defb 0ffh,0ffh,080h,001h,0a0h,005h,09ch,001h,0b2h,039h,0bah,039h,0beh,039h,09ch,0ffh	; bfc0  .........9.9.9..
	defb 080h,07dh,09ch,039h,0beh,011h,09ch,001h,080h,001h,0a0h,005h,080h,001h,0ffh,0ffh	; bfd0  .}.9............
	defb 0ffh,0ffh,080h,001h,0a0h,005h,09ch,001h,0b2h,021h,0bah,061h,0beh,0fdh,09dh,0fdh	; bfe0  .........!.a....
	defb 080h,0fdh,09ch,061h,0beh,021h,09ch,001h,080h,001h,0a0h,005h,080h,001h,0ffh,0ffh	; bff0  ...a.!..........
	defb 0ffh,0ffh,080h,001h,0a0h,005h,09ch,001h,0b2h,011h,0bah,019h,0beh,0fdh,09ch,0ffh	; c000  ................
	defb 080h,0fdh,09ch,019h,0beh,011h,09ch,001h,080h,001h,0a0h,005h,080h,001h,0ffh,0ffh	; c010  ................
	defb 0d5h,07fh,07fh,0ffh,0ffh,0ffh,040h,063h,0d5h,063h,07fh,0e3h,0ffh,0ebh,040h,05dh	; c020  ......@c.c....@]
	defb 0d5h,05dh,07fh,0ebh,0ffh,0ebh,040h,077h,0d5h,077h,07fh,0ffh,0ffh,0ffh,040h,07fh	; c030  .]....@w.w....@.
	defb 090h,000h,0fdh,05ch,0aah,0bah,0edh,0dch,0cbh,076h,0cdh,055h,047h,077h,005h,022h	; c040  ...\.....v.UGw."
	defb 002h,000h,0e0h,011h,0b1h,039h,0d3h,0a9h,0bbh,0bbh,0dah,0eah,0adh,05ah,0ffh,0feh	; c050  .....9.......Z..
	defb 090h,000h,0fdh,05ch,0aah,0bah,0edh,0dch,0cbh,076h,0cdh,055h,047h,077h,005h,022h	; c060  ...\.....v.UGw."
	defb 002h,000h,0e0h,011h,0b1h,039h,0d3h,0a9h,0bbh,0bbh,0dah,0eah,0adh,05ah,0ffh,0feh	; c070  .....9.......Z..
	defb 0ffh,0ffh,001h,001h,0ffh,0ffh,099h,099h,0cch,0cch,0ffh,0ffh,0ffh,0ffh,007h,007h	; c080  ................
	defb 007h,007h,0ffh,0ffh,0ffh,0ffh,0cch,0cch,099h,099h,0ffh,0ffh,080h,040h,0ffh,0ffh	; c090  .............@..
	defb 080h,001h,07fh,0feh,0fch,00eh,074h,00eh,0e8h,002h,071h,086h,0c9h,08eh,050h,03eh	; c0a0  ......t...q...P>
	defb 0e9h,0feh,054h,0feh,0e8h,07ah,074h,006h,0fah,00eh,07dh,03eh,0ffh,0feh,055h,055h	; c0b0  ..T..zt...}>..UU
	defb 080h,001h,07fh,0feh,0fch,01eh,070h,00eh,0ebh,002h,071h,082h,0c9h,08ah,050h,02eh	; c0c0  ......p...q...P.
	defb 0e9h,0feh,054h,0fah,0e8h,052h,074h,006h,0fah,00eh,07dh,03eh,0ffh,0feh,055h,055h	; c0d0  ..T..Rt...}>..UU
	defb 080h,001h,07fh,0feh,0f1h,0ceh,060h,086h,0e9h,096h,06ch,036h,0c3h,0c2h,048h,032h	; c0e0  ......`...l6..H2
	defb 0d6h,0cah,056h,0cah,0e0h,006h,063h,086h,0ech,06eh,07bh,03eh,0ffh,0feh,055h,055h	; c0f0  ..V...c..n{>..UU
	defb 080h,001h,07fh,0feh,0f8h,03eh,070h,01eh,0e6h,0ceh,066h,0ceh,0ffh,0feh,055h,056h	; c100  .....>p...f...UV
	defb 0cah,0aeh,045h,05eh,0c2h,0beh,040h,01eh,0c0h,00eh,060h,006h,0ffh,0feh,055h,055h	; c110  ..E^..@...`...UU
	defb 080h,000h,0d5h,054h,0aah,0aah,0d5h,054h,0aah,0aah,0d5h,054h,0aah,0aah,0d5h,054h	; c120  ...T...T...T...T
	defb 0aah,0aah,0d5h,054h,0aah,0aah,0d5h,054h,0aah,0aah,0d5h,054h,0aah,0aah,0ffh,0ffh	; c130  ...T...T...T....
	defb 02ah,0a9h,095h,053h,0cah,0a6h,065h,04dh,0b2h,09ah,059h,035h,0ach,06ah,054h,055h	; c140  *..S..eM..Y5.jTU
	defb 0a9h,02ah,053h,095h,0a6h,0cah,04dh,065h,09ah,0b2h,035h,059h,06ah,0ach,0d5h,056h	; c150  .*S...Me..5Yj..V
	defb 0aah,0aah,095h,095h,0aah,0aah,094h,094h,0c9h,0c9h,063h,063h,0b6h,0b6h,05dh,05dh	; c160  ..........cc..]]
	defb 0aah,0aah,059h,059h,0aah,0aah,049h,049h,09ch,09ch,036h,036h,06bh,06bh,0d5h,0d5h	; c170  ..YY..II..66kk..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c180  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c190  ................
	defb 084h,07ch,0d4h,0beh,0ach,07ch,0d4h,0beh,0adh,07ch,0d4h,0bfh,0adh,07ch,0d4h,0bch	; c1a0  .|...|...|...|..
	defb 0ach,07ch,0d4h,0bch,0ach,07ch,0d4h,0bch,0ach,0fch,0d5h,05ch,0aeh,0ach,0fdh,05ch	; c1b0  .|...|.....\...\
	defb 080h,048h,080h,0ach,080h,04ah,080h,02ch,080h,04ah,080h,02ch,000h,04ah,000h,0ach	; c1c0  .H...J.,.J.,.J..
	defb 000h,04ah,000h,0ach,000h,04ah,000h,0ach,000h,04ah,000h,02ch,000h,04ah,000h,0afh	; c1d0  .J...J...J.,.J..
	defb 03eh,020h,07dh,034h,03eh,02ah,07dh,034h,03eh,0aah,0fdh,034h,03eh,0aah,03dh,034h	; c1e0  > }4>*}4>..4>.=4
	defb 03eh,02ah,03dh,034h,03eh,02ah,03dh,034h,03fh,02ah,03ah,0b4h,035h,06ah,03ah,0bfh	; c1f0  >*=4>*=4?*:.5j:.
	defb 0ffh,0ffh,080h,000h,0aah,0aah,0d5h,054h,0aah,0aah,0ffh,0ffh,000h,080h,054h,0d5h	; c200  .......T......T.
	defb 0aah,0aah,054h,0d5h,0ffh,0ffh,080h,000h,0aah,0aah,0d5h,054h,0aah,0aah,0ffh,0ffh	; c210  ..T........T....
	defb 000h,000h,000h,000h,0ffh,0ffh,0c0h,000h,0aah,0aah,0d5h,054h,0aah,0aah,0ffh,0ffh	; c220  ...........T....
	defb 000h,080h,054h,0d5h,0aah,0aah,054h,0d5h,0afh,0ffh,0f8h,000h,0f2h,000h,0f5h,001h	; c230  ..T...T.........
	defb 000h,000h,000h,000h,0ffh,0ffh,0c6h,040h,0aeh,02ah,0ddh,034h,0aeh,02ah,0fch,03fh	; c240  .......@.*.4.*.?
	defb 01eh,020h,05dh,035h,0beh,0aah,07dh,035h,0feh,0aah,03dh,03fh,03eh,0bfh,0fdh,03fh	; c250  . ]5..}5..=?>..?
	defb 092h,001h,0d5h,001h,0b2h,001h,0d4h,001h,0b2h,001h,0d4h,001h,0b2h,000h,0d5h,000h	; c260  ................
	defb 0b2h,000h,0d5h,000h,0b2h,000h,0d5h,000h,0b2h,000h,0d4h,000h,0b2h,000h,0f5h,000h	; c270  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0c2h,060h,0ach,07ah,0d4h,0b4h,0ach,07ah,0fch,03fh	; c280  .......`.z...z.?
	defb 004h,078h,054h,0bdh,0adh,07ah,054h,0bdh,0adh,07fh,0fch,0bch,0fdh,07ch,0fch,0bfh	; c290  .xT..zT......|..
	defb 000h,000h,000h,000h,0ffh,0ffh,0c0h,000h,0aah,0aah,0d5h,054h,0aah,0aah,0ffh,0ffh	; c2a0  ...........T....
	defb 001h,000h,055h,055h,0a9h,0aah,055h,055h,0ffh,0fah,000h,01fh,000h,04fh,080h,0afh	; c2b0  ..UU..UU.....O..
	defb 000h,000h,000h,000h,0ffh,0ffh,0c0h,000h,0aah,0aah,0dfh,054h,0abh,0aah,0f4h,0ffh	; c2c0  ...........T....
	defb 068h,060h,074h,015h,0e8h,00ah,074h,005h,0e8h,003h,0f4h,018h,0e8h,015h,0f4h,013h	; c2d0  h`t...t.........
	defb 000h,000h,000h,000h,0ffh,0ffh,0c0h,000h,0aah,0aah,0d5h,07ch,0aah,0e2h,0ffh,0d2h	; c2e0  ...........|....
	defb 001h,0a1h,057h,051h,0aeh,0a1h,05dh,051h,0bah,0a1h,0fdh,051h,0cah,0a1h,0adh,051h	; c2f0  ..WQ..]Q...Q...Q
	defb 0e8h,015h,0f4h,011h,0e8h,015h,0f4h,00dh,0e8h,003h,0f4h,001h,0e8h,001h,0f4h,001h	; c300  ................
	defb 0e8h,001h,0f4h,001h,0e8h,001h,0f4h,001h,0e8h,001h,0f4h,001h,0d8h,001h,0ach,001h	; c310  ................
	defb 08ah,0a1h,0adh,051h,08ah,0a1h,0b5h,051h,0eah,0a1h,0d5h,051h,0aah,0a1h,0d5h,051h	; c320  ...Q...Q...Q...Q
	defb 0aah,0a1h,0d5h,051h,0aah,0a1h,0d5h,051h,0aah,0a1h,0d5h,05dh,0aah,0b7h,0d5h,06bh	; c330  ...Q...Q...]...k
	defb 080h,000h,0d5h,054h,06ah,0aah,055h,054h,06ah,0abh,03dh,055h,027h,0eeh,064h,030h	; c340  ...Tj.UTj.=U'.d0
	defb 07fh,0edh,07dh,057h,0eah,0aah,0d5h,054h,0eah,0aah,0d5h,054h,0aah,0aah,0ffh,0feh	; c350  ..}W...T...T....
	defb 080h,001h,0d5h,053h,0aah,0aah,0d5h,056h,0aah,0aeh,0f5h,07ch,0dbh,0e4h,08eh,026h	; c360  ...S...V...|...&
	defb 01bh,0eeh,0f5h,07eh,0aah,0afh,0d5h,057h,0aah,0abh,0d5h,057h,0aah,0a9h,0ffh,0ffh	; c370  ...~...W...W....
	defb 0ffh,0ffh,081h,001h,0bfh,0ffh,0b7h,099h,0bfh,0cch,0bfh,0ffh,0b7h,0ffh,0bfh,007h	; c380  ................
	defb 0bfh,007h,0b7h,0ffh,0bfh,0ffh,0bfh,0cch,0b7h,099h,0bfh,0ffh,080h,040h,0ffh,0ffh	; c390  .............@..
	defb 0ffh,0ffh,000h,081h,0ffh,0fdh,099h,0edh,0cch,0fdh,0ffh,0fdh,0ffh,0edh,0e0h,0fdh	; c3a0  ................
	defb 0e0h,0fdh,0ffh,0edh,0ffh,0fdh,0cch,0fdh,099h,0edh,0ffh,0fdh,002h,001h,0ffh,0ffh	; c3b0  ................
	defb 0ffh,0ffh,080h,000h,0eah,0aah,0d5h,055h,0f2h,0aah,0d5h,057h,0eah,0beh,0d5h,070h	; c3c0  .......U...W...p
	defb 0eah,0e1h,0d5h,0c1h,0ebh,081h,0d7h,081h,0ebh,080h,0d7h,000h,0efh,000h,0d7h,000h	; c3d0  ................
	defb 0ffh,0ffh,000h,001h,0aah,0a9h,055h,055h,0aah,0b1h,0fdh,055h,00eh,0a9h,0c3h,055h	; c3e0  ......UU...U...U
	defb 021h,0a9h,020h,0d5h,061h,0a9h,063h,055h,0c6h,0a9h,00dh,055h,01ah,0a9h,035h,055h	; c3f0  !. .a.cU...U..5U
	defb 0efh,000h,0d7h,000h,0efh,080h,0d7h,080h,0ebh,080h,0d7h,0c0h,0ebh,0e0h,0d5h,0f0h	; c400  ................
	defb 0eah,0feh,0d5h,07fh,0eah,0bfh,0d5h,057h,0f2h,0aah,0d5h,055h,0ffh,0ffh,0ffh,0ffh	; c410  .......W...U....
	defb 06ah,0a9h,035h,055h,01ah,0a9h,00dh,055h,006h,0a9h,003h,055h,001h,0a9h,001h,055h	; c420  j.5U...U...U...U
	defb 007h,0a9h,0ffh,055h,0feh,0a9h,0f5h,055h,0aah,0b1h,055h,055h,0ffh,0fdh,0ffh,0ffh	; c430  ...U...U..UU....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c440  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c450  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0feh,03fh	; c460  ...............?
	defb 0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c470  ................
	defb 0ffh,0ffh,0ffh,07fh,0ffh,07fh,0ffh,0ffh,0fbh,06fh,0fdh,05fh,0feh,03fh,0a4h,009h	; c480  .........o._.?..
	defb 0feh,03fh,0fdh,05fh,0ffh,07fh,0fbh,0f7h,0ffh,07fh,0ffh,07fh,0ffh,0ffh,0ffh,07fh	; c490  .?._............

; ======================================================================
; CODIGO 0xc4a0..0xc8de  (1086 bytes)
; ======================================================================


toca_en_una_voz_libre:		; La que se pida, o la primera que este callada
	push af			;c4a0   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;c4a1   ; guarda DE mientras llama a multiplica
	and 07fh		;c4a2   ; A: solo los bits de 0x7F
	ld de,0002eh		;c4a4
	call multiplica		;c4a7   ; HL = A por DE
	ld de,0c9c9h		;c4aa   ; las fichas de las voces
	add hl,de			;c4ad   ; HL + las fichas de las voces
	push hl			;c4ae   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;c4af   ; lee el byte que toca
	inc hl			;c4b0   ; HL al byte siguiente, que es el que toca
	or (hl)			;c4b1   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_2		;c4b2   ; si: adelante, a 0xC4C6
	ld d,003h		;c4b4
	ld hl,0c9c9h		;c4b6   ; las fichas de las voces
	ld bc,0002eh		;c4b9   ; 46: para sumarlo
toca_en_una_voz_libre_1:
	inc hl			;c4bc   ; HL al byte siguiente de las fichas de las voces
	ld a,(hl)			;c4bd   ; lee las fichas de las voces
	dec hl			;c4be   ; HL, al byte de antes de las fichas de las voces
	or (hl)			;c4bf   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_3		;c4c0   ; si: adelante, a 0xC4C9
	add hl,bc			;c4c2   ; las fichas de las voces + 46: para sumarlo
	dec d			;c4c3
	jr nz,toca_en_una_voz_libre_1		;c4c4   ; no: atras, a 0xC4BC
toca_en_una_voz_libre_2:
	pop hl			;c4c6   ; HL otra vez, como en 0xC4AE
	jr prepara_la_voz_1		;c4c7   ; adelante, a 0xC4D8: 46 vueltas
toca_en_una_voz_libre_3:
	pop de			;c4c9   ; DE otra vez, como en 0xC4A1
	jr prepara_la_voz_1		;c4ca   ; adelante, a 0xC4D8: 46 vueltas
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;c4cc   ; guarda A y banderas mientras llama a multiplica
	push de			;c4cd   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;c4ce
	call multiplica		;c4d1   ; HL = A por DE
	ld de,0c9c9h		;c4d4   ; las fichas de las voces
	add hl,de			;c4d7   ; HL + las fichas de las voces
prepara_la_voz_1:
	push hl			;c4d8   ; guarda HL: el bucle lo gasta
	xor a			;c4d9   ; A a cero, y sin acarreo
	ld b,02eh		;c4da   ; 46 vueltas
prepara_la_voz_2:
	ld (hl),a			;c4dc   ; lo guarda donde apunta HL
	inc hl			;c4dd   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_2		;c4de   ; repite desde 0xC4DC, 46 vueltas
	pop hl			;c4e0   ; HL otra vez, como en 0xC4D8
	pop de			;c4e1   ; DE otra vez, como en 0xC4CD
	ld (hl),e			;c4e2
	inc hl			;c4e3   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;c4e4
	inc hl			;c4e5   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;c4e6
	inc hl			;c4e7   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;c4e8
	pop af			;c4e9   ; A y banderas otra vez, como en 0xC4CC
	ret			;c4ea   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;c4eb   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;c4ec
	xor a			;c4ee   ; A a cero, y sin acarreo
	ld ix,0c9c9h		;c4ef   ; las fichas de las voces
	ld de,0c9beh		;c4f3   ; la copia de los registros del PSG
	ld hl,0c9c6h		;c4f6   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;c4f9   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;c4fa   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;c4fb   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;c4fc   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (0c9bch),a		;c4fd   ; guarda que voz es
	ld a,(ix+004h)		;c500   ; lo que queda de la nota
	or (ix+005h)		;c503   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;c506   ; no: un cuadro menos de esta nota
	xor a			;c509   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;c50a   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;c50d   ; por donde va la partitura
	ld b,(ix+003h)		;c510   ; por donde va, byte alto
	ld a,b			;c513   ; BC es cero? (por donde va, byte alto)
	or c			;c514   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;c515   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;c518
	cp 080h		;c519   ; 0x80?
	jp c,es_una_nota		;c51b   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;c51e   ; A - 0x80
	ld hl,0c99eh		;c520   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;c523   ; HL, la palabra A de la tabla HL
	jp (hl)			;c526   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;c527   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;c528   ; HL, donde se guarda
	pop af			;c52b   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;c52c
	ld hl,0c8deh		;c52d   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;c530   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;c533   ; guarda el periodo
	ld (ix+00bh),h		;c536   ; guarda el periodo, byte alto
	inc bc			;c539   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;c53a   ; si hay tono o ruido
	call mezcla_del_canal		;c53d   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;c540   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;c543   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;c547   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;c54a   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;c54e   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;c552   ; guarda por donde va la partitura
	ld (ix+003h),b		;c555   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;c558   ; la duracion de las notas
	ld h,(ix+007h)		;c55b   ; la duracion, byte alto
	ld (ix+004h),l		;c55e   ; guarda lo que queda de la nota
	ld (ix+005h),h		;c561   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;c564   ; lo que queda de la nota
	ld h,(ix+005h)		;c567   ; lo que queda, byte alto
	dec hl			;c56a   ; HL, al byte de antes
	ld (ix+004h),l		;c56b   ; guarda lo que queda de la nota
	ld (ix+005h),h		;c56e   ; guarda lo que queda, byte alto
	push ix		;c571   ; IX pasa a IY
	pop iy		;c573   ; y ya esta en IY
	ld d,002h		;c575
	ld c,000h		;c577
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;c579   ; espera del volumen
	or a			;c57c   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;c57d   ; si: adelante, a 0xC586: escalones de volumen que quedan
	dec a			;c57f   ; espera del volumen - 1
	ld (iy+00ch),a		;c580   ; guarda espera del volumen
	inc c			;c583
	jr paso_de_volumen_3		;c584   ; adelante, a 0xC5A7: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;c586   ; escalones de volumen que quedan
	or a			;c589   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;c58a   ; si: adelante, a 0xC5A2
	dec a			;c58c   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;c58d   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;c590   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;c593   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;c596   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;c599   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;c59c   ; guarda espera del volumen
	inc c			;c59f
	jr paso_de_volumen_3		;c5a0   ; adelante, a 0xC5A7: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;c5a2   ; IY al byte siguiente
	dec d			;c5a4
	jr nz,paso_de_volumen		;c5a5   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;c5a7
	or a			;c5a8   ; A es cero?
	jr nz,paso_de_volumen_4		;c5a9   ; no: adelante, a 0xC5B2: espera del tono
	bit 0,(ix+02dh)		;c5ab   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;c5af   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;c5b2   ; IX pasa a IY
	pop iy		;c5b4   ; y ya esta en IY
	ld d,003h		;c5b6
	ld c,000h		;c5b8
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;c5ba   ; espera del tono
	or a			;c5bd   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;c5be   ; si: adelante, a 0xC5C7: escalones de tono que quedan
	dec a			;c5c0   ; espera del tono - 1
	ld (iy+010h),a		;c5c1   ; guarda espera del tono
	inc c			;c5c4
	jr paso_de_tono_5		;c5c5   ; adelante, a 0xC612: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;c5c7   ; escalones de tono que quedan
	or a			;c5ca   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;c5cb   ; si: adelante, a 0xC60D
	dec a			;c5cd   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;c5ce   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;c5d1   ; lo que suma cada escalon de tono
	or a			;c5d4   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;c5d5   ; si el escalon es positivo, lo suma tal cual
	ld a,(iy+01dh)		;c5d8   ; lo que suma cada escalon de tono
	cpl			;c5db
	inc a			;c5dc   ; lo que suma cada escalon de tono + 1
	ld e,a			;c5dd   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;c5de   ; lo que suma la envolvente al periodo
	sub e			;c5e1   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;c5e2   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;c5e5   ; lo que suma al periodo, byte alto
	sbc a,000h		;c5e8   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;c5ea   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;c5ec   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;c5ef   ; adelante, a 0xC604: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;c5f1   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;c5f4   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;c5f7   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;c5fa   ; lo que suma al periodo, byte alto
	adc a,000h		;c5fd   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;c5ff   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;c601   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;c604   ; cuadros por escalon de tono
	ld (iy+010h),a		;c607   ; guarda espera del tono
	inc c			;c60a
	jr paso_de_tono_5		;c60b   ; adelante, a 0xC612: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;c60d   ; IY al byte siguiente
	dec d			;c60f
	jr nz,paso_de_tono		;c610   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;c612
	or a			;c613   ; A es cero?
	jr nz,saca_la_voz		;c614   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;c616   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;c61a   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;c61d   ; BC otra vez: el volumen
	pop de			;c61e   ; DE otra vez: el volumen
	pop hl			;c61f   ; HL otra vez: el volumen
	ld a,(ix+009h)		;c620   ; el volumen
	add a,(ix+02ah)		;c623   ; lo que suma la envolvente al volumen
	and 00fh		;c626   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;c628   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;c629   ; el periodo
	add a,(ix+02bh)		;c62c   ; lo que suma la envolvente al periodo
	ld (de),a			;c62f   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;c630   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;c631   ; el periodo, byte alto
	adc a,(ix+02ch)		;c634   ; lo que suma al periodo, byte alto
	ld (de),a			;c637   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;c638   ; DE al byte siguiente, para la proxima
	push de			;c639   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;c63a   ; 46: para sumarlo
	add ix,de		;c63d   ; IX, 46 mas: a lo que sigue
	pop de			;c63f   ; DE otra vez, como en 0xC639
	pop af			;c640   ; A y banderas otra vez, como en 0xC4F9
	inc a			;c641
	inc hl			;c642   ; HL al byte siguiente, para la proxima
	dec b			;c643
	jp nz,una_voz		;c644   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,0ca53h		;c647   ; las cuentas del ruido
	ld d,002h		;c64b
	ld c,000h		;c64d
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;c64f   ; espera del ruido
	or a			;c652   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;c653   ; si: adelante, a 0xC65C: escalones del ruido que quedan
	dec a			;c655   ; espera del ruido - 1
	ld (iy+000h),a		;c656   ; guarda espera del ruido
	inc c			;c659
	jr envolvente_del_ruido_3		;c65a   ; adelante, a 0xC67D: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;c65c   ; escalones del ruido que quedan
	or a			;c65f   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;c660   ; si: adelante, a 0xC678
	dec a			;c662   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;c663   ; guarda escalones del ruido que quedan
	ld a,(0ca5fh)		;c666   ; lo que suma su envolvente
	add a,(iy+006h)		;c669   ; lo que suma cada escalon de ruido
	ld (0ca5fh),a		;c66c   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;c66f   ; cuadros por escalon de ruido
	ld (iy+000h),a		;c672   ; guarda espera del ruido
	inc c			;c675
	jr envolvente_del_ruido_3		;c676   ; adelante, a 0xC67D: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;c678   ; IY al byte siguiente
	dec d			;c67a
	jr nz,envolvente_del_ruido		;c67b   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;c67d
	or a			;c67e   ; A es cero?
	jr nz,envolvente_del_ruido_4		;c67f   ; no: adelante, a 0xC689: el ruido de base
	ld a,(0ca5dh)		;c681   ; que envolventes se repiten
	bit 2,a		;c684   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;c686   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0ca5eh)		;c689   ; el ruido de base
	ld e,a			;c68c   ; el ruido de base, a E
	ld a,(0ca5fh)		;c68d   ; lo que suma su envolvente
	add a,e			;c690   ; lo que suma su envolvente + el ruido de base
	ld (0c9c4h),a		;c691   ; guarda el periodo del ruido
	call manda_al_psg		;c694   ; los once primeros registros, de la copia al PSG
	pop af			;c697   ; A y banderas otra vez, como en 0xC4EB
	ret			;c698   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;c699   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;c69b
arranca_el_volumen_1:
	ld a,(ix+020h)		;c69d   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;c6a0   ; guarda espera del volumen
	ld a,(ix+016h)		;c6a3   ; cuantos escalones de volumen
	ld (ix+00eh),a		;c6a6   ; guarda escalones de volumen que quedan
	inc ix		;c6a9   ; IX al byte siguiente
	dec d			;c6ab
	jr nz,arranca_el_volumen_1		;c6ac   ; no: atras, a 0xC69D: cuadros por escalon de volumen
	pop ix		;c6ae   ; IX otra vez, como en 0xC699
	ret			;c6b0   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;c6b1
	push ix		;c6b3   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;c6b5   ; cuadros por escalon de tono
	ld (ix+010h),a		;c6b8   ; guarda espera del tono
	ld a,(ix+018h)		;c6bb   ; cuantos escalones de tono
	ld (ix+013h),a		;c6be   ; guarda escalones de tono que quedan
	inc ix		;c6c1   ; IX al byte siguiente
	dec d			;c6c3
	jr nz,arranca_el_tono_1		;c6c4   ; no: atras, a 0xC6B5: cuadros por escalon de tono
	pop ix		;c6c6   ; IX otra vez, como en 0xC6B3
	ret			;c6c8   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;c6c9
	push iy		;c6cb   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,0ca53h		;c6cd   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;c6d1   ; cuadros por escalon de ruido
	ld (iy+000h),a		;c6d4   ; guarda espera del ruido
	ld a,(iy+004h)		;c6d7   ; cuantos escalones de ruido
	ld (iy+002h),a		;c6da   ; guarda escalones del ruido que quedan
	inc iy		;c6dd   ; IY al byte siguiente
	dec d			;c6df
	jr nz,arranca_el_ruido_1		;c6e0   ; no: atras, a 0xC6D1: cuadros por escalon de ruido
	pop iy		;c6e2   ; IY otra vez, como en 0xC6CB
	ret			;c6e4   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;c6e5   ; BC, uno mas
	ld a,(bc)			;c6e6
	ld (ix+009h),a		;c6e7   ; guarda el volumen
	inc bc			;c6ea   ; BC, uno mas
	jp lee_la_partitura		;c6eb   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;c6ee   ; BC, uno mas
	ld a,(bc)			;c6ef
	ld de,(0c9bdh)		;c6f0   ; el tempo
	ld d,000h		;c6f4
	call multiplica		;c6f6   ; HL = A por DE
	ld (ix+006h),l		;c6f9   ; guarda la duracion de las notas
	ld (ix+007h),h		;c6fc   ; guarda la duracion, byte alto
	inc bc			;c6ff   ; BC, uno mas
	jp lee_la_partitura		;c700   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;c703   ; BC, uno mas
	ld a,(bc)			;c704
	and 009h		;c705   ; A: solo los bits de 9
	ld (ix+008h),a		;c707   ; guarda si hay tono o ruido
	inc bc			;c70a   ; BC, uno mas
	jp lee_la_partitura		;c70b   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;c70e   ; IX pasa a HL
	pop hl			;c710   ; y ya esta en HL
	xor a			;c711   ; A a cero, y sin acarreo
	ld b,02eh		;c712   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;c714   ; lo guarda donde apunta HL
	inc hl			;c715   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;c716   ; repite desde 0xC714, 46 vueltas: que voz es
	ld a,(0c9bch)		;c718   ; que voz es
	ld hl,0ca60h		;c71b   ; que voz lleva el ruido
	xor (hl)			;c71e   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;c71f   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,0ca53h		;c722   ; las cuentas del ruido
	ld de,0ca54h		;c725
	ld bc,0000ah		;c728   ; 10 bytes
	ld (hl),a			;c72b   ; lo guarda en las cuentas del ruido
	ldir		;c72c   ; copia las cuentas del ruido
	inc de			;c72e   ; DE al byte siguiente, que es el que toca
	ld (de),a			;c72f   ; lo guarda donde apunta DE
	jp saca_la_voz		;c730   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;c733   ; BC, uno mas
	ld a,(bc)			;c734
	push bc			;c735   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;c736
	call multiplica		;c739   ; HL = A por DE
	ld bc,00bb8h		;c73c
	push hl			;c73f   ; HL pasa a DE
	pop de			;c740   ; y ya esta en DE
	call divide		;c741   ; BC entre DE
	ld a,c			;c744
	ld (0c9bdh),a		;c745   ; guarda el tempo
	pop bc			;c748   ; BC otra vez, como en 0xC735
	inc bc			;c749   ; BC, uno mas
	jp lee_la_partitura		;c74a   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;c74d   ; BC, uno mas
	ld a,(bc)			;c74e
	push af			;c74f   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;c750   ; A: solo los bits de 0x1F
	ld (0ca5eh),a		;c752   ; guarda el ruido de base
	call arranca_el_ruido		;c755   ; carga las dos partes de la envolvente del ruido
	pop af			;c758   ; A y banderas otra vez: salta
	inc bc			;c759   ; BC, uno mas
	or a			;c75a   ; sin acarreo
	jp m,lee_la_partitura		;c75b   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;c75e   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;c761   ; BC, uno mas
	jp deja_la_partitura		;c762   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;c765   ; el principio de la partitura
	ld b,(ix+001h)		;c768   ; el principio, byte alto
	ld (ix+002h),c		;c76b   ; guarda por donde va la partitura
	ld (ix+003h),b		;c76e   ; guarda por donde va, byte alto
	jp lee_la_partitura		;c771   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;c774   ; BC, uno mas
	ld a,(bc)			;c775
	inc bc			;c776   ; BC, uno mas
	ld de,00000h		;c777
orden_ligadura_1:
	push af			;c77a   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;c77b
	push de			;c77c   ; guarda DE mientras llama a multiplica
	ld de,(0c9bdh)		;c77d   ; el tempo
	ld d,000h		;c781
	call multiplica		;c783   ; HL = A por DE
	pop de			;c786   ; DE otra vez, como en 0xC77C
	add hl,de			;c787   ; HL + DE
	ex de,hl			;c788   ; HL pasa a DE, y al reves
	inc bc			;c789   ; BC, uno mas
	pop af			;c78a   ; A y banderas otra vez: la duracion de las notas
	dec a			;c78b
	jr nz,orden_ligadura_1		;c78c   ; no: atras, a 0xC77A: el tempo
	ld (ix+006h),l		;c78e   ; guarda la duracion de las notas
	ld (ix+007h),h		;c791   ; guarda la duracion, byte alto
	jp lee_la_partitura		;c794   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;c797   ; BC, uno mas
	ld a,(bc)			;c798
	ld e,a			;c799
	or (ix+02dh)		;c79a   ; que envolventes dan vueltas
	ld (ix+02dh),a		;c79d   ; guarda que envolventes dan vueltas
	ld a,(0ca5dh)		;c7a0   ; que envolventes se repiten
	or e			;c7a3   ; que envolventes se repiten, junto con E
	ld (0ca5dh),a		;c7a4   ; guarda que envolventes se repiten
	inc bc			;c7a7   ; BC, uno mas
	jp lee_la_partitura		;c7a8   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;c7ab   ; BC, uno mas
	res 0,(ix+02dh)		;c7ac   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;c7b0   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;c7b4
	ld de,0000fh		;c7b5
	call multiplica		;c7b8   ; HL = A por DE
	ld de,0ca6ah		;c7bb   ; los de la musica
	add hl,de			;c7be   ; HL + los de la musica
	push ix		;c7bf   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;c7c1
orden_instrumento_1:
	ld a,(hl)			;c7c3   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;c7c4   ; guarda cuantos escalones de volumen
	inc hl			;c7c7   ; HL al byte siguiente, para la proxima
	inc ix		;c7c8   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;c7ca
	jp nz,orden_instrumento_1		;c7cb   ; no: atras, a 0xC7C3: cuantos escalones de volumen
	pop ix		;c7ce   ; IX otra vez: espera del volumen, a cero
	inc bc			;c7d0   ; BC, uno mas
	ld (ix+00ch),000h		;c7d1   ; espera del volumen, a cero
	ld (ix+00dh),000h		;c7d5   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;c7d9   ; espera del tono, a cero
	ld (ix+011h),000h		;c7dd   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;c7e1   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;c7e5   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;c7e9   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;c7ed   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;c7f1   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;c7f4   ; BC, uno mas
	ld a,(0ca5dh)		;c7f5   ; que envolventes se repiten
	res 2,a		;c7f8   ; quita el bit 2 de que envolventes se repiten
	ld (0ca5dh),a		;c7fa   ; guarda que envolventes se repiten
	ld a,(bc)			;c7fd
	ld de,00006h		;c7fe
	call multiplica		;c801   ; HL = A por DE
	ld de,0cb5ah		;c804   ; los del ruido
	add hl,de			;c807   ; HL + los del ruido
	ld iy,0ca53h		;c808   ; las cuentas del ruido
	ld (iy+000h),000h		;c80c   ; espera del ruido, a cero
	ld (iy+001h),000h		;c810   ; espera del ruido, parte 2, a cero
	ld d,006h		;c814
orden_instrumento_de_ruido_1:
	ld a,(hl)			;c816   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;c817   ; guarda cuantos escalones de ruido
	inc hl			;c81a   ; HL al byte siguiente, para la proxima
	inc iy		;c81b   ; IY al byte siguiente
	dec d			;c81d
	jr nz,orden_instrumento_de_ruido_1		;c81e   ; no: atras, a 0xC816: cuantos escalones de ruido
	xor a			;c820   ; A a cero, para lo que suma su envolvente
	ld (0ca5fh),a		;c821   ; guarda lo que suma su envolvente
	inc bc			;c824   ; BC, uno mas
	ld a,(0c9bch)		;c825   ; que voz es
	ld (0ca60h),a		;c828   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;c82b   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;c82e   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;c82f
	ld e,a			;c830
	ld d,009h		;c831
	ld a,(0c9bch)		;c833   ; que voz es
mezcla_del_canal_1:
	dec a			;c836   ; que voz es - 1
	jp m,mezcla_del_canal_2		;c837   ; ya esta en el bit de esta voz
	scf			;c83a   ; acarreo: mezcla_del_canal dice que no
	rl e		;c83b   ; E: a la izquierda, con el acarreo
	sla d		;c83d   ; D: x 2
	jr mezcla_del_canal_1		;c83f   ; atras, a 0xC836: ya esta en el bit de esta voz
mezcla_del_canal_2:
	ld a,(0c9c5h)		;c841   ; la mezcla de los canales
	or d			;c844   ; la mezcla de los canales, junto con D
	and e			;c845   ; la mezcla de los canales, solo lo comun con E
	ld (0c9c5h),a		;c846   ; guarda la mezcla de los canales
	pop de			;c849   ; DE otra vez, como en 0xC82E
	ret			;c84a   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(0c9bch)		;c84b   ; que voz es
	inc bc			;c84e   ; BC, uno mas
	add a,a			;c84f   ; x 2: que voz es
	ld l,a			;c850   ; dos bytes por voz
	ld h,000h		;c851
	ld a,(bc)			;c853
	inc bc			;c854   ; BC, uno mas
	ld de,0ca61h		;c855   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;c858   ; HL + por donde seguir tras cada frase
	ld (hl),c			;c859   ; guarda C en por donde seguir tras cada frase
	inc hl			;c85a   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;c85b   ; guarda B en por donde seguir tras cada frase
	ld hl,0cb72h		;c85c   ; donde empieza cada una
	call elemento_de_la_tabla		;c85f   ; HL, la palabra A de la tabla HL
	ld b,h			;c862
	ld c,l			;c863
	jp lee_la_partitura		;c864   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(0c9bch)		;c867   ; que voz es
	add a,a			;c86a   ; x 2: que voz es
	ld l,a			;c86b   ; dos bytes por voz
	ld h,000h		;c86c
	ld de,0ca61h		;c86e   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;c871   ; HL + por donde seguir tras cada frase
	ld c,(hl)			;c872   ; C, byte bajo de la direccion leida
	inc hl			;c873   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;c874   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;c875   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;c878   ; BC, uno mas
	call transporte_de_la_voz		;c879   ; HL, donde se guarda
	ld a,(bc)			;c87c
	inc bc			;c87d   ; BC, uno mas
	ld (hl),a			;c87e   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;c87f   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(0c9bch)		;c882   ; que voz es
	ld l,a			;c885   ; que voz es, a L
	ld h,000h		;c886
	ld de,0ca67h		;c888   ; 13721 menos, al sumarlo
	add hl,de			;c88b   ; HL + 13721 menos, al sumarlo
	ret			;c88c   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;c88d
	and a			;c890   ; mira si A es cero
	ret z			;c891   ; sale de multiplica si es cero
	push bc			;c892   ; guarda BC: el bucle lo gasta
	ld b,008h		;c893   ; 8 vueltas
multiplica_1:
	srl a		;c895   ; A: entre 2
	jr nc,multiplica_2		;c897   ; no: adelante, a 0xC89A
	add hl,de			;c899   ; HL + DE
multiplica_2:
	sla e		;c89a   ; E: x 2
	rl d		;c89c   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;c89e   ; repite desde 0xC895, 8 vueltas
	pop bc			;c8a0   ; BC otra vez, como en 0xC892
	ret			;c8a1   ; fin de multiplica
divide:		; BC entre DE
	push af			;c8a2   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;c8a3
	ld a,b			;c8a6
	ld b,010h		;c8a7   ; 16 vueltas
divide_1:
	rl c		;c8a9   ; C: a la izquierda, con el acarreo
	rla			;c8ab   ; A: a la izquierda, con el acarreo
	adc hl,hl		;c8ac   ; HL + HL
	sbc hl,de		;c8ae   ; HL - DE
	jr nc,divide_2		;c8b0   ; no: adelante, a 0xC8B3
	add hl,de			;c8b2   ; HL + DE
divide_2:
	ccf			;c8b3   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;c8b4   ; repite desde 0xC8A9, 16 vueltas
	rl c		;c8b6   ; C: a la izquierda, con el acarreo
	rla			;c8b8   ; A: a la izquierda, con el acarreo
	ld b,a			;c8b9
	pop af			;c8ba   ; A y banderas otra vez, como en 0xC8A2
	ret			;c8bb   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;c8bc   ; guarda A y banderas: hace falta para otra cosa (dos bytes por elemento)
	add a,a			;c8bd   ; dos bytes por elemento
	add a,l			;c8be
	ld l,a			;c8bf
	jr nc,elemento_de_la_tabla_1		;c8c0   ; no: adelante, a 0xC8C3
	inc h			;c8c2
elemento_de_la_tabla_1:
	ld a,(hl)			;c8c3   ; lee el byte que toca
	inc hl			;c8c4   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;c8c5
	ld l,a			;c8c6
	pop af			;c8c7   ; A y banderas otra vez, como en 0xC8BC
	ret			;c8c8   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,0c9beh		;c8c9   ; la copia de los registros del PSG
	ld a,000h		;c8cc
	ld d,00bh		;c8ce
manda_al_psg_1:
	push af			;c8d0   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;c8d1   ; C, de la copia de los registros del PSG
	out (0a0h),a		;c8d2   ; elige el registro del PSG
	ld a,c			;c8d4   ; la copia de los registros del PSG, a A
	out (0a1h),a		;c8d5   ; su valor
	pop af			;c8d7   ; A y banderas otra vez, como en 0xC8D0
	inc a			;c8d8
	inc hl			;c8d9   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;c8da
	jr nz,manda_al_psg_1		;c8db   ; no: atras, a 0xC8D0: elige el registro del PSG
	ret			;c8dd   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0xc8de..0xc99e  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; c8de  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; c8ee  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; c8fe  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; c90e  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; c91e  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; c92e  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; c93e  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; c94e  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; c95e  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; c96e  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; c97e  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; c98e  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0xc99e..0xc9bc  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 0e5h,0c6h,003h,0c7h,065h,0c7h,0eeh,0c6h,061h,0c7h,033h,0c7h,074h,0c7h,0abh,0c7h	; c99e  ....e...a.3.t...
	defb 04dh,0c7h,0f4h,0c7h,097h,0c7h,00eh,0c7h,04bh,0c8h,067h,0c8h,078h,0c8h	; c9ae  M.......K.g.x.

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0xc9bc..0xca61  (165 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9bc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9cc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca4c  ................
	defb 000h,000h,000h,000h,000h	; ca5c

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0xca61..0xca6a  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca61  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Los de la musica: dieciseis, de quince bytes
;   0xca6a..0xcb5a  (240 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; ca6a  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,006h,000h	; ca7a  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,001h,001h,000h	; ca8a  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; ca9a  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; caaa  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,00fh,000h,000h,000h,000h,0ffh	; caba  ................
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah,000h,000h,000h,000h,0ffh,000h	; caca  ................
	defb 000h,000h,000h,003h,000h,000h,000h,000h,001h,00bh,032h,000h,000h,004h,0ffh,008h	; cada  ..........2.....
	defb 000h,000h,000h,003h,000h,000h,000h,001h,00eh,032h,000h,000h,007h,0ffh,009h,000h	; caea  .........2......
	defb 000h,000h,002h,001h,000h,000h,001h,00ah,000h,000h,000h,003h,0ffh,000h,000h,000h	; cafa  ................
	defb 000h,002h,000h,000h,000h,000h,003h,000h,000h,000h,000h,0fch,000h,000h,000h,000h	; cb0a  ................
	defb 001h,000h,000h,000h,001h,00eh,000h,000h,000h,007h,0ffh,000h,000h,000h,000h,001h	; cb1a  ................
	defb 000h,000h,000h,00ah,000h,001h,006h,000h,0ffh,000h,001h,001h,000h,001h,000h,001h	; cb2a  ................
	defb 001h,000h,000h,000h,001h,001h,032h,000h,000h,0b0h,050h,081h,000h,000h,000h,000h	; cb3a  ......2...P.....
	defb 001h,000h,000h,006h,006h,000h,000h,000h,0f8h,008h,000h,000h,000h,001h,001h,000h	; cb4a  ................

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Los del ruido: cuatro, de seis bytes
;   0xcb5a..0xcb72  (24 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h,001h,003h,00fh,0fbh	; cb5a  ................
	defb 000h,001h,020h,000h,0ffh,000h,00ah,000h	; cb6a  .. .....

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una
;   0xcb72..0xcb9c  (42 bytes)
DATA_frases_de_la_musica:
	defb 09ch,0cbh,0d3h,0cbh,01ch,0cch,045h,0cch,096h,0cch,0d0h,0cch,0efh,0cch,016h,0cdh	; cb72  ......E.........
	defb 03fh,0cdh,076h,0cdh,091h,0cdh,0abh,0cdh,0b0h,0cbh,09ch,0cbh,09ch,0cbh,09ch,0cbh	; cb82  ?.v.............
	defb 09ch,0cbh,09ch,0cbh,09ch,0cbh,09ch,0cbh,09ch,0cbh	; cb92  ..........

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Las frases
;   0xcb9c..0xcdcb  (559 bytes)
DATA_notas_de_las_frases:
	defb 087h,000h,080h,00fh,081h,001h,083h,018h,000h,087h,001h,081h,008h,080h,00ch,089h	; cb9c  ................
	defb 000h,088h,000h,08dh,08eh,003h,087h,002h,081h,001h,080h,00dh,083h,003h,081h,009h	; cbac  ................
	defb 01ch,01ch,083h,006h,083h,006h,01ch,081h,001h,01ch,01ch,081h,009h,013h,081h,001h	; cbbc  ................
	defb 013h,013h,013h,08dh,08eh,0f7h,08dh,087h,003h,08ah,000h,081h,001h,080h,00bh,083h	; cbcc  ................
	defb 006h,021h,084h,021h,084h,02dh,084h,021h,087h,004h,08ah,002h,083h,00ch,081h,001h	; cbdc  .!.!.-.!........
	defb 02bh,087h,003h,08ah,000h,081h,001h,083h,006h,02dh,084h,021h,084h,026h,026h,028h	; cbec  +........-.!.&&(
	defb 01ah,084h,01ah,084h,026h,084h,01bh,01ch,084h,026h,084h,087h,004h,08ah,002h,083h	; cbfc  ....&....&......
	defb 00ch,081h,001h,08ah,000h,026h,083h,006h,087h,003h,08ah,000h,026h,026h,028h,08dh	; cc0c  .....&......&&(.
	defb 087h,000h,081h,001h,08ah,000h,083h,006h,015h,021h,02dh,084h,02dh,084h,02bh,084h	; cc1c  .........!-.-.+.
	defb 015h,021h,02dh,02dh,084h,02bh,084h,084h,00eh,01ah,026h,084h,026h,084h,024h,084h	; cc2c  .!--.+....&.&.$.
	defb 028h,028h,026h,084h,028h,028h,026h,084h,08dh,08eh,003h,087h,001h,080h,00fh,08ah	; cc3c  ((&.((&.........
	defb 000h,08eh,0f7h,083h,00ch,015h,083h,006h,021h,084h,08eh,0f9h,083h,00ch,015h,083h	; cc4c  ........!.......
	defb 006h,021h,084h,08eh,0fah,083h,00ch,015h,083h,006h,021h,084h,08eh,0fbh,083h,00ch	; cc5c  .!........!.....
	defb 015h,083h,006h,021h,084h,08eh,0fch,083h,00ch,015h,083h,006h,021h,084h,08eh,0fdh	; cc6c  ...!........!...
	defb 083h,00ch,015h,083h,006h,021h,084h,08eh,0feh,083h,00ch,015h,083h,006h,021h,084h	; cc7c  .....!........!.
	defb 08eh,0f6h,083h,00ch,015h,083h,006h,021h,084h,08dh,087h,003h,08ah,000h,081h,001h	; cc8c  .......!........
	defb 080h,00bh,083h,006h,084h,084h,08eh,00fh,02dh,084h,087h,004h,08ah,002h,081h,001h	; cc9c  ........-.......
	defb 083h,012h,02dh,087h,003h,08ah,000h,081h,001h,083h,006h,02bh,02dh,02bh,028h,084h	; ccac  ..-........+-+(.
	defb 087h,004h,08ah,002h,081h,001h,083h,00ch,028h,087h,003h,08ah,000h,081h,001h,083h	; ccbc  ........(.......
	defb 006h,024h,084h,08dh,087h,004h,08ah,002h,081h,001h,083h,012h,026h,087h,003h,08ah	; cccc  .$..........&...
	defb 000h,081h,001h,083h,006h,026h,084h,084h,024h,084h,026h,024h,021h,084h,026h,024h	; ccdc  .....&..$.&$!.&$
	defb 021h,021h,08dh,087h,004h,08ah,002h,081h,001h,083h,012h,026h,087h,003h,08ah,000h	; ccec  !!.........&....
	defb 081h,001h,083h,006h,024h,084h,026h,084h,027h,087h,000h,08ah,000h,081h,001h,080h	; ccfc  ....$.&.'.......
	defb 00fh,028h,084h,028h,084h,02bh,084h,028h,02dh,08dh,087h,003h,08ah,000h,081h,001h	; cd0c  .(.(.+.(-.......
	defb 080h,00ah,083h,006h,084h,084h,024h,084h,023h,087h,004h,08ah,002h,081h,001h,083h	; cd1c  ......$.#.......
	defb 012h,021h,087h,003h,08ah,000h,081h,001h,083h,006h,024h,084h,023h,021h,084h,084h	; cd2c  .!........$.#!..
	defb 01fh,020h,08dh,087h,003h,08ah,000h,081h,001h,083h,006h,021h,084h,028h,084h,087h	; cd3c  . .........!.(..
	defb 004h,08ah,002h,081h,001h,083h,00ch,026h,087h,003h,08ah,000h,081h,001h,083h,006h	; cd4c  .......&........
	defb 024h,026h,084h,024h,084h,021h,087h,004h,08ah,002h,081h,001h,083h,00ch,026h,087h	; cd5c  $&.$.!........&.
	defb 003h,08ah,000h,081h,001h,083h,006h,028h,084h,08dh,087h,000h,08ah,000h,081h,001h	; cd6c  .......(........
	defb 080h,00fh,083h,006h,021h,026h,022h,027h,023h,028h,02bh,02dh,084h,084h,084h,084h	; cd7c  ....!&"'#(+-....
	defb 021h,084h,084h,084h,08dh,087h,001h,089h,000h,080h,00fh,08ah,000h,081h,008h,083h	; cd8c  !...............
	defb 018h,080h,00ah,084h,088h,028h,083h,00ch,084h,088h,028h,084h,088h,028h,08dh,087h	; cd9c  .....(....(..(..
	defb 000h,08ah,000h,081h,001h,080h,00bh,083h,006h,028h,028h,028h,084h,026h,026h,084h	; cdac  .........(((.&&.
	defb 087h,004h,08ah,001h,081h,001h,083h,018h,028h,083h,006h,084h,084h,01ch,08dh	; cdbc  ........(......

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0xcdcb..0xcdff  (52 bytes)
DATA_musica_voz_1:
	defb 085h,064h,083h,0c0h,084h,08eh,0f7h,08ch,001h,08ch,001h,08eh,0f7h,08ch,003h,08ch	; cdcb  .d..............
	defb 003h,080h,00dh,08eh,00fh,08ch,002h,08eh,003h,08ch,002h,08eh,000h,08ch,003h,08ch	; cddb  ................
	defb 003h,08eh,00fh,08ch,002h,08eh,003h,08ch,002h,08eh,0f7h,08ch,003h,08ch,003h,08ch	; cdeb  ................
	defb 003h,08ch,003h,082h	; cdfb

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0xcdff..0xce0c  (13 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,0f7h,08ch,000h,08ch,000h,08ch,000h,08ch,00ch,082h	; cdff  .d...........

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0xce0c..0xce5a  (78 bytes)
DATA_musica_voz_3:
	defb 085h,064h,080h,00eh,083h,0c0h,084h,084h,084h,08eh,00fh,08ch,002h,08ch,002h,08eh	; ce0c  .d..............
	defb 016h,08ch,002h,08ch,002h,08eh,0f7h,08ch,004h,08ch,005h,08ch,004h,08ch,006h,08ch	; ce1c  ................
	defb 004h,08ch,005h,08ch,004h,08ch,006h,08eh,003h,08ch,001h,08eh,00fh,08ch,001h,08eh	; ce2c  ................
	defb 00fh,080h,00ah,08ch,007h,08ch,008h,08ch,007h,08ch,009h,080h,00bh,08ch,007h,08ch	; ce3c  ................
	defb 008h,08ch,007h,08ch,009h,08ch,00ah,08ch,00ah,08ch,00ah,08ch,00ah,082h	; ce4c  ..............

; ----------------------------------------------------------------------
; DATOS partituras_de_los_sonidos: Los efectos, y la entrada de cada fase
;   0xce5a..0xcf8b  (305 bytes)
DATA_partituras_de_los_sonidos:
	defb 085h,064h,081h,008h,080h,00eh,087h,00dh,083h,001h,028h,080h,00fh,081h,001h,083h	; ce5a  .d........(.....
	defb 014h,01eh,081h,008h,083h,001h,028h,08bh,085h,064h,083h,00ah,081h,001h,080h,007h	; ce6a  ......(..d......
	defb 087h,008h,04bh,08bh,085h,064h,083h,00ah,081h,008h,080h,00ah,089h,000h,088h,046h	; ce7a  ..K..d.........F
	defb 08bh,085h,064h,081h,009h,087h,00dh,080h,00ch,083h,001h,019h,081h,001h,083h,002h	; ce8a  ..d.............
	defb 01eh,08bh,085h,064h,081h,001h,080h,006h,087h,00fh,08ah,002h,08eh,000h,083h,00ch	; ce9a  ...d............
	defb 046h,082h,085h,064h,083h,001h,081h,008h,080h,00fh,088h,019h,083h,00ah,080h,00ah	; ceaa  F..d............
	defb 087h,000h,088h,01fh,081h,001h,080h,007h,087h,00ch,083h,002h,08eh,024h,007h,084h	; ceba  .............$..
	defb 007h,084h,007h,084h,083h,008h,00ch,083h,002h,010h,084h,007h,084h,007h,084h,007h	; ceca  ................
	defb 084h,083h,008h,00ch,083h,004h,010h,08bh,08eh,000h,085h,064h,083h,004h,081h,001h	; ceda  ...........d....
	defb 080h,00eh,087h,00eh,018h,08bh,085h,064h,08eh,007h,08ch,00bh,08bh,085h,064h,08eh	; ceea  .......d......d.
	defb 000h,08ch,00bh,08bh,085h,064h,08eh,000h,08ch,000h,08ch,00ch,08bh,085h,064h,081h	; cefa  .....d........d.
	defb 001h,080h,00dh,087h,000h,083h,008h,08eh,030h,007h,083h,004h,004h,009h,083h,008h	; cf0a  ........0.......
	defb 007h,004h,083h,004h,007h,007h,004h,009h,083h,008h,007h,004h,08bh,085h,064h,081h	; cf1a  ..............d.
	defb 001h,080h,00dh,087h,000h,083h,004h,08eh,00ch,00ch,013h,018h,010h,000h,007h,00ch	; cf2a  ................
	defb 010h,000h,00ch,013h,007h,000h,007h,00ch,084h,08bh,085h,064h,081h,001h,087h,00ch	; cf3a  ...........d....
	defb 083h,00ah,080h,002h,03ch,081h,001h,080h,009h,087h,00ch,083h,004h,030h,030h,028h	; cf4a  ....<........00(
	defb 034h,083h,007h,030h,083h,005h,02ch,08bh,085h,064h,083h,001h,081h,001h,080h,00ch	; cf5a  4..0..,..d......
	defb 087h,00dh,032h,03ch,046h,08bh,085h,064h,083h,002h,081h,001h,080h,00eh,087h,007h	; cf6a  ..2<F..d........
	defb 023h,084h,028h,084h,02ch,084h,083h,008h,02fh,083h,002h,028h,084h,083h,010h,02fh	; cf7a  #.(.,.../..(.../
	defb 08bh	; cf8a

; ======================================================================
; CODIGO 0xcf8b..0xcfa4  (25 bytes)
; ======================================================================


calla_las_tres_voces:		; Las tres, a una partitura vacia
	ld de,00000h		;cf8b
	xor a			;cf8e   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;cf8f   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;cf92
	ld a,001h		;cf95
	call prepara_la_voz		;cf97   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;cf9a
	ld a,002h		;cf9d
	call prepara_la_voz		;cf9f   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;cfa2   ; vuelven las interrupciones, y con ellas la musica
	ret			;cfa3   ; fin de calla_las_tres_voces

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_13: 21 filas de 32 losetas
;   0xcfa4..0xd244  (672 bytes)
DATA_mapa_de_la_fase_13:
	defb 058h,042h,019h,015h,015h,015h,015h,015h,015h,015h,015h,01ah,042h,042h,042h,042h	; cfa4  XB..........BBBB
	defb 042h,042h,042h,058h,042h,019h,015h,015h,015h,015h,015h,015h,015h,015h,01ah,059h	; cfb4  BBBXB..........Y
	defb 042h,059h,012h,03ch,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h,042h,042h,058h,042h	; cfc4  BY.<-.-.-.-.BBXB
	defb 059h,042h,042h,042h,059h,012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03ch,012h,058h	; cfd4  YBBBY.-.-.-.-<.X
	defb 042h,058h,012h,02dh,014h,016h,0bfh,02dh,014h,016h,0bfh,012h,059h,042h,042h,05ah	; cfe4  BX.-...-....YBBZ
	defb 042h,058h,042h,042h,058h,012h,0bfh,014h,016h,02dh,0bfh,014h,016h,02dh,012h,042h	; cff4  BXBBX....-...-.B
	defb 015h,015h,018h,0bfh,02dh,0bfh,010h,0bfh,02dh,0bfh,02dh,017h,015h,015h,015h,015h	; d004  ....-...-.-.....
	defb 015h,015h,015h,015h,015h,018h,02dh,0bfh,02dh,0bfh,010h,0bfh,02dh,0bfh,017h,015h	; d014  ......-.-...-...
	defb 0bfh,02dh,0bfh,02dh,011h,02dh,0bfh,011h,0bfh,011h,0bfh,02dh,0bfh,02dh,0bfh,02dh	; d024  .-.-.-.....-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,011h,0bfh,011h,0bfh,02dh,011h,02dh,0bfh,02dh	; d034  .-.-.-.....-.-.-
	defb 015h,015h,01ah,0bfh,017h,016h,02dh,013h,02dh,013h,02dh,019h,015h,015h,015h,01ah	; d044  ......-.-.-.....
	defb 02dh,019h,015h,015h,015h,01ah,02dh,013h,02dh,013h,02dh,014h,018h,0bfh,019h,015h	; d054  -.....-.-.-.....
	defb 042h,059h,012h,03dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,042h,058h,059h,012h	; d064  BY.=.-.-.-..BXY.
	defb 0bfh,012h,042h,042h,058h,012h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,03dh,012h,058h	; d074  ..BBX..-.-.-.=.X
	defb 058h,042h,017h,015h,015h,01ah,02dh,019h,015h,015h,015h,018h,042h,05ah,042h,012h	; d084  XB....-.....BZB.
	defb 02dh,012h,042h,042h,042h,017h,015h,015h,01ah,0bfh,019h,015h,015h,015h,018h,042h	; d094  -.BBB..........B
	defb 042h,042h,058h,042h,058h,012h,0bfh,012h,042h,058h,042h,042h,058h,042h,058h,012h	; d0a4  BBXBX...BXBBXBX.
	defb 0bfh,012h,042h,058h,042h,042h,058h,042h,012h,02dh,012h,042h,058h,042h,042h,059h	; d0b4  ..BXBBXB.-.BXBBY
	defb 042h,05ah,042h,042h,042h,012h,02dh,017h,015h,015h,015h,015h,015h,015h,015h,018h	; d0c4  BZBBB.-.........
	defb 02dh,017h,015h,015h,015h,015h,015h,015h,018h,0bfh,012h,042h,042h,042h,042h,042h	; d0d4  -..........BBBBB
	defb 058h,042h,059h,042h,058h,012h,03fh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; d0e4  XBYBX.?-.-.-.-.-
	defb 03eh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h,058h,042h,059h,042h,058h	; d0f4  >-.-.-.-.-.XBYBX
	defb 042h,042h,042h,058h,042h,012h,02dh,019h,015h,015h,015h,015h,015h,015h,01bh,050h	; d104  BBBXB.-........P
	defb 038h,051h,01bh,015h,015h,015h,015h,015h,01ah,0bfh,012h,042h,042h,042h,042h,042h	; d114  8Q.........BBBBB
	defb 042h,059h,042h,042h,059h,012h,0bfh,012h,042h,059h,042h,058h,042h,059h,017h,01ah	; d124  BYBBY...BYBXBY..
	defb 0bfh,019h,018h,042h,058h,042h,042h,058h,012h,02dh,012h,042h,059h,058h,042h,05ah	; d134  ...BXBBX.-.BYXBZ
	defb 042h,042h,019h,015h,015h,018h,02dh,017h,015h,015h,015h,01ah,042h,042h,058h,012h	; d144  BB....-.....BBX.
	defb 02dh,012h,042h,058h,042h,019h,015h,015h,018h,0bfh,017h,015h,015h,015h,01ah,058h	; d154  -.BXB..........X
	defb 058h,05ah,012h,03dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,012h,042h,042h,058h,012h	; d164  XZ.=.-.-.-..BBX.
	defb 0bfh,012h,05ah,042h,059h,012h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,03dh,012h,042h	; d174  ..ZBY..-.-.-.=.B
	defb 015h,015h,018h,0bfh,019h,016h,02dh,011h,02dh,011h,02dh,017h,015h,015h,015h,018h	; d184  ......-.-.-.....
	defb 02dh,017h,015h,015h,015h,018h,02dh,011h,02dh,011h,02dh,014h,01ah,0bfh,017h,015h	; d194  -.....-.-.-.....
	defb 0bfh,02dh,0bfh,02dh,013h,02dh,0bfh,013h,0bfh,013h,0bfh,02dh,0bfh,02dh,0bfh,02dh	; d1a4  .-.-.-.....-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,013h,0bfh,013h,0bfh,02dh,013h,02dh,0bfh,02dh	; d1b4  .-.-.-.....-.-.-
	defb 015h,015h,01ah,0bfh,02dh,0bfh,010h,0bfh,02dh,0bfh,02dh,019h,015h,015h,015h,015h	; d1c4  ....-...-.-.....
	defb 015h,015h,015h,015h,015h,01ah,02dh,03fh,02dh,03fh,010h,0bfh,02dh,0bfh,019h,015h	; d1d4  ......-?-?..-...
	defb 058h,042h,012h,02dh,014h,016h,0bfh,02dh,014h,016h,0bfh,012h,042h,058h,042h,042h	; d1e4  XB.-...-....BXBB
	defb 042h,058h,042h,042h,042h,012h,0bfh,014h,016h,02dh,0bfh,014h,016h,02dh,012h,058h	; d1f4  BXBBB....-...-.X
	defb 042h,05ah,012h,03ch,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,012h,059h,042h,042h,042h	; d204  BZ.<-.-.-.-.YBBB
	defb 058h,042h,042h,05ah,058h,012h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03ch,012h,042h	; d214  XBBZX.-.-.-.-<.B
	defb 042h,058h,017h,015h,015h,015h,015h,015h,015h,015h,015h,018h,042h,05ah,058h,042h	; d224  BX..........BZXB
	defb 042h,042h,059h,042h,042h,017h,015h,015h,015h,015h,015h,015h,015h,015h,018h,058h	; d234  BBYBB..........X

; ----------------------------------------------------------------------
; DATOS mapa_de_la_fase_14: 23 filas de 32 losetas
;   0xd244..0xd524  (736 bytes)
DATA_mapa_de_la_fase_14:
	defb 042h,042h,042h,004h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; d244  BBB.............
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,006h,042h,042h	; d254  ..............BB
	defb 042h,042h,000h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,004h,005h	; d264  BB.-.-.-.-.-.-..
	defb 005h,005h,006h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,000h,042h	; d274  ...-.-.-.-.-.-.B
	defb 042h,000h,03ch,0bfh,009h,006h,02dh,03fh,02dh,03fh,02dh,03fh,02dh,0bfh,02dh,004h	; d284  B.<...-?-?-?-.-.
	defb 005h,006h,02dh,0bfh,02dh,03fh,02dh,03fh,02dh,03fh,02dh,0bfh,02dh,0bfh,03ch,000h	; d294  ..-.-?-?-?-.-.<.
	defb 001h,02dh,0bfh,009h,008h,02dh,001h,033h,001h,034h,001h,033h,001h,02dh,03fh,0bfh	; d2a4  .-...-.3.4.3.-?.
	defb 0bfh,0bfh,0bfh,02dh,001h,034h,001h,033h,001h,034h,001h,02dh,0bfh,02dh,0bfh,035h	; d2b4  ...-.4.3.4.-.-.5
	defb 002h,0bfh,009h,008h,02dh,0bfh,003h,033h,003h,034h,003h,033h,003h,0bfh,02dh,033h	; d2c4  ....-..3.4.3..-3
	defb 02dh,033h,02dh,03fh,003h,034h,003h,033h,003h,034h,003h,0bfh,02dh,0bfh,001h,033h	; d2d4  -3-?.4.3.4..-..3
	defb 002h,02dh,003h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,035h,009h	; d2e4  .-.-.-.-.-.-.-5.
	defb 005h,00ah,036h,02dh,0bfh,02dh,03fh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,002h,033h	; d2f4  ..6-.-?-.-.-.-.3
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03fh,004h,00eh	; d304  ..-.-.-.-.-.-?..
	defb 000h,00dh,006h,03fh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,002h,033h	; d314  ...?-.-.-.-.-..3
	defb 002h,024h,04ah,04bh,026h,02dh,0bfh,02dh,0bfh,02dh,033h,02dh,033h,02dh,035h,007h	; d324  .$JK&-.-.-3-3-5.
	defb 005h,008h,036h,02dh,033h,02dh,033h,02dh,03fh,02dh,03fh,02dh,0bfh,001h,002h,033h	; d334  ..6-3-3-?-?-...3
	defb 002h,0bfh,043h,044h,0bfh,03fh,02dh,0bfh,02dh,035h,009h,005h,00ah,036h,02dh,034h	; d344  ..CD.?-.-5...6-4
	defb 02dh,034h,02dh,035h,009h,005h,00ah,036h,02dh,0bfh,02dh,0bfh,02dh,002h,002h,033h	; d354  -4-5...6-.-.-..3
	defb 002h,0bfh,004h,00bh,005h,006h,0bfh,02dh,0bfh,02dh,002h,000h,002h,02dh,0bfh,02dh	; d364  .......-.-...-.-
	defb 0bfh,02dh,03fh,02dh,002h,000h,002h,02dh,0bfh,02dh,0bfh,02dh,001h,002h,002h,033h	; d374  .-?-...-.-.-...3
	defb 002h,02dh,0bfh,003h,02dh,0bfh,02dh,0bfh,000h,035h,007h,005h,008h,036h,02dh,0bfh	; d384  .-..-.-..5...6-.
	defb 02dh,0bfh,02dh,035h,007h,005h,008h,036h,02dh,0bfh,02dh,000h,002h,002h,002h,033h	; d394  -.-5...6-.-....3
	defb 00dh,006h,02dh,0bfh,001h,02dh,0bfh,02dh,0bfh,02dh,034h,02dh,034h,02dh,03fh,02dh	; d3a4  ..-..-.-.-4-4-?-
	defb 03fh,02dh,0bfh,02dh,034h,02dh,034h,02dh,0bfh,02dh,0bfh,02dh,003h,002h,002h,033h	; d3b4  ?-.-4-4-.-.-...3
	defb 002h,02dh,000h,02dh,003h,0bfh,02dh,0bfh,000h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; d3c4  .-.-..-...-.-.-.
	defb 02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03fh,000h,0bfh,02dh,0bfh,02dh,003h,002h,033h	; d3d4  -.-.-.-?..-.-..3
	defb 002h,0bfh,02dh,0bfh,02dh,000h,0bfh,02dh,03fh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; d3e4  ..-.-..-?-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,03fh,02dh,0bfh,02dh,0bfh,02dh,002h,033h	; d3f4  .-.-.-.-?-.-.-.3
	defb 002h,02dh,0bfh,02dh,0bfh,001h,034h,001h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh	; d404  .-.-..4.-.-.-.-.
	defb 02dh,0bfh,02dh,0bfh,02dh,03fh,02dh,0bfh,02dh,0bfh,001h,034h,001h,0bfh,002h,033h	; d414  -.-.-?-.-..4...3
	defb 002h,0bfh,02dh,0bfh,02dh,002h,034h,002h,001h,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh	; d424  ..-.-.4..-.-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,001h,002h,034h,002h,02dh,002h,033h	; d434  .-.-.-.-...4.-.3
	defb 002h,001h,0bfh,001h,0bfh,002h,034h,003h,002h,001h,02dh,03fh,02dh,0bfh,02dh,0bfh	; d444  ......4...-?-.-.
	defb 02dh,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,001h,002h,003h,034h,002h,0bfh,002h,033h	; d454  -.-.-.-....4...3
	defb 002h,003h,02dh,003h,02dh,002h,036h,034h,003h,002h,001h,02dh,0bfh,02dh,0bfh,02dh	; d464  ..-.-.64...-.-.-
	defb 0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,001h,002h,003h,034h,035h,002h,02dh,002h,033h	; d474  .-.-.-....45.-.3
	defb 002h,02dh,0bfh,02dh,0bfh,007h,00ah,036h,034h,003h,002h,004h,00ah,0bfh,02dh,0bfh	; d484  .-.-...64.....-.
	defb 02dh,03ch,02dh,0bfh,02dh,009h,006h,002h,003h,034h,035h,009h,008h,0bfh,002h,033h	; d494  -<-.-....45....3
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,007h,00ah,036h,034h,003h,03fh,007h,006h,0bfh,02dh	; d4a4  ..-.-...64.?...-
	defb 0bfh,02dh,0bfh,02dh,004h,008h,0bfh,003h,034h,035h,009h,008h,03fh,02dh,002h,033h	; d4b4  .-.-....45..?-.3
	defb 00dh,006h,0bfh,004h,006h,02dh,0bfh,007h,00ah,036h,034h,024h,047h,048h,025h,050h	; d4c4  .....-...64$GH%P
	defb 038h,038h,051h,025h,04ah,04bh,026h,034h,035h,009h,008h,0bfh,02dh,004h,00eh,033h	; d4d4  88Q%JK&45...-..3
	defb 002h,0bfh,02dh,0bfh,02dh,0bfh,02dh,0bfh,007h,00ah,036h,0bfh,049h,045h,0bfh,0bfh	; d4e4  ..-.-.-...6.IE..
	defb 03eh,03eh,0bfh,0bfh,043h,044h,0bfh,035h,009h,008h,0bfh,02dh,0bfh,02dh,002h,0bfh	; d4f4  >>..CD.5...-.-..
	defb 00ch,005h,005h,005h,005h,005h,005h,005h,005h,00ch,005h,005h,005h,005h,005h,005h	; d504  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,00ch,005h,005h,005h,005h,005h,00ch,005h	; d514  ................

; ----------------------------------------------------------------------
; DATOS guiones_de_la_demostracion: Cuatro: cuantas vueltas y que teclas
;   0xd524..0xd6b6  (402 bytes)
DATA_guiones_de_la_demostracion:
	defb 00dh,001h,001h,005h,009h,004h,019h,001h,00ah,004h,001h,006h,007h,002h,001h,006h	; d524  ................
	defb 007h,004h,00ah,002h,009h,008h,013h,000h,00eh,002h,001h,00ah,008h,008h,00ch,002h	; d534  ................
	defb 001h,000h,006h,008h,001h,000h,00bh,001h,008h,008h,021h,002h,008h,004h,001h,000h	; d544  ..........!.....
	defb 00bh,001h,009h,004h,00ch,001h,018h,002h,008h,004h,027h,002h,004h,000h,0ffh,0ffh	; d554  ..........'.....
	defb 00bh,002h,044h,000h,009h,008h,080h,000h,015h,001h,001h,009h,00ch,008h,001h,000h	; d564  ..D.............
	defb 015h,001h,001h,005h,014h,004h,025h,000h,007h,002h,001h,012h,001h,010h,001h,000h	; d574  ......%.........
	defb 001h,012h,001h,000h,002h,010h,001h,000h,001h,010h,001h,000h,001h,010h,001h,000h	; d584  ................
	defb 001h,010h,001h,000h,001h,010h,001h,000h,001h,010h,001h,000h,006h,001h,001h,011h	; d594  ................
	defb 001h,001h,001h,011h,001h,001h,001h,011h,002h,001h,001h,011h,006h,001h,001h,011h	; d5a4  ................
	defb 008h,001h,001h,011h,001h,019h,00eh,01fh,001h,01dh,001h,004h,0ffh,0ffh,001h,011h	; d5b4  ................
	defb 001h,001h,001h,011h,001h,001h,001h,011h,008h,001h,001h,011h,008h,001h,0ffh,0ffh	; d5c4  ................
	defb 01dh,001h,001h,009h,00ch,008h,011h,001h,032h,000h,00fh,001h,015h,000h,00dh,008h	; d5d4  ........2.......
	defb 030h,001h,00ah,008h,010h,002h,00bh,008h,034h,002h,002h,000h,004h,001h,00fh,000h	; d5e4  0.......4.......
	defb 009h,004h,002h,000h,001h,010h,001h,000h,002h,010h,001h,000h,001h,010h,001h,000h	; d5f4  ................
	defb 001h,010h,002h,000h,001h,010h,001h,000h,001h,010h,009h,000h,023h,002h,00ah,000h	; d604  ............#...
	defb 0ffh,0ffh,01dh,000h,0ffh,0ffh,001h,011h,002h,001h,001h,011h,006h,001h,001h,011h	; d614  ................
	defb 008h,001h,001h,011h,001h,019h,00eh,01fh,001h,01dh,001h,004h,0ffh,0ffh,001h,011h	; d624  ................
	defb 001h,001h,001h,011h,001h,001h,001h,011h,008h,001h,001h,011h,01ch,001h,0ffh,0ffh	; d634  ................
	defb 00ch,001h,001h,005h,007h,004h,019h,001h,001h,000h,00dh,008h,011h,002h,00bh,004h	; d644  ................
	defb 004h,000h,011h,002h,001h,006h,006h,004h,098h,000h,006h,001h,001h,000h,00bh,004h	; d654  ................
	defb 015h,000h,002h,008h,001h,009h,009h,001h,007h,000h,009h,008h,00fh,001h,019h,000h	; d664  ................
	defb 006h,008h,007h,001h,008h,000h,00dh,008h,008h,000h,010h,002h,00ch,008h,029h,002h	; d674  ..............).
	defb 00bh,004h,012h,002h,009h,008h,02fh,002h,006h,004h,003h,000h,001h,010h,002h,01fh	; d684  ....../.........
	defb 001h,013h,002h,010h,001h,000h,0ffh,0ffh,001h,01dh,001h,004h,0ffh,0ffh,001h,011h	; d694  ................
	defb 001h,001h,001h,011h,001h,001h,001h,011h,008h,001h,001h,011h,00ch,001h,005h,000h	; d6a4  ................
	defb 0ffh,0ffh	; d6b4

; ----------------------------------------------------------------------
; DATOS marco: Los puntos de toda la pantalla: que byte y cuantas veces
;   0xd6b6..0xdd82  (1740 bytes)
DATA_marco:
	defb 000h,019h,001h,001h,003h,002h,007h,003h,00fh,001h,000h,001h,0b0h,001h,054h,001h	; d6b6  ..............T.
	defb 0abh,001h,0fch,001h,0f7h,001h,0f8h,001h,0ffh,001h,001h,001h,002h,001h,004h,001h	; d6c6  ................
	defb 084h,001h,05ah,001h,0a4h,001h,032h,001h,09ah,001h,000h,001h,0ffh,007h,000h,001h	; d6d6  ..Z...2.........
	defb 0ffh,002h,0f0h,001h,0fch,001h,0feh,001h,0ffh,002h,000h,001h,0ffh,002h,000h,004h	; d6e6  ................
	defb 080h,001h,000h,001h,0ffh,002h,000h,006h,0ffh,003h,03fh,001h,01fh,001h,007h,001h	; d6f6  ..........?.....
	defb 003h,001h,000h,001h,0ffh,007h,000h,001h,0ffh,002h,0f0h,001h,0fch,001h,0feh,001h	; d706  ................
	defb 0ffh,002h,000h,001h,0ffh,002h,000h,004h,080h,001h,000h,001h,0ffh,002h,000h,006h	; d716  ................
	defb 0ffh,002h,03fh,001h,00fh,001h,007h,001h,003h,001h,001h,001h,000h,001h,0ffh,007h	; d726  ..?.............
	defb 000h,001h,0ffh,002h,0f0h,001h,0fch,001h,0feh,001h,0ffh,002h,000h,001h,0ffh,002h	; d736  ................
	defb 000h,004h,080h,001h,000h,001h,0ffh,002h,000h,006h,0ffh,002h,07fh,001h,01fh,001h	; d746  ................
	defb 00fh,001h,003h,001h,001h,001h,000h,001h,0ffh,007h,000h,001h,0ffh,002h,0f8h,001h	; d756  ................
	defb 0feh,001h,0ffh,003h,000h,001h,0ffh,002h,000h,003h,080h,001h,0c0h,001h,000h,001h	; d766  ................
	defb 0ffh,002h,000h,005h,001h,001h,0ffh,002h,000h,004h,001h,001h,000h,001h,040h,001h	; d776  ..............@.
	defb 020h,001h,0a1h,001h,052h,001h,0adh,001h,0d2h,001h,054h,001h,000h,001h,00dh,001h	; d786   ...R.....T.....
	defb 02ah,001h,0d5h,001h,03fh,001h,0efh,001h,01dh,001h,0fah,001h,000h,002h,040h,001h	; d796  *...?.........@.
	defb 0c0h,001h,0e0h,002h,060h,001h,0f0h,001h,000h,02bh,001h,001h,00fh,001h,03ch,001h	; d7a6  ....`....+....<.
	defb 003h,001h,05fh,001h,00ah,001h,00dh,001h,007h,001h,09bh,001h,07dh,001h,0feh,001h	; d7b6  .._.........}...
	defb 0d6h,001h,0afh,001h,0ffh,001h,07eh,001h,0f9h,001h,0e7h,001h,0ffh,001h,07ch,001h	; d7c6  ......~.......|.
	defb 002h,001h,000h,001h,051h,001h,0abh,001h,078h,001h,095h,001h,009h,001h,007h,001h	; d7d6  ....Q...x.......
	defb 002h,001h,000h,001h,0ffh,001h,0bfh,002h,01fh,002h,000h,001h,00fh,001h,007h,001h	; d7e6  ................
	defb 0ffh,005h,000h,001h,0ffh,002h,0c0h,001h,0e0h,001h,0f0h,002h,0f8h,001h,000h,001h	; d7f6  ................
	defb 0fch,001h,0feh,001h,000h,010h,0ffh,001h,07fh,001h,03fh,002h,01fh,001h,000h,001h	; d806  ..........?.....
	defb 00fh,001h,007h,001h,0ffh,005h,000h,001h,0ffh,002h,0c0h,001h,0e0h,001h,0f0h,002h	; d816  ................
	defb 0f8h,001h,000h,001h,0fch,001h,0feh,001h,000h,010h,0ffh,001h,07fh,001h,03fh,002h	; d826  ..............?.
	defb 01fh,001h,000h,001h,00fh,001h,007h,001h,0ffh,005h,000h,001h,0ffh,002h,0c0h,001h	; d836  ................
	defb 0e0h,001h,0f0h,002h,0f8h,001h,000h,001h,0fch,001h,0feh,001h,000h,010h,07fh,001h	; d846  ................
	defb 03fh,001h,01fh,002h,00fh,001h,000h,001h,007h,001h,003h,001h,0ffh,005h,000h,001h	; d856  ?...............
	defb 0ffh,002h,0e0h,001h,0f0h,001h,0f8h,002h,0fch,001h,000h,001h,0feh,001h,0ffh,001h	; d866  ................
	defb 000h,00ch,001h,002h,000h,002h,095h,001h,0d5h,001h,02ah,001h,0a9h,001h,0a2h,001h	; d876  ..........*.....
	defb 0a1h,001h,040h,001h,080h,001h,0ffh,002h,03fh,001h,0cfh,001h,0f3h,001h,03fh,001h	; d886  ..@.....?.....?.
	defb 0dfh,001h,03dh,001h,0f0h,003h,0f8h,001h,0e5h,001h,09eh,001h,06bh,001h,015h,001h	; d896  ..=.........k...
	defb 000h,003h,0e0h,001h,01ch,001h,0fah,001h,0fch,001h,0fah,001h,000h,020h,02fh,001h	; d8a6  ............. /.
	defb 05fh,001h,06fh,001h,01bh,001h,02dh,001h,015h,002h,014h,001h,0ffh,001h,0f7h,001h	; d8b6  _.o...-.........
	defb 0edh,003h,0dah,002h,0d4h,001h,000h,0c0h,0ffh,003h,077h,002h,073h,001h,03bh,001h	; d8c6  ..........w.s.;.
	defb 01bh,001h,0f4h,001h,0fah,001h,0f6h,001h,0f8h,001h,0b4h,001h,0a8h,001h,068h,002h	; d8d6  ..............h.
	defb 000h,020h,00ah,001h,005h,001h,00ah,001h,009h,001h,034h,001h,04bh,001h,03eh,001h	; d8e6  . ........4.K.>.
	defb 09eh,001h,0a8h,001h,010h,001h,090h,001h,068h,001h,014h,001h,046h,001h,0ddh,001h	; d8f6  ........h...F...
	defb 0ffh,001h,000h,0c0h,01eh,001h,003h,001h,008h,001h,017h,001h,028h,001h,062h,001h	; d906  ............(.b.
	defb 0bbh,001h,0e7h,001h,0d0h,001h,090h,001h,060h,001h,090h,001h,06ch,001h,0d2h,001h	; d916  ........`...l...
	defb 07ch,001h,0f1h,001h,000h,020h,060h,003h,063h,001h,067h,001h,06fh,002h,07fh,001h	; d926  |.... `.c.g.o...
	defb 00bh,001h,03bh,001h,0fbh,006h,000h,0c0h,0d0h,001h,0dch,001h,0dfh,006h,006h,003h	; d936  ..;.............
	defb 0c6h,001h,0e6h,001h,0f6h,002h,0feh,001h,000h,020h,07fh,008h,0fbh,006h,0fah,001h	; d946  ......... ......
	defb 0f8h,001h,000h,0c0h,0dfh,006h,05fh,001h,01fh,001h,0feh,008h,000h,020h,07fh,004h	; d956  ......_...... ..
	defb 07eh,001h,07ch,001h,078h,001h,070h,001h,0f0h,001h,0c0h,001h,080h,001h,000h,0c5h	; d966  ~.|.x.p.........
	defb 00fh,001h,003h,001h,001h,001h,000h,005h,0feh,004h,07eh,001h,03eh,001h,01eh,001h	; d976  ..........~.>...
	defb 00eh,001h,000h,020h,070h,001h,060h,007h,000h,0d0h,00eh,001h,006h,007h,000h,020h	; d986  ... p.`........ 
	defb 060h,008h,000h,004h,001h,001h,003h,001h,00bh,001h,03bh,001h,000h,0c4h,080h,001h	; d996  `.........;.....
	defb 0c0h,001h,0d0h,001h,0dch,001h,006h,008h,000h,020h,060h,002h,061h,001h,063h,001h	; d9a6  ......... `.a.c.
	defb 067h,001h,06fh,002h,07fh,001h,07bh,001h,0fbh,007h,000h,0c0h,0deh,001h,0dfh,007h	; d9b6  g.o...{.........
	defb 006h,002h,086h,001h,0c6h,001h,0e6h,001h,0f6h,002h,0feh,001h,000h,020h,07fh,008h	; d9c6  ............. ..
	defb 0fbh,006h,0fah,001h,0f8h,001h,000h,0c0h,0dfh,006h,05fh,001h,01fh,001h,0feh,008h	; d9d6  .........._.....
	defb 000h,020h,07fh,005h,07eh,001h,07ch,002h,0f0h,001h,0c0h,001h,080h,001h,000h,0c5h	; d9e6  . ..~.|.........
	defb 00fh,001h,003h,001h,001h,001h,000h,005h,0feh,005h,07eh,001h,03eh,002h,000h,020h	; d9f6  ..........~.>.. 
	defb 078h,001h,070h,002h,060h,005h,000h,0d0h,01eh,001h,00eh,002h,006h,005h,000h,020h	; da06  x.p.`.......... 
	defb 060h,008h,000h,004h,001h,001h,003h,001h,00bh,001h,03bh,001h,000h,0c4h,080h,001h	; da16  `.........;.....
	defb 0c0h,001h,0d0h,001h,0dch,001h,006h,008h,000h,020h,060h,002h,061h,001h,063h,001h	; da26  ......... `.a.c.
	defb 067h,001h,06fh,002h,07fh,001h,07bh,001h,0fbh,007h,000h,0c0h,0deh,001h,0dfh,007h	; da36  g.o...{.........
	defb 006h,002h,086h,001h,0c6h,001h,0e6h,001h,0f6h,002h,0feh,001h,000h,020h,07fh,008h	; da46  ............. ..
	defb 0fbh,006h,0fah,001h,0f8h,001h,000h,0c0h,0dfh,006h,05fh,001h,01fh,001h,0feh,008h	; da56  .........._.....
	defb 000h,020h,07fh,005h,07eh,001h,07ch,002h,0f0h,001h,0c0h,001h,080h,001h,000h,0c5h	; da66  . ..~.|.........
	defb 00fh,001h,003h,001h,001h,001h,000h,005h,0feh,005h,07eh,001h,03eh,002h,000h,020h	; da76  ..........~.>.. 
	defb 078h,001h,070h,002h,060h,005h,000h,0d0h,01eh,001h,00eh,002h,006h,005h,000h,020h	; da86  x.p.`.......... 
	defb 09fh,001h,05bh,001h,020h,001h,02eh,001h,013h,001h,00ch,001h,00bh,001h,014h,001h	; da96  ..[. ...........
	defb 0ffh,001h,07ch,001h,0d2h,001h,02ch,001h,090h,001h,070h,001h,0a0h,001h,0d0h,001h	; daa6  ..|...,...p.....
	defb 000h,0c0h,0ffh,001h,03eh,001h,04bh,001h,034h,001h,009h,001h,00eh,001h,005h,001h	; dab6  ....>.K.4.......
	defb 002h,001h,0ffh,001h,0ddh,001h,046h,001h,014h,001h,068h,001h,0b0h,001h,090h,001h	; dac6  ......F...h.....
	defb 0e0h,001h,000h,020h,00bh,002h,017h,002h,037h,001h,057h,001h,03fh,001h,05fh,001h	; dad6  ... ....7.W.?._.
	defb 040h,001h,080h,001h,0a0h,001h,0b0h,001h,0d0h,001h,0f8h,001h,0f4h,001h,0f8h,001h	; dae6  @...............
	defb 000h,0c0h,004h,001h,005h,001h,00bh,001h,01bh,001h,037h,003h,03fh,001h,010h,001h	; daf6  ..........7.?...
	defb 090h,001h,0a8h,002h,0ech,001h,0eah,001h,0fch,001h,0fah,001h,000h,020h,03fh,001h	; db06  ............. ?.
	defb 05fh,001h,0bfh,001h,05fh,001h,0bfh,001h,007h,001h,000h,002h,0d4h,001h,0b8h,001h	; db16  _..._...........
	defb 0f3h,001h,0efh,001h,0dfh,001h,09fh,001h,03fh,001h,03eh,001h,000h,002h,0f8h,001h	; db26  ........?.>.....
	defb 0ffh,001h,0e7h,001h,0f9h,001h,07eh,001h,0ffh,001h,000h,001h,002h,001h,007h,001h	; db36  ......~.........
	defb 009h,001h,095h,001h,078h,001h,0abh,001h,051h,001h,007h,001h,00fh,001h,000h,001h	; db46  ....x...Q.......
	defb 01fh,002h,0bfh,002h,0ffh,003h,000h,001h,0ffh,005h,0feh,001h,0fch,001h,000h,001h	; db56  ................
	defb 0f8h,001h,0f0h,002h,0e0h,001h,0c0h,001h,000h,010h,007h,001h,00fh,001h,000h,001h	; db66  ................
	defb 01fh,001h,03fh,002h,07fh,001h,0ffh,003h,000h,001h,0ffh,005h,0feh,001h,0fch,001h	; db76  ..?.............
	defb 000h,001h,0f8h,001h,0f0h,002h,0e0h,001h,0c0h,001h,000h,010h,007h,001h,00fh,001h	; db86  ................
	defb 000h,001h,01fh,001h,03fh,002h,07fh,001h,0ffh,003h,000h,001h,0ffh,005h,0feh,001h	; db96  ....?...........
	defb 0fch,001h,000h,001h,0f8h,001h,0f0h,002h,0e0h,001h,0c0h,001h,000h,010h,003h,001h	; dba6  ................
	defb 007h,001h,000h,001h,00fh,001h,01fh,002h,03fh,001h,07fh,001h,0ffh,002h,000h,001h	; dbb6  ........?.......
	defb 0ffh,006h,0feh,001h,000h,001h,0fch,001h,0f8h,002h,0f0h,001h,0e0h,001h,000h,00ah	; dbc6  ................
	defb 001h,002h,000h,004h,080h,001h,040h,001h,0a1h,001h,0a2h,001h,0a9h,001h,02ah,001h	; dbd6  ......@.......*.
	defb 0d5h,001h,095h,001h,03dh,001h,0dfh,001h,03fh,001h,0fdh,001h,0deh,001h,03fh,001h	; dbe6  ....=...?.....?.
	defb 0ffh,002h,03fh,001h,0dfh,001h,0efh,001h,06fh,001h,0eeh,001h,075h,001h,0f6h,001h	; dbf6  ..?.....o...u...
	defb 0f7h,001h,0fch,001h,0f8h,001h,0fch,001h,0feh,002h,0fch,002h,0e0h,001h,000h,028h	; dc06  ...............(
	defb 01fh,001h,01eh,001h,00fh,001h,017h,001h,019h,001h,00eh,001h,000h,002h,07fh,001h	; dc16  ................
	defb 0f8h,001h,0f7h,001h,0fch,001h,0abh,001h,054h,001h,0b0h,001h,000h,001h,09ah,001h	; dc26  ........T.......
	defb 032h,001h,0a4h,001h,05ah,001h,084h,001h,004h,001h,002h,001h,001h,001h,0ffh,007h	; dc36  2...Z...........
	defb 000h,001h,0ffh,002h,0feh,001h,0fch,001h,0f0h,001h,0ffh,002h,000h,001h,080h,001h	; dc46  ................
	defb 000h,004h,0ffh,002h,000h,006h,0ffh,002h,000h,001h,003h,001h,007h,001h,01fh,001h	; dc56  ................
	defb 03fh,001h,0ffh,003h,000h,001h,0ffh,007h,000h,001h,0ffh,002h,0feh,001h,0fch,001h	; dc66  ?...............
	defb 0f0h,001h,0ffh,002h,000h,001h,080h,001h,000h,004h,0ffh,002h,000h,006h,0ffh,002h	; dc76  ................
	defb 000h,001h,001h,001h,003h,001h,007h,001h,00fh,001h,03fh,001h,0ffh,002h,000h,001h	; dc86  ..........?.....
	defb 0ffh,007h,000h,001h,0ffh,002h,0feh,001h,0fch,001h,0f0h,001h,0ffh,002h,000h,001h	; dc96  ................
	defb 080h,001h,000h,004h,0ffh,002h,000h,006h,0ffh,002h,000h,001h,001h,001h,003h,001h	; dca6  ................
	defb 00fh,001h,01fh,001h,07fh,001h,0ffh,002h,000h,001h,0ffh,007h,000h,001h,0ffh,003h	; dcb6  ................
	defb 0feh,001h,0f8h,001h,0ffh,002h,000h,001h,0c0h,001h,080h,001h,000h,003h,0ffh,002h	; dcc6  ................
	defb 000h,006h,0ffh,002h,000h,001h,001h,001h,000h,004h,0ffh,002h,001h,001h,054h,001h	; dcd6  ..............T.
	defb 0d2h,001h,0adh,001h,052h,001h,0a1h,001h,020h,001h,040h,001h,000h,001h,0ffh,001h	; dce6  ....R... .@.....
	defb 03fh,001h,0cfh,001h,03fh,001h,0d5h,001h,02ah,001h,00dh,001h,000h,001h,0f4h,001h	; dcf6  ?...?...*.......
	defb 0e0h,001h,0d0h,002h,0d8h,001h,038h,001h,030h,002h,000h,018h,0ffh,01ah,0fch,003h	; dd06  ......8.0.......
	defb 0f0h,003h,0ffh,002h,03fh,002h,038h,001h,010h,001h,020h,002h,0ffh,004h,070h,001h	; dd16  ....?.8... ...p.
	defb 020h,001h,050h,002h,0ffh,004h,0e1h,001h,040h,001h,0a0h,002h,0ffh,001h,0bfh,001h	; dd26   .P.....@.......
	defb 0ffh,001h,0bbh,001h,0bfh,001h,0afh,001h,01fh,001h,001h,001h,0ffh,007h,013h,001h	; dd36  ................
	defb 0ffh,0d1h,0f0h,001h,0fch,001h,0feh,002h,0ffh,004h,020h,001h,010h,001h,008h,001h	; dd46  .......... .....
	defb 007h,001h,000h,001h,080h,001h,0e0h,001h,0ffh,001h,050h,002h,060h,001h,0c7h,001h	; dd56  ..........P.`...
	defb 04fh,002h,05fh,001h,0ffh,001h,0a0h,001h,040h,001h,0e1h,001h,0ffh,004h,01fh,001h	; dd66  O._.....@.......
	defb 0afh,001h,0b7h,001h,0bfh,002h,0ffh,001h,0bfh,002h,0ffh,0c0h	; dd76  ............

; ----------------------------------------------------------------------
; DATOS suelto_DD82: 8 bytes que nadie usa
;   0xdd82..0xdd8a  (8 bytes)
DATA_suelto_DD82:
	defb 0f3h,03eh,055h,0d3h,0a8h,0c3h,000h,084h	; dd82  .>U.....

; ======================================================================
; CODIGO 0xdd8a..0xdd93  (9 bytes)
; ======================================================================


lee_un_puerto_de_la_palanca:		; El registro 14 del PSG
	out (0a1h),a		;dd8a   ; su valor
	ld a,00eh		;dd8c
	out (0a0h),a		;dd8e   ; elige el registro del PSG
	in a,(0a2h)		;dd90
	ret			;dd92   ; fin de lee_un_puerto_de_la_palanca

; ----------------------------------------------------------------------
; DATOS resto_DD93: Lo que hubiera en la memoria al grabar la cinta
;   0xdd93..0xdda0  (13 bytes)
DATA_resto_DD93:
	defb 0e1h,0fbh,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dd93  .............
