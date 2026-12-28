# Round 10, direction 9 ("full-premise adversary I") — exact residual

Member m10, swarm smy7q8r7q, attempt um-1d3f50c14e016013b66de4f99333421af4acb02d59d936190738379cbc8fa4f8.
Direction registered as d3. Pinned convention $P_t(g)=a+td$, $d(g)=d$ (Davis `strict.md`).

## 0. Status (read this first)

* I did **not** construct a full-premise counterexample and did **not** prove the joint cap.
* What is proved here is exact and checked:
  1. **Theorem 1 and Proposition 6 (hardness transfer, an equivalence).** *Any*
     extremal sequence at exponent $h$ (Davis (3): $|G|=M^{h+o(1)}$,
     $|P_t(G)|\le M^{1+o(1)}$ for every $t\notin F$ of height $\le T$,
     $M,T\to\infty$, $|F|$ bounded) already refutes $SD(R,\beta)$ for every finite
     $R\subset\mathbb Q$ and every $\beta<h$ — no chain, no Sat(h), no violation
     is used — and conversely extremal sequences exist at exponent
     $h_{SD}=\inf\{\beta:SD(R,\beta)\}$.  Consequently a full-premise
     counterexample at $3/2\le h<\alpha$ exists only if $h_{SD}\ge3/2$, which
     refutes $SD(1)$; by Katz–Tao $h_{SD}\le\alpha$, so $h_{SD}\in[3/2,\alpha]$.
  2. **Proposition 3.** The standard all-slope construction (the Green–Ruzsa
     squares graph) has effective height $1+O(1/\log r)$; exact sweep and the
     bound it rests on are checked on $2155$ slopes for six graphs.
  3. **Theorem 4 and Proposition 5 (adversary blueprint).** For every finite
     direction-unique graph and every $r\ne s,u$, ten exact entropy identities hold
     (checked exactly/numerically on every walk of a genuine graph), and under
     Sat(h) a violation forces (up to $o(1)$) $x_r>1-\delta(h)$, $z_r>z_0-\delta(h)$,
     $0\le K_r<\delta(h)$ with $\delta(h)=(4h-2-h^3)/(h(h-1))=1/30$ at $h=5/3$.
* **First missing global implication (adversary side):** it is not an entropy
  implication at all.  The first premise that fails on every candidate family I
  could build or find is the *existence* of an extremal sequence with exponent
  $h\ge3/2$ (equivalently $h_{SD}\ge3/2$).  The second open step is to realize
  Sat(h) together with the rigid profile of Proposition 5 inside such a sequence;
  round-03 m8 reports a genuine chain at the old-cap profile that violates outer
  extremality, round-09 m6's graph fails saturation, and the diagnostic in §6
  fails both; none of them settles the second step.

## 1. Premise ledger of a full-premise counterexample

A full-premise counterexample sequence at height $h$ is a sequence $G_i$ of finite
graphs (lines $g=(a,d)$ in a rational vector space with pairwise distinct $d$; after
clearing denominators and an integer functional injective on the direction set we may
take $a,d\in\mathbb Z$), with $M_i,T_i\to\infty$ and sets $F_i\subset\mathbb Q$,
$|F_i|\le J$, satisfying all of:

* **P1 extremality (Davis (3)).** $|G_i|=M_i^{h+o(1)}$ and
  $|P_t(G_i)|\le M_i^{1+o(1)}$ for all $t\notin F_i$ with $\operatorname{ht}(t)\le T_i$,
  uniformly; $3/2\le h<\alpha$, $\alpha^3-4\alpha+2=0$.
* **P2 chain.** For available $s\ne v$, $B$ uniform on $G_i$; given $B$, $A$ and $C$
  independent and uniform in the $s$-fiber and $v$-fiber of $B$.
* **P3 Sat(h).** For available $u\ne s$ and every nonzero small $c$, with
  $X=P_u(A)$, $D=d(C)$, $V=P_v(B)$, $Y=X+cD$:
  $q=H(X,V)/\log M=2+o(1)$, $y=H(Y)/\log M=h+o(1)$, $x_s=x_u=x_v=1+o(1)$.
* **P4 violation.** An available $r_i\notin F_i\cup\{s,u\}$ in Davis's smaller-height
  range ($\operatorname{ht}(r_i)\le T'$, $T'\to\infty$, $\log T'=o(\log T)$) with
  $H(Z_r,W_r)\ge h+(2h-2)/h+\epsilon+o(1)$ for a fixed $\epsilon>0$, where
  $Z_r=P_r(A)$, $W_r=P_s(B)+\lambda_rD$, $\lambda_r=c(r-s)/(r-u)$.

Derived consequences used below (Davis §2, valid at every $h$ under P1–P3):
$H(A)=H(D)=h$, $H(U)=1$, $H(X,D)=h+1$, $H(D\mid U)=2h-2=:a$, $H(A,B,C)=3h-2$,
$H(A\mid Y)=a$, $I(A;Y)=2-h$; outer cap $x_r:=H(Z_r)/\log M\le1$ (P1 at $r$);
first cut (4) $z_r:=H(W_r)/\log M\le z_0=1/(h-1)$.

## 2. Theorem 1: extremality alone refutes every exponent below $h$

For finite $R\subset\mathbb Q$ and $\beta\in\mathbb R$ let $SD(R,\beta)$ mean: some
$C_R<\infty$ has $|G|\le C_R\,(\max_{t\in R}|P_t(G)|)^\beta$ for every graph $G$.
Put $h_{SD}=\inf\{\beta:\ SD(R,\beta)\ \text{for some finite }R\}$ (Davis's $h$).

**Theorem 1.** If an extremal sequence at exponent $h$ exists (P1 only), then for
every finite $R\subset\mathbb Q$ with $|R|\ge2$ and every $\beta<h$, $SD(R,\beta)$ is
false.  For $|R|=1$, $SD(R,\beta)$ is false for every $\beta$ (a bush of $n$ lines
through one point at $t$ has $|P_t|=1$, $|G|=n$).

*Proof.* Fix $R$ and $\beta<h$. For $t=p/q\in R$ in lowest terms and an integer
$c\ge0$, $\operatorname{ht}(t+c)\le(1+c)\operatorname{ht}(t)$, so all heights of
$R+c$ for $c\le J|R|$ are bounded by a constant $H_R$; since $T_i\to\infty$, for large
$i$ every element of $R+c$ has height $\le T_i$.  A forbidden $f\in F_i$ lies in
$R+c$ only if $f-c\in R$, so $f$ blocks at most $|R|$ of the translates $c\in
\{0,\dots,J|R|\}$, and $|F_i|\le J$ blocks at most $J|R|$ of the $J|R|+1$ translates;
hence for each $i$ some $c_i\le J|R|$ has $(R+c_i)\cap F_i=\emptyset$.  Pass to a
subsequence with $c_i=c_*$ constant.  Let $G_i'=\{(a+c_*d,\ d):(a,d)\in G_i\}$.  Then
$|G_i'|=|G_i|$, directions stay distinct, and $P_t(G_i')=P_{t+c_*}(G_i)$ for every
$t$.  So for large $i$, $M_i':=\max_{t\in R}|P_t(G_i')|\le M_i^{1+o(1)}$.

Since $(P_t,P_{t'})$ determines $g$ for $t\ne t'$, $|G_i'|\le M_i'^2$, hence
$M_i'\ge\sqrt{|G_i|}\to\infty$.  Now
$\log|G_i'|=(h+o(1))\log M_i\ge(h-o(1))\,\dfrac{\log M_i'}{1+o(1)}\ge
\dfrac{h+\beta}{2}\log M_i'$ for large $i$, so $|G_i'|\ge(M_i')^{(h+\beta)/2}>
C_R(M_i')^\beta$ eventually.  $\square$

**Corollary 1.1.** $h_{SD}\ge h$ for the exponent of every extremal sequence.  In
particular a sequence satisfying P1 with $h\ge3/2$ gives $h_{SD}\ge3/2$ and refutes
$SD(1)$ (Katz–Tao's tentative conjecture; Green–Ruzsa Conjecture 3 in their
$\#\pi_{-1}(A)\le\sup_i\#\pi_{r_i}(A)^{1+\varepsilon}$ form, which is the same
statement: Davis's $(y,x-y)$ coordinates make $d=x-y=\pi_{-1}$ and $P_t$ a scalar
multiple of $\pi_{(1-t)/t}$).

**Corollary 1.2 (external input).** Katz–Tao prove $SD(\alpha)$ (Theorem 1.1 of
math/0102135, Definition 3.1 there).  By the contrapositive of Theorem 1 no extremal
sequence has exponent $>\alpha$.  Hence a counterexample height lies in
$[3/2,\alpha]$.  (This is just Davis's §1 starting point, restated for use here.)

**Consequence for direction 9.** Constructing a full-premise counterexample is
*at least* the problem of constructing graphs with $|G|\ge M^{3/2-o(1)}$ and
$|P_t(G)|\le M^{1+o(1)}$ for all slopes $t$ of height $\le T$ outside a bounded
exceptional set, with $M,T\to\infty$.  No chain premise helps or hurts this step.

**Proposition 6 (extremal sequences exist at exactly $h_{SD}$; Davis §1 with
details).** Let $h^*=h_{SD}$.  There is an extremal sequence at exponent $h^*$
with $F=\emptyset$ and $T_n=n$.  By Theorem 1 no extremal sequence has exponent
$>h^*$.  Hence if a counterexample at height $h$ exists then $h\le h^*$, and
$h_{SD}\ge3/2$ is *equivalent* to the existence of an extremal sequence with
exponent $\ge3/2$.

*Proof.* For $n\ge1$ let $R_n$ be the finite set of all rational slopes of height
$\le n$ and $\beta_n=h^*-1/n<h^*$.  Since $SD(R_n,\beta_n)$ is false, some graph $H$
has $|H|>(\max_{t\in R_n}|P_t(H)|)^{\beta_n}$; replacing $H$ by a Cartesian power
makes the scale $M_n=\max_{t\in R_n}|P_t(H)|^k\to\infty$ (Davis §1: powers preserve
the inequality and, after an integer functional injective on the direction set, the
graph is one-dimensional with projections no larger).  Call the resulting graph
$G_n$; then $|G_n|\ge M_n^{\beta_n}$ and $|P_t(G_n)|\le M_n$ for every $t$ of height
$\le n$.  For fixed $\gamma>h^*$ choose $R_\gamma$ with $SD(R_\gamma,\gamma)$; for
$n$ above the heights of $R_\gamma$, $|G_n|\le C_\gamma M_n^\gamma$.  Hence
$\beta_n\le\log|G_n|/\log M_n\le\gamma+o(1)$ for every $\gamma>h^*$, so the ratio
tends to $h^*$: this is an extremal sequence at exponent $h^*$ with $F=\emptyset$,
$T_n=n$.  The second sentence is Theorem 1's contrapositive with $SD(R,h^*+\varepsilon)$
for every $\varepsilon>0$.  $\square$

*Reading.* The adversary route therefore splits into two independent open steps:
(i) establish $h_{SD}\ge3/2$ (a construction; Proposition 3 shows the standard
construction gives only $h_{SD}$-height $1+O(1/\log r)$); (ii) inside an extremal
sequence at exponent $h\in[3/2,h^*]$, select a chain with Sat(h) and the rigid
profile of Proposition 5.  Step (ii) is where every finite candidate so far fails
($q<2$ or $y>h$).

## 3. Proposition 3: the known all-slope family sits at height $1+O(1/\log r)$

Let $3=p_1<\dots<p_r$ be the first $r$ odd primes, $Q=\prod p_i$,
$G_r=\{(x_d,d):1\le d\le Q-1\}$, $x_d\equiv d^2\pmod Q$, $0\le x_d<Q$ (the graph
behind Green–Ruzsa §5).  Directions are distinct, $|G_r|=Q-1$.  Let
$\sigma_Q=\prod_{i}(p_i+1)/2$ be the number of squares mod $Q$ and
$M_r(T)=\max_{\operatorname{ht}(t)\le T}|P_t(G_r)|$.

**Proposition 3.** (a) For $t=p/q$ in lowest terms,
$|P_t(G_r)|\le(|p|+q)\,2^{\lfloor\log_3 q\rfloor}\sigma_Q$; for integer $t$ this
reads $|P_t(G_r)|\le(1+|t|)\sigma_Q$.
(b) Consequently $M_r(T)\le 2T^{1+\log_3 2}\sigma_Q$, and with $T_r=2^{\lfloor r/2\rfloor}$
($T_r\to\infty$), for every $\varepsilon>0$ and all large $r$:
$|G_r|\le M_r(T_r)^{1+\varepsilon}$.  In particular these graphs are consistent with
$SD(1)$ and are at effective height $1+O(1/\log r)$, a distance $\ge1/2-O(1/\log r)$
below the counterexample threshold $3/2$.

*Proof.* (a) $|qP_t(G_r)|=|\{qx_d+pd\}|$.  The values lie in an interval of length
$(|p|+q)Q$, so each residue class mod $Q$ contains at most $|p|+q$ of them.  For a
prime $p_i\nmid q$, reduction gives $qx_d+pd\equiv q\big(d+\tfrac{p}{2q}\big)^2-\tfrac{p^2}{4q}$,
whose image has $(p_i+1)/2$ elements; for $p_i\mid q$ it has at most $p_i$.  Hence at
most $2^{\#\{i:p_i\mid q\}}\sigma_Q\le2^{\log_3 q}\sigma_Q$ classes occur.
(b) $\sigma_Q=Q\,2^{-r}\prod_i(1+1/p_i)\le Q\,2^{-r}O(\log p_r)$.  With $T=T_r$:
$M_r(T_r)\le2^{1+0.815r}Q\,2^{-r}O(\log p_r)$, so
$\log M_r(T_r)\le\log Q-0.128\,r+O(\log r)$ while $\log Q=\vartheta(p_r)\asymp p_r\asymp r\log r$.
The ratio $\log(Q-1)/\log M_r(T_r)$ is $1+O(1/\log r)$.  $\square$

*Check.* `checks.py` Part B verifies (a) on every one of $2155$ slopes
($|t|\le30$; $p/q$ in lowest terms, $1\le q\le12$, $|p|\le144$) for $r=1,\dots,6$
($Q\le255255$), and reports the measured effective heights
$\log|G|/\log\max_{\text{tested}}|P_t|$: $1.0000,1.0000,1.0000,1.0006,1.0032,1.0067$
(integer slopes) and $\le1.0025$ (all tested slopes).  $\square$

*Literature note (not a theorem).* In the pinned Katz–Tao and Green–Ruzsa texts I
found no construction with $h_{SD}>1$; $SD(1)$ is their open conjecture.  The
proposition shows the standard construction does not supply one.

## 4. Theorem 4: exact budget identities (any finite graph, $r\ne s,u$)

Write $\alpha_r=\dfrac{u-s}{r-s}$, $\beta_r=\dfrac{r-u}{r-s}$ (both nonzero),
$U=P_s(A)=P_s(B)$, $O_r=(Z_r,Y)$.  For the genuine chain law of any finite
direction-unique graph:

1. $H(Z_r,W_r)=H(Z_r,Y)$ and $H(Z_r,Y)=H(A,B,C)-H(U\mid Z_r,Y)$;
2. $H(A,B,C)=H(A)+H(D\mid U)$;
3. $H(Z_r,W_r)=H(A)+H(D\mid U)-H(U\mid Z_r,W_r)$, and
   $H(U\mid Z_r,W_r)=H(U\mid Z_r,Y)=:w_r$;
4. with $J_r:=I(U;Y\mid Z_r)=I(U;W_r\mid Z_r)$ and $K_r:=I(Z_r;W_r)$:
   $I(Z_r;Y)=K_r+H(Y)-H(W_r)$ and $I(A;Y)=J_r+K_r+H(Y)-H(W_r)$;
5. $K_r=I(Z_r;U)-I(Z_r;U\mid W_r)$.

*Proof.* $X=U+(u-s)d_A=\alpha_rZ_r+\beta_rU$ and $D=(W_r-U)/\lambda_r$ with
$\lambda_r=c/\beta_r$, so $Y=X+cD=\alpha_rZ_r+\beta_rW_r$; this is a bijection
between the $(Z_r,W_r)$-values and the $(Z_r,Y)$-values, giving the first part of 1.
The walk determines $(U,Z_r,Y)$; conversely $U$ and $Z_r$ determine $A$ (two
projections), $D=(Y-P_u(A))/c$, direction uniqueness gives $C$, then $V=P_v(C)$ and
$(U,V)$ give $B$.  So $(U,Z_r,Y)\leftrightarrow(A,Y)\leftrightarrow(A,B,C)$ and the
chain rule gives the second part of 1.  For 2, $(A,W_r)\leftrightarrow(A,D)
\leftrightarrow(A,B,C)$ and $H(D\mid A)=H(D\mid A,U)=H(D\mid U)$ because $U$ is a
function of $A$ and $A\perp D\mid U$ (exact: $\Pr(A=a,D=d)=\mu_{P_s(a)}(d)/N$, round-08
Lemma 1).  Item 3 combines 1–2; $H(U\mid Z_r,W_r)=H(U\mid Z_r,Y)$ because $Y$ and
$W_r$ determine each other given $Z_r$, which also gives $J_r=I(U;Y\mid Z_r)=I(U;W_r\mid
Z_r)$.  For 4, $H(Y\mid Z_r)=H(W_r\mid Z_r)$, hence
$I(Z_r;Y)=H(Y)-H(W_r\mid Z_r)=K_r+H(Y)-H(W_r)$; the chain rule
$I(A;Y)=I(Z_r;Y)+I(U;Y\mid Z_r)$ gives the rest.  For 5,
$I(Z_r;U,W_r)=I(Z_r;U)+I(Z_r;W_r\mid U)=I(Z_r;U)$ since $Z_r\perp W_r\mid U$ (a
function of $A$ versus $U+\lambda_rD$ under $A\perp D\mid U$), and the same quantity
equals $K_r+I(Z_r;U\mid W_r)$.  $\square$

*Correction recorded.* An earlier board note (f10) stated $K_r=I(Z_r;Y)$ and
$J_r+K_r=I(A;Y)$.  Both are false; item 4 is the correct statement, and it
reproduces round-08 eq. (8) $J_r+K_r=z_r+2-2h$ under Sat(h).  The error was caught by
the Part A control (two further sign slips in my first script versions are also
preserved in the transcript); the final run passes all ten identities.

## 5. Proposition 5: what a violation must look like under Sat(h)

Normalize by $\log M$.  Under P1–P3, with $a=2h-2$ and $R(h)=2(h-1)^2/h=a-a/h$:

$$H(Z_r,W_r)=h+a-w_r,\qquad I(A;Y)=2-h,\qquad I(Z_r;U)=1+x_r-h .$$

Hence the following are equivalent (all with $o(1)$): the cap
$H(Z_r,W_r)\le h+a/h$ fails; $w_r<R(h)$; $J_r>(1-x_r)+\Delta(h)$, where
$\Delta(h)=(h-1)(2-h)/h$; $K_r<x_r+z_r-\Sigma(h)$, where
$\Sigma(h)=2h-1+\Delta(h)=h+a/h=1+z_0-\delta(h)$ and
$\delta(h)=-\dfrac{h^3-4h+2}{h(h-1)}$; and
$I(Z_r;U\mid W_r)>h-z_r+\Delta(h)$.

Since $K_r\ge0$, $x_r\le1$ and $z_r\le z_0$, a violation therefore forces

$$x_r>1-\delta(h),\qquad z_r>z_0-\delta(h),\qquad 0\le K_r<\delta(h),\qquad x_r+z_r>h+\frac{2h-2}{h}.$$

At $h=5/3$: $\delta=1/30$, so $x_r>29/30$, $z_r>3/2-1/30=22/15$, $K_r<1/30$ and
$H(Z_r,W_r)>37/15$ (old cap $5/2$).  A counterexample chain must sit within
$\delta(h)$ of the sharp old-cap profile in every coordinate, with $Z_r$ and $W_r$
independent to within $\delta(h)$, *inside* an extremal sequence at $h\ge3/2$.

*Proof.* From Theorem 4 under Sat(h): $H(Z_r,W_r)=H(Z_r)+H(W_r)-K_r=x_r+z_r-K_r$;
$w_r=H(U\mid Z_r)-J_r=h-x_r-J_r$; $J_r+K_r=I(A;Y)-H(Y)+H(W_r)=2-h-h+z_r=z_r+2-2h$.
Substituting $w_r=h-x_r-J_r$ into $H(Z_r,W_r)=h+a-w_r$ gives
$x_r+z_r-K_r=h+a-h+x_r+J_r$, i.e. $J_r+K_r=z_r+2-2h$.  Eliminating $J_r$ and $K_r$
between these and $K_r=I(Z_r;U)-I(Z_r;U\mid W_r)$ gives the displayed equivalences;
the identities $2-h-\Delta(h)=(2-h)/h$ and
$\Sigma(h)=1+z_0-\delta(h)=h+a/h$ are algebra using $1/(h-1)=z_0$.  The last line
follows from $K_r\ge0$ and the caps $x_r\le1$, $z_r\le z_0$.  $\square$

## 6. Executed checks

Run from this directory: `python3 -u checks.py > checks.out 2> checks.err`.
Final run: exit status 0, `checks.err` empty, 59.9 s, last line
`ALL CHECKS DONE in 59.88s`.  Hashes in `checks.sha256`:
`checks.py daaeb4f2…6855`, `checks.out 8f8bf722…d318e`, `checks.err` (empty)
`e3b0c442…b855`.

* **Part A** (genuine graph $Q=105$, $N=104$ lines, $s=0,v=1,u=2,r=3,c=1$, all
  $1970$ walks with exact rational masses): direction uniqueness; recoveries
  $(U,Z_r)\to A$, $(U,D)\to(B,C)$, $(A,Y)\to$ walk, $(Z_r,W_r)\leftrightarrow(Z_r,Y)$
  (which is $(W,Y)\to Z$), $(U,O_r)$ and $(D,O_r)$ injective; the exact product law
  $A\perp D\mid U$ ($1970$ cells) and $Z_r\perp W_r\mid U$ ($1970$ cells, $23$
  $U$-values); all ten identities of Theorem 4 with float entropy, residuals
  $\le5\cdot10^{-14}$.
* **Part B**: Proposition 3(a) bound on every tested slope for six graphs; measured
  effective heights as reported in §3.
* **Part C** (diagnostic only, $Q=3\cdot5\cdot7\cdot11$, $82956$ walks): the same
  graph's chain has $h=1.0000$, $x_s=0.68$, $x_u=0.81$, $x_v=0.75$, $q=1.2986<2$,
  $y-h=+0.1266$, $I(Z;W)/\log M=0.3493$.  It fails Sat(h) and has $h<3/2$; it is
  **not** a counterexample candidate and is not offered as a result.

Not checked: $(S,Y)\to T$ (period-coset recovery) — not used in any identity here;
no Lean formalization; no asymptotic graph beyond Proposition 3's bound.

## 7. Premise audit

| Obligation | Use in this residual |
| --- | --- |
| Outer projection caps | P1 gives $x_r\le1$; Davis (4) gives $z_r\le z_0$. Both enter Proposition 5. Theorem 1 uses P1 at all slopes outside $F$. |
| Moving-height uniformity | Theorem 1 handles heights $\le T_i$ with the translate argument; Proposition 5 is per fixed available $r$; no uniformity in $r$ is claimed. |
| Moving $q$-maximality | Sat(h) ($q=2$) is used only through the listed consequences of Davis §2. |
| Conditional independence | $A\perp D\mid U$ and $Z_r\perp W_r\mid U$ are exact lemmas, checked; no independence after conditioning on $Y$ is assumed. |
| Direction uniqueness | Used in every recovery; checked. |
| Recovery maps | Six maps checked exactly (see §6); $(W,Y)\to Z$ is the checked bijection. |
| Legal support / genuine posterior | All entropies come from the genuine walk masses; no capped or assigned entropy model is used. |
| $r\ne u$ for $D\ne D'$ | Premise retained ($\alpha_r,\beta_r\ne0$); no collision law is used, so no Shannon-to-collision inference is made. |
| Full-premise realization | **Not supplied.** Theorem 1 shows why: the extremality premise is the open construction. |

## 8. Scope boundary

Theorem 1, Propositions 3, 5, 6 and Theorem 4 are proved; the control passes.
None of them is the joint cap, and none is a counterexample.  The adversary route
closes only if someone constructs an extremal sequence with exponent $h\ge3/2$
(refuting $SD(1)$), or if a proof of $SD(R,\beta)$ for some finite $R$ and some
$\beta<3/2$ removes the whole range $3/2\le h<\alpha$ as vacuous.  Green 37 itself
is not touched: Green–Ruzsa (arXiv:1712.02108, §2) prove the chain
Conjecture $1'\Rightarrow$ Conjecture $3\Rightarrow$ Conjecture $2\Rightarrow$ Conjecture 1.
Refuting Conjecture 3 ($=SD(1)$) therefore refutes Conjectures $1'$ and 2, but not
Conjecture 1, which is Green 37's form, because no converse implication is
established there.
