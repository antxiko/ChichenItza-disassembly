#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Chichén Itzá'
EDITOR = 'Dinamic'
ANIO = 1992
REPOSITORIO = 'https://github.com/antxiko/ChichenItza-disassembly'
SHA1 = '78c25d631fca4f72e0963c389d0365c2ec77ef60'
TAM = 91719
CODIGO = 8267
DATOS = 83452
RUTINAS = 654
INSTRUCCIONES = 4224
COMENTARIOS = 1738


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Chich&eacute;n Itz&aacute;</em> es un juego de Aventuras AD de 1992 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Chich&eacute;n Itz&aacute;</em> is a 1992 Aventuras AD game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Chich&eacute;n Itz&aacute; - desensamblado comentado',
        'claim': 'El final de la trilog&iacute;a maya: ocho apariciones que piden cada una lo suyo, y una pir&aacute;mide con el '
                 'infierno debajo. Aqu&iacute; est&aacute; <b>el mapa de las dos partes para moverse por &eacute;l</b>, con sus '
                 '104 localidades y sus textos, y <b>la soluci&oacute;n entera</b>, 474 &oacute;rdenes. Y <b>una firma '
                 'escondida</b> en la pantalla de carga, pintada en negro sobre negro.',
        'ficha': ['Aventuras AD - <b>1992</b>',
                  'direcci&oacute;n de <b>Andr&eacute;s Samudio</b>',
                  'programa de <b>Juan Manuel Medina</b>',
                  'gr&aacute;ficos de <b>Paco Zarco</b> y <b>Carlos Marqu&eacute;s</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 partes</b>, con clave',
                  'Volcado <b>78c25d63...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada pantalla la dibuja <b>el propio juego</b>, ejecutado '
                 'en un emulador nuestro, llev&aacute;ndolo a cada localidad.'},
 'en': {'titulo': 'Chich&eacute;n Itz&aacute; - commented disassembly',
        'claim': 'The end of the Mayan trilogy: eight apparitions, each with its own request, and a pyramid with hell '
                 'underneath. Here is <b>a map of both parts to move around</b>, with its 104 places and their texts translated, '
                 'and <b>the whole solution</b>, 474 orders. And <b>a hidden signature</b> in the loading screen, painted black '
                 'on black.',
        'ficha': ['Aventuras AD - <b>1992</b>',
                  'directed by <b>Andr&eacute;s Samudio</b>',
                  'program by <b>Juan Manuel Medina</b>',
                  'graphics by <b>Paco Zarco</b> and <b>Carlos Marqu&eacute;s</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 parts</b>, with a password',
                  'Dump <b>78c25d63...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every screen is drawn by <b>the game itself</b>, '
                 'run on an emulator of ours and taken to each place.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how to talk to it, and what you can carry',
   'c&oacute;mo se le habla, y lo que se puede llevar'),
  ('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'both parts, step by step',
   'las dos partes, paso a paso'),
  ('THE-APPARITIONS.html',
   'LAS-APARICIONES.html',
   'The apparitions',
   'Las apariciones',
   'what each god wants, and the clues in the stones',
   'qu&eacute; quiere cada dios, y las pistas de las piedras')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden signature, WOHO and the byte that breaks other copies',
   'la firma escondida, WOHO y el byte que rompe otras copias')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the same program as two other adventures, byte for byte',
   'el mismo programa que otras dos aventuras, byte a byte')]]

VIEJAS = {}

LOGOTIPO = 'carga.png'
