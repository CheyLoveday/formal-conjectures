# Status

**NOT YET: `ledger gate research/bad-form-root` reports that goal #1 is open.**
The universally quantified bad-case identity is not proved. The completed
Ultramath run accepted scoped auxiliary results, not a solution of that goal.

# Goal and strongest new results

The goal is, with the repository's definitions and no additional hypothesis,

    Bad n → 3 < n → hPrim n = nCount n.

Two results from the final run are established and integrated:

1. `A343099.ExceptionCounts.hPrim_eq_nCount_of_mem_exceptions` proves the
   identity at every explicit exception value. Reduced-form bounds shrink the
   finite computation to 406 candidate pairs; the repeated-solution count uses
   a 17-by-25 box. This is a checked finite case, not the universal result.
   Review: `work/finite-counts.md`.
2. `A343099Red.root_form_reduces` and
   `A343099Red.exists_coprime_solution`, in `A343099/RootLift.lean`, prove a
   general pointwise lifting theorem: for `n ≡ 3 (mod 8)`, every integer root
   equation `r^2+2 = n*m` yields positive coprime `a,b` with `2a^2+b^2=n`.
   The proof reduces a discriminant-`-8` form to `(1,0,2)` and checks matrix
   coprimality and coordinate nonvanishing. Review: `work/root-lift.md`.

The earlier established sandwich remains

    nCount n ≤ 2^(ω(n)-1) ≤ hPrim n,

for `n ≡ 3 (mod 8)`, `n > 1`. The bad-case identity is therefore equivalent to
attainment of both bounds, and also to the bad-only one-sided Gauss inequality.
Those are reductions, not proofs of the outstanding bound.

# Exact gap

No available argument proves the general upper bound on reduced primitive
forms, `hPrim n ≤ 2^(ω(n)-1)`, from `Bad n`; equivalently, the form-to-
three-square/Gauss step remains unformalized. Root lifting does not remove this
obstruction. Its concrete cardinality transfer and any route supplying modular
roots from badness are also not completed.

Assuming `Bad n → n ∈ exceptions` and then applying the finite computation is
circular for the specified goal. The kernel-proved range theorem below 628 is
only another finite case. Halter–Koch's Corollary 1(c) explicitly leaves an
uncertain exceptional `? ≥ 5·10^10`; it is not an unconditional finite
classification (`work/halter-koch.md`).

# Verification boundary

`make check` passed after the final integration in 4.61 s. The new finite and
root-lifting declarations use only `propext`, `Classical.choice`, and
`Quot.sound`; no `sorry`, custom axiom, or `native_decide` was introduced.
The full logs are `.scratch/exception-counts-make-check.log` and
`.scratch/root-lift-make-check.log`.

The originating independent files were recompiled, and their exact statements
and premises were read before verdicts. The finite case has ledger checks of
kind `model` and `lean`; root lifting has the same checks. No proof of the full
identity exists to put through a final-result review. OMA admission was not
run, and the original registered OMA source file itself was not available for
a fresh correspondence audit; this report concerns the exact goal recorded in
`problem.md` against the local definitions.

The swarm has ended. Its accepted reports are the genus decomposition and
pointwise root lifting; the bounded-range direction was rejected as a solution
of the unbounded goal. No further run is claimed to have closed the problem.

# Follow-up: exact root cardinality completed

After the original status report, `A343099/RootCardinality.lean` proved root
attachment through the reduction and the exact root-pair/root-set cardinalities
of `nCount`. It also gives an explicit Legendre-to-prime-support reduction.
Independent review and `make check` passed (6.02 s); see
`work/root-cardinality.md`. These results close the previously recorded root-
cardinality gap only. The universal `hPrim` upper bound and the original
bad-case identity remain open.
