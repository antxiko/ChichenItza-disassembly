; ==========================================================================
; CHICHEN ITZA - MSX (Dinamic) - lleva a su sitio el primer trozo de la base de datos, igual en las dos caras
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cf00


; ======================================================================
; CODIGO 0xcf00..0xcf1e  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_0:		; Los primeros 0x3F00 bytes de la base de datos, a 0x0100
	di			;cf00
	ld a,(0e03fh)		;cf01   ; las ranuras con toda la RAM (0xE03F)
	out (0a8h),a		;cf04
	ld a,(0e03eh)		;cf06   ; y las subranuras (0xE03E)
	ld (0ffffh),a		;cf09
	ld hl,09000h		;cf0c   ; donde ha cargado
	ld de,00100h		;cf0f   ; donde va
	ld bc,03f00h		;cf12   ; cuanto: llega a 0x3FFF
	ldir		;cf15   ; copia 16128 bytes
	ld a,(0e040h)		;cf17   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;cf1a
	ei			;cf1c
	ret			;cf1d

; ----------------------------------------------------------------------
; DATOS sobra: Lo que sobra
;   0xcf1e..0xcf21  (3 bytes)
DATA_sobra:
	defb 0ffh,0b7h,0c9h	; cf1e
