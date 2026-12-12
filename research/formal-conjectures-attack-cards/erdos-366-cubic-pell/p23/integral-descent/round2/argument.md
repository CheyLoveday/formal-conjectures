# The locally marked lower squareclass has no integral lift

**Theorem.** For $B=84824271791$ the only integral solutions with $h>0$ of
$$
6h^3-1=B u^2
$$
are $(h,u)=(2418,1),(2418,-1)$. In particular there is no positive $h$ with $6h^3-1=23(7\cdot526858831)^3 t^2$ for integral $t$.

The [descent](../round1/argument.md) represents all points up to conjugation by one of two integral trace cubics $T(x,y)=1$. The [direct calculation](solve.gp) calls PARI/GP 2.17.3 with `thue(thueinit(P,1),1)` on each dehomogenisation $P=T(x,1)$. The [documented nonzero flag](https://pari.math.u-bordeaux.fr/dochtml/html/Polynomials_and_power_series.html#thueinit) requests unconditional certification. This solves the binary homogeneous equation over all integer pairs, with no height limit or GRH assumption. It returns [one solution](solve.jsonl) at $s=0$, namely $(1,0)$, and no solution at $s=4$. The zero second coordinate is essential. Inserting the solution into the recovery forms gives $K=2418$ and $U=1$. Both signs check in the original equation. An [independent change of basis and inverse](transformed.md) puts the surviving solution off both axes. The two computations share PARI's complete Thue solver. There is also an elementary obstruction to the second orientation for $3\mid h$.

## Application to the same endpoints

For any upper half $H=6h^3$, put $L=H-1$ and $X=4H-2$. The lower endpoint at degree 23 is $L F(-X)^2$ with $F(X)=Q_{23}(X/2)$. At every $p\mid L$ one has $-X\equiv-2\pmod p$, hence $F(-X)\equiv F(-2)=-23\pmod p$. On the squareclass $B=23b_0$ with $b_0=7\cdot526858831$, any powerful lower endpoint therefore requires $b_0\mid u$. Neither sign qualifies. In fact each surviving unmarked solution gives lower depth one at **both** primes. The same depths persist through any number of further degree-23 steps.

This excludes the entire lower squareclass at every height for $H=6h^3$, with **no restriction on the upper kernel**. In particular it settles the [previous simultaneous local example](../../coefficient-six/round3/matched-adele.md), even though each completion admits a marked point preserving both reference squareclasses. The distinct local choices cannot come from one integral $h$. No argument here requires the upper-kernel prime certificate. Other lower squareclasses and other upper coefficients still require separate arguments.
