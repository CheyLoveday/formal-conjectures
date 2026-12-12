# From a cube-full upper half or an arbitrary starting pair

Write $H>1$, $S=2H-1$ and $H_m=H Q_m(S)^2=c_m h_m^3$ for odd $m$, with $c_m$ cube-free. A **joint success** means $H_m-1$ powerful and $H_m$ cube-full.

**Theorem.** Fix any positive integer $a$. Let $H=a h^3$ with $1\le h\le Y$, $H>1$. For all but $o_a(Y)$ inputs, there is a set of at least
$$
K_0(Y)=\exp\left(\frac{c_0\log Y}{(\log\log\log Y)^3}\right)
$$
distinct primes in $(Y^{0.08},Y^{0.10}]$ dividing every odd degree giving a joint success. Every such degree has at least $2K_0(Y)$ prime factors of $c_m$ above $Y^{0.08}$, including at least $K_0(Y)$ outside $Hm$. Here $c_0>0$ is an absolute constant. The same conclusions hold for the **linear** parametrisation $H=h>1$, in which case it suffices to require just $H_m$ cube-full.

This includes $a=6$. In that family cube-fullness at the start is equivalent to $6\mid h$. All conclusions persist in any fixed progression. A set of zero density may contain all remaining candidates.

## A cubic residue test independent of the lower squareclass

For odd $d$ coprime to 21, $Q_e(S)$ is a unit modulo 7 for every $e\mid d$. If $S\equiv-1$ use $Q_e(-1)=\pm e$. Otherwise write $w+w^{-1}=2S$ over $\mathbb F_{49}$, so the order of $w$ divides 6 or 8. We have $(S+1)Q_e(S)^2=T_e(S)+1$, which could vanish only at $w^e=-1$. Since $e$ is coprime to 24 this would require $w=-1$.

Suppose $d$ has at least two distinct prime factors and one of them, $\ell$, is 1 modulo 8. Then
$$
\prod_{e\mid d} Q_e(S)^{\mu(d/e)}\equiv\pm1\pmod 7.
$$
At $S\equiv-1$ this follows from $\prod_{e\mid d}e^{\mu(d/e)}=1$, by cancelling each prime valuation against the divisors involving another prime. Otherwise $\ell\equiv\pm1\bmod6$ and $\ell\equiv1\bmod8$ imply $T_{\ell e}(S)=T_e(S)$ modulo 7. Thus $Q_{\ell e}(S)/Q_e(S)=\pm1$ there. Pair the nonzero Möbius terms at the two adjacent exponents of $\ell$ to conclude. The hypothesis matters. At $d=55$ the product is 3 modulo 7 for $S\equiv2$. [All seven residues and repeated-prime tests](cube-orders.json)

The cubes in $\mathbb F_7^\times$ are $\{\pm1\}$. In the [first-index argument](propagation.md#starting-at-a-prime-first-seen-later) take labels in $\mathbb F_7^\times/\{\pm1\}$ instead of ideal classes. Specifically suppose $r\equiv2\bmod7$ first occurs at degree $D>1$ prime to 21, with $v_r(Q_D(S))=1$, and $D$ has a factor $\ell\equiv1\bmod 8$. Assume $D\mid m$ and $H_m$ cube-full, so $r\mid m$. For each $1\le j\le v_r(m)$ start at $d=Dr^j$. Its inherited contribution is $r$ to exponent one. The displayed product forces a new prime with nontrivial label to exponent nonzero modulo three. If that prime divides $m$, append it and repeat. None of the appended primes can be 3 or 7, by the rank bound and the unit calculation. All the divisors retain $\ell$ and at least two prime factors. The argument therefore continues until the new prime is outside $Hm$. As before the count including $r$ is at least
$$
v_r(m)+\mathbf 1_{3\nmid 2+2v_r(m)}\ge2.
$$
For many $r$ with their $D$ supported below the final band, disjointness follows from the first prime factor in or above that band. This proof uses no fixed imaginary quadratic field.

## Producing the necessary primes

Here are the changes to the [four-band proof](forcing.md). Keep its notation $L,t,T$ and omit primes dividing $42a$ or the fixed progression modulus.

1. **Initial primes.** For $H=a h^3$ use $p\parallel H-1$. The lower half after lifting is $(H-1)Q_m(-S)^2$, so a joint success requires $p\mid m$. The polynomial $a x^3-1$ has $\kappa=1$ or 2 irreducible factors over $\mathbb Q$. Outside finitely many primes its number of roots equals the fixed-point count of Frobenius on the three distinct roots. This follows by reducing the roots in a splitting field, excluding primes of degree drop, ramification or collision. The average fixed-point count over the Galois group is the number of orbits, by counting pairs of a root and a stabilising element. By [Chebotarev](https://math.mit.edu/classes/18.785/2021fa/LectureNotes28.pdf#page=8) and partial summation the mean number of hits through $U$ is $(2\kappa+o(1))\log T$, using simple lifting as before. In the linear case take $p\parallel H$ instead, with $\kappa=1$, so only upper success is needed. The variance is $O(\log T)$ by the same CRT estimate. Select exactly $\lfloor1.6\log T\rfloor$ hits. The sum of candidate weights is at most $T^5$ in both cases.
2. **Later primes.** Use the single reduced class
   $q\equiv1\bmod 8d$, $q\equiv2\bmod 3$, $q\equiv2\bmod7$,
   with $d$ prime to 21. For a primitive $w$ of order $2d$ the condition is $H=(w+1)^2/(4w)$ modulo $q$. Each inverse pair gives one nonzero residue $h$, since cubing is bijective for these primes. The derivative of $2S$ is $12a h^2$ at such a root, or 4 in the linear case. Thus the exact probability of first occurrence at $d$ with one connector factor is $\varphi(d)(q-1)/(2q^2)$. Different $d$ remain mutually exclusive at one prime. [Exact controls at 281 and 5441](cube_orders.py)
3. **Prime supply in this class.** We use [Alford, Granville and Pomerance, Theorem 2.1, p. 712](https://math.dartmouth.edu/~carlp/PDF/paper95.pdf#page=10) with $A=3$, $\delta=1/30$, $\epsilon=1/2$. The paragraph above the theorem allows this $A$ unconditionally. Outside multiples of a bounded number of exceptional integers exceeding $\log x$, for every reduced class $b\bmod n$ the sum of $\log q$ over its primes up to $y$ is at least $y/(2\varphi(n))$ when $n\le\min(x^{0.3},y/x^{0.7})$. Thus the count is at least $y/(2\varphi(n)\log y)$. This includes $n=168d\le x^{0.02}$ throughout $x^{0.85}\le y\le x$. Omit one prime outside 168 per relevant exception from every selection, as in the four-band proof. Integrating gives the same positive constant lower bound per $d$ since $\varphi(n)=\varphi(168)\varphi(d)$. The upper bound $O(\log x)$ follows by summing over $q\equiv1\bmod 8d$. All four scales are unchanged.

The initial weight change from $T^3$ to $T^5$ still leaves a vanishing first error $O(T^{5-40})$. The other errors vanish by the same estimates, since the first two restrictions keep means in $[4s_i,4s_i+1]$, $\nu\gg L^{10\log2}$ and $k\asymp L/(tT^3)$. In particular the bound for the terminal second moment uses the same $Y^{0.202}$ pairs and periods at most $Y^{0.404+o(1)}$. All the last primes have nontrivial label and their first indices are products of third-band primes congruent to 1 modulo 8. The cubic test now proves the coefficient conclusion.

For a control on the joint hypothesis, $H=343$ gives $Q_3(685)=1369=37^2$ and $H_3=7^3\cdot37^4$ cube-full. The lower half remains at depth one at 2. An upper success alone need never repair an initial lower defect.
