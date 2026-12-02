# An explicit lower logarithmic density for the reverse race modulo four

The bounded scalar test gives the strongest result here, a strict reverse lower logarithmic density greater than $10^{-8}$. The argument below gives a second certificate using a product over eleven phases. [Stronger theorem and replay](SCALAR.md)

**Riesz-product theorem.** Assume GRH for the Dirichlet beta function. With $D(x)=\pi(x;4,3)-\pi(x;4,1)$, the strict reverse race satisfies

$$
\underline\delta_{\log}(D<0)>2\cdot10^{-9}.
$$

Consequently $\overline\delta_{\log}(D>0)<0.999999998$. The statements concern lower and upper densities and require no linear-independence assumption on the zeros. Kaczorowski's Corollary 2 already gives a qualitative positive lower density and arbitrarily large sign excursions in every sufficiently large multiplicative interval. The calculation here supplies an explicit lower bound for the strict reverse logarithmic density. [Kaczorowski, printed p. 230](https://www.numdam.org/item/AST_1992__209__227_0.pdf#page=5) · [Finite certificate](receipt.json)

## 1. Construct a nonnegative test polynomial with negative weighted mean

Put $F(y)=ye^{-y/2}D(e^y)$ for $y\ge\log 2$. Its logarithmic-time $B^2$ expansion is
$$
F(y)\sim 1+\sum_{\gamma\ne0}^{*}\frac{m_\gamma e^{i\gamma y}}{1/2+i\gamma}.
$$
Here the sum is over distinct signed ordinates of beta zeros and $m_\gamma$ is their multiplicity. The central value is positive by the alternating series. The expansion supplies convergence in mean square, hence determines the mean after multiplication by any fixed trigonometric polynomial. This theorem uses only the GRH input for this character. Write brackets for logarithmic-time means. [Fiorilli, Lemmas 2.1, 2.2 and 2.5](https://arxiv.org/pdf/1210.6946v2#page=8) · [Character and normalization](../inputs/PRIOR.md)

For the first eleven positive simple ordinates $\gamma_j$, use the coefficient vectors $u_j$ in this order.

| Indices $j$ | $u_j$ |
|---|---|
| 1–2 | $(1,2,3,3,2,1)$ |
| 3–5 | $(1,2,2,1)$ |
| 6–8 | $(1,2,1)$ |
| 9–11 | $(1,1)$ |

For each row write $d_j=\operatorname{length}(u_j)-1$, $C_j=\sum_k u_{jk}^2$ and
$$
W_j(z)=\frac{|\sum_{k=0}^{d_j}u_{jk}z^k|^2}{C_j},\qquad
W(y)=\prod_j W_j(i e^{i\gamma_j y}),\qquad
M=\prod_j\frac{(\sum_k u_{jk})^2}{C_j}.
$$
Then $0\le W(y)\le M$. The constant Fourier coefficient of each factor as a function of its individual phase is one. Its coefficient at the positive first harmonic is $i c_j$, where $c_j=\sum_k u_{jk}u_{j,k+1}/C_j$.

A finite check gives the only coincidences relevant to the mean. In the box $|k_j|\le d_j$, the only combination $\sum_j k_j\gamma_j$ equal to zero is the all-zero vector. The only combinations equal to a signed beta ordinate are the eleven positive and eleven negative unit vectors. Thus $\langle W\rangle=1$, and pairing the Fourier coefficients of $F$ and $W$ gives
$$
\langle FW\rangle=1-\sum_{j=1}^{11}c_j\frac{2\gamma_j}{1/4+\gamma_j^2}=-a,
\qquad \frac{a}{M}>\frac{253}{10^9}.
$$
The sign follows from $\operatorname{Re}((-i)c_j/(1/2+i\gamma_j))=-c_j\gamma_j/(1/4+\gamma_j^2)$.

The input is a complete signed-by-conjugation census through height 3000 with interval centers on the $2^{-42}$ grid and radius $2^{-42}$. Every frequency in the box is below 456 in absolute value, and its radius on this grid is at most $\sum d_j=28$. The checker splits the box in two, enumerates both half-sums with multiplicity, and uses exact binary searches to count every interval intersection. It finds only the expected hits among 140,072,625 vectors and 340 targets, including zero. Negation covers the negative targets. The ratio $a/M$ is bounded below using rational upper endpoints for the ordinates since $2t/(1/4+t^2)$ decreases for $t>1/2$. [Zero census and its proof](../inputs/PRIOR.md) · [Checker](check_reverse.py)

## 2. Transfer the weighted mean to the strict reverse density

Take $H=2^{34}$ and let $F_H$ be the finite sum including the mean and all signed ordinates of absolute value at most $H$. Write $R=F-F_H$. The two estimates needed are
$$
\|F_H\|_\infty<103,\qquad \langle |R|^2\rangle<7.5\cdot10^{-7}.
$$

To prove the first, let $N(t)$ count signed beta ordinates of absolute value at most $t$, with multiplicity. The census shows $N(6)=0$. The Bennett–Martin–O’Bryant–Rechnitzer estimate at conductor four implies, for $t\ge6$,
$$
N(t)\le (t/3)\log t + 0.3\log(4t)+4.4.
$$
Indeed, their main term is $(t/\pi)\log(2t/(\pi e))$ and their error is at most $0.298\log(4t)+4.358$. Partial summation gives $\|F_H\|_\infty\le1+N(H)/H+\int_6^H N(t)dt/t^2$. The main part of the integral is at most $(\log H)^2/6$. The integral of the error is at most $(0.3(\log24+1)+4.4)/6<1$. Together with $\log2<0.694$ these inequalities give the stated bound. [BMOR, Corollary 1.2](https://arxiv.org/pdf/2005.02989#page=2)

For the second, the same zero count yields $m_\gamma\le5\log|\gamma|$ and $N(t)\le t\log t$ for $t\ge10^6$. Consequently the tail mean square, which sums the **squared** multiplicities divided by $1/4+\gamma^2$, has contribution at most $10\log^2(2t)/t$ from each shell $t<|\gamma|\le2t$. With $t=2^j H$ the total is at most
$$
\frac{10}{H}\big(2L^2+4L\log2+6(\log2)^2\big),\qquad L=\log(2H).
$$
This is below $7.5\cdot10^{-7}$. The argument permits repeated zeros above the local census. [Multiplicity and shell derivation](../inputs/PRIOR.md) · [Exact rational inequalities](check_reverse.py)

Finally, take averaging intervals $[\log 2,Y]$ on which the proportion with $F<0$ tends to its lower limit $d$. Divide the inequality $-FW\le M\mathbf1_{F<0}(|F_H|+|R|)$ by $M$ and average. Cauchy–Schwarz on the residual term gives
$$
253\cdot10^{-9}<a/M\le103d+\sqrt{7.5\cdot10^{-7}d}.
$$
At $d=2\cdot10^{-9}$ the right side is less than $245\cdot10^{-9}$, and it increases with $d$. This proves the theorem. The argument bypasses the possibility of positive limiting mass at zero by working directly with the strict event.

Run `python3 -B check_reverse.py` from this directory. The standard-library checker verifies the finite spectrum and all final rational inequalities. The linked beta-zero certificate supplies the analytic signs and completeness of its input intervals. The distributional expansion and the zero-counting estimate are imported mathematical results.
