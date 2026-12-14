# The complementary cubic at the sole lower defect 23

**At every height, a candidate must have $c>10000$ and $b>1000$. The degree-23 output then has $N+1>10^{435}$.**

For a [fully marked predecessor away from 23](../round1/argument.md), write
$$
6h^3-1=23b^3t^2,\quad 6\mid h,\quad 23\nmid bt,
\qquad t=cw^3,\quad Y=bw^2
$$
with all integers positive, $b$ squarefree and $c$ cube-free. Then
$$
6h^3-23c^2Y^3=1.
$$
Conversely a positive solution with $6\mid h$ and $23\nmid cY$ gives exactly one such predecessor. Assign the odd prime exponents of $Y$ to the squarefree part $b$ and take the positive square root $w$ of $Y/b$. There is no coprimality requirement among $b,w,c$. This is a different projection from the [earlier squareclass bound](../../closure-followup/round3/argument.md), which bounds $b$ only.

## Necessary tests at every height

A coefficient $c$ is prime to 138, and every prime of $c$ admits 6 as a cube since it divides $6h^3-1$. Also $Y$ is prime to 6. Reducing modulo 9, the equation gives $5c^2Y^3=-1$. Here $Y^3=\pm1$, and only $c^2=7$ with $Y^3=1$ works. Thus $c\equiv4,5\bmod9$.

The [joint character test](ray.md) couples the class modulo 3 to the quadratic prime over 23. It eliminates a limiting fraction $68/81$ of **prime** coefficients passing those basic tests. The [common-unit test](joint-ray.md) also remembers which prime ideal over each prime of $c$ actually divides $ha-1$. For a single global solution the remaining unit exponent must work at all of these primes. For example, at $c=1813$ two places require different exponents and jointly exclude the coefficient.

The last small test uses the same decomposition $ha-1=\delta\epsilon^j\beta^3$ in $\mathbb Z[a]$, $a^3=6$. At the three roots $3,5,6$ of the defining polynomial modulo 7, the three reductions must work with a common $h\bmod7$. Test all seven residues and all cubes, including zero. This test includes $7\mid c$. It never divides by a generator.

| Through $c=10000$ | Remaining |
|---|---:|
| Cube-free | 8,319 |
| Prime to 138 | 3,147 |
| Residue $4,5\bmod9$ | 1,051 |
| 6 a cube at each prime of $c$ | 565 |
| Modulo 3 in the pure cubic field | 294 |
| Quadratic prime above 23 | 116 |
| Common unit exponent | 63 |
| Simultaneous roots above 7 | 54 |

## Integral step

For the 54 remaining coefficients, solve the binary cubic $6h^3-23c^2Y^3=1$ in signed integers. It is irreducible since the valuation at 23 of $23c^2/6$ is one. The [short calculation](fast.py) uses the pinned [certified Thue solver](../../p23/integral-descent/round4/exhaust.gp) with [PARI's unconditional setting](https://pari.math.u-bordeaux.fr/dochtml/html/Polynomials_and_power_series.html#thueinit). All answer indices are checked. On changing the coefficients the solver must recover both $5^3-31\cdot2^2=1$ and $6\cdot6^3-1295=1$. The first attempt to prepare a longer GP input inserted an extra blank line, which the row-count check rejected. The retained writer uses a single line break.

[All 54 solution lists](fast.json) are empty. The two changed-coefficient controls succeed. Consequently the cube-free part $c$ must exceed 10,000 independently of $b$ and $w$. Combining with the earlier exclusion $b\le1000$ on this **same** predecessor gives
$$
H>23\cdot1000^3\cdot10000^2=23\cdot10^{17}.
$$
For $S=2H-1$ one has $z=S+\sqrt{S^2-1}>4H-3$. Thus
$$
N+1=\frac{z^{23}+z^{-23}+2}{4}>
\frac{(92\cdot10^{17}-3)^{23}}4>10^{435}.
$$
This bound is specific to the degree-23 coefficient-six predecessor. It does not apply to an arbitrary pair in #366.

A [separate count](estimate.md) applies to arbitrary $b,t$ with no cutoff on either coefficient. It bounds the number of these predecessors with $h\le Z$ by $O(Z^{3/5}/(\log(2Z))^{1/3})$. It cannot establish that the set is empty.
