#!/usr/bin/env python3
"""La pagina del COMBATE (docs/THE-COMBAT.md y docs/es/EL-COMBATE.md) y su imagen de las curvas.

Datos medidos: las tablas por nivel son el sector 0x7E del disco 1 (el titulo 0x2313 lo deja en la VRAM 0x0EA00 y
el motor 0x3589 lo copia a 0xD700 cuando lo necesita): vida maxima por RANK (motor 0x34C4, tabla en +0x00 con el
RANK desde 1), experiencia para el nivel siguiente (palabras en +0x3F, la misma para RANK, STR, DEF y SPD: motor
0x34DA, 0x34EE, 0x34FE, 0x350E), STR (+0xC2), DEF (+0x103) y SPD (+0x144) por su nivel. Las curvas: formatos.curvas
y tools/curvas_png.py.

Uso: python tools/combate_web.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import curvas_png                       # noqa: E402
import directorio as D                  # noqa: E402

NIVELES = 63


def tablas():
    """[(nivel, vida, experiencia, STR, DEF, SPD)] de los niveles 1-63."""
    t = D.sector(D.disco(1), 0x7E)
    return [(n, t[n - 1], t[0x3F + 2 * n] | t[0x40 + 2 * n] << 8, t[0xC2 + n], t[0x103 + n], t[0x144 + n])
            for n in range(1, NIVELES + 1)]


INTRO = {
    "es": """# El combate

Al empezar un combate, la partida cambia de pantalla: el **c&oacute;digo del combate** (0x8000-0xB7FF)
estaba aparcado en la VRAM y el motor lo intercambia con la RAM (motor 0x1024), y la tabla de enemigos de la zona
pasa de la VRAM 0x19E00 a 0xAE00. Es un combate **por turnos**: el jugador elige ATTACK, METAL, DRUG, OPTION o
ESCAPE, y el enemigo est&aacute; hecho de **16 partes** que encajan los golpes por separado (32 bytes cada una en
la ficha del enemigo, en 0xC800 o 0xCA40: hasta dos enemigos a la vez).

## Las cuentas: un int&eacute;rprete de coma flotante

Las cuentas del combate no son c&oacute;digo Z80 suelto: el combate lleva un **peque&ntilde;o int&eacute;rprete**
(combate 0x9475 `cuenta`). Cada `call cuenta` va seguido de una orden de 2 bytes con cuatro nibbles: el registro
destino, los dos operandos y la operaci&oacute;n. Hay **16 registros de coma flotante** en 0xD6A0 (4 bytes: una
mantisa de 16 bits con signo y un exponente) y 9 operaciones: 0 suma, 1 resta, 2 copia, 3 multiplica, 4 divide,
5 aplica una funci&oacute;n, 6 compara, 7 lee 3 bytes de la memoria y 8 los escribe. El combate tiene
{ordenes} de estas &oacute;rdenes.

La operaci&oacute;n 5 aplica una de las **16 funciones** de la tabla 0x988A: no son f&oacute;rmulas sino
**curvas de puntos** (x, y en 1/256) que el combate interpola en recta entre punto y punto (0x985E); antes del
primero vale su y, y pasado el &uacute;ltimo, la y del &uacute;ltimo. Diez se usan; la 0, la 1 y la 4 son la
misma curva, y la 0, 1, 4, 10, 12 y 13 no las pide ninguna orden. Encima de cada una, la rutina que la usa:

![Las 16 curvas del combate]({pre}imagenes/combate/curvas_es.png)

- **El uso del arma** (curva 3, combate 0x8778 `arma_uso`): cada disparo suma un uso al arma (sin pasar de
  65.535) y su porcentaje de manejo es la curva 3 de usos / 256, por 100.
- **El acierto** (curvas 11, 14 y 15, 0x8871 `acierto_calcula`, 0x8957 `acierto_cuenta`, 0x890D
  `acierto_por_tabla`): entran la fuerza (STR) del que dispara, su arma y la diferencia con las dos primeras
  palabras de la ficha del enemigo.
- **El da&ntilde;o a las partes** (curvas 2 y 6, 0x8BB0 `dano_todas`, 0x8DA8): se reparte por las 16 partes.
- **La defensa** (curva 2, 0x93B6 `defensa_cuenta`): con la DEF, (+15) / 16.
- **La velocidad** (curvas 5 y 9, 0x8F3E `velocidad_suma`, 0x8FA4 `velocidad_c`): el primer byte del arma m&aacute;s
  SPD.

El **azar** del combate (0x9443) mezcla el registro R del Z80 con una cuenta y con **bytes del propio programa**:
lee un byte del cartucho en 0x4000 + (A + cuenta) y lo gira.

## Los niveles

Gillian tiene cuatro niveles que suben por separado: el **RANK** (que da la vida m&aacute;xima), **STR**
(fuerza), **DEF** (defensa) y **SPD** (velocidad), en 0xCE80-0xCE8B con su experiencia. Las tablas son el sector
0x7E del disco 1: el t&iacute;tulo lo deja en la VRAM y el motor lo copia a 0xD700 cada vez que mira un valor
(0x3589). La experiencia que pide el nivel siguiente es **la misma tabla para los cuatro**. Con el RANK 1, vida
16, STR 4, DEF 2 y SPD 4: lo que ense&ntilde;a la pantalla del combate al empezar.

| Nivel | Vida (RANK) | Experiencia para el siguiente | STR | DEF | SPD |
|---|---|---|---|---|---|
""",
    "en": """# The combat

When a fight starts, the game changes screen: the **combat code** (0x8000-0xB7FF) was parked in the
VRAM and the engine swaps it with the RAM (motor 0x1024), and the zone's enemy table goes from VRAM 0x19E00 to
0xAE00. It is a **turn-based** fight: the player chooses ATTACK, METAL, DRUG, OPTION or ESCAPE, and the enemy is
made of **16 parts** that take the hits separately (32 bytes each in the enemy record, at 0xC800 or 0xCA40: up to
two enemies at once).

## The sums: a floating-point interpreter

The combat's arithmetic is not loose Z80 code: the combat carries a **small interpreter** (combat 0x9475
`cuenta`). Every `call cuenta` is followed by a 2-byte order with four nibbles: the destination register, the two
operands and the operation. There are **16 floating-point registers** at 0xD6A0 (4 bytes: a signed 16-bit
mantissa and an exponent) and 9 operations: 0 add, 1 subtract, 2 copy, 3 multiply, 4 divide, 5 apply a function,
6 compare, 7 read 3 bytes from memory and 8 write them. The combat has {ordenes} of these orders.

Operation 5 applies one of the **16 functions** of table 0x988A: they are not formulas but **curves of points**
(x, y in 1/256) that the combat interpolates in a straight line between points (0x985E); before the first one
it is its y, and past the last one, the last y. Ten are used; 0, 1 and 4 are the same curve, and 0, 1, 4, 10, 12
and 13 are asked for by no order. Above each one, the routine that uses it:

![The 16 combat curves]({pre}imagenes/combate/curvas_en.png)

- **Gun use** (curve 3, combat 0x8778 `arma_uso`): every shot adds a use to the gun (up to 65,535) and its
  handling percentage is curve 3 of uses / 256, times 100.
- **Hitting** (curves 11, 14 and 15, 0x8871 `acierto_calcula`, 0x8957 `acierto_cuenta`, 0x890D
  `acierto_por_tabla`): the strength (STR) of the shooter, the gun and the difference with the first two words of
  the enemy record go in.
- **Damage to the parts** (curves 2 and 6, 0x8BB0 `dano_todas`, 0x8DA8): it is spread over the 16 parts.
- **Defence** (curve 2, 0x93B6 `defensa_cuenta`): with DEF, (+15) / 16.
- **Speed** (curves 5 and 9, 0x8F3E `velocidad_suma`, 0x8FA4 `velocidad_c`): the gun's first byte plus SPD.

The combat's **randomness** (0x9443) mixes the Z80's R register with a counter and with **bytes of the program
itself**: it reads a byte of the cartridge at 0x4000 + (A + counter) and rotates it.

## The levels

Gillian has four levels that rise separately: the **RANK** (which gives the maximum life), **STR** (strength),
**DEF** (defence) and **SPD** (speed), at 0xCE80-0xCE8B with their experience. The tables are sector 0x7E of disk
1: the title leaves it in the VRAM and the engine copies it to 0xD700 every time it looks a value up (0x3589).
The experience the next level asks for is **the same table for all four**. At RANK 1, life 16, STR 4, DEF 2 and
SPD 4: what the combat screen shows at the start.

| Level | Life (RANK) | Experience for the next | STR | DEF | SPD |
|---|---|---|---|---|---|
""",
}


def ordenes():
    n = 0
    for m in ("combate", "pagina1_d1"):
        for ln in open(os.path.join(RAIZ, "src", "sds_%s.asm" % m), encoding="utf-8"):
            if "Orden del interprete (0x9475)" in ln and ln.startswith("; DATOS"):
                n += 1
    return n


def main():
    d = os.path.join(RAIZ, "docs", "imagenes", "combate")
    os.makedirs(d, exist_ok=True)
    for idioma in ("es", "en"):
        curvas_png.main(os.path.join(d, "curvas_%s.png" % idioma), idioma)
    filas = tablas()
    n = ordenes()
    for idioma, ruta, pre in (("en", "docs/THE-COMBAT.md", ""), ("es", "docs/es/EL-COMBATE.md", "../")):
        mil = (lambda v: f"{v:,}".replace(",", ".")) if idioma == "es" else (lambda v: f"{v:,}")
        out = INTRO[idioma].format(pre=pre, ordenes=n)
        out += "\n".join("| %d | %d | %s | %d | %d | %d |" % (nv, vi, mil(ex), s, de, sp)
                         for nv, vi, ex, s, de, sp in filas) + "\n"
        with open(os.path.join(RAIZ, ruta), "w", encoding="utf-8", newline="\n") as f:
            f.write(out)
        print(ruta, n, "ordenes")
    return 0


if __name__ == "__main__":
    sys.exit(main())
