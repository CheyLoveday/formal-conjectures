# A343099 release licence notice

Credit the original A343099 release material to **Chey G. A. Loveday,
Overdog.ai Ltd, Colchester, England**.

The prepared v1.0.0 release follows the [Shifted Squares licensing
precedent][shifted]. The terms below apply to original contributions in the
release upon publication.

| Original material | Intended release licence |
| --- | --- |
| Article, generated PDF, reader guide, Lamport-Plus companion, proof crosswalk and release and assurance writing | [CC BY 4.0](LICENSES/CC-BY-4.0.txt) |
| Original A343099 Lean, Python and C++ code supplied with the project | [Apache-2.0](LICENSES/Apache-2.0.txt) |
| Original finite audit data and authored verification summaries | [CC BY 4.0](LICENSES/CC-BY-4.0.txt) |

Credit the author and cite the specific version. [Citation metadata](CITATION.cff)

## Upstream material and retained evidence

The pinned Open Math Agents statement and A004432 source are attributed to
their upstream records. The A004432 determinant block retains its Apache-2.0
notice and acknowledges the ELEM contributors. The A343099 port changes the
ordered real-product lemma to match the receiving Mathlib revision, as
recorded in the [source preparation script](https://github.com/CheyLoveday/formal-conjectures/blob/e63e8dacfef0f8174da1fd636287931c26634dcb/verification/prime-mass/prepare.py).
The archived Legendre three-square port, adapted from Michael Siebert's
Apache-2.0 proof in Open Math Agents (`ccba1781ee74fa51208fa0d3e0b99e8f82dffd6f`,
blob `3b95b082cbac580906725254b5d6bb800a6d1109`), retains its
[original notice][legendre].
Lean, Mathlib and dependencies retain their respective licences.

The branch contains source-qualified donor excerpts, an imported handoff,
and archived verifier records. This notice grants terms for original
contributions only. A repository-wide licence label or a replay receipt
does not establish permission for third-party material. The exact A004432
pin has no general licence file in its root tree. A broader grant for its
spacing and comparison excerpts has not been established in this pass.
The standalone reading assets cite those inputs by immutable reference.
A whole-tree source distribution needs its separate rights review.
[Pinned A004432 source][a004432] · [ELEM licence][elem] · [Formal Conjectures main licence][parent]

[shifted]: https://github.com/CheyLoveday/erdos-364-shifted-squares/blob/4aba4a5ea2d243bc49c4ec31e805bdabe599619a/LICENSE.md
[legendre]: https://github.com/CheyLoveday/formal-conjectures/blob/e63e8dacfef0f8174da1fd636287931c26634dcb/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/LICENSE-LegendreThreeSquares.txt
[a004432]: https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean
[elem]: https://github.com/DrMurphyIsIn/boundaries-of-class/blob/d7d82c3656586778391f224a82ab222b1530b106/LICENSING.md
[parent]: https://github.com/CheyLoveday/formal-conjectures/blob/7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc/LICENSE
