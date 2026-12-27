# A $U$-fiber product representation and an exact collision budget

## Status

This is a bounded below-cubic artifact, **not** a proof of the target and not a
full-premise counterexample. It gives a new exact representation of the
reverse fiber using $U=P_s(A)=P_s(B)$, rather than the previously used
$V=P_v(B)$ fiber. The representation makes the reverse entropy exactly the
conditional entropy of $U$, exposes a latent-product/channel structure, and
reduces the requested bound to a concrete weighted second-moment budget. The
last implication is not proved from the growing-height and moving-$q$
premises.

The pinned convention is $P_\ell(a,d)=a+\ell d$ throughout. Finite entropy
identities below are exact. When Davis's normalized notation is used,
entropies are divided by $\log M$ and errors are $o(1)$.

## 1. The genuine chain and exact $U$-factorization

Let $G$ have $N$ lines and unique directions. The genuine chain law chooses
$B$ uniformly and then $A,C$ independently and uniformly in the respective
$P_s(B)$ and $P_v(B)$ fibers. Thus, for a legal triple,

$$\Pr(A=a,B=b,C=c)=\frac1{N\deg_s(P_s(b))\deg_v(P_v(b))}.$$

Put

$$U=P_s(A)=P_s(B),\qquad V=P_v(B)=P_v(C),\qquad D=d(C).$$

Direction uniqueness makes $C$ and $D$ information-equivalent.

### Lemma 1 (uniform $A$-law and product law in a $U$-fiber)

Conditioned on $U=u$, the line $A$ is uniform on $\{a\in G:P_s(a)=u\}$ and is
independent of $D$. More explicitly, if $\mu_u(d)=\Pr(D=d\mid U=u)$, then for
$a\in G$ with $P_s(a)=u$,

$$\boxed{\Pr(A=a,D=d)=\frac{\mu_u(d)}N.}\tag{1}$$

If $a\notin G$, $P_s(a)\ne u$, or the required middle line is absent, the
corresponding mass is zero; this is encoded by $\mu_u(d)=0$ in the latter two
cases.

**Proof.** For $P_s(a)=u$, the probability $1/\deg_s(u)$ of choosing $A=a$
depends only on $u$, not otherwise on $B$. Averaging the original product law
over $B$ in the $U=u$ fiber therefore gives
$\Pr(A=a,C=c\mid U=u)=\deg_s(u)^{-1}\Pr(C=c\mid U=u)$. Direction uniqueness
gives the same statement with $C$ replaced by $D$. Finally,
$\Pr(U=u)=\deg_s(u)/N$ because $B$ is uniform, yielding (1). $\square$

In particular, for every fixed $r\ne s$, the pair $(U,Z_r)$ determines $A$ by
its two projections. Since $A$ is uniform on $G$, if
$n_z=|\{a\in G:P_r(a)=z\}|$, then

$$\Pr(U=u\mid Z_r=z)=\frac1{n_z}$$

on its support. Hence, in unnormalized entropies,

$$H(U\mid Z_r)=H(A\mid Z_r)=\log N-H(Z_r).\tag{2}$$

The outer projection cap therefore gives the known $(h-1)\log M$ reservoir,
but now with a uniform prior on the latent shift variable $U$.

## 2. Recovery maps and the reverse entropy

Fix $r\ne s,u$ and put

$$\alpha_r=\frac{u-s}{r-s},\qquad \beta_r=\frac{r-u}{r-s},\qquad
\lambda_r=\frac c{\beta_r}=c\frac{r-s}{r-u},$$

so $\alpha_r+\beta_r=1$. With $X=P_u(A)$ and $Z_r=P_r(A)$, interpolation on
$A$ gives

$$X=\alpha_r Z_r+\beta_r U.$$

Define $Y=X+cD$ and $W_r=U+\lambda_rD$. Then

$$\boxed{Y=\alpha_r Z_r+\beta_r W_r.}\tag{3}$$

Both coefficients are nonzero. The exact recoveries needed below are:

* $(U,Z_r)\leftrightarrow A\leftrightarrow(X,Z_r)$;
* $(U,W_r)\leftrightarrow(U,D)\leftrightarrow(B,C)$, because $D$ determines
  $C$, hence $V$, and $(U,V)$ determines $B$;
* $(A,Y)\leftrightarrow(A,D)$, since $D=(Y-P_u(A))/c$;
* $(A,W_r)\leftrightarrow(A,D)\leftrightarrow(A,B,C)$;
* $(Z_r,W_r)\leftrightarrow(Z_r,Y)$ by (3).

Since $U$ is a function of $A$ and $(U,Z_r)$ determines $A$,

$$\boxed{w_r:=H(A\mid Z_r,Y)=H(U\mid Z_r,Y)=H(X\mid Z_r,Y).}\tag{4}$$

This is the principal simplification supplied by the $U$-fiber: after $U$ and
$Z_r$ are observed, no further within-fiber entropy remains.

Define

$$J_r=I(U;W_r\mid Z_r)=I(X;Y\mid Z_r),\qquad K_r=I(Z_r;W_r).$$

The two definitions of $J_r$ agree because, conditional on $Z_r$, $U$ and $X$
are information-equivalent, as are $W_r$ and $Y$. Chain rule and the recovery
maps give the exact finite identities

$$K_r+J_r=I(A;W_r)=H(A)+H(W_r)-H(A,W_r),\tag{5}$$

$$I(A;Y)=I(Z_r;Y)+J_r,\qquad
w_r=H(U\mid Z_r)-J_r.\tag{6}$$

Under $\mathrm{Sat}(h)$, the normalized chain entropies are

$$H(A)=H(D)=H(Y)=h+o(1),\quad H(U)=H(X)=1+o(1),$$

$$H(A,B,C)=3h-2+o(1),\quad H(B,C)=2h-1+o(1),$$

$$H(X,D)=h+1+o(1).$$

Consequently $I(X;D)=o(1)$ and, since $(X,Y)\leftrightarrow(X,D)$,
also $I(X;Y)=o(1)$. Writing $x_r=H(Z_r)$ and $z_r=H(W_r)$, equations
(2)--(6) become

$$w_r=h-x_r-J_r+o(1),\tag{7}$$

$$K_r+J_r=z_r+2-2h+o(1),\tag{8}$$

$$I(A;Y)=2-h+o(1)=I(Z_r;Y)+J_r.\tag{9}$$

Two further exact consequences of the $U$-factorization are useful. First,
$H(U,D)=H(B,C)=2h-1+o(1)$, so

$$H(D\mid U)=2h-2+o(1)=:a+o(1),\qquad H(W_r\mid U)=a+o(1).\tag{10}$$

In particular $z_r\ge a+o(1)$ and $I(U;W_r)=z_r-a+o(1)$. Second,

$$Z_r\perp W_r\mid U$$

exactly, since $Z_r$ is a function of $A$, $W_r$ is $U+\lambda_rD$, and
$A\perp D\mid U$.

### Equivalent residuals

Let $R=2(h-1)^2/h$ and $a=2h-2$. From (7) and (9), the target $w_r\ge R+o(1)$
is exactly equivalent to each of

$$\boxed{J_r\le 2-h-x_r+\frac ah+o(1),}\tag{11}$$

$$\boxed{I(Z_r;Y)\ge x_r-\frac ah+o(1).}\tag{12}$$

Indeed $R=a-a/h$. Equation (12) isolates the adverse polarity: $X$ and $Y$
are asymptotically independent, but $Z_r$ and $Y$ could have too little
marginal information while retaining information conditional on $X$. This is
the synergistic/XOR polarity; the full graph premises, rather than another
scalar chain-rule rearrangement, must exclude it.

The old bounds $x_r\le1$, $z_r\le z_0=1/(h-1)$ and $K_r\ge0$, inserted in
(8), give only

$$J_r\le z_0+2-2h+o(1).$$

At $h=5/3$, $a=4/3$, $R=8/15$, $z_0=3/2$, and near $x_r=1$ the old and
required leakage bounds are respectively

$$J_r\le\frac16+o(1),\qquad J_r\le\frac2{15}+o(1).$$

They give $w_r\ge1/2$ and the requested $w_r\ge8/15$; the residual is
$1/30$. Equivalently, (12) requires $I(Z_r;Y)\ge x_r-4/5$, whereas the old
cap gives only $I(Z_r;Y)\ge x_r-5/6$.

## 3. Exact weighted channel and posterior law

Fix $(z,y)$. For each possible $u$, let $A_{u,z}$ be the unique ambient line
with $P_s=u$ and $P_r=z$, and put

$$d_{u,z,y}=\frac{y-\alpha_r z-\beta_r u}{c}.$$

Define the unnormalized weight

$$q_{z,y}(u)=\mathbf 1_{\{A_{u,z}\in G\}}\,\mu_u(d_{u,z,y}).\tag{13}$$

By (1), the exact joint mass is

$$\boxed{\Pr(Z_r=z,Y=y,U=u)=\frac{q_{z,y}(u)}N.}\tag{14}$$

The middle-line and direction tests are already contained in $\mu_u$; there
is no additional outer-only composition step. If $Q_{z,y}=\sum_u q_{z,y}(u)$
is positive, the genuine posterior is

$$\Pr(U=u\mid Z_r=z,Y=y)=q_{z,y}(u)/Q_{z,y}.$$

For shift auditing, if $u=u_0+t$ and $w=(y-\alpha_r z)/\beta_r$, then
$d_{u,z,y}=(w-u)/\lambda_r$. With $P_\ell=a+\ell d$ and $P_r$ fixed, moving
the meeting value at $s$ by $t$ gives

$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t,\qquad
 d(A_t)=d(A)-\frac{t}{r-s},$$

and $d(C_t)=D-t/\lambda_r$. These formulas preserve both $Y$ and $W_r$; no
plus sign is used for $d(A_t)$.

Thus the entire remaining problem is an overlap question for the channels
$\mu_u$ on the uniform outer prior from Section 1. It is not a question of
separate outer membership or of constructing an $M^{o(1)}$ slope roster.

## 4. A sufficient exact second-moment budget

For an occurring output $o=(z,y)$, let $\pi_o$ be the posterior in (14) and
write its collision probability as

$$\mathcal C_o=\sum_u\pi_o(u)^2
=\frac{\sum_u q_o(u)^2}{Q_o^2}.$$

Shannon entropy dominates R\'enyi-2 entropy, so
$H(U\mid O=o)\ge-\log\mathcal C_o$. By Jensen,

$$\boxed{H(U\mid Z_r,Y)\ge-\log\,\mathbb E\mathcal C_{(Z_r,Y)}.}\tag{15}$$

Moreover, the genuine output mass is $Q_o/N$, giving the exact formula

$$\boxed{\mathbb E\mathcal C_{(Z_r,Y)}
=\frac1N\sum_{o:Q_o>0}\frac{\sum_u q_o(u)^2}{Q_o}.}\tag{16}$$

Therefore a **sufficient** new below-cubic input is the uniform estimate

$$\boxed{\mathbb E\mathcal C_{(Z_r,Y)}\le M^{-R(h)+o(1)}}\tag{17}$$

on Davis's available smaller-height range. Equations (4), (15), and the
already established genuine-posterior dyadic sandwich then imply the requested
expected logarithm of legal walks. A typical-output estimate of the same
form also suffices: on the exceptional $o(1)$ mass, use
$H(U\mid O=o)\le\log N=O(\log M)$.

This is a moment/overlap budget, not a collision upper bound of the old wrong
polarity. The desired quantity is the *posterior self-collision* of the
latent shift $U$, with the exact weights (13), and (15) has the correct
reverse-fiber polarity. Condition (17) is sufficient, not asserted to be
necessary: small Shannon conditional entropy does not imply small collision
probability.

## 5. First unproved implication and scope audit

The first missing implication is

$$\text{outer caps + moving }q\text{-maximality + growing-height geometry}
\quad\Longrightarrow\quad
\text{a bound such as (17), or the Shannon equivalents (11)--(12).}$$

I did not prove this implication. The linear recovery ranks, the uniform
outer prior, and all first-marginal entropy constraints are already exhausted
in the identities above; they do not by themselves evaluate the ratio in
(16). No claim is made that a finite-rank number alone determines that
ratio, and no full-premise counterexample has been constructed.

The premise boundary is explicit:

* **Outer projection caps:** used only for the uniform baseline (2) and the
  old $x_r\le1$ comparison. They do not prove (17).
* **Moving-height uniformity:** every formula is exact for each fixed
  $r\ne s,u$. A positive result would still need (17), (11), or (12) with
  uniform $o(1)$ errors over Davis's smaller-height family. No such uniform
  positive estimate is claimed here.
* **$q$-maximality:** used only through the separately imposed saturated
  entropy values. No extra consequence of moving $q$-maximality is smuggled
  into the algebra.
* **Conditional independence:** the exact $A\perp D\mid U$ factorization is
  proved from the genuine chain law in Lemma 1, not assumed after observing
  $Y$.
* **Direction uniqueness and recovery maps:** all are stated before their use;
  in particular $(U,W_r)$ recovers $(B,C)$ and $(U,Z_r)$ recovers $A$.
* **Legal support and all recovery maps:** (13)--(14) use $\mu_u$, whose
  support includes the actual middle-line requirement. Outer-only adverse
  models therefore do not refute the algebra, but they also do not supply the
  missing asymptotic overlap estimate.
* **Degree bins:** no new stratification argument is needed or claimed. The
  established genuine-posterior $o(\log M)$ sandwich is the sole conversion
  invoked after a positive entropy bound.
* **Shift convention:** $d(A_t)=d(A)-t/(r-s)$ under $P_\ell=a+\ell d$.

Accordingly this artifact supplies an exact new representation and a runnable
moment criterion, while Green 37 and the stated below-cubic target remain
open. The accompanying finite control validates only the algebra, exact
factorizations, posterior formula, and numerical entropy identities on a
genuine direction-unique graph chain; it is not an asymptotic proof or a
full-premise adverse model.
