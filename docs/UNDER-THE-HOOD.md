# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `4805c246179a74621168754407683992d5c7a01f` |
| Bytes in the listings | 49,510 |
| Code | 9,989 bytes |
| Data, all of it named | 39,521 bytes |
| Instructions | 5,455, 4,173 of them commented: 76.5% |

Reassembled, the five listings give back **the whole tape, byte for byte**.

The names of the routines, variables and data were written by hand, and so were some sixty comments. The rest of the comments are written by a program of ours from those names. The listings are in Spanish.

## The listings

| | |
|---|---|
| `topo.asm` | the Topo Soft intro |
| `cargador.asm`, `ranuras.asm` | they read the tape and find the RAM |
| `bajo.asm` | the title picture, the rules and nearly all the mazes |
| `juego.asm` | the program, the drawings and the music |

![the intro](imagenes/presentacion.gif)

## The mazes

Each one is a grid 32 tiles wide and between 15 and 23 high. There are **91 different tiles** of 16 by 16 dots. One table says of each whether it is a wall or what happens when you step on it, and another, which routine takes care of it.

## The moving window

Mad Mix never leaves his place: **the maze moves**, four dots at a time, about ten times a second. The MSX cannot scroll the screen by itself. The program shifts the whole image in memory, paints only the row or column coming in, and sends it to the screen while it is not being drawn.

## Drawings that turn round

No character is drawn looking left. When one is needed, the program **flips the drawing right there, in memory**, and notes how it was left. If the next one looks the other way, it flips it back.

## Creatures with doubts

At each junction the ghost looks at which side you are on, and a table with 128 entries tells it where to go. Sometimes it obeys and sometimes it does not: chance decides, and that is why they do not all march in a line.

| In `bajo.asm` | |
|---|---|
| `mueve_a_mad_mix` (0x2CA0) | moving Mad Mix |
| `segun_la_loseta` (0x2D0F) | looking at what he steps on |
| `mueve_un_bicho` (0x5278) | which way a creature goes |
| `mueve_los_que_reponen` (0x54A9) | those that put dots back |
| `mueve_los_que_entierran` (0x55C0) | those that bury them |
| `prepara_la_fase` (0x5904) | preparing the stage: here is where 14 fails |
| `quita_cocos` (0x5949) | removing angry faces on the second round |
| `mira_el_truco` (0x5B35) | the lives cheat |

| In `juego.asm` | |
|---|---|
| `pinta_una_figura` (0x8440) | painting a figure with its mask |
| `gira_el_dibujo_de_lado` (0x86FA) | flipping a drawing in memory |
| `corre_la_ventana` (0x89AD) | scrolling the maze |
| `suma_puntos` (0x8D70) | adding points, and BESTIA |
| `vuelta_de_la_partida` (0x9078) | one turn of the game |
| `toca_la_musica` (0xC4EB) | the music |


## Checked

- The cheat, the extra life, BESTIA, the return to stage 1 and the faces that vanish.
- Which stages write to the last byte of memory.
- The dots in each stage, counted in its maze.

**Not checked:** we have not tried it on a real MSX, or with a joystick. We have not played one whole game through: the stages and the transformations are reached by changing the memory. We compared the English and Italian editions, we did not play them. And nobody has listened to these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `madmix.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
