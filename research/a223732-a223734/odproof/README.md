# Lean and odProof handoff

**Status on 4 December 2026.** The Lean source and a separate literal statement reference are written. The installed `formal-code verify --check-only` accepted their source and environment selection. Elaboration, protected comparison and individual checker results are pending. [Preview receipt](../evidence/odproof-preview-01/reviewed-preview.json)

## Selected claims

| Declaration | Statement |
| --- | --- |
| `A22373x.a223732` | The literal triple count is 1 at 793 and is 1 only at integers at most 793. |
| `A22373x.a223733` | The literal triple count is 2 at 1885 and is 2 only at integers at most 1885. |
| `A22373x.a223734` | The literal triple count is 3 at 4075 and is 3 only at integers at most 4075. |
| `A22373x.complete` | Three exact membership equivalences with duplicate-free lists of lengths 60, 147 and 185. |
| `A22373x.finiteMatches` | The fast count agrees with all three lists at every natural number through 4075. |
| `A22373x.count_eq_literal_card` | The fast count equals the cardinality of the literal triple set for every natural number. |

The first four claims take `PublishedInputs`. The last two have no mathematical hypotheses. The reference transcribes the registered endpoints and the literal set cardinalities in a separate module. It uses the candidate's mathematical support to inhabit those types. That supports comparison of the selected statements and definitions. See the [candidate theorems](candidate/A22373x/Theorems.lean) and [reference theorems](reference/A22373x/Reference.lean).

## Mathematical hypotheses and proof

| Hypothesis | Scope |
| --- | --- |
| `GaussOrbitIdentities` | Gauss's primitive three-square formula after the signed-permutation orbit calculation for $n>3$. |
| `ZeroOrbitIdentities` | Gaussian prime orientations give a power of two for the positive zero-boundary count. The genus field supplies the divisibility by twice this count. |
| `RingClassIdentities` | Discriminant decomposition, the class number inequality from the exact sequence, and the ring class number formula in integer-product form. |
| `WatkinsFieldBounds` | The complete fundamental-field bound 34,483 and the total 1,225 for class number at most 16, in the reduced-form normalization. |

The Lean draft derives the residue filter and the class-number caps, then the totient inequality and the conductor cutoff. It uses Watkins's total to establish that the 1,225 validated field rows exhaust the small fields. The certificate requests ordinary kernel reduction for the field rows, the full initial conductor interval, the order cutoff and every bounded triple count. [Proof assembly](candidate/A22373x/Classification.lean) · [Arithmetic reduction](candidate/A22373x/Reduction.lean) · [Exact premises](candidate/A22373x/ClassicalInputs.lean)

The finite data come from the source-bound archive. `generate_lean_data.py --check` checks byte identity of the generated data and the reference's shared support. The Python control checks the literal finite results, including the common-gcd case and the nonmaximal order at 4075. [Generator](../generate_lean_data.py) · [Numerical check](../evidence/lean-data-check.json)

## Environment and commands

- Lean `4.35.0` and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. The [candidate Lake manifest](candidate/lake-manifest.json) pins the rest of the dependency graph.
- Installed odProof `0.1.0.dev0`, Python `3.12.16`, Modal SDK `1.6.4`. The installed package matched the retained canonical source tree used by the earlier A343099 controller. [Controller identity](../evidence/odproof-preview-01/controller.json)
- The preview uses the previously qualified image `im-1eZV5Fu5n17PhqLiUHmIwH`, dependency archive digest `aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4`, and retained Nanoda binary `c269a73511572622b7a82143eead18ab0d0fd6c5b181f1787aab6e4630cde52d`. The existing profile supplies 8 vCPU, 49,152 MiB and a four-hour lease for the offline preview. Performance for this candidate is unmeasured. A campaign budget and live execution authority are pending for this packet. [Exact command](../evidence/odproof-preview-01/preview.sh) · [Argument vector](../evidence/odproof-preview-01/preview.argv.json) · [Modal resource documentation](https://modal.com/docs/guide/resources)
- Content-bound source inventories identify the candidate and reference without a Git commit. The `--protected-definition` choices in the recorded argument vector pin the literal predicate, count, class-number and conductor functions, and all three lists. [Source inventories](../evidence/odproof-preview-01/source-inputs.json)

## Observed outcomes

The preview exited zero and repeated byte-for-byte. The selection SHA-256 is `bd44b7b67f257405c8d51da30541b18af230b6265598ad36b324dfae8656e965`. The bundle SHA-256 is `58841fca3121d6e74d70f787ec1c735fa599758637d5bb392453820947adb23f`. Each role selected 10 Lean modules and three Lake input files. The preview contacted no Modal worker and incurred zero Modal spend. [Repeated preview](../evidence/odproof-preview-01/preview-repeat.json) · [Static source checks](../evidence/static-check.json)

| Required evidence | Outcome |
| --- | --- |
| `leanchecker` | Pending execution |
| `leanchecker-paranoid` | Pending execution |
| `lean4lean` | Pending execution |
| `nanoda` | Pending execution |
| `con-leche` | Pending execution |
| `con-ron` | Pending execution |
| Protected comparison and strict all-exported axiom audit | Pending execution |
| Authenticated receipt and worker cleanup | No live run to inspect |

## Repeating the preview and inspecting a run

The original preview script and arguments are historical receipts for the original workstation. In a fresh checkout, use the portable wrapper with an installed `formal-code` and an operator-selected Modal app, image, evidence volume, dependency archive and Nanoda binary. The wrapper supplies the retained theorem and protected-definition selection and runs only `--check-only`.

~~~sh
sh research/a223732-a223734/odproof/preview.sh "$a22373x_result" \
  --modal-app "$a22373x_app" --modal-image "$a22373x_image" \
  --modal-volume "$a22373x_volume" --modal-environment "$a22373x_environment" \
  --allocation-profile research/a223732-a223734/odproof/allocation.json \
  --nanoda-binary "$a22373x_nanoda" \
  > "$a22373x_preview"
~~~

Set `A22373X_FORMAL_CODE` to the installed executable path if it is outside `PATH`. The [allocation profile](allocation.json) reproduces the retained preview's resource shape. Select an approved allocation for the intended run. The result path must be new, and the dependency environment and Nanoda arguments include their SHA-256 pins.

Once a campaign is approved, retain the updated preview with `--campaign-budget`. Submit the matching selected command with `--reviewed-preview` and `--progress-json` in place of `--check-only`. The selection is full verification with protected comparison. Require `leanchecker`, `leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche` and `con-ron`, together with strict all-exported auditing against `propext`, `Classical.choice` and `Quot.sound`. Claim Closure is outside this selection. [odProof](https://github.com/CheyLoveday/odproof)

Use `formal-code recover RESULT` on an interrupted submission. Run `formal-code inspect RESULT --request EXPECTED_REQUEST` against the separately retained request after completion. The readback must establish exact source and environment binding, complete coverage, six individual successes, protected comparison PASS, receipt authentication and cleanup. The installed tool has only performed offline source preparation for this packet.
