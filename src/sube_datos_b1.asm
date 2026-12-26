; ==========================================================================
; CHICHEN ITZA - MSX (Dinamic) - lleva a su sitio el segundo trozo de la base de datos (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0bfe1


; ======================================================================
; CODIGO 0xbfe1..0xbfff  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_b1:		; El resto de la base de datos, a 0x4000
	di			;bfe1
	ld a,(0e03fh)		;bfe2   ; las ranuras con toda la RAM (0xE03F)
	out (0a8h),a		;bfe5
	ld a,(0e03eh)		;bfe7   ; y las subranuras (0xE03E)
	ld (0ffffh),a		;bfea
	ld hl,09000h		;bfed   ; donde ha cargado
	ld de,04000h		;bff0   ; donde va
	ld bc,02fe1h		;bff3   ; cuanto: llega justo al final que dice la cabecera (0x6FE1)
	ldir		;bff6   ; copia 12257 bytes
	ld a,(0e040h)		;bff8   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;bffb
	ei			;bffd
	ret			;bffe

; ----------------------------------------------------------------------
; DATOS sobra: Lo que sobra
;   0xbfff..0xc001  (2 bytes)
DATA_sobra:
	defb 085h,09eh	; bfff
