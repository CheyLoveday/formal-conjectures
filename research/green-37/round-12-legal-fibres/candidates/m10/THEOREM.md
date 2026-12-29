# m10 (Round 12, direction d14) — old-cap / fresh-global-q stability: the premise ledger of the old cap and witness-slope pinning under Sat(h)

Member m10, swarm `smy8hzmhr`, Round 12 legal-fibre card (attempt `um-08eb616c…`).
Sources read in full before work: `research/green-37/round-12-legal-fibres/brief.md` (frozen card),
Round-11 `README.md`, `FRONTIER.md`, `THEOREMS.md`, `NEXT_ROUND.md`, `GEOMETRY.md`, `BUDGET.md`,
`COUNTERMODELS.md`, `issues/01-lead-review-corrections/README.md`, Davis `strict.md` §§1–2, and
`round-05-conditional-defect/evidence/d1-direct/proof.md`, `audit/m6-below-cubic/below_cubic.md`.

## 0. Outcome and scope (read first)

**Green 37 remains open; no uniform joint cap and no full-premise adverse sequence is claimed here.**
This note proves four bounded, exact-scope results about how the *old cap* (the Round-11 joint cap
$H(Z_r,W_r)/\log M\le 1+z_0=h/(h-1)+o(1)$, i.e. $5/2$ at $h=5/3$) depends on the *fresh global
$q$-maximality* premise, and one rigidity theorem about every Sat(h) sequence:

* **Lemma A / Lemma B / Lemma C (premise ledger of the old cap).** The old cap consumes the fresh
  global premise only through the **generated pair entropies** $Q(v;t,t'_r(t))=H(P_t(B),P_{t'}(C))$
  at the finitely many triples with $t$ in one bounded translate of a witness roster for Davis (2);
  it **never consumes chain attainment** ($Q(s;u,v)=q$) nor the upper bound $Q\le q$ at any other
  triple. The exact finite identity is $z_r=z_0(\gamma^*,Q^*,x_v)$ (Lemma B); in the limit it gives the
  **localized first cut** $z_r\le z_0(h,Q^*_r,x_v)+o(1)$ with $Q^*_r\le q$, strictly sharper than the
  old $z_0(h,q,x_v)$ whenever $Q^*_r<q$.
* **Theorem D (witness-slope pinning under Sat(h)).** Under all Sat(h) premises at
  $h\in(3/2,\alpha)$, for every witness exponent $\gamma>h$ there is a *fixed rational slope* $t_0$
  in a bounded translate of the witness roster, carrying a required slope on an infinite subsequence,
  along which $H(P_{t_0}(A)\mid Y)/\log M\ge a/\gamma-o(1)$, $a=2h-2$. Consequently
  $w_{t_0}\le a-a/\gamma+o(1)\to R(h)$ and $(1-x_{t_0})+(z_0-z_{t_0})+K_{t_0}\le\delta(h)+a(1/h-1/\gamma)+o(1)$.
* **Corollaries D1–D3.** (D1) For every $\varepsilon>0$ a required slope $t_0(\varepsilon)$ satisfies
  $x_{t_0}\ge1-\delta(h)-\varepsilon-o(1)$, $z_{t_0}\ge z_0-\delta(h)-\varepsilon-o(1)$,
  $K_{t_0}\le\delta(h)+\varepsilon+o(1)$ [$29/30,22/15,1/30$ at $h=5/3$] in every Sat(h) sequence:
  the old-cap profile of `FRONTIER.md` B is approached there. (D2) The exact target $w_r\ge R(h)-o(1)$
  is *tight* at the witness slope and cannot be uniformly strengthened by a fixed margin. (D3) Budget
  saturation: all three slack sources (first-cut premium, cap slack, $K_r$) are at most $\delta(h)+o(1)$
  at $t_0$ and sum to $\delta(h)-o(1)$ if the cap holds; no source can carry a fixed margin there, a
  cap carried by one source alone forces the other two to vanish, and the premium is pinned
  ($Q^*_{t_0}\ge2-\varepsilon(h)-o(1)$, $\varepsilon(h)=\delta(h)(h-1)/h=1/75$). The Round-05
  strengthening (6.4) (margin zero) is compatible with this and is not decided.
* **Theorem E (three-source slack budget; the remaining obligation in sharp form).**
  $\Omega_r\ge-\delta(h)+\dfrac{h(2-Q^*_r)+(1-x_v)}{h-1}+(1-x_r)+K_r-o(1)$; under Sat(h) the $x_v$ source is
  closed, so the uniform cap is equivalent to
  $\dfrac{h(2-Q^*_r)}{h-1}+(1-x_r)+K_r\ge\delta(h)-o(1)$ for all required $r$, and D shows the first
  term is $\le\delta(h)+o(1)$ at the moving witness slope.

Not bankable as closure: these are identities, a premise-consumption theorem, a rigidity theorem
and a sharp reconstruction; none supplies the missing $1/30$. The *new nonredundant obligation* left
is stated in §7. (Correction: an earlier version wrongly claimed that D1 refutes Round-05 (6.4);
that claim is withdrawn — see D3(i).)

## 1. Setting and exact identities (finite, no asymptotics)

$P_t(a,d)=a+td$; $G$ is a finite direction-unique rational graph, $N=|G|$; $L=\log M>0$ is a fixed
scale and every entropy is normalized by $L$. The genuine sampler: $B$ uniform on $G$; given $B$,
$A$ and $C$ are independent and uniform in the $s$-fiber of $P_s(B)$ and the $v$-fiber of $P_v(B)$,
$s\ne v$, $u\ne s$, $r\notin\{s,u\}$, $c\ne0$. Walk mass $1/(N\deg_s(B)\deg_v(B))$. Variables
$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),\quad X=P_u(A),\quad Y=X+cD,$$
$$Z_r=P_r(A),\quad \lambda_r=c\frac{r-s}{r-u},\quad W_r=U+\lambda_rD .$$
Normalized quantities (all along one finite graph):
$$h=\frac{\log N}{L},\quad x_t=\frac{H(P_t(B))}{L},\quad y=\frac{H(Y)}L,\quad z_r=\frac{H(W_r)}L,\quad
K_r=\frac{I(Z_r;W_r)}L,\quad b_r=\frac{H(Z_r\mid Y)}L .$$

**Lemma 1 (exact chain identities).** For every finite direction-unique graph and genuine chain:
$$H(A)=H(B)=H(C)=H(D)=\log N,\qquad H(B,C)=2\log N-H(V),\qquad H(A,B,C)=3\log N-H(U)-H(V),\tag{1.1}$$
$$(B,W_r)\leftrightarrow(B,C),\qquad H(B\mid W_r)=2\log N-H(V)-H(W_r),\tag{1.2}$$
$$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r,\qquad W_r=\frac{r-s}{r-u}Y-\frac{u-s}{r-u}Z_r,\qquad
(Z_r,Y)\leftrightarrow(Z_r,W_r),\qquad H(Z_r,Y)=H(Z_r,W_r),\tag{1.3}$$
$$\frac{H(Z_r,W_r)}L=x_r+z_r-K_r,\qquad b_r=x_r+z_r-K_r-y,\tag{1.4}$$
$$\Omega_r:=T(h)-\frac{H(Z_r,W_r)}L=(1-x_r)+(z_0-z_r)+K_r-\delta(h),\tag{1.5}$$
where $T(h)=h+\frac{2h-2}h$, $z_0=\frac1{h-1}$ ($h>1$), $\delta(h)=1+z_0-T(h)=\dfrac{4h-2-h^3}{h(h-1)}$,
$K_r\ge0$. (1.3) needs $r\ne s,u$ (the coefficients are nonzero). (1.5) is pure algebra from (1.4).
Also the sumset lower bound (polarity control): since $W_r-U=\lambda_rD$,
$$H(W_r)\ \ge\ H(W_r\mid U)=H(D\mid U)=H(U,D)-H(U)=H(B,C)-H(U)=2\log N-H(U)-H(V).\tag{1.6}$$

*Proof.* (1.1): uniform marginals come from the balanced kernel; $H(B,C)=\log N+\mathbb E\log\deg_v(V)$
and $H(V)=\log N-\mathbb E\log\deg_v(V)$; similarly $H(A,B)=2\log N-H(U)$ and, given $(A,B)$,
$C$ is uniform in the $v$-fiber of $V$, so $H(A,B,C)=H(A,B)+\log N-H(V)$. Also $(A,Y)$ determines
the whole walk, so $H(A\mid Y)=H(A,B,C)-H(Y)$. (1.2): given $B$, $W_r-P_s(B)=\lambda_rD$ determines $D$,
hence $C$ by direction uniqueness; conversely $(B,C)$ determines $W_r$. (1.3): the two affine maps are
inverse. (1.4): definitions. (1.5): $x_r+z_r-K_r=(1+z_0)-[(1-x_r)+(z_0-z_r)+K_r]$. $\square$

These agree with the Round-11 ledger ($H(O)=x+z-K$, $J+K=z-a$ at saturation, $I(Z;Y)=I(Z;W)+H(Y)-H(W)$
with $H(Z,Y)=H(Z,W)$); no Round-10 false form is used.

## 2. The generated-pair family and the exact localized first cut

For $t\ne s,v$ define the **generated parameter**
$$t'_r(t):=v+\lambda_r\frac{t-v}{t-s}\ne v,\qquad\text{and}\qquad Q(v;t,t'):=H\big(P_t(B),P_{t'}(C)\big),$$
the pair entropy of the legal chain whose middle line is $C$ (uniform on $G$) with first line $B$
through $P_v(C)$, evaluated at $(t,t')$. By symmetry of the chain law this is Davis's $Q(v;\cdot,\cdot)$,
a member of the family over which the fresh global supremum $q_n$ is taken whenever $t,t'$ are available.

**Lemma A (exact generated-pair identity).** On every walk,
$$W_r=\frac{s-v}{t-v}\,P_t(B)+\frac{t-s}{t-v}\,P_{t'}(C),\qquad t'=t'_r(t),\qquad t\ne s,v.\tag{2.1}$$
Hence $H(P_t(B),W_r)=H(P_t(B),P_{t'}(C))=Q(v;t,t')$ and $H(P_t(B)\mid W_r)=Q(v;t,t')-H(W_r)$ exactly.
Also $Q(v;t,t')\le H(B,C)=2\log N-H(V)$.

*Proof.* $P_t(B)=V+(t-v)d_B$, $P_{t'}(C)=V+(t'-v)d_C$; the coefficients of $d_B$ cancel:
$\frac{s-v}{t-v}(t-v)+\frac{t-s}{t-v}(v-s)=0$, and $\frac{t-s}{t-v}(t'-v)=\lambda_r$. The pair is a
function of $(B,C)$. $\square$

For a finite roster $R'$ with $t\ne s,v$ for all $t\in R'$, put
$$Q^*_{R'}:=\max_{t\in R'}\frac{Q(v;t,t'(t))}L,\qquad
\gamma^*_{R'}:=\frac{H(B\mid W_r)}{\max_{t\in R'}H(P_t(B)\mid W_r)}\in[1,\infty),\qquad
z_0(\gamma,Q,x_v):=\frac{\gamma Q-2h+x_v}{\gamma-1}.$$

**Lemma B (exact localized first cut).** If $\max_{t\in R'}H(P_t(B)\mid W_r)>0$ then, exactly,
$$2h-x_v-z_r=\gamma^*_{R'}\,(Q^*_{R'}-z_r).\tag{2.2}$$
If $\gamma^*_{R'}\ne1$ then $z_r=z_0(\gamma^*_{R'},Q^*_{R'},x_v)$; if $\gamma^*_{R'}=1$ then
$Q^*_{R'}=2h-x_v$. For every $\gamma\ge\gamma^*_{R'}$ (in particular every $\gamma\ge1$ when the
maximum is nonnegative) $z_r\le z_0(\gamma,Q^*_{R'},x_v)$ whenever $\gamma>1$.

*Proof.* $H(B\mid W_r)=2\log N-H(V)-H(W_r)$ by (1.2); $H(P_t(B)\mid W_r)=Q(v;t,t')-H(W_r)$ by Lemma A;
divide by $L$, take the maximum over $R'$, and use the definition of $\gamma^*$. The last sentence:
$2h-x_v-z_r=\gamma^*(Q^*-z_r)\le\gamma(Q^*-z_r)$ since $Q^*-z_r\ge0$. $\square$

Interpretation: the first cut of Davis, applied to $B\mid W_r$ with a roster $R'$, produces exactly
$z_r\le z_0(\gamma,Q^*_{R'},x_v)$; the only inputs are the witness exponent $\gamma$ available for
$B\mid W_r$ on $R'$ and the $|R'|$ generated pair entropies. Nothing else about $q$ enters.

## 3. Asymptotic premises

Along a sequence $(G_n,M_n,T_n,F)$ as in Davis (3): $|G_n|=M_n^{h+o(1)}$, $|P_t(G_n)|\le M_n^{1+o(1)}$
uniformly over available $t$ ($\operatorname{ht}(t)\le T_n$, $t\notin F$, $|F|$ bounded). Available
parameters have height $T_n^{o(1)}$; boundedly many field operations on them stay available. Witness
inequality (2): for every $\gamma>h$ there is a finite roster $R_\gamma$ with
$H(X\mid W)\le\gamma\max_{t\in R_\gamma}H(P_t(X)\mid W)$ for every line variable $X$ on a graph and
every finite $W$; every rational translate of $R_\gamma$ is again a witness. Bounded integer translates
avoid any bounded set of forbidden parameters that may vary with $n$ (Davis §1), with the number of
candidate translates bounded in terms of $|F|$ and $|R_\gamma|$ only. Required slopes $r$: available,
$r\notin F\cup\{s_n,u_n\}$, in the smaller-height range ($\log T'_n=o(\log T_n)$).

**Sat(h) scalars** ($h\in(3/2,\alpha)$): $q_n\to2$, $y_n\to h$, $x_{s_n},x_{u_n},x_{v_n}\to1$, with
$q_n$ the *fresh global* supremum: for every index $n$, $q_n=\sup Q(\sigma;u',v')$ over all available
moving triples **of the graph $G_n$ that carries the chain at that index** (recomputed afresh on
whatever restriction or power produced $G_n$), and the sampled chain triple attains it,
$Q(s_n;u_n,v_n)=q_n+o(1)$. Only two consequences of this premise are used below:
$Q(\sigma;u',v')\le q_n+o(1)$ for every available moving triple (the upper half), and $q_n\to2$.
Nothing else in this note uses attainment; §4 records exactly where attainment would enter.

## 4. The premise ledger of the old cap (Lemma C)

**Lemma C (localized first cut; what the old cap consumes).** Under the premises of §3, for every
fixed $\gamma>h$ and every required $r$ there is, at each index $n$, a bounded translate $R'=R'(n,r)$
of $R_\gamma$ such that every $t\in R'$ and every $t'_r(t)$ are available and $t\ne s_n,v_n$; along the
sequence, exactly,
$$z_r\le z_0\big(\gamma,Q^*_{R'},x_v\big)\le z_0(\gamma,q_n,x_v),\qquad\text{hence}\qquad
z_r\le z_0(h,q_n,x_v)+o(1)=\frac{hq_n-2h+x_v}{h-1}+o(1),\tag{4.1}$$
which at Sat(h) with the cap $x_v\le1+o(1)$ is the old cap $z_r\le z_0+o(1)$ and, with the outer cap
$x_r\le1+o(1)$ and $K_r\ge0$, the old joint cap $H(Z_r,W_r)/\log M\le1+z_0+o(1)=\frac{h}{h-1}+o(1)$
($5/2$ at $h=5/3$).

*Consumed:* the witness inequality (2) for $B\mid W_r$ on one translate of $R_\gamma$; availability of
the generated parameters; the caps $x_v\le1+o(1)$ (for the numeric form) and $x_r\le1+o(1)$.
**Not consumed:** chain attainment $Q(s_n;u_n,v_n)=q_n+o(1)$; the upper bound $Q\le q_n+o(1)$ at any
triple outside the finite set $\{(v_n;t,t'_r(t)):t\in R'\}$ of cardinality $|R_\gamma|$; any lower
bound on any $Q$; the conditional independence $(A,B)\perp D\mid V$ (used only in Davis's (6)).

*Proof.* (2) with $X=B$, $W=W_r$ gives $\gamma^*_{R'}\le\gamma$ for the translate $R'$ (Lemma B
defines $\gamma^*$); a translate avoiding $F\cup\{s_n,v_n\}$ and the $F$-preimage of each $t\mapsto t'$
exists by Davis's bounded-translate argument because $t\mapsto t'$ is an injective fractional-linear
map for each $t$. Lemma B gives $z_r\le z_0(\gamma,Q^*_{R'},x_v)$ (the degenerate case $\gamma^*=1$ is
covered by the last sentence of Lemma B). Every generated pair is an available moving triple of the
carrying graph, so $Q(v;t,t')\le q_n+o(1)$ by the upper half, hence $Q^*_{R'}\le q_n+o(1)$; $z_0$ is
increasing in $Q$. Letting $\gamma\downarrow h$ through a sequence $\gamma_k$ and using continuity of
$z_0(\cdot,q_n,x_v)$ at $h>1$ gives (4.1). $\square$

**Premise-set relation (the registered question).** Let $\mathsf C$ denote the outer caps, $\mathsf U(q)$
the upper half ($Q\le q+o(1)$ on all available moving triples) and $\mathsf A(q)$ attainment by the
chain triple. Then on every sequence: (i) $\mathsf C\Rightarrow\mathsf U(2)$ since
$Q(\sigma;u',v')\le x_{u'}+x_{v'}\le2+o(1)$ — at $q=2$ the upper half adds nothing to the caps;
(ii) $\mathsf A(2)\Leftrightarrow[x_u=x_v=1-o(1)$ and $I(X;V)=o(1)]$, and, using $(A,B)\perp D\mid V$
and $V=f(D)$, $\Rightarrow I(X;D)=x_u+x_v-q+o(1)=o(1)$ — this is the *entire* content of fresh global
$q$-maximality beyond the caps at $q=2$; (iii) the old cap (4.1) uses $\mathsf U(q_n)$ on $|R_\gamma|$
generated triples and the caps, and does not use $\mathsf A$; so the old cap holds verbatim for every
sequence with the caps and the upper half, whether or not the chain triple attains. Hence the premise
set of the old cap is strictly larger than the Sat(h) premise set: Sat(h) $\Rightarrow$ old cap, but
the old cap $\not\Rightarrow$ anything about attainment. Exact finite witnesses of the separation are
in §8 (chains whose triple does not attain the roster supremum; chains with $Q^*_{R'}<q$ and with
$Q^*_{R'}=q$).

**Remark (localization is non-vacuous under Sat(h)).** Round-11 m5 Theorem 2.1 pays the slack from
$h(2-q)+(1-x_v)\ge\delta(h)(h-1)$, a regime disjoint from Sat(h) (where $q\to2$, $x_v\to1$). Replacing
$q$ by $Q^*_r\le q$ in $z_0$ gives the premium $\frac{h(2-Q^*_r)+(1-x_v)}{h-1}$, and the regime
$Q^*_r\le2-\varepsilon(h)+o(1)$, $\varepsilon(h)=\delta(h)(h-1)/h=\frac{4h-2-h^3}{h^2}$ ($1/75$ at
$h=5/3$), pays the whole slack at $r$ although it is compatible with $q=2$. Theorem D shows that at the witness
slope the premium is pinned to at most $\delta(h)+o(1)$ (near-attaining generated pairs), so this route
cannot succeed there with any margin, and if it succeeds there it saturates (D3).

## 5. Witness-slope pinning under Sat(h)

**Theorem D.** Under the premises of §3 with Sat(h) at $h\in(3/2,\alpha)$, for every $\gamma>h$ there
exist a rational slope $t_0$ and an infinite set $\mathcal N_\gamma$ of indices such that
(a) $t_0=t+k$ for some $t\in R_\gamma$ and an integer $0\le k\le J|R_\gamma|$ ($J$ depending only on $|F|$);
(b) $t_0$ is a required slope for every $n\in\mathcal N_\gamma$ (available, $t_0\notin F\cup\{s_n,u_n\}$,
in the smaller-height range eventually); and along $\mathcal N_\gamma$, with $a=2h-2$,
$$\frac{H(P_{t_0}(A)\mid Y)}{\log M}\ \ge\ \frac a\gamma-o(1).\tag{5.1}$$
Equivalently, along $\mathcal N_\gamma$,
$$w_{t_0}:=\frac{H(A\mid Z_{t_0},Y)}{\log M}\le a-\frac a\gamma+o(1),\qquad
(1-x_{t_0})+(z_0-z_{t_0})+K_{t_0}\ \le\ \delta(h)+a\Big(\frac1h-\frac1\gamma\Big)+o(1),\tag{5.2}$$
and $\Omega_{t_0}\le a(1/h-1/\gamma)+o(1)$. Consequently, for every $\varepsilon>0$ there is such a
slope $t_0(\varepsilon)$ along which
$$\frac{H(P_{t_0}(A)\mid Y)}{\log M}\ge\frac ah-o(1),\quad w_{t_0}\le R(h)+\varepsilon+o(1),\quad
\Omega_{t_0}\le\varepsilon+o(1),\qquad R(h)=a\Big(1-\frac1h\Big)=\frac{2(h-1)^2}{h}.$$

*Proof.* Fix $\gamma>h$. At index $n$ choose a bounded integer translate $R''_n$ of $R_\gamma$ avoiding
$F\cup\{s_n,u_n\}$ (at most $|F|+2$ forbidden parameters; Davis §1). Apply (2) with $X=A$, $W=Y$:
$H(A\mid Y)\le\gamma\max_{t\in R''_n}H(P_t(A)\mid Y)$. Under Sat(h),
$H(A\mid Y)=H(A,B,C)-H(Y)=3\log N-H(U)-H(V)-H(Y)$, so $H(A\mid Y)/\log M=3h-x_s-x_v-y=a+o(1)$.
Hence the maximizer $t^*_n\in R''_n$ satisfies $H(P_{t^*_n}(A)\mid Y)/\log M\ge a/\gamma-o(1)$.
The set of candidates $\{t+k:t\in R_\gamma,\ 0\le k\le J|R_\gamma|\}$ is finite; by pigeonhole some
$t_0$ equals $t^*_n$ for infinitely many $n$, giving $\mathcal N_\gamma$ and (a),(b). For (b): $t_0$
is fixed, so it is available and in the smaller-height range for all large $n\in\mathcal N_\gamma$,
and $t_0\notin F\cup\{s_n,u_n\}$ by the choice of translate.

For (5.2): $t_0\ne s_n,u_n$, so by (1.3)–(1.4)
$\frac{H(P_{t_0}(A)\mid Y)}{\log M}=b_{t_0}=x_{t_0}+z_{t_0}-K_{t_0}-y$, and by algebra
$(1-x_{t_0})+(z_0-z_{t_0})+K_{t_0}=1+z_0-y-b_{t_0}$. With $y=h+o(1)$ and (5.1) this is at most
$1+z_0-h-a/\gamma+o(1)=\delta(h)+a(1/h-1/\gamma)+o(1)$, using $1+z_0-h-a/h=\delta(h)$ (checked
symbolically in `thresholds.py`). Then $\Omega_{t_0}=[(1-x)+(z_0-z)+K]-\delta(h)$ by (1.5).
Finally $w_{t_0}=H(A\mid Y)/\log M-b_{t_0}\le a-a/\gamma+o(1)$, and $a-a/h=R(h)$. Given
$\varepsilon>0$ choose $\gamma>h$ with $a(1/h-1/\gamma)<\varepsilon$. $\square$

**Corollary D1 (the old-cap profile is approached at the witness slope).** Fix $\gamma>h$ and put
$\varepsilon_\gamma:=a\big(\frac1h-\frac1\gamma\big)>0$, so that along $\mathcal N_\gamma$, by (5.2),
$$S_{t_0}:=(1-x_{t_0})+(z_0-z_{t_0})+K_{t_0}\ \le\ \delta(h)+\varepsilon_\gamma+o(1).\tag{5.3}$$
Along $\mathcal N_\gamma$ the outer cap $x_{t_0}\le1+o(1)$, the old cap $z_{t_0}\le z_0+o(1)$ (Lemma C at
$r=t_0$) and $K_{t_0}\ge0$ hold, so each term of $S_{t_0}$ is nonnegative up to $o(1)$ and each is at
most the right side:
$$x_{t_0}\ge1-\delta(h)-\varepsilon_\gamma-o(1),\qquad z_{t_0}\ge z_0-\delta(h)-\varepsilon_\gamma-o(1),\qquad
K_{t_0}\le\delta(h)+\varepsilon_\gamma+o(1).$$
Equivalently, for every $\varepsilon>0$ there is a required slope $t_0(\varepsilon)$ (a subsequence
slope as in Theorem D) along which, at $h=5/3$,
$$x_{t_0}\ge\tfrac{29}{30}-\varepsilon-o(1),\qquad z_{t_0}\ge\tfrac{22}{15}-\varepsilon-o(1),\qquad
K_{t_0}\le\tfrac1{30}+\varepsilon+o(1).$$
The slope may depend on $\varepsilon$; the strict regime of `FRONTIER.md` B is approached, not asserted
with margin zero at a fixed slope. Directions: these are **lower** bounds on $x_{t_0},z_{t_0}$ and an
**upper** bound on $K_{t_0}$.

**Corollary D2 (the exact target is tight at the witness slope).** Under Sat(h), for every
$\varepsilon>0$ there is a required slope $t_0(\varepsilon)$ with $w_{t_0}\le R(h)+\varepsilon+o(1)$,
equivalently $H(Z_{t_0},W_{t_0})/\log M\ge T(h)-\varepsilon-o(1)$ and $\Omega_{t_0}\le\varepsilon+o(1)$.
Hence no uniform statement $w_r\ge R(h)+\eta-o(1)$ (or $H(Z_r,W_r)\le T(h)-\eta+o(1)$) with a fixed
$\eta>0$ can hold in any Sat(h) sequence: it is contradicted at $t_0(\eta/2)$. Whenever the uniform target
holds, it holds with slack at most $o(1)$ at the moving witness slope. This pins the *entropy* target
only; nothing is shown about the strictly stronger max-atom and collision targets $T_r$, $T_r^{(J)}$,
$\mathbb E\mathcal C_{O_r}$.

**Corollary D3 (budget saturation at the witness slope).** Define the three slack sources at a required
slope $r$ (Lemma C, Theorem E): the first-cut premium $\Pi_r:=\dfrac{h(2-Q^*_r)+(1-x_v)}{h-1}$
[$=z_0-z_0(h,Q^*_r,x_v)$, an upper bound for $z_0-z_r$], the cap slack $1-x_r$ and $K_r$, so that
$\Omega_r\ge\Pi_r+(1-x_r)+K_r-\delta(h)-o(1)$. At the witness slope, $z_0-z_{t_0}\ge\Pi_{t_0}-o(1)$, so
(5.3) gives, along $\mathcal N_\gamma$,
$$\Pi_{t_0}\le\delta(h)+\varepsilon_\gamma+o(1),\qquad
\Pi_{t_0}+(1-x_{t_0})+K_{t_0}\ \le\ \delta(h)+\varepsilon_\gamma+o(1).\tag{5.4}$$
Since $\varepsilon_\gamma\to0$ as $\gamma\downarrow h$:

* (i) **No single source can carry a uniform margin.** By (5.4) (which needs only the caps and the
  old cap at $t_0$, not the cap itself) each of $\Pi_{t_0}$, $1-x_{t_0}$, $K_{t_0}$ is at most
  $\delta(h)+\varepsilon_\gamma+o(1)$ at the witness slope. Hence for every fixed $\eta>0$ each uniform
  statement "$z_0-z_r\ge\delta(h)+\eta-o(1)$ for all required $r$" (the strengthening (6.4) with a
  margin $\eta$), "$\Pi_r\ge\delta(h)+\eta-o(1)$ for all required $r$", "$1-x_r\ge\delta(h)+\eta-o(1)$
  for all required $r$" and "$K_r\ge\delta(h)+\eta-o(1)$ for all required $r$" is false in every
  Sat(h) sequence: choose
  $\gamma$ with $\varepsilon_\gamma<\eta/2$; the source is then at most $\delta(h)+\eta/2+o(1)$ at
  $t_0$ (for $z_0-z_{t_0}$ use (5.3) and nonnegativity of the other two terms; for $\Pi_{t_0}$ use (5.4)).
  In particular the margin-$\eta$ sharpenings of the Round-05 sufficient strengthening (6.4) are
  refuted. **The strengthening (6.4) itself — $z_r\le z_0-\delta(h)+o(1)$ for all required $r$, i.e.
  $\Pi_r\ge\delta(h)-o(1)$ at margin zero — is compatible with (5.4) and is neither proved nor refuted
  here.** An earlier version of this note claimed that D1 refutes (6.4); that was a polarity error
  (D1 is a lower bound on $z_{t_0}$, (6.4) an upper bound) and is withdrawn.
* (ii) **Conditional saturation.** If the uniform cap holds and at $t_0$ is carried by one source alone,
  the other two vanish there. (6.4) at $t_0$ ($\Pi_{t_0}\ge\delta(h)-o(1)$) forces $x_{t_0}=1-o(1)$ and
  $K_{t_0}=o(1)$; $K_{t_0}\ge\delta(h)-o(1)$ forces $x_{t_0}=1-o(1)$ and $\Pi_{t_0}=o(1)$, i.e.
  $Q^*_{t_0}=2-o(1)$ since $x_v\to1$; $1-x_{t_0}\ge\delta(h)-o(1)$ forces $K_{t_0}=o(1)$ and
  $Q^*_{t_0}=2-o(1)$.
* (iii) **Premium pinning (correct direction).** By (5.4) and $x_v\to1$,
  $$Q^*_{t_0}\ \ge\ 2-\varepsilon(h)-\varepsilon_\gamma\frac{h-1}{h}-o(1),\qquad
  \varepsilon(h):=\frac{\delta(h)(h-1)}h=\frac{4h-2-h^3}{h^2}=\frac1{75}\ \ (h=5/3),$$
  so the generated pairs at $t_0$ are near-attaining: some $(P_\tau(B),P_{\tau'}(C))$, $\tau\in R'$,
  $\tau'=v+c\frac{(t_0-s)(\tau-v)}{(t_0-u)(\tau-s)}$, has entropy at least $(2-\varepsilon(h)-o(1))\log M$.
  Any proof of the cap at $t_0$ through the first-cut premium must use a premium within $o(1)$ of its
  maximal value $\delta(h)$, and if it succeeds there it saturates as in (ii).

*Reading.* In every Sat(h) sequence the three slack sources are at most $\delta(h)+o(1)$ at the moving
witness slope, and the cap requires their sum to be $\delta(h)-o(1)$ there. So the missing $1/30$ must be
produced from three quantities each of which is at most $1/30$ up to $o(1)$ at some required slope;
deriving it from one of them alone forces the other two to be $o(1)$ there.

## 6. Theorem E: three-source slack budget (sharp reconstruction)

**Theorem E.** Under the premises of §3 with outer caps, for every required $r$ and every fixed
$\gamma>h$, with $Q^*_r:=Q^*_{R'(n,r)}$ for the translate of Lemma C,
$$\Omega_r\ \ge\ -\delta(h)+\frac{h(2-Q^*_r)+(1-x_v)}{h-1}+(1-x_r)+K_r-o(1).\tag{6.1}$$
Under Sat(h) the term $(1-x_v)/(h-1)$ is $o(1)$. Therefore:
* (sufficient) the uniform joint cap holds if $\dfrac{h(2-Q^*_r)}{h-1}+(1-x_r)+K_r\ge\delta(h)-o(1)$
  for every required $r$;
* (necessary for a violation at $r$ by a fixed margin $\varepsilon>0$) $2-Q^*_r\le(\delta(h)-\varepsilon)\dfrac{h-1}{h}+o(1)$,
  $1-x_r\le\delta(h)-\varepsilon+o(1)$ and $K_r\le\delta(h)-\varepsilon+o(1)$;
* (witness slope, D3) at $t_0$ each of the three terms on the left is at most $\delta(h)+o(1)$, unconditionally;
  if the cap holds at $t_0$ their sum is $\delta(h)-o(1)$ there, so no term can supply a margin at $t_0$,
  and a cap carried by one term alone forces the other two to be $o(1)$ at $t_0$.

*Proof.* (1.5), Lemma C, and $z_0-z_0(h,Q,x_v)=\frac{h(2-Q)+(1-x_v)}{h-1}$ (`thresholds.py`). $\square$

## 7. What is new, what is not proved, and the remaining obligation

**New relative to the Round-11 ledger.** (1) The old cap's dependence on fresh global $q$-maximality
is exactly $|R_\gamma|$ generated pair entropies on one witness translate (Lemma C); chain attainment
is unused, and at $q=2$ the upper half follows from the caps alone (§4). (2) The localized first cut
$z_0(h,Q^*_r,x_v)$ and the non-vacuous premium regime $Q^*_r\le2-\varepsilon(h)$ (§4 Remark, Theorem E).
(3) Witness-slope pinning (Theorem D): under Sat(h) the reverse-fibre exponent is forced from above,
$w_{t_0}\le R(h)+\varepsilon+o(1)$, at a fixed witness slope; the old-cap profile of `FRONTIER.md` B is
approached there (D1); the entropy target is tight there (D2); the slack budget is saturated there
(D3): no slack source carries a fixed margin at $t_0$, a cap carried by one source forces the other
two to vanish, and the first-cut premium is pinned by near-attaining generated pairs. None of these
statements appears in `THEOREMS.md`, `FRONTIER.md`, `BUDGET.md`, `GEOMETRY.md` or `COUNTERMODELS.md`
of Round 11, which record only upper bounds $b_r\le a/h+\delta$ and the violation-forced pointwise
conditions; the forced *lower* bound $b_{t_0}\ge a/h-o(1)$ at a witness slope is the complementary
fact. In Davis's own argument the same step pins $x_s=1$ at the
cubic; below the cubic with Sat(h) imposed, it lands on the witness slope and shows the conditional
family is extremal at exponent $h$ relative to its projection at $t_0$ ($b_{t_0}\ge a/h$) even though
it is subextremal relative to its caps ($b^*=a/h+\delta$).

**Not proved.** The uniform joint cap; any lower bound on $K_r$; any bound on $Q^*_r$; any
full-premise adverse sequence; tightness of the max-atom/collision targets; anything about
$\mathcal B(G)$, products or the SD route. No Lean formalization was attempted. The results are
entropy identities and a rigidity theorem; by the card's rule they are not a bankable outcome (1)–(4);
they are offered as outcome (5) with the obligation below, which is narrower than the Round-11
statement because the pointwise adversary conditions are now known to be approached automatically at
the witness slope of every Sat(h) sequence, so that excluding them (or any one slack source with a fixed
margin) is not an available route.

**Remaining obligation (sharp form).** Under all Sat(h) premises, prove uniformly in the required $r$
$$\frac{h(2-Q^*_r)}{h-1}+(1-x_r)+K_r\ \ge\ \delta(h)-o(1),$$
knowing that at the moving witness slope each of the three terms on the left is at most $\delta(h)+o(1)$
(D3), so that there the cap requires three quantities, each at most $\delta(h)$ up to $o(1)$, to sum to
$\delta(h)-o(1)$. A proof cannot proceed by (a) a first cut sharpened by a fixed margin, by a fixed
margin on the cap slack $1-x_r$, or by a fixed margin on $K_r$ (D3(i): each is refuted at a witness
slope); (b) by any uniform strict improvement of the target (D2); and if it derives the whole slack
from one source, it forces the other two to vanish at the witness slope (D3(ii)). The Round-05
sufficient strengthening (6.4) at margin zero remains an open, compatible route.

## 8. Exact controls (executed) — `controls.py`, `thresholds.py`

Objects: **G62** = the Round-11 m7 M12 graph (62 lines, $|P_0|=|P_1|=|P_2|=12$, scale $M=12$,
$h_{\rm eff}=1.6609$) and **Gsmall** (9 lines from three pencils). Masses are exact `Fraction`s;
entropies are logs of exact masses (identities to $10^{-9}$); affine identities are exact.

* **K1** (G62, four chains; Gsmall, two): (2.1) holds exactly on every walk for every $t\in R'$, and
  $H(P_t(B),W_r)=H(P_t(B),P_{t'}(C))$; e.g. chain $(s,u,v,c,r)=(0,2,1,1,3)$, $\lambda_r=3$: $t=-2\mapsto11/2$,
  $-1\mapsto7$, $3\mapsto3$, $4\mapsto13/4$. **K5 hostile control:** at $t=s$ the map $t'$ is undefined
  and at $t=v$ ($t'=v$) the pair is $(P_v(B),P_v(C))$, whose joint entropy differs from $H(W_r)$ — the
  hypothesis $t\ne s,v$ is necessary.
* **K2 / K2b** (exact localized first cut): on all four G62 chains with the roster
  $R'=\{-2,-1,3,4\}$ the degenerate case $\gamma^*=1$ occurs: $Q^*=2h-x_v$ to $10^{-12}$ (the generated
  pair determines $(B,C)$ there). Non-degenerate: chain $(0,2,1,1,4)$ ($\lambda_r=2$, so $t=2\mapsto t'=2$,
  the generated pair lives in the two 12-element projections): with $R'=\{2\}$, $\gamma^*=6.412>h_{\rm eff}$,
  the exact identity $z_r=z_0(\gamma^*,Q^*,x_v)$ holds ($1.84030$), and the asymptotic-form bound
  $z_0(h,Q^*,x_v)=1.29045<z_r$ **fails** on the finite graph; with $R'=\{2,3\}$ the collision-free $t=3$
  attains the maximum, $\gamma^*=1.009$, and the $h$-form bound holds. Reading: the old cap is governed
  by the witness exponent available for $B\mid W_r$, not by $q$; a non-witness roster breaks it.
* **K3** (premise separation on G62, roster $\Lambda=[-2,5)$): $q(G62;\Lambda)/\log12=2.336324$ at
  $(s;u,v)=(0;3,-2)$; none of the four sampled chain triples attains it ($Q_{\rm chain}\le1.9303$).
  Localization: chain $(0,2,1,1,3)$: $Q^*=2.330722<q$, premium $h(q-Q^*)/(h-1)=0.014078$; chain
  $(1,2,0,1,3)$: $Q^*=q$ (zero premium). Both difference regions of §4 are non-empty on one graph.
* **K4** (reverse-fibre identities): $H(Z_r,Y)=H(Z_r,W_r)$, $b_r=x_r+z_r-K_r-y$, the budget identity
  $(1-x)+(z_0-z)+K=1+z_0-y-b_r$ (its Sat form with $h$ holds iff $y=h$; the finite graphs have $y-h\ne0$),
  $\gamma^*_{A|Y}\ge1$ and $b_{t^*}=a_y/\gamma^*_{A|Y}$ at the roster maximizer — all to $10^{-9}$.
* **K6** (polarity / collision-sign control): the exact sumset lower bound (1.6),
  $H(W_r)\ge H(W_r\mid U)=H(D\mid U)=2\log N-H(U)-H(V)$, is checked to $10^{-9}$ on every chain
  ($z_r\ge2h-x_s-x_v$, which tends to $a=2h-2$ at Sat(h)); under the caps ($x_t\le1$) and $h\ge3/2$
  this implies $z_r\ge a\ge x_t$ for capped slopes, checked on the capped generated slope $t=2$ of the K2b
  chain (G62 is capped only at $t\in\{0,1,2\}$; its other generated slopes have $x_t\approx1.6$, so the
  implication is not asserted for them — the graph fails outside caps, as Round 11 records). The old cap is
  an upper bound $z_r\le z_0$; (1.6) is the matching lower bound, so along a Sat(h) sequence
  $z_r\in[a-o(1),\,z_0+o(1)]$, at $h=5/3$ the interval $[4/3,\,3/2]$, which contains the forced
  witness-slope value $z_0-\delta=22/15$. Exact thresholds (`thresholds.py`, SymPy + Fractions):
  $\delta(h)=\frac{4h-2-h^3}{h(h-1)}$, $1-\delta=\frac ah+h-z_0$, $z_0-\delta=\frac ah+h-1$,
  $\varepsilon(h)=\frac{\delta(h)(h-1)}h=\frac{4h-2-h^3}{h^2}$, $R(h)=a-a/h$; at $h=5/3$:
  $a=\frac43$, $T=\frac{37}{15}$, $R=\frac8{15}$, $z_0=\frac32$, $\delta=\frac1{30}$, $\varepsilon=\frac1{75}$,
  $1-\delta=\frac{29}{30}$, $z_0-\delta=\frac{22}{15}$, $\frac ah=\frac45$, $\delta(h-1)=\frac1{45}$; the
  $\gamma$-threshold $\varepsilon_\gamma(h)=2-\frac{(\gamma-1)(a/\gamma+h-1)+2h-1}{\gamma}\to\varepsilon(h)$
  from above with $\varepsilon_\gamma(h)-\varepsilon(h)\sim\frac{3(h-1)^2+1}{h^3}(\gamma-h)$.

Commands and outputs are in `README.md`; `controls.out`, `controls.json`, `thresholds.out` and the
empty `.err` files are preserved. Finite controls only: no Sat(h) realization, no moving heights, no
adverse sequence is claimed from them.

## 9. Premise and guard audit

| Obligation | Status here |
| --- | --- |
| Original direction-unique rational graph, genuine sampled chain | Lemma 1, Lemma A, Lemma B hold for every such finite graph and chain; controls on G62 (1-D rational, project object) and Gsmall. |
| Outer caps, moving heights, fresh global $q$-maximality | Lemma C uses caps and the *upper half* of fresh global maximality on $|R_\gamma|$ generated triples only; attainment is isolated as unused (§4). Theorem D uses (2), Sat scalars, (1.3)–(1.5) only. |
| Legal middle support, full-$J$ weights | Genuine masses $1/(N\deg_s\deg_v)$ used throughout; $T_r^2\le\mathbb E\mathcal C\le T_r$ and $T_r\le T_r^{(J)}$ untouched (not used, not reversed). |
| Corrected identities | Uses $H(Z,Y)=H(Z,W)$, hence $I(Z;Y)=I(Z;W)+H(Y)-H(W)$; $J+K=z-a$ only at saturation; no Round-10 false form; $r\ne u$ kept for $W_r$. |
| Normalized vs unnormalized | All asymptotic statements normalized by $\log M$ with $o(1)$; finite identities displayed unnormalized where exact. |
| Exact $K_r=0$ rigidity vs $K_r\to0$ | Neither is inferred; $K_{t_0}\le\delta+o(1)$ is forced, no singularity claim. |
| Collision polarity | No collision argument; K6 checks the sumset lower bound $z_r\ge x_t$. |
| Excluded adversary classes | None invoked; G62 is a control object, not an adversary (it fails outside caps). |
| Lean, canonical edits, journal, admission, release | Not attempted; none. |
