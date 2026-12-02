# The ordinary sign bounds hold uniformly on sliding logarithmic windows

Let $D(x)=\pi(x;4,3)-\pi(x;4,1)$, $b\ge\log 2$ and $L>0$. Put
$$
P_\pm(b,L)=\frac1L\int_b^{b+L}\mathbf 1_{\{\pm D(e^y)>0\}}\,dy .
$$
Under the cited GRH and analytic inputs, the two quantitative bounds survive arbitrary shifts of the starting point:
$$
\liminf_{L\to\infty}\inf_{b\ge\log2}P_+(b,L)\ge0.96561501,\qquad
\liminf_{L\to\infty}\inf_{b\ge\log2}P_-(b,L)>10^{-8}.
$$
In the original variable the intervals are $[X,Xe^L]$ with logarithmic weight. The statement does not supply a numerical minimum $L$ for these asymptotic bounds.

1. **Pass the explicit formula to uniform means.** For $f(y)=ye^{-y/2}D(e^y)$ the Kaczorowski–Ramaré theorem and partial summation give a bilateral Stepanov $S^2$ almost-periodic $A$ such that $f(y)=A(y)+o(1)$ essentially uniformly as $y\to\infty$. Its mean-square Fourier coefficients are the ordinary race's coefficients. The comparison uses $J_\chi(x)=\sum_{p^k\le x}\chi(p)^k/k$. Partial summation and the bounded unit-interval $L^1$ norms of $e^{-y/2}\psi_\chi(e^y)$ show that replacing $y e^{-y/2}J_\chi(e^y)$ by $e^{-y/2}\psi_\chi(e^y)$ costs $O(1/y)$. The squares in $J_\chi$ contribute the constant one to $f$ by the ordinary prime number theorem. Higher powers vanish after normalization. The error on any fixed compact initial interval has finite squared integral. [Boundary formula and Stepanov theorem, Theorem 1(d,e)](https://www.impan.pl/shop/publication/transaction/download/product/82202#page=5) · [Detailed transfer](../smoothing/REVIEW.md)
2. If $P,Q$ are fixed trigonometric polynomials, $(A-P)Q$ and $|A-P|^2$ are Stepanov $S^1$ almost periodic. Indeed, approximate $A$ by trigonometric polynomials in the $S^2$ norm and use Cauchy–Schwarz on every unit interval. The long means of an $S^1$ almost-periodic function converge uniformly in the window origin. This follows first for a polynomial by integrating each exponential and then by the $S^1$ approximation. Replacing $A$ by $f$ preserves these long means uniformly over $b\ge\log2$, by Step 1 and Cauchy–Schwarz. Their common values are exactly the means calculated from the fixed-origin explicit formula.
3. **Usual lead.** The losing-or-tied indicator has a pointwise polynomial-square majorant in the full $f$ and finitely many phases. Its mean involves only terms covered by Step 2 and trigonometric polynomials. Its certified upper bound is 0.03438499. Uniform convergence of that majorant's averages therefore proves the first bound, without requiring the indicator itself to have a uniform mean. [Majorant and finite certificate](../moments/README.md)
4. **Reverse lead.** Take the bounded test $0\le W\le1$ with $-\langle fW\rangle>1.2\cdot10^{-6}$ and the fixed Fourier truncation $F_H$ with $\|F_H\|_\infty<103$ and $\langle|f-F_H|^2\rangle<7.5\cdot10^{-7}$. Step 2 applies to both averages. On each window discard $f\ge0$ in the signed integral and apply Cauchy–Schwarz to the remainder. Along any sequence of windows of increasing length with reverse proportions tending to $d$ this yields
   $$
   1.2\cdot10^{-6}<103d+\sqrt{7.5\cdot10^{-7}d}.
   $$
   The right side at $d=10^{-8}$ is strictly smaller than the left side. This also applies to sequences approaching the infimum, and gives the strict second bound. [Bounded polynomial proof](../reverse/SCALAR.md)

The harmonic weights on integers give the same bounds. The sign of the ordinary race is constant on each $[n,n+1)$ and the total absolute discrepancy between $1/n$ and $\log(1+1/n)$ is bounded uniformly over all windows, including their two partial endpoint intervals.
