# Many primes must divide every successful odd degree

Fix a positive squarefree $B$. For $u\ge1$ set $H=1+B u^2$, $S=2H-1$ and, for odd $m\ge1$,
$$
H_m=(T_m(S)+1)/2=H Q_m(S)^2=c_m h_m^3
$$
with $c_m$ cube-free. Call $m$ successful if $H_m$ is cube-full. All logarithms are natural.

**Theorem.** There is a constant $c>0$ such that, except for $o_B(Y)$ inputs $1\le u\le Y$, one can specify a set of at least
$$
K(Y)=\exp\left(\frac{c\log Y}{(\log\log\log Y)^3}\right)
$$
distinct primes in $(Y^{0.08},Y^{0.10}]$ dividing **every** successful odd $m$. For each such $m$ at least $2K(Y)$ distinct primes above $Y^{0.08}$ divide $c_m$, including at least $K(Y)$ outside $Hm$. In particular $\log m\ge 0.08 K(Y)\log Y$. The exceptional set is independent of $m$. These conclusions apply in every fixed arithmetic progression of $u$.

We will produce a *common set of necessary primes*, even when no such $m$ exists. The coefficient primes replacing them may depend on $m$. This is compatible with much smaller coefficients when the cube-fullness requirement is removed.

## Two rules for necessary primes

An odd $p\parallel H$ forces $p\mid m$, since $Q_m(-1)=\pm m$. For an odd $d>1$ coprime to $6B$, write $M=8B$. At a prime $q\equiv1\bmod Md$ let $J_{d,q}$ indicate that some $w\in\mathbb F_q^\times$ satisfies
$$
w+w^{-1}=2S,\qquad \operatorname{ord}(w)=2d,\qquad q\parallel Q_d(S).
$$
The last test uses the integer $S$. This prime first divides the upper half at odd degree $d$. If $d\mid m$ and the test passes, then $q\mid m$ for every successful $m$ of this kind. Indeed $q\nmid H$ and $v_q(H_d)=2$. At input $T_d(S)\equiv-1\bmod q$ the remaining connector reduces to $\pm m/d$.

Under uniform reduction modulo $q^2$,
$$
\rho_{d,q}=\mathbb E J_{d,q}=\frac{\varphi(d)(q-1)}{q^2}.
$$
Of the $\varphi(2d)=\varphi(d)$ elements of order $2d$, inverse pairs give the same trace. Each pair gives two nonzero residues since $u^2=(w-1)^2/(4Bw)$, and $B$ and $w$ are squares by reciprocity and $4d\mid q-1$. These roots are simple. Indeed
$$
Q_d(S)=\frac{w^d+1}{w^{(d-1)/2}(w+1)}
$$
and the derivatives of $w+w^{-1}$ and $2+4Bu^2$ do not vanish at the roots. Exactly one lift per residue gives divisibility by $q^2$. For each fixed $q,u$ the order determines **at most one** $d$. Thus any sum of these indicators for different $d$ at the same $q$ takes only the values zero and one. [Exact checks and an example with four primes](orders.json)

## Uniform supply for many different orders

In a band $x^{0.8}<q\le x$, omit a bounded number of primes as specified below. For all $Md\le x^{0.02}$ with $d$ avoiding a bounded set of primes depending on $x$, we have
$$
c_B\ \le\ \mu_x(d)=\sum_{q\equiv1\bmod Md}\rho_{d,q}\ \ll\ \log x
$$
where the sum is over the remaining band and $c_B>0$ is constant. The upper bound follows directly by summing over $q=1+jMd$. For the lower bound use [Luca and Pomerance, Proposition 4.1](https://math.dartmouth.edu/~carlp/rangeoflambda12.pdf#page=8). For each sufficiently large $x$ there are at most an absolute constant number of exceptional integers, each at least $\log x$. Excluding their multiples, every modulus $n\le x^{1/3}$ satisfies
$$
\pi(y;n,1)\ge y/(2\varphi(n)\log y)\qquad(y\ge n x^{2/3}).
$$
For $n=Md$ each exceptional integer capable of dividing $n$ has a prime factor outside $M$, since it exceeds $M$ and $(M,d)=1$. Forbid one such factor per exceptional integer. This works for **all** the allowed $d$ at that scale.

In the last band only, take squarefree $d$ and restrict to primes detected by a fixed order $R$ with large enough 3-rank and conductor coprime to $d$. The [ideal sieve](sieve.md) then loses at most $y/(8\varphi(n)\log y)$ on $x^{0.85}\le y\le x$. In all bands subtracting the lower endpoint costs at most $x^{0.8}$, negligible on this range since $n\le x^{0.02}$. Hence the permitted primes between $x^{0.8}$ and $y$ number at least $y/(4\varphi(n)\log y)$, even after bounded omissions. Integrating this count against $dy/y^2$ from $x^{0.85}$ to $x$ gives a lower bound $\log(1/0.85)/(4\varphi(n))$ for their reciprocal sum up to $x$. Multiply by $\varphi(d)/2$ and use $(M,d)=1$.

By the [finite pool construction](normal-order.md), for any prescribed $\delta>0$ we may work in finitely many fixed residue classes covering at least proportion $1-\delta$ of the inputs, each with such an order $R$ containing $u\sqrt{-B}$. Fix one such class. Omit primes dividing its modulus, $6B$, or the conductor, and all the forbidden factors for the four scales below, throughout. Their total number is bounded independently of $Y$. This fixes all the prime sets before looking at the individual input.

## Comparing intervals with independent residues

Put $L=\log Y$, $t=\log L$, $T=\log t$. Use four successively larger bands with endpoints
$$
\log X_1=T^2,\qquad
\log X_2=1000 T^3,\qquad
\log X_3=10^6 t T^3,\qquad
Z=Y^{0.1}.
$$
A band at $x$ always means $(x^{0.8},x]$. The bands are disjoint for sufficiently large $Y$. The first three endpoints are $Y^{o(1)}$.

Use independent uniform residues modulo the squares of distinct allowed primes as a comparison model. We write $\mathbb E_*$ for its expectation. Each bounded product with period $P$ prime to the fixed modulus has interval mean differing from its model mean by $O(P/Y)$ by CRT, for products of absolute value at most one. The implied constant can depend on the fixed residue class. Only the periods **in a single expanded term** need to be small.

We use two elementary estimates. For a sum $V$ of independent indicators with mean $\mu\ge1$ and fixed positive integer $j$,
$$
\mathbb E_*(V-\mu)^{2j}\ll_j\mu^j,\qquad
\mathbb E_*\binom V s\le\mu^s/s!.
$$
In the first expansion every index must occur at least twice for a nonzero mean, and every higher absolute centred moment of an indicator is at most its mean. The second follows by expanding over distinct subsets. We use $j=40$.

### Initial primes

Among split primes $p\le U=X_1^{1/(\log T)^2}$ take those with $p\parallel H$. Their mean is
$$
\sum_p 2(p-1)/p^2=(2+o(1))\log T
$$
by the split-prime calculation in [the normal order proof](normal-order.md), since $\log\log U=2\log T-2\log\log T$. The variance is $O(\log T)$, including interval errors $O(U^6/Y)$ for the second moment. Thus with probability tending to one there is a set $A$ of hits with
$$
1.6\log T\le |A|\le3\log T.
$$
We consider all such candidate sets, asking only that every member hit. The sum of their model probabilities is at most $\prod_p(1+2(p-1)/p^2)\le T^3$ for large $Y$. The product of the members of each $A$ is at most $U^{3\log T}=X_1^{o(1)}$.

### The first three bands

A history records the earlier selected sets. It is active when all their required events hold, allowing any additional hits. At a new band use as $d$ all products of nonempty subsets of the last selected set. Group the tests by prime $q$, so that each grouped test is a single indicator. For a fixed history these indicators are independent in the model, since the primes are different. Their sum has mean at least $c_B(2^r-1)$ for $r$ members of the last set. If the history is active, all accepted primes are forced divisors of every successful $m$ by the two rules.

Use $s_1=\lceil10T\rceil$, $s_2=\lceil10t\rceil$.

| Band | Last set | Mean before restricting the band | Selection |
|---|---|---|---|
| $X_1$ | $A$ | $\gg_B T^{1.6\log 2}$ | Keep a set $F$ of $s_1$ hits |
| $X_2$ | $F$ | $\gg_B t^{10\log 2}$ | Keep a set $G$ of $s_2$ hits |
| $X_3$ | $G$ | $\nu\gg_B L^{10\log 2}$ | Use every hit |

The modulus guard holds in every row. In the second and third rows $d\le X_1^{s_1}$ and $d\le X_2^{s_2}$ respectively, so $\log(Md)/\log x\le0.011$ eventually. In each of the first two rows, after grouping, take the shortest increasing list of primes reaching mean $4s_i$. The mean now lies in $[4s_i,4s_i+1]$. This is possible by the table, since $1.6\log 2>1$. The list depends on the fixed earlier sets only. Consider **all** choices of the required number of hits, without imposing conditions on unselected primes.

For a given active history, failure to have $s_i$ hits in row $i=1,2$, or $\nu/2$ in row three, requires a deviation of at least half the relevant mean. Multiply the centred moment by the history indicator. Its model expectation factors because the earlier bands are disjoint. The resulting failure bound is the history probability times $O(\mu^{-40})$ for the current mean $\mu$. By the subset estimate and $s!\ge(s/e)^s$, the sum of model history probabilities entering each row is at most, respectively,
$$
T^3,\qquad T^3(5e)^{s_1},\qquad T^3(5e)^{s_1+s_2}.
$$
Hence the three summed bounds tend to zero. Explicitly they are bounded up to constants by $T^{3-40}$, $T^3 t^{10\log(5e)-40}$ and $T^3(5e)^{s_1+s_2} L^{-400\log 2}$.

The same estimates with additive $o(1)$ hold on our interval. Indeed there are at most $U^{O(\log T)}X_1^{s_1}X_2^{s_2}=Y^{o(1)}$ histories. Their periods are at most the square of this bound. Each fixed moment adds at most $X_3^{80}$ terms, each increasing the period by at most $X_3^{160}$. These factors too are $Y^{o(1)}$. Using products of centred indicators, total absolute transfer error is $Y^{-1+o(1)}$. No assertion of independence after selection on the interval is needed.

## The last band and the growing subset size

Fix a history $(A,F,G)$ with indicator $I$ of model mean $\alpha$. Let $V$ count third-band hits, of model mean $\nu$. Put
$$
k=\left\lfloor\frac{0.001 L}{\log X_3}\right\rfloor.
$$
For every unordered $k$-subset of allowed third-band primes let $D$ be its product, and $I_D$ the indicator that those $k$ primes are hits. The product uniquely specifies the subset. We have $D\le Y^{0.001}$, so $MD\le Z^{0.02}$ eventually. Require detection in the last band. For this history form the number of successes and its centred difference
$$
N=\sum_D I_D\sum_r J_{D,r},\qquad
W=N-\sum_D I_D\mu_Z(D).
$$
Here $r$ runs over the permitted primes for $D$ in the last band. For fixed $u$ each prime contributes at most once by its exact order. If $I=1$, every success forces $r\mid m$ for every successful odd $m$.

In the model, condition on the residues before the last band. The last-band contributions at distinct $r$ have zero centred cross expectation. At the same $r$ and different $D$ the covariance is nonpositive by disjointness. Therefore
$$
\mathbb E_*[I W^2]
\ \le\ \mathbb E_*\left[I\sum_D I_D\mu_Z(D)\right]
\ \ll\ \alpha L\,\nu^k/k!
$$
by the upper bound on $\mu_Z$, independence between bands and the subset estimate for $V$. This step does not require an estimate for a moment of order $2k$ on the interval.

To transfer this **second** moment expand it over $(D,r)$ and $(D',r')$. The product $D$ is a single integer, so there are at most $Y^{0.202}$ pairs. Every term has absolute value at most one and period dividing the history period times $(DrD'r')^2$, at most $Y^{0.404+o(1)}$. The total absolute error over all histories is $O(Y^{-0.394+o(1)})$.

On $V\ge\nu/2$, the centring term is at least
$$
c_B\binom Vk\ge c_B(\nu/3)^k/k!
$$
since $\nu\gg_B L^{10\log 2}$ and $k\le L$. If $I=1$ and $N$ falls below half this last bound, $|W|$ is at least half the bound. By the second moment estimate and $k!\le k^k$, the probability of such a failure with $V\ge\nu/2$ is at most
$$
O_B\left(\alpha L (9k/\nu)^k\right)
$$
plus the transfer error, since the threshold exceeds one. Summing over histories still gives $o(1)$. Their total weight is at most $T^3(5e)^{s_1+s_2}=L^{O(1)}$, while $9k/\nu\le L^{-5}$ eventually and $k\to\infty$.

## Conclusion

With probability tending to one in the fixed class, an active history exists with $V\ge\nu/2$ and
$$
\log N\ \ge\ k\log(\nu/(3k))+O_B(1)\ \gg\ k t\ \gg\ L/T^3.
$$
The last two constants may be taken absolute for sufficiently large $Y$ depending on the fixed data. For example $k\ge 10^{-10} L/(tT^3)$ and $\log(\nu/(3k))\ge5t$ eventually. We can take $c=10^{-10}$. Taking the finite union over classes and then letting $\delta\to0$ proves the assertion about $m$.

Each of the $N$ primes $r$ is detected, first appears at the corresponding degree $D$ prime to three, and has depth two there. All factors of $D$ are below $Y^{0.08}$. The [later first-index version of propagation](propagation.md#starting-at-a-prime-first-seen-later) gives at least two distinct primes in $c_m$ above this threshold per $r$ for every successful $m$, including at least one outside $Hm$. Its disjointness argument applies even when $r^2\mid m$ and $r$ itself has disappeared from the coefficient. This proves the remaining assertion.

The conclusion is a restriction on success. It does not bound $m$ above or control the exceptional $u$.
