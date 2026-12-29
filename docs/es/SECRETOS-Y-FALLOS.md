# Secretos y fallos

## Vidas infinitas

Quédate en el menú sin tocar nada hasta que salgan los **créditos**. Entonces pulsa **ESC y STOP a la vez**. La pantalla da un destello rojo, vuelve el menú y desde ese momento no se pierden vidas.

![el truco](../imagenes/truco.gif)

*Comprobado con las teclas.* Por dentro, el uno que se resta a las vidas pasa a ser un cero.

## La fase 11 está firmada

[![la fase 11](../imagenes/fase_11_peq.png)](../imagenes/fase_11.png)

Jugando no se nota, porque solo ves un trozo. Pero entera:

- con las **flechas** está escrito **MAD MIX**;
- con las **paredes**, **R G R** a lo ancho y **R P A** hacia abajo, que comparten la primera R.

R.P.A. es Roberto P. Acebes, el grafista. R.G.R. tiene que ser Rafael Gómez, el programador. *Lo primero lo dicen los créditos; lo de R.G.R. es lo que creemos: la segunda R no sale en ningún sitio.*

## La fase 14 puede colgar el juego

[![la fase 14](../imagenes/fase_14_peq.png)](../imagenes/fase_14.png)

Es la fase más alta de todas. El programa copia cada laberinto al final de la memoria, y este **llega hasta el último byte** (0xFFFF). En un MSX ese byte puede no ser memoria, sino el mando que elige qué cartucho o qué RAM se ve. En los modelos en que lo es, al preparar la fase el programa se queda sin suelo.

En los demás no pasa nada, y seguramente por eso nadie lo vio. **Está en todas las ediciones**, también en la inglesa. En 2013 **Manuel Pazos** lo arregló cambiando seis bytes.

*Hemos comprobado que la fase 14 es la única que escribe ahí, y cuáles son los seis bytes. No la hemos visto colgarse: nuestro emulador es de los que no fallan.*

## BESTIA

Al llegar al millón de puntos, el marcador deja de contar y te lo dice: eres un **BESTIA**.

![el marcador](../imagenes/bestia.gif)

*Se han dado 999.800 puntos y se han comido las dos bolas siguientes.*

## Si lo acabas

No hay final. Tras la 15 vuelve la 1, pero **con la mitad de las caras furiosas**. Y si das otra vuelta entera, **no queda ninguna**. *Comprobado en las quince fases.*

## The Pepsi Challenge

En Inglaterra lo publicó US Gold como *Mad Mix Game - The Pepsi Challenge*. En los textos, BESTIA pasa a ser BRUTE y ESTAS FRITO se queda en GAME OVER. Lleva una errata, RIGTH, y conserva el truco y el fallo de la 14.

En Italia salió en revistas con otros nombres: **Mad Eater** (C16-MSX 26), **Pick New Pac** (Hyper MSX 3), **Astropac** (Hit Parade MSX 14) y **Holly Pop** (Edigamma). Todas llevan dentro el truco y el fallo.

## Restos

- Un cargador de pruebas (en 0x64AB) que copiaba la portada desde otro sitio: de cuando el juego no estaba aún en cinta.
- Llamadas para cambiar el color del borde en cada paso del pintado, que es como se mide lo que tarda. La rutina se quedó vacía (0x8889).
