# ATK-WALL-QUALIFY-01 — source-compatible wall adapter

**State: PARTIAL-RETURN (accepted scoped output; no closure claim). Budget: at most 120 model calls, 120 minutes;
one focused Lean build at a time, no full donor replay.**

## Exact objective

Construct and replay a logically correct adapter from the **actual**
`A004432Neighbors.primitive_norm_equation_of_bad_split` to local
`A343099.WallEq.WallZ` (aliased by `PT5WallAdapter.WallEquation`). Then state
its possible squarefree-bad application to the existing native upper count.

## Source and mathematical mechanism (new source content, not new analysis)

* External file: `lefttosolve2/open-math-agents/proofs/oeis-a004432.lean`,
  path revision `f819bc658afbbdf8af8329decacc6335d1f13c9d`, namespace and
  exact theorem statement inspected at lines 6507–6540 of the fetched file.
* Local source: `verification/transport/WallCore.lean`,
  `PT5WallAdapter.lean`, `PT5NativeUpper.lean`, at local HEAD.
* Mechanism: exact arbitrary-split-root application. Translate the natural root
  `¬q|r`, `q|r²+d` into `t : ZMod q`, convert `(k:ZMod q) ≠ 0` into `q∤k`,
  convert prime `q % 2 = 1` into `2<q`, and use local `d≡3 (mod 8)`,
  squarefree and bad hypotheses. Give the Legendre sum-of-three squares input
  from local `ThreeSquares.sum_three_squares_nat_iff` (or the correct local
  consumer). Translate “no three distinct nonzero natural squares” to native
  positive odd representation. Do not assume these identifications merely by
  declaration names.

## Success

A source-pinned proof of the exact wall relation as a local `.lean` module or a
clearly isolated extraction from the same external revision, with all premise
translations compiled, endpoint positivity controls checked, and no axioms
beyond `propext`, `Classical.choice`, `Quot.sound`. Include its role as a wall
supplier only; never promote it to `LOneLower` or independent quaternion proof.

## Partial return

A compiled root/ZMod and witness/border adapter with one separately named missing
external theorem reference (not a custom axiom), or any small positive/negative
control proving a specific mismatch. Record local bad-to-nonzero-square
translation explicitly if it requires nontrivial sign/order reasoning.

## Stop conditions

Stop on one precise quantifier or domain mismatch not removable by exact casts;
on being unable to reproduce the theorem declaration at the stated pin; after
the call/time bound; or if the work becomes a 2,900-module rebuild. Do not turn
the output into another conditional target theorem, and do not start an L-one
variant under this card.
