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
- **Redistribution confirmed for this packet.** On 1 December 2026 Chey G. A.
  Loveday confirmed that redistribution of the A004432 spacing and comparison
  excerpts and the copied A343099 registration is permitted. This covers
  `PrimeMassGeometry.lean`, `PrimeMassComparison.lean`, the pinned registration
  source, and the corresponding material inside the frozen proof archives.
  The source pins and attribution remain in `PROVENANCE.json`. Upstream
  components retain their own terms.
- OpenAI Codex assisted with proof development, verification operations,
  manuscript and packaging. The recorded review is source and evidence
  review assisted by Codex.
