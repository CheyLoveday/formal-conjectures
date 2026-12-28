# Legal posterior copies versus conditional independence: an exact BSG obstruction

## Outcome and scope

I did **not** prove the uniform joint cap and did **not** construct a
full-premise counterexample. The bounded result below concerns the registered
output-weighted BSG route. It proves that legal same-output posterior copies,
although they solve the outer-only support problem, cannot inherit the
original product law's weak-dependence input on their natural additive
coordinates. This is an obstruction to that BSG implementation, not to the
target and not to a direct Shannon proof.

The theorem is exact for every finite direction-unique graph and its genuine
sampled three-line chain. It requires no saturation hypothesis. It gives no
asymptotic, growing-height, or moving-$q$ conclusion.

## 1. Exact chain and all recoveries used

Write $P_\ell(a,d)=a+\ell d$, and let the genuine sampler choose $B$
uniformly, then $A,C$ independently and uniformly in the $P_s(B)$- and
$P_v(B)$-fibers. Put

$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),$$
$$X=P_u(A),\quad Y=X+cD,\quad Z=P_r(A),\quad W=U+\lambda_rD,$$
$$\lambda_r=c\frac{r-s}{r-u},\qquad r\notin\{s,u\},\ c\ne0.$$

Direction uniqueness gives $D\leftrightarrow C$. The maps
$(U,Z)\leftrightarrow A\leftrightarrow(X,Z)$, $(A,Y)\leftrightarrow(A,D)$,
and $(U,W)\leftrightarrow(U,D)\leftrightarrow(B,C)$ are exact. With

$$\alpha_r=\frac{u-s}{r-s},\qquad \beta_r=\frac{r-u}{r-s},$$

one has $X=\alpha_rZ+\beta_rU$ and
$Y=\alpha_rZ+\beta_rW$. Both coefficients are nonzero, so **any two** of
$Z,W,Y$ determine the third, including $(W,Y)\mapsto Z$.

For a second available $t\notin\{s,u\}$, put $T=P_t(A)$ and
$S=U+\lambda_tD$. The same formula gives
$Y=\alpha_tT+\beta_tS$, hence explicitly

$$T=\alpha_t^{-1}(Y-\beta_tS),$$

which is the required $(S,Y)\mapsto T$ recovery. Any two distinct
projections among $U,X,Z,T$ recover $A$. No shift is used in the theorem;
the control separately verifies $d(A_t)=d(A)-t/(r-s)$ and exact $Y,W$
invariance under the common-shift formulas.

## 2. Genuine legal posterior

Fix an occurring output $o=(z,y)$ and set
$w_0=(y-\alpha_rz)/\beta_r$. For each $u$, let $A_{u,z}$ be the unique
ambient line determined by $P_s=u,P_r=z$, and define

$$d_u=\frac{w_0-u}{\lambda_r},\qquad
q_o(u)=\mathbf 1_{\{A_{u,z}\in G\}}\,\mu_u(d_u),$$

where $\mu_u$ is the genuine law of $D\mid U=u$, including its legal
middle-line support. If $Q_o=\sum_uq_o(u)$, then
$\Pr(U=u\mid O=o)=q_o(u)/Q_o$ and $\Pr(O=o)=Q_o/|G|$. Thus this is the actual
sampled-walk posterior, not an outer-membership model. Conditioning also on
a dyadic degree label $J$ only restricts these legal walks.

## 3. The compatibility theorem

**Theorem (legal-support/conditional-independence tradeoff).**
Let $O=(Z,Y)$ with $r\notin\{s,u\}$. On every occurring $O$-fiber, the
variables $U,A,X,D$ are pairwise information-equivalent. Consequently

$$\boxed{\quad H(U\mid O)=H(A\mid O)=H(X\mid O)=H(D\mid O)=w_r\quad}$$

and

$$\boxed{\quad I(A;D\mid O)=I(X;D\mid O)=w_r.\quad}$$

Moreover, $H(A\mid O,U)=0$. The same conclusions hold after adding any
walk-measurable label $J$ to the conditioning.

**Proof.** Given $O$, $(U,Z)$ recovers $A$, while $A$ determines $U$.
Likewise $(X,Z)$ recovers $A$, and $X=Y-cD$, $D=c^{-1}(Y-X)$. Hence all
four variables determine one another. Since $(A,Y)$ recovers the whole legal
walk, their common conditional entropy is $w_r$. Given $D$ and $O$, one
recovers $X$ and then $A$, so $H(A\mid D,O)=0$, proving the mutual-information
formula. Given $U$ and $O$, the whole walk is recovered, proving the final
assertion. Adding $J$ changes none of these recoveries. $\square$

More generally, let $E$ be any positive-mass event measurable with respect to
the legal walks on an $O$-fiber. The same deterministic recoveries persist
on $E$, so

$$I(A;D\mid O,E)=H(A\mid O,E).$$

Thus a walk-measurable conditioning cannot make the original summands
independent while retaining nonzero residual entropy: zero conditional
mutual information forces the posterior on $E$ to be trivial. A new
inverse-sum argument must therefore use different observations or extra
independent randomness, not merely further conditioning of the original
walks.

For two independent walks sampled from this posterior, each walk remains in
the legal same-output support. Off diagonal, $U\ne U'$ and $A\ne A'$; since
$r\ne u$, also $D\ne D'$. One may additionally condition on a common $J$.
Thus the copies are legal, but the original conditional-independence input
has become maximal within-walk dependence:

$$I(X;cD\mid O)=H(X\mid O)=w_r.$$

Independence of the two walks does not remove this dependence inside each
summand $Y_i=X_i+cD_i$. Cross pairs such as $(X_1,D_2)$ are independent,
but their sum is not the observed $Y$ of a legal walk and supplies no BSG
shortcut.

At $h=5/3$, the target exponent is $w_r\ge8/15$, whereas
$\Delta(h)=2/15$. Therefore the dependence on the natural posterior
coordinates is not an $o(1)$ or small-margin weak-dependence input. This
argument uses no collision estimate: in particular, it never infers small
collision probability from **large** Shannon conditional entropy.

## 4. Why this blocked the attempted closure

The fixed-$(Z,V)$ BSG route has exact independence of $X$ and $cD$, but its
copies need not remain in legal same-$(Y,J)$ support. The posterior route
was intended to preserve legal support automatically. The theorem proves
the complementary defect: on those legal output fibers, the original
independent summands become information-equivalent.

The two-walk meeting partition does not repair this. It gives an exact
collision decomposition with diagonal, same-$U$, no-finite-meeting, unique
finite cross-$U$ meeting, and out-of-roster terms. Those are upper collision
budgets with the wrong polarity for the required output-weighted domination,
not a Shannon estimate. Likewise, attempting to invoke a fresh maximizing
chain on the near-extremal $B\mid W$ or $A\mid Y$ fibers requires a fresh
chain law that the original outer chain does not supply. No such law is
assumed here.

### First missing global implication for this lane

A continuation by BSG must define a genuinely mixed cross-$U$ observation
on legal same-$(O,J)$ fibers, with nondegenerate posterior variation, and
prove both its weak-dependence and inverse-sum estimates with a net loss
meeting the target margin. For the checked direct small-sum estimate, that
margin is $\kappa<\Delta(h)/2$; a different inverse theorem must exhibit its
own signed margin. Its conclusion must imply

$$J_r=I(U;W\mid Z)\le 2-h-H(Z)+\frac{2h-2}{h}+o(1).$$

The original $(X,cD)$ coordinates fail the weak-dependence step with
$I(X;D\mid O)=w_r$. Without a new observation satisfying all three legal,
independence, and signed-margin requirements, the remaining route is a
direct uniform Shannon estimate $H(Z_r\mid Y)\le(2h-2)/h+o(1)$ from the
global premises. Neither implication is proved here.

## 5. Full premise and quantifier audit

| Obligation | Exact status of this artifact |
|---|---|
| Outer caps | Used only to identify the old deficit; $H(Z)\le1$ and $H(W)\le1/(h-1)$ are not strengthened. |
| Moving heights | The theorem is pointwise for every fixed available $r,t\notin\{s,u\}$. No uniform asymptotic cap is claimed. |
| Moving $q$-maximality | No fresh-chain or inner-$q$ value is assumed. The old first-cut cap is only background for the deficit arithmetic. |
| Conditional independence | The exact original law $A\perp D\mid U$ is checked; its collapse after output conditioning is the theorem. |
| Direction uniqueness | Used for $D\leftrightarrow C$ and the full-chain recoveries. |
| Every recovery | Includes $(W,Y)\mapsto Z$, $(S,Y)\mapsto T$, all other pair maps, all distinct $A$-projection pairs, $(A,Y)$, and $(U,W)$. |
| Legal support and $J$ | The posterior weights contain $\mu_u$ and legal middle completion. Posterior copies remain legal and may be conditioned on common $J$. |
| Genuine sampled-walk posterior | Used explicitly; no capped entropy assignment replaces it. |
| $r\ne u$ | Retained throughout; off-diagonal $D\ne D'$ is asserted only in this range. |
| Shift convention | $P_\ell=a+\ell d$ and $d(A_t)=d(A)-t/(r-s)$ are checked exactly. |
| Saturation/full adversary | **Not realized.** This is a bounded obstruction, not a counterexample sequence. |

## 6. Executed checks and preserved failures

Run from this member directory:

```bash
python3 -B posterior_bsg_controls.py
```

The final replay exited 0 with empty standard error. It checks the exact
$h=5/3$ arithmetic and shift signs, all $46{,}656$ legal walks and $216$
unique directions, every recovery above (including $(S,Y)\mapsto T$), exact
integer-mass $A\perp D\mid U$, every output fiber at both $r=1$ and $t=-2$,
and the identities

$$I(A;D\mid O)=H(A\mid O)=H(U\mid O).$$

It also verifies legal off-diagonal posterior pairs with $U\ne U'$ and
$D\ne D'$, and posterior collapse after conditioning on $(O,U)$. The two
observed finite-chain entropy values are $0.555555556$ and $0.222222222$
bits; they are controls only and are not saturation data. Two earlier failed
development runs and their corrections are preserved in
`posterior_bsg_controls.failures.md`.

The uniform joint cap remains unproved, and no exact full-premise
counterexample was found.
