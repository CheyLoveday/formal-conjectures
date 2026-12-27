# Independent pre-artifact derivation (round-09 shadow m1)

The initial version of this file was written from the round-09 campaign statement/notes and the cited pre-round-09 `strict.md` and `reverse_fiber_sumset.md`, before opening any file in `.ultramath/smy69ddkf/m*`.  A later self-audit corrected two errors transparently: the reservoir value is `2/15` (not `4/15`), and `(Z,D)` alone is not a valid recovery of `A`.  No primary result is used as a premise. Entropies below are normalized by `log M`; `o(1)` is omitted only where an identity is exact before normalization.

## 1. Budget at h=5/3

Under Sat(h), the sampled three-line chain and `y=h` give

`H(A,B,C)=3h-2+o(1)`, `H(Y)=h+o(1)`, and hence

`a_y=H(A|Y)=2h-2+o(1)`, `b_u=H(P_u(A)|Y)=1+o(1)`.

For `r` outside `F union {s,u}`, put `Z=Z_r` and `W=W_r`. The affine identity below makes `(Z,W)` information-equivalent to `(Z,Y)`. Since `Z` is a function of `A` and `(A,Y)` recovers the whole chain,

`w_r=H(A|Z,Y)=3h-2-H(Z,W)+o(1)`.

Therefore `w_r >= R(h)+o(1)`, where `R(h)=2(h-1)^2/h`, is exactly

`H(Z,W) <= 3h-2-R(h) = h+(2h-2)/h+o(1)`.

At `h=5/3`, exact rational arithmetic gives

* `a_y=4/3`;
* `R=8/15`;
* target joint cap `h+(2h-2)/h=5/3+4/5=37/15`;
* old cap `1+z_0=1+1/(h-1)=5/2`;
* old reverse bound `3h-2-5/2=1/2`;
* signed improvements `8/15-1/2=1/30` and `5/2-37/15=1/30`.

Writing `x_r=H(Z)`, `z_r=H(W)`, and `K_r=I(Z;W)`, information-equivalence gives the exact identity

`K_r=x_r+z_r-H(Z,W)`.

The target is consequently

`K_r >= x_r+z_r-h-(2h-2)/h+o(1)`.

At the sharpest old profile `x_r=1`, `z_r=z_0=3/2`, `K_r=0`, the required new bound is `K_r >= 1/30+o(1)`. More generally the old proof's deficit is

`delta(h)=-(h^3-4h+2)/(h(h-1))`, with `delta(5/3)=1/30`.

The outer reservoir comparison is separate: `h-1-R(h)=(h-1)(2-h)/h`, equal to `2/15` at `h=5/3`; it is not the `1/30` old-cut deficit.

## 2. Exact chain and recovery maps

Use `P_l(a,d)=a+l d`. The genuine chain has `U=P_s(A)=P_s(B)`, `V=P_v(B)=P_v(C)`, with `A,C` conditionally independent given `B`. Define

`X=P_u(A)`, `D=d(C)`, `Y=X+cD`, `Z=P_r(A)`,

`lambda_r=c(r-s)/(r-u)`, `W=U+lambda_r D`.

Here `c != 0`, `r != s,u`, and direction uniqueness makes `D` determine `C`.

### Coordinate equivalence

Interpolation on the line `A` gives

`X=(r-u)/(r-s) U+(u-s)/(r-s) Z`.

Multiplication/addition therefore yields the exact identity

`Y=(u-s)/(r-s) Z+(r-u)/(r-s) W`.  (Y-ZW)

The coefficients are nonzero on the stated domain.  Hence any two of `Z,W,Y` determine the third: `(Z,W) <-> (Z,Y)`, and also `Z=(Y-beta_r W)/alpha_r` recovers `Z` from `(W,Y)`.  The same statement holds for `(T,S,Y)` at the second parameter `t`.  Omitting either inverse map changes the deterministic closure and can invalidate an entropy certificate.

### Recoveries used in the entropy budget

* `(A,Y)` gives `D=(Y-P_u(A))/c`, then `C` by direction uniqueness, then `V=P_v(C)`, then `B` from `U=P_s(A)=P_s(B)` and `V=P_v(B)`. Conversely the chain gives `(A,Y)`. Thus `H(A,Y)=H(A,B,C)` exactly.
* `(X,Y) <-> (X,D)` because `c != 0`.
* `(Z,X)` determines `A` by solving two projections at distinct parameters `r,u`.
* `(Z,D)` alone does **not** in general determine `A`: `D` determines `C` and `V`, but the other meeting line `B` can vary in its `V`-fiber. The valid related maps are `(U,Z) -> A` because `r != s`, and `(U,Z,D) -> (A,B,C)` because `(U,V)` recovers `B`.
* Since `(X,D,Y)` has any two coordinates determining the third, `(Z,D,Y) <-> (Z,X,D)`; hence `H(Z,D,Y)=H(Z,X,D)=H(A,D)=H(A,B,C)` exactly. Also `(A,D)` recovers `B` from `U=P_s(A)` and `V=P_v(C)`.
* In the `U`-fiber representation, `U=P_s(A)=P_s(B)` and `(U,Z)` recover `A` because `r != s`. Conditional on `U=u`, the sampled-walk construction makes `A` uniform on its legal `P_s=u` fiber and independent of `D`; this is a probability-law fact, not an entropy assignment.

These maps yield `a_y=b_r+w_r` with `b_r=H(Z|Y)`, and `w_r=H(X|Z,Y)=H(D|Z,Y)`.

### Every additional same-base observation collapses the residual chain

Fix `O=(Z,W)`, equivalently `(Z,Y)`.

1. For any `t != r`, `(O,Z_t)` determines `A` from `(Z_r,Z_t)`. It then determines `X`, obtains `Y` from `O`, gets `D=(Y-X)/c`, and recovers `C` and `B` as above.
2. For `W_mu=U+mu D` with `mu != lambda_r`, the pair `(W,W_mu)` determines `D=(W_mu-W)/(mu-lambda_r)` and `U`. Then `Y` comes from `O`, `X=Y-cD`, `(Z,X)` recovers `A`, `D` recovers `C`, and `(U,V)` recovers `B`.

Thus the whole residual chain has zero conditional entropy after either kind of additional observation. With `O` alone its residual entropy is `w_r`, since `(A,O)` determines the chain.

### Same-base clone obstruction

If `n` residual chains are sampled independently conditional on the *same* base observation `O`, and `R_i` denotes the residual chain of clone `i`, then exact conditional independence gives

`H(R_1,...,R_n|O)=sum_i H(R_i|O)=n w_r`.

Adding a `Z_t` or non-`lambda_r` `W_mu` observation inside a clone drives that clone's residual entropy to zero; it cannot create a positive per-clone gain. Independent tensoring over base observations likewise only adds the individual `w_r`. Therefore no sectioning or independent-clone argument improves `w_r` to `R`: a genuine gain must relate different base fibers/populations or use a new global law constraint.

## 3. Genuine-posterior guard

The target concerns the actual sampled-walk posterior on legal `(A,B,C)` (and its degree stratum `J`), not arbitrary numbers satisfying Shannon inequalities. In particular, in a fixed `U=u` fiber, for `N=|{a in G:P_s(a)=u}|` and the actual conditional direction law `mu_u`,

`Pr(A=a,D=d | U=u)=1_{P_s(a)=u}/N * mu_u(d)`,

with legal middle-line support inherited from the chain. Then `Y=P_u(A)+cD` and `Z=P_r(A)`, and `w_r=H(U|Z,Y)`. A proposed proof must bound this mixture's Shannon posterior (or the exact `(Z,W)` entropy), including the `J`-weighted legal reconstruction count. A sufficient collision bound has the polarity

`E C_(Z,Y) <= M^(-R+o(1))  =>  H(U|Z,Y) >= R+o(1)`,

but this collision bound is not a consequence of the identities above and is not assumed.

## 4. First independent global gap

A two-base argument must prove a new inequality for a nontrivial mixture over at least two occurring base fibers (for example two `U`-values or two `Y`-values), while retaining the actual posterior weights and all outer/moving-chain constraints. The first missing implication is precisely

`full extremal + maximizing-chain premises  =>  H(Z,W) <= h+(2h-2)/h+o(1)` uniformly.

No such implication follows from the recoveries alone. The independent attempt and subsequent primary-artifact audit are recorded separately.
