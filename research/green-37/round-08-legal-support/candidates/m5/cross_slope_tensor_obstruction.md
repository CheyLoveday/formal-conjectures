# Simultaneous cross-slope/tensor structure: exact clone degeneracy and a bounded obstruction

## Status and scope

This is a **bounded obstruction**, not below-cubic closure and not a
full-premise counterexample.  The main theorem is exact for Davis's genuine
sampled three-line chain.  It shows that simultaneous conditioning on several
slopes on one fixed output fiber has a degenerate entropy structure: every
nonempty joint section has the same residual entropy $w_r$.  Independent
tensoring only multiplies this value.  Thus a new argument must compare
different base fibers or create a genuinely fresh extremal chain.

A separate explicit quotient model at $h=5/3$ realizes the old projection
profile simultaneously at arbitrarily many abstract slopes, including all
pairwise recovery identities and the cross-slope collision budget.  Its
Cartesian powers preserve the profile.  It is only an adverse control for the
conditional-fiber/collision interface: it does **not** realize the global
extremal graph, the maximizing chain, the growing rational-height caps, or the
legal-walk posterior.  No such global realization is claimed.

At $h=5/3$ the exact remaining deficit is
$$R=\frac8{15},\qquad R-\delta=\frac12,\qquad
\delta=\frac1{30},\qquad \frac8{15}-\frac12=\frac1{30}.$$

## 1. Genuine-chain notation and recoveries

Use Davis's convention $P_\ell(a,d)=a+\ell d$.  Let
$$X=P_u(A),\quad D=d(C),\quad Y=X+cD,\quad Z_r=P_r(A),$$
$$\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.$$
Under $\mathrm{Sat}(h)$, normalized by $\log M$,
$$a:=H(A\mid Y)=2h-2+o(1),\qquad H(X\mid Y)=1+o(1).$$
For an available $r\notin F\cup\{s,u\}$, write
$$b_r=H(Z_r\mid Y),\qquad w_r=H(A\mid Z_r,Y),\qquad a=b_r+w_r+o(1).$$
The target is $w_r\ge R+o(1)$, where
$$R=\frac{2(h-1)^2}{h},\qquad \tau:=\frac ah=\frac{2(h-1)}h.$$

The following recoveries are exact before normalization:

* $(Z_r,X)$ determines $A$ when $r\ne u$.
* $(A,Y)$ determines $D$, then $C$ by direction uniqueness, then $B$ by the
  two distinct meeting parameters $s,v$.
* $(Z_r,Y)$ and $(Z_r,W_r)$ determine one another, since
  $$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r. \tag{1}$$
* Given $(Z_r,Y)$, each of $A,X,D$ determines the others with the
  observations.  Consequently
  $$w_r=H(X\mid Z_r,Y)=H(D\mid Z_r,Y). \tag{2}$$

No shift argument is used below.  For the avoidance of sign ambiguity, if one
does shift the meeting value at $s$ while fixing $P_r$, Davis's convention
gives $d(A_t)=d(A)-t/(r-s)$, never the plus sign.  The only difference of
$W$-variables used here is the shift-free identity (4).

## 2. The target is a bound on information loss

Let $x_r=H(Z_r)$.  Since $(Z_r,X)$ determines $A$ and $H(A)=h$, $H(X)=1$,
$$I(Z_r;X)=x_r+1-h+o(1).$$
Also $H(Y)=h$ and $H(Z_r,Y)=h+b_r$, so
$$I(Z_r;Y)=x_r-b_r+o(1).$$
Therefore the target $b_r\le\tau$ is exactly
$$I(Z_r;Y)\ge x_r-\tau+o(1),$$
or, equivalently,
$$\boxed{\quad I(Z_r;X)-I(Z_r;Y)\le\Delta+o(1),\qquad
\Delta=h-1-R=\frac{(h-1)(2-h)}h.\quad} \tag{3}$$
The old cap
$$b_r\le b_{\rm old}:=1+\frac1{h-1}-h=\frac{h(2-h)}{h-1}$$
only gives the loss bound $\Delta+\delta$, where
$$\delta=b_{\rm old}-\tau=-\frac{h^3-4h+2}{h(h-1)}>0
\qquad(1<h<\alpha).$$
Thus the missing improvement is exactly a fixed reduction $\delta$ in the
$X\to Y$ information loss.  At $h=5/3$, the old loss allowance is $1/6$, the
target allowance is $\Delta=2/15$, and their difference is $1/30$.
Equivalently, at the sharpest old marginals $x_r=1$ and
$z_r=z_0=1/(h-1)$, the discarded cross-information is $K_r=0$, whereas the
target requires $K_r=\delta$; indeed $1+z_0-h-b_{\rm old}=0$ and
$1+z_0-h-\tau=\delta$.

## 3. Same-base clone degeneracy on the genuine chain

Fix $r$ and the base observation $O_r=(Z_r,W_r)$, information-equivalent to
$(Z_r,Y)$.  Consider two kinds of additional variables:

1. $Z_t=P_t(A)$ for $t\ne r$;
2. $W_\mu=P_s(B)+\mu D$ for $\mu\ne\lambda_r$ (with the usual small-height
   parameters, although the recovery identity itself is purely algebraic).

**Theorem 1 (clone degeneracy).**  For every such additional variable $U$,
$$H(U\mid O_r)=w_r.$$
More generally, for every nonempty finite collection $U_1,\dots,U_m$ of these
variables,
$$H(U_1,\dots,U_m\mid O_r)=w_r.$$
After $n$ independent Cartesian products of the chain, every corresponding
nonempty conditional joint section has entropy $n w_r$.

**Proof.**  First let $U=Z_t$.  Since $t\ne r$, the two projections $Z_r,Z_t$
determine $A$.  Together with $Y$ (recovered from $O_r$), $A$ determines the
whole chain.  Conversely the chain determines $U$.  Hence
$H(A\mid O_r,U)=0$ and
$$H(U\mid O_r)=H(A,U\mid O_r)=H(A\mid O_r)=w_r.$$

Next let $U=W_\mu$.  Since $\mu\ne\lambda_r$,
$$W_\mu-W_r=(\mu-\lambda_r)D. \tag{4}$$
Thus $O_r,U$ determine $D$, hence $C$ by direction uniqueness.  They also
determine $Y$ from (1), then $X=Y-cD$, and finally $A$ from $(Z_r,X)$.  The
whole chain follows, and conversely $A,D$ determine $W_\mu$.  This proves the
same conditional entropy identity.

For a collection, condition first on one member.  It recovers the whole
residual chain, so every other member is deterministic given that member and
$O_r$.  The joint conditional entropy therefore equals the first member's
conditional entropy.  Cartesian-product additivity is immediate.  $\square$

In particular, $Z_u=X$ and $W_0=P_s(B)$ are included.  Applying the
conditional finite-slope graph inequality to $A\mid O_r$ through the
$Z_t$'s sees only the value $w_r$ and returns the inert estimate
$w_r\le(h+o(1))w_r$.  Adding the $W_\mu$'s does not produce a smaller or a
larger second-stage entropy.  This is the first precise obstruction to a
multidimensional discrete-intermediate argument on a fixed base fiber.

Theorem 1 does not forbid coupling *different* $O_r$ fibers, constructing a
fresh chain on a conditioned graph, or using an unconditional joint law.  It
shows why merely enlarging the same conditional section cannot supply the
missing $\delta$.

## 4. A realizable multi-slope fiber/collision profile at $h=5/3$

The following adverse control shows that the abstract projection and
collision constraints themselves do not exclude simultaneous failure.  Take
$q=2$ and choose the scale $\log M=6\log2$.  Let $\mathcal A$ be uniform on
$V=\mathbb F_2^8$.  Then
$$H(\mathcal A)=8\log2=\frac43\log M=a\log M.$$
Choose one two-dimensional subspace $N_u\subset V$ and, for any finite $m$,
three-dimensional subspaces $N_1,\dots,N_m\subset V$, all pairwise having
zero intersection.  Such choices exist; the executable control constructs
them for $m=4$, and the general finite-collection existence follows by
successively choosing a subspace outside finitely many proper Schubert
conditions over a sufficiently large field (and then changing $q$ and the
scale by the same factor).

Define $Q_u:V\to V/N_u$ and $Q_i:V\to V/N_i$.  Uniformity on the linear
subspace gives, in units of $\log M$,
$$H(Q_u)=1,\qquad H(Q_i)=\frac56,\qquad
H(Q_i,Q_j)=H(Q_u,Q_i)=H(\mathcal A)=\frac43=a$$
for every distinct $i,j$.  The joint identities follow from pairwise zero
kernel intersection.  Thus, if these are regarded only as abstract fiber
projections, they realize
$$b_u=1,\qquad b_i=\frac56=b_{\rm old},\qquad
w_i=a-b_i=\frac12$$
simultaneously at every $i$.  All are below the requested $w_i\ge8/15$ by
exactly $1/30$.

The same model satisfies the collision budget, not only Shannon identities.
For independent $\mathcal A,\mathcal A'$, put
$$C_i=\Pr(Q_i(\mathcal A)=Q_i(\mathcal A')),\qquad
\Delta=\Pr(\mathcal A=\mathcal A')=2^{-8},$$
with the analogous $C_u$.  Then
$$C_u=2^{-6},\qquad C_i=2^{-5}.$$
The off-diagonal collision events are disjoint: a nonzero difference in two
kernels would contradict their zero intersection.  Hence, exactly,
$$\sum_{\ell\in\{u,1,\dots,m\}}(C_\ell-\Delta)\le1.$$
For the executed case $m=4$, the sum is $31/256$.

On the $n$-fold Cartesian product $V^n$, use the block-diagonal projections
$Q_\ell^{\oplus n}$.  All entropies and kernel dimensions multiply by $n$,
pairwise recovery persists, and the normalized profile is unchanged.  The
executed $n=2$ control checks ranks $(12,10,10,10,10)$ in dimension $16$ and
rank $16$ for every pair.  This is the correct probability/tensor operation;
a Kronecker action on $V\otimes V$ would represent a different variable and
is not used.

**Boundary of the model.**  The $Q_i$ are arbitrary linear quotient maps, not
necessarily members of a graph pencil $P_t=L+tI$.  There is no outer extremal
sequence, maximizing three-line chain, $W_r$ law, moving $q$-supremum,
legal-support condition, dyadic posterior, or growing-height uniformity in
this model.  It therefore does not settle the target.  It does rule out a
proof that uses only the displayed conditional entropy profile, pairwise
recovery, and collision polarity, even after tensoring.

## 5. Why a direct linear-pencil promotion cannot work

There is also a general obstruction to promoting the adverse model naively to
a uniform linear-subspace graph.  Suppose directions form a linear space $V$,
$A$ is uniform on $V$, and $P_t=L+tI$.  Normalize entropies so that
$H(A)=h$.  If three distinct parameters $t_1,t_2,t_3$ have exact saturated
projection entropy $H(P_{t_i}(A))=1$, then
$$\dim\ker(P_{t_i}|_V)=h-1.$$
But $\ker(P_t|_V)$ is the kernel of the pencil at $-t$.  These kernels
are independent even if $L$ maps into a larger ambient space: if
$x_i\in\ker(L+t_iI)$ and $\sum_i x_i=0$, then $L^kx_i=(-t_i)^kx_i$ on these
particular vectors, and applying $L^k$ to the sum gives
$\sum_i(-t_i)^kx_i=0$ for every $k$; Vandermonde forces every $x_i=0$.
Consequently
$$3(h-1)\le h,\qquad\text{hence }h\le\frac32.$$
The same argument with $1+o(1)$ ranks gives $3(h-1)\le h+o(1)$ and the same
limit.  Cartesian products do not change the normalized exponents and so do
not evade it.

On the other hand, $\mathrm{Sat}(h)$ itself gives
$$0\le H(A\mid X,Y)=a-1=2h-3+o(1),$$
so the nonvacuous regime has $h\ge3/2$.  Consequently a uniform linear-pencil
model with three saturated projections cannot represent the nonvacuous
strict regime $3/2<h<\alpha$, in particular $h=5/3$.  Any full-premise
adversarial synthesis must be genuinely nonlinear or nonuniform.  This
theorem is not an obstruction for Davis's actual nonlinear finite graphs.

## 6. Scalar profile for the whole nonvacuous range (specification only)

For completeness, the scalar multi-slope constraints also admit a uniform
bad specification beyond the executed test case.  For
$3/2\le h<\alpha$, put $\beta=\min(1,b_{\rm old})$ and assign
$$b_u=1,\quad w_u=a-1,\qquad b_r=\beta,\quad w_r=a-\beta
\quad(r\ne u).$$
This satisfies $0\le b_r\le1$, the old cap, and every pairwise constraint
$$b_r+b_t\ge a,\qquad w_r\le b_t,\qquad w_u\le b_r,\qquad w_r\le b_u.$$
Indeed, when $\beta=1$ the inequalities follow from $a\le2$.  On the remaining
interval $b_{\rm old}\le1$, they follow from
$b_{\rm old}\ge a/2$ and $b_{\rm old}\ge a-1$; these are respectively
equivalent to
$$h^2-2h+\frac12\le0,\qquad 3h^2-7h+3\le0,$$
which hold throughout $3/2\le h\le\alpha$.  For the upper roots,
$F(3/2)=-5/8$, $F(17/10)=113/1000>0$, and $F'>0$ on $[3/2,\infty)$,
so $\alpha<17/10$; also $17/10<1+1/\sqrt2$ and
$17/10<(7+\sqrt{13})/6$.  Both lower roots are below $3/2$.  Finally:

* if $\beta=1$, then $w_r=a-1$ and $R-w_r=(2-h)/h>0$;
* if $\beta=b_{\rm old}$, then $w_r=R-\delta<R$.

This paragraph is an entropy **specification**, not a claimed entropy-vector
or graph realization away from the explicit $h=5/3$ model.  Its purpose is to
make the scalar residual exact throughout the range, not to weaken the global
premise boundary.

## 7. Premise and remaining-residual audit

* **Outer caps and moving heights.**  Theorem 1 is pointwise and has no height
  loss.  The quotient model respects the numerical conditional cap $5/6<1$
  but is not asserted to satisfy the outer growing-height cap.
* **Moving $q$-maximality.**  No scalar use of $Q_r\le2$ is presented as an
  improvement.  The genuine-chain recoveries used in Theorem 1 are compatible
  with the maximizing law, but the theorem does not prove that law's missing
  global inequality.
* **Conditional independence and direction uniqueness.**  Direction
  uniqueness is used exactly where $D$ recovers $C$.  The $A,D$ conditional
  independence given $V$ is not needed for clone degeneracy; hence clone
  degeneracy alone cannot exploit that premise.
* **All recovery maps and signs.**  Equations (1), (2), and (4), the two-line
  recovery $(Z_r,X)\mapsto A$, and $(A,Y)\mapsto(A,B,C)$ are stated
  explicitly.  No common-shift or opposite-sign convention is used.
* **Legal support and $J$.**  No legal same-$Y$/same-$J$ reservoir is
  constructed, and no posterior-weight statement is made.  The genuine
  degree-stratified conversion is therefore not replayed unnecessarily.
* **Tensorization.**  Independent products add all exact conditional
  entropies.  There is no hidden power loss to optimize and no fixed-power
  survival claim.

**Exact remaining obligation for this direction.**  Prove a new inequality
that couples different base fibers or a fresh legal chain and reduces the
information loss allowance from $\Delta+\delta$ to $\Delta$, uniformly in
Davis's smaller-height range.  Equivalently, improve $b_r$ by $\delta$, or
raise $w_r$ from the old extremal value $R-\delta$ to $R$.  At $h=5/3$ this is
exactly the residual $1/30$: $5/6\to4/5$ in projection entropy and
$1/2\to8/15$ in reverse-fiber entropy.  Same-base cross-slope/tensor sections
supply zero toward this residual.  Promoting the abstract bad fiber profile
to a full premise model would require a nonlinear, direction-unique,
growing-height extremal graph and a maximizing genuine chain, none of which
is supplied here.

## 8. Runnable checks

`controls.py` uses exact modular linear algebra, exact rational arithmetic,
and SymPy.  It checks the scalar identities including the information-loss
sign, equation (1), the minus shift sign, all quotient and pair-recovery
ranks, the exact collision sum, and the second Cartesian power.  The recorded
run is `controls.out` and ends with:

```text
ALL EXACT CONTROLS PASS (bounded adverse controls, not closure)
```

These are controls for the stated obstruction, not an asymptotic proof of the
target and not a full-premise counterexample.
