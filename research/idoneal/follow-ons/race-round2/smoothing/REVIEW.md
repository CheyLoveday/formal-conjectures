# Independent review of the Gaussian sign transition

The two endpoint signs, strict monotonicity of the minimum and transfer of sign densities hold under the stated Dirichlet GRH and the recorded zero certificates. A Stepanov almost-periodicity theorem gives two further conclusions for the actual convolution. At and above the critical time the lead is eventually positive, including the transition itself. Below the critical time both signs have positive lower natural density and neither has a natural density. The arguments here concern the Gaussian applied to the normalized prime-count difference in logarithmic time. [Theorem and endpoint implementations](README.md) · [Kaczorowski and Ramaré, Theorem 1(d),(e)](https://www.impan.pl/shop/publication/transaction/download/product/82202#page=5)

## 1. Check the minimum and the law

Use the compact closure $G$ of the one-parameter group $\alpha_t=(e^{it\gamma})_{\gamma>0}$, with one coordinate for each distinct positive beta ordinate. Under the zero-counting bound, the Gaussian-multiplied signed series converges normally on complex time strips along every shifted orbit. For $s>0$ its sum $t\mapsto F_s(g\alpha_t)$ is entire and nonconstant. A constant on one dense orbit would force a global constant, whereas the Fourier coefficient at the first ordinate is nonzero. This requires only distinct singleton frequencies.

In fact the Haar distribution is **absolutely continuous**. For any real Lebesgue-null Borel set $Z$, the preimage of $Z$ on each orbit has length zero. The derivative of the real analytic orbit function has isolated zeros, and away from them countably many local intervals admit Lipschitz inverse maps. Haar invariance and Fubini over $0\le t\le1$ give $\Pr_G(F_s\in Z)=0$. In particular both strict sign sets are continuity sets for weak convergence.

Uniform convergence for $s$ in each compact subinterval of $(0,\infty)$ makes the minimum $m(s)$ continuous. For every $g$ there is a time interval on which $F_s(g\alpha_t)>m(s)$. A strictly positive Gaussian puts positive mass on that interval, so $F_{s+h}(g)>m(s)$ for $h>0$. The minimum over compact $G$ retains strictness. The opposite endpoint signs then imply one transition. A negative value gives a nonempty open set of positive Haar probability. For the positive sign, the unit mean and the variance bound give $\Pr_G(F_s>0)\ge1/(1+V)>1/2$ by the one-sided variance inequality. The zero set has Haar probability zero also when $m(s)=0$.

## 2. Independently check the numerical bracket

For $M=500001$ write $w_k=(1-|k|/M)_+$. The first coefficient of the normalized squared Fejér kernel is $b=\sum_k w_kw_{k+1}/\sum_k w_k^2$. Here $\sum w_k^2=(2M^2+1)/(3M)$ and $\frac12\sum(w_{k+1}-w_k)^2=1/M$, whence $b=1-3/(2M^2+1)$. In the product of 64 shifted kernels every exponent has absolute value at most $2M-2$. A single extra harmonic increases that bound to $2M-1$. An integer relation with a larger *total* coefficient sum is harmless when its individual coefficients still lie in the tested cube, because the certificate excludes every nonzero vector in that cube. The mass of the product kernel is one, and the weighted integral of the first 64 harmonic pairs is exactly $-b$ times their amplitude sum. The remaining frequencies are bounded pointwise before averaging. Independent rational independence of an infinite spectrum is unnecessary.

A separate PARI/GP calculation read the retained 64 rows as $U$, formed $d=Uk$ with the $2^{-2304}$-scaled integer centers $k$, and applied exact quadratic-form elimination to $G_0=UU^t+dd^t$. It returned $\det U=-1$ and $\lfloor\sqrt{\min_i h_i/(64^2+64)}\rfloor=362678528$, where $h_i$ are the diagonal pivots returned by `qfgaussred(G0)`. The last nonzero coefficient of an integer combination of the basis rows gives the lower bound $\min_i h_i$ on its squared length. A genuine relation of coefficient height $H$ would give length squared at most $(64^2+64)H^2$ using the bracket errors. The tested height $1,000,001$ is strictly below the resulting bound. This check reused the supplied zero brackets and transformation. [Lattice data](basis.json) · [General lattice reduction](../lattice/README.md)

I independently checked both margins using the first 256 of the original $2^{-42}$ brackets and exact rational arithmetic. For every positive ordinate put $A_s(t)=2e^{-st^2}/\sqrt{1/4+t^2}$. Since this decreases in $t$, its two interval endpoints can be evaluated separately. For each of the first 256 ordinates, $z=st^2/256<1$. The degree-41 and degree-40 alternating Taylor sums at $-z$ enclose $e^{-z}$. I rounded each bound outwards on the grid $10^{-44}$ and squared eight times with the same outward rounding. An integer square root of $\lfloor 10^{88}(t^2+1/4)\rfloor$ bounds the denominator on that grid. The first omitted bracket is above 360. The full two-sided sum $\sum m_\gamma/(1/4+\gamma^2)<0.156$ and the decreasing factor $\sqrt{1/4+t^2}e^{-st^2}$ bound the remaining amplitude by $0.156\cdot361\cdot2^{-170}$. Indeed $s_-360^2>170$ and $e>2$. [Original brackets](../inputs/beta-census-3000.txt) · [Total linear-multiplicity sum](../variance/README.md)

Using a lower bound on the 64-term sum and upper bounds on the remaining amplitudes at $s_-$, and upper bounds throughout at $s_+$, gave

$$
m(0.00133666944130)\le -2.974521\cdot10^{-11},\qquad
m(0.00133666944240)\ge 1.872852\cdot10^{-11}.
$$

Both inequalities include outward rounding and the analytic tail. The project's FLINT check sums 3,130 intervals and uses a separate tail estimate. [FLINT endpoint program](ends.c)

## 3. Transfer from the half-line and strengthen it to pointwise convergence

First, the one-sided Besicovitch argument in the theorem suffices for logarithmic densities. Write $T_sf=G_s*f$ with the centered Gaussian $G_s$ of variance $2s$. For each approximating error $r$ extended by zero to negative arguments, Jensen bounds the mean square of $T_sr$ by a Gaussian average of translated mean squares. At every fixed translation the limsup is bounded by the unshifted Besicovitch squared seminorm. The bound $\int_0^Y|r|^2\le C(1+Y)$ gives the integrable majorant $C(2+|t|)G_s(t)$ for $Y\ge1$. Reverse Fatou therefore gives contraction. Smoothing the difference of a whole-line polynomial and its zero extension adds a Gaussian boundary tail tending to zero. This proves equality in the one-sided $B^2$ seminorm with the orbit series. A $B^2$ error can have isolated persistent spikes, so a stronger input is needed for eventual assertions.

For that input put $\chi=\chi_{-4}$, $L(s,\chi)=\beta(s)$, $\psi_\chi(x)=\sum_{n\le x}\Lambda(n)\chi(n)$ and $P(y)=e^{-y/2}\psi_\chi(e^y)$. Kaczorowski–Ramaré provide a bilateral Stepanov $S^2$-almost-periodic representative $\Phi$. Their Theorem 1(d),(e) gives $\Phi(y)=-P(y)+O(e^{-y/2})$ for $y\ge1$ off the jump points. Indeed $\beta$ is a primitive nonprincipal odd-character function, $\beta(1/2)>0$ by the alternating series, and its only gamma factor has $\lambda=\mu=1/2$. The trivial-zero correction is the integral from 1 to $y$ of $e^{-u}/(1-e^{-2u})$, which is bounded for $y\ge1$. In particular the integrals of $|P|$ over unit intervals in the positive half-line are uniformly bounded. [Theorem 1(a),(d),(e) and equation (4)](https://www.impan.pl/shop/publication/transaction/download/product/82202#page=5)

Let $J_\chi(x)=\sum_{p^k\le x}\chi(p)^k/k$. Partial summation gives

$$
y e^{-y/2}J_\chi(e^y)
=P(y)+y\int_{\log2}^{y}e^{(v-y)/2}\frac{P(v)}{v^2}\,dv
=P(y)+O(1/y).
$$

On the range $v\ge y/2$, factor out $4/y$ and sum the geometrically weighted unit-interval bounds. On the earlier range the contribution is $O(y^2 e^{-y/4})$ by the same local bounds. Removing prime powers from $-J_\chi$ adds $(\pi(e^{y/2})-1)/2$ for large $y$ and an $O(ye^{y/3})$ contribution from powers of exponent at least three. The normalized square correction tends to one by the prime number theorem. Thus the original normalized count satisfies $f(y)=1+\Phi(y)+o(1)$ in the uniform essential sense as $y\to\infty$.

Gaussian convolution takes $S^2$-almost-periodic functions to uniformly Bohr almost-periodic functions. The uniform convolution norm is bounded by the $S^2$ norm times the sum of the Gaussian suprema on integer unit intervals, by Cauchy–Schwarz. Apply this to Stepanov almost periods or to approximating trigonometric polynomials. Convolution of the essential $o(1)$ remainder tends to zero at $+\infty$ by separating a late half-line from the integrable Gaussian boundary tail. The full-line contribution from the negative half-line is also negligible by the uniform unit-interval bounds on $\Phi$. Consequently $f_s$ is asymptotic pointwise to the Bohr function $1+T_s\Phi$. This Bohr function and $F_s(\alpha_y)$ coincide: their difference has one-sided $B^2$ seminorm zero by the half-line transfer above, and a nonzero continuous Bohr almost-periodic function has positive mean square. We have therefore proved

$$
f_s(y)-F_s(\alpha_y)\longrightarrow0\quad(y\to\infty),\qquad s>0.
$$

## 4. The secondary term at the critical time

The sign at the endpoint follows by retaining the next term in the arithmetic comparison. Set $h=1+\Phi$ and $k(w)=\mathbf1_{w\ge0}e^{-w/2}$. The two-term prime number theorem gives $y e^{-y/2}\pi(e^{y/2})/2=1+2/y+O(y^{-2})$. This follows by two integrations by parts for the logarithmic integral and the classical prime number theorem with error. [Explicit remainder estimate for the logarithmic integral](https://arxiv.org/abs/2204.01980)

In the Abel integral above substitute $w=y-v$. On $0\le w\le y/2$ we have $y/(y-w)^2=1/y+O(w/y^2)$. The integral of $(1+w)e^{-w/2}|P(y-w)|$ over that interval is bounded uniformly by summing the unit-interval bounds for $P$. The earlier half of the original integral is exponentially small. Replacing $-P$ by $\Phi$ contributes an exponentially small error there on $w\le y/2$, and extending the convolution $k*\Phi$ to the whole past costs an exponentially small tail by the bilateral unit-interval bounds. Thus the prime-power difference and the prime-square term give, essentially uniformly,

$$
f(y)=h(y)+\frac{(k*h)(y)}{y}+O(y^{-2}).
$$

In particular the sign of the secondary term is positive in front of $k*h$. Its constant contribution is exactly $2/y$ because $\int k=2$.

The function $k*h$ is bounded on the whole line by the unit-interval estimates. For $|t|\le y/2$ we have $|(y-t)^{-1}-y^{-1}|\le2|t|/y^2$. Thus the central part of the error made when pulling $1/y$ outside convolution is at most $2\|k*h\|_\infty y^{-2}\int |t|G_s(t)\,dt$. On this same range the smoothed arithmetic remainder is at most $4C/y^2$. For the complementary range $|t|>y/2$, use the original functions $f,h$ directly, avoiding a denominator near zero. Each tail integral against $|f(y-t)|+|h(y-t)|+|(k*h)(y-t)|$ is bounded by a uniform unit-interval constant times $\sum_{|j|\ge y/2-2}\sup_{t\in[j,j+1]}G_s(t)=O_s(e^{-c_s' y^2})$ for some $c_s'>0$. These bounds give the pointwise expansion

$$
f_s(y)=F_s(\alpha_y)+\frac{J_s(\alpha_y)}{y}+O_s(y^{-2}),\qquad
J_s(g)=\int_0^\infty e^{-w/2}F_s(g\alpha_{-w})\,dw.
$$

Here Gaussian convolution commutes with $k$ by absolute integration using the unit-interval bounds. If $m(s)=0$, $F_s$ is nonnegative on $G$ and positive on an open set. Every negative half-orbit is dense in $G$, so $J_s(g)>0$ for every $g$. Continuity and compactness give $c_s=\min_G J_s>0$. In particular at $s=s_*$ the actual smoothed race satisfies $f_s(y)\ge c_s/y-O_s(y^{-2})>0$ for every sufficiently large $y$.

## 5. Consequences for natural density

* If $s>s_*$, the minimum is positive, so the actual count after convolution is positive for all sufficiently large $y$.
* If $0<s<s_*$, each strict sign occurs with a fixed margin on some orbit interval of fixed length. By uniform almost periodicity such intervals recur with bounded gaps in logarithmic time. They persist for the actual convolution at all sufficiently late returns. Each sign then has positive lower natural density in $x$. For example, for every large $X$ there is an interval of that sign in $[Xe^{-L},X]$ of length at least $cX$ with fixed $L,c>0$. A natural density $d$ would force the relative proportion within every sufficiently late interval $[a,e^h a]$ of fixed log-length $h>0$ to tend to $d$. The pure positive and pure negative intervals force incompatible limits.
* At $s=s_*$, the preceding positive secondary term gives eventual strict positivity and hence natural density one.

The natural-density conclusions also hold for integer sampling $x=n$. For $s<s_*$ the sign intervals contain all their integers, and for $s\ge s_*$ eventual positivity applies directly.

## 6. Uniform logarithmic windows for the ordinary race

The arithmetic comparison above also upgrades the ordinary moment bounds to lower densities uniform in the starting point of a logarithmic window. Each Stepanov $S^1$-almost-periodic function has its mean uniformly on $[u,u+L]$ as $L$ tends to infinity. Approximation in the Stepanov norm by a trigonometric polynomial gives an error at most $(1+1/L)$ times the norm. For a nonconstant character the window mean has absolute value at most $2/(L|\gamma|)$ at every starting point. Products of an $S^2$ function with a bounded trigonometric polynomial remain $S^2$, and its modulus squared is $S^1$-almost-periodic by the difference-of-squares inequality and Cauchy–Schwarz on unit intervals. These observations apply to the first-round head, the two-square majorant and the reverse tests. [Two-square majorant](../moments/README.md) · [Strict reverse polynomial](../reverse/SCALAR.md)

The essential remainder $f-(1+\Phi)$ tends to zero uniformly at late times. For starts $u\ge\log 2$, any initial segment before a fixed cutoff has bounded total $L^2$ mass and contributes $O(1/L)$ to the squared mean. Hence the same mean estimates hold uniformly over all such starts, including the cross terms.

Concretely, let $F_H$ and $W$ be the head at height $2^{34}$ and the bounded scalar test from the reverse argument. The uniform bounds are $-\langle fW\rangle>1.2\cdot10^{-6}$ and $\langle|f-F_H|^2\rangle<7.5\cdot10^{-7}$, with $0\le W\le1$ and $|F_H|<103$. Choose any sequence of windows approaching the liminf of the infimum of reverse proportions. The pointwise inequality $-fW\le\mathbf1_{f<0}(103+|f-F_H|)$ and Cauchy–Schwarz give

$$
1.2\cdot10^{-6}\le103d+\sqrt{7.5\cdot10^{-7}d}.
$$

The right-hand side at $d=10^{-8}$ is strictly below $1.2\cdot10^{-6}$, so the strict lower bound survives the two limiting operations. The forward two-square majorant gives the uniform lower bound $0.96561501$ in exactly the same windows. For the ordinary unsmoothed sign, integer and continuous window weights differ by $O(1/L)$ uniformly because $D$ is constant on each unit interval and $1/n-\log(1+1/n)$ is summable. These quantitative constants concern long uniform **logarithmic** windows. Converting to a quantitative lower **natural** density would require a specified effective window length.

## 7. Related prior results

Knapowski and Turán studied Gaussian weights $\exp(-\log^2(p/x))$ applied to individual primes of the same two residue classes. Suzuki gives their result and the original 1969 citation following equations (16) and (17). Platt and Trudgian obtained a parameter range for the prime weights $\exp(-(xp)^\alpha)$, using a sum over beta zeros with gamma-function coefficients. Lehman applied Gaussian averaging in logarithmic time to the normalized difference $\pi(x)-\operatorname{li}(x)$, obtaining the corresponding Gaussian multiplier on zeta-zero frequencies. These are close precedents for the weighting and the computational technique. The sources examined did not give the critical time for Gaussian convolution of the normalized ordinary mod-four counting difference. Priority for the numerical bracket has not been established. [Suzuki, §1](https://link.springer.com/article/10.1007/s11139-025-01238-9) · [Platt–Trudgian, Theorem 1](https://arxiv.org/pdf/1802.00089#page=2) · [Lehman, 1966](https://doi.org/10.4064/aa-11-4-397-410)
