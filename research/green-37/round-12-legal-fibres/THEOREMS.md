# Round 12 — accepted theorem ledger

These are **scoped, lead-reviewed results**, not publication-novelty claims, SnakeMath
admissions, canonical acceptance or Green-37 closure. Links point to preserved artifacts.
The correction notices in `issues/` are part of the corresponding results.

## 1. Exact four-slope SD obstruction (m14/d8)

For $R_0=\{0,1,2,4/3\}$ and every rational affine image,
$$\beta(R_0)\ge\frac{167}{100}=1.67>\frac53.$$
A 16-atom type-class graph gives the exact integer inequality $N^{100}>M^{167}$;
Cartesian powers refute $SD(R_0,\beta)$ for every $\beta<167/100$. The independent shadow
observed that the strict gap also refutes the endpoint $\beta=167/100$ after tensoring,
although the member theorem was stated below it. This is graph-only, not a
$\mathrm{Sat}(h)$ adverse sequence or a cap. See
[m14](candidates/m14/FOUR_SLOPE_OBSTRUCTION.md) and
[the shadow review](candidates/m15/SHADOW_REVIEW.md).

## 2. Independent asymptotic pencil countercontrols (m15/d12)

The perturbed-pencil family has
$$\ker\mathcal N_r=0,\qquad K_r=\frac{\log k}{n},\qquad I(U;W_r)=\log k.$$
With $n=k^5$ and $N=k^6$,
$$K_r/\log N=\frac1{6k^5}\to0,\qquad I(U;W_r)/\log N\to\frac16.$$
Thus small normalized $K_r$ with a positive normalized information gap does not alone imply
eventual pencil singularity. This family fails outer caps and $\mathrm{Sat}(h)$, so it does
not refute a full-premise stability theorem.

The same review confirms that the max-atom formula uses the **minimum** middle-degree
product. The six-line control has degree products $2,3$, masses $1/12,1/18$, and total
$T_r=17/18$, not $11/12$. See
[m15 kernel countercontrol](candidates/m15/KERNEL_COUNTERCONTROL.md) and
[issue 01](issues/01-shadow-review/README.md).

## 3. Diagonal legal-fibre identity (m13/d3)

When $c=r-u$,
$$Y-Z=c\bigl(d(C)-d(A)\bigr).$$
Direction uniqueness therefore makes $Y=Z$ force $A=C$; the two incidence conditions then
force $B=A$. Hence
$$L(z,z)=\{(A,A,A):P_r(A)=z\},$$
with genuine masses and full-$J$ cells determined directly by the outer pencil. No extra
legal-middle loss occurs on diagonal outputs. Off-diagonal loss remains nonredundant.
The oracle replay covered 62 diagonal outputs, 71 diagonal walks and 88,620 pair/slope
comparisons, with all tamper controls. See [m13](candidates/m13/REPORT.md).

## 4. Old-cap premise ledger and witness-slope saturation (m10/d14)

For $t\ne s,v$, generated-pair interpolation gives
$$W_r=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C),
\qquad t'=v+\lambda_r\frac{t-v}{t-s}.$$
The localized first cut is
$$2h-x_v-z_r=\gamma^*_{R'}(Q^*_{R'}-z_r).$$
The old cap consumes generated-pair entropies on one witness translate, not chain
attainment. At a witness slope $t_0$,
$$H(P_{t_0}(A)\mid Y)/\log M\ge a/\gamma-o(1),
\qquad w_{t_0}\le a-a/\gamma+o(1).$$
Each slack source is at most $\delta(h)+o(1)$ there, so a cap carried by one source forces
the other two to vanish there. The initial Round-05 polarity overstatement was rejected;
margin-zero (6.4) remains open and compatible. See
[m10](candidates/m10/THEOREM.md) and [issue 02](issues/02-m10-polarity/README.md).

## 5. Dual-pencil incidence capacity (m6/d13)

For $m\ge2$ capped slopes and $N=|G|\ge2M$,
$$\boxed{mN\le512M^2.}$$
Consequently $m\le\mathbf M^{2-h+o(1)}$ and $T\le\mathbf M^{1-h/2+o(1)}$; at $h=5/3$ these
exponents are $1/3$ and $1/6$. Sheared grids prove $\Theta(M^2/N)$ order sharpness before
adding chain premises. The crossing-lemma prose has a separate constant typo ($64$, not
$32$); the Szemerédi–Trotter constant used in the proof is correct. See
[m6](candidates/m6/HIGH_DEFECT_INCIDENCE.md) and
[issue 03](issues/03-st-constant/README.md).

## 6. Projection-degree concentration and the central-window target (m1/d9)

For $d_t$ and $\mu_t=|G|/|P_t(G)|$, define
$$\Phi_t=\log_2|P_t(G)|-H(P_t(B))\ge0.$$
Then, for uniform $g\in G$,
$$\mathbb E[1/d_t]=1/\mu_t,\qquad
\Pr(d_t<\mu_t2^{-s})\le2^{-s},$$
$$\Pr(d_t>\mu_t2^s)\le(\Phi_t+2)/s,\qquad
\mathbb E|\log_2(d_t/\mu_t)|\le\Phi_t+4.$$
Saturation $x_t=1$ with outer caps forces $\Phi_t=o(\log M)$, excluding fixed-power
degree-dispersed adverse regimes and localizing the target to central windows (CW).
The $Q=105$, $r=4$ certificate shows that the stronger minimum-bin obligation (MB) can fail
where the reverse-entropy target holds. See [m1](candidates/m1/THEOREM.md).

## 7. Arbitrary middle-degree profiles and non-negligible bin loss (m3/d10)

Every simple bipartite graph is realizable as the middle-degree incidence graph of a
direction-unique rational graph. Direction uniqueness alone therefore imposes no
comonotonicity, interval restriction or deterministic coupling of the two degree bins.
For the explicit product family, $J\sim\mathrm{Bin}(m,1/5)$,
$$\frac{\mathcal B_k}{k}\to\frac{\log2-H(1/5)}4
=\frac{13}{20}\log2-\frac14\log5>0,$$
and
$$\frac{\mathcal L_k}{\log N_k}\to\frac45\log_5 2-\frac14>\frac1{30}.$$
This genuine rational family has effective height $1$ and fails outer caps, so it is not a
full-premise adverse sequence. Auxiliary display (2.4) is corrected to an inequality using
$|P_s|\le N\le\sum_V\deg_v(V)^2$; the main theorem is unaffected. See
[m3](candidates/m3/RESULTS.md) and [issue 04](issues/04-moment-bound/README.md).

## 8. Algebraic-degree exclusions and three-slope records (m4/d5)

Under outer caps, total algebraic-curve degree and interpolating-polynomial degree satisfy
$$D\ge(1-o(1))\frac NK=M^{h-1-o(1)}.$$
At $h=5/3$, the required degree is at least $M^{2/3-o(1)}$. New exact constructions are
$$K=8,N=34:\ \log_8 34=1.695820947\ldots>5/3>\alpha,$$
$$K=6,N=20:\ \log_6 20=1.671950016\ldots>5/3.$$
Cartesian powers refute all smaller three-slope exponent bounds. Their outside projection
caps fail exactly, so these are not full-premise adverse sequences. The ST height work
overlaps m6 and is not double-counted. See [m4](candidates/m4/THEOREMS.md).

## 9. Constructive finite-roster SD bounds (m5/d2)

The exact dictionary between finite direction-unique $SD(R,\beta)$ and Tao's
$SD_\pi(R^*;-1)$ is proved, including fiber-section in both directions. The dual-pair
lemma gives exponent $7/4$ with constant $2$. Explicit rosters include
$$\{0,1/2,1,2\},\qquad\{0,1/3,3/7,1\},\qquad
\{0,1/(a+1),1/(a+2),1\}.$$
One-step lifting gives $2-1/(2\beta)$. Iteration has roster sizes $4,8,17,35,71$ and
exponents
$$7/4,\ 12/7,\ 41/24,\ 70/41,\ 239/140,$$
decreasing toward $1+1/\sqrt2$ from above. In particular
$$1.67\le\beta(\{0,1,2,4/3\})\le1.75.$$
There is no $\beta<5/3$ advance. See [m5](candidates/m5/REPORT.md).

## 10. Fixed-atom exclusion and collision recurrence (m7/d6)

Every distinct atom pair yields at most one collision slope. Outside a fixed finite
collision roster, every projection is injective on every fixed-atom word set, including
arbitrary multiplicities, type classes, symmetric restrictions and Cartesian powers.
P1 at $h>1$ therefore fails by fixed-roster pigeonhole. The m14 atom set has exactly 17
collision slopes; $t=3,-1,1/2$ are injective on every scaling.

For varying atoms with $|F_n|\le J$, at most $J$ slopes can be nonrecurrent collision
slopes, and every nonrecurrent slope must eventually lie in $F_n$. Growing-atom recurrent
families and general nonlinear graphs remain open. See
[m7](candidates/m7/FIXED_ATOM_TYPE_CLASS_EXCLUSION.md).

## 11. Quantitative near-kernel/pencil stability (m2/d7)

With $T=P_{Z_r\mid U}$, $\Pi_r$ the orthogonal projector onto $\ker T$ and $\sigma_+(r)$
the least nonzero singular value,
$$K_r\ge\frac{\sigma_+(r)^2}{2}
\sum_w p_W(w)^2\log\frac1{p_W(w)}
\|(I-\Pi_r)(r_w-1)\|^2_{L^2(\pi_U)}.$$
The weighted defect vanishes exactly when $K_r=0$ and pencil balance holds. The maximum-atom
bound $p_W(w)\le|P_s(G)|/N$ supplies a normalized constant-margin form. The covered spectral
regime proves the full joint cap when
$\widetilde\Lambda_r\ge\delta(h)/I_{\min}(h)+\varepsilon$; at $h=5/3$ the threshold is
$1/4$. Any adverse sequence must instead satisfy
$$\sigma_+(r)^2\mathcal Q_r<\frac1{10}+o(1),\qquad
I(U;W_r)>\frac{2}{15}\log M+o(\log M).$$
The four-line non-vacuity example has $\Lambda=0.300561>1/4$ and formal normalized
$\widetilde\Lambda=5/18>1/4$. See [m2](candidates/m2/NEAR_KERNEL_STABILITY.md).

## 12. Exact $Y$-fibre partition and corrected spread decomposition (m9/d16)

The exact slope-partition identity is
$$\sum_{r\in\mathbb Q}(L_r(\xi)-1)=n_{y(\xi)}-1,$$
with dyadic-bin and second-moment versions. The accepted necessary condition uses
$$\log|R_n|-\log2-\Pr_w(n_{Y,J}<|R_n|)\log(1+|R_n|)$$
on the left. On admissible ranges the correction is $o(\log M)$, so it adds nothing beyond
the existing reservoir bound. The initial wrong-sign form was rejected. YFSE($\eta$) and
the per-slope budget remain count-form restatements, not a cap. See
[m9](candidates/m9/LIMIT_OBJECT.md) and [issue 05](issues/05-m9-sign/README.md).

## 13. Legal modification calculus — restricted scope (m11/d15)

For an output $o=(z,y)$, put $w=(y-\alpha_rz)/\beta_r$. The accepted Theorem 1 represents
the legal fibre as
$$\mathcal U(z)\cap\mathcal U_w$$
with exact masses $\gamma_w(U)$ and posterior $\pi_o(U)$, and proves
$H(B\mid W_r=w)=H(U\mid W_r=w)$. Deletion and addition have exact total-variation identities,
and entropy-continuity bounds make sufficiently small modifications invisible at exponent
scale. Regular constant-fraction restrictions preserve the listed $x_t$ and $Q$ constraints;
the $y=h$ premise survives exactly through the stated $Y$-typicality condition, with the
lead's direct-survival-event proof for Theorem 3(ii).

Theorem 5 is accepted only for its finite restricted-intersection and reweighted-posterior
formulas. The exact usage identities are
$$u_A(g)=|\Lambda_{U_g}|,\qquad u_B(g)=\deg_s(U_g)\deg_v(V_g),\qquad
u_C(g)=\sum_{U\in N_E(V_g)}\deg_s(U).$$
The accepted conditional-independence identity is
$$I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U).$$
The stale code-header identity $I(X;D\mid Z_r)=H(Z_r)-H(V)$ and its consequences are false.
The per-line $\Theta(M^{4/3})$, total $\Theta(M^3)$, forced fibre-shrinkage and forced
$\Theta(N)$ deletion assertions are not established and are excluded. Obligation V remains
open, not a pinned-support classification. The defective whole-pencil control was replaced
by a corrected lead control with $N'=20$ and exact independence. See
[m11 lead review](candidates/m11/LEAD_REVIEW.md) and
[issue 06](issues/06-m11-modification/README.md).

## Custody only (m16/d1)

m16 is accepted strictly for deterministic custody and replay, not mathematical approval:
all eight source gates, Round-11 manifest 413/413, the original 362-artifact manifest,
70 command records with seven preserved failures, and 14 hostile tests passed. A later
finalization produced a separate 367-artifact, 89-JSON-file snapshot. Original and updated
manifest hashes are preserved independently. At closeout, the original manifest still passes
362/362; the later receipt has two current-byte mismatches and is retained as a historical
receipt (365/367 current matches), not a clean current pass. See
[m16](candidates/m16/README.md), [the verdict ledger](candidates/lead-verdicts.json), and
[the custody recheck](verification/M16_FINALIZE_RECEIPT_CHECK.json).
