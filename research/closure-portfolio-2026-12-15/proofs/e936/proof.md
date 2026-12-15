# Both signs of both sequences, and the distance to the nearest full number

All four [Erdős #936 declarations](../../inputs/936.lean) hold using the [classical abc theorem in constant form](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean#L46-L50) as an external input. See the [independent checks](https://math.mit.edu/~drew/abc/). No effective constant is required.

Put $Z=2^n$ or $Z=n!$. For either sequence and any fixed integer $r\ge2$, let $d_r^\pm(Z)$ be the least **positive** distance to a positive $r$-full integer strictly above or strictly below $Z$, respectively. Being $r$-full means every prime divisor has exponent at least $r$. Then
$$
\boxed{d_r^\pm(Z)=Z^{1-1/r+o(1)}.}
$$
In particular $d_2^\pm(Z)\to\infty$. Thus eventually neither neighbour is powerful, for each of the two sequences. The eventual filter ignores $n=0,1$ and natural subtraction agrees with ordinary subtraction here for large $n$. No last exceptional index is asserted.

## A bound keeping the common divisor

For positive unequal integers $A,B$, put $M=\max(A,B)$ and $g=\gcd(A,B)$. Take $Y=A+B$ or $|A-B|$. The three terms $A/g,B/g,Y/g$ are pairwise coprime and the largest is at least $M/g$. Applying classical abc to the corresponding positive sum for fixed $q>1$ gives
$$
\operatorname{rad} Y\ge
\frac{(M/(K_q g))^{1/q}}
{\operatorname{rad}(A/g)\operatorname{rad}(B/g)} ,
$$
since the radical of $Y/g$ is at most that of $Y$. This also applies to equal inputs for the sum.

Suppose $Z\to\infty$ with $\operatorname{rad}Z=Z^{o(1)}$. For $2^n$ this radical is 2. For $n!$, the log radical is $\sum_{p\le n}\log p=O(n)$ by Chebyshev, whereas $\log(n!)\gg n\log n$ from the largest half of its factors. With $A=Z$, $B=|h|$, $0<|h|\le Z/2$, the estimate gives
$$
\operatorname{rad}(Z+h)\gg_q
\frac{Z^{1/q}}{g^{1/q}\operatorname{rad}Z\,\operatorname{rad}(|h|/g)}
\ge\frac{Z^{1/q}}{|h|\operatorname{rad}Z}
$$
in the sense that the displayed fraction on the middle right dominates the last one. This is uniform in both signs. For the four unit shifts even one exponent $q=4/3$ suffices since $\operatorname{rad}Y\le\sqrt Y$ for powerful $Y$.

## Sharp exponent and quantitative remainder

If $Y=Z+h$ is $r$-full, then $\operatorname{rad}Y\le Y^{1/r}$. Take any $\eta>0$ and choose $q$ so $1/q>1-\eta/3$. Eventually $\operatorname{rad}Z<Z^{\eta/3}$. Comparison forces $|h|\ge Z^{1-1/r-\eta}$ eventually, absorbing constants. Shifts outside the half interval already meet the lower bound. For the upper bound, consecutive positive $r$th powers near $Z$ are spaced by $O_r(Z^{1-1/r})$ by the binomial theorem. Take the previous and next strict powers also when $Z$ itself is an $r$th power. This proves both distance estimates. The exponent alone leaves constants at the boundary undecided.

Write $B_r(Y)=\prod_{v_p(Y)\ge r}p^{v_p(Y)}$. At each contributing prime $(r-1)v_p(Y)\le r(v_p(Y)-1)$, so $B_r(Y)\le (Y/\operatorname{rad}Y)^{r/(r-1)}$. For every fixed $0\le\theta<1$ this gives
$$
B_r(Z+h)\le Z^{\theta r/(r-1)+o(1)}\qquad(0<|h|\le Z^\theta)
$$
uniformly, by taking $q$ arbitrarily close to one. At a unit shift the product of primes occurring exactly once is $Y/B_2(Y)=Z^{1-o(1)}$. This avoids having to select a single prime that works for infinitely many indices.

## A family of shifts beyond the square-root scale

Take **any fixed** integer $b\ge2$. For $Z=n!$, both $n!+b^j$ and $|n!-b^j|$ have radical $M^{1+o(1)}$ as $M=\max(n!,b^j)\to\infty$, excluding zero differences. Indeed
$$
g=\gcd(n!,b^j)\le\prod_{p\mid b}p^{n/(p-1)}=\exp(O_b(n))
$$
by summing $\lfloor n/p^a\rfloor$. Thus $g$, $\operatorname{rad}(n!)$ and $\operatorname{rad}(b^j)$ are $M^{o(1)}$ uniformly, including when $n$ stays bounded. Apply the first bound and $Y\le2M$. For $Z=2^n$ the same argument applies to every fixed **odd** $b\ge3$, since $g=1$. In each family only finitely many index pairs can yield a powerful positive result. This also rules out near-cancellation to any fixed positive difference. The gcd restriction matters. With $b=2$ and $j=n-1$ the positive difference is $2^{n-1}$.

[Controls](check.py) compare literal factorization to square and cube divisibility, check the gcd step and preserve the exceptions $2^3+1=9$, $4!+1=25$, $5!+1=121$, $7!+1=5041$. They do not supply the eventual argument. The shift argument extends the radical estimate used in the local factorial research. No computational prime search is assumed to terminate uniformly.
