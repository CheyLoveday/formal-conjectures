# A lower logarithmic density bound for the ordinary race modulo four

**Subsequent result, 2 December 2026.** A fourth-moment calculation using 1,399 low beta zeros raises the ordinary race's lower logarithmic density to **0.95275568** under Dirichlet GRH. Existence of the density remains open. The variance argument below supplies the high-zero estimate. [New proof and interval certificates](../snakemath/prime-race/README.md)

Write $D(x)=\pi(x;4,3)-\pi(x;4,1)$, and define

$$
P(X)=\frac{1}{\log X}\sum_{\substack{2\le n<X\\D(n)>0}}\frac{1}{n}.
$$

**Claim.** With the Dirichlet GRH theorem as an external input, one has

$$
\frac45 < \frac{25000}{31129}\le \liminf_{X\to\infty}P(X)
\le \limsup_{X\to\infty}P(X)<1.
$$

This is a human derivation with an exact arithmetic check. It reduces the mod-four catalogue question to the existence of the limit. The argument uses neither independence of zero ordinates nor simplicity of arbitrarily high zeros. Priority for the explicit lower bound has not been established. [Prime-race problem and GRH source](README.md)

## 1. Identify the probability distribution

Let $E(x)=(\log x)D(x)/\sqrt{x}$. The unit group modulo four has one square residue and one nonsquare residue, hence $\rho(4)=2$. Fiorilli's normalized square-versus-nonsquare race is exactly $E(x)$ at this modulus. Under Dirichlet GRH, $E(e^y)$ with $y$ uniform on $[2,Y]$ converges weakly in law as $Y\to\infty$ to a probability measure $\mu$. Fiorilli's moment formula concerns that same measure. The product of nonprincipal quadratic $L$-functions specializes to the single primitive, odd Dirichlet beta function $\beta=L(s,\chi_4)$. Its central value exceeds $1-1/\sqrt{3}>0$ by the alternating series. Thus the central multiplicity vanishes, the mean of $\mu$ is one, and its variance is

$$
V=\sum_{\gamma\ne0}^{*}\frac{m_\gamma^2}{1/4+\gamma^2}.
$$

The star counts distinct **signed** ordinates, and $m_\gamma$ is the multiplicity at $1/2+i\gamma$. Complex conjugation pairs the two signs. [Fiorilli, arXiv v2, Lemmas 2.1, 2.2 and 2.5](https://arxiv.org/pdf/1210.6946v2#page=8)

## 2. Bound the sum with linear multiplicity

Write $b=\sum_\gamma^*m_\gamma/(1/4+\gamma^2)$. The conductor is four and $\chi_4(-1)=-1$, so the primitive explicit formula gives

$$
b=\log(4/\pi)-\gamma_E+2\beta'(1)/\beta(1).
$$

Here $\gamma_E$ denotes Euler's constant. [Fiorilli–Martin, arXiv v3, Definition 1.3 and Lemma 3.5](https://arxiv.org/pdf/0912.4908v3#page=27)

The alternating beta series at one ends below the true value when truncated at $k=401$, indexing from zero. Differentiation of the Dirichlet series is valid on compact subsets of $\Re s>0$ by summation by parts. The derivative series at one has terms $(-1)^{k+1}\log(2k+1)/(2k+1)$, decreasing in magnitude from $k=1$. Its partial sum through $k=401$ is an upper bound. These bounds give $\beta'(1)/\beta(1)<0.26$. Also $\pi>3$ gives $\log(4/\pi)<\log(4/3)<0.29$, and $\gamma_E>H_{100}-\log(101)>0.57$. Hence $b<0.24$.

The checker computes each logarithm after reduction to $1\le x\le2$. With $z=(x-1)/(x+1)$, the first 12 terms of $2\sum_{j\ge0} z^{2j+1}/(2j+1)$ underestimate $\log x$ by at most $2z^{25}/(25(1-z^2))$. All subsequent rounding is outward in rational arithmetic. [Exact checker](check_variance.py)

## 3. Control unknown multiplicities at high zeros

Set $H=10^6$. Platt's computation covers the primitive character modulo four through height $25\,000\,000$. The simplicity inference uses the method in the paper. Each certified sign change in a disjoint interval supplies at least one zero. The total number agreed with the Turing-method count, which counts zeros with multiplicity. Consequently each such interval accounts for a single simple zero through $H$, including negative ordinates by conjugation. This argument relies on Platt's published computation. The local checker evaluates the bounds here using that input. [Platt, §§3 and 7, especially the handling of close pairs and triples](https://arxiv.org/pdf/1305.3087)

Let $N(t)$ count zeros of $\beta$ with $|\gamma|\le t$, with multiplicity. Put $F(t)=(t/\pi)\log(4t/(2\pi e))$. For $t\ge5/7$, an explicit zero-counting theorem gives $|N(t)-F(t)|\le0.298\log(4t)+4.358$. At $t\ge H-1$ the error is at most $\log t$, since $\log4<2$ and $\log(H-1)>13$. In particular, $N(t)\le t\log t$ there, using $F(t)\le(t/\pi)\log t$. [Bennett, Martin, O'Bryant and Rechnitzer, Corollary 1.2](https://arxiv.org/pdf/2005.02989#page=2)

For an ordinate with $t=|\gamma|\ge H$, use $F'(v)=\pi^{-1}\log(2v/\pi)\le\log(t+1)$ on $[t-1,t+1]$. Then

$$
m_\gamma\le N(t+1)-N(t-1)\le4\log(t+1)\le5\log t .
$$

For $T\ge H$, the number of zeros counted with multiplicity in $T<|\gamma|\le 2T$ is at most $2T\log(2T)$. The contribution of that shell to the sum with squared multiplicity is at most $10\log^2(2T)/T$. On summing over $T=2^jH$ and using $\log(2H)<15$, $\log2<1$, we obtain

$$
\sum_{|\gamma|>H}^{*}\frac{m_\gamma^2}{1/4+\gamma^2}
 \le\frac{10}{H}\sum_{j\ge0}\frac{(15+j)^2}{2^j}
 =\frac{5160}{10^6}.
$$

Below $H$ the squared and linear multiplicities coincide. Using the full $b$ as an upper bound for its low part gives $V<0.24+0.00516=6129/25000<1/4$.

## 4. Pass to the strict sign

Apply the one-sided Chebyshev–Cantelli inequality to $Z\sim\mu$, with mean one and variance $V$. It gives $\Pr(Z>0)\ge1/(1+V)$. The positive half-line is open, so weak convergence gives the same lower bound on the lower logarithmic density of $D(x)>0$. This use of the open set is valid even if $\mu$ puts mass at zero.

The sign is constant on every $[n,n+1)$. The harmonic sum in $P(X)$ differs from the corresponding logarithmic integral, before normalization, by $O(1)$, since $\sum_n(1/n-\log(1+1/n))$ converges. The positive lower natural density of $D(n)<0$ gives $\limsup P(X)<1$ by partial summation. [Strict windows and the upper bound](README.md)

The remaining analytic step is to prove convergence for the discontinuous indicator. One sufficient condition is $\mu(\{0\})=0$. A variance estimate bounds the size of a possible atom without excluding it. Further progress requires controlling concentration on intervals shrinking to zero, proving a sufficient property of the zero ordinates, or deriving convergence for the sign by a different method.

## 5. What suffices for existence

Let $\Gamma$ be the set of distinct positive ordinates of zeros of $\beta$. Devin's Theorem 2.2 implies continuity of $\mu$ if there exists a finite nonempty $S\subset\Gamma$ such that

$$
\operatorname{span}_{\mathbb Q} S\cap
\operatorname{span}_{\mathbb Q}(\Gamma\setminus S)=\{0\}.
$$

Indeed $D(x)=-\sum_{p\le x}\chi_4(p)$, so Devin's one-function normalization with coefficient $-1$ gives $E$ under GRH. Every positive ordinate has nonzero coefficient. Internal rational relations within $S$ are permitted. Martin–Ng's two-contestant theorem also gives existence if three ordinates are self-sufficient, meaning each lies outside the rational span of all the others in their multiset. For this race the sole relevant nonprincipal character is $\chi_4$. Platt's verified sign intervals give simplicity below a height. A relation involving even one ordinate above that height lies outside those finite checks. Neither of these independence hypotheses for $\beta$ was established by the sources examined. [Devin, Theorems 2.1–2.2](https://arxiv.org/pdf/1706.06394#page=7) · [Martin–Ng, Theorem 1.5 and Remark 1.6](https://arxiv.org/pdf/1710.00088#page=4)

Kaczorowski–Ramaré's Theorem 3 permits an at-most-countable exceptional set of thresholds even under GRH. A conclusion for almost every threshold leaves the specified strict threshold $0$ undetermined. Likewise, the two signs having positive lower natural density controls the tails of the distribution and allows a positive mass at their common boundary. [Kaczorowski–Ramaré, Theorem 3](https://www.impan.pl/shop/publication/transaction/download/product/82202#page=6)

A second sufficient condition makes a finite approximation approach precise. Let $P_T(y)$ be the constant term one plus the terms at $0<|\gamma|\le T$ in Fiorilli's Fourier expansion of $E(e^y)$, and let $\nu_T$ be its limiting law. The Besicovitch mean square of $E(e^y)-P_T(y)$ equals the omitted squared-multiplicity sum by Parseval. Step 3, with $H$ replaced by any $T\ge10^6$ and $L=\log(2T)$, bounds that sum by $B(T)=10(2L^2+4L+6)/T$. If $|E(e^y)|<\varepsilon$ and $|P_T(y)|>2\varepsilon$, the approximation error exceeds $\varepsilon$. Markov's inequality, the open-set bound for $\mu$, and the closed-set bound for $\nu_T$ give

$$
\mu(\{0\})\le\nu_T([-2\varepsilon,2\varepsilon])
+ B(T)/\varepsilon^2 .
$$

Taking $\varepsilon=T^{-1/4}$ sends the second term to zero. Thus it would suffice to prove that the first term tends to zero along an unbounded sequence of $T$. Each fixed $P_T$ that includes a zero has a continuous law. It restricts to a real-analytic trigonometric polynomial on the compact connected torus swept out by its phases. Its frequencies are distinct and its coefficients nonzero, so it is nonconstant on the orbit. Each level set of a nonconstant real-analytic function on this torus has Haar measure zero. The required anti-concentration estimate concerns an increasing family of polynomials. Fixed-$T$ continuity supplies no uniform rate over the family. [Fiorilli, Fourier expansion and Parseval](https://arxiv.org/pdf/1210.6946v2#page=11) · [Devin, Theorem 1 on finite frequency sums](https://arxiv.org/pdf/1909.03975#page=2)
