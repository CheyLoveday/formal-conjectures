# The square equation on the left-defect progression

**Theorem.** Write $F(X)=Q_{19}(X/2)$. For any integer $X>2$ with $X\equiv2\pmod{19}$, $F(X)$ is not a square. The point $X=2$ gives $F(2)=1$.

Let $K=\mathbb Q(t)$, with $t^3+t^2-6t-7=0$. By the [elliptic descent](elliptic-descent.md), a square gives a point of $E(K)$ on

$$
Y^2=g(X)=X^3+tX^2+(t^2-5)X+6-t^2 .
$$

Both $K$ and the field $B=\mathbb Q(\alpha)$ of a root of $F$ are totally real. Here $B$ is the maximal real subfield of the nineteenth cyclotomic field. Indeed its generator is $2\cos(\pi/19)$, which is the negative of a conjugate of $2\cos(2\pi/19)$. We embed $K$ so $g(\alpha)=0$. The cyclic cubic extension $B/K$ splits $g$. Its primes over 19 are unique. Both field generators furnish integral power bases.

## A rank bound the reader can recompute

The usual two-descent map sends an affine $E(K)$ point to $[X-\alpha]\in B^\times/B^{\times2}$ and infinity to 1. Its kernel is $2E(K)$. Irreducibility excludes a $K$-rational point of exact order two. Thus the size of the image bounds the Mordell–Weil rank via $2^{\mathrm{rank}}$. [Descent map and kernel, §8.3](https://swc-math.github.io/aws/2006/06CohenExtract.pdf#page=149)

Every valuation of $X-\alpha$ is even. At places where $X$ is nonintegral, comparison of the leading terms in $Y^2=g(X)$ gives even valuation for $X$ over $K$, which remains even over $B$. Elsewhere use $Y^2=\prod_\sigma(X-\sigma\alpha)$. Away from 19, the discriminant $19^8$ forces at most one factor divisible at any prime of $B$. At the unique prime over 19 all three valuations coincide by Galois symmetry. Their sum is even. Since the class number of $B$ is one, each image class is a unit modulo squares.

The [rank calculation](rank-bound.gp) certifies the class group with PARI's unconditional `bnfcertify` and checks nine independent real signatures for $-1$ and eight units. These units exhaust the 512 unit squareclasses by Dirichlet's unit theorem. For each real embedding of $K$, order the three roots of $g$. An actual point has signs $(+,+,+)$ or $(+,-,-)$ in this order. Of the 512 masks exactly eight pass. [PARI certification](https://pari.math.u-bordeaux.fr/dochtml/html-stable/General_number_fields.html#bnfcertify)

The unique places at two in $B$ and $K$ are unramified, with residue fields of orders $512$ and $8$. For a local unit $u$ define $b(u)=(u^{511}-1)/2\bmod2$ in $\mathbb F_{512}$. It is additive under multiplication of units and kills unit squares. For integral $X$, $X-\alpha$ is a unit since the residue of $\alpha$ has degree nine over $\mathbb F_2$ and $X$ lies in $\mathbb F_8$ after reduction. Enumerating all $8^3$ coefficient triples of $X\bmod8\mathcal O_K$, keep those for which $g(X)$ is a square modulo eight. Record $b(X-\alpha)$ for these triples. For nonintegral $X$ its even valuation is at most $-2$. After dividing by $(Y/X)^2$, $X-\alpha$ is $1\bmod4$ because
$$
\frac{X-\alpha}{(Y/X)^2}
=\frac{1-\alpha/X}{1+t/X+(t^2-5)/X^2+(6-t^2)/X^3}.
$$
This contributes the zero fingerprint. Infinity contributes zero as well. Comparing with the eight real-admissible unit classes leaves four. Comparing unit representatives is valid since a square relating two local units has unit square root. This proves $\mathrm{rank}\,E(K)\le2$. The [complete finite output](rank-bound.txt) lists the surviving masks.

## The disk at 19

In addition to $P=(2,t+2)$ use the two points
$$
R=(1-t,-t^2+t+4),\qquad T=(-4t^2+t+23,-15t^2+3t+86).
$$
Let $A=\mathcal O_K\otimes\mathbb Z_{19}$, which is free in the basis $(1,t,t^2)$ and has one maximal ideal. Write $w=-X/Y$ on the formal group at infinity. The [exact group-law calculation](logs.gp) verifies that $19R,19T$ are in this group, with $w\in19A$. Write $\ell$ for the formal logarithm normalized by $dX/(2Y)$. If $w\in19A$, integration of the integral invariant differential gives $\ell(w)\equiv w\bmod19^2 A$. More generally, after the linear term at any depth $m\ge1$ the integrated terms of degree $n\ge2$ have valuation at least $mn-v_{19}(n)\ge m+1$, in powers of the rational prime 19.

The three columns below give $\ell(19R)/19$, $\ell(19T)/19$, and $1/(2(t+2))$ in $A/19A$. Their determinant is $4\bmod19$.
$$
\begin{pmatrix}7&7&2\\4&17&10\\14&13&9\end{pmatrix}.
$$
The first two logarithms are independent, so $R,T$ generate a subgroup of finite index by the rank bound. The integral span of the two normalized columns is saturated in $A$: they extend to a basis since the displayed determinant is a unit. The first two reductions therefore describe the full reduction of their rational $19$-adic plane intersected with $A$. No Mordell–Weil index or saturation of a numerical list of generators is assumed.

Suppose a point $U$ has rational integral $X=2+19^m d$, $m\ge1$ and $19\nmid d$. The value $t+2$ is a unit at 19. From $Y^2\equiv(t+2)^2\bmod19^mA$ we can choose the sign of $U$ with $Y\equiv t+2\bmod19^m A$: the two factors differ by a unit. Thus $U-P$ is in the formal group. In the parameter $h=X-2$ at $P$, Hensel expansion gives $Y(h)\in A[[h]]$ with $Y(0)=t+2$. Translating the invariant differential gives
$$
\ell(U-P)=\int_0^{19^m d}\frac{dh}{2Y(h)}
\equiv\frac{19^m d}{2(t+2)}\pmod{19^{m+1}A}.
$$
The rank bound and finite-index statement place this logarithm in the $\mathbb Q_{19}$-span of $\ell(19R),\ell(19T)$: multiply the global point $U-P$ into the subgroup generated by $19R,19T$ and use additivity on the formal group. Yet after division by $19^m$ its reduction is $d$ times the third, independent column. This contradiction proves the theorem. At $X=2$ there is no finite depth $m$, as required by the boundary witness. [Elliptic formal group and invariant differential, Chapters IV and VII](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf)
