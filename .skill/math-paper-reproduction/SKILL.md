---
name: math-paper-reproduction
description: "Reproduce a paper: map its results, find gaps and errors, check its own proofs in Lean, and report."
metadata:
  display_name: "Reproduce a Paper"
  category: "Math research"
  logo: "logos/paper-reproduction.png"
  author: "Open Math Model"
  long_description: |-
    Work through one paper, in mathematics or another field: list every result it claims, find
    skipped steps, errors and unstated assumptions, recompute what can be recomputed, and check
    the paper's own proofs in Lean 4 with Mathlib. Results the paper cites from other work and
    uses in its proofs are not proved again: they become named external assumptions, checked
    against their source where possible and listed separately.

    The report gives, for each result, how faithfully the Lean statement matches the paper,
    whether its proof compiles and on which external assumptions it depends, and the problems
    found. Uses the tools the agent already has; it does not install Lean or guarantee correctness.
---

# Paper reproduction

Use when the person gives a paper (arXiv id, DOI, PDF or TeX file) and wants it reproduced or
checked: its results mapped, its problems found, its proofs checked in Lean, and a report.

`D` is `reproductions/<slug>/` in the project root (lowercase, hyphens). Each stage document is
part of this skill, not a separate skill: read it when its stage comes.

1. **Inventory** with [references/read.md](references/read.md) §1–2: the exact version in
   `D/source/`; every result the paper owns gets an id (`R1`, ...) in `D/claims.md`, every result
   it cites or names an id (`E1`, ...).
2. **Audit** with [references/read.md](references/read.md) §3: reconstruct each proof; record each problem in `D/issues.md` (`I1`,
   ...) with location, kind, severity and evidence.
3. **Reproduce** with [references/reproduce.md](references/reproduce.md): recompute examples,
   numbers and analyses in `D/repro/`.
4. **Lean** with [references/lean.md](references/lean.md): formalize the statements, prove each
   result along the paper's proof, keep cited results in `External.lean`, audit every result.
5. **Report** with [references/report.md](references/report.md): write `D/REPORT.md` and give the
   person its status line and path.

## Scope

- Only this paper. A result it cites, or invokes by name ("by the Euclid–Euler theorem"), is
  external: state it, check it against its source when you can obtain it, and do not prove it,
  even when that looks easy or Mathlib has it. A step taken without proof, citation or name is
  part of the paper's argument: prove it, or record a gap.
- A premise of the paper's own statement (an assumed conjecture, a hypothesis) goes into the Lean
  statement, not into `External.lean`.
- Work the dependency chain of the main results first. Coverage is results formalized over
  results inventoried; every result not done is listed with its reason.

## Honesty rules

- A result is proved only if a `theorem` stating it, with no hypotheses beyond the paper's (and
  any `E` hypotheses the person asked for), builds in the audit run and its `#print axioms`
  record shows nothing beyond `propext`, `Classical.choice`, `Quot.sound` and declared
  `external_*` axioms. No `sorry`, no other axioms, no `native_decide`.
- A result that uses an external assumption is proved conditionally on it, by name, with that
  assumption's check (an assumption checked only against the paper's statement says so). If it
  is refuted, misquoted or inapplicable where it is used, the result is not proved.
- A Lean statement that differs from the paper's (corrected, weaker, stronger) is reported as
  modified with its issue id; the paper's statement stays refuted or open.
- An issue is confirmed only with evidence (a counterexample, a contradiction, or the exact
  missing implication); otherwise it is suspected, with what would settle it.
- Your own reading is not an independent review. Name anyone, person or model, who checked the
  issues or the external assumptions, and what they checked.

## Tools

A shell with Python 3, web fetch for the paper and its references, and Lean 4 with Mathlib for
stage 4. Follow `lean-workflow` for proof work and `lean-statement-audit` for statement checks
when they are installed. Without the paper's text, stop and ask for it. Without Lean, do the
other stages and report stage 4 as not run. Ask before installing anything or running the
authors' code. A stage that could not run is named in the report, never reported as done.
