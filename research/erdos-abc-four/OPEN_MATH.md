# Classical abc and the four Erdős deductions

Use this package to complete Lean development on the Open Math OS Linux machine. The target is classical abc in both forms and the 13 selected statements for Erdős 393, 373, the factorial variant of 977, and all three parts of 935 with its Pell witness. The exact types and allowed axioms are bound in the focused selection. [Selection](specification/selection.json) · [Type witnesses](candidate/check/Boundaries.lean) · [Statement crosswalk](specification/CROSSWALK.md)

## Intake and run

1. Extract the ZIP into a fresh Open Math project directory. From its `erdos-abc-four` directory run the following before editing.

   ```sh
   python3 -B scripts/check.py
   python3 -B scripts/prepare.py ../four-work
   ```

2. Use Lean **4.35.0** at `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. Prepare the dependencies in both staged roots from their existing Lake manifests. Mathlib is pinned to `56a005855ea17e0b0958f73ec801ae140b0a1679` with eight inherited pins. If the project lacks this cache and has the necessary network access, run `lake exe cache get` from each staged root in Open Math and confirm the existing lock bytes agree. The role runner verifies the dependency Git commits under each project's `.lake/packages`. Keep each role's owned `.lake/build` independent. [Dependency lock](candidate/lake-manifest.json) · [Lean 4.35 release](https://lean-lang.org/doc/reference/latest/releases/v4.35.0/)

3. Run the role checks from the package directory.

   ```sh
   python3 -B scripts/open_math_check.py ../four-work ../four-evidence
   ```

   The runner builds `Four` once per role, prints the selected declarations and their axioms, and uses the pinned odProof RC1 helper to bind every actual axiom list and elaborated type to its witness. The candidate also tests a proved but weaker constant inequality and a changed radical. A successful run emits `open-math-result.json` plus per-stage logs. Any initial failure is evidence to retain. [RC1 readback source](https://github.com/CheyLoveday/odproof-public/blob/v0.1.0rc1/src/formal_code/lean/FocusedAxioms.lean)

## Diagnose, repair and rerun

- Start from `OAI.NumberTheory.ABC.Main` for an abc build failure. Its import closure supplies `finite_obstruction`, `Rational.reduction`, the constant form, then the finite-exception form. The candidate retains 507 OpenAI modules, including eight audited compatibility edits. Use the existing declarations and preserve the original theorem types. The separately built reference shares proof bodies with the candidate. [Source record](verification/formal-abc/README.md)
- For a downstream failure use the declaration-to-module crosswalk. Keep the witness text fixed while repairing the proof. If a proof or package repair affects shared sources, carry the verified change into both staged roles and retain the exact deltas. A necessary revision of a protected definition, reference signature or witness needs its own review before it becomes the specification.
- Before return, probe Lean's exporter on the exact targets using the pinned release's `lake env leanexport Four -- <15 fully qualified target names>`. Record command, exit, output bytes and SHA-256 on Open Math. Also test a removed positivity hypothesis in a disposable witness and a missing dependency in a disposable stage. Record the first genuine failure for any incompatible probe. Preserve a printer or export failure separately from an elaboration or axiom failure. The #943 incident involved generated names and binder comparison. If relevant, use its pinned odProof fixture changes to reproduce both the positive and adverse cases. [Checker fixture revision](https://github.com/CheyLoveday/odproof/tree/e8b357706c4c9a5a10b7e146bca4964c36f46857/tests/lean)
- Reproduce the final checks in fresh candidate and reference trees made from the return sources. Restore only the locked dependency environment. Use a fresh output directory for each run and include failed logs as well as the final result. The permitted axiom set is `propext`, `Classical.choice` and `Quot.sound`. Every target needs an actual axiom list, including an empty list when observed.

## Return to the controller

Return one ZIP containing two source-only project trees named `candidate` and `reference`, a source diff against the initial staging, and the clean run's `four-evidence` directory. Include the environment identity, actual commands and exit codes for manually run controls, and a root-relative SHA-256 manifest covering all files. Keep dependency caches, large exports, compiled libraries and any account data outside the return archive. If a gate is blocked, include the first failing file, declaration or tool stage, its full diagnostic and a minimal reproducer.

The controller will run `python3 -B scripts/check_open_math_return.py /path/to/extracted-return` to compare both role inventories and individual hashes to the runner's receipt. Source review and replacement previews follow for the reviewed revision. [Paid runbook and acceptance gates](verification/formal-abc/README.md)
