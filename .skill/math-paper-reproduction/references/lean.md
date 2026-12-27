# Lean

## Setup

Use the project's existing Lake Lean and Mathlib setup if it has one. Otherwise, if the
environment already provides a prebuilt Mathlib on `LEAN_PATH` (for example,
`echo 'import Mathlib' | lean --stdin` succeeds directly and `/opt/mathlib` is read-only),
do not create a Lake package requiring Mathlib or run `lake exe cache get` (and never run
Lake commands that write into a read-only Mathlib checkout): keep `Paper/*.lean` under
`D/lean/` and compile each module directly into `D/lean/.build/` with
`LEAN_PATH=".build${LEAN_PATH:+:$LEAN_PATH}" lean -R . -o .build/<path>.olean <path>.lean`.
Otherwise make `D/lean/` a Lake package `Paper` requiring Mathlib, with `globs = ["Paper.*"]`
so that every module is built; pin `lean-toolchain` and the Mathlib revision, and fetch the
Mathlib build cache (`lake exe cache get`) rather than compiling Mathlib. Do not install a
toolchain or change an existing project's pins without asking. Record the toolchain and
Mathlib revision.

## Layout

- `Paper/Defs.lean`: the paper's definitions and notation.
- `Paper/External.lean`: external assumptions only. It is the one exception to `lean-workflow`'s
  rule against custom axioms; never add an axiom to close a goal of the paper's own argument.
- One module per section of the paper. Each result is a `theorem` (or Mathlib's `lemma`) whose
  type is the formalized statement, with a docstring starting with its id and label:
  `/-- R3 (Lemma 2.1, p. 4). ... -/`. A result formalized but not proved is a
  `def R3_statement : Prop := ...` (counted as formalized, not proved), never a `sorry`.
- `Paper/Audit.lean`: imports every module; one `#print axioms` per theorem claimed in the
  report (results, counterexamples, corrections, reproduction evidence). `Paper.lean`, the
  library root, imports `Paper.Audit`.

## External assumptions

- One `axiom external_<key>` per `E` id, `Prop`-valued, keeping the source's own type and instance
  binders (a theorem about all groups stays one). Docstring: the `E` id; the reference (authors,
  title, venue, year, result number); where the paper uses it; and its check: `checked against
  source` (with the passage), `matches Mathlib <name>` or `paper's statement only` (source not
  obtained).
- State it as the source states it, with all its hypotheses. If the paper uses more than the
  source gives, state what the source gives and record a citation issue. Never declare a
  refuted or inapplicable result, never state something the paper itself proves, and never
  strengthen a statement to make a proof go through. Check each axiom with the statement
  checklist under Proofs, including boundary inputs (0, empty, natural-number subtraction): a
  false axiom makes every proof that uses it vacuous.
- A cited result that no proof uses (motivation, background) stays in `claims.md`; it gets no
  axiom.
- A step the paper takes from a citation applies that axiom, so that the audit shows the use;
  compare the audited dependencies with `claims.md` and explain any proof that bypasses a cited
  result. At each use, the proof must establish the cited hypotheses; note in the docstring of
  the using theorem how they hold. A result is credited only if each assumption it uses is
  neither refuted, misquoted nor inapplicable there, and carries that assumption's check into
  its report row.
- If Mathlib has the result, keep the axiom, so that `#print axioms` still shows the citation,
  and check the match with `example : <the axiom's statement> := <Mathlib name>`.
- Test it on small cases by computation where it is computable, and record the test.
- Use an explicit hypothesis instead of an axiom only when the person asks for it. `#print axioms`
  does not show hypotheses: list them under "proved from" yourself, with their checks.

## Proofs

- Formalize definitions and statements first and compare both with the paper: defining formulas
  and default values in `Defs.lean`, binders, quantifier order, domains, natural-number
  subtraction and division, premises hidden in structures.
- Exact credit needs a theorem whose hypotheses are only the paper's own (standing assumptions
  included) and any `E` hypotheses the person asked for: a lemma that takes a step's inputs as
  hypotheses proves the step, not the result.
- Prove each result along the paper's proof, naming helper lemmas after its steps. If a step
  fails, record the issue and repair it; say whether the repaired proof still follows the paper
  or is an alternative proof.
- A statement is refuted by a proof of its negation with all its hypotheses in force, usually a
  counterexample (`R7_counterexample`); a corrected statement (`R7_corrected`) can follow, and
  the paper's statement stays refuted. A witness for an implication the proof asserts must
  satisfy that implication's premises; if it does, the proof has an error, not the result.
- Not allowed in the final state: `sorry`, `admit`, axioms outside `External.lean`,
  `native_decide`, `decide +native`.

## Audit

After the last edit, rebuild cleanly and run the audit:
- In a Lake package, from the package root, run `lake build Paper` (name the target: a bare
  `lake build` can find nothing to build and leave stale `.olean` files), then
  `lake env lean Paper/Audit.lean > audit.txt 2>&1`; record both exit codes, which must be 0.
- In an existing Lake project, build the audit module itself
  (`lake build +Lib.Reproduction.Audit`) and run `lake env lean` on its file.
- With a prebuilt `LEAN_PATH` (no Lake package), from `D/lean/`, remove `.build`
  (`rm -rf .build`) so no stale `.olean` survives, compile every paper-owned module in
  dependency order with
  `LEAN_PATH=".build${LEAN_PATH:+:$LEAN_PATH}" lean -R . -o .build/<path>.olean <path>.lean`
  (creating parent directories under `.build/`), then run
  `LEAN_PATH=".build${LEAN_PATH:+:$LEAN_PATH}" lean -R . Paper/Audit.lean > audit.txt 2>&1`;
  record all commands and exit codes, every one of which must be 0.

A `sorry` warning in the build, an `axiom` outside `External.lean`,
or `native_decide`, `+native` or `admit` in any paper-owned Lean file (`grep -rn`, `Paper.lean`
included) fails the audit. For each claimed theorem read its whole record in `audit.txt` (the
bracketed list can span lines) and compare exact names; a missing record or an unknown constant
is not a pass. A result is **proved** if its axioms are within `propext`, `Classical.choice`,
`Quot.sound`; **proved from** the listed `external_*` (and any `E` hypotheses) if those are the
only others; otherwise **not proved** (`sorryAx`, any other axiom, `*._native.*`,
`Lean.ofReduceBool` or `Lean.trustCompiler` on older Lean, a build error). A timeout means not
checked, not false.
