# Development and failure log

Member `m13`, swarm `smy8hzmhr`, direction `d3`. All writes are confined to
`.ultramath/smy8hzmhr/m13/`. No dependency was installed and no canonical,
Round-10/11, other-member, journal, admission, or release file was changed.

## Source freeze

Read in full before implementation:

- `research/green-37/round-12-legal-fibres/brief.md`;
- Round-11 `README.md`, `FRONTIER.md`, `THEOREMS.md`, `NEXT_ROUND.md`;
- Round-11 `issues/01-lead-review-corrections/README.md`;
- the exact legal-posterior artifacts needed to reconstruct the sampler;
- `reproductions/davis-arithmetic-kakeya-strict/source/strict.md` for the
  original extremal-sequence and moving-height quantifiers.

The Round-12 campaign statement SHA-256 is
`c2a2e81ee6ad26de5c3a14a4a88d737f15f55b45c437f1835b4838239dd600cd`.
Actual hashes of all named source files are recorded in `source_hashes.json`.

## Material development failures and repairs

1. **Ambiguous shift draft (removed before the first successful run).** The
   first draft contained an unnecessary general-vector shift expression. It
   was removed. The final code checks the scalar identity
   `d(A_tau)=d(A)-tau/(r-s)` only in dimension one and never asserts that a
   shifted ambient line belongs to `G`.

2. **Twenty-eight-line cell-count misstatement (corrected by replay).** An
   intermediate 28-line construction had posterior
   `(3/4,1/12,1/12,1/12)` and collision `7/12`. A progress note incorrectly
   said its four walks occupied four full-`J` cells. Direct replay showed that
   the three light walks all have `J=(3,0)`, so there were two cells, not four.
   That construction is not used in the final artifacts. The refined 25-line
   construction was then derived and independently replayed with four distinct
   cells `[(0,0),(2,0),(3,0),(1,2)]`.

3. **Incorrect auxiliary intercept-count assertion.** The first 25-line test
   stopped at an auxiliary assertion expecting 21 distinct intercepts. The
   actual construction has seven distinct `P_0` values. The failed expectation
   was corrected to seven; the graph and all mathematical mass calculations
   were left unchanged. The next complete replay exited zero.

4. **Incorrect auxiliary max-product expectation in the independent replay.**
   The first `independent_check.py` run exited 1 because the test expected the
   hostile maximum-degree-product formula to equal `74/75` on the 25-line
   graph. Literal direct enumeration gave `19/20`. Only that wrong test
   expectation was repaired. Direct `T=74/75`, `TJ=1`, and
   `EC=2347/2400` agreed throughout. The final independent replay exited zero.

5. **Interval self-test strengthened.** A draft endpoint assertion was
   tautological. It was replaced by the actual nesting assertion
   `lo16 <= lo64 <= hi64 <= hi16` plus width decrease. The final suite passed.

6. **Progress-note arithmetic typo.** The exact rational multi-height domain
   is 22,155 unordered walk pairs times four slopes = **88,620** comparisons,
   not 88,860 as stated in one progress note. `controls.json` and
   `verify_artifacts.py` use the exact product and recompute it.

## Search provenance versus evidence

The nine-line mixed-degree witness was found in a seeded development search
(`random.Random(13012)`, witness at trial 56). Candidate edges used
`U in {-2,-1,0,1,2,3}`, `V in {-3,-1,0,2,4,7,11}`, line `(a,d)=(U,V-U)`, and
rejection of repeated directions. That bounded search is not coverage evidence
and is not rerun by the final entrypoint. The final witness is hard-coded and
all 32 of its genuine walks are exhaustively checked. The 25-line witness was
then constructed analytically, not found by trend extrapolation.

## Round-12 board-control replay

After the first deterministic replay, board `d12/f2` (`m15`) posted a
matched-pencil countercontrol to eventual pencil-singularity inference. I read
`KERNEL_COUNTERCONTROL.md` and its checker, re-derived the construction in
`kernel_replay.py`, and used the m13 oracle plus SymPy exact rank without
importing or executing the `m15` checker. Five cases (2,560 walks) passed with
zero nullity and exact prime-log entropy formulas. The symbolic `j`-family and
its failed `P_2`/reverse/`Sat(h)` premises are recorded separately in
`REPORT.md`; no `m15` file was changed.

## Diagonal-identity control

For the control parameters `c=r-u`, the legal-fibre formula simplifies at
`O=(z,z)` to the diagonal of the outer `P_r` pencil. I added this as an
explicit predicate rather than relying on the algebraic observation alone.
Every applicable output in the six-, nine-, 25-line, scaled, and vector
controls passed, as did a separate literal implementation. The independent
nine-line replay also certifies an off-diagonal nonuniform cell and an outer
pair with missing middle support; a tampered middle-support certificate is
rejected. The kernel family
has `c!=r-u` and is retained as a negative control. `REPORT.md` Section 6
states the exact scope: no asymptotic diagonal mass or off-diagonal bound is
claimed.

## Final replay

`run_all.sh` is the authoritative final command. Its stdout/stderr files,
`verification.json`, and `SHA256SUMS` record the final statuses. Earlier failed
development commands are not represented as successful final checks.
