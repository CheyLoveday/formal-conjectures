# m1 / Flash 1 report — nonlinear algebraic projection-rank budget (d16)

## Outcome class

Scoped outcome (3)+(5), **not** a proof of the Green-37 rational joint cap and
**not** a full-premise adverse sequence: rigorous exclusion of the
bounded-degree finite-field algebraic adversary class (including every
bounded-degree deformation of the Round-10 nonlinear saturated family), plus
a sharp reconstruction showing that family's `P_2` exponent `4/3` is the exact
minimum allowed by the budget.

## Main theorem (exact statement)

Fix integers `n,m,D >= 1`. For primes `p`, let
`a_p,d_p : F_p^n -> F_p^m` be polynomial maps of total degree `<= D`, with
`d_p` injective on `F_p^n` and `rank_{F_p(x)} D d_p = n`. Put
`G_p = {(a_p(z),d_p(z))}` and `P_t = a_p + t d_p` (`t in F_p`). For every
finite set `T` of distinct slopes (rationals reduced mod `p`, or arbitrary
distinct elements of `F_p`),

```
    sum_{t in T} (n - rank_{F_p(x)} D P_t) <= n.                 (1)
```

The proof is the eigenspace/direct-sum argument on the tangent image
`W = im(Dd_p)`: `DP_t = (L + tI) Dd_p` with `L = (Da_p)(Dd_p)^{-1}`, and
kernels for distinct `t` are independent in `W`.

A degree-bounded value-set lower bound (`|F(F_p^n)| >= C^{-1} p^r` for a
degree-<=D map of generic Jacobian rank `r`, proved by a slice-induction
point-count bound on fibers) transfers (1) to cardinalities: if
`|P_t(F_p^n)| <= p^{c_p+o(1)}` for every `t in T`, then
`|T|(n-c_p) <= n + o(1)`. If `n/c_p -> h`, this gives
`h <= |T|/(|T|-1)+o(1)`.

## Corollaries

1. **No bounded-degree finite-field algebraic extremal sequence at `h>1`.**
   In the finite-field analogue of Davis/m10 P1 (`|G_p|=M_p^{h+o(1)}`,
   `|P_t(G_p)|<=M_p^{1+o(1)}` for all slopes of height `<=T_p` outside a
   bounded `F_p`), fixed `n,m,D` polynomial families are impossible for any
   `h>1` (take `K` capped slopes with `K/(K-1)<h`).
2. **At `h=5/3`**, at most `floor(h/(h-1))=2` distinct slopes can be
   outer-capped. Full Round-11 outer caps require the three distinct slopes
   `{s,u,r}` (even when `u=v`); impossible for this class.
3. **Sharp `4/3`.** The Round-10 nonlinear family has `n=5`, degree `2`,
   generic Jacobian ranks `(3,3,4)` at slopes `(0,1,2)` and `5`
   elsewhere. Coranks `2+2+1=5=n` saturate (1). The budget forces
   `x_r >= 2h - x_s - x_u = 10/3 - 2 = 4/3` for any third distinct slope when
   `x_s=x_u=1` at `h=5/3`; its `P_2` exponent `4/3` is therefore exact and
   unrepairable by any bounded-degree algebraic deformation.
4. The round-03 affine-grid linear family has coranks `1+1+1=3=n` at
   `h=3/2=3/(3-1)`, so the endpoint is sharp.

## Source population, quantifiers, dependency leaves

* Population: polynomial maps `F_p^n -> F_p^m` of fixed degree `D` as
  `p -> infinity`, direction-unique (`d_p` injective), generic `Dd_p` rank
  `n`. Not arbitrary finite-field functions (a `F_3^2` arbitrary-function
  control has image sizes `(6,6,2)`, product `72<81=N^2`), not rational box
  families, not degree-growing families.
* Quantifiers: uniform constants depend only on `n,m,D`; all `T` distinct
  slopes; asymptotic `o(1)` as `p->infinity` (and in P1 `T_p->infinity`).
* Dependency leaves: Davis `strict.md` graph/projection convention; Round-02
  m5 linear direct-sum lemma (extended to differentials); Round-03 affine-grid
  equality example; Round-10 m2 explicit nonlinear family; standard
  Jacobian/Bezout/slice point-count bound (proved sketch in `THEOREM.md`).

## Executed checks

`controls.py` (exact SymPy and exact small-prime enumeration; exit 0, empty
stderr, output `controls.out`):
symbolic nonlinear-family ranks `3,3,4,5,5,5` and coranks `2+2+1=5=n`;
exact `F_3,F_5` image sizes `p^3,p^3,p^4` (and `p^5` at `3,-1` for `p=5`);
exact `h=5/3` forced bound `x_2>=4/3`, `floor(h/(h-1))=2`; affine-grid ranks
`2,2,2` (`3,3,3` elsewhere) and `h=3/2` equality; 370 exact random quadratic
pairs over `F_5,F_7` with all sum-coranks `<=2`; structured `F_3` degree-2
map ranks `(1,2,2)`; non-algebraic `F_3^2` control `(6,6,2)`, `72<81`.

## First missing implication

The rational growing-height target requires a rational-box rank-to-cardinality
lower bound replacing `|F(F_p^n)| >= C^{-1}p^r`. Generic Jacobian rank does
not control integer-box cardinality (e.g. `(z_1,z_2)->z_1+z_2^2` has rank `1`
but `~M^2` values on `[M]^2`). Without such a theorem (or a non-algebraic
obstruction for degree-growing rational families), the uniform joint cap,
Green-Ruzsa transport and Green 37 remain open. No finite-field/entropy
countermodel here is presented as a Green-37 counterexample.
