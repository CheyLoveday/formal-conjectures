# Full-premise adversarial synthesis: range restriction and dual-fiber signature

## Status and exact outcome

This is a **bounded obstruction artifact**, not a proof of the below-cubic
target and not a full-premise counterexample. It proves four exact things.

1. The separately imposed hypothesis `Sat(h)` is inconsistent for
   $1<h<3/2$. Thus the nonvacuous range is $3/2\le h<\alpha$.
2. Any fixed-exponent failure of the target must nearly saturate **both** old
   marginal caps. Exact signed windows for $x_r,z_r,K_r$ are given below.
3. Such a failure forces a precisely quantified subextremal $A\mid Y$ fiber,
   while the associated $B\mid W_r$ fiber is nearly extremal. In the sharpest
   old-defect case the first is strictly subextremal and the second is
   $h$-extremal.
4. Consequently, an adversary cannot be obtained from low-$x_r$, low-$z_r$,
   capped, XOR, or outer-only models. It must realize a specific dual-fiber
   extremality mismatch under every growing-height and genuine-chain premise.

The first unproved implication is isolated in Section 7. No finite check is
used as asymptotic evidence.

## 1. Source premises and notation

The setup is Davis's `strict.md`, Sections 1--2, with
$P_\ell(a,d)=a+\ell d$ and unique directions. The genuine chain chooses $B$
uniformly, then chooses $A,C$ independently and uniformly in the respective
$P_s(B)$- and $P_v(B)$-fibers. All entropies below are normalized by $\log M$.
Write

$$X=P_u(A),\quad D=d(C),\quad Y=X+cD,\quad Z_r=P_r(A),$$
$$W_r=P_s(B)+\lambda_rD,\qquad
\lambda_r=c\frac{r-s}{r-u},$$
where $r$ is available, $r\notin F\cup\{s,u\}$, and $r$ is in Davis's smaller
moving-height range. Put

$$a=2h-2,\qquad R=\left(1-\frac1h\right)a=\frac{2(h-1)^2}{h},$$
$$b_r=H(Z_r\mid Y),\qquad w_r=H(A\mid Z_r,Y),$$
$$x_r=H(Z_r),\qquad z_r=H(W_r),\qquad K_r=I(Z_r;W_r),$$
$$z_0=\frac1{h-1},\qquad b_0=1+z_0-h=\frac{h(2-h)}{h-1},$$
$$\delta=b_0-\frac ah=-\frac{h^3-4h+2}{h(h-1)}>0
\qquad(1<h<\alpha).$$

Under `Sat(h)`, the genuine chain law and conditional independence give

$$H(A,B)=H(B,C)=2h-1+o(1),\qquad H(A,B,C)=3h-2+o(1).$$

Direction uniqueness makes $C$ and $D$ information-equivalent. The exact
recoveries are:

* $(A,Y)$ determines $D$, then $C$, and then $B$ from its two joining values;
* $(X,Y)$ and $(X,D)$ determine one another;
* $(Z_r,X)$ determines $A$, since $r\ne u$;
* affine interpolation gives
  $$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r,$$
  so $(Z_r,Y)$ and $(Z_r,W_r)$ determine one another.

Consequently,

$$a=b_r+w_r+o(1),$$
$$w_r=3h-2-H(Z_r,W_r)+o(1)
     =3h-2-x_r-z_r+K_r+o(1). \tag{1}$$

The outer cap and the moving-$q$ first cut, uniformly in the stated range, are

$$x_r\le1+o(1),\qquad z_r\le z_0+o(1). \tag{2}$$

They also yield $b_r\le b_0+o(1)$ and hence the old lower bound

$$w_r\ge R-\delta+o(1)=3(h-1)-\frac1{h-1}+o(1). \tag{3}$$

All these inputs are used below; no stronger joint cap is assumed.

## 2. A premise restriction for $h<3/2$

The pair $(X,V)$, where $V=P_v(B)$, is a function of $(A,B)$. Therefore

$$q=H(X,V)\le H(A,B)=2h-x_s+o(1).$$

If $q=2$ and $x_s=1$ under `Sat(h)`, then $2\le2h-1+o(1)$, so $h\ge3/2$.
Thus for $1<h<3/2$ there is no sequence satisfying the separately imposed
full premise, and the displayed target is vacuous there. This does **not**
address $h=5/3$ or any other point in $[3/2,\alpha)$.

The same restriction follows from $w_u=2h-3\ge0$. It is not an endpoint
argument and does not use the cubic sign.

## 3. Exact signature of any fixed-exponent failure

Suppose, contrary to the uniform target, that for some fixed $\varepsilon_0>0$
there is a subsequence of available smaller-height parameters with

$$w_r\le R-\varepsilon_0+o(1).$$

Pass to a further subsequence on which the bounded normalized quantities
$x_r,z_r,K_r,w_r,b_r$ converge, and keep their names for the limits. All
subsequent displays are exact limit equalities or inequalities. Set
$\varepsilon=R-w_r\ge\varepsilon_0>0$.

Since $a=b_r+w_r$ and $a-R=a/h$,

$$\boxed{b_r=\frac ah+\varepsilon,\qquad
H(Z_r,W_r)=h+\frac ah+\varepsilon.} \tag{4}$$

Also,

$$\boxed{K_r=x_r+z_r-h-\frac ah-\varepsilon.} \tag{5}$$

Conversely (4)--(5) with $\varepsilon>0$ imply failure by exactly
$\varepsilon$. Using $K_r\ge0$ and (2) gives the necessary window

$$\boxed{0<\varepsilon\le\min(\delta,R),\qquad
0\le K_r\le\delta-\varepsilon,} \tag{6}$$
$$\boxed{x_r\ge1-\delta+\varepsilon+K_r,\qquad
z_r\ge z_*+\varepsilon+K_r,} \tag{7}$$

where

$$z_*:=z_0-\delta=h+1-\frac2h.$$

The bound $\varepsilon\le R$ is just $w_r\ge0$, equivalently $b_r\le a$. The
bound $\varepsilon\le\delta$ is the old cap $b_r\le b_0$. The more familiar
slightly weaker forms omit $+K_r$ in (7).

**Proof of (6)--(7).** Equation (5) and $x_r\le1,z_r\le z_0$ immediately give
$K_r\le\delta-\varepsilon$. The same equation, rearranged as
$x_r+z_r=h+a/h+\varepsilon+K_r$, proves (7) by using one marginal cap at a
time. Nonnegativity of $K_r$ gives the weaker forms without the $+K_r$ terms.
This rearrangement is also the form used in Section 4.
$\square$

Thus every adversary must almost saturate both old marginal bounds. In
particular, a model whose defect relies on $x_r$ being bounded away from $1$,
or $z_r$ being bounded away from $z_0$ beyond the displayed window, cannot be
a counterexample.

The old lower bound is nonnegative exactly when

$$R-\delta=3(h-1)-\frac1{h-1}
=\frac{3(h-1)^2-1}{h-1}\ge0,$$

namely $h\ge1+1/\sqrt3$. Hence the endpoint $\varepsilon=\delta$ is
entropically feasible only in that subrange; it includes $h=5/3$.

## 4. The dual-fiber extremality mismatch

### 4.1 The $A\mid Y$ fiber is strictly subextremal

At its own $P_r$-entropy scale, the conditional $A\mid Y$ population has size
exponent $a$ and projection exponent $b_r=a/h+\varepsilon$. Its exponent is
therefore

$$g_A:=\frac a{b_r}=\frac{a}{a/h+\varepsilon}
=\frac{h}{1+h\varepsilon/a}<h,$$

with the exact defect

$$\boxed{h-g_A=\frac{h^2\varepsilon}{a+h\varepsilon}.} \tag{8}$$

This is why a target failure cannot be refuted merely by invoking the
universal exponent-$h$ graph inequality: that inequality gives the opposite
one-sided estimate $a\le h b_r$. A counterexample is exactly a genuine
conditional population beating the inner extremality required by the target.
Tensor typicality can convert this entropy statement into graph-cardinality
language, but no such conversion supplies the missing exclusion.

### 4.2 The associated $B\mid W_r$ fiber is nearly extremal

The first-cut recovery $(B,W_r)\mapsto(C,D)$ and $x_v=1$ give

$$H(B\mid W_r)=2h-1-z_r.$$

For the finite-witness projections used in that cut, moving $q$-maximality
gives

$$H(P_t(B)\mid W_r)\le2-z_r.$$

Define the own-scale exponent ratio

$$\rho_B:=\frac{2h-1-z_r}{2-z_r}.$$

For $h>3/2$ the denominator is positive, and $z_r\le z_0$ implies
$\rho_B\le h$. Put $e=z_0-z_r\in[0,\delta-\varepsilon]$, where the upper
bound uses the weaker form of (7). The first-cut equality
$2h-1-z_0=h(2-z_0)$ gives the exact identity

$$\boxed{h-\rho_B=\frac{(h-1)e}{2-z_0+e}.} \tag{9}$$

The right side is increasing in $e$, so

$$\boxed{\rho_B\ge
 h-\frac{(h-1)(\delta-\varepsilon)}
 {2-z_0+\delta-\varepsilon}.} \tag{10}$$

Thus a failure forces the $B\mid W_r$ population to be nearly $h$-extremal,
with an explicit stability loss. In the sharpest old-defect case
$\varepsilon=\delta$ (when this is feasible), (6)--(7) force

$$K_r=0,\qquad x_r=1,\qquad z_r=z_0,\qquad \rho_B=h,$$

while (8) gives

$$g_A=\frac a{b_0}=\frac{2(h-1)^2}{h(2-h)}<h.$$

So a sharpest adversary must combine an **$h$-extremal $B\mid W_r$ fiber**
with a **strictly subextremal $A\mid Y$ fiber**. This is stronger than saying
only that some conditional graph is subextremal.

No claim is made that a fresh maximizing chain on the $B\mid W_r$ population
inherits `Sat(h)`. That missing fresh-chain transport is exactly why this
observation does not close the target by recursively applying Davis's
lifting argument.

## 5. The required $h=5/3$ arithmetic

Here

$$a=\frac43,\quad R=\frac8{15},\quad z_0=\frac32,\quad
b_0=\frac56,\quad\delta=\frac1{30},\quad z_*=\frac{22}{15}.$$

A failure $w_r=8/15-\varepsilon$ therefore requires

$$0<\varepsilon\le\frac1{30},\qquad
b_r=\frac45+\varepsilon,$$
$$x_r\ge\frac{29}{30}+\varepsilon+K_r,\qquad
z_r\ge\frac{22}{15}+\varepsilon+K_r,\qquad
0\le K_r\le\frac1{30}-\varepsilon.$$

The conditional $A\mid Y$ exponent satisfies

$$g_A=\frac{4/3}{4/5+\varepsilon}\in[8/5,5/3),$$

and (10) gives the uniform bound $\rho_B\ge13/8$ over all such failures.
At the sharpest value $\varepsilon=1/30$,

$$w_r=\frac12,\quad b_r=\frac56,\quad x_r=1,\quad
z_r=\frac32,\quad K_r=0,$$
$$\boxed{g_A=\frac85<\frac53=\rho_B.}$$

The requested success value remains $8/15$, not the old $1/2$. Nothing in
this artifact treats those two numbers as equal.

## 6. Adversarial synthesis requirements and excluded shortcuts

A full-premise counterexample must now do all of the following simultaneously:

* construct an actual rational extremal graph sequence with the uniform
  growing-height outer caps;
* choose a maximizing genuine chain with $q=2$ and all saturated values;
* on a moving available sequence $r\notin F\cup\{s,u\}$, satisfy the signed
  windows (4)--(8);
* realize the dual-fiber profile (9)--(10), including the exact sharpest
  profile when $\varepsilon=\delta$;
* preserve direction uniqueness, every recovery map, and the genuine
  posterior weights through degree stratification.

The earlier XOR, finite-field two-cap, capped, outer-only, and fixed-support
models do not meet these requirements. In particular, the local model with
$b_r=b_0$ tests only the scalar feasibility of (4), not the coexistence of
the outer caps, moving $q$-supremum, and dual-fiber structure. The full-chain
finite-field control with an injective defective projection likewise fails
the outer cap at that projection. Neither is a counterexample here.

There is also an equality-case trap. If $u=v$, then $A,B$ are i.i.d. given
their common $P_s$-value. Exact independence of $P_u(A)$ and $P_u(B)$ would
force conditional marginal laws to coincide and could yield strong structure.
But Davis's $q=2+o(1)$ is only asymptotic Shannon independence. The existing
full-chain $u=v$ control has $h=5/3$ and $q=2-O(p^{-2})$, so it directly
blocks promoting that exact equality argument to the asymptotic premise.

## 7. Full-premise audit and exact residual

| Obligation | Status in the argument |
| --- | --- |
| Outer projection caps | Used as $x_r\le1$; no cap is extended to $r=u$ or $r=s$ |
| Moving-height uniformity | All inequalities are applied on the alleged bad available subsequence; no fixed-to-moving interchange is added |
| Moving $q$-maximality | Used in $z_r\le z_0$ and in the $B\mid W_r$ projection cap |
| Conditional independence | Used in the genuine chain entropies and the sourced first cut; no conditional data-processing claim is made |
| Direction uniqueness | Used for $C\leftrightarrow D$ and the recoveries in Section 1 |
| Recovery maps | $(A,Y)\mapsto(A,B,C)$, $(Z_r,X)\mapsto A$, and $(Z_r,Y)\leftrightarrow(Z_r,W_r)$ are stated explicitly |
| Genuine sampled-walk law | All entropy identities start from that law; degree stratification changes the expected log count by only $o(\log M)$ |
| Common-shift reservoir | Neither constructed nor assumed; the entropy obstruction is independent of it |
| Shift convention | No shift is used in the deduction; the control separately verifies $d(A_t)=d(A)-t/(r-s)$ for $P_\ell=a+\ell d$, and exact $Y,W_r$ invariance |
| Full counterexample | **Not constructed** |
| Below-cubic proof | **Not obtained** |

The exact remaining implication is:

> Exclude the simultaneous occurrence of (4)--(10) on a genuine extremal
> maximizing chain, uniformly on Davis's available smaller-height range.
> Equivalently, prove that the near-extremality forced for $B\mid W_r$
> forbids the strictly subextremal $A\mid Y$ profile (8), or construct that
> dual-fiber profile with every full premise.

Even the sharpest profile is not known to be impossible: an extremal
$B\mid W_r$ fiber does not automatically inherit a fresh saturated
maximizing chain, and a subextremal $A\mid Y$ fiber is not by itself a
contradiction to the universal exponent-$h$ inequality. Naming either of
those assertions as proved would be a gap.

## 8. Runnable controls

`controls.py` uses SymPy and exact rational arithmetic. It checks:

* all scalar identities for $a,R,b_0,\delta,z_0,z_*$;
* the old-lower-bound threshold $1+1/\sqrt3$;
* the $A$-fiber exponent defect (8);
* the $B$-fiber identity (9) and its monotonicity;
* the exact $h=5/3$ window and both the uniform and sharpest $\rho_B$ values;
* the correct shift sign and exact $Y,W_r$ invariance;
* the scalar range consequence $h\ge3/2$.

Run from this member directory:

```bash
python3 controls.py
```

The actual output is saved in `controls.out`; it exits zero and ends with
`ALL EXACT ALGEBRA CONTROLS PASS`. These are algebra controls only. They do
not enumerate an asymptotic graph sequence and do not prove or disprove the
remaining implication.
