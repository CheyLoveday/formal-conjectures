# Exact collision/projection atlas for the genuine sampled chain

Member m4 (Flash 4, independent collision/projection oracle), swarm `smy7zdvbv`,
direction d9.  All statements below are proved from the definitions of Davis
`strict.md` §1–2 (convention $P_\ell(g)=a+\ell d$, $d(g)=d$) and the frozen
round-11 card; every finite instance claimed in this directory is checked by
`oracle.py` / `checks.py` / `incidence.py` / `verify_artifacts.py` with exact
rational arithmetic and exact entropy arithmetic in the $\mathbb Q$-span of
$\{\log_2 p : p\ \text{prime}\}$.  Nothing here is a uniform cap proof or a
full-premise adverse sequence.

## 0. Source object, quantifiers, normalization

Let $G$ be a finite set of lines $g=(a,d)$ in a rational vector space $V$ (over
$\mathbb Q$) with pairwise distinct directions $d$ (direction uniqueness),
$P_t(g)=a+td$.  Since $|G|$ is finite we may apply any integer linear
functional injective on the relevant finite sets to pass to $V=\mathbb Q$; all
identities below are coordinate-free in $V$.

Fix rational parameters with $s\ne v$, $u\ne s$, $c\ne 0$.  The genuine sampled
three-line chain is: $B$ uniform on $G$; conditionally on $B$, $A$ uniform in
the $P_s$-fiber of $B$ and $C$ uniform in the $P_v$-fiber of $B$,
independently.  Put
$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),\quad X=P_u(A),$$
$$Y=X+cD,\quad Z_\rho=P_\rho(A),\quad W_\rho=U+\lambda_\rho D,\quad
\lambda_\rho=\frac{c(\rho-s)}{\rho-u}\quad(\rho\notin\{s,u\}),$$
$$O_\rho=(Z_\rho,Y),\qquad
\alpha_\rho=\frac{u-s}{\rho-s},\qquad \beta_\rho=\frac{\rho-u}{\rho-s}.$$
Also $O_s:=(U,Y)$ and $O_u:=(X,Y)$ are the valid boundary outputs; $W_u$ is
undefined and is never introduced.  All probabilities are those of the genuine
sampled-walk law $\Pr(\xi)=1/(|G|\,\deg_s(U_\xi)\,\deg_v(V_\xi))$, with the
legal middle line $B$ retained.  Entropy $H$ is unnormalized (bits) unless a
$\log M$ divisor is explicitly written.  A collision is always an *off-diagonal*
pair of distinct legal walks with the same output; the conventional collision
exponent of an output $o$ is $e_o=-\log_M\mathcal C_o$ with
$\mathcal C_o=\sum_\xi\pi_o(\xi)^2$, so $\mathcal C_o\ge M^{-e}\iff e_o\le e$
(**at-most** polarity).

## 1. Theorem A (exact recovery and entropy atlas)

On the legal support (every statement holds for every finite direction-unique
$G$ and every admissible $(s,v,u,c,r,t)$, with $r,t\notin\{s,u\}$ distinct):

1. **Recoveries.**  $(U,V)\leftrightarrow B$; $D\leftrightarrow C$;
   $(U,Z_\rho)\leftrightarrow A$ for $\rho\ne s$; $(Z_\rho,Z_\sigma)
   \leftrightarrow A$ for $\rho\ne\sigma$; $(A,Y)\leftrightarrow(A,D)
   \leftrightarrow(A,B,C)$; $(U,W_\rho)\leftrightarrow(U,D)\leftrightarrow
   (B,C)$; $(U,O_\rho)\leftrightarrow(A,B,C)$ and $(D,O_\rho)\leftrightarrow
   (A,B,C)$ for $\rho\notin\{s,u\}$; $(O_\rho,O_\sigma)\leftrightarrow
   (A,B,C)$ for all distinct $\rho,\sigma\in\{s,u,r,t,\dots\}$;
   $(W_\rho,W_\sigma)\leftrightarrow(U,D)$ for distinct
   $\rho,\sigma\notin\{s,u\}$.
2. **Affine slope law.**  $X=\alpha_\rho Z_\rho+\beta_\rho U$ and
   $Y=\alpha_\rho Z_\rho+\beta_\rho W_\rho$; hence $(Z_\rho,W_\rho)
   \leftrightarrow(Z_\rho,Y)$, $(W_\rho,Y)\leftrightarrow Z_\rho$, and for
   the second base $t$, $(S,Y)\leftrightarrow T$ with $T=Z_t$, $S=W_t$.
3. **Exact conditional laws.**  $A\perp D\mid U$, $A\perp D\mid V$,
   $Z_\rho\perp W_\rho\mid U$, $A\perp B\mid U$, $B\perp C\mid V$
   (and $A\perp D\mid(U,V)$).
4. **Exact entropies.**  With $\Xi=(A,B,C)$ and
   $w_\rho:=H(U\mid O_\rho)$ (unnormalized):
   $$H(Z_\rho,W_\rho)=H(Z_\rho,Y)=H(\Xi)-w_\rho,\qquad
     w_\rho=H(U\mid O_\rho)=H(A\mid O_\rho)=H(\Xi\mid O_\rho);$$
   $$H(Z_\rho,Z_\sigma)=H(A),\quad H(W_\rho,W_\sigma)=H(U,D)=H(U)+H(D\mid U),$$
   $$H(O_\rho,O_\sigma)=H(\Xi),\quad H(Z_\sigma\mid O_\rho)=w_\rho\ (\sigma\ne\rho),$$
   $$H(Z_\rho\mid Y)+w_\rho=H(A\mid Y),\quad H(Z_\rho,Z_\sigma\mid Y)=H(A\mid Y);$$
   with $K_\rho:=I(Z_\rho;W_\rho)$ and $J_\rho:=I(U;Y\mid Z_\rho)
   =I(U;W_\rho\mid Z_\rho)$,
   $$I(Z_\rho;Y)=K_\rho+H(Y)-H(W_\rho),\tag{A1}$$
   $$J_\rho+K_\rho=I(A;Y)-H(Y)+H(W_\rho),\tag{A2}$$
   $$I(Z_\rho;U)=H(Z_\rho)+H(U)-H(A),\tag{A3}$$
   $$\boxed{\ I(Z_\rho;U\mid W_\rho)=I(Z_\rho;U)-K_\rho
     =H(Z_\rho)+H(U)-H(A)-K_\rho
     =H(Z_\rho,W_\rho)-H(W_\rho)-H(A)+H(U).\ }\tag{A4}$$

**Proof.**  (1)–(3) are the elementary recoveries of Davis §2 and round-10
m1/m6/m10 (two distinct projections determine the line; direction uniqueness
gives $D\leftrightarrow C$; $A\perp D\mid U$ follows from
$\Pr(A=a,D=d)=\mu_{P_s(a)}(d)/|G|$, and identically at $V$; $Z_\rho$ is a
function of $A$ and $W_\rho$ a function of $(U,D)$).  (4) follows from the
chain rule: (A1) because given $Z_\rho$, $Y$ and $W_\rho$ determine each
other, so $H(Y\mid Z_\rho)=H(W_\rho\mid Z_\rho)$; (A2) by
$I(A;Y)=I(Z_\rho;Y)+I(U;Y\mid Z_\rho)$ using $(U,Z_\rho)\leftrightarrow A$;
(A3) by $(U,Z_\rho)\leftrightarrow A$; (A4) by
$Z_\rho\perp W_\rho\mid U$, which gives
$I(Z_\rho;U,W_\rho)=I(Z_\rho;U)+I(Z_\rho;W_\rho\mid U)=I(Z_\rho;U)$ and also
$=K_\rho+I(Z_\rho;U\mid W_\rho)$. $\square$

**Normalized form and the false identity.**  Dividing (A4) by $\log M$ and
writing $x_\rho=H(Z_\rho)/\log M$, $u=H(U)/\log M$, $h=H(A)/\log M$,
$z_\rho=H(W_\rho)/\log M$:
$$\frac{I(Z_\rho;U\mid W_\rho)}{\log M}=x_\rho+u-h-\frac{K_\rho}{\log M}
 =\frac{H(Z_\rho,W_\rho)}{\log M}-z_\rho+u-h.$$
Under $\mathrm{Sat}(h)$ one has $u=1+x_s-1=1+o(1)$ ($x_s=1$), so this is
$x_\rho+1-h-K_\rho/\log M+o(1)$.  It is **not**
$H(Z_\rho,W_\rho)/\log M-h$; the exact unnormalized difference is
$H(U)-H(W_\rho)$ (see `IDENTITIES.md`, witness W5 and G3).  On the round-10
$\mathbb F_2^{18}$ law the true value is $6+6-10-0=2$ bits and the false
expression gives $15-10=5$ bits.

## 2. Theorem B (simultaneous rational projection / chord-collision atlas)

Let $V$ be the rational ambient space and, for scalar direction graphs after
an injective linear functional, write $\mathcal D\subset\mathbb Q$ for the
direction set and $A(\alpha)$ for the unique intercept with
$(\alpha,A(\alpha))\in G$.

1. **Collision equations.**  Let $\xi=(A,B,C)$, $\xi'=(A',B',C')$ be two
   distinct legal walks with $\xi,\xi'$ sharing an output
   $O_\rho$ at $\rho\in\mathbb Q$ (with $O_s=(U,Y)$, $O_u=(X,Y)$ allowed).
   Put $\Delta f=f-f'$ (vector in $V$; scalar in $\mathbb Q$).  Then
   $$\Delta Z_\rho=0,\qquad \Delta U=(s-\rho)\Delta d(A),\qquad
     \Delta D=\frac{\rho-u}{c}\,\Delta d(A),\qquad
     \Delta X=(u-\rho)\Delta d(A),$$
   $\Delta d(A)\ne0$, $\Delta U\ne0$ for $\rho\ne s$, and
   $$\boxed{\ \Delta D\ne0\iff \rho\ne u\ }\tag{B1}$$
   (so the guard $r\ne u$ for $D\ne D'$ is sharp: at $\rho=u$ every
   off-diagonal collision has $D=D'$ and $U\ne U'$; at $\rho=s$ every
   off-diagonal collision has $U=U'$ and $D\ne D'$ since $s\ne u$).
   In the scalar direction graph the $Z_\rho$-equation is the chord/determinant
   condition
   $$A(\alpha)-A(\alpha')=-\rho\,(\alpha-\alpha')
   \iff \det\begin{pmatrix}A(\alpha)-A(\alpha') & \alpha-\alpha'\\[1pt]
   -\rho & 1\end{pmatrix}=0,\tag{B2}$$
   and a full $O_\rho$ collision further requires
   $\gamma-\gamma'=\frac{\rho-u}{c}(\alpha-\alpha')$ and legal middle lines.
2. **Two-slope disjointness.**  For any two distinct rational slopes
   $\rho\ne\sigma$ (including $s,u$ through $O_s,O_u$), no two distinct legal
   walks share both $O_\rho$ and $O_\sigma$.  Equivalently: an unordered pair
   of distinct walks collides at at most one slope; for scalar direction
   graphs that slope is necessarily
   $\rho=-\frac{A(\alpha)-A(\alpha')}{\alpha-\alpha'}$ (when $\alpha\ne\alpha'$)
   and must additionally satisfy the $D$-shift equation above.
   (Collision events at different slopes are therefore disjoint on pairs of
   walks; this is why disjointness alone gives no cap, as recorded in the
   round-11 guard.)
3. **Fiber structure.**  In any $O_\rho$ fiber ($\rho\notin\{s,u\}$), distinct
   legal walks have distinct $U$ and distinct $D$; $D$ is an affine function
   of $U$ with scalar slope $(u-\rho)/(c(\rho-s))$:
   $D-D_0=\frac{u-\rho}{c(\rho-s)}(U-U_0)$.  The posterior formula
   $q_o(u)=\mathbf 1_{\{A_{u,z}\in G\}}\,\mu_u(d_u)$,
   $d_u=(w_0-u)/\lambda_\rho$, $w_0=(y-\alpha_\rho z)/\beta_\rho$, satisfies
   $\Pr(O_\rho=o)=Q_o/|G|$ and $\Pr(U=u\mid O_\rho=o)=q_o(u)/Q_o$ (round-10 m6
   formula, checked exactly on every control fiber).
4. **Scope at $\rho=s$ (sharp boundary).**  For $\rho=s$, $O_s=(U,Y)$ already
   contains $U$, so $H(U\mid O_s)=0$, and the identity
   $H(\Xi\mid O_s)=H(U\mid O_s)$ and the legal-transversal inequality
   $T_s\ge 2^{-H(U\mid O_s)}$ both fail in general.  Explicit minimal witness:
   the 5-line graph W5 below has $T_s=19/20<1=2^{-H(U\mid O_s)}$ and
   $H(\Xi\mid O_s)=1/10>0$.  All round-10 inequalities are stated for
   $\rho\notin\{s,u\}$ and remain valid there (verified at $\rho=u$ and the
   nonbase slopes).

**Proof.**  Write $\Delta Z_\rho=\Delta a(A)+\rho\,\Delta d(A)=0$, so
$\Delta a(A)=-\rho\Delta d(A)$; then
$\Delta U=\Delta a(A)+s\Delta d(A)=(s-\rho)\Delta d(A)$,
$\Delta X=(u-\rho)\Delta d(A)$ and
$0=\Delta Y=\Delta X+c\Delta D$ gives
$\Delta D=(\rho-u)\Delta d(A)/c$.  Distinct walks with $O_\rho$ equal have
$\Delta d(A)\ne0$ (two distinct projections determine $A$ unless
$\Delta d(A)=0$; if $A=A'$ then $U=V$ etc. forces $\xi=\xi'$).  Two-slope
disjointness: equality at $\rho$ and $\sigma$ gives
$P_\rho(A)=P_\rho(A')$ and $P_\sigma(A)=P_\sigma(A')$, hence $A=A'$, then
$Y=Y'$ and $X=X'$ give $D=D'$, hence $C=C'$, $V=V'$, and $(U,V)$ determines
$B$.  The remainder is substitution. $\square$

## 3. Theorem C (normalized deficit arithmetic at $h=5/3$; exact)

Let $a=2h-2$, $z_0=1/(h-1)$, $R(h)=2(h-1)^2/h$, and
$\delta(h)=1+z_0-h-(2h-2)/h=-\dfrac{h^3-4h+2}{h(h-1)}$.  Under
$\mathrm{Sat}(h)$ (so $q=2$, $y=h$, $x_s=x_u=x_v=1$, all errors $o(1)$):
$$H(Z_r,W_r)/\log M=3h-2-w_r,\qquad
H(Z_r,W_r)\le h+\frac{2h-2}{h}\iff w_r\ge R(h),$$
$$(1-x_r)+(1/(h-1)-z_r)+K_r/\log M=1+z_0-H(Z_r,W_r)/\log M.$$
At $h=5/3$: $R=8/15$, $a=4/3$, $z_0=3/2$, $b_{\rm old}=5/6$,
$a/h=4/5$, old cap $1+z_0=5/2$, target $h+a/h=37/15$,
$\delta=1/30$; a violation forces $x_r>29/30$, $z_r>22/15$,
$K_r/\log M<1/30$ (all up to $o(1)$).  The round-10 reservoir constants are
$R=8/15$, $\varepsilon=1/30$, $\varepsilon/(2R-\varepsilon)=1/31$,
$R-\varepsilon/2=31/60$ (conventional collision exponent **at most**
$31/60$).  All these rational values are recomputed symbolically in
`verify_artifacts.py` and agree with the round-11 card.

## 4. What is *not* proved here / first missing implication

This directory proves exact finite-chain algebra and produces exact
countermodels to the false identities; it does **not** prove the uniform cap
and does **not** construct a full-premise adverse sequence.  The finite
controls are exact instances of the genuine law, not extremal sequences.
The first missing implication is unchanged and can be stated in the chord
language of Theorem B: on the direction-intercept graph $(\mathcal D,A)$
with outer caps on the growing-height roster and fresh global $q$-maximality,
exclude (or realize) the round-10 reservoir: a genuine-output set of mass at
least $1/31-o(1)$ whose $O_r$ fibers have posterior collision at least
$M^{-31/60+o(1)}$ and which therefore contain the chord-$r$ pairs of Theorem
B(1) with $\gamma-\gamma'=\frac{r-u}{c}(\alpha-\alpha')$.  Pure entropy
interface arguments cannot do this: the round-10 $\mathbb F_2^{18}$ two-base
law satisfies all represented scalar identities, recoveries and caps
(including the corrected (A1)–(A4)) with $H(Z,W)/\log M=5/2$.
