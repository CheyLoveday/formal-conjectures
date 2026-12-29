# G1 — executed checks, exact coverage and preserved outputs

All commands were run from this member directory
(`.ultramath/smy7zdvbv/m11/`). Python 3 with `fractions.Fraction` (exact rational
weights) and `sympy` (exact integer rank). Entropies are double-precision diagnostics
of exact rational distributions; every combinatorial assertion is exact.

## Commands

```bash
python3 run_all.py            > run_all.out   2> run_all.err    # exit 0, stderr empty
python3 search_matched.py     > search_matched.out               # exit 0
python3 matched_scaling.py    > matched_scaling.out              # exit 0
python3 glued_mixture.py      > glued_mixture.out                # exit 0
sha256sum <files> > SHA256SUMS
```

`g1_exact.py` is the engine (`Chain`); the other scripts construct graphs and print
summaries. No file outside this directory was written or modified. No Lean build.

## What is checked exactly (per graph, on every output)

| Assertion | Method |
|---|---|
| Walk mass $1/(N\deg_s\deg_v)$, total 1 | integer weights over a common denominator |
| Lemma 2 fibre formula equals enumerated walks at every output | set equality per output |
| One walk per $A$ at fixed output; $U$ determines walk given output | uniqueness checks |
| Lemma 4: $T_r=\frac1N\sum_o1/\max_{A\in L(o)}\deg_s\deg_v$ | rational equality |
| Theorem 8: pencil-balance of the posterior iff $Z_r\perp W_r$ (exact) | rational equality of all fibre averages vs exact independence test |
| Pencil matrix $\mathcal N_r$: shape and nullity | exact integer rank (sympy) |
| $T_r\le T_r^{(J)}\le4\mathbb E[1/|L_J|]$ (stratified max atom); $T_r^2\le Q_1\le T_r$ | rational equality/inequality |
| Lemma-4 equality condition: $T_r=2^{-H}$ only if posteriors uniform and $H_o$ constant (round-09 and matched graphs: uniform posteriors, $H_o$ varies, $T_r>2^{-H}$) | rational + diagnostic |
| Proposition 13 full-$J$ loss $\mathbb E\log(n_{Z_r,J_1}/|L_J|)$ equals $I(A;Y\mid Z_r)$ within the window $[I-\log(1+\log_2N)-2,\ I+2\log(1+\log_2N)]$ | floating diagnostic of exact counts |
| $T_r\ge2^{-H}$ | diagnostic |
| Round-06 sandwich on $\mathbb E\log L_J$ | diagnostic |

Diagnostics (floating, identities proved symbolically in the theorem document):
$z_r-a=I(U;W_r)/\log M$; $w_r=h-x_r-J_r$; $I(Z;U\mid W)=x_r+x_s-h-K_r$ (the brief's form
$x_r+1-h-K_r$ needs $x_s=1$, which the toy graphs do not have; the engine uses $x_s$);
the false form $H(Z,W)-h$ is also printed and differs.

## Graphs (source population: genuine direction-unique graphs, genuine chain law)

1. Round-9 graph, 216 lines, $s=0,v=1,u=2,c=2,r=1$; 46,656 walks, 33,696 outputs.
   $Z_r\perp W_r$ **exactly**; $\mathcal N_r$ is $72\times3$ with nullity 2 (it is a
   matched $s$-pencils graph with $k=3$); $T_r=13/18$, $T_r/2^{-H}=1.06$; $L\in\{1,2\}$.
2. Varying-degree rational graph, 11 lines, $r=3$: $\ker\mathcal N_r=0$,
   $Z_r\not\perp W_r$, $K_r\log M=z_r-a$ (all of the $U$–$W_r$ information is pencil-visible).
3. Single pencil (degenerate, 9 lines): $\ker=0$, $A\perp W_r$, $z_r=a$ — the
   dichotomy's trivial-kernel branch.
4. m2 nonlinear family, $p=3$, $\mathbb F_3^5$ (finite-field control only): $K_r=0$,
   $I(U;W_r)=0$, $z_r=a=4/3$, $w_r=1/3=h-x_2$, legal fibre $=$ outer fibre ($L=3$).
5. Proposition-10 family, $k=6,16$ ($v=r=1,u=3,c=-2$): $K_r=0$ exactly, fibres
   $\{1,\dots,k\}$, nullity $k-1$; ratio $T_r/2^{-H}=1.14,1.18$.
6. Glued mixture (Prop. 10 family + 9-line pencil, disjoint $P_s,P_v$ sets):
   $T_r\ge\theta=N_2/N$ for all $k$ while $2^{-H}\to0$.

Corrected after the first review: an earlier version claimed $T_r\le Q_1$ (false; the
collision $\mathcal C_o=\sum\pi_o^2\le\max\pi_o$ pointwise, so $Q_1\le T_r$, while
$T_r^2\le Q_1$), claimed equality in Lemma 4 from uniformity alone (false), and used a
$J_1$-only legal fibre against the full-$J$ fibre in the loss identity (invalid). All three
are corrected in the theorem document and asserted here.

`search_matched.out`: independence held in $875/875$ matched-pencil parameter choices;
at slopes $r=3/2$ and $7/5$ the same graphs have nullity 0.

## Coverage statement

The theorems are proved for arbitrary finite genuine chains; the computations are
controls that the formulas and the independence characterization hold on enumerated
instances, including both branches of the dichotomy and a kernel-realizing family.
They do **not** establish any asymptotic statement, and none of the graphs satisfies
$\mathrm{Sat}(h)$ (their $x_s$, $x_r$, $q$ values are not saturated). Finite-field
control 4 is not a rational graph.

## Not run

No Lean elaboration, no asymptotic computation, no repository-wide test suite.
