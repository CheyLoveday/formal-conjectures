# A343099 prime-mass proof qualification

The proof joins the native single-circle packing and density arguments with a kernel-checked certificate for the finite interval `[10^8, 2^34)`. The determinant and prime-mass arguments are qualification copies of selected external proof terms. The final theorem states the literal 13-exception equivalence. [Proof and numerical review](../../research/a343099/PRIME_MASS_SECOND_PASS_2026-12-01.md)

**The full selected odProof run passed on 1 December 2026.** The unconditional
`A343099.solution` builds on Lean 4.35.0. Both selected theorem types and
the six protected definitions matched the independent registration, and
the complete export passed all six checkers and strict axiom auditing.
[Full run evidence](#full-verification)

| Module | Obligation |
| --- | --- |
| [PrimeMassPacking.lean](PrimeMassPacking.lean) | Translate split roots, prove normalized quaternion witnesses are nonzero modulo the split prime, and obtain the weighted count for `m = (3 / 5) * 2^ω(d)`. |
| [PrimeMassDensity.lean](PrimeMassDensity.lean) | Prove the corresponding density bound for `d ≥ 2^34`. |
| [PrimeMassFinite.lean](PrimeMassFinite.lean) | Kernel-check the shortened sieve with total coverage of every hypothetical counterexample. |
| [PrimeMassInputs.lean](PrimeMassInputs.lean) | Match the total-prime and inert-prime estimates to the exact prime-mass interfaces. |
| [PrimeMassTarget.lean](PrimeMassTarget.lean) | Supply the native `H2` and consume it in the existing registered-target assembly. |

## Frozen inputs

- Candidate repository `CheyLoveday/formal-conjectures`. The working tree base is `b3726e7de6594ac11662a3d9eea1d0ae673d80c1` plus the prime-mass proof modules. The passing odProof selection builds 59 library modules (of which 33 lie in the active dependency cone of `A343099.solution`, while 26 Pintz/root-equality/boundary-count modules enter through unused imports of `PT5QuaternionTarget.lean`) and one separately hashed scratch reporter (`scratch/RegisteredAudit.lean`). The passing working-tree manifest is [evidence/full/candidate-sha256.json](evidence/full/candidate-sha256.json) (identical to [evidence/focused/revised-readback/source-sha256.json](evidence/focused/revised-readback/source-sha256.json)), bound to uncompressed `.tar` SHA-256 `224d095a97166c05d26968d7839bcfa516c9f91b8ff417a26337c48ad53d4705` (compressed `candidate.tar.gz` SHA-256 `06fc5fc4bca4f42fcfe303fa4999989e639d5f58af89e7d2e67ddcd7d26cfdce`). The top-level [evidence/focused/source-sha256.json](evidence/focused/source-sha256.json) (submitted bundle `7828e736e15d0157d543778c15f2c493a240b780e68e6edab6a818f2039cc715`, selection `d490d92ab61dc33afc4ff8dfb64737fa4009d3edce81fed9bba3e04b43f77ca2`) preserves the initial pre-repair submission (`focused-2829aed`).
- [prepare.py](prepare.py) verifies the byte hash of the pinned [A004432 donor proof](https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean) and lifts the literal statement and predicate definitions from the independently retrieved [A343099 registration](https://github.com/lefttosolve2/open-math-agents/blob/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean) with Git blob `6dfed3675af86c6d6841a2676fbc66831d2e4665`. The generated definitions give a specification for the candidate's type witness. The finite tree, upstream classifications and registered theorem body are outside the selected slices. The determinant slice retains its [ELEM authorship and Apache notice](https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7590), and `PrimeTransportSeed.lean` uses [LegendreThreeSquares.lean](../../erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/LegendreThreeSquares.lean), adapted from Michael Siebert's Apache-2.0 proof in Open Math Agents (`ccba1781ee74fa51208fa0d3e0b99e8f82dffd6f`, blob `3b95b082cbac580906725254b5d6bb800a6d1109`; [LICENSE-LegendreThreeSquares.txt](../../erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/LICENSE-LegendreThreeSquares.txt)).
- Lean `4.35.0` and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. The controller is installed `formal-code`, built from odProof `cecb980fe7c3c7573418027e3a7b05002fdda442` with Python `3.12.16` and Modal SDK `1.6.4`. The image is `im-1eZV5Fu5n17PhqLiUHmIwH`. The prepared Mathlib archive SHA-256 is `aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4`. The archive's prior use agrees with the exact Mathlib lock. The current run must establish its own environment receipt. [odProof Modal execution](https://github.com/CheyLoveday/odproof/blob/cecb980fe7c3c7573418027e3a7b05002fdda442/docs/MODAL_EXECUTION.md)

## Local offline audit

Without Lean or Modal access, run `python3 verification/prime-mass/audit_local.py` from repository root (and `python3 paper/assurance/check-leaves.py`). [audit_local.py](audit_local.py) independently verifies all 57 non-generated working-tree files and 63 archive members against the passing manifest, checks all 43 `evidence/full/SHA256SUMS` digests and `paper/assurance/odproof-paper-coverage.json`, runs a nested-comment-aware scan for trust tokens (`sorry`, `axiom`, `native_decide`, `admit`, `unsafe`, `extern`, `implemented_by`, `partial`, `opaque`) across all 60 Lean files, checks the 33-module active dependency cone, validates every wheel/tail bitmask in [PrimeMassFinite.lean](PrimeMassFinite.lean) and re-runs the `[10^8, 2^34)` sieve, verifies the `10^12` computational audit ZIP (hashes, log headers, and 38 witnesses), and checks all exact rational paper bounds and small exceptions.

## Full verification

odProof ran the complete selection on Modal as
`1d349ad6bc204d10af2f657054f0400c` in
`sb-01M8SH7DATVNJHTJRRT864517W`. The candidate archive SHA-256 was
`224d095a97166c05d26968d7839bcfa516c9f91b8ff417a26337c48ad53d4705`,
identical to the successful focused run. The reference archive SHA-256 was
`9aa20beff584f396d5eaa9c3d3a025677d9941e0c4e51651023ecc205fdaa9a7`.
It was built separately from a specification extracted from the pinned
registration, using the frozen proof support to discharge the reference
theorems without admissions. The native request binds the Lean/Mathlib
environment and the actual checker binaries by hash.
[Source selection and configuration](evidence/full/SELECTION.md) ·
[Authenticated native request](evidence/full/authenticated-readback/native-request.json)

| Check | Outcome |
| --- | --- |
| Candidate and reference build and export | PASS. Complete coverage for both graphs with no missing, extra, or conflicting entries. The candidate has 1,864 project-owned declarations. |
| `leanchecker` | PASS, exit 0. |
| `leanchecker-paranoid` | PASS, exit 0. |
| `lean4lean` | PASS, exit 0. |
| `nanoda` | PASS, exit 0. |
| `con-leche` | PASS, exit 0. |
| `con-ron` | PASS, exit 0. |
| Strict all-exported axiom audit | PASS over 78,901 exported units. The three axioms were `propext`, `Classical.choice`, and `Quot.sound`. |
| Independent protected comparison | PASS for `A343099.solution`, `A343099PrimeMassRegistration.matches`, and the two sets of predicate, exception finset, and proposition definitions. |
| Upstream Lake check and comparator | Both PASS, exit 0. |
| Receipt and cleanup | `VERIFIED` remote validation, `COMPLETE` run, `PASS` verdict, and `CONFIRMED` native and Modal cleanup. |

The archived commands capture the offline [check-only preview](evidence/full/preview.sh),
the [reviewed-preview submission](evidence/full/submit.sh) with JSON progress,
and the [offline inspection](evidence/full/inspect.sh). The inspected result can
also be checked from repository root with the pinned installed CLI.

```sh
formal-code inspect verification/prime-mass/evidence/full/result \
  --request verification/prime-mass/evidence/full/result.expected.json
```

The [receipt](evidence/full/result/receipt.json), [coverage report](evidence/full/authenticated-readback/coverage-coverage.json),
[verification summary](evidence/full/verification-summary.json), and
[authenticated stage records](evidence/full/authenticated-readback/native-result.json)
make the individual observations available. The two large inspector artifacts
are losslessly compressed in the repository. Bulk export and original stage
evidence remain in the Modal Volume under the run ID documented in the
[selection record](evidence/full/SELECTION.md).

The full operation reserved US$11.401488 within the US$30 cumulative ceiling.
Known reservations, including the earlier focused runs, total US$19.681416.
Billing was pending at inspection. The initial full-run launch attempt
stopped locally because its temporary CLI was missing. The restored
controller reproduced the source bundle and no duplicate VM was created.
[Budget policy and attempt history](evidence/full/SELECTION.md)

Claim Closure was outside the selection. odProof records consumer
acceptance as `NOT_ASSERTED`. The verification here covers the frozen
Lean proof and statement comparison. The [article and reader guide](../../paper/README.md)
document the publication draft and its scope.

## Focused run

The planned order checks density, finite coverage, the determinant inputs, packing, classification, and the registered type and axioms. The classification target is `A343099.solution : A343099.RegisteredSpec.MainType` with no mathematical premises in its statement. Its separate literal type witness is `A343099PrimeMassRegistration.matches`. The focused selection permits only `propext`, `Classical.choice` and `Quot.sound` for the final root. Full protected-definition comparison, Claim Closure and six-checker assurance require a separate selection.

The user approved a US$3 ceiling. The reviewed profile requests four CPU cores and 28 GiB in Modal, with 18 GiB for the native leaf and 2 GiB for the supervisor. The proof-stage time inherits the 90-minute lease and the controller's cleanup reserve. At the current published rates the compute reservation is US$1.859976, with US$0.90 reserved for other charges and evidence. These are reservations. Billing remains separately attributable. [Modal Sandbox rates](https://modal.com/pricing)

The source-only preview initially rejected a candidate package name that differed from the retained lock. The corrected first submission reached only the read-only app lookup and failed on the default Modal profile. odProof's `recover --settle-usage` settled that reservation at zero with no VM ID. The CLI required a predecessor VM cleanup record for `--retry-of`, so it rejected that flag on the corrected preview before dispatch. The new installed-CLI submission used the recorded project profile and the same cumulative ledger.

### First focused result

odProof inspected run `2829aedacbb542b44f9dc091a07a7e21` as `VERIFIED` remote evidence with a `FAIL` verification verdict and `CONFIRMED` VM cleanup. That result is bound to candidate archive SHA-256 `dc601a0395cd9b9c6f71d7d01d588bee5fba157d26018e41692108363e7184ea`. The result SHA-256 is `6348d74edd07e7d7a0955067c3b3cc449d988e2de1d6bdeeb1e36a750f1603eb`.

| Check | Outcome | Diagnostic and repair |
| --- | --- | --- |
| Density | FAIL | Real multiplicity required a noncomputable definition. The logarithmic scale comparison also failed in `nlinarith`. The repair marks the definition noncomputable and compares the two sides explicitly using the nonnegative product of the two slacks. |
| Finite | FAIL | Rewriting a residue within a dependent `Fin` argument generated an ill-typed motive. The repair proves the natural-number residue equality before constructing the `Fin` argument. |
| Determinant | FAIL | The imported proof asked for `MulLeftMono ℝ`. The source port now uses `Finset.one_le_prod₀` and the same proof that each real factor is at least one. The independent prime-mass comparison slice built on this first run. |
| Packing | BLOCKED | Density prerequisite failed. |
| Classification | BLOCKED | Finite coverage, determinant inputs and packing remained unavailable. |
| Registered type and axioms | BLOCKED | Classification prerequisite failed. |

The [local evidence directory](evidence/focused/) retains the original previews, pre-effect settlement, first focused receipt, all three stage logs, expected request and inspection output. `commands.sh` records the exact preview and submission arguments. The repaired draft passed offline preflight with selection SHA-256 `858e538d6aa1127fa006542a140cd46893e80984b6c62930da4b988306901295`. The original ledger still carries a US$2.759976 reservation for the completed VM pending billing. The CLI reports that a second lease does not fit the original US$3 ceiling.

### Second lease and source revisions

The user approved a separate US$3 ceiling for a second run. The reviewed submission enabled same-VM repair with the same budgeted lease, toolchain, dependency environment, allocation, focused selection and literal type witness across revisions. Its preview selection SHA-256 is `2c68710c7d4056722f128ea512ea6870e2c69bd0bf67abc9236a4d0719a4699b`.

The initial action in that lease, run `c759b28d5dbcce1cea46ee8ac2b6df71`, passed density, finite coverage, and determinant compilation. Packing reached Lean and failed on the odd-prime case, the decidable split predicate in the theorem header, the finset coercion in the packing bound and inference in the floor estimates. The failed stage returned 1 with confirmed stage cleanup. Both final target rows were blocked. The next source revision supplies these facts explicitly and retains the typed scratch and the source inventory.

| Same-VM revision | Result |
| --- | --- |
| `31f0b71bb5499917df28b2232258bc5c` | The odd-prime and finset types were corrected. Lean reported the remaining real cast of 4 and the orientation of two monotone-addition lemmas. |
| `1b9c4b180de1896e276260c8940555ea` | Density, finite coverage, determinant and packing all passed. The authenticated classification-stage log records that `PrimeMassTarget` compiled, with `A343099.solution` using exactly the three allowed axioms. The separate registration module used the reserved identifier `matches` unescaped. That module failed and blocked the readback. The inspected archive SHA-256 is `22310d77178bbdfb5c4bbae2ad5e3c602bdac76af6f9e76a454d4157c0bb746b`. |
| `8212c6dc171ce88ca441044edd1a2100` | Escaped the registration identifier and replayed with the original frozen scratch. After approval for the corrected selection, stopped this replay during packing to avoid paying for two concurrent replays. Its terminal report is incomplete. The stop and subsequent recovery confirmed VM cleanup. |

### Final registered target

The final selection keeps the validated mathematical modules byte-identical. The only source differences from revision `1b9c4b1` quote the registration identifier and place `A343099PrimeMassReadback.frozenType` inside the frozen scratch, where odProof's readback requires it. The literal type still comes from the independent registration blob above. The target-only selection rebuilds the classification with all its Lean dependencies and then checks its elaborated type and transitive axioms separately.

| Exact check | Result |
| --- | --- |
| `build-classification` | PASS, exit 0. Built the native cutoff and unconditional classification, then checked `A343099PrimeMassRegistration.matches` at the independently pinned literal type. |
| `scratch-registered-type-and-axioms` | PASS, exit 0. Elaborated the frozen witness and printed the final root and its axioms. |
| `axioms-registered-type-and-axioms` | PASS, exit 0. Verified the witness type and independently read back `Classical.choice`, `Quot.sound` and `propext`. |
| Retained receipt inspection | `VERIFIED` remote validation, `COMPLETE` run, `PASS` focused verdict and `CONFIRMED` VM cleanup. |

Run `b4117deeddb9ccf1a2338f10d2fc93ba`, archive SHA-256 `224d095a97166c05d26968d7839bcfa516c9f91b8ff417a26337c48ad53d4705`, selection SHA-256 `fd40b5accb76b6a1c075a51960dadb8d2804a2199441bb5b1b5936d7f04f75cf` and result SHA-256 `56309be325255fc875f61d17e3540e6486993c641df47e4a41a35d776cbbc00d`. The total authorised ceiling was US$10 across the three launch policies. Observed reservations for the three VMs total US$8.279928. The app lookup settled at zero. Billing remains pending.

The [final inspection](evidence/focused/revised-readback/inspection.json), expected request, preview, receipt, allocation and source manifest are in the [registered-readback evidence](evidence/focused/revised-readback/). Full six-checker verification, strict all-exported axiom auditing, protected comparison and Claim Closure were outside this focused selection. The result makes no publication decision.
