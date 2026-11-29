# Exact boundary/interior decomposition: review receipt

Origin: `.ultramath/smx1q2b7r/m8/{Ambig,Count,Final}.lean`; integrated as
`A343099/AmbiguousForms.lean`, `FactorPairCount.lean`, and
`InteriorCount.lean`.

## What was independently checked

- `Ambig.exists_factorPair_of_ambig` recovers a coprime factor pair from each
  ambiguous reduced form. In the first case `b=a` and `n=a(4c-a)`; in the
  second `a=c` and `n=(2a-b)(2a+b)`. The oddness and coprimality arguments use
  the exact project primitivity predicate and both `gForm` branches.
- `AmbigCount.factorPairs_card_le` covers every coprime factor pair by the
  `fpart` construction on prime divisors excluding one chosen prime. Together
  with the existing lower bound this gives exactly `2^(ω(n)-1)` pairs.
- `Ambig.card_ambig` identifies the ambiguous reduced forms with the gForm
  image, using the existing injectivity.
- `Ambig.hPrim_eq_card_add_interior` is a genuine filter/complement split;
  `Final.hPrim_eq_pow_add_interior` then gives `hPrim = G + interiorCount`.
- `Final.target_iff_no_interior` reduces the universal bad upper bound exactly
  to the vanishing of the strictly interior count for every bad `n>3`.

## Verification

The three original modules were compiled in dependency order with separate
scratch `.olean` outputs, taking 7.70 s total. All printed axioms were only
`propext`, `Classical.choice`, and `Quot.sound`. After integration,
`make check` exited 0 in 9.63 s and repeated the same axiom results.

Compile log: `.scratch/interior-count-make-check.log`.
No `sorry`, custom axiom, or `native_decide` was introduced.

## Remaining mathematical obligation

For `n>3` and a strictly interior reduced primitive form of discriminant `-n`,
construct three pairwise distinct positive odd squares summing to `n`.
Badness contradicts precisely that representation. The counting decomposition
does not prove this representation theorem, the Gauss selection, or the
universal bad-case upper bound.

## Final conditional assembly

`A343099/InteriorReduction.lean` now reuses this decomposition without
reproving it. It defines the exact open proposition `InteriorRepWitness`,
converts odd roots to the original `2a+1` indices used by `Bad`, proves that
badness plus the witness gives zero interior forms, and proves
`target_of_interior_witness : InteriorRepWitness →` the universal bad upper
bound. After integration `make check` exited 0 in 4.29 s with the same axiom
restrictions. The witness itself is still entirely unproved.
