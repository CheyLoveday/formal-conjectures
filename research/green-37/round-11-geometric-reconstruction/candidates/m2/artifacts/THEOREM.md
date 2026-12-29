# Dyadic effective-fibre reconstruction, dispersion strictness, and same-J controls

Member **m2 (Flash 2, dyadic/adverse-fibre controls)**, swarm `smy7zdvbv`,
direction `d6`.  Status: **scoped exact theorem and controls, not Green-37
closure and not a full-premise adverse sequence.**

All statements below concern the exact finite direction-unique rational graph
and the genuine sampled chain of the Round-11 card.  Entropies are written in
bits unless explicitly normalized by $\log_2 M$.  The only dependency leaves
are the definitions and recoveries displayed in Section 1, the genuine
sampled-walk law, and elementary entropy facts ($H\ge H_\infty$, $H\ge H_2$,
Jensen, subadditivity, strict convexity of $2^{-x}$).  Nothing in this note
uses a false Round-10 identity, an output-only model, an abstract entropy
assignment, a finite-field lift, or a capped graph.

---

## 1. Source objects, exact mass, recoveries

Let $G$ be a finite graph of lines $g=(a,d)$ with pairwise distinct directions
$d$, in a rational vector space, $N=|G|$.  Write
$P_t(g)=a+td$.  Fix $s\ne v$ and sample the genuine three-line chain:
$B$ is uniform on $G$; conditionally on $B$, $A$ and $C$ are independent and
uniform in the $P_s(B)$- and $P_v(B)$-fibres respectively.  Put

$$
U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),
$$
$$
X=P_u(A),\quad Y=X+cD,\quad Z_r=P_r(A),\quad
W_r=U+\lambda_r D,\quad
\lambda_r=c\frac{r-s}{r-u},
$$
with $c\ne0$ and $r\notin\{s,u\}$.  Let $O_r=(Z_r,Y)$ and let
$\Xi=(A,B,C)$ be the sampled walk.  Direction uniqueness makes $D\leftrightarrow C$.

For a legal walk $\xi=(A,B,C)$, set
$d_s(\xi)=\deg_s(P_s(B_\xi))\ge1$ and
$d_v(\xi)=\deg_v(P_v(B_\xi))\ge1$.  The genuine walk mass is

$$
\Pr(\xi)=\frac1{N\,d_s(\xi)d_v(\xi)}. \tag{1.1}
$$

The following exact maps are used only in their displayed direction and are
also checked in `work/dyadic_controls.py` on every walk of the finite
controls: any two distinct projections among $U,X,Z_r$ recover $A$; $(U,V)$
recovers $B$ and $D$ recovers $C$; $(A,Y)$ recovers $D$, then $C$, then $B$;
$(U,W_r)\leftrightarrow(U,D)$ recovers $(B,C)$; and with
$\alpha_r=(u-s)/(r-s)$, $\beta_r=(r-u)/(r-s)$ both nonzero,
$X=\alpha_r Z_r+\beta_r U$ and $Y=\alpha_r Z_r+\beta_r W_r$, so
$(Z_r,W_r)\leftrightarrow(Z_r,Y)$ and $(W_r,Y)\mapsto Z_r$.  In particular
$(U,O_r)$ recovers the full walk and

$$
H(\Xi\mid O_r=o)=H(U\mid O_r=o). \tag{1.2}
$$

No off-diagonal assertion $D\ne D'$ is made at $r=u$; throughout $r\ne u$.

---

## 2. Dyadic fibres and the dyadic effective-fibre count

For a walk $\xi$ define its dyadic endpoint-degree bin pair

$$
J(\xi)=\bigl(\lfloor\log_2 d_s(\xi)\rfloor,\,
             \lfloor\log_2 d_v(\xi)\rfloor\bigr)=:(j_s,j_v), \qquad
j(\xi):=j_s+j_v .
$$

For an occurring output $o$ of $O_r$ and a bin pair $j=(j_s,j_v)$, put

$$
L_{o,j}:=\#\{\xi:O_r(\xi)=o,\ J(\xi)=j\},\qquad
L_o:=\sum_j L_{o,j}=\#\{\xi:O_r(\xi)=o\}\ge1,
$$
$$
Z_o:=\sum_{\xi:O_r(\xi)=o}\frac1{d_s(\xi)d_v(\xi)}=N\Pr(O_r=o)>0,
\qquad
\pi_o(\xi):=\frac1{Z_o\,d_s(\xi)d_v(\xi)} .
$$

Let

$$
j^*(o):=\min\{j(\xi):\xi\in O_r^{-1}(o)\},\qquad
\theta_\xi:=\frac{2^{j(\xi)}}{d_s(\xi)d_v(\xi)} .
$$

Since $2^{j_s}\le d_s<2^{j_s+1}$ and $2^{j_v}\le d_v<2^{j_v+1}$,

$$
\frac14<\theta_\xi\le1. \tag{2.1}
$$

Define the **dyadic effective-fibre count**

$$
N_o:=Z_o\,2^{j^*(o)}
   =\sum_{\xi\in O_r^{-1}(o)}\theta_\xi\,2^{-(j(\xi)-j^*(o))}. \tag{2.2}
$$

Then $\frac14<N_o\le L_o$ (the lower bound comes from a walk with
$j(\xi)=j^*(o)$; the upper from $\theta_\xi\le1$ and
$2^{-(j-j^*)}\le1$).

**Lemma 2.1 (exact dyadic fibre bounds).** For every occurring output $o$:

1. Let $a_o:=\max_\xi\pi_o(\xi)$.  Then
   $$
   \frac1{4N_o}<a_o\le\frac1{N_o},\qquad
   a_o=\frac{\Theta_o}{N_o},\quad
   \Theta_o:=\max_{\xi\in O_r^{-1}(o)}\theta_\xi 2^{-(j(\xi)-j^*(o))}\in(1/4,1].
   $$
2. The posterior collision $C_o:=\sum_\xi\pi_o(\xi)^2$ satisfies
   $$a_o^2\le C_o\le a_o,\qquad \frac1{16N_o^2}< C_o\le\frac1{N_o}.$$
3. The conditional entropy $H_o:=H(\Xi\mid O_r=o)=H(U\mid O_r=o)$ is exactly
   $$
   H_o=\log_2 N_o+S_o+R_o, \tag{2.3}
   $$
   where
   $$
   S_o:=\mathbb E_{\pi_o}\bigl[j(\xi)-j^*(o)\bigr]\ge0,\qquad
   R_o:=\mathbb E_{\pi_o}\bigl[\log_2(1/\theta_\xi)\bigr]\in[0,2].
   $$
   Consequently $\log_2 N_o\le H_o\le\log_2 N_o+2\lfloor\log_2 N\rfloor+2$.
4. For each bin $j$ with $L_{o,j}>0$, put
   $\Theta_{o,j}:=\max_{\xi\in(o,j)}\theta_\xi\in(1/4,1]$.  Then the
   same-J maximum atom and mass are
   $$
   \max_{\xi\in(o,j)}\pi_o(\xi)
   =\frac{2^{-(j-j^*(o))}\Theta_{o,j}}{N_o}
   \in\left(\frac{2^{-(j-j^*(o))}}{4N_o},\,
             \frac{2^{-(j-j^*(o))}}{N_o}\right],
   $$
   $$
   \Pr(O_r=o,J=j)=\frac{Z_{o,j}}N,\qquad
   Z_{o,j}:=\sum_{\xi\in(o,j)}\frac1{d_s(\xi)d_v(\xi)}
   \in\left(\frac{L_{o,j}2^{-j}}4,\,
              L_{o,j}2^{-j}\right].
   $$


**Proof.** Write $w_\xi=1/(d_sd_v)=\theta_\xi2^{-j(\xi)}$. Then
$Z_o=2^{-j^*}N_o$ and
$\max_\xi w_\xi=2^{-j^*}\Theta_o$, proving 1. Item 2 follows from
$\sum\pi^2\le\max\pi$ and $\sum\pi^2\ge(\max\pi)^2$.  For 3,
$$
H_o=-\sum_\xi\pi_o(\xi)\log_2\pi_o(\xi)
   =\log_2 Z_o+\sum_\xi\pi_o(\xi)\log_2\frac1{w_\xi}
   =\log_2 N_o+\mathbb E_{\pi_o}[j(\xi)-j^*]+\mathbb E_{\pi_o}\log_2\frac1{\theta_\xi},
$$
using $\log_2(1/w_\xi)=j(\xi)+\log_2(1/\theta_\xi)$, and (2.1) gives
$0\le\log_2(1/\theta_\xi)<2$.  Item 4 repeats the computation inside one
bin, noting that $2^{j(\xi)}=2^j$ is constant there. $\square$

Thus the Shannon entropy of an output posterior exceeds its min-entropy by
exactly the posterior expected dyadic bin spread $S_o$ plus the within-bin
term $R_o\in[0,2]$.  A posterior can have $H_o$ large while its maximum atom
stays $N_o^{-1}$ (up to a factor $4$) only when $S_o$ is large.  This is the
precise dyadic sense in which an **adverse fibre** concentrates on a
low-degree bin while spreading entropy over higher bins.

---

## 3. Exact weighted incidence, same-J weights and the corrected polarity

For an occurring output $o$,
$$
\Pr(O_r=o)\max_{\xi\in O_r^{-1}(o)}\pi_o(\xi)
 =\max_{\xi\in O_r^{-1}(o)}\Pr(\xi)
 =\frac1N\max_{\xi\in O_r^{-1}(o)}\frac1{d_s(\xi)d_v(\xi)}
 =\frac{2^{-j^*(o)}\Theta_o}{N}. \tag{3.1}
$$

Define the two weighted incidences
$$
T_r:=\sum_o\Pr(O_r=o)\max_\xi\pi_o(\xi)
   =\frac1N\sum_o\max_{\xi\in o}\frac1{d_sd_v}, \tag{3.2}
$$
$$
T_r^{(J)}:=\sum_{o,j}\Pr(O_r=o,J=j)\,
   \max_{\xi:O_r(\xi)=o,\,J(\xi)=j}\pi_{o,J=j}(\xi)
   =\frac1N\sum_{o,j}\max_{\xi\in(o,j)}\frac1{d_sd_v}. \tag{3.3}
$$

Here $\pi_{o,J=j}$ is the genuine posterior conditioned on $(O_r,J)=(o,j)$.

**Lemma 3.1 (same-J polarity and comparability).**
1. For every output $o$,
   $$\max_{\xi\in o}\frac1{d_sd_v}
     \le\sum_{j:L_{o,j}>0}\max_{\xi\in(o,j)}\frac1{d_sd_v}.$$
   Hence $T_r\le T_r^{(J)}$, with equality if and only if every occurring
   output meets exactly one dyadic bin pair.
2. Let $B:=1+\lfloor\log_2 N\rfloor$ (so each coordinate has at most $B$
   dyadic values and there are at most $B^2$ bin pairs).  Then
   $$
   T_r\le T_r^{(J)}\le B^2\,T_r. \tag{3.4}
   $$
3. With $L_{O,J}$ the random variable $(o,j)\mapsto L_{o,j}$ under the
   genuine joint law of $(O_r,J)$,
   $$
   \mathbb E\!\left[\frac1{L_{O,J}}\right]
   =\sum_{o,j}\frac{\Pr(O_r=o,J=j)}{L_{o,j}}
   $$
   satisfies
   $$
   \frac14\,\mathbb E\!\left[\frac1{L_{O,J}}\right]
   \le T_r^{(J)}\le
   4\,\mathbb E\!\left[\frac1{L_{O,J}}\right]. \tag{3.5}
   $$
   Consequently
   $$
   \frac{1}{4B^2}\,\mathbb E\!\left[\frac1{L_{O,J}}\right]
   \le T_r\le
   4\,\mathbb E\!\left[\frac1{L_{O,J}}\right]. \tag{3.6}
   $$
4. For every occurring $(o,j)$,
   $$
   \frac14\le
   \frac{\frac1N\max_{\xi\in(o,j)}\frac1{d_sd_v}}
        {\Pr(O_r=o,J=j)/L_{o,j}}
   \le4 . \tag{3.7}
   $$

**Proof.** Item 1 is immediate since a maximum over a union is at most the
sum of the per-bin maxima, and the reverse inequality holds iff one summand
is present per output.  For item 2, each output has at most $B^2$ nonzero
bins.  Item 3 follows from Lemma 2.1(4): for one bin,
$Z_{o,j}\in(L_{o,j}2^{-j}/4,L_{o,j}2^{-j}]$ and
$\max w_\xi\in(2^{-j}/4,2^{-j}]$, hence
$\Pr(o,j)/L_{o,j}=Z_{o,j}/(NL_{o,j})$ and
$m_{o,j}=(1/N)\max w_\xi$ satisfy
$\frac14\le m_{o,j}/(\Pr(o,j)/L_{o,j})\le4$; summing gives (3.5) and (3.6)
follows from (3.4). $\square$

**Guard (corrected same-J direction).**  The inequality is
$T_r\le T_r^{(J)}$, not $T_r^{(J)}\le T_r$: summing per-bin maxima over
several bins counts mass that the single maximum over the union suppresses.
The factor is at most $B^2=O((\log N)^2)=M^{o(1)}$, so the two quantities are
exponent-equivalent, but the direction matters for any claimed monotonicity.
An exact rational countermodel is recorded in Section 6.

**Corollary 3.2 (what the max-atom route must prove).**  Under
$N=M^{h+o(1)}$, the sufficient bound $T_r\le M^{-R(h)+o(1)}$ is, up to
$M^{o(1)}$ factors, equivalent to
$$
\mathbb E\!\left[\frac1{L_{O_r,J}}\right]\le M^{-R(h)+o(1)}. \tag{3.8}
$$
It is strictly stronger than the entropy target; Section 4 isolates the
exact gap.

**Lemma 3.3 (harmonic effective fibre).**  With $N_o$ from (2.2),
$$
\mathbb E\!\left[\frac1{N_{O_r}}\right]
 =\sum_o\Pr(O_r=o)\frac1{N_o}
 =\frac1N\sum_o2^{-j^*(o)},\qquad
T_r\le\mathbb E\!\left[\frac1{N_{O_r}}\right]<4T_r. \tag{3.9}
$$
Hence the max-atom route $T_r\le M^{-R+o(1)}$ is equivalent up to the
constant $4$ to the harmonic dyadic effective-fibre bound
$\mathbb E[1/N_{O_r}]\le M^{-R+o(1)}$.

**Proof.** By (3.1),
$T_r=\sum_o\Pr(o)\Theta_o/N_o$ with $\Theta_o\in(1/4,1]$, while
$\Pr(o)/N_o=(Z_o/N)/N_o=2^{-j^*(o)}/N$ by (2.2).  Summing gives (3.9).
$\square$

---

## 4. Entropy equivalence and the dispersion hierarchy

Put
$$
w_r:=H(U\mid O_r)=H(\Xi\mid O_r)\quad\text{(unnormalized bits)},\qquad
J\; \text{the dyadic bin map.}
$$

**Lemma 4.1 (exact chain identity and dyadic sandwich).**

1. Exactly,
   $$
   w_r=H(\Xi)-H(O_r)=\log_2 N+\mathbb E_{\xi}\bigl[\log_2(d_s(\xi)d_v(\xi))\bigr]-H(O_r). \tag{4.1}
   $$
2. Pointwise on each occurring output, $H_o=\log_2 N_o+S_o+R_o$ with
   $S_o\ge0$, $R_o\in[0,2]$.
3. The Round-6 dyadic sandwich holds exactly:
   $$
   \mathbb E_{\xi}\bigl[\log_2 L_{O_r,J(\xi)}\bigr]-2
   \le w_r\le
   \mathbb E_{\xi}\bigl[\log_2 L_{O_r,J(\xi)}\bigr]+H(J\mid O_r)
   \le\mathbb E_{\xi}\bigl[\log_2 L_{O_r,J(\xi)}\bigr]+2\log_2 B. \tag{4.2}
   $$
4. If $N=M^{h+o(1)}$ (so $\log_2 B=O(\log\log M)$), then
   $$
   \frac{w_r}{\log_2 M}
   =\frac{\mathbb E\log_2 L_{O_r,J}}{\log_2 M}+o(1). \tag{4.3}
   $$
   In particular the exact joint/reverse target is equivalent to
   $$
   \mathbb E\log_2 L_{O_r,J}\ge R(h)\log_2 M-o(\log_2 M),
   \qquad R(h)=\frac{2(h-1)^2}{h}. \tag{4.4}
   $$

**Proof.** 4.1 follows from the chain rule and the exact law: $H(\Xi)=\log_2N
+\mathbb E_B\log_2\deg_s(P_s(B))+\mathbb E_B\log_2\deg_v(P_v(B))$.  Item 2
is Lemma 2.1(3).  For (4.2), inside a bin $j$ the posterior weights satisfy
$1/L_{o,j}\le\max\pi\le4/L_{o,j}$ and hence
$\log_2 L_{o,j}-2\le H(\pi_{o,j})\le\log_2L_{o,j}$.  Conditioning the chain
rule for $\Xi$ on $O_r$ and then on $J$ gives (4.2).  Item 4 follows since
$H(J\mid O_r)\le H(J)\le\log_2(B^2)$ and $\log_2B/\log_2M\to0$ when
$N=M^{h+o(1)}$. $\square$

### Dispersion hierarchy

Let $a_o=\max_\xi\pi_o(\xi)$, $C_o=\sum_\xi\pi_o(\xi)^2$, and
$\mathbb E C:=\sum_o\Pr(O_r=o)C_o$.

**Lemma 4.2 (three sufficient bounds and exact convexity gap).**

1. Pointwise $2^{-H_o}\le a_o\le1$, and $C_o\le a_o$,
   $C_o\ge a_o^2\ge2^{-2H_o}$, $C_o\ge2^{-H_o}$.
2. Therefore
   $$
   2^{-w_r}\ \le\ \mathbb E C\ \le\ T_r,\qquad
   T_r^2\ \le\ \mathbb E C\ \le\ T_r,\qquad
   2^{-2w_r}\le T_r^2\le\mathbb E C. \tag{4.5}
   $$
   Also $2^{-w_r}\le T_r$ (Jensen), so the displayed bounds form an
   implication chain in the order
   $$T_r\le M^{-R+o(1)}\ \Longrightarrow\ \mathbb E C\le M^{-R+o(1)}\ \Longrightarrow\ w_r\ge R\log_2M-o(\log_2M).$$
3. Define the dispersion factor
   $$
   D_r:=T_r\,2^{w_r}=\Bigl(\sum_o\Pr(O_r=o)a_o\Bigr)2^{\sum_o\Pr(O_r=o)H_o}\ge1. \tag{4.6}
   $$
   Then $D_r=1$ if and only if, for $\Pr(O_r=\cdot)$-almost every $o$,
   $a_o=2^{-H_o}$ (the posterior is uniform on its support) **and** $H_o$ is
   constant across outputs.
4. In dyadic terms,
   $$
   T_r=\sum_o\Pr(O_r=o)\frac{\Theta_o}{N_o},\qquad
   D_r=2^{\mathbb E H_o}\,\sum_o\Pr(O_r=o)\frac{\Theta_o}{N_o},
   $$
   and the excess of entropy over $\log_2(1/a_o)$ is
   $$
   H_o-\log_2(1/a_o)=S_o+R_o+\log_2\Theta_o\in[0,\,2\lfloor\log_2 N\rfloor+2]. \tag{4.7}
   $$

**Proof.** The pointwise inequalities are standard ($H\ge H_\infty$,
$H\ge H_2$, $\sum\pi^2\le\max\pi$ and
$\sum\pi^2\ge\max\pi^2$).  Jensen gives
$\mathbb E a_o\ge\mathbb E2^{-H_o}\ge2^{-\mathbb E H_o}=2^{-w_r}$, and
$\mathbb E C\ge\mathbb E a_o^2\ge(\mathbb E a_o)^2=T_r^2$; also
$\mathbb E C\le\mathbb E a_o=T_r$ and $w_r=\mathbb E H_o\ge-\log_2\mathbb E C$
(by $H_o\ge-\log_2C_o$ and Jensen), giving (4.5).  Equality in
$T_r\ge2^{-w_r}$ requires equality in both $a_o\ge2^{-H_o}$ (uniform
posterior) and Jensen for the strictly convex $x\mapsto2^{-x}$ ($H_o$
constant a.s.), proving 3.  Formula 4 follows from Lemma 2.1. $\square$

Thus the max-atom/transversal bound $T_r\le M^{-R+o(1)}$ differs from the
entropy target by the factor $D_r$: it requires not only $\mathbb E\log_2 L$
large but also concentration of the posterior fibre entropy and uniformity.
Neither is a consequence of the definitions alone; exact countermodels are
given in Section 6.

### Quantitative left-tail consequence of the max-atom route

**Lemma 4.3 (normalized left-tail consequence).** Let $R\ge0$ and
$\delta\ge0$ be **normalized** exponents (so the target exponent is
$R(h)$ in $M$-scale, not a bit count), and suppose
$$
T_r\le M^{-R+\delta}. \tag{4.7b}
$$
Then for every real $t\ge0$ (also in the normalized $M$-exponent scale):
$$
\Pr\bigl(a_{O_r}\ge M^{-R+t}\bigr)\le M^{-t+\delta}, \tag{4.8}
$$
$$
\Pr\bigl(N_{O_r}\le M^{R-t}\bigr)\le 4\,M^{-t+\delta}, \tag{4.9}
$$
$$
\Pr\bigl(L_{O_r}\le M^{R-t}\bigr)\le 4\,M^{-t+\delta}. \tag{4.10}
$$
In the bit-scale formulation one has $\mathsf R:=R\log_2M$,
$\mathsf t:=t\log_2M$, and $M^{R-t}=2^{\mathsf R-\mathsf t}$,
$M^{-t+\delta}=2^{-\mathsf t+\delta\log_2M}$; the earlier mixed display
using $2^{R-t}$ with a normalized $R$ is withdrawn and replaced by
(4.8)--(4.10).  Under $w_r\ge R\log_2M-o(\log_2M)$ and the max-atom route
(4.7b), the total legal fibre $L_{O_r}$ (and the dyadic effective fibre
$N_{O_r}$) has an exponential left tail: the probability of
$L_{O_r}\le M^{R-t}$ is at most $\approx M^{-t}$, far stronger than a bound
on the geometric mean $\mathbb E\log_2 L$.  Conversely, a family of such
tail bounds whose losses are summable over dyadic $t$-levels implies (3.8);
without summability a logarithmic factor appears because
$1/N=\int_N^\infty dt/t^2$.

**Proof.**  By Markov and (4.7b),
$$
\Pr(a_o\ge M^{-R+t})\le T_r\,M^{R-t}\le M^{-t+\delta},
$$
proving (4.8).  Since $a_o=\Theta_o/N_o>1/(4N_o)$ (Lemma 2.1(1)), the
event $\{N_o\le X\}$ implies $a_o\ge1/(4X)$; taking $X=M^{R-t}$ gives
$\Pr(N_o\le M^{R-t})\le T_r\,4M^{R-t}\le4M^{-t+\delta}$, which is (4.9).
Finally $N_o\le L_o$, so $\{L_o\le M^{R-t}\}\subseteq\{N_o\le M^{R-t}\}$,
giving (4.10). $\square$

This is the exact sense in which the max-atom route controls an **adverse
dyadic fibre left tail** rather than the mean logarithm.

---

## 5. Dyadic refinement of the Round-10 adverse reservoir

The following is a direct dyadic addendum to the accepted Round-10 necessary
reservoir theorem; it uses no new premise and preserves the corrected
collision polarity.

**Corollary 5.1.** Use base-2 logarithms.  Let $T>w_r$, $\delta=T-w_r$,
$\tau=T-\delta/2$, and
$\mathcal G=\{o:H_o\le\tau\}$.  Then
$$
\Pr(O_r\in\mathcal G)\ge\frac{\delta}{2T-\delta}, \tag{5.1}
$$
and for every $o\in\mathcal G$,
$$
C_o\ge2^{-\tau},\qquad a_o\ge2^{-\tau},\qquad
N_o\le2^{\tau},\qquad
L_{o,j^*(o)}\le4N_o\le4\cdot2^{\tau},\qquad
S_o\le\tau-\log_2N_o. \tag{5.2}
$$
At the sharp old profile $h=5/3$, use the bit-scale thresholds
$T=R(h)\log_2M$ with $R=8/15$ and $w_r=(1/2+o(1))\log_2M$; then
$\delta=T-w_r=(1/30+o(1))\log_2M$ and
$\tau=T-\delta/2=(31/60+o(1))\log_2M$.  Hence there is genuine output mass
at least $1/31-o(1)$ on which $N_o\le M^{31/60+o(1)}$, the lowest dyadic
legal stratum has $L_{o,j^*}\le4M^{31/60+o(1)}$, and
$C_o,a_o\ge M^{-31/60+o(1)}$; equivalently the conventional collision
exponent $-\log_M C_o$ is **at most** $31/60+o(1)$.

**Proof.** The mass, $C_o$ and $a_o$ bounds are the Round-10 theorem.  Since
$H_o\ge\log_2N_o$ by (2.3), $H_o\le\tau$ gives $N_o\le2^\tau$.  Since
$N_o>\frac14L_{o,j^*}$, the stratum bound follows; and
$S_o\le H_o-\log_2N_o\le\tau-\log_2N_o$. $\square$

---

## 6. Exact countermodels and sharpness controls

All assertions in this section are verified by
`work/dyadic_controls.py` (exact rational/integer structural checks; entropy
and exponent comparisons certified by rational interval arithmetic from the
atanh series).  Full output: `work/dyadic_controls.out`.

### 6.1 Original 216-line rational graph (46,656 genuine walks)

$G=\{((u\bmod3,0),(-u,4^j)):u<6,\ j<36\}$, $s=0,v=1,u=2,c=2$.
Every $s$-degree is $72$, every $v$-degree is $3$; there is a single dyadic
bin pair $(6,1)$ and all walk weights equal $1/46656$.

| base | $N$ | walks | outputs | $T_r=T_r^{(J)}$ | $\mathbb E[1/L]$ | $H(U\mid O_r)$ bits | $\mathbb E\log_2L$ bits |
|---|---|---|---|---|---|---|---|
| $r=1$ | 216 | 46656 | 33696 | $13/18$ | $13/18$ | $5/9$ | $5/9$ |
| $r=-2$ | 216 | 46656 | 41472 | $8/9$ | $8/9$ | $2/9$ | $2/9$ |

Fibre-size histograms: $r=1$: $20736$ outputs of size $1$, $12960$ of size
$2$; $r=-2$: $36288$ of size $1$, $5184$ of size $2$.  Here $T_r>2^{-w_r}$
strictly ($13/18>2^{-5/9}$ and $8/9>2^{-2/9}$): the dispersion is produced by
variation of $H_o$ across outputs even though every posterior is uniform.
All recoveries, $(U,O)$ and $(D,O)$ injectivity, and all dyadic brackets pass
on every walk.

### 6.2 Q=105 squares rational graph (104 lines, 1,970 genuine walks)

$G=\{(d^2\bmod105,d):1\le d\le104\}$, $s=0,v=1,u=2,c=1$.  Exact projection
sizes $|P_0|=23,|P_1|=42,|P_2|=57,|P_3|=67,|P_4|=71,|P_{-1}|=42$.

| $r$ | outputs | $T_r$ exact | $T_r^{(J)}$ exact | $T_r^{(J)}/T_r$ | $\mathbb E[1/L]$ exact | multi-bin outputs | max bins/output | $H$ bits |
|---|---|---|---|---|---|---|---|---|
| $3$ | 1708 | $104603/116480$ | $4307/4480$ | 1.07054 | $2007667/2096640$ | 140 | 3 | $\approx0.270062$ |
| $4$ | 1869 | $8321/8736$ | $14403/14560$ | 1.03855 | $13291/13440$ | 75 | 3 | $\approx0.114035$ |
| $-1$| 1868 | $337289/349440$ | $2063/2080$ | 1.02756 | $24721/24960$ | 80 | 3 | $\approx0.097851$ |

This gives an exact counterexample to the reversed claim
$T_r^{(J)}\le T_r$: at $r=3$, $T_r^{(J)}>T_r$, with a per-output ratio up to
$11/4$, and some outputs meet three bin pairs.  It also verifies (3.4)--(3.7)
exactly.  For example the $r=4$ multi-bin output listed in the output file
has bins $\{(2,1),(3,1)\}$ with one walk each, maximum atom $2/3$, and
$Z_o=1/8$.

### 6.3 Certified strictness of both sufficient routes

On the Q=105 chain at $r=4$, declare the finite roster
$\{0,1,2,4\}$, so $M=\max_{t\in\{0,1,2,4\}}|P_t(G)|=71$ and
$|G|=104$; put $h=\log_{71}104\in[1.08954719404,1.08954719404]$,
$R(h)=2(h-1)^2/h\in[0.0147193256155,0.0147193256155]$.  Certified rational
interval bounds give

$$
\frac{w_r}{\log_2M}\in[0.0185429967095,\,0.0185429967192]\;>\;R(h),
$$
while
$$
T_r=\frac{8321}{8736},\qquad
\log_2T_r\in[-0.0702159374651,-0.0702159374649]
   \;>\;-R(h)\log_2 71\in[-0.0905201303049,-0.0905201303048],
$$
so $T_r>M^{-R(h)}$; likewise
$\mathbb E C=\frac{409706119343}{433350908640}$ satisfies
$\log_2\mathbb E C\in[-0.0809462886608,-0.0809462886607]>-R(h)\log_2 71$,
so $\mathbb E C>M^{-R(h)}$ as well.  Thus **on a genuine direction-unique
rational sampled chain** with $w_r/\log M\ge R(h)$, both the max-atom bound
and the posterior-collision bound fail.  This is a strictness statement for the scalar implication
$w_r\ge R(h)\log_2M\Rightarrow T_r\le M^{-R(h)}$ on the rational source
class, not a $\mathrm{Sat}(h)$ realization: for instance $x_s=\log_{71}23<1$
and $x_v=\log_{71}42<1$, so the graph is not in the saturated regime; it is
not claimed as a Green-37 counterexample.

### 6.4 Arbitrarily large dispersion on genuine rational chains

For any finite direction-unique rational graph $G$ and any $k\ge1$, the
Cartesian power
$$
G^{(k)}=\{(a^{(1)},\dots,a^{(k)};d^{(1)},\dots,d^{(k)}):
          (a^{(i)},d^{(i)})\in G\ \forall i\}
$$
in $(\mathbb Q^D)^k$ with coordinatewise $P_t$ is again a finite
direction-unique rational graph with $|G^{(k)}|=|G|^k$,
$|P_t(G^{(k)})|=|P_t(G)|^k$, and its genuine chain law is the product law
of $k$ independent genuine chains.  Every output fibre, posterior and
entropy factorises, so for every $r\notin\{s,u\}$:
$$
w_r(G^{(k)})=k\,w_r(G),\qquad
T_r(G^{(k)})=T_r(G)^k,\qquad
\mathbb E C(G^{(k)})=(\mathbb E C(G))^k,\qquad
D_r(G^{(k)})=D_r(G)^k. \tag{6.1}
$$
Taking $G$ to be the Q=105 graph at $r=4$ gives, for every $k\ge1$,
$w_r/\log M\ge R(h)$ (the exponent $h$ is unchanged) while
$D_r=D_r(G)^k\to\infty$ and $T_r>M^{-R(h)}$ by the $k$-th power of the
certified strict inequality.  Hence the dispersion factor $D_r$ can be
arbitrarily large on the exact rational source class; no bound
$T_r\le M^{-R}$ can follow from $w_r\ge R$ by any argument that does not
additionally use a concentration/left-tail property of the dyadic legal
fibre counts.  They are exact finite sharpness controls on the fixed roster; no
asymptotic extremal-sequence claim is made (indeed for a growing roster the
maximum projection of $G^{(k)}$ approaches $|G^{(k)}|$ because the total
collision budget is additive, so the effective height tends to $1$).

### 6.5 Nonlinear finite-field family, $p=3$ (independent check)

The Round-10 m2 locus over $\mathbb F_3$ with $s=0,u=v=1,r=2,c=1$ has
$N=243=p^5$, $19{,}683=p^9$ genuine walks, every output fibre exactly
$p=3$ legal walks, all degrees $p^2=9$ (one dyadic bin pair), $T_r=T_r^{(J)}=\mathbb E[1/L]=1/3$,
$\mathbb E C=1/3$, and $w_r=\log_2 3$ bits (normalized $1/3$ by
$\log_2M$ with $M=p^3$).  Here $D_r=1$: uniform posteriors of one common
size.  This is a finite-field control only; the $P_2$ outer cap fails
($p^4$) and no rational lift is asserted.

---

## 7. Relation to prior rounds and new content

Round 6 established the within-bin weight ratio $\le4$ and the exact sandwich
$\mathbb E\log_2L_{O,J}-2\le H(\Xi\mid O)\le\mathbb E\log_2L_{O,J}+H(J)$;
Round 10 m1 established the necessary reservoir bound (mass
$\delta/(2T-\delta)$, collision/max-atom at least $2^{-\tau}$) and the
Jensen inequality $T_r\ge2^{-H(U\mid O)}$, and recorded the same-$J$
version.  The present note keeps those results intact and adds:

* the exact dyadic effective-fibre count $N_o$ with
  $1/(4N_o)<a_o\le1/N_o$ and the exact entropy split
  $H_o=\log_2N_o+S_o+R_o$ (the dyadic spread equals the entropy excess over
  min-entropy up to the within-bin term $R_o\in[0,2]$);
* the corrected same-$J$ polarity $T_r\le T_r^{(J)}\le B^2T_r$ and the exact
  two-sided bracket
  $(1/4)\mathbb E[1/L_{O,J}]\le T_r^{(J)}\le4\mathbb E[1/L_{O,J}]$;
* the exact dispersion factor $D_r=T_r2^{w_r}\ge1$, its equality
  characterization, the quantitative left-tail criterion (Lemma 4.3), and
  certified genuine-rational countermodels showing $D_r$ is not forced to be
  $1+o(1)$ by $w_r\ge R$ (Sections 6.3--6.4);
* the dyadic refinement of the adverse reservoir: on the bad mass,
  $N_o\le2^\tau$ and the lowest dyadic legal stratum obeys
  $L_{o,j^*}\le4\cdot2^\tau$ (at the sharp old profile
  $L_{o,j^*}\le4M^{31/60+o(1)}$);
* exact, certified, replayable controls on four finite genuine chains.

## 8. Scope and premise audit

| Obligation | Status in this artifact |
|---|---|
| Direction-unique rational graph | Yes: every theorem is stated for an arbitrary finite such graph; controls are rational except the explicitly labelled $\mathbb F_3$ check. |
| Genuine sampled chain / legal middle support | Yes: walk mass (1.1) includes $B$, all fibres are counted with the legal middle line; no outer-only or capped model is used. |
| All recoveries | $(U,O)\leftrightarrow\Xi$, $(Z,W)\leftrightarrow(Z,Y)$, $(W,Y)\mapsto Z$, $(A,Y)\mapsto\Xi$, $(U,W)\mapsto(B,C)$; encoded and checked. The mandatory second-base identity $(S,Y)\mapsto T$ is retained as part of the source and is checked in the rational controls at an available second base ($t=3$ or $5$); it is not used to prove the dyadic identities, which hold at every fixed $r\notin\{s,u\}$. |
| $r\ne u$ / collision polarity | $r\notin\{s,u\}$ throughout; no off-diagonal $D\ne D'$ at $r=u$. Collision exponent stated as **at most** $31/60$; no inference from large Shannon entropy to small collision. |
| Same-$J$ dyadic weights | Exact $T_r^{(J)}$ definition, corrected direction $T_r\le T_r^{(J)}\le B^2T_r$, and exact bracket with $\mathbb E[1/L_{O,J}]$. |
| All exceptional strata | Empty bins excluded by $L_{o,j}>0$; occurring outputs only; zero-count convention vacuous; $\theta_\xi\in(1/4,1]$ covers all degree strata including boundary bins. |
| Normalization / false identities | Only exact chain identities and the corrected relation $H_o=\log_2N_o+S_o+R_o$; no false Round-10 f-identity is used. Entropies are unnormalized bits inside finite statements and divided by $\log_2M$ only when stated. |
| Outer caps / moving heights / global $q$ | Not used to obtain the finite lemmas; they remain inputs to the missing implication below. No invented conditional graph or global inequality is applied. |
| Full-premise realization | **Not supplied.** No uniform cap and no Sat(h) counterexample is constructed. |

---

## 9. First missing implication and non-claim

The exact finite identities reduce the positive target to the dyadic legal
fibre count:

> **Missing implication (equivalent to the target).** Under the original
> direction-unique rational graph, genuine sampled chain, all outer
> projection caps, moving-height uniformity and fresh global
> $q$-maximality, prove uniformly for available $r\ne s,u$:
> $$
> \mathbb E_{\xi}\bigl[\log_2 L_{O_r,J(\xi)}\bigr]
> \ge R(h)\log_2 M-o(\log_2 M),
> \qquad R(h)=\frac{2(h-1)^2}{h}. \tag{8.1}
> $$

The exact max-atom/transversal route ($T_r\le M^{-R+o(1)}$) is strictly
stronger: by Sections 3--4 it additionally requires the dispersion
concentration $D_r=M^{o(1)}$ (equivalently a harmonic left-tail bound on
$N_{O_r}$ or $L_{O_r}$), and Sections 6.3--6.4 show this extra condition
fails on genuine rational chains and is not implied by
$w_r\ge R(h)$.  Conversely the collision route
$\mathbb E C_{O_r}\le M^{-R+o(1)}$ is an intermediate sufficient condition
with $T_r^2\le\mathbb E C\le T_r$, also strictly stronger than the target
in the same sense.

A strictly narrower sufficient obligation, free of the harmonic/dispersion
term, is obtained by retaining only the lowest dyadic degree stratum of each
output.  Define $j^*(o)=\min\{j(\xi):O_r(\xi)=o\}$ and
$L^{\min}_o:=L_{o,j^*(o)}$.  Since $N_o>\frac14L^{\min}_o$ and
$H_o\ge\log_2N_o$ (Lemma 2.1), one has
$H_o\ge\log_2L^{\min}_o-2$.  Therefore the single integer-valued counting
obligation
$$
\textbf{(MB)}\qquad
\mathbb E_{O_r}\bigl[\log_2 L^{\min}_{O_r}\bigr]
 \ge R(h)\log_2 M-o(\log_2 M) \tag{8.2}
$$
implies the target (8.1) (hence the joint cap) and is stronger than it:
$H_o-\log_2L^{\min}_o$ can exceed $0$ through the dyadic spread $S_o$
(Section 6.2 gives a single output with certified excess $>0.81$ bits).
It is also exactly the negation of the refined reservoir (5.2): at the sharp
old profile, a violation gives mass $\ge1/31$ with
$L^{\min}_o\le4M^{31/60+o(1)}$.  With (MB), only the minimal-bin legal count
is needed; all higher same-$J$ bins, posterior weights, the weighted
incidence $T_r$, and the dispersion factor $D_r$ drop out of the remaining
obligation.  No argument in this note proves (8.1) or (8.2), and no finite
control is presented as an asymptotic or full-premise result.
