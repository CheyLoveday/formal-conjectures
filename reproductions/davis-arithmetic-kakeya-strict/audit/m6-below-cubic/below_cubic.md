# Below-cubic audit of the two cuts and the lifting interface

Direction d3 / member m6. Primary source: `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`. Line numbers below refer to the pinned 23,669-byte file. I did not read `REPORT.md`, `AUDIT.md`, `audit.md`, or `gap.md`, and did not run the author's code. This is an extension/obstruction analysis, not a certification of the whole qualitative theorem.

## Outcome

The two cuts give a stronger general-`h` inequality than the displayed source residual when the three projection entropies are retained. At `h=alpha` it recovers all saturation statements in one step. For `1<h<alpha`, however, the same inequalities have explicit non-saturated scalar feasible points.

More importantly, the cubic is used a second time. Even if a new argument below `alpha` independently restored `q=2`, `x_s=x_u=x_v=1`, and `y=h`, the conditional fiber would be strictly subextremal at the scale used in (12). Thus a new saturation identity for `q` alone cannot push the same Sections 3--5 mechanism below the cubic. The smallest local repair for the fiber step is an explicitly quantified improvement of the conditional projection bound in (7) from `b` to `a/h`; the exact missing amount is displayed below. Alternatively, one needs a new structure theorem applicable to subextremal fibers. Neither follows from the two cuts.

This is a precise obstruction to the attempted extension, not a universal impossibility theorem for other gadgets.

## External inputs (accepted only for this local analysis)

- **E5.1 (entropy machinery).** The extremal-sequence construction, moving available parameters, and conditional entropy inequality (2), including the limit `gamma downarrow h`, are as in `strict.md:24--50`. I use their conclusions but do not re-audit them here.
- **E5.2 (chain and recovery maps).** The three line entropies at `strict.md:54--70`, the recovery/decomposition maps at `strict.md:72--80` and `strict.md:92--110`, and the maximizing property of `q` are accepted as premises. My work starts by deriving scalar consequences of these maps.
- **E5.3 (later interface).** The typical-fiber cardinalities in (12), the prescribed-parameter structure (10), and the lifting/interpolation statements at `strict.md:237--298` are used only to identify which exponent premises they require. Their combinatorial proofs are outside this direction's verification claim.
- **E5.4 (entropy bounds).** For available `t`, `x_t<=1` in the limit, from (3). Also `0<=x_s,x_u,x_v<=1` after taking subsequential limits, and `q<=2`.

No input from the numerical supplement is used.

## R5.1: first cut with the projection entropy retained

Work on a maximizing subsequence and take further subsequences so all scalar quantities below converge. Errors are normalized as in the source and disappear in the displayed limits. Put

`d=h-1`, `F(h)=h^3-4h+2`, `rho=2-q`.

For a fixed nonzero small `lambda`, let

`Z_lambda=P_s(B)+lambda d(C)`, `z_lambda=lim H(Z_lambda)`.

From `H(B|Z_lambda)=2h-x_v-z_lambda` and the conditional entropy inequality followed by `gamma downarrow h` (`strict.md:72--89`),

`2h-x_v-z_lambda <= h(q-z_lambda)`.

Consequently the general first-cut bound is

```
z_lambda <= z_hat := (h q-2h+x_v)/d = (x_v-h rho)/d.       (G4)
```

Since `x_v<=1`, this implies the source's bound

`z_lambda <= z_0 := (1-h rho)/d`, with `z_0-z_hat=(1-x_v)/d>=0`.

The quantifiers are the same as for (4): each fixed nonzero small available coefficient, with witness translates chosen to avoid the bounded exceptional parameters. No endpoint sign of `F` has been used.

## R5.2: second cut and the refined residual

For fixed nonzero small `c`, put `Y_c=P_u(A)+c d(C)` and `y_c=lim H(Y_c)`. The exact conditional entropy and the maximizing value `Q=q` (`strict.md:92--103`) give the lower bound

`y_c >= L := h+q-x_u-x_v = h+2-rho-x_u-x_v`.               (GL)

For the upper bound, use the decomposition at `strict.md:105--110`, but apply (G4) rather than replacing `z_hat` by `z_0`. After `gamma downarrow h`,

`3h-x_s-x_v-y_c <= h(1+z_hat-y_c)`,

hence

```
y_c <= U := h z_hat/d + (x_s+x_v-2h)/d.                     (GU)
```

Combining (GL) and (GU) gives the new self-contained scalar inequality

```
F(h)+(2h-1)rho +(h-1)(1-x_s)
  +(h-1)^2(1-x_u)+h^2(1-x_v) <= 0.                          (GR)
```

Indeed, the left side is exactly `d^2(L-U)`. Equivalently,

```
(2h-1)rho <= -F(h) -(h-1)(1-x_s)
                  -(h-1)^2(1-x_u)-h^2(1-x_v).               (GR')
```

Dropping the three nonnegative deficit terms yields the necessary residual contained in the source's (5):

`(2h-1)rho <= -F(h)`.

### Endpoint classification

- If `h>alpha`, then `F(h)>0`, while `rho>=0` and all deficit terms are nonnegative. This contradicts (GR).
- If `h=alpha`, then `F(h)=0`, so (GR) forces `rho=0` and `x_s=x_u=x_v=1` simultaneously. Then `L=U=h`, hence `y_c=h`. This reproduces the saturation at `strict.md:116--125` without any numerical supplement.
- If `1<h<alpha`, then `F(h)<0`; (GR) only supplies an upper bound on `rho`. It does not force `rho=0`.

## R5.3: maximizing triples and coefficient variants

The choice of maximizing triple is optimal within this two-cut schema. If instead a triple has `Q=qbar<=q`, the first cut still uses the global supremum `q`, while (GL) becomes `y>=h+qbar-x_u-x_v`. Writing `S` for the left side of (GR), the conclusion is exactly

`S <= (h-1)^2(q-qbar)`.

Thus nonmaximizing triples only weaken (GR); the maximizing case `qbar=q` is strongest. A reversed/alternate chain has the same conclusion with renamed parameters if it attains `q`, and otherwise has the displayed additional slack.

For the one-`Z`, one-`Y` cuts, varying nonzero `lambda` and `c` produces instances of (G4) and (GL)--(GU), but the scalar bounds `z_hat,L,U` have no `lambda`- or `c`-dependent improvement. Therefore coefficient specialization alone gives no new single-cut saturation identity. This does **not** rule out joint gadgets using several `Y_c` simultaneously; those are not claimed to be exhausted.

## R5.4: an explicit non-saturated feasible scalar point below the cubic

At `h=3/2`, `F(h)=-5/8`, and the simplified residual permits `0<=rho<=5/16`. Choose

`rho=1/4`, `q=7/4`, `x_s=x_u=x_v=1`, `z=5/4`, `y=3/2`.

Then `z=z_hat=z_0`, and the second cut is

`5/4=L <= y=3/2 <= U=7/4`.

The refined residual is `-1/8<=0`. The immediate bounds `q<=x_u+x_v`, `h-x_v<=z<=2h-x_v`, `H(A|Y)>=0`, and `H(P_u(A)|Y)>=0` also hold. Hence the displayed cut algebra does not logically force `q=2` below `alpha`.

This is deliberately only a scalar counterexample to the inference `cuts => saturation`; it is **not** a constructed graph or a counterexample to Davis's theorem. Additional entropy inequalities could rule out realization by an extremal sequence.

## R5.5: exact inner-extremality obstruction

The conditional exponents implicit in (7) and (12) (`strict.md:139--157`, `strict.md:249--268`) are

`a_y=3h-x_s-x_v-y`, `b_hat=1+z_hat-y`, `b_0=1+z_0-y`.

A direct identity using (GU) is

`a_y-h b_hat = (h-1)(y-U) <= 0`.                              (GE)

Since `b_hat<=b_0`, also `a_y<=h b_0`. At scale `N=B_0^{b_0}`, the typical fiber has size exponent `a_y/b_0<=h`. It is extremal with the same exponent `h`, as required for the application of (10) at `strict.md:268`, only when `a_y=h b_0`.

The equality analysis of (GE) is exact:

```
a_y=h b_0  iff  x_v=1 and y=U.                                (EQ)
```

Indeed, `a_y<=h b_hat<=h b_0`; equality at the right end forces both inequalities to be equalities. The first is `x_v=1`, and the second is equality in the second conditional-entropy cut. If the sharper scale `b_hat` is used instead, the sole remaining scalar requirement is `y=U`. At `h=alpha`, saturation supplies these equalities. For `h<alpha`, the cuts do not.

## R5.6: even a new `q=2` proof would not suffice by itself

Suppose, solely to isolate the second use of the cubic, that some new argument below `alpha` proves all the source's saturated conclusions

`q=2`, `x_s=x_u=x_v=1`, `y=h`.

Then, exactly as at `strict.md:139--157`,

`a=2h-2`, `b=b_0=1+1/(h-1)-h=h(2-h)/(h-1)`,

but

```
h b-a = -F(h)/(h-1) > 0       (1<h<alpha).                   (GB)
```

So `a/b<h`: the conditional family is strictly subextremal at scale `B_0^b`, and (10) cannot be invoked for it as an extremal sequence. The equality `a=bh`, asserted at `strict.md:268`, is equivalent to `F(h)=0` in this saturated branch. This is independent of the earlier residual obstruction.

Equivalently, to run (12) with inner scale `B_0^{a/h}`, one would need the uniform conditional projection bounds

```
H(P_r(A)|Y) <= a/h+o(1)                                      (MISS)
```

for every available `r` in the same range as (7)/(12) (`r` outside `F cup {s,u}`, with the prescribed smaller height bound). The source instead supplies `b+o(1)`, and

`b-a/h = -F(h)/(h(h-1)) > 0` for `1<h<alpha`.

Thus (MISS), or a replacement for (10) that applies to the actual subextremal fiber while preserving the required output exponent, is the smallest local missing premise for this lifting gadget. It must hold uniformly under the later powers and restrictions. I did not find a derivation of either premise from (GR).

## R5.7: interpolation bottleneck (a target, not an extension theorem)

If a modified fiber argument did restore inner extremality and produced the six projection-sum bounds with exponent `a`, the source's injective six-evaluation map (`strict.md:277--298`) gives `5h<=6a`. In the saturated branch `a=2h-2`, this is `h>=12/7`, which is the source's contradiction.

More generally, inner extremality with `a=hb` and `b<5/6` would already contradict `5h<=6hb`. For the current saturated formula `b=h(2-h)/(h-1)`,

`6b-5=-(3h-5)(2h+1)/(h-1)`,

so `b<5/6` exactly when `h>5/3` (for `h>1`). This quantifies the possible benefit of a genuinely different fiber gadget. It gives no improvement by itself: for the current gadget, `a=hb` in the saturated branch forces the cubic, as (GB) shows.

## Issues and unresolved cases

- **I5.1 (extension-blocking, not a flaw in the cited endpoint proof).** Below `alpha`, (GR) permits non-saturated scalar values. No new lower bound on `q` or equality in the second cut is supplied by Sections 1--2.
- **I5.2 (extension-blocking, not a flaw in the cited endpoint proof).** Restoring `q=2` and the displayed (6)--(7) values would still leave `hb>a` below `alpha`, so the inner application of (10) loses its main premise.
- **I5.3 (unverified realization).** The scalar feasible point in R5.4 is not a graph realization. I make no claim that the full entropy system can be realized at `h=3/2`; proving that or ruling it out requires new input.
- **I5.4 (unexhausted alternatives).** Multi-`Y` gadgets, longer chains, different fiber arities, and a structure theorem for subextremal graphs are not ruled out. The obstruction is exact for the displayed one-`Z`/one-`Y` cuts and the displayed lifting scale.
- **I5.5 (coverage boundary).** E5.1--E5.3 remain external to this direction. In particular, this note does not independently certify the entropy type argument, the typicality construction, BSG/Petridis, or graph interpolation.

## Independent exact controls

`cuts_exact.py` uses SymPy only to check the scalar identities (G4)--(GE), the nonmaximizing-triple slack, both cubic identities, the interpolation factorization, and 12 rational feasibility checks for R5.4. It neither imports nor runs the author's code. `controls.out` records the successful run. These are algebra controls, not evidence that the graph theorem holds.

**Result for direction d3:** a refined general-`h` cut inequality with exact subsequential-limit quantifiers, and a precise two-stage obstruction to pushing the same mechanism below the cubic. No stronger finite exponent and no family tending to `1` is claimed.
