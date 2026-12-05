# Grimm's conjecture. Private-prime deletion and three-site failures

Private-prime deletion preserves the existence of a full matching, and all complete deletion orders have the same surviving sites. The ASA replay leaves **two of 17,982** nonempty runs for a matching check. Both match. The arithmetic step gives a reduction beyond semiprimes: in every sufficiently large composite run, a three-site Hall obstruction would have to consist of $GP^2,GPQ,GQ^2$, with $P,Q$ powers of different primes. Prime existence between the outer terms remains open in this setting. [Lean target](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/Wikipedia/Grimm.lean#L30-L40) · [Problem 375](https://www.erdosproblems.com/375)

## Deletion and order independence

The graph on a set of remaining sites $S$ joins each site to all its prime divisors. A prime $p$ is private at $i$ if $i$ is its sole neighbour in $S$. A matching of $S$ restricts to a matching of $S\setminus\{i\}$. Conversely, any matching of $S\setminus\{i\}$ can be extended by assigning $p$ to $i$, because $p$ has no neighbour in the remaining set. The deletion criterion is therefore an equivalence. It also proves the correctness of the recorded assignments when the deleted sites are restored in reverse order.

Call a set stable if no prime has exactly one neighbour in it. Every stable subset $C$ of the starting set survives every deletion. Indeed, as long as $C$ survives, deleting one of its sites would require a prime incident to that site and to no other surviving site. That prime would have just one neighbour in $C$, contradicting stability. Every deletion strictly shrinks the finite set. At termination the survivor is stable and contains every stable subset of the initial set. Thus it is the unique greatest stable subset. The actual assignments made during deletion can differ.

The same argument locates inclusion-minimal Hall obstructions. If a Hall-deficient set has a private prime at a site, deleting that site also removes at least one prime from its neighbour set, preserving the deficiency. Therefore every inclusion-minimal Hall obstruction is stable and contained in the terminal survivor. This explains why only the terminal sites require a separate matching check.

**Lean source.** [GrimmPrivatePrime.lean](GrimmPrivatePrime.lean) contains `matchable_iff_erase`, preservation along `Reaches`, `exists_terminal`, `terminal_survivor_eq` and `divisor_matchable_univ_iff`. The latter specializes to the exact prime-divisor injection on `Fin k` in the catalogue. The file is an **uncompiled draft** for Lean 4.33.1 and the pinned Mathlib revision. The existing native verification profile is blocked. [Profile record](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/bootstrap/W0.md#L41-L43)

On a qualified native verification host, run from the pinned repository root.

```sh
scratch=$(mktemp -d)
cp research/formal-conjectures-attack-cards/grimm-round/GrimmPrivatePrime.lean "$scratch/Audit.lean"
printf '\n#print axioms Grimm.PrivatePrime.matchable_iff_erase\n#print axioms Grimm.PrivatePrime.terminal_survivor_eq\n' >> "$scratch/Audit.lean"
lake env lean "$scratch/Audit.lean"
```

## Exact ASA replay

The [checker](check.py) independently sieves every integer through 200,000 and recovers the 17,983 consecutive-prime segments of the [pinned ASA panel](https://github.com/CheyLoveday/ASA/blob/055c1263be466eb687c87f5c41d5cdb066603861/research/reference-reconciliation/README.md#compared-operations). This includes one empty interior. The benchmark for “large prime” is $p>$ **interior diameter**, which guarantees a private prime even when $p$ equals the number of sites. A single pass using all initially private primes leaves 1,559 runs. Repeating the same rule after each deletion is the step that reduces the remaining work to two.

| Rule | Nonempty runs with sites left |
| --- | ---: |
| Assign only primes above the original interior diameter | 1,824 |
| Delete all sites with an initially private prime | 1,559 |
| Keep deleting sites with a currently private prime | 2 |

Choosing the smallest or largest available prime produced the same terminal sites on all 17,982 runs. The resulting partial assignments differed on 17,979 of them. The augmenting-path check completed both residues, and the code checked primality, divisibility and injectivity for the reconstructed assignments. The retained completions are:

| Consecutive prime endpoints | Matching on the surviving sites |
| --- | --- |
| $523,541$ | $525\mapsto5$, $528\mapsto3$, $539\mapsto7$, $540\mapsto2$ |
| $11743,11777$ | $11745\mapsto5$, $11760\mapsto3$, $11774\mapsto2$ |

The smallest triple $8,9,10$ shows why the second pass matters. Assigning $10\mapsto5$ leaves 2 private at 8. Then $9\mapsto3$ and $8\mapsto2$ complete the run. In the synthetic adverse control on $14,15,16$, removing the true edge $14\mapsto7$ leaves $\{14,16\}$ with just the prime 2. Deleting 15 by its private prime keeps this Hall obstruction visible. Run `python3 check.py` from this directory to reproduce the [exact receipt](checks.json). The panel result is a simpler finite certificate for this population. Laishram and Shorey's published verification extends much further. [Published verification](https://doi.org/10.1142/S1793042106000498)

## Three sites, including nonconsecutive sites

A Hall obstruction has at least three sites. Each singleton has a prime divisor. Two deficient sites would be distinct powers of one prime, say $z$ and $p^jz\ge2z$. Bertrand's postulate puts a prime strictly between $z$ and $2z$, so these sites cannot be in one composite run. For any inclusion-minimal three-site obstruction, every pair has at least two prime neighbours and the triple has fewer than three. Thus its combined support is exactly two distinct primes $p,q$.

If the three sites are consecutive integers, their factor supports on adjacent sites are disjoint. The only deficient arrangement would put powers of the same prime at the two ends. Their difference 2 would force that prime to be 2, and the only two positive powers of 2 with difference 2 are 2 and 4. The general problem here is about **three sites anywhere in one run**.

### Exact spacing and proportional exponents

Let $x$ be the smallest of the three values and $h$ their span. Bertrand's postulate gives $h<x$ in a composite run. Order the three sites by increasing $p$-exponent. The $q$-exponents then strictly decrease, since otherwise one site divides another and they differ by a factor of at least two. Factoring out their common gcd $G$, the three sites in this order are
$$
Gq^{k+\ell},\qquad Gp^a q^\ell,\qquad Gp^{a+b}
\quad(a,b,k,\ell\ge1).
$$
This is exponent order. The numerical order has yet to be determined. Each successive difference is divisible by $Gq^\ell$ or $Gp^a$, respectively. Thus $h^2\ge G(Gp^a q^\ell)\ge Gx$. This spacing bound holds at any height and for all exponents.

For a sharper result, let $L=\log(1+h/x)$. The adjacent log differences have absolute value at most $L$. Eliminating $\log p$ gives
$$
|(bk-a\ell)\log q|
=\big|b(k\log q-a\log p)-a(\ell\log q-b\log p)\big|
\le(a+b)L .
$$
Since $(a+b)\log p\le\log(x+h)$, the explicit guard
$$
\log(1+h/x)\log(x+h)<\log2\,\log3
$$
forces $bk=a\ell$. The two positive exponent steps are now multiples of the same primitive step. Write $(a,k)=u(A,K)$ and $(b,\ell)=v(A,K)$ with $u,v\ge1$, and set $P=p^A$, $Q=q^K$. The sites are
$$
GQ^{u+v},\qquad GP^uQ^v,\qquad GP^{u+v}.
$$
The middle member is now also between the endpoints numerically. For $m=u+v\ge3$, the two endpoints differ by at least $mG\min(P,Q)^{m-1}\ge3x^{2/3}$, using $x=G\min(P,Q)^m$. So the further guard $h<3x^{2/3}$ forces $u=v=1$. The same argument applied to the extremes and any intermediate site shows that under these guards there can be at most three sites supported on the two primes: the primitive exponent interval has exactly one interior point once it has a third site.

Baker–Harman–Pintz gives $h=O(x^{0.525})$ for these spans in sufficiently large composite runs. Apply their interval theorem from the largest site, which is at most $2x$. Both explicit guards follow. In the surviving configuration, with $\Delta=|P-Q|$, the exact span is $G\Delta(P+Q)>2\Delta\sqrt{Gx}$. Thus $G\Delta^2=O(x^{1/20})$. If both $P$ and $Q$ are primes, $G=1$ for sufficiently large $x$: a prime dividing $G$ would be at least $\min(P,Q)=\sqrt{x/G}$, incompatible with $G=O(x^{1/20})$. [Baker–Harman–Pintz, Theorem 1](https://doi.org/10.1112/plms/83.3.532)

### The square-root window beyond semiprimes

For $x\ge4096$ and $h^2<25x$, both classification guards hold without a prime-gap theorem. With $t=\sqrt x\ge64$, the log product is bounded above by $(5/t)\log(t^2+5t)$. That function is decreasing for $t\ge64$, by differentiation, and at 64 is less than $(65/64)\log 2<\log2\log3$. Also $5\sqrt x<3x^{2/3}$ in this range. Hence the remaining possibilities have $G\Delta^2<25/4$. They consist of:
- $\Delta=2,\ G=1$, with odd prime-power bases.
- $\Delta=1,\ G\in\{1,2,4\}$, with one base a power of two and the other an adjacent odd prime. For the second line, initially $G\le6$ and the even base $2^A$ exceeds 8. If the odd base $q^K$ has odd $K>1$, then both $q^K\pm1$ have an odd cofactor greater than one. If $K$ is even, $q^K+1\equiv2\pmod8$, and $q^K-1$ can be a power of two only when the two factors $q^{K/2}-1$ and $q^{K/2}+1$ are 2 and 4. This gives 8 and 9, outside the height guard. Thus $K=1$. The odd prime exceeds 6, so the allowed $G$ have only 2 in their support.

In particular, $h\le2\sqrt x$ excludes three-site obstructions. For $x\ge4096$ this follows from the strict scaled-square span bound. For $x<4096$ any such triple in a composite run lies below 8192 by Bertrand's postulate. Its enclosing prime segment falls within the replayed panel, so the finite check covers that range.

Yi Yu's result in this window assumes each relevant site is a semiprime or has a private prime above the span. The three-site reduction here permits higher prime powers. The checker includes $(16129,16256,16384)$ from bases $127,128$ and $(6561,6723,6889)$ from bases $81,83$. Both meet the arithmetic guards, and 16139 and 6563 respectively are prime within their spans. These controls show exactly where the no-prime condition is used. [Restricted semiprime theorem](https://zenodo.org/records/24701558)

The remaining prime-interval obligation is exact. If there is no prime between $GP^2$ and $GQ^2$, the intervening site $GPQ$ makes these three a Hall obstruction. This already includes finding a prime between the squares of consecutive primes when $G=1$ and the bases are prime. Excluding these triples would leave Hall obstructions of size at least four open. ODskills' finite-structure and algebraic-invariant workflows were used on the survivor set and the proportional exponent test.
