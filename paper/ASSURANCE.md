# A343099 publication assurance

The verified theorem is the exact equivalence in [Theorem 1](A343099.md#theorem-1).
Its mathematical premise is $n\equiv3\pmod{8}$. The representation and all thirteen
exceptions agree with the pinned independent registration. The original Modal
run `1d349ad6bc204d10af2f657054f0400c` remains the authority for the mechanical
results. This release pass revalidated that run and read its build diagnostics.

## Claim and evidence

| Check | Release-pass observation |
| --- | --- |
| Exact scope and frozen statement | Candidate, reference, module roots, Mathlib pin and protected definitions are bound in the [native request][request]. The [registered statement][registry] and the [scope crosswalk](CROSSWALK.md#exact-target) specify the quantifier, congruence, predicate and exclusions. |
| Semantic correspondence | The paper uses positive odd roots. Increasing natural indices in Lean give exactly those roots, preserving strict ordering and distinctness. The theorem is an equivalence for every natural input in the stated residue class. The accepted comparison checks both selected theorem types and the six protected definition bodies, with lossless binder annotations. [Comparison and source scope][full] |
| Explainability | The [Lamport-Plus proof](LAMPORT_PLUS.md) has six steps. The [leaf manifest](assurance/lamport-leaves.json) names 26 declarations in the transitive dependency graph of `A343099.solution`. [Leaf check](assurance/check-leaves.py) verifies those names and both roots' transitive axioms against the hashed odProof audit. It checks graph reachability. The English interpretation was checked against source. |
| Build and diagnostics | The isolated candidate and reference builds both exited 0. Each emitted 294 warnings including Mathlib import-style, tactic, deprecation and unused-argument diagnostics. The recovered streams contain zero errors and zero `sorry`-declaration warnings. The original run record gives the stage log recovery path. [Original selection and terminal record][selection] |
| Axioms | The strict audit covered 78,901 exported units. The only exported axioms and the transitive axiom set for each selected root were `Classical.choice`, `Quot.sound` and `propext`. [Leaf and axiom manifest](assurance/lamport-leaves.json) |
| Boundary checks | The paper review checked both sides of the cutoff at $2^{34}$, both density endpoint inequalities, the exceptional multiplier witnesses at $3\cdot9^2$ and $11\cdot9^2$, and the absence of a positive odd distinct triple for each listed exception. The kernel finite proof covers every candidate row. [Controls and scope](LAMPORT_PLUS.md#how-to-check-or-reconstruct-the-proof) |
| Replay and cleanup | Both export graphs reconciled with no missing, extra or conflicting entries. The six selected checkers, upstream Lake check and upstream comparator passed. The run used Lean 4.35.0 in isolated Modal builds with a digest-pinned environment. The checked receipt confirms native and Modal cleanup. [Full stage evidence][full] |
| Original and publication scope | The statement reference independently transcribes the registered specification. Its separate build uses the frozen mathematical support. Claim Closure and independent human mathematical review were outside this run. The release pass used the existing evidence, with no new proof execution. |

The mechanical disposition is **PASS for the frozen Lean project and registered
statement**. The new author and reader materials have a source review assisted by
Codex, separate from independent mathematical peer review. The build warnings
remain in the recorded evidence. No Lean sources or dependency pins changed in
this publication pass.

## Reproduce the paper coverage readback

`formal-code inspect` uses the independently retained `result.expected.json`
to authenticate the original receipt. The [paper notes](assurance/paper-coverage.json)
declare the limits of the publication scope and are keyed to the candidate
archive SHA-256. The resulting [odProof report](assurance/odproof-paper-coverage.json)
records `SOURCE_MATCHED`, `COMPLETE` and `PASS`, with `VERIFIED` remote validation.
A deliberately mismatched archive SHA in the notes returned `SOURCE_MISMATCH`
and the CLI withheld those notes.

The compact [wire record](assurance/wire.json) is the exact selection member
extracted from the original input tar. A tar containing just that member is
sufficient for the installed CLI to authenticate the selection against the
acquired input digest. It is an inspection input. The native export and the
complete original input bundle retain their separate custody.

From repository root, using the pinned installed odProof CLI, run:

```sh
evidence=verification/prime-mass/evidence/full
a343099_readback=$(mktemp -d)
cp "$evidence/result/intent.json" "$evidence/result/receipt.json" "$a343099_readback/"
tar -cf "$a343099_readback/input.tar" -C paper/assurance wire.json
formal-code inspect "$a343099_readback" \
  --request "$evidence/result.expected.json" \
  --paper-coverage paper/assurance/paper-coverage.json
python3 paper/assurance/check-leaves.py
```

The path printed by a new inspection will reflect its local readback directory.
The archived invocation used the controller at
`cecb980fe7c3c7573418027e3a7b05002fdda442`. Re-execution of the proof, when
needed, uses the recorded Modal workflow. [Exact run commands and pins][selection]

[request]: ../verification/prime-mass/evidence/full/authenticated-readback/native-request.json
[registry]: https://github.com/lefttosolve2/open-math-agents/blob/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean
[full]: ../verification/prime-mass/README.md#full-verification
[selection]: ../verification/prime-mass/evidence/full/SELECTION.md
