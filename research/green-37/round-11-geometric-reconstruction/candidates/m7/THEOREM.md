# Linear-parameterized direction-unique rational line graphs: Shearer/Loomis-Whitney exclusion, product-box scalar-Sat rigidity, and exact h=3/2 boundary construction

Member m7 (Flash 7), direction d8.  All logarithms are natural; ratios are
base-independent.  This is a self-contained theorem plus one exact rational
construction and executable checks.  It is **not** a full proof of Green 37
and **not** a full-premise counterexample; Section 6 states the exact scope.

## 1. Source population and linear-parameterized line graphs

Fix a field $\mathbb K$ of characteristic $0$ (e.g. $\mathbb Q$) or a finite
field $\mathbb F_p$ with the displayed scalars distinct in $\mathbb K$.  Let
$V=\mathbb K^D$ and $P\in\operatorname{End}_{\mathbb K}(V)$ be **diagonalizable
over the algebraic closure**, with eigenvalues $\mu_1,\dots,\mu_r$ and
eigenspace decomposition $V=\bigoplus_{\mu}E_\mu$ after base extension.  Let
$S\subset V$ be any finite nonempty set with $0\notin S$ (or remove $0$), and
define the direction-unique line graph
$$G=\{\,g_v=(a=Pv+q,\ d=v):v\in S\,\},\qquad q\in V\ \text{fixed}. \tag{1.1}$$
Direction uniqueness is exact: $d(g_v)=v$ determines $v$ and hence
$g_v=(Pv+q,v)$.  The affine shift $q$ is optional ($q=0$ gives the linear
case).  For every scalar $t\in\mathbb K$,
$$P_t(g_v)=a+t d=q+(P+tI)v,\qquad (P_t(g_v))_i=(\mu_i+t)v_i
\ \text{in the eigenbasis.} \tag{1.2}$$
The genuine sampled chain is the campaign law: $B$ uniform on $G$, $A$ and $C$
conditionally independent uniform in the $P_s$-fiber of $B$ and the
$P_v$-fiber of $B$ respectively ($s\ne v$); $u\ne s$, $r\ne s,u$, $c\ne0$, and
$$U=P_s(B),\quad V=P_v(B),\quad X=P_u(A),\quad D=d(C)=v_C,$$
$$Z_r=P_r(A),\quad Y=X+cD,\quad W_r=U+\lambda_rD,
\quad \lambda_r=c\frac{r-s}{r-u}. \tag{1.3}$$
All four projections $P_t$ act by scalar multiplication $\mu+t$ on each
eigenspace $E_\mu$; on $E_{-t}$ they are zero, on all other eigenspaces they
are invertible scalars.  Thus $|P_t(G)|=|\pi_t S|$, where $\pi_t$ is the
projection onto $\bigoplus_{\mu\ne -t}E_\mu$ (with $\pi_t=\mathrm{id}$ if $-t$
is not an eigenvalue).

## 2. Theorem A (Loomis-Whitney/Shearer exclusion of linear-parameterized graphs)

Let $s,u,v\in\mathbb K$ be **pairwise distinct** and suppose the three outer
projection caps hold:
$$|P_t(G)|\le M^{1+o(1)}\qquad(t\in\{s,u,v\})$$
for a scale $M\to\infty$ along a sequence of such graphs (with $P,S$ allowed to
vary, e.g. boxes or arbitrary subsets).  Then
$$\boxed{\ \log|G|\le\frac12\Big(\log|P_s(G)|+\log|P_u(G)|+\log|P_v(G)|\Big)
\le\frac32\log M+o(\log M),\ } \tag{2.1}$$
hence $h:=\log|G|/\log M\le\frac32+o(1)$.  In particular no graph of the form
(1.1) with diagonalizable $P$ can be an outer-extremal sequence with
$h>3/2$, and none can satisfy full $\mathrm{Sat}(h)$ for $h>3/2$ whenever the
three available slopes $s,u,v$ lie in the outer-capped roster.  This conclusion
uses only the outer caps and direction uniqueness; it does not use $A,C$ or
any conditional-entropy premise.

**Proof.**  Put the eigenspace blocks in four groups:
$E_{-s}$ (block $X_1$), $E_{-u}$ ($X_2$), $E_{-v}$ ($X_3$), and the sum
$R=\bigoplus_{\mu\notin\{-s,-u,-v\}}E_\mu$ ($X_4$).  Let $X$ be uniform on the
finite set $S$ of eigen-coordinates.  The map $P_t$ is invertible on each
eigenspace with $\mu\ne -t$ and zero on $E_{-t}$, so up to an invertible
scalar linear change its information is exactly
$$Y_s=(X_2,X_3,X_4),\qquad Y_u=(X_1,X_3,X_4),\qquad
Y_v=(X_1,X_2,X_4).$$
Each block $X_i$ appears in at least two of $Y_s,Y_u,Y_v$ (blocks $1,2,3$
appear in exactly two; block $4$ appears in all three).  Shearer's inequality
gives
$$H(X_1,X_2,X_3,X_4)\le\frac12\big(H(Y_s)+H(Y_u)+H(Y_v)\big).$$
Using $H(X)=\log|S|=\log|G|$ and $H(Y_t)\le\log|\pi_tS|=\log|P_t(G)|$ yields
(2.1).  (Equivalently, apply discrete Loomis-Whitney to the three coordinate
projections after merging blocks.) $\square$

**Remarks.**
* The bound is attained by the rational box construction of Section 5 and by
  the finite-field linear controls: all four blocks appear in two or three
  projections, so the inequality is sharp.
* If any of $-s,-u,-v$ is not an eigenvalue of $P$ (equivalently, if $P_t$
  is not singular at one of these slopes), then for that $t$ the operator
  $P_t=P+tI$ has no eigenvalue $0$ and is invertible on all of $V$, so
  $|P_t(G)|=|G|$ and an outer cap at that slope already forces $h\le1$.
  Thus the only nontrivial case is that all three numbers $-s,-u,-v$ are
  eigenvalues of $P$, exactly the decomposition used above.
* The theorem covers arbitrary subsets $S$ of the eigen-coordinate space, not
  only product boxes, and both the linear ($q=0$) and affine ($q\ne0$) base
  maps.  It does **not** cover nonlinear base maps such as Round-10 m2's
  quadratic $P_2$ coordinate, nor general line graphs where $a(v)$ is not
  affine-linear in the direction $v$.  The affine-linear hypothesis is
  essential even rationally: `THREE_SLOPE_COUNTEREXAMPLE.md` gives a 1D
  rational direction-unique graph with $|G|=62$, $|P_0|=|P_1|=|P_2|=12$, hence
  exponent $\log62/\log12=1.66088\ldots>3/2$ for three slopes (with
  Cartesian powers and full outer-cap failure outside $\{0,1,2\}$).

## 3. Theorem B (exact product-box entropy identities)

Take the diagonal product box
$$P=\operatorname{diag}(\lambda_1,\dots,\lambda_D),\qquad
S=\prod_{i=1}^D\{1,\dots,L_i\}\subset\mathbb Q^D,\qquad q=0. \tag{3.1}$$
For a slope $t$ let $E_t=\{i:\lambda_i=-t\}$ and
$W_t:=\sum_{i\in E_t}\log L_i$, $W:=\sum_{i=1}^D\log L_i=\log|S|$.
Fix any scale $d_M:=\log M>0$ and set
$$x_t:=\frac{H(P_t(A))}{d_M},\quad
q_{\rm sat}:=\frac{H(X,V)}{d_M},\quad y:=\frac{H(Y)}{d_M},\quad
h:=\frac{\log|G|}{d_M}=\frac{W}{d_M}.$$
Because the fibres of $P_s$ and $P_v$ are constant boxes and $A,B,C$ each
have uniform product-box marginals:

1. **Projection entropy.** For every rational $t$,
   $$H(P_t(A))=H(P_t(B))=W-W_t,\qquad x_t=\frac{W-W_t}{d_M}. \tag{3.2}$$
2. **Three distinct slopes.** If $s,u,v$ are pairwise distinct, then
   $$H(X,V)=W+W_s,\qquad\boxed{\ q_{\rm sat}=2h-x_s\ }. \tag{3.3}$$
3. **The case $u=v\ne s$.** With $R=\{i:\lambda_i\notin\{-s,-u\}\}$,
   $$H(X,V)=2W_s+\sum_{i\in R}\log L_i=W+W_s-W_u,
   \qquad\boxed{\ q_{\rm sat}=h+x_u-x_s\ }. \tag{3.4}$$
4. **Recoveries.** On legal support over $\mathbb Q$ (or any field with
   $r\ne s,u$):
   $$X=\alpha_rZ_r+\beta_rU,\quad Y=\alpha_rZ_r+\beta_rW_r,\quad
   \alpha_r=\frac{u-s}{r-s},\ \beta_r=\frac{r-u}{r-s}\ne0,$$
   hence $(W_r,Y)\mapsto Z_r$; for a second base $t\ne s,u$,
   $(W_t,Y)\mapsto Z_t$ (the $(S,Y)\mapsto T$ guard); $(U,Z_r)\mapsto A$ and
   $(D,O_r)\mapsto A$ hold with $r\ne u$; off-diagonal collisions at $O_r$
   satisfy $D\ne D'$ whenever $r\ne u$.

**Proof.**  (1) Each coordinate with $\lambda_i+t\ne0$ is scaled injectively
on $\{1,\dots,L_i\}$ and contributes $\log L_i$; zero coordinates are
constant.  (2) Decompose $(X,V)$ by coordinate:
$i\in E_s$ contributes $2\log L_i$ (independent $A_i,B_i$ are separately
revealed); $i\in E_u$ contributes $\log L_i$ ($X_i=0$, $V_i$ reveals $B_i$);
$i\in E_v$ contributes $\log L_i$ ($V_i=0$, $X_i$ reveals $B_i$); every
remaining $i$ contributes $\log L_i$ (both are nonzero scalars times the
same $B_i$).  Summing gives $2W_s+W_u+W_v+W_{\rm rest}=W+W_s$, and
$W_s=W-x_sd_M$ gives (3.3).  (3) When $u=v$, $P_u=P_v$ annihilates $E_u$;
coordinates in $E_s$ contribute $2\log L_i$, coordinates in $E_u$ contribute
$0$, and coordinates in $R$ contribute $\log L_i$ once, giving
$2W_s+W_R=W+W_s-W_u$, and then (3.4).  (4) is the affine interpolation
identity of the line definitions; see Theorem C/script for exhaustive exact
checks. $\square$

## 4. Theorem C (scalar-Sat rigidity in the product-box class)

In the setting of Theorem B, suppose a sequence of product boxes with fixed
$D$ and growing sides satisfies the scalar Sat equalities asymptotically:
$$x_s\to1,\quad x_u\to1,\quad x_v\to1,\quad q_{\rm sat}\to2,\quad y-h\to0. \tag{4.1}$$
Then:

1. **Distinct $s,u,v$ forces $h=3/2$.**  From (3.3), $q_{\rm sat}=2h-x_s$
   gives $2h-1\to2$, so $h\to3/2$.  Also $x_s=x_u=x_v=1+o(1)$ gives
   $W_s,W_u,W_v=W-d_M+o(d_M)$ and, since the three eigenvalue sets are
   disjoint, $3(W-d_M)\le W+o(W)$, i.e. $h\le3/2+o(1)$; equality forces
   $W_s,W_u,W_v=\frac W3+o(W)$ and residual weight $o(W)$.
2. **$u=v\ne s$ forces $h\to2$.**  From (3.4), $q_{\rm sat}=h+x_u-x_s=h+o(1)$,
   so $q_{\rm sat}\to2$ gives $h\to2$.  Since $\alpha^3-4\alpha+2=0$ has
   $1.67<\alpha<1.68<2$, this is outside $3/2\le h<\alpha$.
3. **Boundary cap at $h=3/2$.**  If $s,u,v$ are distinct and (4.1) holds, then
   $W_s,W_u,W_v=\frac W3+o(W)$.  For $r=v$ the coordinatewise computation
   gives
   $$H(Z_v,W_v)=2W_s+W_u+W_v+O(1)=\frac{4W}{3}+O(1), \tag{4.2}$$
   because each coordinate in $E_v$ is a bounded-rank linear combination of
   two uniform variables on $\{1,\dots,L_i\}$ (entropy $\log L_i+O(1)$),
   while the other three eigenspace blocks contribute exactly
   $2W_s+W_u+W_v$.  Therefore
   $$\frac{H(Z_v,W_v)}{d_M}\le2+o(1)<\frac{13}{6}
   =\frac32+\frac{2(3/2)-2}{3/2},$$
   and
   $$w_v:=\frac{H(U\mid O_v)}{d_M}=\frac{H(\text{walk})-H(O_v)}{d_M}
   =\frac{W+W_s+W_v-(2W_s+W_u+W_v)+O(1)}{d_M}\ge\frac12-o(1)>\frac13.$$
   If an available $r\notin\{s,u,v\}$ with $-r\notin\operatorname{spec}(P)$
   (equivalently $r$ outside the full negative-eigenvalue slope set
   $\{-\mu:\mu\in\operatorname{spec}(P)\}$) is used instead, then every
   coordinate is non-killed, so $x_r=H(P_r(A))/d_M=W/d_M=h+o(1)=3/2+o(1)>1$
   and the outer cap at $r$ already fails.  Moreover in this non-killed case
   the coordinatewise computation gives
   $H(Z_r,W_r)/d_M=5/2+o(1)=3h-2+o(1)$ and $w_r=o(1)$ (the old profile), not a
   full-premise counterexample.  If instead $-r\in\operatorname{spec}(P)$ is
   an additional eigenvalue outside $\{-s,-u,-v\}$, then $P_r$ kills the
   nonempty block $E_r$; the non-killing argument and the old-profile formula
   are **not** claimed in that case and require a separate killed-block
   analysis.  (The explicit box construction below has
   $\operatorname{spec}(P)=\{0,-1,-2\}$, so its $r=3$ test does satisfy
   $-r\notin\operatorname{spec}(P)$.)
4. **Generic slopes fail outer caps.**  For every rational
   $t\notin\{-\lambda_1,\dots,-\lambda_D\}$, $P_t$ is injective on $S$, so
   $|P_t(G)|=|G|$ and $x_t=h$.  Hence any product-box graph with $h>1$
   violates the outer caps at every rational slope outside the finite
   eigenvalue set; in particular no diagonal product-box sequence can satisfy
   the full moving-height outer roster at $h\ge3/2$.  The scalar-Sat analysis
   is the sharp non-vacuous content at the boundary $h=3/2$.

## 5. Theorem D (explicit rational boundary construction at $h=3/2$)

Take $D=3$, $P=\operatorname{diag}(0,-1,-2)$, $S_L=\{1,\dots,L\}^3$,
$L\ge2$, and $G_L=\{g_v=(Pv,v):v\in S_L\}\subset\mathbb Q^3\times\mathbb Q^3$.
Choose
$$s=0,\qquad u=2,\qquad v=1,\qquad r=1,\qquad c=1.$$
Then $r\ne s,u$, $r=v$, $u\ne v$, and $\lambda_r=c(r-s)/(r-u)=-1$.
Let $b=(b_0,b_1,b_2)=v_B$ be uniform on $S_L$.  The $P_0$-fibre fixes
$a_1=b_1,a_2=b_2$ and leaves $a_0$ free; the $P_1$-fibre fixes
$c_0=b_0,c_2=b_2$ and leaves $c_1$ free.  Every fibre has size $L$, the
genuine walk count is $L^5$, and the five coordinates
$b_0,b_1,b_2,a_0,c_1$ are independent uniform on $\{1,\dots,L\}$.  The walk
variables are
$$\begin{aligned}
&U=(0,-b_1,-2b_2),\quad V=(b_0,0,-b_2),\quad X=(2a_0,b_1,0),\\
&D=(b_0,c_1,b_2),\quad Z_r=(a_0,0,-b_2),\quad
Y=(2a_0+b_0,\ b_1+c_1,\ b_2),\\
&W_r=(-b_0,\ -b_1-c_1,\ -3b_2).
\end{aligned}$$
They satisfy $Y=2Z_r-W_r$, $Z_r=(Y+W_r)/2$; for the second base $t=3$,
$$T=P_3(A)=(3a_0,2b_1,b_2),\qquad
S=U+3D=(3b_0,-b_1+3c_1,b_2),$$
and
$$Y=\tfrac23T+\tfrac13S,\qquad T=\tfrac12(3Y-S),$$
so $(S,Y)\mapsto T$ holds over $\mathbb Q$.

With $d_M=2\log L$:
* $H(U)=H(V)=H(X)=H(Z_r)=2\log L$, so $x_s=x_u=x_v=1$ exactly;
* $H(X,V)=4\log L$, so $q_{\rm sat}=2$ exactly (Theorem B(2): $2h-x_s=2$);
* $H(Y)=H(2a_0+b_0)+H(b_1+c_1)+\log L=3\log L+O(1)$, so $y\to3/2$;
* $H(Z_r,W_r)=H(Z_r,Y)=3\log L+H(b_1+c_1)=4\log L+O(1)$, so
  $H(Z_r,W_r)/d_M\to2<13/6$;
* for every $L>8$, $H(b_1+c_1)\le\log(2L-1)<\log(2L)<\frac43\log L$, hence
  rigorously
  $$\frac{H(Z_r,W_r)}{d_M}<\frac{3+\frac43}{2}=\frac{13}{6},\qquad
  w_r=1-\frac{H(b_1+c_1)}{2\log L}>\frac13;$$
* for $r=3\notin\{s,u,v\}$, $Z_3=(3a_0,2b_1,b_2)$ and
  $W_3=(3b_0,-b_1+3c_1,b_2)$ determine all five independent coordinates, so
  $H(Z_3,W_3)=5\log L$, $H(Z_3,W_3)/d_M=5/2>13/6$, and $w_3=0$.  This is the
  old profile and violates the outer cap $x_3=3/2>1$.

**Preserved finite failure.**  Exact enumeration of the small box $L=3$ gives
$H(Z_r,W_r)/d_M=2.1931267\ldots>13/6$ and $w_r=0.30687\ldots<1/3$ because the
entropy of $b_1+c_1$ is not yet small compared with $\log L$.  The asymptotic
limit is $2$ from above and passes; $L=5,7,9,11$ all pass with positive
margin.  The failure is retained, not waived.

## 6. Scope boundary, dependency leaves, and first missing implication

* **Dependency leaves.** Only the campaign definitions of $P_\ell(a,d)=a+\ell d$,
  the genuine one-shot three-line chain, the recovery identities
  $(W,Y)\to Z$, $(S,Y)\to T$, $r\ne u$ for $D\ne D'$, and the values
  $h=3/2\mapsto13/6$, $R(3/2)=1/3$, $h=5/3\mapsto37/15$ are used.  No false
  Round-10 f10 identity and no $H(Z,W)-h$ substitution is used.
* **What is proved.**  (A) A sharp Shearer/Loomis-Whitney inequality excluding
  every affine-linear diagonalizable-parameterization graph from outer caps
  at three slopes with $h>3/2$; (B) exact product-box entropy identities;
  (C) scalar-Sat rigidity ($h=3/2$ when $u\ne v$; $h=2$ when $u=v$) and a
  strict $1/6$ margin at the boundary; (D) an explicit rational graph with
  genuine legal chain and all recoveries realizing the $h=3/2$ boundary with
  rigorous target margin for all $L>8$.
* **What is not proved.**  This is not Green 37 and not a full-premise
  adverse sequence.  The explicit box graph fails the outer projection caps
  at every rational slope outside $\{0,1,2\}$ ($|P_t(G)|=L^3$ vs $M=L^2$), and
  it has no moving-height roster, no fresh global $q$-maximality, and no
  Davis smaller-height range.  Theorem A excludes linear-parameterized graphs,
  not general nonlinear direction-unique graphs.  Round-10 m2's nonlinear
  family lies outside (1.1) because its $P_2$ coordinate is quadratic; that
  nonlinearity is what can raise $h$ to $5/3$ while keeping $q=2$, and its
  failed $P_2$ outer cap remains the exact obstruction.
* **First missing implication on the exact source.**  Extend Theorem A/C from
  affine-linear diagonalizable parameterizations to nonlinear/admissible
  base maps $v\mapsto a(v)$ on the original rational direction-unique graph
  with moving-height outer caps and legal middle support, or prove the joint
  cap directly.  Within the covered linear/product-box regime the obligation
  is closed at $h=3/2$ with margin $1/6$; no linear product box can supply the
  $h=5/3$ adverse sequence.

## 7. Artifacts and executed checks

All in this directory:
* `rational_product_box.py`, `rational_product_box.out` (empty `.err`):
  exhaustive exact enumeration for weighted boxes `(2,3,4)`, `(3,4,5)` and
  equal boxes `L=3,5,7,9,11`; checks direction uniqueness, projection
  supports, constant fibres, every recovery on every walk, $(W,Y)\to Z$,
  $(S,Y)\to T$ at $t=3$, `q=2h-x_s`, margins, off-diagonal $D\ne D'$, and
  preserves the $L=3$ failure.
* `shearer_subset_check.py`, `.out` (empty `.err`): random-subset and full-box checks of the Shearer/Loomis-Whitney inequality $|S|^2\le|P_s||P_u||P_v|$ over four diagonal configurations (2,500 random subsets); all pass.
* `linear_torsion_check.py`: earlier finite-field $F_p^3$ cross-check of the
  same boundary limits ($q\to2$, $y\to3/2$, $x\to1$, $H(Z,W)/M\to2$,
  $w\to1/2$); finite-field only.
* `THREE_SLOPE_COUNTEREXAMPLE.md`, `three_slope_counterexample_M12.py/.out`,
  `three_slope_counterexample.py/.out`: exact rational arbitrary-base-map
  counterexamples at three slopes (62/12 exponent $1.66088$, and 45/10
  exponent $1.65321$), with zero-direction removal enforced and full
  outer-roster failure explicit.
* `EXPLORATION.md`: bounded stochastic $F_5^2$ searches, explicitly not
  certificates and not used in the theorem.

**First missing implication in one line:**
$$\boxed{\ \text{nonlinear admissible base map on rational direction-unique }G
\ \Longrightarrow\ H(Z_r,W_r)/\log M\le h+\frac{2h-2}{h}+o(1),\ }$$
or an exact full-premise nonlinear adverse sequence at $h=5/3$ with all
outer/moving-height/global-$q$ caps; affine-linear diagonalizable
parameterizations cannot supply it.
