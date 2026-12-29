# Round-11 transport-layer audit: SD route, Green-Ruzsa receiving chain, and Davis lifting boundary

Member m6 (Flash 6), swarm `smy7zdvbv`, direction d5
("restriction/transport falsification").  Attempt
`um-f70fa042aee60627e699037b7de4afe45374bad28528d0437dde78a48cb59941`.

## 0. Outcome and scope

This note does **not** prove the Round-11 uniform cap
$H(Z_r,W_r)/\log M\le h+(2h-2)/h+o(1)$, does **not** construct a full-premise
adverse sequence, and does **not** prove Green 37.  It gives exact
transport-layer statements and countermodels:

1. **Theorem A (SD exclusion).**  If $SD(R,\beta)$ holds for some finite
   $R\subset\mathbb Q$ with $|R|\ge2$ and some $\beta<3/2$, then no extremal
   sequence of `strict.md` (3) exists at any exponent $h>\beta$.  In
   particular, no full-premise adverse sequence exists for any
   $h\in[3/2,\alpha)$, so the Round-11 target cap is then **vacuously true**
   on that whole range.  This is a conditional implication from a major open
   finite-slope theorem, not a proof of Green 37.
2. **Theorem B (single finite $R$ at $\beta=1$ is impossible).**  For every
   finite $R\subset\mathbb Q$, $SD(R,1)$ fails.  The "$SD(1)$ route" of
   Green 37 must therefore mean $\inf_R\beta(R)=1$ (a sequence
   $\beta_j\downarrow1$ with $|R_j|,K_j$ allowed to grow), not one fixed
   finite slope set at exponent $1$.
3. **Theorem C (exact transport / Green 37 equivalence).**  Green 37 (the
   canonical Lean target) is equivalent to: for every $\varepsilon>0$ there
   are finite $R_\varepsilon\subset\mathbb Q$ and $C_\varepsilon<\infty$
   with $SD(R_\varepsilon,1+\varepsilon)$.  If $SD(R,\beta)$ holds with
   $\beta>1$, Green-Ruzsa's source chain yields only the fixed lower exponent
   $1/\beta<1$ on AP covers (more precisely
   $m(N,k)\ge N^{1/(\beta+\tau)}$ for every $\tau>0$ and all
   $k\ge K(R)$).  Hence a fixed $\beta<3/2$ certificate excludes the adverse
   range but cannot give $c_k\to0$ or Green 37.
4. **Theorem D (proved in `SMALL_SLOPE_COUNTERMODELS.md`).**  For finite
   $R\subset\mathbb Q$ with $m=|R|\ge2$, $SD(R,\beta)$ implies
   $\beta\ge m/(m-1)$.  Hence any $\beta<3/2$ certificate needs at least four
   rational slopes, and any sequence $\beta_j\downarrow1$ needs
   $|R_j|\ge1+1/(\beta_j-1)\to\infty$.
5. **Davis boundary.**  At $h=5/3$ the old conditional bound is
   $b_{\rm old}=5/6$, the target is $b=a/h=4/5$; a partial saving
   $0\le s<1/30$ leaves conditional exponent $g(s)=a/(b_{\rm old}-s)<h$.
   Thus Davis's inner-extremality premise $a=bh$ is restored only by the full
   $1/30$; a subextremal transport (e.g. $DR(g)$) remains a separate
   obligation.

All entropies below are natural-log (or any fixed base); normalized entropies
are always divided by $\log M$.  The corrected Round-10 identities, collision
polarity ($\mathcal C\ge M^{-e}$ means conventional exponent at most $e$),
legal middle support, $r\ne u$ for $D\ne D'$, and the shift convention
$P_\ell=a+\ell d$, $d(A_t)=d(A)-t/(r-s)$ are preserved; none of the false
Round-10 f10 identities is used.

## 1. Exact objects and the nonvacuous range

### 1.1 Graph, projections, SD

Let $G$ be a finite nonempty family of lines $g=(a,d)$ in a rational vector
space with pairwise distinct directions $d$.  Put $P_t(g)=P_t(a,d)=a+td$.
Davis `strict.md` §1 records that after clearing denominators and applying an
integer linear functional injective on the finite direction set, one may take
$a,d\in\mathbb Z$ without increasing any projected cardinality.  The height
of $t=p/q\in\mathbb Q$ in lowest terms is $\operatorname{ht}(t)=\max(|p|,q)$.

For finite $R\subset\mathbb Q$ and $\beta\in\mathbb R$ define
$$M_R(G):=\max_{t\in R}|P_t(G)|,\qquad P_t(G):=\{a+td:(a,d)\in G\},$$
and let $SD(R,\beta)$ be the statement
$$\exists C_R<\infty\quad\forall\text{ direction-unique graphs }G:\quad
|G|\le C_R\,M_R(G)^\beta. \tag{SD}$$
The exponent $\beta(R):=\inf\{\beta:SD(R,\beta)\}$ (with $\beta(R)=+\infty$
when $|R|=1$) is nonincreasing as $R$ grows and satisfies
$1\le\beta(R)\le\alpha$ (Green-Ruzsa squares graph lower bound
$\ge1$; Katz-Tao gives $\le\alpha$; Davis `strict.md` proves
$\exists R,\beta<\alpha$ with $SD(R,\beta)$).  Here
$\alpha=1.675130870566\ldots$ is the largest root of
$x^3-4x+2=0$.

### 1.2 Extremal sequences of `strict.md` (3)

An **extremal sequence at exponent $h$** is a sequence of graphs $G_i$ with
scales $M_i\to\infty$, height bounds $T_i\to\infty$ and exceptional sets
$F_i\subset\mathbb Q$ of bounded cardinality $|F_i|\le J$ (fixed $J$) such
that
$$|G_i|=M_i^{h+o(1)},\qquad
|P_t(G_i)|\le M_i^{1+o(1)}
\quad\text{uniformly for }t\notin F_i,\ \operatorname{ht}(t)\le T_i.
\tag{P1}$$
This is exactly `strict.md` (3).  Any full-premise $\mathrm{Sat}(h)$
sequence necessarily satisfies (P1); the Round-10 adversary ledger (m10,
`candidates/m10/residual.md`) records this as premise P1.

The coarse nonvacuous $\mathrm{Sat}(h)$ range is $[3/2,\alpha)$: from
$q=H(X,V)\le H(A,B)=2h-x_s+o(1)$ with $q=2$, $x_s=1$ one gets $h\ge3/2$; for
$h>\alpha$ no (P1) sequence exists by Katz-Tao's $SD(\alpha)$ theorem.  Round
11's target is the $h=5/3$ case.  Combined with Theorem A below, Davis's
strict improvement (`strict.md` and `gap.md`) gives a slightly sharper upper
endpoint: $SD(R,\beta_D)$ holds with $\beta_D=\alpha-10^{-24000}$ and finite
$R$, hence no (P1) sequence exists for any $h>\beta_D$.  Thus any full-premise
adverse sequence must in fact have
$$h\in\left[\frac32,\ \beta_D\right],\qquad
\beta_D=\alpha-10^{-24000},$$
which improves the previously recorded coarse endpoint $\alpha$ by
$10^{-24000}$ (and still leaves $5/3<\beta_D$ with gap
$\beta_D-5/3\approx0.0084642$).

### 1.3 The target cap and its exact normalized form

Under the genuine chain law with $r\ne s,u$, put
$$\alpha_r=\frac{u-s}{r-s}\ne0,\quad
\beta_r=\frac{r-u}{r-s}\ne0,\quad
X=\alpha_r Z_r+\beta_r U,\quad Y=\alpha_r Z_r+\beta_r W_r.$$
Then $(Z_r,W_r)\leftrightarrow(Z_r,Y)$ is an exact bijection (nonlinear in
general but affine over the rationals), $(U,O_r)$ and $(A,Y)$ recover the
whole legal walk, and $(W_r,Y)\mapsto Z_r$, $(S,Y)\mapsto T$ hold.

With normalized entropies
$$a:=2h-2,\qquad
w_r:=\frac{H(U\mid O_r)}{\log M},\qquad
b_r:=\frac{H(Z_r\mid Y)}{\log M},\qquad
a_y:=\frac{H(A\mid Y)}{\log M},$$
exact recovery gives $a_y=b_r+w_r$ and
$H(O_r)/\log M=H(Y)/\log M+b_r$.  Under $\mathrm{Sat}(h)$,
$a_y=a+o(1)$, $H(Y)/\log M=h+o(1)$.  Hence the target
$$H(Z_r,W_r)/\log M\le h+\frac{a}{h}+o(1) \tag{T}$$
is equivalent to
$$b_r\le\frac ah+o(1)
\quad\Longleftrightarrow\quad
w_r\ge R(h):=a-\frac ah=\frac{2(h-1)^2}{h}+o(1). \tag{T'}$$
At $h=5/3$: $a=4/3$, $a/h=4/5$, $R(h)=8/15$, target joint $37/15$, old
joint $1+1/(h-1)=5/2$, old reverse $1/2$, old $b_{\rm old}=5/6$, missing
deficit $1/30$.  (Checked symbolically in `transport_checks.py`.)

## 2. Theorem A: exact SD exclusion of the adverse range

**Theorem A.**  Let $h\in\mathbb R$, let $R\subset\mathbb Q$ be finite with
$|R|\ge2$, let $\beta<h$, and let $J$ be fixed.  If $SD(R,\beta)$ holds
with any finite constant, then there is no sequence satisfying (P1) with
exponent $h$ and exceptional sets $|F_i|\le J$.

**Proof.**  Suppose for contradiction that $G_i,M_i,T_i,F_i$ satisfy (P1).
Choose
$$H_R:=(1+J|R|)\max_{t\in R}\operatorname{ht}(t). \tag{A.1}$$
For each $i$, there is an integer $c_i\in\{0,1,\dots,J|R|\}$ such that
$(R+c_i)\cap F_i=\varnothing$.  Indeed, for each fixed $f\in F_i$ and each
$t\in R$, the equation $t+c=f$ holds for at most one integer $c$; hence a
given $f$ blocks at most $|R|$ choices of $c$, and $F_i$ blocks at most
$J|R|$ of the $J|R|+1$ integers in $\{0,\dots,J|R|\}$.

Define the slope-shifted graph
$$G_i':=\{(a+c_i d,d):(a,d)\in G_i\}. \tag{A.2}$$
Directions are unchanged and remain pairwise distinct, and
$|G_i'|=|G_i|=M_i^{h+o(1)}$.  For every $t\in R$,
$$P_t(G_i')=\{a+c_i d+td:(a,d)\in G_i\}=P_{t+c_i}(G_i). \tag{A.3}$$
For $t=p/q$ in lowest terms with $\operatorname{ht}(t)=H\le H_R/(1+J|R|)$,
$t+c_i=(p+c_iq)/q$; after reduction its height is at most
$\max(|p+c_iq|,q)\le(1+c_i)H\le H_R$.  Thus for all sufficiently large $i$
(where $T_i\ge H_R$), every $t+c_i$ with $t\in R$ satisfies
$\operatorname{ht}(t+c_i)\le T_i$ and $t+c_i\notin F_i$ by construction.
Therefore, uniformly for $t\in R$,
$$|P_t(G_i')|=|P_{t+c_i}(G_i)|\le M_i^{1+o(1)}, \tag{A.4}$$
so $M_i':=M_R(G_i')\le M_i^{1+o(1)}$.

If $t_1\ne t_2\in R$, the map
$g\mapsto(P_{t_1}(g),P_{t_2}(g))$ is injective because
$a=(t_2P_{t_1}-t_1P_{t_2})/(t_2-t_1)$ and
$d=(P_{t_2}-P_{t_1})/(t_2-t_1)$.  Hence
$|G_i'|\le(M_i')^2$, and since $|G_i'|\to\infty$ we have $M_i'\to\infty$.

Fix $\eta>0$ small enough that
$$\frac{h-\eta}{1+\eta}>\beta, \tag{A.5}$$
which is possible since $\beta<h$.  For large $i$,
$\log|G_i'|\ge(h-\eta)\log M_i$ and
$\log M_i'\le(1+\eta)\log M_i$, so
$$\frac{\log|G_i'|}{\log M_i'}\ge\frac{h-\eta}{1+\eta}>\beta. \tag{A.6}$$
Choosing $\delta>0$ with $(h-\eta)/(1+\eta)>\beta+\delta$, we obtain
$|G_i'|\ge(M_i')^{\beta+\delta}$ eventually.  Since $M_i'\to\infty$,
eventually $|G_i'|>C_R(M_i')^\beta$, contradicting $SD(R,\beta)$.  $\square$

**Corollary A.1.**  If $SD(R,\beta)$ holds for some finite $R\subset\mathbb Q$
with $|R|\ge2$ and $\beta<3/2$, then:

* no sequence satisfying (P1) exists at any exponent $h\in[3/2,\alpha)$
  (indeed at any $h>\beta$);
* no full-premise adverse $\mathrm{Sat}(h)$ sequence exists for any
  $h\in[3/2,\alpha)$, in particular not at $h=5/3$;
* the Round-11 target cap (T) is **vacuously satisfied** for every such $h$
  because the antecedent class of $\mathrm{Sat}(h)$ sequences is empty.

This proves the exact implication requested in the Round-11 "Alternative SD
route" paragraph.  It also explains the brief's warning: the implication is
an exclusion/vacuity statement conditional on a major new theorem
$SD(R,\beta<3/2)$; it does not prove Green 37 and must not be presented as
one.

**Quantitative threshold for the primary $h=5/3$ target.**  Theorem A gives
more than the brief's whole-range threshold.  To make the Round-11 target at
the single exponent $h=5/3$ vacuous, it suffices to prove $SD(R,\beta)$ for
some finite $|R|\ge2$ and some $\beta<5/3$ (then every (P1) sequence with
$h=5/3>\beta$ is impossible).  Proving $\beta<3/2$ is needed only to exclude
the entire range $[3/2,\alpha)$.  The known Davis strict bound is
$\beta_D=\alpha-10^{-24000}=1.675130\ldots$, which is still above $5/3$ by
$$\alpha-\frac53=0.00846420389998\ldots;$$
so the remaining quantitative gap on this sufficient SD route to the $5/3$
vacuum is $\approx0.008464$, not $0.1751$.  (At $\beta=5/3$ itself Theorem A
gives no exclusion; strict inequality is required.)

## 3. Theorem C: exact transport to AP covers, and Green 37 equivalence

### 3.1 Constant absorption

**Lemma C.1.**  Let $R\subset\mathbb Q$ be finite with $|R|\ge2$, let
$\beta\in\mathbb R$, and suppose $SD(R,\beta)$ holds with constant $C$.
Then for every $\tau>0$,
$$|G|\le M_R(G)^{\beta+\tau} \tag{C.1}$$
for every direction-unique graph $G$, with constant $1$.

**Proof.**  If $M_R(G)=1$, injectivity of any two distinct projections into a
singleton gives $|G|\le1$, so (C.1).  If $M:=M_R(G)\ge2$ and
$|G|>M^{\beta+\tau}$, take the $n$-fold Cartesian power $G^n$ in the
direct-sum rational vector space.  Its directions are the $n$-tuples of
distinct directions, hence remain pairwise distinct;
$|G^n|=|G|^n$; and
$P_t(G^n)=(P_t(G))^n$, so $M_R(G^n)=M^n$ exactly.  $SD(R,\beta)$ gives
$|G|^n\le C\,M^{\beta n}$, hence $|G|\le C^{1/n}M^\beta$.  Choose $n$ so
large that $C^{1/n}<M^\tau$ (if $C\le1$ this is immediate).  Then
$|G|<M^{\beta+\tau}$, contradicting the supposition.  $\square$

### 3.2 SD to Green-Ruzsa cardinality and entropy

For finite $R\subset\mathbb Q$ put
$$R^*:=\left\{\frac{1-t}{t}:t\in R\setminus\{0\}\right\}
\cup\bigl(\{\infty\}\ \text{if }0\in R\bigr)
\subset\mathbb Q\cup\{\infty\}\setminus\{-1\}. \tag{C.2}$$
(The value $-1$ cannot occur since $(1-t)/t=-1$ has no solution; the map
$t\mapsto(1-t)/t$ is a bijection from $\mathbb Q\setminus\{0\}$ to
$\mathbb Q\setminus\{-1\}$, with $0\mapsto\infty$.)

For a graph $G$, define the finite point set
$A_G:=\{(a+d,a):(a,d)\in G\}\subset\mathbb Z^2$.  Then
$\pi_{-1}(A_G)=\{x-y\}=\{d\}$, so direction uniqueness gives
$|\pi_{-1}(A_G)|=|G|$.  If $r\in R^*$ is finite with
$t=1/(1+r)\in R$, then
$$(1+r)P_t(a,d)=(1+r)a+d=\pi_r(a+d,a)=\pi_r(x,y), \tag{C.3}$$
so $|\pi_r(A_G)|=|P_t(G)|$; for $r=\infty$ (i.e. $t=0$),
$\pi_\infty(A_G)=\{y\}=P_0(G)$.  Conversely, for any finite
$A\subset\mathbb Z^2$, keeping one point per value of $\pi_{-1}$ gives a
direction-unique graph $G_A$ with $|G_A|=|\pi_{-1}(A)|$ and
$|P_t(G_A)|\le|\pi_r(A)|$ for the corresponding $r$.

Consequently, if $SD(R,\beta)$ holds with constant $C$, then for every finite
$A\subset\mathbb Z^2$,
$$|\pi_{-1}(A)|\le C\left(\max_{r\in R^*}|\pi_r(A)|\right)^{\beta}. \tag{C.4}$$
After Lemma C.1, the same conclusion holds with exponent $\beta+\tau$ and
constant $1$ for every $\tau>0$.  Green-Ruzsa §2 proves that (C.4) at any
exponent $\theta>0$ for $R^*$ implies, for
all finitely supported $\mathbb Z$-valued random variables $X,Y$,
$$H(X-Y)\le\theta\max_{r\in R^*}H(X+rY). \tag{C.5}$$
(The proof takes the multiset/token set $A\subset\mathbb Z^{n}\times
\mathbb Z^n$, flattens injectively to $\mathbb Z^2$ via a generic integer
linear functional so all projection cardinalities are preserved, uses
$|\pi_r(A)|=n!\,/\!\prod_z(np_z)!$ with
$\log|\pi_r(A)|=nH(X+rY)+o(n)$, divides by $n$, and lets $n\to\infty$; see
Green-Ruzsa arXiv:1712.02108 §2, "Conjecture 3 implies Conjecture 2".)

Next, Green-Ruzsa §2 / round-01 reconstruct the AP-cover transport.  Choose
integers $Q\ge1$ and $M_0\ge2$ (depending only on $R^*$, not on $\theta$)
such that $t_r:=Qr/(1+r)\in\mathbb Z$ and $|t_r|<QM_0$ for every finite
$r\in R^*$.  Set $K(R):=2QM_0$.  If a finite $A\subset\mathbb Z$ contains a
$K(R)$-term arithmetic progression $\{a_d+jd:0\le j<K(R)\}$ for every
$d\in\{1,\dots,N\}$, choose one such progression per $d$, sample $d$ uniformly
on $\{1,\dots,N\}$, and put
$$X:=a_d+QM_0d,\qquad Y:=a_d+(M_0+1)Qd.$$
Then $X-Y=-Qd$ is uniform on $N$ values, so $H(X-Y)=\log N$; and for every
finite $r\in R^*$,
$X+rY=(1+r)(a_d+(QM_0+t_r)d)\in(1+r)A$, so
$H(X+rY)\le\log|A|$; for $r=\infty$, $H(Y)\le\log|A|$.  Applying (C.5)
gives $\log N\le\theta\log|A|$.  Since $m(N,k)$ is nondecreasing in $k$,
for every $k\ge K(R)$ and every $N\ge1$,
$$m(N,k)\ge N^{1/\theta}. \tag{C.6}$$

**Theorem C (transport).**  Suppose $SD(R,\beta)$ holds for some finite
$R\subset\mathbb Q$ with $|R|\ge2$, some $\beta\ge1$, and some constant $C$.
Then for every $\tau>0$, with $\theta=\beta+\tau$ and the same $K(R)$
(independent of $\tau$),
$$m(N,k)\ge N^{1/(\beta+\tau)}
\qquad\text{for all }k\ge K(R),\ N\ge1. \tag{C.7}$$

**Proof.**  Lemma C.1 gives (C.4) with exponent $\theta=\beta+\tau$ and
constant $1$; Green-Ruzsa §2 gives (C.5); the AP-cover transport gives
(C.6). $\square$

**Fixed-$\beta$ limitation.**  If $\beta>1$ is fixed, (C.7) can approach at
best exponent $1/\beta<1$ as $\tau\downarrow0$; in particular it can never
produce exponents $1-c_k$ with $c_k\to0$.  For $\beta<3/2$ it gives at best
fixed exponent $>2/3$, not Green 37.  This is the precise sense in which a
fixed finite-slope improvement below $\alpha$ (or below $3/2$) is not enough
for the canonical target.

### 3.3 Green 37 equivalence

Let $G_{37}$ denote the canonical conclusion: there is $c:\mathbb N\to\mathbb
R$ with $c_k\to0$ and, for every fixed $k>0$, constants $C_k,N_k$ with
$N^{1-c_k}\le C_k\,m(N,k)$ for all $N\ge N_k$.

**Corollary C.2.**  The following are equivalent:

1. $G_{37}$;
2. for every $\varepsilon>0$ there exist finite $R_\varepsilon\subset
   \mathbb Q$ and $C_\varepsilon<\infty$ such that
   $SD(R_\varepsilon,1+\varepsilon)$ holds;
3. there exist finite $R_j\subset\mathbb Q$, constants $C_j<\infty$ and
   $\beta_j\downarrow1$ such that $SD(R_j,\beta_j)$ holds;
4. $\inf\{\beta(R):R\subset\mathbb Q\ \text{finite}\}=1$.

**Proof.**
(1)$\Leftrightarrow$ Green-Ruzsa Conjecture 1: $G_{37}$ implies
$\liminf_N\log m(N,k)/\log N\ge1-c_k$ for each fixed $k$, hence
$\lim_{k\to\infty}\liminf_N\ge1$; the opposite inequality follows from
$m(N,k)\le kN+1$.  Conversely, if
$\lim_k\lim_N\log m(N,k)/\log N=1$, choose $k_j\uparrow\infty$ and diagonal
thresholds so that the fixed-$k$ lower exponents converge to $1$; absorbing
finitely many constants gives $c_k\to0$.

(1)$\Rightarrow$(2): Green-Ruzsa Theorem 1.1 gives from Conjecture 1 the
cardinality inequality (Conjecture 3): for every $\varepsilon>0$ there is a
finite $R^{GR}_\varepsilon\subset\mathbb Q\cup\{\infty\}\setminus\{-1\}$
with
$|\pi_{-1}(A)|\le\max_{r\in R^{GR}_\varepsilon}|\pi_r(A)|^{1+\varepsilon}$
for every finite $A\subset\mathbb Z^2$.  Via (C.2)-(C.3) with the inverse
map $t=1/(1+r)$ ($\infty\mapsto0$), this is $SD(R_\varepsilon,1+\varepsilon)$
with constant $1$ for every direction-unique rational graph (take $A_G$).

(2)$\Rightarrow$(1): choose $\varepsilon_j=1/j$.  Theorem C applied to
$SD(R_j,1+\varepsilon_j)$ with $\tau=\varepsilon_j$ gives
$m(N,k)\ge N^{1/(1+2\varepsilon_j)}$ for all $k\ge K(R_j)$.  Put
$\kappa_j:=\max(K(R_1),\dots,K(R_j),j)$; for $k\ge\kappa_1$ set
$j(k):=\max\{j:\kappa_j\le k\}$ and
$$c_k:=1-\frac{1}{1+2\varepsilon_{j(k)}}\longrightarrow0.$$
Then $k\ge K(R_{j(k)})$, so $m(N,k)\ge N^{1-c_k}$ for all $N\ge1$.  For the
finitely many $k<\kappa_1$, set $c_k:=1$ and $C_k:=1$; then
$N^{1-c_k}=1\le m(N,k)$.  Thus $G_{37}$ holds with constant $1$ for
$k\ge\kappa_1$.

(2)$\Leftrightarrow$(3): monotonicity of $SD(R,\beta)$ in $\beta$ for
$M_R(G)\ge1$ (the maximum over a nonempty set of projection sizes is at
least $1$).  (2)$\Rightarrow$(3) take $\varepsilon_j=1/j$;
(3)$\Rightarrow$(2) given $\varepsilon>0$ choose $j$ with
$\beta_j\le1+\varepsilon$.

(2)$\Leftrightarrow$(4): immediate from the definition of $\beta(R)$ and
monotonicity.  The lower bound $\beta(R)\ge1$ for every finite $R$ follows
from the Green-Ruzsa squares graph (m10 Round-10 Proposition 3): for fixed
finite $R$, its projections satisfy
$M_R(G_r)\le C_R\,Q\,2^{-r}\operatorname{poly}(r)$ while $|G_r|=Q-1$ and
$\log Q\asymp r\log r$, so $SD(R,\beta)$ with $\beta<1$ fails for large
$r$. $\square$

## 4. Theorem B: no single finite $R$ at $\beta=1$

**Theorem B.**  For every finite $R\subset\mathbb Q$, $SD(R,1)$ is false.

**Proof.**  For $|R|=1$, take a bush of $n$ lines through a common point at
slope $t$: $g_i=(c-td_i,d_i)$ with distinct nonzero $d_i$; then
$|P_t(G)|=1$ and $|G|=n$, violating any finite constant.  For $|R|\ge2$,
suppose $SD(R,1)$ holds with constant $C$.  By Lemma C.1, for every
$\tau>0$ the constant-$1$ inequality
$|G|\le M_R(G)^{1+\tau}$ holds for every graph.  Theorem C then gives, for
every fixed $k\ge K(R)$ and all $N\ge1$,
$$m(N,k)\ge N^{1/(1+\tau)}\qquad\text{for every }\tau>0. \tag{B.1}$$
Let $\tau\downarrow0$ at fixed $N,k$: the integer $m(N,k)$ satisfies
$m(N,k)\ge\sup_{\tau>0}N^{1/(1+\tau)}=N$, i.e.
$$m(N,k)\ge N\qquad\text{for every }N\ge1,\ k\ge K(R). \tag{B.2}$$
Now fix any $k\ge\max\{2,K(R)\}$.  Green-Ruzsa's explicit upper construction
(Theorem 1.2 and §5; the small-$k$ refinement in `research/green-37/HANDOVER.md`)
gives, with $r=\lceil10\log k\rceil$, $Q=\prod_{i=1}^r p_i$ the product of
the first $r$ odd primes, and
$R_k=k^2\,2^{-r}\prod_{i=1}^r(1+1/p_i)$,
$$m(N,k)\le(QN)^{\alpha_k},\qquad
\alpha_k:=1+\frac{\log R_k}{\log Q}<1. \tag{B.3}$$
Indeed $\prod_{i=1}^r(1+1/p_i)\le(4/3)^r$, so
$R_k\le k^2(2/3)^r<1$ because $r\ge10\log k$ and
$2+10\log(2/3)=2-10\log(3/2)<0$.  But (B.3) gives
$m(N,k)/N\le Q^{\alpha_k}N^{\alpha_k-1}\to0$ as $N\to\infty$, contradicting
(B.2). $\square$

**Quantifier warning.**  If one allowed the direction projection
$P_\infty(a,d)=d$ as a "slope", then direction uniqueness gives
$|P_\infty(G)|=|G|$ and $SD(R,1)$ would be trivial whenever
$\infty\in R$.  The Round-11 alternative route explicitly restricts to finite
rational slopes; in Green-Ruzsa coordinates $P_\infty$ is the left-hand
projection $\pi_{-1}$, which Conjecture 3 excludes as a slope.  Thus the
nonvacuous reading of the "SD(1) route" is
$\inf_R\beta(R)=1$ (i.e. $\beta_j\downarrow1$), not a single finite $R$ at
$\beta=1$.

## 5. Theorem D summary and slope-count obstruction

The companion file `SMALL_SLOPE_COUNTERMODELS.md` proves the exact
slope-count lower bound:

> If $R\subset\mathbb Q$ is finite with $m=|R|\ge2$ and $SD(R,\beta)$ holds,
> then $\beta\ge m/(m-1)$.

Consequences for Theorem C's equivalence:

* A certificate for $\beta<3/2$ must have $|R|\ge4$; two slopes have exact
  exponent $2$ and three slopes cannot beat $3/2$.
* A sequence $SD(R_j,1+\varepsilon_j)$ with $\varepsilon_j\downarrow0$
  requires $|R_j|\ge1+1/\varepsilon_j\to\infty$.  Hence no fixed finite
  slope set can carry Green 37, and any proof of Conjecture 3-style
  $SD(R_\varepsilon,1+\varepsilon)$ for all $\varepsilon$ must produce slope
  sets of growing cardinality (with the thresholds $K(R_j)$ handled by
  diagonalization as in Corollary C.2).
* The rational countermodels of Theorem D have uncontrolled projections at
  slopes outside $R$ and no genuine chain/height/$q$-premises; they refute
  the SD shortcut only and are not Green-37 adverse sequences.

## 6. Davis lifting boundary: the full $1/30$ is required for inner extremality

This section records the exact transport boundary already isolated in Round
10 (m5, `source_transfer_residual.md` §6) and puts it beside the Round-11
slack numbers.

Under $\mathrm{Sat}(h)$ at a fixed $h\in(1,\alpha)$, put $a=2h-2$ and let
$b_r=H(Z_r\mid Y)/\log M$ be the conditional projection exponent.  The old
first-cut bound (`strict.md` (7), evaluated before using the cubic equality)
is
$$b_{\mathrm{old}}:=1+\frac1{h-1}-h
=\frac{h(2-h)}{h-1}
=\frac ah-\frac{F(h)}{h(h-1)}, \tag{Dv.1}$$
where $F(h)=h^3-4h+2<0$ for $1<h<\alpha$.  Thus
$$\delta(h):=b_{\mathrm{old}}-\frac ah=-\frac{F(h)}{h(h-1)}>0,
\qquad
b_{\mathrm{old}}=\frac ah+\delta(h). \tag{Dv.2}$$
At $h=5/3$: $a=4/3$, $a/h=4/5$, $b_{\mathrm{old}}=5/6$,
$\delta=1/30$ (all exact; `transport_checks.py`).

Davis's §4 lifting step constructs a conditional family $E$ with
$|E|=B_0^{a+o(1)}$ and projections at most $B_0^{b+o(1)}$.  At inner scale
$N_{\rm in}=B_0^b$, this is a graph-family exponent
$$g:=\frac ab. \tag{Dv.3}$$
Inner extremality at the outer exponent $h$ requires $g=h$, i.e. exactly
$b=a/h$.  If a partial conditional improvement $b=b_{\mathrm{old}}-s$ with
$0\le s\le1/30$ is available, then at $h=5/3$
$$g(s)=\frac{4/3}{5/6-s},\qquad
g(0)=\frac85<h=\frac53,\qquad
g(1/30)=\frac53,\qquad
\frac53-g(s)=\frac{(5/3)(1/30-s)}{5/6-s}>0\quad(s<1/30). \tag{Dv.4}$$
So any partial saving $s<1/30$ leaves the conditional family strictly
subextremal ($g<h$).  The missing $1/30$ is exactly the difference between
$b_{\mathrm{old}}$ and $a/h$; restoring Davis's inner-extremality premise
requires the full target cap.  Alternatively one must prove a subextremal
dense-relation transport $DR(g)$ at the actual exponent $g$ (Round-03 m5,
`research/green-37/round-03-subextremal-fibers/m5-subextremal-dr/subextremal_structure.md`):
a hereditary $DR(g)$ would give the interpolation bound $5h\le6a$ without
$a=bh$, but transporting $DR(a/b)$ from the actual conditional joint law is
unproved (and Round-03 records a graph-only base-digit obstruction for
$3/2\le h\le1+1/\sqrt3$; note $5/3>1+1/\sqrt3$, so that particular graph
obstruction does not cover $h=5/3$).

## 7. Exact receiving chain and first missing implications

The transport layer separates into these independent, nonredundant
obligations:

1. **Prove the local cap on the exact source** (Round-11 G1/G2/G3):
   $b_r\le a/h+o(1)$ uniformly under $\mathrm{Sat}(h)$ at $h=5/3$ (or a
   quantitative geometric inequality paying a positive portion of the
   $1/30$).  Theorem A/C/D do not prove this.
2. **Alternative SD route:** prove $SD(R,\beta)$ for some finite
   $R\subset\mathbb Q$ with $\beta<3/2$ (Theorem D: necessarily $|R|\ge4$
   and $\beta\ge|R|/(|R|-1)$).  This is a major new finite-slope theorem
   strictly beyond Davis/Katz-Tao ($\beta<\alpha\approx1.67513$ with Davis's
   quantitative gap $10^{-24000}$, still $>3/2$).  By Theorem A it excludes
   the entire nonvacuous adverse range $[3/2,\alpha)$, making the Round-11
   local cap vacuous there, but it does not prove Green 37.
3. **Green 37 through the SD route:** prove a sequence
   $SD(R_j,1+\varepsilon_j)$ with $\varepsilon_j\downarrow0$; then
   $|R_j|\ge1+1/\varepsilon_j\to\infty$, and diagonalization of the
   thresholds $K(R_j)$ gives $c_k\to0$ (Corollary C.2).  A single finite $R$
   at any fixed exponent (including $1$) cannot do this (Theorems B, C).
4. **Davis lifting:** either restore the inner-extremality identity $a=bh$
   (at $h=5/3$, full $b\le4/5$, i.e. the full $1/30$), or prove a
   subextremal transport $DR(g)$ at the actual exponent $g=a/b$ with total
   losses satisfying the Round-03 reserved-zero budget
   $5\eta+6\delta<12-7h$ (or an equivalent nonredundant substitute).
5. **Green-Ruzsa receiving chain:** apply the source chain to the original
   AP-cover objects, not to a capped entropy model; obtain a lower-bound
   exponent tending to $1$ for every fixed $k$ (or the $SD(1)$ limit route),
   with all fixed-$k$, large-$N$ and formal acceptance quantifiers.  A fixed
   finite-slope improvement below $\alpha$ (or below $3/2$) yields only a
   fixed exponent $1/\beta<1$ by (C.7).

The first missing global implication for the SD alternative is therefore:
**exhibit finite rational slopes $R$ with $|R|\ge4$ and a proof of
$SD(R,\beta)$ for some $\beta<3/2$** (or a sequence $\beta_j\downarrow1$
with growing $|R_j|$ for Green 37).  The first missing implication on the
direct local-cap route remains the one in the Round-11 brief (G1/G2/G3), to
which this note adds no false closure.

## 8. Executed checks and file map

All checks were run from `.ultramath/smy7zdvbv/m6/`; stdout/stderr are
preserved.

* `transport_checks.py` / `transport_checks.out` / `transport_checks.err`:
  exact sympy/rational checks of (T), (T'), the deficit identity
  $\delta(h)=-F(h)/(h(h-1))$, the $h=5/3$ values, the cubic root
  $3/2<\alpha<2$, the Davis conditional exponent identity (Dv.4), the
  translate height bound $\operatorname{ht}(t+c)\le(1+c)\operatorname{ht}(t)$
  on 200 rational instances, the exponent absorption in Theorem A, the
  constant-absorption arithmetic, the slope-count thresholds, and the
  Green-Ruzsa upper exponents $\alpha_k<1$ for $k=2,\dots,60$.  Exit 0,
  stderr empty, final line `ALL TRANSPORT CHECKS PASS`.
* `small_slope_controls.py` / `.out` / `.err`, `small_slope_instances.json`,
  `verify_small_slope_instances.py` / `.out` / `.err`: finite rational
  graphs and finite-field linear controls supporting
  `SMALL_SLOPE_COUNTERMODELS.md`; all re-checks pass with empty stderr.
* `tensor_control.py` / `.out` / `.err`: exact finite product-chain control
  for Proposition R.1; verifies direction uniqueness, projection
  multiplicativity, exact rational product factorisation of walk weights,
  entropy additivity for $U,V,X,Y,Z,W,O$, and
  $Q_G(s;u,v)=Q_{G_1}(s;u,v)+Q_{G_2}(s;u,v)$; exit 0, empty stderr.
* Source map: Davis `strict.md` §§1--7
  (`reproductions/davis-arithmetic-kakeya-strict/source/strict.md`);
  Green-Ruzsa arXiv:1712.02108 §2 (Theorem 1.1 equivalence of Conjectures
  1/1'/2/3) and Theorem 1.2/§5 (upper construction); Round-10 m10
  `candidates/m10/residual.md` (Theorem 1, Proposition 6, Proposition 3
  squares bound); Round-10 m5 `source_transfer_residual.md` §6; Round-03 m5
  `subextremal_structure.md`; Round-01 `ROUND.md`; `research/green-37/HANDOVER.md`.
  All are read as pinned sources; no canonical or campaign file was edited.

## 9. Restriction and tensor interpolation boundary

The Round-11 target is stated at a single exponent $h$ (first $h=5/3$), while
the adverse range is $[3/2,\alpha)$.  The following exact product lemma
records what does and does not transfer between exponents.

**Proposition R.1 (tensor product of genuine chains).**  Let $G_1,G_2$ be
finite direction-unique rational graphs with genuine three-line chain laws at
common parameters $s,v,u,c$, at scales $M_1,M_2$.  Let
$G:=G_1\times G_2$ be the graph in the direct-sum rational vector space
$$\{(g_1,g_2):g_i\in G_i\},\qquad
d(g_1,g_2)=(d(g_1),d(g_2)),\qquad
P_t(g_1,g_2)=(P_t(g_1),P_t(g_2)).$$
Then:

1. $G$ is direction-unique (equal direction tuples force equal lines in each
   factor by direction uniqueness of the factors);
   $|G|=|G_1||G_2|$; and
   $P_t(G)=P_t(G_1)\times P_t(G_2)$, so
   $|P_t(G)|=|P_t(G_1)|\,|P_t(G_2)|$ for every rational $t$.
2. The genuine chain law on $G$ (with the same $s,v,u,c$) is the product of
   the genuine chain laws on $G_1$ and $G_2$: $B=(B_1,B_2)$ is uniform, and
   conditionally on $B$ the two coordinates of $(A,C)$ are independent uniform
   in the respective factor fibers.
3. Every chain entropy is additive.  In particular, with
   $M:=M_1M_2$ and weights
   $\theta_i:=\log M_i/\log M$,
   $$\frac{H(X,V)}{\log M}=\theta_1\frac{H(X_1,V_1)}{\log M_1}
     +\theta_2\frac{H(X_2,V_2)}{\log M_2},$$
   and analogously for $H(Y),H(A,B),H(U),H(A\mid Y),H(Z_r\mid Y)$ and
   $H(O_r)$.  Hence the scalar values $x_t,q,y,a_y,b_r,w_r$ are the
   corresponding $\theta$-weighted averages.
4. If both factors satisfy the outer projections caps $|P_t(G_i)|\le
   M_i^{1+o(1)}$ outside exceptional sets $F_i$ of bounded size and height
   bounds $T_i$, then $G$ satisfies them with $F=F_1\cup F_2$ (bounded size)
   and $T=\min(T_1,T_2)\to\infty$ (provided each $t\notin F$ is available in
   both factors).  If in addition $|G_i|=M_i^{h_i+o(1)}$ and the chosen
   common chain triple has $q_i=2$, $x_{s,i}=x_{u,i}=x_{v,i}=1$,
   $y_i=h_i$, then $G$ has
   $$|G|=M^{h+o(1)},\quad h=\theta_1h_1+\theta_2h_2,\quad
   q=2,\quad x_s=x_u=x_v=1,\quad y=h,$$
   and $H(O_r)/\log M=\theta_1 H(O_{r,1})/\log M_1+\theta_2
   H(O_{r,2})/\log M_2$.  Thus the (P1) and scalar-chain parts of
   $\mathrm{Sat}(h)$ are log-convex in $h$.
5. **The fresh global $q$-maximality guard is not automatic.**  For any
   triple $(s;u,v)$,
   $$Q_G(s;u,v)=Q_{G_1}(s;u,v)+Q_{G_2}(s;u,v) \tag{R.1}$$
   in unnormalized entropy.  Hence the supremum over moving triples of $Q_G$
   is at most $\sup Q_{G_1}+\sup Q_{G_2}$, and equality is not automatic:
   it requires a simultaneous maximizing triple.  Thus a tensor product of
   two sequences that are each globally $q$-maximal with
   $Q_i=2\log M_i+o(\log M_i)$ does not automatically inherit global
   $q$-maximality with $Q=2\log M+o(\log M)$ (unless a common triple is
   shown to attain both limits), even when the scalar package of item 4
   holds.

**Consequences for restriction/transport.**
* Cartesian powers are the special case of identical factors (up to
  relabeling); they preserve $h$ exactly and cannot move a
  $\mathrm{Sat}(h)$ sequence to another exponent.
* A proof of the local cap at $h=5/3$ does not by itself exclude
  $\mathrm{Sat}(h)$ counterexamples at other $h\in[3/2,\alpha)$: the P1 and
  scalar parts interpolate by weighted averages, and global $q$-maximality
  is an additional premise whose preservation under products/restrictions is
  not proved.  Conversely, a full-premise adverse sequence at $h=5/3$ together
  with any full-premise $\mathrm{Sat}(h')$ sequence whose global
  $q$-maximality survives the product would produce adverse sequences at all
  weighted average exponents between $5/3$ and $h'$ (finite powers approximate
  the rational weights); no such second sequence is known.
* Ordinary restriction of a graph to a full-exponent subgraph preserves (P1)
  in the downward direction (a subgraph of size $M^{h'}$ has projections at
  most $M^{1+o(1)}$), but it changes the fiber sizes and hence the genuine
  chain law; it does not preserve $q=2,y=h,x=1$ automatically.  This is the
  precise restriction gap between `strict.md` (3) and $\mathrm{Sat}(h)$.


## 10. Guard checklist

| Guard | Status here |
|---|---|
| Source population | Direction-unique rational graphs; exact finite graph laws in Theorem D. No invented conditional graph is used as a graph inequality input. |
| Normalization | All normalized entropies divide by $\log M$; unnormalized identities kept unnormalized where displayed. |
| Collision polarity | Never uses large Shannon entropy to infer small collision; no collision bound is asserted. |
| Round-10 f10 identities | Not used. Positive (T)/(T') uses exact $a_y=b_r+w_r$ and $H(O_r)=H(Y)+H(Z_r\mid Y)$, equivalents checked in Round-10 m3/m10. |
| $r\ne u$ for $D\ne D'$ | Retained in (T)/(T') domain; no $r=u$ or $W_u$ claim. |
| $(W,Y)\to Z$, $(S,Y)\to T$ | Exact affine relations $Y=\alpha_rZ_r+\beta_rW_r$ and its second-base analogue retained. |
| Legal middle support | Not replaced by outer support; Theorem D graphs are explicit graph-only countermodels to SD and are explicitly not chain models. |
| Shift convention | $P_\ell=a+\ell d$, $d(A_t)=d(A)-t/(r-s)$; no opposite sign used. |
| Full-premise realization | Not supplied; Theorems A/C/D are transport/impossibility statements; green37 remains open. |
