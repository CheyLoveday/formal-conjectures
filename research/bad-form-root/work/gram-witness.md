# Primitive Gram lifts: compiled witness and route obstruction

Origin: `.ultramath/smx1s9efi/m2/InteriorDistinct.lean`; integrated as
`A343099/GramWitness.lean`.

## Conditional construction proved

`A343099.Distinct.witness_of_primitive_cross` says: given a strictly
interior reduced primitive `F=(a,b,c)` of discriminant `-n`, and integer `u,w`
with `|u|²=2a`, `u·w=b`, `|w|²=2c` whose cross product is primitive, three
pairwise distinct positive odd squares sum to `n`.

The proof is direct: `|u×w|²=4ac-b²=n` by Lagrange. A repeated coordinate gives
a norm-2 integer `e` orthogonal to `u×w`. Primitivity/saturation expresses
`e=su+tw`, so `q_F(s,t)=1`. Strict interior gives `a>1`, contradicting the
reduced-form minimum bound. Conversely, `q_F(s,t)=1` makes that norm-2 vector
orthogonal, giving a repeat. This establishes the repeat/value-one dictionary;
then sort the distinct odd absolute coordinates.

This is not a witness for an arbitrary interior form because the primitive Gram
lift is itself an existence input. A raw Gram pair need not span the saturated
complement.

## Independently replayed negative certificates

`python3 .ultramath/smx1s9efi/m2/certs.py` returned:

- `n=171`, `(5,3,9)` and `(5,-3,9)`: 48 Gram pairs, zero primitive cross
  products;
- `n=219`, `(5,1,11)`: zero Gram pairs;
- `n=291`, `(5,3,15)`: zero Gram pairs;
- `n=323`, `(3,1,27)`: zero Gram pairs;
- `n=59,83,107`: all 48 Gram pairs had primitive cross products, giving
  respectively `(1,3,7)`, `(3,5,7)`, `(1,5,9)`.

These verify the per-form obstruction at the named cases. Wider numerical
ranges and percentages in the agent's prose were not independently replayed
and remain unverified evidence, not proof.

## Verification and remaining goal

The originating Lean file compiled in 4.09 s with only the standard axioms.
Integrated `make check` exited 0 in 6.52 s; all new printed axioms were only
`propext`, `Classical.choice`, `Quot.sound`. Log:
`.scratch/gram-witness-check.log`.

No general `InteriorRepWitness`, class realization, or universal bad upper bound
has been proved. The remaining requirement is a class-number/global
representation argument rather than an unconditional per-form Gram lift.
