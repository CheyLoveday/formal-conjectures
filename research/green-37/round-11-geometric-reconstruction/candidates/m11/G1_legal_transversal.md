# G1 — legal transversal: exact weighted incidence, independence rigidity, and the narrowed obligation

Member m11 (lead A1, lane G1), swarm smy7zdvbv, round 11, attempt
`um-f70fa042aee60627e699037b7de4afe45374bad28528d0437dde78a48cb59941`.

## Outcome (bankable category 5, with a new exact structural theorem)

I did **not** prove the uniform cap $H(Z_r,W_r)/\log M\le h+(2h-2)/h+o(1)$ and did **not**
construct a full-premise adverse sequence. The results below are exact, finite,
fully proved and machine-checked on genuine chains:

1. **Exact posterior, legal fibre, and weighted-incidence formulas** for the genuine
   sampled chain (Lemmas 1–5, Proposition 6). The legal middle line enters exactly
   through $(U,V)$: a direction $D$ is legal at $U$ iff the line through $U$ at $s$ and
   $P_v(C_D)$ at $v$ lies in $G$.
2. **A new exact identity chain** (Proposition 7): $z_r\ge a=2h-2$ with equality iff
   $U\perp W_r$; $w_r=h-x_r-J_r$; $J_r+K_r=z_r-a$. In particular the mandated identity
   $I(Z_r;U\mid W_r)=x_r+1-h-K_r$ follows from the exact conditional independence
   $Z_r\perp W_r\mid U$.
3. **Independence rigidity (Theorem 8, Corollary 9, Proposition 10).** $K_r=0$ is
   equivalent to an exact "pencil-balance" of the $W_r$-posterior on the $P_r$-fibres,
   and the balanced deviations are exactly the kernel of the pencil-incidence matrix
   $\mathcal N_r$. If $\ker\mathcal N_r=0$ then $K_r=0$ forces $z_r=a$ and $w_r=h-x_r$.
   Hence any sequence with the rigid old-cap profile ($K_r\to0$, $z_r\to3/2>4/3$) must
   have a singular pencil-incidence matrix at every available slope where the deficit
   is produced. A genuine rational family realises the singular case with $K_r=0$
   exactly (so legality alone never forces $K_r>0$), and genuine graphs with
   $\ker\mathcal N_r=0$ all have $K_r>0$ whenever $z_r>a$.
4. **The max-atom route is strictly stronger than the target (Propositions 11–12).**
   With the stratified maximum atom $T_r^{(J)}$, $T_r\le T_r^{(J)}\le4\,\mathbb E_\xi[1/|L_J(\xi)|]$;
   the collision satisfies $T_r^{\,2}\le Q_1=\mathbb E\mathcal C_{O_r}\le T_r$ (it does not dominate
   the maximum atom), and $Q_\epsilon\le\min(4^\epsilon\mathbb E|L_J|^{-\epsilon},Q_1^\epsilon)$. Genuine
   chains separate these by unbounded factors. The max-atom bound $T_r\le M^{-R(h)+o(1)}$
   is therefore not the right intermediate target; the entropy-weighted stratified
   legal fibre is.
5. **A strictly narrower, incidence-form obligation (Proposition 13 / Obligation G1).**
   The whole deficit $h-x_r-w_r$ equals, up to $O(\log\log N)$, a pure incidence loss
   between the $P_r$-pencil and the full-$J$ legal fibre (both degree bins), written on
   the direction set and split into three nonnegative mechanisms (direction membership;
   legal middle line; middle-degree bin).

All finite claims are checked exactly (rational arithmetic) by `g1_exact.py` /
`run_all.py`; outputs and hashes are in `G1_checks.md` and `SHA256SUMS`.
No Lean formalisation was produced; no asymptotic claim is made.

---

## 0. Source population and notation (exact)

$G$ is a finite set of lines $g=(a,d)$, $a,d\in V$ a rational vector space, with
pairwise distinct directions $d$. $P_t(g)=a+td$. Parameters $s,v,u,r\in\mathbb Q$,
$c\ne0$, with $s\ne v$, $u\ne s$, $r\notin\{s,u\}$. Write $N:=|G|$, $d(G)$ for the
direction set, and for $D\in d(G)$ let $C_D$ be the unique line of direction $D$
(direction uniqueness). Put
$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),\quad X=P_u(A),\quad Y=X+cD,$$
$$Z_r=P_r(A),\quad W_r=U+\lambda_rD,\quad \lambda_r=c\frac{r-s}{r-u}\ne0,\quad O_r=(Z_r,Y).$$

**Genuine sampled chain (Davis strict.md §2).** $B$ uniform on $G$; given $B$, $A$
uniform among the lines of $G$ through $P_s(B)$ at $s$ and, independently, $C$ uniform
among the lines of $G$ through $P_v(B)$ at $v$. Define
$$\deg_s(U)=\#\{g\in G:P_s(g)=U\},\qquad \deg_v(V)=\#\{g\in G:P_v(g)=V\},$$
$$E=\{(P_s(g),P_v(g)):g\in G\}\quad(\text{the graph of a bijection, as }s\ne v),$$
$$V_D:=P_v(C_D),\qquad \Lambda_U:=\{D\in d(G):(U,V_D)\in E\},$$
$$P_r^{-1}(z)=\{g\in G:P_r(g)=z\},\qquad n_z=|P_r^{-1}(z)|,\qquad
\mathcal U(z)=\{P_s(g):g\in P_r^{-1}(z)\},\qquad \mathcal D_z=\{d(g):g\in P_r^{-1}(z)\}.$$
The map $g\mapsto(P_s(g),P_r(g))$ is injective (two distinct parameters determine a
line), so $A\mapsto U_A:=P_s(A)$ is a bijection $P_r^{-1}(z)\to\mathcal U(z)$ and
$g\mapsto d(g)$ is a bijection $P_r^{-1}(z)\to\mathcal D_z$; both sets have $n_z$
elements. All entropies are in bits. The letter $M$ (the scale) and normalisation by
$\log M$ appear only in §4.

**Lemma 1 (walk mass, marginals, local law).** For every legal triple $(A,B,C)$,
$$\Pr(\Xi=(A,B,C))=\frac{1}{N\,\deg_s(U)\deg_v(V)}.$$
Each of $A,B,C$ is uniform on $G$; $A\perp C\mid B$; for every line $A$ and
$D_0\in d(G)$, with $U=P_s(A)$,
$$\Pr(D=D_0\mid A)=\Pr(D=D_0\mid U)=\frac{[D_0\in\Lambda_U]}{\deg_s(U)\deg_v(V_{D_0})}.$$
*Proof.* $\Pr(B)=1/N$; the two conditional draws are uniform on fibres of sizes
$\deg_s(U)$, $\deg_v(V)$. Uniformity of $A$: $\Pr(A=a)=\sum_{B:P_s(B)=P_s(a)}\frac1N\frac1{\deg_s(P_s(a))}
=\deg_s(P_s(a))\frac1{N\deg_s(P_s(a))}=\frac1N$; same for $C$. For the local law,
given $U$ the variable $B$ is uniform among the $\deg_s(U)$ lines through $U$ at $s$,
independent of $A$, and given $B$, $\Pr(C=C_{D_0}\mid B)=[V_{D_0}=P_v(B)]/\deg_v(V_{D_0})$;
exactly one $B$ (the line through $U$ at $s$ and $V_{D_0}$ at $v$) satisfies the bracket,
and it does so iff $(U,V_{D_0})\in E$. ∎

## 1. Exact legal fibre, posterior and weighted incidence

**Lemma 2 (legal fibre).** Fix $o=(z,y)$. The walks with $O_r=o$ are in bijection with
$$L(o)=\Big\{A\in P_r^{-1}(z):\ D^A_y:=\frac{y-P_u(A)}{c}\ \in\Lambda_{P_s(A)}\Big\},$$
through $A\mapsto(A,B_A,C_{D^A_y})$, where $B_A$ is the line through $P_s(A)$ at $s$ and
$V_{D^A_y}$ at $v$ (which lies in $G$ exactly when $A\in L(o)$). Each such walk has mass
$\frac{1}{N\deg_s(U_A)\deg_v(V_{D^A_y})}$. In particular $(U,O_r)$ determines the walk.
*Proof.* Given a walk with $O_r=o$: $P_r(A)=z$ and $y=P_u(A)+cd(C)$, so $d(C)=D^A_y$;
direction uniqueness forces $C=C_{D^A_y}$, then $V=V_{D^A_y}$, then $B$ is the unique
line through two distinct-parameter points $U$ and $V$, and $B\in G$ iff
$(U_A,V_{D^A_y})\in E$, i.e. $D^A_y\in\Lambda_{U_A}$. Conversely each $A\in L(o)$ gives
one walk by Lemma 1's local law. Since $U_A$ determines $A$ given $z$ ($r\ne s$),
distinct $A\in L(o)$ have distinct $U_A$. ∎

**Lemma 3 (genuine posterior).** For $o$ with $p_o:=\Pr(O_r=o)>0$,
$$p_o=\frac1N\sum_{A\in L(o)}\frac{1}{\deg_s(U_A)\deg_v(V_{D^A_y})},\qquad
\pi_o(A)=\frac{1}{N\,\deg_s(U_A)\deg_v(V_{D^A_y})\,p_o}\quad(A\in L(o)).$$
The posterior weight of $A$ depends on $A$ only through $U_A$ and the direction
$D^A_y$ that $o$ forces at $U_A$. ∎ (Lemma 2.)

**Lemma 4 (exact $T_r$).** With base-2 entropy,
$$T_r=\sum_o p_o\max_{\xi}\pi_o(\xi)=\sum_o\max_{A\in L(o)}\Pr(A,O_r=o)
=\frac1N\sum_{o}\frac{1}{\max_{A\in L(o)}\deg_s(U_A)\deg_v(V_{D^A_y})}.$$
Also $T_r\ge 2^{-H(U\mid O_r)}$, with equality iff every posterior $\pi_o$ is uniform
($p_o$-a.s.) **and** the conditional entropies $H(U\mid O_r=o)$ are constant $p_o$-a.s.
Uniformity alone is not sufficient: on the round-9 graph every posterior is uniform but
$H_o\in\{0,1\}$, and $T_r=13/18>2^{-H(U\mid O_r)}\approx0.680$ (checked).
*Proof.* $p_o\max\pi_o=\max_A\Pr(A,O_r=o)$. Pointwise $\max_A\pi_o(A)=\max_U\Pr(U\mid o)\ge2^{-H(U\mid o)}$,
with equality iff $\pi_o$ is uniform. Then AM-GM over the outputs gives
$T_r=\sum_op_o\max\pi_o\ge\sum_op_o2^{-H_o}\ge\prod_o(2^{-H_o})^{p_o}=2^{-\sum_op_oH_o}=2^{-H(U\mid O_r)}$,
with equality in the second step iff $2^{-H_o}$ is constant $p_o$-a.s. ∎

**Lemma 5 (direction-set form of the legal fibre).** Let $D_0:=\frac{y-z}{c}$ and
$\lambda:=\frac{u-r}{c}\ne0$. Then $L(o)\leftrightarrow\{d\in\mathcal D_z:\ D_0-\lambda d\in\Lambda_{U_d}\}$,
where $U_d=z+(s-r)d$ is the $s$-point of the line through $z$ of direction $d$.
*Proof.* $A_d=(z-rd,d)$ has $P_u(A_d)=z+(u-r)d$, so $D^{A_d}_y=(y-z-(u-r)d)/c=D_0-\lambda d$. ∎

**Proposition 6 (legal middle completion through $(U,V)$).** For $U\in P_s(G)$ and
$D\in d(G)$: $D\in\Lambda_U\iff (U,V_D)\in E\iff B(U,V_D)\in G$, where $B(U,V_D)$ is the
line through $U$ at $s$ and $V_D$ at $v$. So the second legality condition in Lemma 5
is exactly membership of the completed middle line in $G$; it is not an outer
$A_t\in G$ test. ∎ (Definition of $E$ and $V_D$.)

Consequently, for every output the legal fibre is the intersection of the pencil slice
$\mathcal D_z$ (a translate-free slice of the direction set) with the affine image
$D_0-\lambda\,\cdot$ of itself inside $d(G)$, intersected again with the legal-support
condition $(U_d,V_{D_0-\lambda d})\in E$.

## 2. Exact entropy identities

Write $H(\cdot)$ for Shannon entropies of the genuine chain. Define (unnormalised)
$$a:=H(D\mid U)=H(U,D)-H(U),\qquad J_r:=I(U;Y\mid Z_r),\qquad K_r:=I(Z_r;W_r),\qquad w_r:=H(U\mid Z_r,Y).$$

**Proposition 7 (identities).** Exactly, for every genuine chain:
(i) $H(W_r)=H(U,D)-H(U)+I(U;W_r)$; hence $H(W_r)\ge a$, with equality iff $U\perp W_r$.
(ii) $Z_r\perp W_r\mid U$ (conditional independence).
(iii) $I(Z_r;U\mid W_r)=I(Z_r;U)-I(Z_r;W_r)$, and $I(Z_r;U)=H(Z_r)+H(U)-H(A)$.
(iv) $I(U;Y\mid Z_r)=I(U;W_r\mid Z_r)$ (because $Y$ and $W_r$ determine each other
given $Z_r$ and $H(Y\mid U,Z_r)=H(cD\mid A)=a=H(W_r\mid U,Z_r)$).
(v) $H(U\mid Z_r)=H(A)-H(Z_r)$ and $w_r=H(A\mid Z_r,Y)=H(U\mid Z_r)-J_r$.
(vi) $K_r=I(U;W_r)-I(U;W_r\mid Z_r)$, i.e. $J_r+K_r=I(U;W_r)=H(W_r)-a$.
*Proof.* (i): $(U,W_r)\leftrightarrow(U,D)$ as $\lambda_r\ne0$. (ii): given $U$, $A$ is
uniform on the pencil at $U$ and independent of $B$, while $W_r$ is a function of $U$
and $D$, and $D$ is a function of $B$; so $Z_r=f(A)\perp W_r=g(U,D)\mid U$. (iii):
$I(Z;U\mid W)=I(Z;U)-I(Z;U;W)$ with interaction $I(Z;U;W)=I(Z;U)-I(Z;U\mid W)=I(Z;W)-I(Z;W\mid U)$
and $I(Z;W\mid U)=0$ by (ii); $H(Z_r,U)=H(A)$ because two distinct parameters
recover $A$. (iv): $Y=\alpha_rZ_r+\beta_rW_r$ with $\alpha_r=\frac{u-s}{r-s},\beta_r=\frac{r-u}{r-s}$,
so given $Z_r$ they determine each other; and given $A$, $X$ is known so $Y\leftrightarrow D$.
(v)–(vi): chain rule. ∎

**Normalised form (under $\mathrm{Sat}(h)$, i.e. $x_s=1$, $|G|=M^{h+o(1)}$).** With all
entropies divided by $\log M$ and $+o(1)$ suppressed, $a=2h-2$, $H(U\mid Z_r)=h-x_r$,
$$\boxed{\;z_r=a+\frac{I(U;W_r)}{\log M}\ \ge\ a,\qquad w_r=h-x_r-J_r,\qquad
J_r+K_r=z_r-a,\qquad I(Z_r;U\mid W_r)=x_r+1-h-K_r.\;}$$
So $K_r=I(Z_r;W_r)\ge0$ is the *pencil-visible* part of the $U$–$W_r$ information,
and $J_r$ is the part that survives conditioning on the pencil $Z_r$. The target
$w_r\ge R(h)$ is $J_r\le h-x_r-R(h)$, i.e. at $h=5/3$, $x_r\le1$: $J_r\le 2/15$.
Since $J_r\le z_r-a\le z_0-a=1/6$ (first cut), the whole deficit is carried by $J_r$.

## 3. Independence rigidity

For each $w$ with $\Pr(W_r=w)>0$ define $\gamma_w:P_s(G)\to[0,1]$ by
$$\gamma_w(U)=\frac{1}{N\deg_s(U)\deg_v(V_{(w-U)/\lambda_r})}\quad\text{if }(w-U)/\lambda_r\in\Lambda_U,
\qquad \gamma_w(U)=0\text{ otherwise}.$$
Let $\mathcal N_r$ be the $P_r(G)\times P_s(G)$ matrix $\mathcal N_r[z,U]=[U\in\mathcal U(z)]\in\{0,1\}$
(row sums $n_z$, column sums $\deg_s(U)$), and $\mathbf n=(n_z)_z=\mathcal N_r\mathbf 1$.

**Lemma 8a.** $\Pr(A,O_r'\!:\,W_r=w)=\gamma_w(P_s(A))$ for every line $A$ (this is
$\Pr(A,W_r=w)$, which depends on $A$ only through $P_s(A)$).
*Proof.* $\Pr(A,W_r=w)=\Pr(A)\Pr(W_r=w\mid A)=\frac1N\Pr(D=(w-U_A)/\lambda_r\mid A)$
and use Lemma 1. ∎

**Theorem 8 (pencil-balance characterization).** The following are equivalent:
(T1) $Z_r\perp W_r$ (i.e. $K_r=0$);
(T2) for every $w$ with $\Pr(W_r=w)>0$, $\ \mathcal N_r\gamma_w=\dfrac{\Pr(W_r=w)}{N}\,\mathbf n$;
(T3) for every such $w$, $\gamma_w-\dfrac{\Pr(W_r=w)}{N}\mathbf 1\in\ker\mathcal N_r$;
(T4) for every such $w$ and every $z\in P_r(G)$, the posterior of $A$ given $W_r=w$
has fibre-average exactly the prior value: $\displaystyle\frac1{n_z}\sum_{A\in P_r^{-1}(z)}\Pr(A\mid W_r=w)=\frac1N$.
*Proof.* The events $\{A=a\}$ for $a\in P_r^{-1}(z)$ partition $\{Z_r=z,W_r=w\}$, so
$\Pr(Z_r=z,W_r=w)=\sum_{A\in P_r^{-1}(z)}\gamma_w(P_s(A))=(\mathcal N_r\gamma_w)(z)$
(Lemma 8a, bijection $P_r^{-1}(z)\leftrightarrow\mathcal U(z)$). Independence means this
equals $\Pr(Z_r=z)\Pr(W_r=w)=\frac{n_z}{N}\Pr(W_r=w)$ for all $z$, which is (T2);
(T2)$\iff$(T3) because $\mathcal N_r\mathbf 1=\mathbf n$. (T4) is (T2) divided by
$n_z\Pr(W_r=w)$, using $\Pr(A\mid W_r=w)=\gamma_w(P_s(A))/\Pr(W_r=w)$. ∎

**Corollary 9 (dichotomy).** If $\ker\mathcal N_r=\{0\}$ then (T1)–(T4) imply
$\gamma_w\equiv\Pr(W_r=w)/N$, i.e. $\Pr(A\mid W_r=w)=1/N$ for every line: $A\perp W_r$.
Then $I(U;W_r)=0$ (data processing $A\to U$), $z_r=a$, $J_r=0$ and $w_r=h-x_r\ (\ge 2/3$ at
$h=5/3$, $x_r\le1)$. Contrapositively: if $\ker\mathcal N_r=\{0\}$ and $z_r>a$, then
$K_r>0$. In particular, an asymptotic sequence with $x_s=1$, $z_r\to3/2$ at $h=5/3$
and $K_r\to0$ **exactly** has $\ker\mathcal N_r\ne\{0\}$ eventually.
*Proof.* $\ker\mathcal N_r=0$ and (T3) force $\gamma_w$ constant; the constant is
$\Pr(w)/N$ and $\Pr(A\mid w)=\gamma_w/\Pr(w)$. Then use Proposition 7. ∎

**Remark (what the theorem does and does not give).** (a) It identifies the exact
geometric object that carries $K_r=0$: pencil-balanced large deviations of the
$W_r$-posterior on the $s$-points, i.e. elements of $\ker\mathcal N_r$. (b) The
quantitative step "small $K_r$ ⟹ near-balance" is **not** available through total
variation: $K_r<1/30$ normalised is $K_r\log M\le(\log M)/30\to\infty$, and
$D_{\rm KL}\ge\frac{1}{2\ln2}\|\cdot\|_1^2$ only bounds $K_r\log M$ below by a constant
when the imbalance is a fixed $\ell_1$ size — an $o(1)$ normalised statement. So the
dichotomy is exact at $K_r=0$; the quantitative stability version is open (§5).

**Proposition 10 (genuine matched-pencil family: $K_r=0$ with singular $\mathcal N_r$).**
Suppose $G=\bigsqcup_{j=1}^kG_j$ with $P_s(G)=\{U_1,\dots,U_k\}$, $|G_j|=n$ for all $j$
($N=kn$), and every $P_r$-fibre contains exactly one line of each $G_j$. Then
$Z_r\perp W_r$ (for every choice of $u,c,v$), and $\ker\mathcal N_r\supset\{f:\sum_jf(U_j)=0\}$
(dimension $k-1$). A concrete rational family: $U_j=(jL,0)$, $L>m$, directions
$(x-jL,y)$, $1\le x\le m$, $1\le y\le m'$, $s=0$, $r=1$.
*Proof.* $(\mathcal N_r\gamma_w)(z)=\sum_j\gamma_w(U_j)$ is independent of $z$ and equals
$\Pr(w)/n$ because $\Pr(w)=\sum_A\gamma_w(P_s(A))=n\sum_j\gamma_w(U_j)$; and
$\frac{n_z}{N}\Pr(w)=\frac{k}{kn}\Pr(w)$. The kernel statement is immediate. ∎
At generic slopes $r'$ the same graphs have $\ker\mathcal N_{r'}=0$ (checked), so
exact independence at one slope is a slope-specific incidence degeneracy.

## 4. Max-atom control is strictly stronger; the legal-loss identity

Let $J(\xi)=(\lfloor\log_2\deg_s(U_\xi)\rfloor,\lfloor\log_2\deg_v(V_\xi)\rfloor)$ and let
$L_J(o)$ be the set of walks at $o$ with label $J$ (round-06 stratification). Two walks
in the same $(o,J)$-stratum have masses within a factor $4$, so for $A\in L_J(o)$,
$\pi_o(A)\le 4/|L_J(o)|$ and $H(U\mid o,J)\in[\log|L_J(o)|-2,\ \log|L_J(o)|]$.

**Proposition 11 (hierarchy of sufficient weighted-incidence bounds).** For
$\epsilon\in(0,1]$ put $Q_\epsilon:=\sum_op_o\sum_{A\in L(o)}\pi_o(A)^{1+\epsilon}
=\mathbb E_\xi\big[\pi_{O_r(\xi)}(U_\xi)^{\epsilon}\big]$. Then:
(a) $H(U\mid O_r)\ge-\frac1\epsilon\log_2Q_\epsilon$ for every $\epsilon\in(0,1]$, and
the right side increases to $H(U\mid O_r)$ as $\epsilon\downarrow0$;
(b) $Q_1=\mathbb E\mathcal C_{O_r}$ (with $\mathcal C_o=\sum_U\pi_o(U)^2$) and
$T_r^{\,2}\le Q_1\le T_r$. (The collision does **not** dominate the maximum atom:
$\mathcal C_o\le\max\pi_o$ pointwise; the opposite inequality $T_r\le Q_1$ is false,
e.g. $T=23/28>17/21=Q_1$ on the round-07 control.)
(c) $Q_\epsilon\le4^{\epsilon}\,\mathbb E_\xi\big[|L_J(O_r(\xi))|^{-\epsilon}\big]$ for $\epsilon\in(0,1]$
and $Q_\epsilon\le Q_1^{\,\epsilon}$ (Jensen, $\pi^\epsilon$ concave).
(d) Stratified maximum atom. Let $\pi_{o,J}$ be the posterior restricted to the
stratum $(o,J)$ and $T_r^{(J)}:=\sum_{(o,J)}\Pr(O_r=o,J)\,\max_{\xi\in(o,J)}\pi_{o,J}(\xi)$. Then
$$T_r\ \le\ T_r^{(J)}\ \le\ 4\,\mathbb E_\xi\big[|L_J(O_r(\xi))|^{-1}\big].$$
Hence, for any $R$,
$$\mathbb E_\xi|L_J|^{-1}\le\tfrac14M^{-R+o(1)}\ \Rightarrow\ T_r^{(J)}\le M^{-R+o(1)}
\ \Rightarrow\ T_r\le M^{-R+o(1)}\ \text{ and }\ Q_\epsilon\le M^{-\epsilon R+o(1)}
\ \Rightarrow\ \mathbb E_\xi\log|L_J|\ge R\log M-o(\log M),$$
and the reverse implications fail on genuine chains.
*Proof.* (a) $H\ge H_{1+\epsilon}$, Jensen, and a Taylor expansion of
$\log(1+\epsilon\mathbb E\log\pi+O(\epsilon^2))$.
(b) With $w_\xi=\Pr(\xi)$, $M_o=\max_{\xi\ni o}w_\xi$, $\delta_o=\sum_{\xi\ni o}w_\xi^2$,
$p_o=\sum_{\xi\ni o}w_\xi$: $Q_1=\sum_o\delta_o/p_o$ and $\delta_o\le M_op_o$ gives $Q_1\le\sum_oM_o=T_r$;
$\delta_o\ge M_o^2$ and Cauchy-Schwarz give $T_r^2=(\sum_oM_o)^2\le(\sum_oM_o^2/p_o)(\sum_op_o)\le Q_1$.
(c) $\pi_o(\xi)\le 4/|L_J(o)|$ for $\xi\in L_J(o)$; Jensen.
(d) Let $\xi^*(o)$ attain the maximum at $o$ and $J^*=J(\xi^*(o))$. Since
$\Pr(o,J^*)=p_o\pi_o(J^*)$ and $\pi_{o,J^*}(\xi^*)=\pi_o(\xi^*)/\pi_o(J^*)$,
$T_r^{(J)}\ge\sum_o\Pr(o,J^*)\pi_{o,J^*}(\xi^*)=\sum_op_o\pi_o(\xi^*)=T_r$; within a stratum the
masses are within a factor $4$, so $\pi_{o,J}(\xi)\le 4/|L_J(o)|$ and
$\sum_{(o,J)}\Pr(o,J)/|L_J(o)|=\mathbb E_\xi|L_J(O_r(\xi))|^{-1}$. ∎

**Strict separation on genuine chains (checked).** Glue two genuine chains with disjoint
$P_s$-sets and disjoint $P_v$-sets; the chain law is the mixture with weights $N_j/N$.
Part 1: the Proposition-10 family with $v=r=1$, $u=3$, $c=-2$ (then $\lambda_1=1$ and every
direction is legal at every $s$-pencil; legal fibres $\{1,\dots,k\}$). Part 2: a
$9$-line pencil with singleton legal fibres and mass $\theta=N_2/N$. Then
$T_r\ge\theta$ for all $k$ while $H(U\mid O_r)\to\infty$ as $k\to\infty$
(`glued_mixture.out`: $T_r/2^{-H(U\mid O_r)}=1.39,1.69,1.97$ for $k=8,16,32$ with
$\theta=0.22,0.12,0.066$). Keeping $\theta$ fixed makes the ratio unbounded while the
reverse exponent stays bounded below. So the max-atom bound is a strictly stronger
claim than the target, and the entropy-weighted legal fibre is the correct object.

**Proposition 13 (full-$J$ legal-loss identity).** Let $J_1(\xi)=\lfloor\log_2\deg_s(U_\xi)\rfloor$,
$J_2(\xi)=\lfloor\log_2\deg_v(V_\xi)\rfloor$, $n_{z,j}:=\#\{A\in P_r^{-1}(z):\lfloor\log_2\deg_s(P_s(A))\rfloor=j\}$,
$y(z,w):=\alpha_rz+\beta_rw$, $D_0=(y-z)/c$, $\lambda=(u-r)/c$, $U_d=z+(s-r)d$, and let
$L_J(z,w)$ be the set of walks with $(Z_r,W_r)=(z,w)$ and label $J=(J_1,J_2)$. By Lemma 5
and Proposition 6,
$$L_J(z,w)\ \longleftrightarrow\ \big\{d\in\mathcal D_{z,J_1}:\ D_0-\lambda d\in\Lambda_{U_d},\ 
\lfloor\log_2\deg_v(V_{D_0-\lambda d})\rfloor=J_2\big\},$$
where $\mathcal D_{z,J_1}$ is the set of directions of lines through $z$ at $r$ whose
$s$-degree lies in bin $J_1$ ($|\mathcal D_{z,J_1}|=n_{z,J_1}$). Both degree conditions
are required: with only $J_1$ the denominator is the larger legal $J_1$-fibre and the
within-stratum divergence is unbounded ($\deg_v$ varies up to $N$), so no
$O(\log\log N)$ equivalence holds for that mismatched pair. Then, exactly,
$$\mathbb E_\xi\log\frac{n_{Z_r(\xi),J_1(\xi)}}{|L_J(Z_r(\xi),W_r(\xi))|}
=I(A;W_r,J_2\mid Z_r,J_1)-\mathbb E\,D_J,\qquad D_J:=D(\pi_{o,J}\|\mathrm{unif}_{L_J})\in[0,2],$$
and consequently
$$I(A;Y\mid Z_r)-\log(1+\log_2N)-2\ \le\ \mathbb E_\xi\log\frac{n_{Z_r,J_1}}{|L_J|}\ \le\ I(A;Y\mid Z_r)+2\log(1+\log_2N),$$
where $I(A;Y\mid Z_r)=H(A\mid Z_r)-H(U\mid O_r)$ (unnormalised); normalised under
$\mathrm{Sat}(h)$ this is $J_r\log M+o(\log M)$.
*Proof.* Given $(Z_r,J_1)$, $A$ is uniform on its $(z,J_1)$-fibre, so
$H(A\mid Z_r,J_1)=\mathbb E\log n_{Z_r,J_1}$. Given $(Z_r,W_r,J)$, $A$ is supported on
$L_J$ and $H(A\mid Z_r,W_r,J)=\mathbb E\log|L_J|-\mathbb ED_J$ with $D_J\in[0,2]$ because
$|L_J|\pi_{o,J}(\xi)\in[1/2,2]$. Subtract: the left side is $H(A\mid Z_r,J_1)-H(A\mid Z_r,W_r,J)
=I(A;W_r,J_2\mid Z_r,J_1)-\mathbb ED_J$. Upper bound:
$I(A;W_r,J_2\mid Z_r,J_1)=H(A\mid Z_r,J_1)-H(A\mid Z_r,W_r,J)\le H(A\mid Z_r)-H(A\mid Z_r,W_r)+H(J\mid Z_r,W_r)
\le I(A;Y\mid Z_r)+H(J)$, using $H(A\mid Z_r,W_r)\le H(A\mid Z_r,W_r,J)+H(J\mid Z_r,W_r)$ and
$H(J)\le2\log(1+\log_2N)$. Lower bound: $I(A;W_r,J_2\mid Z_r,J_1)\ge I(A;W_r\mid Z_r,J_1)
=H(A\mid Z_r,J_1)-H(A\mid Z_r,W_r,J_1)\ge H(A\mid Z_r)-H(J_1)-H(A\mid Z_r,W_r)$, and
$H(A\mid Z_r)-H(A\mid Z_r,W_r)=I(A;Y\mid Z_r)$ because $Y$ and $W_r$ determine each other
given $Z_r$. ∎

Since the four sets are nested,
$\mathcal D_{z,J_1}\supseteq L_{\rm dir}:=\{d\in\mathcal D_{z,J_1}:D_0-\lambda d\in d(G)\}
\supseteq L_{\rm leg}:=\{d\in\mathcal D_{z,J_1}:D_0-\lambda d\in\Lambda_{U_d}\}\supseteq L_J(z,w)$,
the loss splits into three nonnegative incidence losses,
$$\underbrace{\log\frac{|\mathcal D_{z,J_1}|}{|L_{\rm dir}|}}_{\text{direction membership}}\;+\;
\underbrace{\log\frac{|L_{\rm dir}|}{|L_{\rm leg}|}}_{\text{legal middle line }(U_d,V_{D_0-\lambda d})\in E}\;+\;
\underbrace{\log\frac{|L_{\rm leg}|}{|L_J|}}_{\text{middle-degree bin }J_2},$$
whose expectation equals $I(A;Y\mid Z_r)+O(\log\log N)$. The third term is a
degree-regularity loss; it is **not** separately $O(\log\log N)$ in general (a few heavy
middle lines can carry most of the posterior), so it must be carried inside the obligation.

## 5. The narrowed obligation (G1), and what is not proved

Under $\mathrm{Sat}(h)$, $x_r\le1$, $|G|=M^{h+o(1)}$, uniformly over every available $r$
of the moving roster:

> **Obligation G1 (incidence form of the target).** For every fixed $\epsilon>0$,
> eventually along the sequence, for every available $r$,
> $$\mathbb E_\xi\Big[\log\frac{n_{Z_r,J_1}}{|\{d\in\mathcal D_{Z_r,J_1}:\ D_0-\lambda d\in\Lambda_{U_d},\
> \lfloor\log_2\deg_v(V_{D_0-\lambda d})\rfloor=J_2\}|}\Big]\le\big(h-x_r-R(h)+\epsilon\big)\log M,$$
> where $D_0=(y-Z_r)/c$, $y=\alpha_rZ_r+\beta_rW_r$, $\lambda=(u-r)/c$, $U_d=Z_r+(s-r)d$, and
> $J=(J_1,J_2)$ is the walk's degree-bin pair. At $h=5/3$ and $x_r\le1$ the right side is
> $(2/15+\epsilon)\log M$.

By Proposition 13 and $w_r=h-x_r-J_r+o(1)$, Obligation G1 is equivalent to the target
$w_r\ge R(h)+o(1)$ (and hence to $H(Z_r,W_r)\le h+(2h-2)/h+o(1)$, since
$H(Z_r,W_r)=H(O_r)=3h-2-w_r+o(1)$). It is strictly narrower than the entropy-weighted
fibre statement of rounds 6–8 because it names the sets being counted on the direction
set, separates the loss mechanisms, and admits separate attacks:

* *Direction membership*: the element $D_0\in d(G)+\lambda\,d(G)$ must have, for the
  sampled pencil, at least $|\mathcal D_{z,J_1}|\,M^{-2/15-\epsilon}$ representations
  $D_0=D'+\lambda d$ with $d$ in the pencil slice. (Counting alone: the $|d(G)|\,|\mathcal D_{z,J_1}|\le M^{7/3+o(1)}$ pairs
  with $d\in\mathcal D_{z,J_1}$ give at most that many sums, so an adversary needs
  $|d(G)+\lambda\mathcal D_{z,J_1}|\le M^{7/3-8/15+\epsilon}=M^{9/5+\epsilon}$ for the sampled
  pencils, at every available $\lambda=(u-r)/c$; for a generic direction set the slice
  sumset has no such popular element and the legal fibre is $M^{o(1)}$, i.e. $w_r\approx0$.)
* *Legal middle line*: among those, the fraction whose completed middle line
  $B(U_d,V_{D_0-\lambda d})$ lies in $G$ must be $\ge M^{-\eta}$.
* *Middle-degree bin*: the fraction of those whose middle $v$-degree lies in the walk's
  bin $J_2$ must be $\ge M^{-\eta'}$, with the three exponents summing to $\le2/15+\epsilon$.
* Alternatively via Theorem 8: the rigid profile ($J_r\to1/6$, $K_r\to0$) forces, at
  every available $r$, approximately pencil-balanced deviations $\gamma_w-\Pr(w)\mathbf 1/N$
  of amplitude $\approx M^{1/6}$; a quantitative stability theorem for Theorem 8 is
  the open step that would convert this into slack through $K_r$.

**Checks (exact).** `run_all.py` verifies, with rational arithmetic, on six genuine chains
(round-9 216-line graph; a varying-degree rational graph; a single pencil; the round-10
m2 nonlinear family at $p=3$ as a finite-field control; the Proposition-10 family at
$k=6,16$): walk mass and marginals; the independent fibre formula (Lemma 2) against the
enumerated walks on every output; the $T_r$ formula (Lemma 4) exactly; the
balance-iff-independence equivalence (Theorem 8) exactly, with the worst imbalance
reported; the pencil-matrix nullity; $T_r\le T_r^{(J)}\le4\mathbb E[1/|L_J|]$ and
$T_r^2\le Q_1\le T_r$ exactly; that $T_r=2^{-H(U\mid O_r)}$ fails on the round-9 and
matched graphs although every posterior there is uniform ($H_o$ varies); the full-$J$
loss identity of Proposition 13 (loss equals $I(A;Y\mid Z_r)$ to floating error on every
graph, inside the stated window); the round-06 sandwich;
and, as floating diagnostics, the identities of Proposition 7 (including
$I(Z;U\mid W)=x_r+x_s-h-K_r$, which is $x_r+1-h-K_r$ under $x_s=1$). The brief's false
form $I(Z;U\mid W)=H(Z,W)-h$ is computed and shown to differ (e.g. $1.358$ on the
first graph). Observed: $Z_r\perp W_r$ holds exactly on all matched-pencil graphs
(in $875/875$ searched parameter choices), fails on the varying-degree graph ($\ker=0$,
$K_r>0$), and in the m2 family $I(U;W_r)=0$ exactly, so its whole reverse deficit
$w_r=1/3$ is the outer-cap deficit $x_2=4/3$ (its legal fibre equals the outer fibre).

**Not done / not claimed.** No uniform cap, no full-premise adverse sequence, no
asymptotic (moving-height, global $q$) statement; the quantitative stability form of
Theorem 8; no Lean formalisation (deferred until a lemma is selected); the graphs used
are finite controls and none satisfies $\mathrm{Sat}(h)$.

## 6. Reconciliation with other members (board, read at submission time)

Member m9 (d14, sergeant A) independently posted the same genuine-sampler formula
$p(a,d)=[B(u,v)\in G]/(|G|\,n_s(u)\,n_v(v))$ and posterior $q_o$, and the identity
$J+K=H(W)-H(D\mid U)$ (= Proposition 7(vi) here), and the fact that a dyadic stratum
is only bounded within a factor 4 (consistent with the caveat in Proposition 13).
Theorem 8, Corollary 9, Propositions 10–13 and Obligation G1 are this member's own
additions; nothing above is built on an unverified board assertion.
