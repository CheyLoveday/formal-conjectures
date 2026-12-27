# Reserved-zero interpolation and the exact below-cubic margin

## Outcome and scope

This note gives a new conditional interpolation lemma for the repair routes (A)
and (B), including its exact quantitative losses and a converse showing when
changing arity cannot help. It does **not** prove the uniform projection bound
(A), the required subextremal dense-relation/structure input, or Green 37.
All scalar examples below are scalar controls only.

The accepted premises used from Davis are the graph notation, the projection
cap for an available parameter, persistence of that cap under Cartesian powers
and restriction, and the polynomial recovery idea in Section 5. The general-arity
injection and every displayed margin identity are proved here. Lean checks the
scalar identities and arity criteria in `BelowCubic.lean`; it does not formalize
the graph sequences or entropy arguments.

## 1. General-arity interpolation, with one node reserved at zero

Let `G` be a finite graph in a rational vector space, with at most one line of
each direction. Fix a positive integer `k` and distinct parameters
`0,t_1,...,t_k`. For independent lines `g_j=(a_j,d_j)`, `0<=j<k`, define

$$
f(z)=\sum_{j=0}^{k-1}z^j(a_j+zd_j).
$$

For a parameter `t`, the evaluation belongs to the `k`-term sumset

$$
S_t=\sum_{j=0}^{k-1}t^jP_t(G).
$$

At the reserved node zero, all terms with `j>=1` vanish, so

$$
f(0)=a_0=P_0(g_0),\qquad S_0=P_0(G).
$$

The polynomial has degree at most `k`, and its `k+1` evaluations at the distinct
nodes determine it. Its degree-`k` coefficient is `d_{k-1}`. Direction uniqueness
recovers `g_{k-1}`; subtracting its contribution and reading successively lower
coefficients recovers all the lines. Thus the evaluation map is injective on
`G^k`. This is the same recovery proof as in Davis Section 5, with `5` replaced
by `k`; no Vandermonde determinant estimate is needed.

Consequently, exactly at the finite-set level,

$$
|G|^k\le |P_0(G)|\prod_{i=1}^k|S_{t_i}|.
 \tag{Z}
$$

Without reserving zero, use `k+1` generic nodes and obtain instead

$$
|G|^k\le\prod_{i=1}^{k+1}|S_{t_i}|.
 \tag{G}
$$

These formulas also allow nonuniform output bounds; no symmetrization is needed
until logarithms are taken.

## 2. Exponent and loss accounting

Work on one final common Cartesian-power subgraph and at one common scale `M`.
Suppose its size is `M^{g_k+o(1)}`, zero is available, and

$$
|P_0(G)|\le M^{1+o(1)},\qquad
|S_{t_i}|\le M^{s_{k,i}+o(1)}
$$

uniformly for the selected generic nodes. Then (Z) gives

$$
k g_k\le 1+\sum_{i=1}^k s_{k,i}+o(1).
 \tag{Z-exp}
$$

The all-generic version is `k g_k<=sum_{i=1}^{k+1}s_{k,i}+o(1)`.
A fixed positive margin in the opposite inequality gives a contradiction along
the subsequence; a margin tending to zero does not.

For a symmetric model, write `g_k=h-eta_k` and `s_{k,i}<=s+delta_k`. Reserving
zero uses `k` generic lifts and yields

$$
k(h-eta_k)\le 1+k(s+delta_k)+o(1),
$$

so the required strict margin is

$$
M_k^{0}=k(h-s-eta_k-delta_k)-1>0.
 \tag{Z-margin}
$$

The all-generic architecture uses `k+1` generic lifts and has margin
`k(h-s-eta_k-delta_k)-(s+delta_k)`. At zero loss, reserving zero is exactly
better when `s>1`, since the difference of the two margins is `s-1`. The two
architectures' actual `eta_k,delta_k` must of course be computed separately.

In particular, if `s<g` and there are no losses, some finite `k` works:
reserved zero requires `k(g-s)>1`, while all-generic interpolation requires
`k(g-s)>s`. Conversely, if `s>=g`, no arity gives a strict reserved-zero
margin. With all-generic nodes and `g>=0`, no arity helps in that case either.
This is an exact scalar converse, not a graph counterexample.

## 3. Consequence for repairs (A) and (B)

In the independently saturated branch considered in the bottleneck,

$$
a=2h-2.
$$

If repair (A), or a route-(B) structure theorem, supplies generic lifted
sumsets with outer exponent `a`, then reserved-zero interpolation gives

$$
k(h-eta_k)\le1+k(a+delta_k)+o(1)
$$

and hence

$$
M_k^0=k(2-h-eta_k-delta_k)-1.
 \tag{A-margin}
$$

At zero loss these include

$$
M_4^0=7-4h,\qquad M_5^0=9-5h.
$$

Thus four generic lifts plus the reserved zero node suffice at
`h=alpha<7/4`; Davis's original six-generic-evaluation step has the smaller
margin `12-7h` and uses five recovered lines. More generally, with constant
losses `eta,delta`, some finite arity has positive reserved-zero margin if
`2-h-eta-delta>0`. If that slope is nonpositive, no arity has positive margin.
The all-generic saturated margin recorded in `BelowCubic.lean` is

$$
M_k=2(k+1)-(k+2)h-k eta_k-(k+1)delta_k.
$$

For the same five-term structure used in the source, the reserved-zero option
with `k=5` therefore has the defective budget

$$
5(eta_5+delta_5)<9-5h,
$$

with `eta_5` measured after five generic lifts. This replaces the
six-generic-evaluation budget `5 eta+6 delta<12-7h`; the two retention losses
belong to different lifting loops and must not be identified without recomputing
them.

For a general route-(B) output exponent `s`, the exact missing quantitative
bridge is now:

> For one fixed `k`, prove the prescribed `k`-term sumset bound on every
> required full-exponent inner restriction/power, lift it through `k` generic
> outer fibers, and retain a common outer graph so that
> `s<h-eta_k-delta_k-1/k` uniformly. Reserve zero and all required parameters
> within the same smaller-height regime.

If a lossless structure theorem gives `s` strictly below the final retained
exponent, a sufficiently large fixed `k` therefore suffices. If `s` is at least
that exponent, changing arity alone cannot repair the argument.

Under the additional saturation hypothesis `a=2h-2`, a uniform positive margin
(A-margin) also gives a valid induction route below the cubic. Indeed, suppose
one is proving `h<beta` under `h>=beta`, with Davis's known `h<alpha` available.
Four generic lifts at zero loss force `h>=7/4`, contradicting `h<alpha<7/4`.
With losses, the same route works whenever `7-4h-4eta_4-4delta_4` has a fixed
positive lower bound on the assumed range. This is a conditional route only:
the required below-cubic fiber/structure input has not been proved here.

## 4. Quantifier checklist and first remaining obligation

1. Fix `k` before the graph-sequence and `o(1)` limits. A separate finite `k`
   may be used for each assumed exponent range, but it cannot vary with the
   graph index.
2. Keep zero available and reserve it. The initial extremal sequence can be
   chosen with empty exceptional set; subsequently add the selected generic
   parameters, not zero, to the bounded exception list.
3. Select the `k` generic parameters distinctly and within the same prescribed
   smaller-height bound. Any inner Cartesian powers must be matched by outer
   powers, exactly as in source (12).
4. The final inequality uses one common graph and scale. Earlier sumset and
   projection bounds must persist under all later powers and restrictions.
5. `eta_k` includes the full outer-fiber retention loss after all `k` generic
   lifts, and `delta_k` includes every inner structure and lifting loss. Both
   must be uniform at the fixed `k`; exceptional fibers cannot be discarded
   unless their effect is included in these numbers.
6. A strictly positive constant margin is necessary to absorb the remaining
   `o(1)` terms. The scalar converse shows that no interpolation-only repair
   survives when the output exponent reaches the retained graph exponent.

**First remaining obligation.** Prove the hereditary subextremal dense-relation
or structure input needed for a prescribed `k`-term sumset bound, and transport
it through the conditional fibers with `M_k^0>0` (or the analogous all-generic
margin). Nothing in the scalar algebra supplies that input.

## 5. Verification

Run from this member directory:

```bash
python3 controls.py
lean BelowCubic.lean
```

`controls.py` checks the source-scale identities, general margin factorizations,
minimal-arity examples, the exact reserved-zero comparisons, loss boundaries,
and finite reserved-zero injections for `k=1,...,4` on a three-line graph.
Those finite injections are controls only; Section 1 contains the universal
proof. `BelowCubic.lean` checks the real-algebra identities, the existence and
no-arity criteria, and the lossy margin formulas with no added axioms.
