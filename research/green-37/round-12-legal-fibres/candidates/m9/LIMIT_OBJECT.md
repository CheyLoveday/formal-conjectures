# Round 12, member m9 (direction d16): adverse limit objects and the exact slope partition of the legal Y-fibre

Status: **Green 37 stays open; no uniform joint cap and no full-premise adverse sequence were obtained.**
This file is a return of type (5): a reconstruction with exact quantifiers, one new exact
identity on the frozen source, its corollaries at their true (weak) strength, a
limit-object (compactness) formulation, and failed-premise coverage of the current
countermodels with exact checks. **Revision 2** after a rejected first submission; see §6 for
the withdrawn statements. Floating numbers below are diagnostics, not certificates.
Exact checks: `checks.py` (SHA-256 `5668ec789917e6716bdeab7778302e5a6ef6c6c75ed6f52ec286e83669df0a7f`),
output `checks.out`, empty `checks.stderr`, exit status 0.

## 0. Frozen source objects (Davis `strict.md` §1–2, Round-11 `GEOMETRY.md` §1)

A graph is a finite set $G$ of lines $g=(a,d)$, $a\in V$, $d\in V\setminus\{0\}$, over a rational
vector space $V$, with pairwise distinct directions; $N=|G|$; $P_t(g)=a+td$. In dimension one
we take $a,d\in\mathbb Q$. The height of $t\in\mathbb Q$ is $\mathrm{ht}(t)$ (max of numerator
and denominator in lowest terms).

* **Extremal sequence at exponent $h$** (Davis (3)): $M_n\to\infty$, $T_n\to\infty$,
  $|G_n|=M_n^{h+o(1)}$ and $|P_t(G_n)|\le M_n^{1+o(1)}$ for every $t\notin F_n$ with
  $\mathrm{ht}(t)\le T_n$, where $|F_n|\le J$; the $o(1)$ is uniform in $t$.
* **Genuine chain** for available $s\ne v$: $B$ uniform on $G$; $U=P_s(B)$, $V=P_v(B)$;
  $A$ uniform on the $s$-fibre $\{g:P_s(g)=U\}$ (size $\deg_s(B)$), $C$ uniform on the
  $v$-fibre $\{g:P_v(g)=V\}$ (size $\deg_v(B)$); walk mass $w_\xi=1/(N\,\deg_s(B)\deg_v(B))$.
  Every such triple is a legal walk with legal middle support $B\in G$.
* **Variables** ($c\ne0$, $r\ne s,u$): $X=P_u(A)$, $D=d(C)$, $Y=X+cD$, $Z_r=P_r(A)$,
  $\lambda_r=c(r-s)/(r-u)$, $W_r=U+\lambda_rD$, $O_r=(Z_r,Y)$.
  With $\log M$ normalization: $x_t=H(P_t(B))/\log M$, $y=H(Y)/\log M$, $q$ the supremum of
  $Q(s;u,v)=H(P_u(A),P_v(B))/\log M$ over available triples.
* **$\mathrm{Sat}(h)$ profile**: $q=2$, $y=h$, $x_s=x_u=x_v=1$ (all $+o(1)$), with fresh global
  $q$-maximality: every other available triple has $Q\le2+o(1)$ on the same subsequence.
  Then $a:=H(A\mid Y)/\log M=3h-2-y=2h-2+o(1)$.
* **Exact recoveries** (kept): $W_r=\dfrac{(s-u)Z_r+(r-s)Y}{r-u}$ and
  $Y=W_r-\dfrac{s-u}{r-s}\,(Z_r-W_r)$, so $(Z_r,Y)\leftrightarrow(Z_r,W_r)$; given $O_r$ and
  $U$, the full walk is recovered ($H(U\mid O_r)=H(\Xi\mid O_r)$); given $O_r$ and the first
  line $A$, the walk is recovered: $D=(Y-P_u(A))/c$, $C$ by direction uniqueness, $V=P_v(C)$,
  $B$ by $(P_s(B),P_v(B))=(P_s(A),V)$.
* **Dyadic bins**: $J(\xi)=(\lfloor\log_2\deg_s(B)\rfloor,\lfloor\log_2\deg_v(B)\rfloor)$.

Entropy target and counting form (Round 11, kept with their guards):

$$\frac{H(Z_r,W_r)}{\log M}\le \Sigma(h)+o(1),\qquad \Sigma(h)=h+\frac{2h-2}{h}
\iff \mathbb E\log L_{O_r,J}\ge R(h)\log M+o(\log M),\quad R(h)=\frac{2(h-1)^2}{h},$$

with $H(\Xi\mid O_r)\ \ge\ \mathbb E_w\log L_{r,J}-\log 4$ and
$H(\Xi\mid O_r)\le\mathbb E_w\log L_{r,J}+O(\log\log N)$ (bracket $<4$ checked exactly, C5).
Here $L_{r,J}(\xi)$ counts the walks sharing $(Z_r,Y,J)$ with $\xi$, and
$\mathbb E_w\log L_{r,J}=\sum_\xi w_\xi\log L_{r,J}(\xi)=\sum_o\Pr(O_r=o)\sum_J\pi_o(J)\log L_{o,J}$.
$T_r^2\le\mathbb E\mathcal C\le T_r$, $T_r\le T_r^{(J)}$ are not used or reversed below.
At $h=5/3$: $\Sigma=37/15$, $R=8/15$, $a=4/3$, $\Delta(h):=a-R(h)=\dfrac{(h-1)(2-h)}{h}=2/15$.

## 1. The uniform statement and its exact negation

**Definition 1.1 (available slope, smaller-height range).** For a sequence as above, $r$ is
available at height bound $T'$ if $r\notin F_n\cup\{s_n,u_n\}$ and $\mathrm{ht}(r)\le T'$.
$T'$ is admissible if $T'\to\infty$ and $\log T'=o(\log T_n)$. Write
$R_n(T')=\{r\in\mathbb Q:\ r\ \text{available at height bound } T'_n\}$; for $T'_n\to\infty$
outside $F_n$, $|R_n(T'_n)|=\tfrac{12}{\pi^2}T_n'^{\,2}+O(T_n'\log T_n')$.

**$U(h)$ (uniform target).** For every extremal sequence at exponent $h$ whose maximizing chain
satisfies $\mathrm{Sat}(h)$, every admissible $(T'_n)$ and every $\varepsilon>0$ there is
$n_0$ such that for all $n\ge n_0$ and all $r\in R_n(T'_n)$:
$H_n(Z_r,W_r)\le(\Sigma(h)+\varepsilon)\log M_n$.

**Lemma 1.2 (negation = adverse sequence).** $U(h)$ fails iff there are an extremal sequence
at $h$ with a $\mathrm{Sat}(h)$ maximizing chain $(s_n,u_n,v_n,c_n)$, an admissible
$(T'_n)$, a number $\varepsilon>0$ and slopes $r_n\in R_n(T'_n)$ with
$H_n(Z_{r_n},W_{r_n})\ge(\Sigma(h)+\varepsilon)\log M_n$ for all $n$.
*Proof.* Negate the quantifiers "$\forall\varepsilon\,\exists n_0\,\forall n\ge n_0\,\forall r$";
discard finitely many indices. $\square$

So the weakest adverse object has a **moving** slope $r_n$ inside an admissible height range
and a **fixed** entropy margin $\varepsilon$. By the bracket above it then also satisfies the
counting violation $\mathbb E_w\log L_{r_n,J}\le(R(h)-\varepsilon)\log M_n+O(\log\log N_n)$.

## 2. Limit objects (compactness)

**Proposition 2.1 (limit profile of an adverse sequence).** Let $(G_n,\dots,r_n)$ be as in
Lemma 1.2 and suppose the parameters are non-degenerate in the limit: after a subsequence,
$s_n\to s$, $u_n\to u$, $v_n\to v$, $c_n\to c$, $r_n\to r$ in $\mathbb R$, with $s\ne v$, $c\ne0$,
$r\notin\{s,u\}$. Let $\mathcal N$ be the countable family of **named variables**: each is, for every $n$, a linear
form in the six coordinates $(a_A,d_A,a_B,d_B,a_C,d_C)$ whose coefficient vector is obtained from
a fixed rational template and the chain parameters of index $n$ (for example $P_t(A)$ with
rational $t$, $U,V,X,D,Y,Z_{r_n},W_{r_n}$, and the pairs forming $Q$). Along a subsequence each
coefficient vector converges in $\mathbb R^{6}$, and no denominator vanishes in the limit.
Then there is a further subsequence and a function $e$ assigning to each finite list
$(\nu_1,\dots,\nu_k)$ of named variables a number $e(\nu_1,\dots,\nu_k)\in[0,3h]$ such that
$H_n(\nu_1,\dots,\nu_k)/\log M_n\to e(\nu_1,\dots,\nu_k)$ for every such list (joint entropy of the
variables at index $n$), and $e$ satisfies:

* (C1) every Shannon inequality (monotonicity and strong submodularity) for the named variables of any finite list;
* (C2) every identity with fixed rational coefficients in the joint entropies of named
  variables that holds for each $n$ (for example $H(A,B,C)=3h-x_s-x_v$,
  $I(A;C\mid U,V)=0$, $X\perp D\mid V$, $H(Z_r,Z_t,Y)=H(\Xi)$ for a named $t\ne r$), as
  equalities of $e$; functional dependencies valid for each $n$ through continuous maps
  ($Y$ from $(Z,W)$, $W$ from $(Z_r,Y)$, the walk from $O_r$ and $U$) hold
  $\mu_\infty$-almost surely in the limit law of the last paragraph;
* (C3) $\mathrm{Sat}(h)$: $e(x_s)=e(x_u)=e(x_v)=1$, $e(y)=h$, $e(Q)\le2$ for every named triple;
* (C4) outer caps: $e\big(P_t(A)\big)\le1$ for every fixed rational $t$ that lies outside
  $F_n$ eventually, and likewise for $B$ and $C$;
* (C5) the exponent-$h$ premise for every $\gamma>h$: for the named lines
  $X\in\{A,B,C\}$ and every finite named family $\mathcal W$,
  $e(X\mid\mathcal W)\le\gamma\max_{\rho\in R_\gamma+k}e\big(P_\rho(X)\mid\mathcal W\big)$,
  where $k$ is the fixed integer translate valid along the subsequence;
* (C6) violation: $e(Z,W)\ge\Sigma(h)+\varepsilon$, equivalently
  $e(Z\mid Y)\ge a/h+\varepsilon$.

*Proof.* All normalized joint entropies lie in $[0,3h+o(1)]$. Enumerate the finite lists of
the countable family $\mathcal N$ and take nested subsequences; a diagonal subsequence makes every
listed joint entropy converge. Each listed condition is a finite system of weak linear inequalities or
equalities in the entropies that holds for every $n$ (for (C2), exactly; for (C3)–(C6), up to
$o(1)$), and such systems are closed, hence hold for $e$. The finitely many translates
$k\in\{0,\dots,J|R_\gamma|\}$ are constant on a subsequence. $\square$

A weak-$*$ limit law $\mu_\infty$ on $[-\infty,\infty]^6$ of the laws of the six coordinates
exists along the same subsequence (compactness of $[-\infty,\infty]^6$); by continuity of the
limit linear maps and weak convergence, $\mu_\infty$-almost surely the functional dependencies
of (C2) hold. Degenerate limits ($c\to0$, $r\to s$ or $u$, $s\to v$,
or parameters escaping to $\pm\infty$) are separate regimes of the adverse set and are not
covered by Proposition 2.1.

**What this does and does not give.** The set of profiles satisfying (C1)–(C6) is a closed
subset of a compact box, and every adverse sequence produces one of its points. The Round-10
$\mathbb F_2^{18}$ two-base law realises an entropy profile of the old cap
($e(Z,Y)=5/2$, $K=0$ at $h=5/3$); it is **not** a point of this set, because (C4) and (C5)
quantified over all rational $t$, and (C2) with infinitely many distinct slopes, are not
available in it (§4). No point of the set is excluded by (C1) alone, as that law shows.

## 3. The legal Y-fibre and its exact slope partition

Fix $n$, the graph $G$, parameters $(s,u,v,c)$, a walk $\xi=(A,B,C)$ and put $y=Y(\xi)$.

* $\mathcal A(y)=\{g\in G:$ there is a walk with first line $g$ and $Y=y\}$; $n_y=|\mathcal A(y)|$.
  By the recovery in §0 the walks with $Y=y$ are in bijection with $\mathcal A(y)$ (one walk per
  first line), so $n_y$ is the number of walks with $Y=y$.
* $L_r(\xi)=\#\{\xi':Z_r(\xi')=Z_r(\xi),\,Y(\xi')=y\}$; $n_{y,J}=\#\{\xi':Y(\xi')=y,\,J(\xi')=J\}$,
  $L_{r,J}(\xi)=\#\{\xi':Z_r(\xi')=Z_r(\xi),Y(\xi')=y,J(\xi')=J(\xi)\}$.

**Theorem 1 (exact slope partition).** For every walk $\xi$,
$$\sum_{r\in\mathbb Q}\big(L_r(\xi)-1\big)=n_{y(\xi)}-1 .$$
More precisely, $L_r(\xi)=1+\#\{g\in\mathcal A(y)\setminus\{A\}:-\,(a_g-a_A)/(d_g-d_A)=r\}$.
In dimension $\ge2$ the equality becomes $\le$. With dyadic bins,
$\sum_{r\in\mathbb Q}\big(L_{r,J(\xi)}(\xi)-1\big)\le n_{y(\xi),J(\xi)}-1$.

*Proof.* Two distinct lines $g=(a',d')$ and $A=(a,d)$ satisfy $P_r(g)=P_r(A)$ iff
$r(d'-d)=-(a'-a)$. Directions are distinct, so $d'-d\ne0$ and exactly one $r\in\mathbb Q$
works; in dimension $\ge2$ the equation may have no solution. Every walk with $Y=y$ and first
line $g\ne A$ is therefore counted in $L_r(\xi)-1$ at exactly one $r$, and $\xi$ itself in every
$L_r$. The bin statement restricts to companions in the same bin. $\square$

Consequently, for every $y$, every walk $\xi$ of the fibre $Y=y$ and every finite
$R\subset\mathbb Q$:
$$\sum_{r\in R}\big(L_{r,J}(\xi)-1\big)\le n_{y,J(\xi)}-1,\qquad
\sum_{r\in R}\ \sum_{z}L_r(z,y)\big(L_r(z,y)-1\big)\ \le\ n_y(n_y-1),$$
equivalently $\sum_{r\in R}\sum_z L_r(z,y)^2\le n_y(n_y-1)+|R|\,n_y$. (For one slope,
$\sum_{\xi:\,Y(\xi)=y}(L_r(\xi)-1)=\sum_z L_r(z,y)^2-n_y$; summing over all slopes gives
$n_y(n_y-1)$ by Theorem 1. An earlier draft of this line omitted the trivial term $n_y$ per
slope; that form was false and is withdrawn.)

**Proposition 2 (Y-fibre reservoir; known quantities in count form).**
$\mathbb E_w\log n_{Y,J}\ \ge\ H(A\mid Y,J)\ \ge\ (2h-2)\log M-o(\log M)$ under $\mathrm{Sat}(h)$.
*Proof.* Given $(Y=y,J=j)$ the posterior is supported on $n_{y,j}$ first lines, so
$H(A\mid y,j)\le\log n_{y,j}$; $H(A\mid Y,J)=H(A\mid Y)-I(A;J\mid Y)\ge H(A\mid Y)-H(J)$ and
$H(J)\le2\log_2(\log_2 N+1)=o(\log M)$. $\square$

**Lemma 3 (spread cost).** For every finite $R$ with $k=|R|\ge1$ and every walk $\xi$,
$$\frac1k\sum_{r\in R}\log L_{r,J}(\xi)\ \le\ \log n_{y,J}-\log k+\log\Big(1+\frac{k}{n_{y,J}}\Big)
\ \le\ \log n_{y,J}-\log k+\log(1+k),$$
and averaged over the walk law,
$$\frac1k\sum_{r\in R}\mathbb E_w\log L_{r,J}\ \le\ \mathbb E_w\log n_{Y,J}-\log k+\log 2+\Pr_w(n_{Y,J}<k)\,\log(1+k).$$
*Proof.* $\sum_{r\in R}(L_{r,J}-1)\le n_{y,J}-1$ and $\log$ is concave, so the sum of logs is
maximised when all $L_{r,J}-1$ are equal: $\sum\log L\le k\log\big(1+(n_{y,J}-1)/k\big)$, and
$1+(n-1)/k\le(n/k)(1+k/n)$ for $n\ge1$, giving the first line. For the second, split by
$n_{y,J}\ge k$, where $\log(1+k/n_{y,J})\le\log2$, and $n_{y,J}<k$, where it is at most
$\log(1+k)$. $\square$

**Theorem 4 (decomposition, necessary condition, sufficient obligation).**
Under $\mathrm{Sat}(h)$, for finite slope sets $R_n$ with $k_n=|R_n|\ge1$:

1. *Decomposition.* $\displaystyle\frac1{k_n}\sum_{r\in R_n}\mathbb E_w\log L_{r,J}
 \le\mathbb E_w\log n_{Y,J}-\log k_n+\log2+\Pr_w(n_{Y,J}<k_n)\log(1+k_n).$
2. *Necessary condition (corrected form).* If
 $\liminf_n\frac1{k_n}\sum_{r\in R_n}\mathbb E_w\log L_{r,J}/\log M_n\ge R(h)$
 (in particular if the counting target holds at every $r\in R_n$), then
$$\liminf_n\frac{\mathbb E_w\log n_{Y,J}}{\log M_n}\ \ge\ R(h)+\liminf_n\frac{\log k_n-\log2-\Pr_w(n_{Y,J}<k_n)\log(1+k_n)}{\log M_n}.$$
 Two consequences:
 (a) On admissible ranges the bracket has absolute value at most $\log(1+k_n)+\log2=o(\log M_n)$
 (because $\log k_n\le\log(1+k_n)$ and $0\le\Pr_w\le1$), so the conclusion is
 $\mathbb E_w\log n_{Y,J}\ge(R(h)-o(1))\log M_n$, which Proposition 2 already gives; nothing new
 follows there.
 (b) If $\Pr_w(n_{Y,J}<k_n)\log(1+k_n)=o(\log M_n)$ (for instance $\Pr_w(n_{Y,J}<k_n)\to0$ while
 $\log k_n=O(\log\log M_n)$, or a faster decay when $\log k_n$ is a positive power of
 $\log M_n$), then $\mathbb E_w\log n_{Y,J}/\log M_n\ge R(h)+\liminf_n\log k_n/\log M_n-o(1)$.
 Equivalently: whenever the cap holds on a slope set $R_n$ that is not $o(1)$ in the exponent,
 either a non-vanishing-in-exponent fraction of walk mass sits on $Y$-fibres with fewer than
 $k_n$ walks in their bin, or the $Y$-fibre walk count exceeds $M^{R(h)}$ by the factor $k_n$.
3. *Sufficient obligation YFSE$(\eta)$.* If for some $\eta\in(0,\Delta(h)]$ and every available
 $r$ (uniformly over the moving range)
 $\mathbb E_w\log\dfrac{n_{Y,J}}{L_{r,J}}\le(\Delta(h)-\eta)\log M_n+o(\log M_n)$, then
 $\mathbb E_w\log L_{r,J}\ge(R(h)+\eta-o(1))\log M_n$ and $H(Z_r,W_r)\le\Sigma(h)-\eta+o(1)$.
4. *Structure of an adverse sequence.* An adverse sequence with margin $\varepsilon$ satisfies
 $\mathbb E_w\log\dfrac{n_{Y,J}}{L_{r_n,J}}\ \ge\ \big(\Delta(h)+\varepsilon-o(1)\big)\log M_n$:
 among the walks sharing $Y$ (and bin) with a typical walk, fewer than a $M_n^{-\Delta(h)-\varepsilon+o(1)}$
 fraction lie on the line $\{g:P_{r_n}(g)=P_{r_n}(A)\}$ through its first line.

*Proof.* (1) is the averaged Lemma 3. (2) rearranges (1). (3):
$\mathbb E_w\log L_{r,J}\ge\mathbb E_w\log n_{Y,J}-(\Delta-\eta)\log M_n-o(\log M_n)
\ge(2h-2-\Delta+\eta-o(1))\log M_n=(R(h)+\eta-o(1))\log M_n$, then the bracket of §0.
(4): $H(\Xi\mid O_{r_n})\le(R(h)-\varepsilon)\log M_n+o(\log M_n)$, the bracket gives
$\mathbb E_w\log L_{r_n,J}\le(R(h)-\varepsilon)\log M_n+O(\log\log N)$, and Proposition 2
gives the claim. $\square$

**Honest strength of Theorem 4.**

* Item (4) is the chain rule $H(A\mid Y)=H(Z_r\mid Y)+H(A\mid Z_r,Y)$ in count form:
 $\mathbb E_w\log(n_{Y,J}/L_{r,J})$ equals $H(Z_r\mid Y)$ up to $o(\log M)$. The per-slope budget
 $\Delta(h)$ (target) against $b_{\rm old}=h(2-h)/(h-1)$ (old cap) is the same quantity as
 before; YFSE$(\eta)$ is the known "survivor" route of Round 08 with the Y-fibre in place of
 the outer $r$-fibre. Neither is a new inequality.
* Item (2) is the only inequality beyond Proposition 2, and it is vacuous on the admissible
 ranges, where its bracket is $o(\log M_n)$ (consequence (a)). The dichotomy in (b) can only have
 content on slope sets that are not $o(1)$ in exponent, and on admissible height ranges
 $\log T'_n=o(\log T_n)$ and $T_n\le M_n^{1/2+o(1)}$ (Round-11 collision rigidity) force
 $\log k_n\le 2\log T'_n+O(1)=o(\log M_n)$. I have no upper bound on $\mathbb E_w\log n_{Y,J}$
 that would turn (2) around, so the identity cannot be used to produce a violation on any
 admissible range.
* The identity itself (Theorem 1) is an aggregation of the Round-11 collision fact
 ("distinct legal walks collide at $O_r$ for at most one $r$") over the walks sharing $Y$,
 using that those walks are indexed by their first line.

**Remaining obligation, stated exactly.** To obtain the cap with slack $\eta$ one must prove, for
every admissible range and every available $r$:
$$\mathbb E_w\log\frac{n_{Y,J}}{L_{r,J}}\le(\Delta(h)-\eta)\log M+o(\log M),$$
i.e. that the walks sharing a typical walk's $Y$ and bin meet the line through its first line
at slope $r$ in at least a $M^{-\Delta(h)+\eta-o(1)}$ fraction (geometric mean under the walk
law), at every available slope at once, although by Theorem 1 all such walks together occupy
only $n_{Y,J}-1$ companion incidences over all slopes.

## 4. Countermodel coverage (failed premises) and controls

| countermodel | Theorem 1 identity | premise that fails | exact evidence |
| --- | --- | --- | --- |
| Round-10 $\mathbb F_2^{18}$ two-base law | not expressible: no graph, and over a field of characteristic $2$ $P_t=P_{t+2}$, so companions cannot be assigned to distinct slopes | (C4)/(C5) over all rational $t$; genuine direction-unique rational graph | analytic; no code run on it |
| Round-10 nonlinear finite-field family | holds over $\mathbb F_p$ (each pair of distinct directions collides at one $r\in\mathbb F_p$) | only $p$ slopes exist, independent of any height roster; not rational | not re-run here |
| Round-11 62-line graph ($s=1,u=v=2,r=0,c=-2$, 1748 walks; also $s=0,u=1,v=2,r=3,c=1$) | verified for every walk, slope by slope (C1, C2) | outer caps: $\lvert P_t(G)\rvert\in\{51,\dots,61\}$ for $t\in\{-2,-1,\tfrac13,\tfrac12,\tfrac23,3,4,5,7,10\}$, all $>2\cdot12$; no moving heights | `checks.out` |
| Round-11 45-line graph ($s=0,u=v=1,r=2,c=1$, 1080 walks) | verified (C1, C2) | outer caps: sizes $30$ to $45$ outside $\{0,1,2\}$ | `checks.out` |
| 24 random direction-unique rational graphs (seeds 20261229–20261252) | verified (C1, C2) | none claimed | `checks.out` |

A floating sanity check (D1, not a certificate) of the averaged spread inequality of Lemma 3
holds on each model for three slope sets (all scanned slopes, $\{0,1,2\}$, the other six).

Controls that passed exactly (C1b, C3–C5): per Y-fibre and slope, the companions summed over the
fibre equal $\sum_z L_r(z,y)^2-n_y$, totalling $n_y(n_y-1)$ over all slopes; $\sum_z n_{z,r}(n_{z,r}-1)$ at one slope equals the number
of ordered line pairs colliding there, and over all slopes equals $N(N-1)$; $A$ and $B$ marginals
are uniform; within each $(Z_r,Y,J)$ group the walk masses have max/min $<4$.

Hostile equity control (the identity does not force the obligation): in the 62-line graph at
$s=1,u=v=2,c=-2$, the walk with first line $(129,-64)$ has $Y=129$ and $n_y=43$ companions; at
slopes $0$ and $2$ it has at least $3$ companions in the same output, and at slopes
$-2,-1,\tfrac12,3$ exactly none. Diagnostics (nats, walk-weighted): $\mathbb E_w\log n_Y=2.825$,
$\mathbb E_w\log n_{Y,J}=2.669$, $\mathbb E_w\log L_{0,J}=0.977$, and the slicing loss
$\mathbb E_w\log(n_{Y,J}/L_{r,J})$ is $1.69$ at $r=0$, $1.89$ at $r=1$, $1.72$ at $r=2$ and
$2.64$–$2.66$ at every other scanned slope. So in this graph the companions of a walk sit almost
only on the three capped slopes; a cap on any fourth small-height slope is out of reach there,
which is the failed outer-cap premise, not a failure of the identity.

## 5. Guards, limits and what was not done

* Kept: genuine walk mass $1/(N\deg_s\deg_v)$ everywhere; both degree bins; normalized and
  unnormalized entropies distinguished (§0 brackets); $T_r^2\le\mathbb E\mathcal C\le T_r$ and
  $T_r\le T_r^{(J)}$ not used or reversed; $r\ne u$ for $D\ne D'$; $(W,Y)\to Z$; the
  Round-11 identities. Exact $K_r=0$ rigidity is not used to infer $K_r\to0$ singularity.
* Not done: no positive portion of the $1/30$; no exclusion of a surviving regime on the
  original source; no adverse construction; no Lean; no replay of other members' scripts; the
  degenerate-parameter regimes of §2 are untreated; the abstract two-base law was not re-encoded.
* Finite graphs were used only as controls of an exact identity. No asymptotic statement is
  inferred from them.

## 6. Corrections record

* **Withdrawn (judge rejection 1):** the first submission stated the necessary condition as
 "$\liminf_n\mathbb E_w\log n_{Y,J}/\log M_n\ge R(h)+\liminf_n\log|R_n|/\log M_n$".
 It does not follow: the correction term in Lemma 3 is $-\log k_n+\log(1+k_n)$ (or
 $-\log k_n+\log2+\Pr_w(n_{Y,J}<k_n)\log(1+k_n)$ in the sharper form), and
 $\log(1+k_n)\ge\log k_n$, so the term cannot be replaced by $+\log k_n$. Theorem 4(2) now
 carries the corrected form and its two consequences; it is not a bankable advance.
* **Withdrawn (own revision before submission):** a summed second-moment inequality
 "$\sum_{r\in R}\sum_z L_r(z,y)^2\le2n_y^2-n_y$", false for $|R|>2n_y$; replaced by the exact
 identity in §3 (checked as C1b).
