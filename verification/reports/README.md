# Accepted scoped reports

These reports document independently reviewed components of the A343099
workstreams. They do not establish the unconditional conjecture.

| Report | Scoped result | Coordinator verification |
|---|---|---|
| `scalar-budget.md` | sharper scalar budget and sign/interval transfer | both Lean files compiled; exact native cutoff application compiled |
| `donor-admission.md`, `donor-remaining.md` | donor import/admission audit and threshold interface | statement/threshold/Supremum Lean files compiled; 2924-file closure and external imports counted locally; full 2923-module proof **not** built |
| `jacobi-character.md` | Dirichlet character from Jacobi coefficients | submitted 14-theorem file compiled, standard axioms; near-one reality/primitivity/sign not supplied |
| `zero-free-audit.md` | classical-region coverage, exceptional-zero and sign-premise audit | all 23 audited declarations compiled with standard axioms; no zero-free region is proved |
| `bad-core-seed.md` | primitive squarefree bad-core seed and prime support | submitted Lean file compiled with standard axioms, against native `Bad` and Legendre; no PT2–PT6 |

| `squarefree-gauss-assessment.md` | exact prime-support root-pair count and literal archive/main Gauss bridges | the 29-declaration bridge compiled; Gauss itself remains open |

The Python files accompany the seed and squarefree-Gauss reports. Their finite computations are
numerical evidence only and are not used as unbounded mathematical proofs.
The seed report's advertised 10-million-point run was not rerun. The Gauss
calculation through 50000 was rerun by the coordinator in 7.34 s and matched
the stored JSON exactly, including the excluded `d=3` stabiliser exception.

The preserved modules and `InterfaceAudit.lean` are in
`verification/native/`. The replay command is

```sh
python3 verification/build_native_additions.py
```

The coordinator also checked the OpenAI 30 September 2026 QRH release as the
reported source of the donor's `Re s > 7/8` statement. This establishes its
provenance, not admission of its full proof into this project.

`squarefree_gauss_numeric.json` is the member-generated finite numerical
cross-check through 50000; it is not a Lean proof of Gauss.
