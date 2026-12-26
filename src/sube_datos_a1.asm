; ==========================================================================
; CHICHEN ITZA - MSX (Dinamic) - lleva a su sitio el segundo trozo de la base de datos (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d000


; ======================================================================
; CODIGO 0xd000..0xd01e  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_a1:		; El segundo trozo de la base de datos, a 0x4000
	di			;d000
	ld a,(0e03fh)		;d001   ; las ranuras con toda la RAM (0xE03F)
	out (0a8h),a		;d004
	ld a,(0e03eh)		;d006   ; y las subranuras (0xE03E)
	ld (0ffffh),a		;d009
	ld hl,09000h		;d00c   ; donde ha cargado
	ld de,04000h		;d00f   ; donde va
	ld bc,04000h		;d012   ; cuanto: llega a 0x7FFF
	ldir		;d015   ; copia 16384 bytes
	ld a,(0e040h)		;d017   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;d01a
	ei			;d01c
	ret			;d01d

; ----------------------------------------------------------------------
; DATOS sobra: Lo que sobra
;   0xd01e..0xd021  (3 bytes)
DATA_sobra:
	defb 073h,06ah,0d0h	; d01e
