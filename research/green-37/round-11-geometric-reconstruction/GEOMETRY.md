# Round 11 — geometric reconstruction

## 1. Exact legal middle completion

For an output $o=(z,y)$ and candidate $U=u$, the equations
$P_s(A)=u$, $P_r(A)=z$ determine $A$. The output determines $W_r$, hence
$D=(W_r-u)/\lambda_r$; direction uniqueness determines $C$, then $V=P_v(C)$,
and $(U,V)$ determines the middle line $B$. A walk exists exactly when all
three reconstructed lines are in $G$. This retains legal middle support and
avoids the Round-07 outer-only shift error.

The genuine mass and posterior are
$$q_o(u)=\frac{\mathbf 1_{\{A_{u,z},B_u\in G,\ d_u\in d(G)\}}}
{\deg_s(u)\deg_v(V_u)},\qquad
\Pr(O_r=o)=\frac1N\sum_uq_o(u),\qquad
\pi_o(u)=\frac{q_o(u)}{\sum_{u'}q_o(u')}.$$
See `candidates/m8/RESULTS.md`, `candidates/m9/POSTERIOR_CALCULUS.md`,
`candidates/m14/THEOREMS.md` and their lead replays.

## 2. Collision geometry

For distinct legal walks, an $O_r$-collision requires the same $Y$, distinct
$A$, and the unique slope at which $P_r(A)=P_r(A')$. It can occur at at most
one $r$. Sharing any of $A,B,C$ prevents an off-diagonal collision. Thus every
$(O_r,O_t)$-fibre, $r\ne t$, has size one. This is an upper collision budget
with the wrong polarity for the reverse-entropy target.

On a one-dimensional integer/rational graph,
$$\sum_{t\in\mathbb Q}\sum_x n_{t,x}(n_{t,x}-1)=N(N-1).$$
Outer caps at height at most $T$ therefore imply
$T\le M^{1/2+o(1)}$ for an outer-extremal sequence at $h>1$.
The posterior-fibre affine law is
$$D=\eta d(A)+\beta_o,\qquad \eta=(r-u)/c,\quad \beta_o=(Y_0-Z_r)/c,$$
with corrected denominator congruences
$q_r,q_\eta\mid\Delta d_A$ and $|p_\eta|\mid\Delta d_C$.
See `candidates/m3/collision_fiber_rigidity.md` and
`candidates/m4/THEOREMS.md`.

## 3. Bounded-degree algebraic projection-rank budget

For degree-at-most-$D$ polynomial maps $a,d:\mathbb F_p^n\to\mathbb F_p^m$,
with $d$ injective and $\operatorname{rank}Dd=n$, put $P_t=a+td$. For distinct
slopes $t$,
$$\sum_t(n-\operatorname{rank}DP_t)\le n.$$
The proof writes $DP_t=(L+tI)Dd$ on $W=\operatorname{im}Dd$ and uses
independence of eigenspaces for distinct $t$. The reviewed value-set proof
uses only closed-fibre components meeting the nonzero-minor locus and gives
$|F(\mathbb F_p^n)|\ge C^{-1}p^{\operatorname{rank}DF}$ for fixed $n,m,D$ and
large $p$.

Consequently bounded-degree finite-field algebraic families cannot satisfy an
unbounded-roster outer-extremality premise at $h>1$. At $h=5/3$ at most two
slopes can be outer-capped. The Round-10 nonlinear family saturates the
budget: coranks $2+2+1=5$, forcing the third projection exponent $4/3$.
This does not transfer to rational boxes or degree-growing maps; see
`candidates/m1/artifacts/THEOREM.md`.

## 4. Affine-linear diagonalizable parameterizations

For $G=\{(Pv+q,v):v\in S\}$ with diagonalizable $P$, three distinct slopes
$s,u,v$ satisfy
$$|G|^2\le |P_s(G)|\,|P_u(G)|\,|P_v(G)|.$$
Each eigenspace block appears in at least two of the three projections, so
Shearer/Loomis–Whitney applies. Three outer caps therefore force
$h\le3/2+o(1)$. Invertibility is governed by $-t\notin\operatorname{spec}(P)$;
old-profile conclusions for another slope $r$ also require
$-r\notin\operatorname{spec}(P)$, since additional eigenspaces can be killed.

The rational box $P=\operatorname{diag}(0,-1,-2)$, $S=[L]^3$ attains the
boundary exactly: $|G|=L^3$ and the three special projections have size $L^2$.
Its scalar-Sat limit has $h=3/2$, $q=2$, $y\to3/2$,
$H(Z_1,W_1)/\log M\to2<13/6$ and $w_1\to1/2>1/3$. Every slope outside
$\{0,1,2\}$ is injective, so the full outer roster fails. See
`candidates/m7/THEOREM.md`.

## 5. Total projection defect and products

Define
$$\mathcal B(G)=\sum_{t\in\mathbb Q}\log\frac{|G|}{|P_t(G)|}.$$
Only at most $\binom N2$ slopes contribute. For every finite roster
$\Lambda$ of size $L$,
$$\max_{t\in\Lambda}|P_t(G)|
\ge |G|\exp(-\mathcal B(G)/L).$$
If $\mathcal B(G)\le b\log|G|$ and $L>b$, then
$$|G|\le\Big(\max_{t\in\Lambda}|P_t(G)|\Big)^{L/(L-b)}.$$
The defect is additive under Cartesian products. Davis's P1 premise at $h>1$
forces $\mathcal B(G_n)/\log|G_n|\to\infty$ by a fixed-roster argument that
does not multiply a growing roster by $o(1)$. This excludes bounded-defect
classes and full products of uniformly bounded-size factors. It does not
cover high-defect nonproduct or arbitrary moving-restriction geometries; see
`candidates/m10/GLOBAL_DEFECT.md`.

The separate product lemma in `candidates/m14/THEOREMS.md` gives, exactly,
$$\log|G|/\log m\le h_2\left(1+\frac{\log(m_2/m_2^\circ)}{\log m}\right).$$
With at least two roster slopes, $h_2\le2$, and the asymptotic form needs
$\log(m_2/m_2^\circ)=o(\log m)$. Products of two bounded-exceptional graphs
remain bounded-exceptional.

## 6. Pencil incidence and exact independence

The matrix $\mathcal N_r[z,U]$ records incidence between the $P_r$- and
$P_s$-pencils. Exact independence $Z_r\perp W_r$ is equivalent to
$\mathcal N_r\gamma_w=\Pr(W_r=w)\mathbf n/N$ for every occurring $w$; a zero
kernel then forces $A\perp W_r$ and $z_r=a$. Matched $s$-pencils give a
singular kernel and exact independence. No asymptotic stability from
$K_r\to0$ is claimed. The full-$J$ nested direction sets split the remaining
loss into direction membership, legal middle completion and middle-degree-bin
membership. See `candidates/m11/G1_legal_transversal.md` and its mandatory
reading corrections.

## 7. Rational lifting boundary

Inside the Round-10 m2 algebraic locus, every projection with
$t\notin\{0,1,2\}$ is injective over any field of characteristic not two.
Thus no unbounded-height rational outer-extremal sequence at $h>1$ can be
supported inside that locus. The balanced rational box reaches exponent $3/2$
on exactly the three special slopes and exponent $1$ on every fourth slope.
Outside this algebraic class, the 62/12 construction shows that nonlinear
base maps can exceed $3/2$ on three rational slopes; the full roster still
fails. See `candidates/m3/rational_lift_obstruction.md`,
`candidates/m7/THREE_SLOPE_COUNTEREXAMPLE.md` and
`candidates/m14/THEOREMS.md`.
