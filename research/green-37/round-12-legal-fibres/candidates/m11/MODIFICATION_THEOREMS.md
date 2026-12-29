# Legal extremal modification and second-cut transfer — Round 12, member m11 (direction d15)

Swarm `smy8hzmhr`, attempt `um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde`.
Frozen sources read in full: Round-12 `brief.md`; Round-11 `README.md`, `FRONTIER.md`,
`THEOREMS.md`, `NEXT_ROUND.md`, `issues/01-lead-review-corrections/README.md`; Davis
`strict.md` (Round-02 copy, sections 1–2). Source hashes: `out/source_hashes.txt`.

## Outcome

**Green 37 stays open; the Round-12 local cap is not proved and no full-premise adverse
sequence is constructed.** This report is bankable category 5 (sharp reconstruction with a
new, nonredundant obligation), with exact finite theorems, each checked exactly on genuine
direction-unique chains:

1. **Pencil-intersection form of the legal fibre** (Theorem 1). The legal fibre at an
   output is exactly an intersection of two subsets of $P_s(G)$, and the reverse entropy
   $H(U\mid O_r)$ is the output-weighted entropy of a posterior on that intersection.
2. **Invisible modifications** (Theorem 2). Deleting or adding $k$ lines changes the walk
   law by exactly $q$ or $q_{\rm add}$ in total variation, both at most $3k/N_{\min}$; every
   normalized chain entropy moves by $o(1)$ whenever $k=o(N)$. Single-line, or any
   $o(N)$-sized, "legal extremal modifications" cannot move any exponent.
3. **Sat-stability under restriction** (Theorem 3). For a constant-fraction restriction
   $G'\subset G$ whose walk law is close (total variation $o(1)$) to the old walk law
   conditioned on survival, the $G'$-chain satisfies $x_t\to1$ for every capped $t$ and
   $Q(s;u,v)\to2$ **automatically**; only $y\to h$ can fail, and it fails exactly through
   the $Y$-entropy of the deleted walks. So the Sat(h) class is closed under all regular
   restrictions that delete only $Y$-typical walks.
4. **How deletion acts on legal fibres** (Theorem 5) and the resulting variational
   picture: a visible descent of $w_r$ must shrink intersections on a set of outputs of
   constant probability, which forces deleting $\Theta(N)$ of the lines legal there.
5. **A corrected identity** (Proposition 6): $I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U)$
   exactly; the tempting form $H(Z_r)-H(V)$ is false (counterexample chain `varying`).

The new obligation (Section 7) is variational: a violating sequence either contains a
strictly worse Sat(h) subgraph (descent), or is restriction-minimal with a pinned support
structure that must be shown impossible. Finite diagnostics (not certificates) show
per-line deletion effects that are one-signed and additive on the test graph.

Nothing here proves the uniform inequality $H(Z_r,W_r)/\log M\le h+(2h-2)/h+o(1)$.

---

## 0. Source population and notation (exact)

$G$ is a finite set of lines $g=(a,d)$, $a,d$ in a rational vector space, with pairwise
distinct directions $d$; $P_t(g)=a+td$. Parameters $s\ne v$, $u\ne s$, $r\notin\{s,u\}$,
$c\ne0$. $N=|G|$, $d(G)$ the direction set, $C_D$ the unique line of direction $D$ and
$V_D=P_v(C_D)$. $\deg_s(U)=\#\{g:P_s(g)=U\}$, $\deg_v(V)=\#\{g:P_v(g)=V\}$,
$E=\{(P_s(g),P_v(g)):g\in G\}$, $\Lambda_U=\{D\in d(G):(U,V_D)\in E\}$.
$B(U,W)$ denotes the unique line through $U$ at $s$ and $W$ at $v$; $(U,W)\in E$ iff
$B(U,W)\in G$.

**Genuine chain (Davis strict.md §2).** $B$ uniform on $G$; given $B$, $A$ uniform among
lines through $P_s(B)$ at $s$ and, independently, $C$ uniform among lines through $P_v(B)$
at $v$. $U=P_s(A)=P_s(B)$, $V=P_v(B)=P_v(C)$, $D=d(C)$, $X=P_u(A)$, $Y=X+cD$,
$Z_r=P_r(A)$, $W_r=U+\lambda_rD$, $\lambda_r=c(r-s)/(r-u)$, $O_r=(Z_r,Y)$. Walk mass
$1/(N\deg_s(U)\deg_s(V))$ (Round-11 m11 Lemma 1). Entropies in bits. For a function $f$
of the walk, $H_G(f)$ is its entropy under the $G$-chain.

**Extremal sequence (Davis (3)).** $|G_n|=M_n^{h+o(1)}$ and
$|P_t(G_n)|\le M_n^{1+o(1)}$ for all $t\notin F_n$ with $\mathrm{ht}(t)\le T_n$, $|F_n|$
bounded, $T_n\to\infty$, errors uniform. **Sat(h)** at a maximizing available triple
$(s,u,v)$: $Q(s;u,v)=H(P_u(A),P_v(B))\to2$, $y=H(Y)/\log M\to h$ for every small $c\ne0$,
and $x_s=x_u=x_v\to1$ (all normalized by $\log M$).

## 1. Theorem 1 — pencil-intersection form of the legal fibre

For an output $o=(z,y)$ with positive probability put
$$w=w(o):=\frac{y-\alpha_r z}{\beta_r},\qquad \alpha_r=\frac{u-s}{r-s},\quad\beta_r=\frac{r-u}{r-s},$$
so that $W_r=w$ on every walk with $O_r=o$ (since $Y=\alpha_rZ_r+\beta_rW_r$). Define
$$\mathcal U(z)=P_s(P_r^{-1}(z))=\{P_s(A):A\in G,\ P_r(A)=z\},\qquad
\mathcal U_w=\{U\in P_s(G):(w-U)/\lambda_r\in\Lambda_U\}.$$

**Theorem 1.** For every genuine graph and every output $o=(z,y)$ with $p_o>0$:
(a) the walks with $O_r=o$ are indexed by $U\in\mathcal U(z)\cap\mathcal U_w$ through
$U\mapsto(A_U,B_U,C_U)$ with $A_U$ the line through $U$ at $s$ and $z$ at $r$,
$D_w(U)=(w-U)/\lambda_r$, $C_U=C_{D_w(U)}$, $B_U=B(U,V_{D_w(U)})$. In particular
$|L(o)|=|\mathcal U(z)\cap\mathcal U_w|$.
(b) the walk indexed by $U$ has mass
$\gamma_w(U)=\dfrac{[(w-U)/\lambda_r\in\Lambda_U]}{N\,\deg_s(U)\,\deg_v(V_{(w-U)/\lambda_r})}$;
$p_o=\sum_{U\in\mathcal U(z)\cap\mathcal U_w}\gamma_w(U)$ and $\pi_o(U)=\gamma_w(U)/p_o$.
(c) $S_w:=\{B(U,V_{(w-U)/\lambda_r}):U\in\mathcal U_w\}$ has exactly one line per
$U\in\mathcal U_w$, and $H(B\mid W_r=w)=H(U\mid W_r=w)$ for every $w$; consequently
$H(U\mid O_r)=\mathbb E_{(Z_r,W_r)}\big[H(\pi_{Z_r,W_r})\big]$, the entropy of the posterior
on an intersection of two subsets of $P_s(G)$, of sizes $n_z=|\mathcal U(z)|$ and $|\mathcal U_w|$.

*Proof.* Given $O_r=o$ we have $P_r(A)=z$ and $W_r=w$. For a walk with $U=P_s(A)$,
$W_r=U+\lambda_rD$ gives $D=(w-U)/\lambda_r$, so $C=C_{D}$ and $V=V_D$; then
$B=B(U,V_D)$, which lies in $G$ iff $(U,V_D)\in E$, i.e. $D\in\Lambda_U$. Conversely any
$U\in\mathcal U(z)$ (so $A=A_U\in G$) with $(w-U)/\lambda_r\in\Lambda_U$ gives one walk
$(A_U,B(U,V_D),C_D)$; its mass is $1/(N\deg_s(U)\deg_v(V_D))$, which equals $\Pr(A_U,W_r=w)$
(Round-11 m11 Lemma 8a: $\Pr(A,W_r=w)=\frac1N\Pr(D=(w-U)/\lambda_r\mid A)$ and
$\Pr(D\mid A)=\Pr(D\mid U)=\frac{[D\in\Lambda_U]}{\deg_s(U)\deg_v(V_D)}$ depends on $A$ only
through $U$). Distinct $U$ give distinct walks because $U$ and $z$ determine $A$.
This proves (a),(b). For (c): $U\in\mathcal U_w$ determines $B(U,V_{D_w(U)})\in G$, and two
different $U\in\mathcal U_w$ give different $s$-values of their lines, hence different
lines; given $W_r=w$, $U$ determines $B$ and $B$ determines $U$, so the two conditional
entropies agree. The last statement is $H(U\mid O_r)=H(U\mid Z_r,W_r)$, $O_r\leftrightarrow(Z_r,W_r)$. ∎

**Checks.** `src/pencil_modification.py` (P1) verifies (a),(b),(c) exactly (rational
arithmetic) on every output of: the round-9 graph (216 lines, 46656 walks, 33696 outputs),
the matched-pencil family ($k=5$), a varying-degree rational graph, a single pencil, and
the Round-10 m2 nonlinear family at $p=3$ (243 lines, 19683 walks, finite-field control).
Output: `out/run_all_quick.json` (`bad_sets`, `bad_mass`, `bad_posterior`, `bad_Sw` all 0;
`H_B_given_W_eq_H_U_given_W` true).

**Relation to Round-11.** Round-11 m11 Lemma 5 / Proposition 6 wrote the fibre on the
direction set ($d\in\mathcal D_z$ with $D_0-\lambda d\in\Lambda_{U_d}$). Theorem 1 is the
same set pulled back to $P_s(G)$; it makes the two "pencils" $\mathcal U(z)$ and
$\mathcal U_w$ the objects of study and is what makes the modification calculus below exact.

## 2. Theorem 2 — modifications below constant fraction are invisible

Let $G'$ be obtained from $G$ by deleting a set $S$ of $k$ lines (then $N'=N-k$) or by
adding $k$ lines with fresh directions (then $N'=N+k$). Let $\pi,\pi'$ be the walk laws.

**Theorem 2.** (a) Deletion: for every surviving walk the new mass is at least the old one
($w'_\xi/w_\xi=N\deg_s(U)\deg_v(V)/(N'\deg'_s(U)\deg'_v(V))\ge1$), and
$$\mathrm{TV}(\pi',\pi)=\frac12\sum_\xi|\pi'(\xi)-\pi(\xi)|=q,\qquad
q:=\Pr\nolimits_\pi(\text{walk uses a line of }S)\in[k/N,\,3k/N].$$
(b) Addition: $\mathrm{TV}(\pi',\pi)=q_{\rm add}:=\Pr_{\pi'}(\text{walk uses an added line})\le3k/N'$.
(c) Entropy continuity: for any function $f$ of the walk with $|\mathrm{supp}\,f|\le D$,
$$|H_{G'}(f)-H_G(f)|\le h_2(\delta)+\delta\log(D-1),\qquad \delta:=\mathrm{TV}(\pi',\pi),$$
and for conditional entropies, $|H_{G'}(f\mid g)-H_G(f\mid g)|\le 2\big[h_2(\delta)+\delta\log|\mathrm{supp}(f,g)|\big]$.
(d) Consequently, if $k\log N=o(N)$ (in particular if $k\le N^{1-\varepsilon}$ for a fixed
$\varepsilon>0$) then every normalized chain entropy of a walk-function with support at most
$N^{O(1)}$ changes by $o(1)$.

*Proof.* (a) Surviving walks keep or increase mass because degrees only decrease and
$N'\le N$; dead walks had total old mass $q$. Hence $\sum_{\rm surv}(\pi'-\pi)=1-(1-q)=q$,
$\sum_{\rm dead}\pi=q$, $\sum_{\rm dead}\pi'=0$, so $\mathrm{TV}=q$. Each of $A,B,C$ is
uniform on $G$, so $q\le\Pr(A\in S)+\Pr(B\in S)+\Pr(C\in S)=3k/N$, and $q\ge\Pr(B\in S)=k/N$.
(b) Old walks keep or lose mass; the new-mass total of new walks is $q_{\rm add}$, and the
symmetric computation gives $\mathrm{TV}=q_{\rm add}\le3k/N'$. (c) is the
Audenaert–Fannes continuity bound with the sum-convention for total variation. (d): with
$\delta\le3k/N_{\min}$, $h_2(\delta)\le\delta\log(e/\delta)$ and $D\le N^{O(1)}$, the
change is $O((k/N)\log N)$, which is $o(\log N)$ and a fortiori $o(\log M)$ since
$N=M^{h+o(1)}$; here $k\log N=o(N)$ makes $\delta\log D=o(\log N)$. For the conditional form,
$H(f\mid g)=H(f,g)-H(g)$ and each term moves by at most the displayed bound. ∎

**Checks.** P3 in `src/pencil_modification.py`: exact $\mathrm{TV}$ equals $q$ (deletion) and
$q_{\rm add}$ (addition) on every tested modification; the bounds $q\le3k/N$, $q_{\rm add}\le3k/N'$,
and the entropy-change bound hold for $H(U|O),x_s,x_v,x_u,x_r,Q,y,z_r,K,I(U;W)$ on all
chains (`out/run_all_quick.json`, keys `tv_eq_q_add`, `total_ok`, `entropy_change_ok`).

**Corollary (scope of "legal extremal modification").** A modification of the graph can
change an exponent only by changing a constant fraction of the lines (a macroscopic
restriction, a macroscopic addition, or a rewiring of $\Theta(N)$ lines). In particular
"moving one support point" or "one height" of a single line is invisible; the variational
analysis of the Sat(h) class must be done with macroscopic restrictions, which is the
subject of Theorems 3 and 5.

## 3. Theorem 3 — Sat-stability under constant-fraction restriction

Let $(G_n)$ be a Sat(h) extremal sequence at a triple $(s,u,v)$, and for each $n$ let
$G'_n=G_n\setminus S_n$ with $\eta N_n\le|G'_n|\le(1-\eta)N_n$, $0<\eta<1/2$ fixed (a
**constant-fraction restriction**). Let $E_n$ be the event that a $G_n$-walk has all three lines in $G'_n$,
$\theta_n:=\Pr(E_n)$, and let $\tilde\pi_n$ be the old walk law conditioned on $E_n$. We
assume $\theta_n\ge\eta_0$ for a fixed $\eta_0>0$; this is not implied by $|G'_n|\ge\eta N_n$
(a restriction may keep whole pencils while deleting almost every $v$-fibre they meet).

**Regularity hypothesis (R).** $\mathrm{TV}(\pi'_n,\tilde\pi_n)\to0$, where $\pi'_n$ is the
$G'_n$-chain walk law. (The density of $\pi'_n$ with respect to $\tilde\pi_n$ is
$\rho_n=\frac{N}{N'}\Pr(E_n)\frac{\deg_s(U)}{\deg'_s(U)}\frac{\deg_v(V)}{\deg'_v(V)}$ on
the walk with middle line $(U,V)$; (R) holds in particular when every pencil and every
$v$-fibre retains, up to $1+o(1)$, a common fraction of its lines.)

*Remark (checkable sufficient condition for (R)).* Suppose for every pencil
$f_s(U):=\deg'_s(U)/\deg_s(U)\in[\eta_s(1-\epsilon_n),\eta_s(1+\epsilon_n)]$ and for every
$v$-fibre $f_v(V):=\deg'_v(V)/\deg_v(V)\in[\eta_v(1-\epsilon_n),\eta_v(1+\epsilon_n)]$ with fixed
$\eta_s,\eta_v\in(0,1]$ and $\epsilon_n\to0$ (pencils or fibres emptied by the restriction are
simply absent from $G'$). Then $\rho=\frac{N}{N'}\Pr(E_n)\frac{1}{f_s(U)f_v(V)}$ and
$\Pr(E_n)=\frac1N\sum_{B\in G'}f_s(U_B)f_v(V_B)\in\frac{N'}{N}\eta_s\eta_v[1+o(1)]$, so
$\rho\in[1-o(1),1+o(1)]$ on the support of $\tilde\pi_n$, whence $\mathrm{TV}(\pi'_n,\tilde\pi_n)=\tfrac12\mathbb E_{\tilde\pi_n}|\rho-1|\le\tfrac12\sup|\rho-1|\to0$. Independent random deletion with retention $1-\theta$ of
every line satisfies this in expectation; concentration requires a lower bound on the
degrees, which is not assumed here and is not claimed.

**Lemma 3a (conditioning bound).** For any $f$ and any event $E$ with $\Pr(E)=\theta$:
$$H(f\mid E)\ \ge\ \frac{H(f)-(1-\theta)\log|\mathrm{supp}f|}{\theta}.$$
*Proof.* $H(f\mid E)=\frac{H(f,E)-\theta' H(f\mid E^c)}{\theta}$ with $\theta'=1-\theta$,
$H(f,E)\ge H(f)$, $H(f\mid E^c)\le\log|\mathrm{supp}f|$. ∎ (Checked exactly: P4.)

**Theorem 3.** Under (R):
(i) for every $n$-dependent $t$ with $x_t(G_n):=H_G(P_t(B))/\log M_n\to1$ (in particular
$t\in\{s,u,v\}$ by Sat, and any $r$ for which the violation profile forces $x_r\to1$) one has
$x_t(G'_n)\to1$. For a capped $t$ with $x_t(G_n)<1$ the bound only gives
$x_t(G')\ge\frac{x_t-(1-\theta)(1+o(1))}{\theta}$, which is not a Sat statement.
(ii) $Q_{G'}(s;u,v):=H_{G'}(P_u(A),P_v(B))/\log M_n\to2$.
(iii) $y_{G'}(c):=H_{G'}(Y)/\log M_n\to h$ for a given small $c\ne0$ if and only if
$H_{G}(Y\mid E_n^c)= h\log M_n+o(\log M_n)$ (the deleted walks are $Y$-typical for that $c$;
$\theta_n$ is bounded away from $0$ and $1$).
Hence $(G'_n)$ is again a Sat(h) extremal sequence at the same triple whenever the deleted
walks are $Y$-typical.

*Proof.* $(G'_n)$ is extremal at the same $h$, $M_n$, $F_n$, $T_n$ because
$|G'_n|=\Theta(M_n^h)$ and projections of subsets are subsets. By Theorem 2(c) and (R),
$H_{G'}(f)=H_G(f\mid E_n)+o(\log M_n)$ for every walk-function with support $M_n^{O(1)}$.
For $f=P_t(B)$: $H(f)=\log M_n+o(\log M_n)$ by the hypothesis of (i), and
$|\mathrm{supp}f|=|P_t(G_n)|\le M_n^{1+o(1)}$ by the cap, so Lemma 3a gives
$H(f\mid E_n)\ge\frac{(1-(1-\theta_n)+o(1))}{\theta_n}\log M_n=(1+o(1))\log M_n$;
the upper bound $H_{G'}(f)\le\log|P_t(G'_n)|\le(1+o(1))\log M_n$ proves (i).
For (ii), $f=(P_u(A),P_v(B))$ depends only on $(A,B)$; the $G'$-chain $(A,B)$-law is the
marginal of $\pi'_n$, so it is at total variation at most $\mathrm{TV}(\pi'_n,\tilde\pi_n)$ from
the old $(A,B)$-law conditioned on $E_n^{(2)}=\{A,B\in G'_n\}$ (marginalization decreases
total variation), and $\Pr(E_n^{(2)})=\frac1N\sum_U\deg'^2_s(U)/\deg_s(U)\ge N'^2/N^2\ge\eta^2$
by Cauchy–Schwarz. With $H(f)=2\log M_n+o(\log M_n)$ and $|\mathrm{supp}f|\le M_n^{2+o(1)}$,
Lemma 3a gives $H(f\mid E^{(2)})\ge 2\log M_n-o(\log M_n)$; the upper bound
$H_{G'}(f)\le\log(|P_u(G')||P_v(G')|)\le(2+o(1))\log M_n$ proves (ii). For (iii):
$H_{G'}(Y)=H_G(Y\mid E_n)+o(\log M_n)$ and, exactly,
$$H(Y\mid E)=\frac{H(Y)+H(E\mid Y)-h_2(\theta)-(1-\theta)\,H(Y\mid E^c)}{\theta},\qquad 0\le H(E\mid Y)\le h_2(\theta).$$
Since $H(Y)=h\log M_n+o(\log M_n)$ and $\theta$ is bounded away from $0$ and $1$, this is
$h\log M_n+o(\log M_n)$ iff $H(Y\mid E^c)=h\log M_n+o(\log M_n)$. ∎

**Checks.** P4 verifies Lemma 3a exactly on a random half-deletion on every chain; the
reweighting density formula for $\rho$ is the one used in `tv_after_deletion`
(`tv_cond_exact` vs `tv_cond_bound`).

**Interpretation (what binds).** Among the Sat(h) premises, the scalar constraints
$x_s=x_u=x_v=1$ and the global $q=2$ at the triple impose **no** restriction on constant-
fraction restrictions: they survive every regular restriction. The only premise that a
restriction can destroy is $y=h$, and it does so exactly by deleting walks whose $Y$-values
are atypical. Therefore any variational (descent) argument in the Sat(h) class is free to
use regular restrictions and must only keep the deleted walks $Y$-typical; and a violating
sequence that is minimal for such restrictions has all its "descent-capable" lines
$Y$-atypical or sitting in irregularly cut pencils (Section 7).

## 4. Theorem 5 — how a restriction acts on the legal fibres

**Theorem 5.** Let $G'\subseteq G$ and let $L_{G'}(o)$ be the legal fibre of the $G'$-chain at
an output $o=(z,y)$ that still occurs. With $w=w(o)$ and the notation of Theorem 1,
$$L_{G'}(o)=\{U\in\mathcal U(z)\cap\mathcal U_w: A_U\in G',\ B_U\in G',\ C_U\in G'\}.$$
In particular $L_{G'}(o)\subseteq L_G(o)$: deletion only removes elements from the
intersections, never adds; and additions only add ($L_{G^+}(o)\supseteq L_G(o)$, with
$\mathcal U(z),\mathcal U_w$ computed in $G^+$). The posterior on $L_{G'}(o)$ is
$\gamma'_w(U)/p'_o$ with $\gamma'_w(U)=\frac{[\ldots]}{N'\deg'_s(U)\deg'_v(V_{D_w(U)})}$.

*Proof.* A walk of the $G'$-chain with output $o$ is a $G$-walk with all three lines in $G'$
and conversely; apply Theorem 1(a). Legality $(w-U)/\lambda_r\in\Lambda'_U$ in $G'$ implies
legality in $G$ because $\Lambda'_U\subseteq\Lambda_U$. ∎ (Checked exactly in P3/E2: the
fibre of every surviving output equals the restricted intersection on all tested deletions.)

**Corollary (what a visible descent requires).** $w_r\log M=\sum_{(z,w)}p_{z,w}H(\pi_{z,w})$
with $p_{z,w}=\sum_{U\in\mathcal U(z)\cap\mathcal U_w}\gamma_w(U)$. Removing one walk from a
fibre of size $L$ with near-uniform posterior changes the fibre entropy by
$\log\frac{L}{L-1}\approx1/L$ bits. Hence a change of $w_r$ by $\Theta(\log M)$ requires
shrinking fibres by a constant factor (or more) on a set of outputs carrying constant
probability, unless the targeted outputs are atypical (very few legal walks per unit of
probability). Since each line is legal at $u_A(g)=|\Lambda_{U_g}|$, $u_B(g)=\deg_s(U_g)\deg_v(V_g)$
and $u_C(g)=\sum_{U\in N_E(V_g)}\deg_s(U)$ outputs (one walk per output), and at the rigid
old-cap profile each line accounts for $u_A+u_B+u_C=\Theta(M^{4/3})$ of the $\Theta(M^3)$
(output, walk) incidences, shrinking fibres by a constant factor on typical outputs of
constant probability requires deleting $\Theta(N)$ lines.

The closed forms for $u_A,u_B,u_C$ are exact identities, checked in `usage_counts` (all chains).

## 5. Proposition 6 — a corrected conditional-independence identity

**Proposition 6.** For every genuine graph and $r\notin\{s,u\}$, exactly,
$$I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U),\qquad H(D\mid Z_r)=H(D)+H(Z_r\mid V)-H(Z_r),$$
so $I(X;D\mid Z_r)=H(D)+H(Z_r\mid V)-H(Z_r)-H(D\mid U)\ge0$. Here $(X,Z_r)=(P_u(A),P_r(A))$
determines $A$, $D\perp A\mid U$, $V=V_D$, and $Z_r\perp D\mid V$.

*Proof.* $H(D\mid X,Z_r)=H(D\mid A)=H(D\mid U)$, so $I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U)$.
$H(D,Z_r)=H(D)+H(Z_r\mid D)$ and $H(Z_r\mid D)=H(Z_r\mid V)$ because $V$ is a function of $D$
and, given $V$, $B$ is uniform on the $v$-fibre and $C$ is an independent uniform draw on
the same fibre, so $Z_r=P_r(A)$ (a function of $B$ through $A$) is independent of $D$. ∎

**Warning.** The step $H(Z_r\mid V)=H(Z_r\mid B)$, which would give $I(X;D\mid Z_r)=H(Z_r)-H(V)$,
is false in general: the mixture over the pencils of a $v$-fibre is not entropy-additive.
Counterexample: the varying-degree chain has $H(Z_r\mid V)=2.9663$, $H(Z_r\mid B)=1.9199$
bits. The false form is recorded as a hostile control in the checks.

Checks: P2 in `src/pencil_modification.py`; the identity holds to $10^{-45}$ on all five
chains (nontrivially, $r\ne v$, on three of them). Also recorded: the elementary exact
identity $w_r\log M=H(A\mid Y)-H(P_r(A)\mid Y)$, i.e. the target $w_r\ge R(h)$ is the
statement $H(P_r(A)\mid Y)\le a/h$ with $a=2h-2$, $R(h)=a-a/h$.

## 6. Finite diagnostics (not certificates)

`src/per_line_effect.py` (round-9 graph, 216 lines): deleting any single line lowers
$H(U|O_r)$ (216/216 negative effects, between $-0.01055$ and $-0.00295$ bits); effects are
nearly additive (top-43 set: actual $-0.424$ vs summed $-0.454$; random 43: $-0.2918$ vs
$-0.2914$). The ratio $\Delta w_r/\Delta y$ per line ranges from $0.26$ to $8.3$ on that
graph and is $31$ on the m2 family (all lines symmetric), so the lines whose deletion helps
the adversary most are not universally the ones that cost most in $y$. `E2` diagnostics
(`out/run_all.json`): usage-targeted deletions lower $w_r$ more than random ones of the
same size on the round-9 graph. These are finite trends on non-Sat graphs and prove nothing
about any asymptotic regime.

**Exact control (E1, matched-pencil family, $K_r=0$ exact).** Deleting the same line-type
from every pencil preserves exact independence $Z_r\perp W_r$; deleting it from only two of
six pencils destroys it; deleting a whole pencil preserves it. This is the finite form of
the Round-11 pencil-balance theorem and shows that a descent that must keep $K_r=0$ is
confined to balanced deletions.

## 7. The narrowed obligation (variational form)

Define $\mathcal R(G)$ as the set of regular constant-fraction restrictions $G'\subset G$
whose deleted walks are $Y$-typical for all small $c$ in the moving range. By Theorem 3,
every member of $\mathcal R(G_n)$ of a Sat(h) sequence is again Sat(h) at the same triple.

> **Obligation V (pinned-support classification).** Let $h\in(1,\alpha)$ and let $(G_n)$ be
> a Sat(h) extremal sequence with an available moving $r_n$ and small $c_n$ with
> $\liminf w_{r_n}<R(h)$. Prove that one of the following holds:
> (V1) **descent**: there is a sequence $G'_n\in\mathcal R(G_n)$ with
> $w_{r_n}(G'_n)\le w_{r_n}(G_n)-\delta$ for some fixed $\delta>0$, along a subsequence; or
> (V2) **pinning**: for every sequence in $\mathcal R(G_n)$ and every constant-probability
> set of outputs, the lines legal there either form an irregular ($\rho$-reweighting
> $\mathrm{TV}=\Omega(1)$) part of the graph, or their walks are $Y$-atypical, or deleting
> them does not lower $w_{r_n}$ by more than $o(1)$.
> Then show that (V1) iterated contradicts the first cut
> $w_r\ge R_{\rm old}(h)=h-1-\big(\frac1{h-1}-2(h-1)\big)$ (at $h=5/3$: $1/2$), and that
> (V2) is impossible for a genuine direction-unique graph with all outer caps, or exhibit
> one such graph — that would be the exact full-premise adverse construction.

*Why (V1) would prove the target.* Each step keeps Sat(h) (Theorem 3) and lowers $w_r$ by
$\delta$; after $k>(R(h)-R_{\rm old}(h))/\delta$ steps the sequence would have
$w_r<R_{\rm old}(h)$, contradicting the first cut, which is a theorem under Sat(h) (Davis
(4) with $q=2,x_v=1$ and $x_r\to1$). At $h=5/3$ the gap to bridge is $1/30$.

*Why this is not redundant.* Round-11 obligations G1/G2/G3 count legal completions or
exploit projection rigidity on the fixed graph. Obligation V is a statement about the
*lattice of subgraphs* of a violating graph: it says a violator either contains a strictly
worse Sat(h) subgraph (so the infimum of $w_r$ is approached by restriction-minimal
graphs) or is pinned by (V2). Theorem 3 is what makes this well-posed: it shows that
every regular $Y$-typical restriction is admissible, so the restriction-minimal graphs are
a genuine subclass of the Sat(h) class, and it identifies $y=h$ as the single premise a
descent must protect. Theorem 1 identifies the exact local object a descent must shrink
($\mathcal U(z)\cap\mathcal U_w$ on constant-probability outputs), and Theorem 5 plus the
Corollary show the descent must delete $\Theta(N)$ lines.

*What is not proved.* (V1) and (V2) are both open. The first cut shows (V1) must fail once
$w_r$ is within $\delta$ of $R_{\rm old}(h)$, so any proof of (V1) must have $\delta$ decay
near the old cap; the finite diagnostics suggest the descent direction in $w_r$ is not
aligned with the $y$-cost direction on symmetric graphs, but say nothing asymptotically.

## 7b. Reconciliation with board findings (unverified by me, no dependency)

Board findings d14 (m10: witness-slope pinning under Sat(h); at a required slope $t_0$ the
adversary pointwise conditions are forced up to $o(1)$ and the target is tight) and d16
(m9: exact slope partition $\sum_r(L_r(\xi)-1)=n_y-1$ of the legal $Y$-fibre) concern the
fixed graph. Nothing in this report uses them. They are compatible with Obligation V: m10's
pinning says a near-extremal profile occurs at some slope of every Sat(h) sequence, while
Obligation V asks what the *subgraphs* of a violating sequence must contain.

## 8. Hostile controls and polarity checks

- Wrong-sign control: the false identity $I(X;D\mid Z_r)=H(Z_r)-H(V)$ is refuted on the
  `varying` chain (P2 reports the true identity only; the derivation error is documented in
  Section 5).
- Invisible-modification polarity: TV equals $q$ (deletion) and $q_{\rm add}$ (addition),
  not the reverse direction; both are at most $3k/N_{\min}$, checked exactly.
- Sat-stability polarity: the bound of Lemma 3a is a lower bound for the conditioned
  entropy; it is never used in the reverse direction. The $y$-premise is the only one that
  can fail, and the condition for it is stated as an equivalence in Theorem 3(iii).
- Genuine-walk mass control: all masses are $1/(N\deg_s(U)\deg_s(V))$ with a common
  denominator; `walk_mass` asserts in `chain_core.py`; normalized versus unnormalized
  entropies are separated (`normalized()` divides by $\log N'$ only for diagnostics).
- Both middle-degree bins and $T_r^2\le\mathbb E\mathcal C\le T_r$ are untouched; nothing in
  this report reverses or uses them.

## 9. Files and replay

- `src/chain_core.py` — verbatim copy (truncated before `__main__`) of Round-11 m11's
  `g1_exact.py` (`Rat`, `Modp`, `proj`, `Chain`, graph constructors); source SHA-256
  `42a3600eb2e55c9246272bc19a8e2b2e5c0c2fdcb0ceb8ae99583a319be1a6cb` in
  `out/source_hashes.txt`. Not new in Round 12.
- `src/pencil_modification.py` — P1–P4, E1, E2 (new). Run `python3 src/pencil_modification.py all`
  (about 54 s; `all e2` adds the deletion diagnostics, about 3 min). Output `out/run_all_quick.json`,
  `out/run_all.json` (with E2), stderr files are empty.
- `src/per_line_effect.py` — per-line deletion effects (round-9 graph, about 17 min).
  Output `out/per_line_round09.json`, `out/per_line_small.json`, `out/per_line_ratio.txt`.
- `src/summarize.py` — prints a compact summary of a run file.
- No Lean file was written; no canonical file, journal, admission or other member's file
  was touched; no dependency was installed.
