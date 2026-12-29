# Mad Mix Game - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Mad Mix Game** (Topo Soft, 1988) para MSX, una cinta.

- **100 %** del binario explicado: 9.989 bytes de código y 39.521 de datos con nombre; ni un byte sin asignar.
- **76,5 %** de las instrucciones comentadas, 559 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Vidas infinitas, una fase firmada y otra que puede colgar el juego: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Los quince laberintos, enteros: [LAS FASES](docs/es/LAS-FASES.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/MadMixGame-disassembly/es/>
(en inglés: <https://antxiko.github.io/MadMixGame-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `madmix.tsx` (sha1 `4805c246...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
