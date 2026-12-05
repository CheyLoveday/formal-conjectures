# A343099 full verification selection

## Source and independent specification

Candidate repository is `CheyLoveday/formal-conjectures` at working-tree base
`b3726e7de6594ac11662a3d9eea1d0ae673d80c1` plus the previously frozen local proofs.
All 63 selected files are hash-identical to the registered-readback candidate.
The candidate tar SHA-256 is
`224d095a97166c05d26968d7839bcfa516c9f91b8ff417a26337c48ad53d4705`.
The scratch reporter is bound as an auxiliary file outside the Lean library.

The reference statement was extracted from the pinned
[Open Math Agents registration](https://github.com/lefttosolve2/open-math-agents/blob/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean)
with Git blob `6dfed3675af86c6d6841a2676fbc66831d2e4665` and SHA-256
`ae27c71e3289b64e2547053a3704e4b5ac8ff3688610130c4c57d46e261e0b7e`.
The literal source is retained beside both per-file manifests.
`reference/IndependentRegisteredSpec.lean` and
`reference/PrimeMassRegistered.lean` use the literal representation predicate,
exception finset and proposition. `reference/IndependentRegisteredTarget.lean`
binds the expected theorem name and type. The reference builds separately
with the frozen mathematical lemmas as proof support. The original registration
placeholder is omitted from both compiled projects.

The theorem targets are `A343099.solution` and
`A343099PrimeMassRegistration.matches`. Both are unconditional.
The six protected definitions are the respective representation predicates,
exception finsets and proposition definitions in `A343099.RegisteredSpec` and
`A343099PrimeMassRegistration`. The contract covers all natural numbers congruent
to 3 modulo 8 and both directions of the equivalence for the thirteen exceptions.
The full candidate export must pass strict axiom auditing and all six checkers.
The only permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.

## Environment and execution

Installed odProof `formal-code` comes from
`cecb980fe7c3c7573418027e3a7b05002fdda442`. Lean is `4.35.0` at
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, with Mathlib at
`56a005855ea17e0b0958f73ec801ae140b0a1679` and remaining dependency pins in
both retained Lake manifests. For the image, prepared dependency archive and
pinned Linux Nanoda binary, see the exact argv records.
`preview.sh` captures the offline `--check-only` operation.
`submit.sh` binds the saved preview with `--reviewed-preview` and
records live stage events with `--progress-json`.

The earlier focused build took 469.8 seconds and peaked at 6.82 GiB in its
native leaf. The full run includes separate candidate and reference builds,
both exports, independent coverage, six kernel replays and both comparisons.
The previously measured PS4 full run on the same prepared environment peaked
at 15.33 GiB in the Modal domain and retained 1.17 GiB. A343099 imports a
larger source project and has several kernel-evaluated finite certificates.
The profile reserves eight physical cores and 48 GiB in Modal with a
four-hour lease, 36 GiB native leaf, 42 GiB domain, 2 GiB supervisor reserve
and 24 GiB retained evidence limit. The preview reserves US$9.151488 compute
and US$2.25 for other charges including evidence, in addition to the
US$8.279928 still reserved by the earlier campaign policies.
These are ceilings and reservations. Actual provider billing is separate.

Official [Modal Sandbox pricing](https://modal.com/pricing) and
[resource units](https://modal.com/docs/guide/sandbox-resources) were checked on
1 December 2026. The announced nonpreemptible prices were US$0.00003942 per
physical core-second and US$0.00000667 per GiB-second. The installed Python
version is 3.12.16, odProof is 0.1.0.dev0 and Modal SDK is 1.6.4.

## Approved launch

The user raised the cumulative ceiling to US$30. After US$8.279928 in prior
reservations, the new immutable odProof campaign policy allows US$21.72.
This launch reserves US$11.401488 and brings known campaign reservations to
US$19.681416; actual billed usage remains open.

The original temporary CLI was absent when the first local launch was
attempted. The archived `pre-launch-cli-missing` attempt had no Modal effects.
The same pinned controller source was retrieved from GitHub by commit and
installed under `controller` using the same Python and Modal SDK versions.
A fresh `--check-only` preview changed only the campaign snapshot.
The previous preview is retained in `preview-before-budget-update`.

- Run ID `1d349ad6bc204d10af2f657054f0400c`
- Modal sandbox `sb-01M8SH7DATVNJHTJRRT864517W`
- Selection SHA-256 `d81a1ee3c74afd35b31aa7ac38ebd88e47b62069923161ce366eb2a47fac752a`
- Input bundle SHA-256 `829ea0c9cc38d0f67fadf26b643e0d41ee7917fd2de548aef0b90b6e08e13744`
- Candidate archive SHA-256 `224d095a97166c05d26968d7839bcfa516c9f91b8ff417a26337c48ad53d4705`
- Reference archive SHA-256 `9aa20beff584f396d5eaa9c3d3a025677d9941e0c4e51651023ecc205fdaa9a7`
- Input digest `ecd57b9e10fa9c488ee82103e8f7ef308fd8720cc93ba874df5073a39eac247b`
- Modal evidence `vo-4T4UAac89bUTqqQSnEb1L2:runs/1d349ad6bc204d10af2f657054f0400c`

## Terminal evidence

The selected operation completed on 1 December 2026. odProof authenticated the
native receipt and verified cleanup of both the native stages and the owned
Modal sandbox. The controller observed 7,226.695 seconds from dispatch to
terminal worker state. All six selected checker rows passed with return code 0,
as did the upstream Lake check and comparator.

The protected comparison passed for both selected theorem types and six
protected definitions. Candidate and reference coverage reconciled without
missing, extra or conflicting entries. The candidate had 1,864 project-owned
declarations and the strict all-exported audit covered 78,901 units.
The observed axiom list was exactly `propext`, `Classical.choice` and `Quot.sound`.

- Native request SHA-256: `77e54b3f390860e404ed18d4f1cd68d6b229fbf8e11c1fbc6a2fe17353d1e077`
- Native result SHA-256: `945223014be06e2d63fb8c20377ad87f2ee0cdb9055747a410146b45e6e48bb0`
- Modal receipt SHA-256: `74d8bcb3c5e216f357d2ae5035d0a68fa59d509d333ae2444ba62cb056dc5982`

The installed controller passed the recorded offline inspect command with the
separately retained acquisition context. The native request and result,
coverage, strict audit and protected comparison artifacts were read back from
the committed run prefix and their hashes matched the receipts and native
stage records. The two large inspector results are stored as lossless gzip
streams. The publication record does not need the entire export to inspect
the original validation receipt. The original exports and detailed stage
artifacts remain in the identified Modal Volume.

The selected Nanoda binary is the qualified build from upstream
`3a2407216ee84a75f9e1aead6803d0578be06ae7` with compatibility patch SHA-256
`c6d48c96cd7098bbbf3305b053778978d863fb4f66172ae36caa7ba9fe7502be`.
The binary SHA-256 is in the approved argv. The authenticated native request
records the actual tool SHA-256 values for the other five selected checkers
and the trusted environment identity.

Claim Closure was outside this selection and the consumer field is
`NOT_ASSERTED`. Actual Modal billing was still pending at inspection.
