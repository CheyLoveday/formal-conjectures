# m8 (Flash 8) — common-witness / direction / all-slope checks

Round-11 attempt `um-f70fa042aee60627e699037b7de4afe45374bad28528d0437dde78a48cb59941`,
member `m8`, direction `d1`.

## 0. Scope, source population, quantifiers

No uniform joint-cap proof and no full-premise adverse sequence are claimed.
What is proved below is exact and executed:

1. the exact weighted-incidence representation of the G1 transversal mass
   $T_r=\sum_o\Pr(O_r=o)\max_\xi\pi_o(\xi)$ through legal middle completion
   $(U,V)$, including its same-$J$ version;
2. the all-slope common-witness separation theorem for $O_r$-collisions and
   the common-line exclusion for $A,B,C$;
3. exact countercontrols showing why the strongest sufficient quantities are
   not equivalent to the entropy target and why outer-only shifts fail;
4. an all-prime all-slope check of the nonlinear finite-field family
   ($P_2$ exponent $4/3$, every $t\notin\{0,1,2\}$ exponent $5/3$);
5. a corrected exact guard ledger and a precise statement of the first
   missing geometric implication.

**Finite source population.** $G$ is any finite graph of lines $g=(a,d)$ in a
torsion-free rational vector space with pairwise distinct directions $d$
(direction uniqueness). Parameters $s\ne v$ and $r\notin\{s,u\}$ are rational,
$c\ne0$ is rational. The genuine sampled chain is: $B$ uniform on $G$; given
$B$, $A$ and $C$ are independent and uniform in the $P_s(B)$- and
$P_v(B)$-fibers, where $P_\ell(g)=a+\ell d$. Write

$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),\quad X=P_u(A),$$
$$Y=X+cD,\quad Z_r=P_r(A),\quad W_r=U+\lambda_rD,\quad
\lambda_r=c\frac{r-s}{r-u},\quad O_r=(Z_r,Y).$$

A walk $\xi=(A,B,C)$ with projection $U,V$ has genuine mass
$w_\xi=1/(|G|\deg_s(B_\xi)\deg_v(B_\xi))$, where $\deg_s(b)=|P_s^{-1}(P_s(b))|$
and $\deg_v(b)=|P_v^{-1}(P_v(b))|$. Since $r\notin\{s,u\}$, $(Z_r,W_r)$ and
$(Z_r,Y)$ are exact affine recodings:
$Y=\alpha_r Z_r+\beta_r W_r$ with $\alpha_r=(u-s)/(r-s)\ne0$,
$\beta_r=(r-u)/(r-s)\ne0$. All finite statements below are exact; asymptotic
$o(1)$ statements are only along the committed extremal sequences of
Sat($h$), normalized by $\log M$.

---

## 1. Exact weighted incidence and legal middle completion through $(U,V)$

### Lemma 1.1 (unique legal completion through $(U,V)$)

Fix an occurring output $o=(z,y)$ of $O_r$ and a candidate $u\in P_s(G)$.
Define the unique ambient line
$A_{u,z}$ with $P_s(A_{u,z})=u,\ P_r(A_{u,z})=z$, put
$w=(y-\alpha_r z)/\beta_r$ (the prescribed $W_r$ value) and
$d_u=(w-u)/\lambda_r$. Then there is at most one legal walk $\xi$ with
$O_r(\xi)=o$ and $U(\xi)=u$. It exists iff

- $A_{u,z}\in G$;
- $d_u\in d(G)$, in which case let $C_u$ be the unique line of direction
  $d_u$ and put $V_u=P_v(C_u)$;
- the unique ambient line $B_u$ with $P_s(B_u)=u,\ P_v(B_u)=V_u$ belongs to
  $G$.

In that case $\xi=(A_{u,z},B_u,C_u)$ and the map $u\mapsto\xi$ is a bijection
between admissible $u$'s and the legal walks with $O_r=o$. In particular all
legal walks in one $O_r$-fiber have distinct $U$, hence distinct $A$.

*Proof.* $O_r=(Z_r,Y)$ determines $(Z_r,W_r)$ and conversely. Given $u$ and
$O_r$, $A$ is forced by $(P_s,P_r)=(u,z)$; then $D=(W_r-u)/\lambda_r$ is
forced; direction uniqueness forces $C$; then $V=P_v(C)$ is forced and
$(U,V)$ forces $B$. Existence reverses the construction. $\square$

### Lemma 1.2 (weighted incidence representation of the genuine posterior)

For an occurring output $o=(z,y)$ and admissible $u$ as in Lemma 1.1, set
$$q_o(u)=\mathbf 1_{\{A_{u,z},B_u\in G\}}\,
\mathbf 1_{\{d_u\in d(G)\}}\,
\frac{1}{\deg_s(u)\,\deg_v(V_u)}.$$
Then, exactly,
$$\Pr(O_r=o)=\frac1{|G|}\sum_u q_o(u),\qquad
\Pr(U=u\mid O_r=o)=\frac{q_o(u)}{\sum_{u'}q_o(u')}.$$
In particular every legal walk mass $1/(|G|\deg_s(u)\deg_v(V_u))$ is charged,
so legal middle-line support is retained.

*Proof.* This is the explicit form of the bijection of Lemma 1.1: the walk
$\xi(u)=(A_{u,z},B_u,C_u)$ has genuine probability
$w_\xi=(1/|G|)\deg_s(u)^{-1}\deg_v(V_u)^{-1}$, and $O_r=o$ sums over its
preimages. $\square$

Independent exact verification: `uv_incidence_check.py` tests the identity
against direct enumeration of all $46{,}656$ genuine walks of the 216-line
graph at $r\in\{1,-2,3,1/2\}$ (outputs $33{,}696$, $41{,}472$, $46{,}656$,
$46{,}656$; legal-$u$ entries $46{,}656$ each) and of the 7-line round-07
family at $r\in\{3,-2,1/2\}$; the maximum absolute mass error is $0.0$.

### Theorem 1.3 (exact transversal identity and same-$J$ identity)

On any finite direction-unique graph and genuine chain, define
$T_r:=\sum_o\Pr(O_r=o)\max_{\xi:O_r(\xi)=o}\pi_o(\xi)$. Then
$$\boxed{\quad
T_r=\sum_o\max_{\xi:O_r(\xi)=o}w_\xi
=\frac1{|G|}\sum_o
\frac{1}{\min_{\xi:O_r(\xi)=o}\big(\deg_s(B_\xi)\deg_v(B_\xi)\big)}.
\quad}$$
Let $J_\xi=(\lfloor\log_2\deg_s(B_\xi)\rfloor,
\lfloor\log_2\deg_v(B_\xi)\rfloor)$ and let
$T_r^{(J)}:=\sum_{o,j}\Pr(O_r=o,J_\xi=j)
\max_{\xi\in(o,j)}\pi_{o,j}(\xi)$, where $\pi_{o,j}$ is the $(O_r,J)$-posterior.
Then
$$\boxed{\quad
T_r^{(J)}=\sum_{o,j}\max_{\xi\in(o,j)}w_\xi
\quad\text{and}\quad T_r\le T_r^{(J)}\le 1.
\quad}$$
Inside a fixed $J$-bin all degree products differ by less than $4$, so the
posterior weights differ by less than $4$ (already used by the Round-06
dyadic sandwich). With $\mathcal C_o=\sum_\xi\pi_o(\xi)^2$,
$$\boxed{\quad
T_r^2\le \mathbb E[\mathcal C_{O_r}]\le T_r,
\qquad
H(U\mid O_r)\ge -\log_2\mathbb E[\mathcal C_{O_r}]\ge-\log_2 T_r,
\quad}$$
and the same-$J$ pair satisfies
$T_r^{(J)}\ge 2^{-H(U\mid O_r,J)}$ and
$H(U\mid O_r)\ge H(U\mid O_r,J)\ge-\log_2 T_r^{(J)}$.

*Proof.* For each $o$, $\Pr(O_r=o)=\sum_{\xi\in o}w_\xi$ and
$\max_\xi\pi_o(\xi)=\max_{\xi\in o}w_\xi/\sum_{\xi\in o}w_\xi$; multiply and
sum. The $J$ form is the same computation on each $(o,j)$ cell; splitting a
fiber can only increase the sum of maxima, so $T_r\le T_r^{(J)}$. For the
collision chain, $T_r\le1$ is immediate; for each posterior,
$\max\pi\le\sqrt{\mathcal C_o}$ (Cauchy–Schwarz over $p_o$ gives
$T_r\le\sqrt{\mathbb E\mathcal C}$) and $\mathcal C_o\le\max\pi$ (gives
$\mathbb E\mathcal C\le T_r$). Jensen gives
$H(U\mid O)=H(\Xi\mid O)\ge-\log_2\mathbb E\mathcal C$; the $J$ inequality is
Jensen on the cells $(o,j)$. $\square$

**Consequence.** The exact target
$H(Z_r,W_r)/\log M\le h+(2h-2)/h+o(1)$ is equivalent, via
$H(Z_r,W_r)=H(A,B,C)-H(U\mid O_r)=3h-2-w_r+o(\log M)$, to
$w_r=H(U\mid O_r)\ge R(h)\log M+o(\log M)$ with $R(h)=2(h-1)^2/h$, and also to
$\mathbb E\log L_{O_r,J}\ge R(h)\log M+o(\log M)$ (Round-06/Round-08
sandwich). A bound $T_r\le M^{-R+o(1)}$ or $T_r^{(J)}\le M^{-R+o(1)}$ or
$\mathbb E[\mathcal C_{O_r}]\le M^{-R+o(1)}$ is **sufficient**; $T_r$ is the
strongest of the three and $T_r^{(J)}\ge T_r$.

**Same-$J$ strict example (exact).** On the 7-line round-07 family at $r=3$:
$T_r=23/28=0.821428\ldots$, $T_r^{(J)}=6/7=0.857142\ldots$,
$\mathbb E[\mathcal C]=17/21=0.809523\ldots$,
$2^{-H(U\mid O_r)}=0.73332\ldots$,
$2^{-H(U\mid O_r,J)}=0.82033\ldots$.
(One output fiber, $O_3=((30,0),(30,0))$, contains weights $1/28,1/7,1/7$ in
different $J$ bins, hence posterior $(1/9,4/9,4/9)$.)

---

## 2. All-slope common-witness separation

### Theorem 2.1 (unique collision slope for two walks)

Let $\xi\ne\xi'$ be distinct genuine legal walks at available $s\ne v$, with
first lines $A=(a,d)$, $A'=(a',d')$, and with
$Y(\xi)=P_u(A)+cD$, $Y(\xi')=P_u(A')+cD'$. For $r\in\mathbb Q\setminus\{s,u\}$,
$$O_r(\xi)=O_r(\xi')\iff
\begin{cases}
Y(\xi)=Y(\xi'),\quad A\ne A',\\
P_r(A)=P_r(A')\quad\text{(the unique collision slope)},\\
\Delta D=(r-u)\Delta d(A)/c,\quad \Delta W_r=0,
\end{cases}$$
where $\Delta$ denotes the difference between $\xi$ and $\xi'$. In particular:

- if $A=A'$ (direction uniqueness then gives $d=d'$), no $r$ works;
- if $Y(\xi)\ne Y(\xi')$, no $r$ works;
- if $Y(\xi)=Y(\xi')$ and $A\ne A'$, there is at most one $r$, determined by
  the ambient-line equations $P_r(A)=P_r(A')$; in the one-dimensional
  rational case it is $r=-(a-a')/(d-d')$ (and its height is bounded by
  $\max(|a-a'|,|d-d'|)$ in lowest terms);
- at that $r$, the G2 equations $\Delta P_r(A)=0$ and
  $\Delta D=(r-u)\Delta d(A)/c$ hold automatically from $\Delta Y=0$, and
  $\Delta W_r=0$.

*Proof.* $O_r$ equality includes $Y$ equality. Given $Y$ equality and
$P_r(A)=P_r(A')$, we have $\Delta X=\Delta P_u(A)=
\Delta P_r(A)+(u-r)\Delta d(A)=(u-r)\Delta d(A)$. Hence
$0=\Delta Y=\Delta X+c\Delta D$ gives
$c\Delta D=(r-u)\Delta d(A)$. Also
$\Delta U=-c\Delta D/\beta_r=-\lambda_r\Delta d(A)$, so
$\Delta W_r=\Delta U+\lambda_r\Delta D=0$. Conversely, $P_r(A)=P_r(A')$ and
$Y$ equality are exactly $O_r$ equality; if $A\ne A'$, their difference gives
at most one $r$: if $P_r(A)=P_r(A')$ held for two distinct values $r\ne r'$,
subtracting gives $(r-r')(d(A)-d(A'))=0$, hence $d(A)=d(A')$, and direction
uniqueness gives $A=A'$, excluded. $\square$

### Theorem 2.2 (common-line exclusion)

Let $\xi\ne\xi'$ be distinct legal walks. If they share any one of the three
lines $A,B,C$, then $O_r(\xi)\ne O_r(\xi')$ for every $r\ne s,u$. Equivalently,
inside every $O_r$-fiber the lines $A$, the middle lines $B$, and the lines $C$
are each pairwise distinct.

*Proof.*
- $A=A'$: then $U=U'=P_s(A)$ and $X=P_u(A)$ are equal, so $Y$ equality
  forces $D=D'$, hence $C=C'$ by direction uniqueness; $(U,V)$ then forces
  $B=B'$, contrary to $\xi\ne\xi'$. Thus no output collision.
- $B=B'$: then $U=U'$ and $V=V'$. If $A\ne A'$ they collide at the unique
  slope $r$ of $A,A'$; but $P_s(A)=P_s(A')$ implies (in scalar/direction
  coordinates) the collision slope is $s$ (or in general $P_r(A)=P_r(A')$
  together with $P_s$ equality gives $A=A'$ because two distinct projections
  recover the line). Hence $A=A'$, then $Y$ forces $D=D'$, then $C=C'$, so
  $\xi=\xi'$. If $A=A'$, the first item applies.
- $C=C'$: then $D=D'$. If $A\ne A'$, $Y$ equality gives $X=X'$; then
  $P_u(A)=P_u(A')$ together with a collision $P_r(A)=P_r(A')$ gives $A=A'$
  because two distinct projections recover the line, contradiction. Hence
  $A=A'$, then as above $\xi=\xi'$. $\square$

### Corollary 2.3 (all-slope collision budget)

For any finite roster $R\subset\mathbb Q\setminus\{s,u\}$ and any law $\nu$
supported on legal walks,
$$\sum_{r\in R}\Pr_{\nu\times\nu}
\big(O_r(\Xi)=O_r(\Xi'),\ \Xi\ne\Xi'\big)
\le \Pr_{\nu\times\nu}\big(Y(\Xi)=Y(\Xi'),\ A(\Xi)\ne A(\Xi')\big)\le1.$$
For the genuine chain and any two distinct slopes $r\ne t$, every
$(O_r,O_t)$-fiber has size one; equivalently $(O_r,O_t)$ recovers the whole
walk (also Round-09 m5 identity).

**Why this does not close the target.** The budget is an upper bound on
collision across slopes. The reverse-entropy target wants a lower bound on
posterior collision (large $\mathcal C$ or large $T_r$ forces small reverse
entropy), so disjoint collision events have the opposite polarity. This
matches the brief's warning that disjoint collision events at different slopes
alone are insufficient. Explicitly, on the 216-line graph the reverse entropy
at $r=1$ is $5/9$ bits while at $r=3$ it is $0$ bits, even though all six
slope pairs are pairwise orthogonal and all output fibers have distinct
$A,B,C$.

**Executed separation checks** (`transversal_checks.py`):

- 216-line graph, $u=2,c=2$, slopes $\{1,-2,3,1/2\}$: every pairwise joint
  output partition has maximum fiber size $1$ (all six pairs; $46{,}656$
  distinct joint outputs); per-slope fibers have pairwise distinct $A,B,C$;
  $18{,}144$ pairwise G2-equation checks passed.
- round-07 family, $u=2,c=1$, slopes $\{3,-2,1/2\}$: all three joint
  partitions have maximum fiber size $1$; G2 checks passed.


### Theorem 2.4 (all-slope line-collision budget and height bound)

The following is exact for a one-dimensional rational/integer graph (lines
$(a,d)$ with scalar $a,d$ and pairwise distinct $d$), and is an independent
audit of m3/d4 finding f7. For each rational $t$, let
$n_{t,x}=|\{g\in G:P_t(g)=x\}|$. Then
$$\sum_{t\in\mathbb Q}\sum_x n_{t,x}(n_{t,x}-1)=N(N-1),$$
because every unordered pair of distinct lines collides at the unique rational
slope $t=(a'-a)/(d-d')$ (and never at two distinct slopes). Consequently, if
a sequence has $|G|=M^{h+o(1)}$ with $h>1$ and $|P_t(G)|\le M^{1+o(1)}$
uniformly for every $t$ of height at most $T$ outside a bounded exceptional
set $F$, then
$$\boxed{\quad T\le M^{1/2+o(1)}.\quad}$$
Indeed, for each available $t$,
$\sum_x n_{t,x}(n_{t,x}-1)\ge N^2/|P_t(G)|-N\ge N^2/M^{1+o(1)}-N$; there are
$(2T+1)^2-O(1)$ rational $t$ of height at most $T$, and the total over all
$t\in\mathbb Q$ is $N(N-1)\le N^2$. Since $N=M^{h+o(1)}$ with $h>1$, this
gives $T^2 M^{-1+o(1)}\le1$, hence the claim.

This is an upper bound on collisions (opposite polarity to the cap) and does
not exclude the adverse range: it only restricts the moving-height roster to
$T\le M^{1/2+o(1)}$, which is consistent with the required smaller-height
range $\log T'=o(\log M)$. Executed exact checks in
`all_slope_collision_budget.py` verify
$\sum_t\sum_x n_{t,x}(n_{t,x}-1)=N(N-1)$ on the Green–Ruzsa square graphs
$Q=7,15,35,105$ ($N=6,14,34,104$; total ordered collisions
$30,182,1122,10712$) and on a generic integer graph.

---

## 3. Countercontrols: what the intermediate routes cannot replace

### 3.1 $T_r$ and $T_r^{(J)}$ are strictly stronger than reverse entropy

Exact genuine finite outputs where the sufficient $T_r$ bound fails while the
reverse entropy is positive (and, per output, $T_r>2^{-H(U\mid O)}$):

| graph / slope | $T_r$ | $\mathbb E[\mathcal C]$ | $2^{-H(U\mid O_r)}$ | $H(U\mid O_r)$ bits |
|---|---:|---:|---:|---:|
| 216-line, $r=1$ | $13/18=0.72222$ | $13/18$ | $0.68040$ | $5/9$ |
| 216-line, $r=-2$ | $8/9=0.88889$ | $8/9$ | $0.85724$ | $2/9$ |
| round-07, $r=3$ | $23/28=0.82143$ | $17/21=0.80952$ | $0.73332$ | $0.44748$ |

Thus an upper bound on $T_r$ is not necessary for the reverse-entropy target
(it is stronger), and a positive proof of the target cannot be replaced by a
formal restatement of $T_r\le M^{-R}$. If the G1 maximum-atom route is used,
its exact content is
$\sum_o\min_{\xi:O_r(\xi)=o}(\deg_s(B_\xi)\deg_v(B_\xi))^{-1}\le
|G|M^{-R+o(1)}$; this requires control of the **minimum** middle-degree
product in every output fiber, which is not supplied by any marginal entropy
or by the dyadic sandwich. The alternative sufficient quantity
$\mathbb E\log L_{O_r,J}$ (the Round-08 target) is strictly weaker than the
collision-moment bound, which is weaker than $T_r$.

### 3.2 Outer-only common shifts do not survive middle completion (verified)

Round-07 m3's exact 7-line family with $\alpha=10,\gamma=20,T=\{1,2\}$,
$s=0,v=1,u=2,r=3,c=1,\lambda=3$ is reconstructed and checked in
`round07_shift_check.py`:

- directions of all 7 lines are distinct;
- the original chain $(A_0,B_0,C_0)=((0,10),(0,0),(-20,20))$ is legal with
  $Z=30$, $Y=40$, $W=60$;
- for each $t\in\{1,2\}$, $A_t=(t,10-t/3)$ and $C_t=(0,20-t/3)$ lie in $G$,
  preserve $P_3(A)$, $Y$ and $W$ exactly, and the uniquely reconstructed
  middle line $B_t=(t,20-4t/3)$ lies outside $G$;
- hence $A_t\notin S_Y$ (the legal first-line support of $Y=40$), although
  $t\in K_A\cap K_C$. The set $S_Y$ here has two elements ($A_0$ and $C_0$,
  the latter from the legal degenerate walk $A=B=C=C_0$) and excludes
  $A_1,A_2$.

So any common-shift proof that only checks outer membership $A_t,C_t\in G$
and $Y,W$ invariance has a genuine failure; the legal middle condition
$K_B$ is nonredundant.

### 3.3 The guard $r\ne u$ for $D\ne D'$ is sharp

On the same round-07 family at $r=u=2$ there are exactly two output fibers of
$O_u=(X,Y)$ containing distinct legal walks with the **same** $C$ (hence same
$D$). One is
$O_u=((20,0),(20,0))$ with walks $(1,0,0)$ and $(4,4,0)$ in line indices.
At every $r\ne s,u$ checked (216 graph and round-07 family, several $r$), all
output fibers have pairwise distinct $C$. Thus asserting $D\ne D'$ on
off-diagonal output collisions requires $r\ne u$, as the brief states.

### 3.4 Guard ledger (exact/numerical, no false Round-10 identities)

- Exact unnormalized identity, checked on every slope of the 216 and
  round-07 runs:
  $$I(Z_r;U\mid W_r)=H(Z_r)+H(U)-H(A)-I(Z_r;W_r),$$
  using $Z_r\perp W_r\mid U$ and $(U,Z_r)\leftrightarrow A$. Under Sat($h$)
  ($H(U)=\log M+o(\log M)$, $H(A)=h\log M+o$, $H(Z_r)=x_r\log M$,
  $K_r=I(Z_r;W_r)/\log M$), this is exactly
  $I(Z_r;U\mid W_r)=x_r+1-h-K_r$, **not** $H(Z_r,W_r)-h$.
- Exact corrected f10 check: on the 216 graph at $r=1$,
  $I(Z;Y)=4.65576$ bits while $K=I(Z;W)=0$ bits, with exact difference
  $H(Y)-H(W)=13.44006-8.78429=4.65576$ bits; the correct identity
  $I(Z;Y)=K+H(Y)-H(W)$ holds. The early f10 assertion $K=I(Z;Y)$ is false
  and is not used.
- Collision polarity: on the round-07 output $O_3=((30,0),(30,0))$ the
  posterior is $(1/9,4/9,4/9)$, collision $\mathcal C=11/27$, maximum atom
  $4/9\ge\mathcal C$. With $M=|G|=7$, the conventional exponent
  $e=-\log_M\mathcal C$ satisfies $\mathcal C\ge M^{-e}$; the inequality
  $\mathcal C_o\ge M^{-e}$ is exponent **at most** $e$, never at least.
- Corrected shift sign verified in `round07_shift_check.py`:
  under $P_\ell(a,d)=a+\ell d$, $P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t$
  and $d(A_t)=d(A)-t/(r-s)$.
- Output-only posterior retention, $(W,Y)\mapsto Z$, $(S,Y)\mapsto T$ and $r\ne u$
  are respected; no output-only model is substituted for the genuine walk
  posterior.

---

## 4. All-slope check of the nonlinear finite-field family (independent)

For odd prime $p$, work in $\mathbb F_p^5$, $M=p^3$, $|G|=p^5=M^{5/3}$.
Lines are indexed by $(l,m,n,a,b)\in\mathbb F_p^5$:
$P_0=(0,0,l,m,n)$,
$d=(a,b,-l/2+am+bn,-m,-n)$, so
$$P_t=\big(ta,\ tb,\ l(1-t/2)+t(am+bn),\ m(1-t),\ n(1-t)\big).$$

**Theorem 4.1 (all slopes).** For every odd prime $p$ and every
$t\in\mathbb F_p$:

- $t=0$: $P_0=(0,0,l,m,n)$, image size $p^3$, constant fiber $p^2$;
- $t=1$: $P_1=(a,b,l/2+am+bn,0,0)$, image size $p^3$, constant fiber $p^2$;
- $t=2$: $P_2=(2a,2b,2(am+bn),-m,-n)$, image size $p^4$, constant fiber $p$;
- $t\notin\{0,1,2\}$: $P_t$ is injective on the $p^5$ lines, because
  $t\ne0$ recovers $(a,b)$ from the first two coordinates, $t\ne1$ recovers
  $(m,n)$ from the last two, and then $t\ne2$ (so $1-t/2\ne0$) recovers $l$
  from the third coordinate.

Consequently, normalized by $\log M=3\log p$:
$$\frac{H(P_t)}{\log M}=
\begin{cases}
1,&t=0,1,\\
4/3,&t=2,\\
5/3,&t\notin\{0,1,2\}.
\end{cases}$$
Thus this family is at the required outer exponent $1$ only at $t=0,1$; it
fails outer extremality at $t=2$ **and at every other slope** $t\notin\{0,1\}$.
Since the exceptional set $F$ has bounded size while the failing slopes grow
with $p$, no choice of bounded $F$ repairs the outer premise. This reproduces
and independently verifies shadow-m5's all-slope conclusion at line level and
m2's $P_2$ exponent.

**Executed checks** (`nonlinear_all_slope.py`):

- exhaustive over all lines for $p=3,5,7$: image sizes are
  $(27,27,81)$ for $p=3$, $(125,125,625,3125,3125)$ for $p=5$,
  $(343,343,2401,16807,\ldots)$ for $p=7$, matching Theorem 4.1 (all fibers
  constant with the predicted sizes); direction uniqueness holds;
- exact pair $(X,V)$ histogram for $p=3,5$: $p^6-p^4$ off-diagonal pairs
  with multiplicity $p^3$ (probability $p^{-6}$) and $p^3$ diagonal pairs
  $(e,f)=(a,b)$, $X=V$ with multiplicity $p^4$ (probability $p^{-5}$),
  giving $H(X,V)=(6-p^{-2})\log p$, i.e. $q=2-1/(3p^2)$;
- exhaustive genuine chain at $p=3$ ($p^9=19{,}683$ walks, $s=0,u=v=1,r=2$):
  $p^8=6{,}561$ outputs, exactly $p=3$ legal walks per output,
  $L_{Z,W,J}=3$, $H(Z,Y)=8\log p$, $q=53/27=2-1/27$; the shifts
  $(W,Y)\mapsto Z$ and $(S,Y)\mapsto T$ at $t=-1$ are verified.

**Boundary.** This is a finite-field family: it is not a rational
growing-height extremal sequence, lacks global moving-$q$ and moving-height
uniformity, and fails the outer projection cap. It is **not** a full-premise
counterexample. Its role is adversarial coverage and all-slope verification.

### Theorem 4.2 (independent audit: all-slope exclusion of the m2 locus over $\mathbb Q$)

Let $K$ be any field with $2$ invertible. The m2 nonlinear locus is
$P_0=(0,0,l,m,n)$, $d=(a,b,-l/2+am+bn,-m,-n)$. Then:

- the direction map is injective: $l=2(am+bn-d_3)$;
- for $t\notin\{0,1,2\}$, $P_t$ is injective on the entire parameter space
  $K^5$, with explicit inverse
  $a=y_1/t,\ b=y_2/t,\ m=y_4/(1-t),\ n=y_5/(1-t)$,
  $l=(y_3-t(am+bn))/(1-t/2)$.

Hence over $\mathbb Q$, for every subset $S$ of the locus and every rational
$t\notin\{0,1,2\}$, $|P_t(S)|=|S|$. Now suppose a sequence of subsets $S_i$
of the $\mathbb Q$-locus had $|S_i|=M_i^{h-o(1)}$ and satisfied the outer
caps $|P_t(S_i)|\le M_i^{1+o(1)}$ for all $t$ of height at most $T_i$ outside
a bounded exceptional set $F_i$, with $T_i\to\infty$. For all large $i$
there is an integer $t_i\in\{3,\ldots,T_i\}\setminus F_i$; then
$|S_i|=|P_{t_i}(S_i)|\le M_i^{1+o(1)}$, contradicting $h>1$. Therefore
**no rational growing-height outer-extremal sequence (hence no full-premise
Sat($h$) adverse sequence with $h>1$) can be supported inside the m2 locus.**
Over $\mathbb F_p$ the same argument uses any $t\in\mathbb F_p\setminus\{0,1,2\}$
and shows that only $p=3$ (where $\{0,1,2\}=\mathbb F_3$) escapes; for all
$p\ge5$ the extra slopes already violate the outer caps, matching Theorem 4.1.

This is an independent symbolic/exact audit of m3/d4 finding f6
(`m2_locus_rational_exclusion.py`): sympy inverse identities, exact rational
subset injectivity on 48 points at $t\in\{3,-1,1/2,5/3\}$, and exhaustive
finite-field injectivity for $p=5$ (slopes $3,4$) and $p=7$ (slopes $3,4,5,6$).
It excludes the m2-locus rational-lift regime only; it is not a cap proof
outside that locus and not a full-premise Green-37 counterexample.

---

## 5. Exact $h=5/3$ arithmetic and the first missing implication

At $h=5/3$:
$$a=2h-2=\frac43,\quad R(h)=\frac{2(h-1)^2}{h}=\frac8{15},\quad
z_0=\frac1{h-1}=\frac32,\quad
b_{\rm old}=1+z_0-h=\frac56,$$
$$\frac ah=\frac45,\quad
h+\frac ah=\frac{37}{15},\quad
\delta(h)=b_{\rm old}-\frac ah=\frac1{30}.$$
The hierarchy of sufficient statements is
$$T_r\le M^{-R+o(1)}
\ \Longrightarrow\
\mathbb E[\mathcal C_{O_r}]\le M^{-R+o(1)}
\ \Longrightarrow\
w_r\ge R+o(1)
\ \Longleftrightarrow\
H(Z_r,W_r)\le h+\frac ah+o(1),$$
and $T_r\le T_r^{(J)}$, with $T_r^{(J)}\le M^{-R+o(1)}$ also sufficient. The
exact target itself is
$\mathbb E\log L_{O_r,J}\ge R\log M+o(\log M)$.

**First missing implication (m8 formulation).** On the exact Sat($h$) source,
uniformly for available $r\notin F\cup\{s,u\}$ in the smaller-height roster,
prove either

1. the weighted legal-fibre lower bound
   $\mathbb E\log L_{O_r,J}\ge R(h)\log M+o(\log M)$ (equivalently
   $w_r\ge R(h)+o(1)$), or
2. the sufficient collision bound
   $\mathbb E[\mathcal C_{O_r}]\le M^{-R(h)+o(1)}$, or
3. the stronger weighted-transversal bound
   $\sum_o\min_{\xi:O_r(\xi)=o}(\deg_s(B_\xi)\deg_v(B_\xi))^{-1}
   \le |G|M^{-R(h)+o(1)}$,

or construct an exact full-premise adverse sequence. The exact identities
proved here exhaust the entropy and weighted-incidence reductions: the first
missing input is genuinely geometric — a lower bound on the minimal
middle-line degree product per output fiber (or, equivalently, on the
number of legal middle completions per output) that uses the growing-height
roster and fresh global $q$-maximality. All-slope disjointness, outer caps,
the nonlinear finite-field family, the abstract $\mathbb F_2$ law, and
entropy-only inequalities cannot supply it.

*Non-closure boundary.* None of this is a proof of Green 37. Even a uniform
local cap would still need Davis's lifting, Green–Ruzsa AP-cover transport,
and fixed-$k$ lower exponents tending to $1$ through the project's acceptance
gates (brief, "Canonical transport and non-closure boundary").

---

## 6. Files, executed checks, and limitations

All files are in `.ultramath/smy7zdvbv/m8/`. Executed with Python 3, exit
status 0, empty standard error:

- `transversal_checks.py` -> `transversal_checks.out/.json`:
  exact chain engine; 216-line graph (46,656 walks) at $r=1,-2,3,1/2$;
  round-07 family at $r=3$; T/EC/T_J identities, recovery and Markov
  partitions, same-$J$ ratio, common-line exclusion, pairwise G2 equations,
  all-slope separation.
- `uv_incidence_check.py` -> `.out`: exact (U,V) weighted incidence against
  direct enumeration; maximum mass error $0.0$.
- `nonlinear_all_slope.py` -> `.out/.json`: line-level all-slope checks for
  $p=3,5,7$; pair $(X,V)$ histogram $p=3,5$; exhaustive $p=3$ chain.
- `round07_shift_check.py` -> `.out`: exact rational reconstruction of the
  round-07 common-shift family.
- `guards_check.py` -> `.out`: $r=u$ sharpness, collision polarity, false f10
  identity countercheck.
- `all_slope_collision_budget.py` -> `.out/.json`: exact line-collision budget
  and the $T\le M^{1/2+o(1)}$ height consequence on square graphs
  $Q=7,15,35,105$ and a generic integer graph.
- `m2_locus_rational_exclusion.py` -> `.out`: symbolic/exact audit of the
  all-slope exclusion of rational lifts inside the m2 nonlinear locus.

**Cross-lane consistency (not used as dependency leaves).** Lemma 1.2 agrees
with the independent formula m9/d14 f9 ($q_o(u)=1_{A(u,z)\in G}/(n_s(u)n_v(v))$);
the reversal $T_r^{(J)}\ge T_r$ was independently found by m2/d6 f3, which
also notes $(1/4)\mathbb E[1/L_{O,J}]\le T_r^{(J)}\le4\mathbb E[1/L_{O,J}]$;
m3/d4 f6 independently proves $P_t$ injectivity for $t\notin\{0,1,2\}$ over
any field of characteristic $\ne2$ and excludes rational-box lifts inside the
m2 locus; m6/d5 f4 states the exact SD implication and f5 the slope-count
lower bound $\beta\ge m/(m-1)$. None of these is a Green-37 closure or a
full-premise counterexample.

**Not run / not claimed:** no Lean formalization, no asymptotic graph
computation, no full-premise probability simulation, no proof of the target,
no full-premise counterexample. Source inputs used: Round-11 brief and
statement; Round-10 README, m1/m2/m3/m4/m5/m6/m10 residuals and mandatory
corrections; Round-08 m4 216-line graph construction; Round-07 m3 common-shift
family; nonlinear family from Round-10 m2 with shadow-m5 all-slope statement
independently proved here. Dependency leaves: direction uniqueness, genuine
sampled chain, $(U,V)$ recovery, $r\ne s,u$, and exact rational arithmetic.
The lead and independent referee alone judge promotion.
