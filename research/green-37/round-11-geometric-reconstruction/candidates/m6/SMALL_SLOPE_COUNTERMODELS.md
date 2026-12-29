# Rational slope-count countermodels for the alternative SD route

Member m6 (Flash 6), swarm `smy7zdvbv`, direction d5 (restriction/transport
falsification).  Round-11 result artifact.  No canonical file was edited.

## 0. Status and scope

This note proves one new elementary structural theorem on the alternative
`SD` route of Round 11:

> **Theorem D (slope-count lower bound).**  Let $R\subset\mathbb Q$ be finite
> with $m=|R|\ge 2$.  If $SD(R,\beta)$ holds (with any finite constant), then
> $$\beta\ge \frac{m}{m-1}.$$
> Equivalently, $SD(R,\beta)$ is false for every rational slope set $R$ of
> size $m$ and every $\beta<m/(m-1)$.

Consequences on the exact Round-11 alternative-SD question:

* $|R|=1$: no finite $\beta$ works (a bush through one point at the single
  slope has $|P_t(G)|=1$, $|G|\to\infty$).
* $|R|=2$: $SD(R,\beta)$ fails for every $\beta<2$, and $SD(R,2)$ holds
  trivially (two distinct projections determine a line).  Thus the exact
  two-slope exponent is $\beta(R)=2$.
* $|R|=3$: $SD(R,\beta)$ fails for every $\beta<3/2$.
* Hence **any finite rational slope set $R$ with a proof of
  $SD(R,\beta)$ for some $\beta<3/2$ must have $|R|\ge 4$**.
* More generally, if $SD(R,1+\varepsilon)$ holds, then
  $m/(m-1)\le 1+\varepsilon$, so
  $$m\ge 1+\frac1\varepsilon .$$
  In particular a sequence of certificates $SD(R_j,\beta_j)$ with
  $\beta_j\downarrow1$ must have $|R_j|\to\infty$ at least like
  $1/(\beta_j-1)$.

The countermodels are genuine direction-unique rational graphs in
$\mathbb Z\times\mathbb Z$ (after the pinned integer reduction of Davis
`strict.md` §1).  They do **not** satisfy outer projection caps at slopes
outside $R$, do not carry the genuine sampled chain or a growing rational
height roster, and are not Green-37 adverse sequences.  They are
countermodels to the finite-slope `SD(R,\beta)` shortcut only.

The asymptotic existence proof is probabilistic (Paley--Zygmund plus
Chebyshev).  `small_slope_controls.py` additionally produces explicit finite
rational instances in `small_slope_instances.json`; they are finite controls,
not the asymptotic theorem.  `verify_small_slope_instances.py` rechecks them
without reusing construction code.

## 1. Definitions and the one-dimensional integer setting

For a finite family $G$ of lines $g=(a,d)$ in a rational vector space with
pairwise distinct directions $d$, put $P_t(g)=a+td$.  Davis (`strict.md` §1)
records that after clearing denominators and applying an integer linear
functional injective on the direction set, every finite graph may be taken
with $a,d\in\mathbb Z$ and projected cardinalities cannot increase.  We use
that reduction only inside finite graphs; it introduces no bound on heights.

For finite $R\subset\mathbb Q$ and $\beta\in\mathbb R$, write
$$M_R(G):=\max_{t\in R}|P_t(G)|,\qquad P_t(G)=\{a+td:(a,d)\in G\}.$$
$SD(R,\beta)$ means that some constant $C_R<\infty$ satisfies
$$|G|\le C_R\,M_R(G)^\beta\tag{D.0}$$
for every finite direction-unique graph $G$.

If two distinct rational parameters $t_1\ne t_2$ are used, the map
$g\mapsto(P_{t_1}(g),P_{t_2}(g))$ is injective (it recovers
$a,d$ linearly).  Therefore
$$|G|\le |P_{t_1}(G)|\,|P_{t_2}(G)|\le M_{\{t_1,t_2\}}(G)^2.\tag{D.1}$$
This gives $SD(\{t_1,t_2\},2)$ with constant $1$.

## 2. Proof of Theorem D

Fix finite $R\subset\mathbb Q$, $m=|R|\ge2$.  Write $R=\{r_1,\dots,r_m\}$.
Choose an integer $L\ge1$ such that
$$m_r:=Lr\in\mathbb Z\qquad\text{for every }r\in R.$$
The $m_r$ are distinct integers.  Put $A:=\max_r |m_r|\ge1$.

Fix an integer $M$ sufficiently large (depending only on $m,R$).  Define
$$N:=\left\lfloor M^{m/(m-1)}\right\rfloor,\qquad K:=\left\lfloor\frac{N}{4A}\right\rfloor,\qquad
I:=\{AK+1,\dots,N-AK\}. \tag{D.2}$$
For large $M$, $N\ge M$ and $|I|=N-2AK\ge N/2$.  Let
$$p:=\frac{M}{N}\in(0,1].\tag{D.3}$$
Let $B_1,\dots,B_m$ be independent random subsets of $\{1,\dots,N\}$ in which
each integer $x\in\{1,\dots,N\}$ is included independently with probability
$p$.  For $k\in\{1,\dots,K\}$ define
$$X_k:=\sum_{a\in I}\mathbf 1\{\,a+m_r k\in B_r\ \text{for every }r\in R\,\}. \tag{D.4}$$

### 2.1 First moment

For fixed $k,a$, the $m$ integers $a+m_r k$ are distinct: if
$a+m_r k=a+m_{r'}k$ with $k\ne0$, then $m_r=m_{r'}$ and $r=r'$.  They all
lie in $\{1,\dots,N\}$ because $a\in I$ and $|m_r k|\le A K$.  Hence
$$\mathbb E X_k=|I|\,p^m\ge \frac N2\left(\frac{M}{N}\right)^m
=\frac{M^m}{2N^{m-1}}. \tag{D.5}$$
Since $N\le M^{m/(m-1)}$, we have $N^{m-1}\le M^m$, so
$$\mathbb E X_k\ge\frac12. \tag{D.6}$$
Also $N\ge \tfrac12M^{m/(m-1)}$ for large $M$, so
$\mathbb E X_k\le 2^{m-1}=O_m(1)$ uniformly.

### 2.2 Second moment and Paley--Zygmund

For $a\in I$ let
$C_a:=\{(r,a+m_r k):r\in R\}$, a set of $m$ distinct pairs (the integers
$a+m_r k$ are distinct for fixed $a$ since the $m_r$ are distinct and
$k\ne0$).  For $a\ne a'$ we have $C_a\ne C_{a'}$, so
$|C_a\cup C_{a'}|\ge m+1$.  Thus, whether or not the position sets
$S_a=\{a+m_r k\}$ and $S_{a'}=\{a'+m_r k\}$ overlap,
$$\mathbb E I_a I_{a'}=p^{|C_a\cup C_{a'}|}\le p^{m+1}. \tag{D.7a}$$
If the position sets do overlap, then $a'-a=(m_r-m_{r'})k$ for some
$r\ne r'$; hence for each $a$ there are at most $m(m-1)$ partners $a'$ for
which this can happen.  All other pairs have $C_a\cap C_{a'}=\varnothing$
and expectation exactly $p^{2m}$.  Writing $I_a$ for the summand indicator in
(D.4),
$$\mathbb E X_k^2
\le \mathbb E X_k+(\mathbb E X_k)^2+|I|\,m(m-1)p^{m+1}. \tag{D.7}$$
The last term is
$$\le N m^2\left(\frac MN\right)^{m+1}
=m^2\,\frac{M^{m+1}}{N^m}
=O_m\!\left(M^{-1/(m-1)}\right)\longrightarrow0, \tag{D.8}$$
because $N\asymp M^{m/(m-1)}$.  Since $1/2\le \mathbb E X_k=O_m(1)$,
for all sufficiently large $M$,
$$\mathbb E X_k^2\le 4\,(\mathbb E X_k)^2,$$
and Paley--Zygmund gives
$$\Pr(X_k>0)\ge \frac{(\mathbb E X_k)^2}{\mathbb E X_k^2}\ge\frac14. \tag{D.9}$$

Let $G_B:=\#\{k\in\{1,\dots,K\}:X_k>0\}$.  Summing (D.9) over $k$,
$$\mathbb E[G_B]\ge \frac K4. \tag{D.10}$$

### 2.3 Size control and extraction of a deterministic graph

For each $r$, $\mathbb E|B_r|=pN=M$ and
$\operatorname{Var}(|B_r|)=p(1-p)N\le M$.  By Chebyshev,
$$\Pr\!\left(|B_r|>M+M^{2/3}\right)\le \frac{M}{M^{4/3}}=M^{-1/3}. \tag{D.11}$$
Let $\mathcal E$ be the event that $|B_r|\le M+M^{2/3}$ for all $r\in R$.
For large $M$, $\Pr(\mathcal E)\ge1-mM^{-1/3}\ge15/16$.  Then
$$\mathbb E[G_B\mathbf 1_{\mathcal E}]
\ge \mathbb E G_B-K\Pr(\mathcal E^c)
\ge \frac K4-\frac K{16}=\frac{3K}{16}>0.$$
Consequently some deterministic choice of $B_1,\dots,B_m$ satisfies
$\mathcal E$ and $G_B\ge 3K/16$.  Fix such a choice.

For every $k$ with $X_k>0$, select one witness $a_k\in I$ with
$a_k+m_r k\in B_r$ for all $r\in R$.  Define
$$G:=\{(a_k,\,Lk): X_k>0\}. \tag{D.12}$$
The lines are in $\mathbb Z\times\mathbb Z$; their directions $Lk$ are
distinct positive integers, so $G$ is direction-unique.  Moreover
$$|G|=G_B\ge \frac{3K}{16}\ge \frac{3}{128A}N, \tag{D.13}$$
and for every $r\in R$,
$$P_r(a_k,Lk)=a_k+r(Lk)=a_k+m_r k\in B_r,$$
hence
$$M_R(G)\le \max_r|B_r|\le M+M^{2/3}\le\frac32 M \tag{D.14}$$
for large $M$.  Combining (D.13) and (D.14) with $N\ge \tfrac12M^{m/(m-1)}$,
$$|G|\ge c_{m,R}\,M^{m/(m-1)}
\ge c'_{m,R}\,M_R(G)^{m/(m-1)} \tag{D.15}$$
with constants independent of $M$.  Therefore for every $\beta<m/(m-1)$,
$$\frac{|G|}{M_R(G)^\beta}
\ge c'_{m,R}\,M_R(G)^{m/(m-1)-\beta}\longrightarrow\infty
\quad(M\to\infty). \tag{D.16}$$
Thus no finite constant $C_R$ can satisfy (D.0) for all graphs.  This proves
Theorem D. $\square$

## 3. Consequences for Green 37 and for Round 11

1. **Three slopes cannot reach $\beta<3/2$.**  The theorem with $m=3$ gives
   failure for every $\beta<3/2$; with $m=2$ failure for every $\beta<2$;
   with $m=1$ the bush gives failure for every finite $\beta$.  Hence the
   Round-11 alternative route needs at least four rational slopes.
2. **Slope count must grow if $\beta\to1$.**  If $SD(R,1+\varepsilon)$ holds
   with $0<\varepsilon<1$, then $m\ge 1+1/\varepsilon$.  Thus a sequence
   $SD(R_j,1+\varepsilon_j)$ with $\varepsilon_j\to0$ requires
   $|R_j|\to\infty$; no fixed finite slope set can carry the full
   Green-37 conclusion (and in fact a single finite $R$ at $\beta=1$ is
   impossible; see `TRANSPORT_SD_ROUTE.md`).
3. **No Green-37 counterexample is claimed here.**  The graphs (D.12) have
   no control over slopes outside $R$; projections at another rational slope
   can be as large as $|G|$.  They have no sampled chain, no height roster,
   and no $q$-maximality.  They refute only the finite-slope `SD(R,\beta)`
   route, not Green 37 and not the local cap.

## 4. Executed exact controls

### 4.1 Finite rational graphs (exact integer objects)

`small_slope_controls.py` constructs seeded finite instances and writes full
line lists to `small_slope_instances.json`:

| $m$ | $R$ | $M$ | $N$ | lines | max projection | $\log|G|/\log M_R$ | finite exact check |
|---|---|---|---|---|---|---|---|
| 2 | $\{0,1\}$ | 512 | 262144 | 25943 | 387 | 1.705762450027 | $25943^5>387^8$ |
| 3 | $\{0,1,2\}$ | 1024 | 32768 | 1515 | 577 | 1.151832714775 | $1515^{10}>577^{11}$ |
| 3 | $\{0,1/2,1\}$ | 1024 | 32768 | 1530 | 589 | 1.149660245843 | $1530^{10}>589^{11}$ |
| 3 | $\{-1,0,1\}$ | 1024 | 32768 | 3064 | 686 | 1.229157394832 | $3064^{10}>686^{11}$ |
| 4 | $\{0,1,2,3\}$ | 256 | 1625 | 62 | 55 | 1.029895492657 | $62>55$ |

The last two columns are exact integer checks of the constant-one inequality
at the displayed $\beta$; they are illustrations of the mechanism, not
asymptotic violations.  The fractional and negative slope instances exercise
the common-denominator/shift handling.  `verify_small_slope_instances.py` reloads the JSON,
checks direction uniqueness, recomputes every rational projection set exactly
with `fractions.Fraction`, verifies all cardinalities and the integer
inequalities.  Its output is `verify_small_slope_instances.out` (exit 0,
empty stderr).

### 4.2 Finite-field linear control (explicitly NOT rational)

For comparison, `small_slope_controls.py` also constructs exact finite-field
linear controls in $\mathbb F_p^3$ at $p=3,5,7$: three $2$-dimensional
subspaces $V_0,V_1,V_2$ and the solutions of $v_0+v_2=2v_1$ with
$v_i\in V_i$; the directions $d=v_1-v_0$ are all distinct and the genuine
projections have sizes $|V_i|=p^2$.  The control gives exactly $p^3$ lines,
$p^3$ distinct directions and three projections of size $p^2$, ratio $3/2$.
These objects are finite-field graphs, not rational graphs, and are not
offered as Green-37 counterexamples.  They verify the linear-subspace
mechanism behind the exponent $m/(m-1)$ in the model case $m=3$.

## 5. Failed-attempt and guard record

* The finite rational controls have ratios below $m/(m-1)$ because of the
  explicit finite constant loss ($\log(M^{m/(m-1)}/8A)/\log M$).  This is
  expected and is not a failed check: the asymptotic lower bound (D.16)
  contains the constant $c'_{m,R}$, and only controls the limit
  $M\to\infty$.
* No finite experiment is used as proof of Theorem D.  The proof is the
  moment calculation of §2.
* Collision polarity, normalized entropy identities and the false Round-10
  f10 forms are not used anywhere in this note.
