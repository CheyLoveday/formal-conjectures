# A count uniform in the upper cube-free coefficient

**For each cube-free $C\ge1$, the number of solutions of the ordered question with $N\le X$ and $N+1=Ch^3$ is $O(X^{1/5})$ with an absolute implied constant.** The same constant works even if $C$ depends on $X$. The possible coefficients form an unbounded set.

Here is a version that can also be applied **before** an odd Chebyshev step. Fix an odd integer $m\ge1$ and a squarefree $d\ge1$. Count
$$
N=d b^3t^2\le X,\qquad H=N+1=Ch^3,\qquad
b\text{ squarefree},\quad (b,d)=1,\quad
q\mid C,\ q\nmid m\ \Longrightarrow\ q\mid h
$$
in positive integers, where $q$ ranges over primes and $C$ is cube-free. Then the bound is $O_{d,m}(X^{1/5})$, uniformly in $C$. Taking $d=m=1$ gives the stated result. The primes of $b$ record the odd depths in the powerful integer $N/d$. The last condition is equivalent to cube-fullness of $H$ away from $m$.

Write $U=X^{1/5}$, $R=\operatorname{rad}(C)$ and $P=\prod_{q\mid R,\ q\nmid 2m}q$. We have $R\le 2mP$ and $P^4\mid H$, so $P\le (X+1)^{1/4}$. A solution has $t\le U$ or $b\le U$. For each fixed $t$, [Bennett's Theorem 1.1](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3) gives at most one positive pair $(h,b)$ in $Ch^3-dt^2 b^3=1$. It remains to count $b\le U$.

## A bound for a fixed $b$

Write $B=db$, $u=bt$ and $K=\mathbb Q(\sqrt{-B})$. Its fundamental discriminant $D$ is $-B$ or $-4B$, and determines $b$ for fixed $d$. Write $h_3(D)=|\operatorname{Cl}(K)[3]|$. We claim a bound
$$
O\left(2^{\omega(R)} h_3(D)\right)
$$
with an absolute constant. Here $\omega$ counts distinct prime divisors.

* For odd $H$ take $\beta=1+u\sqrt{-B}$, of trace two and norm $H$.
* For even $H$ we have $8\mid H$ since $m$ is odd, and $B\equiv7\bmod8$ since $u$ is odd. Take $\beta=(1+u\sqrt{-B})/2$, of trace one and norm $H/4$. If $4\mid C$ this norm is $(C/4)h^3$. Otherwise $2\mid h$ and the norm is $(2C)(h/2)^3$.

In each case the conjugate ideals are coprime by the trace and the norm parity in the trace-two case. Write $(\beta)=A J^3$ in the maximal order by taking exponents modulo three. The norm of $A$ is the cube-free coefficient of the norm above. Each of its primes must split, with one choice of side. Thus there are at most $2\cdot2^{\omega(R)}$ orientations. In particular every odd $q\mid R$ splits, equivalently $-db$ is a nonzero square there. There are at most $h_3(D)$ ideal classes solving $3[J]=-[A]$.

For each such class choose an integral representative $I$ and a generator $g$ of $AI^3$. With $J=\lambda I$, $\lambda\in I^{-1}$, we have $\beta=e g\lambda^3$ for one of at most six units $e$. On a $\mathbb Z$-basis of $I^{-1}$ its trace is an integer binary cubic since $g(I^{-1})^3=A$. Its discriminant is nonzero. Over the complex numbers it is a sum of two nonzero multiples of cubes of independent linear forms given by the two embeddings. Such a sum has three distinct projective zeros.

For irreducible forms the [Bombieri–Schmidt bound](https://personal.math.ubc.ca/~bennett/B-Cubic.pdf#page=1) gives $O(1)$ integer solutions with right side one or two. Divide out the content if necessary. A common divisor of the coordinates has its cube dividing the right side. For a reducible form take a primitive integral linear factor. Its value must be a nonzero signed divisor of one or two. On each resulting affine line the complementary quadratic has degree two, since it does not vanish in the direction of that line. This gives at most two points per line and covers even the case of a trivial residual ideal. Recovering $\beta$ recovers $u,H,h,t$. This proves the claim.

## Small $P$ cancels the orientation count by splitting

Use $P\le U^{1/3}$. The contribution of the $1$ in $h_3(D)=1+(h_3(D)-1)$, before multiplying by the orientation count, is at most $(U+P)2^{-\omega(P)}$. Indeed if $(P,d)>1$ there are no solutions. Otherwise the split condition leaves $(q-1)/2$ residues of $b$ modulo each $q\mid P$.

For negative fundamental $D$, $(h_3(D)-1)/2$ counts the cubic fields of discriminant $D$ by the [class-field correspondence recalled after Theorem 1.2](https://arxiv.org/pdf/2107.12819#page=1). Bound their sum by the count of all negative-discriminant cubic fields of absolute discriminant at most $4dU$ with unramified even Frobenius at $q\mid P$. This local condition follows because the sign of the permutation on the three roots determines the action on the square root of the discriminant.

Apply [Bhargava, Taniguchi and Thorne, Theorem 1.3 and Table 1](https://arxiv.org/pdf/2107.12819#page=2), with all types allowed elsewhere. At each designated prime the two types $(111)$ and $(3)$ have combined main mass
$$
\frac{1/6+1/3}{1+q^{-1}+q^{-2}}\le\frac12 .
$$
The secondary factors are bounded by one and the error factor is $P^{2/3}$. Including the elementary contribution, the sum over admissible $b\le U$ satisfies
$$
\sum h_3(D)\ll_{d,\epsilon}
U2^{-\omega(P)}+U^{5/6}+P^{2/3}U^{2/3+\epsilon}.
$$
Multiplying by $2^{\omega(R)}\ll_m 2^{\omega(P)}$ cancels the first saving. The other two terms remain $O_{d,m}(U)$ since $2^{\omega(P)}\ll_\epsilon U^\epsilon$ and $8/9+2\epsilon<1$ for $\epsilon=1/100$. We also use the unrestricted bound $\sum_{b\le V}h_3(D)\ll_d V$ for squarefree $b$ coprime to $d$, from the same argument without split conditions.

## Large $P$ limits repeated values of $b$

Suppose $P>U^{1/3}$. For $b\le U^{19/20}$ the unrestricted class-group average absorbs the whole orientation count, since $a^{\omega(P)}\ll_{a,\epsilon} U^\epsilon$ for every fixed $a\ge1$ by the bound on $P$. For $U^{19/20}<b\le U$ we have $t\le T=U^{43/40}$. Count the first solution for each $b$ trivially. Each additional one gives a distinct pair $t_1<t_2$ for that $b$, since $h$ is determined by $b,t$.

Both solutions obey $db^3 t_i^2=-1\bmod P^4$. Each $q\mid P$ is odd and both $t_i$ are units at $q$, so $q^4$ divides exactly one of $t_2-t_1$ and $t_2+t_1$. Assigning the primes to the two signs gives $P=AB$ with
$$
A^4\mid t_2-t_1,\qquad B^4\mid t_2+t_1 .
$$
For each assignment the two positive quantities are at most $2T$, giving at most $4T^2/P^4$ pairs **without an additive error**. Neither quantity can vanish. Given such a pair, $b^3=-(dt_1^2)^{-1}\bmod P^4$ has at most $3^{\omega(P)}$ classes by cyclicity of the odd prime-power unit groups, including at 3. Each class gives at most one $b\le U$ since $P^4>U$. Therefore the extra solutions number at most
$$
4\cdot 6^{\omega(P)} T^2/P^4\ll_\epsilon U^{49/60+\epsilon}.
$$
This proves the uniform bound. The [integer check](collisions.py) compares the two ways of enumerating repeated residues and exercises both signs, the prime 3, removal of 2 and empty sets. The test concerns congruences only. [Results](collisions.json)

## What improves with a fixed coefficient?

For each fixed $C>1$, the same count is $O_{C,d,m}(X^{1/5}/(\log(2X))^{1/3})$. Every prime of $bt$ must admit $C$ as a cube because $Ch^3\equiv1$ there. The polynomial $x^3-C$ is irreducible with nonsquare discriminant, hence the primes with no root, away from $6Cd$, have Chebotarev density one third and the corresponding Mertens estimate. Apply the [two Selberg bounds](../round2/estimate.md#sifting-the-class-group-count) to $t$ and the discriminants $D$ up to $4dU$. A forbidden prime away from $2d$ divides $D$ exactly when it divides $b$. The orientation factor is constant here. This logarithmic saving has no asserted uniformity in $C$.

For $C=1$, each prime of $h-1$ other than those dividing $3d$ has depth at least two, since $\gcd(h-1,h^2+h+1)\mid3$. Remove just the simple primes of $h-1$, a product dividing $\operatorname{rad}(3d)$. The remaining powerful factor has the form $v^3w^2$ with $v$ squarefree. The number of these up to $Y$ is $O(\sqrt Y)$ by summing $\sqrt Y/v^{3/2}$. Since $1<h\le(X+1)^{1/3}$ this gives $O_d(X^{1/6})$. None of the counts asserts that a coefficient has no solution.

## Varying all coefficients before a trace step

We give two estimates with all $C$ varying. The reason for doing this is to allow exceptions at primes of $m$ in a precursor. For the above hypotheses alone take $j=1$. If also $4H-3$ is powerful away from $3m$, take $j=2$. Then the total count is
$$
O_{d,m}\bigl(X^{3/10}/(\log(2X))^{3j/8}\bigr).
$$
This estimate is useful with the exceptions and extra condition. For comparison, [Plymesser's preprint](https://hexagonmath.org/2611.00602v1) reports the stronger exponent $1/4+\epsilon$ for ordinary consecutive powerful pairs without exceptions. No record for that problem is claimed here.

Write $C=i l^2$ with $i,l$ squarefree and coprime. Then $h$ must be divisible by $r=il/\gcd(il,m)$, so write $H=A v^3$ with $A=Cr^3$ and $v\le V=((X+1)/A)^{1/3}$. Thus
$$
i^4l^5/m^3\le A\le i^4l^5.
$$
For $A>X^{9/10}$ sum the trivial $V$ using the majorant $(i^4l^5/X^{9/10})^{7/100}$ on this tail. The exponents $4/3-28/100$ and $5/3-35/100$ both exceed one, so the contribution is $O_m(X^{1/3-63/1000})$.

For smaller $A$, we have $V\ge X^{1/30}$. Take primes $q\equiv2\bmod3$, $q\nmid6dmA$. The polynomial $Av^3-1$ has exactly one simple root modulo $q$, by bijectivity of cubing. For $j=2$ include $4Av^3-3$, with another simple root distinct from the first. Each gives $q-1$ forbidden residues modulo $q^2$ by excluding depth one. The [Selberg sieve and product argument](../round2/estimate.md#sifting-the-class-group-count) give the uniform bound
$$
O_{d,m}\left(V W(i)W(l)/(\log(2X))^{j/2}\right),
\quad W(n)=\prod_{\substack{q\mid n\\q\equiv2\bmod3,\ q>3}}
(1-j(q-1)/q^2)^{-1}.
$$

Here are details on uniformity. Use weights at level $z=V^{1/10}$ and local density $g(q)=j(q-1)/q^2$. At the least common multiple $n\le z^2$ of two weight indices the residue-count error is bounded by $2^{\omega(n)}n\le n^2$, hence the total error is $O(z^6)$. In the lower bound for the sieve denominator, the product of $(1-g(q))^{-1}$ over eligible primes up to $z^\eta$ before excluding factors of $A$ is comparable to $(\log V)^{j/2}$ for fixed small $\eta>0$, by Mertens in the progression modulo three. Removing primes of $A$ costs at most $W(i)W(l)$. Under the normalized product weights the expected logarithm of the divisor is at most $2\sum_{q\le z^\eta}\log(q)/q$, at most half $\log z$ for small enough $\eta$. At least half the mass survives truncation at $z$, uniformly in the omitted primes.

Finally $\sum_{i\le Z}W(i)\ll Z$, by expanding the product with terms $W(q)-1=O(1/q)$ and using $\prod_q(1+(W(q)-1)/q)<\infty$. At fixed $l$ split the $i$-sum at
$$
I_l=X^{1/10}l^{-5/4}W(l)^{3/4}/(\log(2X))^{3j/8}.
$$
Below the cutoff use $O_{d,m}(U)$ per coefficient. Above it use the weighted bound and $\sum_{i>I_l}W(i)i^{-4/3}\ll I_l^{-1/3}$ by partial summation, valid also for $I_l<1$. Both contributions are $O_{d,m}(U I_l)$. The $l$-sum converges after extracting the powers of $X$ and the logarithm, since $W(l)^{3/4}\le W(l)$. This proves the aggregate estimates.
