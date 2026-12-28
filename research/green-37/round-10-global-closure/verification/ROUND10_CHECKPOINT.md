# Round-10 checkpoint verification

## Mathematical checks already performed by the lead

- **m5/d8:** independently reconstructed Eriksson's conditional-copy theorem and
  its genuine-chain substitution; checked pinned C3c Theorems 3.1/3.2, Tao
  Theorem 3.1, normalized substitution and Davis lifting guards. Fresh
  `controls.py` and `recovery_reclosed.py` runs were byte-identical with empty
  stderr, covering four finite page relations and all 209,843 recovery rows.
- **m6/d9:** independently reconstructed every output-fiber recovery and the
  walk-measurable extension of $I(A;D\mid O)=I(X;D\mid O)=w_r$. Fresh replay of
  all 46,656 genuine walks was byte-identical with empty stderr. Two earlier
  development failures remain preserved.
- **m1/d1:** independently checked the Markov threshold, Rényi/max-atom and
  legal-transversal estimates, fixed-deficit asymptotics and same-$J$ scaling.
  Both intended-working-directory replays were byte-identical with empty
  stderr, covering all 33,696/41,472 outputs and 256 abstract subset entropies.
  A candidate-relative replay path failure is retained separately from these
  successful checks.

The three acceptances are scoped mathematical results, not uniform closure or
full-premise counterexamples. No repository-wide test suite, asymptotic graph
computation or Lean build was run. The canonical theorem was checked at source
level only.

## Checkpoint checks

The following are rerun for this committed checkpoint and their outputs are
retained beside this note:

- every candidate manifest byte/hash and JSON record;
- m1's original submitted-artifact hash manifest;
- all copied monitor JSONL records and per-file hashes;
- SnakeMath/Ultramath five-event gate-chain verification;
- selected Markdown local links and anchors;
- canonical Green-37 SHA-256 and source-level `sorry` status.

The monitor snapshot is partial and unaccepted. Active shadow artifacts are
not included as verified results. No SnakeMath journal write, normalization,
dry-run, application, admission, release or owner acceptance occurred.
