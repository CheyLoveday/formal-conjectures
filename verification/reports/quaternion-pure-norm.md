# Pure-quaternion reduced-norm layer for the A343099 prime transport (d7, m7)

Direction d7. Not the boundary theorem. Two mathematical findings and two compiled,
axiom-clean Lean files (no `sorry`, no `axiom`, no `native_decide`), plus an
independent numerical audit of `source/prime-transport/PROOF.md` PT2-PT6.

* `PureNormForm.lean` (393 lines, 29 theorems): the pure-quaternion reduced-norm
  layer, the mod-8 obstruction, PT2's divisibility heart, PT3's parity and
  anticommutation lemmas, two adverse controls.
* `PT2Support.lean` (151 lines, 7 theorems, 1 def): PT2.2's box pigeonhole and size bound,
  and the `(alpha - r) * B = p * delta` transport interface.

Reproduce: `cd .ultramath/smx1yknwj/m7 && lean PureNormForm.lean && lean PT2Support.lean`
(imports: Mathlib.Algebra.Quaternion, Mathlib.Data.ZMod.Basic, Mathlib.Tactic.{Ring,NormNum,Push,Linarith}).

## Finding 1: the task's "integral PURE beta with N(beta)=p" is false; drop purity

`PROOF.md` PT2 correctly says only "integral quaternion beta with N(beta)=p". The
swarm problem text adds "pure", and that is unprovable: a pure integral quaternion
`q` has `normSq q = imI^2 + imJ^2 + imK^2`, a sum of three squares, and no integer
`== 7 (mod 8)` is a sum of three squares (squares mod 8 are 0,1,4).

Compiled:

* `re_eq_zero_iff_star_eq_neg : q.re = 0 <-> star q = -q`
* `normSq_eq_three_squares (h : q.re = 0) : normSq q = q.imI^2 + q.imJ^2 + q.imK^2`
* `not_three_squares_of_mod_eight_seven : x^2+y^2+z^2 = n -> n % 8 = 7 -> False`
* `no_pure_norm_of_mod_eight_seven (hp : p % 8 = 7) :
      not exists q : Quaternion Int, q.re = 0 and normSq q = p`
* `not_three_squares_four_mul_of_mod_eight_seven (hp : p % 8 = 7) :
      not exists x y z : Int, x^2+y^2+z^2 = 4*p`
  (this is the maximal-order case: pure elements of the Hurwitz order
  `Z[1,i,j,(1+i+j+k)/2]` are `x i+y j+z k + (i+j+k)/2`, whose norms are
  `(x^2+y^2+z^2)/4` with x,y,z odd, i.e. `4N` a three-square sum. So **no**
  choice of integral lattice gives a pure element of norm `p == 7 (mod 8)`.)
* `counterexample_187_7 : 187 = 2*3^2 + 13^2 and 3^2 % 7 = (-187) % 7 and
      3*7^2 <= 187 and not exists pure q with normSq q = 7`
  -- d=187 is squarefree `= 3 (mod 8)` and in the bad list; p=7, r=3; this is
  exactly the regime PT5 uses (`3p^2 <= d`).  PT2's beta there must be non-pure.

Positive side (numerics, all p <= 43): a pure integral norm-`p` element exists for
`p == 1,3,5 (mod 8)` and never for `p == 7 (mod 8)`.

## Finding 2: the transport's PT4/PT5 existentials need badness, not just d = 3 mod 8

`NoSmallSplit` (`4p^2 >= d`) and hence PT5 fail for squarefree `d = 3 (mod 8)`
that are not bad. Smallest instance is `PROOF.md`'s own negative control
`d = 59`: squarefree, `= 3 (mod 8)`, `p = 3`, `r = 1` (`r^2 = 1 = -59 mod 3`),
`4p^2 = 36 < 59 = d`; `59 = 1 + 9 + 49` has three distinct odd squares and
reduced forms `(1,1,15), (3,-1,5), (3,1,5)`, two of them strictly interior.
285 such violations for `d <= 2000`. So any Lean statement of NoSmallSplit must
carry `Bad d` (equivalently the repeated-absolute-coordinate hypothesis on
`alpha'`) in its hypotheses.  My `exists_pure_norm_two_anticommuting_of_not_pairwise`
below is the exact interface where that hypothesis is consumed.

## The compiled pure layer (statements)

Parity (PT3's "all coordinates of alpha' are odd and nonzero"):

* `pure_coords_odd (hq : q.re = 0) (h : normSq q % 8 = 3) :
      not 2 | q.imI and not 2 | q.imJ and not 2 | q.imK`
* `pure_coords_ne_zero` : same hypotheses, `q.imI != 0 and q.imJ != 0 and q.imK != 0`.

Anticommutation (PT3's norm-two `v`):

* `pure_mul_add_swap_re : (p*r + r*p).re = -2*(p.imI*r.imI + p.imJ*r.imJ + p.imK*r.imK)`
* `pure_mul_add_swap_im : (p*r + r*p).imI = 0 and ...imJ = 0 and ...imK = 0`
* `pure_anticomm_iff : p*r = -(r*p) <-> p.imI*r.imI + p.imJ*r.imJ + p.imK*r.imK = 0`
* `exists_pure_norm_two_anticommuting_of_repeated` : any one of
  `q.imI^2 = q.imJ^2`, `q.imI^2 = q.imK^2`, `q.imJ^2 = q.imK^2` yields
  `exists v, v.re = 0 and normSq v = 2 and v*q = -(q*v)` (v = e_i -+ e_j)
* `exists_pure_norm_two_anticommuting_of_not_pairwise` : same conclusion from
  `not (q.imI^2 != q.imJ^2 and q.imI^2 != q.imK^2 and q.imJ^2 != q.imK^2)`
  -- the form in which `A343099.ThreeSquares.not_pairwise_distinct_squares_of_bad`
  supplies badness.
* `ij_anticommutes (a b) : (i-j)*(a i+a j+b k) = -((a i+a j+b k)*(i-j))`  (PT1)
* `seed_normSq (a b) : normSq (a i+a j+b k) = 2a^2 + b^2`  (PT1)

PT2's divisibility heart (no purity of B assumed):

* `dvd_normSq_of_eigen (halpha : alpha.re = 0)
      (h : (alpha - r) * B = (p : Quaternion Int) * delta)
      (hcop : forall c : Int, p | r*c -> p | c) : p | normSq B`
  Proof: multiply by `star B`, use `B*star B = normSq B`, take real parts:
  `-r * normSq B = p * (delta*star B).re`, cancel `r` against `p`.
* `eigen_norm_eq_one_two_three` : with `0 < p`, `B != 0`, `normSq B < 4*p` and the
  above hypotheses, `normSq B = p or normSq B = 2*p or normSq B = 3*p`
  (PT2.2's conclusion).
* `eq_or_two_or_three_mul` : the underlying `p | N`, `0 < N < 4p` arithmetic.

## PT2.2 combinatorics and the transport interface (`PT2Support.lean`)

* `exists_box_collision (hS : Fintype.card S = p^2) (hm : p^2 < (m+1)^4)
      (f : (Fin 4 → ZMod p) → S) :
      exists v w : Fin 4 → Fin (m+1), v != w  and  f (v mod p) = f (w mod p)`
  -- PT2.2's pigeonhole.  Its only external input is PT2.1's `card = p^2` for the
  eigenline image.
* `boxDiff` / `boxDiff_ne_zero` / `normSq_boxDiff_le` : the difference quaternion of
  two distinct box points is nonzero with `normSq <= 4 m^2` (PT2.2's size bound).
* `exists_nonzero_normSq_le_of_collision` : the packaged form.
* `red` / `red_mul` : componentwise reduction `Quaternion Int -> Quaternion (ZMod p)`
  is multiplicative.
* `exists_int_of_red_eq_zero` / `exists_eigen_delta` : if the eigenline map
  `(alpha - r) * B` vanishes modulo `p`, then `(alpha - r) * B = (p : Quaternion Int) * delta`
  for an integral `delta` -- exactly the hypothesis `alpha*beta - r*beta = p*delta`
  that the transport layer (direction d5) consumes.
  Composed with the above, PT2.2 is closed modulo PT2.1:
  pigeonhole -> B -> `p | normSq B` (`dvd_normSq_of_eigen`) -> `normSq B in {p,2p,3p}`
  (`eigen_norm_eq_one_two_three`).

## Axiom audit (verbatim output)

    no_pure_norm_of_mod_eight_seven      : [propext, Classical.choice, Quot.sound]
    not_three_squares_four_mul_...       : [propext, Classical.choice, Quot.sound]
    counterexample_187_7                 : [propext, Classical.choice, Quot.sound]
    pure_coords_odd                      : [propext, Classical.choice, Quot.sound]
    pure_anticomm_iff                    : [propext, Quot.sound]
    exists_pure_norm_two_anticommuting_of_repeated : [propext, Quot.sound]
    dvd_normSq_of_eigen                  : [propext, Quot.sound]
    eigen_norm_eq_one_two_three          : [propext, Classical.choice, Quot.sound]
    ij_anticommutes                      : [propext, Quot.sound]
    noSmallSplit_needs_bad               : [propext, Classical.choice, Quot.sound]

    PT2Support.exists_box_collision      : [propext, Classical.choice, Quot.sound]
    PT2Support.boxDiff_ne_zero           : [propext, Classical.choice, Quot.sound]
    PT2Support.normSq_boxDiff_le         : [propext, Classical.choice, Quot.sound]
    PT2Support.red_mul                   : [propext, Quot.sound]
    PT2Support.exists_int_of_red_eq_zero : [propext, Classical.choice, Quot.sound]
    PT2Support.exists_eigen_delta        : [propext, Classical.choice, Quot.sound]

## Numerical audit of PT2-PT4 (audit_pt.py, audit2.py, audit3.py)

All squarefree `d = 3 mod 8`, `d <= 2000`, odd primes `p <= 43` with a nonzero
root of `-d` mod `p`:

* PT2 box/pigeonhole produced `B != 0` with `(alpha-r)B = 0 mod p` and
  `N B = k p`: `k = 1` in 757 pairs, `k = 2` in 24 pairs (so the norm-2
  normalisation is genuinely needed), `k = 3` not hit.
* PT3 held in all 781 pairs: `conj(B) alpha B / p` is integral, pure, of norm `d`,
  and all four coordinates are odd.
* PT4 held in all 75 pairs with bad `d` (repeated coordinate present):
  `G = conj(u) B v conj(B)` has `N G = 4p^2`, `alpha G = G alpha`,
  `G = (t, ka, ka, kb)` with integer `k`, `t^2 + k^2 d = 4p^2`, `k != 0`.
* PT5 (`3p^2 <= d`) has exactly 4 instances, all `|k| = 1` and `t^2 + d = 4p^2`:
  `(d,p,t,k) = (187,7,3,-1), (627,13,-7,-1), (1419,19,5,-1), (1947,23,-13,-1)`.

Complete bad list (`audit4.py`): the `d = 3 mod 8` with no three distinct positive
odd squares, for `d <= 100000`, are exactly 13:
`3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627`
(squarefree members: all but 27 and 99). Every prime factor of every one is
`= 1 or 3 (mod 8)`, i.e. PT1's PrimeSupport holds on the entire bad set; hence a
`d = 3 mod 8` with a prime factor `= 5,7 (mod 8)` is never bad (e.g. `35 = 1+9+25`).

## Remaining gaps (what this does NOT do)

1. PT2.1 (finite-field eigenline): `L_alpha - rI` has square `-2r(L_alpha - rI)`,
   image/coimage equal the two eigenspaces, each of dimension two, so the image has
   `p^2` elements. Not formalized here (owned by direction d1/m6).  This is the
   single missing input of PT2.2 as assembled in `PT2Support.lean`.
2. PT2.2 (box pigeonhole): the combinatorial and size parts are formalized
   (`exists_box_collision`, `boxDiff_ne_zero`, `normSq_boxDiff_le`); what is missing
   is only `Fintype.card (image of T) = p^2`, i.e. PT2.1.
3. PT2.3 (normalisation): the `k = 2` and `k = 3` divisions `B conj(delta)/2`,
   `B conj(delta)/3` preserving integrality and the eigenline. Not formalized.
4. PT3's integrality of `alpha' = conj(beta) alpha beta / p` and `alpha beta =
   beta alpha'` (the transport layer, direction d5/m3; my parity/anticommutation
   lemmas are the pure part it consumes).
5. PT4's `k != 0` mod-p argument (needs PT2.1's eigenspace split) and the
   centralizer cross-product (direction d3/m4).
6. PT5/PT6 (reduced-form boundary and the injective factor-pair count, direction
   d2/m5). Note item 2 of Finding 2: PT5 must carry `Bad d`.
7. The analytic cutoff and `OneSidedGauss`/`SquarefreeGauss` (directions d4/m8,
   d6/m2) -- untouched here.
