# Root-density substrate, not the root-count equality

These are two independently checked partial developments. The archived text is
unavailable (HTTP 404), so both are reconstructions, not recoveries.

* `local/RootDensityCore.lean` isolates the native definitions and local
  arithmetic. `LocalRoots*` proves the odd-modulus square-root bijection,
  prime/prime-power counts, Hensel lift, CRT, and multiplicative `rhoF`.
* `reindex/` proves the square-divisor reindexing, another CRT proof, Jacobi
  positivity/square bounds, and multiplicativity of the square-divisor
  transform. `Final.lean` prints the closed components' axiom sets.

Neither directory proves `roots_card_eq_partialCoeff` or `RootLower`. The
prime-power/Jacobi comparison and the final pointwise/global assembly remain
open. The local modules repeat native definitions intentionally; do not import
`RootDensityCore` together with the full native `RootDensity`, nor import their
new local theorems together with overlapping copies.

Successful isolated compilation used the corresponding source files under
`.ultramath/smx1yknqk/m1` and `/m3/chi`; these tracked copies are byte-identical.
Each subsystem has its own `LEAN_PATH`, rooted at its copied directory plus the
native candidate directory, to avoid mixing same-named declarations.
