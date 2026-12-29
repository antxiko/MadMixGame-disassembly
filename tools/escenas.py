#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


COCO, HIPO, EXCAVADORA, NORMAL = 0x3C, 0x3D, 0x3E, 0x3B
MAPA = 0xFC60


def pon(g, fila, col):
    """Mad Mix en esa loseta del mapa"""
    g.pon(P.SITIO, [(4 * col - 0x18) & 127, (4 * fila - 0x10) & 127])
    g.llama(0x8C34)


def loseta(g, fila, col, n):
    g.mem[MAPA + 32 * fila + (col & 31)] = n


def bicho(g, clase, i, fila, col):
    """El bicho i de esa clase (0 fantasma, 1 repone, 2 entierra), en esa loseta"""
    a = (0x511C, 0x549B, 0x5588)[clase] + 7 * i
    g.pon(a, [4 * col, 4 * fila])
    g.pon(a + 4, [0, 0])


def anda(c, *pasos):
    """pasos: (teclas, cuadros)"""
    for t, n in pasos:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina()
    g.carga(0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xDDA0, 0xE1)
    c.guarda(r)
    P.BASE.clear()


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g)
    c.cuadros(60)
    g.pulsa("3")
    c.cuadros(25)
    g.pulsa()
    c.cuadros(40)
    for t in ("espacio", "Q", "A", "O", "P", "H"):
        g.pulsa(t)
        c.cuadros(12)
        g.pulsa()
        c.cuadros(45)
    c.guarda(r)


@graba("creditos")
def creditos(r):
    g = P.menu()
    P.hasta(g, 0x5AE9)
    c = Camara(g)
    c.cuadros(260)
    c.guarda(r)


@graba("truco", "nada: se pulsan ESC y STOP en los creditos")
def truco(r):
    g = P.menu()
    P.hasta(g, 0x5AF4)
    c = Camara(g)
    c.cuadros(100)
    g.pulsa("ESC", "STOP")
    c.cuadros(40)
    g.pulsa()
    c.cuadros(80)
    print("   lo que se resta:", g.mem[0x909A])
    c.guarda(r)


def demostracion(n):
    @graba("demo_%d" % (n + 1))
    def f(r):
        g = P.menu()
        g.pulsa("4")
        for _ in range(n + 1):
            P.hasta(g, 0x6088)
            g.pulsa()
            if _ < n:
                P.hasta(g, 0x604F, tope=20000)
        c = Camara(g)
        for _ in range(28 * 50):
            if c.cuadros(1, 0x604F, 0x60C5) in (0x604F, 0x60C5):
                break
        c.guarda(r)


for _n in range(4):
    demostracion(_n)


@graba("empieza")
def empieza(r):
    g = P.menu()
    g.pulsa("0")
    P.hasta(g, P.CARGA_FASE)
    g.pulsa()
    c = Camara(g)
    c.cuadros(230)
    anda(c, (("O",), 20), (("A",), 60), (("P",), 150), (("O",), 60))
    c.guarda(r)


def forma(nombre, pieza, cuantos, clase=0):
    @graba(nombre, "se pone la pieza al lado de Mad Mix y los bichos en su camino")
    def f(r):
        g = P.fase(5)
        g.mem[0x909A] = 0
        fila, col = 9, 6
        for x in range(32):                                   # un pasillo largo de la fase 5, con todas sus bolas
            pass
        pon(g, 17, 3)
        loseta(g, 17, 4, pieza)
        for i in range(cuantos):
            bicho(g, 0, i, 17, 8 + 2 * i)
        c = Camara(g)
        c.cuadros(20)
        anda(c, (("P",), 260), (("O",), 200))
        print("   forma %d, puntos %d" % (g.mem[P.MODO], g.w(P.PUNTOS)))
        c.guarda(r)


forma("coco", COCO, 3)
forma("hipopotamo", HIPO, 3)


@graba("excavadora", "se pone una loseta de excavadora al lado y seis bolas enterradas")
def excavadora(r):
    g = P.fase(5)
    pon(g, 17, 3)
    loseta(g, 17, 4, EXCAVADORA)
    for x in range(5, 11):
        loseta(g, 17, x, 0x30)
    loseta(g, 17, 11, NORMAL)
    for i in range(3):
        bicho(g, 0, i, 4, 20)
    c = Camara(g)
    c.cuadros(20)
    anda(c, (("P",), 230), (("O",), 200))
    c.guarda(r)


@graba("tanque", "se pone a Mad Mix encima del carril")
def tanque(r):
    g = P.fase(4)
    g.mem[0x909A] = 0
    pon(g, 7, 6)
    bicho(g, 0, 0, 10, 8)
    c = Camara(g)
    c.cuadros(20)
    for t in ("A", "A", "Q", "A"):
        for _ in range(4):
            anda(c, ((t, "espacio"), 10), ((t,), 10))
    c.guarda(r)


@graba("nave", "se pone a Mad Mix en la entrada de la nave")
def nave(r):
    g = P.fase(2)
    g.mem[0x909A] = 0
    pon(g, 15, 8)
    for i in range(3):
        bicho(g, 0, i, 9, 6 + 3 * i)
    c = Camara(g)
    for t in ("P", "O", "P", "O"):
        for _ in range(4):
            anda(c, ((t, "espacio"), 10), ((t,), 10))
    c.guarda(r)


@graba("puerta", "se pone a Mad Mix junto a una puerta")
def puerta(r):
    g = P.fase(3)
    pon(g, 12, 8)
    c = Camara(g)
    c.cuadros(20)
    anda(c, (("P",), 110), (("O",), 130), (("P",), 110))
    c.guarda(r)


@graba("repone", "se deja un tramo sin bolas y se suelta alli al bicho")
def repone(r):
    g = P.fase(3)
    pon(g, 8, 16)
    for i in range(5):
        bicho(g, 0, i, 4, 28)
    c = Camara(g)
    for x in range(32):
        n = g.mem[MAPA + 32 * 6 + x]
        if n & 127 in (0x2D, 0x2E, 0x2F):
            loseta(g, 6, x, 0x3F | 0x80)
    g.llama(0x8C34)
    bicho(g, 1, 0, 6, 12)
    c.cuadros(330)
    c.guarda(r)


@graba("entierra", "se suelta al bicho en un tramo con bolas")
def entierra(r):
    g = P.fase(5)
    pon(g, 17, 10)
    for i in range(3):
        bicho(g, 0, i, 4, 28)
    bicho(g, 2, 0, 17, 6)
    c = Camara(g)
    c.cuadros(330)
    c.guarda(r)


@graba("muere", "se deja una vida y se pone un fantasma al lado")
def muere(r):
    g = P.fase(1)
    g.mem[P.VIDAS] = 0
    c = Camara(g)
    c.cuadros(20)
    f, x = (g.mem[P.SITIO + 1] + 0x10) & 127, (g.mem[P.SITIO] + 0x18) & 127
    g.pon(0x511C, [x + 8 & 127, f])
    for _ in range(600):
        if c.cuadros(1, 0x8F54) == 0x8F54:
            break
    c.guarda(r)


@graba("bestia", "se dan 999.800 puntos")
def bestia(r):
    g = P.fase(1)
    g.pon(P.PUNTOS, [0x0D, 0x27])
    g.llama(0x8D70, hl=1)
    c = Camara(g)
    c.cuadros(30)
    anda(c, (("P",), 130))
    c.guarda(r)


@graba("extra", "se da la fase 1 por acabada")
def extra(r):
    g = P.fase(1)
    g.pon(P.COMIDAS, bytes(g.mem[P.POR_COMER:P.POR_COMER + 2]))
    P.hasta(g, P.CARGA_FASE)
    c = Camara(g)
    c.cuadros(200)
    c.guarda(r)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
