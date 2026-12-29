# Round-11 m5 — exact slack/boundary dictionary, a covered-regime stability theorem, and a first-cut linear-interface rank budget

Member m5 (Flash 5, exact slack/boundary), direction d3, swarm smy7zdvbv.
All conventions are those of `research/green-37/round-11-geometric-reconstruction/campaign/statement.md`
and `reproductions/davis-arithmetic-kakeya-strict/source/strict.md`:
$P_t(a,d)=a+td$, $d(A_t)=d(A)-t/(r-s)$ under a fixed-$P_r$ shift, collision polarity as corrected in
Round 10 (at most $e$ when $\mathcal C\ge M^{-e}$), normalized entropy divided by $\log M$, and the
corrected identities $I(Z_r;Y)=I(Z_r;W_r)+H(Y)-H(W_r)$,
$I(Z_r;U\mid W_r)=x_r+1-h-K_r$ (never $H(Z_r,W_r)-h$), and
$J_r+K_r=I(A;Y)-H(Y)+H(W_r)$.

## 0. Status and scope

This artifact does **not** prove the uniform joint cap at $h=5/3$, does **not** construct a
full-premise adverse sequence, and does **not** close Green 37. It proves two bounded exact results.

1. **Exact finite entropy ledger and a quantitative first-cut stability theorem** on the genuine
   sampled chain (Sections 1–2). The posterior/entropy ledger of Section 1 overlaps the independent
   m9/d14 f21 `POSTERIOR_CALCULUS.md` (H(O)=x+a+J=x+z-K and the four residual forms); what is
   added here is the exact conditional-independence identity
   $I(X;D)=H(X)+H(V)-H(X,V)$ (normalized $I(X;D)/\log M=x_u+x_v-q$), the companion identity
   $I(X;Y)-I(X;D)=H(Y)-H(D)$, and the explicit stability thresholds below. Any extremal sequence
   with fixed positive violation at $h\in(3/2,\alpha)$ must have
   $q>2-\delta(h)(h-1)/h-o(1)$ and $x_v>1-\delta(h)(h-1)-o(1)$. At $h=5/3$ this is
   $q>2-1/75-o(1)$ and $x_v>44/45-o(1)$. Conversely, the target cap holds on the exactly covered
   regime $h(2-q)+(1-x_v)\ge \delta(h)(h-1)+o(1)$ (at $h=5/3$: $q\le 2-1/75+o(1)$ or
   $x_v\le44/45+o(1)$). **No rate of convergence $q\to2$ is proved; the exact $\mathrm{Sat}(h)$
   limit remains open**, and the covered regime is disjoint from the limiting $\mathrm{Sat}(h)$
   locus. Its content is a quantitative stability reconstruction: a violation requires the
   $\mathrm{Sat}$ first-cut errors to satisfy explicit bounds, in addition to the pointwise boundary
   conditions $x_r>29/30$, $z_r>22/15$, $K_r<1/30$ at $h=5/3$.
2. **First-cut linear-interface rank budget** (Section 3). In any literal $\mathbb F$-linear model
   of the interface variables $U,D$ with $D$ surjective onto $\mathbb F^d$ and
   $W_\lambda=U+\lambda D$ (coordinatewise matrix sum), the number of distinct nonzero
   $\lambda\in\mathbb F$ with $\operatorname{rank}(U+\lambda D)<d$ is at most
   $\dim(\operatorname{row}U\cap\operatorname{row}D)=\operatorname{rank}U+d-\operatorname{rank}(U,D)$.
   At the $\mathrm{Sat}(h)$ rank profile this budget is $(2-h)\log M/\log|\mathbb F|$ (per unit scale);
   at $h=5/3$ with $\log M=6$ bits it is $2$. This excludes literal characteristic-$\ne2$ linear
   lifts of the old-cap boundary profile that satisfy the first-cut cap at more than the budgeted
   number of slopes, and explains why the Round-10 $\mathbb F_2$ two-base law can sit at the boundary
   only because $\mathbb F_2$ has a single nonzero scalar. It is complementary to m1/d16 f18 (which
   bounds projection coranks of a single-line family $a+td$ by the eigenspace budget); here the pair
   $(U,D)$ has $U$ not necessarily in the row space of $D$, and the budget is the intersection
   dimension. It does **not** exclude rational scalar graphs, nonlinear finite-field chains, or
   growing-height sequences whose required slope roster lies below the budget.

First missing implication after these results: on the genuine rational direction-unique graph and
genuine sampled chain, either rule out the narrowed regime
$q>2-1/75$, $x_v>44/45$, $x_r>29/30$, $z_r>22/15$, $K_r<1/30$ at $h=5/3$ by global geometry/height/
$q$-maximality, or construct the full-premise sequence realizing it. No new geometric information on
that regime is claimed here.

## 1. Exact finite identities (no $\mathrm{Sat}(h)$ and no asymptotics)

Let $G$ be a finite direction-unique rational graph, $N=|G|$, $L=\log M$, and let $(A,B,C)$ be the
genuine sampled chain: $B$ uniform on $G$, then $A,C$ independent and uniform in the $P_s(B)$- and
$P_v(B)$-fibers. Fix available $s,u,v$ with $s\ne u$ and $s\ne v$ (we allow $u=v$), nonzero small
$c$, and $r\notin\{s,u\}$. Define
\[
 U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),\quad X=P_u(A),\quad Y=X+cD,
\]
\[
 Z_r=P_r(A),\quad W_r=U+\lambda_rD,\quad \lambda_r=c\frac{r-s}{r-u},\quad O_r=(Z_r,Y),
\]
and
\[
 a_r=\frac{u-s}{r-s},\qquad b_r=\frac{r-u}{r-s}\quad(\text{both nonzero}).
\]
Then, exactly,
\[
 X=a_rZ_r+b_rU,\qquad Y=a_rZ_r+b_rW_r. \tag{1.1}
\]
Direction uniqueness gives $C\leftrightarrow D$ and $P_v(C)$ as a function of $D$. Besides the
recoveries in the campaign guards, we record the exact exchangeabilities and conditional
independencies of the genuine sampler:
\[
 A\perp(B,C)\mid U,\qquad B\perp C\mid V,\qquad (A,B)\perp D\mid V. \tag{1.2}
\]
(For the last: given $V$, $B$ is uniform in its $v$-fiber and $C$ is an independent uniform draw in
the same fiber, so $C$, hence $D$, is independent of $(A,B)$ given $V$.) Also
\[
 (U,Z_r)\leftrightarrow A,\quad (U,W_r)\leftrightarrow(U,D)\leftrightarrow(B,C),\quad
 (A,W_r)\leftrightarrow(A,B,C),\quad (A,Y)\leftrightarrow(A,B,C),\quad (Z_r,W_r)\leftrightarrow(Z_r,Y),
\]
and $(U,Z_r,W_r)\leftrightarrow(A,B,C)$. Write
\[
 h=\frac{\log N}{L},\quad x_t=\frac{H(P_t(B))}{L}=\frac{H(P_t(A))}{L},\quad
 q=\frac{H(X,V)}{L},\quad y=\frac{H(Y)}{L}
\]
(at the fixed chain parameter $c$), and
\[
 x_r=\frac{H(Z_r)}{L},\quad z_r=\frac{H(W_r)}{L},\quad
 K_r=\frac{I(Z_r;W_r)}{L},\quad J_r=\frac{I(U;W_r\mid Z_r)}{L}=\frac{I(X;Y\mid Z_r)}{L},
\quad w_r=\frac{H(U\mid Z_r,W_r)}{L}.
\]
All entropy identities below are unnormalized equalities; dividing by $L$ gives the normalized forms.

**Lemma 1.1 (exact chain and slack identities).** For every finite direction-unique graph and every
genuine sampled chain (no saturation or extremality assumption):
\[
 H(A)=H(B)=H(C)=H(D)=\log N, \tag{1.3}
\]
\[
 H(A,B)=2\log N-H(U),\qquad H(B,C)=2\log N-H(V), \tag{1.4}
\]
\[
 H(A,B,C)=3\log N-H(U)-H(V), \tag{1.5}
\]
\[
 H(D\mid U)=2\log N-H(U)-H(V)=H(W_r\mid U), \tag{1.6}
\]
\[
 H(W_r)=H(U,D)-H(U\mid W_r),\qquad H(Z_r,W_r)=H(A,B,C)-H(U\mid Z_r,W_r). \tag{1.7}
\]
\[
 w_r=h-x_r-J_r,\qquad J_r+K_r=z_r+x_s+x_v-2h, \tag{1.8}
\]
and equivalently $x_r+z_r-K_r=3h-x_s-x_v-w_r$, i.e.
$w_r=3h-x_s-x_v-x_r-z_r+K_r$, and
\[
 \frac{I(X;D)}{L}=x_u+x_v-q,\qquad
 \frac{I(X;Y)}{L}=x_u+x_v-q+y-h,\qquad
 y=h+q-x_u-x_v+\frac{I(X;Y)}{L}. \tag{1.9}
\]
In particular the last identity is consistent with, and equivalent to, the exact bijection
$(X,D)\leftrightarrow(X,Y)$ and $I(X;Y)-I(X;D)=H(Y)-H(D)$.

**Proof.** (1.3): $A$ and $C$ are uniform on $G$ because the uniform-in-fiber kernel is balanced
($\sum_{b\in G}1/(N\deg_s(P_s(b)))=1/N$). (1.4): $H(A,B)=H(B)+H(A\mid B)=\log N+\mathbb E\log\deg_s(B)$
and $\log N-H(U)=\mathbb E\log\deg_s(B)$; similarly for $B,C$. (1.5): given $(A,B)$, $U,V$ are known
and $C$ is uniform in a $v$-fiber of size $\deg_v(V)$, so $H(A,B,C)=H(A,B)+\mathbb E\log\deg_v(V)
=3\log N-H(U)-H(V)$.

(1.6): $(U,W_r)\leftrightarrow(U,D)$ and $(U,D)\leftrightarrow(B,C)$, so
$H(W_r\mid U)=H(D\mid U)=H(U,D)-H(U)=H(B,C)-H(U)=2\log N-H(V)-H(U)$.

(1.7): $(U,Z_r)\leftrightarrow A$ gives $H(U\mid Z_r)=H(A)-H(Z_r)$; $(U,Z_r,W_r)\leftrightarrow(A,B,C)$
gives the second identity.

For the first identity in (1.8): $I(U;W_r\mid Z_r)=H(U\mid Z_r)-H(U\mid Z_r,W_r)=(\log N-H(Z_r))-w_r L$,
so $w_r=h-x_r-J_r$. For the second: since $(U,Z_r)\leftrightarrow A$ and $I(Z_r;W_r)+I(U;W_r\mid Z_r)
=I(U,Z_r;W_r)=H(W_r)-H(W_r\mid U,Z_r)=H(W_r)-H(W_r\mid A)=H(W_r)-H(D\mid U)$ (as $W_r$ is a
bijection of $D$ given $A$ and $A$ determines $U$), we get
$J_r+K_r=z_r-(2h-x_s-x_v)=z_r+x_s+x_v-2h$. The third in (1.8) follows by substitution.

(1.9): By (1.2), $D\perp X\mid V$ and $D$ determines $V$, hence
$H(X,D)=H(X,V)+H(D)-H(V)$. Therefore
$I(X;D)=H(X)+H(V)-H(X,V)$, which is the first identity. The second follows from the bijection
$(X,D)\leftrightarrow(X,Y)$: $I(X;Y)-I(X;D)=H(Y)-H(D)=H(Y)-\log N$. For the third, $(A,Y)$
determines the whole walk and $X$ is a function of $A$, so
\[
 3\log N-H(U)-H(V)-H(Y)=H(A\mid Y)=H(A,X\mid Y)=H(X\mid Y)+H(A\mid X,Y).
\]
Here $H(X\mid Y)=H(X)-I(X;Y)$ and, because $B$ is determined by $(A,V)$ and $(X,V)$ is a function of
$(A,B)$, $H(A\mid X,Y)=H(A\mid X,V)=H(A,B\mid X,V)=H(A,B)-H(X,V)=2\log N-H(U)-H(X,V)$.
Substitution gives the third identity. $\square$

**Corollary 1.2 (exact complete-square slack identity).** Put
$z_0=1/(h-1)$, $T(h)=h+(2h-2)/h$, and
\[
 \delta(h)=1+z_0-T(h)=\frac{4h-2-h^3}{h(h-1)}. \tag{1.10}
\]
Then, whenever $x_r\le1$ and $z_r\le z_0$ (both hold along an extremal sequence under
$\mathrm{Sat}(h)$, from the outer cap at $r$ and the first cut), the exact finite identity is
\[
 T(h)-\frac{H(Z_r,W_r)}{L}=D_r-\delta(h),\qquad
 D_r:=(1-x_r)+(z_0-z_r)+K_r. \tag{1.11}
\]
This is an identity because $H(Z_r,W_r)/L=x_r+z_r-K_r$. At $h=5/3$: $T=37/15$, $z_0=3/2$, $\delta=1/30$.

## 2. Refined cuts and the covered-regime stability theorem

Let $(G_i,M_i,T_i,s_i,u_i,v_i,c_i)$ be an extremal sequence as in Davis (3) with
$h=\log|G_i|/\log M_i+o(1)\in(3/2,\alpha)$ and a maximizing chain triple $(s_i,u_i,v_i)$ of
$q=\limsup Q$, so that the first and second cuts hold. Write, along the sequence,
\[
 q=2-\rho,\qquad x_s=1-\alpha_s,\qquad x_u=1-\alpha_u,\qquad x_v=1-\alpha_v,\qquad
 y=h+\eta,
\]
with $\rho,\alpha_s,\alpha_u,\alpha_v,\eta=o(1)$ under the exact $\mathrm{Sat}(h)$ premise, but the
estimates below are valid for arbitrary such errors. For any required $r$ in Davis's smaller-height
range $r\notin F\cup\{s,u\}$, the outer cap gives $x_r\le1+o(1)$; the first cut with general $q$ and
$x_v$ gives
\[
 z_r\le z_0(q,x_v)+o(1),\qquad z_0(q,x_v)=\frac{hq-2h+x_v}{h-1}
 =\frac1{h-1}-\frac{h\rho+\alpha_v}{h-1}+o(1). \tag{2.1}
\]

**Theorem 2.1 (first-cut premium pays the whole slack).** Under the preceding hypotheses
\[
 T(h)-\frac{H(Z_r,W_r)}{L}
 \ \ge\ -\delta(h)+\frac{h\rho+\alpha_v}{h-1}+o(1). \tag{2.2}
\]
Consequently the target cap $H(Z_r,W_r)/L\le T(h)+o(1)$ holds uniformly on the exactly covered
regime
\[
 \frac{h(2-q)+(1-x_v)}{h-1}\ \ge\ \delta(h)+o(1). \tag{2.3}
\]
Equivalently, any fixed positive violation forces
\[
 \rho<\frac{\delta(h)(h-1)}{h}+o(1)=\frac{4h-2-h^3}{h^2}+o(1),\qquad
 \alpha_v<\delta(h)(h-1)+o(1)=\frac{4h-2-h^3}{h}+o(1). \tag{2.4}
\]
At $h=5/3$, since $4h-2-h^3=1/27$:
\[
 \boxed{\ \text{covered regime: } q\le 2-\frac1{75}+o(1)\ \text{or}\ x_v\le\frac{44}{45}+o(1)
 \ \Longrightarrow\ H(Z_r,W_r)/\log M\le\frac{37}{15}+o(1).\ } \tag{2.5}
\]
\[
 \boxed{\ \text{violation forces } q>2-\frac1{75}-o(1),\quad x_v>\frac{44}{45}-o(1),\quad
 x_r>\frac{29}{30}-o(1),\quad z_r>\frac{22}{15}-o(1),\quad K_r<\frac1{30}+o(1).\ } \tag{2.6}
\]

**Proof.** By (1.11), (2.1) and $x_r\le1$, $K_r\ge0$,
\[
 \frac{H(Z_r,W_r)}L=x_r+z_r-K_r\le 1+z_0(q,x_v)+o(1)
 =1+\frac1{h-1}-\frac{h\rho+\alpha_v}{h-1}+o(1).
\]
Subtracting from $T(h)=h+(2h-2)/h$ and using $1+\frac1{h-1}-T(h)=\delta(h)$ gives (2.2).
If (2.3) holds, the right side of (2.2) is $\ge o(1)$ and the cap follows. If the cap is violated
by a fixed $\varepsilon>0$, (2.2) gives $(h\rho+\alpha_v)/(h-1)<\delta(h)+o(1)$, and nonnegativity
of $\rho,\alpha_v$ gives each of (2.4). The first two inequalities in (2.6) are (2.4). For the last
three, (1.11) and the nonnegativity of $1-x_r$, $z_0-z_r$, $K_r$ (from $x_r\le1$, $z_r\le z_0(q,x_v)
\le z_0+o$, $K_r\ge0$) give $D_r<\delta(h)+o(1)$; each summand is therefore $<\delta(h)+o(1)$,
which gives $x_r>1-\delta(h)-o(1)$, $z_r>z_0-\delta(h)-o(1)$ and $K_r<\delta(h)+o(1)$; at $h=5/3$,
$\delta=1/30$. $\square$

**Remarks and guards.**
* (2.2) uses exactly the corrected first cut and outer cap; no false Round-10 identity and no
  collision inference is used.
* The exact $\mathrm{Sat}(h)$ premise has $\rho,\alpha_v=o(1)$, so no fixed positive lower bound on
  $h\rho+\alpha_v$ is supplied by $\mathrm{Sat}(h)$ itself. The theorem's content is the sharp
  quantitative necessary condition (2.6): an adverse sequence must converge to the maximal $q=2$ and
  $x_v=1$ faster than the explicit constants $1/75$ and $1/45$ at $h=5/3$. This is a strictly
  narrower nonredundant obligation than "exclude the boundary reservoir": it suffices to prove the
  quantitative gap $q\le 2-1/75$ (or $x_v\le44/45$, or any combination with
  $h(2-q)+(1-x_v)\ge1/45$) along every non-saturating candidate sequence.
* It does not assert that normalized mutual information controls total variation; no Pinsker-type
  or collision step is taken.

## 3. First-cut linear-interface rank budget

This section concerns an algebraic model class, not rational direction-unique graphs.

Let $\mathbb F$ be a field. In a **literal $\mathbb F$-linear interface model** we have a uniform
latent vector on $\mathbb F^n$ and $\mathbb F$-linear maps $U,D:\mathbb F^n\to\mathbb F^d$,
$D$ surjective ($\operatorname{rank}D=d$), with the literal scalar sums $U+\lambda D$
(coordinatewise matrix sums) standing for $W_\lambda$. Entropy is replaced by rank: for a linear map
$L$, $H(L)=(\operatorname{rank}L)\log|\mathbb F|$ if $\mathbb F$ is finite. We do not assume that
$U$ lies in the row space of $D$, nor that the model satisfies the recovery/Markov interface; the
theorem only uses how many scalar sums can drop rank.

**Theorem 3.1 (rank-drop budget at an intersection).** Let $U,D$ be $d\times n$ matrices over
$\mathbb F$ with $\operatorname{rank}D=d$. Put
\[
 \rho(U,D):=\dim\big(\operatorname{row}(U)\cap\operatorname{row}(D)\big)
 =\operatorname{rank}U+\operatorname{rank}D-\operatorname{rank}\binom{U}{D},
\]
where $\binom{U}{D}$ stacks the $2d$ rows. Then
\[
 \sum_{\lambda\in\mathbb F^\times}
 \big(d-\operatorname{rank}(U+\lambda D)\big)\ \le\ \rho(U,D). \tag{3.1}
\]
In particular $\#\{\lambda\in\mathbb F^\times:\operatorname{rank}(U+\lambda D)<d\}\le\rho(U,D)$.
Moreover (3.1) is sharp for every triple of integers $0\le\rho\le u\le d$: take
$D=[I_d\mid0]$ and let $U$ have rows $-\lambda_1e_1^\top,\dots,-\lambda_\rho e_\rho^\top$ for
distinct nonzero $\lambda_i$, followed by $u-\rho$ rows
$e_{d+1}^\top,\dots,e_{d+u-\rho}^\top$ in the last $n-d$ coordinates, and zeros elsewhere. Then
$\operatorname{rank}U=u$, $\operatorname{row}U\cap\operatorname{row}D=\operatorname{span}(e_1,\dots,e_\rho)$,
$\operatorname{rank}(U,D)=u+d-\rho$, and exactly $\lambda=\lambda_1,\dots,\lambda_\rho$ drop
$\operatorname{rank}(U+\lambda D)$ below $d$, each by corank one. In particular the boundary profile
$d=10,u=6,\rho=2$ is attained by
$D=[I_{10}\mid0]$, $U$ with rows $-e_1^\top,-2e_2^\top,e_{11}^\top,\dots,e_{14}^\top$, and zeros
(`controls_rank_budget.py`).

**Proof.** For each $\lambda\in\mathbb F^\times$, let
$Y_\lambda=\{y\in(\mathbb F^d)^*:y^\top(U+\lambda D)=0\}$; then
$\dim Y_\lambda=d-\operatorname{rank}(U+\lambda D)=:k_\lambda$.
Because $D$ has full row rank, the map $D^*:y\mapsto y^\top D$ is injective, so
$W_\lambda:=D^*(Y_\lambda)$ has dimension $k_\lambda$. For $y\in Y_\lambda$,
$y^\top U=-\lambda y^\top D\in\operatorname{row}(U)\cap\operatorname{row}(D)=:I$, so
$W_\lambda\subset I$. Let $W=\sum_\lambda W_\lambda\subset I$.

We define a linear operator $A:W\to W$ by $A(D^*y)=-\lambda D^*y$ for $y\in Y_\lambda$; this is
well defined. Indeed, if $\sum_i D^*y_i=0$ with $y_i\in Y_{\lambda_i}$, then
$\sum_i y_i=0$ (injectivity of $D^*$), hence
$0=\sum_i y_i^\top U=-\sum_i\lambda_i D^*y_i$, so any relation among the generators is annihilated
by the prescription. Thus $A$ is a well-defined linear map on $W$ with
$A w=-\lambda w$ for every $w\in W_\lambda$.

For each $\lambda\in\mathbb F^\times$, the subspace $W_\lambda$ is contained in the eigenspace
$\ker(A+\lambda I)$; conversely, the eigenvectors of $A$ for the distinct eigenvalues $-\lambda$
span $W$ by construction. Hence $W$ decomposes as the direct sum of its eigenspaces
$E_\lambda=\ker(A+\lambda I)\cap W$, and each $W_\lambda\subseteq E_\lambda$. Distinct eigenspaces
intersect trivially, so
\[
 \sum_{\lambda\in\mathbb F^\times} k_\lambda
 =\sum_\lambda \dim W_\lambda
 \le \sum_\lambda \dim E_\lambda
 =\dim W\le\dim I=\rho(U,D).
\]
This proves (3.1); the construction in the statement attains every admissible
$(d,u,\rho)$ and therefore the boundary profile. $\square$

**Corollary 3.2 (literal linear lifts of the boundary profile).** At the $\mathrm{Sat}(h)$ rank
profile with $\log|\mathbb F|=1$ rank unit,
\[
 \operatorname{rank}U=x_sL',\quad \operatorname{rank}D=hL',\quad
 \operatorname{rank}(U,D)=(2h-x_v)L',\qquad L'=\frac{\log M}{\log|\mathbb F|},
\]
one has
\[
 \rho(U,D)=\big(x_s+x_v-h\big)L'\ \xrightarrow[x_s=x_v=1]{}\ (2-h)L'. \tag{3.2}
\]
The first-cut cap $H(W_\lambda)\le z_0\log M$ gives
$\operatorname{rank}(U+\lambda D)\le z_0 L'<hL'=\operatorname{rank}D$ precisely when
$z_0<h\iff h>\varphi=(1+\sqrt5)/2$. Thus on the regime $h\in(\varphi,\alpha)$ (which includes
$h=5/3$), a literal $\mathbb F$-linear interface model of the $\mathrm{Sat}(h)$ rank profile can
satisfy the first-cut cap at no more than $(2-h)L'$ distinct scalars $\lambda\in\mathbb F^\times$.
At $h=5/3$ this is $L'/3$; with the Round-10 $6$-bits-per-unit scaling and $\mathbb F=\mathbb F_p$
this is $2\log M/(6\log p)=2$ scalars at $\log M=6\log p$, or $2k$ at the $k$-fold tensor scaling
$\log M=6k\log p$.

In particular, the Round-10 $\mathbb F_2$ two-base law (ranks $u=6,d=10,(u,d)=14$, intersection
dimension $2$) sits at the exact boundary budget, and its characteristic-$2$ scalar group contains
only one nonzero scalar, so the budget is vacuous there. Any characteristic-$\ne2$ literal linear
model with the same normalized rank profile and three or more distinct first-cut slopes is
impossible; more generally the number of such slopes is capped by $(2-h)L'$.
This is consistent with, and complementary to, m1/d16 f18: f18 bounds the sum of projection coranks
of a single-line family $a+td$ by the eigenspace dimension; Theorem 3.1 instead bounds the number
of scalar sums of a pair $(U,D)$ with $U$ outside the row space of $D$ by the row-space intersection
dimension. Neither theorem covers the rational scalar chain, whose variables are not a uniform
linear image over a field of the required rank profile.

**Corollary 3.3 (no fixed-size characteristic-$\ne2$ linear lift; sharpness).** If a sequence of
literal $\mathbb F_p$-linear models with fixed $\log M/\log p=C$ satisfies the $\mathrm{Sat}(h)$
profile and the first-cut cap at more than $\lfloor(2-h)C\rfloor$ distinct reduced scalars, no such
model exists. The bound is sharp: the explicit $10\times18$ rational/integer example
(`controls_rank_budget.py`) with
$D=[I_{10}\mid0]$, $U$ having rows $-e_1^\top,-2e_2^\top,e_{11}^\top,\dots,e_{14}^\top$ and zeros
has $\operatorname{rank}U=6$, $\operatorname{rank}D=10$, $\operatorname{rank}(U,D)=14$,
$\rho=2$, and exactly $\lambda=1,2$ drop the rank below $10$. This attains the $h=5/3$ boundary
intersection dimension $2$ at the unscaled profile.

## 4. Executed checks and artifact map

All scripts run from this directory with Python 3; outputs and empty stderr are preserved.

* `controls_exact_identities.py` (output `.out`, empty `.err`): verifies all seven exact identities
  of Lemma 1.1 (to $<10^{-14}$ bits on exact distributions/counts) on
  (a) the 216-line rational direction-unique Round-08 m4 graph with all $46{,}656$ walks and exact
  `Fraction` masses ($s=0,u=2,v=1,c=2,r=1$), (b) the $p=3$ nonlinear finite-field legal chain
  ($19{,}683$ walks, $s=0,u=v=1,c=1,r=2$), and (c) the abstract $\mathbb F_2^{18}$ two-base law in
  rank bits. On (a) normalized $K=0$ and $w=0.0716$; on (b) $h=5/3$, $x_s=x_u=x_v=1$,
  $q=1.96296$, $y=1.66304$, $x_r=4/3$, $z_r=4/3$, $K=0$, $w=1/3$, and all identities hold.
* `verify_slack_symbols.py` (output `.out`, empty `.err`): exact SymPy verification of (1.8)–(1.11),
  $\delta(h)=(4h-2-h^3)/(h(h-1))$, $R(h)-w_{\rm old}(h)=\delta(h)$, the $h=5/3$ constants
  $\delta=1/30$, $\delta(h-1)=1/45$, $\delta(h-1)/h=1/75$, $z_0=3/2$, $z_0-\delta=22/15$,
  $1-\delta=29/30$, $b_{\rm old}=5/6$, $a/h=4/5$, and the first-order error expansion (2.2).
* `controls_rank_budget.py` (output `.out`, empty `.err`): 500 randomized exact rank tests over
  $\mathbb F_{101}$ (no violation of (3.1)), the sharp $10\times18$ profile construction attaining
  $\rho=2$ with drop scalars $\{1,2\}$, and the profile arithmetic $6+10-14=2$.

No Lean formalization, asymptotic graph enumeration, or repository-wide test was run. The finite
computations support exact algebra and sharpness of the rank bound; they are not asymptotic proofs
and not full-premise adverse models.

## 5. Premise and quantifier audit

| Obligation | Status in this artifact |
| --- | --- |
| Original direction-unique rational graph, genuine sampled chain | Section 1 holds for every such finite graph and chain; used in `controls_exact_identities.py` (a) and (b is finite-field). |
| Outer projection caps on moving-height roster | Used only as $x_r\le1+o(1)$ at the required $r$ and in Sat scalar $x_s,x_u,x_v$. Not strengthened. |
| Fresh global $q$-maximality | Entered only through the first-cut bound $z_r\le z_0(q,x_v)+o(1)$ with $q$ the global maximizing value, and through the Sat scalars. No invented conditional graph. |
| Moving rational heights | The covered-regime theorem is uniform in the required smaller-height range via Davis's first-cut bound; no rate in $r$ is claimed beyond that bound. |
| Every recovery and legal middle support | Recoveries (1.1) and (1.2) are exact; no outer-only posterior is used. |
| Corrected identities / guards | Uses $I(Z_r;U\mid W_r)=x_r+1-h-K$, $J_r+K_r=z_r+x_s+x_v-2h$, $(W,Y)\to Z$, $(S,Y)\to T$ (not needed numerically), $r\ne u$ for $W_r$, and fixed-shift sign $d(A_t)=d(A)-t/(r-s)$ only as the pinned convention. No false f10 identity, no unweighted collision shortcut. |
| Normalization | All normalized statements divide by $\log M$ and keep $o(1)$ errors; unnormalized identities displayed separately. |
| Full-premise realization | Not supplied. First missing implication is the narrowed regime in Section 2; no finite-field/linear model is offered as a Green-37 counterexample. |
