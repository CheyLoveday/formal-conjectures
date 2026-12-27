# Finite-field AP covers: an exact multiplicity bound and its transport obstruction

## Scope and outcome

This note develops the polynomial-method route to Green–Ruzsa Conjecture 4(n). It proves a finite-field lower bound using high-multiplicity vanishing, and then checks the bound against the quantifiers of Green's Problem 37. The conclusion is **not** a solution and not an improvement of Katz–Tao's $\alpha$: the optimized bound is independent of $p$ in the required fixed-$k,n$, $p\to\infty$ inner limit. After the Green–Ruzsa transport, it consequently gives no positive power of $N$. A diagonal assertion that would look strong enough is shown to use exactly the unjustified interchange of the $k$ and $p$ limits.

All formulas labelled “proved here” were derived and checked for this note. No claim of bibliographic novelty is made. The source used for the finite-field formulation and its transport to integer covers is Green–Ruzsa, *On the arithmetic Kakeya conjecture of Katz and Tao*, arXiv:1712.02108, Conjecture 4(n) and §3. The numerical script `verify.py` checks controls only; the universal assertions below have direct proofs.

## 1. Definitions and exact statement

Let $p$ be prime and let $k,n$ be positive integers. A set $A\subset\mathbb F_p^n$ is a **$k$-AP cover** if for every $d\in\mathbb F_p^n\setminus\{0\}$ there is an $x_d$ such that

$$
\{x_d+jd:0\le j<k\}\subset A.
$$

Write $f_{k,n}(p)$ for the least cardinality of such an $A$. If $k\le p$, these are genuine $k$-term progressions; for $k=p$ they are full affine lines.

For a polynomial $P$ on $\mathbb F_p^n$, vanishing to order at least $m$ at a point means the vanishing there of all Hasse derivatives of order $<m$. Equivalently, after translating the point to the origin, the local Taylor expansion has no monomial of total degree $<m$. This is a system of

$$
C_m:=\binom{n+m-1}{n}
$$

linear conditions on coefficients. The space of polynomials of total degree at most $D$ has dimension $\binom{n+D}{n}$.

**Theorem 1 (proved here).** For every prime $p$ and all positive integers $k,n,m$ with $km\le p$, every $k$-AP cover $A\subset\mathbb F_p^n$ satisfies

$$
\boxed{\quad |A|\ \ge\ 
\frac{\binom{n+km-1}{n}}{\binom{n+m-1}{n}}.\quad}\tag{1}
$$

In particular, for fixed $k,n$, taking $m=\lfloor p/k\rfloor$ gives

$$
f_{k,n}(p)\ge (1-o_{p\to\infty}(1))k^n.\tag{2}
$$

The $o(1)$ in (2) is at fixed $k,n$ as $p\to\infty$.

### Proof of Theorem 1

Put $D=km-1$, so $D<p$. Suppose that

$$
|A|\binom{n+m-1}{n}<\binom{n+D}{n}.
$$

Comparing dimensions gives a nonzero polynomial $P$ of total degree at most $D$ vanishing to order at least $m$ at every point of $A$.

Fix $d\ne0$ and select a progression $\{x_d+jd:0\le j<k\}\subset A$. Its points are distinct because $k\le p$. On the line $x_d+td$, the polynomial $q(t)=P(x_d+td)$ has a zero of multiplicity at least $m$ at each $t=0,1,\dots,k-1$. Thus $q$ has at least $km$ zeros counted with multiplicity. Since $\deg q\le D<km$, $q$ is identically zero. Therefore $P$ vanishes on a complete affine line in every direction $d$.

Let $P_D$ be the top homogeneous component of $P$; we may lower $D$ if necessary so that $P_D\ne0$. On any line $x+td$ contained in the zero set of $P$, the coefficient of $t^D$ in $P(x+td)$ is $P_D(d)$. Hence $P_D(d)=0$ for every $d\ne0$, and also at $d=0$ by homogeneity. But a nonzero polynomial of degree $D<p$ on $\mathbb F_p^n$ cannot vanish on all $p^n$ points: its zero set has size at most $Dp^{n-1}<p^n$ (the usual one-variable induction). This contradiction gives

$$
|A|\binom{n+m-1}{n}\ge\binom{n+D}{n},
$$

which is (1).

For (2), put $m=\lfloor p/k\rfloor$. Then $km\le p$ and $m\to\infty$ when $p\to\infty$ with $k$ fixed. For fixed $n$,

$$
\binom{n+km-1}{n}=\frac{(km)^n}{n!}(1+O_{k,n}(m^{-1})),
\qquad
\binom{n+m-1}{n}=\frac{m^n}{n!}(1+O_n(m^{-1})).
$$

Their ratio is $k^n(1+O_{k,n}(m^{-1}))$, proving (2). $\square$

### Sharpness of the two algebraic steps

The root-forcing step cannot be extended to degree $km$. Indeed

$$
q_{k,m}(t):=\prod_{j=0}^{k-1}(t-j)^m
$$

is a nonzero polynomial of degree exactly $km$, vanishes to order $m$ at all $k$ progression points, and does not vanish on the whole line. When $km<p$, for example $q_{k,m}(k)\ne0$ in $\mathbb F_p$. This is an exact countermodel to any attempt to gain another factor in the degree threshold without a new global ingredient.

Likewise, the final top-homogeneous argument needs a bound on $D$. At degree $p+1$ there is a genuine homogeneous counterexample in two variables:

$$
H(x,y)=xy(x^{p-1}-y^{p-1}).
$$

It is nonzero, has degree $p+1$, and vanishes on every $(x,y)\in\mathbb F_p^2$: the cases $x=0$ or $y=0$ are immediate, and otherwise $x^{p-1}=y^{p-1}=1$. Ignoring additional coordinates extends this to every $n\ge2$. Nor can one simply reduce $P$ modulo the polynomials $x_i^p-x_i$: that preserves point evaluations but not higher Hasse multiplicities, so the conditions with $m\ge2$ would be lost. Theorem 1 uses the safe condition $D=km-1<p$; no endpoint improvement is needed for the asymptotic obstruction below.

## 2. Independent endpoint counting and a small-$k$ control

The polynomial bound should not be confused with the elementary endpoint bound. If $2\le k\le p$, then for each selected progression the ordered pair

$$
(x_d,\ x_d+(k-1)d)\in A^2
$$

has distinct coordinates. These pairs are distinct for distinct $d$, since $k-1$ is invertible modulo $p$. Therefore

$$
p^n-1\le |A|(|A|-1),
\qquad
|A|\ge\frac{1+\sqrt{4p^n-3}}2.\tag{3}
$$

Thus (3), not Theorem 1, is what supplies a growing power of $p$ uniformly in $k$; its exponent is only $n/2$.

For an explicit finite-field small-$k$ control, let $q=p^r$ be odd and identify $\mathbb F_q^2$ with $\mathbb F_p^{2r}$ as $\mathbb F_p$-vector spaces. Define

$$
B_q:=\{(x,x^2):x\in\mathbb F_q\}\ \cup\ \{(0,z):z\in\mathbb F_q\}.
$$

Then $|B_q|=2q-1$ and $B_q-B_q=\mathbb F_q^2$. Indeed, for $(u,v)$ with $u\ne0$, choose $x,y$ with $x-y=u$ and $x+y=v/u$, which is possible because $q$ is odd. Then

$$
(x,x^2)-(y,y^2)=(u,v).
$$

When $u=0$, differences within the vertical component give every $(0,v)$. Consequently $B_q$ is a $2$-AP cover. Together with (3),

$$
\frac{1+\sqrt{4q^2-3}}2\le f_{2,2r}(p)\le2q-1.\tag{4}
$$

Thus, for each fixed $r$, $\log f_{2,2r}(p)/\log p\to r$; normalized by the ambient dimension $2r$, the $k=2$ exponent is $1/2$. This is only an adverse small-$k$ control: Green 37 imposes no condition on any finite initial set of $k$ values, so (4) neither proves nor refutes the required tail statement.

## 3. Exact quantifier obstruction to the proposed transport

Green–Ruzsa's Conjecture 4(n) requires, for each fixed $n$,

$$
\lim_{k\to\infty}\ \liminf_{p\to\infty}
\frac{\log f_{k,n}(p)}{\log p}=n.
$$

The source writes an ordinary inner limit; using liminf here avoids presuming its existence, and the obstruction below applies verbatim to either formulation. In the same fixed-$k,n$ inner limit, (2) gives only

$$
\frac{\log((1-o(1))k^n)}{\log p}\longrightarrow0.\tag{5}
$$

Hence the multiplicity bound supplies no positive exponent for Conjecture 4(n), even before comparing it with (3) or with the Katz–Tao transport.

The same loss is visible directly in the integer transport proved in Green–Ruzsa §3. Its final display, written here with our ordering of the indices of $f$, is

$$
F_k(N)\ \gg_{k,n}\ \frac{f_{k,n}(p)}{\log p},
\qquad p\asymp N^{1/n}.
$$

The cut-and-move and random-translation steps are included in this sourced implication. Substituting a $p$-independent lower bound $B_{k,n}$ therefore gives only

$$
F_k(N)\ \gg_{k,n}\ \frac{B_{k,n}}{\log N},
$$

not $N^\delta$ for any $\delta>0$. In particular, substituting (2) does not recover the known exponent $1/\alpha$, much less improve it or produce $E_k\to1$.

### The tempting diagonal statement is not the required statement

If instead $k$ is allowed to grow with $p$, the formula can look dramatically stronger. For example, for $k\le p<2k$ one may take $m=1$, obtaining

$$
f_{k,n}(p)\ge\binom{n+k-1}{n}.
$$

Along $p\asymp k$ with $k\to\infty$ and fixed $n$, this has logarithm $n\log k+O_{n}(1)$, and hence

$$
\frac{\log f_{k,n}(p)}{\log p}\to n
$$

on such diagonal sequences. This does **not** establish Conjecture 4(n): at each fixed $k$, the inner limit is over all large $p$, eventually far larger than $k$. Monotonicity in $k$ cannot repair this, because a lower bound for a longer-progression cover does not bound the shorter-progression cover.

There is a second incompatible regime: if $p,k$ are fixed and $n\to\infty$, the binomial bound is polynomial in $n$, not exponential. So choosing $p\asymp k$ and encoding an integer interval with $n\sim\log N/\log p$ also does not make (1) a power-law lower bound. Any new joint-$p,k,n$ transport would have to control all its losses explicitly; the fixed-$n$ Green–Ruzsa argument cannot simply be inserted here.

## 4. Adverse controls and remaining obligation

1. **No averaging improvement.** Taking Cartesian powers replaces $n$ by $\ell n$ and $|A|$ by $|A|^\ell$ in (1). The asymptotic fixed-$k,n$ consequence becomes $|A|\ge(1-o(1))k^n$ again. Tensoring the certificate does not change its loss.
2. **No degree endpoint.** The explicit $q_{k,m}$ shows why degree $km$ cannot be used in the root argument. The polynomial $H$ shows why an unrestricted top-homogeneous argument fails in positive characteristic.
3. **No limit interchange.** Equation (5) is the actual fixed-$k$ inner limit. A diagonal $p\asymp k$ assertion has the wrong quantifier order and cannot be diagonalized back using monotonicity.
4. **Small $k$ is not tail evidence.** The sharp-order $2$-AP construction (4) does not obstruct any sequence $c_k\to0$, which constrains only sufficiently large $k$.

The remaining obligation is therefore exact: prove a lower bound whose logarithm grows like $\delta_{k,n}\log p$ for fixed $k,n$, with $\lim_{k\to\infty}\delta_{k,n}=n$, or supply a new joint-regime transport with controlled losses. Theorem 1 does neither. It leaves the known Katz–Tao exponent and the signed tail gap $1-1/\alpha=0.403031716762684\ldots$ untouched; it supplies no $E_k\to1$ mechanism.
