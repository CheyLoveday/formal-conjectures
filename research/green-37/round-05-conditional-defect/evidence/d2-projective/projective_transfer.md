# Projective transfer for the conditional reverse-fiber defect

## Status and scope

This is a **bounded partial result, not below-cubic closure**. It proves three things:

1. the exact projective/joint-entropy form of the missing bound, including the precise numerical gap in the old first-cut estimate;
2. a complete proof in the already saturated cubic-endpoint case; and
3. an affine-covariance theorem showing that transferring the maximizing pair by an affine change of parameter cannot add information. The natural virtual-line version of a genuinely projective transfer is also checked and fails direction uniqueness, so the available `q`-maximality does not apply to it.

No full-premise counterexample is constructed. No finite-graph exponent is improved.

Pinned source inputs are `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md` and the scoped general-`h` audit `reproductions/davis-arithmetic-kakeya-strict/audit/m6-below-cubic/below_cubic.md`; the adverse-control background is `research/green-37/round-03-subextremal-fibers/m1-entropy-counterexample/entropy_lp_counterexample.md` and `research/green-37/round-03-subextremal-fibers/m8-reverse-fiber/below_cubic_reverse_fiber.md`.

Throughout, entropies are finite entropies until normalized by `log M`; normalized asymptotic formulas are on the maximizing subsequence in Davis's argument. Put

\[
D=d(C),\quad X=P_u(A),\quad Y=X+cD\ (c\ne0),\quad Z_r=P_r(A),
\]
\[
J=H(A,B,C)=3h-x_s-x_v+o(1),\qquad y=H(Y),
\]
\[
a_y=H(A\mid Y)=J-y+o(1),\qquad
b_u=H(X\mid Y)=H(D\mid Y),
\]
\[
b_r=H(Z_r\mid Y),\qquad w_r=H(A\mid Z_r,Y)=H(D\mid Z_r,Y).
\]

The required parameter range is the source range: available `r` outside `F cup {s,u}`, uniformly up to a smaller height bound `T'` with `log T'=o(log T)`.

## 1. Exact recovery and interaction identities

These identities need no saturation. From `(A,Y)` one recovers `D`, then `C` by direction uniqueness, and then `B` from the two distinct joining parameters. Conversely the chain determines `(A,Y)`. Hence

\[
H(A,Y)=H(A,D)=H(A,B,C).
\]

Also `(X,Y)` and `(X,D)` determine one another. For `r != u`, `(Z_r,X)` determines `A`; consequently, after conditioning on `(Z_r,Y)`, the variables `A,X,D` determine one another (in the information-equivalence sense needed for conditional entropies). Since `Z_r` is a function of `A`,

\[
\boxed{a_y=b_r+w_r.} \tag{1}
\]

The definition of conditional mutual information and `w_r=H(D|Z_r,Y)` give

\[
\boxed{I(Z_r;D\mid Y)=b_u-w_r=b_u-a_y+b_r.} \tag{2}
\]

Thus the target `w_r >= (1-1/h)a_y+o(1)` is exactly `b_r <= a_y/h+o(1)`, and is also exactly the stated conditional-interaction upper bound.

For comparison with the unconditional chain invariant, write `V=P_v(B)` and `Q_r=H(Z_r,V)`. Conditional independence in the three-line chain gives

\[
H(Z_r,D)=Q_r+h-x_v+o(1),\qquad I(Z_r;D)=x_r+x_v-Q_r+o(1). \tag{3}
\]

No step below tries to replace (2) by data processing from (3); the XOR obstruction to that shortcut is genuine.

## 2. The exact projective bijection

Fix `r` outside `{s,u}` and define

\[
\beta_r=\frac{r-u}{r-s}\ne0,\qquad \alpha_r=\frac{u-s}{r-s}=1-\beta_r,
\]
\[
\lambda_r=\frac{c}{\beta_r}=c\frac{r-s}{r-u}\ne0,
\qquad W_r=P_s(B)+\lambda_rD.
\]

Because `A` and `B` meet at `s`, interpolation on the line `A` gives

\[
X=\alpha_r Z_r+\beta_r P_s(B).
\]

Therefore

\[
\boxed{Y=\alpha_r Z_r+\beta_r W_r.} \tag{4}
\]

More importantly, the two coefficients are nonzero, so `(Z_r,Y)` and `(Z_r,W_r)` determine one another:

\[
W_r=\beta_r^{-1}(Y-\alpha_rZ_r).
\]

Hence the exact finite-entropy identity is

\[
\boxed{H(Z_r,Y)=H(Z_r,W_r).} \tag{5}
\]

This is stronger than merely using data processing in one direction. It identifies the exact joint entropy whose improvement is needed.

## 3. What the full first cut gives, and its exact deficit

### Source facts used here

The following are the full-chain inputs from `strict.md`, with the refined projection-entropy retention checked in the independent below-cubic audit:

* the extremal-sequence projection caps and moving available parameters;
* the conditional graph entropy inequality, including the limit `gamma downarrow h`;
* the maximizing three-line chain, conditional independence, direction uniqueness, and all recovery maps;
* the moving-triple supremum `q`, giving `H(P_t(B),P_{t'}(C)) <= q+o(1)` for the available parameters occurring in the first cut.

For every nonzero small `lambda`, the first cut for `W=P_s(B)+lambda D` gives

\[
H(W)\le z_{\hat{}}+o(1),\qquad
z_{\hat{}}=\frac{hq-2h+x_v}{h-1}. \tag{6}
\]

Using only `x_v<=1+o(1)` yields the older uniform bound with `z_0=(hq-2h+1)/(h-1)`. The proof is the usual one: `(B,W)` recovers `C`, while for `t'=v+lambda(t-v)/(t-s)`, the joint entropy `H(P_t(B),W)` is a maximizing-chain `Q` entropy and is at most `q+o(1)`. Applying the conditional graph entropy inequality to `B` given `W` and letting `gamma` decrease to `h` proves (6).

### New deduction from (5)

For moving available `r` in the required smaller-height range, `lambda_r` is nonzero and small. Subadditivity and the outer projection cap give, uniformly,

\[
H(Z_r,Y)=H(Z_r,W_r)
 \le H(Z_r)+H(W_r)
 \le 1+z_{\hat{}}+o(1).
\]

Consequently

\[
\boxed{b_r\le b_{\hat{}}+o(1),\qquad b_{\hat{}}=1+z_{\hat{}}-y,} \tag{7}
\]
and, by (1),
\[
\boxed{w_r\ge a_y-b_{\hat{}}+o(1).} \tag{8}
\]

The uniformity has the same worst-moving-parameter justification as source (7): if a fixed margin failed for some moving sequence of available parameters, its heights would still be small on a subsequence, and applying the preceding display to that sequence would give a contradiction. No fixed-`r` limit is being used to control a moving `r`.

The target is equivalent to the exact joint cap

\[
\boxed{H(Z_r,W_r)\le y+\frac{a_y}{h}+o(1).} \tag{9}
\]

The old argument instead supplies `H(Z_r,W_r)<=1+z_hat+o(1)`. A sufficient, but stronger than necessary, individual-sum improvement would be

\[
H(W_r)\le y+\frac{a_y}{h}-1+o(1). \tag{10}
\]

It is essential not to confuse (10) with a necessary condition: correlations between `Z_r` and `W_r` could in principle prove (9) without (10).

### Saturated below-cubic branch

Assume, solely to quantify the remaining gap, that

\[
q=2,\qquad x_s=x_u=x_v=1,\qquad y=h.
\]

Then `z_hat=z_0=1/(h-1)`, `a_y=a=2h-2`, and

\[
b_{\hat{}}=b:=1+\frac1{h-1}-h.
\]

Writing `F(h)=h^3-4h+2`, exact algebra gives

\[
\boxed{b-\frac ah=-\frac{F(h)}{h(h-1)}}. \tag{11}
\]

Thus (7) proves the target at the cubic endpoint `F(h)=0`. Combined with (1), this is a complete proof of

\[
w_r\ge(1-1/h)a_y+o(1)
\]

uniformly in the source range in that endpoint case.

For `1<h<alpha`, however, `F(h)<0`, and the old cap exceeds the required one by the fixed positive amount in (11). Equivalently, the sufficient individual cap (10) would be

\[
H(W_r)\le h+1-\frac2h+o(1),
\]

whereas the first cut gives `H(W_r)<=1/(h-1)+o(1)`. Their difference is exactly the same positive deficit. Coefficient specialization alone does not provide this improvement: (6) has the same scalar right side for every nonzero small `lambda`.

This is the precise unresolved implication for the projective route: prove the correlated joint improvement (9), or find an input beyond the one-`W` first cut. The endpoint calculation is not claimed as a below-cubic proof.

## 4. Affine transfer of the maximizing pair is exactly covariant

This section checks whether moving the maximizing parameter to another slope adds a new constraint. It does not: affine reparametrization preserves the full premises and every entropy in the target.

Fix rational `alpha != 0` and `beta`, and define

\[
\phi(t)=\alpha t+\beta,\qquad
\iota(a,d)=(\alpha a-\beta d,d).
\]

Then `iota` is injective and leaves directions unchanged, so direction uniqueness is preserved. For every line `g=(a,d)`,

\[
\boxed{P_{\phi(t)}(\iota(g))=\alpha P_t(g).} \tag{12}
\]

Multiplication by `alpha != 0` is a bijection. Hence graph size and all projection sizes are preserved, with exceptional parameters mapped by `phi`. Bounded field operations preserve smallness of heights in both directions. Therefore the extremal-sequence cap (3), including its moving-height uniformity, is preserved.

The chain sampling law is also preserved. Meetings at `s,v` become meetings at `phi(s),phi(v)`; uniform marginals and conditional independence are unchanged. Joint entropies of corresponding projections are unchanged, so every `Q` value is unchanged. The moving triples are in bijection, proving that the supremum `q` and maximality of the selected triple are preserved.

Finally choose `tilde c=alpha c`. Then

\[
\widetilde X=\alpha X,\qquad \widetilde D=D,\qquad
\widetilde Y=\widetilde X+\widetilde c\widetilde D=\alpha Y,
\qquad \widetilde Z_{\phi(r)}=\alpha Z_r.
\]

Thus `a_y,b_u,b_r,w_r,y,I(Z_r;D)` and `I(Z_r;D|Y)` are all invariant. The target at `r` is exactly the transformed target at `phi(r)`.

In particular, the reflection `phi(t)=u+r-t` swaps `u` and `r` and transfers the maximizing parameter to `r`, but it simultaneously moves the original target slope to `u`. It supplies no new inequality. Any proof obtained only by such a transfer is a relabeling of the original argument, not closure.

## 5. Non-affine projective changes: injectivity premise and virtual-line obstruction

### The pole must be an exceptional injective projection

For comparison with the affine case, take a general invertible linear change
\[
\iota(a,d)=(\alpha a+\beta d,\gamma a+\delta d),
\qquad \Delta=\alpha\delta-\beta\gamma\ne0,
\]
and, when `gamma != 0`, its non-affine Möbius parameter map
\[
\phi(t)=\frac{\alpha t-\beta}{\delta-\gamma t}.
\]
A direct expansion gives
\[
P_{\phi(t)}(\iota(g))=\frac{\Delta}{\delta-\gamma t}P_t(g),
\qquad d(\iota(g))=\gamma P_{t_0}(g),
\qquad t_0=\frac{\delta}{\gamma}.
\]
Thus `iota(G)` has distinct directions **exactly when** `P_{t_0}` is injective on `G`. This is not a technicality: if `t_0` is available, then the outer projection cap would give
\[
M^{h+o(1)}=|G|=|P_{t_0}(G)|\le M^{1+o(1)},
\]
which is impossible for fixed `h>1`. A direction-preserving non-affine transfer with small coefficients therefore needs an exceptional pole `t_0` for which `P_{t_0}` is injective, together with the required height control after transformation. That injectivity/availability premise is not a consequence of the maximizing-chain hypotheses proved here.

In particular, one cannot send either available joining parameter `s` or `v` to the pole while retaining direction uniqueness. The corresponding meeting projections are not injective: their nontrivial fibers have size exponent `h-x_s` or `h-x_v`, which is positive in the source range (and tends to `h-1>0` at saturation). This blocks the usual projective normalization of a joining point to infinity unless a new selection theorem is proved.

### Adversarial check of the natural virtual-line transfer

A tempting stronger trick is to encode `Y` as a projection of a virtual line. Define

\[
E=(X-uD,D).
\]

Then

\[
P_u(E)=X=P_u(A),\qquad P_{u+c}(E)=Y.
\]

So `A` and `E` meet at `u`, and `(Z_r,Y)` looks formally like a `Q(u;r,u+c)` pair. If `E` were a uniform line on an admissible graph with the same maximizing-chain premises, one could try to apply `q`-maximality directly.

Neither premise is available. In particular, for a fixed value `D=d`, distinct values `x != x'` give distinct virtual lines

\[
E_x=(x-ud,d),\qquad E_{x'}=(x'-ud,d)
\]

with the **same direction** `d`. At saturation,

\[
H(X\mid D)=q-x_v+o(1)=1+o(1),
\]

so `X` cannot be a function of `D` along the sequence. These direction collisions are therefore intrinsic to the natural transfer in the very regime where it is meant to help. Selecting one line per direction would discard the `X`-fiber information, and there is no proved full-exponent selection preserving the chain and recovery maps. The law of `E` is also not shown to be uniform on the original graph.

Accordingly, the `Q` upper bound cannot be applied to `H(Z_r,Y)` through this virtual-line representation. This is a scoped no-go for that construction, not an impossibility theorem for every nonlinear or non-affine gadget.

## 6. Evidence separation and remaining obligation

**Source facts.** The extremal-sequence machinery, conditional graph entropy inequality, maximizing-chain law, `q` supremum, and first cut (6) are inputs from the pinned Davis source and its below-cubic audit. This note does not independently reprove the type argument or the infimum-of-exponents machinery.

**New checked deductions.** Equations (1)--(2), the bijective projective identity (5), the uniform lower bound (8), the quantitative deficit (11), the full affine covariance in Section 4, and the pole-injectivity and direction-collision obstructions in Section 5.

**Added hypotheses.** None for these partial conclusions. The endpoint proof explicitly assumes the cubic saturation. The saturated below-cubic formulas in Section 3 explicitly assume `q=2`, all three projection entropies one, and `y=h`; they are not asserted to follow below the cubic.

**Adverse controls.** Existing local finite graph/distribution models can attain the old cap `b>a/h` while satisfying local entropy identities and source (6), but they deliberately lack the growing-height outer caps and the maximizing full chain. They show only why local entropy or recovery arguments cannot close (9). They are not full-premise counterexamples. The accompanying script checks algebra and finite affine/virtual-line maps, not a universal theorem.

**Remaining obligation.** Uniformly in the required moving-height range, prove (9) using additional full-chain information, or construct a full-premise example violating it. Equivalently, improve the old conditional projection upper bound by the fixed amount in (11) in the saturated below-cubic branch. Affine reparametrization does not supply that improvement; a non-affine transfer must first prove the pole-injectivity/height premise, and the natural virtual-line `Q` transfer fails direction uniqueness.
