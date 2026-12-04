# Erdős 398 — current checked result after Round 4

**Status: NOT YET — the full Brocard problem remains open.**

Siege gate: **`NOT YET: the goal #1 is open`.** The exact target is
$\{n\mid\exists m,\ n!+1=m^2\}=\{4,5,7\}$. The canonical declaration
`FormalConjectures/ErdosProblems/398.lean` is unchanged and contains `sorry`.
No unconditional proof, new counterexample, global-finiteness theorem,
admission, owner acceptance or release is claimed.

## Main new result: weighted support and the coverage/finiteness equivalence

For ordered primes and integer $t\ge0$, define

$$W_t=\sum_{j\le t}\frac{\log p_j}{p_j-1},\qquad
L(n)=\frac{\log n-1}{2}-\frac{\log2}{2n},\qquad
\rho(n)=\min\{t\ge1:W_t\ge L(n)\}.$$

For every $n\ge4$ and every $X\mid n!$ with $2X^2\ge n!$,
Legendre's estimate $v_p(n!)\le n/(p-1)$ and decrease of $\log p/(p-1)$
prove $\log X\le nW_{\omega(X)}$. Consequently $\omega(X)\ge\rho(n)$.
No coprimality or unitary-divisor restriction is required on this general
factorial-divisor population. The size guard is essential: at $n=12,X=2$,
$2X^2<12!$ while $\rho(12)=2$.

Both $d=x-1$ and $d=x+1$ of every original positive solution with $n\ge4$
satisfy $d\mid n!$ and $2d^2\ge n!$. The same original solution therefore has
$\omega(x-1)\ge\rho(n)$ and $\omega(x+1)\ge\rho(n)$. If one sign has
$\omega(x-\varepsilon)\le r$, monotonicity gives the exact fixed-$r$ cutoff

$$\log n\le1+2W_r+\frac{\log2}{n}.$$

The left side increases and the right decreases, so integer $N_r$ is
determined exactly by its adjacent pass/fail transition. Exact interval and
separate Decimal computations certify the tabled values, including
$N_1=11,N_2=33,N_{10}=1156,N_{100}=272800$.

Mertens' first theorem and elementary Chebyshev bounds are used only for the
separate asymptotic corollary: there are absolute $c,n_0$ such that
$\min_{\varepsilon=\pm1}\omega(x-\varepsilon)\ge c\sqrt n/\log n$ for every
original solution with $n\ge n_0$. This is lower complexity growth, not an
upper cofactor cover and not a bound on $n$.

Let $\mathscr B$ be the positive solution set. Eventual fixed-$k$ or fixed-$r$
coverage is **equivalent to finiteness of $\mathscr B$**. Coverage after $N_0$
plus the corrected R3 fixed-$k$ bound, or the new fixed-$r$ bound, confines
all solutions to a finite range. Conversely, a finite solution set permits
vacuous coverage by placing $N_0$ beyond its last solution. Thus no
bounded-complexity sign exists on a cofinal sequence of solutions, while a
finite or vacuously bounded-tail predicate remains logically possible.
See [work/r4-m1-support.md](work/r4-m1-support.md) and ledger entry #9.

## Other checked Round-4 results, kept separate

Five further primary candidates were accepted only after artifact review and
executable controls; they were not joined into the selected SnakeMath return:

- weighted-support-free each-sign bound $n<11\,3^{\omega(x-\varepsilon)-1}$,
  with finite conditional classifications through $\omega\le7$ and explicit
  complete-block no-go models (m4, `candidates/m4/`);
- factorial squarefree-kernel/Pell-index invariants, including
  $j\le n/2+1$ beyond the small-index exception and
  $j\le(1/\log2+o(1))\log n$, but no bound on $n$ (m5, `candidates/m5/`);
  general Pell existence/powers should be explicit in its source map, as the
  shadow noted;
- exact prime-log/Matveev necessary inequalities and an asymptotic proof that
  this estimate's no-solution budget necessarily overshoots (m2,
  `candidates/m2/`);
- the Wilson-gap criterion and a guarded Dirichlet/reciprocity construction
  disproving every fixed-gap complete-sieve assertion (m3, `candidates/m3/`);
  finite computations do not make a global sieve;
- fixed-$K$ low-2-adic sign collapse, odd-height normal forms, relaxed
  near-balanced factor-pair countermodels and exact growing-parameter budgets
  (m6, `candidates/m6/`). These do not produce actual-solution counterexamples.

These artifact directories are under
`../round-04-uniform-coverage/` relative to this ledger. The shadow report adds
independent CRT countercontrols and semantic review of an m5 snapshot; the
monitor report checks chronology, custody and operational discrepancies. They
are observational evidence, not admission or release.

## Selected evidence review and SnakeMath outcome

The selected return is m1, SHA-256
`ff62c25f768f3154bb642ab961bc348392b6195d4c4324f045a918b58c5e1c2d`.
Its strict non-author review is `QUALIFIED`/`INDEPENDENT_CHECK`, bound to four
checks: original hashes, exact rational-interval replay, independent Decimal
replay and semantic comparison. The lead did not author m1.

The exact control replay checked all **111,412** arbitrary divisors for
$4\le n\le20$, of which **58,406** satisfy the size guard, and reproduced all
certified thresholds and cutoffs. The independent 70-digit Decimal replay
reproduced the same transitions. Both exited 0 with byte-identical stdout and
empty stderr. This is finite evidence supporting the written proof, not a
replacement for it. See [entry's reading](checks/r4-m1-read.md) and
[recomputation](checks/r4-m1-compute.md).

SnakeMath fresh preflight, dry-run, application and exact idempotent replay
all verified. The generated assessment nevertheless remains **OPEN**,
`grounded: false`, `ADMISSION_MISSING`, with `owner_acceptance: NOT_REQUESTED`.
This matches the distinction between bounded research qualification and
actual admission. Native assurance remains `NOT_RUN`; the selected proof is
human-readable mathematics, not a new Lean development.

## First remaining obligation

The residual is now explicit: **prove finiteness of the original Brocard
solution set**, or provide a different global mechanism that implies it.
Entry #8's eventual fixed-$k$/fixed-$r$ cofactor-coverage route cannot bypass
that question. More solution-dependent cutoffs, finite searches, relaxed
countermodels or Pell-index parametrizations do not close it.

The earlier checked R3 common-witness/conditional results remain available in
[work/r3-source-synthesis.md](work/r3-source-synthesis.md). Checkpoint after
entry #9: **progress**. Gate after entry #11 and its two checks:
**`NOT YET: the goal #1 is open`**.
