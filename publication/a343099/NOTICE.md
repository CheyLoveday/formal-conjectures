# A343099 credits and redistribution status

- Robert Israel recorded the conjecture in [OEIS A343099](https://oeis.org/A343099).
  The article credits Schinzel's bounded classification and hypothesis,
  Halter–Koch's related classification and the earlier Open Math Agents derivation.
- `PrimeMassDeterminant.lean` carries the ELEM contributors' Apache-2.0
  notice through the A004432 proof. The port replaces the monotone real
  product lemma with `Finset.one_le_prod₀`. [Pinned A004432 source](https://github.com/lefttosolve2/open-math-agents/blob/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean#L7589) ·
  [ELEM licence](https://github.com/DrMurphyIsIn/boundaries-of-class/blob/d7d82c3656586778391f224a82ab222b1530b106/LICENSING.md)
- `LegendreThreeSquares.lean` carries the retained [Apache-2.0 notice](LICENSES/LegendreThreeSquares.txt)
  for the port of Michael Siebert's three-square proof. Lean and external
  packages have their respective terms and are pinned in `PROVENANCE.json`.
- **Public redistribution pending.** `PrimeMassGeometry.lean` and
  `PrimeMassComparison.lean` reproduce selected portions of the A004432 proof
  outside the determinant notice. The pinned donor tree supplies no general
  licence. The pinned A343099 registration tree likewise has no apparent
  root licence. Confirm permission for the exact copied registration source
  and lifted slices before uploading. The same holdings occur inside both
  frozen proof archives. A permission or a right-cleared replacement with
  fresh applicable assurance would allow a final source-inclusive packet.
- OpenAI Codex assisted with proof development, verification operations,
  manuscript and packaging. The recorded review is source and evidence
  review assisted by Codex.
