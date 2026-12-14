# Erdős #366 · A powerful number followed by a cube-full number

## Latest attack

**Open.** For the degree-23 step from $H=6h^3$ with $6\mid h$ and sole simple lower defect 23, write $H-1=23b^3t^2$, $b$ squarefree and $t=cw^3$ with $c$ cube-free. A successful step requires $b>1000$, $c>10000$ and $N+1>10^{435}$. The remaining task is to force a prime at exact depth one in $Q_{23}(12h^3-1)$ for every such input, or to reconstruct a genuine ordered pair. The [five-round report](erdos-366-cubic-pell/marked-descent/README.md) includes the [all-index coverage table](erdos-366-cubic-pell/marked-descent/round5/argument.md#exact-disposition-of-the-three-branches), [two complete cubic calculations](erdos-366-cubic-pell/marked-descent/full-check/README.md) and [replay receipt](erdos-366-cubic-pell/marked-descent/evidence/verification.json).

## Completed cubic and Pell campaign

The odd-index, left-defect square cases at **19 and 23** are excluded at every height. At 23 the result holds for every integer $S>1$, and for odd $S$ the private squarefree part of $Q_{23}(S)$ exceeds $10^7$. Any successful trace with $23\mid k$ has $N+1>10^{42v_{23}(k)}$. Nonsquare connectors remain the missing case at 23. The next eligible prime for the square question is 31. [Degree-19 proof](erdos-366-cubic-pell/p19/README.md) · [Degree-23 proof, controls and packets](erdos-366-cubic-pell/p23/README.md)

The fixed-prime case $q=Q_{23}(323)$ and $H=6h^3$ is now excluded at every height. On the same twist any cube-full upper endpoint requires a prime factor at least 389 in the cube-free coefficient of $H$. The proof uses exact unit identities and Hilbert reciprocity, with independent arithmetic verification. [Coefficient-six proof and replay](erdos-366-cubic-pell/p23/coefficient-six/README.md)

The three-round calculation excluded every witness whose cube-free coefficients use only primes through 13. If the fundamental index is divisible by three, both cube-free coefficients must exceed 1,000. The least-index descent and complete local tripling test locate the remaining positive integral cases. [Results and next global obligation](erdos-366-cubic-pell/README.md) · [All terminal primes congruent to 1 modulo 4 above 11](erdos-366-cubic-pell/supplement/published-square-class.md) · [Verified SnakeMath packet](erdos-366-cubic-pell/evidence/research.zip)

## Closure follow-up

The six-round continuation excludes the degree-23 coefficient-six range $H-1=23bu^2$ with squarefree $b\le1000$, $23\nmid b$ and $6\mid h$ at $H=6h^3$. It certifies exact prefixes of necessary primes, strengthens counts at fixed degrees, and rules out every trace degree divisible by 3 or 5 for a perfect cube upper half. The general cube-full question remains open. The unresolved step is to force a connector prime at exact exponent one under all inherited marks, or certify a finite closed set at an actual seed. Fully marked initial pairs with larger coefficients remain open. [Results, controls and verified packets](erdos-366-cubic-pell/closure-followup/README.md)

## Run directive

**Catalogue declaration** · `Erdos366.erdos_366` at `339eb89`.

1. **Source reviewer.** Freeze the catalogue statement and the LAB trace declarations linked below. The first round covers hypothetical globally least strict starts whose retained fundamental Pell trace has actual index 3. Its $A$ ranges over the admissible odd fundamental real coordinates $A>1$ with no height cutoff. Freeze the exact source guards and the finite arithmetic controls $A\in\{3,5,7\}$ in `source-lock.json`.
2. **Arithmetic analyst.** Build `index-three-cases.md` from the left and right Chebyshev factorizations. Partition the possible common support at 3, carry the 2-adic and private-prime conditions, and keep the original source key `revision, N, radicand, fundamental unit, index = 3` on every row. A descent also needs a literal $N'$ with $0<N'<N$ and certified full marks at $N'$ and $N'+1$.
3. **Independent checker.** Reconstruct $N$ from the direct Chebyshev recurrence and factor both endpoints for the three controls. At $A=3,5,7$ the endpoint pairs must be $(49,50)$, $(242,243)$, and $(675,676)$ respectively. Only $A=5$ passes the right mark, and its left mark fails at 2. An index-one copy of the original candidate must fail the strict decrease check. Treat these values as algebraic controls of the split, with their own predicate checks. Write `independent-check.json`.
4. **Reviewer.** Stop with `index-three-verdict.md` after the case coverage and each descent guard have a disposition. Complete coverage can exclude index 3 for a least strict source. A certified strict ordered pair would answer the catalogue's existence question. Record any surviving row by its unbounded parameter and first missing obligation.

From the local evidence directory, use `snakemath --mathfile Mathfile.yaml validate`, `snakemath --mathfile Mathfile.yaml plan`, and `snakemath --mathfile Mathfile.yaml run --dry-run`. After preparing the custom control data and independent checks, use the packaging commands below. The engine packages the finite controls. The exhaustive symbolic case analysis carries the all-$A$ conclusion.

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Closure target

Decide whether there exists $N>0$ such that $N$ is 2-full and $N+1$ is 3-full. For a positive integer $k$, $r$-full means that every prime dividing $k$ occurs to exponent at least $r$. A witness needs both exact factorisations in the stated order. A negative answer needs an exclusion for every positive start. The all-cube-full variant asks for both neighbours to be 3-full. The catalogue gives $(8,9)$ as a reverse-orientation test and uses $(12167,12168)$ to refute reverse-orientation uniqueness. [Pinned Lean statements](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/366.lean#L30-L62)

## Existing work and first gap

LAB attaches a marked source to a Pell orbit. Its real coordinate at the retained positive index is $2N+1$, while $A$ is the real coordinate of the fundamental solution. At odd index $2m+1$, the right endpoint is $H Q_m(A)^2$, where $A$ is the odd fundamental real coordinate, $H=(A+1)/2$, and $Q_m=U_m-U_{m-1}$. LAB confines common support of $H$ and $Q_m(A)$ to the actual index. The erdos-code note supplies exact valuation formulas at the common primes, including the exceptional 3-adic term. LAB also shows that an E364 triple with centre $M$ would give an E366 source at $M^2-1$. A global negative answer to E366 would therefore exclude E364 triples. [Marked-source correspondence](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/Erdos364/Related/Erdos366/TracePell.lean#L85-L162) · [Odd-index factorisation and support](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/Erdos364/Related/Erdos366/TracePellParity.lean#L377-L486) · [Exact connector valuations](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0366-odd-connector-valuation-1.md#2-exact-valuations) · [E364 square lift](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/Erdos364/Related/Erdos366/PowerfulTripleSquareLift.lean#L143-L153)

## First attack

Consider a hypothetical globally least strict start whose retained fundamental Pell trace has index $3$. This leaves its fundamental real coordinate $A$ unbounded. Use the actual left and right factorizations to split by the allocation and depth of 3, retaining the constraints at 2 and at every prime outside 3. For each row, identify a deficient prime on an original endpoint or a candidate smaller start. A descent must give a strictly positive smaller start and verify both full marks there. Seek a complete case table for index 3 or the first exact unbounded residual.

### Strategy to test

**Try the descent already present in the factorization.** The consecutive pair $(L,H)$ lies strictly below $(N,N+1)$ for odd $A>1$. At every prime other than 3, the full endpoint marks force $L$ to be 2-full and $H$ to be 3-full at that prime. Thus the descent $N'=L$ works whenever $v_3(L)\ne1$ and $v_3(H)\notin\{1,2\}$. In particular it works throughout $3\mid A$. The only rows that need a different argument have $v_3(L)=1$ or $v_3(H)\in\{1,2\}$. These rows are disjoint since $H=L+1$. Use $A=5$ to exercise the second row and require the checker to detect the independent failure at 2. Record the failed depth before proposing another descent.

## Intermediate checks

1. **Checked source.** LAB's equivalence starts with both full marks, then retains the marked Mordell source and the orbit coordinate $2N+1$ at the same index. Thus an ambient point satisfying a Pell or trace equation is only a candidate until both marks are recovered.
2. **Checked arithmetic.** With $L=(A-1)/2$ and $H=(A+1)/2$, the index-three Chebyshev identities give $N=L(2A+1)^2$ and $N+1=H(2A-1)^2$. The gcd in each product divides 3. For $p\ne3$, the left mark needs depth at least 2 on primes dividing $L$, and $\left(2A+1\right)^2$ already supplies depth at least 2 on its private primes. The right mark needs depth at least 3 on primes dividing $H$ and depth at least 2 in the unsquared $2A-1$ on its prime divisors. The connectors are odd, so the half-factors alone supply the 2-adic depths. At 3 the exact endpoint depths are $v_3(L)+2v_3(2A+1)$ and $v_3(H)+2v_3(2A-1)$. [Odd Pell half-trace identities](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-10-04-two-step-transport/versions/p0933_p0364_obstructions_v1.md#4-odd-pell-half-traces-preserve-squareclass)
3. **Open.** Show that every surviving row yields an obstruction or a strictly smaller strict pair. A complete argument excludes index three on the chosen least-source route. The other fundamental-index cases need their own coverage.

## Controls and decision

- **Positive control.** At $A=5,m=1$, the right-factor arithmetic gives $H=3$, $Q_1=9$ and $HQ_1^2=243$. The exceptional formula must return $v_3(Q_1)=2$.
- **Adverse control.** The same arithmetic gives left endpoint $242=2\cdot11^2$, which fails the left mark. The pair $(8,9)$ checks the direction of the full predicates. An index-one boundary check must reject a descent that merely reproduces the original start.
- **Decision.** A table covering every case excludes globally least sources at index 3 if each row supplies a contradiction or a valid descent. A genuine factorised ordered pair settles the existence question. A surviving case records which valuation or descent premise is missing. Other odd indices and the even-index branch remain separate.

## Using ODskills and SnakeMath

Use `derive-structural-invariants` for the two endpoint factorizations and `lamport-plus` to state the decrease, positivity and full-mark obligations of each descent. Pin the catalogue declaration, LAB's `TracePell.lean` and `TracePellParity.lean` at the revisions above, and the erdos-code connector note. An optional custom calculation would save bounded rows for $A$, with both endpoint values, exact depths and original predicates. Use `audit-computational-evidence` to plan a second checker using direct integer factorisations and the recurrence instead of the producer's half-factor classification.

SnakeMath's installed campaign workflow can plan, assess and package those supplied finite rows, using their byte counts, hashes and claim revision in a Mathfile. SnakeMath verifies the packet against that selection. The mathematical factorisations and all-$A$ descent belong to the project proof and checker. [SnakeMath campaign and packet format](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Retain the exact marked-source assumptions, candidate descent maps, rows where both endpoint predicates are verified, and the residual formulas with their quantifiers. A finite control receipt should retain its tested inputs and remain scoped to those inputs. [SnakeMath evidence scopes](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md)
