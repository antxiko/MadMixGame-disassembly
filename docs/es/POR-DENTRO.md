# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `4805c246179a74621168754407683992d5c7a01f` |
| Bytes en los listados | 49.510 |
| Código | 9.989 bytes |
| Datos, todos con nombre | 39.521 bytes |
| Instrucciones | 5.455, comentadas 4.173: el 76,5 % |

Reensamblados, los cinco listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y unos sesenta comentarios. El resto de los comentarios los escribe un programa nuestro a partir de esos nombres.

## Los listados

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft |
| `cargador.asm`, `ranuras.asm` | leen la cinta y buscan la RAM |
| `bajo.asm` | la portada, las reglas y casi todos los laberintos |
| `juego.asm` | el programa, los dibujos y la música |

![la presentación](../imagenes/presentacion.gif)

## Los laberintos

Cada uno es una rejilla de 32 losetas de ancho y entre 15 y 23 de alto. Hay **91 losetas distintas** de 16 por 16 puntos. Una tabla dice de cada una si es pared o qué pasa al pisarla, y otra, qué rutina se encarga.

## La ventana que se mueve

Mad Mix no se mueve de su sitio: **se mueve el laberinto**, de cuatro en cuatro puntos, unas diez veces por segundo. El MSX no sabe correr la pantalla él solo. El programa corre la imagen entera en la memoria, pinta solo la fila o la columna que entra, y la manda a la pantalla mientras no se ve.

## Dibujos que se dan la vuelta

Ningún personaje está dibujado mirando a la izquierda. Cuando hace falta, el programa **gira el dibujo allí mismo, en la memoria**, y apunta cómo ha quedado. Si el siguiente mira al otro lado, lo vuelve a girar.

## Bichos con dudas

En cada cruce, el fantasma mira por qué lado estás y una tabla de 128 casillas le dice por dónde tirar. A veces le hace caso y a veces no: lo decide el azar, y por eso no van todos en fila.

| En `bajo.asm` | |
|---|---|
| `mueve_a_mad_mix` (0x2CA0) | mover a Mad Mix |
| `segun_la_loseta` (0x2D0F) | mirar qué está pisando |
| `mueve_un_bicho` (0x5278) | por dónde tira un bicho |
| `mueve_los_que_reponen` (0x54A9) | los que reponen bolas |
| `mueve_los_que_entierran` (0x55C0) | los que las entierran |
| `prepara_la_fase` (0x5904) | preparar la fase: aquí falla la 14 |
| `quita_cocos` (0x5949) | quitar caras furiosas en la segunda pasada |
| `mira_el_truco` (0x5B35) | el truco de las vidas |

| En `juego.asm` | |
|---|---|
| `pinta_una_figura` (0x8440) | pintar una figura con su máscara |
| `gira_el_dibujo_de_lado` (0x86FA) | girar un dibujo en la memoria |
| `corre_la_ventana` (0x89AD) | correr el laberinto |
| `suma_puntos` (0x8D70) | sumar puntos, y BESTIA |
| `vuelta_de_la_partida` (0x9078) | una vuelta de la partida |
| `toca_la_musica` (0xC4EB) | la música |


## Comprobado

- El truco, la vida extra, BESTIA, la vuelta a la fase 1 y las caras que desaparecen.
- Qué fases escriben en el último byte de la memoria.
- Las bolas de cada fase, contadas en su laberinto.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos jugado una partida entera: a las fases y a las transformaciones se llega cambiando la memoria. Las ediciones inglesa e italianas las hemos comparado, no jugado. Y nadie ha oído estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `madmix.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
