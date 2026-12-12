# Counting marked inputs to a repeated degree-23 trace

Fix $a\ge1$. For odd integers $S>1$ put $2N+1=T_{23^a}(S)$. The number of $S\le X$ for which $N$ is powerful and $N+1$ is cube-full is

$$
O_a\!\left(\frac{X^{1/3}}{(\log X)^{(a+1)/2}}\right).
$$

This counts original marked inputs of any squarefree kernel. It includes the left-defect case and both other 23-adic cases. The implied constant depends on the fixed depth $a$. At $a=1$ the growing factor $\log X$ saves over the upper-half count of order $X^{1/3}$. A sparse infinite set would still satisfy the bound.

Put $H=(S+1)/2$, $L=H-1$, $x=4H-2$, $C_n(X)=2T_n(X/2)$, and $F_j(X)=F(C_{23^{j-1}}(X))$. The [half-trace factorization](source-transfer.md) iterates to give

$$
N=L\prod_{j=1}^a F_j(-x)^2,\qquad N+1=H\prod_{j=1}^a F_j(x)^2.
$$

For a prime $p\ne2,23$, the roots of $F_j$ are the traces $u+u^{-1}$ of primitive $(2\cdot23^j)$th roots of unity in $\overline{\mathbb F}_p$. Indeed $C_n(u+u^{-1})=u^n+u^{-n}$, and $u^{23^{j-1}}$ has order 46 precisely when $u$ has order $2\cdot23^j$. Inverting $u$ pairs the primitive roots, giving $n_j=11\cdot23^{j-1}$ distinct traces, the degree of $F_j$. The sets for different $j$ are disjoint and omit $\pm2$. Frobenius fixes a trace precisely when it fixes or inverts $u$. Thus all $n_j$ roots are rational over $\mathbb F_p$ when $p\equiv\pm1\pmod{23^j}$, with zero roots otherwise. Also $F_j(-2)=-23$ and $F_j(2)=1$.

If a prime $p\ne23$ divides $H$, the upper connectors are units there, including for $p=2$, so $H$ must be cube-full there. Write $H=d h^3$ with $d=e b^4 c^5$, $e\in\{1,23,23^2\}$ and $b,c$ squarefree and coprime away from 23. At primes other than 23 put an exponent equal to 1 modulo three into $b$ and an exponent equal to 2 modulo three into $c$, using cube-fullness for exponents at least four and five respectively. At 23 absorb the full multiple of three into $h$ and the remainder into $e$.

## Sifting $h$ with a fixed $d$

Use primes $p\equiv2\pmod3$ coprime to $6\cdot23d$. At such a prime cubing is bijective on the residue field. The polynomial $dh^3-1$ has one simple root. At a lift of this root with $v_p(L)=1$, the lower endpoint has exactly that depth because every $F_j(-x)$ equals $-23$ modulo $p$. For every split $F_j$, each root gives a unique simple root of $F_j(4dh^3-2)$ since $p\nmid12dh^2$ there. These roots are disjoint from the lower root and from the roots of the other connectors. Depth one in one upper connector therefore gives depth two in $N+1$. Each such root has exactly $p-1$ lifts with valuation one modulo $p^2$. The total forbidden proportion is

$$
g(p)=\frac{p-1}{p^2}\left(1+\sum_{j\le a} n_j\,\mathbf1_{p\equiv\pm1\ (23^j)}\right).
$$

Set $g_0(p)$ equal to this expression on $p\equiv2\pmod3$, $p\nmid138$, and zero otherwise. Thus $g(p)=g_0(p)$ except that primes dividing $d$ are omitted. Mertens' theorem in the fixed progressions gives, with $\kappa=(a+1)/2$,

$$
\prod_{p\le w}(1-g_0(p))^{-1}\asymp_a (\log w)^\kappa .
$$

Indeed the first family contributes $1/2$ to the coefficient of $\log\log w$. Each level $j$ contributes $n_j\cdot 2/\varphi(3\cdot23^j)=1/2$ by CRT, and all quadratic error terms in the logarithm are summable. [Williams, Mertens' Theorem for Arithmetic Progressions, Theorem 1](https://people.math.carleton.ca/~williams/papers/pdf/057.pdf#page=4)

For completeness the following bounds are uniform in $d$. Put $W_a(d)=\prod_{p\mid d}(1-g_0(p))^{-1}$. For a squarefree product $m$ of sieve primes, the joint bad set has density $g(m)=\prod_{p\mid m}g(p)$ by CRT. Its class count modulo $m^2$ is at most $K_a^{\omega(m)}m$, with $K_a=1+\sum_{j\le a}n_j$. This bounds the absolute error in its count on $1\le h\le Y$ from $\lfloor Y\rfloor g(m)$. Selberg's upper sieve with parameter $z=Y^{1/8}$ consequently gives at most
$$
\lfloor Y\rfloor/G(z)+O_a(z^6)
$$
survivors. Here $G(z)=\sum_{m\le z}\prod_{p\mid m}g(p)/(1-g(p))$ runs over squarefree products of the chosen sieve primes. The remainder follows from the standard bound $\sum_{m\le z^2}3^{\omega(m)}|r(m)|$, since $(3K_a)^{\omega(m)}\ll_a m$. [Selberg's upper sieve, statement and proof](https://people.math.harvard.edu/~elkies/M259.02/sieve.pdf#page=2)

Choose the sieve primes up to $w=z^{\eta_a}$ for a sufficiently small fixed $\eta_a>0$. In the untruncated Euler product defining $G$, a squarefree index has the distribution of the product of independent primes included with probability $g(p)$. Its expected logarithm is at most $K_a\sum_{p\le w}(\log p)/p\ll_a\log w$. Choose $\eta_a$ so that this is at most $(\log z)/2$ for large $Y$. Markov's inequality puts at least half the mass at indices $\le z$. Consequently $G(z)\gg_a (\log w)^\kappa/W_a(d)$. Absorbing $z^6=Y^{3/4}$ gives $O_a(Y W_a(d)/(\log(2Y))^\kappa)$ survivors, with small $Y\ge1$ absorbed into the constant.

## Summation over every coefficient

It suffices to count $H\le X$. For $d\le X^{1/2}$ put $Y=(X/d)^{1/3}$, so $\log Y\ge(\log X)/6$. The sum of $W_a(d)d^{-1/3}$ over all $e,b,c$ converges since $W_a(d)\ll_{a,\epsilon} d^\epsilon$ for every $\epsilon>0$, and $4/3,5/3>1$. For $d>X^{1/2}$ use the trivial bound $Y$ and $\sum_{e,b,c}d^{-1/3+1/24}<\infty$, obtaining $O(X^{1/3-1/48})$ for that tail. This proves the displayed count. [Local root and source-depth replay](marked_source_count.py) · [Finite controls](marked-source-count.json)
