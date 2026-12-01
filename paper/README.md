# A343099 paper and evidence

The article proves the exact thirteen-exception characterization by
combining quaternion transport, a single-circle bound for split primes,
the A004432 determinant estimate, and finite certification. It credits the
earlier Open Math Agents proof and the ELEM determinant development.

## Start here

- [Read the article on GitHub](A343099.md), starting with [Theorem 1](A343099.md#theorem-1).
- [Read the four-page PDF](A343099.pdf).
- [Reconstruct the proof with the Lamport-Plus companion](LAMPORT_PLUS.md).
- [Trace the formal statements and proof suppliers](CROSSWALK.md).
- [Check the paper against the archived odProof run](ASSURANCE.md).
- [Inspect the source pins and odProof evidence](../verification/prime-mass/README.md).
- [Download the independent finite audit](../A343099_finite_complement_audit_2026-12-01.zip).

## How the proof fits together

| Range or step | What supplies it |
| --- | --- |
| Squarefree core $d\ge2^{34}$ | A norm equation for each split prime gives a point on a circle. Pack points with the same residue label, then use the weighted prime count and determinant estimate to get a contradiction. [Large-core proof](A343099.md#single-circle-packing) |
| $10^8\le d<2^{34}$ | Every hypothetical core has one bit in a residue wheel. The Lean kernel checks that all rows become empty. [Finite complement](A343099.md#the-finite-complement) |
| $d<10^8$ and the original integer $n$ | The native core certificate leaves eleven squarefree values. Odd-prime lifting and two explicit representations leave only the thirteen exceptions for $n$. [Assembly](A343099.md#from-squarefree-cores-to-the-theorem) |

The [earlier proof map](../research/a343099/PROOF_MAP.md) records the separate
conditional MathCode and Pintz developments. The [dated prime-mass
review](../research/a343099/PRIME_MASS_SECOND_PASS_2026-12-01.md) preserves the
proof plan, arithmetic controls, and independent finite calculation.

## Publication source and PDF

[A343099.md](A343099.md) is the editable Markdown publication source and the
GitHub reading edition. [A343099.pdf](A343099.pdf) is a generated reading copy.
Make article changes in the Markdown. The crosswalk records the formal
correspondence independently of article formatting.

The source SHA-256 is
`ba3d6a6e2a73ce6ddb9277dcca3455fcabc0e602b21a65ebb062e6df3a5ec9d5`.
The generated PDF SHA-256 is
`aabec832037f262a1573f05fab9d5ce36457972cb5402d44060f4f77685592c8`.
From the repository root, the recorded build used Pandoc 3.9.0.2 and
Tectonic 0.16.9 with its TeX bundle already cached. A fresh build with the
same inputs reproduced the PDF byte for byte.

```sh
env SOURCE_DATE_EPOCH=1796083200 pandoc --from=markdown --pdf-engine=tectonic --pdf-engine-opt=--only-cached \
  --metadata='author=Chey G. A. Loveday' \
  --metadata='title-meta=Three distinct odd squares through a single-circle prime bound' \
  -V papersize:a4 -V geometry:margin=22mm -V colorlinks=true -V urlcolor:MidnightBlue \
  -o paper/A343099.pdf paper/A343099.md
```

The [v1.0.0 release candidate](RELEASE-v1.0.0.md) includes the byline and
affiliation used in Shifted Squares. The [licence notice](../LICENSE.md)
sets out the original-material terms and the upstream rights boundary.
See [CITATION.cff](../CITATION.cff) for citation details.

The [formal paper release template](../templates/FORMAL_PAPER_RELEASE.md) is
available to copy into other projects. The [release notes](RELEASE-v1.0.0.md)
and [assurance record](ASSURANCE.md) show how it applies to this candidate.

The [standalone packet recipe](../publication/a343099/README.md) packages the selected
proof and evidence for the v1.0.0 preprint deposit candidate.
