# Delayed first failures of the Ramanujan condition

**Theorem.** Let $D(t)=\pi(t)-\pi(t/2)$ and $M_2(t)=\min_{u\ge t}D(u)$. Given any fixed $C>0$ and integer $M\ge1$, for all sufficiently large $Y$ there are $\gg_{C,M}Y/\log Y$ ordinary primes $p\in[Y,2Y)$ such that
$$
\min_{p\le u\le p+C\log p}D(u)=D(p),\qquad D(p)-M_2(p)\ge M.
$$
In particular, a test looking only $C\log p$ ahead incorrectly accepts a positive lower proportion of primes in every large dyadic interval. The proportion can depend on $C$. This does not contradict convergence to the permanent labels in an iterated limit as the horizon multiplier grows.

The key is to forbid **both** kinds of events at the start. A long interval devoid of ordinary primes alone could have its first doubled prime very close to the left endpoint. We use the method of [OpenAI, *Positive lower density of large prime gaps*, §§3–5](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/Positive-lower-density-of-large-prime-gaps-September-25-2026/main.pdf) (OAI). We give the changes to its formulas, with the divisor sums and support conventions of the [companion calculation](long-void.md). No mixed prime-tuple assumption is used.

## A single family of forbidden offsets

Fix $\alpha>C$, $\beta>\alpha+2M$. Take integers $X<n\le2X$, write $L=\log X$, $h=\lfloor\alpha L\rfloor$, $H=\lfloor\beta L\rfloor$, and consider the positive offsets from $4n$. For large $X$ the only events at an offset $a$ are

* an ordinary prime if $a$ is odd and $\ell_a(n)=4n+a$ is prime,
* a doubled prime if $a\equiv2\bmod4$ and $\ell_a(n)=2n+a/2$ is prime.

Both forms are odd. Multiples of four give neither event. Define disjoint sets
$$
I=\{1\le a\le H:a\text{ odd}\}\cup\{1\le a\le h:a\equiv2\bmod4\},\qquad
J=\{h<a\le H:a\equiv2\bmod4\}.
$$
Their effective lengths are $2|I|/L\to\lambda=\beta+\alpha/2$ and $2|J|/L\to\eta=(\beta-\alpha)/2>M$. Let $A,B$ count prime values of the indicated forms in $I,J$ respectively. We show that $\gg_{\alpha,\beta,M}X$ origins $n$ have $A=0$ and $B\ge M$.

As in OAI §3 use real symmetric smooth functions $f_j$ supported compactly inside the positive simplex of total width $\tau=1/8$, their cumulative integrals $F_j$, and the dimension-zero scalar. For $S\subset I$, $|S|=j$, use
$$
D_{F_j}(n;S)=
\sum_{d_a\mid\ell_a(n),\ a\in S}
\Big(\prod_{a\in S}\mu(d_a)\Big)
F_j((\log d_a/L)_{a\in S}),\qquad
Z=\sum_{S\subset I,\ |S|\le k} D_{F_{|S|}}(n;S).
$$
The shifts are unordered because the functions are symmetric. Use the same divisor-sum convention on a single detector coordinate with the function $G$ in OAI Proposition 3.1. Write $V_E=L^{-1}\sum_{a\in E}\vartheta(\ell_a(n))$ for $E=I,J$, where $\vartheta(q)=(\log q)\mathbf1_{\mathbb P}(q)$.

## Mixed moments for the two slopes

For the equality patterns of OAI Proposition 5.1 write $r$ for the number of distinct unmarked offsets, $\delta=0$ or $1$ for the presence of an extra distinct prime mark, and $s=r+\delta$. The mixed moment, with the mark weighted by $\vartheta$ before dividing by $L$, becomes
$$
L^{-r}\left(\mathcal C\,2^s
\prod_{p>2}(1-\nu_p/p)(1-1/p)^{-s}
+O(L^{-1/2}(\log L)^a)\right).
$$
The product is over odd primes and $\nu_p$ counts distinct residues of the original $s$ offsets modulo $p$. The coefficient $\mathcal C$ is unchanged from OAI (13)–(14), and $a$ is a fixed error exponent. Here and below all functions and dimensions are fixed before letting $X$ grow.

**Arithmetic.** The squarefree least common multiple $q$ of contributing divisors is odd. At every $p\mid q$ a divisor constraint is precisely $4n\equiv-a\bmod p$. Thus compatibility, the unmarked density $1/q$ and the ordinary distinct-mark exclusion at odd primes are unchanged. If the marked form has slope $e\in\{2,4\}$, a compatible class of $n$ modulo $q$ selects one class of its value modulo $eq$. The value is odd. A common odd prime divisor with the modulus would force a prime value to be at most $q$, impossible at these sizes. Otherwise the marked main term after averaging is
$$
\frac{e}{\varphi(eq)}=\frac{2}{\varphi(q)}.
$$

For clarity, $4q$ need not be squarefree. The progression estimate follows by the proof of OAI Lemma 5.2, applied as follows. In the marked uses $q\le X^{2\tau}$. For either fixed $e$, let $E_e(q)$ be the maximum absolute error for $\vartheta$ over reduced classes modulo $eq$ in the interval $(eX+b,2eX+b]$ with $|b|\le H$, against $eX/\varphi(eq)$. Bombieri–Vinogradov in OAI (15) at the two endpoints sums over **all** moduli, so $\sum_q E_e(q)\ll_A XL^{-A}$ for any fixed $A$, over odd squarefree $q\le X^{2\tau}$. Removal of prime powers and translated endpoints costs $O(X^{2\tau}(\sqrt X L^2+L^2))$. The trivial estimate $E_e(q)\ll X(L+2^{\omega(q)})/q$ and the squarefree Euler-product bound (19) for $q$ give $\sum_q K^{2\omega(q)}E_e(q)\ll_K XL^{O_K(1)}$ for any fixed $K\ge1$. Cauchy–Schwarz gives arbitrary log savings with the fixed divisor multiplicity $K^{\omega(q)}$. The unmarked count uses the same $O(1)$ rounding error and tuple bound as OAI (24).

**Euler factors and averaging.** Outside 2, the Fourier calculation in OAI §5.2 uses precisely the same allowed subsets because the residues are computed in the common variable $4n$. Extract the factor $2^\delta$ just obtained. At 2 there are no divisor choices beyond the empty subset, so $P_2(z)=1$ in OAI's notation, while the zeta-pole factor has $B_2(0)=2^{-r}$. The quotient at 2 is smooth near zero and its change is $O(L^{-1/2})$ on the truncated frequencies. Thus the additive product estimate (28) and coefficient formula (14) apply with overall multiplier $2^{r+\delta}$. The scalar case $r=0$ also follows directly from the arithmetic calculation.

The odd product averages to $1+o(1)$ over distinct assignments in each indicated family. In the proof of OAI Lemma 5.4 use the product of the odd primes up to $(\log L)/4$. Each range of offsets is a union of a fixed number of progressions of step 2 or 4 and length comparable with $L$. These steps are invertible modulo the odd product, so the complete-residue average and the vanishing discrepancy bound persist. Deleting coincidences costs a fraction $O(1/L)$ before the polylogarithmic bound on truncated products. The remaining tail uses only distinctness and diameter $O(L)$ as in that lemma. For a fixed pattern the error above is summable over $O(L^s)$ assignments with the normalization $L^{-\delta}$ for marks.

## Counting the required origins

Write $T f_{j+1}(v)=\int_0^\infty f_{j+1}(v,u)\,du$, $f_{k+1}=0$ and $c_G=\int_0^\infty |G'(u)|^2du$. With expectation over $n$, put
$$
w=\sum_{j=0}^k\frac{\lambda^j}{j!}\|f_j\|_2^2,\qquad
v=\lambda\sum_{j=0}^k\frac{\lambda^j}{j!}\|f_j+T f_{j+1}\|_2^2.
$$
The preceding formula gives
$$
E Z^2\to w,\quad E Z^4=O(1),\quad
E(Z^2V_I)\to v,\quad E(Z^2V_J)\to\eta w,\quad
\limsup E(Z^2 V_J^2)\le(\eta+\eta^2c_G^2)w .
$$
Indeed, in the square a shift occurring just once gives zero by vanishing of the complete mixed derivative on coordinate faces. The surviving size-$j$ terms have coefficient $\|f_j\|_2^2$ multiplied by $\binom{|I|}j(2/L)^j\to\lambda^j/j!$. At an internal prime mark its only allowed divisor is one, so deletion replaces $F_j$ by $F_j+F_{j+1}(\cdot,0)$ on the other $|I|-1$ offsets. This gives $v$ as in OAI (8). For an external mark the extra factor is $2|J|/L$. For two distinct external marks use the two squared divisor-sum majorants from OAI §5.4. Each equals one at a prime, and $\log(\ell_a(n))/L=1+O(1/L)$. Pairing each detector with itself contributes $c_G^2$ overall and the ordered pairs supply $4|J|(|J|-1)/L^2\to\eta^2$. The diagonal is bounded by $(1+o(1))V_J$. Support budgets are $2\tau<1/2$ for marked formulas and at most $6\tau<1$ for unmarked formulas, including the fourth moment. No two-prime asymptotic is required.

Choose a single family with $w>0$ and $v/w$ smaller than half of
$$
\delta_0=\frac{(\eta-M+1)^2}{\eta+\eta^2c_G^2}>0
$$
using OAI Proposition 4.2 at parameter $\lambda$. For $W=Z^2/w$, the normalized log weights are uniformly $1+O(1/L)$ at primes and at least one, so $E(WB)\to\eta$, $\limsup E(WB^2)\le\eta+\eta^2c_G^2$, and $\limsup E(WA)<\delta_0/2$. Cauchy–Schwarz applied to $B\mathbf1_{B\ge M}$ under weight $W$ gives $\liminf E(W\mathbf1_{B\ge M})\ge\delta_0$ since $EW\to1$. Subtract the weight on $A>0$ and use $EW^2=O(1)$ to obtain the claimed positive ordinary proportion.

## From the first fall to a prime with a delayed failure

Take $X=\lceil Y/4\rceil$ and discard $O(H+1)$ origins near the upper endpoint to ensure $4n+H<2Y$. For each good origin, $D$ is constant on $[4n,4n+h]$, and the next event is a fall at some $t\le4n+H$. Match this fall to its most recent unpaired rise at $p$, using the [stack description](../ram2/maynard.md). Since that rise is still present just before $t$ and is then on top, $D(p)=D(4n)$ and $D(u)\ge D(p)$ throughout $[p,t)$. We have $p\le4n$ and $t-p>h>C\log p$ for large $Y$. There are at least $M$ falls and no rises in $(4n,4n+H]$, so $D(4n+H)\le D(p)-M$.

Each first fall can serve at most $H$ origins and distinct first falls pop distinct primes. Those matched to $p\le4X$ cost at most $D(4X)-M_2(4X)=o(X/\log X)$ by the prime number theorem, since all these falls occur after $4X$. The remaining primes lie in $[Y,2Y)$, proving the theorem. The argument controls a late first failure even when the matched rise substantially precedes the empty interval.
