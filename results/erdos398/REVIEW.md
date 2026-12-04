# Erdős 398 — formal review of research rounds R1–R4

## 1. Executive assessment

**Canonical status: OPEN.** The target remains

$$\{n\mid\exists m,\ n!+1=m^2\}=\{4,5,7\}.$$

`FormalConjectures/ErdosProblems/398.lean` is unchanged against Git HEAD and
contains `sorry`. No counterexample was found, no finiteness proof was found,
and no new Lean proof was produced.

The work has nevertheless produced substantive, checked mathematics:

1. exact common-witness and prime-block reformulations of every solution;
2. explicit finite bounds conditional on one cofactor having bounded maximum
   exponent $K$ or bounded distinct-prime count $\omega$;
3. a corrected synthesis with exact finite filtered classifications;
4. a new exact lower support envelope and the important quantifier result
   that **eventual fixed-$k$ or fixed-$r$ cofactor coverage is equivalent to
   finiteness of the original solution set**.

Thus the previous plan—prove a solution-independent cofactor bound, then use a
fixed-branch finite-range theorem—cannot avoid the original finiteness
question. It is a reformulation of that question, not an easier independent
step.

Every successful SnakeMath assessment remains **OPEN**, `grounded:false`,
`ADMISSION_MISSING`, with owner acceptance `NOT_REQUESTED`. These are bounded
research qualifications, not canonical proof, admission, release, or owner
approval.

## 2. Mathematical progression by round

### 2.1 R1 — structural invariants

R1 established the common-witness normalization. For an actual positive
solution $n!+1=x^2$ with $n\ge4$, write

$$a=\frac{x-1}{2},\qquad b=\frac{x+1}{2}.$$

Then

$$b-a=1,\qquad ab=\frac{n!}{4},\qquad \gcd(a,b)=1.$$

Conversely, positive consecutive $a,b$ with product $n!/4$ reconstruct a
solution. Consequently:

- each complete odd-prime Legendre block $p^{v_p(n!)}$ belongs wholly to one
  of $a,b$ and hence one of $x-1,x+1$;
- with $s=v_2(n!)$, the two cofactor valuations are
  $\{v_2(x-1),v_2(x+1)\}=\{1,s-1\}$;
- enumerating all odd-block subsets and restoring the 2-adic block gives an
  exact difference-two characterization of solutions for each fixed $n$.

This is exact algebraic coverage, but exponentially many allocations and no
Archimedean bound. The accepted partial candidate was `smx7druae/m2`.
The R1 observer `smx7dvbkr/m1` was also accepted within its observational
scope.

**Operational result:** `OPERATIONAL_FAILED_WALL_BUDGET`, `NOT_INGESTED`.
Observed wall time was 2,631,412 ms against a 1,200,000 ms reservation, an
overrun of 1,431,412 ms. This was not a mathematical refutation of the partial
proof; it was a failure to normalize within the reservation. Journal events:
zero. R1 remains partial evidence and never entered SnakeMath as a completed
application.

### 2.2 R2 — conditional analytic bounds

R2 supplied two divisor-driven finite-range mechanisms. Here
$K(d)=\max_p v_p(d)$ and $\omega(d)$ is the number of distinct prime divisors.

For every fixed $k\ge2$, if one sign has $K(x-\varepsilon)<k$, primary m2
proved

$$n\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}\qquad(n\ge4).$$

For at most $r$ distinct primes in that cofactor, it proved

$$n\le2^{2/n}e^2(4r+1)^{4r}\le\sqrt2\,e^2(4r+1)^{4r}.$$

The squarefree case gives $n\le64$, and exact search yields exactly the three
known solutions. The prime-power case gives $n\le6531$, and exact search plus
cofactor factorization leaves exactly $(4,5)$.

An alternate primary derivation supplied the different $a=8,r=1$ prime-power
bound $n<2000$ and checked the subset machine through $n=29$, with 2,890
candidates. R3 later made its constant precise as $n<1957.86801$, hence
$n\le1957$. These are different valid constants and coverage ranges, not an
unconditional classification.

The monitor identified an isolated prose error in the alternate derivation:
complementing an odd-block subset need not switch a given solution's 2-adic
presentation. At $(n,x)=(4,5)$, $S=3$ gives $(A,B)=(6,4)$, whereas the
complement $S=1$ gives $(2,12)$. This does **not** invalidate the all-subsets
enumeration; it invalidates only the claimed subset-switching shortcut.

Two source cautions were retained: Naciri's printed comparison
$4e^2 9^8<10^9$ is false, and a lower Chebyshev endpoint fails at its small
boundary. The retained proofs use only the applicable upper Chebyshev
estimate and do not rely on the printed numerical comparison or on a fresh
$10^9$ search.

**Operational result:** primary `smx7fgh1w/m2` was normalized at
2,224,274 ms within 2,400,000 ms. Strict non-author review, preflight,
dry-run, application and exact idempotent retry passed. Return SHA-256:
`28641aa67b37dd3879992d974a0b63d359ffe3946af4af7d8c50fb1e389d0c63`.
The assessment nevertheless remains OPEN and unadmitted.

### 2.3 R3 — corrected source-bound synthesis

R3 combined R1/R2 into a scoped common-witness synthesis and purified the
dependency labels. Its arbitrary-$a>2$ fixed-$r$ form is

$$n\le2^{a/[n(a-2)]}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}
 \le2^{a/[4(a-2)]}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}.$$

The critical corrected intermediate is

$$n^{n(1-2/a)}\le2e^n(ar+1)^{2nr}.$$

Without the $e^n$ factor, the inference fails. R3 m2 omitted that factor in
its displayed intermediate inequality. The failure was independently refuted
as an algebraic statement at $n=1000,a=8,r=1$; this was not represented as a
Diophantine counterexample. Although the host had already accepted m2 and
would not accept a second verdict, m2 was **never** lead-reviewed or applied
in SnakeMath and is retained as rejected/superseded evidence, not as a proof.

The retained R3 m1 artifact is the corrected source synthesis. It includes:

- common-witness valuations and exact all-subsets reconstruction;
- arbitrary-$a$ fixed-$r$ bounds and $a=8,r=1\implies n\le1957$;
- exact squarefree and prime-power classifications using the proved derived
  ranges and exact searches;
- explicit existential-sign and complement countercontrols;
- the still-missing uniform coverage statement.

**Operational result:** normalized at 794,086 ms within 1,080,000 ms. Five
non-author manifest checks passed; strict review was QUALIFIED; dry-run,
application and exact retry passed. Return SHA-256:
`16b0aa55ea9030553cc8a59bb242bd0423605f0debb71787572291ebf84b8b3e`.
The assessment remains OPEN and unadmitted.

### 2.4 R4 — global-mechanism search and coverage/finiteness equivalence

R4 used six primary routes, one shadow and one monitor. All six primaries were
accepted only after individual mathematical review and executable controls.
Only Route A/m1 was selected for the final bounded SnakeMath application.

#### Selected Route A: weighted support lower envelope

For ordered primes define

$$W_t=\sum_{j\le t}\frac{\log p_j}{p_j-1},\qquad
L(n)=\frac{\log n-1}{2}-\frac{\log2}{2n},\qquad
\rho(n)=\min\{t\ge1:W_t\ge L(n)\}.$$

For every $X\mid n!$ with $2X^2\ge n!$,

$$\log X\le nW_{\omega(X)},\qquad\text{hence}\qquad
\omega(X)\ge\rho(n).$$

The argument uses $v_p(n!)\le n/(p-1)$ and decrease of $\log p/(p-1)$.
The size guard is indispensable: at $n=12,X=2$, $2X^2<12!$ while
$\rho(12)=2$.

Both $x-1$ and $x+1$ of every original solution satisfy the size guard, so
both receive the lower bound for the same original solution. If one sign has
$\omega(x-\varepsilon)\le r$, then

$$\log n\le1+2W_r+\frac{\log2}{n}.$$

Certified cutoffs include
$N_1=11$, $N_2=33$, $N_3=73$, $N_{10}=1156$ and $N_{100}=272800$.
Exact rational intervals prove the pass/fail transitions; a separate
70-digit Decimal implementation reproduced them.

Mertens and Chebyshev are used only in the labelled analytic corollary:
$\min_\varepsilon\omega(x-\varepsilon)\ge c\sqrt n/\log n$ eventually.
This is **lower complexity growth**, not upper cofactor coverage.

The key quantifier theorem is:

$$\mathscr B\text{ finite}
\iff \exists k,N_0\text{ with eventual fixed-}k\text{ coverage}
\iff \exists r,N_0\text{ with eventual fixed-}r\text{ coverage}.$$

Coverage after $N_0$ lets every such solution use a fixed-parameter finite
range. Conversely, a finite solution set permits **vacuous** coverage beyond
its last solution. Consequently no bounded-complexity sign survives on a
cofinal sequence of solutions. This does not prove that the solution set is
finite.

#### Other accepted R4 results, not applied as the selected return

- **m4 / complete blocks:** for each sign separately and
  $R=\omega(x-\varepsilon)$,

  $$n<11\,3^{R-1},$$

  with sharper high/low 2-adic variants. Finite conditional classifications
  reach $\omega\le7$ through exact search to $8018$. The $n=15$ collision
  $637-125=512=2^9$ refutes a naïve global subset-dissociation premise.
- **m5 / factorial kernels and Pell indices:** if $n!=D y^2$ with $D$
  squarefree and $x+y\sqrt D=\eta^j$, Carmichael primitivity gives
  $j\le\max\{12,\lfloor n/2\rfloor+1\}$. A separate
  $\log D_n=n\log2+o(n)$ derivation yields

  $$j\le(1/\log2+o(1))\log n.$$

  This constrains the Pell index but not $n$. Its next missing statement is a
  uniform $j\ge A\log n$ with $A>1/\log2$. The shadow correctly asks that
  general Pell existence/powers be explicit in the source map.
- **m2 / prime logarithms:** exact transport to

  $$a/b=\prod_{p\le n}p^{\sigma_pe_p}$$

  yields a necessary Matveev inequality. The standard explicit Matveev
  estimate is then proved to fail the required no-solution test eventually:
  its budget grows too fast on the logarithmic scale. This is a theorem-budget
  no-go, not a proof that every transcendence method must fail.
- **m3 / Wilson-gap sieve:** an exact Wilson identity gives nonresidue and
  degenerate nonsquare certificates. Guarded Dirichlet/reciprocity arguments
  construct infinitely many nonsquare examples whose least Wilson-gap witness
  exceeds any fixed bound. Therefore no fixed gap budget can complete this
  sieve, while its finite run through $n=10000,d=200$ remains bounded evidence.
- **m6 / adversarial countermodels:** fixed-$K$ existential coverage collapses
  to the low-2-adic sign for $n\ge2k+2$. Full local odd-block and exact V2
  conditions are equivalent to $x^2-1=h n!$ with odd $h$; actual solutions are
  $h=1$. At $n=5,x=19$, $h=3$ demonstrates the relaxed $H=4$ branch. At
  $n=69$, exact full-block factors with ratio below $1.000001$ and high
  complexity on both sides still fail difference two. These models exclude
  shortcuts only and are not Brocard counterexamples.

The shadow independently constructed CRT/local-data models defeating every
fixed complexity bound on both signs, exactly because the exact product and
consecutive-size hypotheses are indispensable. Its m5 snapshot review found no
mathematical falsehood but requested the Pell-source clarification. Its
snapshot bytes and later drift remain distinguished.

## 3. Verification and engineering record

### Selected application outcomes

| Round | Operational outcome | Host/candidate result | Canonical implication |
|---|---|---|---|
| R1 | `OPERATIONAL_FAILED_WALL_BUDGET`, `NOT_INGESTED` | Partial structural candidate retained | OPEN |
| R2 | Qualified, dry-run/applied, exact idempotent retry | Conditional analytic return retained | OPEN, `ADMISSION_MISSING` |
| R3 | Qualified, dry-run/applied, exact idempotent retry | Corrected synthesis; rejected m2 not applied | OPEN, `ADMISSION_MISSING` |
| R4 | Qualified, dry-run/applied, exact idempotent retry | Selected m1 support/coverage theorem | OPEN, `ADMISSION_MISSING` |

The current R4 selected return is
`ff62c25f768f3154bb642ab961bc348392b6195d4c4324f045a918b58c5e1c2d`.
Its strict non-author review is QUALIFIED/INDEPENDENT_CHECK. The closing
chain has 23 verified events ending with an idempotent `PREFLIGHT` and a
`MONITOR` close record. The final assessment is OPEN, `grounded:false`,
`ADMISSION_MISSING`, with `owner_acceptance:NOT_REQUESTED` and native
assurance `NOT_RUN`.

Other R4 returns remain separately normalized but unapplied. Their artifact
identity and raw-report custody checks pass. They must not be silently joined
into a compound proof claim.

### Independent and computational checks

- Original archive: **650 entries, 1,985,595 bytes**; ZIP SHA-256
  `fd6773bd0e87629454217f1052a830a3c2e498c545e2e02dc5f48428b857b2a3`.
- All **649** manifested archived files matched; both historical authority
  histories validated read-only and all eight historical mathematical
  controls replayed.
- The R1 normalization lemmas compiled; this is not a Brocard formalization.
- Adapter tests: **38/38**. Harness tests: **10/10**.
- SymPy 1.14 exact controls passed after a real initial environment failure
  (`No module named 'snakemath'`) was corrected by using the existing Python
  3.12 SnakeMath environment. The first failure is not recorded as a pass.
- R4 m1 rational and Decimal replays each returned exit 0 with byte-identical
  stdout and empty stderr. The enumeration checked **111,412** arbitrary
  divisors for $4\le n\le20$, including **58,406** satisfying the size guard.
- R4 m2 checked 2,708 exact allocations and 200 binomial cases; m3's bounded
  sieve rejected every $n\le10000$ except $4,5,7$; m4 used MITM/direct subset
  and square checks through its stated ranges; m5 checked 47 factorial-kernel
  identities and bad/good reduction controls; m6 included the exact $n=69$
  certificate and a finite odd-height scan with 22 hits.
- The shadow's 58-file manifest and the monitor's 64-file manifest passed.
  All six primary mirrors and the completed shadow mirror now validate fully.

These checks cover exact predicates and bytes over their stated domains.
They are not interchangeable with a semantic proof of an infinite-domain
claim, and no external Berndt–Galway computation was replayed.

## 4. Preserved failures and operational limitations

Important incidents were retained rather than edited into successes:

- R1's genuine wall-budget failure;
- R2's isolated complement-prose correction and old harness dry-run failure;
- R3 m2's dropped-$e^n$ algebra and its historical host-acceptance caveat;
- R4's unsupported initial card gap label, rejected before agent launch;
- original failed assertions/code attempts and monitor closing-wrapper error;
- m3/m5 version drift and a no-longer-recoverable pre-correction lead-checker
  script;
- the initial SymPy interpreter/environment failure;
- the schema rejection of unsupported closing event names, followed by honest
  supported `PREFLIGHT` and `MONITOR` records rather than backdating.

The monitor also documented receipt-time status lag, `limits.max_swarms:1`
beside three roled swarms sharing one attempt, and incomplete lead mirrors at
its observation time. The mirror omissions were later repaired without changing
existing bytes. The normalized roster was retained to preserve exact
return/review hashes and is not a liveness assertion.

Acceptance by an Ultramath host, normalization, non-author review,
SnakeMath qualification, application, assessment, independent admission and
owner acceptance are different states. None of the first states implies the
last ones. Fresh-context semantic independence and production-readiness of a
multi-swarm controller are not claimed.

## 5. Current ledger and precise frontier

Current Siege entries are:

- **#1 OPEN [goal]:** the original Brocard classification.
- **#2 PROVED:** consecutive-coprime, block/valuation and all-subsets
  common-witness results.
- **#3 PROVED [case]:** fixed-parameter cofactor bounds and exact filtered
  finite classifications, with model and computation checks.
- **#6 REFUTED:** the R3 m2 intermediate general algebraic inequality, with a
  computation check. This does not refute the target equation.
- **#8 OPEN:** the previously proposed uniform-coverage/global-bound bridge.
- **#9 PROVED:** the weighted support bound, fixed-$r$ inequality and
  coverage/finiteness equivalence.
- **#10/#11 CHECK:** non-author model reading and computation replay for #9.
- Checkpoint after #11: **progress**.
- Gate: **`NOT YET: the goal #1 is open`.**

The useful next research input must now be one of:

1. a proof of finiteness of the original solution set;
2. a genuinely different global mechanism implying finiteness or the complete
   classification;
3. one of the precise route-local missing statements, such as the Pell
   $j\ge A\log n$ lower bound with $A>1/\log2$, the all-allocation
   approximation statement required by m2, or global control of nonresidue
   primes in m3's sieve.

A further fixed-$r$ cutoff, a stronger heuristic, or a vacuous coverage
predicate would not itself constitute new progress. Nor would passing more
finite controls substitute for the missing global proof.

## 6. Artifact and repository boundary

Git HEAD is `7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc`.
The canonical theorem is unchanged. Relevant research files, skills,
environment and handovers are untracked/uncommitted; nothing was committed,
pushed or released. No cohorts or background jobs remain running.

The old R1–R3 replay ZIP is a frozen handoff, whose identity is reported
above. **R4 is a new uncommitted evidence tree and is not included in that
ZIP.** Its main entry points are:

- `results/erdos398/round-04-uniform-coverage/closeout.md`;
- `results/erdos398/round-04-uniform-coverage/assessment.json`;
- `results/erdos398/research-ledger/proof.md`;
- `results/erdos398/research-ledger/ledger.md`;
- `results/erdos398/research-ledger/work/r4-m1-support.md`;
- `results/erdos398/round-04-uniform-coverage/verification/lead-review.md`.

For R1–R3 navigation, use the original `START_HERE.md`, `HANDOVER.md`,
`REPLAY.md` and `results/handover-erdos398-replay/`. Do not mistake their
historical snapshot for a new R4 archive or an unrestricted solution.

## 7. Bottom line

The project now has a robust checked partial-evidence record and a clearer
frontier. The structural and finite-parameter work is useful and survives
independent replay, while several tempting global shortcuts have been
positively excluded. The central new conceptual result is that uniform
cofactor coverage is not a separate missing technical lemma: it is equivalent
to finiteness itself. **Brocard—indeed even finiteness—remains unproved, and
that is the correct status to carry forward.**
