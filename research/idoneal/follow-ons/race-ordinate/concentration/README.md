# A 0.030913 upper bound on the zero atom of the ordinary race

Put $D(x)=\pi(x;4,3)-\pi(x;4,1)$ and $F(y)=ye^{-y/2}D(e^y)$. Under the Dirichlet beta GRH and the explicit-formula, zero-census and variance inputs of the preceding round, the limiting law $\mu$ of $F$ satisfies

$$
\mu(({-\infty},0])\le 0.03091300,\qquad
\underline\delta_{\log}(D>0)\ge 0.96908700.
$$

In particular $\mu(\{0\})\le 0.03091300$, and the upper and lower logarithmic densities of the ordinary strict lead differ by at most $0.03091300$. The preceding bound on nonpositive mass was $0.03438499$. Existence of the strict-sign density remains open here. No rational independence assumption enters these bounds. [Exact receipt](receipt.json) · [Archived proof, input census and variance derivation](../inputs/round2.zip) · [Fiorilli's explicit formula and limiting law](https://arxiv.org/pdf/1210.6946v2#page=8)

## 1. Extend the finite approximation past half the census height

In the logarithmic mean-square Fourier expansion write $F=1+X+R$. The sum $X$ uses the first 2,713 paired beta-zero frequencies, through height 2,650. For a simple ordinate $\gamma_j$ the coefficient is $c_j=(1/2+i\gamma_j)^{-1}$ at positive frequency and its conjugate at negative frequency. Put $v_j=2|c_j|^2$. The archive certifies all 3,130 positive ordinates below height 3,000 to be simple and supplies the total variance upper bound $V=0.155570206$, including multiplicities squared beyond the census. Consequently

$$
\langle R^2\rangle\le V-\sum_{j\le2713}v_j<0.001014715932,
\qquad
\langle R_{>3000}^2\rangle\le V-\sum_{j\le3130}v_j<0.000909873432.
$$

Split $X=U+L+M+B$ at the successive ends $1,5,100,2713$. The three real polynomials $Q_j$ have monomials in the order $(1,U,L,M,B,U^2,UL,UM,L^2,LM,M^2)$. Their integer coefficient rows, each divided by $10^4$, are

```
 12484  9337 9853 9946 11230 -7078 -11445 -10663 -4777 -8811 -4026
  1263  3313 4652 3801 -4328 -1509   6125   5411  3386  5686  2272
  1768  8223 2992 2726 -3430  5009   8583   8128   515  1063   389
```

Set $a=26362/10^4$, $K=1-a(1+X)+\sum_j Q_j^2$ and $H=K-aR$. At each time take $R=F-1-X$, so that $H=1-aF+\sum_jQ_j^2$. On $F\le0$ this gives $H\ge1$. The square $H^2$ thus majorizes the indicator of the nonpositive race. The numerical search for the coefficients has no role in verification.

## 2. Check which frequencies can see the unknown tail

The support of $K$ uses low modes of total degree at most four among the first 100 ordinates, a single high mode with at most two low factors, and pure high modes of total degree at most two. Formal nonconstant conjugate pairs are counted once. For $b(n,r)=\sum_{j=0}^r 2^j\binom nj\binom rj$, the total is

$$
\frac{b(100,4)-1}{2}+2613\big(b(100,2)-1\big)+\frac{b(2613,2)-1}{2}=93{,}629{,}782.
$$

The count follows by choosing the nonzero coordinates, their signs and their positive multiplicities. The checker builds an integer enclosure for every absolute frequency. The minimum separation between consecutive enclosures is 27 units of $2^{-42}$ after subtracting both radii. Every nonsingleton and every unselected census zero are separated in the comparison against the complete census. The smallest recorded gap against a nonmatching zero is 16,506 units. Hence $\langle K^2\rangle$ equals the independent product-torus second moment even though the full phase distribution could have rational relations. Orthogonality also gives $\langle K R_{\le3000}\rangle=0$. [Frequency enumerator](frequencies.cpp)

All four-low frequencies and mixed high-low frequencies lie below 3,000 since $4\gamma_{100}<3000$ and $\gamma_{2713}+2\gamma_{100}<3000$, with the bracket radii included. Differences of high frequencies are below 2,650. Only the same-sign pair sums from the term $d B^2$ can meet unseen zeros, where $d$ is the sum of the squares of the three linear coefficients of $B$. Thus $d=(11230^2+4328^2+3430^2)/10^8$.

For every high pair $i\le j$, count it if the upper endpoint of its sum enclosure reaches 3,000. Let $\mathcal P$ be these 1,658,763 pairs. The energy in $B^2$ at the corresponding signed frequencies is at most

$$
J=\sum_{(i,j)\in\mathcal P,\; i<j}2v_iv_j+
  \sum_{(i,i)\in\mathcal P}\tfrac12 v_i^2
<0.000001639717.
$$

Indeed the complex coefficient at $\gamma_i+\gamma_j$ has magnitude $2|c_ic_j|$ off the diagonal and $|c_i|^2$ on the diagonal. Doubling the squared magnitude includes the negative frequency. The verified disjointness justifies adding these energies. Cauchy–Schwarz on the common frequency subspace gives

$$
|\langle KR\rangle|\le d\sqrt{J\left(V-\sum_{j\le3130}v_j\right)}<0.000060491250.
$$

The proof allows each eligible sum to coincide with an unknown zero. Using tail energy instead of assuming these sums are disjoint from the unseen spectrum permits the cutoff to exceed half the census height.

## 3. Transfer the rational bound to the level zero

On the independent product torus a paired cosine of variance $v$ has even moments $\binom{2k}{k}(v/2)^k$ and odd moments zero. Binomial convolution gives moments of each disjoint block. The checker encloses each $v_j$ between rationals with denominator $10^{16}$. It computes the three low-block moments through order eight and the last block through order four. For every monomial in $K^2$ it uses the upper or lower endpoint according to its signed coefficient. With the rational upper bounds for both tails and the covariance,

$$
\langle H^2\rangle\le \langle K^2\rangle+a^2\left(V-\sum_{j\le2713}v_j\right)+2a|\langle KR\rangle|\le0.03091300.
$$

Hence the strict lead has lower logarithmic density at least $0.96908700$. For $0<\eta<1/a$, the event $F<\eta$ implies $H\ge 1-a\eta$. The open-set inequality for weak convergence and the mean-square bound give $\mu(({-\infty},\eta))\le0.03091300/(1-a\eta)^2$. Letting $\eta\downarrow0$ proves the bound for the closed nonpositive half-line. For the ordinary strict density the weak-convergence inequalities place its lower and upper limits in $[\mu((0,\infty)),\mu([0,\infty))]$. This interval has length $\mu(\{0\})$. [Rational checker](check.py) · [Exact receipt](receipt.json)

## Replay

From the directory containing this file, run

```sh
python3 -B check.py > /tmp/beta-atom-check.json
cmp /tmp/beta-atom-check.json receipt.json
```

Python 3.10 or later and a C++17 compiler suffice. The largest array holds 95 million 64-bit integers, about 760 MB. The default input is the pinned census in `../inputs/round2.zip`. `--census /path/to/beta-census-3000.txt` and `RACE_CENSUS` select an extracted copy of the same SHA-256. The checker also plants an exact third-order resonance and requires the corresponding rejection. The arithmetic input and the original zero certification have separate replays in the preceding packet.
