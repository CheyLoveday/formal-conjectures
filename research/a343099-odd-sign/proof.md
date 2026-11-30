# A343099 `OddIntervalSign`: checked checkpoint

## Status

**NOT YET: the goal #1 is open.** No unconditional proof of
`A343099.PintzCutoff.OddIntervalSign` was found, and this work does not establish
the public A343099 classification. The closed swarm has accepted scoped research
artifacts, not a solution to the main theorem.

The source fidelity target was checked against the native definition in
`erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/PintzInputs.lean`:
all `LargeBad d`, all real `s` in `[19/20,1)`, a nonnegative real limit of the
specified odd-support ordered sums. That exact statement was not weakened.

## Checked project modules

### `verification/analytic/OddSignInterface.lean`

For each `LargeBad d`, zero freedom of `Lreal d` on the **open** interval
`(19/20,1)` implies the native sign primitive. Positivity at one anchors the sign,
and continuity supplies the left endpoint. No endpoint nonvanishing theorem is
introduced.

Native nonnegativity also implies `deriv (Lreal d) β = 0` at every real zero in
the open interval. Hence:

- `OddIntervalSign ∧ ZerosSimple(19/20) ↔ IntervalZeroFree(19/20)`;
- adding endpoint nonvanishing gives precisely `NoRealZeroAbove(19/20)` and the
  corresponding continued `LFunction` strip;
- `Lreal` positive above one discharges the `β ≥ 1` branch.

The additional multiplicity and endpoint statements remain premises, not proved
inputs. Generic analytic examples show why continuity alone does not supply them.
The near-zero sign equivalence is explicitly conditional on `SignSymmetry`.

Coordinator replay: exit 0, 12.60 s; all 22 axiom reports contain only `propext`,
`Classical.choice`, and `Quot.sound`. Evidence: `checks/6-lean.log`; source-scope
review: `checks/6-read.md`.

### `verification/analytic/OddIntervalPartialSums.lean`

The native primitive is equivalent to the purely finite-sum statement

```
∀ d, LargeBad d → ∀ s : ℝ, 19/20 ≤ s → s < 1 → ∀ N : ℕ, 1 ≤ N →
  -(d * N^(-s)) ≤ ∑ n ∈ Icc 1 N, (chi d n : ℝ) * (n : ℝ)^(-s).
```

Forward this uses the existing one-sided consequence of
`JacobiAbel.ordered_error`; backward the explicit error tends to zero and the
ordered sum tends to `Lreal d s`. The odd-support limit is uniquely identified as
`(1 + 2^(-s)) * Lreal d s`. This is an exact reformulation, not an independent
solution of the uniform inequality.

The larger-class and `¬LargeBad` implications are one-way only. They do not prove
that nonrepresentability is irrelevant, that classification is the only possible
route, or that `LargeBad` is empty.

Coordinator replay: exit 0, 12.09 s; all 15 printed axiom reports contain only
the same three foundational axioms. Evidence: `checks/10-lean.log`; source-scope
review: `checks/10-read.md`.

## Other reviewed directions

The swarm `smx2ew3i8`, using `deepseek/deepseek-v4.1-flash`, reviewed adversarial
interface scope, exact donor premises, classical zero-free coverage, the
functional-equation zero reflection, bounded theta-kernel evaluations, the
open-interval/multiplicity interface, and this finite-sum audit. All six reports
were accepted only with explicit scopes. In particular, the canonical theta kernel
is negative at certified example points, so no everywhere-nonnegativity kernel
argument may be claimed; these examples are not counterexamples to uniform
nonnegativity of the completed integral or to the source statement.

## Remaining gap and skipped evidence

The exact remaining target is uniform nonnegativity of the candidate native value
on `[19/20,1)`. A fixed-width real-zero exclusion is sufficient but stronger. No
such uniform input, nor emptiness of `LargeBad`, is proved here. The unadmitted
donor premise must not be replaced by a new axiom, a statement about a different
character, or a finite numerical check.

Numerical/theta scripts, finite exception searches, sampled witnesses, and donor
or recent-literature notes are not proof dependencies. Their broad extrapolations
and some members' stronger no-bypass prose are not accepted as theorems. The full
repository has not been rebuilt in this final review; the two new project modules
were replayed directly against the existing native dependency artifacts. The
ledger's source and checks are in `problem.md`, `notes.md`, `ledger.md`, and
`checks/`.
