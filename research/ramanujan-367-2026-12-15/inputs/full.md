# Full parts in a fixed block, with a sharp limit as the length increases

For integers $r\ge2,k\ge1$ put
$$
B_r(u)=\prod_{p:\,v_p(u)\ge r} p^{v_p(u)},\qquad
P_{r,k}(x)=\prod_{j=0}^{k-1}B_r(x+j),\qquad
E_r(k)=\limsup_{x\to\infty}\frac{\log P_{r,k}(x)}{\log x}.
$$
We prove the [exact part (i)](../../inputs/367.lean) using classical abc. The same upper bound argument gives $E_r(k)\le r/(r-1)$ for every fixed $k$. An elementary construction gives
$$
\boxed{\lim_{k\to\infty} E_r(k)=\frac r{r-1}.}
$$
It works also for odd $r$. A three-site construction improves the general odd lower exponent displayed in the pinned file when $r\ge7$. We do not assert sharpness for any given finite $k$ in that range.

## 1. Fixed block radical

Use [classical abc](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean#L46-L50) in its constant form for each fixed real $q>1$. See the [external checks](https://math.mit.edu/~drew/abc/). For distinct positive $U,V$ with $g=\gcd(U,V)$ apply it to the primitive sum obtained by dividing the smaller input, the difference and the larger input by $g$. Bounding the radical of the divided difference by its size gives
$$
\max(U,V)\le K_q g^{1-q}(|U-V|\operatorname{rad}(UV))^q
\le K_q (|U-V|\operatorname{rad}(UV))^q .
$$

Here is [Prizmic's cancellation](https://zenodo.org/records/25135074) in the form used in the local factorial proof, section 6. Let $k\ge2$, $\ell=k-1$, $d=2^{\ell-1}$ and $W=\prod_{j=0}^{\ell}(x+j)$. Form $U_\ell,V_\ell$ by multiplying $(x+j)^{\binom\ell j}$ over even and odd $j$ respectively. Both are monic of degree $d$ by the binomial theorem. Their difference $D_\ell$ is nonzero by evaluation at zero and has degree at most $d-\ell$. Indeed $D_1=-1$, and Pascal gives
$$
D_{\ell+1}(x)=D_\ell(x)V_\ell(x+1)-V_\ell(x)D_\ell(x+1).
$$
The leading terms cancel, giving the bound $2d-(\ell+1)$ at the next step. For all sufficiently large positive $x$ the gap is nonzero and at most $C_\ell x^{d-\ell}$. The inputs are at least $x^d$ with joint radical $\operatorname{rad}W$. Therefore for every fixed $\xi>0$,
$$
\operatorname{rad}W\gg_{\ell,q} x^{\ell-d(1-1/q)}
\gg_{\ell,\xi}x^{\ell-\xi},
\qquad q=1+\xi/(2d).
$$
The constant can be reduced to cover the finitely many small positive inputs.

## 2. Exact transfer to the catalogue

By prime valuations,
$$
P_{r,k}(x)\mid B_r(W),\qquad B_r(W)^{r-1}\mid (W/\operatorname{rad}W)^r.
$$
The first follows by adding exponents. For the second, each contributing exponent $a\ge r$ has $(r-1)a\le r(a-1)$. Since $W\ll_k x^k$, this proves $P_{r,k}(x)\ll_{r,k,\xi} x^{(1+\xi)r/(r-1)}$. For $k=1$ use $B_r(x)\le x$ directly. Taking $r=2$, define
$$
e(n)=\max(0,\log P_{2,k}(n)/\log n-2)\quad(n\ge2),\qquad e(0)=e(1)=0 .
$$
It tends to zero since its nonnegative limsup is at most $2\xi$ for every $\xi>0$. Thus $e=o(1)$ and the required inequality with leading constant one holds for every $n\ge2$.

One should not replace divisibility by equality. Keeping the site labels as in [SPRoUT](https://github.com/CheyLoveday/sprout/blob/7de4718d584ef6b431543597aac6a571748bd277/maths/reconstruction-and-transfer.md#L283-L315), the exact ratio for $r=2$ is
$$
B_2(W)/P_{2,k}(x)=
\prod_{p:\ v_p(W)\ge2}p^{\#\{j<k:v_p(x+j)=1\}}.
$$
Only $p<k$ can contribute and each exponent is at most $k$. For $8,9,10$ the two products are $144$ and $72$. Also $k$ must be fixed in the upper bound. The interval from $n$ through $(n+1)^2$ includes all squares $i^2$ for $\lceil\sqrt n\rceil\le i\le n$ and gives superpolynomial growth.

## 3. Lifting a whole block

If $a\mid b$ then $B_r(a)\mid B_r(b)$. For a fixed $k$ take $y=x+k$ and the $k$ distinct sites $y^r-i^r$, $1\le i\le k$. They are divisible respectively by $y-i$. Add the site $y^r$ itself. The enclosing interval starts at $z=y^r-k^r$ and has length $k^r+1$. It follows that
$$
P_{r,k^r+1}(z)\ge y^r P_{r,k}(x),\qquad
E_r(k^r+1)\ge 1+E_r(k)/r .
$$
Indeed take a subsequence attaining the input limsup and use $\log z\sim r\log x$. Starting with $E_r(1)=1$ from exact powers and iterating along $k_0=1,\ k_{j+1}=k_j^r+1$ gives $E_r(k_j)\ge\sum_{i=0}^j r^{-i}$. Monotonicity in $k$ and section 2 prove the boxed limit. The lower construction uses no abc. The order of the two limits is essential.

## 4. The three-site gain for odd r

For odd $r$ we can compress a pair into three sites. Set $y=2x+1$. Then $x\mid y^r-1$ and $x+1\mid y^r+1$. Consequently
$$
P_{r,3}(y^r-1)\ge y^rP_{r,2}(x),\qquad E_r(3)\ge1+E_r(2)/r.
$$
For odd $r\ge7$ put $d=r^2-r+1$ and $\beta=1+(r^2+1)/(rd)$. The [pinned odd_full_lower construction](../../inputs/367.lean) gives $E_r(2)\ge\beta$. Thus for **every** $k\ge3$,
$$
\boxed{E_r(k)\ge 1+\beta/r=\beta+\frac{1}{r^2d}
=\frac{r}{r-1}-\frac{1}{(r-1)r^2d}.}
$$
For example at $r=7$ the comparison is $351/301$ versus $2458/2107$. The inequality is strict relative to that particular two-site bound. We make no priority claim. For $r=3,5$ the pinned file describes sharper pair constructions already matching the upper bound. For even $r$, both $x$ and $x+1$ divide $y^r-1$, so coprimality gives $E_r(2)\ge1+E_r(2)/r$ and hence equality with the upper bound directly.

### Why the pair input works

For completeness we give the ordinary argument behind the cited odd bound, using the Langevin polynomial and the Schur–Hensel step credited in the catalogue. This avoids treating a Lean placeholder as evidence. Put
$$
F(t)=\frac{\int_0^t(u^r-1)^{r-1}\,du}{\int_0^1(u^r-1)^{r-1}\,du}.
$$
This is a rational polynomial of degree $d$ with positive leading coefficient. At every $r$th root of unity $\zeta$, $F(\zeta)=\zeta$ since its powers have degrees $1\bmod r$. Its derivative has multiplicity $r-1$ there. Thus
$$
F(t)^r-1=(t^r-1)^r H(t)
$$
where $H$ is nonconstant, coprime to $t^r-1$ and squarefree. Indeed every root off the roots of unity is simple by differentiation, and the degree of the quotient is $rd-r^2>0$.

Clear denominators with a common positive $D$ so $DF,DH$ are integral polynomials. Choose a prime $p$ away from $D$, the leading coefficient and discriminant of $DH$ and its resultant with $t^r-1$, at which $DH$ has a root. Such primes exist by the elementary Schur argument. If only a finite set of primes divided nonzero values of an integral nonconstant polynomial $G$, choose $a$ with $G(a)\ne0$ and let $C$ be their product. Then $G(a+CG(a)t)/G(a)$ is an integral polynomial congruent to one modulo every such prime, yet has arbitrarily large absolute values at integer $t$. This is impossible.

The root is simple, so it lifts modulo $p^j$ for all $j$ by choosing successive base-$p$ digits using the nonzero derivative. By the Chinese remainder theorem choose an integer $t$ in $[p^j,(D+1)p^j]$ in that class with $t\equiv1\bmod D$. Thus $F(t)$ is integral by $F(1)=1$. For $x=F(t)^r-1$ we have $p^j\mid x$, $p\nmid t^r-1$ and $(t^r-1)^r\mid Dx$. In particular $u=(t^r-1)/\gcd(t^r-1,D)$ has $u^r\mid x$ by valuations. For $j\ge r$, $u^rp^j\mid B_r(x)$ and $x+1$ is itself an $r$th power. Since $x\asymp t^{rd}$, $u\gg t^r$ and $p^j\gg t$, their product gives $P_{r,2}(x)\gg x\,t^{r^2+1}$. This proves the asserted pair input.

[Controls](check.py) test polynomial degrees, overlapping prime factors, divisibility and the transfers. Only the symbolic argument supplies the unbounded assertions.
