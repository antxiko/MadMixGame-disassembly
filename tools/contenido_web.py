#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Mad Mix Game'
EDITOR = 'Topo Soft'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/MadMixGame-disassembly'
SHA1 = '4805c246179a74621168754407683992d5c7a01f'
TAM = 49510
CODIGO = 9989
DATOS = 39521
RUTINAS = 559
INSTRUCCIONES = 5455
COMENTARIOS = 4173


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Mad Mix Game</em> es un juego de Topo Soft de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Mad Mix Game</em> is a 1988 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Mad Mix Game - desensamblado comentado',
        'claim': 'El comecocos con mala leche de Topo Soft. Con <b>los quince laberintos enteros</b>, uno de ellos <b>firmado '
                 'por sus autores</b>, <b>vidas infinitas</b> con dos teclas y una fase que <b>puede colgar el juego</b>.',
        'ficha': ['Topo Soft - <b>1988</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>4805c246...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Mad Mix Game - commented disassembly',
        'claim': "Topo Soft's bad-tempered Pac-Man. With <b>all fifteen mazes whole</b>, one of them <b>signed by its "
                 'authors</b>, <b>infinite lives</b> with two keys, and a stage that <b>can hang the game</b>.',
        'ficha': ['Topo Soft - <b>1988</b>', '<b>one</b> player', '<b>tape</b>', '<b>MSX</b>, 64 KB', 'Dump <b>4805c246...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, tiles and lives', 'teclas, losetas y vidas'),
  ('THE-STAGES.html', 'LAS-FASES.html', 'The stages', 'Las fases', 'the fifteen mazes, whole', 'los quince laberintos, enteros'),
  ('THE-CHARACTERS.html',
   'LOS-PERSONAJES.html',
   'The characters',
   'Los personajes',
   'you, your disguises and the creatures',
   't&uacute;, tus formas y los bichos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'a tune and thirteen effects',
   'una m&uacute;sica y trece efectos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the cheat, the signature and stage 14',
   'el truco, la firma y la fase 14')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
