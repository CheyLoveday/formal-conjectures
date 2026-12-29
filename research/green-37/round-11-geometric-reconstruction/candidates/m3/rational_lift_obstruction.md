# Rational-lift obstruction for the nonlinear saturated-chain family (m2 locus) and the sharp 3-slope rational box

Author: member `m3` (Flash 3), swarm `smy7zdvbv`, direction `d4`.
Attempt: `um-f70fa042aee60627e699037b7de4afe45374bad28528d0437dde78a48cb59941`.

## 0. Status, source population, and nonclaims

This is a bounded exact obstruction and sharp reconstruction, not a proof of the
Round-11 uniform joint cap, not a proof of Green 37, and not a full-premise
adverse sequence.

* **Source population.** The characteristic-free algebraic locus of the Round-10
  primary `m2` nonlinear finite-field family (`candidates/m2/adversary_residual.md`),
  its rational/integer boxes (including growing height boxes), and arbitrary
  finite subsets of that locus over any field of characteristic $\ne 2$.
* **What is proved.** (i) The locus has exactly three exceptional slopes
  $t\in\{0,1,2\}$ in *every* characteristic $\ne2$; for $t\notin\{0,1,2\}$ the
  projection $P_t$ is injective on the entire parameter space, hence on every
  subset. (ii) Therefore no sequence of subsets of the locus (any boxes, any
  growing heights, any cardinalities) can be extremal at exponent $h>1$ on an
  unbounded rational height roster with bounded exceptional set. In particular
  **every rational lift that stays in the m2 algebraic locus is impossible**,
  and even in $\mathbb F_p$ adding any fourth slope collapses the exponent to
  $1$. (iii) The balanced rational box $l\in[0,L^2]$, $m,n,a,b\in[0,L]$ is a
  genuine direction-unique rational graph with exact projection cardinalities
  $|G|\asymp L^6$, $|P_0|,|P_1|,|P_2|\asymp L^4$: it attains exponent
  $3/2+o(1)$ on the 3-slope roster $\{0,1,2\}$ and maximises the 3-slope height
  among all rectangular boxes of the locus, but any roster containing one slope
  $t\notin\{0,1,2\}$ gives exponent exactly $1$. Thus the unbounded growth of
  the slope roster (height $T\to\infty$) is essential; a bounded finite slope
  set cannot exclude exponent $3/2$ even rationally. (iv) Over $\mathbb Q$ the
  naive $p$-box lift also loses the finite-field $P_1$ saturation by an
  archimedean height effect ($|P_1|\asymp p^4$ instead of $p^3$); exact
  cardinalities and genuine-chain entropy diagnostics are recorded. (v) The
  same generic-injectivity collapse holds for every rank-$r$ linear-pencil
  parameterization $P_t(\lambda)=(A+tD)\lambda$: all but at most $r$ slopes
  have injective projections (Theorem 1').
* **What is not claimed.** Nothing here rules out a rational adverse sequence
  that leaves the m2 algebraic locus, nor a sequence of other algebraic
  families, nor does it prove $SD(1)$ or the Round-11 joint/reverse cap. The
  first missing implication is stated in Section 6.

All exact identities below are proved for every field $K$ with $2\in K^\times$
(so in particular for $K=\mathbb Q$ and $K=\mathbb F_p$, $p$ odd). Exact finite
checks are in `work/locus_symbolic.py`, `work/box_projection_formulas.py`,
`work/rational_box_checks.py`, with saved outputs listed in `CHECKS.md`.

## 1. The m2 algebraic locus over an arbitrary field

Let $K$ be a field with $2\neq0$. On the parameter space $\Lambda=K^5$ with
coordinates $\lambda=(l,m,n,a,b)$ define the intercept and direction vectors in
$K^5$ by
$$
P_0(\lambda)=(0,0,l,m,n),\qquad
d(\lambda)=\bigl(a,\;b,\;-\tfrac12 l+am+bn,\;-m,\;-n\bigr),
$$
and the line $g_\lambda=(P_0(\lambda),d(\lambda))$ with
$P_t(g_\lambda)=P_0(\lambda)+t\,d(\lambda)$.  This is exactly the defining
formula of Round-10 primary `m2` with $\mathbb F_p$ replaced by $K$.

**Theorem 1 (char-free injectivity dichotomy).**
1. *(Direction uniqueness.)* The map $\lambda\mapsto d(\lambda)$ is injective on
   $\Lambda$: from $d$ one recovers $a=d_1$, $b=d_2$, $m=-d_4$, $n=-d_5$ and
   $l=2(am+bn-d_3)$. Consequently the lines $g_\lambda$ are pairwise
   direction-distinct.
2. *Closed form.* For every $t\in K$,
   $$
   P_t(\lambda)=\bigl(ta,\;tb,\;(1-\tfrac t2)l+t(am+bn),\;(1-t)m,\;(1-t)n\bigr).
   $$
3. *Generic injectivity.* If $t\in K\setminus\{0,1,2\}$, then
   $\lambda\mapsto P_t(\lambda)$ is injective on all of $\Lambda$. An explicit
   inverse is
   $$
   a=\frac{(P_t)_1}{t},\quad b=\frac{(P_t)_2}{t},\quad
   m=\frac{(P_t)_4}{1-t},\quad n=\frac{(P_t)_5}{1-t},\quad
   l=\frac{(P_t)_3-t(am+bn)}{1-t/2}.
   $$
4. *Exceptional fibres.*
   * $t=0$: $P_0(\lambda)=P_0(\lambda')$ iff $(l,m,n)=(l',m',n')$
     (the fibre is an affine $2$-plane in $(a,b)$);
   * $t=1$: $P_1(\lambda)=P_1(\lambda')$ iff $a=a'$, $b=b'$ and
     $l+2am+2bn=l'+2a'm'+2b'n'$ (for fixed $(a,b)$ the fibre is the affine
     $2$-plane $l=2(w-am-bn)$ in $(m,n)$);
   * $t=2$: $P_2(\lambda)=P_2(\lambda')$ iff $(a,b,m,n)=(a',b',m',n')$
     (the fibre is the affine line in $l$).
5. *No other special slopes.* For every finite subset $S\subset\Lambda$ and
   every $t\in K\setminus\{0,1,2\}$ one has $|P_t(S)|=|S|$.

*Proof.* (1), (2) are direct substitution. (3): $t\ne0$ gives $(a,b)$ from
coordinates $1,2$; $t\ne1$ gives $(m,n)$ from $4,5$; $t\ne2$ gives $l$ from
coordinate $3$ because $1-t/2\ne0$. (4): immediate from (2). (5): injectivity
of $P_t$ on $\Lambda$ restricts to injectivity on $S$, and $|P_t(S)|\le|S|$
always. $\square$

The symbolic verifications of (1)-(4) are in `work/locus_symbolic.py`
(`ALL SYMBOLIC CHECKS PASSED`).

**Corollary 1.1 (one extra slope destroys the m2 excess).**
Let $S\subset\Lambda$ be finite with $|S|\ge2$ and let $R\subset K$ be a slope
roster.
* If $R\not\subseteq\{0,1,2\}$ (i.e. $R$ contains some $t\notin\{0,1,2\}$),
  then $\max_{t\in R}|P_t(S)|=|S|$, so
  $\log|S|/\log\max_{t\in R}|P_t(S)|=1$.
* In particular, for $m2$'s finite-field family ($K=\mathbb F_p$, $S$ the full
  $p^5$ parameter set, $R=\{0,1,2\}$), the exponent is
  $\log(p^5)/\log(p^3)=5/3$; but for every $t\notin\{0,1,2\}$,
  $|P_t(S)|=p^5$, and on the roster $\{0,1,2,t\}$ the exponent is exactly $1$.
  (This extends the Round-10 shadow-m5 observation to arbitrary subsets and to
  rational/growing boxes.)

**Corollary 1.2 (exclusion of the entire rational-lift adverse regime inside
the locus).**
Let $K=\mathbb Q$. Let $S_i\subset\Lambda$ be any finite subsets (boxes,
arbitrary subsets, growing heights, arbitrary cardinalities). Suppose there
are scales $M_i\to\infty$, height bounds $T_i\to\infty$, sets $F_i\subset\mathbb Q$
of cardinality $|F_i|\le J$ (fixed $J$), and $h>1$ such that
$$
|S_i|\ge M_i^{\,h-o(1)},\qquad
|P_t(S_i)|\le M_i^{\,1+o(1)}\quad
\text{uniformly for } t\in\mathbb Q\setminus F_i,\ \operatorname{ht}(t)\le T_i .
$$
Then a contradiction follows. Indeed, for all large $i$ there is an integer
$t_i\notin\{0,1,2\}\cup F_i$ with $1\le t_i\le T_i$ (because at most $J+3$
integers are excluded and $T_i\to\infty$). Theorem 1(5) gives
$|P_{t_i}(S_i)|=|S_i|$, while the outer cap gives
$|P_{t_i}(S_i)|\le M_i^{1+o(1)}$; hence
$\log|S_i|\le(1+o(1))\log M_i$, contradicting
$\log|S_i|\ge(h-o(1))\log M_i$ with $h>1$.

Thus **no sequence of graphs contained in the m2 algebraic locus over $\mathbb Q$
(any boxes or subsets, no height restriction) can be an extremal sequence at
any exponent $h>1$ once the tested slope roster has unbounded rational height
and boundedly many exceptions.** Rational lifting of the m2 locus cannot
repair the failed outer cap; the obstruction is characteristic-free and
algebraic, not a finite-field artifact.

*Remarks.* (a) The result is invariant under invertible affine changes of the
ambient $K^5$: $P_t$ is carried to $L(P_t)+c$, and injectivity of every $P_t$
is preserved. (b) Applying a non-invertible linear functional can only reduce
image cardinalities; it is a different graph. The theorem concerns graphs
presented by the m2 formulas (or injective linear images of them). (c) A
nonlinear reparameterization of the locus that collapses all $P_t$ is not
covered; that is outside the stated algebraic object and is discussed as the
first missing implication in Section 6.

**Theorem 1' (linear-pencil parameterizations).** Let $r\le m$ and let
$A,D\in\mathbb Q^{m\times r}$ with $\operatorname{rank}D=r$. Put
$g_\lambda=(A\lambda,D\lambda)$ for $\lambda\in\mathbb Q^r$, so that
$P_t(g_\lambda)=(A+tD)\lambda$. Then:
1. $\lambda\mapsto D\lambda$ is injective on $\mathbb Q^r$, so the family is
   direction-unique.
2. Choose $r$ rows $I$ with $\det(D_{I,\cdot})\ne0$. The polynomial
   $q(t)=\det((A+tD)_{I,\cdot})$ has degree $\le r$ and nonzero leading
   coefficient $\det(D_{I,\cdot})$, hence has at most $r$ roots in $\mathbb Q$.
   For every $t\in\mathbb Q$ with $q(t)\ne0$, the map $A+tD:\mathbb Q^r\to
   \mathbb Q^m$ is injective, hence $P_t$ is injective on all of $\mathbb Q^r$
   and $|P_t(S)|=|S|$ for every subset $S$.
3. Consequently any sequence of finite subsets of a rank-$r$ linear pencil
   parameterization has exponent $1$ on any rational slope roster containing
   at least one slope outside the at-most-$r$ exceptional roots. Such a
   sequence cannot be outer-extremal at any $h>1$ on an unbounded height roster
   with boundedly many exceptions.
The exact symbolic check is `work/linear_pencil_check.py` (rank-$2$ and
rank-$3$ pencils; a true rank drop at $t=1$ is verified and injectivity on a box
is verified at all other tested rational slopes).

*Remark (why the bounded-degree polynomial generalization needs a fibre-degree
bound).* Injectivity of the direction map alone does not imply injectivity of
$P_t$ for nonlinear parameterizations. On $(x,y,s)\in\mathbb Q^3$ put
$\Phi_t(x,y,s)=(x,\,y(t-y),\,s(t-s),\,tx)=\alpha+t\delta$ with
$\delta(x,y,s)=(0,y,s,x)$, which is injective on $\mathbb Q^3$; yet for every
$t$ and generic $(x,y,s)$ the distinct points $(x,y,s)$ and $(x,t-y,s)$ (and
the independent $s\leftrightarrow t-s$ variants) have the same $\Phi_t$.
So a general degree-$D$ statement would need to account for the generic fibre
degree (here $4$, a constant factor leaving the exponent at $1$), not merely
direction injectivity. No general bounded-degree theorem is claimed here.

## 2. The balanced rational box and the sharp 3-slope exponent $3/2$

For integers $H,L\ge1$ let
$$
S_{H,L}=\{0,\dots,H\}\times\{0,\dots,L\}^4\subset\mathbb Z^5
\quad(\lambda=(l,m,n,a,b)).
$$
Let $G_{H,L}=\{g_\lambda:\lambda\in S_{H,L}\}$ (over $\mathbb Q$).

**Theorem 2 (exact rectangular-box cardinalities).**
1. $|S_{H,L}|=(H+1)(L+1)^4$.
2. $|P_0(S_{H,L})|=(H+1)(L+1)^2$ and $|P_2(S_{H,L})|=(L+1)^4$.
3. $(H+1)(L+1)^2\le |P_1(S_{H,L})| \le (L+1)^2(H+1+2L^2)$.
4. If $H\ge 2L$ then equality holds:
   $|P_1(S_{H,L})|=(L+1)^2(H+1+2L^2)$.
5. For every $t\in\mathbb Q\setminus\{0,1,2\}$,
   $|P_t(S_{H,L})|=|S_{H,L}|$.

*Proof.* (1), (2) are immediate: $P_0$ reads $(l,m,n)$; $P_2$ reads
$(a,b,m,n)$ and determines the third coordinate; $P_1$ reads $(a,b)$ and
$w=l/2+am+bn$. For (3), fix $(a,b)$: the number of distinct values of
$w$ is at most the number of half-integers in
$[0,H/2+(a+b)L]$, namely $H+2(a+b)L+1$, and at least $H+1$ (take $m=n=0$).
Summing over $(a,b)\in\{0,\dots,L\}^2$ and using
$\sum_{a,b=0}^L(a+b)=L(L+1)^2$ gives (3).
For (4), assume $H\ge2L$. For fixed $(a,b)$ put
$T=\{am+bn:0\le m,n\le L\}\subset\mathbb Z$. Consecutive elements of $T$
differ by at most $L$ (each fixed-$m$ block has step $b\le L$, and the block
starts $am$ move by $a\le L$); since $H/2\ge L$, the half-integer intervals
$s+\{0,\tfrac12,\dots,\tfrac H2\}$ ($s\in T$) overlap on the half-integer
grid, so their union is every half-integer from $0$ to $H/2+(a+b)L$. Hence
the image size for fixed $(a,b)$ is exactly $H+2(a+b)L+1$, and summing gives
(4). (5) is Theorem 1(5). $\square$

**Corollary 2.1 (balanced box attains $3/2$ on three slopes).**
Take $H=L^2$. Then for $L\ge2$, Theorem 2(4) gives
$$
|S_{L^2,L}|=(L^2+1)(L+1)^4,\quad
|P_0|=(L^2+1)(L+1)^2,\quad
|P_1|=(L+1)^2(3L^2+1),\quad
|P_2|=(L+1)^4 .
$$
All four cardinalities have exact limits:
$\log_L |S_{L^2,L}|\to6$,
$\log_L|P_0|\to4$, $\log_L|P_1|\to4$, $\log_L|P_2|\to4$.
Hence, with $M_L:=\max_{i\in\{0,1,2\}}|P_i(S_{L^2,L})|=|P_1|$ (for $L\ge2$),
$$
\frac{\log|S_{L^2,L}|}{\log M_L}\longrightarrow\frac{6}{4}=\frac32 .
$$
On the other hand, for every $t\notin\{0,1,2\}$,
$|P_t(S_{L^2,L})|=|S_{L^2,L}|$, so on any roster containing $t$ the ratio is
exactly $1$.

**Corollary 2.2 (rectangular boxes cannot exceed $3/2$ on $\{0,1,2\}$).**
For arbitrary $H,L\to\infty$, set $\eta=\log(H+1)/\log(L+1)$ along a
subsequence. From Theorem 2 one has the exact values
$\log|S_{H,L}|=\log(H+1)+4\log(L+1)$,
$\log|P_0|=\log(H+1)+2\log(L+1)$,
$\log|P_2|=4\log(L+1)$, and the upper bound
$\log|P_1|\le2\log(L+1)+\log(H+1+2L^2)
=\max\{\log(H+1),2\log(L+1)\}+2\log(L+1)+O(1)$.
Since $\max_{i\le2}|P_i|\ge\max(|P_0|,|P_2|)$ and
$|P_1|$ obeys that upper bound, we get
$\log\max_{i\le2}|P_i|
=\max\{\log(H+1),2\log(L+1)\}+2\log(L+1)+O(1)$.
Hence on the roster $\{0,1,2\}$,
$$
\limsup\frac{\log|S_{H,L}|}{\log\max_{i\le2}|P_i|}
\le
\frac{\eta+4}{\max\{\eta+2,\,4\}}
\le \frac32 ,
$$
with equality at $\eta=2$, i.e. $H\asymp L^2$.
(If only one of $H,L$ tends to infinity, the same formula gives the limit
$1$.) Thus $3/2$ is the sharp extremal exponent of rectangular boxes of the
m2 locus on three slopes, and every fourth slope collapses it to $1$.

**Corollary 2.3 (archimedean height loss of the finite-field $P_1$
saturation).** For the raw $p$-box $H=L$ (so parameters in
$\{0,\dots,L\}^5$), $|S_{L,L}|=(L+1)^5$ and
$$
|P_1(S_{L,L})|=\Theta(L^4)
\qquad\text{(in particular }|P_1(S_{L,L})|/L^3\to\infty\text{),}
\tag{2.1}
$$
whereas the finite-field model has $|P_1|=p^3$ for $p^5$ lines.

*Proof of lower bound.* Let $\mathcal Q$ be the set of pairs
$(a,b)\in[\lceil L/2\rceil,L]^2$ with $\gcd(a,b)=1$; it has
$|\mathcal Q|=\Theta(L^2)$ (classical coprime count). For fixed
$(a,b)\in\mathcal Q$ consider $T=a\{0,\dots,L\}+b\{0,\dots,L\}$. If
$am+bn=am'+bn'$ with $(m,n)\ne(m',n')$, then $a(m-m')=b(n'-n)$; coprimality
gives $(m-m',n'-n)=(bt,-at)$ for a nonzero integer $t$, and the box bounds
$|m-m'|,|n-n'|\le L$ together with $a,b\ge L/2$ give $|t|\le2$. Hence every
value of $T$ has at most $5$ preimages in $(m,n)\in\{0,\dots,L\}^2$, so
$|T|\ge (L+1)^2/5$. For fixed $(a,b)$ the $P_1$-image contains
$\{w=l/2+s: 0\le l\le L,\ s\in T\}$ (with $l$ the $l$-coordinate of the
parameter), hence its size is at least $|T|\ge(L+1)^2/5$. Summing over the
disjoint first-two-coordinate classes $(a,b)\in\mathcal Q$ gives
$|P_1(S_{L,L})|\ge\frac{1}{5}|\mathcal Q|(L+1)^2=\Theta(L^4)$. The upper
bound is Theorem 2(3) with $H=L$. $\square$

For $L=2,3$ the exact values are $|P_1(S_{L,L})|=91,328$ (with
$|S_{L,L}|=243,1024$), already $\Theta(L^4)$; see
`work/box_projection_formulas.out` and `work/rational_box_entropy.out`.

**Interpretation.** (a) The finite-field excess $5/3$ is not robust: it uses
exactly the three slopes $0,1,2$. On any unbounded rational roster it is killed
algebraically by Theorem 1. (b) Conversely the threshold value $3/2$ is
attainable by a genuine rational direction-unique graph on a bounded 3-slope
roster; hence no argument using only a fixed bounded number of rational
projections can exclude exponent $3/2$. The unbounded height-roster quantifier
($T\to\infty$ with bounded $|F|$) is nonredundant. (c) Over $\mathbb Q$ the
finite-field $P_1$ saturation ($|P_1|=p^3$ for $p^5$ lines) is destroyed by
archimedean range growth: already for $H=L$ the exact formula gives
$|P_1(S_{p-1,p-1})|$ of order $p^4$, not $p^3$ (see Section 3 and
`work/rational_box_entropy.out`). (d) Cartesian powers preserve every
projection cardinality: $|P_t(G^k)|=|P_t(G)|^k$ and $|G^k|=|G|^k$ (the image of
a full line product is the product of the images). Hence both the 3-slope
exponent $3/2$ and the fourth-slope collapse to $1$ are product-stable;
Cartesian products cannot repair the failed outer cap.

## 3. Exact rational-box controls and genuine-chain entropy diagnostics

All scripts run from `work/` with Python 3. Exact integer keys are used for
every projection value: $2qP_t\in\mathbb Z^5$ for $t=p/q$ in lowest terms.
Cardinalities below are exact; entropy numbers are floating diagnostics of the
genuine chain law (not used as exact certificates for any inequality).

**Projection cardinalities** (`work/box_projection_formulas.out`):

| box | $N=|G|$ | $|P_0|$ | $|P_1|$ | $|P_2|$ | $|P_{-1}|=|P_3|=|P_{1/2}|$ |
|---|---|---|---|---|---|
| $L=2,H=2$ (raw $p=3$ box) | 243 | 27 | 91 | 81 | 243 |
| $L=3,H=3$ (raw $p=4$ box) | 1024 | 64 | 328 | 256 | 1024 |
| $L=4,H=4$ (raw) | 3125 | 125 | 857 | 625 | 3125 |
| $L=5,H=5$ (raw) | 7776 | 216 | 1888 | 1296 | 7776 |
| $L=6,H=6$ (raw) | 16807 | 343 | 3631 | 2401 | 16807 |
| $L=2,H=4$ (balanced) | 405 | 45 | 117 | 81 | 405 |
| $L=3,H=9$ (balanced) | 2560 | 160 | 448 | 256 | 2560 |
| $L=4,H=16$ (balanced) | 10625 | 425 | 1225 | 625 | 10625 |
| $L=5,H=25$ (balanced) | 33696 | 936 | 2736 | 1296 | 33696 |
| $L=6,H=36$ (balanced) | 88837 | 1813 | 5341 | 2401 | 88837 |

For the balanced rows the exact formulas $(L^2+1)(L+1)^2$,
$(L+1)^2(3L^2+1)$, $(L+1)^4$ and $(L^2+1)(L+1)^4$ hold. For the raw $p$-box
($H=L=p-1$), $|P_1|$ is $\Theta(p^4)$ (e.g. $91$ at $p=3$ and $328$ at $p=4$),
not $p^3$: the finite-field saturation of $P_1$ does not survive over
$\mathbb Z$ because the range of $l/2+am+bn$ is archimedean, not wrapped mod a
prime. Generic slopes $-1,3,1/2,5/2,1/3,4/3$ all have exact size $N$.

**Genuine sampled chain** (s=0, v=1, u=1, r=2, c=1; full enumeration of legal
walks with middle line retained; $M_{012}=\max_{i\le2}|P_i|$;
`work/rational_box_entropy.out`):

| box | $N$ | $M_{012}$ | $\log N/\log M$ | $q=H(X,V)/\log M$ | $y=H(Y)/\log M$ | $H(Z,W)/\log M$ | $w=H(U\mid O)/\log M$ | $K=I(Z;W)/\log M$ |
|---|---|---|---|---|---|---|---|---|
| $L=2,H=2$ | 243 | 91 | 1.217742 | 1.612538 | 1.421677 | 1.754852 | 0.526103 | 0.397218 |
| $L=3,H=3$ | 1024 | 328 | 1.196523 | 1.614890 | 1.394239 | 1.692305 | 0.507890 | 0.378056 |
| $L=2,H=4$ | 405 | 117 | 1.260745 | 1.608255 | 1.376830 | 1.739514 | 0.521446 | 0.342626 |
| $L=3,H=9$ | 2560 | 448 | 1.285508 | 1.637915 | 1.377006 | 1.736436 | 0.510579 | 0.288492 |
| $L=4,H=16$ | 10625 | 1225 | 1.303806 | 1.660626 | 1.377559 | 1.744886 | 0.505135 | 0.250590 |

For every enumerated box the exact recovery $(U,O_r)\leftrightarrow\Xi$ was
verified as an equality of distributions: $H(U,O_r)=H(A,B,C)$ to
$\le 3\cdot10^{-10}$ (and exactly at the support/dictionary level; the
remaining discrepancy is floating summation only). $H(Z,W)=H(O_r)$ exactly by
the dictionary identity (same key cardinalities $5373,49344,312275$).

**Reading.** These balanced rational boxes are genuine direction-unique
rational graphs with a genuine three-line chain and exponent
$\log N/\log M_{012}\to3/2$, not finite-field objects. They do **not** satisfy
Sat($3/2$) or violate any target: e.g. at $L=4$ $q=1.66\ll2$, $y=1.378$ (below
$h=1.304$), $K>0$, $w>1/2$, and $H(Z,W)/\log M=1.745$ is below both the old
$5/2$-type bound and the target at $h=3/2$. They confirm that rational lifting
of the m2 algebra produces a genuine sub-saturated chain on 3 slopes and
collapses to exponent $1$ on any fourth slope.

## 4. Proof-level dependency leaves

* **L1 (definition).** The m2 locus formulas $P_0,d,P_t$ over $K$, char $K\ne2$;
  from `research/green-37/round-10-global-closure/candidates/m2/adversary_residual.md`
  Sections 1-2.
* **L2 (algebra).** Theorem 1: direct substitution/inversion; symbolic checks in
  `work/locus_symbolic.py`.
* **L3 (finite cardinality).** Theorem 2: $P_0,P_2$ injections, $P_1$ half-integer
  range count, gap $\le L$ overlap; exact checks in
  `work/box_projection_formulas.py` for $L\le6$ and rectangular samples.
* **L4 (asymptotics).** Elementary limits of $\log_L$ expressions; no external
  input.
* **L5 (chain law).** Genuine sampled three-line law with middle line retained
  as in Davis `strict.md` Section 2 and the Round-11 brief; used only for the
  finite diagnostics, not for Theorems 1-2.

No Lean formalization, no native SnakeMath action, no edit to canonical files
or other members' files was performed.

## 5. Full-premise audit of this artifact

| Obligation | Status in this artifact |
|---|---|
| Original direction-unique rational graph | Balanced boxes $G_{L^2,L}$ are finite direction-unique rational graphs (Theorem 1(1)). |
| Genuine sampled chain | Enumerated for $L=2,3,4$ with $B$ uniform and $A,C$ independent uniform in their $P_0$/$P_1$ fibers; middle line retained. |
| Outer projection caps | Theorem 1 gives exact failure at every $t\notin\{0,1,2\}$; Corollary 1.2 excludes the locus from any outer-extremal sequence with $h>1$. |
| Moving rational heights | Theorem 1 holds for every $t\in K\setminus\{0,1,2\}$ regardless of height; Corollary 1.2 uses only $T_i\to\infty$ and bounded $|F_i|$. Boxes have growing parameter height $H=L^2\to\infty$. |
| Fresh global $q$-maximality | **Not used and not claimed**: no $q$-value is assigned to the rational boxes; diagnostics show $q<2$. Corollary 1.2 needs no $q$ premise. |
| Conditional independence | Not used in Theorems 1-2; the finite diagnostics are exact enumerations of the genuine law. |
| Every recovery / $(W,Y)\to Z$, $(S,Y)\to T$ | Not needed for Theorems 1-2. The diagnostics use only the exact definition of $O_r=(Z_r,Y)$ and exact enumeration. |
| Legal middle support | Enumerated exactly: $B$ any line, $A$ in its $P_0$-fiber, $C$ in its $P_1$-fiber; no outer-only surrogate. |
| $r\ne u$ for $D\ne D'$ | The diagnostic parameters have $r=2\ne u=1$; no collision-law claim is used. |
| Collision polarity | No Shannon-to-collision inference is made anywhere in this artifact. |
| False Round-10 f10 identities | Not used; no Round-10 entropy identity is used. |
| Unweighted collision shortcuts | Not used for any entropy claim. |
| Full-premise adverse sequence | **Not supplied.** The rational box fails the outer cap at every fourth slope; Corollary 1.2 proves this is unavoidable inside the locus. |

## 6. First missing implication / narrowed obligation

The exact first missing implication on this lane is:

> Show that an extremal rational direction-unique graph sequence at
> $h\in[3/2,\alpha)$ satisfying the outer caps at all slopes of height
> $\le T_i$ outside a bounded set (and hence necessarily leaving the m2
> algebraic locus and every fixed finite-dimensional family whose generic
> projection has bounded fibre degree) cannot also carry a genuine chain with
> Sat($h$) and the rigid near-corner profile of Round-10 Proposition 5; or
> construct such a sequence.

Concretely, this lane excludes:
1. all subsets and all rational/$\mathbb F_p$ specializations of the m2
   algebraic locus as descending families on any unbounded height roster
   (Corollary 1.2);
2. any conclusion of the target from only a bounded number of rational
   projections, since the rational balanced box attains $h=3/2$ on 3 slopes
   (Corollary 2.2);
3. the use of the finite-field $P_1$ fibre uniformity as a rational-lift
   input (Theorem 2(4): the archimedean range grows $|P_1|$ to $\Theta(L^4)$).

It leaves open all non-algebraic or unbounded-complexity rational constructions
(including Green–Ruzsa-type squares with varying modulus), and it does not by
itself prove any portion of the $1/30$ combined slack of the Round-11 target.
