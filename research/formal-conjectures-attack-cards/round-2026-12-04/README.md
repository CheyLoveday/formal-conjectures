# ODskills research round on A399995 and Erdős #936

**4 December 2026.** We regenerated all one million terms in the OEIS A399995 table. A new reduction would exclude 5 and 9 using a bound on repeated values and a density bound in a fixed window. For Erdős #936, any even exponent with powerful $2^n-1$ must be a multiple of a particular **139-digit integer** with 30 distinct prime factors. The same exponent would force at least **536,870,911** distinct primes $q$ with $q^3\mid 2^{q-1}-1$. Both universal declarations remain open. The mathematical deductions here are on paper. [Earlier sketches](../solution-sketches-a399995-erdos936.md)

The public experimental ODskills package `0.1.0-experimental.h9fec7ab9b755` supplied the bounded round, bottleneck review, structured proof and adverse controls. The run used the two exact Lean source blobs at upstream `9eff2f0c9a99a20a3509096edee655025c1c44f1`. The A399995 input was the pinned Irvine gzip. For #936, the panel was the odd primes up to 100,000 together with the proven Mersenne prime $2^{127}-1$. [A399995 declaration](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/OEIS/399995.lean#L120-L123) · [#936 minus declaration](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/ErdosProblems/936.lean#L35-L47) · [OEIS attribution and table](https://github.com/oeis/oeisdata/blob/69300b2bf22e51f574b763b527edd1b8f7a8fde7/seq/A399/A399995.seq)

## A399995 using repeats and an early window

Write $Q_t(s)$ for the number of unordered pairs of distinct positions in the first $t$ terms whose values sum to $s$. The recurrence is $a_{t+1}=Q_t(a_t)$. There are exactly two zeros after the first three terms. For a positive $a_n=s$, adding the $n$th position therefore gives $Q_n(s)=Q_{n-1}(s)+2$.

The previous attack compares a new record to the total number of distinct values. This round found two sufficient inequalities that can be studied independently.

1. **Repeated values.** Let $c_t(x)$ count occurrences of value $x$ through term $t$. Prove $2E_t\le5t$ for $t\ge64$, with $E_t=\sum_x c_t(x)^2$. The quantity $E_t$ is $t$ plus twice the number of equal-value positional pairs. For any $v$, each unequal pair of complementary values contributes $c_t(x)c_t(v-x)$ to $Q_t(v)$. Its double is bounded by their two squares. A midpoint contributes at most half its own square. Consequently $4Q_t(v)\le2E_t$. The proposed bound would give $4a_n\le5(n-1)$.
2. **Early occupancy.** For each integer $s\ge512$, take the 64 pairs of distinct positive values summing to $s$ nearest its midpoint. Use left endpoints $\lceil s/2\rceil-64,\ldots,\lceil s/2\rceil-1$. Prove that at least 72 of the 128 endpoints have appeared by term $\lfloor4s/5\rfloor$. Seven complete pairs and one endpoint of each other pair account for at most 71 endpoints. Thus the threshold 72 guarantees at least eight complete pairs, each realizing a different pair of positions. This check needs only first-appearance indices in a fixed window.

Here is the closure argument. The exact 512-term seed avoids 5 and 9, and $Q_{512}(s)\ge8$ for $10\le s\le511$. Its successor is $a_{513}=391$. Suppose $n\ge513$ and the current term $s=a_n$ is at least 10. For $s<512$ the seed already gives eight pairs. For $s\ge512$ the first inequality gives $\lfloor4s/5\rfloor\le n-1$. The second gives eight pairs in the same prefix before position $n$. In both cases $a_{n+1}\ge8+2=10$. The induction excludes both values.

| Check | Covered scope | Result |
| --- | --- | --- |
| Exact recurrence replay | Every index $1$–$1,000,000$ | Every computed term equals the OEIS row and avoids 5 and 9. The maximum is 708,796. |
| Moment budget $5t-2E_t$ | Every prefix $t=64$–$1,000,000$ | Minimum 58, first at $t=78$. At the last prefix $E_t=2,416,972$. |
| Deadline occupancy during tuning | Every sum $s=512$–$4,000$ | Minimum 72, first at $s=512$. |
| Deadline occupancy on the remaining range | Every sum $s=4,001$–$708,796$ | Minimum 73, first at $s=237,986$. |

The C++ check recomputes each term from the already verified prefix and compares every row. A separate Python check generates the 512-term seed via pair-sum updates and counts its literal pairs of positions. Initial tuning used sums through 4,000. The broader scan also tested narrower windows and led to the choice of 64 pairs. At the control $s=508$ the 64-pair window has 71 endpoints at the deadline and still has 16 complete pairs. At $s=184,725$ a narrower 48-pair window has 54 endpoints and 18 complete pairs. Both controls fail their density thresholds while meeting the actual requirement of eight complete pairs. In the changed-input control, replacing $a_9=6$ by 5 is rejected at row 9. [Checks and controls](checks.json) · [Recurrence result](recurrence.json)

**Proof work remaining.** The exact update is $E_{t+1}=E_t+2c_t(a_{t+1})+1$. Each new value adds 3 to the budget $5t-2E_t$, and a value with $k$ previous visits adds $3-4k$. An amortized bound on those repeat costs would prove the first inequality. If a later true prefix violates it, check the sufficient speed bound $4a_{t+1}\le5t$ directly on that prefix. For the second inequality, eight complete pairs by the deadline suffice even if the endpoint threshold fails. The window and budget inequalities remain open.

## Erdős #936 using forced divisors and distinct prime cubes

The target is eventual absence of powerful $2^n-1$. A positive integer is powerful if every prime dividing it occurs at least twice. For this round take $n\ge2$ and call it exceptional if $2^n-1$ is powerful.

### Forced divisors give an exact closure test

For an odd prime $q$, put $d=\operatorname{ord}_q(2)$. If $d\mid n$, write $n=dk$. The geometric factor multiplying $2^d-1$ in $2^n-1$ is congruent to $k$ modulo $q$. When $q$ occurs exactly once in $2^d-1$, it has exponent at least two in $2^n-1$ exactly when $q\mid k$. As $d\mid q-1$, this is equivalent to $q\mid n$. Every other prime dividing $2^n-1$ already has exponent at least two at its order. We obtain the exact criterion

$$
2^n-1\text{ is powerful}\quad\Longleftrightarrow\quad
\text{for each odd prime }q\text{ with }v_q(2^{d}-1)=1,\quad
d\mid n\ \Longrightarrow\ q\mid n,\qquad d=\operatorname{ord}_q(2).
$$

Start at a seed $L\ge2$. Whenever a rule applies, multiply $L$ by its head $q$ if $q\nmid L$. Every such intermediate $L$ divides every exceptional multiple of the seed. Each prime factor of a premise $d$ is less than its head $q$, so an ascending pass gives the exact result for a finite panel. The same ordering defines the scan over all odd primes. Adding a later prime cannot enable a rule at an earlier prime, since the new prime is larger than the entire earlier premise. If only finitely many new primes are forced, the resulting integer is closed under every rule. The criterion makes it the least exceptional multiple of the seed in divisibility order. If infinitely many primes are forced, there is no exceptional multiple of the seed. This uses the ordered Horn structure from SPRoUT with literal prime-power divisibility as the premise. [SPRoUT ordered closure](https://github.com/CheyLoveday/sprout/blob/d0b50f2e6c52c75eecd26b4f936ca8f1389f4398/maths/statistical-mechanics/ordered-horn-generators.md) · [Geometric-sum and Wieferich reduction](https://www.erdosproblemaday.com/report/936)

Starting at 2, the checked finite panel forces 29 additional primes. For example $d=14$ forces 43, $d=21$ forces 337, and $d=42$ forces 5419. The $d=127$ rule forces $2^{127}-1$, whose primality was checked by Lucas–Lehmer. The verifier checks each row independently of the sieve using primality, exact order, the residue modulo $q^2$, and divisibility by the product already forced. The prime 1093 is a negative control. At its order 364 the residue equals 1 modulo its square, so the rule for forcing 1093 is unavailable. The result is a required divisor exceeding $10^{138}$ with 30 distinct prime factors. [Full trace and exact divisor](checks.json) · [Lucas–Lehmer test](https://www.mersenne.org/various/math.php)

### Squarefree divisor orders give different prime cubes

**Claim.** If $n$ is exceptional and has $k$ distinct prime factors, then at least $2^{k-1}-1$ distinct primes $q$ satisfy $q^3\mid2^{q-1}-1$. When $n$ is even and its largest prime factor $p>2$, at least $2^{k-2}-1$ of these primes occur in each of the residue classes $3$ and $7$ modulo 8.

1. Let $p$ be the largest prime factor of $n$. Take a squarefree $d\mid n$ with $p\mid d$. If $q\mid\Phi_d(2)$ then either the order of 2 modulo $q$ is $d$, or $q=p$, $d=p\,\operatorname{ord}_p(2)$ and $v_p(\Phi_d(2))=1$. To see this, let $r=\operatorname{ord}_q(2)$. In the Möbius product for $\Phi_d(2)$ only $e\mid d$ with $r\mid e$ contribute to the valuation. If $r\mid d$, write $e=rj$ with $j\mid d/r$. The valuation of $2^e-1$ is $v_q(2^r-1)+v_q(j)$ by the geometric sum and the odd-prime lifting formula. Möbius cancellation gives $v_q(2^r-1)$ when $d/r=1$, gives 1 when $d/r=q$, and gives 0 otherwise. In the second case $r\mid q-1$, so $q$ is the largest prime factor of $d$. There is at most one such $d$ among the chosen orders. For $p=2$ there is none, since all the cyclotomic factors divide an odd integer. [Murata and Pomerance, Lemma 1](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf#page=4)
2. For odd squarefree $d>1$, $\Phi_d(2)\equiv7\pmod8$. The factor with $e=1$ is 1 and all $e>1$ contribute $2^e-1\equiv-1\pmod8$, with exponent sum $-\mu(d)$, which is odd. For even squarefree $d$ the factor with $e=2$ is 3, with exponent $\mu(d/2)=\pm1$. The exponents from $e\ge3$ sum to zero, giving $\Phi_d(2)\equiv3\pmod8$. In both cases $\Phi_d(2)$ is nonsquare.
3. For each chosen $d$ outside the possible exception in step 1, every prime divisor has order $d$ and is greater than $d\ge p$. Its exponent is preserved in $2^n-1$ since it cannot divide $n/d$. Powerful $2^n-1$ makes each exponent at least two. Nonsquareness forces one odd exponent, hence an exponent at least three. Since $d\mid q-1$, this gives the required cube congruence. A prime has only one order, so different $d$ give different $q$.
4. For odd $d$, 2 is a square modulo any prime of order $d$. Those primes are $1$ or $7\bmod8$, and the product residue 7 forces at least one prime $7\bmod8$ with odd exponent. For even squarefree $d$, the order is even with just one factor of 2. The supplementary law for 2 leaves only primes $1$ or $3\bmod8$. Indeed $q\equiv7\bmod8$ would make 2 a square and force odd order, while $q\equiv5\bmod8$ would force a nonsquare to have order dividing $(q-1)/2$, because $(q-1)/d$ is then even. The product residue 3 forces a prime $3\bmod8$ with odd exponent. If $2\mid n$ and $p>2$, there are $2^{k-2}$ chosen $d$ of each parity. At most one order overall was skipped.

The controls distinguish two effects of the nonprimitive prime. At $d=6$, $\Phi_6(2)=3$ has no prime of order 6. At $d=21$, $\Phi_{21}(2)=7\cdot337$. Removing the nonprimitive 7 leaves a factor equal to $1\bmod8$, so the residue argument for an odd exponent of a $7\bmod8$ prime no longer applies. The checker confirms the order and residue calculations for all 27 squarefree indices from 2 through 42. [Cyclotomic checks](checks.json)

Since any even exception has at least 30 distinct prime factors, it requires at least **536,870,911** cube congruences at distinct primes, including at least **268,435,455** primes in each of the two classes above. In particular an even exception forces paired orders $p,2p$ at two of those primes. For $p>3$, both orders escape the nonprimitive case. For $d=2p$ that case would require $2^2\equiv1\pmod p$, hence $p=3$. Therefore $\Phi_p(2)=2^p-1$ and $\Phi_{2p}(2)=(2^p+1)/3$ must themselves both be powerful. They obey $3\Phi_{2p}(2)-\Phi_p(2)=2$, a literal shared relation for trying the square–cube decomposition. [SPRoUT normal form](https://github.com/CheyLoveday/sprout/blob/d0b50f2e6c52c75eecd26b4f936ca8f1389f4398/maths/reconstruction-and-transfer.md#L171-L193) · [Ledger, erdos-code and ASA source map](../README.md#research-repositories)

**Proof work remaining.** An infinite forced chain from seed 2 would exclude the entire even branch. The finite panel only gives the stated divisor and cube requirements. The previous prime-power and $abc$ arguments still describe conditional routes to the full finiteness claim, which also includes odd exponents. [Earlier #936 deductions](../solution-sketches-a399995-erdos936.md#erdős-936-preserve-a-prime-factor-of-exponent-one)

## Replay the checks and the SnakeMath packet

From this directory, the Python checker without arguments reproduces the seed, forced-divisor trace and small cyclotomic controls. Use the pinned gzip for the full finite panel. A C++17 compiler suffices for the separate direct recurrence replay.

```sh
trial=$(mktemp -d)
curl -fL https://oeis.org/A399995/a399995_1.txt.gz -o "$trial/a399995_1.txt.gz"
python3 check_round.py --oeis-table "$trial/a399995_1.txt.gz" > "$trial/checks.json"
cmp checks.json "$trial/checks.json"

clang++ -std=c++17 -O3 -Wall -Wextra -Werror check_a399995_recurrence.cpp -o "$trial/replay"
gzip -dc "$trial/a399995_1.txt.gz" | "$trial/replay" > "$trial/recurrence.json"
cmp recurrence.json "$trial/recurrence.json"
```

The attempt Mathfile binds the universal targets and reservation. The evidence Mathfile selects two finite results. The accompanying local policy admits those results. The journal’s universal lanes end with `no_progress` because both catalogue claims remain open. The evidence assessment grounds the two finite selections. The [receipt](receipt.json) records the verified archive and operational closing events. [Campaign protocol](https://github.com/CheyLoveday/SnakeMath/blob/7193d3f/docs/campaigns.md)

```sh
snakemath -m attempt-Mathfile.yaml status --journal attempts.sqlite
snakemath -m Mathfile.yaml assess --admissions admissions.json
snakemath -m Mathfile.yaml packet verify research.zip
```
