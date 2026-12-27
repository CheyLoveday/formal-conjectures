# Two-base variational flat face at the old cap

## Status and exact outcome

This is a **bounded multi-fiber entropy certificate**, not a uniform proof of
Green 37 and not a full-premise counterexample.  Its objects are explicit
polymatroids/entropy assignments, **not probability laws or graphs**.

The accepted round-09 two-base certificate gives one adverse point at
$h=5/3$.  This artifact proves the additional variational fact that the point
is not isolated in the old-cap face.  There is an exact nonzero integer
direction $\mathbf d$ such that, with the base table $\mathbf h_0$ stored in
`variational_certificate.py`,

$$\boxed{\quad \mathbf h(\tau)=\mathbf h_0+\tau\mathbf d,\qquad
0\le\tau\le\frac14\quad}$$

satisfies every constraint in the same encoded two-base polytope.  Throughout
the segment, both distinct bases satisfy

$$H(Z_r,Y)=H(Z_t,Y)=\frac52,\qquad
b_r=b_t=\frac56,\qquad w_r=w_t=\frac12,\qquad K_r=K_t=0.$$

Thus stationarity, isolation, or a local derivative test inside this encoded
polytope cannot prove the required $37/15$ cap.  The step $1/4$ is exactly
maximal along $\mathbf d$, not a numerical step size: one Shannon conditional
mutual information becomes zero there and would be negative for every larger
step.

No differentiation in the rational slope, height $h$, or moving-$q$ parameter
is asserted.  In particular, $\tau$ is an entropy-polytope parameter, **not** a
moving rational height.  No growing-height or genuine sampled-walk realization
of the segment has been found.

## 1. Exact genuine-chain cross-fiber identities

Before describing the entropy obstruction, I record the two-base identities
that motivated the variational test.  These identities hold for the genuine
finite sampled chain.  Put

$$O_r=(Z_r,W_r),\qquad U=P_s(A)=P_s(B),\qquad D=d(C),$$
$$W_r=U+\lambda_rD,\qquad
\lambda_r=c\frac{r-s}{r-u}.$$

For distinct available $r,t$:

1. $(Z_r,Z_t)$ recovers $A$, and $(A,Y)$ recovers $D$, then $C$ by direction
   uniqueness, then $B$ from its two meeting projections.  Hence
   $(O_r,O_t)$ recovers the whole chain and
   $$H(O_r,O_t)=H(A,B,C).$$
   Since $H(O_t\mid O_r)=H(A,B,C)-H(O_r)$, this also gives
   $H(O_t\mid O_r)=w_r$ in the notation $w_r=H(A\mid O_r)$.
2. If $\lambda_r\ne\lambda_t$, subtraction gives
   $$W_r-W_t=(\lambda_r-\lambda_t)D,$$
   so $(W_r,W_t)\leftrightarrow(U,D)$ and
   $$H(W_r,W_t)=H(U,D),\qquad H(W_r\mid U)=H(D\mid U).$$
3. Define $L_r=I(Z_r;U\mid W_r)$.  Given $W_r$, the variables $U$ and $D$ are
   information-equivalent; given $W_r,W_t$, the pair $(U,D)$ is recovered.
   Consequently
   $$L_r=I(Z_r;W_t\mid W_r),$$
   and a chain-rule expansion gives the exact identity
   $$w_r+H(W_r)+L_r=H(U,D).$$

Under $\mathrm{Sat}(h)$, the last two displays become
$H(W_r\mid U)=2h-2+o(1)$ and $H(U,D)=2h-1+o(1)$.  These identities are useful
for locating the missing constraint, but by themselves they do not improve
the old cap.  No same-base tensor recursion or unguarded BSG step is used.

## 2. Complete encoded premise list

The finite polytope is the one independently checked in the round-09
two-base obstruction.  It has eleven represented coordinates

$$A,U,V,D,X,Z,T,Y,W,S,E,$$

where $Z=Z_r$, $T=Z_t$, $W=W_r$, $S=W_t$, and $E=P_p(B)$ for a third
available parameter $p$.  The two distinct bases are $(Z,Y)$ and $(T,Y)$,
information-equivalent respectively to $(Z,W)$ and $(T,S)$.

### 2.1 Deterministic closure and recovery maps

The executable `closure` operation encodes exactly the following maps.

* $A$ determines $U,X,Z,T$, and any two distinct projections among
  $U,X,Z,T$ recover $A$.
* Direction uniqueness gives $D\leftrightarrow C$, so $D$ determines $V$.
* $U,V,E$ are projections of $B$ at distinct parameters; any two recover $B$
  and therefore the third.
* Any two of $X,D,Y$ determine the third, since $Y=X+cD$ and $c\ne0$.
* Any two of $U,D,W,S$ determine all four, using
  $W=U+\lambda_rD$, $S=U+\lambda_tD$, and $\lambda_r\ne\lambda_t$.
* The affine projective identities
  $$Y=\alpha_rZ+\beta_rW=\alpha_tT+\beta_tS,$$
  with nonzero coefficients, give $(Z,W)\leftrightarrow(Z,Y)$ and
  $(T,S)\leftrightarrow(T,Y)$.
* $(A,Y)$ determines $D$, then $C$, then $B$, so $(A,D)$ determines every
  represented variable.

The two first-cut $q$-caps additionally use the standard transformed
projections $F_r,F_t$ of $C$.  The identities
$(E,W)\leftrightarrow(E,F_r)$ and $(E,S)\leftrightarrow(E,F_t)$ are recorded
in the premise audit; these auxiliary coordinates are not needed in the
11-coordinate entropy table.

### 2.2 Saturated scalars and caps

The exact scalar inputs at $h=5/3$ are

$$H(A)=H(D)=H(U,V)=H(Y)=\frac53,$$
$$H(U)=H(V)=H(X)=1,\qquad H(A,D)=3,\qquad H(U,D)=\frac73,$$
$$H(X,D)=\frac83,\qquad H(X,V)=2.$$

The imposed outer, first-cut, and moving-$q$ caps are

$$H(Z),H(T),H(E)\le1,\qquad H(W),H(S)\le\frac32,$$
$$H(Z,V),H(T,V)\le2,$$
$$H(X,E),H(Z,E),H(T,E)\le2,\qquad H(E,W),H(E,S)\le2.$$

The first-cut caps use $z_0=1/(h-1)=3/2$.  The seven pair caps other than
$H(X,V)$ are moving-$q$ consequences on the stated finite available triples;
no global growing-height supremum is inferred from this finite selection.

### 2.3 Exact conditional independence and entropy inequalities

For every nonempty represented $A$-measurable collection $G$, the table
imposes

$$I(G;D\mid U)=I(G;D\mid V)=0.$$

These are the genuine-chain Markov laws, not accidental independences read
from the adverse assignment.

The encoded entropy rows are:

* every elemental monotonicity and elemental conditional-mutual-information
  inequality on all eleven variables;
* all $120{,}832$ direct conditional-Ingleton consequences with exact Markov
  and recovery antecedents;
* all $7{,}920$ ordered singleton-coordinate Zhang--Yeung inequalities;
* all $41{,}580$ singleton-coordinate MMRV inequalities of orders $2,3$ with
  pairwise disjoint arguments.

The direct conditional-Ingleton input is the valid implication
$$I(X;Y\mid C)=0,\quad H(C\mid X,Y)=0
\quad\Longrightarrow\quad
I(C;B)\le I(C;B\mid X)+I(C;B\mid Y)+I(X;Y).$$

The $V$-family uses $(C,X,Y)=(V,G,D)$.  The $U$-family is included only when
the deterministic closure proves $U=f(G,V)$.  No asymptotic or accidental
zero-information antecedent is used.

Arbitrary vector-group ZY/MMRV, product-copy inequalities, the full DFZ
closure, additional slopes, fresh graph inequalities, and a genuine legal
posterior are outside the finite coverage.

## 3. Exact variational segment

The base table $\mathbf h_0$ is written in full as `BASE` in the runnable
certificate, in units of $1/30$.  The direction $\mathbf d$ is zero except
on the following recovery-closed coordinates.  Entries below are the integer
changes in those same units.

| Closed set | $\mathbf d$ | Closed set | $\mathbf d$ |
|---|---:|---|---:|
| $VZ$ | $3$ | $VDZ$ | $3$ |
| $VT$ | $-1$ | $VDT$ | $-1$ |
| $UY$ | $3$ | $VY$ | $3$ |
| $VW$ | $-3$ | $VTW$ | $-3$ |
| $YW$ | $3$ | $VYW$ | $3$ |
| $VZYW$ | $3$ | $VZS$ | $3$ |
| $YS$ | $3$ | $VYS$ | $3$ |
| $VTYS$ | $3$ | $E$ | $3$ |
| $TE$ | $3$ | $YE$ | $3$ |
| $UVYE$ | $3$ | $WE$ | $3$ |
| $TWE$ | $3$ | $ZYWE$ | $-3$ |
| $ZSE$ | $-3$ | $TYSE$ | $-3$ |

Every encoded scalar, cap, Markov identity, deterministic recovery, and
entropy inequality is linear in these coordinates.  The runnable certificate
checks the two endpoints $\tau=0$ and $\tau=1/4$ with integer arithmetic.
Consequently convexity proves every inequality and every fixed scalar on the
whole real segment; no floating-point interpolation is involved.

Both old-cap bases and their joint recovery entropy remain fixed:

$$H(O_r)=H(O_t)=\frac52,\qquad H(O_r,O_t)=3,$$
$$H(O_t\mid O_r)=H(O_r\mid O_t)=\frac12.$$

Thus the construction respects clone degeneracy while varying genuinely
cross-fiber auxiliary coordinates.  For example,

$$H(E)(\tau)=\frac{20+3\tau}{30},\qquad
H(E,W)(\tau)=\frac{55+3\tau}{30},\qquad
H(E,S)(\tau)=\frac{55}{30}.$$

In particular, over the segment $H(E)$ moves from $2/3$ to $83/120$, while
$H(E,W)$ moves from $11/6$ to $223/120$.  All seven moving-$q$ caps remain
valid.  This is not an independent Cartesian product and is not a same-base
clone section.

### Exact maximality

The direction cannot be extended beyond $\tau=1/4$, because direct evaluation
of the stored tables gives

$$\boxed{\quad I(T;S\mid V)(\tau)=\frac{1-4\tau}{30}.\quad}$$

It equals $1/30$ at $\tau=0$, equals zero at $\tau=1/4$, and is strictly
negative for every $\tau>1/4$.  Hence $1/4$ is the exact maximum feasible
step along $\mathbf d$ already in the Shannon cone.

This proves a positive-dimensional old-cap face and supplies a precise
boundary witness for the end of the segment.  It does not prove that the face
has exactly dimension one, and no such claim is made.

## 4. Required arithmetic and exact residual

At $h=5/3$,

$$\frac52-\frac{37}{15}=\frac1{30},\qquad
\frac56-\frac45=\frac1{30},$$
$$\frac8{15}-\frac12=\frac1{30},\qquad
\frac1{30}-0=\frac1{30}.$$

The segment therefore distinguishes all four requested quantities exactly:
old joint cap $5/2$ versus target $37/15$, old conditional exponent $5/6$
versus $4/5$, reverse exponent $1/2$ versus $8/15$, and $K=0$ versus the
required $K\ge1/30$ in this sharpest profile.

The old two-term upper certificate remains sharp throughout the encoded
polytope:

$$H(O_r)=H(Z,W)\le H(Z)+H(W)\le1+\frac32=\frac52,$$

and similarly for $O_t$.  A local variational argument cannot improve this to
$37/15$ without adding a constraint that cuts the entire displayed segment.
Moreover, even excluding the sharpest face would not by itself finish Green
37: the full adverse window $0<\varepsilon\le1/30$ in
$w_r=8/15-\varepsilon$ would still require a uniform stability argument.

## 5. Full-premise audit

| Obligation | Exact status |
|---|---|
| Two-base/global escape | Two simultaneous bases $(Z,Y)$ and $(T,Y)$ plus the $B$-side coordinate $E$ and seven cross-$q$ caps; the new result is a nonzero cross-fiber tangent segment, not a tensor or clone recursion. |
| Outer caps | $H(Z),H(T),H(E)\le1$ checked at both endpoints. |
| First-cut caps | $H(W),H(S)\le3/2$ checked at both endpoints. |
| Moving-height uniformity | **Not realized.** The finite entropy specification is height-independent, but no growing-height graph sequence or worst-moving-parameter argument is supplied. $\tau$ is not a rational height. |
| Moving $q$-maximality | The finite displayed $Q\le2$ pair caps and $H(X,V)=2$ are encoded. Global moving-$q$ supremum transport is not modeled. |
| Conditional independence | Both exact $A$-measurable Markov families are checked on all represented subcollections. |
| Direction uniqueness | Used for $D\leftrightarrow C$ and the resulting $V/C$ recoveries. |
| Every represented recovery map | Listed in Section 2.1 and implemented by `closure`; auxiliary first-cut recoveries are recorded separately. |
| Genuine sampled-walk posterior | **Not modeled.** No legal support, degree bins $J$, weighted count, or posterior collision law is constructed. |
| Probability law or graph | **None.** These are polymatroids only, not a realization or full-premise counterexample. |
| Non-Shannon coverage | Exactly the finite conditional-Ingleton, singleton ZY, and singleton MMRV families listed above; no broader closure is claimed. |

The first remaining global implication for this direction is therefore:

> Supply a genuine growing-height/maximizing-chain or legal-posterior
> constraint whose entropy limit cuts the displayed old-cap segment, and use
> it to force $H(O_r)\le37/15+o(1)$ (equivalently $w_r\ge8/15+o(1)$ or
> $K_r\ge1/30+o(1)$ in the sharpest profile).  Then extend that exclusion
> uniformly to every defect $0<\varepsilon\le1/30$.

Within the encoded finite polytope no such constraint exists: every encoded
row holds on the whole segment.  A proof based only on local stationarity in
$h$, $q$, or the represented entropy coordinates would therefore have a gap.
The actual missing input must use graph realization, growing-height/global
$q$ geometry, legal support/posterior information, or a genuinely new
non-Shannon inequality outside the stated finite coverage.

## 6. Runnable control and actual result

Run from this member directory:

```bash
python3 -m py_compile variational_certificate.py
python3 variational_certificate.py
```

The control uses only the Python standard library and exact integer
arithmetic.  It replays $209{,}843$ rows at each endpoint, for
$419{,}686$ endpoint-row checks in total:

| Family per endpoint | Count |
|---|---:|
| Scalar/recovery/outer/first-cut/moving-$q$ rows | 25 |
| Elemental monotonicity | 11,264 |
| Elemental Shannon CMI | 28,160 |
| Exact Markov rows | 62 |
| Direct conditional Ingleton | 120,832 |
| Singleton Zhang--Yeung | 7,920 |
| Singleton MMRV, orders $2,3$ | 41,580 |
| **Total per endpoint** | **209,843** |

Linearity of every row covers the entire segment.  The script separately
checks the exact maximality formula, the auxiliary motion, all four $1/30$
residuals, and a deliberate $H(\varnothing)=1$ invalid-certificate rejection.
The actual successful output is saved in `variational_certificate.out` and
ends with `ALL 419686 EXACT ENDPOINT ROWS AND VARIATIONAL CONTROLS PASS`.
No numerical optimizer is used by the replay and no unrun asymptotic check is
claimed.
