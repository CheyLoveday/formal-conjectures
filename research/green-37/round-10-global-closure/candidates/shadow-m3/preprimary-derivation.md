# Frozen pre-primary derivation and hostile countercontrol — m3

**Frozen at:** 2026-12-28T20:33:00Z, before opening the round-10 brief or any byte from primary swarm `smy7q8r7q` / attempt `um-1d3f50c14e016013b66de4f99333421af4acb02d59d936190738379cbc8fa4f8`.

## Contact boundary

Inputs used: the reviewer task; round-10 campaign `statement.md` and `research-notes.md`; and the following pre-round-10 evidence named by the campaign: round-09 `README.md`, m1 `cross_fiber_collision.md`, m4 `two_base_obstruction.md`, m6 `adversary_certificate.md`, round-08 m4 `u_fiber_moment.md`, and the full-recovery/sharp-small-sum issue notes. No primary round-10 proof, report, code, output, verdict, hash manifest, board finding, or submission was read. Shadow-board registrations contained no findings.

Input SHA-256 values, in the order named above:

- campaign statement: `678d70f3a1d9eec8dfd9310e2cef7dd066e4935ce8a5a1f2a7551de181826901`
- campaign notes: `9f0bc5cd53a883539fba770d283a6406c9295bc8a9b5875ba421b7ee92ce819f`
- round-09 README: `44caf3879d0a148ff172061b5549c22183df58ebe55c7ee74ec1b68d8391b319`
- round-09 m1: `c6f105831cfbb86f99a940e936a78221d808ddc256cf12c4d635db2fb6a23a06`
- round-08 m4: `3597f1702b9d440b74ec245f622eeb255b3fd17bff24ab1e2d8b5382802d77df`
- round-09 m6: `91e36329c1d026132bf9a058b1201807ba30e620fdb7bd59e35740e5527b144f`
- round-09 recovery issue: `a73952f91a55dad736b5fff4e18d9e0bafad84dd7117091947b6dee30ae4d827`
- round-08 sharp-SS issue: `0f7d4508dfc2db11978a4044197b8295b1aea6b6bbf0e9d155e147846538226c`
- round-09 m4: `ed871695f376562b468de60d9e22afad3deedd371bb2e7b3bb0eec82063fc2b7`

The algebraic chain definitions and `Sat(h)` scalar values are imported premises from those inputs. The rearrangements, numerical values, recovery formulas, posterior implications, and adverse laws below are my independent derivation before primary contact. I did not independently reprove Davis's growing-height selection or the established dyadic-`J` sandwich; those remain imported interfaces, not closure claims.

## 1. Exact exponent budget

Write normalized entropies (divide by `log M`), `a=2h-2`, and

`R(h)=2(h-1)^2/h = a-a/h`,  `Delta(h)=(h-1)(2-h)/h`.

At `h=5/3`, `a=4/3`, `a/h=4/5`, and

- joint cap: `h+a/h = 5/3+4/5 = 37/15`;
- reverse exponent: `R=2(2/3)^2/(5/3)=8/15`;
- legal-support loss ceiling: `Delta=(2/3)(1/3)/(5/3)=2/15`;
- old-joint gain: `5/2-37/15=1/30`;
- required reverse gain: `8/15-1/2=1/30`;
- old and new leakage allowances near `x_r=1`: `1/6` and `2/15`, difference `1/30`;
- old and new `b_r=H(Z_r|Y)` ceilings: `5/6` and `4/5`, difference `1/30`.

At the sharpest old profile `(x_r,z_r,K_r)=(1,3/2,0)`, `H(O_r)=x_r+z_r-K_r=5/2`. The target forces `K_r>=1+3/2-37/15=1/30`, not merely `K_r>=0`.

## 2. Recovery maps and the `r != u` guard

For `P_l(a,d)=a+l d`, put `U=P_s(A)=P_s(B)`, `V=P_v(B)=P_v(C)`, `D=d(C)`, `X=P_u(A)`, `Z_r=P_r(A)`, `Y=X+cD`, and

`W_r=U+lambda_r D`,  `lambda_r=c(r-s)/(r-u)`,
`alpha_r=(u-s)/(r-s)`,  `beta_r=(r-u)/(r-s)`.

For `r` outside `{s,u}` and `u != s`, `alpha_r,beta_r,lambda_r,c` are nonzero and

`X=alpha_r Z_r+beta_r U`,  `Y=alpha_r Z_r+beta_r W_r`.

Consequently all three pair maps hold:

- `(Z_r,W_r) <-> (Z_r,Y)`;
- `W_r=(Y-alpha_r Z_r)/beta_r`;
- **`(W_r,Y) -> Z_r=(Y-beta_r W_r)/alpha_r`**, the historically omitted map.

For a second page, with `T=P_t(A)=Z_t`, `S=W_t=U+lambda_t D`, the same identity is `Y=alpha_t T+beta_t S`, hence **`(S,Y) -> T=(Y-beta_t S)/alpha_t`**. Omitting either map falsely inflates the entropy lattice.

Direction uniqueness gives `D <-> C`; `(U,D)` recovers `(B,C)` via `V` and `(U,V)`; `(A,Y)` recovers `D`, then `C`, then `B`; any two distinct projections among `U,X,Z_r,T` recover `A`. Also `(U,O_r)` and `(D,O_r)` recover the full walk, where `O_r=(Z_r,Y)`. These are deterministic legal-support maps, not approximate entropy inequalities.

On an off-diagonal collision `O_r=O_r'`, one has `U != U'`, since otherwise `(U,Z_r)` recovers `A=A'` and `(A,Y)` recovers the whole walk. If in addition **`r != u`**, then `D != D'`: otherwise `Y=Y'` gives `X=X'`, and `(X,Z_r)` recovers `A=A'`, forcing the diagonal. At `rho=u`, use `O_u=(X,Y)` directly; `W_u` and `lambda_u` are undefined. This qualifier cannot be dropped.

The genuine sampler gives `A independent of D given U`; after conditioning on `O_r` or `Y`, that conditional independence does not follow and must not be reused without proof.

## 3. Entropy and posterior equivalences

Under `Sat(h)`, use `H(A)=H(D)=H(Y)=h`, `H(U)=H(X)=1`, `H(A,D)=3h-2`, `H(U,D)=2h-1`, and `H(X,D)=h+1` up to `o(1)`. Because `(U,O_r)` recovers `(A,D)` and conversely `U` is determined by the walk,

`w_r := H(U|O_r) = H(A,D|O_r)`,  `H(O_r)=3h-2-w_r+o(1)`.

Since `O_r <-> (Z_r,W_r)`, the strict joint cap is exactly equivalent to

`w_r >= (3h-2)-(h+a/h)+o(1) = R(h)+o(1)`.

At `h=5/3`, this is `H(O_r)=3-w_r+o(1)` and `w_r>=8/15+o(1)`. The weighted legal-walk target `E log L_{Z_r,W_r,J} >= R log M+o(log M)` then uses the campaign's established genuine-posterior dyadic-`J` sandwich; I have not rederived that sandwich here.

With `J_r=I(U;W_r|Z_r)` and `H(U|Z_r)=H(A|Z_r)=h-x_r`, exact chain rules give `w_r=h-x_r-J_r+o(1)`. Thus the target is

`J_r <= h-x_r-R+o(1)`.

At `h=5/3,x_r=1`, the right side is `2/15`; the old cap supplies only `1/6`. Equivalently, using `I(A;Y)=2-h` and `I(A;Y)=I(Z_r;Y)+J_r`, the target is

`I(Z_r;Y) >= x_r-a/h+o(1)`,

namely `x_r-4/5` at `h=5/3`, versus the old `x_r-5/6`. This is the adverse XOR/synergy polarity: marginal near-independence of `X,Y` does not supply the needed `Z_r,Y` information.

For the sharp small-sum branch, the chain-only bound is `0<=f<=2h-3` at `Q_r=2`. The reverse conclusion `f>=2h-3` requires the explicit sharp certificate `kappa=(2-h)/2`; feasibility `kappa>=(2-h)/2` alone cannot be substituted with that polarity. At `h=5/3`, the value is `1/3`.

## 4. Collision route, proved implication, and its limits

For two independent genuine walks, split output mass at `o` into same-`U` and cross-`U` parts:

`p_o^2=delta_o+Gamma_o`,  `C_o=delta_o/p_o^2=1-Gamma_o/p_o^2`.

Here `C_o` is both the genuine full-walk posterior collision probability and the induced `U`-posterior collision probability, by `(U,O)` full recovery. Also

`E C_{O_r}=sum_o delta_o/p_o = 1-sum_o Gamma_o/p_o`.

**Sufficient typical-output implication.** If `C_o<=M^{-R+o(1)}` on genuine output mass `1-o(1)`, then on that set `H(U|O=o)>=-log C_o>=R log M+o(log M)`. Bounding the exceptional conditional entropy by `log N=O(log M)` gives `w_r>=R+o(1)`. A sufficient alternative is `E C_O<=M^{-R+o(1)}`: pointwise `H(U|O=o)>=-log C_o`, then Jensen yields `H(U|O)>=-log E C_O`. These are output-weighted conditions; an unweighted upper collision budget has the wrong polarity.

**LARGE Shannon/collision countercontrol.** On `n` points take probabilities `1/2` and `1/(2(n-1))` on the other `n-1` points. Then

`H=log 2+(1/2)log(n-1)` in natural units (or `1+(1/2)log_2(n-1)` bits), while the collision probability is `1/4+1/(4(n-1)) -> 1/4`.

Thus large (even growing) Shannon entropy does not imply small collision probability. Collision smallness is sufficient for a Shannon lower bound, not necessary.

## 5. Hostile aggregate-collision countercontrol

The following exact output/channel law is **not** a graph or full-premise counterexample. It defeats a proposed shortcut from global cross-`U` fraction to the needed typical-output domination.

For `n>=2`, create `n^2` bad outputs, each of mass `p_b=1/(2n^2)`, with deterministic posterior (`C_b=1`), and `n` good outputs, each of mass `p_g=1/(2n)`, with posterior uniform on `n` points (`C_g=1/n`). Total output mass is one. Define `delta_o=p_o^2 C_o` and `Gamma_o=p_o^2(1-C_o)`. Then exactly

- total output collision `C=n^2 p_b^2+n p_g^2=(n+1)/(4n^2)`;
- total cross-`U` mass `Gamma=n p_g^2(1-1/n)=(n-1)/(4n^2)`;
- global cross fraction `Gamma/C=(n-1)/(n+1) -> 1`;
- genuine posterior expectation `E C_O=(1/2)*1+(1/2)*(1/n)=(n+1)/(2n) -> 1/2`;
- genuine conditional entropy `H(U|O)=(1/2)log n`.

So almost all unweighted collision mass can be cross-`U`, while half the genuine output mass has zero conditional entropy and no posterior collision decay. Even `Gamma/C -> 1` does not imply the typical-output criterion or the reverse exponent. A valid proof must control `Gamma_o/p_o^2` with genuine `p_o` weights, or directly bound Shannon entropy.

## 6. Closure attempt and exact obstruction reached before primary contact

The recovery/collision chain above closes every implication **after** typical-output cross-`U` domination. It does not derive that domination from outer caps, moving-height uniformity, and moving `q`-maximality. The same-`Y` meeting partition only gives an upper/global accounting of cross-slope collisions, with diagonal, same-`U` meeting at `s`, no-finite-meeting, and out-of-roster residual; Section 5 shows why such aggregate accounting cannot have the required posterior polarity.

Therefore my pre-primary closure attempt stops at the precise missing implication

`outer caps + uniform moving heights + moving q-maximality + legal genuine posterior  ==>  typical-output cross-U domination or a direct uniform Shannon replacement.`

A hostile full-premise counterexample would additionally require an asymptotic direction-unique graph sequence satisfying `q=2,y=h,x_s=x_u=x_v=1`, all moving/global premises and recoveries, with fixed `H(O_r)>37/15` (equivalently `w_r<8/15`). Neither the abstract law in Section 5 nor any finite entropy assignment supplies that. The known finite nonlinear graph is excluded independently by `q<2` and `y>h`; failed saturation cannot be normalized into a counterexample.

## 7. Checklist for later primary review

Any claimed closure must show genuinely new mixed cross-page/global graph information and address: all outer caps; uniform moving heights; moving global `q`-maximality; conditional independence only under valid conditioning; direction uniqueness; every recovery above (especially `(W,Y)->Z` and `(S,Y)->T`); `r != u` for `D != D'`; legal middle-line support; the genuine sampled-walk posterior and degree-bin conversion; the exact `1/30` signed gain; and either output-weighted posterior control or a direct Shannon estimate. Entropy assignments, capped models, failed-saturation graphs, aggregate collision upper bounds, and unrun computations are not closure.
