"""Los formatos del juego, leidos de los binarios de work/: losetas, mapas de las fases y figuras."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")
M = bytearray(65536)                                          # la memoria, como queda al cargar
for _m, _o in (("bajo", 0x1000), ("juego", 0x8400)):
    with open(os.path.join(W, _m + ".raw"), "rb") as _f:
        _d = _f.read()
    M[_o:_o + len(_d)] = _d
FICHAS, LOSETAS, CLASES, FIGURAS, ANCHO = 0x59A9, 0xB940, 0x8EC7, 0x91C3, 32


def w(a):
    return M[a] | M[a + 1] << 8


def ficha(k):
    """La de la fase k, de 1 a 15"""
    a = FICHAS + 20 * k
    n = "mapa arriba abajo".split()
    f = {x: w(a + 2 * i) for i, x in enumerate(n)}
    f.update(zip("filas extra fantasmas reponen entierran dura suelo".split(), M[a + 6:a + 13]))
    f.update(casa=w(a + 13), sitio=w(a + 15), color=M[a + 17], bolas=w(a + 18))
    return f


def mapa(k):
    """Las losetas de la fase entera, con las tres filas de arriba y las tres de abajo"""
    f = ficha(k)
    b = [M[a:a + n] for a, n in ((f["arriba"], 96), (f["mapa"], ANCHO * f["filas"]), (f["abajo"], 96))]
    return np.frombuffer(bytes(b"".join(b)), np.uint8).reshape(-1, ANCHO) & 127


def loseta(n):
    a = LOSETAS + 32 * int(n)
    return np.unpackbits(np.frombuffer(bytes(M[a:a + 32]), np.uint8).reshape(16, 2), axis=1)


def color(k):
    """El del laberinto en el MSX: 0x8961"""
    return M[0x8978 + (ficha(k)["color"] >> 3 & 15)]


def figura(n):
    """24 x 24. 1 dibujo, 0 fondo, 255 transparente"""
    a = w(FIGURAS + 4 * n)
    d = np.frombuffer(bytes(M[a:a + 144]), np.uint8).reshape(24, 6)
    m, p = np.unpackbits(d[:, :3], axis=1), np.unpackbits(d[:, 3:], axis=1)
    return np.where(p, 1, np.where(m, 255, 0)).astype(np.uint8)
