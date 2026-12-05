# Integer relations involving the first Dirichlet beta zero

Let $v=\gamma_1$ be the first positive zero ordinate of the Dirichlet beta function. Consider $k v=\sum_i n_i\gamma_i$, where the competitors are distinct positive ordinates other than $v$, $k$ is a positive integer and $\sum_i|n_i|\le k$. The following cases are excluded. [Machine-readable results](receipt.json)

| Competitors | Heights | Certified exclusion |
| --- | --- | --- |
| One | Below 3,000 | Every $k<65{,}922{,}662{,}871{,}381{,}649{,}324{,}737{,}538{,}388{,}517{,}234{,}423$ |
| Two, either sign | Both below 3,000 | Every $k\le640$ |
| One | Unrestricted | Every $k\le4096$ |
| Two, both positive | Unrestricted | Every $k\le544$ |

The first bound is sharp for the retained rational intervals. Whether any two actual beta ordinates are rationally related remains open here. Mixed-sign cancellation allows arbitrarily high competitors even at fixed $k$. Relations involving three or more ordinates require separate arguments. [Arbitrary positive support](../positive/README.md)

## 1. Certify the 3,130 ordinates

1. The parent census isolates all 3,130 positive ordinates through height 3,000 in disjoint intervals $[(s_j-1)2^{-42},(s_j+1)2^{-42}]$. Its contour count establishes completeness with multiplicity. The archive contains the coarse centers in `inputs/beta-census-3000.txt` and the original proof and checker in `inputs/round1.zip`. [Pinned parent archive](../inputs/round2.zip)
2. For each $j$, the archived verifier `lattice/bracket.c` proposes an integer $C_j$ by Newton iteration, checks that $[(C_j-1)/D,(C_j+1)/D]$, $D=2^{256}$, lies inside the inherited bracket, and evaluates the two endpoint signs with rigorous balls. The signs are opposite. Continuity gives a zero, and the inherited count identifies it as $\gamma_j$. [Refinement driver](refine.py) · [All 3,130 centers](centers256.txt)

## 2. The least possible denominator

1. For a single competitor $j>1$, positivity forces its coefficient to be positive. In lowest terms, $v/\gamma_j=p/q=n_j/k$ with $q\mid k$. The closed interval of ratios attainable by the two brackets independently is

   $$I_j=\left[\frac{C_1-1}{C_j+1},\frac{C_1+1}{C_j-1}\right].$$

   Monotonicity in each variable gives the endpoints. Continuity on the rectangle gives every intermediate value.
2. The certificate gives fractions $a/b<c/d$ strictly enclosing $I_j$, with $bc-ad=1$ and mediant $(a+c)/(b+d)$ inside $I_j$. Every reduced $x/y$ strictly between the parents satisfies

   $$(x,y)=(cy-dx)(a,b)+(bx-ay)(c,d).$$

   The coefficients are positive integers, hence $y\ge b+d$. Equality forces both coefficients to be one. This proves the exact least denominator for each interval by cross multiplication alone. Accelerated Stern–Brocot descent constructs the parents. A second implementation uses continued fractions to find the nearest rational to each interval midpoint with denominator below the claimed global minimum. All 3,129 nearest rationals lie outside their respective intervals. [All 3,129 Farey neighbor pairs](farey256.txt) · [Exact checker](check.py)
3. The unique minimizing competitor is $j=129$. Its mediant is

   ~~~text
   1914537939999123546776056537843245983 / 65922662871381649324737538388517234423
   ~~~

   The next competitor's least denominator is $130529712365180289187803007395413592378$. The coarse brackets alone give $32953/548044$ at $j=51$, which refinement excludes. [Both witnesses and their parents](receipt.json)

## 3. Exhaust both two-competitor sign patterns

1. Write $C=s_1$ for the coarse center of $v$, in integer units of $2^{-42}$. For coefficients $a,b$ and indices $i,j$, the exact interval-compatibility test is

   $$|kC-(as_i+bs_j)|\le k+|a|+|b|.$$

   The right side is the sum of the three independent radii. Both-negative coefficients cannot represent $kv>0$. For two positive coefficients take $i<j$ and all assignments $(a,b)=(p,q)$, $p,q\ge1$. For opposite signs take all ordered $i\ne j$ and $(a,b)=(p,-q)$. In both cases $p+q\le k\le640$.
2. For fixed $p,q,i,j$, let $S=ps_i\pm qs_j$. The admissible integer $k$ nearest to $S/C$ minimizes $|S-kC|-k-p-q$, choosing the larger $k$ at an exact tie. The absolute distance changes by at least one integer unit between a unique nearest point and the adjacent competitor. Farther along either side, the absolute distance grows by $C$ per step. The compatible intervals for different $k$ are disjoint since $C>8\cdot640$.
3. Setting $h=\lfloor C/2\rfloor$, discard sums outside $[(p+q)C-h,640C+h]$. Each discarded sum has margin at least $h-1280$, exceeding both reported minima. For sums inside that window the sorted arrays of multiples identify every eligible pair, including the boundaries. The largest absolute signed sum fits in a signed 64-bit integer since $640\cdot3000\cdot2^{42}<2^{63}$. Rounding adds at most $C/2$ to an already filtered sum of size at most $641C$, where $C<10\cdot2^{42}$. [Integer enumerator](two.cpp)
4. The table gives the minimum of the left side of the interval test minus its right side. Both minima are strictly positive. The pairs counted are coefficient-and-index assignments surviving the window, each compared with its closest admissible $k$. The witnesses use one-based zero indices. Three small synthetic spectra, including compatible relations, are checked against a literal enumeration over all $k,p,q,i,j$. [Controls](check.py) · [Numerical receipt](receipt.json)

   | Pattern | Pairs inspected | Closest $(k,i,j,a,b)$ | Center distance | Radius | Margin |
   | --- | ---: | --- | ---: | ---: | ---: |
   | Both positive | 46,238,964 | $(386,14,2153,4,1)$ | 173,142 | 391 | 172,751 |
   | Opposite signs | 4,608,598,991 | $(375,2667,686,52,-163)$ | 1,976 | 590 | 1,386 |

## 4. Remove the height cutoffs for positive coefficients

1. For a single competitor the only possible height is $\gamma=kv/p$, where $k,p$ may be reduced. With $k\le4096$, a height at least 3,000 requires

   $$1\le p\le\left\lfloor\frac{k(C_1+1)}{3000D}\right\rfloor.$$

   For all 10,163 resulting coprime pairs the checker evaluates the Hardy function on the entire interval $[kC_1-k,kC_1+k]/(pD)$. Each evaluation gives $|Z(t)|>2^{-40}$ throughout. Section 2 covers the lower competitors. The census alone covers $k\le498$ globally.
2. For two positive competitors with $k\le544$, the bound $k(C_1+1)<6000D$ implies that at most one height reaches 3,000, and its coefficient must be one. Call the other ordinate $\gamma_i$ and its coefficient $p$. A necessary bound is

   $$1\le p\le\min\left(k-1,\left\lfloor\frac{k(C_1+1)-3000D}{C_i-1}\right\rfloor\right).$$

   The higher ordinate must lie in $[kC_1-pC_i-(k+p), kC_1-pC_i+(k+p)]/D$. The evaluations give $|Z(t)|>2^{-40}$ throughout each of the 8,402 intervals. Section 3 covers the case where both heights are below 3,000. The census alone gives $k\le499$ globally since the other competitor is at least $\gamma_2$. [Interval evaluator](probe.c) · [Counts by sign](receipt.json)
3. The Hardy function for the primitive character modulo four with Conrey label 3 has the same real zeros as $\beta(1/2+it)$. Every candidate height $t$ in the positive tests satisfies $t\le4096v<28{,}672$. Platt's finite verification of GRH for conductor four covers height $25{,}000{,}000$, so off-line beta zeros cannot add a competitor at these heights. This finite arithmetic conclusion also applies without assuming GRH in unverified regions. An adverse control supplies the interval of $v$ and confirms that the evaluator rejects it. [Platt, Theorem 7.1](https://arxiv.org/pdf/1305.3087#page=14) · [FLINT Hardy functions](https://flintlib.org/doc/acb_dirichlet/index.html#hardy-z-functions)

## Replay

Run the following from this directory with Python 3, C11, C++17 and FLINT with Arb support. The local run used FLINT 3.4.0 from SageMath 10.9 on macOS. Set `FLINT_PREFIX` for another installation and `CC` or `CXX` to select other compilers. The archived refiner reads coarse integers into C `long` and requires an environment with a 64-bit `long`.

~~~sh
python3 -B check.py
~~~

The command re-evaluates all 3,130 fine enclosures, compares the retained centers and Farey records byte for byte, runs the signed searches and performs the two global interval checks. It prints a single JSON object. The default reads the adjacent parent ZIP and uses four local evaluation workers. `--round2 FILE` and `--workers N` override those choices. The earlier global contour count can be replayed through the parent packet. [Expected output](receipt.json) · [Parent inputs](../inputs/round2.zip)
