# Erdős #467 · completing a two-team sieve

**The reserve-prime matching criterion is proved in Lean.** Once the team owning 2 is fixed, all pairs can be sought on the other team. The two teams still share a single budget of reserve primes. An independent finite sieve calculation also rules out every $x\le20{,}000$, extending the supplied cutoff of 7,561. The assertion for every sufficiently large $x$ remains open. [Lean proof](ReserveMatching.lean) · [Formal Conjectures declaration](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/ErdosProblems/467.lean#L30-L59) · [Problem record](https://www.erdosproblems.com/467)

## The exact completion theorem

Fix $x\ge4$. Assign every prime at most $x/2$ a team and a residue. Write $U_A,U_B\subseteq\{0,\ldots,x-1\}$ for positions still uncovered on each team. A hole is a **team and a position**. A position missed by both teams counts twice. Put $H=|U_A|+|U_B|$ and let $R$ be the number of reserve primes $x/2<p\le x$.

Join two holes on the same team when their positions differ by a reserve prime $p$. Label the edge by $p$. Let $\nu$ be the greatest number of edges with disjoint tagged endpoints and distinct labels across the whole selection. Then

$$
\text{a completion exists}\quad\Longleftrightarrow\quad H\le R+\nu.
$$

More generally, the minimum number of uncovered team-position obligations after assigning the reserves is $\max(0,H-R-\nu)$.

*From a cover to a matching.* Assign each covered hole to one reserve prime witnessing it. Each prime belongs to one team. A residue class of $p$ meets this interval in at most two positions. If it meets two, they differ by exactly $p$. Every prime assigned two holes therefore supplies one matching edge. Their number bounds the savings beyond one hole per prime.

*From a matching to a cover.* For each selected edge assign its prime to its team and take the lower endpoint modulo that prime. Each unused prime can cover any one remaining tagged hole. With $k$ edges there are $H-2k$ holes left and $R-k$ primes available. Unneeded primes can take any team and residue. This proves both formulas, including $H\le R$ and the empty matching.

**The team owning 2 has no edges.** All its holes have the same parity. Each reserve prime is odd, and two distinct hits by that prime differ by the prime itself. Write $A$ for the team with 2. A matching wholly inside $U_B$ therefore suffices, and all $|U_A|$ singles must still be paid for. In particular,

$$
|U_A|+\max\bigl(|U_B\cap 2\mathbb Z|,\ |U_B\cap(2\mathbb Z+1)|\bigr)\le R
$$

is necessary. At a prime endpoint $x$, the reserve prime $p=x$ can be used for a single and has no edge. The Lean theorem allows any distinct moduli with $x\le 2p$ and proves the parity specialization when 2 is small and all reserve moduli are odd.

**Correspondence with #467.** The Lean module constructs both tagged copies of every natural $n<x$ and filters them by the actual small-class choices. A choice for a prime is a Boolean team and a natural residue representative. Its test is exactly equality of remainders modulo that prime. Restrict the choices to the primes up to $x$ and take the two team fibres to recover the source partition. For $x\ge1$, covering position zero from both teams ensures nonemptiness. At $x=0,1$ the required nonempty prime partition is impossible. The original theorem quantifies eventually in $x$.

`extension_iff_matching` proves the fixed-stage equivalence with this constructed list of holes. `extension_iff_other_team_matching` proves it with endpoints restricted to the other team. The standalone module compiled with warnings as errors on Lean 4.35.0, passed kernel replay, and Lean4Lean checked all 1,755 declarations in the selected theorem's dependency export. The axiom readback lists `propext`, `Classical.choice` and `Quot.sound`. The upstream catalogue pins Lean 4.33.1. Integration into that pinned project was not run. [Proof](ReserveMatching.lean) · [Verification record](lean-verification.json) · [Compressed proof export](theorem.ndjson.gz)

## Optimise the two small-prime patterns independently

Fix the split $S_A,S_B$ of the **small** primes, with $2\in S_A$. Let $W_C=\prod_{q\in S_C}q$. The Chinese remainder theorem gives one phase $t_C\bmod W_C$ for a team's chosen residues. Its exact hole set is

$$
U_C(t_C)=\{0\le n<x:\gcd(n-t_C,W_C)=1\}.
$$

For $W_C=1$ take the whole interval. Every pair of phases can be realised because the two small-prime sets are disjoint. The matching theorem gives the following exact test for the fixed split,

$$
\min_{t_A}|U_A(t_A)|+
\min_{t_B}\bigl(|U_B(t_B)|-\nu_B(t_B)\bigr)\le R.
$$

On $A$ minimise the hole count. On $B$ minimise the hole count **after subtracting the number of disjoint pairs with distinct distances**. This removes a joint phase search and preserves the shared reserve budget. The verifier compared these two separate minima against direct residue choices for 22 small-prime splits and all 412 phase pairs at $4\le x\le12$. It also compared the minimum-deficit formula against direct reserve assignments on all 21,844 tagged residual sets for $1\le x\le7$. [Checks](checks.json)

**An entire strategy family can be discarded.** For every $x\ge4$, neither team can put all of its small residues at 0 in a successful cover, whatever the other team does. Such a team misses 1 and every reserve prime strictly below $x$. These are $R+1-\mathbf 1_{x\text{ prime}}$ distinct odd holes. A reserve prime covers at most one of them. For composite $x$ this already exceeds $R$. For prime $x$ it consumes all $R$. Any odd small prime on the other team gives one more missed odd position. If the other team has no odd small prime, it has at most the single small class modulo 2 and cannot cover the whole interval with no reserves. Reflection gives the same exclusion when all of a team's small classes pass through $x-1$. The phase in this argument is measured from the actual interval endpoint.

## Eight strategy tests

The first six prime assignments put $2,3,5,7$ on $A$ and $11,13$ on $B$. The first three strategies alternate the other small primes starting on $A$ at 17. Greedy residues maximise new coverage on that team, breaking ties by the least residue. The fourth strategy gives successive small primes after 13 to $A$ until $|U_A|\le R$, then gives the rest to $B$. These are specified constructions. Each row gives the **exact optimum over reserve assignments** for that construction.

| $x$ | Small residues and allocation | Holes on A | Holes on B | $R$ | Usable distances | Maximum pairs | Minimum uncovered |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 7,013 | All zero | 883 | 3,121 | 413 | 412 | 412 | 3,179 |
| 7,013 | Greedy on $A$, zero on $B$ | 512 | 3,121 | 413 | 412 | 412 | 2,808 |
| 7,013 | Greedy on both | 512 | 2,933 | 413 | 373 | 372 | 2,660 |
| 7,013 | Greedy on both, $A$ first | 411 | 4,156 | 413 | 366 | 366 | 3,788 |
| 7,561 | All zero | 945 | 3,338 | 434 | 433 | 433 | 3,416 |
| 7,561 | Greedy on $A$, zero on $B$ | 553 | 3,338 | 434 | 433 | 433 | 3,024 |
| 7,561 | Greedy on both | 553 | 3,140 | 434 | 394 | 394 | 2,865 |
| 7,561 | Greedy on both, $A$ first | 432 | 4,475 | 434 | 388 | 388 | 4,085 |

At 7,013 changing $B$ from zero to greedy removed 188 holes and lost 40 usable **simultaneous** pairs, improving the optimum by 148. Giving $A$ priority got it below its singles budget but made the total deficit worse. The witness file retains every small assignment, every chosen pair with its prime, and the final team and residue for every reserve prime. The checker rebuilt the holes and counted the misses of those final assignments directly. [Assignments and matches (compressed JSON)](strategy-witnesses.json.gz) · [Independent verifier](verify.py)

**A real conflict at 7,013.** For the greedy-both construction each of these four prime distances has at least one edge. The following menus give **all** their possible lower endpoints. Add the prime to obtain the upper endpoint.

| Prime | Lower endpoints |
| ---: | --- |
| 6,691 | 309 |
| 6,673 | 321, 327 |
| 6,679 | 315, 320, 321 |
| 6,661 | 320, 333, 338 |

Taking 6,691 uses 7,000. Taking 6,673 then forces $(321,6994)$. Taking 6,679 forces $(320,6999)$. All three options for 6,661 now have an occupied endpoint. Consequently at most 372 of the 373 usable labels can be matched. The retained 372-edge witness attains that bound.

**Shared-11 control.** At $x=16$ the reserves are 11 and 13. Abstract hole sets $\{0,11\}$ and $\{1,12\}$ each admit an 11-pair in isolation. One shared prime leaves one hole uncovered. Both teams having such a pair is impossible after a genuine assignment of 2. For a source-realizable version, give 2 and 3 to $A$, and residue 3 modulo both 5 and 7 to $B$. The four positions $0,1,11,12$ really are holes on $B$ and both disjoint candidate pairs require 11. On the subset $0,1,11,14$, the pairs $(0,11)$ and $(1,14)$ give a positive control using 11 and 13. The positive control covers those four obligations.

## Independent finite exclusion through 20,000

The earlier working report used $1\le n<x$ and its two-anchor relaxation first admitted a branch at 7,013. We use that same shorter interval. Excluding coverage on it also excludes the longer Lean interval $0\le n<x$. The standalone checker reconstructed the reported branch's fractional optimum 5,884 against demand 5,883. [Earlier calculation](https://www.erdosproblemaday.com/report/467)

For a seed wheel $W$, let $L_W(m)$ and $C_W(m)$ be the least and greatest numbers of residues coprime to $W$ in a cyclic window of length $m$, counting complete periods. In an interval of $N$ positions the seed leaves at least $L_W(N)$ holes. A new prime $p$ is coprime to $W$. Its progression has at most $\lceil N/p\rceil$ entries. Multiplying by $p^{-1}\bmod W$ turns the progression relative to the seed phase into consecutive wheel positions and preserves coprimality. That prime can therefore cover at most $C_W(\lceil N/p\rceil)$ remaining holes. For $W=1$ this bound is just the window length.

Each certificate covers an entire block $a\le x\le b$. Use the **shortest** interval, of length $N=a-1$, and allow **every** prime up to $b$. For each of the 32 splits of $2,3,5,7,11,13$ with 2 on $A$, the certificate supplies nonnegative integer weights $u,v$ satisfying

$$
u L_{W_A}(N)+v L_{W_B}(N)>
\sum_{\substack{13<p\le b\\ p\ \mathrm{prime}}}
\max\bigl(u C_{W_A}(\lceil N/p\rceil),v C_{W_B}(\lceil N/p\rceil)\bigr).
$$

The left side bounds weighted demand from below. Each free prime works for only one team, so the right side bounds the total supplied even if later classes overlap. At 7,013 on the branch $W_A=210,W_B=143$, demand is at least $1601+5883=7484$ and capacity at most 7,471. This leaves **at least 13** tagged obligations.

The verifier checked all 384 inequalities over 12 adjoining blocks covering 13 through 20,000. For $2\le x\le12$, even the sum of all individual class capacities falls short of $2(x-1)$. The producer used a doubled wheel and cumulative counts. The independent verifier counted permitted residues by binary search from each occupied starting position and obtained minima by taking complements. The cutoff 20,000 was the chosen end of this run. [Integer certificates](wheel-certificates.json) · [Producer](wheel_scan.py) · [Finite results](checks.json)

## Next attack and replay

For full closure, construct a split of the small primes for **every sufficiently large** $x$ and make the two phase costs sum to at most $R$, or prove failure at unboundedly many $x$. Give ODskills `analyse-finite-structures` the actual $B$-hole set. Retain a prime label and two literal endpoints on each edge. Give `attack-mathematical-claim` the four menus above before trusting a relaxation which counts available prime distances. When testing a proposed construction, return the full assignment if it covers, otherwise return a witnessed lower bound on the matching and an independently certified upper bound or leave the optimum open.

A sufficient lower bound can sometimes avoid exact optimisation. For a $B$-edge $e=(i,j,p)$ let $d(i),d(j)$ be the endpoint degrees and $m(p)$ the number of edges of label $p$. Its removal together with all conflicting edges deletes $d(i)+d(j)+m(p)-2$ edges, including itself. Edges of the same label are disjoint and the two endpoints determine their label. Consequently a greedy maximal matching has at least the number of edges divided by the largest such deletion count, rounded up (zero for an empty graph). If that bound pays for $H-R$ uniformly on a family of constructed phases, it gives the desired extension on that family.

The Ledger connection is keeping the literal positions and modular guards from a common instance. The related ASA matching work provides controls for distinct prime assignments. SPRoUT records how to preserve a shared witness across constraints. The erdos-code research index links the other arithmetic routes. The wheel bounds here follow from the CRT calculation above. [Ledger offset method](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/26f1fd95111749e430b3da5e06fa4db7e5d66b7d/docs/research/p0364-cooccupied-return/README.md) · [ASA](https://github.com/CheyLoveday/ASA/blob/055c1263be466eb687c87f5c41d5cdb066603861/research/reference-reconciliation/README.md) · [SPRoUT](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/maths/composition/source-joins.md) · [erdos-code](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-cross-erdos-intake/README.md)

From this directory the two producers use Python with NumPy. The independent arithmetic verifier uses the standard library.

```sh
trial=$(mktemp -d)
python3 wheel_scan.py > "$trial/wheels.json"
python3 strategies.py > "$trial/strategies.json"
python3 verify.py "$trial/wheels.json" "$trial/strategies.json" > "$trial/checks.json"
cmp "$trial/checks.json" checks.json
```

For the proof, use the recorded Lean 4.35.0 tools. The exported theorem can also be checked directly from the supplied gzip.

```sh
lean -DwarningAsError=true -o "$trial/ReserveMatching.olean" ReserveMatching.lean
LEAN_PATH="$trial" lean -DwarningAsError=true Audit.lean
LEAN_PATH="$trial" leanchecker -v ReserveMatching
gzip -dc theorem.ndjson.gz > "$trial/theorem.ndjson"
lean4lean --import "$trial/theorem.ndjson"
```

Use `$run-snakemath` in the consumer checkout. The attempt journal records reservation and closure of the universal research attempt. The packet admits only the finite checks and includes the separately verified proof export. [Scope](scope.json) · [Receipt](receipt.json)

```sh
snakemath -m attempt-Mathfile.yaml status --journal universal-attempts.sqlite
snakemath -m Mathfile.yaml assess --admissions admissions.json
snakemath -m Mathfile.yaml run --directory "$trial/packet" --admissions admissions.json
snakemath -m Mathfile.yaml packet verify research.zip --admissions admissions.json
```
