# Direct full-chain proof on Davis's saturated branch

## Scope

This proves the requested reverse-fibre and degree-stratified legal-walk bounds
for the actual maximizing chain in Davis's `strict.md`, uniformly for available
`r` outside `F union {s,u}` in the original smaller-height range. It uses no
common-shift reservoir. The two cuts already force the cubic endpoint; on that
branch the old joint cap has exactly the required margin.

If `Sat(h)` at a fixed `1<h<alpha` is intended as an extra, independent premise,
this is **not** a proof of that stronger below-cubic assertion. The exact fixed
deficit is recorded at the end. Local XOR or capped finite-field models do not
test the full hypotheses used here.

Throughout the entropy argument, entropies are normalized by `log M`, and
`alpha` is the root in `(1,2)` of `alpha^3-4alpha+2=0`.

## 1. Chain, caps, and the first cut

Let `B` be uniform on the line graph `G`, with `|G|=M^{h+o(1)}`. Given `B`,
choose `A,C` independently and uniformly from the lines meeting `B` at the
distinct available parameters `s,v`, respectively. Both `A` and `C` are again
uniform on `G`. Direction uniqueness makes a line recoverable from its
direction. The outer projection cap and uniformity of the marginals give

\[
 x_t:=H(P_t(B))\le1+o(1)                              \tag{1}
\]

for available `t`, and similarly for the same projection of `A` or `C`.
Writing `x_s=H(P_s(B))`, `x_v=H(P_v(B))`, conditional independence gives

\[
 H(A,B)=2h-x_s+o(1),\quad H(B,C)=2h-x_v+o(1),
 \quad H(A,B,C)=3h-x_s-x_v+o(1).                       \tag{2}
\]

For a nonzero small `lambda`, put `W=P_s(B)+lambda d(C)` and `z=H(W)`. Given
`(B,W)`, one recovers `d(C)`, then `C` by direction uniqueness. Therefore

\[
 H(B\mid W)=2h-x_v-z+o(1)\ge2h-1-z+o(1).               \tag{3}
\]

For `t` distinct from `s,v`, set
`t'=v+lambda(t-v)/(t-s)`. The three-line coordinates give

\[
 W=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C).    \tag{4}
\]

For a suitable finite witness roster, with exceptional parameters avoided by a
bounded translate, `(P_t(B),W)` and `(P_t(B),P_{t'}(C))` recover one another.
Moving-height q-maximality consequently gives
`H(P_t(B),W)<=q+o(1)`. Applying the graph entropy inequality to `B`, conditioned
on `W`, and then letting its exponent `gamma` decrease to `h`, yields

\[
 2h-1-z\le h(q-z)+o(1),
 \qquad z\le z_0+o(1),\quad
 z_0:=\frac{hq-2h+1}{h-1}.                              \tag{5}
\]

The worst-parameter subsequence formulation makes (5) uniform for nonzero
small `lambda` in the required moving-height range. This step uses the outer
caps, q-supremum over moving triples, conditional independence, and direction
uniqueness; it is not an unconditional-independence shortcut.

## 2. Second cut and exact saturation

Fix nonzero small `c`, and write

\[
 X=P_u(A),\quad D=d(C),\quad Y=X+cD,\quad y=H(Y).
\]

The following recovery maps are exact:

* `(A,Y)` recovers `D=(Y-P_u(A))/c`, then `C` from its direction, then
  `P_v(B)=P_v(C)`; together with `P_s(B)=P_s(A)`, these two projections recover
  `B` because `s != v`.
* `(X,Y)` recovers `D,C,P_v(B)`.
* For `r != u`, `(P_r(A),X)` recovers `A` by affine interpolation.
* `(A,Y)` and the full legal walk `(A,B,C)` therefore determine one another.

Put `Q=H(X,P_v(B))`; on the maximizing triple `Q=q+o(1)`. Using the first two
recovery maps and (2),

\[
\begin{aligned}
3h-x_s-x_v-y+o(1)
&=H(A\mid Y)\\
&\le x_u+H(A,B\mid X,P_v(B))\\
&=x_u+2h-x_s-q+o(1).
\end{aligned}                                                \tag{6}
\]

The first inequality conditions further on `(X,P_v(B))`, uses that `P_v(B)` is
a function of `(X,Y)`, and bounds `H(X|Y)` by `H(X)=x_u`. Hence

\[
 y\ge h+q-x_u-x_v+o(1)\ge h-\rho+o(1),
 \qquad \rho:=2-q\ge0.                                      \tag{7}
\]

For available `r` distinct from `s,u`, define

\[
 \lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.
\]

Exact interpolation gives

\[
 Y=\frac{u-s}{r-s}P_r(A)+\frac{r-u}{r-s}W_r.                \tag{8}
\]

Applying (5) to `lambda_r` and the outer cap to `Z_r:=P_r(A)` gives

\[
 H(Y,Z_r)\le H(W_r,Z_r)\le1+z_0+o(1).                       \tag{9}
\]

Now apply the graph entropy inequality to `A`, conditioned on `Y`, over a
finite witness roster avoiding `s,u,F`. Since `H(A|Y)>=3h-2-y+o(1)` by (1)--(2),
and `H(Z_r|Y)<=1+z_0-y+o(1)` by (9), letting `gamma` decrease to `h` gives

\[
 3h-2-y\le h(1+z_0-y)+o(1).
\]

Substitution of (5) yields

\[
 y\le h-\frac{h^3-4h+2}{(h-1)^2}
       -\frac{h^2}{(h-1)^2}\rho+o(1).                      \tag{10}
\]

On Davis's actual branch `h>=alpha`, one has `h^3-4h+2>=0`, while
`h^2/(h-1)^2>1`. Comparing (7) and (10) forces

\[
 h=\alpha,\qquad q=2\ (\rho=0),\qquad y=h+o(1).              \tag{11}
\]

Then (7) and the caps give `x_u=x_v=1+o(1)`. At these values the conditional
graph inequality behind (10), together with `x_s<=1`, forces `x_s=1+o(1)` as
well: otherwise its left side would be strictly larger than the endpoint right
side. Consequently

\[
 H(A,B,C)=3h-2+o(1),\qquad a_y:=H(A\mid Y)=2h-2+o(1).       \tag{12}
\]

The same worst-parameter subsequence argument as in the source makes (9), and
hence every consequence below, uniform up to any smaller height bound
`T'->infinity` with `log T'=o(log T)`, outside `F union {s,u}`. A worst-r
subsequence would otherwise contradict the displayed cut. Bounded field
operations keep `lambda_r` in the small-parameter range.

## 3. Conditional independence and the reverse-fibre bound

Put `V=P_v(B)`. Conditional on `V=v`, the law of `C` depends only on `v`.
Averaging the original conditional independence of `A,C` given `B` over the
`V=v` fibre therefore proves that `A` and `D=d(C)` are independent conditional
on `V`. Also `D` determines `C`, hence `V`, and

\[
 H(X\mid D)=H(X\mid V)=Q-x_v+o(1)=1+o(1).
\]

Because `H(D)=h+o(1)`, it follows that

\[
 H(X,D)=h+1+o(1),\qquad b_u:=H(X\mid Y)=H(D\mid Y)=1+o(1). \tag{13}
\]

At saturation `z_0=1/(h-1)`. From (9), (11), and `H(Y)=h+o(1)`,

\[
 b_r:=H(Z_r\mid Y)
 \le b_{\rm old}:=1+\frac1{h-1}-h+o(1).                    \tag{14}
\]

The cubic identity is exactly

\[
 1+\frac1{h-1}-h=\frac{2h-2}{h}
 \quad\Longleftrightarrow\quad h^3-4h+2=0.                  \tag{15}
\]

Since `Z_r` is a function of `A`, and `(Z_r,X)` recovers `A`,

\[
 a_y=b_r+w_r,\qquad
 w_r:=H(A\mid Z_r,Y)=H(D\mid Z_r,Y).                        \tag{16}
\]

Thus (12), (14), and (15) prove, uniformly in the stated available-r range,

\[
 \boxed{w_r\ge(1-1/h)a_y+o(1).}                             \tag{17}
\]

Finally `I(Z_r;D|Y)=b_u-w_r`, so (13) and (17) give the equivalent conditional
information bound

\[
 \boxed{I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1).}             \tag{18}
\]

No claim `I(Z;D|Y)<=I(Z;D)` is used.

## 4. Conversion to the genuine legal-walk logarithm

Equation (8) can be rewritten, with `alpha_r=(r-s)/(r-u) != 0`, as

\[
 W_r=\alpha_rY+(1-\alpha_r)Z_r,
 \qquad Y=Z_r+\alpha_r^{-1}(W_r-Z_r).                       \tag{19}
\]

Thus `(Z_r,W_r)` and `(Z_r,Y)` are information-equivalent. Since `(A,Y)`
recovers the full walk, if `Xi` is the posterior full legal walk then

\[
 H(Xi\mid Z_r,W_r)=H(A\mid Z_r,Y)=w_r.                       \tag{20}
\]

Within a dyadic endpoint-degree bin pair `J=j`, the genuine posterior weights
have ratio at most four. Let `L_{z,w,j}` be the number of legal candidates in
that stratum. For `L>0`, its largest conditional atom is at most `4/L`, so

\[
 \log L-\log4\le H(Xi\mid Z=z,W=w,J=j)\le\log L.             \tag{21}
\]

There are at most `(1+floor(log_2 |G|))^2` bin pairs. Averaging (21) under the
actual sampled-walk law and applying the entropy chain rule therefore give,
in **unnormalized** entropy units,

\[
 \mathbb E\log L_{Z_r,W_r,J}-\log4
 \le H(A\mid Z_r,Y)
 \le \mathbb E\log L_{Z_r,W_r,J}
     +2\log(1+\lfloor\log_2|G|\rfloor).                     \tag{22}
\]

Zero-probability strata contribute nothing. Because
`|G|=M^{h+o(1)}`, both additive errors are `o(log M)`. Multiplying (17) by
`log M` and inserting (22) prove the requested form

\[
 \boxed{\mathbb E\log L_{Z_r,W_r,J}
 \ge(1-1/h)a_y\log M+o(\log M),}                             \tag{23}
\]

where on the saturated branch `a_y log M=H_nat(A|Y)+o(log M)`, with
`H_nat` denoting unnormalized entropy. The expectation is over the genuine
sampled-walk distribution throughout;
(21)--(22) use neither uniform output fibres nor degree regularity.

## 5. Below-cubic boundary and common-shift obligations

If one independently assumes only `q=2,y=h,x_s=x_u=x_v=1` at `1<h<alpha`,
(14)--(16) prove only

\[
 w_r\ge(1-1/h)(2h-2)-\delta(h)+o(1),
 \qquad
 \delta(h):=-\frac{h^3-4h+2}{h(h-1)}>0.                     \tag{24}
\]

The exact remaining sufficient joint cap is
`H(Z_r,W_r)<=h+(2h-2)/h+o(1)`. This is not implied by discarding
`I(Z_r;W_r)` in (9). No below-cubic closure or full-premise counterexample is
claimed here.

Likewise, a common-shift reservoir argument would be a different proof route,
not a necessary ingredient for (23) on Davis's actual saturated branch. Any
claimed reservoir construction still must establish simultaneous
`K_A,K_C,K_B,K_J` survival on the same shift; the proof above does not make or
need that claim.

## Source and verification boundary

The chain and cut inputs were checked against
`research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`,
especially its explicit convention `P_t(g)=a+t d`, chain construction, first
and second cuts, and smaller-height uniformity paragraph. The algebra and
projective/scalar identities have runnable exact controls in
`shift_check.py` and `saturation_check.py`. This is a mathematical shadow
review, not Lean formalization or an admission decision.
