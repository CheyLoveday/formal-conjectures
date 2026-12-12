# Each large subset forces a different prime outside the original number and the degree

Use any of the following starting populations, with the variable positive and at most $Y$ and $H>1$.

| Upper start $H$ | Fixed data | Requirement at odd degree $m$ |
|---|---|---|
| $1+B u^2$ | $B>0$ squarefree | $H_m$ cube-full |
| $a h^3$ | $a>0$ integral | $H_m$ cube-full and $H_m-1$ powerful |
| $h$ | none | $H_m$ cube-full |

As before $S=2H-1$, $H_m=H Q_m(S)^2=c_m h_m^3$ and $c_m$ is cube-free. All assertions hold within every fixed progression in the variable.

**Theorem.** There is an absolute $c>0$ such that, outside $o(Y)$ starting inputs for each choice of fixed data, one can specify at least
$$
k_0=\left\lfloor\exp\left(\frac{c\log Y}{(\log\log\log Y)^3}\right)\right\rfloor
$$
primes in $(Y^{0.08},Y^{0.10}]$ dividing every successful $m$. For **each** such $m$ there are at least
$$
2^{k_0}-k_0-1
$$
distinct primes $q>Y^{0.1}$ dividing $c_m$ with $q\nmid Hm$. Each occurs in $H_m$ to an even exponent at least four and nonzero modulo three.

The argument counts subsets of size at least two. The original primes are common to all successful degrees, while the final primes can vary with the degree. The [four-band estimate](forcing.md) and its [cubic and linear variants](cube-side.md) provide the common primes. Here we modify the last congruence and replace the final detection argument.

## Two auxiliary primes

First choose a prime $p\equiv1\bmod4$, $p>7$, which must divide $m$. Require $p\parallel H$ in the first and third rows and $p\parallel H-1$ in the second. We can achieve this for all but an arbitrarily small proportion of starts by using a **fixed finite pool** of possible $p$. Indeed take primes split completely in a fixed field containing $i$ and, in the first row, $\sqrt{-B}$, or in the second the roots of $aX^3-1$. Avoid the primes of $6Ba$ as applicable and those in the progression modulus. Complete splitting has positive prime density by [Chebotarev](https://math.mit.edu/classes/18.785/2021fa/LectureNotes28.pdf#page=8), hence the reciprocal sum diverges. Each event has probability at least $(p-1)/p^2$ by simple lifting. CRT makes the miss fraction at most the product of one minus those probabilities on the fixed product of prime squares. This product can be made arbitrarily small. No condition on any later prime has yet been imposed.

Fix one such $p$. Choose $b$ with $1<b<p-1$ and $b^2\equiv-1\bmod p$. We want another prime $\ell$, with $3\mid\ell-1$, and a primitive $p$-th root $z$ modulo $\ell$ such that
$$
2S\equiv-z-z^{-1}\pmod\ell,\qquad
U_b=\frac{1-z^b}{1-z}\quad\text{is a noncube modulo }\ell .
$$
In particular the first upper index of $\ell$ is $p$. We show that suitable $\ell$ again come from a set of positive prime density, with at least one allowed residue of our variable per $\ell$.

### Why the required residue exists

First use a complex primitive $p$-th root $z$ and put $K=\mathbb Q(z)$. The cyclotomic unit $U_b$ is a noncube in $K$. Otherwise $U_b=\beta^3$ with $\beta$ integral. For the automorphism $\sigma_3(z)=z^3$ we have $\beta^3\equiv\sigma_3(\beta)\bmod3$ (the integer ring is $\mathbb Z[z]$). Cubing gives $U_b^3\equiv\sigma_3(U_b)\bmod9$. On clearing denominators the difference has numerator
$$
(1-z^b)^3(1-z^3)-(1-z^{3b})(1-z)^3
=3(1-z^b)(1-z)(z-z^b)(1-z^{b+1}).
$$
All four factors after 3 are units at 3 because $b\not\equiv0,\pm1\bmod p$ and every $1-z^j$ with $p\nmid j$ has norm $p$. This is impossible.

Put $H_0=(1-z)(1-z^{-1})/4$. In the second row $H_0/a$ has valuation two at the prime $(1-z)$ above $p$, whereas $U_b$ is a unit. Their classes modulo cubes are independent. Pass to $F=\mathbb Q(\zeta_{12p})$, also adjoining $\sqrt B$ in the first row. The degree over $K$ is a power of two, so taking norms proves that no nontrivial combination becomes a cube.

By [Kummer theory](https://kskedlaya.org/cft/sec_Kummer_theory.html) there is an automorphism over $F$ multiplying a cube root of $U_b$ by a nontrivial cube root of unity and fixing a cube root of $H_0/a$ when required. Equivalently, after adjoining the latter cube root a cube root of $U_b$ is still missing. Otherwise it would be an eigenvector for the cyclic cubic group, hence an $F$-multiple of one of the three basis powers of the adjoined root, contradicting independence. Extend the automorphism to the normal closure over $\mathbb Q$. Chebotarev for its conjugacy class supplies a positive-density set of rational primes. Choose a prime above each with precisely this Frobenius. These primes split in $F$ since $F/\mathbb Q$ is Galois. Away from finitely many bad primes, reduction preserves the order of $z$ and the required cube and noncube tests, by the action of Frobenius on the three distinct cube roots.

Reducing $H_0$ supplies the target $H$ residue. In the cubic row $H_0/a$ is a cube, and the linear row is immediate. In the quadratic row put $w=-z$. Then $w$ and $B$ are squares in the residue field since $i,\sqrt B\in F$ and $z$ has odd order. Hence $u^2=(w-1)^2/(4Bw)$ is soluble. This proves the assertion about $\ell$.

For each fixed $p$ take a finite pool of such $\ell$ outside all earlier moduli. As each supplies at least one residue, the proportion missing all of them can again be made arbitrarily small by CRT. We are now in finitely many fixed progressions of the variable with a choice of $p,\ell,z$ valid throughout each. The pools are fixed before taking $Y$ large. Their allowed miss proportions can afterwards tend to zero.

## Forcing primes in the required class

Omit the primes of these fixed moduli throughout the four bands, in particular $p,\ell$. In the quadratic row take $M=8B$ and in the last band impose $r\equiv1\bmod MD$ and $r\equiv b\bmod p$. In the cubic and linear rows impose the congruences of [the cubic variant](cube-side.md) and also $r\equiv b\bmod p$. Here $D$ is the product of the selected third-band primes attached to $r$. These are reduced classes since $p$ was excluded from $D$ and the fixed multipliers. We do not require detection by the order in the quadratic case. Instead apply the [all-class prime estimate](https://math.dartmouth.edu/~carlp/PDF/paper95.pdf#page=10) as in the cubic variant, omitting one factor outside the fixed multiplier per relevant exception. The last modulus is now at most a fixed constant times $Y^{0.001}$, still below $Z^{0.02}$. Thus the lower constant for the mean per $D$ can depend on $p$ without changing the exponent in $k_0$. All other estimates, including the final period bound, are unchanged.

We obtain $k_0$ primes $r$ which must divide every successful $m$, each of first upper index $D_r>1$ supported on third-band primes. None of those factors equals $p$ or any selected $r$.

## A separate relation for every subset

Take $v$ to be the product of any $j\ge2$ of the selected primes. Then $pv\mid m$ for every successful $m$. For odd $d>1$ put
$$
\Phi_d(S)=\prod_{e\mid d}Q_e(S)^{\mu(d/e)}.
$$
For our divisors prime to three the [valuation formula](propagation.md#isolating-the-first-appearance-of-each-prime) shows that this is a positive integer. It contains at most one inherited prime, necessarily the largest factor of $d$, to exponent one. All its other primes have first upper index $d$.

For $d=pv$, cancellation **before reduction** at $\ell$ gives
$$
\Phi_{pv}(S)=\prod_{e\mid v}
\left(\frac{Q_e(T_p(S))}{Q_e(S)}\right)^{\mu(v/e)}.
$$
Indeed $Q_{pe}(S)=Q_p(S)Q_e(T_p(S))$ and the common $Q_p(S)$ cancels because $v>1$. Reducing it separately would divide by zero. Every prime factor of $v$ exceeds the fixed $\ell$ eventually, and $p\nmid v$. Thus all remaining numerators and denominators are units. The reduced numerator product is one, since $T_p(S)\equiv-1$ and $Q_e(-1)=(-1)^{(e-1)/2}e$ is multiplicative on odd $e$, while $v$ has at least two distinct factors.

In the denominator work additively in $\mathbb F_\ell^\times/(\mathbb F_\ell^\times)^3$. For $p\nmid e$ the identity
$$
Q_e(S)\equiv \frac{1-z^e}{(-z)^{(e-1)/2}(1-z)}\pmod\ell
$$
makes its class zero at $e\equiv\pm1\bmod p$ and $[U_b]$ at $e\equiv\pm b\bmod p$, since signs and powers of $z$ are cubes. A divisor of $v$ has the latter class exactly when its subset has odd size. Its total denominator class is
$$
\sum_{i\ {\rm odd}}\binom ji(-1)^{j-i}[U_b]
=(-1)^{j-1}2^{j-1}[U_b]\ne0 .
$$
Hence $\Phi_{pv}(S)$ is a noncube modulo $\ell$. The largest prime of $pv$ is a selected $r$ with $D_r\nmid pv$, so it cannot be inherited. Some new prime $q$ has nonzero class with exponent nonzero modulo three. Its first index is $pv$, and $q\equiv\pm1\bmod 2pv$.

If $q\nmid m$, its final depth is twice this exponent. Otherwise append $q$ to $v$ and repeat. Now $q\equiv\pm1\bmod p$, so pairing the denominator terms with and without $q$ makes their class zero. The numerator product is still one. The sole inherited prime is $q$ with exponent one and nonzero class. Therefore a new prime with nonzero class and exponent nonzero modulo three is required. All later appended primes are also $\pm1$ modulo $p$ and bigger than $\ell$ for large $Y$. The argument repeats on strictly increasing divisors of $m$ until a prime outside $Hm$ is obtained.

The first new prime already exceeds $Y^{0.1}$ since $v>Y^{0.16}$. Every appended prime is larger still. The first index of the terminal prime therefore recovers the original subset by retaining exactly the factors in $(Y^{0.08},Y^{0.10}]$. There are $2^{k_0}-k_0-1$ such subsets. This proves the theorem, including distinctness and persistence. The depth requirement still permits an exponent of two in the unsquared connector.

## Counting all nonempty divisors

There is an optional strengthening. Add $r\equiv1\bmod\ell$ to the final congruences. The prime $\ell$ is fixed, outside the other fixed multipliers and omitted from $D$. The same estimates apply. Let $\mathcal R$ be the resulting common set of $k_0$ primes. For each successful $m$ we now have at least
$$
\prod_{r\in\mathcal R}(1+v_r(m))-1
$$
distinct primes of $c_m$ above $Y^{0.08}$ outside $Hm$.

Indeed take **any** nontrivial $v\mid\prod_{r\in\mathcal R}r^{v_r(m)}$. The numerator product for a pure prime power is $\pm r$, now a cube modulo $\ell$. For other $v$ it is one. The denominator class is
$$
(-1)^{\Omega(v)-1}2^{\omega(v)-1}[U_b],
$$
where $\Omega$ counts with multiplicity. Only the top two exponents of each prime enter. Lowering any one exponent toggles the parity, giving the formula by summing the signs on the odd half. The largest prime of $pv$ still cannot be inherited. All primes of $v$ exceed $\ell$ and $p$ eventually, so the reduced factors are units. The first new prime and any appended primes are $\pm1\bmod p$, whereas every selected $r$ is $b\bmod p$. Thus projecting the final first index onto the selected primes recovers $v$ with exponents. This works also for singletons, where the first new prime may be in the final band. For products with at least two distinct selected primes we keep the stronger $Y^{0.1}$ threshold.

## A direct control on the cancellation

Take $p=5$, $\ell=61$, $z=9$, $b=2$. The class of $U_b=10$ is nonzero. The [reconstruction](subsets.py) uses a square start with $u=3300660695836486077619669608052$ and $H=1+u^2$. The primes 5, 13 and 17 all have depth one in $H$. Both 13 and 17 have residue $\pm b$ modulo 5, which gives the same parity calculation. Their first indices are one, so neither is inherited at the mixed index $5\cdot13\cdot17$. Here $Q_5(S)$ vanishes modulo 61. Cancelling first gives $\Phi_{1105}(S)\equiv16$ and $\Phi_{1105\cdot4421}(S)\equiv1$ modulo 61. The first index of 4421 is 1105 and that of 39081641 is $1105\cdot4421$.

| Degree | Depth at 4421 | Depth at 39081641 |
|---:|---:|---:|
| 1105 | 2 | 0 |
| 4885205 | 4 | 2 |
| 21597491305 | 6 | 2 |

Thus 4421 disappears from the coefficient at the last degree and 39081641 remains. Its depth of two defeats cube-fullness. These are [exact checks on an integer input](subsets.json), independent of the asymptotic choices. A control at $\ell=31$ demonstrates the need for care with singletons. At $S\equiv22\bmod31$ the contributions at $p=5,r=7$ cancel in the cubic quotient.
