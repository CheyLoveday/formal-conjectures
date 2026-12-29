# Same-output collision equations, posterior-fiber rigidity, integer denominator congruences, and the collision-budget height bound

Author: member `m3` (Flash 3), swarm `smy7zdvbv`, direction `d4` (rational
slope/determinant/height support for G2).
Attempt: `um-f70fa042aee60627e699037b7de4afe45374bad28528d0437dde78a48cb59941`.

## 0. Scope and status

This is an exact source-preserving geometric lemma package for the genuine
three-line law on a finite direction-unique rational graph. It does not prove
the Round-11 joint or reverse cap and does not construct a counterexample. It
provides:

1. the complete exact same-output collision equations on distinct genuine
   walks (with the middle line $B$ retained) in coordinate-free form;
2. the **posterior-fibre affine law** and the resulting injectivity of each of
   the three direction maps $d(A),d(B),d(C)$ on any output fiber;
3. the exact integer denominator congruences (denominator growth): on a
   posterior fiber the $A$-directions lie in one residue class modulo
   $\operatorname{lcm}(q_r,q_\eta)$ and the $C$-directions modulo $p_\eta$,
   where $r=p_r/q_r$ and $\eta=(r-u)/c=p_\eta/q_\eta$;
4. the exact **collision-budget identity**
   $\sum_{t\in\mathbb Q}\sum_x n_{t,x}(n_{t,x}-1)=N(N-1)$ for a 1D integer
   direction-unique graph, and its consequence $T\le M^{1/2+o(1)}$ for any
   outer-extremal sequence with $h>1$ and height bound $T$;
5. an exact finite control with rational slopes/denominators (including a
   corrected wrong divisibility guess preserved in `CHECKS.md`).

All statements are over $\mathbb Q$ (or characteristic $0$). No Round-10 false
identity, no unweighted collision shortcut for entropy, and no Shannon-to-
collision inference is used.

## 1. Setting

Let $V$ be a finite-dimensional vector space over $\mathbb Q$. A finite
direction-unique graph is a finite set $G$ of lines $g=(a(g),d(g))\in V\times V$
with $d(g)\ne d(g')$ for $g\ne g'$. Put $P_t(g)=a(g)+t\,d(g)$ for
$t\in\mathbb Q$. Let $s\ne v$ be rational parameters. The genuine sampled chain
(Walk law) is: $B$ uniform on $G$; given $B$, $A$ is uniform in
$\{A\in G:P_s(A)=P_s(B)\}$ and $C$ is uniform in
$\{C\in G:P_v(C)=P_v(B)\}$, independently. Put
$$
U=P_s(A)=P_s(B),\qquad V=P_v(B)=P_v(C),\qquad D=d(C),
$$
$$
X=P_u(A),\qquad Y=X+cD\quad(c\in\mathbb Q^\times),\qquad
Z_r=P_r(A),\qquad O_r=(Z_r,Y),
$$
with $r\in\mathbb Q\setminus\{s,u\}$ (only $r\ne s,u$ and $c\ne0$ are used
below). Recall the mandatory guard: distinct same-output walks with $D\ne D'$
require $r\ne u$.

## 2. Exact same-output collision equations

Let $\xi=(A,B,C)$ and $\xi'=(A',B',C')$ be two legal walks (both with middle
line). Write differences with a prefix $\Delta$:
$$
\Delta a_A=a(A)-a(A'),\quad \Delta d_A=d(A)-d(A'),\quad
\Delta d_C=d(C)-d(C')=D-D',
$$
and similarly for $B,C$.

**Theorem A (collision equations and completeness).**
1. If $O_r(\xi)=O_r(\xi')$, then
   $$
   \boxed{\;\Delta a_A+r\,\Delta d_A=0,\qquad
   c\,\Delta d_C-(r-u)\,\Delta d_A=0.\;}
   \tag{A1}
   $$
   Equivalently, on any same-output pair,
   $$
   \boxed{\;D-D'=\frac{r-u}{c}\,\Delta d_A,\qquad
   U-U'=(s-r)\,\Delta d_A.\;}
   \tag{A2}
   $$
2. Conversely, two legal walks with $P_r(A)=P_r(A')$ and
   $Y=Y'$ satisfy (A1)-(A2) and have $O_r(\xi)=O_r(\xi')$ by definition;
   no other condition on $V,V'$ is needed.
3. If $O_r(\xi)=O_r(\xi')$ then the following four linear relations hold
   coordinatewise (in every linear coordinate on $V$):
   $$
   \begin{aligned}
   &\Delta a_A+r\,\Delta d_A=0,\\
   &c\,\Delta d_C-(r-u)\,\Delta d_A=0,\\
   &\Delta a_B+s\,\Delta d_B-(s-r)\,\Delta d_A=0,\\
   &\Delta a_C+v\,\Delta d_C-(v-s)\,\Delta d_B-(s-r)\,\Delta d_A=0.
   \end{aligned}
   \tag{A3}
   $$
   Moreover (A3) is a complete description: for each coordinate, with
   $w:=V-V'$ and $\theta:=v-s\ne0$, the six differences equal
   $$
   \begin{aligned}
   \Delta a_A&=-r\,\Delta d_A, & \Delta d_A&=\Delta d_A,\\
   \Delta d_B&=\frac{w-(s-r)\Delta d_A}{\theta},&
   \Delta a_B&=(s-r)\Delta d_A-s\,\Delta d_B,\\
   \Delta d_C&=\frac{r-u}{c}\,\Delta d_A,&
   \Delta a_C&=w-v\,\Delta d_C ,
   \end{aligned}
   \tag{A4}
   $$
   so the linear map $(\Delta d_A,w)\mapsto(\Delta a_A,\Delta d_A,
   \Delta a_B,\Delta d_B,\Delta a_C,\Delta d_C)$ has rank $2$ for all
   $r,s,u,v,c$ with $s\ne v$, $c\ne0$, and the four forms in (A3) are
   independent and span its $4$-dimensional annihilator.
4. **Distinctness.** Suppose $O_r(\xi)=O_r(\xi')$ and $r\ne s,u$, $c\ne0$.
   Then $\Delta d_A=0$ iff $\xi=\xi'$. For a distinct colliding pair
   ($\Delta d_A\ne0$), one has
   $$
   U\ne U',\qquad A\ne A',\qquad C\ne C',\qquad B\ne B',\qquad D\ne D'.
   $$

*Proof.* From $Z_r=P_r(A)=P_r(A')$ we get $\Delta a_A=-r\Delta d_A$ and
$X-X'=P_u(A)-P_u(A')=(u-r)\Delta d_A$. From $Y=Y'$,
$0=X-X'+c(D-D')$, giving $c\Delta d_C=(r-u)\Delta d_A$. This is (A1)-(A2)
(and $U-U'=P_s(A)-P_s(A')=(s-r)\Delta d_A$). For $B$: $P_s(B)=U$ and
$P_v(B)=V$ give $a(B)=U-s\,d(B)$ and $V=U+(v-s)d(B)$, hence
$\Delta a_B=\Delta U-s\Delta d_B$ and
$\Delta d_B=(\Delta V-\Delta U)/(v-s)$, which is (A4). For $C$:
$P_v(C)=V$ gives $a(C)=V-v\,d(C)$, hence
$\Delta a_C=\Delta V-v\Delta d_C$, and subtracting $\Delta a_B$ relations
gives the fourth line of (A3); the four linear forms have distinct pivot
variables $\Delta a_A,\Delta d_C,\Delta a_B,\Delta a_C$, so they are
independent. The rank statement follows from the displayed 2-column matrix.
For (4): if $\Delta d_A=0$ then $\Delta a_A=0$, so $A=A'$ (same line data);
then $X=X'$ and $Y=Y'$ give $D=D'$, hence $C=C'$ by direction uniqueness;
then $U=U'$ and $V=V'$ give $d(B)=(V-U)/(v-s)=d(B')$, so $B=B'$. The
converses for distinctness follow from (A2): $\Delta d_A\ne0$ and $s\ne r$
give $U\ne U'$; $A\ne A'$ since $\Delta d_A\ne0$; $D\ne D'$ since $r\ne u$
and $c\ne0$; $C\ne C'$ since directions differ; if $B=B'$ then
$U=P_s(B)=P_s(B')=U'$, contradiction. $\square$

**Lemma E (two-slope interpolation determinants; simultaneous rational
projections).**
Let $\rho,\tau\in\mathbb Q$ with $\rho\ne\tau$.
1. $(Z_\rho,Z_\tau)$ determines the $A$-line:
   $$
   d(A)=\frac{Z_\tau-Z_\rho}{\tau-\rho},\qquad
   a(A)=\frac{\tau Z_\rho-\rho Z_\tau}{\tau-\rho},
   \tag{E1}
   $$
   with Vandermonde determinant $\tau-\rho\ne0$. Hence for any genuine walk
   the pair $(O_\rho,O_\tau)$ (which share the same $Y$) determines
   $(A,Y)$ and therefore the whole walk; no two distinct walks can have the
   same $O_\rho$ and the same $O_\tau$.
2. For $\rho,\tau\notin\{s,u\}$ put
   $\lambda_x=c(x-s)/(x-u)$ as in $W_x=U+\lambda_xD$. Then
   $$
   \lambda_\rho-\lambda_\tau
   =\frac{c(\rho-\tau)(s-u)}{(\rho-u)(\tau-u)}\ne0,
   \tag{E2}
   $$
   and $(W_\rho,W_\tau)$ determines $(U,D)$:
   $$
   D=\frac{W_\rho-W_\tau}{\lambda_\rho-\lambda_\tau},\qquad
   U=\frac{\lambda_\rho W_\tau-\lambda_\tau W_\rho}
           {\lambda_\rho-\lambda_\tau}.
   \tag{E3}
   $$
3. The affine interpolation identity
   $Y=\alpha_xZ_x+\beta_xW_x$ with
   $\alpha_x=(u-s)/(x-s)$, $\beta_x=(x-u)/(x-s)$ holds for every
   $x\in\mathbb Q\setminus\{s,u\}$ (indeed
   $X=\alpha_xZ_x+\beta_xU$ and $Y=X+cD$, $W_x=U+\lambda_xD$); in particular
   $(W_x,Y)$ determines $Z_x$ and $(Z_x,Y)$ determines $W_x$ for
   $\beta_x\ne0$. For a second available base $t\ne s,u$, writing $T=Z_t$ and
   $S=W_t$, the same identity gives $(S,Y)\mapsto T$ and $(T,Y)\mapsto S$.

*Proof.* (1) is Cramer's rule for the $2\times2$ Vandermonde matrix
$\begin{pmatrix}1&\rho\\1&\tau\end{pmatrix}$; (2) is direct algebra; (3) is
the Round-10 affine identity. In the integer normalization the inverse
formulas in (E1)-(E3) display the exact denominator growth: denominators are
products of $\tau-\rho$, $\rho-u$, $\tau-u$, $s-u$ and $c$. $\square$

## 3. Posterior-fibre affine law and injectivity

**Theorem B (fiber affine law).** Fix an occurring output $o=(Z_r,Y_0)$ of
$O_r$, and let $\mathcal W_o$ be the set of legal walks with $O_r=o$. For every
$\xi=(A,B,C)\in\mathcal W_o$:
$$
\boxed{\;X=Z_r+(u-r)\,d(A),\qquad
D=\eta\,d(A)+\beta_o,\qquad
\eta:=\frac{r-u}{c},\qquad
\beta_o:=\frac{Y_0-Z_r}{c}.\;}
\tag{B1}
$$
Consequently:
1. the three maps $\xi\mapsto d(A)$, $\xi\mapsto d(B)$, $\xi\mapsto d(C)$ are
   each injective on $\mathcal W_o$;
2. the $C$-direction set of the fiber is the affine image
   $\{\eta d(A)+\beta_o:\xi\in\mathcal W_o\}$ of the $A$-direction set;
3. for every pair of walks in the fiber, (A1)-(A4) hold with
   $\Delta d_A=d(A)-d(A')$ and $D-D'=\eta\Delta d_A$.

*Proof.* $P_r(A)=Z_r$ gives $a(A)=Z_r-r\,d(A)$, so
$X=P_u(A)=Z_r+(u-r)d(A)$; then
$D=(Y_0-X)/c=(Y_0-Z_r-(u-r)d(A))/c=\eta d(A)+(Y_0-Z_r)/c$. This is (B1);
the pair equations follow by differencing. Injectivity of $\xi\mapsto d(A)$:
if $d(A)=d(A')$ then $A=A'$ from $P_r(A)=Z_r$ and direction uniqueness, then
$X,D,C,B$ are determined as in Theorem A(4). Injectivity of $d(B)$: if
$d(B)=d(B')$ then $B=B'$, so $U,V$ agree; $P_r(A)=P_r(A')$ and
$P_s(A)=P_s(A')=U$ with $r\ne s$ recover $A=A'$; then $X$ agrees, $Y_0$
agrees, so $D=C$'s direction agrees and $C=C'$. Injectivity of $d(C)$: if
$d(C)=d(C')$ then $D=D'$, (B1) with $\eta\ne0$ forces $d(A)=d(A')$, then
as above the walks agree. $\square$

**Remark (middle-line support retained).** The fiber $\mathcal W_o$ is a set of
genuine legal walks including the middle line $B$; B1 is on the legal support,
not on an outer-only surrogate. In particular the injection
$\xi\mapsto d(B)$ is a statement about legal middle lines.

## 4. Integer normalization, denominator growth, and support-size bounds

Pass now to the standard 1D integer normalization: clear denominators and apply
an integer linear functional injective on the finite direction set, so
$G\subset\mathbb Z^2$ with $a_g,d_g\in\mathbb Z$ and directions $d_g$ pairwise
distinct. (Projection cardinalities can only decrease; distinct lines remain
distinct because the functional is injective on directions; the push-forward
maps every genuine walk to a genuine walk and every original output fiber
injectively into a pushed output fiber, so support bounds proved in 1D apply to
the original fibers as well. All collision equations (A1)-(A4) remain valid as
scalar identities.) For $t\in\mathbb Q$,
let $n_{t,x}=|\{g\in G:P_t(g)=x\}|$ and $\operatorname{ht}(p/q)=\max(|p|,q)$
for $q>0$, $\gcd(p,q)=1$.

**Theorem C (denominator congruence on a posterior fiber).**
Let $r=p_r/q_r$ and $\eta=(r-u)/c=p_\eta/q_\eta$ be in lowest terms with
$q_r,q_\eta>0$, and assume $p_\eta\ne0$ (i.e. $r\ne u$). If $\xi,\xi'$ are
distinct legal walks with the same output $O_r$, then
$$
\boxed{\;q_r\mid\Delta d_A,\qquad q_\eta\mid\Delta d_A,\qquad
|p_\eta|\mid\Delta d_C,\qquad
Q:=\operatorname{lcm}(q_r,q_\eta)\mid\Delta d_A.\;}
\tag{C1}
$$
Consequently, in any posterior fiber $\mathcal W_o$, all $A$-directions are
congruent modulo $Q$ and all $C$-directions are congruent modulo $|p_\eta|$.
If moreover $|d_g|\le B$ for all $g\in G$, then
$$
\boxed{\;|\mathcal W_o|\le
\min\Bigl(\bigl\lfloor\tfrac{2B}{Q}\bigr\rfloor+1,\;
\bigl\lfloor\tfrac{2B}{|p_\eta|}\bigr\rfloor+1\Bigr).\;}
\tag{C2}
$$

*Proof.* (A1) with integer $\Delta a_A,\Delta d_A$ gives
$q_r\Delta a_A=-p_r\Delta d_A$; since $\gcd(p_r,q_r)=1$, $q_r\mid\Delta d_A$.
From (A2), $\Delta d_C=\eta\Delta d_A=(p_\eta/q_\eta)\Delta d_A$ with
$\Delta d_C\in\mathbb Z$; hence $q_\eta\mid p_\eta\Delta d_A$, and
$\gcd(p_\eta,q_\eta)=1$ gives $q_\eta\mid\Delta d_A$; also
$q_\eta\Delta d_C=p_\eta\Delta d_A$ gives $|p_\eta|\mid \Delta d_C$ because
$\gcd(p_\eta,q_\eta)=1$. The congruence statements follow; distinct walks have
distinct $A$-directions and distinct $C$-directions by Theorem B, and all
integers in $[-B,B]$ in one residue class modulo $M$ number at most
$\lfloor 2B/M\rfloor+1$. $\square$

Note: the initial control version wrongly asserted $q_\eta\mid\Delta d_C$; the
genuine collision at $r=5/2,c=3/4$ has $q_\eta=3$ and
$\Delta d_C=16\not\equiv0\pmod3$, while $p_\eta=8\mid16$. The erroneous run is
preserved in `CHECKS.md`. The correct statement is (C1).

**Interpretation for G2.** For a posterior fiber at a rational slope $r$ with
denominator $q_r$ and rational multiplier $\eta$ of denominator $q_\eta$, the
legal walk set injects into a single residue class of directions modulo
$\operatorname{lcm}(q_r,q_\eta)$. This is the exact "denominator growth / height
loss" statement: inside a direction box of width $B$, a fiber has at most
$\lfloor 2B/Q\rfloor+1$ walks. It is an upper bound on support size (hence a
lower bound on collision probability/max atom), not a Shannon-entropy cap by
itself; no entropy-to-collision converse is used.

## 5. Exact collision-budget identity and the height bound

**Theorem D (collision-budget identity).** Let
$G=\{(a_g,d_g):g\in G\}\subset\mathbb Z^2$ with directions $d_g$ pairwise
distinct, $N=|G|$. Then
$$
\boxed{\;\sum_{t\in\mathbb Q}\sum_{x\in\mathbb Q}
n_{t,x}\bigl(n_{t,x}-1\bigr)=N(N-1),\;}
\tag{D1}
$$
where the sum has finitely many nonzero terms (only slopes
$t=-(a_g-a_{g'})/(d_g-d_{g'})$ arise).

*Proof.* The left side counts ordered pairs $(g,g')\in G^2$, $g\ne g'$, with
$P_t(g)=P_t(g')$, for each $t$. Given $g\ne g'$, direction uniqueness gives
$d_g\ne d_{g'}$, so $a_g+t d_g=a_{g'}+t d_{g'}$ has the unique rational
solution $t=-(a_g-a_{g'})/(d_g-d_{g'})$. Hence every ordered pair is counted
exactly once. $\square$

**Corollary D2 (logarithmic deficit budget; strengthens the slope-count
bound).** For any finite direction-unique rational graph $G$ (in any dimension,
after the 1D normalization push-forward) put
$D_t:=\log\frac{N}{|P_t(G)|}$ (natural logs, $D_t=0$ when $P_t$ is injective).
Then
$$
\boxed{\;\sum_{t\in\mathbb Q}D_t\le N-1
\qquad\text{and even}\qquad
\sum_{t\in\mathbb Q}\Bigl(\frac{N}{|P_t(G)|}-1\Bigr)\le N-1.\;}
\tag{D4}
$$
(The sums are finite.) In particular $B(G):=\sum_t D_t$ in sergeant-B's
notation satisfies $B(G)\le N-1$, not merely "only $\binom N2$ slopes have
$D_t>0$".

*Proof.* From the proof of (D1), for each $t$,
$\sum_x n_{t,x}(n_{t,x}-1)\ge N^2/|P_t|-N=N\bigl(N/|P_t|-1\bigr)$.
Summing over $t$ and using (D1) gives
$\sum_t(N/|P_t|-1)\le (N(N-1))/N=N-1$. Since $\log u\le u-1$ for $u\ge1$,
$\sum_t\log(N/|P_t|)\le N-1$. For a higher-dimensional rational graph, the
1D push-forward has $|P_t^{1D}|\le|P_t|$, hence $D_t\le D_t^{1D}$ for every
$t$; summing gives (D4) as well. $\square$

Combining (D4) with outer caps ($|P_t|\le M^{1+o(1)}$, $N=M^{h+o(1)}$) gives
for the roster $R$: every $t\in R$ has $N/|P_t|\ge M^{h-1+o(1)}$, so
$\#R\cdot M^{h-1+o(1)}\le N-1=M^{h+o(1)}$, i.e. $\#R\le M^{1+o(1)}$; with
$\#R=\Theta(T^2)$ this recovers Corollary D3.

**Corollary D3 (height bound for outer-extremal sequences).**
Let $G_i\subset\mathbb Z^2$ be 1D integer direction-unique graphs with
$N_i=|G_i|=M_i^{\,h+o(1)}$ for a fixed $h>1$, let $T_i\to\infty$, let
$F_i\subset\mathbb Q$ with $|F_i|\le J$ (fixed $J$), and suppose
$$
|P_t(G_i)|\le M_i^{\,1+o(1)}
\qquad\text{uniformly for } t\in\mathbb Q\setminus F_i,\quad
\operatorname{ht}(t)\le T_i .
\tag{D2}
$$
Then
$$
\boxed{\;T_i\le M_i^{\,1/2+o(1)}\quad\text{(indeed }T_i^2\le C\,M_i^{1+o(1)}
\text{ for an absolute }C\text{).}\;}
\tag{D3}
$$
The same conclusion holds for an outer-extremal sequence of rational graphs in
any dimension $V$ (Davis's setting), by reducing each graph to $1$-dimensional
integer form: choose a linear functional injective on the direction set and
clear denominators; direction uniqueness is preserved and every projection
cardinality can only decrease, so (D2) still holds.

*Proof.* For $t\in\mathbb Q$ with $|P_t(G)|\le M^{1+o(1)}$, Cauchy-Schwarz
gives
$$
\sum_x n_{t,x}(n_{t,x}-1)
=\sum_x n_{t,x}^2-N
\ge \frac{N^2}{|P_t(G)|}-N
\ge \frac{N^2}{M^{1+o(1)}}-N.
$$
Since $N=M^{h+o(1)}$ with $h>1$, $N=o(N^2/M^{1-o(1)})$, so for all large $i$
this is $\ge \frac12 N^2/M^{1+o(1)}$. Let
$R_i=\{t\in\mathbb Q\setminus F_i:\operatorname{ht}(t)\le T_i\}$. Summing
over $t\in R_i$ and using (D1):
$$
\#R_i\cdot \frac12\,\frac{N_i^2}{M_i^{1+o(1)}}
\le \sum_{t\in R_i}\sum_x n_{t,x}(n_{t,x}-1)
\le N_i(N_i-1)<N_i^2,
$$
hence $\#R_i\le 2M_i^{1+o(1)}$. The number of reduced rationals of height at
most $T$ is
$$
\#\{t:\operatorname{ht}(t)\le T\}\ge
\#\{(p,q)\in[1,T]^2:\gcd(p,q)=1\}
=\frac{6}{\pi^2}T^2+O(T\log T)\ge cT^2
$$
for $T$ large and an absolute $c>0$ (e.g. $c=1/2$). Therefore
$cT_i^2-J\le \#R_i\le 2M_i^{1+o(1)}$, so (D3). $\square$

**Reading.** (D3) is a necessary condition on any outer-extremal sequence: the
tested rational height $T$ cannot exceed the square root of the scale $M$.
Combined with Corollary 1.2 of `rational_lift_obstruction.md` (m2 locus has no
$h>1$ outer-extremal sequence on an unbounded height roster), it constrains
the adversarial parameter window without proving the entropy cap.

## 6. Executed exact controls

`work/collision_rigidity_checks.py` (output `work/collision_rigidity_checks.out`,
exit 0, empty stderr) tests the exact assertions on genuine finite rational
graphs and genuine legal walks (middle line retained):

* **(A) rational denominators** on a 14-line integer graph,
  $s=0,v=1,u=1/2,r=5/2,c=3/4$: $\eta=8/3$, $q_r=2$, $q_\eta=3$,
  $p_\eta=8$, $Q=\operatorname{lcm}(2,3)=6$; 110 walks, 106 outputs,
  4 nontrivial fibers, 4 colliding pairs. Every pair satisfies (A1)-(A4),
  the divisibility (C1) ($6\mid\Delta d_A$, $8\mid\Delta d_C$), the affine
  law (B1), distinctness of $d_A,d_B,d_C$ within each fiber, fiber congruence
  modulo $Q$ (A-directions) and modulo $|p_\eta|$ (C-directions).
* **(B) integer parameters** $s=0,v=1,u=1,r=2,c=1$ on the same graph:
  2 nontrivial fibers, all identities pass.
* **(C) second rational family** on a 5-line graph,
  $s=0,v=2,u=1/3,r=7/3,c=4/5$: $\eta=5/2$, $q_r=3$, $q_\eta=2$,
  $p_\eta=5$, $Q=6$; 18 walks, 1 nontrivial fiber with a colliding pair;
  all identities pass.
* **(D) collision-budget identity (D1)** checked exactly on the 14-line,
  5-line and a 30-line deterministic graph: e.g. for $N=30$, 150 distinct
  collision slopes and $\sum n(n-1)=870=N(N-1)$; for $N=14$, 91 pairs over 44
  slopes with $\sum n(n-1)=182=N(N-1)$.

Floating entropy diagnostics are not used in this file. No unweighted
collision bound is promoted to an entropy inequality.

## 7. Full-premise audit of this artifact

| Obligation | Status |
|---|---|
| Original direction-unique rational graph | Theorems A-D are for every finite direction-unique graph over $\mathbb Q$; controls are integer direction-unique graphs. |
| Genuine sampled chain | Walk law used exactly with $B$ uniform and $A,C$ independent uniform in the $s$- and $v$-fibers; legal middle line retained in all recoveries/injections. |
| Outer projection caps | Only in Corollary D3, as a stated hypothesis (uniform $M^{1+o(1)}$ cap over the height roster). |
| Moving rational heights | Theorem C and D1 are uniform in rational $r,u,c$ and in $T$; D1 quantifies the height $T$ vs scale $M$. |
| Fresh global $q$-maximality | Not used; no $q$ premise or $q$ assignment is made. |
| Conditional independence | Not used (no independence beyond the definition of the chain law). |
| Every recovery | Theorems A-B use only the exact definitions and direction uniqueness; $D\ne D'$ only with $r\ne u$; $(W,Y)\to Z$ and $(S,Y)\to T$ are the standard affine identities $Y=\alpha Z+\beta W$ and are not needed here. |
| Legal middle support | Retained: $\mathcal W_o$ consists of legal walks including $B$; $\xi\mapsto d(B)$ is injective on $\mathcal W_o$. |
| $r\ne u$ for $D\ne D'$ | Explicitly required in Theorem A(4), C, and the controls ($r=5/2\ne u=1/2$; $r=7/3\ne u=1/3$; $r=2\ne u=1$). |
| Collision polarity | No collision-exponent claim; Theorem C is a support-size upper bound, not a Shannon cap. |
| False Round-10 f10 identities | Not used. |
| Unweighted collision shortcuts | (D1)-(D4) are a line-pair counting bound; they are not used to deduce any entropy inequality, and no such deduction is claimed. |
| Full-premise realization | Not supplied; this is a geometric rigidity lemma package, not an adversary. |

## 8. First missing implication on this lane

For the Round-11 target, the first missing implication after these lemmas is:

> Use the outer caps, moving-height uniformity and fresh global $q$-maximality
> to upgrade the support-only fibre rigidity (C1)-(C2) to a genuine entropy
> inequality paying a positive uniform portion of the combined slack
> $(1-x_r)+(1/(h-1)-z_r)+K_r\ge \delta(h)-o(1)$,
> or exhibit a genuine legal rational extremal sequence with $h\in[3/2,\alpha)$
> and Sat($h$) that saturates the congruence structure.

The congruence bound (C2) goes in the direction of *small support* (large
collision probability), which is consistent with the low-entropy reservoirs of
Round-10 m1 rather than contradictory; hence it cannot by itself give the
needed upper bound on $H(Z_r,W_r)$. The height bound (D3) restricts the
adversarial window but does not close it. No claim of closure is made.
