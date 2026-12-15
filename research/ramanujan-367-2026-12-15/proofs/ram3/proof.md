# Many runs in every long enough interval, and a growing run length

### Statement

Fix an integer $d\ge2$. Label an ordinary prime $R$ if it is a Ramanujan prime for the ratio $1/d$, and $B$ otherwise. Thus $R$ means that the rise of $D_d(t)=\pi(t)-\pi(t/d)$ there is never cancelled by a later fall below the level just reached. Write $B_m(X,Y)$ for the number of starts of $m$ consecutive ordinary primes labelled $B$ with **all** $m$ primes in $[X,X+Y)$. Define $R_m$ similarly. Starts can overlap. The usual Ramanujan problem has $d=2$.

**Theorem.** Both conclusions below are unconditional.

1. For every fixed $m\ge1$, $\varepsilon>0$ and all large $X$, uniformly for $X^{7/12+\varepsilon}\le Y\le X$,
$$
B_m(X,Y)\gg_{d,m,\varepsilon}Y/\log X,\qquad
R_d(X,Y)\gg_{d,\varepsilon}Y/\log X.
$$
Both counts can also require a span at most $C_{d,m,\varepsilon}\log X$ between the first and last prime, for a sufficiently large constant.
2. For some positive $c,C$ depending on $d$, for all large $X$ and all integers $1\le m\le c\log\log X$,
$$
B_m(X,X)\ \ge\ \frac{X}{\log X}\exp(-\exp(Cm)).
$$
In particular every sufficiently large dyadic interval contains a run of length $\gg_d\log\log X$. The constant $c$ can be chosen so that even at this top length there are $X^{1-o(1)}$ starts.

At $d=2$ this gives positive lower proportions of both adjacent $RR$ pairs and arbitrarily prescribed **fixed** lengths of consecutive non-Ramanujan primes. Compare [Venkat, Corollary 5.2](https://hexagonmath.org/pdf/2611.00598v1#page=5), which gives arbitrarily long non-Ramanujan runs. The [mixed tuple premise](../ram2/proof.md) is unnecessary here. We prove no assertion about three consecutive classical Ramanujan primes or the conjectured longest-run asymptotic.

### 1. What is lost in passing from falls to prime indices?

The [matching in the preceding round](../ram2/maynard.md) pairs a down-step at $dq$ with the most recent unmatched up-step. Repeatedly deleting such pairs leaves the never-cancelled rises. In a finite prefix ending at $t$ the number left which will still be deleted is exactly

$$
D_d(t)-M_d(t),\qquad M_d(t)=\min_{u\ge t}D_d(u).
$$

Here one may take integer $t,u$. For every fixed $\delta>0$ this loss is $O_{d,\delta}(t^{17/30+\delta})$. In fact, the prime number theorem excludes minima beyond $2t$ for large $t$. For $t^{17/30+\delta}\le h\le t$ the difference $D_d(t+h)-D_d(t)$ is asymptotic to $(1-1/d)h/\log t$ uniformly. Apply [Guth and Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2#page=3) with smaller exponent slack to the two prime intervals of lengths $h,h/d$ starting at $t,t/d$. Lengths above $t^{4/5}$ can be partitioned into pieces comparable with $t^{4/5}$, with constants depending on $d$. Endpoint rounding and variation of the logarithm are lower order. At shorter offsets below $t^{17/30+\delta}$ use the trivial drop bound. This is the localization argument of [Venkat, §5](https://hexagonmath.org/pdf/2611.00598v1#page=5) extended to fixed $d$.

Take $x=\lceil X/d\rceil$. Suppose $S$ origins $n\ge x$ have $dn+dH<X+Y$ and
$$
\pi(n+H)-\pi(n)\ge m,\qquad \pi(dn+dH)-\pi(dn)=0. \tag{1}
$$
For each such interval select the **last** fall. It determines at most $H$ origins since its underlying prime lies in $(n,n+H]$. Each final fall pops a distinct earlier prime. Among the rises from that prime through the fall there are at least $m$, all cancelled by that time. Indeed the preceding $m-1$ falls popped later rises, and a still-present later rise would have prevented the final pop. At most $D_d(dx)-M_d(dx)$ of the selected primes lie at or before $dx$. Therefore
$$
B_m(X,Y)\ \ge\ S/H-O_{d,\delta}(X^{17/30+\delta}). \tag{2}
$$
This bound does not require the popped primes to be consecutive in the order of their matches.

### 2. Short intervals, with fixed parameters

It suffices to work with $0<\varepsilon<1/30$. Use integer origins in $[x,x+y)$ with $y=\lfloor Y/(2d)\rfloor$ and $H=\lfloor\lambda\log x\rfloor$ for a small fixed $\lambda>0$. Then (1) has its dilated interval inside the desired range. We explain exactly why the [round two sieve](../ram2/maynard.md) gives $S\gg y$ here.

Use [Maynard, Proposition 6.1, pp. 1523–24](https://compositio.nl/Content/prize2018_maynard.pdf#page=7) with $\mathcal A=[x,x+y)\cap\mathbb Z$, all primes, auxiliary modulus $B=1$, $\alpha=1$, distribution exponent $\theta=1/60$ and level $x^{\theta/4}$. The selected forms are $n+h_i$ with $1\le h_i\le H$. In Hypothesis 1, the residue errors for $\mathcal A$ sum to $O(x^\theta)$ and the concentration condition follows from $y\gg x^\theta$. For primes, the Timofeev estimate in [Maynard, equation (6.26), p. 1528](https://compositio.nl/Content/prize2018_maynard.pdf#page=12) applies since $y\ge x^{7/12+\varepsilon/2}$ eventually, and gives distribution beyond our chosen $\theta$ with any fixed log saving. A translation by $h_i$ permutes the reduced classes being tested and changes endpoints at total cost $O(x^\theta(H+1))$ in those sums. Prime mass is $(1+o(1))y/\log x$ by the same ordinary-prime estimate as in §1. These bounds imply Hypothesis 1 for each fixed number $k$ of forms.

With this smaller fixed distribution exponent the weighted expected number of selected primes still exceeds $m+3$ for $k$ sufficiently large. Fix the roughness parameters next and then choose $\lambda$ as in [the fixed-parameter proof](../ram2/maynard.md). All determinant bounds are unchanged. Total weight is now $\gg_k y(\log x)^k$, maximum weight on positive origins is $O_k((\log x)^{2k})$, and the $\gg_k H^k$ tuples have disjoint sets of positive origins. This gives $S\gg y$, hence the first bound by (2), taking $0<\delta<1/60$.

If $P$ is the number of primes in $[X,X+Y)$ and $b$ the number of $B$ labels there, then $P\sim Y/\log X$ and $b=P/d+o(P)$ by subtracting $M_d$ at the endpoints using §1. Each maximal string of $\ell$ letters $B$ spoils at most $\ell+d-1$ length-$d$ windows. The number of such strings is $b-B_2(X,Y)$. Hence
$$
R_d(X,Y)\ge P-d+1-db+(d-1)B_2(X,Y)\gg_{d,\varepsilon}P.
$$
Summing the spans of all windows of a fixed length $r$ costs at most $(r-1)Y$, since each intervening prime gap is used at most $r-1$ times. Discarding spans beyond a sufficiently large multiple of $\log X$ loses less than half the lower bound.

### 3. Growing runs on a dyadic interval

We give the parameter bookkeeping because a fixed-$m$ lower bound alone permits arbitrarily rapid deterioration. Write $L=\log x$. In this part use the full interval $x\le n<2x$ and at the end discard the $O_d(H+1)$ origins too near its right endpoint. Let
$$
k=\lceil\exp(A(m+1))\rceil,\qquad k\le L^{1/10},\qquad
H=\lfloor L/k^6\rfloor .
$$
Choose $A$ a sufficiently large fixed constant. In particular $H\gg k^4$. Use the same $k$ selected translates $n+h_i$, now with shifts from a pool in $[1,H]$ obtained by deleting a least occupied residue class for each prime at most $k$. This leaves at least $H\prod_{p\le k}(1-1/p)\ge H/k$ choices. Every $k$-subset is admissible, and their number is at least $(H/k^2)^k$ by the elementary binomial lower bound.

We use the **published** [Proposition 6.1](https://compositio.nl/Content/prize2018_maynard.pdf#page=7) and the exceptional-prime choice in [Maynard's proof of Theorem 3.2, p. 1526](https://compositio.nl/Content/prize2018_maynard.pdf#page=10). Use all integers, all primes, $\theta=1/3$, $\alpha=1$ and sieve level $R=x^{1/12}$. The auxiliary $B$ is 1 or the specified largest prime divisor of the exceptional conductor, with $B/\varphi(B)=1+o(1)$. That proof supplies Hypothesis 1 with error $O(x\exp(-c_0\sqrt L))$ for the prime progressions. The translate sizes in the present pool are at most $L$, so the same distribution estimate applies by translating the residue classes and changing the two endpoints at cost $O(x^{1/3}(L+1))$. The saving beats $L^{-100k^2-1}$ since $k^2\log L=o(\sqrt L)$. We only use $k\le L^{1/10}$, within the published $L^{1/5}$ restriction.

Write $W=\sum_n w_n$ for the weight in Proposition 6.1. In weighted expectation, parts (1) and (2) give at least $c_1\log k$ selected primes, with $c_1>0$ independent of $k$. Indeed the leading ratio is $(1+o(1))(\log R/L)(\varphi(B)/B)kJ_k/I_k$ and the additive error is $O(k/\log R)$. Increase $A$ so $c_1\log k\ge m+3$.

Set $\rho=k^{-4}$ and $\xi=\rho/2$. Both are eventually between $k(\log\log x)^2/L$ and $\theta/10$. Penalize by $k$ each occurrence of a prime $p<x^\rho$, $p\nmid B$, in any selected value. Part (4) bounds the mean penalty by $O(\rho^2 k^6\log^2 k)=o_{k\to\infty}(1)$. For each unused $n+j$, $1\le j\le H$, and each $dn+j$, $1\le j\le dH$, $(j,d)=1$, also subtract $k$ when the value has no prime factor $\le x^\xi$ outside $B$. The omitted nonprimitive forms cannot be prime. We apply part (3) with its parameter $D=B$, so this roughness condition is exactly the one tested there. For each form $an+j$ with $a=1$ or $d$, the determinant $\Delta=a\prod_i|ah_i-j|$ is nonzero. The probability bound is
$$
\ll \frac{\Delta}{\varphi(\Delta)}\frac{B}{\varphi(B)}\frac{1}{\xi\log R}.
$$

Here is a uniform estimate for the two slopes. Primes up to $k^2$ contribute $O(\log k)$ to $\Delta/\varphi(\Delta)$ by Mertens' product estimate. For primes above $k^2$ take
$$
f(t)=\prod_{p\mid t,\ p>k^2}(1-1/p)^{-1}.
$$
The large-prime contribution is bounded by $\prod_i f(|ah_i-j|)$ once $k^2>d$. By expansion over squarefree divisors,
$$
\sum_{t\le dH}f(t)^k
\le dH\prod_{p>k^2}\left(1+\frac{(1-1/p)^{-k}-1}{p}\right)
\ll dH ,
$$
since the logarithm of the product is $O(k\sum_{n>k^2}n^{-2})$. Each positive difference occurs at most twice per coordinate. Hölder thus bounds the sum of $\Delta/\varphi(\Delta)$ over both lists by $O_d(H\log k)$. The second mean penalty is $O_d(kH\log k/(\xi L))=O_d(\log k/k)$. Choose $A$ so each penalty is below one, uniformly.

Define the score as the count of selected primes minus $m$ minus both penalties. Its weighted expectation is at least one. Positive origins satisfy (1) and determine their tuple uniquely by the shifts having no small prime factor outside $B$ up to $x^\xi$. The positive score is at most $k$. By the pointwise bound in the proposition, at such origins $w_n\ll L^{2k}\exp(O(k/\rho))$ because each selected form has at most $2/\rho$ prime divisors outside $B$. The lower bounds for $I_k$ and the singular series there give $W\ge xL^k\exp(-O(k\log k))$. Consequently each tuple supplies at least $xL^{-k}\exp(-O(k^5))$ origins, and the disjoint union over the pool supplies at least $x\exp(-O_d(k^5))$. This last step uses $H\ge L/(2k^6)$.

For sufficiently small $c>0$, $m\le c\log\log X$ guarantees $k\le L^{1/10}$. Thus the count is $x^{1-o(1)}$ uniformly. Endpoint discards and the loss in (2) are negligible. Since $H\le L$, (2) gives the asserted bound after increasing $C$ to absorb constants. If necessary reduce $c$ once more so $Cc<1$.

### 4. Consequences and limits

Each of the $B_m$ windows is inside a gap between Ramanujan primes, so the largest number of intervening primes grows at least on the order of $\log\log X$. Many windows may occupy one gap. For the ordinary ratio $1/2$, [A194184](https://oeis.org/A194184) has $a(i+1)=0$ exactly at adjacent $RR$ pairs by the [threshold identity](../ram2/proof.md). The first part therefore implies a positive lower density of **zeros**. Positive lower density of nonzero terms requires a lower bound on the number of distinct maximal runs. This proof does not give it.

### 5. Additional arguments and finite controls

The [suppression calculation](long-void.md) treats arbitrarily long fixed multiples of the mean prime spacing. Its [distinct-gap consequence](distinct.md) and a [two-slope variant for delayed first failures](delay.md) use the same matching but keep additional information on the positions of the falls.

There is a short second route to the prime-centred conclusion of the delay proof. In the suppression calculation use an empty ordinary interval of length $\lfloor\beta\log X\rfloor$, but count doubled primes only in its trailing part after $\lfloor\alpha\log X\rfloor$, where $\alpha>C$ and $\beta>\alpha+2M$. Only the external detector indices are restricted. The averaging proof for distinct shifts still applies since the trailing part has comparable length. The first and second moment bounds in (1) use $\beta-\alpha$ in place of $\lambda$ while suppression still uses $\beta$. For each good origin $t$, the first fall in that trailing part pops a prime at or before $t$. That prime survives until this fall, so its first failure is delayed by more than $C\log p$. The remaining falls give the depth bound. Use the same multiplicity and dyadic endpoint argument as in the delay proof. This version allows earlier falls in the initial part. The two-slope proof additionally gives a positive proportion of specified origins with neither kind of event in the initial part.

The [checker](check.py) tests all length-14 binary words and all nonnegative walk prefixes of that length, including the first failure and the window overlap correction. Its prime panel labels the primes through 200,000 using a sieve through one million. By [Laishram's bound as reported by Sondow, Nicholson and Noe](https://arxiv.org/pdf/1105.2249v2#page=1), $R_j<p_{3j}$. Since $3\pi(200000)\le\pi(1000000)$, all needed levels are permanent by the end of this sieve. The program compares stack survivors, last crossings and suffix minima. It checks integer windows of length 40 with at least three doubled primes, retains the preliminary length-80 comparison and tests delayed pops after 20 units. The shorter panel was chosen after trying 80. The [output](checks.json) tests the combinatorics and supplies no inference about limiting densities.

~~~sh
python3 -E -B check.py | diff -u checks.json -
~~~
