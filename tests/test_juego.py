"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402


def entra(k, pasada=0):
    """La fase k recien preparada, en esa pasada al juego"""
    g = P.menu()
    g.pulsa("0")
    P.hasta(g, P.CARGA_FASE)
    g.pulsa()
    g.mem[P.FASE], g.mem[P.VUELTAS], g.mem[0xFFFF] = k, pasada, 0xC3
    P.hasta(g, 0x90F2)
    return g


class Fases(unittest.TestCase):
    def test_solo_la_14_toca_el_ultimo_byte(self):
        self.assertEqual([k for k in range(1, 16) if entra(k).mem[0xFFFF] != 0xC3], [14])

    def test_los_cocos_se_acaban(self):
        for k in range(1, 16):
            n = []
            for v in range(3):
                g = entra(k, v)
                f = F.ficha(k)["filas"]
                n.append(sum(x & 127 == 0x3C for x in g.mem[E.MAPA + 96:E.MAPA + 96 + 32 * f]))
            self.assertEqual((n[1], n[2]), (n[0] // 2, 0), k)

    def test_tras_la_15_la_1(self):
        g = P.fase(15)
        g.pon(P.COMIDAS, bytes(g.mem[P.POR_COMER:P.POR_COMER + 2]))
        P.hasta(g, P.CARGA_FASE)
        self.assertEqual((g.mem[P.FASE], g.mem[P.VUELTAS]), (1, 1))

    def test_la_vida_extra(self):
        for k, n in ((1, 3), (2, 4)):
            g = P.fase(k)
            g.pon(P.COMIDAS, bytes(g.mem[P.POR_COMER:P.POR_COMER + 2]))
            P.hasta(g, 0x8FD4)
            self.assertEqual(g.mem[P.VIDAS], n, k)


class Reglas(unittest.TestCase):
    def test_el_truco(self):
        g = P.menu()
        P.hasta(g, 0x5AF4)
        P.cuadros(g, 60)
        P.toca(g, "ESC", "STOP", n=40)
        self.assertEqual(g.mem[0x909A], 0)

    def test_las_vidas(self):
        for resta, quedan in ((1, 2), (0, 3)):
            g = P.fase(1)
            g.mem[0x909A], g.mem[P.MUERTE] = resta, 0x28
            P.hasta(g, 0x8FD4)
            self.assertEqual(g.mem[P.VIDAS], quedan)

    def lo_que_pasa(self, clase, modo):
        """Mad Mix parado y un bicho encima: (muere, puntos)"""
        g = P.fase(5)
        E.pon(g, 17, 3)
        for i in range(3):
            E.bicho(g, 0, i, 4, 28)
        g.mem[P.MODO], g.mem[P.DURA] = modo, 200
        g.mem[0x2BFC], g.mem[0x2BFD] = 1, 1                   # que haya uno de cada
        E.bicho(g, 1, 0, 4, 28)
        E.bicho(g, 2, 0, 4, 28)
        E.bicho(g, clase, 0, 17, 3)
        P.vueltas(g, 1)
        return g.mem[P.MUERTE] > 0, g.w(P.PUNTOS) - g.mem[P.COMIDAS]

    def test_quien_mata_a_quien(self):
        self.assertEqual([self.lo_que_pasa(c, 0)[0] for c in range(3)], [True, False, True])
        self.assertEqual([self.lo_que_pasa(c, 1) for c in range(3)], [(False, 4), (False, 6), (False, 0)])
        self.assertEqual([self.lo_que_pasa(c, 2) for c in range(3)], [(False, 4), (False, 6), (False, 6)])
        self.assertEqual([self.lo_que_pasa(c, 3)[0] for c in range(3)], [True, False, True])

    def test_bestia(self):
        """Desde diez mil cientos, el marcador escribe BESTIA: el texto de 0x8DF0"""
        for p, texto in ((9998, 0x8DE9), (9999, 0x8DF0)):
            g = P.fase(1)
            g.z.iff = 0
            g.pon(P.PUNTOS, [p & 255, p >> 8])
            for a in range(0x8DE9, 0x8DF6):
                g.leida[a] = 0
            g.llama(0x8D70, hl=1)
            self.assertEqual(bool(g.leida[0x8DF1]), texto == 0x8DF0)


if __name__ == "__main__":
    unittest.main()
