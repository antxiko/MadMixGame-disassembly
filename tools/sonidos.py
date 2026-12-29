#!/usr/bin/env python3
"""La musica y los sonidos: se ejecuta el motor de sonido del juego (0xC4EB), se apunta lo que escribe en el PSG y se sintetiza a su ritmo: una vez por
interrupcion, 50 por segundo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0xCDCB), (1, 0xCDFF), (2, 0xCE0C)]
ENTRADA = [(0, 0xCEF0), (1, 0xCEF7), (2, 0xCEFE)]
TABLA = 0x60FE
EFECTOS = {"come_una_bola": 0, "desentierra": 1, "flecha": 2, "se_transforma": 3, "disparo": 4, "repone_una_bola": 5, "entierra_una_bola": 6, "se_come_un_bicho": 7, "muere": 8, "puerta": 9, "coco": 11, "tras_morir": 13}
INI, FICHAS, CUENTAS, FIN, PON, TOCA = 0xC9BC, 0xC9C9, 0xCA53, 0xCA6A, 0xC4CC, 0xC4EB


def musica(voces, tope=50 * 900, una_vez=False, corta=None):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    g = P.menu()
    g.z.iff, g.z.sp = 0, 0xFDE8
    for v in range(3):
        g.llama(PON, a=v, de=0)
    for v, a in voces:
        g.llama(PON, a=v, de=a)
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        # por donde va cada voz y lo que le queda de nota; las envolventes van a la deriva y no cuentan para saber si se repite
        e = b"".join(bytes(g.mem[FICHAS + 46 * v + 2:FICHAS + 46 * v + 6]) for v in range(3)) + bytes(g.mem[0xCA61:FIN])
        if e in vistos:
            return out, vistos[e]
        vistos[e] = k
        if k == corta:
            return out, None
        if una_vez and k and not any(g.w(FICHAS + 46 * v + 2) or g.w(FICHAS + 46 * v + 4) for v in range(3)):
            return out, None
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    raise RuntimeError("no se repite")


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, fin=None):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fin or fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    # las tres voces dan vueltas de 2880, 192 y 3648 pasos: no vuelven a coincidir hasta los 18 minutos. Se corta a los 90 segundos
    pon("musica", *musica(MUSICA, corta=90 * HZ), fin=4.0)
    pon("entrada_de_la_fase", *musica(ENTRADA, una_vez=True))
    import formatos as F
    for n, k in EFECTOS.items():
        a = TABLA + 3 * k
        pon(n, *musica([(F.M[a], F.w(a + 1))], una_vez=True))


if __name__ == "__main__":
    main(sys.argv[1])
