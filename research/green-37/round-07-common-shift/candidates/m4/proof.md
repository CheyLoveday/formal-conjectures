# Legal-walk counting on Davis's full branch, with an exact fiber/collision audit

## Status and scope

This note proves the frozen legal-walk target on the **actual full maximizing
Davis branch**.  No extra scalar hypothesis is imposed: the two cuts and the
extremal hypotheses force $h=\alpha$, $q=2$, $y=h$, and
$x_s=x_u=x_v=1$, where $\alpha^3-4\alpha+2=0$.  The proof uses the
moving-height $q$-supremum, the outer projection caps, conditional
independence, direction uniqueness, and all recovery maps.  The final step is
the exact degree-stratified entropy identity, not a degree-regularity
assertion.

The formally added below-cubic regime is separate.  The old cut leaves there a
positive deficit, and the collision budget below does not close it.  No
below-cubic full-premise counterexample is claimed.  This distinction is
essential because a local model below $\alpha$ is not a counterexample to the
proof on the actual maximizing branch.

## 1. Sampling law, recoveries, and normalized notation

Let $G$ be a finite graph of affine lines with distinct directions.  The chain
law is
\[
\Pr(A=a,B=b,C=c)=\frac1{|G|\,\deg_s(P_s(b))\,\deg_v(P_v(b))}
\]
when $P_s(a)=P_s(b)$ and $P_v(c)=P_v(b)$, and is zero otherwise.  Thus $B$ is
uniform on $G$ and, given $B$, the lines $A,C$ are independent and uniform on
their respective joining fibers.  Both $A$ and $C$ have uniform marginal law
on $G$.  Direction uniqueness makes $C$ and $D=d(C)$ information-equivalent.

Put
\[
X=P_u(A),\qquad Y=X+cD,\qquad Z_r=P_r(A),
\]
and, for $r\ne s,u$,
\[
\lambda_r=c\frac{r-s}{r-u},\qquad
W_r=P_s(B)+\lambda_rD.
\]
The affine parameter identity is
\[
Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r. \tag{1}
\]
Consequently $(Z_r,W_r)$ and $(Z_r,Y)$ determine one another.

The following recoveries are exact:

* $(A,Y)$ determines $D$, hence $C$, and then $B$ from its two distinct
  joining projections.  Conversely a chain determines $(A,Y)$.
* $(X,Y)$ and $(X,D)$ determine one another.
* If $r\ne u$, then $(Z_r,X)$ determines $A$.  Given $(Z_r,Y)$, each of
  $A,X,D$ determines the others (with the observations).

Therefore, in unnormalized entropy notation,
\[
H(A\mid Z_r,Y)=H(X\mid Z_r,Y)=H(D\mid Z_r,Y),
\]
and
\[
H(A\mid Y)=H(Z_r\mid Y)+H(A\mid Z_r,Y). \tag{2}
\]

In Sections 4--5, entropies denoted by $H$ are normalized by $\log M$, as in
Davis's argument.  In Sections 2--3 and 6, entropy and logarithms are
unnormalized.  The dimensionless saturated values are
\[
a=2h-2,\qquad \ell=(1-1/h)a=\frac{2(h-1)^2}{h}. \tag{3}
\]

## 2. Sign-safe common-shift parameterization

We use the pinned source convention throughout:
\[
P_\ell(a,d)=a+\ell d,\qquad d(a,d)=d.
\]
Under the two anchors below, the campaign's mandated **plus** sign for
$d(A_t)$ is therefore an error.  This sign correction does not affect the
projection interpolation or the exact preservation of $Y$.

Fix a realized walk, write $\xi_0=P_s(B)$, and let $\xi=\xi_0+t$.  Keeping
$Z_r$ fixed and imposing $P_s(A_t)=\xi$ give
\[
P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t, \qquad
d(A_t)=d(A)-\frac{t}{r-s}. \tag{4}
\]
Indeed, subtracting the two anchor equations gives
$(r-s)d(A_t)=(r-s)d(A)-t$.  As an optional standalone algebraic observation,
not a coordinate bridge used anywhere below, formally defining
$P_\ell=a-\ell d$ instead would reverse only the displayed direction sign.
Keeping $W_r$ fixed gives
\[
d(C_t)=D-\frac{t}{\lambda_r}. \tag{5}
\]
In particular,
\[
P_u(A_t)+c\,d(C_t)
=P_u(A)+\frac{r-u}{r-s}t+cD-c\frac{r-u}{r-s}t
=Y. \tag{6}
\]
This verifies the required identity exactly.

For each $t$, $A_t$ is determined by its projections at $s,r$.  If the
required direction occurs, direction uniqueness determines $C_t$; then $B_t$
is determined by its projections $P_s(B_t)=\xi$ and
$P_v(B_t)=P_v(C_t)$.  Distinct legal shifts give distinct walks.  Thus, with
$K_A,K_C,K_B,K_J$ denoting respectively $A$-membership, required
$C$-direction membership, middle-line membership, and preservation of the
specified dyadic bin pair,
\[
L_{z,w,j}=|K_A\cap K_C\cap K_B\cap K_J|. \tag{7}
\]
Separate viability of $A_t$ and $C_t$ does not imply $B_t\in G$.

### An exact $A$-reservoir, with a positive exponent surplus

Define
\[
F_{r,z}=\{a\in G:P_r(a)=z\},\qquad n_{r,z}=|F_{r,z}|.
\]
For a realized walk with $Z_r=z$ and $\xi_0=P_s(A)$,
\[
K_A=\{P_s(a)-\xi_0:a\in F_{r,z}\},\qquad |K_A|=n_{r,z}. \tag{8}
\]
This is an exact reservoir on which the $A$-failure fraction is zero.  It uses
full lines, not merely popular differences of directions.

Because $A$ is marginally uniform on $G$, the law of $Z_r$ is
$\Pr(Z_r=z)=n_{r,z}/|G|$.  Hence the exact identity
\[
\mathbb E\log n_{r,Z_r}=\log|G|-H(Z_r) \tag{9}
\]
holds.  The outer support cap gives
$\mathbb E\log n_{r,Z_r}\ge(h-1+o(1))\log M$.
More quantitatively, for every $\delta>0$,
\[
\Pr\!\left(n_{r,Z_r}<|G|M^{-1-\delta}\right)
\le |P_r(G)|M^{-1-\delta}=M^{-\delta+o(1)}. \tag{10}
\]
Choosing $\delta$ to tend to zero sufficiently slowly therefore gives
$n_{r,Z_r}=M^{h-1-o(1)}$ on sampled-walk probability $1-o(1)$.

At saturation, the requested exponent is smaller by a fixed positive margin:
\[
(h-1)-\ell=\frac{(h-1)(2-h)}h>0\qquad(1<h<2). \tag{11}
\]
Thus all remaining common-shift work can be performed inside the same outer
projection fiber, and even a power-density loss no larger than (11) would not
consume its exponent.  This does **not** prove the required $C/B$ survival or
its weighted dyadic version.

## 3. Exact degree-bin accounting

Condition on $O=(Z_r,W_r)$ and let $\Xi$ be the legal reconstructed walk, with
its genuine posterior law.  Let
\[
J=\left(\left\lfloor\log_2\deg_s(P_s(B))\right\rfloor,
       \left\lfloor\log_2\deg_v(P_v(C))\right\rfloor\right).
\]
Within one $(O,J)$ stratum, two posterior weights differ by a factor at most
$4$: each degree in a dyadic bin varies by a factor less than $2$.  If the
stratum has $L_j>0$ elements, its largest conditional atom is at most $4/L_j$,
and therefore
\[
\log L_j-\log4\le H(\Xi\mid O,J=j)\le\log L_j. \tag{12}
\]
Zero strata have probability zero and use $\log0:=0$ only in the expectation
notation.  Since $J$ is a function of $\Xi$, the entropy chain rule gives
\[
\mathbb E\log L_J-\log4
\le H(\Xi\mid O)
\le \mathbb E\log L_J+2\log(1+\lfloor\log_2|G|\rfloor). \tag{13}
\]
There are at most $1+\lfloor\log_2|G|\rfloor$ labels in each coordinate.
Finally, (1) and the recovery maps give
\[
H(\Xi\mid Z_r,W_r)=H(A\mid Z_r,Y). \tag{14}
\]
Because $|G|=M^{h+o(1)}$, both additive errors in (13) are $o(\log M)$.  This
is the complete degree-bin loss; no positive net margin is spent on $J$.

## 4. The two cuts on the full maximizing branch

We continue with the same pinned source convention
$P_\ell(a,d)=a+\ell d$; no coordinate conversion is made or needed.  No
shift-direction formula is used in the entropy estimate.

We recall the entropy consequence of the full premises, with normalized
entropies.  Let $x_t=H(P_t(B))$, $y=H(Y)$, and let $q$ be the moving-triple
supremum of $Q(s;u,v)=H(P_u(A),P_v(B))$.  On the maximizing subsequence every
other available moving triple has pair entropy at most $q+o(1)$.  The chain
law and conditional independence give
\[
H(A,B)=2h-x_s+o(1),\quad H(B,C)=2h-x_v+o(1),
\]
\[
H(A,B,C)=3h-x_s-x_v+o(1),\qquad
H(A\mid Y)=3h-x_s-x_v-y+o(1). \tag{15}
\]

**First cut.**  For nonzero small $\lambda$, put $W=P_s(B)+\lambda D$ and
$z=H(W)$.  Recovery of $C$ from $(B,W)$ gives
$H(B\mid W)=2h-x_v-z+o(1)$.  For $t\ne s,v$, put
$t'=v+\lambda(t-v)/(t-s)$.  The projective identity expresses $W$ using
$P_t(B)$ and $P_{t'}(C)$, so moving $q$-maximality gives
$H(P_t(B),W)\le q+o(1)$ on a suitable bounded translate of every fixed finite
witness.  Applying the conditional graph entropy inequality and then letting
its exponent $\gamma\downarrow h$ yields
\[
2h-1-z\le h(q-z)+o(1),\qquad
z\le z_0+o(1),\quad z_0=\frac{hq-2h+1}{h-1}. \tag{16}
\]
The worst-moving-witness subsequence argument makes this uniform for nonzero
small $\lambda$ in Davis's smaller-height range.

**Second cut and saturation.**  From $(X,Y)$ one recovers $D,C,V$.  Therefore
\[
H(A\mid Y)\le x_u+2h-x_s-q+o(1),
\]
which, with (15), implies
\[
y\ge h+q-x_u-x_v+o(1). \tag{17}
\]
For every available $r\notin F\cup\{s,u\}$ in the smaller-height range, (1),
(16), and the outer projection cap give the uniform joint cap
\[
H(Y,Z_r)\le 1+z_0+o(1). \tag{18}
\]
Apply the conditional graph entropy inequality to $A\mid Y$ using a finite
witness satisfying (18).  Since $x_s,x_v\le1+o(1)$,
\[
3h-2-y\le h(1+z_0-y)+o(1). \tag{19}
\]
Write $\rho=2-q\ge0$ and $F(h)=h^3-4h+2$.  Substitution of $z_0$ into
(17)--(19), followed by $\gamma\downarrow h$, gives
\[
h-\rho+o(1)\le y\le
h-\frac{F(h)}{(h-1)^2}-\frac{h^2\rho}{(h-1)^2}+o(1). \tag{20}
\]
Equivalently $F(h)+(2h-1)\rho\le o(1)$.  On Davis's assumed range
$h\ge\alpha$, both terms are nonnegative, so
\[
h=\alpha,\qquad q=2,\qquad y=h+o(1).
\]
Since $2=q+o(1)\le x_u+x_v+o(1)\le2+o(1)$, also $x_u=x_v=1+o(1)$.
At $q=2$, $z_0=1/(h-1)$.  The cubic identity
\[
h\left(1+\frac1{h-1}-h\right)=2h-2 \tag{21}
\]
and (15),(19) now force $x_s=1+o(1)$.  Consequently
\[
a_y:=H(A\mid Y)=2h-2+o(1)=a+o(1),
\]
and $H(X,D)=h+1+o(1)$, hence $H(X\mid Y)=1+o(1)$.

## 5. Reverse entropy and the legal-walk expectation

Put $b_r=H(Z_r\mid Y)$ and $w_r=H(A\mid Z_r,Y)$, still normalized.  By (18)
and $y=h+o(1)$,
\[
b_r\le 1+\frac1{h-1}-h+o(1)=\frac ah+o(1), \tag{22}
\]
where the equality is (21).  The exact recovery identity (2) gives
$a_y=b_r+w_r$, so uniformly on the stated moving-height family,
\[
\boxed{\quad w_r\ge(1-1/h)a_y+o(1).\quad} \tag{23}
\]
Equivalently, $I(Z_r;D\mid Y)=H(X\mid Y)-w_r$ satisfies the frozen
conditional-information bound.  This step uses the joint cap before
conditioning; it does not assert conditional data processing from
$I(Z_r;D)=0$.

Returning to unnormalized entropies, (14) and (23) give
$H(\Xi\mid Z_r,W_r)\ge\ell\log M+o(\log M)$.  The lower inequality in (13)
therefore proves
\[
\boxed{\quad
\mathbb E\log L_{Z_r,W_r,J}\ge
\left(1-\frac1h\right)a_y\log M+o(\log M).\quad} \tag{24}
\]
The expectation is under the genuine chain law.  Uniformity in $r$ is
inherited from (16),(18), and the worst-parameter subsequence formulation;
the degree-bin errors are uniform and only $O(\log\log|G|)$.

This proves the literal frozen target without needing to assert the stronger
sufficient condition that a typical reservoir has $o(1)$ failure fraction in
all four membership tests.

## 6. Distinct-projection collision budget and its limitation

Fix $y,j$, and let $S_{y,j}$ be all legal walks with $Y=y$ and bin pair $j$.
Each is uniquely identified by its first line $A$.  Write $N=|S_{y,j}|$ and
let $n_{r,z}$ be the number with $P_r(A)=z$.  For compatible observations,
$n_{r,z}=L_{z,w,j}$: equation (1) shows that $y,z$ already determine $w$.
Two distinct affine lines agree at at most one projection parameter.  Hence,
for every finite set $R$ of distinct admissible parameters,
\[
\boxed{\quad
\sum_{r\in R}\sum_z\binom{n_{r,z}}2\le\binom N2.\quad} \tag{25}
\]

There is also a weighted identity.  For any probability law $\nu$ on a finite
set of lines, let $\Delta=\Pr(A=A')$ and
$C_r=\Pr(P_r(A)=P_r(A'))$ for independent $A,A'\sim\nu$.  Then
\[
\boxed{\quad
\sum_{r\in R}(C_r-\Delta)
=\Pr(A\ne A',\ \text{their unique meeting parameter lies in }R)
\le1.\quad} \tag{26}
\]
The diagonal terms cancel exactly and the off-diagonal events are disjoint.

The height roster must not be treated as polynomial in the tensor scale.  At
most $2T^2+1$ rational numbers have height at most $T$ (split by sign and use
$0$ separately).  One may choose $T'\to\infty$ with
$\log T'=o(\log T)$ and $\log T'=o(\log M)$, for example by taking
$\log T'=(\min(\log T,\log M))^{1/2}$.  Thus
$|R(T')|=M^{o(1)}$, and after a subsequently chosen Cartesian power it is also
$B_0^{o(1)}$.  For fixed $\tau>0$, a sum of $|R(T')|$ terms of size
$B_0^{-\tau+o(1)}$ is $o(1)$.  Therefore (26) does not contradict simultaneous
good projection bounds in the actual quantifier order.

More fundamentally, (25)--(26) have the wrong polarity to prove large reverse
fibers.  An oversized projection entropy makes the off-diagonal collision
cost smaller, not larger.  Below $\alpha$, with the formally imposed
saturated scalar values, the old cut gives only
\[
b_r\le\frac ah+\delta(h)+o(1),\qquad
\delta(h)=-\frac{h^3-4h+2}{h(h-1)}>0. \tag{27}
\]
The exact missing improvement can be written
$H(Y,Z_r)\le h+a/h+o(1)$.  Neither (25) nor (26) supplies it.  Accordingly,
this note claims closure only on the actual full maximizing branch described
at the outset, not a new below-cubic theorem.

## 7. Controls and claim boundaries

`controls.py` in this directory checks, using exact rational arithmetic and
finite enumeration:

* the source-convention identities (4)--(6) and the affine identity (1),
  with the opposite convention checked only as a separate algebraic observation;
* the scalar identities (3), (11), (21), and (27);
* the exact $A$-fiber law (9) on a nonuniform projection-fiber example;
* the weighted collision identity (26), including subtraction of the diagonal,
  on a nonlinear graph with a nonuniform line law.

`verification.txt` records the actual run.  These are finite controls for the
algebra and counting identities, not substitutes for the asymptotic proof in
Sections 4--5 and not full-premise below-cubic models.
