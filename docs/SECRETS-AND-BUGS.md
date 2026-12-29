# Secrets and bugs

## Infinite lives

Stay on the menu touching nothing until the **credits** come up. Then press **ESC and STOP together**. The screen flashes red, the menu returns, and from then on you never lose a life.

![the cheat](imagenes/truco.gif)

*Checked with the keys.* Inside, the one that is taken from your lives becomes a zero.

## Stage 11 is signed

[![stage 11](imagenes/fase_11_peq.png)](imagenes/fase_11.png)

You do not notice it while playing, because you only see a piece. But whole:

- the **arrows** spell **MAD MIX**;
- the **walls** spell **R G R** across and **R P A** downwards, sharing the first R.

R.P.A. is Roberto P. Acebes, the artist. R.G.R. must be Rafael Gomez, the programmer. *The first is in the credits; R.G.R. is what we believe: the second R does not appear anywhere.*

## Stage 14 can hang the game

[![stage 14](imagenes/fase_14_peq.png)](imagenes/fase_14.png)

It is the tallest stage of all. The program copies each maze to the end of the memory, and this one **reaches the very last byte** (0xFFFF). On an MSX that byte may not be memory, but the switch that chooses which cartridge or which RAM is visible. On the models where it is, preparing the stage pulls the floor from under the program.

On the rest nothing happens, which is probably why nobody saw it. **It is in every edition**, the English one included. In 2013 **Manuel Pazos** fixed it by changing six bytes.

*We checked that stage 14 is the only one that writes there, and which the six bytes are. We have not seen it hang: our emulator is one of those that do not fail.*

## BESTIA

When you reach a million points, the counter stops and tells you what you are: **BESTIA**, "beast".

![the counter](imagenes/bestia.gif)

*He was given 999,800 points and ate the next two dots.*

## If you finish it

There is no ending. After stage 15 comes stage 1 again, but **with half the angry faces**. Go round once more and **there are none left**. *Checked in all fifteen stages.*

## The Pepsi Challenge

In Britain US Gold released it as *Mad Mix Game - The Pepsi Challenge*. In the texts, BESTIA becomes BRUTE and ESTAS FRITO is just GAME OVER. It has a misprint, RIGTH, and keeps the cheat and the stage 14 bug.

In Italy it came with magazines under other names: **Mad Eater** (C16-MSX 26), **Pick New Pac** (Hyper MSX 3), **Astropac** (Hit Parade MSX 14) and **Holly Pop** (Edigamma). All of them carry the cheat and the bug inside.

## Leftovers

- A test loader (at 0x64AB) that copied the title picture from somewhere else: from before the game was on tape.
- Calls to change the border colour at each step of the painting, which is how you measure how long it takes. The routine was left empty (0x8889).
