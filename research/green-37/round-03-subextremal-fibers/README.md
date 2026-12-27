# Green 37 / Davis extension — subextremal fibers

## Outcome

**Neither the uniform projection bound (A) nor a general subextremal structure theorem (B) was proved.** Ultramath swarm `smy01k6t7` ended with eight accepted, scoped reports. Its administrative `solved` state covers those reports, not Green 37 or the below-cubic extension. No stronger finite graph exponent or family $\beta_j\to1$ was obtained.

This round extends the accepted independent paper audit in `reproductions/davis-arithmetic-kakeya-strict/REPORT.md`. Every new envelope, stability, dense-relation, or structure hypothesis below remains conditional unless explicitly proved.

## Principal conditional advances

### 1. Subextremal DR is sufficient without $a=bh$

[`m5-subextremal-dr/subextremal_structure.md`](m5-subextremal-dr/subextremal_structure.md) isolates a hereditary dense-relation property $DR(g)$. It supplies every input required by popular shifts, four-walk BSG, translation/Petridis, and the two-projection structure argument at the fiber's actual exponent $g$. If the conditional fiber inherits $DR(a/b)$, then inner extremality $a=bh$ is unnecessary: full outer lifting and six-evaluation interpolation recover $5h\le6a$.

A base-digit graph family proves that cardinality, projection, and fiber bounds alone do not imply this property. The missing step is therefore transport of DR from the actual conditional joint law, not more exponent bookkeeping.

### 2. Reserved-zero interpolation improves the budget

[`m3-reserved-zero/report.md`](m3-reserved-zero/report.md) proves, with Lean-checked scalar identities, that nodes $0,t_1,\dots,t_k$ give

$$|G|^k\le|P_0(G)|\prod_{i=1}^k|S_{t_i}|.$$

Only $k$ generic structure lifts are needed; the zero evaluation is charged to the existing $P_0(G)$ cap. In the saturated branch $a=2h-2$, the exact margin is

$$k(2-h-\eta_k-\delta_k)-1.$$

Thus $k=4$ gives $7-4h$ and $k=5$ gives $9-5h$. The five-term DR interface needs

$$5(\eta_5+\delta_5)<9-5h,$$

while the original all-generic budget was $5\eta+6\delta<12-7h$. Retention losses belong to different lifting loops and must be recomputed, not identified.

### 3. Affine-grid envelopes give a conditional structure theorem

[`m4-affine-grid/affine_grid_repair.md`](m4-affine-grid/affine_grid_repair.md) proves

$$\left|\sum_{j=0}^4w^jP_w(E)\right|\le C_w^d|Q|,
\qquad C_w=1+\operatorname{den}(w)^4\sum_{j=0}^4|w|^j$$

for a nondegenerate affine-grid envelope $Q$. Full outer lifting gives $5h\le6a+\sum_i\epsilon_i$, with a contradiction when $\sum_i\epsilon_i<12-7h$. Inner extremality is not used. The envelope and all six persistence conditions are new hypotheses, and independent projection kernels rule out nondegenerate affine models with unbounded available slopes.

### 4. Asymmetric dilution has an exact rate bridge

[`m7-dilution/dilution_interpolation.md`](m7-dilution/dilution_interpolation.md) shows that fixed dilution stays subextremal, while vanishing dilution becomes extremal only with vanishing gain. Its reserved-zero margin is

$$M^0_{k,t}=kt\Gamma-1-k(\eta_{k,t}+\varepsilon_{k,t}).$$

A diagonal repair requires $kt\to\infty$, losses $o(t)$, and common-height control; fixed-arity $o(1)$ is insufficient. The direct identity $d(A)+\lambda P_u(A)=\lambda P_{u+1/\lambda}(A)$ does not rescue popular shifts because $2(a-1)-b=(5h^2-12h+6)/(h-1)<0$ throughout $1<h<\alpha$.

## Obstructions that any successful proof must address

- **One-witness entropy is insufficient.** [`m1-entropy-counterexample/entropy_lp_counterexample.md`](m1-entropy-counterexample/entropy_lp_counterexample.md) realizes $H(P_1(A)\mid Y)=b>a/h$ by an exact finite-field graph/distribution satisfying the local entropies and source (6). Shearer/Han/copy-lemma arguments alone cannot prove (A).
- **Height averaging loses the needed polarity and budget.** [`m2-height-averaging/note.md`](m2-height-averaging/note.md) proves a cross-slope collision identity controlling small projections, not oversized ones. Increasing the Cartesian power after fixing the height family makes the aggregate vacuous; $o(1)$ averages also allow unbounded bad moving slopes.
- **Extremal-piece selection fails.** [`m6-selection-obstruction/selection_obstruction.md`](m6-selection-obstruction/selection_obstruction.md) constructs a graph/distribution whose every extremal piece has size exponent at most $4/5$. Even generous mixed-sum bounds give output exponent $9/5>5h/6=4/3$.
- **Low privileged conditional entropy defeats (A).** [`m8-reverse-fiber/below_cubic_reverse_fiber.md`](m8-reverse-fiber/below_cubic_reverse_fiber.md) proves, for $X=P_u(A)$,
  $$b_u=H(X\mid Y),\qquad a_y=b_u+k,\qquad b_r=a_y-w_r,\qquad 0\le w_r\le b_u.$$
  Therefore (A) first requires
  $$b_u\ge(1-1/h)a_y+o(1),$$
  and then the uniform reverse-fiber estimate $w_r\ge(1-1/h)a_y+o(1)$. A restricted graph chain realizes $b_u=0$ and $b_r=a_y$, while explicitly violating the outer cap and $q$-maximality.

These are matched local obstructions, **not counterexamples to Davis's full theorem**. The common missing ingredient is the maximizing-chain geometry, growing-height uniformity, and reverse recovery structure absent from the countermodels.

## Sharpest remaining obligations

1. **Necessary precursor for (A):** prove from the full chain, uniformly on the required subsequence,
   $$H(P_u(A)\mid Y)\ge(1-1/h)H(A\mid Y)+o(1),$$
   and then prove the stronger reverse-fiber bound $H(A\mid P_r(A),Y)\ge(1-1/h)H(A\mid Y)+o(1)$ for every available $r$. The first bound is necessary, not sufficient.
2. **Route (B):** transport hereditary $DR(a/b)$, or a nonlinear replacement with affine-grid-like sum control, through every required conditional power/restriction and all generic lifts, with a positive reserved-zero margin.
3. Use the full $B,C,D$ recovery and $q$-maximality to exclude the balanced/low-$b_u$ counterexample profiles; scalar cuts and local entropy identities do not exclude them.

## Verification actually run

All preserved independent scripts exited 0, including finite-field graph laws, exhaustive conditional fibers, collision identities, scalar and cyclic controls, affine-grid sums, base-digit injections, and exact exponent budgets. `BelowCubic.lean` also compiled; a source scan found no custom axioms, `sorry`, `admit`, or `native_decide`. See `verification.txt` for the closeout rerun and `MANIFEST.sha256` for evidence hashes.

No repository-wide tests were run. No canonical Lean file or acceptance status was changed, and no commit, push, PR, or release was made. **Green 37 remains open.**
