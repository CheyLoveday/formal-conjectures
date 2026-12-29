# Round 12 — geometric reconstruction

## 1. Dual-pencil incidence capacity

The strongest new graph-geometric inequality is m6's dual-pencil estimate. For $m\ge2$
capped slopes and $N=|G|\ge2M$,
$$mN\le512M^2.$$
The proof uses direction uniqueness, scalarization and a Szemerédi–Trotter incidence count;
the exact incidence total is $mN$. Sheared grids attain the $\Theta(M^2/N)$ order before
additional legal-chain premises are imposed. Thus moving capped rosters and their heights
have exponents at most $2-h+o(1)$ and $1-h/2+o(1)$. At $h=5/3$ these are $1/3$ and $1/6$.
This constrains the source geometry but does not bound $H(U\mid O_r)$. See
[m6](candidates/m6/HIGH_DEFECT_INCIDENCE.md) and its constant erratum.

## 2. Degree concentration and the central stratum

For a projection degree $d_t$ and $\mu_t=N/|P_t(G)|$, the projection KL gap is
$$\Phi_t=\log_2|P_t(G)|-H(P_t(B)).$$
The inverse-mean identity and tail bounds in [m1](candidates/m1/THEOREM.md) give logarithmic
$L^1$ control by $\Phi_t+4$. At a saturated capped slope, $\Phi_t=o(\log M)$, so
$d_t=M^{h-1+o(1)}$ outside vanishing line mass. The same conclusion holds on genuine walks
because $A,B,C$ are marginally uniform.

Consequently the full-$J$ target loses only $o(\log M)$ when restricted to any fixed-power
central window $\mathcal W_\varepsilon(M)$. This is a genuine regime exclusion, but it is
not a uniform per-line degree bound: rare atypical lines and degree-product moments can
remain. In particular it does not prove m11's asserted per-line $\Theta(M^{4/3})$ usage
asymptotic.

## 3. Middle-degree incidence is completely general without outer caps

m3's realization theorem turns any simple bipartite graph into the middle-degree incidence
graph of a direction-unique rational graph. Thus no abstract interval, comonotonicity or
two-bin deterministic relation follows from direction uniqueness alone. The product family
with $J\sim\mathrm{Bin}(m,1/5)$ makes full-$J$ loss grow linearly in the logarithmic scale.
Its effective height $1$ and failed outer caps are essential: saturation must destroy or
control this mechanism, and m1 shows that fixed-power degree dispersion is indeed excluded.
What remains is legal-middle multiplicity **inside** the central degree window.

## 4. Algebraic and interpolation degree barrier

Under outer caps, m4 proves that both total curve degree and interpolating-polynomial degree
satisfy
$$D\ge(1-o(1))N/K=M^{h-1-o(1)}.$$
The argument uses component counts and interpolation roots; at $h=5/3$ it forces degree at
least $M^{2/3-o(1)}$. Bounded-degree algebraic families therefore cannot describe the
surviving high-defect source. The exact $K=8,N=34$ and $K=6,N=20$ constructions demonstrate
nontrivial three-slope geometry above $5/3$ but fail outside caps, so they do not meet the
moving-height source population. See [m4](candidates/m4/THEOREMS.md).

## 5. Fixed-atom collision geometry

For fixed atoms, two distinct atom values determine at most one slope at which their words
collide. Once that finite roster is removed, all projections are injective on every
fixed-atom word set, independent of multiplicities or Cartesian powers. P1 at $h>1$ then
contradicts fixed-roster pigeonhole. This excludes m14 type-class coordinatewise families as
full-premise adverse sequences. Varying-atom families leave only a bounded number of
nonrecurrent exceptional slopes, each eventually in the exceptional roster; recurrent
growing-atom geometry remains open. See
[m7](candidates/m7/FIXED_ATOM_TYPE_CLASS_EXCLUSION.md).

## 6. Diagonal and pencil-intersection representations

For $c=r-u$, m13's identity
$$Y-Z=c(d(C)-d(A))$$
forces diagonal legal walks to be $(A,A,A)$. Their masses and full-$J$ strata are therefore
outer-pencil data. This is exact but leaves off-diagonal legal-middle loss untouched.

More generally, m11 writes $w=(y-\alpha_rz)/\beta_r$ and represents every output fibre as
$$\mathcal U(z)\cap\mathcal U_w,$$
where $\mathcal U(z)=P_s(P_r^{-1}(z))$ and
$\mathcal U_w=\{U:(w-U)/\lambda_r\in\Lambda_U\}$. The mass at $U$ is
$$\gamma_w(U)=\frac{[(w-U)/\lambda_r\in\Lambda_U]}
{N\deg_s(U)\deg_v(V_{(w-U)/\lambda_r})}.$$
Output and $U$ recover the legal walk; given $W_r=w$, $U$ and $B$ determine one another.
This is a useful exact representation for counting, but no uniform lower bound on the
intersection has been proved.

## 7. Deletion changes both support and weights

For $G'\subset G$, the surviving legal fibre consists exactly of those old intersection
points whose $A_U,B_U,C_U$ all survive. Its posterior uses the **new** degrees
$\deg'_s,\deg'_v$, not merely the old weights restricted to a subset. The lead's exact
Round-09 control keeps a fibre at size $2$ while changing its posterior from
$(1/2,1/2)$ to $(71/143,72/143)$. Hence an entropy change cannot be inferred from support
cardinality alone. This missing case invalidates m11's proposed necessity proof for
constant-factor fibre shrinkage and its forced $\Theta(N)$ deletion conclusion; see
[issue 06](issues/06-m11-modification/README.md).

## 8. Finite-roster geometry

m5 proves the dictionary between direction-unique $SD(R,\beta)$ and Tao's dual formulation,
then constructs explicit exponent-$7/4$ certificates and a lifting recurrence. Its iteration
approaches $1+1/\sqrt2$ from above. Independently, m14's 16-atom graph gives the lower
obstruction $\beta(\{0,1,2,4/3\})\ge1.67$, so this roster is bracketed in $[1.67,1.75]$.
Neither direction yields a certificate below $5/3$. Full Green 37 still needs growing
rosters with exponents tending to $1$.
