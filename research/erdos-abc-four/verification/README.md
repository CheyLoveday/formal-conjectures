# Verification record · 15 December 2026

This historical record covers the first manuscript and development build. The [15 December handoff](https://github.com/CheyLoveday/formal-conjectures/tree/81c7349000ec8899be25edad61ad37461ca4c18b/research/erdos-abc-four) preserves that edition and its checksums. The [16 December closure record](CLOSURE.md) covers the revised paper, new exact computations, campaign replay and repeated odProof intake.

**Development checks are incomplete.** The combined candidate and all 13 proof-bearing statement checks passed in Lean. The local axiom readback and reference compilation were stopped for disk cleanup. The two odProof records are offline previews. There is no hosted job, independent kernel result, release or submission here.

## What ran

| Check | Result and evidence |
| --- | --- |
| Input custody | The original `Erdos_393_373_977_935_Replay_Bundle_2026-12-14.zip` passed CRC checks. All 446 members were accounted for and the extracted files compared with the archive. See [source hashes](sources.json). |
| SnakeMath | [Replay log](snakemath-replay.json). The supplied script verified the campaign, imported nine packets into fresh stores and obtained nine grounded results with zero open obligations. All four arithmetic suites passed. The script's `NOT_RUN` refers to formal replay within that script. |
| Source correspondence | [Five catalogue and five Mathlib files](comparison.txt) matched their pinned revisions. The 507 OpenAI source blobs matched the Git identifiers in the retained tree inventories. [Eight files changed](abc-lean435.diff) for Lean 4.35. [Notices and attribution](../licenses/NOTICE.md) describe the adaptations. |
| Candidate | [Build log](lean-build.txt) records completion of the `Four` root using the olean target. Lake reports 9,575 jobs including dependency and cached jobs. The 30 warnings concern deprecated names or imports, module style and unused binders. |
| Types and boundaries | [Exit record](boundaries.txt) for [Boundaries.lean](../candidate/check/Boundaries.lean). The witnesses typecheck against all 13 exports. Reflexivity checks cover five definitions. Examples cover omitted interiors, list membership and exclusions, the largest prime of 25, overlapping prime powers and the first Pell lift. |
| Reference | [Partial log](reference-partial.txt). The restated span module, sieve, sharp bound and factorial module passed. Execution stopped during `Four/Pell`. The remaining reference composition was not checked. |
| Axioms | [Audit source](../candidate/check/Audit.lean) was stopped before reporting results. The focused plan specifies the expected set `propext`, `Classical.choice` and `Quot.sound`. No measured axiom list is claimed. |
| odProof | RC1 accepted both [focused](focused.preview.json) and [strict](strict.preview.json) preparations with `--check-only`. [Repeat preparations](repeated-previews.json) preserved the selection hashes and source inventories. Only the transport bundle digests differed. Neither operation ran a checker. |
| Paper | [Regeneration log](pdf-regeneration.txt). A fresh PDF was byte-identical on this host. Eleven distinct source URLs were preserved as annotations, the ten equation tags were checked and all ten rendered pages were visually inspected. Font availability affects portability. URL preservation does not establish external availability. |

## Inputs and execution boundary

The starting repository was `formal-conjectures` at `d334ab84a57308803757354ee19c56f10e786685` on `codex/a343099-completion`. There were unrelated untracked files. The package uses its own project and imports no unproved catalogue file. The [candidate inventory](../specification/candidate.sha256) and [reference inventory](../specification/reference.sha256) bind every staged file, including both downstream checks. No build products are included.

The candidate build used Lean 4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, Apple silicon), Lake 5.0.0-src+eb6cafb and [Mathlib 56a0058 with eight other dependency pins](../candidate/lake-manifest.json). The nine package revisions matched the shared checkout. This was an incremental development build using a local package cache. The local build and restored caches were removed. The build result is specific to these sources and this toolchain. [Sutherland's record](https://math.mit.edu/~drew/abc/) concerns the [original classical abc submission](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean), which uses a different toolchain.

The original SnakeMath archive remains a separate input. Its SHA-256 is `0ddefed1f2e92ecc185b9967f24319c431ad38df1e46220f5d67a73796a614d9`. Its unmodified entry point was `replay_saved_campaign.py --snakemath PATH --python PATH --arithmetic` under SnakeMath 0.1.0a5 and Snakemake 9.20.0. Finite controls check identities and interfaces. Grounding records the accepted derivations relative to admissions. The article supplies the asymptotic arguments.

## Remaining odProof work

Use the [preparation command](../README.md#odproof-handoff) for offline intake. The focused check imports `Four`, then checks the hash-bound witnesses and expected axioms. The strict comparison selects 13 declarations, four project definitions and Mathlib's `Nat.maxPrimeFac`. The five reference modules replace the selected theorem signatures with the versions written for the statement checks. They reuse the same proof bodies. The remaining sources are pinned shared inputs. The reference is a review candidate and has no independent sign-off.

The two allocation examples came from the local 943 preparation. They supply preview parameters only. The app, image and volume are placeholders. The environment identifier comes from a preparation with the same Mathlib pin and its current provider availability has not been tested. Runtime, memory and output size remain unmeasured on the intended worker. No campaign budget or credentials are included.

Further Lean execution belongs in odProof. A reviewed live selection, completed axiom checks, reference verification, independent checker replay, clean reproduction and specialist review remain outstanding. The local results are development evidence only.
