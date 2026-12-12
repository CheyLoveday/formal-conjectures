# All rational points on the degree-23 connector

Let $F(X)=Q_{23}(X/2)$ and let $C$ be the smooth projective curve $Y^2=F(X)$ with its rational point at infinity. Then

$$
C(\mathbb Q)=\{\infty,\ (-1,\pm1),\ (0,\pm1),\ (1,\pm1),\ (2,\pm1)\}.
$$

## Global input

Put $f_0=1$, $f_1=X-1$ and $f_j=X f_{j-1}-f_{j-2}$. Direct expansion gives $F=f_{11}$ with coefficient list in ascending order
$$
(1,-6,-15,35,35,-56,-28,36,9,-10,-1,1).
$$
These coefficients agree term by term with Daniels, Lozano-Robledo and Wallace, Example 5.6, printed p. 255. That example states that its full Magma two-descent gives rank four for the Jacobian $J(\mathbb Q)$ of this precise curve. Its general bound gives five. The [independent two-descent](jacobian-rank.md) certifies the upper bound of four used here. All four displayed finite abscissae satisfy $F(x)=1$. [Published rank input](https://www.numdam.org/item/10.5802/jtnb.1120.pdf#page=26)

## One analytic disk containing all 23-adic points

Put $p=23$, $u=X+2$, and set
$$
G(t)=t^{22} F(t^{-2}-2)=1+\sum_{i=1}^{11}a_i t^{2i}.
$$
The ordered $a_i$ are
$$
(-23,230,-1311,4692,-10948,16744,-16445,9867,-3289,506,-23).
$$
In particular, $p\mid a_i$ for every $i$ and $a_{11}=-p$. If $v_p(u)>0$ (including $u=0$), then $F(X)\equiv-p\pmod{p^2}$, so $Y^2=F(X)$ has no $\mathbb Q_p$-point above this $X$. If $v_p(u)\le0$, we have
$$
F(X)/u^{11}=1+\sum_{i=1}^{11} a_i u^{-i}\in 1+p\mathbb Z_p.
$$
It is a square unit. Thus a point on $C$ requires $u$ to be a square in $\mathbb Q_p$. Exactly one of the two values $t=\pm1/\sqrt{u}$ gives $Yt^{11}\equiv1\pmod p$. Consequently
$$
X=t^{-2}-2,\qquad Y=t^{-11}\sqrt{G(t)},
$$
where the square root has constant term one. Conversely these convergent expressions define a point for every nonzero $t\in\mathbb Z_p$. Adjoining $t=0$ gives infinity. The negative valuations of nonintegral rational $X$ are included.

The integrals along this parametrization are abelian logarithms. To see the domain on which termwise integration is valid, extend scalars by $\pi^{22}=p$ and use $U=u/\pi^2$, $V=Y/\pi^{11}$. The monic integral model for $V^2$ reduces to $U^{11}-1$. This polynomial is separable in characteristic 23 and its odd degree gives smooth infinity in the standard proper double-cover model. Every finite point just parametrized has $v_\pi(U)<0$ and lies in the residue disk at infinity of this good model. The coordinate $T=\pi t$ is a formal parameter there: in the infinity chart $U^5/V=T/\sqrt{1+\sum_i (a_i/\pi^{2i})T^{2i}}$, which has linear coefficient one and integral coefficients. The Abel–Jacobi map based at infinity takes that disk into the formal group of $J$. Its abelian logarithm pulls back to the zero-constant primitive of each holomorphic differential. This follows by differentiating the formal logarithm and using the defining invariant differential; the unique formal primitives converge on the disk. [Formal integration in a residue disk](https://web.ma.utexas.edu/users/mirela/Chabauty-Coleman.pdf#page=5) · [Abelian integrals and base change](https://academic.oup.com/imrn/article/2022/8/6038/5944147)

## The denominator at degree 23

For $0\le j\le4$ take the basis $-u^{4-j}dX/(2Y)$. Its pullback is $t^{2j}G(t)^{-1/2}dt$. Write $I_j$ for its integral from zero. In
$$
G(t)^{-1/2}=\sum_{n\ge0}\binom{-1/2}{n}(G(t)-1)^n
$$
the binomial coefficient has denominator a power of two. At order $n$ each numerator coefficient is divisible by $p^n$; integration divides by a positive integer of size at most $22n+9$. The order-$n$ terms in the primitives have valuation at least $n-\lfloor\log_{23}(22n+9)\rfloor$, which tends to infinity. For $n\ge2$ this is at least one. The constant-order denominators are units. At order one the single denominator divisible by 23 occurs at $2j+2i+1=23$, or $i=11-j$. Hence $I_j$ are restricted power series with integral coefficients and their reductions are exactly
$$
I_j(t)\equiv \frac{t^{2j+1}}{2j+1}-\frac{a_{11-j}}{2p}t^{23}\pmod p.
$$
The last term contributes to values. Its derivative vanishes modulo $p$.

## Global logarithms and all roots

The positive-ordinate rational points at $X=-1,0,1,2$ have respective parameter residues $1,9,13,12$. Their abelian logarithms, in the preceding basis, form a $4\times5$ integral matrix whose reduction is
$$
\begin{pmatrix}
13&20&5&14&19\\
2&6&8&7&22\\
8&22&8&4&21\\
18&7&6&1&15
\end{pmatrix}.
$$
The alternating maximal minors of the actual matrix give a $23$-adic vector $\lambda$, reducing to $(21,6,11,1,12)$. Thus these four logarithms are independent over $\mathbb Q_{23}$. By the rank upper bound they span all global logarithms over $\mathbb Q_{23}$; a finite Mordell–Weil index and torsion do not affect this span. Every rational point consequently gives a zero of $H(t)=\sum_{j=0}^4\lambda_j I_j(t)$.

The complete zero residues of $H$ and the reduction of its derivative in the same order are
$$
\begin{aligned}
t&=0,1,9,10,11,12,13,14,22,\\
H'(t)&=21,5,19,21,6,6,21,19,5 \quad\text{in }\mathbb F_{23}.
\end{aligned}
$$
Here $H'(t)\equiv\sum_j\lambda_j t^{2j}$. In each listed disk the derivative is a unit. Integral restricted-series coefficients imply $H(b)-H(a)=(b-a)(H'(a)+O(b-a))$ on the disk. Thus it contains at most one zero. Infinity and the two signs of each of the four rational abscissae already occupy all nine disks. This proves the asserted classification and, in particular, excludes $Q_{23}(S)=z^2$ for every integer $S>1$.

The [independent replay](abelian_disks.py) reconstructs all integrals directly from binomial orders at moduli $23$, $23^2$ and $23^3$ and verifies the unique lifts of the nine residues. It also exercises the singular disk, an erroneously omitted order-one term, and all derivatives. The [output](abelian-disks.json) records the matrices, cofactor vectors and roots. The local proof uses the rank bound proved for the same polynomial in the accompanying descent.
