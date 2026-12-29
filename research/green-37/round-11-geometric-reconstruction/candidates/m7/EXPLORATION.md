# Exploratory only (m7 / d8) — not used in the theorem

These are bounded stochastic searches on `F_5^2` lines `g_v=(a(v),v)` with
all 24 nonzero directions and base map `a: F_5^2\{0}->F_5^2` arbitrary.
They are **not exhaustive**, **not certificates**, and have no role in
`THEOREM.md`.

1. `anneal.py 5 45 0` found a state with `|P_0|=|P_1|=|P_2|=7` and
   `|G|=24`, so `h=log24/log7=1.633196595 > 3/2`.  This shows arbitrary
   nonlinear base maps can violate the linear/product-box projection-rank
   bound and the naive product inequality `|G|^2 <= |P_0||P_1||P_2|`.
   However the fibres are uneven; exact chain evaluation found best
   `q=1.3807`, `y=1.0229`, `x_s=0.5556`, `x_u=0.8538`, `x_v=0.6127`, so
   Sat scalars fail by a wide margin.  It also has `|P_3|=18`, `|P_4|=16`,
   failing outer caps at slopes 3 and 4.
2. `search_uniform.py 5 40 8 0` found a state with `|P_0|=|P_1|=|P_2|=8`,
   fibre distribution `{2:1,3:6,4:1}` for each, `|G|=24`, so
   `h=log24/log8=1.528320833 > 3/2`.  Exact chain evaluation best found
   `s=2,u=0,v=1,r=1,c=2` giving `q=1.8763`, `y=1.5336`, `x_s=0.9735`,
   `x_u=0.9915`, `x_v=0.9749`, `H(Z,W)/log8=2.3239 > cap 2.2197`,
   `w=0.2871`; but `q<2`, `x` not 1, exact uniform fibres absent, and
   slopes 3,4 have sizes 14 and 17 (outer caps fail).  Not a counterexample.

Conclusion: arbitrary finite-field base maps are strictly outside the proved
diagonal product-box regime; extending the exclusion to them is a concrete
open frontier, and no claim is made there.  The saved exploratory files are
`anneal_p5_k24.txt`, `uniform_p5_M8_k24.txt` and the listed scripts/outputs.

## Explicit warning

No finite experiment in this directory is presented as a Green-37 counterexample
or as a proof of the uniform cap.

## m2-locus rational box comparison (exploratory finite enumeration)

The balanced rational box in the m2 nonlinear locus (`m3/d4 f6` and `m8/d1
f13`) was evaluated with its genuine chain at `s=0,u=v=1,r=2,c=1`; script
`m2_locus_box_fast.py`, output `m2_locus_box_fast.out` (empty stderr):

* `L=2`: 480 walks; `q=1.848966`, `y=1.456748`, `x_s=0.984567`,
  `x_u=1.253176`, `x_v=1.222312`, `H(Z,W)/logM=1.810056`, `w=0.416667`.
* `L=3`: 28,125 walks; `q=1.844003`, `y=1.510228`, `x_s=0.986972`,
  `x_u=1.153005`, `x_v=1.125296`, `H(Z,W)/logM=1.919288`, `w=0.411929`.
* `L=4`: 504,960 walks; `q=1.857553`, `y=1.531336`, `x_s=0.990030`,
  `x_u=1.120853`, `x_v=1.096553`, `H(Z,W)/logM=1.936330`, `w=0.431896`.

Support exponents of this box are the m3/d4 f6 sharpness values
`|G|=Theta(L^6)`, `|P_0|=Theta(L^4)`, `|P_1|=Theta(L^4)`,
`|P_2|=Theta(L^4)`, so `h=3/2` and three-slope outer caps hold.  The finite
entropies appear to approach the same boundary values
`x_s,x_u,x_v->1`, `q->2`, `y->3/2`, `H(Z,W)/logM->2`, `w->1/2`, which would
again satisfy the target cap at h=3/2 with margin 1/6, but the entropy-limit
proof was not completed here and these finite values are **not** a theorem or
a full-premise counterexample.  It is retained as a comparison showing that
nonlinear parameterization can meet the scalar Sat(3/2) boundary where the
linear product-box `u=v` branch is forced to h=2.  Slopes outside {0,1,2} are
injective on the whole m2 locus (m3/d4 f6, m8/d1 f13), so outer caps fail
there and moving height/global q remain absent.
