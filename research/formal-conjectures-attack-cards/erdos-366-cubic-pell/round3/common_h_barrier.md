# Congruence tests on a common last-tripling parameter

Let $A,B$ be coprime positive integers. Write $f(H)=(H-1)(4H-1)^2$ and $g(H)=H(4H-3)^2=f(H)+1$. Consider
$$f(H)=AU^3,\qquad g(H)=BV^3.$$
If $2N+1=T_k(F)$ on a retained positive fundamental integer Pell orbit and $3\mid k$, the last-tripling formula gives these equations with one integer $H>1$ and the guarded coefficients. The same parameter occurs in both endpoint conditions.

## Complete integral local test

There is a solution in $\mathbb Z_p$ with $U,V$ nonzero for every finite prime $p$ if and only if all the following hold.

- At 3, either $A$ or $B$ is $\pm1\bmod9$, or both are $\pm4\bmod9$, with independent signs.
- At each of 7, 13 and 19, the two equations have an affine solution at the same $H$ modulo the prime. Zero residues are allowed.
- At every prime $p\equiv1\bmod3$ dividing $AB$, the opposite coefficient is a cube modulo $p$.

At $p\ne3$ dividing $A$, a solution gives $B V^3=1\bmod p$. Conversely take $U=1$ and solve $f(H)=A$ near $H=1$ using $f'(1)=9$. Then $g(H)/B$ is a unit cube by Hensel lifting. The analogous construction for $p\mid B$ uses $V=1,H=0\bmod p,g'(0)=9$. At a prime $p\equiv2\bmod3$, every residue unit is a cube. This also handles $p=2$ with both coefficients odd by taking $U=2$ and $H$ near 1.

For $p>3$ prime to $AB$, an affine common residue with nonzero $U,V$ lifts by holding $H$ fixed and lifting its two cube roots. If $f=0$ then $B$ is a cubic unit, so choose $U=p$ and solve $f=A p^3$ near 1 instead. If $g=0$ use $V=p$ and $H$ near 0. Thus the existence of any affine congruence point is sufficient, even if the original congruence point is singular.

To bound the good primes requiring enumeration, normalize the projective curve over $\mathbb F_p$ with function field obtained by adjoining both cube roots to $\mathbb F_p(H)$. Over the algebraic closure the two Kummer classes are independent. Their valuations at $H=1$ and $H=0$ give the standard two basis vectors modulo three. The cover is geometrically connected of degree nine. At each of $1,1/4,0,3/4$ only one class has nonzero valuation modulo three, and the other is a unit cube over the geometric completed local field. Each fiber therefore has inertia three and three geometric points. At infinity both functions have poles of order three and unit leading coefficients over the algebraic closure, so the cover is unramified there. Riemann–Hurwitz gives $2g_C-2=-18+4(9-3)=6$, hence genus four. These arguments apply precisely where $p\nmid6AB$. Hasse–Weil gives at least $p+1-8\sqrt p$ rational points on the smooth projective normalization. Its four branch fibers and the infinity fiber contain at most $4\cdot3+9=21$ geometric points in total. For $p>100$ the lower bound exceeds 21, yielding an affine point with $U,V$ both units. [Hasse–Weil inequality](https://gkorpal.github.io/files/EdixhovenAGnotes.pdf#page=105)

For $5\le p\le100$, direct enumeration of the nonzero coefficient pairs finds exactly these missing pairs of cube cosets. Representatives are the least positive integers in their respective cosets.

| Prime | Representatives | Missing ordered pairs of representatives $(A,B)$ |
|---|---|---|
| 7 | 1, 2, 3 | $(2,2)$ |
| 13 | 1, 2, 4 | $(2,4),(4,2)$ |
| 19 | 1, 2, 4 | $(2,2)$ |

The independent finite check evaluated the original Chebyshev trace and all 63,696 unit coefficient pairs at primes 5 through 97. At $(A,B)=(17^4,23^4)$ the ordinary diagonal $BV^3-AU^3=1$ is locally soluble everywhere, while the common parameter fails at 13. The pair $(17^4,59^4)$ gives the corresponding failure at 19. At each failed prime the unlinked diagonal even has the explicit solution $(U,V)=(1,4)$ modulo that prime. [Reconstruction code](common_h_checks.py) · [Finite receipt](common_h_checks.json)

At 3, the residues of $f(H)$ modulo 9 are $-1,0,4$ for $H=0,1,2\bmod3$. Unit cubes in $\mathbb Z_3$ are precisely the units $\pm1\bmod9$. If $B$ is a unit cube, take $H=1+3^m t$, $t$ a unit, with $m\ge3$ and $m+2\ge v_3(A)$ congruent to $v_3(A)$ modulo 3. The unit part $f(H)/3^{m+2}$ equals $t\bmod9$. Choose it to be the unit part of $A$ modulo 9, while $g(H)=1\bmod9$. The case of $A$ a unit cube follows from $f(1-H)=-g(H)$. If both are in the coset $\pm4\bmod9$, take $H=2$. This also proves sufficiency of the mod-9 common-parameter test.

## Individual 3-adic exceptions

For $v_3(H)=1$ the criterion is precisely that $A$ is a unit cube at 3. Sufficiency follows by taking $H=3(1+3^k t)/4$, $k\ge2$, with $3+2k\ge v_3(B)$ congruent to $v_3(B)$ modulo three. The unit part of $g(H)$ is $7t^2\bmod9$. As $t$ varies over units this hits one representative of every cube coset. The case $v_3(H-1)=1$ follows by reflection and requires $B$ to be a unit cube. For $v_3(H)=2$, the exact criterion is that $A$ is a unit cube and $v_3(B)\in\{1,4\}$. Indeed $H=9h$ with $h$ a unit gives $g(H)=81h(12h-1)^2$, and the unit part runs through all six units modulo nine. With the guarded successor coefficient, only $v_3(B)=4$ is possible here.

The case $A,B\equiv\pm4\bmod9$ only survives at $H=2\bmod3$. A strict start in that row descends to $H-1,H$, since the private full marks transfer and neither half has a factor 3. In the first exceptional row write $H=3h$ and $R=4h-1$. Source fullness forces $h$ cube-full and $R$ powerful away from three. If $h$ is even and $v_3(R)\ne1$, the pair $R,4h$ gives a smaller strict start. In particular if $B$ is even, $H$ is even and leastness on this row forces $v_3(R)=1$, hence $v_3(N+1)=5$.

## An infinite family that passes the joined local criteria

Given any prime bound $L\ge100$, take a positive $m$ divisible by every prime through $L$ and set $M=m^3$. Choose $n>1$ with $n=1\bmod M$ and with both $n$ and $b=M^2n+1$ squarefree. Such $n$ exist in positive density within this progression. In $n=1+Mj$, each prime above $L$ excludes at most two residue classes of $j$ modulo $p^2$. Up to $j\le X$, only $p\le C_m\sqrt X$ can divide either linear form to second order. The union therefore has at most $2X\sum_{p>L}p^{-2}+O_m(\sqrt X)$ elements. The leading coefficient is less than $2/\lfloor L\rfloor$. Smaller primes divide neither form. The coprime cube-free coefficients $n,b$ thus have all prime factors above $L$, and the absorbed ones are $A=n^4,B=b^4$.

Both raw coefficients equal 1 modulo every prime through $L$, and modulo 9 at 3. There are 3-adic solutions at $H=6$ and $H=-5$ because $f(6)=2645=-1\bmod9$ and $g(6)/27=98=-1\bmod9$. These give the exceptional rows $v_3(H)=1$ and $v_3(H-1)=1$. For $p\mid n$, the right coefficient is 1 modulo $p$. For $p\mid b$, $n=-M^{-2}=-(m^{-2})^3\bmod p$. The common-parameter criterion now gives solutions at every finite prime, with nonzero roots. Positive real solutions exist at every $H>1$.

However the unabsorbed equation $b y^3-n x^3=1$ already has $(x,y)=(m^2,1)$. Bennett's theorem gives at most one positive solution. The only solution fails the required $b\mid y$ since $b>1$. Consequently the same named coefficient pair that passes every joint congruence has no positive integral witness with both fullness marks. The theorem controls positive integral solutions. [Bennett, Theorem 1.1](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3)

For any finite panel, CRT can additionally realize the local residues of $H,U,V$ on ordinary integer tripling traces. At a fresh prime $r>3$ impose $H-1=r\bmod r^2$, making $v_r(f(H))=1$. Infinitely many $A_0=2H-1$ in that arithmetic progression are fundamental real coordinates for the integer Pell equation whose radicand is the squarefree part of $A_0^2-1$. A nonfundamental coordinate has the form $T_j(B_0)$ for $B_0\ge2,j\ge2$. Since $T_j(B_0)\ge B_0^j$ by convexity, at most $O(\sqrt X\log X)$ such coordinates lie below $X$, while the progression has positive density. The constructed integers retain the chosen congruences and have an explicit failed original mark at the fresh prime. Leastness and source membership require the full marks.

For an explicit example above 13, take $n=1153$ and $m=6$. The other coefficient is $53{,}794{,}369=347\cdot155{,}027$. The only positive raw roots are $(36,1)$. The common equations have solutions at every finite prime, including the exceptional 3-adic row at $H=6$. [Calculation](mixed-control.json) · [Small independent example with raw coefficients 4 and 5](common-H-audit.md)
