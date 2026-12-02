# A critical smoothing time for the ordinary mod-four race

Let $D(x)=\pi(x;4,3)-\pi(x;4,1)$ and $f(y)=y e^{-y/2}D(e^y)$ for $y\ge\log 2$, extended by zero to the left. For $s>0$ define
$$
f_s(y)=\int_{\mathbb R}\frac{e^{-t^2/(4s)}}{\sqrt{4\pi s}} f(y-t)\,dt .
$$
The Gaussian is in logarithmic time and has variance $2s$. Assume the Dirichlet GRH input of the ordinary-race explicit formula.

**Theorem.** For each $s>0$ the strict leads of both signs for $f_s(\log x)$ have logarithmic densities (averaging $dx/x$). Ties have density zero. There is a unique critical time satisfying
$$
\boxed{0.00133666944130 < s_* < 0.00133666944240}.
$$
For $0<s<s_*$ the positive lead has density strictly between $1/2$ and $1$, and the reverse lead has positive density. For $s\ge s_*$ the positive lead has density one. The numerical bracket has width $1.10\cdot10^{-12}$. This theorem describes positive smoothing times. The unsmoothed race is the separate case $s=0$. [Endpoint calculations](receipt.json) · [Independent review](REVIEW.md)

### 1. Identify the limiting law

Let $G$ be the compact phase group of the signed beta-zero ordinates, with Haar probability. For a positive ordinate write $c_\gamma=m_\gamma/(1/2+i\gamma)$ and use conjugate coefficients at negative ordinates. The logarithmic-time explicit formula represents $f$ by $F=1+\sum c_\gamma\chi_\gamma$ in mean square. Gaussian convolution multiplies each Fourier coefficient by $e^{-s\gamma^2}$. Thus the weak limiting law of $f_s$ is the Haar law of
$$
F_s(g)=1+\sum_{\gamma\ne0}c_\gamma e^{-s\gamma^2}\chi_\gamma(g).
$$
The signed zero-count bound $N(T)=O(T\log T)$, with multiplicity, makes this series absolutely convergent, uniformly on $G$ for $s$ in compact subsets of $(0,\infty)$. [Fiorilli, explicit formula](https://arxiv.org/pdf/1210.6946v2) · [Explicit zero count](https://arxiv.org/pdf/2005.02989)

For completeness, convolution passes through the original half-line mean-square limit. An error $r$ extended by zero to the left satisfies $\int_0^Y |r|^2\le C(1+Y)$. For fixed shift $t$, the limsup of its shifted mean square is at most the unshifted Besicovitch squared seminorm. The shifted means for $Y\ge1$ are bounded by $C(2+|t|)$. Jensen's inequality and reverse Fatou against the Gaussian therefore prove contraction of the seminorm. The difference between smoothing a half-line trigonometric polynomial and its bilateral version tends to zero as $y\to\infty$. Apply this to the finite explicit-formula approximations, then pass to bounded Lipschitz test functions.

### 2. Establish regularity and a unique transition

Let $\alpha_t\in G$ be the native phase translation by $e^{it\gamma}$. For every $g$, the function $t\mapsto F_s(g\alpha_t)$ is real on the real line and entire in complex $t$. The Gaussian beats $e^{|\operatorname{Im} t|\,|\gamma|}$ on every bounded strip. The function is nonconstant on each such orbit. Indeed the orbit is dense and $F_s$ has a nonzero Fourier coefficient. The derivative has a discrete zero set on that orbit. Away from the critical points, countably many locally invertible charts with locally Lipschitz inverses cover the line, so the inverse image of any Lebesgue-null Borel set is null. Integrating its indicator first in time over $[0,1]$ and then in $g$ proves absolute continuity of the Haar law. In particular every single level has zero mass. Weak convergence therefore yields the strict sign densities and zero tie density.

Set $m(s)=\min_{g\in G}F_s(g)$. Uniform continuity in $s$ on compact subintervals gives continuity of $m$. For $h>0$, $F_{s+h}(g)$ is the strictly positive Gaussian average of $F_s(g\alpha_t)$. Some open time interval on each orbit lies strictly above $m(s)$. Hence $F_{s+h}(g)>m(s)$ for every $g$, and compactness gives $m(s+h)>m(s)$. As $s\to\infty$, the series converges uniformly to 1. The certified opposite endpoint signs in Step 3 now give a unique root. For $s<s_*$ the negative open set has positive Haar mass. For $s\ge s_*$ the negative set is empty and the zero level has Haar measure zero, including at the critical time. For every $s>0$ the mean is one and the variance is at most $V<0.155571$ by Parseval. Cantelli's inequality gives positive-lead density at least $1/(1+V)>1/2$. [Variance certificate](../variance/README.md)

### 3. Certify opposite signs of the minimum

Let $s_-,s_+$ be the displayed decimal endpoints and $A_j(s)=2e^{-s\gamma_j^2}/\sqrt{1/4+\gamma_j^2}$ for the 3,130 certified simple positive ordinates below 3,000. The signed tail for $s\ge1/1000$ is smaller in absolute value than $2^{-200}$. On a dyadic shell $(T,2T]$, $T=3000\cdot 2^j$, the bound $N(2T)\le2T\log(2T)$ gives at most $2\log(2T)e^{-sT^2}$. Now $\log(6000\cdot2^j)<9+j$ and $e^{-9000\cdot4^j}<2^{-9000-j}$. These inequalities also bound the tail irrespective of high multiplicities.

For $s_+$ the triangle inequality gives $m(s_+)\ge1-\sum_{j\le3130}A_j(s_+)-2^{-200}>10^{-11}$. A lower bound on $m$ cannot prove the opposite sign at $s_-$. For that endpoint use a nonnegative test polynomial on the actual phase group.

The first 64 ordinates have no nontrivial integer relation with coefficient height at most **362,678,528**. The local verifier checks 64 nested zero brackets of radius $2^{-2304}$ and the lattice determinant and Gram pivots by the [bounded-relation argument](../lattice/README.md). Take $M=500001$ and for each of these 64 phases center the normalized squared Fejér kernel $J_M$ at the phase opposite to $c_{\gamma_j}$. Let $W$ be the product of the 64 kernels. Both $W$ and $W$ times any one of these low harmonics have maximum coordinate degree at most $2(M-1)+1=1000001$. Bounded independence thus gives exactly the same integrals as independent uniform phases. In particular $\int W=1$. The first Fourier coefficient of the centered-at-zero kernel is
$$
b_M=1-\frac{3}{2M^2+1}.
$$
Indeed the Fourier coefficients of the Fejér kernel are $w_k=(1-|k|/M)_+$. Their squared sum is $(2M^2+1)/(3M)$ and half the sum of the successive squared differences is $1/M$. Dividing the lag-one correlation by the squared sum gives $b_M$.

Since $W\ge0$ and has integral one, $m(s_-)\le\int W F_{s_-}$. Taking absolute values only after the first 64 pairs gives
$$
m(s_-)\le1-b_M\sum_{j\le64}A_j(s_-)
                +\sum_{64<j\le3130}A_j(s_-)+2^{-200}<-10^{-11}.
$$
The two strict comparisons use interval exponentials and square roots on the whole coarse zero brackets. The finer 64 brackets serve the distinct task of verifying bounded independence. [Endpoint interval code](ends.c) · [Lattice and kernel checker](certificate.py) · [Retained basis](basis.json)

### 4. Consequences for the actual smoothed counts

Kaczorowski and Ramaré’s Stepanov almost-periodicity theorem strengthens the mean-square comparison to $f_s(y)-F_s(\alpha_y)\to0$ as $y\to\infty$. Above $s_*$ the minimum is strictly positive, so the actual smoothed race eventually leads at every sufficiently large argument. Below $s_*$ both signs recur with a strict margin on intervals of fixed logarithmic length and bounded gaps. Each sign has positive lower natural density in $x$, and neither natural density exists. At the critical time a second Abel-summation term from the ordinary counts resolves the possible contacts with zero. In the notation of the independent review, $f_s(y)=F_s(\alpha_y)+(k*F_s)(\alpha_y)/y+O_s(y^{-2})$, with $k(t)=e^{-t/2}\mathbf 1_{t\ge0}$. The constant term of this correction uses the $+2/y$ term of the prime-square contribution. At $s_*$ the model $F_s$ is nonnegative and nonconstant. Its one-sided convolution with $k$ is positive at every phase and has strictly positive minimum by compactness. Thus the actual smoothed lead is eventually strictly positive also at equality. The comparisons hold for continuous and integer arguments. [Uniform transfer and the critical endpoint](REVIEW.md)
