# Affine-grid conditional repair and a sharp finite-slope countercontrol

## Status and scope

This note gives (i) a self-contained structure theorem for subextremal fibers with an affine-grid envelope, including its lifted interpolation inequality and all height losses, and (ii) an explicit rational graph/distribution at `h=3/2` for which repair (A) fails although the saturated fiber formulas and the cardinality shapes in source (12) hold for three good outer slopes.

This is **not** a solution of the general below-cubic obstruction. The affine-grid envelope is a new hypothesis, not a consequence of Davis's Sections 1--5. The explicit example does not have the unbounded available-height outer projection cap and is not a realization of the three-line chain. No finite graph exponent stronger than Davis's and no family `beta_j -> 1` is claimed.

The accepted inputs from `source/strict.md` are the typical-fiber/lifting format (12), the full outer lift preceding (11), and the six-evaluation injection in Section 5. The direct-sum and grid-sum calculations below are proved here.

## 1. A subextremal structure theorem with quantitative losses

Write `[N]={1,...,N}`. A nondegenerate rational affine grid is
`Q=c+L([N_1] x ... x [N_d])`, where `c` is a rational vector and `L` is a rational linear map that is injective on the parameter box. Thus `|Q|=prod_i N_i`. Its dimension `d` and side lengths are part of the data. Without nondegeneracy, replace `|Q|` everywhere below by the parameter-box size `prod_i N_i`.

For rational `w=p/q` in lowest terms, define

```
C_w = 1 + q^4 (1+|w|+|w|^2+|w|^3+|w|^4).                         (C)
```

If `H=max(|p|,q)` is the ordinary height, then `C_w <= 6H^8`.

**Lemma 1 (grid envelope implies prescribed-parameter structure).**
Let `E` be a finite set contained in a rational affine grid `Q`, and let `P_w` be any rational affine-linear map on the ambient space. Then, with independent choices in the sum,

```
|sum_{j=0}^4 w^j P_w(E)| <= C_w^d |Q|.                            (1)
```

The same bound applies to every subset of `E`.

If the ambient field is finite and `E=Q` is a full affine subspace, the conclusion is exact with no constant: `P_w(Q)` is an affine subspace, every nonzero dilation preserves its linear part, and summing five copies preserves that linear part. Hence the five-term sum has size exactly `|P_w(Q)|`, regardless of `w`. This finite-field affine version has no height or tensoring loss.

**Proof.** It suffices to take `E=Q`. For each coordinate `ell`, put

```
T_ell = {sum_{j=0}^4 w^j n_j : n_0,...,n_4 in [N_ell]}.
```

Every element of `T_ell` lies in `q^(-4) Z`. Its largest and smallest values differ by at most
`(sum_j |w|^j)(N_ell-1)`, so

```
|T_ell| <= q^4 (sum_j |w|^j)(N_ell-1)+1 <= C_w N_ell.
```

After an affine translation, the required sumset is contained in a linear image of
`T_1 x ... x T_d`. Its cardinality is at most the product of the displayed bounds, which is `C_w^d |Q|`. Restriction only decreases the left side. `square`

In particular, no assumption `|E|=|P_w(E)|^h` is used. If `|E|=B^{a+o(1)}`, define the additive envelope and height losses at scale `B` by

```
eta = limsup log(|Q|/|E|)/log B,
delta = limsup d log C_w/log B.                                   (2)
```

Then Lemma 1 gives the output bound `B^{a+eta+delta+o(1)}`. In particular it gives the required exponent `a+o(1)` precisely when `eta=delta=0`. A sufficient height condition is

```
log(|Q|/|E|)=o(log B),     d(1+log ht(w))=o(log B).               (3)
```

For fixed `w` and fixed dimension, the height half of (3) is automatic as `B -> infinity`; the full-exponent envelope condition is still required. For Cartesian powers with fixed base side length, `d log C_w/log B` can instead have a positive limit; tensoring alone does not erase this loss.

### Full outer lift and interpolation

Assume the usual (12)-type fiber data at scale `B`:

```
|E|=B^{a+o(1)},       |P_u(E)|=B^{1+o(1)},
|E_x|<=B^{a-1+o(1)},  |{g in G^m:P_u(g)=x}|>=B^{h-1+o(1)}
```

for the relevant images `x`, together with the outer size `|G^m|=B^{h+o(1)}`. Apply Lemma 1 at `w=u` and put `U=P_u(E)`. Taking **all** outer lines above `U` gives a graph `tilde G` of size `B^{h+o(1)}` and

```
|sum_{j=0}^4 u^j P_u(tilde G)|
   = |sum_{j=0}^4 u^j U|
  <= B^{a+eta+delta+o(1)}.                                         (4)
```

Thus inner extremality `a=bh` is unnecessary for this lifting step.

Suppose this envelope hypothesis and the (12)-type data persist through six applications, with distinct `u_i` and additive errors `epsilon_i=eta_i+delta_i`. The accepted six-evaluation injection then yields, in normalized exponents,

```
5h <= 6a + sum_{i=1}^6 epsilon_i.                                  (5)
```

In the isolated saturated branch `a=2h-2`, a contradiction follows whenever

```
sum_i epsilon_i < 12-7h.                                           (6)
```

In particular, zero envelope/height losses recover the source's contradiction for every `h<12/7`, without using `a=bh`. This is the net downstream inequality supplied by the conditional structure theorem. Sixfold persistence, distinct available parameters, and the outer (12)-type fiber bounds remain essential premises.

## 2. The linear kernel invariant delimiting this class

The following elementary calculation controls every linear or affine-grid model.

**Lemma 2 (independence of projection kernels).** Let `L` be a finite-dimensional vector space, let `A,D` be linear maps on `L`, and suppose `D` is injective. For distinct finite parameters `r`, put `K_r=ker(A+rD)`. Then the subspaces `K_r` are independent, and hence `sum_r dim K_r <= dim L`.

**Proof.** Take a minimal nonempty relation `sum_{r in I} k_r=0`, with `k_r in K_r`. Minimality and injectivity of `D` imply that the vectors `y_r=Dk_r` have exactly one independent relation among their proper subcollections, so their span has dimension `|I|-1`. On the other hand, applying `D` and `A` to the relation gives

```
sum_r y_r=0,       sum_r r y_r=0.
```

These coefficient sequences are independent because the `r` are distinct. Thus the span has dimension at most `|I|-2`, a contradiction. `square`

For the rank conclusions below, a nondegenerate linear/affine graph model includes the requirement that the linear part of `D` be injective on the model space. For a full affine support this is exactly distinctness of directions; for a fixed rational box model it follows for sufficiently large boxes. Lemma 1 itself does not need this injectivity.

### Outer graphs

If `q` projections have rank at most `p` on an `n`-dimensional model, Lemma 2 gives `q(n-p)<=n`. For a fixed rational linear map `P`, elementary lattice fiber counting (for example, after Smith normalization) gives `|P([N]^n)|=N^{rank(P)+o(1)}`; constants may depend on `P`, so for moving parameters we take each fixed finite slope set first and then pass to the grid limit. If the normalized graph exponent is `h=n/p`, then

```
h <= q/(q-1).                                                       (7)
```

Consequently a fixed linear model, or a fixed-slope-then-box-limit rational grid model, cannot realize an extremal sequence with constant `h>1` and arbitrarily many available slopes. This is the precise reason that the unbounded-height premise cannot be added to the finite example below.

### Conditional fibers

Now suppose the conditional model has normalized dimension `a>=1`, the distinguished projection has normalized rank `1`, and `q` other projections have normalized rank at most `b`. Dimensions are divided by one common positive unit; after tensoring and taking limits, the same display holds for real exponent limits with the usual vanishing errors. Including the distinguished kernel in Lemma 2 gives

```
(a-1)+q(a-b) <= a,      hence       q(a-b) <= 1.                    (8)
```

This has two consequences.

1. If repair (A) held on such an affine fiber, then `b=a/h<a`, so (8) would bound the number of available slopes by `h/(a(h-1))`. In the saturated branch `a=2h-2`, this is `h/(2(h-1)^2)`. Thus nondegenerate affine fibers with unboundedly many available slopes cannot satisfy (A); any general proof of (A) must use nonlinear information.
2. Already the source cap `b=b_0` is impossible for sufficiently many slopes when `a>b_0`. In the saturated branch,

```
a-b_0 = (3(h-1)^2-1)/(h-1).
```

So the conditional cap itself bounds `q` when `h>1+1/sqrt(3)`. When `h<=1+1/sqrt(3)`, the cap is weak enough to permit full-rank conditional projections. The next section realizes this case at `h=3/2`.

These are linear-support obstructions, not scalar counterexamples and not assertions about arbitrary nonlinear graph sequences.

## 3. Exact graph realization at `h=3/2`, with named missing premises

Take ambient coordinate space `Q^3`, let `x=(x_1,x_2) in [N]^2`, `z in [N]`, and define lines `g(x,z)=(a,d)` by

```
a=(x_1,x_2,0),
d=(-x_1,-x_2/2,z-x_1-x_2).                                         (9)
```

The direction map is injective, so `G_N={g(x,z)}` is a graph with `N^3` lines. Put `B=N^2`, `h=3/2`, and `u=0` temporarily. Then

```
P_r(g)=((1-r)x_1,(1-r/2)x_2,r(z-x_1-x_2)).                        (10)
```

The determinant of this linear map is `r(1-r)(1-r/2)`. For every `r notin {0,1,2}`, `P_r` is injective on `G_N`, so its image has size `N^3`. At the three good slopes,

```
|P_0(G_N)|=N^2,     |P_1(G_N)|=|P_2(G_N)|=N(2N-1).                 (11)
```

For the count at `r=1`, an output is determined by `x_2` and the integer `k=z-x_1 in {-(N-1),...,N-1}`; all `N(2N-1)` such pairs occur. The count at `r=2` is analogous. Thus this is a sharp three-slope linear model: its outer exponent is `3/2=3/(3-1)`.

Let `t` be uniform on `[N]^2`, independently of `(x,z)`, and let `A` be uniform on `G_N`. Define `Y=(z,t)`. Conditional on `Y`, only `x` varies. For **every** rational `r`, the map `x -> P_r(g(x,z))` is injective: if `r notin {1,2}`, its first two coordinates recover `x`; at `r=1` or `2`, the remaining two coordinates recover `x`. Consequently, with entropies normalized by `log B=2 log N`,

```
H(A)=H(Y)=3/2,  H(A|Y)=1,
H(P_0(A)|Y)=1,  H(P_r(A)|Y)=1   for every r.                       (12)
```

Also `P_0(A)` is independent of `Y`, and `H(P_0(A),Y)=5/2=h+1`. These are exact finite entropies, not scalar assignments.

The saturated formulas give `a=2h-2=1`, `b_0=1+1/(h-1)-h=3/2`, and `a/h=2/3`. Every conditional family `E_z={g(x,z):x in [N]^2}` therefore has all the first three cardinality shapes in (12), with projection cap `b_0`, but

```
|P_r(E_z)|=N^2=B^1 >> B^{2/3}.
```

So repair (A) fails by a factor `B^{1/3}`, uniformly in `r` and `N`. The fourth shape also holds at `u=0`: every outer `P_0`-fiber has exactly `N=B^{1/2}=B^{h-1}` lines, while every fiber inside `E_z` is a singleton.

To see that repair (B), rather than extremality, works for these subextremal fibers, shear every line to `(a-d,d)`. The new projections satisfy `P_t^{new}=P_{t-1}`, so the distinguished parameter is now the nonzero value `u=1`; the good outer slopes are `{1,2,3}`. For `U=P_1^{new}(E_z)={(x_1,x_2,0):x in [N]^2}`,

```
sum_{j=0}^4 1^j U = U+U+U+U+U,   |U+U+U+U+U|=(5N-4)^2 <= 25N^2=25B^a.   (13)
```

All outer `P_1^{new}`-fibers still have size `N`. Hence the full lift gives a graph of size `B^h` and prescribed-sum size at most `25B^a`, exactly the required (11)-type conclusion with vanishing logarithmic loss. No identity `a=b_0 h` holds (`1 != (3/2)(3/2)`).

**Named limitations.** This example matches the saturated conditional entropies and (12) cardinalities, and it has an outer scale with three good slopes. It does **not** match:

* source (3)'s projection cap for all available parameters of unbounded height—every slope outside `{0,1,2}` before the shear is injective;
* the construction of `A,Y` from the maximizing three-line chain, or the associated `B,C,D` recovery maps.

It is therefore a graph/distribution countercontrol for the conditional repair interface, not a counterexample to Davis's theorem or to (A) under all source premises. Equation (7) explains why unbounded available height rules out this entire linear model class when `h>1`.

## 4. Exact remaining obligation

To use Lemma 1 in Davis's actual proof, one must prove, uniformly for the selected `Y`-fibers and through all six outer restrictions/powers, either an affine-grid envelope with errors satisfying (6), or a different bound on the same independent-dilate sumset. The linear kernel identity (8) cannot simply be applied to nonlinear supports.

Equivalently, the first missing nonlinear bridge is a quantitative replacement for kernel independence strong enough to force either the uniform projection bound (A) or a prescribed-sum structure bound with total loss below `12-7h`. The explicit model shows why a finite collection of good outer slopes and the (12) cardinalities alone do not force (A), while an affine-grid sum structure can already repair the lifting step.

## 5. Runnable controls

`python3 controls.py` uses exact rational arithmetic. It checks uniqueness of directions, all displayed outer projection sizes for `N=2,3,4,5`, conditional injectivity at positive and negative test slopes, outer fiber sizes, the sheared nonzero-parameter identity (13), and additional affine-grid sum controls. Output is in `controls.out`; `python3 -m py_compile controls.py` also passes. These finite computations are controls, not universal proofs. The universal claims above are the direct proofs of Lemmas 1--2 and the displayed algebraic calculations.
