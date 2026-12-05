# Two solution sketches for A399995 and Erdős #936

**4 December 2026.** A399995 is my first choice for a direct attack. One inequality about new record values would exclude **both 5 and 9**, and it can be challenged against a published million-term trace. For the minus variant of #936, five small witnesses already give an unconditional infinite family of exponents. The full statement follows under $abc$. There is also a route through prime cubes using SPRoUT’s powerful-number decomposition. The deductions below are on paper. Lean verification of these reductions is pending. The universal record inequality and the unconditional finiteness claim remain open. [Ranked review and ODskills methods](reuse-review-2026-12-04.md)

**Follow-up.** The executed round independently replayed all one million A399995 terms and developed a second proof route. For #936 it derived a 139-digit divisor and a prime-cube requirement for any even exception. [Executed ODskills round](round-2026-12-04/README.md)

## A399995. Protect every possible next term when the maximum increases

The declaration is `OeisA399995.five_and_nine_never_occur`. For the official prefix $P_t=(a_1,\ldots,a_t)$, let $Q_t(s)$ count unordered pairs of distinct positions in $P_t$ whose entries sum to $s$. The recurrence is $a_{t+1}=Q_t(a_t)$, starting at $a_1=0$. The extension $a_0=0$ is outside the prefix. Write $M_t$ for its maximum and $D_t$ for its number of **distinct positive** values. The two initial zeros persist. After $0,0,1$, every positive last value pairs with each zero and gives a positive successor. [Definition](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/OEIS/399995.lean#L38-L53) · [Target](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/OEIS/399995.lean#L120-L123) · [SnakeMath pair-count calculation](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/campaigns/formal-conjectures/EXPLORATION.md#p1--earlier-pair-counts)

**Open lemma.** Whenever $t\ge64$ and the actual next term $w=a_{t+1}$ is a new record, prove

$$
w\le 2D_t-15.
$$

Here is why this one bound would suffice.

1. Directly generating the first 64 terms gives $M_{64}=47$, $D_{64}=37$, $a_{64}=46$ and $a_{65}=44$. The first 64 terms avoid 5 and 9. Every $s$ from 10 through 47 already has $Q_{64}(s)\ge8$. Equality occurs at 11.
2. Suppose the possible next values from 10 through $M_t$ all have at least eight representations, and $w=a_{t+1}\ge10$. If $w\le M_t$, its eight pairs already exist. If $w>M_t$, take any integer $s$ with $M_t<s\le w$. All $D_t$ seen positive values lie in $[1,s-1]$. Start with the $\lfloor(s-1)/2\rfloor$ disjoint numerical pairs $(1,s-1),(2,s-2),\ldots$ with unequal entries. Each of the $s-1-D_t$ missing values spoils at most one pair. At least $D_t-\lfloor s/2\rfloor$ pairs survive. Choosing one occurrence of each of the two values gives a distinct positional pair for each surviving numerical pair. The record bound makes this lower bound at least eight throughout the new interval.
3. Appending $w$ adds exactly two pairs of sum $w$, one per earlier zero. Thus $a_{t+2}=Q_{t+1}(w)=Q_t(w)+2\ge10$. Older pairs persist. This proves the induction for the next prefix and would keep **every term from index 65 onward at least 10**.

**How to attack the lemma.** The lower bound in step 2 uses distinct values. The difficult upper bound concerns positions that produce the record. Let $x=a_t$ and let $c_j$ be the multiplicity of $j$ in $P_t$. Group the contributing positions by the two values $j,x-j$. For an unequal pair of values with positive counts, $2c_jc_{x-j}=c_j^2+c_{x-j}^2-(c_j-c_{x-j})^2$. At the midpoint of an even target, the contribution to $2Q_t(x)$ is $c_{x/2}^2-c_{x/2}$.

This suggests a specific upper estimate. Sum $c_j^2$ only over $0\le j\le x$ for which both $c_j$ and $c_{x-j}$ are positive. Subtract $c_{x/2}$ when $x$ is even. Finally subtract one for each unordered pair of distinct reflected values with unequal positive multiplicities. The result is an upper bound for $2Q_t(x)$. Proving it is at most $4D_t-30$ at each record would discharge the open lemma. Omitting the last subtraction misses the budget at indices 76 and 162 in the first 10,000 terms. Including it passes all 371 records after the seed in that prefix. If this upper estimate fails later, test the original record bound on the same prefix before discarding the route.

**Numerical scope.** The record bound itself passed at all **5,289** new records from index 65 through 1,000,000. The smallest margin $2D_t-15-w$ was 10, first at index 80 with $w=61$, $D_t=43$. We used the existing 5,000-term prefix to develop the bound and then tested 5,034 further records. The recurrence was independently recomputed through 10,000. Later checks used Sean A. Irvine’s published values. A negative margin would refute the proposed lemma. The catalogue conjecture asks for an actual occurrence of 5 or 9 to refute it. [OEIS table attribution](https://github.com/oeis/oeisdata/blob/69300b2bf22e51f574b763b527edd1b8f7a8fde7/seq/A399/A399995.seq) · [SnakeMath prefix digest](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/campaigns/formal-conjectures/evidence/returns.json)

## Erdős #936. Preserve a prime factor of exponent one

The selected declaration is `Erdos936.erdos_936.variants.two_pow_sub_one`. It asks whether $M(n)=2^n-1$ is powerful for only finitely many natural $n$. A positive integer is powerful if every prime divisor occurs at least twice. We work with $n\ge2$, which suffices for the eventual statement. [Lean declaration](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/ErdosProblems/936.lean#L35-L47)

**An unconditional reduction.** Let $\ell$ be the largest prime factor of $n$ and write $n=\ell k$. If a prime $q$ divides $2^\ell-1$, then the multiplicative order of 2 modulo $q$ is exactly $\ell$, because $\ell$ is prime and $q$ cannot divide $2-1$. Hence $\ell\mid q-1$ and $q>\ell$, so $q\nmid k$. In the factorization

$$
2^n-1=(2^\ell-1)\big(1+2^\ell+\cdots+(2^\ell)^{k-1}\big)
$$

the second factor is $k\bmod q$. The exponent of $q$ in $2^n-1$ therefore equals its exponent in $2^\ell-1$. In particular, if a powerful $2^n-1$ exists with $n\ge2$, the **least such exponent is prime**. Proving that every prime exponent has a factor of exponent one would settle the stronger all-exponents claim. A single exceptional exponent would leave the catalogue’s finiteness question open. [Prime-order argument for Mersenne numbers, Theorem 5.2](https://kconrad.math.uconn.edu/blurbs/ugradnumthy/wieferich-primes.pdf#page=4)

| Largest prime factor $\ell$ of $n$ | 2 | 3 | 5 | 7 | 11 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Prime occurring exactly once in $2^\ell-1$ | 3 | 7 | 31 | 127 | 23 |

The last entry uses $2^{11}-1=23\cdot89$. These five checks cover **every** $n\ge2$ whose prime factors are at most 11, regardless of their multiplicities. The largest-prime choice matters. At $n=6$, the witness 3 for exponent 2 becomes squared, while the witness 7 for exponent 3 survives in $63=3^2\cdot7$.

**A restriction on every even exceptional exponent.** For **any** prime $p\mid n$, a prime $q$ occurring once in $2^p-1$ must divide $n/p$ if $2^n-1$ is powerful. Otherwise it still occurs once in the full value. Thus an even exceptional exponent must be divisible successively by $3$, $7$ and $127$, from $2^2-1=3$, $2^3-1=7$ and $2^7-1=127$. In particular $5334=2\cdot3\cdot7\cdot127$ divides it.

For even $n=2m$, $m\ge2$, the LAB centre theorem also turns any powerful value into a length-three #137 witness at $2^m-1$. [LAB centre equivalence](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/Erdos364/Related/Erdos137/Source.lean#L25-L55)

**A route to eventual finiteness using prime cubes.** Take $d=p^a$ to be the largest of the exact prime powers in the factorization of $n$. Put $x=2^{d/p}$ and $C_d=(x^p-1)/(x-1)$. For every prime $q\mid C_d$, the order of 2 modulo $q$ is $d$. In fact $q=p$ is impossible since an odd $p$ dividing $2^d-1$ would have order dividing both $p^a$ and $p-1$, and $2^d-1$ is odd. Any proper divisor of $d$ divides $d/p$, which would give $x\equiv1$ and $C_d\equiv p\not\equiv0\pmod q$. Thus $q>d$, larger than every prime factor of $n$. Its order also gives $q\nmid x-1$. Hence $q$ divides neither $n/d$ nor $x-1$. The geometric-sum argument now gives $v_q(2^n-1)=v_q(C_d)$.

Also $C_d$ is never square. For $p=2$ it is 3 or one more than a positive square. For odd $p$, Ljunggren’s square case for $(x^p-1)/(x-1)$ applies. Both exceptional square solutions for exponent greater than two have odd base, whereas our $x$ is even. If $2^n-1$ is powerful, $C_d$ is consequently a nonsquare powerful number. In SPRoUT’s normal form $C_d=u^2b^3$ with $b>1$ squarefree, any prime $q\mid b$ gives

$$
\operatorname{ord}_q(2)=d,\qquad q^3\mid 2^d-1\mid 2^{q-1}-1.
$$

It would therefore suffice to prove **finiteness of primes $q$ with both $q^3\mid 2^{q-1}-1$ and prime-power order of 2 modulo $q$**. Under that open hypothesis, choose $B$ bounding all such orders. Every exceptional $n$ has all its prime powers at most $B$, so divides $\operatorname{lcm}(1,\ldots,B)$. This gives exactly the required finiteness. The LAB middle-kernel argument uses the related idea of forcing a prime away from an index so that its valuation survives. Here the preceding order calculation supplies that step for base 2. [Ljunggren’s square cases, Theorem NL(i)](https://irma.math.unistra.fr/~bugeaud/travaux/PredaYann1.pdf#page=1) · [SPRoUT normal form](https://github.com/CheyLoveday/sprout/blob/d0b50f2e6c52c75eecd26b4f936ca8f1389f4398/maths/reconstruction-and-transfer.md#L171-L193) · [LAB maximal-prime calculation](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/problems/global/middle-kernel-cubic-index.md#L4447-L4485)

**Short conditional solution under $abc$.** If $M=2^n-1$ is powerful, then $\operatorname{rad}(M)\le\sqrt M$, since $\operatorname{rad}(M)^2\mid M$. Apply $abc$ with $\varepsilon=1/2$ to the coprime triple $1+M=2^n$. This gives $2^n\le K(2\sqrt M)^{3/2}<K2^{3/2}(2^n)^{3/4}$. Hence $2^{n/4}<K2^{3/2}$, bounding $n$. The unconditional declaration still needs an unconditional input. [Earlier minus-case argument, §2.2](https://www.erdosproblemaday.com/report/936) · [Background on $abc$ and powerful numbers](https://arxiv.org/abs/2005.07321)

## Direct the next ODskills and SnakeMath round

- **A399995.** Give ODskills `derive-structural-invariants` the stated Lean declaration, the 64-term seed and the record inequality. Ask for an argument bounding the reflected multiplicities on the actual orbit. Use `attack-mathematical-claim` at indices 76 and 162, where the coarse square estimate fails. For a SnakeMath replay, invoke `$run-snakemath`, reserve the pinned OEIS file and the three scopes (64-term seed, 10,000-term recurrence, million-term record test). Have the checker reconstruct the counts and return the first failing index, its prefix counts and margin, or the covered range. Stop the mathematical round at a proved record bound, a genuine failing record, or the precise multiplicity estimate still needed.
- **Erdős #936 minus.** Give ODskills `lamport-plus` the minus declaration and the largest-prime reduction. Ask for the proof that the five witnesses exclude every exponent with largest prime factor at most 11, for both parities. Use `attack-mathematical-claim` on the substitution of a smaller prime at $n=6$. For a SnakeMath replay, reserve the five witness pairs and the $n=6,18,42$ controls. Have the checker establish primality and exact divisibility independently, then return the checked rows and the geometric-sum argument. Stop when this infinite-family deduction is complete. A route to full finiteness must additionally discharge an unbounded prime-order or radical estimate.

For either replay, record the reservation before the computation and return the journal, checked evidence and verified packet. The checks reported here were run with the standalone program below. [SnakeMath component and packet instructions](README.md#using-odskills-and-snakemath) · [Ledger, erdos-code, ASA and SPRoUT source map](README.md#research-repositories)

## Reproduce the finite checks

The [checker](check_solution_sketches.py) runs the 64-term seed and the prime witnesses without external data. To include the million-term record check, run these commands from the repository root. The OEIS A399995 entry identifies the gzip file as Irvine’s million-term table. Its generator comment includes the filename `b394611.txt`. The checker binds the downloaded bytes by SHA-256, reconstructs the first 10,000 terms, and then checks the record inequality on the published tail. [OEIS million-term file](https://oeis.org/A399995/a399995_1.txt.gz)

```sh
trial=$(mktemp -d)
curl -fL https://oeis.org/A399995/a399995_1.txt.gz -o "$trial/a399995_1.txt.gz"
python3 research/formal-conjectures-attack-cards/check_solution_sketches.py \
  --oeis-table "$trial/a399995_1.txt.gz"
```
