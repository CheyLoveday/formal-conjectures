# A343099 catalogue route: admission decision and focused cloud candidate

**29 November 2026. Tracker:** [#339](https://github.com/CheyLoveday/erdos-code/issues/339). Base: `d2503067b5603c0fc2a208b7262315f30bae829b`; branch: `codex/a343099-completion`.

## Decision

**Catalogue route is not presently admissible as an unconditional OMA solution.** The finite tail has no such inherent dependency problem, but is **SOURCE_WRITTEN_UNCOMPILED / CLOUD NOT_RUN**. This is a separate follow-up to the immutable completion checkpoint; none of its historical bytes or receipts is changed.

* [Bhattacharjee, Theorem 3 and Appendix C, v1, 11 November 2026](https://www.preprints.org/manuscript/202611.1131) explicitly assumes H(11/12) and lists 101 negative quadratic-order discriminants of exponent at most two. This is a paper-level dependency, not an available Lean theorem.
* [OpenAI's pinned nonvanishing declaration](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean) (blob `46c67f4000906b1391a471d6e6396ac0da3c16a5`) supplies nonvanishing right of 7/8 except the principal pole. The mathematical implication to H(11/12), interpreted away from poles, is valid. The donor wrapper imports OAI modules; direct imports of those modules are not allowed.
* [OMA linter, revision 57d1b9d](https://github.com/lefttosolve2/open-math-agents/blob/57d1b9debcd37f347f1087770b622272add71bfa/tools/lint.py), lines 282–288, requires the authentic first target import and only Mathlib imports thereafter. [Checker](https://github.com/lefttosolve2/open-math-agents/blob/57d1b9debcd37f347f1087770b622272add71bfa/tools/check.sh), lines 58–108, checks the rooted type and permits only propext, Classical.choice, Quot.sound. No new axiom or citation can replace the classification proof. Repository searches found no matching 7/8 declaration or relevant formal Bhattacharjee classification; this is a search observation, not a proof of absence.
* The OMA statement blob `6dfed3675af86c6d6841a2676fbc66831d2e4665` is unchanged. The catalogue blob `dfdf3b5d704e110e83e6559721093cfcd7b338d3` matches the earlier pinned catalogue. Re-read the [formal-conjectures toolchain](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/lean-toolchain) and [dependency lock](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/lake-manifest.json): Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`.

Retain the paper route. Keep the independent cutoff as the active OMA route unless an admissible unbounded supplier is obtained. A standalone Mathlib-only proof (or accepted equivalent reduction) of the relevant catalogue membership implication, with the structural and zero-free inputs discharged, is still needed. The 18-witness check cannot discharge this premise.

## Exact finite-tail candidate

[CatalogueTail.lean](project/CatalogueTail.lean) uses the body of OMA's representation predicate in a separate namespace, not the placeholder theorem. The 101 entries and 18 witnesses were recovered from Appendix C and the existing [paper deduction](../../2026-11-29-a343099-h3/PAPER_DEDUCTION.md). The source fixes the literal 18 positive inputs and 11 core inputs. The finite filter uses residue 3 mod 8 and excludes divisibility by 9, 25 and 49. The five removed residue-compatible entries are 27, 75, 99, 147, 315. Squarefreeness implies all three nondivisibility conditions. The kernel proof candidate of the finite partition has no claim about arbitrary d outside the supplied list.

| Declaration | Exact scope |
| --- | --- |
| `A343099.CatalogueTail.witnesses` | All 18 listed represented inputs, with ordered odd-square indices. |
| `A343099.CatalogueTail.filtered_catalogue` | Finite equality with the union of the 11 cores and 18 represented entries. |
| `A343099.CatalogueTail.core_of_bad_in_catalogue` | Squarefree bad d of residue 3 already in Appendix C belongs to the 11 cores. |
| `A343099.CatalogueTailAudit.literal_witnesses` and `literal_core_tail` | Independently spelled-out literal propositions, checked against the candidate by elaboration when executed. |

The full all-multiplier wrapper is outside this focused tranche. Existing direct lifting is not modified. The candidate uses only Mathlib; it is not itself an OMA submission, which needs the official target import and the complete theorem. The lock is adapted from the pinned formal-conjectures lock by changing only the project name and uses the same Mathlib tag. The new project has not been built or admitted by odProof. The requested missing original closure-focus ZIP is not claimed recovered.

## Cloud-only execution record

Read odProof at [cecb980f](https://github.com/CheyLoveday/odproof/tree/cecb980fe7c3c7573418027e3a7b05002fdda442), especially [Modal execution](https://github.com/CheyLoveday/odproof/blob/cecb980fe7c3c7573418027e3a7b05002fdda442/docs/MODAL_EXECUTION.md) and its focused-check example. The public controller requires an installed authenticated CLI, reviewed allocation/campaign authority, selected immutable image and Volume and a qualified dependency environment for the exact lock. Tool discovery found no callable odProof/Modal execution integration; controller inspection found neither executable nor Python package and no configured Modal profile or token variables. No credential values were read. **No provider submission, local Lean/Lake run, or substitute checker run occurred.** Earlier H3 and reduction receipts are historical and do not authenticate the new tail. No run ID, log, or verdict exists for this candidate.

[Focused check selection](focused-checks.json) binds the scratch bytes and selects the build plus typed scratch with the permitted axiom roots. [Machine-readable status](status.json) explicitly records NOT_RUN. The project's `lean-toolchain` and manifest select the OMA pins. On an authorized odProof controller, with a matching prepared hosted environment, run from a source-only checkout:

```sh
formal-code verify "$PACKET/catalogue-tail/project" "$NEW_RESULT" \
  --modal --modal-app "$APP" --modal-image "$IMAGE" --modal-volume "$VOLUME" \
  --modal-environment "$ENV_PREFIX@$ENV_SHA256" \
  --allocation-profile "$ALLOCATION" --campaign-budget "$BUDGET" \
  --focused-checks "$PACKET/catalogue-tail/focused-checks.json" \
  --check-only
```

Set PACKET to the completion directory, and choose NEW_RESULT as a fresh result path. Select the app, image, volume, environment and budget through the approved campaign rather than guessing or copying an incompatible earlier run. After an accepted preview, use the same source and selected configuration, remove `--check-only`, add `--reviewed-preview PATH` and `--progress-json`, and retain the result plus independently acquired expected context. Run `formal-code inspect "$NEW_RESULT" --request "$NEW_RESULT.expected.json"` on the retained hosted result. Require PASS for both focused rows, exact types and transitive axiom allowlists, remote validation, and confirmed cleanup. A focused PASS will verify only the finite tail, not OMA acceptance. No asynchronous work is scheduled.

## Scope and evidence boundary

Source-writing and correspondence guidance read: [ODskills write-lean-proofs](https://github.com/CheyLoveday/odskills-public/blob/main/skills/mathematics/write-lean-proofs/SKILL.md) and [audit-lean-correspondence](https://github.com/CheyLoveday/odskills-public/blob/main/skills/mathematics/audit-lean-correspondence/SKILL.md). The repository's authority, development and intake rules were read; placement follows the [2 October erdos-code owner direction](../../../../plans/source-observations/OWNER_DIRECTION_2026-10-02_ERDOS_CODE_ONLY.md). Only this new subtree is changed. No repository-wide test, independent review, Lean elaboration, OMA lint invocation, or hosted execution was performed. No mathematical status, evidence admission, closure, publication or upstream submission effect.
