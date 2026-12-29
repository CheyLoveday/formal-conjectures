# Constructive finite-roster SD bounds with four or more slopes

Member **m5 (DeepSeek Flash)**, swarm `smy8hzmhr`, direction `d2`
("constructive finite-roster SD proof with at least four slopes").

Attempt `um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde`.

## 0. Outcome and exact scope

This note does **not** prove Green 37, does **not** prove the Round-12 uniform
joint cap, does **not** construct a full-premise adverse sequence, and does
**not** reach the diagnostic exponents $\beta<5/3$ or $\beta<3/2$ of the
alternative SD route.  It proves exact, self-contained, constructive
finite-roster sum-difference theorems:

1. **Exact correspondence.**  The finite-roster direction-unique statement
   $\mathrm{SD}(R,\beta)$ of Round-11 m6 is exactly Tao's finite-slope
   statement $\mathrm{SD}_\pi(R^*;-1)$ with $R^*=\{(1-t)/t:t\in R\}$, same
   optimal exponent and same constant.  Directions correspond to the output
   slope $-1$ via $(a,d)\mapsto(a+d,a)$ and fiber-section.
2. **Self-contained dual-pair lemma.**  In Tao coordinates, if a finite roster
   contains the base $0,\infty$ and two distinct dual pairs for a single
   parameter $\sigma$, namely $a,b\in R^*\cap\mathbb Q\setminus\{0\}$ with
   $T_\sigma(a),T_\sigma(b)\in R^*$ where $T_\sigma(r)=r/(\sigma-r)$
   ($T_\sigma(\sigma):=\infty$), then $\mathrm{SD}_\pi(R^*;-1)$ holds with
   exponent $7/4$ and constant $2$ (the proof gives $|\pi_{-1}(E)|\le
   2(\max_{r\in R^*}|\pi_r(E)|)^{7/4}$).  This re-proves the four-slope
   $7/4$ mechanism in a finite, guarded form with an explicit constant.
3. **Explicit four-slope finite rosters at $7/4$.**  For every finite
   $S\subset\mathbb Q\setminus\{0,1\}$ with $|S|=2$ and every $\sigma\in\mathbb
   Q\setminus\{0\}$, putting
   $$T_\sigma(t)=\frac{(\sigma+1)t-1}{\sigma t},\qquad
     R=\{0,1\}\cup S\cup T_\sigma(S),$$
   one has $\mathrm{SD}(R,7/4)$ with constant $2$.  Explicit new instances:
   $$R=\{0,\tfrac12,1,2\},\qquad \{0,\tfrac13,\tfrac37,1\},\qquad
     \{0,\tfrac1{a+1},\tfrac1{a+2},1\}\ (a\in\mathbb Q\setminus\{-2,-1,0\}).$$
   The family contains the classical roster $\{0,\frac13,\frac12,1\}$, but
   the other instances (for example $\{0,\frac12,1,2\}$, whose cross-ratio
   orbit is $\{3/2,2/3,-1/2,-2,3,1/3\}$) are not affine equivalent to it and
   are not covered by the $62/12$ three-slope control.
4. **Classification of the normalized four-slope dual-pair certificates.**
   For a normalized roster $\{0,\infty,C,D\}\subset\mathbb Q\cup\{\infty\}$
   (target $-1$), the two-dual-pair lemma applies with base $(0,\infty)$ and
   first slopes $C,D$ if and only if, up to interchanging $C,D$, one of
   $$\text{(A)}\ D-C=\pm1,\qquad
     \text{(B)}\ D^2-DC-C=0\ \text{or}\ C^2-CD-D=0,$$
   $$\text{(C)}\ CD+C+D=0$$
   holds.  For an arbitrary four-slope roster one may choose any ordered base
   pair and transport by the unique Möbius map fixing the target $-1$.
5. **One-step roster-lifting theorem.**  If $S\subset\mathbb Q\setminus\{0,1\}$
   is finite with $k=|S|\ge2$ and $\mathrm{SD}(S,\beta)$ holds with constant
   $C_0$, then for every $\sigma\in\mathbb Q\setminus\{0\}$,
   $$\mathrm{SD}\bigl(\{0,1\}\cup S\cup T_\sigma(S),\,2-\tfrac1{2\beta}\bigr)$$
   holds with constant $C_0^{1/(2\beta)}2^{(k/2)(1+1/\beta)}$.
6. **Explicit constructive iteration.**  Starting from
   $S_1=\{0,\frac13,\frac12,1\}$ ($\mathrm{SD}(S_1,7/4)$), repeated affine
   normalization and one-step lifting gives explicit rational rosters
   $S_1,S_2,S_3,S_4,S_5$ of sizes $4,8,17,35,71$ with exponents
   $$\beta_1=\frac74,\quad\beta_2=\frac{12}{7},\quad
     \beta_3=\frac{41}{24},\quad\beta_4=\frac{70}{41},\quad
     \beta_5=\frac{239}{140},$$
   converging monotonically to $1+1/\sqrt2=1.70710678\ldots$ from above.
   Every roster, fraction, and dual-slope identity is stored exactly in
   `rosters.json` and replayed by `sd_constructions.py` and
   `independent_check.py`.
7. **Exact barrier relative to the primary diagnostic.**  All constructed
   exponents are strictly larger than $5/3$ (indeed
   $1+1/\sqrt2>5/3$ since $9>8$).  The Katz--Tao record
   $\alpha=1.67513087\ldots$ satisfies $\alpha^3-4\alpha+2=0$ and exactly
   $\alpha>67/40>5/3$ (via $p(67/40)=-37/64000<0$, $p'(x)>0$ on $[5/3,2]$,
   $p(2)>0$), so $\alpha-5/3>1/120>10^{-24000}$.  Thus every known
   finite-roster SD exponent, including Davis's explicit
   $\beta_D=\alpha-10^{-24000}$ and all rosters constructed here, remains
   $>5/3$.  Any finite roster with $\mathrm{SD}(R,\beta)$ and $\beta<5/3$
   would improve the 2001 Katz--Tao bound on
   $\inf_R\mathrm{SD}(R;-1)$ by more than $1/120$, and by Round-11 m6
   Theorem A would exclude the entire $h=5/3$ P1/Sat adverse regime; this
   note does not achieve that.

All statements are finite-roster incidence statements about arbitrary
direction-unique rational graphs.  No claim is made about outer caps at
moving heights, the genuine sampled chain, legal middle support, full-$J$
posterior weights, $q=2$, or any exact source population.

---

## 1. Definitions and exact correspondence

A **direction-unique rational graph** is a finite nonempty set
$G\subset\mathbb Q^2$ of pairs $(a,d)$ with pairwise distinct directions $d$
(equivalently, after an injective rational linear functional, a finite family
of rational lines with pairwise distinct directions).  Put
$P_t(a,d)=a+td$ and $M_R(G)=\max_{t\in R}|P_t(G)|$ for a finite roster
$R\subset\mathbb Q$.

> **Definition (finite $\mathrm{SD}$).**  For finite $R\subset\mathbb Q$ and
> $\beta\in\mathbb R$, $\mathrm{SD}(R,\beta)$ means that there exists
> $C_R<\infty$ such that $|G|\le C_R M_R(G)^\beta$ for every finite
> direction-unique rational graph $G$.

For finite $R^*\subset\mathbb Q\cup\{\infty\}$ with $-1\notin R^*$, Tao's
projection operators $\pi_r(x,y)=x+ry$ ($r\in\mathbb Q$) and
$\pi_\infty(x,y)=y$ define

> **Definition (Tao $\mathrm{SD}_\pi$).**  $\mathrm{SD}_\pi(R^*;-1)$ with
> exponent $\theta$ and constant $C$ means
> $|\pi_{-1}(E)|\le C(\max_{r\in R^*}|\pi_r(E)|)^\theta$ for every finite
> nonempty $E\subset\mathbb Q^2$.

**Lemma 1 (exact dictionary).**  Let $R\subset\mathbb Q$ be finite and
$R^*=\{(1-t)/t:t\in R\}$ with the convention $t=0\mapsto\infty$.  Then
$\mathrm{SD}(R,\beta)$ and $\mathrm{SD}_\pi(R^*;-1)$ are equivalent with the
same optimal exponent and the same optimal constant.

*Proof.*  The map $t\mapsto(1-t)/t$ is a bijection from $R$ onto $R^*$ and
$-1\notin R^*$ (since $(1-t)/t=-1$ would give $1=0$).

($\Rightarrow$)  Let $G$ be direction-unique and set
$E_G=\{(a+d,a):(a,d)\in G\}$.  Then
$\pi_{-1}(a+d,a)=(a+d)-a=d$, so $|\pi_{-1}(E_G)|=|G|$ by direction
uniqueness.  For $r\in\mathbb Q\setminus\{-1\}$ with $t=1/(1+r)$,
$$\pi_r(a+d,a)=(1+r)a+d=(1+r)\bigl(a+td\bigr),$$
and for $r=\infty$, $\pi_\infty(a+d,a)=a=P_0(a,d)$ (the case $t=0$).  Thus
$|\pi_r(E_G)|=|P_{1/(1+r)}(G)|$ for all $r\in R^*$, including $r=0$
($t=1$) and $r=\infty$ ($t=0$).  Therefore
$|G|=|\pi_{-1}(E_G)|\le C\max_{r\in R^*}|\pi_r(E_G)|^\beta
=C\max_{t\in R}|P_t(G)|^\beta$.

($\Leftarrow$)  Let $E\subset\mathbb Q^2$ be finite nonempty.  Fiber-section
over $\pi_{-1}$: choose one point from each nonempty fiber of
$\pi_{-1}|_E$, obtaining $E'\subset E$ with
$|\pi_{-1}(E')|=|\pi_{-1}(E)|$ and $\pi_r(E')\subset\pi_r(E)$ for every
slope $r$.  Put $G=\{(y,x-y):(x,y)\in E'\}$.  Its directions $d=x-y$ are
pairwise distinct because $\pi_{-1}$ is injective on $E'$, so $G$ is
direction-unique and $|G|=|E'|=|\pi_{-1}(E)|$.  For $t\in R$ with
$r=(1-t)/t$ we have $(1+r)P_t(y,x-y)=x+ry=\pi_r(x,y)$ when $r\ne-1$ (the
case $t=0$ uses $r=\infty$ and $P_0(y,x-y)=y=\pi_\infty(x,y)$).  Hence
$$|\pi_{-1}(E)|=|G|\le C\max_{t\in R}|P_t(G)|^\beta
=C\max_{r\in R^*}|\pi_r(E')|^\beta\le C\max_{r\in R^*}|\pi_r(E)|^\beta.$$
$\square$

**Lemma 2 (affine invariance of finite $\mathrm{SD}$).**  Let $\lambda\in
\mathbb Q\setminus\{0\}$, $b\in\mathbb Q$.  If $\mathrm{SD}(R,\beta)$ holds
with constant $C$, then $\mathrm{SD}(\lambda R+b,\beta)$ holds with the same
constant $C$.

*Proof.*  Given a direction-unique $G'$, define
$$G:=\{(a'+b d',\,\lambda d'):(a',d')\in G'\}.$$
The map $(a',d')\mapsto(a'+b d',\lambda d')$ is an invertible linear map
(with $\lambda\ne0$); it preserves direction uniqueness because the new
direction $\lambda d'$ is distinct exactly when $d'$ is, and it preserves
cardinality $|G|=|G'|$.  For every $t\in\mathbb Q$,
$$P_t(a'+b d',\lambda d')=a'+b d'+t\lambda d'
 =a'+(b+\lambda t)d'=P_{\lambda t+b}(a',d').$$
Hence $P_t(G)=P_{\lambda t+b}(G')$ for all $t\in R$, and taking maxima,
$M_R(G)=\max_{t\in R}|P_{\lambda t+b}(G')|
 =\max_{s\in\lambda R+b}|P_s(G')|=M_{\lambda R+b}(G')$.
Applying $\mathrm{SD}(R,\beta)$ to $G$ gives
$|G'|=|G|\le C M_R(G)^\beta=C M_{\lambda R+b}(G')^\beta$, which proves
$\mathrm{SD}(\lambda R+b,\beta)$ with constant $C$. $\square$

---

## 2. Dual-pair lemma and the four-slope $7/4$ theorem

In Tao coordinates fix base slopes $0$ and $\infty$ and target slope $-1$.
For $\sigma\in\mathbb Q\setminus\{0\}$ define the Möbius map
$$T_\sigma(r)=\frac{r}{\sigma-r}\quad(r\in\mathbb Q\setminus\{\sigma\}),
\qquad T_\sigma(\sigma)=\infty .$$

**Lemma 3 (dual-pair lemma, exponent $7/4$, constant $2$).**  Let
$R^*\subset\mathbb Q\cup\{\infty\}$ be finite with $0,\infty\in R^*$ and
$-1\notin R^*$.  Suppose there are distinct
$a,b\in R^*\cap\mathbb Q\setminus\{0\}$ and $\sigma\in\mathbb Q\setminus
\{0\}$ such that $T_\sigma(a),T_\sigma(b)\in R^*$.  Then
$\mathrm{SD}_\pi(R^*;-1)$ holds with exponent $7/4$ and constant $2$.

*Proof.*  First suppose $E\subset\mathbb Q^2$ is finite nonempty and
$\pi_{-1}$ is injective on $E$.  Put
$N:=\max_{r\in R^*}|\pi_r(E)|$.  If $N=0$ then $E=\varnothing$, excluded;
so $N\ge1$.  Define
$$V:=\{(g,g')\in E^2:\pi_0(g)=\pi_0(g')\}.$$
For $x\in\pi_0(E)$ let $d_x:=|\{g\in E:\pi_0(g)=x\}|$.  Then
$$|V|=\sum_x d_x^2\ge\frac{(\sum_x d_x)^2}{|\pi_0(E)|}
 \ge\frac{|E|^2}{N}. \tag{2.1}$$
Define $\nu:V\to\mathbb Q$ by
$$\nu(g,g'):=\sigma\,\pi_\infty(g)+\pi_{-1}(g'). \tag{2.2}$$

*Parameterization.*  Given $\nu_0=\nu(g,g')$ and $y=\pi_\infty(g)$, we have
$\pi_{-1}(g')=\nu_0-\sigma y$; injectivity of $\pi_{-1}$ on $E$ determines
$g'$, and $x=\pi_0(g')=\pi_0(g)$ then determines $g=(x,y)$.  Hence every
$\nu$-fiber in $V$ has size at most $|\pi_\infty(E)|\le N$.  In particular,
writing $G_{\nu_0}:=\{g\in E:\exists g'\in E,\ (g,g')\in V,\ \nu(g,g')=\nu_0\}$,
the first-coordinate map is a bijection $V\cap\nu^{-1}(\nu_0)\to G_{\nu_0}$,
so
$$|G_{\nu_0}|\le N\qquad\text{for every }\nu_0. \tag{2.3}$$

*Dual determination.*  For each $r\in\{a,b\}$ let $r':=T_\sigma(r)\in R^*$.
Then on $V$,
$$\nu(g,g')=\pi_r(g)\cdot \frac{\sigma}{r}+
  \pi_{r'}(g')\cdot\Bigl(1-\frac{\sigma}{r}\Bigr)\quad(r\ne0,\ r\ne\sigma), \tag{2.4}$$
because the right side equals
$\frac{\sigma}{r}(x+ry)+(1-\frac{\sigma}{r})(x+\frac{r}{\sigma-r}y')
=x+\sigma y-y'$.  When $r=\sigma$, $r'=\infty$ and
$$\nu(g,g')=\pi_\sigma(g)-\pi_\infty(g'). \tag{2.5}$$
Thus for both $r=a$ and $r=b$, $\nu$ is a function of
$\phi_r(g,g'):=(\pi_r(g),\pi_{r'}(g'))$, and
$|\mathrm{im}\,\phi_r|\le|\pi_r(E)|\,|\pi_{r'}(E)|\le N^2$.

*Refinement and pair count.*  Write $r_1=a$, $r_2=b$, with $r_i'=T_\sigma(r_i)$,
and let $\phi_i:=\phi_{r_i}$, so $|\mathrm{im}\,\phi_i|\le N^2$ and
$\nu$ is a function of each $\phi_i$.  Set $V_0:=V$ and recursively
$$V_1:=\{v\in V_0:|\,[v]_{\phi_1}\cap V_0|\ge |V_0|/(2N^2)\},$$
$$V_2:=\{v\in V_1:|\,[v]_{\phi_2}\cap V_1|\ge |V_1|/(2N^2)\}.$$
For a map with image at most $N^2$, the points whose fiber is at least
$|X|/(2N^2)$ form at least half of $X$ (the remaining fibers number at most
$N^2$ and each has size $<|X|/(2N^2)$).  Hence
$|V_1|\ge |V_0|/2$ and $|V_2|\ge |V_1|/2\ge |V_0|/4$, so $V_2\ne\emptyset$.
Pick $v^*\in V_2$ and count ordered pairs $(v_1,v_0)\in V_1\times V_0$ with
$$\phi_2(v_1)=\phi_2(v^*),\qquad \phi_1(v_0)=\phi_1(v_1).$$
The number of choices of $v_1$ is at least
$|V_1|/(2N^2)\ge |V_0|/(4N^2)$; for each such $v_1\in V_1$, the number of
$v_0$ is at least $|V_0|/(2N^2)$.  Therefore
$$\#\text{pairs}\ \ge\ \frac{|V_0|}{4N^2}\cdot\frac{|V_0|}{2N^2}
 =\frac{|V|^2}{8N^4}. \tag{2.6a}$$

On the one hand, every pair above lies in a single $\nu$-fiber: since
$\phi_2(v_1)=\phi_2(v^*)$ and $\nu$ is a function of $\phi_2$,
$\nu(v_1)=\nu(v^*)$; since $\phi_1(v_0)=\phi_1(v_1)$ and $\nu$ is a
function of $\phi_1$, $\nu(v_0)=\nu(v_1)=\nu(v^*)$.  Put
$\nu_0:=\nu(v^*)$.

On the other hand, for fixed $v_0$ there is at most one $v_1=(g_1,g_1')\in V$
satisfying both equations: $\phi_1(v_1)=\phi_1(v_0)$ yields
$\pi_{r_1}(g_1)=\pi_{r_1}(g_0)$ and
$\pi_{r_1'}(g_1')=\pi_{r_1'}(g_0')$, while $\phi_2(v_1)=\phi_2(v^*)$
yields $\pi_{r_2}(g_1)=\pi_{r_2}(g^*)$ and
$\pi_{r_2'}(g_1')=\pi_{r_2'}(g^{*'})$.  Since $r_1\ne r_2$, the two
projections $(\pi_{r_1},\pi_{r_2})$ determine $g_1$ uniquely; since
$r_1'\ne r_2'$ (the Möbius map $T_\sigma$ is injective on
$\mathbb P^1(\mathbb Q)$ and $r_1\ne r_2$), the two projections
$(\pi_{r_1'},\pi_{r_2'})$ determine $g_1'$ uniquely.  Thus distinct pairs
have distinct $v_0$, and all these $v_0$ lie in
$V\cap\nu^{-1}(\nu_0)$.  By the parameterization and (2.3),
$|V\cap\nu^{-1}(\nu_0)|\le N$.  Hence
$$\frac{|V|^2}{8N^4}\le \#\text{pairs}\le N
 \quad\Longrightarrow\quad |V|\le2\sqrt2\,N^{5/2}. \tag{2.6b}$$
Combining with (2.1),
$$|E|^2\le |V|\,N\le2\sqrt2\,N^{7/2}
 \quad\Longrightarrow\quad |E|\le 2^{3/4}N^{7/4}\le2N^{7/4}. \tag{2.7}$$

For arbitrary finite nonempty $E$ (not necessarily $\pi_{-1}$-injective),
fiber-section over $\pi_{-1}$ as in Lemma 1 gives $E'\subset E$ with
$|\pi_{-1}(E')|=|\pi_{-1}(E)|$ and $|\pi_r(E')|\le|\pi_r(E)|$; applying
(2.7) to $E'$ yields
$|\pi_{-1}(E)|\le2(\max_{r\in R^*}|\pi_r(E)|)^{7/4}$. $\square$

**Corollary 4 (finite four-slope theorem at $7/4$).**  Let
$S\subset\mathbb Q\setminus\{0,1\}$ with $|S|=2$, let
$\sigma\in\mathbb Q\setminus\{0\}$, and define
$T_\sigma(t)=\frac{(\sigma+1)t-1}{\sigma t}$ and
$R=\{0,1\}\cup S\cup T_\sigma(S)$.  Then $\mathrm{SD}(R,7/4)$ holds with
constant $2$.

*Proof.*  Put $S^*=\{(1-t)/t:t\in S\}$.  Because $0,1\notin S$, $S^*$ is a
two-element subset of $\mathbb Q\setminus\{0,\infty\}$.  Under
$t\mapsto r=(1-t)/t$, the finite map $T_\sigma$ becomes
$r\mapsto r/(\sigma-r)$:
Indeed $t=1/(1+r)$, $r=(1-t)/t$, and if
$T_\sigma^{\rm Tao}(r)=r/(\sigma-r)$, then the induced finite parameter is
$$t'=\frac1{1+T_\sigma^{\rm Tao}(r)}
=\frac{\sigma-r}{\sigma}
=1-\frac{r}{\sigma}
=1-\frac{1-t}{\sigma t}
=\frac{(\sigma+1)t-1}{\sigma t}=T_\sigma(t).$$
Thus the finite map $T_\sigma$ corresponds exactly to $T_\sigma^{\rm Tao}$.
Consequently
$R^*:=\{(1-t)/t:t\in R\}=\{0,\infty\}\cup S^*\cup T_\sigma^{\rm Tao}(S^*)$.
Lemma 3 applies with $a,b$ the two elements of $S^*$ (their duals lie in
$R^*$) and gives $\mathrm{SD}_\pi(R^*;-1)$ with exponent $7/4$ and constant
$2$.  Lemma 1 transfers this to $\mathrm{SD}(R,7/4)$ with the same constant.
$\square$

**Explicit instances (checked exactly in `sd_constructions.py`).**

1. $S=\{\frac13,\frac12\}$, $\sigma=2$: $T_2(\frac13)=0$,
   $T_2(\frac12)=\frac12$, so
   $R=\{0,\frac13,\frac12,1\}$ (the classical Katz--Tao roster in finite
   form).
2. $S=\{\frac12,2\}$, $\sigma=-1$: $T_{-1}(\frac12)=2$,
   $T_{-1}(2)=\frac12$, so $R=\{0,\frac12,1,2\}$.  This roster has
   cross-ratio orbit $\{3/2,2/3,-1/2,-2,3,1/3\}$ and is not affine
   equivalent to the first roster (whose cross-ratio orbit is
   $\{2,1/2,-1\}$).
3. $S=\{\frac37,\frac13\}$, $\sigma=2$: $T_2(\frac37)=\frac13$,
   $T_2(\frac13)=0$, so $R=\{0,\frac13,\frac37,1\}$.
4. For $a\in\mathbb Q\setminus\{-2,-1,0\}$,
   $S=\{\frac1{a+1},\frac1{a+2}\}$, $\sigma=a+1$:
   $T_\sigma(\frac1{a+1})=\frac1{a+1}$ and
   $T_\sigma(\frac1{a+2})=0$, so
   $R_a=\{0,\frac1{a+1},\frac1{a+2},1\}$.

---

## 3. Classification of normalized four-slope dual-pair certificates

**Lemma 5.**  Let $C,D\in\mathbb Q\setminus\{0,-1\}$ be distinct and put
$R^*=\{0,\infty,C,D\}$ (so $-1\notin R^*$).  The dual-pair Lemma 3 applies
with base $(0,\infty)$ and first slopes $C,D$ (i.e. with some
$\sigma\in\mathbb Q\setminus\{0\}$ such that $T_\sigma(C),T_\sigma(D)\in
R^*$) if and only if, up to interchanging $C$ and $D$, one of
$$\text{(A)}\ D-C=1,\qquad
  \text{(B)}\ D^2-DC-C=0,\qquad
  \text{(C)}\ CD+C+D=0$$
holds (condition (B) is symmetric under interchange after allowing either
$D^2-DC-C=0$ or $C^2-CD-D=0$).

*Proof.*  Since $R^*\cap\mathbb Q\setminus\{0\}=\{C,D\}$ and
$T_\sigma$ is a Möbius bijection of $\mathbb P^1(\mathbb Q)$ with
$T_\sigma(0)=0$, $T_\sigma$ never maps a nonzero finite rational to $0$ or
$-1$ (for $\sigma\ne0$).  Hence $T_\sigma(C),T_\sigma(D)\in\{C,D,\infty\}$,
and they are automatically distinct.  There are six ordered possibilities
for $(T_\sigma(C),T_\sigma(D))$:

- $(C,\infty)$: $T_\sigma(C)=C\Rightarrow \sigma=C+1$; $T_\sigma(D)=\infty
  \Rightarrow D=\sigma=C+1$, i.e. $D-C=1$.
- $(\infty,D)$: $\sigma=C$ and $D/(C-D)=D\Rightarrow C-D=1$.
- $(D,\infty)$: $\sigma=D$ and $C/(D-C)=D\Rightarrow D^2-DC-C=0$.
- $(\infty,C)$: $\sigma=C$ and $D/(C-D)=C\Rightarrow C^2-CD-D=0$.
- $(D,C)$: from $D=C/(\sigma-C)$ and $C=D/(\sigma-D)$ one obtains
  $\sigma=C+C/D=D+D/C$, hence $(C-D)(CD+C+D)=0$ and, since $C\ne D$,
  $CD+C+D=0$ (then $\sigma=-1$).
- $(C,D)$: both $C,D$ would be nonzero fixed points of $T_\sigma$; the
  fixed points of $T_\sigma$ are $0$ and $\sigma-1$, so at most one is
  nonzero, impossible for distinct $C,D$.

Conversely each of (A), (B), (C) gives one of the displayed dual pairs with
the stated $\sigma$. $\square$

For a general four-slope roster $R\subset\mathbb Q\cup\{\infty\}$ with
$-1\notin R$, any ordered pair $r_0,r_\infty\in R$ may be taken as base;
the unique Möbius map fixing $-1$ and sending $(r_0,r_\infty)$ to
$(0,\infty)$ is
$$\psi(r)=-\frac{(r-r_0)(r_\infty+1)}{(r-r_\infty)(r_0+1)}$$
(with the obvious limiting interpretation when one of $r_0,r_\infty$ is
$\infty$).  Lemma 3 then applies whenever the two remaining images
$C=\psi(r_1),D=\psi(r_2)$ satisfy (A), (B), or (C).  This classifies the
two-dual-pair certificate with a chosen base pair.

---

## 4. One-step roster-lifting theorem

**Theorem 6 (one-step lifting in Tao coordinates).**  Let
$S\subset\mathbb Q\setminus\{0,-1\}$ be finite with $k=|S|\ge2$, and assume
$0,\infty\notin S$ and $\mathrm{SD}_\pi(S;-1)$ holds with exponent $\beta\ge1$
and constant $C_0$.  Let $\sigma\in\mathbb Q\setminus\{0\}$ and
$T_\sigma(r)=r/(\sigma-r)$ ($T_\sigma(\sigma)=\infty$), and put
$R=\{0,\infty\}\cup S\cup T_\sigma(S)$.  Then
$\mathrm{SD}_\pi(R;-1)$ holds with exponent
$$\beta':=2-\frac{1}{2\beta}=\frac{4\beta-1}{2\beta}$$
and constant $C_0^{1/(2\beta)}2^{(k/2)(1+1/\beta)}$.

*Proof.*  Let $E\subset\mathbb Q^2$ be finite nonempty with $\pi_{-1}$
injective and put $N=\max_{r\in R}|\pi_r(E)|$.  Define $V,\nu$ as in
Lemma 3 with the given $\sigma$.  The parameterization argument of Lemma 3
still gives
$$|G_{\nu_0}|\le N \qquad(\nu_0\in\nu(V)), \tag{6.1}$$
and the dual identity (2.4)--(2.5) shows that for every $r\in S$ (with
$r'=T_\sigma(r)\in R$), $\nu$ is a function of
$\phi_r(g,g')=(\pi_r(g),\pi_{r'}(g'))$ with image at most $N^2$.

Order $S=\{r_1,\dots,r_k\}$ and put $\phi_i:=\phi_{r_i}$; each
$|\mathrm{im}\,\phi_i|\le N^2$ and $\nu$ is a function of each $\phi_i$.
Refine sequentially:
$$V_0=V,\qquad
V_i=\{v\in V_{i-1}: |[v]_{\phi_i}\cap V_{i-1}|\ge
  |V_{i-1}|/(2N^2)\}\quad(i=1,\dots,k).$$
Then $|V_i|\ge |V_{i-1}|/2$, so $|V_k|\ge |V|/2^k$.

For each occurring value $\nu_0$ put
$$x_{\nu_0}:=|V\cap\nu^{-1}(\nu_0)|=|G_{\nu_0}|,\qquad
  y_{\nu_0}:=|V_k\cap\nu^{-1}(\nu_0)|.$$
By (6.1), $x_{\nu_0}\le N$, and $\sum_{\nu_0}x_{\nu_0}=|V|$ while
$\sum_{\nu_0}y_{\nu_0}=|V_k|\ge|V|/2^k$.  Hence some $\nu_0$ satisfies
$$y_{\nu_0}\ge x_{\nu_0}/2^k; \tag{6.2}$$
otherwise $\sum y_{\nu_0}<\sum x_{\nu_0}/2^k=|V|/2^k$, a contradiction.
Fix this $\nu_0$ and put
$G':=\gamma_1(V_k\cap\nu^{-1}(\nu_0))\subset G_{\nu_0}\subset E$; by the
bijection $V\cap\nu^{-1}(\nu_0)\leftrightarrow G_{\nu_0}$ we have
$|G'|=y_{\nu_0}\ge x_{\nu_0}/2^k$.

For every $v\in V_k\cap\nu^{-1}(\nu_0)$ and every $i\in\{1,\dots,k\}$,
the $\phi_i$-fiber of $v$ in $V_{i-1}$ has size at least
$|V_{i-1}|/(2N^2)\ge W/(2^iN^2)\ge W/(2^kN^2)=:\delta$, where $W:=|V|$.
All these pairs satisfy $\phi_i=\phi_i(v)$, hence have the same
$\nu$-value $\nu_0$; they lie in $V\cap\nu^{-1}(\nu_0)$.  Therefore every
$\phi_i$-value occurring on $V_k\cap\nu^{-1}(\nu_0)$ has at least
$\delta$ pairs in $\nu^{-1}(\nu_0)$; distinct values have disjoint fibers
inside the $x_{\nu_0}$ pairs of $\nu^{-1}(\nu_0)$.  Hence there are at most
$x_{\nu_0}/\delta=2^kx_{\nu_0}N^2/W$ distinct $\phi_i$-values on
$V_k\cap\nu^{-1}(\nu_0)$.  Since $\phi_i$ records $\pi_{r_i}\circ\gamma_1$,
$$|\pi_{r_i}(G')|\le \frac{2^k x_{\nu_0}N^2}{W}
   \qquad(r_i\in S). \tag{6.3}$$
Apply the hypothesis $\mathrm{SD}_\pi(S;-1)$ to $G'$:
$$y_{\nu_0}=|G'|=|\pi_{-1}(G')|
 \le C_0\Bigl(\max_{r\in S}|\pi_r(G')|\Bigr)^\beta
 \le C_0\Bigl(\frac{2^k x_{\nu_0}N^2}{W}\Bigr)^\beta .$$
Combining with $y_{\nu_0}\ge x_{\nu_0}/2^k$ gives
$$\frac{x_{\nu_0}}{2^k}
 \le C_0\frac{2^{k\beta}x_{\nu_0}^{\,\beta}N^{2\beta}}{W^\beta}
 \quad\Longrightarrow\quad
 W^\beta\le C_0\,2^{k(\beta+1)}x_{\nu_0}^{\,\beta-1}N^{2\beta}
 \le C_0\,2^{k(\beta+1)}N^{3\beta-1},$$
using $x_{\nu_0}\le N$ and $\beta\ge1$.  Hence
$$|V|=W\le C_0^{1/\beta}2^{k+k/\beta}N^{3-1/\beta}.$$
Combining with $|V|\ge|E|^2/N$ gives
$$|E|^2\le |V|\,N
 \le C_0^{1/\beta}2^{k+k/\beta}N^{4-1/\beta},$$
so
$$|E|\le C_0^{1/(2\beta)}2^{(k/2)(1+1/\beta)}N^{2-1/(2\beta)}.$$
This proves the stated bound for $\pi_{-1}$-injective $E$; fiber-section
over $\pi_{-1}$ extends it to all finite $E$. $\square$

(For $k=2$, $\beta=2$, $C_0=1$, the theorem's constant is $2^{3/2}$; the
sharper constant $2$ of Lemma 3 comes from its direct pair count.)

**Corollary 7 (finite one-step theorem).**  Let
$S\subset\mathbb Q\setminus\{0,1\}$ be finite with $k=|S|\ge2$ and suppose
$\mathrm{SD}(S,\beta)$ holds with constant $C_0$.  Let $\sigma\in\mathbb
Q\setminus\{0\}$ and $T_\sigma(t)=\frac{(\sigma+1)t-1}{\sigma t}$.  Then
$\mathrm{SD}(\{0,1\}\cup S\cup T_\sigma(S),\,2-\frac1{2\beta})$ holds with
constant $C_0^{1/(2\beta)}2^{(k/2)(1+1/\beta)}$.

*Proof.*  Transfer to Tao coordinates by Lemma 1; then
$S^*=\{(1-t)/t:t\in S\}$ avoids $0,\infty,-1$ because $0,1\notin S$, and
the finite map $T_\sigma$ corresponds to $T_\sigma(r)=r/(\sigma-r)$ as in
the proof of Corollary 4.  Apply Theorem 6 and transfer back by Lemma 1.
$\square$

---

## 5. Explicit constructive iteration to $1+1/\sqrt2$

Start with $S_1=\{0,\frac13,\frac12,1\}$, for which
Corollary 4 (with $S=\{\frac13,\frac12\}$, $\sigma=2$) gives
$\mathrm{SD}(S_1,7/4)$ with constant $2$.

Given $S_n$ with $\mathrm{SD}(S_n,\beta_n)$ and $\beta_n>1$, choose a
positive integer $K_n$ with $-K_n\notin S_n$ and $1-K_n\notin S_n$ (for
example the least such integer; this exists since $S_n$ is finite and its
elements are bounded).  Affine invariance (Lemma 2 with $\lambda=1$,
$b=K_n$) gives $\mathrm{SD}(S_n+K_n,\beta_n)$, and $0,1\notin S_n+K_n$.
Let $t_n^*:=\min(S_n+K_n)\in\mathbb Q\setminus\{0\}$ and set
$\sigma_n:=1/t_n^*\in\mathbb Q\setminus\{0\}$.  Then
$$T_{\sigma_n}(t_n^*)
 =\frac{(1/t_n^*+1)t_n^*-1}{(1/t_n^*)t_n^*}=t_n^* ,$$
so $T_{\sigma_n}$ fixes $t_n^*$.  Corollary 7 with
$S=S_n+K_n$ gives
$$\mathrm{SD}(R_{n+1},\beta_{n+1}),\qquad
R_{n+1}=\{0,1\}\cup(S_n+K_n)\cup T_{\sigma_n}(S_n+K_n),$$
$$\beta_{n+1}=2-\frac{1}{2\beta_n},\qquad |R_{n+1}|\le 2|S_n|+1.$$
Set $S_{n+1}:=R_{n+1}$.

The recurrence is explicit from $\beta_1=7/4$:
$$\beta_1=\frac74,\quad
\beta_2=\frac{12}{7},\quad
\beta_3=\frac{41}{24},\quad
\beta_4=\frac{70}{41},\quad
\beta_5=\frac{239}{140},\quad
\beta_6=\frac{408}{239},\ \dots$$
Put $x_n=\beta_n-1$.  Then
$x_{n+1}=\frac{2x_n+1}{2x_n+2}$.  The unique positive fixed point is
$x_*=1/\sqrt2$, because $2x_*^2+2x_*=2x_*+1\iff x_*^2=1/2$.  If
$x_n>1/\sqrt2$, then
$$x_{n+1}-x_n=\frac{1-2x_n^2}{2x_n+2}<0,
\qquad x_{n+1}-\frac1{\sqrt2}
=\frac{(\sqrt2-1)(\sqrt2 x_n-1)}{2(x_n+1)}>0,$$
so $x_n$ decreases to $1/\sqrt2$ and
$\beta_n\downarrow1+1/\sqrt2=1.70710678118\ldots$ from above.  Every
iterate satisfies $\beta_n>5/3$, since $1+1/\sqrt2>5/3\iff9>8$.

The exact rosters for $n=1,\dots,5$ have sizes $4,8,17,35,71$; the exact
construction data (translations, $\sigma_n$, fixed slopes, images, and
fractions) are stored in `rosters.json`.  In every step the chosen
$K_n=2$ and $\sigma_n=1/2$ for $n=1,\dots,4$ (with varying reregistered old
rosters, so both the translation and the fixed point are exact); the
independent checker recomputes every set, dual image, and recurrence.

> **Remark on constants.**  The exponents are the substantive content; the
> constants depend on the previous roster size through
> $C_{n+1}=C_n^{1/(2\beta_n)}2^{(|S_n|/2)(1+1/\beta_n)}$ and remain finite for every
> fixed finite $n$.  No uniformity in $n$ is claimed or needed: each fixed
> roster has its own finite constant, exactly as in the definition of
> $\mathrm{SD}$.

---

## 6. Barrier relative to $\beta<5/3$ and the exact source

All rosters constructed in this note have exponent $\beta\ge7/4>5/3$.
Moreover every exponent produced by the one-step iteration stays above the
fixed point $1+1/\sqrt2$, which itself exceeds $5/3$:
$$1+\frac1{\sqrt2}>\frac53\iff \frac1{\sqrt2}>\frac23\iff 9>8 .$$

The best known finite-slope record is Katz--Tao's
$\alpha=1.67513087\ldots$, the largest real root of
$p(x)=x^3-4x+2$.  Exact rational sign checks give
$$p\!\left(\frac53\right)=-\frac1{27}<0,\qquad
p\!\left(\frac{67}{40}\right)=-\frac{37}{64000}<0,\qquad
p(2)=2>0,$$
and $p'(x)=3x^2-4\ge 3(5/3)^2-4=13/3>0$ on $[5/3,2]$; hence
$67/40<\alpha<2$ and
$$\alpha-\frac53>\frac{67}{40}-\frac53=\frac1{120}>10^{-24000}.$$
Therefore Davis's imported explicit value
$\beta_D=\alpha-10^{-24000}$ still satisfies $\beta_D>5/3$.  A finite
roster $R$ with $\mathrm{SD}(R,\beta)$ and $\beta<5/3$ would improve the
Katz--Tao record on $\inf_R\mathrm{SD}(R;-1)$ by more than $1/120$, which
is a genuine new incidence-geometric theorem beyond all known bounds
(including ours, Davis's, and the Katz--Tao corner iteration whose fixed
point is $\alpha$).

By Round-11 m6 Theorem A (imported; not reproved here), such a finite-roster
$\mathrm{SD}(R,\beta)$ with $\beta<5/3$ would exclude all (P1) extremal
sequences at exponent $h=5/3$, hence all $\mathrm{Sat}(5/3)$ adverse
sequences, making the Round-12 primary diagnostic cap vacuous.  Because our
explicit exponents are all above $5/3$, the present constructive SD result
does **not** exclude the $h=5/3$ adverse regime and does not produce a
positive bound on the exact source.

**Relation to the four-slope adverse control.**  The roster
$\{0,1,2,4/3\}$ is affinely equivalent (via $t\mapsto1-t$) to
$\{-1,-1/3,0,1\}$, and with $S=\{-1,-1/3\}$, $\sigma=-2$, Corollary 4 gives
$\mathrm{SD}(\{0,1,2,4/3\},7/4)$ with constant $2$.  The board's accepted
four-slope obstruction for that same roster (m14, direction d8) gives a
lower bound $\beta\ge167/100$ (and a strict log gap at the endpoint).  Thus
for this roster the exact exponent is bracketed by
$1.67\le\beta(\{0,1,2,4/3\})\le1.75$; our constructive upper and the adverse
lower bound are compatible and neither reaches $5/3$.

---

## 7. Failed-premise and countermodel coverage

1. **One slope.**  For $R=\{t_0\}$, $t_0\in\mathbb Q$, take
   $G_n=\{(c-t_0d,d):d=1,\dots,n\}$ with $c=0$, i.e.
   $G_n=\{(0,d):1\le d\le n\}$ at $t_0=0$.  Directions are distinct,
   $|G_n|=n$, and $|P_{t_0}(G_n)|=1$.  No finite $\beta$ works; this is the
   $|S|=1$ failure of the hypothesis $|S|\ge2$ in Corollary 7 and Theorem 6.
2. **Two slopes: exponent $2$ is sharp.**  For $R=\{0,1\}$ put $M=n+1$ and
   $$G_n=\{(iM,\ j-iM):1\le i,j\le n\}.$$
   If $j-iM=j'-i'M$ with $i>i'$, then $(i-i')M=j-j'$ with
   $|j-j'|\le n-1<M$, impossible; hence the $n^2$ directions are distinct.
   Moreover $|P_0(G_n)|=|\{iM\}|=n$ and
   $|P_1(G_n)|=|\{j\}|=n$, while $|G_n|=n^2$.  Thus
   $|G_n|=M_R(G_n)^2$ exactly and $\mathrm{SD}(\{0,1\},\beta)$ fails for
   every $\beta<2$.  By affine invariance the same holds for every
   two-slope roster, matching Round-11 m6's $\beta\ge m/(m-1)=2$.
3. **Outside-roster projections are not controlled by $N$.**  For the same
   grid at slope $2$, $P_2(G_n)=\{2j-iM\}$ has size much larger than $n$ for
   $n=10$ (exact check in `sd_constructions.py` and `independent_check.py`:
   $|P_2|>n$).  Thus the hypothesis $T_\sigma(S)\subset R$ in Theorem 6 is
   substantive: the proof bounds $|\pi_{r'}(E)|$ by $N$ only for slopes
   $r'$ in the roster.
4. **Three-slope lower control.**  The Round-11 m7 rational graph with
   $|G|=62$ and $|P_0|=|P_1|=|P_2|=12$ satisfies the exact integer
   inequality $12^5=248832>238328=62^3$, i.e.
   $\log62/\log12<5/3$.  It is a lower-bound control showing that not every
   three-slope roster can reach $5/3$ (and certainly not any $\beta$ below
   its ratio); it is not a four-slope theorem and not a Sat$(h)$ sequence.
5. **Finite sanity check of Corollary 4.**  `sd_constructions.py` checks
   $|G|\le2M_R(G)^{7/4}$ (equivalently $|G|^4\le16M_R(G)^7$) on $40$
   seeded random direction-unique small rational graphs for each of the
   three explicit rosters $\{0,\frac13,\frac12,1\}$,
   $\{0,\frac12,1,2\}$, $\{0,\frac13,\frac37,1\}$.  These are sanity checks
   only, not proof; the proof is Lemma 3.

## 8. Guards and what is not claimed

- **Source population.**  All theorems concern arbitrary finite
  direction-unique rational graphs $(a,d)$ with $P_t=a+td$.  No invented
  conditional graph, capped entropy model, or finite-field object is used.
- **Normalization.**  No normalized/unnormalized entropy appears; all SD
  statements are pure cardinality inequalities.  No false Round-10/11 entropy
  identity is used.
- **Other guards.**  No collision polarity, no outer caps, no moving heights,
  no fresh global $q$-maximality, no legal middle support and no full-$J$
  genuine posterior is asserted.  The target ``exponent $\beta$'' is the
  ordinary finite-roster projection exponent.
- **What is not proved.**  No $\mathrm{SD}(R,\beta)$ with $\beta<5/3$ (or
  $<3/2$), no exclusion of the $h=5/3$ adverse regime, no uniform joint cap,
  no exact full-premise adverse sequence, and no Green 37 or transport
  statement.  The one-step fixed point $1+1/\sqrt2$ and the Katz--Tao/Davis
  barrier $\alpha>5/3$ are explicitly above the diagnostic target.

## 9. File map

- `THEOREM.md` (this file): complete statements, proofs, barrier, controls.
- `sd_constructions.py` / `.out` / `.err`: exact rational and symbolically
  checked roster construction, iteration, classifications, barrier algebra,
  countermodel controls, and seeded finite sanity checks (exit 0, empty
  stderr; output ends with `ALL EXACT CHECKS PASS`).
- `rosters.json`: exact rational rosters, exponents, construction steps, and
  explicit four-slope/family certificates.
- `independent_check.py` / `.out` / `.err`: independent replay from
  `rosters.json` without importing the construction script (exit 0, empty
  stderr; output ends with `ALL INDEPENDENT CHECKS PASS`).
