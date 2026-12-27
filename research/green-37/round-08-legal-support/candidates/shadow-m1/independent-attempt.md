# Independent attempt before primary-artifact review

Scope: derived only from `research/green-37/round-08-legal-support/brief.md`, its `campaign/statement.md`, and `campaign/research-notes.md`. This file was recorded before opening any artifact in `.ultramath/smy0d8lw2/` or the cited earlier-round proof artifacts. Entropies below are normalized by `log M`; `o(1)` is uniform in the claimed smaller-height range.

## 1. Scalar budget

Put

\[
R(h)=\frac{2(h-1)^2}{h},\qquad F(h)=h^3-4h+2,\qquad
\delta(h)=-\frac{F(h)}{h(h-1)}.
\]

For `1<h<alpha`, where `alpha` is the root in `(1,2)` of `F`, we have `F(h)<0`, hence `delta(h)>0`. Direct expansion gives the old-cut exponent

\[
R_{\rm old}(h)=R(h)-\delta(h)
=\frac{3h^2-6h+2}{h-1}.
\]

At `h=5/3`, exact arithmetic gives

\[
R=8/15,\quad \delta=1/30,\quad R_{\rm old}=1/2,
\]

so the required improvement over the old `1/2` is `1/30`, not a restart from the old value. The outer-fiber slack is

\[
\Delta(h)=(h-1)-R(h)=\frac{(h-1)(2-h)}h,
\qquad \Delta(5/3)=2/15.
\]

Thus at `h=5/3`, an outer reservoir has exponent `2/3=10/15`, the target is `8/15`, and a fixed survival loss `eta<2/15` suffices. This does not assert that such a surviving reservoir exists.

The two equivalent entropy interfaces in the statement imply the total scalar identity

\[
H(A,D)=H(Z_r,W_r)+H(A\mid Z_r,Y)
          =3h-2+o(1).
\]

Indeed, adding the proposed cap `H(Z_r,W_r) <= h+(2h-2)/h+o(1)` to `R(h)` gives `3h-2`. Also `H(Y)=h`, so `H(A,Y)=H(A,D)` yields `H(A|Y)=2h-2`, consistent with `a_y`. The target can consequently be written as the missing uniform conditional-information inequality

\[
I(A;Z_r\mid Y)\le H(A\mid Y)-R(h)+o(1)
=\frac{2(h-1)}h+o(1).
\]

This is only a reformulation until the right-hand bound is proved.

## 2. Exact affine recovery maps

Write `P_l(A)=a+l d`, `X=P_u(A)`, `D=d(C)`, `Y=X+cD`, `Z=P_r(A)`, and `W=P_s(B)+lambda D`, with

\[
\lambda=c\frac{r-s}{r-u},\qquad c\ne0,\qquad r\notin\{s,u\}.
\]

On the three-line chain, `P_s(B)=P_s(A)`. Hence

\[
Z=a+rd,\qquad W=a+sd+\lambda D,\qquad Y=a+ud+cD.
\]

Set `mu=(r-u)/(r-s)`. Then direct substitution gives the forward recovery

\[
\boxed{Y=Z+\mu(W-Z)
=\frac{u-s}{r-s}Z+\frac{r-u}{r-s}W.}
\]

Since `mu` is nonzero and finite, the inverse recovery is

\[
\boxed{W=Z+\mu^{-1}(Y-Z)
=\frac{s-u}{r-u}Z+\frac{r-s}{r-u}Y.}
\]

The sign in the first coefficient of the inverse is `s-u`, not `u-s`. Therefore `(Z,W)` and `(Z,Y)` determine one another by an exact bijection, so `H(Z,W)=H(Z,Y)` exactly. Given `A` and `Y`, one also recovers

\[
\boxed{D=c^{-1}(Y-P_u(A)),}
\]

and conversely `(A,D)` determines `Y`; therefore `H(A,Y)=H(A,D)` and `H(A,Z,Y)=H(A,D)`. Combining this with the preceding paragraph gives the exact identity

\[
H(A\mid Z,Y)=H(A,D)-H(Z,W).
\]

Finally,

\[
H(Z,W)=H(Z)+H(W)-I(Z;W),
\]

which converts the joint cap into the stated lower bound on `K_r=I(Z;W)` with no additional approximation.

## 3. Corrected common-shift signs

Fix `P_r` and shift the meeting value at `s` by `t`. The statement's convention is `P_l(a,d)=a+l d`. If

\[
d(A_t)=d(A)-\frac{t}{r-s},
\]

then preserving `P_r` and moving `P_s` by `t` forces

\[
a(A_t)=a(A)+\frac{r}{r-s}t,
\qquad
\boxed{P_l(A_t)=P_l(A)+\frac{r-l}{r-s}t.}
\]

In particular `P_r` is fixed and `P_s` moves by `+t`. On the chain set

\[
P_s(B_t)=P_s(B)+t,\qquad
\boxed{D_t=d(C_t)=D-\frac{t}{\lambda}.}
\]

Because `lambda=c(r-s)/(r-u)`,

\[
X_t=P_u(A_t)=X+\frac{r-u}{r-s}t,
\qquad
cD_t=cD-\frac{r-u}{r-s}t,
\]

so `Y_t=Y`. Likewise

\[
W_t=P_s(B)+t+\lambda(D-t/\lambda)=W.
\]

Thus the common shift preserves the same `Y` and the same `W`, while `P_l(A)` has the plus coefficient `(r-l)/(r-s)` and both line directions have minus signs. The inverse maps are

\[
a(A)=a(A_t)-\frac{r}{r-s}t,\quad
 d(A)=d(A_t)+\frac{t}{r-s},\quad
 D=D_t+\frac{t}{\lambda}.
\]

All legality intersections must be evaluated at one common `t`; choosing separate shifts for `K_A`, `K_C`, and `K_B` would not prove a middle survivor.

## 4. Independent proof/counterexample attempt and residual

The recovery identities reduce the positive task to a new uniform joint cap, equivalently the conditional-information bound in Section 1. The one-term estimates in the statement do not prove it: the exact outer reservoir has exponent `h-1`, which is larger than `R` by `Delta`, and no fixed-power intersection with `K_C`, `K_B`, and `K_J` follows from outer membership or direction occurrence alone. A same-shift set must use one `t`, one `Y`, and one `J`; an average over shifts, output values, or degree bins does not establish the required fiberwise lower bound.

I did not obtain the uniform cap or an exact full-premise counterexample from these interfaces alone. The first unproved implication in the counting route is precisely

\[
|K_{z,w,j}|\ge M^{h-1-o(1)}
\ \Longrightarrow\
\exists\,\eta<\Delta(h):\
|K_{z,w,j}\cap K_C\cap K_B\cap K_J|
\ge M^{-\eta-o(1)}|K_{z,w,j}|,
\]

on genuine output mass `1-o(1)`, with all global premises retained. Equivalently, the entropy route lacks the uniform bound `H(Z,W) <= h+(2h-2)/h+o(1)`. No XOR, capped, finite-field, or local model used later can close or refute that full-premise implication.

The entropy-BSG guard is also an arithmetic hypothesis failure, not a matter of constants: applying Theorem 3.1 directly with sum `Y=X+cD` would require (after the trivial scaling of the second summand) `H(Y) <= (H(X)+H(cD))/2+O(1)`. At saturation the two sides are `h` and `(h+1)/2`, and `h>(h+1)/2` for every `h>1`; the defect is `(h-1)/2`, so the small-sum premise fails with a growing `log M` loss.
