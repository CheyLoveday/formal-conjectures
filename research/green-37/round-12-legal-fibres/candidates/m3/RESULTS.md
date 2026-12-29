# m3 (Round 12) — middle-degree-bin regularity, exact loss decomposition, and a sharp genuine-rational irregular family

Member **m3**, swarm `smy8hzmhr`, direction `d10` (middle-degree-bin regularity), Round-12 attempt `um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde`.

**Scope statement.** This artifact does **not** prove the Round-12 uniform joint cap and does **not** construct a full-premise $\mathrm{Sat}(h)$ adverse sequence. It proves:

1. an exact **classification** of admissible middle-degree incidence profiles on the genuine source: they are precisely the row/column degree data of an arbitrary simple bipartite graph with $N$ edges (and every such graph has a rational direction-unique realization);
2. the exact three-way full-$J$ loss decomposition on the genuine chain, including both middle-degree bins, with an explicit exact upper bound for the middle-degree-bin term in terms of the middle v-degree moment;
3. an explicit **irregular family** $G_1^{\times k}$ of genuine direction-unique rational graphs ($N_k=5^k$, $17^k$ genuine walks) on which the middle-degree-bin loss alone is $\bigl(\theta+o(1)\bigr)k=\bigl(\theta/\log 5+o(1)\bigr)\log N_k$ with $\theta=\frac{13}{20}\log 2-\frac14\log 5=0.048186189\ldots>0$, while all direction-membership and legal-middle losses are computed exactly and linearly. Thus the middle-degree-bin loss is not $O(1)$ or $O(\log\log N)$ on the genuine rational source class; it can consume a positive constant fraction of $\log N$. Any proof of the Round-12 target must use the outer-cap/moving-height/$\mathrm{Sat}(h)$ regime to control the bin multiplicity ratio, not merely dyadic algebra, genuine weights or the middle-degree marginals.
4. Exact rational checks of genuine walk masses, both bins, recoveries, $T_r=\frac{19}{20}$, $T_r^{(J)}=1$, $\mathbb E\mathcal C_{O_r}=\frac{23}{25}$ and the guards $T_r^2\le\mathbb E\mathcal C_{O_r}\le T_r$, $T_r\le T_r^{(J)}$, on $G_1$ (and exact products for $G_2,G_3$), plus the analytic $\Theta(\log N)$ theorem for all $k$ proved from the exact binomial formula (not from finite trends).

All source conventions are Davis's pinned $P_\ell(a,d)=a+\ell d$, with $s\ne v$, $r\notin\{s,u\}$, $c\ne0$; the genuine chain is $B$ uniform on $G$, $A$ and $C$ independent uniform in the $P_s(B)$- and $P_v(B)$-fibres; walk mass is $1/(N\deg_s(B_\xi)\deg_v(B_\xi))$; both middle-degree bins are $J_1=\lfloor\log_2\deg_s(P_s(B))\rfloor$ and $J_2=\lfloor\log_2\deg_v(P_v(B))\rfloor$. Entropies are natural-log unless a base is displayed; normalized statements are explicitly labeled.

**Bankable-outcome assessment (lead owns lifecycle).** This is a **sharp
reconstruction / obstruction (outcome 5)**, not a joint-cap proof and not an
adverse Sat sequence. It excludes the surviving proof route that treats the
middle-degree-bin loss as negligible or as controlled by bin entropy on the
general genuine rational source (Theorem 3), classifies the full admissible
middle-degree incidence profiles (Theorems 1–2), and leaves the strictly
narrower nonredundant obligation (MBR) for the outer-capped $\mathrm{Sat}(h)$
source. Exact hostile controls and polarity checks are supplied in
`checks.py`; no canonical file, journal, admission, release or other-member
directory is touched.

---

## 1. Exact middle-degree incidence classification

Let $G$ be a finite direction-unique rational graph, $N=|G|$, $\mathcal D=d(G)$ (so $|\mathcal D|=N$), and let $C_D\in G$ denote the unique line of direction $D$. For $U\in P_s(G)$ and $V\in P_v(G)$ put
$$
A_U:=\{D\in\mathcal D:\ P_s(C_D)=U\},\qquad
B_V:=\{D\in\mathcal D:\ P_v(C_D)=V\}.
$$

**Theorem 1 (partition/intersection classification).**
1. $\{A_U:U\in P_s(G)\}$ and $\{B_V:V\in P_v(G)\}$ are two partitions of $\mathcal D$, with block sizes $|A_U|=\deg_s(U)$ and $|B_V|=\deg_v(V)$.
2. For every $U\in P_s(G)$ and $V\in P_v(G)$,
   $$
   |A_U\cap B_V|=
   \begin{cases}1,&\text{if the unique ambient line through }U\text{ at }s\text{ and }V\text{ at }v\text{ belongs to }G,\\ 0,&\text{otherwise.}\end{cases}
   $$
   In particular $|A_U\cap B_V|\le1$.
3. The incidence matrix $M_G=(\mathbf 1_{A_U\cap B_V\ne\emptyset})_{U,V}$ is a simple bipartite graph with $N$ edges, row sums $\deg_s(U)$ and column sums $\deg_v(V)$; its edges are in bijection with $G$ via $B\mapsto(P_s(B),P_v(B))$. The two middle degree bins on an edge $B$ are $\bigl(\lfloor\log_2\deg_s(P_s(B))\rfloor, \lfloor\log_2\deg_v(P_v(B))\rfloor\bigr)$.

*Proof.* Every line $C_D$ has one $P_s$-value and one $P_v$-value, giving the two partitions and the block sizes. If $D\in A_U\cap B_V$, then $C_D$ passes through $U$ at $s$ and $V$ at $v$; since $s\ne v$ two points at distinct parameters determine a line, so this ambient line is unique and no second direction can lie in $A_U\cap B_V$. Conversely, if that ambient line is in $G$, its direction lies in both blocks. The remaining statements are immediate from direction uniqueness. $\square$

**Theorem 2 (arbitrary simple bipartite realization over $\mathbb Q$).**
Conversely, let $M$ be any simple bipartite graph with left vertices $X$, right vertices $Y$, no isolated vertices, and $N$ edges. Choose rational coordinates $x_U$ ($U\in X$) and $y_V$ ($V\in Y$) such that all differences $d_{UV}=y_V-x_U$ over edges $(U,V)\in E(M)$ are pairwise distinct. Define
$$
G_M:=\bigl\{((x_U,),(d_{UV},)):\ (U,V)\in E(M)\bigr\}\subset\mathbb Q\times\mathbb Q
$$
with $s=0$, $v=1$ and $P_t(a,d)=a+td$. Then $G_M$ is a finite direction-unique rational graph, $P_0(G_M)=X$, $P_1(G_M)=Y$, and $M_{G_M}=M$; in particular $\deg_0(x_U)=\operatorname{rowdeg}_M(U)$ and $\deg_1(y_V)=\operatorname{colddeg}_M(V)$.

*Proof.* There are finitely many forbidden rational equations $y_V-y_{V'}=x_U-x_{U'}$ (two distinct edges must not get equal differences), and also $x_U\ne x_{U'}$, $y_V\ne y_{V'}$; over the infinite field $\mathbb Q$ one chooses the coordinates successively to avoid all forbidden values. Then the directions $d_{UV}$ are pairwise distinct, $P_0$ reads $x_U$, and $P_1$ reads $x_U+d_{UV}=y_V$. The blocks of Theorem 1 are the sets of edge differences incident to each vertex, so $M_{G_M}=M$. $\square$

Consequently **no pure middle-degree regularity** (comonotonicity of the two degrees, a forbidden bin pair, an interval restriction, or a deterministic relation between $J_1$ and $J_2$) follows from direction uniqueness alone. Outer caps and the Sat(h) regime are indispensable. The exact checks realize a non-monotone profile (left degrees $(3,1)$, right degrees $(2,1,1)$) with degree pairs $(3,2),(3,1),(3,1),(1,2)$.

---

## 2. Exact full-$J$ legal loss decomposition and the middle-degree-bin term

Fix an occurring output $o=(z,y)=(Z_r,Y)$ of the genuine chain and put
$$
D_0:=\frac{y-z}{c},\qquad \lambda:=\frac{u-r}{c}\ne0,
\qquad
\mathcal C(z):=\{A'\in G:\ P_r(A')=z\}.
$$
For $A'\in\mathcal C(z)$ let $U_{A'}:=P_s(A')$, $a_{A'}:=\deg_s(U_{A'})$, $J_1(A'):=\lfloor\log_2 a_{A'}\rfloor$, and $D_{A'}:=D_0-\lambda d(A')$. Define
$$
n_{z,J_1}:=\#\{A'\in\mathcal C(z):J_1(A')=J_1\},
$$
$$
L_{\rm dir}(o,J_1):=\{A'\in\mathcal C(z):J_1(A')=J_1,\ D_{A'}\in\mathcal D\},
$$
$$
L_{\rm leg}(o,J_1):=\{A'\in L_{\rm dir}(o,J_1):\ (U_{A'},V_{D_{A'}})\in E\},
$$
where $E=\{(P_s(B),P_v(B)):B\in G\}$, and for a bin pair $J=(J_1,J_2)$
$$
L_J(o):=\{A'\in L_{\rm leg}(o,J_1):\ \lfloor\log_2\deg_v(V_{D_{A'}})\rfloor=J_2\}.
$$
Exact middle-completion reconstruction (Round-11 Lemma 2/Proposition 6) identifies $L_o:=L_{\rm leg}(o,J_1)$ as the set of legal walks at $o$, and $L_J(o)$ as the legal walks at $o$ with full middle-degree label $J$. For almost every $(o,J)$ ($m_{o,J}>0$, $L_o\ne\emptyset$), the per-output loss splits into three nonnegative pieces
$$
\log\frac{n_{z,J_1}}{|L_J(o)|}
=
\underbrace{\log\frac{n_{z,J_1}}{|L_{\rm dir}|}}_{\text{direction membership}}
+\underbrace{\log\frac{|L_{\rm dir}|}{|L_{\rm leg}|}}_{\text{legal middle}}
+\underbrace{\log\frac{|L_{\rm leg}|}{|L_J|}}_{\text{middle-degree-bin }J_2}.
\tag{2.1}
$$
Let
$$
\mathcal B_r:=
\mathbb E_\xi\log\frac{|L_{\rm leg}(O_r,J_1(\xi))|}{|L_{O_r,J(\xi)}|},
\qquad
\mathcal L_r:=
\mathbb E_\xi\log\frac{n_{Z_r,J_1(\xi)}}{|L_{O_r,J(\xi)}|}
\ge\mathcal B_r\ge0.
\tag{2.2}
$$
Taking expectations in (2.1) gives the exact loss ledger, with no omitted stratum or weight: $\mathcal L_r=\mathcal L_{\rm dir}+\mathcal L_{\rm leg}+\mathcal B_r$. By Proposition 13 of Round-11 m11, $\mathcal L_r=I(A;Y\mid Z_r)+O(\log\log N)$ (the Round-11 correction notice applies; the false Round-10 forms are not used).

**Exact bound for the middle-degree-bin piece.** For an output $o$ and $J_1$ let $M:=|L_{\rm leg}(o,J_1)|$ and for each occurring $J_2$ let $m_{J_2}:=|L_J(o)|$, so $M=\sum_{J_2}m_{J_2}$. Every walk in $(o,J_1)$ has mass $w_\xi=1/(Na_\xi b_\xi)$ with $a_\xi<2^{J_1+1}$ and $b_\xi<2^{J_2+1}$, hence
$$
\sum_{\xi:O_r(\xi)=o,\ J_1(\xi)=J_1}w_\xi\log\frac{M}{m_{J_2(\xi)}}
\le \frac{1}{N2^{J_1}}\sum_{J_2}\frac{m_{J_2}}{2^{J_2}}
\log\frac{M}{m_{J_2}}. \tag{2.3}
$$
Consequently, using $\sum_{J_2\ {\rm occurring}}2^{-J_2}\le2$,
$$
\mathcal B_r
\le \log\sum_{o,J_1,J_2}p_{o,(J_1,J_2)}\frac{M_{o,J_1}}{m_{o,(J_1,J_2)}}
\le \log\!\Bigl(4\,\mathbb E_\xi\bigl[\deg_v(P_v(B_\xi))\bigr]\Bigr),
\tag{2.4}
$$
where $p_{o,J}$ is the genuine joint output/bin mass and $\mathbb E_\xi[\deg_v(P_v(B_\xi))]=\frac1N\sum_{V\in P_v(G)}\deg_v(V)^2$. Indeed, $Z_{o,J}/m_{o,J}\le2^{-J_1-J_2}$ and $\sum_{J_2}2^{-J_2}\le2$ give $\sum p_{o,J}M/m\le(2/N)\sum_\xi2^{-J_1(\xi)}\le(4/N)\sum_\xi1/\deg_s(P_s(B_\xi))=4\,\mathbb E_\xi[\deg_v(P_v(B_\xi))]$, then Jensen. Under outer caps at two distinct available slopes, every fibre of every available projection has size at most $M^{1+o(1)}$ (a pencil through a point at one available slope injects under any other available projection), so (2.4) is at most $(1+o(1))\log M$; it gives no uniform small constant and is not enough for the Round-12 slack. This is exactly why the sharp family below matters.

---

## 3. Exact irregular family: the 5-line graph and its Cartesian powers

Take $s=0$, $v=1$, $u=2$, $r=3$, $c=1$, and the explicit finite direction-unique rational graph in $\mathbb Q^1$
$$
G_1=\bigl\{
L_1=(-3,1),\ L_2=(-6,2),\ E_0=(-102,100),\
E_1=(-103,101),\ E_2=(-104,102)\bigr\},
\tag{3.1}
$$
where a line is $(a,d)$ and $P_t(a,d)=a+td$. The five directions $1,2,100,101,102$ are pairwise distinct. The $P_0$-values $-3,-6,-102,-103,-104$ are distinct, so every line has $\deg_s=1$; the $P_1$-values are
$$
P_1(L_1)=P_1(E_0)=P_1(E_1)=P_1(E_2)=-2,\qquad P_1(L_2)=-4,
$$
so $\deg_v(-2)=4$ and $\deg_v(-4)=1$. Thus the two middle degrees of the five lines are $(1,4)$ for $L_1,E_0,E_1,E_2$ and $(1,1)$ for $L_2$; in particular $J_1=0$ on every line and $J_2\in\{0,2\}$, with both bins realized.

**Exact base enumeration (17 genuine walks, 16 outputs).**
Because every $P_0$-fibre is a singleton, $B=L_i$ or $E_i$ and $A=B$; $C$ runs over the $P_1$-fibre of $B$. Hence there are $4\cdot4+1=17$ walks: $16$ walks of weight $1/(5\cdot1\cdot4)=1/20$ and one walk $(L_2,L_2,L_2)$ of weight $1/5$. The output fibres are:
- one output $(Z_r,Y)=(0,0)$ with two walks: $(L_1,L_1,L_1)$ of weight $1/20$ and degree pair $(1,4)$, and $(L_2,L_2,L_2)$ of weight $1/5$ and degree pair $(1,1)$; their full-$J$ cells are distinct singletons;
- fifteen singleton outputs, each with one walk of weight $1/20$ and degree pair $(1,4)$.

In particular the total mass is $16/20+1/5=1$, and on $G_1$ every full-$J$ stratum at every output is a singleton. Direct exact rational evaluation (`checks.py`, all arithmetic in `Fraction`) gives:
$$
T_r=\frac{19}{20},\qquad T_r^{(J)}=1,\qquad
\mathbb E\mathcal C_{O_r}=\frac{23}{25},
\tag{3.2}
$$
so $T_r^2=\frac{361}{400}\le\frac{23}{25}=\frac{368}{400}\le\frac{19}{20}=T_r$, $T_r\le T_r^{(J)}$, and $T_r^{(J)}=1\le9\cdot\frac{19}{20}=B^2T_r$ with $B=1+\lfloor\log_2 5\rfloor=3$. Also $H(\Xi)=\log_2 5+\frac85$, $H(O_r)=2+\frac34\log_2 5$, $w_r=\frac14\log_2 5-\frac25=H(J\mid O_r)$ and $\mathbb E\log_2 L_{O_r,J}=0$, exactly as required by $w_r=H(J\mid O_r)+\mathbb E\log_2 L-\mathbb E D_J$ with $D_J=0$.

**Exact base loss pieces (natural logs).**
At the fifteen singleton outputs all three ratios in (2.1) are $1$. At $(0,0)$ the two walks have $n=L_{\rm dir}=L_{\rm leg}=2$ and $L_J=1$ in each of the two $J_2$ cells; the bin contribution is $(1/20+1/5)\log 2=\frac14\log2$. At $(0,99),(0,100)$ one has $n=L_{\rm dir}=2$, $L_{\rm leg}=L_J=1$, each contributing $\frac1{20}\log2$ to the legal-middle term. At $(0,101)$ one has $n=2$, $L_{\rm dir}=L_{\rm leg}=L_J=1$, contributing $\frac1{20}\log2$ to the direction term. Therefore
$$
\mathbb E_1\log\frac{n}{L_{\rm dir}}=\frac{\log2}{20},\qquad
\mathbb E_1\log\frac{L_{\rm dir}}{L_{\rm leg}}=\frac{\log2}{10},\qquad
\mathcal B_1=\frac{\log2}{4}.
\tag{3.3}
$$

**Cartesian powers.** For $k\ge1$ let $G_k:=G_1^{\times k}\subset\mathbb Q^k$ with line tuples and coordinatewise $P_t$; direction uniqueness holds because the coordinate directions are distinct, $N_k=|G_k|=5^k$. The genuine chain on $G_k$ factorizes as the product of $k$ independent base genuine chains (the uniform $B$ and the conditional fiber draws are product draws), so $G_k$ has $17^k$ genuine walks and $16^k$ outputs.

Because every line has $\deg_s=1$, $J_1=0$ everywhere on $G_k$. For every product output $o=(o_1,\dots,o_k)$ the candidate, direction and legal-middle sets in Section 2 are Cartesian products of the corresponding base sets: $n_o=\prod_i n_{o_i}$, $|L_{\rm dir}(o)|=\prod_i|L_{\rm dir}(o_i)|$, $|L_{\rm leg}(o)|=\prod_i|L_{\rm leg}(o_i)|$. Hence the logarithms add coordinatewise and, since output coordinates are i.i.d. under the product genuine law,
$$
\mathbb E_k\log\frac{n}{L_{\rm dir}}=\frac{k\log2}{20},\qquad
\mathbb E_k\log\frac{L_{\rm dir}}{L_{\rm leg}}=\frac{k\log2}{10}
\quad\text{for every }k\ge1.
\tag{3.4}
$$
For the bin piece, only the product output coordinates whose base output is $o_0=(0,0)$ contribute a non-trivial binary degree choice: such a coordinate has two completions with $\deg_v=4$ and $1$; every one of the fifteen singleton base outputs contributes a common factor $4$ to the middle v-degree, which shifts $J_2$ by $2$ and cancels in the ratio $|L_{\rm leg}|/|L_J|$. If a product output has $m$ coordinates of type $o_0$ (and $k-m$ singleton coordinates), its legal fibre has $2^m$ completions; the completions with exactly $j$ of those $m$ coordinates in the $b=4$ state have product $b=4^j$ (times the common $4^{k-m}$), all lie in the exact bin $J_2=2(j+k-m)$, and number $\binom mj$. The genuine conditional weights of these completions are proportional to $\binom mj4^{-j}$, i.e.\ $J\sim\mathrm{Bin}(m,1/5)$. Thus, with
$$
G_m:=\frac{\sum_{j=0}^{m}\binom mj4^{-j}
\log\!\bigl(2^m/\binom mj\bigr)}{(5/4)^m}\qquad(m\ge0),
\tag{3.5}
$$
the exact bin loss of $G_k$ is
$$
\boxed{\ \mathcal B_k=\sum_{m=0}^{k}\binom km
\Bigl(\frac14\Bigr)^m\Bigl(\frac34\Bigr)^{k-m}G_m\ }
\tag{3.6}
$$
because a base coordinate output is $o_0$ with probability $1/4$ and one of the fifteen singleton outputs with total probability $3/4$. Equations (3.4)–(3.6) are exact for every $k$; the right side of (3.6) matches direct full enumeration of $G_k$ for $k=1,2,3$ in `checks.py`.

**Theorem 3 (sharp middle-degree-bin loss).** With
$$
D:=\log2-H(1/5)=\frac{13}{5}\log2-\log5=0.192744757021757\ldots>0,
$$
where $H(\alpha)=-\alpha\log\alpha-(1-\alpha)\log(1-\alpha)$, one has
$$
\lim_{k\to\infty}\frac{\mathcal B_k}{k}
=\frac{D}{4}
=\theta:=\frac{13}{20}\log2-\frac14\log5
=0.048186189255439\ldots>0.
\tag{3.7}
$$
In particular $\mathcal B_k=\Theta(k)=\Theta(\log N_k)$; the full-$J$ legal loss satisfies
$$
\mathcal L_k=\Bigl(\frac{4}{5}\log2-\frac14\log5+o(1)\Bigr)k,
\qquad
\frac{\mathcal L_k}{\log N_k}
=\frac45\log_5 2-\frac14+o(1)
=0.094541246458714\ldots+o(1),
\tag{3.8}
$$
and the middle-degree-bin term alone is $\bigl(\frac{13}{20}\log_5 2-\frac14+o(1)\bigr)\log N_k=(0.029939762747705\ldots+o(1))\log N_k$.

*Proof.* Under $J\sim\mathrm{Bin}(m,1/5)$, $J/m\to1/5$ in probability, while for every $m,J$ one has $0\le\frac1m\log(2^m/\binom mJ)\le\log2$ and, when $J/m\to\alpha\in(0,1)$, Stirling's formula gives $\frac1m\log\binom mJ\to H(\alpha)$. Dominated convergence yields $G_m/m\to D$. Since $0\le G_m/m\le\log2$ also for small $m$ (with $G_0=0$), and $M\sim\mathrm{Bin}(k,1/4)$ satisfies $M/k\to1/4$ in probability with $0\le M/k\le1$, dominated convergence in (3.6) gives $\mathcal B_k/k\to\frac14D=\theta$. The value of $D$ follows from $H(1/5)=\log5-\frac85\log2$. Adding (3.4) gives (3.8). $\square$

For a completely elementary lower bound (no dominated convergence), note that for $J\sim\mathrm{Bin}(m,1/5)$ and $E_m=\{m/10\le J\le3m/10\}$, Chebyshev gives $\Pr(E_m)\ge1-16/m\ge1/2$ for $m\ge32$; on $E_m$, $\binom mJ\le e^{mH(J/m)}\le e^{mH(3/10)}$ (using the standard $\binom m{pm}\le p^{-pm}(1-p)^{-(1-p)m}$), so $G_m\ge m\bigl(\log2-H(3/10)\bigr)/2$ with $\log2-H(3/10)=0.08228\ldots>0$. Chebyshev for $M\sim\mathrm{Bin}(k,1/4)$ restricted to $[k/8,3k/8]$ gives $\mathcal B_k\ge c_0k$ for all $k\ge256$ with an explicit absolute $c_0>0$; the upper bound $\mathcal B_k\le(\log2)k/4$ follows from $G_m\le m\log2$ and $\mathbb E M=k/4$. Thus $\mathcal B_k=\Theta(k)$ is proved analytically for all large $k$.

---

## 4. Consequence for Round-12 and the new nonredundant obligation

The family $G_k$ is an exact finite direction-unique rational graph sequence with genuine masses, both middle-degree bins retained, every recovery, and exactly computed $T_k,T_k^{(J)},\mathbb E\mathcal C_{O_r}$. It shows:

- constant s-degree ($a=1$) and a binary v-degree set $\{1,4\}$ do **not** force small middle-degree-bin loss: $\mathcal B_k=\theta k+o(k)$;
- the bin loss can exceed the bin entropy $H(J\mid O_r)$: already on $G_1$, $\mathcal B_1=\frac14\log2=0.173287\ldots$ nats whereas $H(J\mid O_r)=\frac14H(1/5)=0.125101\ldots$ nats (exact certificate: $2^{13}=8192>3125=5^5$); asymptotically $\mathcal B_k=\Theta(k)$ while $H(J\mid O_r)=O(\log k)$;
- the direction and legal-middle losses are not the sole carriers of the $\log N$ loss; the middle-degree-bin term is genuinely non-negligible and can have a positive asymptotic slope $0.029939\ldots$ relative to $\log N$ (comparable to the Round-12 missing slack $1/30=0.033333\ldots$).

**Important scope guard.** $G_k$ is **not** a $\mathrm{Sat}(h)$ or full-premise adverse sequence. $G_1$ has exactly the five collision slopes $\{1,3,\frac{48}{49},\frac{49}{50},\frac{97}{99}\}$ and at every other rational $t$ has $|P_t(G_1)|=5$; hence for any unbounded rational-height roster with bounded exceptions, $M\ge |P_t(G_k)|=|P_t(G_1)|^k=5^k=N_k$ at a generic roster slope, so the effective height of $G_k$ tends to $1$ and the outer caps fail. This family is a sharp **control/obstruction** on the full genuine-rational source class, not a Green-37 counterexample.

**New nonredundant geometric obligation (MBR).** On the exact Round-12 source under $\mathrm{Sat}(h)$, moving heights, outer caps and fresh global $q$-maximality, one must control the middle-degree-bin multiplicity ratio separately or jointly:
$$
\exists\,\eta_{\rm bin}=\eta_{\rm bin}(h)\ge0\ \text{uniformly on the available roster:}\qquad
\mathcal B_r\le \eta_{\rm bin}\log M+o(\log M),
\tag{MBR}
$$
with the three losses obeying $\eta_{\rm dir}+\eta_{\rm leg}+\eta_{\rm bin}\le h-x_r-R(h)+o(1)$, or prove directly a full-$J$ count that absorbs the bin term. Theorem 3 proves that (MBR) is **not** a consequence of direction uniqueness, genuine posterior weights, both bins, the dyadic sandwich, or the marginal middle-degree distributions: the exact same identities hold on $G_k$ with $\mathcal B_k=\Theta(\log N_k)$. Thus any valid Round-12 proof must use the outer-cap/$\mathrm{Sat}(h)$ geometry specifically to suppress bin multiplicity; this obligation is strictly narrower than a generic full-$J$ entropy restatement and cannot be dropped from the ledger.

---

## 5. Executed checks and premise audit

`checks.py` (pure Python `fractions`, no floating-point assertions) verifies:

1. Theorem 1 partition/intersection classification on $G_1$;
2. Theorem 2 non-monotone bipartite profile realization;
3. all recoveries and genuine masses on every walk of $G_1$;
4. exact rational guards on $G_1$: $T_r=\frac{19}{20}$, $T_r^{(J)}=1$, $\mathbb E\mathcal C=\frac{23}{25}$, $T_r^2\le\mathbb E\mathcal C\le T_r$, $T_r\le T_r^{(J)}\le9T_r$;
5. exact products $G_1,G_2,G_3$ ($N=5,25,125$; walks $17,289,4913$; outputs $16,256,4096$), exact $T_k=(19/20)^k$, $\mathbb E\mathcal C_k=(23/25)^k$, guard inequalities at $k=1,2,3$;
6. exact direction/legal loss coefficients $k/20$ and $k/10$ (of $\log2$), and exact agreement of (3.6) with direct enumeration for $k=1,2,3$ using certified rational $\operatorname{atanh}$-series intervals for every logarithm (width $<10^{-27}$);
7. hostile controls: $\mathcal B_1>H(J\mid O)$ (exact interval + integer certificate $2^{13}>5^5$), constant s-degree/binary v-degree, and the non-Sat projection control (generic $|P_t(G_1)|=5$).

Run: `python3 checks.py` (output `checks.out`, exit 0, `ALL EXACT CHECKS PASSED`).

| Obligation | Status |
|---|---|
| Original direction-unique rational graph | Yes: all theorems for arbitrary finite such graphs; $G_k$ explicit over $\mathbb Q$. |
| Genuine sampled chain / legal middle support | Yes: $B$ uniform, conditional uniform fibres, walk mass $1/(N\deg_s\deg_v)$, legal $(U,V)$ middle completion retained everywhere. |
| Both middle-degree bins | Yes: $J_1,J_2$ both defined and retained; $G_k$ has $J_1=0,J_2\in\{0,2\}$; a separate non-monotone realization has both degrees varying. |
| $T_r^2\le\mathbb E\mathcal C\le T_r$, $T_r\le T_r^{(J)}$ | Exact rational checks on $G_1,G_2,G_3$; no reversal. |
| Normalized vs unnormalized | Statement of $\mathcal L_r$, $\mathcal B_r$ in natural logs; normalized ratios explicitly divided by $\log N_k$ only where stated. |
| Outer caps / moving heights / fresh $q$ | Not used for the control family; explicitly verified to fail on $G_k$ (effective height $1$). They remain the missing inputs for (MBR). |
| Full-premise adverse sequence | **Not supplied**; $G_k$ is a finite/genuine-rational sharp obstruction only. |
| Lean / canonical edits / submissions | None performed; no canonical or other-member files modified. |
