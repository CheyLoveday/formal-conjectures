# m14 / lead B2 / G4 — exact theorems, audits and hostile controls (Round 11)

Attempt `um-f70fa042aee60627e699037b7de4afe45374bad28528d0437dde78a48cb59941`,
direction d13. Conventions: Davis `strict.md`: `P_t(g)=a+td`, `d(g)=d`; a graph is a finite
family of lines with pairwise distinct directions; entropy normalised by `log M`.

Status in one paragraph. No full-premise adverse sequence and no cap proof is claimed.
What is established exactly: (T1) the complete posterior structure of every genuine
three-line chain (walk/output bijection, exact posterior weights, exact formulas for
`T_r` and the posterior collision, and the identity `H(D|U)=E_B log(deg_s deg_v)`); (L2)
a product no-go: a factor with a bounded exceptional slope set (the Round-10 m2 nonlinear
locus and all its rational box lifts) cannot raise the height of any product unless the
other factor's witness-interval maximum is attained *only* on the exceptional slopes; (P3)
exact projection formulas and exact chain data for the best rational (balanced-box) lift
of the nonlinear family; (A4) negative audits of the Round-10 m4 `F_2^18` two-base law:
it has no common information between any two projections and satisfies the universal
conditional projection inequality for every one-dimensional linear side information
(exhaustive) and for 20 000 random subspaces of dimension 2..12. Finite data are controls,
not asymptotic proofs: in P3 every limit (`q`, `y`, `x_1`) is undetermined and only finite values
and proved exact formulas are asserted.

---

## T1. Exact posterior structure of a genuine chain (every finite direction-unique graph)

**Source population.** Any finite graph `G` (lines `g=(a,d)` in a rational vector space,
distinct `d`), any `s != v`, any `u != s`, any `r not in {s,u}`, any `c != 0`. `B` uniform
on `G`; given `B`, `A` uniform in the `s`-fiber `F_s(P_s(B))` and `C` uniform in the
`v`-fiber `F_v(P_v(B))`, independently. Put `U=P_s(A)=P_s(B)`, `X=P_u(A)`, `D=d(C)`,
`Y=X+cD`, `Z_r=P_r(A)`, `W_r=U+lambda_r D`, `lambda_r=c(r-s)/(r-u)`, `O_r=(Z_r,Y)`.
Write `deg_t(x)=#{g in G : P_t(g)=x}`, `kappa(B)=deg_s(P_s(B))·deg_v(P_v(B))`. For a direction
`d` in the direction set let `C_d` be the unique line with that direction and `V_d=P_v(C_d)`;
for values `U,V` let `B(U,V)` be the unique line with `P_s=U, P_v=V` if it lies in `G`.
The walk mass is exactly `1/(|G|·kappa(B))` and `H(A,B,C)=log|G|+E_{walk}[log kappa(B)]`.

**Theorem 1 (exact posterior and `T_r`).** Fix an output `(z,w)` with `Z_r=z`, `W_r=w`.
For `a in G` with `P_r(a)=z` put `U_a=z+(s-r)d(a)` and `D_a=(w-U_a)/lambda_r`, and let

    Ucal(z,w) = { a in G : P_r(a)=z, D_a is a direction of G, B(U_a, V_{D_a}) in G }.

Then:
1. (bijection) The legal walks with output `(z,w)` are in bijection with `Ucal(z,w)`;
   the walk indexed by `a` has `(A,B,C)=(a, B(U_a,V_{D_a}), C_{D_a})`. In particular
   `L_{z,w}=|Ucal(z,w)| <= n_z := deg_r(z)`, and two walks of one output never share `U`.
2. (weights) With `omega(a)=1/kappa(B(U_a,V_{D_a}))`,
   `p_{z,w}=Pr(O_r=(z,w))=(1/|G|)·sum_{a in Ucal(z,w)} omega(a)` and the posterior on `U`
   given the output is `pi(U|z,w)=omega(a_U)/sum omega`. Hence exactly

        T_r = sum_o Pr(O_r=o) max_xi pi_o(xi) = (1/|G|) · sum_{(z,w)} max_{a in Ucal(z,w)} omega(a),
        E C_{O_r} = (1/|G|) · sum_{(z,w)} (sum_a omega(a)^2)/(sum_a omega(a)),
        w_r·log M = H(U|O_r) = sum_{(z,w)} p_{z,w}·H(pi(·|z,w)).

   (These hold for `(Z_r,Y)` too, since `Y=alpha_r Z_r+beta_r W_r`,
   `alpha_r=(u-s)/(r-s)`, `beta_r=(r-u)/(r-s)`, both nonzero.)
3. (identities, no Sat hypothesis) `A` and `B` are independent and uniform on `F_s(U)`
   given `U`; `H(A|U)=H(A|B)=log|G|-H(U)`; `x_s = h - E_B[log deg_s(P_s(B))]`;
   and `H(D|U)=E_B[log kappa(B)]` exactly. Moreover `H(D|U) <= log kappa_max` with equality iff
   `kappa` is constant on `G`.

*Proof.* (1) A walk with `P_r(A)=z` has `A=a` with `P_r(a)=z`; from `a=z-rd(a)` we get
`P_s(a)=z+(s-r)d(a)=U_a`, which determines `a` because directions are distinct. Given `w`,
`D=(w-U_a)/lambda_r` is forced; a direction determines its line (`C_{D_a}`), then `V=P_v(C_{D_a})`,
and `(U_a,V)` determine at most one middle line `B(U_a,V)`, which must lie in `G` for the walk
to have positive mass. Conversely every such tuple is a legal walk with the stated output.
(2) is the definition of conditional probability with the exact walk mass. For `(Z_r,Y)`:
`X=U+(u-s)d_A=beta_r U+alpha_r Z_r` and `Y=X+cD=beta_r W_r+alpha_r Z_r` because
`beta_r lambda_r=c`; `beta_r != 0` allows recovery of `W_r` from `(Z_r,Y)`.
(3) Given `U`, `Pr(B=b|U)=1/deg_s(U)` on `F_s(U)` and `Pr(A=a|B=b)=1/deg_s(U)` does not depend
on `b`, so `A|U` is uniform on `F_s(U)` and independent of `B`. `H(B|U)=E_U log deg_s(U)=E_B log deg_s(P_s(B))`.
For `H(D|U)`: for distinct `B_1,B_2 in F_s(U)` the values `P_v(B_i)` differ (two projections
separate lines), hence the direction sets `{d(C):C in F_v(P_v(B_1))}` and `{d(C):C in F_v(P_v(B_2))}`
are disjoint (a line cannot pass through two distinct points at the same slope). Therefore
`Pr(D=d|U)=1/(deg_s(U)deg_v(V_d))` when `B(U,V_d) in G` and `0` otherwise, and the entropy
sums to `E_U[(1/deg_s(U))·sum_{B in F_s(U)} log kappa(B)]=E_B[log kappa(B)]`. QED.

*Consequences used below.* (i) `w_r` is a weighted (not unweighted) count; the legal count
`L_{z,w}` alone ignores the factors `1/kappa`, which vary by up to `kappa_max/kappa_min` (on the
balanced box of P3 this ratio is `(L+1)^2`). (ii) `T_r >= 2^{-H(U|O_r)}` (Rényi vs Shannon) is
strict on genuine chains; the measured gap is in COUNTERMODELS.md. (iii) Under `Sat(h)`,
`E_B log kappa(B)=(2h-2)log M` and `E_B log deg_s(P_s(B))=E_B log deg_v(P_v(B))=(h-1)log M`, so the
walk count `sum_B kappa(B) >= |G|·M^{2h-2}` with equality iff `kappa` is constant.

*Checks.* `lift_family.py` enumerates every walk exactly on the balanced box (L=3,4,5) and on the
`p`-box (p=3,5) and asserts/prints `U distinct on every output: True` on every instance
(`out/balanced_box_L*.out`, `out/lift_p*.out`). An earlier fibre-start bug (`np.unique(...,return_index=True)`
misused as a sorted start) produced `False` and is preserved in `out/*.buggy-first.out`.

---

## L2. Products with a bounded-exceptional-set factor gain nothing

For a graph `G_1` let `E(G_1)={t in Q : P_t is not injective on G_1}`.

**Lemma 2.** Let `G_1, G_2` be graphs and `G=G_1 x G_2` (lines `(g_1,g_2)`,
`P_t(g_1,g_2)=(P_t(g_1),P_t(g_2))`). Then `|P_t(G)|=|P_t(G_1)|·|P_t(G_2)|` and
`E(G)=E(G_1)∩E(G_2)`. Let `R'` be finite with `R'\E(G_1)` nonempty and put
`m=max_{t in R'}|P_t(G)|`, `m_2=max_{t in R'}|P_t(G_2)|`, `m_2°=max_{t in R'\E(G_1)}|P_t(G_2)|`,
`h_2=log|G_2|/log m_2 >= 1`. Then `m >= |G_1|·m_2°` and

        |G| <= m^{h_2} · (m_2/m_2°)^{h_2}.

Exact finite form (the proved statement):

        log|G| / log m  <=  h_2 · (1 + log(m_2/m_2°)/log m).

If moreover `|R'| >= 2`, then two distinct slopes of `R'` separate the lines of `G_2`, so
`|G_2| <= m_2^2` and `1 <= h_2 <= 2`; in that case

        log|G| / log m  <=  h_2 + 2·log(m_2/m_2°)/log m.

So along a sequence of such products with `log(m_2/m_2°) = o(log m)` (the scale `m` is the
product's own witness-interval maximum, not an unspecified `M`), the height on `R'` is `h_2 + o(1)`.
Without `|R'| >= 2` or without the ratio hypothesis, only the exact finite inequality is claimed.

*Proof.* `P_t` is injective on `G` iff injective on both factors, giving `E(G)`. For `t not in E(G_1)`,
`|P_t(G)|=|G_1||P_t(G_2)|`, so `m>=|G_1|m_2°`. Also `|G_2|<=m_2^{h_2}`, hence
`|G|=|G_1||G_2|<=|G_1|m_2^{h_2}=(|G_1|m_2°)^{h_2}·|G_1|^{1-h_2}·(m_2/m_2°)^{h_2}<=m^{h_2}(m_2/m_2°)^{h_2}`
because `h_2>=1`. QED.

**Corollary 2.1 (nonlinear locus as a factor).** Every box lift of the Round-10 m2 locus has
`E subset {0,1,2}` (m3/d4 f6; re-derived in P3). Let `R'` be an interval of at least four slopes
and `G_2` any graph for which `log(m_2/m_2°) = o(log m)` along the sequence, where `m_2°` is the
maximum of `|P_t(G_2)|` over `R'\\{0,1,2}` (for a Green–Ruzsa squares graph the integer-slope
projections are `<= (1+|t|)sigma_Q`, so an interval whose endpoint lies outside `{0,1,2}` has
`m_2/m_2° <= (1+|t_max|)`, i.e. `o(log m)` once `log t_max = o(log m)`). Then `G_1 x G_2` has
height `h_2(R')+o(1)` on `R'`. Products of two bounded-exceptional graphs have bounded exceptional
set `E_1∩E_2` and therefore height `<= 1` on every slope set avoiding that finite set. This
complements m6/d5 f10 (log-convexity of the scalar `Sat` profile under products) with the
extremality side: products cannot repair the failing outer caps.

*Gap (stated, not hidden).* Lemma 2 does not cover a factor `G_2` whose witness-interval maximum is
attained only on `{0,1,2}` with a power-size ratio; such a `G_2` would itself be a three-slope
graph, and the product would again have bounded exceptional set.

---

## P3. The best rational lift of the nonlinear family: exact counts and chain data

Box lift (over `Z`, a genuine rational graph): lines `(l',m,n,a,b)` with `l' in [0,L_l)`,
`m,n,a,b` with ranges; `P_0=(0,0,2l',m,n)`, `P_1=(a,b,l'+am+bn,0,0)`, `P_2=(2a,2b,2(am+bn),-m,-n)`,
direction `(a,b,-l'+am+bn,-m,-n)`. Chain `s=0, v=u=1, r=2, c=1`.

**Proposition 3 (exact projection counts).** For ranges `l' in [0,L_l)`, `m in [0,P_m)`,
`n in [0,P_n)` and a finite set `S` of pairs `(a,b)`,
`|G|=L_l P_m P_n |S|`, `|P_0(G)|=L_l P_m P_n`, `|P_2(G)|=|S|P_m P_n`,
`|P_1(G)|=sum_{(a,b) in S}(L_l+|a|(P_m-1)+|b|(P_n-1))`, and `P_t` is injective on all of `Q^5`
for `t not in {0,1,2}`. Consequently `|G|<=max(|P_0|,|P_1|,|P_2|)^{3/2+o(1)}` cannot be improved
to `3/2-eps` in general: the balanced box `L_l=L^2+1, P_m=P_n=L+1, S=[0,L]^2` has
`|G|=(L^2+1)(L+1)^4`, `|P_0|=(L^2+1)(L+1)^2`, `|P_1|=(L+1)^2(2L^2+1)`, `|P_2|=(L+1)^4`, height
`log|G|/log|P_1| -> 3/2`. The `p`-box (`L_l=P_m=P_n=p`, `S=[0,p)^2`) has height exactly `5/4`
(`|P_2|=p^4`, `|G|=p^5`) and `|P_1|=p^2(p^2+p-1)`.

*Proof.* `P_0` values `(2l',m,n)` are distinct per triple, each with `|S|` lines. `P_2` values
`(2a,2b,·,-m,-n)` are distinct per `(a,b,m,n)`, each with `L_l` lines. For fixed `(a,b)` the third
coordinate of `P_1` runs over the integer interval `[0,L_l)+a[0,P_m)+b[0,P_n)=[0,L_l+|a|(P_m-1)+|b|(P_n-1))`
and values for different `(a,b)` differ in the first two coordinates. Injectivity off `{0,1,2}`:
from `P_t=(ta,tb,(1-t/2)l'+t(am+bn),(1-t)m,(1-t)n)` recover `a,b,m,n` and then `l'`. For the
`p`-box, `|P_1|=sum_{a,b<p}(p+(a+b)(p-1))=p^3+(p-1)·2p·p(p-1)/2=p^2(p^2-p+1)`, i.e. `63` and `525` for
`p=3,5`, matching the exact output. QED.

**Proposition 3b (free-parameter reduction, exact).** On the balanced box, `P_0(A)=P_0(B)` iff
`(l'_A,m_A,n_A)=(l'_B,m_B,n_B)`, and `P_1(C)=P_1(B)` iff `(a_C,b_C)=(a_B,b_B)` and
`l'_C=l'_B+a_B(m_B-m_C)+b_B(n_B-n_C)`. Hence `Y=X+D` equals

    (a_A+a_B, b_A+b_B, (a_A-a_B)m_B+(b_A-b_B)n_B+2a_Bm_C+2b_Bn_C, -m_C, -n_C)

and depends only on the eight parameters `(m_B,n_B,a_B,b_B,a_A,b_A,m_C,n_C) in [0,L]^8`
(not on `l'_B`), while `(X,V)` depends only on the seven parameters
`(l'_B,m_B,n_B,a_B,b_B,a_A,b_A) in [0,L^2]x[0,L]^6`. Therefore `H(Y)<=8 log(L+1)`,
`H(X,V)<=log(L^2+1)+6log(L+1)`, `|Y-support|<=(2L+1)^2(L+1)^2·(8L^2+1)`, and `q<=8log(L+1)/log M`, `y<=8log(L+1)/log M`.

**Exact chain data (balanced box, `M=max(|P_0|,|P_1|,|P_2|)=|P_1|`)** (from `out/balanced_box_L*.out`;
entropies are exact integer-count entropies; only logarithms are floating):

| L | h_eff=log|G|/logM | x_0 | x_1 | x_2 | q | y=H(Y)/logM | z=H(W)/logM | H(Z,W)/logM | w_r | R(h_eff) | -log T_r/logM | E log L_o /logM | max/min walk mass in an output |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 3 | 1.3727 | 0.8877 | 0.9676 | 0.9699 | 1.7164 | 1.5010 | 1.7170 | 1.9119 | 0.3509 | 0.2021 | 0.2823 | 0.3578 | 16 |
| 4 | 1.3806 | 0.9012 | 0.9690 | 0.9587 | 1.7304 | 1.4831 | 1.7244 | 1.8950 | 0.3764 | 0.2100 | 0.3077 | 0.3830 | 25 |
| 5 | 1.3872 | 0.9104 | 0.9702 | 0.9537 | 1.7443 | 1.4797 | 1.7316 | 1.8885 | 0.3925 | 0.2162 | 0.3240 | 0.3987 | 36 |

All `H(·)` after `x_2` are exact walk-mass-weighted entropies (`balanced_box_L*.v2.out`); the
first run used count entropies for `Y,W,(Z,W)` and is preserved as `balanced_box_L*.out`
(count-based; it violates `H(Z,Y)=H(A,B,C)-H(U|Z,Y)` by up to `0.0075`, which located the bug).
The identity residual is `<=2.1e-13` in every v2 run. `R(h)=2(h-1)^2/h`.

(*L=3 value of `E log L_o` not recorded in the first run; see CHECKS.) Independent cross-check of
`q`: `pairs_q.py` (pairs only) reproduces `1.7164, 1.7304` at `L=3,4` and gives `1.7443, 1.7536` at
`L=5,6`; `H(X,V)/log(L+1)` reads `7.08, 7.22, 7.32, 7.37`, moving toward the seven-plus-two
parameter ceiling.

**What the data do and do not show (finite trends only; all limits undetermined).**
(i) `q` takes the values `1.716, 1.730, 1.744` (`L=3,4,5`) and `1.754` (`L=6`, pairs only) and
`H(X,V)/log(L+1)` reads `7.08, 7.22, 7.32, 7.37`; these are increasing finite values. Whether
`q -> 2` is **not proved** (neither convergence nor non-convergence follows from `L <= 6`).
(ii) `y` takes the values `1.501, 1.483, 1.480` (`L=3,4,5`) and exceeds `h_eff` at each of them;
whether `y -> h_eff`, `y -> 3/2`, or neither, is **undetermined**. In particular it is *not*
established that the balanced box realises the `Sat(3/2)` scalar profile `y=h`, and it is *not*
established that it fails to; over `F_p` the modulus gives `H(Y)=5 log p` with `M=p^3`
(`y->5/3`), while over `Z` the same locus gives `H(Y)≈6.2 log(L+1)` with `M=(L+1)^2(2L^2+1)` at
`L<=5`. (iii) `x_0 = log((L^2+1)(L+1)^2)/log((L+1)^2(2L^2+1))` and `x_2 = 4log(L+1)/log((L+1)^2(2L^2+1))`
are exact formulas and tend to `1`; `x_1` is measured at `0.968, 0.969, 0.970` with no proved limit.
(iv) The family's outer caps fail at every slope outside `{0,1,2}` (injective there, proved), so it
is a three-slope graph and not an extremal sequence, whatever the undetermined limits are.
(v) On every computed instance the target inequality holds with margin: `w_r > R(h_eff)` by
`0.149, 0.166, 0.176` and `H(Z,W) < h_eff+(2h_eff-2)/h_eff` (`1.8885 < 1.945` at `L=5`); these are
finite instances, not a proof for the family.

---

## A4. Audits of the Round-10 m4 `F_2^18` two-base law (negative results)

Using the rowspace data printed in m4 `residual.md` Section 2 (`A=span(e_0..e_9)`,
`U,X,Z` as block sums, `T` as the six bitmasks; `D,V,Y,W,S,E` likewise):

* **No common information.** `U∩X=U∩Z=U∩T=X∩Z=X∩T=Z∩T={0}` and `U∩X∩Z∩T={0}` (dimension 0
  over `F_2`), `f2_common_info.py`. A nonzero `W` determined by two projections would violate, on a
  genuine extremal graph, `H(A)<=h·max_t H(P_t(A))-(h-1)H(W)`; the law has no such `W`.
* **Universal conditional projection inequality (Davis (2)) with linear side information.** For
  every 1-dimensional linear `W` (all `2^18-1` nonzero functionals, exhaustive), for the ten law
  variables and all their pairwise spans, and for 20 000 random subspaces of dimension 2..12 of the
  dual `F_2^18`, `rank(A,W)-k <= (5/3)·max(rank(P,W)-k)` over `P in {U,X,Z,T}` holds. No
  separating constraint is obtained this way (`f2_inequality_search.py`, `out/f2_inequality_search.out`).
  A first run with a wrong (mutual-information) test flagged everything and is preserved as
  `out/f2_inequality_search.buggy-first.out`.

**Reading for the swarm.** The only constraints so far shown to separate the current countermodels
from genuine extremal sources are the outer projection caps outside a bounded exceptional slope set
(P3/L2; m3/d4 f6) and the slope-count requirement `|R|>=4` for any `beta<3/2` (m6/d5 Theorem D).
Entropy-only or single-walk linear-side-information routes do not separate the `F_2^18` law.

---

## Review record (non-closure)

* First submission (d13) rejected by the judge: (1) the finite controls at `L<=5` (q at `L<=6`)
  were presented in the report and in board finding f35 as asymptotic statements (`q->2`,
  "y does not approach h, hence Sat(3/2) is not realised"); (2) Lemma 2's `M^{o(1)}` step lacked an
  identified scale and a bound on `h_2`.
* Corrections: P3 now states finite values only and marks every limit undetermined (realisation of
  the `Sat(3/2)` profile on the balanced box is neither proved nor refuted); board note f-correction
  supersedes the asymptotic wording of f35; Lemma 2 keeps the exact finite inequality and adds the
  hypotheses `|R'|>=2` (so `h_2<=2`) and `log(m_2/m_2°)=o(log m)` with `m` the product's own maximum.
* Preserved failures and the non-closure statement are unchanged (CHECKS.md). Nothing here is a cap
  proof, a full-premise adverse sequence, or Green-37 closure; Lean was not run.
