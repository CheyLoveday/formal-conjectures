# Nonlinear saturated-chain adversary and its exact outer-cap boundary

## Status

I did **not** prove the uniform joint cap and did **not** construct an exact
full-premise counterexample.  The main object below is new: an asymptotic
nonlinear finite-field graph family with unique directions, a genuine legal
three-line law, exact scalar saturation on its two-slope maximizing branch,
and a fixed joint-cap violation.  It goes beyond an entropy assignment: every
output has an explicitly computed legal posterior and a constant legal count
in the unique degree stratum.

The obstruction is also exact.  At the defective slope, the outer projection
has exponent $4/3$, not the required $1+o(1)$.  Rational growing-height
extremality and the global moving-$q$ supremum are not realized.  Thus this is
a bounded direction-9 adverse object, not a win.  At $h=5/3$, the fixed joint
excess and reverse-entropy deficit are both $1/5$; this is not the sharpest
old profile $K_r=0$, whose outer entropy would be $x_r=1$.

## 1. The graph family

Let $p>2$ be prime and work in $\mathbb H=\mathbb F_p^5$.  Put
$M=p^3$, so the campaign normalization is $\log M=3\log p$ and
$N=p^5=M^{5/3}$.  For every $(l,m,n,a,b)\in\mathbb F_p^5$, define a line by

$$
P_0=(0,0,l,m,n),\qquad
 d=(a,b,-l/2+am+bn,-m,-n),
$$

where $P_t=P_0+t d$.  Let $G_p$ be the set of these $p^5$ lines.  Division by
$2$ is in $\mathbb F_p$.

**Direction uniqueness.**  From $d$ one reads $a,b,m,n$.  If its third
coordinate is $L$, then $l=2(am+bn-L)$.  Hence $d$ determines the line.
Consequently $d(C)$ and $C$ are information-equivalent throughout.

The first three projections are

$$
\begin{aligned}
P_0&=(0,0,l,m,n),\\
P_1&=(a,b,l/2+am+bn,0,0),\\
P_2&=(2a,2b,2(am+bn),-m,-n).
\end{aligned}
$$

Their exact support/fiber laws are:

* $P_0$ has $p^3$ values, each with $p^2$ lines;
* $P_1$ has $p^3$ values, each with $p^2$ lines;
* $P_2$ has $p^4$ values, each with $p$ lines.

For $P_1$, given $(a,b,w)$, the equation $w=l/2+am+bn$ determines $l$ for
each $(m,n)$.  For $P_2$, the displayed coordinates recover $(a,b,m,n)$ and
leave exactly $l$ free.  Therefore

$$
\frac{H(P_0)}{\log M}=\frac{H(P_1)}{\log M}=1,
\qquad \frac{H(P_2)}{\log M}=\frac43,
$$

under the uniform line law.  **The last equality is the failed available-$r$
outer cap.**  Declaring only $r=2$ exceptional would not supply a
 growing-height extremal sequence, and no such declaration is made here.

## 2. Genuine three-line chain and conditional independence

Use $s=0$, $u=v=1$, and $r=2$.  Sample $B$ uniformly on $G_p$, then sample
$A$ and $C$ independently and uniformly in the $P_0(B)$ and $P_1(B)$ fibers.
Parameterize them as

$$
\begin{aligned}
B&=(l,m,n,a,b),\\
A&=(l,m,n,e,f),\\
C&=(l',\mu,\nu,a,b),\\
l'&=l+2a(m-\mu)+2b(n-\nu).
\end{aligned}
$$

Here $(l,m,n,a,b,e,f,\mu,\nu)$ ranges uniformly over $\mathbb F_p^9$.
Thus the genuine walk law has exactly $p^9$ equally likely atoms and

$$H(A,B,C)=9\log p=3\log M.$$

Both $A$ and $C$ are uniform on $G_p$.  The joining fibers have constant
size $p^2$, so there is only one endpoint-degree/dyadic-$J$ stratum.

Define

$$
U=P_0(B),\quad V=P_1(B)=P_1(C),\quad D=d(C),
$$

$$
X=P_1(A),\quad Y=X+D,\quad Z=P_2(A),\quad W=U+2D.
$$

Here $\lambda_2=1(2-0)/(2-1)=2$.  The variables $U,V,X$ each have exactly
$p^3$ equally likely values, hence $x_s=x_u=x_v=1$ exactly.

The exact $U$-fiber product law is
$A\perp D\mid U$: given $U=(l,m,n)$, $A$ is uniform in its two-parameter
fiber and the residual variables determining $D$ do not involve $(e,f)$.
The other genuine-chain product law $A\perp D\mid V$ follows by averaging
$B$ in a $P_1$ fiber, equivalently by the same latent parameterization.
No independence is inferred after conditioning on $Y$ or on an output.

## 3. Exact recoveries, including both mandatory second-base maps

The following are exact on legal support.

1. Any two of $U,X,Z$ recover $A$.  Also $(U,V)$ recovers $B$, and $D$
   recovers $C$, then $V$.
2. From $(A,Y)$, recover $D=Y-X$, then $C$, $V=P_1(C)$, and $B$ from $(U,V)$.
   Hence $(A,Y)$ recovers the whole walk.
3. From $(U,W)$, recover $D=(W-U)/2$, then $C$ and $B$.  Likewise $(U,Z,Y)$
   and $(D,Z,Y)$ recover the whole walk.
4. The interpolation identities are
   $$X=\tfrac12Z+\tfrac12U,\qquad Y=\tfrac12Z+\tfrac12W.$$
   Thus $2Y=Z+W$, and any two of $Z,W,Y$ determine the third.  In particular
   $(W,Y)\mapsto Z$.
5. For a second algebraic test slope $t=-1$ (not claimed to satisfy an outer
   cap), put $T=P_{-1}(A)$ and $S=U+2^{-1}D$.  The same interpolation gives
   $$Y=-T+2S,$$
   so $(S,Y)\mapsto T$, and every pair among $T,S,Y$ determines the third.

The executable checks use exact integer decoders for every map on every
walk, not only entropy equalities.

For the required shift convention, no shift is used in the proof.  For
reference, under $P_\ell(a,d)=a+\ell d$, a fixed-$P_r$ shift satisfies

$$
P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t,
\qquad d(A_t)=d(A)-\frac{t}{r-s}.
$$

No opposite-sign convention is substituted.

## 4. Exact moving-pair entropy on the two-slope branch

Write the first two coordinates of $X,V$ as $(e,f),(a,b)$, and their third
coordinates as

$$\xi=l/2+em+fn,\qquad \eta=l/2+am+bn.$$

For a prescribed pair $(X,V)$:

* If $(e,f)\ne(a,b)$, subtracting the equations gives one nonzero linear
  equation in $(m,n)$, with $p$ solutions; then $l$ is determined.  There are
  $p^6-p^4$ such pairs, each with multiplicity $p$.
* If $(e,f)=(a,b)$, occurrence requires $X=V$.  Then $(m,n)$ is arbitrary and
  $l$ is determined, giving multiplicity $p^2$.  There are $p^3$ such pairs.

Every $(A,B)$ atom has probability $p^{-7}$.  Therefore the off-diagonal
pairs have probability $p^{-6}$ and the diagonal pairs probability $p^{-5}$,
and

$$
\boxed{H(X,V)=(6-p^{-2})\log p,}
$$

or

$$\boxed{q=2-\frac1{3p^2}\longrightarrow2.}$$

This is the exact local maximizing-pair formula on the two-slope branch.  It
is **not** a construction of Davis's global moving-height $q$-supremum.

## 5. Full $Y$ support and saturation

Using zero-based coordinate indices, the third coordinates of $D$ and $Y$
are

$$
D_{(2)}=-l/2-am-bn+2a\mu+2b\nu,
$$

$$
Y_{(2)}=em+fn-am-bn+2a\mu+2b\nu.
$$

The other coordinates of $Y$ are $Y_{(0)}=e+a$, $Y_{(1)}=f+b$,
$Y_{(3)}=-\mu$, and $Y_{(4)}=-\nu$.

For any prescribed $Y\in\mathbb H$, recover $\mu,\nu$ from its last two
coordinates and put $e=Y_0-a$, $f=Y_1-b$.  For every $(a,b)$ except at most
one degenerate pair, the third-coordinate equation is a nonzero linear
equation in $(m,n)$.  It has $p$ solutions, and $l$ is arbitrary.  Each such
$(a,b)$ therefore contributes exactly $p^2$ walks; the exceptional pair
contributes either zero or at most $p^3$ walks.  Consequently every
$Y\in\mathbb H$ occurs and

$$
\boxed{p^4-p^2\le |\{\text{walks}:Y=y\}|\le p^4+p^3.}
$$

Since there are $p^9$ walks and $p^5$ possible $Y$ values, every output
probability is $p^{-5}(1+O(1/p))$ uniformly.  Hence

$$H(Y)=5\log p+O(1/p),\qquad y=\frac53+o(1).$$

Recovery from $(A,Y)$ gives $H(A,Y)=9\log p$, so also
$a_y=H(A\mid Y)/\log M=4/3+o(1)$.

## 6. Exact legal output posterior and fixed violation

For $Z=P_2(A)$,

$$Z=(2e,2f,2(em+fn),-m,-n).$$

From $(Z,Y)$ one recovers $(e,f,m,n)$ from $Z$, then $(a,b)$ from the first
two coordinates of $Y$ and $(\mu,\nu)$ from its last two.  The remaining
third-coordinate equation does not involve $l$.  Exactly the $p$ choices of
$l$ remain, and every one gives a legal $A,B,C$ walk.  Therefore

* every occurring $O=(Z,Y)$ has exactly $p$ legal walks;
* the genuine posterior is uniform on those $p$ walks;
* there are exactly $p^8$ outputs, each having chain mass $p/p^9=p^{-8}$;
* $(Z,W)\leftrightarrow(Z,Y)$ by $2Y=Z+W$;
* in the unique $J$ stratum, $L_{Z,W,J}=p$ on every output.

In particular

$$
\boxed{H(Z,Y)=H(Z,W)=8\log p,}
$$

and

$$H(A\mid Z,Y)=H(U\mid Z,Y)=\log p.$$

At $h=5/3$ this gives the exact normalized values

$$
\boxed{\frac{H(Z,W)}{\log M}=\frac83,\qquad w_r=\frac13,}
$$

whereas the required values are $37/15$ and $8/15$.  The fixed residuals are

$$
\frac83-\frac{37}{15}=\frac15,
\qquad \frac8{15}-\frac13=\frac15.
$$

Directly in the weighted legal-walk formulation,

$$\frac{\mathbb E\log L_{Z,W,J}}{\log M}=\frac13,
\qquad \frac{8/15-1/3}{1}=\frac15.$$

This computation does not replace a Shannon bound by a collision bound.  In
fact $U$ and $D$ are each injective in $l$ on an output fiber.  Thus all $p$
walks have distinct $U$ and distinct $D$; off-diagonal collisions have
$U\ne U'$ and $D\ne D'$, consistently with $r=2\ne u=1$.  The posterior
collision probability is $1/p$ and the cross-$U$ fraction is $1-1/p$.
Although the last fraction tends to $1$, it does **not** meet the sufficient
scale $1-M^{-8/15+o(1)}=1-p^{-8/5+o(1)}$: the actual collision scale is
$p^{-1}$, much larger than $p^{-8/5}$.  No inference from large Shannon
conditional entropy to small collision probability is used.

The object does not realize the sharpest old profile: here $x_r=4/3$, not
$1$, so it does not address the old $K_r=0$ versus required $K_r\ge1/30$
profile.  It instead isolates a larger fixed violation available after that
outer cap is dropped.

## 7. Full-premise audit and first missing global lift

| Obligation | Exact status in this object |
|---|---|
| Outer caps | $P_0,P_1$ have exponent $1$; $P_2$ has exponent $4/3$ and **fails** the available-$r$ cap. |
| Moving-height uniformity | Not modeled. The exact formulas are uniform in $p$ for the fixed slopes $0,1,2$, not over a growing rational-height roster. |
| Moving $q$-maximality | The exact two-slope maximizing-pair value tends to $2$. No global moving-triple supremum is asserted. |
| Conditional independence | Exact genuine $A\perp D\mid U$ and $A\perp D\mid V$ laws; exhaustive at $p=3$, proved algebraically for every odd $p$. |
| Direction uniqueness | Exact for all $p^5$ lines. Off-diagonal $D\ne D'$ is asserted only at $r=2\ne u=1$. |
| Every recovery | Exact checks include full-walk recovery, $(U,W)$, $(D,O)$, all $Z,W,Y$ pairs, $(W,Y)\to Z$, and the second-base $(S,Y)\to T$ test at $t=-1$. |
| Legal support and genuine posterior | Every output has exactly $p$ legal walks, including the middle line. The posterior and $L_{Z,W,J}=p$ are computed directly. |
| Shift convention | Not used; the required $P_\ell=a+\ell d$ formula is stated without a sign change. |
| Rational/global graph sequence | **Absent.** This is a finite-field adverse family, not a rational growing-height extremal sequence. |
| Full-premise counterexample | **No.** The failed $P_2$ cap and missing global premises are explicit. |

For this adversary direction, the first missing global lift is now precise:

> Modify or embed this nonlinear family into a rational growing-height
> extremal sequence with $H(P_2)/\log M=1+o(1)$ and valid global moving-$q$
> maximality, while retaining scalar saturation and a genuine legal
> one-parameter posterior fiber of exponent $1/3$ on output mass $1-o(1)$.
> Such a lift would be an exact counterexample with fixed residual $1/5$.

For a positive proof, the corresponding missing global implication is to use
the restored outer cap, moving-height uniformity, and moving-$q$ maximality
to rule out fixed-mass legal posterior reservoirs of this kind whenever
$w_r<R(h)$.  The finite-field algebra alone cannot supply that implication.
This is a scoped residual, not another assertion that a sufficient collision
condition would suffice.

## 8. Other closure attempts and preserved negative checks

1. The checked round-09 1024-line integer zero-sum graph was also evaluated
   as a **rational** graph.  It has 1024 integer directions and three
   64-value rational projections.  All 12 genuine rational chain
   orientations gave $\max q=1.9188096557871168$ (floating diagnostic), and
   182 reduced rational coefficients of height at most 12 on the maximizing
   orientation gave $\min y=2.009485754870$.  Thus its mod-5 saturation
   failure is not repaired by rational interpretation.  See
   `rational_probe.py/.out` and `scan_coefficients.py/.out`.  The initial
   300-second partial run is preserved as `rational_probe.timeout-300s.*`;
   the completed optimized sweep exited zero.
2. An exact reformulation using three arithmetic-progression projections led
   to a search for small sets with every difference.  A 27-element cyclic
   search in $\mathbb Z/243\mathbb Z$ stalled far from full coverage
   (`ap_difference_basis.py/.out`).  Random quadratic graph components and
   unions were then tested with their genuine chain laws.  Random witness
   selection gave $q\approx1.747$; highest-frequency core assignments only
   improved to about $q=1.855$, with projection entropies about $1.39$ and
   reverse entropy below $0.05$.  These are failed constructions, not
   saturation controls; outputs are in `union_quadratic_p5*.out` and
   `union_quadratic_p7.out`.
3. These failures motivated the explicit nonlinear family above, where the
   scalar saturation and posterior calculations could instead be proved
   exactly.  No failed-saturation object is being promoted as a
   counterexample.

## 9. Executed checks

From this member directory:

```bash
python3 -u quadratic_saturation_control.py 3 \
  > quadratic_saturation_p3.out 2> quadratic_saturation_p3.err
python3 -u quadratic_saturation_control.py 5 \
  > quadratic_saturation_p5.out 2> quadratic_saturation_p5.err
```

Both commands exited zero with empty stderr.  The $p=3$ run exhausts 19,683
walks and both conditional-product laws.  The $p=5$ run exhausts 1,953,125
walks and uses the universal algebraic proof for conditional independence.
For each prime, the checker verifies direction uniqueness, exact projection
supports/fibers, all recovery decoders, the exact $q$ multiplicity histogram,
all $Y$ fibers, all output posterior sizes, and every legal walk count.  Its
final line before the scope warning is `EXACT INTEGER CHECKS PASS`.

The $p=5$ numerical values include

$$q=1.986666666667,\qquad y=1.666028317636,$$
$$H(Z,Y)/\log M=8/3,\qquad w=1/3,$$
$$L_{Z,W,J}=5\quad\text{on every one of }5^8\text{ outputs}.$$

No unrun $p=7$ control, rational lift, moving-height verification, or
full-premise claim is asserted.
