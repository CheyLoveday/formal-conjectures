# Erdős #393. An $X^{4/5}$ count at every fixed width

For each fixed integer $W\ge1$, the count of $2\le n\le X$ for which $n!$ is a product of distinct positive integers of width at most $W$ is $O_W(X^{4/5})$. Width one gives $O(X^{4/5})$ for $n!=a(a+1)$. The proof below transfers SPRoUT's four-index binning argument to arbitrary fixed polynomial degree. It gives a power saving over the published $33/34$ exponent and over the same paper's optimized $12\sqrt2-16+\varepsilon$ exponent. The same estimates give $f(n)=n-O(\log n)$ outside $O(X^{4/5}(\log X)^2)$ indices through $X$. **Eventual exclusion remains open, even at width one.** [Lean target and published bound](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/ErdosProblems/393.lean#L108-L158) · [Bui, Pratt and Zaharescu, Theorem 1.1 and Remark 1.4](https://doi.org/10.1016/j.aim.2023.109021) · [Pinned SPRoUT argument](https://github.com/CheyLoveday/sprout/blob/d0b50f2e6c52c75eecd26b4f936ca8f1389f4398/research/p0398/binned-source-count.md#three-shifts-suffice)

Yi Yu’s recent preprint reports a sharper $O_W((\log X)^3)$ count for every fixed width, by a different argument. The comparison above is with the published Bui–Pratt–Zaharescu theorem. The uniform estimate below reaches widths within $O(\log n)$ of $n$ on a set of natural density one. [Yu’s fixed-width and density-one preprint](https://doi.org/10.5281/zenodo.24705836)

## Width one

For $n\ge2$, the width-one witnesses are exactly $a,a+1$ with $a\ge1$. This is equivalent to $4n!+1=q_n^2$ for an odd integer $q_n=2a+1$. Fix three positive even shifts $\beta_i\le M=\lfloor N^{1/5}/4\rfloor$ between solutions. Define
$$
f_i(z)=\prod_{j=1}^{\beta_i-1}(1-jz)^{-1/2},
\qquad p_i=n^{\beta_i/2}q_{n-\beta_i}.
$$
Each $p_i$ is an integer. The exact ratio is
$$
\frac{p_i}{q_n f_i(1/n)}
=\left(\frac{1+1/[4(n-\beta_i)!]}{1+1/(4n!)}\right)^{1/2}.
$$
On a piece of $[N,2N)$ starting at $u$ and of length at most $N/100$, take $Q=2\sqrt{u!}$. Stirling gives $q_n\le Q^{1+1/100+o(1)}$. The displayed ratio gives $|p_i-q_n f_i(1/n)|=O(Q^{-1+o(1)})$. Indeed $f_i(1/n)=\exp(O(M^2/N))$, and $q_n/(n-\beta_i)!\ll (2N)^M/\sqrt{n!}$. The factor $(2N)^M$ is $Q^{o(1)}$. These are the two estimates used in the four-index counting lemma below, with degree $r=2$.

## Higher widths

Fix the set of offsets $S\subseteq\{0,\ldots,m\}$ with $0,m\in S$, where $1\le m\le W$. The witnesses satisfy $n!=P_S(a)$ with $P_S(x)=\prod_{s\in S}(x+s)$. Set $r=|S|$, $B=\sum_{s\in S}s$ and $y=ra+B$. Then
$$
r^r P_S(a)=\prod_{s\in S}(y+rs-B)=y^r+O_S(y^{r-2}),
$$
because the $r$ offsets in the product sum to zero. In particular $y_n=r(n!)^{1/r}+O_S((n!)^{-1/r})$ at every sufficiently large solution. To obtain the error, compare the two positive powers $y_n^r$ and $r^r n!$. Their difference is $O_S(y_n^{r-2})$, and dividing by the usual difference-of-powers sum saves $y_n^{r-1}$.

More generally, for a fixed polynomial with leading terms $A x^r+B x^{r-1}$ and $A>0$, set $y=r A x+B$ and $C=r^r A^{r-1}$. Expansion gives $CP(x)=y^r+O_P(y^{r-2})$. On the positive ray, a solution to $P(x)=n!$ therefore gives an integer $y_n=C^{1/r}(n!)^{1/r}+O_P((n!)^{-1/r})$. For the negative ray use $P(-x)$ with $x>0$. A ray with negative leading coefficient has bounded positive polynomial values. These observations give the $O_{P,h}(X^{4/5})$ count for $P(x)=h\,n!$ for each fixed integer polynomial of degree at least two and fixed nonzero integer $h$. For $h<0$ negate both sides. For $h>0$ the leading multiplier becomes $(Ch)^{1/r}$. Bui, Pratt and Zaharescu already use the centring step. The gain here comes from carrying the centred equations through the three-shift coefficient bins. [Published centring and shifted-factorial framework, Sections 3–4](https://arxiv.org/abs/2204.08423)

For either centred family write $y_n=\lambda(n!)^{1/r}+O((n!)^{-1/r})$, with $\lambda>0$ fixed. Choose shifts divisible by $r$ and put
$$
q_n=y_n,\qquad p_i=n^{\beta_i/r}y_{n-\beta_i},\qquad
f_i(z)=\prod_{j=1}^{\beta_i-1}(1-jz)^{-1/r}.
$$
The shifts preserve integrality of the $p_i$. The factorial identity
$n^{\beta_i/r}((n-\beta_i)!)^{1/r}=(n!)^{1/r}f_i(1/n)$ cancels the leading terms. The two errors are bounded by a constant times
$$
(n!)^{-1/r}\big((2N)^{2M/r}+f_i(1/n)\big)=Q^{-1+o(1)},
\qquad Q=\lambda(u!)^{1/r}.
$$
Also $q_n=O(Q^{1+1/100+o(1)})$. The factor *two* in the exponent of $(2N)^{2M/r}$ accounts for both the scaling $n^{\beta_i/r}$ and the smaller factorial in the error term. All estimates are uniform in the chosen shifts for fixed $r$ and polynomial.

## Four-index counting lemma

The following verifies the quantitative parts of the pinned proof with exponent $-1/r$. Throughout, $r\ge2$ is fixed. Partition $[N,2N)$ into $O(1)$ pieces of length at most $N/100$, set $d=\lfloor(19/20)\log Q/\log N\rfloor\asymp_r N$ on each piece, and fix three shifts $0<\beta_1<\beta_2<\beta_3\le M$ divisible by $r$. Take $f_0=1$, $p_0=q_n$ and use the analytic branches equal to 1 at zero.

### Coefficient bounds and the linear form

Write $b_{iv}=[z^v]f_i(z)$, with $b_{iv}=0$ for $v<0$. Put $D=r^2$. For a single factor $(1-jz)^{-1/r}$, the degree-$v$ coefficient is
$$
j^v\frac{\prod_{h=0}^{v-1}(1+rh)}{r^v v!}.
$$
For each prime $p\nmid r$, every block of $p^e$ consecutive indices contributes one multiple of $p^e$ to the numerator. This cancels at least $v_p(v!)$. For $p\mid r$, $v_p(v!)\le v\le v v_p(r)$. Thus $D^v$ clears the denominators of a single coefficient and also of $b_{iv}$ by convolution. Cauchy's bound at radius $1/(2M)$ gives $|b_{iv}|\le 2^{M/r}(2M)^v$.

Let $\theta=1/5,\ G=3/10,\ A_0=21/10$. Choose the three positive-shift polynomials' coefficients independently from the integers in $[0,W_j]$, where $W_j=\min(N^j,N^{Gd}M^j)$ for $0\le j\le d$. At each $d<v\le3d$ record the scaled sum $Y_v=D^v\sum_{i,j} a_{ij}b_{i,v-j}$. Keep $Y_v$ itself through $v\le A_0d$, and keep $\lfloor Y_v/\lceil D^v N^{v-A_0d}\rceil\rfloor$ above that threshold. The logarithms of the input count and of the output bound, in units of $d^2\log N$, are respectively
$$
3\int_0^1\min(x,G+\theta x)\,dx+o(1)=\frac{33}{32}+o(1),
\qquad
\int_1^3\big[G+\theta x-\max(0,x-A_0)\big]\,dx+o(1)
=\frac{199}{200}+o(1).
$$
For the second estimate, the coefficient bound gives $0\le Y_v\le D^vN^{Gd}M^v\exp(O_r(d+M+\log(d+1)))$. The large-order bins divide this bound by at least $D^vN^{v-A_0d}$, with one extra bin for rounding. The exponent in the integrand is nonnegative, including zero at 3. Thus rounding affects only the $o(1)$ term. The surplus $29/800$ gives two distinct choices with the same record.

Multiply the difference polynomials by $D^d$ to obtain integral $P_1,P_2,P_3$, and use an integral $P_0$ to cancel terms of $\sum_{i=1}^3P_if_i$ through degree $d$. Integrality of the low coefficients follows from the $D^v$ bound. At least one positive-shift polynomial is nonzero. For $R=\sum_{i=0}^3 P_i f_i$ and $|z|\le3/N$, the resulting estimates are
$$
\max_i|P_i(z)f_i(z)|\le N^{o(d)},\qquad |R(z)|\le N^{(-A_0+o(1))d}.
$$
For the individual bound use $W_j\le N^j$ and the low-order convolution for $P_0$. For the sum, the coefficients through $\lfloor A_0d\rfloor$ vanish. The remaining bins up to $3d$ give coefficient bounds $D^dN^{v-A_0d}$. Above $3d$ use the geometric tail with ratio $6M/N$ and $G-3(1-\theta)=-A_0$. The fixed $D$ and the analytic prefactors contribute only $\exp(O_r(d+M+\log(d+1)))$.

### Derivatives and the integer contradiction

Keep the $s\le4$ active functions $g_i=P_if_i$ and write $T(z)=r\prod_{j=1}^M(1-jz)$. For derivative order $\ell$, $U_{\ell i}=T^\ell g_i^{(\ell)}/f_i$ is an integer polynomial of degree at most $d+\ell M$. Indeed $T f_i'/f_i$ is integral, and
$$
U_{\ell+1,i}=T U_{\ell i}'+(T f_i'/f_i-\ell T')U_{\ell i}.
$$
The $f_i$ are linearly independent over $\mathbb C(z)$. In a putative relation, continue around the branch point $1/(\beta_i-1)$ of the largest remaining positive shift. That term is multiplied by $\exp(-2\pi i/r)\ne1$ while the smaller shifts and rational functions return to their starting values. Subtracting the original relation forces the coefficient of the largest shift to vanish. Repeating gives independence. The active $g_i$ have nonzero Wronskian. Multiplying its rows and columns by the displayed nonzero local factors gives a nonzero polynomial determinant of degree at most $4d+6M$.

If more than $N/M^4$ endpoints in the piece share the tuple, one point $\alpha=1/n$ has determinant multiplicity $\mu\le(4d+6M)M^4/N$. The first nonzero Wronskian derivative, of order $\mu$, expands into determinants using rows of order at most $\mu+s-1$. Thus some $s$ rows $U_{\ell i}(\alpha)$ with orders $\ell\le K=\mu+s-1$ are independent. Some such row has nonzero pairing with the positive integer vector $(p_i)$ on the active columns. Here
$$
KM/d\le1/256+o(1),\qquad
\log(r^K K! N^K)=o(d\log N),
$$
since $M\le N^{1/5}/4$ and $K=O_r(N^{4/5})$.

Multiply the nonzero pairing by $n^{d+KM}$ to obtain a nonzero integer. Cauchy's derivative bound on the circle of radius $1/N$ about $\alpha$ uses the same disk estimates. At $\alpha$, $0<T(\alpha)\le r$ and $f_i(\alpha)\ge1$. Split the pairing into the $p_i-q_n f_i(\alpha)$ error terms and $q_n T(\alpha)^\ell R^{(\ell)}(\alpha)$. Its cleared absolute value is at most a constant times
$$
Q^{-1+o(1)}N^{(1+1/256+o(1))d}
+ Q^{1+1/100+o(1)}N^{(1+1/256-A_0+o(1))d}.
$$
The exponents of $Q$ are $-237/5120+o(1)$ and $-801/25600+o(1)$. For large $N$ the sum is less than one, a contradiction.

### Count the endpoints

Within each residue class modulo $r$, take the previous three solutions in $[N,2N)$. The sum of their spans to the endpoints is at most $3rN$, since each consecutive gap contributes to at most three spans. Long spans greater than $M$ account for $O_r(N/M)$ endpoints. The remaining endpoints have $O(M^3)$ possible shift tuples, each represented at most $N/M^4$ times per piece. Including the first three solutions per class gives $O_r(N/M)=O_r(N^{4/5})$ in the slab, with the large-$N$ threshold depending on the polynomial. Dyadic summation proves the polynomial count. Taking the finite union over the $2^W-1$ possible patterns for $1\le m\le W$ proves the fixed-width result. This counts both $f(n)=m$ and, by the union, $f(n)\le W$.

## A logarithmic deficit for almost all indices

In fact, apart from $O(X^{4/5}(\log X)^2)$ indices $n\le X$, one has
$$
n-11\log_2 n<f(n)\le n-2 .
$$
The upper bound is the factorization $2\cdot3\cdots n$. The lower bound uses uniform centring and an elementary size split.

**Uniform count by number of factors.** In $[N,2N)$, fix $2\le r\le C_0\log N$ and count indices with a witness of width $w\le 2N$ and $r$ factors. Write these factors as $a_j=\bar a+\delta_j$ with $\bar a$ their arithmetic mean. Let $t=(n!)^{1/r}$ be their geometric mean. Both means lie in the witness interval. Since $t\ge \exp(c_0 N)$ for some $c_0>0$ depending on $C_0$, the width is small compared with either mean. We have $|\delta_j|\le w$, $\sum_j\delta_j=0$, and
$$
\log(t/\bar a)=r^{-1}\sum_j\log(1+\delta_j/\bar a)=O(w^2/\bar a^2).
$$
Hence the integer $y_n=\sum_j a_j=r\bar a$ satisfies $y_n=r(n!)^{1/r}+O(rw^2(n!)^{-1/r})$. The coefficient $r$ of the leading term is the same across all witnesses of this size, even when the offset sets vary. Pick one witness per index. The shift argument thus uses only the shared value of $r$.

The proof above is uniform in this range. With $Q=r(u!)^{1/r}$, Stirling gives $\log Q\asymp N\log N/r$, hence $d\asymp N/r$ and $M=o(d)$. The factor $rw^2$ is $Q^{o(1)}$, as is $(2N)^{2M/r}$, so the shifted approximation still has error $Q^{-1+o(1)}$. The factors $D^{O(d)}$ are $\exp(O(d\log\log N))$ and contribute $o(d\log N)$ to the logarithmic estimates. The Taylor coefficient bound above has prefactor $2^{M/r}$. The derivative estimate $K=O(N^{4/5})$ and $d\gg N/\log N$ give $\log(r^K K!N^K)=o(d\log N)$ uniformly. The entropy surplus and both negative margins therefore persist. Counting spans in the $r$ residue classes costs $O(rN/M)$. Thus there are $O_{C_0}(rN^{4/5})$ such indices on the slab for each $r$, and summing over $r\le C_0\log N$ costs only $O_{C_0}(N^{4/5}(\log N)^2)$.

**Classify witnesses of width at most $n$.** Let $a,b$ be the smallest and largest factors, $w=b-a\le n$, and $k=\max_j v_2(a_j)$. The number of selected multiples of $2^j$ is at most $w/2^j+1$. If $b\le2^{n/2}$, then $k\le n/2$. Counting levels 1 and 2 by $2r$ and all later levels by $w/4+k$ gives
$$
n-s_2(n)=v_2(n!)\le 2r+w/4+k\le 2r+3n/4,
$$
where $s_2(n)$ counts ones in the binary expansion. Therefore $r\ge n/9$ for sufficiently large $n$. Since $a^r\le n!\le n^n$, we get $a\le n^9$, $b\le2n^9$ and $k\le9\log_2 n+1$. Using the bound on the number of multiples at every level now gives $n-s_2(n)\le w+k$. It follows that $w\ge n-10\log_2 n-2>n-11\log_2 n$ for large $n$. The elementary low-branch valuation argument also appears in a recent preprint by Yi Yu. [Yi Yu's preprint](https://zenodo.org/records/24701628)

If $b>2^{n/2}$, then $a\ge b-n\ge 2^{n/2-1}$ for large $n$. Comparing $a^r$ to $n^n$ gives $r\le3\log_2 n$. The uniform count covers every such witness, since $w\le n<2N$ on the dyadic slab. This proves the claimed bound on the exceptional indices after summing the slabs. In particular $f(n)/n$ tends to 1 in natural density. Using Yu’s sharper low-branch theorem in place of the elementary estimate gives $f(n)\ge n-\log_2 n-O(\log\log n)$ outside a set with the same exceptional count. [Yu’s low-branch theorem](https://doi.org/10.5281/zenodo.24701628)

## Evidence, controls and remaining proof

ODskills Lamport-Plus, structural invariants and claim audit were used on the centring, the higher-degree denominators and the independent-row step. The [exact checker](check_erdos_393.py) checks the rational exponent margins, tests Taylor denominators for degrees 2–24 through order 50, and exhausts $2\le n\le1000$ for all 63 patterns through width 6. The search checks $\max(1,R-m+1)\le a\le R$ for each pattern of width $m$, where $R=\lfloor(n!)^{1/r}\rfloor$, since the geometric mean lies strictly between $a$ and $a+m$. It recovers width one exactly at $n=2,3$ over that range. The skipped offset $7!=70\cdot72$ tests the width definition. The asymmetric cubic $8!=32\cdot35\cdot36$ tests scaling a nonintegral mean and gives $27\cdot 8!=103^3-39\cdot103-70$. A failed denominator choice gives $2^2[z^2](1-z)^{-1/2}=3/2$. For a shift guard, the cubic mask $\{0,1,2\}$ works at both $n=4$ and $n=6$. Retaining the old parity rule would allow $\beta=2$ and give the nonintegral approximant $9\cdot6^{2/3}$. The count is a written analytical proof with independent mathematical checks. Lean verification is pending. The finite controls are reproducible with `python3 check_erdos_393.py` from this directory.

The remaining obligation is to exclude every sufficiently large index separately for each fixed $W$. The four-index argument bounds repetitions of one shift tuple, and therefore permits solutions separated by large gaps. Luca's conditional result covers finiteness under $abc$. [Open problem and baseline](https://www.erdosproblems.com/393) · [Luca's conditional result](https://web.math.pmf.unizg.hr/glasnik/vol_37/no2_04.html)
