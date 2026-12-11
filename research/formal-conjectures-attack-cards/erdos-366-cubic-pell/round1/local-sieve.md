# The complete local test for the coefficient equation

Let $A,B$ be coprime positive integers. The equation

$$B V^3-A U^3=1$$

has a solution in $\mathbb Z_\ell$ with both coordinates nonzero for every prime $\ell$ if and only if the following tests all pass.

1. Test the equation modulo 9 and modulo 7.
2. For each prime $p\equiv1\pmod3$ dividing $A$, require $B$ to be a cube modulo $p$. For each such $p$ dividing $B$, require $A$ to be a cube modulo $p$.

A positive real point exists for every $A,B$ by choosing $U>0$ and taking a real cube root.

**Necessity.** Reduce a solution modulo 9, 7, and each coefficient prime. In the cross-prime condition $-1$ and inverses are themselves cubes or preserve the set of cubes, so the two owners give the stated tests.

**Sufficiency at 3.** A 3-adic unit is a cube exactly when it is $\pm1$ modulo 9. Indeed, $(1+3t)^3=1+9(t+3t^2+3t^3)$ and $t+3t^2+3t^3$ has derivative 1 modulo 3 and reduces to $t$ modulo 3. Hensel's lemma and a sign change give all the required units. A solution modulo 9 has at least one unit term, so choose an integral lift of the opposite coordinate, making it nonzero. The remaining cube is a unit with its prescribed class modulo 9, hence lifts. This proof also covers $3\mid AB$.

**Coefficient primes away from 3.** The opposite coefficient times a unit cube must give $1$ or $-1$. Cubing permutes the residue units when $p\equiv2\pmod3$, and the cross-prime condition covers $p\equiv1\pmod3$. The derivative with respect to the unit coordinate is nonzero modulo $p$. Choose a nonzero lift for the other coordinate and apply Hensel's lemma.

**Primes away from $3AB$.** When $p\equiv2\pmod3$, take one coordinate zero modulo $p$ and solve for the other. At $p=7$ the direct test gives a root with a nonzero partial derivative. For the other primes $p\ge11$, the projective cubic $B V^3-A U^3=Z^3$ is smooth since its partial derivatives have no common projective zero. It is geometrically integral: a reducible smooth plane cubic would have two components meeting by Bézout. It has genus one. The Hasse–Weil bound for smooth curves gives at least $p+1-2\sqrt p>3$ rational points. At most three lie on $Z=0$. An affine point has at least one unit coordinate, and its partial derivative gives a Hensel lift with both coordinates nonzero. This use of the curve bound allows a genus-one curve before any rational point has been selected. [Hasse–Weil bound, Corollary 3.6](https://www.ctnt-summer.math.uconn.edu/wp-content/uploads/sites/1632/2020/06/Notes__Curves_over_Finite_Fields_Final.pdf#page=8)

**Matched controls.**

| $A$ | $B$ | Sole failing place | Verification |
|---:|---:|---:|---|
| $17^2$ | $2^4$ | 7 | Both coefficients are 2 modulo 7, whose nonzero cubes are $\pm1$. At 9 use $A\equiv1$. |
| $3^2$ | $2^5$ | 3 | $B\equiv5\pmod9$ and $A\equiv0\pmod9$. At 7, $U=1,V=-1$ works. |
| $13^2$ | $17^4$ | 13 | $B\equiv9\pmod{13}$ whereas the cube units are $1,5,8,12$. At 7 use $A\equiv1$, and at 9 use $B\equiv1$. |

**Uniform limit of local tests.** For every prime $p>11$, take $A=p^2$ and $B=1$. For each place choose $U$ nonzero and sufficiently divisible by its residue characteristic. The value $1+p^2 U^3$ has a cube root $V$ by the arguments above. This gives local solutions with both coordinates nonzero for an unbounded family of genuine coefficient allocations. A proof for all primes must use an additional global condition.
