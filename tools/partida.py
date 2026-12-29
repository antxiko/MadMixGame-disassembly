"""El juego en el emulador: el menu, una partida y cualquiera de las quince fases."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import INICIO, VUELTA, Maquina  # noqa: E402

MODO, DURA, FASE, COMIDAS, POR_COMER, VIDAS, PUNTOS, VUELTAS = 0x2C2D, 0x2C0E, 0x2C07, 0x2C08, 0x2C05, 0x2C27, 0x2C29, 0x2C2C
SITIO, MUERTE, CARGA_FASE, SONIDO = 0x2C02, 0x2C0F, 0x8F71, 0x6128
BASE = {}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def toca(g, *t, n=12, luego=10):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def _pon(k):
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    return g


def menu():
    if "menu" not in BASE:
        g = Maquina().carga(INICIO)
        BASE["g"] = g
        cuadros(g, 60)
        toca(g, "espacio", luego=60)                          # la portada espera una tecla
        BASE["menu"] = g.guarda()
    return _pon("menu")


def hasta(g, *pcs, tope=4000):
    for _ in range(tope):
        p = g.un_cuadro(*pcs)
        if p in pcs:
            return p
    raise RuntimeError("no llega: %04X" % g.pc)


def fase(k=1):
    """Al empezar esa fase, en la primera vuelta del programa"""
    n = "fase%d" % k
    if n not in BASE:
        g = menu()
        g.pulsa("0")
        hasta(g, CARGA_FASE)
        g.pulsa()
        g.mem[FASE] = k
        hasta(g, 0x90F2)
        g.pulsa("O")
        hasta(g, VUELTA)
        g.pulsa()
        BASE[n] = g.guarda()
    return _pon(n)


def vueltas(g, n):
    for _ in range(n):
        for _k in range(400):
            if g.un_cuadro(VUELTA) == VUELTA:
                break
        else:
            raise RuntimeError("se ha parado: %04X" % g.pc)
