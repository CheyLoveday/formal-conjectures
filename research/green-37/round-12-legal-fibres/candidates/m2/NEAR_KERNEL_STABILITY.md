# Quantitative near-kernel / pencil stability on the Round-12 legal chain

Member **m2**, direction `d7` (quantitative near-kernel/pencil stability),
swarm `smy8hzmhr`, Round 12 attempt
`um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde`.

**Status.** Scoped exact theorem, exact rational controls, an exactly covered
spectral regime where the uniform joint cap follows, and a strictly narrower
quantitative geometric obligation in the complementary regime.  This is **not**
a proof of the uniform joint cap on the full original source, **not** an exact
full-premise adverse construction, and **not** Green 37 closure.  No canonical
file, Lean file, journal, admission or release was touched.

All logarithms in the statements are natural logarithms unless a base is
written.  Normalized entropies are unnormalized entropies divided by $\log M$;
the distinction is kept throughout.

---

## 1. Exact source and notation (frozen Round-11/12 objects)

Let $G$ be a finite set of lines $g=(a,d)$ in a rational vector space with
pairwise distinct directions $d$ (direction uniqueness), $N=|G|$, and
$P_t(g)=a+t d$.  Fix admissible parameters
$$s\ne v,\qquad u\ne s,\qquad c\ne0,\qquad r\notin\{s,u\}.$$
Sample the genuine three-line chain: $B$ is uniform on $G$; conditionally on
$B$, $A$ is uniform among the lines of $G$ through $P_s(B)$ at $s$, and $C$ is
uniform among the lines of $G$ through $P_v(B)$ at $v$, independently of $A$.
Put
$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),$$
$$X=P_u(A),\quad Y=X+cD,\quad Z_r=P_r(A),\quad
W_r=U+\lambda_rD,\quad \lambda_r=c\frac{r-s}{r-u}\ne0.$$
For a legal walk $\xi=(A,B,C)$ the exact walk mass is
$$\Pr(\xi)=\frac1{N\,\deg_s(U)\,\deg_v(V)}. \tag{1.1}$$
All statements below concern this source law and the legal middle support
obtained from the completed middle line $B\in G$.

Write
$$\mathcal U=P_s(G),\quad \mathcal P_r=P_r(G),\quad
\pi_U(u)=\frac{\deg_s(u)}{N},\quad
p_Z(z)=\Pr(Z_r=z)=\frac{n_z}{N},$$
where $n_z=\#\{A\in G:P_r(A)=z\}$; write $p_W(w)=\Pr(W_r=w)$ for occurring
$w$.  For each occurring $w$, define the **likelihood ratio** on U-pencils
$$r_w(u):=\frac{\Pr(U=u,W_r=w)}{\pi_U(u)\,p_W(w)}
          =\frac{\Pr(W_r=w\mid U=u)}{p_W(w)} \qquad(u\in\mathcal U). \tag{1.2}$$
Because $\mathcal P_r$ rows and $\mathcal U$ columns meet in at most one line
(two distinct parameters determine a line), and because $(U,r)$ determines
$A$, we have the exact identities
$$\sum_{u\in\mathcal U}\pi_U(u)\,r_w(u)=1, \tag{1.3}$$
$$q_w(z):=\Pr(W_r=w\mid Z_r=z)
      =\frac1{n_z}\sum_{u\in\mathcal U(z)}r_w(u)=:(T r_w)(z), \tag{1.4}$$
where
$$\mathcal U(z)=\{P_s(A):A\in G,\ P_r(A)=z\},\qquad |\mathcal U(z)|=n_z,$$
and $T$ is the conditional-expectation operator
$$(Tf)(z)=\frac1{n_z}\sum_{u\in\mathcal U(z)}f(u). \tag{1.5}$$
The exact m11 balance equation (Theorem 8 there, in likelihood-ratio form) is
$$\boxed{\ Z_r\perp W_r\iff T(r_w-1)=0\ \text{for every occurring }w\ } \tag{1.6}$$
equivalently $\mathcal N_r(r_w-\mathbf1)=0$, where
$\mathcal N_r[z,u]=\mathbf1_{\{u\in\mathcal U(z)\}}$ is the pencil-incidence
matrix.  In particular (1.6) is **exact at $K_r=0$**; no asymptotic
$K_r\to0$ assertion is made in this paragraph.

We denote
$$K_r:=I(Z_r;W_r),\qquad w_r:=H(U\mid O_r),\qquad
J_r:=I(U;W_r\mid Z_r),\qquad z_r:=\frac{H(W_r)}{\log M},$$
and retain $J_r+K_r=I(U;W_r)$.  On legal walks $(U,D)\leftrightarrow(U,B,C)$
exactly (direction uniqueness gives $C$, then $V=P_v(C)$, then the unique
middle line $B$ through $U$ at $s$ and $V$ at $v$), so
$$H(W_r\mid U)=H(D\mid U)=H(B,C\mid U)=2(h-1)+o(1)\quad\text{under Sat}(h), \tag{1.7}$$
and hence
$$\frac{I(U;W_r)}{\log M}=z_r-(2h-2)+o(1). \tag{1.8}$$

---

## 2. Divergence inequalities (exact)

For probability distributions $q,p$ on a finite set and $t(z)=q(z)/p(z)-1$,
write $\phi(t)=(1+t)\log(1+t)-t$ for $t\ge-1$ (with $0\log0=0$).  Since
$\sum_z p(z)t(z)=0$,
$$D_{\mathrm{KL}}(q\|p)=\sum_z p(z)\,\phi(t(z)),\qquad
\chi^2(q\|p)=\sum_z p(z)\,t(z)^2. \tag{2.1}$$

**Lemma 2.1.**
1. For all $t\ge-1$, $\phi(t)\le t^2$.  Hence
   $$D_{\mathrm{KL}}(q\|p)\le\chi^2(q\|p). \tag{2.2}$$
2. If $1+t(z)\le R$ for all $z$ in the support of $p$ (equivalently
   $q(z)/p(z)\le R$), with $R\ge1$, then
   $$D_{\mathrm{KL}}(q\|p)\ge \frac{\log R}{2R}\,\chi^2(q\|p). \tag{2.3}$$
   In particular $D_{\mathrm{KL}}(q\|p)\ge\frac{1}{2R}\chi^2(q\|p)$.

Proof.  For (1) put $g(t)=(1+t)\log(1+t)-t-t^2$.  Then $g(-1)=g(0)=0$,
$g'(t)=\log(1+t)-2t$, $g''(t)=1/(1+t)-2=-(1+2t)/(1+t)$.  On $(-1,-1/2)$,
$g''>0$ and $g'$ increases from $-\infty$ to $\log(1/2)+1>0$, so $g$
decreases from $0$ to a negative minimum and then rises to
$g(-1/2)=0.5\log(1/2)+0.5-0.25<0$; on $[-1/2,0]$, $g''<0$ and $g'$ decreases
from $g'(-1/2)>0$ to $g'(0)=0$, so $g$ increases to $g(0)=0$; on
$(0,\infty)$, $g''<0$ and $g'(0)=0$, so $g$ strictly decreases from $0$.
Thus $g(t)\le0$ for all $t\ge-1$.

For (2), on $[-1,0]$ we have $\phi''(t)=1/(1+t)\ge1$, hence
$\phi(t)\ge t^2/2\ge\frac{\log R}{2R}t^2$ since $\log R\le R$.  On $(0,R-1]$,
set $r(t)=\phi(t)/t^2$.  Then
$t^3r'(t)=t\log(1+t)-2\phi(t)\le0$ because
$(2+t)\log(1+t)-2t\ge0$ (it vanishes at $0$ and has derivative
$\log(1+t)-1+1/(1+t)\ge0$).  Thus $r$ is decreasing on $(0,\infty)$, and on
$(0,R-1]$ is at least
$$r(R-1)=\frac{R\log R-(R-1)}{(R-1)^2}.$$
The elementary inequality $2R(R\log R-R+1)\ge(R-1)^2\log R$, equivalently
$(R^2+2R-1)\log R\ge2R(R-1)$, holds for $R\ge1$: the difference vanishes at
$R=1$, its derivative $(2R+2)\log R-3R+4-1/R$ vanishes at $1$, and its second
derivative $2\log R-1+2/R+1/R^2$ is positive at $1$ with derivative
$2(R^2-R-1)/R^3$ changing sign once.  Hence $r(t)\ge\log R/(2R)$ on
$(0,R-1]$, proving (2.3). $\square$

We apply Lemma 2.1 to $q_w(\cdot)=\Pr(W_r=w\mid Z_r=\cdot)$ and $p=p_Z$.
Since $r_w(u)=\Pr(W_r=w\mid U=u)/p_W(w)\ge0$ and $\Pr(W_r=w\mid U=u)\le1$,
$$0\le r_w(u)\le\frac{1}{p_W(w)},\qquad
  0\le\frac{q_w(z)}{p_Z(z)}=(Tr_w)(z)\le\frac{1}{p_W(w)}. \tag{2.4}$$
Thus Lemma 2.1(2) applies with $R=1/p_W(w)$ (the case $p_W(w)=1$ is
trivial) and gives, for every occurring $w$,
$$D_{\mathrm{KL}}(q_w\|p_Z)\ge
   \frac{p_W(w)\log(1/p_W(w))}{2}\chi^2(q_w\|p_Z), \tag{2.5}$$
and in particular $D_{\mathrm{KL}}(q_w\|p_Z)\ge\frac{p_W(w)}{2}
\chi^2(q_w\|p_Z)$.

---

## 3. Quantitative near-kernel / pencil stability (main finite theorem)

Let $T:L^2(\pi_U)\to L^2(\pi_Z)$ be the contraction (1.5), with inner
products
$$\|f\|_U^2=\sum_{u\in\mathcal U}\pi_U(u)f(u)^2,\qquad
  \|g\|_Z^2=\sum_{z\in\mathcal P_r}\frac{n_z}{N}g(z)^2.$$
Let
$$\ker T=\ker\mathcal N_r=\{f:\sum_{u\in\mathcal U(z)}f(u)=0\ \forall z\},\qquad
\Pi_r:= \text{orthogonal projection onto }\ker T\text{ in }L^2(\pi_U),$$
and let $\sigma_+(r)>0$ be the smallest **nonzero** singular value of $T$:
$$\sigma_+(r):=\min\Big\{\frac{\|Tf\|_Z}{\|f\|_U}:\ f\in(\ker T)^\perp,\ f\ne0\Big\}. \tag{3.1}$$
Since $T\mathbf1=\mathbf1$, the range is nonzero and $(\ker T)^\perp\ne\{0\}$;
the finite-dimensional minimum exists and is positive.

Define the **weighted balance defects**
$$\mathcal Q_r:=\sum_{w:\,p_W(w)>0}p_W(w)^2\,
   \bigl\|(I-\Pi_r)(r_w-1)\bigr\|_{L^2(\pi_U)}^2, \tag{3.2}$$
$$\mathcal Q_r^{\log}:=\sum_{w:\,p_W(w)>0}p_W(w)^2
   \log\frac1{p_W(w)}
   \bigl\|(I-\Pi_r)(r_w-1)\bigr\|_{L^2(\pi_U)}^2. \tag{3.2b}$$
Here $r_w$ is defined on all $\mathcal U$ by (1.2) (zero off its legal
support), and $\Pi_r$ is taken in $L^2(\pi_U)$.

**Theorem 3.1 (quantitative near-kernel/pencil stability).**  On every finite
direction-unique rational graph with the genuine chain of Section 1, for
every admissible $(s,v,u,c,r)$,
$$\boxed{\qquad
K_r=I(Z_r;W_r)\ \ge\ \frac{\sigma_+(r)^2}{2}\ \mathcal Q_r^{\log}.
\qquad} \tag{3.3}$$
Since all log weights are nonnegative, (3.3) implies
$K_r\ge\frac{\sigma_+(r)^2}{2}\mathcal Q_r$.  Moreover
$\mathcal Q_r=0$ if and only if $K_r=0$ if and only if the exact pencil
balance (1.6) holds.  All constants are universal; no asymptotic, height or
cap assumption enters (3.3).

**Proof.**  For each occurring $w$, put $\rho_w:=r_w-1$ and write its
orthogonal decomposition $\rho_w=\rho_w^{\ker}+\rho_w^{\perp}$ with
$\rho_w^\perp=(I-\Pi_r)\rho_w$.  Since $T\rho_w^{\ker}=0$ and
$\rho_w^\perp\in(\ker T)^\perp$, (3.1) gives
$$\|(I-\Pi_r)\rho_w\|_U^2\le \frac{1}{\sigma_+(r)^2}\|T\rho_w\|_Z^2.$$
By (1.4),
$$\|T\rho_w\|_Z^2=\sum_z p_Z(z)\left(\frac{q_w(z)}{p_Z(z)}-1\right)^2
   =\chi^2(q_w\|p_Z).$$
Using (2.5),
$$p_W(w)^2\log\frac1{p_W(w)}\|(I-\Pi_r)\rho_w\|_U^2
 \le \frac{p_W(w)^2\log(1/p_W(w))}{\sigma_+(r)^2}\chi^2(q_w\|p_Z)
 \le \frac{2p_W(w)}{\sigma_+(r)^2}D_{\mathrm{KL}}(q_w\|p_Z).$$
Summing over occurring $w$ and using
$I(Z_r;W_r)=\sum_w p_W(w)D_{\mathrm{KL}}(q_w\|p_Z)$ proves (3.3).

For the equivalence: if $K_r=0$, then $q_w=p_Z$ for every occurring $w$, so
$T\rho_w=0$ and $\rho_w^\perp=0$, hence $\mathcal Q_r=0$.  Conversely if
$\mathcal Q_r=0$, every $\rho_w^\perp=0$, so $T\rho_w=0$ for all occurring
$w$, so $q_w=p_Z$ for all $w$, which is $Z_r\perp W_r$ and $K_r=0$. $\square$

**Remark 3.2 (why the kernel projection and the log weights are needed).**
Without $(I-\Pi_r)$, (3.3) is false: on the matched-$s$-pencil rational
family (Round-11 Proposition 10, exact finite control in `verify_m2.py`),
$K_r=0$ while $\ker\mathcal N_r\ne\{0\}$ and $\|r_w-1\|_U^2>0$ for many $w$.
The weights $p_W(w)^2\log(1/p_W(w))$ come from the sharp ratio bound (2.5);
the theorem is a statement about the weighted, non-kernel part of the
W-posterior likelihoods, not about total-variation distance.  In particular
it does not imply any uniform bound on $K_r$ without spectral/geometric
control of $\Pi_r$.

**Lemma 3.3 (exact maximum-atom bound; normalized margin under Sat).**
For every occurring $w$,
$$p_W(w)\le\frac{|P_s(G)|}{N}. \tag{3.4}$$
Indeed, by (1.2) and the chain law,
$\Pr(U=u,W_r=w)=\mathbf1_{\{D_u\in\Lambda_u\}}/(N\deg_v(V_{D_u}))$
where $D_u=(w-u)/\lambda_r$; summing over the at most $|P_s(G)|$ values of
$u$ gives (3.4).  Under $\mathrm{Sat}(h)$, $|P_s(G)|=M^{1+o(1)}$ and
$N=M^{h+o(1)}$, so $p_W(w)\le M^{1-h+o(1)}$ and, for every occurring $w$,
$$\log\frac1{p_W(w)}\ge(h-1)\log M-o(\log M). \tag{3.5}$$
Combining (3.3), (3.5) and the definition of $\mathcal Q_r$ gives
$$\boxed{\qquad
K_r\ \ge\ \frac{\sigma_+(r)^2}{2}(h-1)\log M\,(1-o(1))\,\mathcal Q_r.
\qquad} \tag{3.6}$$
Thus under $\mathrm{Sat}(h)$ the weighted non-kernel chi-square defect
$\sigma_+(r)^2\mathcal Q_r$ is controlled by
$2K_r/((h-1)\log M)$ with a universal constant; this is the normalized
quantitative near-kernel margin.

---

## 4. Normalized consequences and an exactly covered spectral regime

Under $\mathrm{Sat}(h)$ we have the Round-11 old bounds
$$\frac{H(Z_r)}{\log M}\le1+o(1),\qquad
  \frac{H(W_r)}{\log M}\le z_0(h)+o(1),\quad z_0(h)=\frac1{h-1}, \tag{4.1}$$
and the target is
$$\frac{H(Z_r,W_r)}{\log M}\le\Sigma(h):=h+\frac{2h-2}{h}. \tag{4.2}$$
Since $H(Z_r,W_r)=H(Z_r)+H(W_r)-K_r$, (4.2) is equivalent to
$K_r\ge H(Z_r)+H(W_r)-\Sigma(h)\log M$.

Define, when $I(U;W_r)>0$ (which holds whenever $K_r$ is small under a
violation), the **normalized spectral stability ratio**
$$\widetilde\Lambda_r:=\frac{(h-1)\log M\,\sigma_+(r)^2\,\mathcal Q_r}
 {2\,I(U;W_r)}. \tag{4.3}$$
By (3.6), under $\mathrm{Sat}(h)$ we have the finite normalized inequality
$$K_r\ \ge\ (1-o(1))\,\widetilde\Lambda_r\,I(U;W_r). \tag{4.4}$$
(Without the Sat cap, Theorem 3.1 gives the exact finite inequality
$K_r\ge\Lambda_r I(U;W_r)$ with
$\Lambda_r:=\sigma_+^2\mathcal Q_r/(2I(U;W_r))$; the factor
$(h-1)\log M$ in (4.3) is the normalized sharpening from (3.6).)

### 4.1 General $h\in[3/2,\alpha)$ threshold

Put
$$\delta(h):=1+\frac1{h-1}-\Sigma(h)
          =-\frac{h^3-4h+2}{h(h-1)},\qquad
  I_{\min}(h):=\Sigma(h)-1-(2h-2)=3-h-\frac2h=\frac{(h-1)(2-h)}{h}.$$
(At $h=5/3$: $\Sigma=37/15$, $\delta=1/30$, $I_{\min}=2/15$; for
$h\in[3/2,\alpha)$, where $\alpha$ is the root of $h^3-4h+2=0$, one has
$\delta(h)>0$.)  If (4.2) fails, then from (4.1)
$$K_r<\delta(h)\log M+o(\log M),\qquad
  I(U;W_r)=H(W_r)-H(W_r\mid U)>I_{\min}(h)\log M+o(\log M). \tag{4.5}$$
(Indeed $x_r\le1+o(1)$ and $z_r>\Sigma(h)-1+K_r/\log M\ge\Sigma(h)-1$; then
use (1.8).)

**Corollary 4.1 (covered spectral regime).**  Fix $h\in[3/2,\alpha)$ (for
$1<h<3/2$ the Round-8 restriction $h\ge3/2$ makes the $\mathrm{Sat}(h)$
premise set empty).  Along a sequence satisfying all $\mathrm{Sat}(h)$
premises, if for every available $r$ of the required roster
$$\liminf\ \widetilde\Lambda_r\ \ge\ \Lambda_{\mathrm{crit}}(h)+\varepsilon,\qquad
 \Lambda_{\mathrm{crit}}(h):=\frac{\delta(h)}{I_{\min}(h)}
 =\frac{h\,\delta(h)}{(h-1)(2-h)}, \tag{4.6}$$
for some fixed $\varepsilon>0$, then (4.2) holds uniformly:
$$H(Z_r,W_r)/\log M\le h+\frac{2h-2}{h}+o(1).$$
At $h=5/3$ this threshold is $\Lambda_{\mathrm{crit}}=1/4$: any sequence
with $\inf_r\widetilde\Lambda_r\ge1/4+\varepsilon$ satisfies the exact
target $H(Z_r,W_r)/\log M\le37/15+o(1)$ (the missing combined slack $1/30$
is paid in full).

**Proof.**  If (4.2) failed on a subsequence, (4.5) gives
$K_r<\delta(h)\log M+o(\log M)$ and
$I(U;W_r)>I_{\min}(h)\log M+o(\log M)$.  On the other hand (4.4) and (4.6)
give
$K_r\ge(1-o(1))\widetilde\Lambda_r I(U;W_r)
 \ge(\Lambda_{\mathrm{crit}}+\varepsilon)I_{\min}\log M(1-o(1))
 \ge\delta(h)\log M+\varepsilon I_{\min}\log M(1-o(1))$,
a contradiction. $\square$

### 4.2 The $h=5/3$ constant normalized bound for any adverse sequence

Combining (3.6) with a hypothetical violation at $h=5/3$ gives the following
**strict quantitative reconstruction** of the surviving adverse regime.

**Corollary 4.2.**  At $h=5/3$, any sequence satisfying all $\mathrm{Sat}(h)$
premises that violates the target on a subsequence must have, for at least
one available $r$ on that subsequence,
$$\boxed{\quad
\sigma_+(r)^2\,\mathcal Q_r\ <\ \frac{1}{10}+o(1),
\qquad
I(U;W_r)>\frac{2}{15}\log M+o(\log M),
\quad} \tag{4.7}$$
and equivalently $\widetilde\Lambda_r<1/4+o(1)$.  In particular the
$p_W^2$-weighted non-kernel chi-square defect $\sigma_+(r)^2\mathcal Q_r$ is
bounded by an **absolute constant** $1/10+o(1)$ (no $\log M$ growth), while
the full W-information $I(U;W_r)$ diverges like $(2/15)\log M$; the
kernel/approximate-kernel of $\mathcal N_r$ must carry almost all of it at
the exponential likelihood-ratio scale.

**Proof.**  A violation at $h=5/3$ gives
$K_r<(\log M)/30+o(\log M)$ and
$I(U;W_r)>(2/15)\log M+o(\log M)$ by (4.5).  From (3.6) with $h-1=2/3$,
$\sigma_+^2\mathcal Q_r\le 2K_r/((2/3)\log M)+o(1)<1/10+o(1)$.  The
equivalence with $\widetilde\Lambda_r<1/4$ follows from
$\widetilde\Lambda_r=(2/3)\log M\,\sigma_+^2\mathcal Q_r/(2I(U;W_r))$.
$\square$

**Why this is nonredundant and strictly narrower than exact rigidity.**
Round 11's exact theorem says only that $K_r=0$ forces
$T(r_w-1)=0$ for all $w$, with no quantitative statement for
$0<K_r<(\log M)/30$.  Corollary 4.2 controls the **orthogonal distance to
the kernel** of the W-posterior likelihoods in weighted $L^2$ with an
explicit bound $\sigma_+^2\mathcal Q_r<1/10+o(1)$ that survives
normalization as a constant, and simultaneously keeps the genuine
$W$-information $I(U;W_r)>(2/15)\log M$.  Any future closure must either
prove a constant lower bound $\sigma_+^2\mathcal Q_r\ge1/10-o(1)$ from the
legal middle, direction-uniqueness, outer-cap and fresh-$q$ geometry, or
exhibit a full-premise sequence meeting (4.7).  Mere entropy identities
cannot decide (4.7), because $\mathcal Q_r$ and $\sigma_+(r)$ are
pencil-incidence geometric quantities, and the abstract old-cap law is
compatible with small $K_r$.

### 4.3 Exact finite non-vacuity controls

`verify_m2.py` checks, with exact rational data, the four-line genuine
direction-unique rational chain
$$G=\{(6,9),(8,8),(2,10),(-3,-2)\},\quad
(s,v,u,r,c)=(0,1,2,3,1).$$
Here $N=4$, $\ker\mathcal N_r$ is one-dimensional, $T$ is an exact isometry
on $(\ker T)^\perp$ (so $\sigma_+=1$ exactly, checked rationally),
$\mathcal Q_r=5/8$ exactly, $\mathcal Q_r^{\log}=\log2$ (equivalently
$0.69314718\ldots$), $I(U;W_r)=1.0397207708\ldots$ nats, and
$$\Lambda_r=\frac{5/8}{2I(U;W_r)}=0.3005614668\ldots>\frac14.$$
For orientation only (not a Sat claim), at formal $h=5/3$ and $M=4$ the
normalized ratio (4.3) is $\widetilde\Lambda_r=5/18=0.2777\ldots>1/4$.
This finite witness shows that the spectral functionals are non-vacuous; it
is **not** a $\mathrm{Sat}(h)$ realization.  The matched-pencil family
supplies the opposite exact control: $K_r=0$, $\mathcal Q_r=0$,
$\ker\mathcal N_r\ne\{0\}$.

---

## 5. Exact controls, hostile countermodel, and guard audit

All controls are deterministic and replayable by
`python3 verify_m2.py` (exact Fractions for graph/probability data; SymPy
40-digit logarithms for printed entropy diagnostics); output is in
`verification.out`.

1. **Genuine chain and legal middle support.**  Walk mass (1.1), all
   recoveries $(U,Z,Y)\mapsto(A,B,C)$, $(U,W)\mapsto(B,C)$,
   $(W,Y)\mapsto Z$, and the exact $\Lambda_U$ size identity
   $|\Lambda_u|=\sum_{B\ni u}\deg_v(V_B)$ are checked on all walks of every
   control graph.  The Round-11/m13 correction for $T_r$ is used:
   $T_r=\frac1N\sum_o1/\min_{\xi\in o}(\deg_s\deg_v)$ (not max product).
2. **Exact balance equivalence.**  On every control graph, exact rational
   independence $Z_r\perp W_r$ agrees with exact vanishing of all
   row-averages $T(r_w-1)(z)$; both `max_balance_dev=0` and
   `independent_ZW=True` occur on the matched-pencil control, and both fail
   on the non-independent controls.
3. **Divergence inequalities.**  On every occurring $w$ of the 4-line and
   7-line controls, $\chi^2-D_{\mathrm{KL}}\ge0$ and
   $D_{\mathrm{KL}}-(p_W/2)\chi^2\ge0$ (strictly positive margins; see
   `verification.out`).
4. **QNS and log-QNS replay.**  220 deterministic random rational chains:
   both $K_{\mathrm{nats}}\ge(\sigma_+^2/2)\mathcal Q_r$ and
   $K_{\mathrm{nats}}\ge(\sigma_+^2/2)\mathcal Q_r^{\log}$ hold in every
   case; minimum slacks $0.505647\ldots$ and $0.519860\ldots$; 36 graphs have
   nontrivial kernel and $\mathcal Q_r>0$.  The matched-pencil and 4-line
   exact controls are also included.
5. **Hostile control to a naive stability inequality.**  On the Cartesian
   product of the matched-pencil rational chain (5 pencils, 4 rows) with the
   3-line rational chain $\{(5,-5),(-1,-3),(1,-4)\}$ (genuine
   direction-unique rational graph in two dimensions; the product law is the
   product of genuine chains), one has
   $K=0.174416048$, $I(U;Z)=0.636514168$, $I(U;W)=1.105879805$,
   $H(U)=2.708050201$, so
   $$K<\frac{I(U;Z)I(U;W)}{H(U)}
   \quad\text{(ratio }0.671007154<1\text{)}.$$
   Thus no universal multiplicative lower bound of that form holds on the
   exact source class; any bound must keep either the pencil kernel or the
   $W$-weighting explicitly, as Theorem 3.1 does.
6. **$T_r$ hierarchy and $\mathbb E\mathcal C$.**  On the controls,
   $$T_r^2\le\mathbb E\mathcal C_{O_r}\le T_r\le T_r^{(J)},\qquad
     \frac14\mathbb E[1/L_{O,J}]\le T_r^{(J)}\le4\mathbb E[1/L_{O,J}]$$
   hold exactly (rational arithmetic); both middle-degree bins are retained
   in $T_r^{(J)}$.  The strict inequality $T_r\le T_r^{(J)}$ is preserved in
   the proper direction; no output-only or unweighted-collision replacement
   is used.
7. **Normalization/guards.**  Unnormalized bits/nats and normalized
   $/\log M$ exponents are kept separate.  The proof uses $r\notin\{s,u\}$,
   $c\ne0$, $D\ne D'$ at $r\ne u$ (never the false $r=u$ collision), no
   shift-sign identity, no false Round-10 forms, and no finite-trend or
   bounded-search claim as an asymptotic result.  Finite controls are
   labelled diagnostics/non-vacuity only.

## 6. What is not proved / remaining exact obligation

* No proof of the uniform joint cap on the full original source and no
  full-premise adverse sequence.
* Corollary 4.1 proves the cap only on the exactly covered spectral regime
  (4.6); Corollary 4.2 isolates, without claiming exclusion, the precise
  quantitative near-kernel alternative (4.7) that any adverse sequence must
  satisfy at $h=5/3$.
* Excluding (4.7) from the legal middle support, direction uniqueness,
  moving heights, outer caps and fresh global $q$-maximality is the remaining
  geometric step.  Exact $K_r=0$ rigidity alone does not do it; neither does
  any entropy-only inequality, the abstract old-cap law, or a finite control.
* Davis lifting/interpolation, Green–Ruzsa AP-cover transport and fixed-$k$
  exponents tending to $1$ remain separate and are not touched here.
