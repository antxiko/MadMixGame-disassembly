#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402

GRUPOS = {"mad_mix": range(0, 7), "con_poder": range(7, 12), "hipopotamo": (16, 17, 18, 19, 20, 21, 22), "excavadora": (13, 14, 15), "tanque": (23,), "nave": (12,), "fantasma": range(27, 33),
          "fantasma_asustado": range(33, 37), "el_que_repone": (37, 38, 39), "el_que_entierra": range(45, 54), "muerte": range(40, 45), "explosion": (57, 58, 59, 60, 61, 62, 54, 55, 56)}
PIEZAS = {"bola": 0x2D, "bola_enterrada": 0x30, "flecha": 0x33, "coco": 0x3C, "hipopotamo": 0x3D, "excavadora": 0x3E, "normal": 0x3B}


def dibuja(i, s=1):
    return pantalla.a_imagen(np.asarray(i, np.uint8), s).convert("RGB")


def fase(k):
    """El laberinto entero, con el color que le toca"""
    m = F.mapa(k)
    p = np.vstack([np.hstack([F.loseta(n) for n in f]) for f in m])
    return np.where(p, 1, F.color(k)).astype(np.uint8)


def tira(figs, s=4, hueco=6, fondo=5):
    al = max(f.shape[0] for f in figs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in figs) + hueco), fondo, np.uint8)
    x = hueco
    for f in figs:
        d = o[4:4 + f.shape[0], x:x + f.shape[1]]
        d[f != 255] = f[f != 255]
        x += f.shape[1] + hueco
    return dibuja(o, s)


def en_color(n):
    f = F.figura(n)
    return np.where(f == 1, 1, np.where(f == 0, 15, 255)).astype(np.uint8)


def portada():
    p = np.unpackbits(np.frombuffer(bytes(F.M[0x10ED:0x28ED]), np.uint8).reshape(768, 8, 1), axis=2)
    t, im = F.M[0x10AC:0x10BC], np.zeros((192, 256), np.uint8)
    for k in range(768):
        a = F.M[0x28F0 + k]
        h = a >> 3 & 8
        f, c = k // 32 * 8, k % 32 * 8
        im[f:f + 8, c:c + 8] = np.where(p[k], t[a & 7 | h], t[a >> 3 & 7 | h]) if a else 1
    return im


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-24s %s" % (n, im.size), flush=True)
    pon("pantalla_carga", dibuja(portada(), 2))
    for k in range(1, 16):
        im = dibuja(fase(k))
        pon("fase_%d" % k, im.resize((im.width * 2, im.height * 2), 0))
        pon("fase_%d_peq" % k, im)
    for n, g in GRUPOS.items():
        pon(n, tira([en_color(k) for k in g]))
    for n, k in PIEZAS.items():
        pon("pieza_" + n, dibuja(np.where(F.loseta(k), 1, 10), 4))


if __name__ == "__main__":
    main(sys.argv[1])
