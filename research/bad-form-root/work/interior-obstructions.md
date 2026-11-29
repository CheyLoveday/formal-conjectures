# Interior parity and frame obstructions: review receipt

Origins: `.ultramath/smx1s9efi/m1/{Parity,Obstruction}.lean` and
`.ultramath/smx1s9efi/m3/FrameObstruction.lean`. Integrated as
`A343099/InteriorParity.lean`, `GramObstruction.lean`, and
`FrameObstruction.lean`.

## Parity proved

`A343099.Audit.interior_filter_card_even` proves the strictly interior
count is even for `n ≡ 3 (mod 8)`. The mirror `(a,b,c) ↦ (a,-b,c)` preserves
strict interiority and has no fixed point, because `b=0` would make `n=4ac`.
A fixed-point-free sign-flipping involution over forms of positive and negative
middle coefficient splits the finite set into equal halves. Thus the count is
never one. This is independent of any unproved Gauss formula.

The same member kernel-proves that `(5,1,11)` is strictly interior at `n=219`
while no integer `u,w` satisfy `|u|²=10`, `|w|²=22`, `u·w=1` (`no_gram_pair_219`).
Boxes of bounded coordinates and ordinary kernel `decide` establish the finite
certificate. It refutes that per-form lift only, not the target.

## Modular frame obstruction proved

`A343099.Refute.no_primitiveFrame_of_mod3` assumes `a≡2` and
`b≡c≡0 (mod 3)` and proves no Gram frame has primitive cross product.
Over ZMod 3, `u·u=1`, `w·w=0`, `u·w=0` imply `w=0`: if `w` had all nonzero
entries, `u` would have exactly one nonzero entry, contradicting their zero dot
product. Once `w=0`, the cross product vanishes. A separate decision example
shows the variant with `u·u=2` is false; the congruence is not overgeneralized.
At `n=171`, `(5,3,9)` satisfies the hypotheses, agreeing with the replayed
48-pair/no-primitive-cross certificate. The module also gives the valid
`171=1²+7²+11²`, showing this is a construction obstruction, not a false target.

## Checks and boundary

The four original modules compiled in dependency order in 10.08 s. Integrated
`make check` passed in 2.20 s with only `propext`, `Classical.choice`, and
`Quot.sound` in the audited declarations. Log:
`.scratch/interior-obstructions-check.log`.

Large external scan statistics, global coverage claims, and the original OEIS
list do not add proof content here. `InteriorRepWitness` remains open.
