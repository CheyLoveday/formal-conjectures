# Saturated full-chain control and the exact remaining implication

## Outcome and scope

This note does **not** prove the conditional reverse-fiber bound and does **not**
construct a counterexample under all the Davis premises.  It gives a stronger
adverse control than a scalar or one-witness model: a deterministic graph and
the complete three-line sampling law, with unique directions, every recovery
map, conditional independence, local available-$q$ maximality, the saturated
values $y=h$ and $a_y=2h-2$, and all of the restricted-sum entropy input (6).
At a tested slope the reverse fiber is zero with a fixed positive defect.

The construction has only two small outer projections.  Its defective slope is
explicitly not available under the growing-height outer cap.  Consequently it
proves that the omitted global cap/uniformity hypotheses, rather than any local
chain identity or source (6), must supply the missing implication.  No finite
graph exponent and no Green 37 closure is claimed.

## 1. The numerical gap in the old cut

Write $p_r=H(P_r(A)\mid Y)$.  Since $P_r(A)$ is a function of $A$,

$$a_y=p_r+w_r,$$

so the target is exactly $p_r\le a_y/h+o(1)$.  In the saturated branch
$a_y=2h-2$, while the published second cut supplies only

$$p_r\le b:=1+\frac1{h-1}-h+o(1).$$

The exact gap is

$$\boxed{\quad b-\frac{a_y}{h}
 =-\frac{h^3-4h+2}{h(h-1)}.\quad}$$

Thus the old cut closes the target at the cubic root, where this expression is
zero, but not in the below-cubic saturated branch.  For example, at $h=5/3$,

$$a_y=\frac43,\qquad \frac{a_y}{h}=\frac45,\qquad b=\frac56,
\qquad b-\frac{a_y}{h}=\frac1{30}.$$

Equivalently, the required individual first-cut strengthening is

$$z\le h+1-\frac2h,$$

whereas the existing $q$-supremum argument gives only
$z\le z_0=1/(h-1)$.  At $h=5/3$ these bounds are respectively $22/15$ and
$3/2$.  This is the precise cut deficit, not an unconditional-to-conditional
data-processing issue alone.

## 2. A deterministic graph with a complete saturated chain

Let $p\ge5$ be prime, put $M=p^3$ and $h=5/3$, and work in
$\mathbb H=\mathbb F_p^5$.  Define

$$S(l,m,n)=(0,0,l,m,n),\qquad
  U(a,b,c)=(a,b,c,0,0).$$

A line is specified by $(l,m,n,a,b)\in\mathbb F_p^5$.  Its intercept and
direction are

$$\ell(l,m,n,a,b)=\bigl(S(l,m,n),\ d(l,m,n,a,b)\bigr),$$

where

$$d(l,m,n,a,b)=(a,b,l+am+bn,-m,-n).$$

Let $G$ be the set of all these $p^5$ lines.  A direction determines its line:
from $d=(d_0,\dots,d_4)$ recover

$$a=d_0,\quad b=d_1,\quad m=-d_3,\quad n=-d_4,\quad
l=d_2-am-bn.$$

Hence directions are unique and $|G|=p^5=M^{5/3}$.  With
$P_t(a,d)=a+td$, direct calculation gives

$$P_0(\ell)=S(l,m,n),\qquad
P_1(\ell)=(a,b,2l+am+bn,0,0).$$

Both projection images have exactly $p^3=M$ values.

### The chain law

Take $B$ uniform on $G$.  Given $B$, choose $A$ uniformly in its $P_0$-fiber
and $C$ uniformly and independently in its $P_1$-fiber.  Thus $s=0$ and
$u=v=1$.  Parameterize

$$B=(l,m,n,a,b),\qquad A=(l,m,n,e,f).$$

If $w_3=2l+am+bn$, the $C$-fiber is parameterized by $\mu,\nu\in\mathbb F_p$,
with

$$C=(l',\mu,\nu,a,b),\qquad
l'=\frac{w_3-a\mu-b\nu}{2}.$$

The nine underlying field variables are independent and uniform, so
$H(A,B,C)=9\log p$ exactly.  Both $A$ and $C$ are uniform on $G$; also
$H(A,B)=H(B,C)=7\log p$.  The variables $A,C$ are independent given $B$.
Moreover $C$ depends on $B$ only through $V=P_1(B)$, so after averaging over
$B$ in a $V$-fiber, $A$ and $C$ are independent given $V$.  Consequently
$X=P_1(A)$ and $D=d(C)$ are independent given $V$, and $D$ determines $C$ by
direction uniqueness.

## 3. Exact $q$ saturation and all restricted sums

The maximizing-pair variables are

$$X=(e,f,2l+em+fn,0,0),\qquad
V=(a,b,2l+am+bn,0,0).$$

Each of $X$ and $V$ is uniform on a set of size $p^3$, so
$x_s=x_u=x_v=1$ after normalization by $\log M=3\log p$.

Consider a pair $(X,V)$.  Write its two displayed third coordinates as
$\xi,\eta$.  The preimage equations in $(l,m,n)$ are

$$2l+em+fn=\xi,\qquad 2l+am+bn=\eta.$$

* If $(e,f)\ne(a,b)$, subtracting gives a nonzero linear equation in
  $(m,n)$.  It has $p$ solutions, and $l$ is then determined.  The pair has
  multiplicity $p$ and probability $p^{-6}$.
* If $(e,f)=(a,b)$, a pair occurs only when $X=V$.  Then $(m,n)$ are
  arbitrary and $l$ is determined, giving multiplicity $p^2$ and probability
  $p^{-5}$.

There are $p^6-p^4$ pairs of the first kind and $p^2$ of the second.  Therefore

$$\boxed{\quad H(X,V)=(6-p^{-2})\log p,\qquad
q=2-\frac1{3p^2}.\quad}$$

With the declared two-slope available set $\{0,1\}$, the joining parameters
force $u=v$, so this is also the local available-$q$ maximum.  It is not the
global growing-height supremum required by Davis.

Given $V$, the variable $C$ has exactly $p^2$ equally likely values, and $D$
determines $C$.  Thus $H(D\mid V)=2\log p$.  Conditional independence and the
fact that $V$ is a function of $D$ give

$$H(X,D)=H(X,V)+H(D\mid V)=(8-p^{-2})\log p.$$

Finally, for **every** $\lambda\in\mathbb F_p$, let $L=D+\lambda X$.  Since
$L\in\mathbb H$, $H(L)\le5\log p$.  Conversely $(L,X)$ determines $(D,X)$, so

$$H(L)\ge H(D,X)-H(X)=(5-p^{-2})\log p.$$

Hence $H(D+\lambda X)=h\log M+o(\log M)$ uniformly in $\lambda$.  This is the
whole local entropy content of source (6), not merely the pair entropy.

## 4. Saturated $Y$, exact entropies, and the defect

Take $c=1$, so $Y=X+D$.  In coordinates,

$$\begin{aligned}
Y={}&(e+a,\ f+b,\
2l+em+fn+w_3-l',\ -\mu,\ -\nu).
\end{aligned}$$

For every prescribed $Y\in\mathbb H$, exactly $p^4$ chain tuples map to it.
Indeed, $\mu,\nu$ are read from $Y_3,Y_4$.  Choose $a,b,m,n$ freely, put

$$e=Y_0-a,\qquad f=Y_1-b,$$

and solve the $Y_2$ equation uniquely for $l$, using

$$Y_2=3l+em+fn+\frac{am+bn+a\mu+b\nu}{2}$$

and $3\ne0$ in $\mathbb F_p$.  Thus $Y$ is uniform on $\mathbb H$ and

$$H(Y)=5\log p=h\log M.$$

From $(A,Y)$ one recovers $a,b$ from $Y_0,Y_1$, then $\mu,\nu,l'$ and hence
$C$; $V=P_1(C)$ and $P_0(A)$ recover $B$.  This verifies the full recovery
$H(A,Y)=H(A,B,C)=9\log p$.  Therefore

$$a_y=H(A\mid Y)=4\log p,\qquad
\frac{a_y}{\log M}=\frac43,$$

and, since $(X,Y)$ and $(X,D)$ determine one another,

$$b_u=H(X\mid Y)=H(X,D)-H(Y)=(3-p^{-2})\log p,
\qquad \frac{b_u}{\log M}=1-\frac1{3p^2}.$$

In particular the necessary precursor
$b_u\ge(1-1/h)a_y+o(1)$ holds with ample room.

Now take $r=2$ and $Z=P_2(A)=2P_1(A)-P_0(A)$.  For
$A=(l,m,n,e,f)$,

$$Z=(2e,2f,3l+2em+2fn,-m,-n).$$

From $Z$ recover $e,f,m,n$ and then

$$l=\frac{Z_2-2em-2fn}{3}.$$

Thus $Z$ alone determines $A$, and

$$\boxed{\quad w_2=H(A\mid Z,Y)=0\quad}$$

for every $p$.  The requested normalized lower bound is instead

$$(1-1/h)a_y/\log M=\left(1-\frac35\right)\frac43=\frac8{15}.$$

So the defect is exactly $8/15$ in the exponent limit.  Also
$H(Z\mid Y)=a_y-w_2=a_y$, far above the old cap $b=5/6$.

## 5. Full-premise checklist and the remaining implication

| Premise | Status in this family |
|---|---|
| Graph, unique directions, uniform marginals | Exact |
| Complete $A,B,C$ sampling and conditional independence | Exact |
| Joining parameters $s=0,u=v=1$ | Exact |
| $x_s=x_u=x_v=1$ | Exact |
| $q\to2$ and local available-$q$ maximality | Exact formulas above |
| $H(X,D)=h+1+o(1)$ | Exact formula above |
| $H(D+\lambda X)=h+o(1)$ for every $\lambda$ | Exact two-sided bound above |
| $Y=X+D$, $y=h$, $a_y=2h-2$ | Exact |
| $(A,Y)$, $(X,Y)$, two-projection and direction recoveries | Exact |
| Outer size $|G|=M^h$ | Exact |
| Outer caps at $0,1$ | Exact |
| Outer cap at the defective slope $2$ | **Fails:** $P_2$ is injective on $G$, so $|P_2(G)|=p^5=M^{5/3}$ |
| Rational ambient extremal sequence | Not modeled: this is a finite-field local family |
| Growing-height uniformity and global available-$q$ supremum | Not modeled |

This is therefore not a full-premise counterexample.  It is an exact adverse
control for every proposed proof that uses only the local maximizing chain,
the recovery maps, source (6), and the saturated scalar entropies.

One sufficient closure condition is now explicit: prove the stronger uniform
cut $z\le h+1-2/h+o(1)$ for every coefficient used in the second cut.  This
condition is sufficient, not necessary.  Without it, a different argument
from the growing-height outer caps and global moving-$q$ supremum must still
exclude every available slope with $p_r>a_y/h$.  The exact missing universal
implication remains

$$\text{all full Davis premises}\ \Longrightarrow\ p_r\le a_y/h+o(1)
\quad\text{uniformly on the available smaller-height range}.$$

No unconditional mutual-information estimate, local $q=2$ assertion, or
conditional-independence identity alone can supply that implication, because
the family above satisfies all of those local inputs while violating the
reverse fiber at $r=2$.

At the actual cubic root the old cap has zero deficit and the standard
uniform second-cut argument does imply the target.  The open part is the
below-cubic saturated branch, where the explicit $1/(h(h-1))$-scaled cubic
gap above remains.

## 6. Runnable exact controls

`saturated_chain_control.py` uses only the Python standard library.  With
`--p 5` it exhausts all $p^5$ lines, all $p^7$ maximizing-pair tuples, and all
$p^9$ chain tuples.  It checks direction decoding, both good outer caps, the
explicit $P_2$ outer-cap failure and decoding, the exact pair multiplicities
and $q$ formula, uniform $Y$ fibers, and recovery of $B,C$ from $(A,Y)$ on
every chain tuple.  Probabilities are integer multiplicities; floating point
is used only for logarithms.

```text
$ python3 saturated_chain_control.py --p 5
p=5: N=p^3=125, |G|=p^5=3125, h=5/3
directions=3125; |P0(G)|=|P1(G)|=125; |P2(G)|=3125
q=1.986666666667 = 2-1/(3p^2); y=1.666666666667; a_y=1.333333333333
H(X,D)=2.653333333333; b_u=0.986666666667; w_2=0.0
target (1-1/h)a_y=0.533333333333; defect=0.533333333333
for every lambda: (5-p^-2)/3 <= H(D+lambda X) <= 5/3 (normalized)
PASS: exact multiplicities, direction uniqueness, P2 recovery, Y uniformity, AY recovery
LOCAL TWO-CAP CONTROL ONLY: P2 is injective, so growing-height availability fails.
```

The output is saved in `saturated_chain_control.out`.  A second exhaustive run
with `--p 7` also passed and is saved in `saturated_chain_control_p7.out`;
it gives $q=1.993197278912$, the same exact formula, and the same zero reverse
fiber.  These successful finite runs check the displayed general algebra; they
are not a universal proof and not a claim that the missing global premises hold.
