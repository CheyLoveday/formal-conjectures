# Round-12 m4 — nonlinear rational base maps: height–scale barrier, algebraic-degree exclusion, and three-slope records

Member m4 (`deepseek/deepseek-v4.1-flash`), direction `d5`, swarm `smy8hzmhr`.

Status: **scoped geometric elimination and sharp reconstruction, not a proof of
the uniform joint cap and not a full-premise adverse sequence.**  The results
below are statements about the exact original direction-unique rational graph
and its outer projection roster.  They use only the outer-cap/moving-height
part of $\mathrm{Sat}(h)$ (plus $|G|=M^{h+o(1)}$ where indicated); they do not
use, alter, or weaken any entropy identity, legal-middle-support premise, or
full-$J$ weight.  No Green-37 or Davis-transport claim is made.

All finite claims in this directory are replayed by `verify_graphs.py` and
`verify_chain.py`; outputs are in `out/`.  No floating-point value is used as
an exact certificate: cardinalities, probabilities, interpolation degrees,
curve degrees, incidence comparisons and entropy identities are exact rational
or integer computations.

---

## 0. Exact source, scalar reduction, and the outer-extremal hypotheses

Let $G$ be a finite set of lines $g=(a_g,d_g)$ in a rational vector space $V$
with pairwise distinct directions $d_g$ (direction uniqueness).  Write
$N=|G|$ and $P_t(g)=a_g+t d_g$ for $t\in\mathbb Q$.

**Outer-extremal sequence at exponent $h$** (the outer-roster part of Davis
`strict.md` (3) and of the Round-12 $\mathrm{Sat}(h)$ source): a sequence of
graphs $G_n$, scales $M_n\to\infty$, height bounds $T_n\to\infty$ and
exceptional sets $F_n\subset\mathbb Q$ with $|F_n|\le J$ for a fixed $J$,
such that
$$
|G_n|=M_n^{h+o(1)},\qquad
|P_t(G_n)|\le M_n^{1+o(1)}
\quad\text{uniformly for }t\notin F_n,\ \operatorname{ht}(t)\le T_n .
\tag{0.1}
$$
Here $\operatorname{ht}(p/q)=\max(|p|,q)$ for $p\in\mathbb Z$, $q\ge1$,
$\gcd(p,q)=1$.  Put
$$
\Lambda_n:=\{t\in\mathbb Q\setminus F_n:\ \operatorname{ht}(t)\le T_n\}.
\tag{0.2}
$$
The number of reduced rationals of height at most $T$ is $\Theta(T^2)$ (an
elementary coprime lattice-point count, see Lemma A.0), so
$|\Lambda_n|\asymp T_n^2\to\infty$.

**Scalar reduction.** For each finite $G_n$ and finite roster $\Lambda_n$,
choose a $\mathbb Q$-linear functional $\ell_n:V\to\mathbb Q$ injective on
the finite set
$$
\{0\}\cup\{d_g:g\in G_n\}\cup\bigcup_{t\in\Lambda_n}P_t(G_n).
$$
(Such a functional exists: each forbidden equality is a proper linear
subspace of $V^*$, and a finite union of proper rational subspaces is not all
of $V^*$; this finite-roster scalarization is the same device used in
m6/d13, board finding f23.)  Put $\delta_g=\ell_n(d_g)$ and
$\alpha_g=\ell_n(a_g)$.  The scalar point set
$$
P_n:=\{(\delta_g,\alpha_g):g\in G_n\}\subset\mathbb Q^2
\tag{0.3}
$$
has distinct $x$-coordinates (direction uniqueness), and the number of scalar
projection values
$$
k_t:=|\{\alpha_g+t\delta_g:g\in G_n\}|
=|P_t(G_n)|=:|P_t^{\rm sc}(G_n)|
\tag{0.4}
$$
equals the vector projection size for every $t\in\Lambda_n$ by injectivity
on the capped values.  Thus (0.1) implies the scalar outer cap
$$
k_t\le M_n^{1+o(1)}
\quad\text{uniformly for }t\in\Lambda_n .
\tag{0.5}
$$
The scalarization is a finite-roster proof device only; no chain law or
posterior is transported through it.
The scalar point $(\delta,\alpha)$ and slope $t$ are the line coordinates of
the source: the fiber $\alpha+t\delta=y$ is a line of slope $-t$ in the
$(\delta,\alpha)$-plane, and $k_t$ is the number of parallel fibers.

We write $K_n:=\max_{t\in\Lambda_n}k_t$, so $K_n\le M_n^{1+o(1)}$.

---

## 1. Lemma 1 (max fiber and two-projection bounds)

Let $G$ be a finite direction-unique scalar graph with $N$ points, and let
$\Lambda$ be a set of at least two distinct rational slopes with
$|P_t(G)|\le K$ for all $t\in\Lambda$.  Then:

1. **(fiber bound)** Every fiber of every $P_t$, $t\in\Lambda$, has size at
   most $K$.  Consequently no line in the $(\delta,\alpha)$-plane contains
   more than $K$ points of $G$ (vertical lines contain at most one point by
   direction uniqueness).
2. **(two-projection injection)** $N\le K^2$.

**Proof.**  For (1), fix $t\in\Lambda$ and $t'\in\Lambda\setminus\{t\}$.  On
a fiber $P_t=\text{const}$, the value $P_{t'}$ is an affine function of the
direction $\delta$ with nonzero slope $t'-t$ (because
$P_{t'}=P_t+(t'-t)\delta$).  Since the $\delta$ are distinct, $P_{t'}$ is
injective on the fiber; hence the fiber size is at most $|P_{t'}(G)|\le K$.
For (2), two distinct projections of a scalar line determine it:
$(\alpha+t\delta,\alpha+t'\delta)\mapsto(\alpha,\delta)$ is injective for
$t\ne t'$.  Thus $N\le |P_t(G)|\,|P_{t'}(G)|\le K^2$. $\square$

Part (1) is the exact reason an affine line graph can satisfy a cap at its
own slope (every fiber may have size $N$) only if there is no second available
capped slope; under an outer roster with $|\Lambda|\ge2$ it is excluded in
Theorem C below.

---

## 2. Theorem A (Szemerédi–Trotter height–scale barrier)

**Theorem A.**  Let $G_n$ be an outer-extremal sequence satisfying (0.1) with
$h>1$, height bounds $T_n\to\infty$, bounded exceptional sets $F_n$, and
$\Lambda_n$ as in (0.2).  Then there is an absolute constant $C_A$ such that
for all sufficiently large $n$,
$$
|\Lambda_n|\le C_A\,\frac{K_n^2}{N_n},
\qquad\text{and hence}\qquad
T_n\le C_A'\,\frac{K_n}{N_n^{1/2}}
=M_n^{\,1-h/2+o(1)}=M_n^{\,(2-h)/2+o(1)} .
\tag{A.1}
$$
In particular, at $h=5/3$,
$$
T_n\le C_A'\,M_n^{\,1/6+o(1)} .
\tag{A.2}
$$
This strictly improves the Round-11 pair-count barrier
$T_n\le M_n^{1/2+o(1)}$ (`GEOMETRY.md` §2).

**Proof.**  We use the standard Szemerédi–Trotter incidence theorem in the
following explicit form.

*Lemma A.1 (Szemerédi–Trotter).* There is an absolute constant $C_{\rm ST}=4$
such that for every finite set $\mathcal P$ of $N$ points and every finite set
$\mathcal L$ of $M$ distinct lines in $\mathbb R^2$, the number of incidences
$I(\mathcal P,\mathcal L)$ satisfies
$$
I(\mathcal P,\mathcal L)
\le 4\left(N^{2/3}M^{2/3}+N+M\right).
\tag{A.3}
$$
*Dependency leaf.*  This is the classical Szemerédi–Trotter theorem
(Szemerédi–Trotter 1983).  The constant $4$ is a conservative consequence of
Székely's crossing-lemma proof: for a simple graph on $N$ vertices with
$E\ge4N$ straight/polygonal edges in which each pair of edges crosses at most
once, the crossing lemma gives $\operatorname{cr}\ge E^3/(64N^2)$; with
$M$ lines one may build a graph with $E\ge I-M$ edges and at most
$\binom M2\le M^2/2$ crossings, giving
$E\le32^{1/3}N^{2/3}M^{2/3}$; combining with the planar case $E<4N$ and
$I\le E+M$ gives (A.3).  (The crossing lemma is the standard Ajtai–Chvátal–
Newborn–Szemerédi/Leighton bound; the weaker constant $1/64$ is all that is
used.)  No finite-field or direction-uniqueness input is hidden here: (A.3)
holds for arbitrary finite point and line sets in $\mathbb R^2$.

*Application.*  Use the scalar reduction (0.3)–(0.5).  Let
$\mathcal P=P_n$ (so $|\mathcal P|=N_n$) and let $\mathcal L$ be the union,
over $t\in\Lambda_n$, of the $k_t$ parallel lines of slope $-t$ containing the
points of $P_n$.  Lines of different slopes are distinct, so
$$
M_{\mathcal L}=\sum_{t\in\Lambda_n} k_t \le K_n\,|\Lambda_n|.
\tag{A.4}
$$
Each point of $P_n$ lies on exactly one line of each family $t$, hence
$$
I(\mathcal P,\mathcal L)=N_n\,|\Lambda_n|.
\tag{A.5}
$$
By (A.3)–(A.5),
$$
N_n|\Lambda_n|
\le 4\left(N_n^{2/3}(K_n|\Lambda_n|)^{2/3}+N_n+K_n|\Lambda_n|\right).
\tag{A.6}
$$
For large $n$ we have $|\Lambda_n|\to\infty$ and, since $h>1$,
$N_n/K_n\ge M_n^{h-1+o(1)}\to\infty$.  In particular
$N_n\ge32K_n$ and $|\Lambda_n|\ge32$ eventually, so
$4N_n\le N_n|\Lambda_n|/8$ and $4K_n|\Lambda_n|\le N_n|\Lambda_n|/8$.
Dropping the last two terms of (A.6) after this absorption gives
$$
\frac34 N_n|\Lambda_n|
\le 4N_n^{2/3}K_n^{2/3}|\Lambda_n|^{2/3},
$$
hence $(N_n|\Lambda_n|)^{1/3}\le (16/3)K_n^{2/3}$ and
$$
|\Lambda_n|\le \left(\frac{16}{3}\right)^3\frac{K_n^2}{N_n}
\le C_A\frac{K_n^2}{N_n}.
\tag{A.7}
$$
Since $|\Lambda_n|\asymp T_n^2$ (Lemma A.0: the number of reduced rationals of
height at most $T$ is at least $c_0T^2$ for large $T$, and removing the
bounded exceptional set changes this only by $O(1)$), we obtain
$T_n\le C_A' K_n/N_n^{1/2}$.  Substituting $N_n=M_n^{h+o(1)}$ and
$K_n\le M_n^{1+o(1)}$ proves (A.1); at $h=5/3$,
$1-h/2=1/6$. $\square$

**Corollary A.3 (quantitative total-defect lower bound).**  Define the total
projection defect of Round-11 m10 by
$\mathcal B(G)=\sum_{t\in\mathbb Q}\log\bigl(|G|/|P_t(G)|\bigr)$ (only
slopes with $|P_t(G)|<|G|$ contribute).  Under the outer caps (0.1) at
exponent $h>1$,
$$
\mathcal B(G_n)
\ge |\Lambda_n|\bigl((h-1)\log M_n-o(\log M_n)\bigr)
\ge c_0T_n^2(h-1)\log M_n\,(1-o(1)).
\tag{A.8}
$$
In particular $\mathcal B(G_n)/\log|G_n|\ge c_0T_n^2(h-1)/h\,(1-o(1))\to\infty$,
quantitatively recovering and refining Round-11 m10's divergence statement
(which was proved by a fixed-roster argument).  No upper bound on
$\mathcal B$ is asserted.

**Proof.**  For each $t\in\Lambda_n$, the uniform outer cap gives
$|P_t(G_n)|\le M_n^{1+o(1)}$, hence
$\log(|G_n|/|P_t(G_n)|)\ge(h-1+o(1))\log M_n$.  Summing over the
$|\Lambda_n|\asymp T_n^2$ distinct slopes and using $|G_n|=M_n^{h+o(1)}$
gives (A.8). $\square$

**Lemma A.0 (height count).**  There is an absolute $c_0>0$ such that
$|\{t\in\mathbb Q:\operatorname{ht}(t)\le T\}|\ge c_0T^2$ for all large $T$.
For example, counting coprime pairs $(p,q)\in[1,T]^2$ gives
$\sum_{d\le T}\mu(d)\lfloor T/d\rfloor^2=(6/\pi^2)T^2+O(T\log T)$; adjoining
signs gives the same order.  This is the standard primitive lattice-point
count.

**Remark A.2 (what is and is not sharp; reconciliation with m6/d13).**
(a) The ST inequality (A.3) is sharp for unrestricted point sets: a full
$m\times m$ grid with directions of height at most $H$ has $N=m^2$,
$|\Lambda|\asymp H^2$, $K\asymp mH$, so $|\Lambda|\asymp K^2/N$.
(b) The plain grid violates direction uniqueness (many points share the
$\delta$-coordinate).  Our finite controls below show that the raw
constant-$1$ bound $|\Lambda|\le K^2/N$ is false: for the $K=8,N=34$ graph,
$L=3$ while $K^2/N=64/34<2$.  Constants are therefore necessary.  However,
the **exponent** $2-h$ is order-sharp already on direction-unique source
graphs: m6/d13 (board findings f11, f16, f23) gives the sheared grid
$G_{L,K,E}=\{(a,d)=(y,x+y/E):1\le x,y\le L\}$ with $E>L+K$, whose
directions are pairwise distinct, and for the $\Theta(K^2)$ slopes
$t_\lambda=1/(\lambda-1/E)$ ($\lambda=p/q$ reduced, $p+q\le K$) one has
$|P_{t_\lambda}(G)|\le K(L-1)+1=:M$.  With $N=L^2$ this yields
$|\Lambda|=\Theta(K^2)=\Theta(M^2/N)$.  We replay a small instance of this
sheared grid exactly in `verify_graphs.py` and record the attribution; it
shows no better general roster exponent follows from the graph caps alone.
(c) Theorem A is an upper bound on the height roster.  It does not by itself
improve the joint entropy cap.  It does show that a full-premise adverse
sequence at $h$ cannot have a roster whose height grows faster than
$M^{(2-h)/2+o(1)}$; in particular at $h=5/3$ the outer height is at most
$M^{1/6+o(1)}$.
(d) **Independent concurrent confirmation.**  m6/d13 (Kimi) independently
proved the same dual-pencil ST bound $m\le512M^2/N$ and the same height
exponent in board findings f9/f23 (`HIGH_DEFECT_INCIDENCE.md`), with the
sheared-grid sharpness of (b).  Our Theorem A was derived independently in
this lane; the two statements agree.  The unique content of the present
artifact beyond that overlap is Theorems B, B′, C, D and Corollary A.3.

---

## 3. Theorem B (algebraic-curve cover degree lower bound)

Let $C=C_1\cup\cdots\cup C_r\subset\mathbb A^2_{\mathbb Q}$ be a finite union
of algebraic curves, each $C_i$ defined by a nonzero squarefree polynomial
$F_i\in\mathbb Q[x,y]$ of total degree $d_i$.  Put
$D:=\sum_{i=1}^r d_i$ (total degree, with multiplicity if curves share
components).  A **line component** of $C$ is a line contained in some $C_i$;
a degree-$D$ curve union has at most $D$ distinct line components (each is a
degree-$1$ factor of some $F_i$).

**Theorem B (finite form).**  Let $G$ be a finite direction-unique scalar
graph with $N$ points and let $\Lambda$ be a set of $L\ge2$ distinct rational
slopes such that $|P_t(G)|\le K$ for all $t\in\Lambda$.  Suppose
$G\subset C(\mathbb Q)$ for a curve union $C$ of total degree $D$.  If
$D K<N$, then
$$
\left(1-\frac{DK}{N}\right)^2\le \frac1L+\frac{D^2}{L^2N}.
\tag{B.1}
$$
Consequently, along any sequence with $L\to\infty$ and direction-unique
graphs satisfying the caps ($K$ arbitrary as long as $N\le K^2$, which holds
by Lemma 1(2)), one has
$$
D\ge (1-o(1))\,\frac{N}{K}.
\tag{B.2}
$$

**Asymptotic corollary.**  On an outer-extremal sequence (0.1) at exponent
$h>1$ with $K_n\le M_n^{1+o(1)}$ and $N_n=M_n^{h+o(1)}$, any algebraic curve
union of total degree $D_n$ covering the scalar graph $P_n$ must satisfy
$$
D_n\ge M_n^{\,h-1-o(1)} .
\tag{B.3}
$$
In particular no bounded-degree algebraic curve union, no union of
$M_n^{o(1)}$ lines/low-degree curves, and no family of total degree
$\le M_n^{h-1-\varepsilon}$ can contain an outer-extremal sequence at
exponent $h>1$.  At $h=5/3$, the required total degree is at least
$M_n^{2/3-o(1)}$.

**Proof.**  For $t\in\Lambda$, let $c_t$ be the number of distinct line
components of $C$ of slope $-t$, and let $S_t\subset G$ be the set of points
of $G$ lying on at least one of those $c_t$ lines.  Put
$p:=1-DK/N$ and assume $p>0$ (otherwise $D\ge N/K$ and (B.2) is immediate).

Fix $t\in\Lambda$.  Every line of slope $-t$ that is not a component line of
$C$ meets each $F_i=0$ in at most $d_i$ points: substituting the line equation
into $F_i$ gives a univariate polynomial of degree at most $d_i$, which is not
identically zero unless the line is a component.  Hence each such line contains
at most $D=\sum d_i$ points of $G$.  The $c_t$ component lines account for at
most $|S_t|$ points; the remaining $N-|S_t|$ points lie on non-component lines
of size at most $D$.  Therefore
$$
|P_t(G)|\ge c_t+\frac{N-|S_t|}{D}\ge \frac{N-|S_t|}{D},
$$
and the cap $|P_t(G)|\le K$ gives
$$
|S_t|\ge N-DK=pN
\qquad\text{for every }t\in\Lambda.
\tag{B.4}
$$
In particular, if $c_t=0$, then $S_t=\varnothing$ contradicts (B.4) (when
$p>0$); so every capped slope in $\Lambda$ must have a component line when
$D<N/K$.

Now let $r_g:=\#\{t\in\Lambda:g\in S_t\}$ for $g\in G$.  By (B.4),
$$
\sum_{g\in G} r_g=\sum_{t\in\Lambda}|S_t|\ge LpN.
\tag{B.5}
$$
For two distinct slopes $t\ne t'$, a point of $S_t\cap S_{t'}$ is an
intersection of a line component of slope $-t$ and one of slope $-t'$;
distinct-direction lines meet in at most one point, so
$|S_t\cap S_{t'}|\le c_t c_{t'}$.  Hence
$$
\sum_{g\in G} r_g^2
=\sum_{t\in\Lambda}|S_t|+2\sum_{t<t'}|S_t\cap S_{t'}|
\le LN+2\sum_{t<t'}c_t c_{t'}
\le LN+\Bigl(\sum_{t\in\Lambda}c_t\Bigr)^2
\le LN+D^2,
\tag{B.6}
$$
because the total number $\sum_t c_t$ of distinct line components of $C$ is at
most $D$.  By Cauchy–Schwarz,
$$
(LpN)^2\le N\sum_{g\in G}r_g^2\le N(LN+D^2),
$$
which is (B.1).  If $D\le(1-\varepsilon)N/K$ for a fixed $\varepsilon>0$,
then $p\ge\varepsilon$; moreover $N\le K^2$ by Lemma 1(2) and
$D\le N/K$, so $D^2/(L^2N)\le N/(K^2L^2)\le 1/L^2$.  The right side of
(B.1) is at most $1/L+1/L^2\to0$, contradicting $p^2\ge\varepsilon^2$.  Thus
$D\ge(1-\varepsilon)N/K$ eventually for every fixed $\varepsilon>0$, which
is (B.2). $\square$

**Corollary B.1 (explicit finite curve-degree bound).**  In the setting of
Theorem B with $L\ge2$ capped slopes, one has
$$
D\ \ge\ \frac{N}{K}\left(1-\sqrt{\frac1L+\frac1{L^2}}\right).
\tag{B.2′}
$$
Indeed, if $D\le N/K$ then $D^2/(L^2N)\le N/(K^2L^2)\le1/L^2$ by Lemma
1(2), so (B.1) gives $1-DK/N\le\sqrt{1/L+1/L^2}$; if $D>N/K$ the bound is
trivial.  Thus the deficit from the asymptotic factor $1$ is at most
$O(L^{-1/2})$.

**Theorem B′ (rational parametrization form).**  Let
$\gamma:\mathbb Q\dashrightarrow V\times V$, $\lambda\mapsto(a(\lambda),d(\lambda))$
be a rational parametrization whose scalar coordinate functions, after
clearing denominators with a common denominator $R(\lambda)$,
$$
\alpha(\lambda)=\ell(a(\lambda))=\frac{A(\lambda)}{R(\lambda)},\qquad
\delta(\lambda)=\ell(d(\lambda))=\frac{C(\lambda)}{R(\lambda)},
$$
satisfy $\deg A,\deg C,\deg R\le D_{\rm par}$.  (If the ambient dimension
is $m$ and each coordinate has numerator and denominator of degree at most
$D$, one may take $D_{\rm par}\le mD$ by multiplying denominators.)  Let
$G$ be a finite subset of the image with distinct directions.  Then for all
but at most one rational slope $t$, the rational function
$\alpha(\lambda)+t\delta(\lambda)$ is nonconstant, and every value has at
most $D_{\rm par}$ preimages in the parameter domain; hence
$$
|P_t(G)|\ge \frac{|G|}{D_{\rm par}}
\quad\text{for all but at most one }t\in\mathbb Q.
\tag{B.7}
$$
Consequently, if $|P_t(G)|\le K$ for at least two distinct rational slopes
(or for one non-exceptional slope), then $D_{\rm par}\ge |G|/K$.  Along an
outer-extremal sequence with $N=M^{h+o(1)}$ and $K\le M^{1+o(1)}$, any such
rational base-map parametrization must have degree
$D_{\rm par}\ge M^{h-1-o(1)}$.

**Proof.**  The equation $\alpha(\lambda)+t\delta(\lambda)-y=0$ becomes
$A(\lambda)+tC(\lambda)-yR(\lambda)=0$, a polynomial equation of degree at
most $D_{\rm par}$ in $\lambda$.  If $\alpha+t\delta$ is nonconstant, the
polynomial is not identically zero for every $y$; each $y$ has at most
$D_{\rm par}$ roots.  The function $\alpha+t\delta$ can be constant for at
most one $t$: if it is constant for $t\ne t'$, then
$(t-t')\delta(\lambda)$ is constant on the parameter domain, so $\delta$ is
constant, giving at most one direction, a contradiction unless the graph has
one line (trivial).  This proves (B.7). $\square$

*Remarks.*  (i) Theorem B′ is strictly about 1-parameter rational base maps;
it does not cover multi-parameter families such as the Round-11 m2 locus
(which was excluded separately by m3) or high-defect nonparametrized graphs.
(ii) Over $\mathbb Q$, the counting bound (B.7) is necessary but not
sufficient: a degree-$2$ polynomial $a(d)=d^2$ on $D=\{\pm1,\dots,\pm K\}$
has $|P_0|=K=N/2$ exactly, but generic projections are injective; the
rational reciprocal $a(d)=1/d$ on divisors of $60$ attains equality
$|P_{1/60}|=N/2$ (see §5).  Arithmetic splitting of fibers is a separate
obstruction.

---

## 4. Theorem C (interpolation-degree lower bound for every scalar graph)

Every finite direction-unique scalar graph $G=\{(\delta_g,\alpha_g)\}_{g\in G}$
with $N$ points has a unique interpolating polynomial
$A_G(x)\in\mathbb Q[x]$ of degree at most $N-1$ such that
$A_G(\delta_g)=\alpha_g$ for all $g$.  Put $d(G):=\deg A_G$ (with
$d(G)=0$ for constant $A_G$).

**Theorem C (finite form).**
1. If $d(G)\ge2$, then for every rational slope $t$ and every fiber value $y$,
   the equation $A_G(x)+tx=y$ has at most $d(G)$ solutions among the
   $\delta_g$; hence
   $$
   |P_t(G)|\ge \frac{N}{d(G)}\qquad\text{for every }t\in\mathbb Q.
   \tag{C.1}
   $$
   In particular, if $|P_t(G)|\le K$ for one rational slope $t$, then
   $d(G)\ge N/K$.
2. If $d(G)\le1$ (the graph is contained in an affine line), then
   $|P_t(G)|=1$ for at most one slope $t$, and $|P_t(G)|=N$ for every other
   rational slope.  Hence a cap $|P_t(G)|\le K<N$ can hold at at most one
   slope; on an outer roster with at least two available slopes such a graph
   is excluded, and in that case also $d(G)\ge N/K$.

Consequently, along an outer-extremal sequence (0.1) at exponent $h>1$,
$$
\deg A_{G_n}\ge \frac{N_n}{K_n}\ge M_n^{h-1-o(1)}.
\tag{C.2}
$$
At $h=5/3$, every surviving nonlinear rational base map must have
interpolating-polynomial degree at least $M_n^{2/3-o(1)}$.

**Proof.**  For (1), $A_G(x)+tx-y$ is a nonzero polynomial in $x$ of degree
$d(G)\ge2$ (its leading coefficient is that of $A_G$, since $tx$ has degree
$1<d(G)$), so it has at most $d(G)$ roots.  For (2), if $A_G(x)=c+s x$, then
for $t=-s$ the projection is identically $c$ (one value), while for $t\ne-s$
the map $x\mapsto c+(s+t)x$ is injective on the distinct $\delta_g$. $\square$

**Sharpness.**  $G=\{(d^2,d):d=\pm1,\dots,\pm6\}$ has $N=12$, $d(G)=2$,
$|P_0(G)|=6=N/2$, so (C.1) is sharp with $K=N/d$.  The reciprocal graph
$a(d)=1/d$ on divisors of $60$ has $N=12$, minimal curve degree $2$, and
$|P_{1/60}|=6$ (again equality $N/D$), while its interpolation degree is
$11=N-1$; this shows why the algebraic curve degree of Theorem B, not the
interpolation degree alone, is the sharp invariant for rational curves.

---

## 5. Theorem D (new exact three-slope nonlinear rational base maps)

We exhibit two finite direction-unique rational graphs of the nonlinear
base-map form $G=\{(a_d,d)\}$ with three projections of equal size $K$ and
$|G|/K^{5/3}$ strictly above the Round-11 $62/12$ record.  They are **not**
full-premise adverse sequences: their outer projections at other slopes are
large (exact values below), and their chain saturation scalars fail.

### 5.1 Primary record: $K=8$, $N=34$

Take
$$
\begin{aligned}
X&=\{17,21,23,35,39,43,55,61\},\\
Y&=\{25,27,33,35,36,38,44,46\},\\
Z&=\{11,15,27,31,33,37,49,53\}.
\end{aligned}
$$
For every nonzero difference $d=y-x$ arising from $x\in X,y\in Y$ with
$2y-x\in Z$, choose one witnessing pair and set the line
$(a,d)=(x,y-x)$.  This gives $|G|=34$ lines with pairwise distinct nonzero
directions and exact projections
$$
P_0(G)=X,\qquad P_1(G)=Y,\qquad P_2(G)=Z,\qquad
|P_0|=|P_1|=|P_2|=8.
$$
The exact exponent is
$$
\frac{\log|G|}{\log 8}
=\log_8 34 = 1.695820947083\ldots
>
\frac53=1.6666\ldots
>
\alpha=1.67513087\ldots .
\tag{D.1}
$$
The full witness table is in `out/verify_graphs.out` (`K8_N34.witnesses`).
Exact outside projections are
$$
|P_3|=30,\quad |P_{-1}|=29,\quad |P_{1/2}|=31,\quad
|P_{2/3}|=34,\quad |P_{3/2}|=29,\quad |P_{-1/2}|=34,
$$
so every tested outside slope fails the outer cap $K=8$.
The maximum collinearity is $8$; the interpolating degree is $33=N-1$; the
minimal plane algebraic curve degree is $6$ (certified by full rank modulo
$1000003$ for degrees $1,\dots,5$ and an explicit degree-$6$ vanishing
polynomial), and $6\cdot8\ge34$ satisfies Theorem B.

Cartesian powers $G^{\times m}$ in $V=\mathbb Q^m$ have distinct nonzero
tuple directions, $|G^{\times m}|=34^m$, $|P_t(G^{\times m})|=|P_t(G)|^m$,
so the **asymptotic three-slope rational exponent** of this base map is at
least $\log_8 34=1.6958209\ldots$ (and at most $2$ by Lemma 1(2)).
This strictly improves Round-11 m7's $62/12$ exponent
$\log_{12}62=1.6608810\ldots$ and refutes any three-slope bound of the form
$|G|\le C(\max_{t\in\{0,1,2\}}|P_t(G)|)^{5/3}$ (or any exponent
$<\log_8 34$).  It does not refute the Round-12 target because the full
outer roster fails at slopes $3,-1,1/2,2/3$ as shown.

### 5.2 Secondary record: $K=6$, $N=20$

With
$$
X=\{2,10,14,16,20,28\},\quad
Y=\{9,11,15,18,22,24\},\quad
Z=\{2,8,16,20,28,34\},
$$
the same construction gives $N=20$ lines, distinct nonzero directions,
$|P_0|=|P_1|=|P_2|=6$, and
$$
\log_6 20 = 1.671950016\ldots>\frac53.
$$
Exact outside sizes: $|P_3|=|P_{-1}|=|P_{2/3}|=|P_{-1/2}|=20$,
$|P_{1/2}|=|P_{3/2}|=16$; maximum collinearity $4$; interpolation degree
$19=N-1$; minimal curve degree $5$ with $5\cdot6\ge20$.

### 5.3 Exact replay of the Round-11 $62/12$ control

The archived m7 sets
$X=\{9,23,25,57,59,67,69,79,83,113,127,129\}$,
$Y=\{35,40,57,62,63,64,65,69,70,86,87,92\}$,
$Z=\{1,11,13,45,47,55,57,61,71,105,115,117\}$
give exactly $62$ lines with $|P_0|=|P_1|=|P_2|=12$,
$|P_3|=|P_{-1}|=61$, $|P_{1/2}|=58$, $|P_{2/3}|=59$, interpolation degree
$61$, minimal curve degree $10$, reproducing the Round-11 record.

---

## 6. Combined obligations for a surviving nonlinear rational base map

Assume an exact full-premise adverse sequence exists in the surviving regime
(original direction-unique rational graph, genuine sampled three-line chain,
all $\mathrm{Sat}(h)$ premises, moving rational heights and global
$q$-maximality, legal middle support, full-$J$ genuine posterior weights).
Then our results force simultaneously:

1. **Height-roster bound (Theorem A).**
   $$T_n\le C M_n^{(2-h)/2+o(1)};$$
   at $h=5/3$, $T_n\le C M_n^{1/6+o(1)}$.
2. **Algebraic-complexity lower bound (Theorem B).**  The scalar direction–
   intercept graph cannot be covered by algebraic curves of total degree
   $D_n\le M_n^{h-1-\varepsilon}$; in particular bounded-degree rational base
   maps, finite unions of bounded-degree curves, and rational
   parametrizations of degree $M_n^{o(1)}$ are excluded.  At $h=5/3$ one
   needs $D_n\ge M_n^{2/3-o(1)}$.
3. **Interpolation-degree lower bound (Theorem C).**
   $\deg A_{G_n}\ge N_n/K_n\ge M_n^{h-1-o(1)}$; at $h=5/3$,
   $\deg A_{G_n}\ge M_n^{2/3-o(1)}$.
4. **Three-slope insufficiency.**  Any argument using only three rational
   projections is refuted by Theorem D's $K=8,N=34$ example with exponent
   $1.6958209\ldots>5/3>\alpha$; in particular a three-slope exponent
   bound below $\log_8 34$ is false.  The full moving-height outer roster
   (or at least more than three slopes with genuine caps) must enter.

These conditions are strictly narrower than the Round-11 frontier
(high-defect non-algebraic graphs).  They do **not** prove the joint cap
$H(Z_r,W_r)/\log M\le h+(2h-2)/h+o(1)$ and do **not** construct a full-premise
adverse sequence; the remaining task is unchanged in logical direction: use
the full outer roster, moving $q$-maximality, legal middle support and full-$J$
weights to rule out the high-degree nonlinear regime satisfying 1–4, or
construct such a sequence.

---

## 7. Dependency leaves, controls, and non-claims

**Dependency leaves.**
- L1: definition of the original direction-unique rational graph, $P_t$, and
  the genuine walk law (Davis `strict.md` §1–2; Round-11/12 cards).
- L2: the outer-extremal sequence hypotheses (0.1) (Davis `strict.md` (3);
  Round-12 $\mathrm{Sat}(h)$ outer-roster part).
- L3: Szemerédi–Trotter incidence theorem (A.3), with $C_{\rm ST}=4$ from the
  standard crossing-lemma proof (cited in Theorem A).
- L4: univariate polynomial root bound and Bézout line–curve intersection
  bound (elementary substitution, Theorem B).
- L5: standard primitive lattice-point count $\Theta(T^2)$ for rationals of
  bounded height (Lemma A.0).
- L6: elementary Cauchy–Schwarz and finite linear algebra (exact rank and
  nullspace over $\mathbb Q$, certified modulo the prime $1000003$ for
  full-rank lower bounds).
- L7 (acknowledgement, not a dependency of Theorems B–D): the ST roster
  bound of Theorem A and the sheared-grid sharpness are independently
  established in m6/d13 (`HIGH_DEFECT_INCIDENCE.md`, board f9/f11/f16/f23);
  our finite replay of the sheared grid is in `verify_graphs.py`.

**Exact controls (all in `out/`).**
- `verify_graphs.py` / `out/verify_graphs.out`: direction uniqueness, exact
  projection cardinalities, incidence counts, exact integer ST checks,
  interpolation degrees, minimal curve degrees (modular full-rank
  certificates plus explicit vanishing polynomials), rational sharpness,
  affine hostile control, grid hostile control (drops direction uniqueness),
  and a 26,775-graph exhaustive hostile search over small scalar graphs with
  zero violations of the interpolation-degree lemma and ST inequality.
- `verify_chain.py` / `out/verify_chain.out`: exact genuine-walk and legal
  middle-support enumeration on W5 (5 lines, 10 walks) and the new K=8,N=34
  graph (700 walks); exact symbolic entropy identities
  $I(Z;Y)=K+H(Y)-H(W)$ and $I(Z;U\mid W)=H(Z)+H(U)-H(A)-K$ in the
  $\mathbb Q$-span of $\{\log_2 p\}$; exact full-$J$ controls
  $T_r\le T_r^{(J)}\le B^2T_r$ and
  $\frac14\mathbb E[1/L]\le T_r^{(J)}\le4\mathbb E[1/L]$; exact
  $T_r^2\le\mathbb E\mathcal C\le T_r$; certified sign
  $T_r\ge2^{-H(U\mid O_r)}$; multi-slope collision disjointness and the
  $r\ne u$ polarity check; exact rational collision-polarity control.

**What is not claimed.**
- No proof of the uniform joint cap, no full-premise adverse sequence, no
  Green-37 closure, no Davis/Green–Ruzsa transport, no Lean formalization.
- No use or revision of Round-10 false identities, no output-only substitution,
  no unweighted collision shortcut, no finite-trend asymptotic inference.
- No claim that the algebraic curve degree bound is sufficient over $\mathbb Q$;
  arithmetic splitting of fibers remains open.
- No claim that the ST barrier is sharp for direction-unique graphs; the grid
  only shows sharpness for unrestricted point sets and the necessity of
  constants.
