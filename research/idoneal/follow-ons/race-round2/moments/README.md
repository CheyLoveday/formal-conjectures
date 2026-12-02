# A lower logarithmic density of 0.96561501 for the ordinary mod-four race

Let $D(x)=\pi(x;4,3)-\pi(x;4,1)$ and $E(x)=D(x)\log(x)/\sqrt{x}$. Under the archived Dirichlet GRH input, the explicit formula and the certified zero and variance bounds used below,

$$
\underline\delta_{\log}(D>0)\ge 0.96561501,\qquad
\mu((-\infty,0])\le 0.03438499,
$$

where $\mu$ is the limiting logarithmic distribution of $E$. In particular the zero atom has mass at most $0.03438499$. With the first-round variance alone the same method gives $0.96389298$ and $0.03610702$, respectively. Existence of the logarithmic density of the strict lead remains open here. [Earlier analytic inputs and zero census](../inputs/PRIOR.md) · [Sharper variance](../variance/README.md) · [Exact computation](receipt.json)

## 1. Split the first 1,399 frequencies

In logarithmic time $y$, write $S(y)=E(e^y)-1$. Under Dirichlet GRH, $S$ has a mean-zero Besicovitch $B^2$ expansion with signed frequencies the nonzero beta ordinates. For a simple positive ordinate $\gamma_j$, the combined contribution of the two signs is a shifted cosine of variance $v_j=2/(1/4+\gamma_j^2)$. This pairing retains the original complex phase. Let $U$ be the first such cosine, $A$ the sum of indices 2 through 100, and $B$ the sum of indices 101 through 1,399. Set $X=U+A+B$ and $R=S-X$. The brackets come from the full sign-change and contour count through height 3,000. The variance inputs are $\langle S^2\rangle<0.1558725$ or $\langle S^2\rangle<0.155570206$. [Fiorilli, Lemmas 2.1, 2.2 and 2.5](https://arxiv.org/pdf/1210.6946v2#page=8) · [Zero certificate](../inputs/PRIOR.md) · [Sharper variance derivation](../variance/README.md)

## 2. A pointwise bound with two squares

Use $a>0$ and real polynomials $Q_1,Q_2$ with coefficient order $(1,U,A,B,U^2,UA,A^2)$. These integer numerators have common denominator $10,000$.

| Variance bound | $10^4a$ | $10^4Q_1$ coefficients | $10^4Q_2$ coefficients |
|---|---:|---|---|
| 0.1558725 | 23471 | 11442, 10165, 10178, 10098, −5714, −8779, −3350 | −548, −6236, −2751, 6510, −4148, −9373, −1854 |
| 0.155570206 | 24283 | 11793, 10235, 10259, 10248, −5772, −9151, −3565 | −554, −6325, −3088, 6867, −4188, −9614, −2215 |

Put $H=1-aE+Q_1^2+Q_2^2$ in logarithmic time. On $E\le0$ we have $H\ge1$, so $H^2$ majorizes the losing-or-tied indicator. Define $K=1-a(1+X)+Q_1^2+Q_2^2$. Then $H=K-aR$. The next step proves $\langle KR\rangle=0$ and identifies $\langle K^2\rangle$ with a finite product-torus moment. Orthogonality of the distinct singleton frequencies gives

$$
\langle H^2\rangle
=\mathbb E_{\mathrm{torus}}[K^2]+a^2\left(\langle S^2\rangle-\sum_{j=1}^{1399}v_j\right).
$$

The squares allow nonlinear dependence on the hundred largest coefficients, including separate coefficients for the leading cosine. The linear block captures variance from a further 1,299 ordinates.

## 3. Verify the needed orthogonality

A formal Fourier mode is an integer vector on the chosen ordinates. Opposite vectors give conjugate terms. Outside the constant, the support of $K$ lies in the union of three sets, listing one member of each conjugate pair.

| Coordinates used by the mode | Positive modes in the tested superset |
|---|---:|
| Only the first 100, total absolute coefficient sum at most four | 34,016,800 |
| One of the remaining coordinates with coefficient $+1$, and a nonzero low vector of length at most two | 26,239,800 |
| Only the remaining coordinates, total absolute coefficient sum at most two | 1,688,700 |

For $n$ coordinates the ball of integer vectors of length at most $r$ has size $\sum_{j=0}^r 2^j\binom{n}{j}\binom{r}{j}$. Choose $j$ coordinate positions, their signs and their positive multiplicities with sum at most $r$. This gives a separate count of 61,945,300 nonconstant conjugate pairs. The mixed enumeration fixes the high sign and allows both low signs. The pure enumerations reduce cancelling pairs and identify opposite vectors. [Mode enumerator](frequencies.cpp) · [Closed cardinality check](check.py)

Each input ordinate lies within one unit of its integer center, in units of $2^{-42}$. For each vector the checker adds its signed centers and encloses the frequency with radius at most four units. It encloses the absolute value, checks its lower endpoint is positive, and checks its upper endpoint is below 3,000. Sorting all positive enclosures gives a minimum gap of 27 units **after** subtracting the radii. Distinct formal modes therefore have distinct frequencies up to conjugation. Real-time Fourier orthogonality gives the same squared norm of $K$ as independent uniform phases give by Parseval on the product torus.

The only matches against the entire list of 3,130 certified positive beta zeros are the 1,399 chosen singleton coordinates. Every other mode avoids every beta zero, with minimum residual separation 16,506 units across the exclusion tests. Frequencies of $R$ are the unselected signed ordinates in the $B^2$ expansion. Since $K$ is a fixed finite trigonometric polynomial and $R$ has zero mean, this proves $\langle KR\rangle=0$. The argument uses finite relations only at the tested degrees. [Interval results](receipt.json)

## 4. Compute and transfer the bound

For a single shifted cosine of variance $v$, its torus moments of odd order vanish and its moment of order $2k$ is $\binom{2k}{k}(v/2)^k$. Independence on the finite product torus gives the moments of each block by the binomial theorem. The degree of $K^2$ requires at most order eight in the first two blocks and order four in the last. The program encloses each $v_j$ by rationals with denominator $10^{16}$, propagates lower and upper bounds through the nonnegative binomial moment sums, and selects the appropriate endpoint separately for each signed coefficient of $K^2$. All final operations use exact rational arithmetic. A synthetic increasing census with an exact third-order relation is rejected. [Rational checker](check.py) · [Full receipt](receipt.json)

The upper logarithmic density of $E\le0$ is at most $\langle H^2\rangle$. Taking its complement gives the first claim. For $0<\varepsilon<1/a$, on $E<\varepsilon$ one has $H\ge1-a\varepsilon>0$. The open-set inequality for weak convergence bounds $\mu((-\infty,\varepsilon))$ above by the lower limiting proportion in this open set, hence by $\langle H^2\rangle/(1-a\varepsilon)^2$. Continuity from above as $\varepsilon\downarrow0$ gives the nonpositive mass bound, including the endpoint. Strict integer-indexed leads have the same lower logarithmic density since $D$ is constant on $[n,n+1)$ and the total difference between the weights $1/n$ and $\log(1+1/n)$ is bounded.

## Replay

From this directory run the following using Python 3 and a C++17 compiler. The checker builds and runs the frequency enumerator in a temporary directory. Its largest array holds 61,945,300 packed 64-bit integers. The census SHA-256 is locked in the checker. The variance derivation and FLINT census verification have their own replays.

```sh
python3 -B check.py > /tmp/mod4-moment-check.json
cmp /tmp/mod4-moment-check.json receipt.json
```

For an unpacked packet with a different directory layout, supply `--census /path/to/beta-census-3000.txt` and `--variance-receipt /path/to/variance/receipt.json`. The environment variable `RACE_CENSUS` also selects the census path.
