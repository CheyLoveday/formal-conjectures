# Round 11 — accepted theorem ledger

These are scoped results reviewed in this round, not claims of publication
novelty or canonical admission. Links point to the preserved member artifacts;
`issues/01-lead-review-corrections/README.md` is mandatory for m11 and m14.

## 1. Legal posterior and weighted incidence (m8, m9, m14)

On every finite direction-unique rational graph with the genuine three-line
chain, output plus $U$ reconstructs the full legal walk. The posterior weights
are reciprocal middle-degree products. Consequently
$$T_r=\sum_o\max_{\xi\in o}w_\xi
=\frac1N\sum_o\frac1{\min_{\xi\in o}(\deg_s\deg_v)},$$
and $H(U\mid O_r)=H(\Xi\mid O_r)$. The formulas include every exceptional legal
stratum and are independent of saturation. See
[candidates/m8/RESULTS.md](candidates/m8/RESULTS.md),
[candidates/m9/POSTERIOR_CALCULUS.md](candidates/m9/POSTERIOR_CALCULUS.md), and
[candidates/m14/THEOREMS.md](candidates/m14/THEOREMS.md).

## 2. Exact entropy and signed-deficit identities (m4, m5, m9)

The reviewed ledger gives
$$H(O)=H(Z)+H(D\mid U)+J=x+z-K,\qquad J+K=H(W)-H(D\mid U),$$
$$I(Z;Y)=K+H(Y)-H(W),\qquad
I(Z;U\mid W)=H(Z)+H(U)-H(A)-K,$$
and, exactly,
$$I(X;D)=H(X)+H(V)-H(X,V),\quad I(X;Y)-I(X;D)=H(Y)-H(D).$$
The four normalized residual forms are in
[candidates/m9/POSTERIOR_CALCULUS.md](candidates/m9/POSTERIOR_CALCULUS.md).
The abstract old-cap law gives $-1/30$ in each form, so no positive gain
follows from information algebra alone.

## 3. First-cut stability (m5)

For $q=2-\rho$, $x_v=1-\alpha_v$,
$$\Sigma-H(O)/\log M\ge-\delta+\frac{h\rho+\alpha_v}{h-1}+o(1).$$
Thus the target holds whenever
$(h\rho+\alpha_v)/(h-1)\ge\delta+o(1)$. At $h=5/3$, a violation requires
$q>2-1/75-o(1)$ and $x_v>44/45-o(1)$, in addition to the usual pointwise
bounds. Exact $\mathrm{Sat}(h)$ gives no fixed rate, so this is a threshold,
not a cap proof. See [candidates/m5/THEOREM.md](candidates/m5/THEOREM.md).

## 4. Dyadic effective fibres and dispersion (m2, m8)

The effective count $N_o=Z_o2^{j^*(o)}$ satisfies
$$1/(4N_o)<a_o\le1/N_o,\qquad H_o=\log_2N_o+S_o+R_o,$$
with $S_o\ge0$ and $R_o\in[0,2]$. Moreover
$$T_r^2\le\mathbb E\mathcal C\le T_r,\qquad
T_r\le T_r^{(J)}\le B^2T_r,$$
and $T_r^{(J)}$ is factor-$4$ comparable to $\mathbb E[1/L_{O,J}]$.
The entropy target is equivalent to
$\mathbb E\log L_{O,J}\ge R(h)\log M+o(\log M)$. Max-atom and collision
bounds are strictly stronger; genuine rational powers make dispersion
arbitrarily large. See [candidates/m2/artifacts/THEOREM.md](candidates/m2/artifacts/THEOREM.md).

## 5. Exact independence rigidity and full-$J$ incidence loss (m11)

Let $\mathcal N_r[z,U]$ record whether the line through $z$ at $r$ and $U$ at
$s$ belongs to $G$, and let $\gamma_w(U)=\Pr(A_U,W_r=w)$. Then $Z_r\perp W_r$
if and only if, for every occurring $w$,
$$\mathcal N_r\gamma_w=\frac{\Pr(W_r=w)}N\,\mathbf n,$$
equivalently $\gamma_w-\Pr(w)\mathbf1/N\in\ker\mathcal N_r$. If the kernel is
zero and $K_r=0$, then $A\perp W_r$ and $z_r=a$. Matched $s$-pencils realize
the singular alternative with exact independence. This is an **exact $K_r=0$**
theorem; no asymptotic $K_r\to0$ stability claim is accepted.

The full-$J$ legal loss satisfies
$$\mathbb E\log\frac{n_{Z,J_s}}{|L_J|}
=I(A;W_r,J_v\mid Z,J_s)-\mathbb E D_J,\qquad D_J\in[0,2),$$
and differs from $I(A;Y\mid Z)$ by $O(\log\log N)$. The nested direction,
legal-middle and middle-degree-bin sets give an exact incidence-form
obligation. The accepted within-$J$ posterior bracket is $(1/4,4)$.
See [candidates/m11/G1_legal_transversal.md](candidates/m11/G1_legal_transversal.md)
and the correction notice.

## 6. Collision and rational-height rigidity (m3, m4, m8)

Distinct legal walks collide at $O_r$ for at most one $r$; sharing $A$, $B$ or
$C$ prevents collision. In one dimension,
$$\sum_{t\in\mathbb Q}\sum_xn_{t,x}(n_{t,x}-1)=N(N-1),$$
which gives $T\le M^{1/2+o(1)}$ under the outer-extremal height premise.
The posterior-fibre affine law and corrected denominator congruences are in
[candidates/m3/collision_fiber_rigidity.md](candidates/m3/collision_fiber_rigidity.md).
These identities do not have the polarity needed for a reverse-entropy bound.

## 7. Bounded-degree finite-field rank budget (m1)

For fixed-degree polynomial maps with $\operatorname{rank}Dd=n$,
$$\sum_{t\in T}(n-\operatorname{rank}D(a+td))\le n.$$
A closed-fibre component argument gives
$|F(\mathbb F_p^n)|\ge C^{-1}p^{\operatorname{rank}DF}$ uniformly for fixed
$n,m,D$ and large $p$. Hence no such algebraic family satisfies an
unbounded-roster outer-extremality premise at $h>1$; at $h=5/3$ at most two
slopes can be capped. The Round-10 nonlinear family has coranks $2+2+1=5$ and
forced third exponent $4/3$. Rational and degree-growing graphs are outside
scope. See [candidates/m1/artifacts/THEOREM.md](candidates/m1/artifacts/THEOREM.md).

## 8. Affine-linear Shearer exclusion and box rigidity (m7)

For $G=\{(Pv+q,v):v\in S\}$ with diagonalizable $P$ and three distinct slopes,
$$|G|^2\le |P_s(G)||P_u(G)||P_v(G)|.$$
Thus three outer caps force $h\le3/2+o(1)$. Product boxes satisfy
$q=2h-x_s$ when $s,u,v$ are distinct and $q=h+x_u-x_s$ when $u=v$; scalar Sat
therefore forces $h=3/2$ or $h=2$, respectively. The explicit rational box
attains $h=3/2$ with a $1/6$ cap margin but fails every generic outer cap.
See [candidates/m7/THEOREM.md](candidates/m7/THEOREM.md).

## 9. Global projection defect (m10)

The total defect $\mathcal B(G)=\sum_t\log(|G|/|P_t(G)|)$ is finite, additive
under products and satisfies
$$\max_{t\in\Lambda}|P_t(G)|\ge |G|\exp(-\mathcal B(G)/|\Lambda|).$$
Davis P1 at $h>1$ forces $\mathcal B(G_n)/\log|G_n|\to\infty$. Therefore
bounded-defect classes and full products of bounded-size factors cannot be
extremal at $h>1$. Arbitrary high-defect and moving-restriction geometries
remain open. See [candidates/m10/GLOBAL_DEFECT.md](candidates/m10/GLOBAL_DEFECT.md).

## 10. Bounded-exceptional products (m14)

For a product with $E(G_1)$ the noninjective slopes of one factor,
$E(G_1\times G_2)=E(G_1)\cap E(G_2)$ and the exact finite inequality of
`THEOREMS.md` L2 holds. With at least two roster slopes, $h_2\le2$ and
$\log(m_2/m_2^\circ)=o(\log m)$, the product height is $h_2+o(1)$. The p-box
and $x_r/K_r$ corrections in the notice are mandatory. Finite balanced-box
entropies prove no asymptotic Sat realization.

## 11. Literal linear-interface rank budget (m5)

For $d\times n$ matrices with $\operatorname{rank}D=d$,
$$\sum_{\lambda\ne0}(d-\operatorname{rank}(U+\lambda D))
\le\dim(\operatorname{row}U\cap\operatorname{row}D).$$
The bound is sharp and yields intersection dimension $2$ at the Round-10 old
linear profile. It does not cover rational scalar graphs or nonlinear chains.

## 12. Davis/Green–Ruzsa/SD transport (m6)

For finite rational $R$ with $|R|\ge2$ and $\beta<h$, $SD(R,\beta)$ excludes
Davis `strict.md`(3) extremal sequences at exponent $h$. No single finite $R$
works at exponent $1$; Green 37 is equivalent to finite rosters with
$SD(R_\varepsilon,1+\varepsilon)$ for every $\varepsilon>0$, equivalently
$\inf_R\beta(R)=1$. Moreover
$$SD(R,\beta)\Longrightarrow \beta\ge\frac{|R|}{|R|-1}.$$
Thus $\beta<3/2$ needs at least four slopes and $\beta_j\downarrow1$ requires
$|R_j|\to\infty$. Davis's $\beta_D$ remains an imported premise. See
[candidates/m6/TRANSPORT_SD_ROUTE.md](candidates/m6/TRANSPORT_SD_ROUTE.md).
