# Finite zero relations strengthen the ordinary mod-four bias bound

Let $D(x)=\pi(x;4,3)-\pi(x;4,1)$ and $E(x)=D(x)\log(x)/\sqrt{x}$. For the ordinary race, this calculation gives

$$
\underline\delta_{\log}(D>0)\ \ge\ 0.95275568,
\qquad \mu((-\infty,0])\ \le\ 0.04724432,
$$

where $\mu$ is the limiting logarithmic law of $E$. It uses the archived Dirichlet GRH theorem, the published analytic inputs below, and local interval certificates. In particular the gap between the upper and lower logarithmic densities is at most $0.04724432$. Existence of the limit requires a further argument. Priority for this numerical bound has not been established. [Archived Dirichlet theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Main.lean#L10) · [Exact critical-strip hypothesis](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Statements.lean#L10-L12)

## 1. Use a finite set of Fourier frequencies

Use logarithmic time $y=\log x$ and write $S(y)=E(e^y)-1$. Under Dirichlet GRH this is a Besicovitch $B^2$ function of mean zero with frequencies the signed nonzero ordinates $\gamma$ of the Dirichlet beta function. The coefficient at $\gamma$ is $m_\gamma/(1/2+i\gamma)$. At conductor four the central value is positive by the alternating series. Denote logarithmic-time means by brackets $\langle\cdot\rangle$. [Fiorilli, Lemmas 2.1, 2.2 and 2.5](https://arxiv.org/pdf/1210.6946v2#page=8)

Take the 1,399 simple zeros with positive ordinates $\gamma_j<1500$, together with their conjugates. Let $X$ be the partial sum of $S$ over this signed set, retaining the actual complex coefficients. Put

$$
v_j=\frac{2}{1/4+\gamma_j^2},\qquad w=\sum_j v_j .
$$

The checker establishes two different finite facts.

1. The positive frequencies $\gamma_i+\gamma_j$ for $i\le j$ and $\gamma_j-\gamma_i$ for $i<j$ are all distinct. Their interval enclosures are pairwise disjoint.
2. None of these 1,957,201 positive frequencies is a beta-zero ordinate. They are all below 3000. A complete interval-certified count through that height and a sorted interval comparison prove the exclusion. A smaller independent calculation evaluates the Hardy $Z$-function directly on 41,209 pair-frequency enclosures formed from 203 positive zeros below 300.

By orthogonality, $\langle SX\rangle=\langle X^2\rangle=w$. The frequencies of $X^2$ consist of zero and the signed pair frequencies. Fact 2 and $\langle S\rangle=0$ therefore give $\langle SX^2\rangle=0$ for the **full** error term, even with arbitrary dependencies among higher zeros. Truncate $S$ in $B^2$ to justify the pairing with the fixed polynomial $X^2$. The same argument gives $\langle X^3\rangle=0$. Fact 1 implies that every zero-sum signed quartet in $X^4$ consists of cancelling pairs. There are six balanced arrangements using a single positive frequency twice with each sign, and 24 using two distinct frequencies with both signs once. Thus

$$
\langle X^4\rangle=3w^2-\frac32\sum_j v_j^2 .
$$

This use of finite nonresonance is specific to moments of bounded degree. The certificates put no restrictions on relations with arbitrarily many summands.

## 2. Bound the variance above the certified simple zeros

Platt matched disjoint sign changes to a Turing count with multiplicity for conductor four through height $25\,000\,000$, giving simplicity throughout that range. Take $H=24\,000\,000$. Count each distinct **signed** ordinate once, writing $m_\gamma$ for the multiplicity. Fiorilli's formula gives $\langle S^2\rangle=\sum_\gamma m_\gamma^2/(1/4+\gamma^2)$. For the sum with *linear* multiplicity, the primitive odd-character formula gives $b=\sum_\gamma m_\gamma/(1/4+\gamma^2)=\log(4/\pi)-\gamma_E+2\beta'(1)/\beta(1)$. FLINT encloses $b$ strictly below $0.15557$ using the primitive $L$-function jet at 1. [Platt, §§3 and 7](https://arxiv.org/pdf/1305.3087) · [Fiorilli–Martin, Lemma 3.5](https://arxiv.org/pdf/0912.4908v3#page=27)

Let $N(t)$ count zeros of both signs with $|\gamma|\le t$ with multiplicity, and put $F(t)=(t/\pi)\log(4t/(2\pi e))$. For $t\ge5/7$, Bennett, Martin, O'Bryant and Rechnitzer's Corollary 1.2 gives $|N(t)-F(t)|\le0.298\log(4t)+4.358$. For $t\ge H-1$ the error is at most $\log t$ since $\log4<2$ and $\log(H-1)>13$. Also $F(t)+\log t\le t\log t$ there. For $t=|\gamma|\ge H$, $F'(v)=\pi^{-1}\log(2v/\pi)\le\log(t+1)$ on $[t-1,t+1]$. Thus

$$
m_\gamma\le N(t+1)-N(t-1)\le4\log(t+1)\le5\log t.
$$

For $T\ge H$ there are at most $N(2T)\le 2T\log(2T)$ zeros with multiplicity in $T<|\gamma|\le2T$. Their contribution with multiplicity squared is at most $5\log(2T)N(2T)/T^2\le10\log^2(2T)/T$. Summing over $T=2^jH$ and using $\log(2H)<18$, $\log 2<1$ gives the bound

$$
\frac{10}{H}\sum_{j\ge0}\frac{(18+j)^2}{2^j}
=\frac{10(2\cdot18^2+4\cdot18+6)}{H}=0.0003025 .
$$

The low squared contribution is bounded by $b$ because all low zeros are simple. Adding the high bound gives $\langle S^2\rangle<0.1558725=62349/400000$. This overcounts the positive high linear contribution already present in $b$. [Bennett, Martin, O'Bryant and Rechnitzer, Corollary 1.2](https://arxiv.org/pdf/2005.02989#page=2)

## 3. A pointwise majorant of the losing race

Choose $a=7/4$, $c=51/64$, $d=-59/64$, and put

$$
H(y)=1-a E(e^y)+c(X(y)-d)^2,\qquad r=1-a+cd^2,\quad l=-2cd .
$$

On $E(e^y)\le0$ we have $H(y)\ge1$. Writing $H=r+lX+cX^2-aS$ and using the preceding identities gives the rigorous upper bound

$$
\langle H^2\rangle \le
r^2+(2rc+l^2-2al)w+
c^2\left(3w^2-\frac32\sum_jv_j^2\right)+
a^2\frac{62349}{400000}\le \frac{295277}{6250000}=0.04724432 .
$$

This proves the asserted lower logarithmic density for the strict lead. The integer-index and continuous versions agree because the sign of $D$ is constant on $[n,n+1)$ and the cumulative difference between weights $1/n$ and $\log(1+1/n)$ is bounded. For any $0<\varepsilon<1/a$, the same pointwise argument gives $\overline\delta_{\log}(E<\varepsilon)\le\langle H^2\rangle/(1-a\varepsilon)^2$. Weak convergence gives $\mu((-\infty,\varepsilon))\le\underline\delta_{\log}(E<\varepsilon)$. Taking $\varepsilon\downarrow0$ proves the claim for $\mu((-\infty,0])$, including a possible atom.

## Source and computational scope

The 2026 revision of Hayani proves a density-one statement for the $p^{-1/2}$-weighted race. For the ordinary race studied here, Devin supplies existence from a finite block of ordinates whose rational span intersects the span of **all** remaining ordinates trivially. Martin–Ng give another sufficient criterion with three self-sufficient ordinates. Our certified bounded-length relations suffice for the fourth moment. They leave both global criteria unproved. Kaczorowski–Ramaré allow countably many exceptional threshold values and do not identify zero as a regular threshold. [Hayani, Corollary 1.2](https://arxiv.org/html/2512.23302v3) · [Devin, Theorem 2.2](https://arxiv.org/pdf/1706.06394#page=7) · [Martin–Ng, Theorem 1.5](https://arxiv.org/pdf/1710.00088#page=4) · [Kaczorowski–Ramaré, Theorem 3](https://www.impan.pl/shop/publication/transaction/download/product/82202#page=6)

The brackets have centers $k/2^{42}$ and radius $2^{-42}$. The 3,130 candidates came from lcalc at mesh $0.06$, followed by one FLINT Newton step. Verification uses the integer centers alone. FLINT checks opposite signs of Hardy $Z$ at each pair of endpoints and the total zero count by the following argument.

Take $T=3000$. Define $\theta(t)$ for the odd primitive $\chi_4$ by the continuous Hardy phase with $\theta(0)=0$. On the zero-free half-plane $\Re s>1/2$ take the logarithm of $\beta(s)$ continued from the real axis. At real $\sigma>0$ its Dirichlet series is alternating and positive. Between consecutive zeros on the critical line, $\theta(t)+\arg\beta(1/2+it)$ is an integral multiple of $\pi$ since the Hardy function is real. It is zero at $t=0$ and increases by $m\pi$ when crossing a zero of multiplicity $m$, by taking the continuous argument on the right side of the line. Hence the number of positive ordinates through $T$, with multiplicities, equals $(\theta(T)+\arg\beta(1/2+iT))/\pi$ whenever the endpoint is nonzero.

At $2+iT$ one can use the principal argument since $|\beta(2+it)-1|\le\zeta(2)-1<1$. Continue horizontally from $2+iT$ to $1/2+iT$ in 6,144 steps of length $2^{-12}$. A complex interval evaluation on each entire segment puts its image in an open coordinate half-plane. Within such a half-plane the net angle change equals the principal argument of the quotient of the endpoint values. Adding those changes and $\theta(T)$ with 96-bit ball arithmetic encloses an integer within $1/4$ of 3,130. Thus the brackets account for all positive zeros below 3000, including multiplicities. Both the zero-count test and each endpoint sign are required. [Count implementation](count.h) · [Bracket and FLINT verifier](certify.c)

The rational checker separates all pair-frequency centers by at least 12,864 units of $2^{-42}$ and separates each from every possible zero center by at least 1,646,330 units. The radii in these two checks are respectively two plus two units and two plus one unit. It also computes directed bounds for the moments. A second run on the smaller set uses PARI/GP candidates from **lfunzeros(-4,[0,300])**. For this set it directly checks strict signs at every pair-frequency interval with FLINT and gets $\underline\delta_{\log}(D>0)\ge0.94193861$ using $(a,c,d)=(25/16,49/64,-13/16)$. FLINT 3.4.0 was used locally. [FLINT Hardy $Z$ documentation](https://flintlib.org/doc/acb_dirichlet/index.html#hardy-z-functions) · [Pinned Hardy $Z$ implementation](https://github.com/flintlib/flint/blob/v3.4.0/src/acb_dirichlet/hardy_z.c)

## A counterexample to inferring continuity from the finite moments

Keep the actual joint limiting law of the low phases, hence the same $X$. On a product extension choose an independent Bernoulli variable $B$ with $\Pr(B=1)=p=1/1000$. Put $E'=0$ when $B=1$ and $E'=(1+X)/(1-p)$ otherwise. Then $\mathbb E[E'\mid\text{low phases}]=1+X$. Consequently $E'-1-X$ is orthogonal to *every* bounded function of the low phases. All the mixed first-order identities used in the majorant hold, yet $\Pr(E'=0)\ge p$. Its variance is $(w+p)/(1-p)$, below the available variance upper bound for these brackets. Adding an independent mean-zero bounded noise on $\{B=0\}$ raises this variance to a prescribed larger value while preserving the atom and the conditional mean. This is a probabilistic counterexample to the finite-moment implication. The added random variable has no claimed beta-zero Fourier expansion.

Run the complete check from the repository root. On a different installation set **FLINT_PREFIX** to the FLINT installation prefix containing its include and lib directories.

~~~sh
python3 -B research/idoneal/follow-ons/snakemath/prime-race/replay.py
~~~
