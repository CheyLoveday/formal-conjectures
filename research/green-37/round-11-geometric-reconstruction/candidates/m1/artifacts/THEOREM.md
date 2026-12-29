# Nonlinear algebraic projection-rank budget over finite fields

Member m1 (Flash 1), swarm smy7zdvbv, direction d16.

## Scope and status

This is a bounded algebraic/geometric theorem for **bounded-degree polynomial
families over finite fields**. It extends the round-02 sharp linear
finite-field obstruction (`q/(q-1)`) from linear subspaces to nonlinear
polynomial maps of fixed degree, and it applies directly to the Round-10
nonlinear saturated family, explaining quantitatively why its `P_2` exponent
is `4/3`.

It does **not** prove the Green-37 rational joint cap, does **not** construct
an exact full-premise counterexample, and does **not** exclude arbitrary
rational growing-height graphs or degree-growing families. No finite-field
model is presented as a Green-37 counterexample. The scope boundary is
recorded in Section 6.

## 1. Objects

Fix integers `n,m,D >= 1`. For a prime `p > D`, let

```
a_p, d_p : F_p^n -> F_p^m
```

be polynomial maps of total degree at most `D` (coefficients may depend on
`p`). Defin

```
G_p = { g_p(z) = (a_p(z), d_p(z)) : z in F_p^n }
```

and, for `t in F_p`,

```
P_t(z) = a_p(z) + t d_p(z).
```

Assume:

* **(H1, direction uniqueness)** `d_p` is injective on `F_p^n` (so the lines
  `g_p(z)` have pairwise distinct directions);
* **(H2, generic injectivity)** over the rational function field
  `K_p = F_p(x_1,...,x_n)`, the Jacobian `D d_p` has rank `n`.
  (For large `p` this is automatic from H1 by the value-set bound Lemma 2;
  it is also verified directly in every example below.)

For a rational slope `t = r/s` with `p \nmid s`, write `t` also for its
reduction in `F_p`. Define

```
r_t(p) = rank_{K_p} D P_t  = rank_{K_p} (D a_p + t D d_p),
corank_t(p) = n - r_t(p).
```

Here `K_p = F_p(x_1,...,x_n)`; if one uses the algebraic closure
`\overline{F_p(x)}`, the rank is identical. Under `p > D^n` the Jacobian rank
equals the generic rank of the map, but the proof of Lemma 1 below uses only
the function-field rank.

## 2. The nonlinear corank budget

### Lemma 1 (differential corank budget)

For every finite set `T` of distinct elements of `F_p`,

```
    sum_{t in T} corank_t(p)  <=  n.                    (1)
```

Equivalently,

```
    sum_{t in T} r_t(p)  >=  (|T|-1) n.                 (2)
```

**Proof.** Put `A = D a_p`, `B = D d_p` over `K_p`. By H2, `B : K_p^n ->
K_p^m` is injective. Let `W = B(K_p^n)`, an `n`-dimensional subspace of
`K_p^m`, and define the `K_p`-linear map

```
    L = A circ B^{-1} : W -> K_p^m.
```

For `t in F_p`,

```
    D P_t = A + t B = (L + t I) circ B,
```

so, since `B` is injective,

```
    ker(D P_t) = B^{-1}( E_t ),   E_t := { w in W : L w = -t w }.
```

Thus `dim E_t = n - r_t(p)`. If `t_1,...,t_k` are distinct and
`w_i in E_{t_i}` satisfy a minimal non-trivial linear relation
`sum_i w_i = 0`, then applying `L` gives `sum_i t_i w_i = 0`; subtracting
`t_k` times the minimal relation gives the shorter relation
`sum_{i<k} (t_k - t_i) w_i = 0`, whose coefficients `t_k - t_i` are all
nonzero, contradiction. Hence the spaces `E_t` are in direct sum inside `W`,
so `sum_t dim E_t <= dim W = n`. `square`

The proof is characteristic-free once H2 holds. It is the exact nonlinear
analogue of the linear direct-sum lemma of round-02 m5: there the maps
`a,d` were linear on a subspace; here only their first differentials enter.

### Lemma 2 (degree-bounded value-set lower bound)

Fix `n,m,D`. There are `p_0 = p_0(n,m,D)` and `C = C(n,m,D)` such that for
every prime `p > p_0` and every `F : F_p^n -> F_p^m` of total degree at most
`D` with generic Jacobian rank `r = rank_{F_p(x)} DF`, one has

```
    |F(F_p^n)|  >=  C^{-1} p^r.                          (3)
```

In particular, if `|F(F_p^n)| <= p^{c+o(1)}`, then `r <= c + o(1)`.

**Proof.** We first record the elementary point-count bound

```
    |V(F_p)| <= C_0(n,m,D) p^{dim V}                     (4)
```

for every affine variety `V subset A^n` defined over `F_p` by at most `m`
polynomials of total degree at most `D`, when `p` is sufficiently large
relative to `n,m,D`. The same bound holds for any union of irreducible
components of such a variety (enlarge `C_0` if necessary). Here is an
induction on `n`. If `dim V=0`, Bezout bounds
the number of geometric points by `D^m` (use projective closures in `P^n`).
If `dim V=d>0`, let `W_1,...,W_r` be the top-dimensional irreducible
components of `V` over `\overline{F_p}`. By Bezout, `r <= D^m`. For each
`W_j`, the linear forms that are constant on `W_j` form a proper linear
subspace of the dual space (because `d>0`, `W_j` is not a single point).
Hence for `p` larger than `r`, an `F_p`-rational linear form `L` exists that
is nonconstant on every `W_j` (a union of `r` proper linear subspaces cannot
cover all `F_p`-rational points of the dual space). Choose coordinates with
`L=x_n`. For every `t in F_p`, the slice `V_t=V cap {x_n=t} subset A^{n-1}`
is cut by at most `m` polynomials of degree at most `D`, and
`dim V_t <= d-1`. By induction, `|V_t(F_p)| <= C_0(n-1,m,D) p^{d-1}`.
Summing over the `p` values of `t` proves (4) with
`C_0(n,m,D) <= C_0(n-1,m,D)` or `p C_0(n-1) p^{d-1}=C_0(n-1)p^d`, taking
the maximum of this and the `d=0` Bezout constant.

If `r = 0`, (3) is trivial. Otherwise choose an `r x r` minor `M` of `DF`
which is a nonzero polynomial. It has degree at most `r(D-1)`. For `p >
r(D-1)` the Schwartz-Zippel bound gives `|{M=0} cap F_p^n| <=
r(D-1) p^{n-1}`, so

```
    |U| >= p^n / 2,   U := {x in F_p^n : M(x) != 0}.
```

For `y in F(U)` let `V_y = F^{-1}(y)` be the **closed** fibre in `A^n`,
cut out by the `m` polynomials `F_i - y_i` of degree at most `D`. Define
`C_y` to be the union of all irreducible components of `V_y` (over
`\overline{F_p}`) that meet `U = {M != 0}`. This union is Frobenius-stable,
hence defined over `F_p`, and it is a union of irreducible components of the
degree-`D` complete intersection `V_y`.

Every component `W` of `C_y` has dimension at most `n-r`. Indeed, pick
`x in W cap U`; since `M(x) != 0`, `rank DF(x) = r` over `\overline{F_p}`
(the generic rank is an upper bound everywhere and the nonzero `r`-minor
gives the reverse inequality). The Zariski tangent space `T_x W` is contained
in `ker DF(x)` because every `F_i - y_i` vanishes on `W`; hence
`rank DF(x) <= n - dim T_x W <= n - dim W`, so `dim W <= n-r`.

Since `F^{-1}(y) cap U` is contained in `C_y`, the component-union form of
(4) (uniform in `y`, because all fibres are cut by `m` degree-`<=D`
polynomials) gives

```
    |F^{-1}(y) cap U| <= |C_y(F_p)| <= C_0' p^{n-r}.
```

Therefore

```
    |F(F_p^n)| >= |F(U)| >= |U| / (C_0' p^{n-r}) >= p^r / (2 C_0').
```

`square`

## 3. The theorem

**Theorem (nonlinear finite-field projection budget).** Fix `n,m,D` and let
`(a_p,d_p)_p` be polynomial maps of degree at most `D` satisfying H1 and H2
for all large primes `p`. For every finite set `T` of distinct rationals,
for all sufficiently large primes `p` (not dividing the denominators in
`T`):

```
    sum_{t in T} corank_t(p) <= n.                      (5)
```

More quantitatively, suppose `M_p >= 1` and `c_p = log_p M_p` satisfy

```
    |P_t(F_p^n)| <= p^{c_p + o(1)}     for every t in T.
```

Then by Lemma 2, `r_t(p) <= c_p + o(1)`; inserting this into (5) gives

```
    |T| (n - c_p) <= n + o(1).                          (6)
```

If `n/c_p -> h`, then

```
    |T| (1 - c_p/n) <= 1 + o(1);   hence in the limit   |T| (1 - 1/h) <= 1,  (7)
```

equivalently `h <= |T| / (|T| - 1) + o(1)`.

## 4. Corollaries for the Green-37 finite-field adversary regime

### Corollary 1 (no bounded-degree algebraic extremal sequence with `h>1`)

In the finite-field analogue of Davis's extremality premise (m10 P1), a
sequence of graphs `G_p` with `|G_p| = M_p^{h+o(1)}` and
`|P_t(G_p)| <= M_p^{1+o(1)}` for every available slope of height `<= T_p`,
where `T_p -> infinity` and `F_p` has bounded cardinality `|F_p| <= J`,
cannot be realized by bounded-degree polynomial maps `F_p^n -> F_p^m` with
fixed `n,m,D` and `h>1`.

**Proof.** Suppose it can. Choose an integer `K` with

```
    K/(K-1) < h
```

(possible because `h>1`; e.g. `K = floor(h/(h-1))+1`). For large `p` the
roster `{1,...,K+J+4}` contains at least `K` slopes outside `F_p` and the at
most three base slopes of bounded height `<=T_p`; choose `K` distinct such
slopes `t_1,...,t_K in F_p` (their reductions are distinct for large `p`). Lemma 1 and Lemma 2 are uniform over
distinct field elements, so applying (6) at these `t_i` gives
`K(n-c_p) <= n+o(1)`, hence `h <= K/(K-1)+o(1)`, contradiction. No translate
of the graph is needed because the budget is uniform in the chosen slopes.
`square`

Thus bounded-degree finite-field algebraic families cannot be extremal at
any exponent `h>1`; in particular they cannot satisfy the full Round-11
outer-projection premises at `h=5/3` (or anywhere in `(1,alpha)`).

### Corollary 2 (fixed-`h` capped-slope budget)

If only `K` distinct slopes are known to satisfy
`|P_t(F_p^n)| <= M_p^{1+o(1)}`, while `log_p M_p -> infinity` and
`n/log_p M_p -> h`, then

```
    K <= h/(h-1) + o(1).                                (8)
```

At `h=5/3`, `h/(h-1)=5/2`, so at most **two** distinct slopes can be
outer-capped in the limit by a bounded-degree algebraic finite-field family
(the inequality (5) is uniform over arbitrary distinct elements of `F_p`, so
the slopes may move with `p`). Full Round-11 outer caps require at least the
three distinct slopes `{s,u,r}` (even in the allowed case `u=v`) to be
outer-capped, hence are impossible for this family class at `h=5/3`.

### Corollary 3 (sharpness: the `4/3` exponent of the nonlinear family is forced)

For the Round-10 nonlinear finite-field family (`m2`, `n=5`, degree `2`,
`log M=3 log p`, `h=5/3`), the generic Jacobian ranks are

```
    r_0 = 3,  r_1 = 3,  r_2 = 4,  r_t = 5 for t not in {0,1,2}.
```

The corank budget at `T={0,1,2}` gives

```
    (5-3) + (5-3) + (5-r_2) <= 5   =>   r_2 >= 4,
```

so `|P_2| >= p^4`; the family attains equality `|P_2|=p^4`, exponent
`4/3`, and its coranks `2+2+1=5` exhaust the budget. More generally, for any
bounded-degree algebraic family with `|G_p|=p^{n+o(1)}`, `log_p M = c`,
`h=n/c`, and two distinct slopes `s,u` with outer caps
`|P_s|,|P_u| <= M^{1+o(1)}`, every third distinct slope `r` satisfies

```
    x_s + x_u + x_r >= 2h - o(1),   hence at h=5/3, x_s,x_u=1:
    x_r >= 2h - x_s - x_u = 10/3 - 2 = 4/3.
```

So no bounded-degree algebraic deformation of the nonlinear family can keep
`x_s=x_u=1` and make a third distinct slope (in particular the target `r`)
outer-capped at `x_r=1`; the `4/3` defect is the exact minimum budget cost.

### Corollary 4 (boundary tightness at `h=3/2` and `K=3`)

The round-03 affine-grid linear family (`a=(x_1,x_2,0)`,
`d=(-x_1,-x_2/2,z-x_1-x_2)`, `n=3`) has generic ranks `2,2,2` at the three
slopes `0,1,2` and rank `3` elsewhere: coranks `1+1+1=3=n` and
`h=3/(3-1)=3/2`. Thus the bound `h <= K/(K-1)` is sharp at `K=3` and the
endpoint `h=3/2` is genuinely reachable by a bounded-degree linear family on
a finite set of good slopes; the impossibility for `h>1` comes from
requiring the cap on an unbounded height roster, not from the differential
budget alone.

## 5. CRT-product extension (optional remark)

The same budget survives Cartesian/CRT products of bounded-degree local
families over distinct growing primes, provided the (finitely many) primes
dividing pairwise differences of the fixed rational slopes have total weight
`log p_i / log Q -> 0`, and the local parameter dimensions/degrees are
uniformly bounded. For each good prime `p_i`, the local budget (5) applies
to the spread-out residue set; multiplying cardinalities over CRT turns
`log |P_t|` into the sum of local logs and preserves (7). The Green-Ruza
squares family `{(d^2 mod Q, d)}` has local quadratic maps with generic rank
`1=n` for every slope, local projection exponent `1`, and effective height
`1+O(1/log r)`, consistent with the budget (`h -> 1`).

## 6. Failed/algebraicity controls and honest scope

1. **Finite `p` and the degree condition.** Over `F_3`, the degree-two map
   `a(x,y)=(0,y^2)`, `d(x,y)=(x,y)` is direction-unique (`d` is the
   identity) and `P_0,P_1,P_2` have image sizes `2,6,6`; its generic ranks
   are `1,2,2`, so the corank budget `1+0+0 <= 2` still holds. The small-prime
   log exponents `log_3 2 = 0.63` are far from the rank `1`; this is why the
   value-set lemma is asymptotic in `p` with `n,m,D` fixed. It is not a
   counterexample to the theorem.
2. **Arbitrary (non-polynomial) maps.** On `F_3^2`, an explicit non-linear
   function `g` (degree `>2`, recorded in `controls.py`) has `|P_0|,|P_1|,
   |P_2| = (6,6,2)`, so the literal product inequality
   `|P_0||P_1||P_2| >= |G|^2 = 81` fails (`72 < 81`). Polynomial algebraicity
   (and `p>D` in the asymptotic statement) is essential; no such bound is
   claimed for arbitrary finite-field functions. This agrees with the
   round-02 m5 small-prime nonlinear residual; that residual is a fixed
   `F_3` support gadget, not a bounded-degree asymptotic polynomial family.
3. **Rational box families.** The Jacobian identity (1) holds over
   characteristic-zero function fields for generic ranks of polynomial maps,
   but the transfer from generic rank to integer-box cardinality fails for
   polynomials (e.g. `(z_1,z_2) -> z_1+z_2^2` has generic rank `1` but
   `~M^2` distinct integer values on `[M]^2`). No rational-box cardinality
   exclusion is claimed. In particular, rational growing-height graphs of
   degree growing with `M` remain outside this theorem.
4. **What is excluded.** The theorem rigorously excludes: (a) any
   bounded-degree finite-field algebraic family with unbounded available
   slope roster from satisfying the outer-projection extremality premise at
   `h>1`; (b) at `h=5/3`, any such family from having three distinct
   outer-capped slopes; (c) the natural bounded-degree deformations of the
   Round-10 nonlinear family from repairing `P_2` while keeping `P_0,P_1`
   at exponent `1`; and it shows the `4/3` defect is the exact budget
   minimum.
5. **What is not excluded.** Non-algebraic functions on `F_p^n` (degree
   `>= p`), degree-growing constructions, CRT families with non-negligible
   bad-prime weight, and all rational growing-height graphs are untouched.
   Hence this is a scoped exclusion/sharp reconstruction, not the Green-37
   target and not a full-premise adverse sequence.


## 7. Dependency leaves and first missing implication

**Dependency leaves.**

1. Davis line/graph convention `g=(a,d)`, `P_t(g)=a+t d`, direction
   uniqueness and the finite-field extremality shape are read from the
   frozen Round-11 card and `strict.md` Sections 1--2. No new source premise
   is imported.
2. The linear direct-sum rank budget `sum coranks <= dim` is the round-02 m5
   lemma; the present Lemma 1 extends it from linear maps on a subspace to
   first differentials of nonlinear polynomial maps. The round-03 affine-grid
   model is the equality example at `h=3/2`.
3. The explicit Round-10 nonlinear finite-field family is the source
   population of Corollary 3; its formulas are copied from
   `candidates/m2/adversary_residual.md` (not reproved as genuine here beyond
   the exact finite controls and symbolic rank checks).
4. Standard algebraic leaves: Jacobian generic rank over a function field,
   Bezout degree bound, and the elementary slice-induction point-count bound
   (4); these are stated and sketched in Section 2.

**Executed checks.** `controls.py` (exact SymPy rational arithmetic and exact
small-prime enumeration) verifies: symbolic ranks `3,3,4,5,5,5` and coranks
`2+2+1=5=n` on the nonlinear family; exact image sizes `p^3,p^3,p^4` at
`p=3,5`; the forced `x_r>=4/3` arithmetic at `h=5/3`; the affine-grid equality
`1+1+1=3=n` at `h=3/2`; 370 exact random quadratic-pair generic-rank checks
over `F_5,F_7` with all corank sums `<=n=2`; the structured small-prime
rank/degree control; and the non-algebraic `F_3^2` control with image sizes
`(6,6,2)` and product `72<81`.

**First missing implication for the actual rational target.** To transfer the
budget (1)--(7) from finite-field polynomial families to the original
rational growing-height graph (`G subset Q^m`, moving rational heights, no
fixed polynomial degree), one needs a rational-box analogue of the rank-to-
cardinality lower bound (3). This is explicitly missing: for integer box
parametrizations, generic Jacobian rank does not control cardinality growth
(the scalar map `(z_1,z_2) -> z_1+z_2^2` has generic rank `1` but `~M^2`
distinct integer values on `[M]^2`). Thus the rational statement, the
uniform joint cap, and Green 37 all remain open; the present result is a
precise exclusion/sharp-reconstruction theorem for the finite-field
algebraic adversary class only, and no finite-field or entropy countermodel
is offered as a Green-37 counterexample.
