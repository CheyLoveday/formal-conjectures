# Kernel-checked finite case

`A343099/ExceptionCounts.lean` contains the finite part of the form/root
identity, separated from all classification assumptions.

For a reduced triple `(a,b,c)` of discriminant `-n`, the lemmas
`three_mul_sq_le` and `three_mul_le_last` prove `3*a^2 ≤ n` and `3*c ≤ n`.
`mem_reduced_iff` consequently removes the original large coefficient box.
For `n ≤ 627`, `hPrim_eq_pair_card` leaves only 406 `(a,b)` candidates, and
`nCount_eq_sol_card` leaves `17*25` candidates.

The public finite theorem is

    A343099.ExceptionCounts.hPrim_eq_nCount_of_mem_exceptions :
      n ∈ A343099.exceptions → A343099.hPrim n = A343099.nCount n

The 12 values above 3, in list order, are `1,1,1,1,2,1,2,2,1,2,2,4` on both
sides (`hPrim_values` and `nCount_values`). Every computation uses ordinary
kernel `decide`; there is no `native_decide`, `sorry`, or custom axiom.

Independent review recompiled the originating member file and then this
integrated module. `make check` completed with exit code 0 on 2026-11-29 in
7.68 s. The axiom reports for the finite theorem and both value theorems are
exactly `propext`, `Classical.choice`, and `Quot.sound`. Build output:
`.scratch/exception-counts-make-check.log`.

This is explicitly a finite case, not the general goal. The implication
`Bad n → n ∈ exceptions` is still open. A theorem that assumes this
implication, or the existing structural/analytic obstructions yielding it,
does not discharge the requested identity.
