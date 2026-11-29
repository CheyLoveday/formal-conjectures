# External supplier evidence versus local qualification

## Confirmed by external records, not by fresh Lean replay

- PR `lefttosolve2/open-math-agents#84653`: merged at `2026-11-29T16:39:58Z`,
  merge SHA `3c0572826088cfcf51f014fc5447dc205f229367`, added
  `proofs/oeis-a343099.R1.H1.lean`.
- PR `lefttosolve2/open-math-agents#84668`: merged at `2026-11-29T16:40:22Z`,
  merge SHA `61e7810eb74e531cb1e3de722da85b93f8d91b59`, added
  `proofs/oeis-a343099.R1.H2.lean`.

This confirms the upstream merges but is not a claim that these files compile
here or that their target has independently been reproduced. The PR
file-inventory endpoints, not their content, have been inspected.

## Source identified; awaiting authenticated replay

- Shallit's `primitive_norm_equation_of_bad_split` in
  `lefttosolve2/open-math-agents/proofs/oeis-a004432.lean` at the revision
  supplied by the review. Its $c\in\{1,2,4\}$ specialization strategy is
  recorded in `closure-routes.md`. **Formal equation inspection and replay still
  need to occur.**
- Archived `LValueContinuation.lean` and `ConcreteAbel.lean` in the previously
  reviewed `odskills` intake snapshot. They remain **source identified,
  qualification pending**, not discharged premises.

An earlier review retrieved the latter sources through its authenticated
GitHub connection. In this coordinator session the raw URLs issue 404, the
GitHub API subsequently returns 429, and there is no local copy of the named
archived declarations in the current repository. No claim that those source
files do not exist or that this mathematical work is unrecoverable is made.
No retries/workarounds through another transport were used.

## What is now genuinely proved locally

The reconstructed native root/Jacobi identity and
`A343099.PintzCutoff.RootLower` have been checked, including their consumer
bridge. These no longer need to be listed as unfinished suppliers. Other
completed components support the four routes but do not replace the full Gauss
correspondence or the sign/effective estimate.
