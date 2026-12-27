# Independent counting attempt (recorded before primary-artifact review)

## Scope and result of the attempt

I attempted the genuine-distribution estimate, not a uniform-fibre estimate and
not a local XOR/capped-model counterexample. The exact entropy and recovery
identities below are proved, and the common-reservoir criterion is checked.
They reduce the target to a precise joint estimate. I did **not** obtain the
below-cubic joint estimate from the stated premises, and I did **not** find a
full-premise counterexample. Thus this is a partial proof/obstruction record,
not a claim that the open target is decided.

All entropies in exponent calculations are normalized by `log M`; finite
entropy identities are unaffected by the common choice of logarithm base.
Conditioning on `Y=y` may be read pointwise, with the displayed global
conditional entropies obtained by averaging.

## 1. Exact recovery and entropy reductions

Put `X=P_u(A)`, `D=d(C)`, `Y=X+cD`, `Z_r=P_r(A)`, and
`xi=P_s(B)=P_s(A)`. For `r` distinct from `s,u`, affine interpolation gives

\[
 X=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}xi.
\]

Consequently, with

\[
 \lambda=c\frac{r-s}{r-u},\qquad \alpha=\frac{r-s}{r-u}\ne0,
\]

the second observation satisfies the exact projective identity

\[
 \boxed{W_r=xi+\lambda D=\alpha Y+(1-\alpha)Z_r.}
\]

Conversely `Y=Z_r+alpha^{-1}(W_r-Z_r)`. Hence the ordered pairs
`(Z_r,W_r)` and `(Z_r,Y)` determine one another. In particular,

\[
 H(A\mid Z_r,W_r)=H(A\mid Z_r,Y),\qquad
 H(Z_r,W_r)=H(Z_r,Y).                                      \tag{1}
\]

Since `Z_r` is a function of `A`,

\[
 a_y=H(A\mid Y)=H(Z_r\mid Y)+w_r,
 \qquad w_r:=H(A\mid Z_r,Y).                               \tag{2}
\]

The requested lower bound `w_r >= (1-1/h)a_y+o(1)` is therefore exactly

\[
 H(Z_r\mid Y)\le a_y/h+o(1).                                \tag{3}
\]

If `H(Y)=y`, equations (1)--(3) also make the target exactly the joint cap

\[
 \boxed{H(Z_r,W_r)\le y+a_y/h+o(1).}                         \tag{4}
\]

For `r != u`, `(Z_r,X)` recovers the affine line `A`; after conditioning on
`Y`, the pairs `(Z_r,A)` and `(Z_r,D)` also recover one another because
`X=Y-cD`. Thus `w_r=H(D|Z_r,Y)`. With `b_u=H(X|Y)=H(D|Y)`,

\[
 I(Z_r;D\mid Y)=b_u-w_r,                                    \tag{5}
\]

so (3) is also exactly the stated conditional-information bound.

## 2. What unconditional q-maximality does and does not give

For `V=P_v(B)`, the chain's conditional-independence and recovery identities
give the unconditional formula (when its hypotheses hold)

\[
 I(Z_r;D)=x_r+x_v-Q_r,\qquad Q_r=H(Z_r,V).                  \tag{6}
\]

There is also an exact finite information identity, with no geometry needed,

\[
 I(Z_r;D\mid Y)
 =I(Z_r;D)+I(Z_r;X\mid D)-I(Z_r;Y).                         \tag{7}
\]

Indeed both sides equal
`H(Z,Y)+H(X,D)-H(Y)-H(Z,X,D)` after using `Y=X+cD` and simplifying.
Therefore a small right side of (6) does not by itself bound the left side
of (7): the two conditional interaction terms remain.

The standard two-bit control makes this obstruction explicit. Let `X,D` be
independent uniform bits, `Z=X`, and `Y=X xor D` (the characteristic-two
analogue of `X+cD`). Then `I(Z;D)=0` but `I(Z;D|Y)=1` bit. This is **only an
adverse information-theoretic control**: it discards the graph, caps,
recovery and moving-height premises and is not a counterexample to the full
target. It does rule out using (6) as a conditional data-processing argument.

A proof using all full-chain premises must therefore supply additional
conditional/geometric input, for example (4), rather than merely cite
q-maximality or unconditional near-independence.

## 3. Degree stratification under the genuine law

Condition on `(Z_r,W_r)=(z,w)` (equivalently, by (1), on `(Z_r,Y)`), and let
the posterior legal full-walk variable be `Xi`. Let `J` be its pair of dyadic
endpoint-degree labels and `L_{z,w,j}` the number of legal candidates in
stratum `j`. If posterior weights within a stratum have ratio at most four,
the largest conditional atom is at most `4/L`; hence, whenever `L>0`,

\[
 \log L-\log4\le H(Xi\mid z,w,J=j)\le\log L.                \tag{8}
\]

Averaging under the **sampled-walk posterior**, not uniformly over output
fibres, and using `H(J)<=2 log(1+floor(log_2 |G|))`, gives

\[
 \mathbb E\log L_{Z_r,W_r,J}-\log4
 \le H(A\mid Z_r,Y)
 \le \mathbb E\log L_{Z_r,W_r,J}+2\log(1+\lfloor\log_2|G|\rfloor). \tag{9}
\]

Here `(1)` is what permits replacement of conditioning on `(Z,W)` by `(Z,Y)`.
If `|G|=M^{h+o(1)}`, both errors are `o(log M)`. Thus the logarithmic
legal-walk target and (3) are equivalent at exponent level. No degree
regularity or minimum-fibre assertion is needed.

## 4. Common shifts and the sufficient reservoir calculation

For a fixed realized walk and observation, set `t=P_s(B_t)-xi_0`. The audited
shift calculus and every recovery map reconstruct all three lines from `t`.
Direction uniqueness prevents two candidate parameterizations, but source
membership and middle-line incidence still have to be checked. Consequently,
with `K_A,K_C,K_B,K_J` defined on the *same* `t`, the legal count is exactly
the intersection size (up to the provably bijective encoding of walks by `t`).
The zero shift always belongs to the original walk's class.

Suppose a reservoir `K_gamma` has `|K_gamma| >= M^{ell-o(1)}`, where
`ell=(1-1/h)a_y`, and the average failure fraction over the genuine walk law
and a uniform shift in that walk's reservoir is at most `epsilon`. Averaging
the four failure indicators and applying the union bound are legitimate only
with this common-shift quantifier. Markov then gives, except on walk mass at
most `sqrt(epsilon)`,

\[
 |K_A\cap K_C\cap K_B\cap K_J|
 \ge(1-\sqrt\epsilon)|K_gamma|.
\]

On the exceptional walks `L>=1` because of the zero shift. Let
`S=(ell-o(1))log M+log(1-sqrt(epsilon))`. When `S>=0`, it follows that
`E log L >= (1-sqrt(epsilon))S`; when `S<0`, the exceptional zero-shift lower
bound instead gives `E log L >= S`. In either case this proves the desired
exponent if `epsilon=o(1)` and `ell log M` has the required growth/uniformity
(the second case changes only a constant). This validates the criterion, but
does not construct its reservoir.

## 5. Precise unresolved point for the primary review

The primary attempt must establish, uniformly for every available `r` in the
original smaller-height range and under the genuine law, either (4), or a
common reservoir with the above joint quantifiers and enough net margin after
all four failure tests. In particular:

* S1 must derive reservoir size and common popularity from near-saturation;
  separate popular-shift sets for outer lines are insufficient.
* S2 must prove middle-line incidence on those same shifts, with no fresh
  independent shift sample or uncontrolled exceptional set.
* S3 must retain the genuine posterior weighting and show that dyadic-bin
  loss plus all reservoir losses leaves the required `o(log M)` error.
* The collision budget is an upper bound on pairs and cannot supply a lower
  bound on a fibre or reservoir.

My independent record therefore ends at the exact missing estimate (4), not
at a proof or full-premise counterexample. The next stage is to check whether
the selected primary artifacts actually prove that estimate with all premises
and quantifiers intact.
