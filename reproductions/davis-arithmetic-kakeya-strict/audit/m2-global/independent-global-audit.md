# Independent global audit of `strict.md` (source-first record)

Scope: coverage item 4. This file was written before reading `REPORT.md`, `AUDIT.md`, `audit.md`, or `gap.md`. Line references are to the pinned 23,669-byte `sources/strict.md`.

## External inputs / premises (E IDs)

- **E1 (source only).** The pinned source statement and its proofs, lines 7--20 and 24--298. No numerical gap or author audit is assumed.
- **E2 (standard entropy calculus).** Chain rule, conditioning reduces entropy, deterministic maps do not increase entropy, and information-type/multinomial asymptotics. These are used in lines 30--37 and 54--157; I checked the load-bearing applications rather than treating scripts as evidence.
- **E3 (elementary linear algebra).** Two evaluations at distinct parameters determine a line; six evaluations determine a polynomial of degree at most five. Directions are unique in a graph and in its Cartesian powers.
- **E4 (not audited here).** Section 3's BSG/Petridis mechanism and Section 4's typical-fiber construction are load-bearing for the full theorem but belong to other audit tracks. I do not certify them merely from this global audit.
- **E5 (excluded).** `gap.md`, the `10^{-24000}` claim, Hu's transfer theorem, and the long-progression application are not inputs to the qualitative contradiction in lines 24--298.

## Reconstructed claims and checks (R IDs)

### R-G1: Definition of `h`, exact constant one, and reduction (lines 7--28)

The source defines `h` as the infimum of exponents for which some finite rational `R` gives (1) **with constant exactly one**, uniformly over all graphs and dimensions. If `M_R(G)=max_{t in R}|P_t(G)|`, then `M_R(G)<=|G|`; an exponent below 1 therefore fails on every graph with at least two lines. Any two distinct parameters give `|G|<=M_R(G)^2`, since their evaluation map is injective. Thus `1<=h<=2`.

For each `gamma>h`, a fixed finite `R_gamma` with constant one exists by the definition of the infimum. Translating `R` by `c` is implemented by `(a,d)->(a+cd,d)`. Among `0,...,J|R|`, at most `J|R|` translates meet a forbidden set of at most `J` parameters, so one avoids it; this remains valid when the forbidden entries depend on the graph. Cartesian powers turn a fixed multiplicative constant `C` into `C^(1/m)`, so the source's removal of constants is valid. The higher-dimensional to one-dimensional reduction also has the correct inequality direction: an injective functional on directions preserves `|G|`, and projected cardinalities can only decrease.

Status: **verified globally**, conditional only on E2/E3 for the standard evaluation facts.

### R-G2: Entropy inequality (2), including conditioning (lines 30--37)

For fixed `R_gamma`, apply the constant-one graph inequality to conditional joint-type classes in `G^m`. These are subsets of a Cartesian power and hence still have distinct tuple-directions. Their logarithmic sizes are `m H(X|W=w)+O(log m)`, while each projection is contained in the corresponding conditional type class. Averaging over the conditioning words and using polynomially many types yields (2); continuity extends rational joint masses to arbitrary laws on the same finite support. A fixed multiplicative constant would only contribute `O(1/m)` but is unnecessary after R-G1.

Status: **verified at the level of the standard type argument** (E2); no independent Lean formalization claimed.

### R-G3: Existence of extremal sequences and moving heights (lines 39--50)

For each `n`, put `R_n={t:ht(t)<=n}`. Since `h-1/n<h`, (1) fails for this finite set at that exponent. Choose `G_n` and let `M_n=max_{t in R_n}|P_t(G_n)|`. Then `|G_n|>M_n^(h-1/n)`. For every fixed `gamma>h`, eventually `R_gamma subset R_n`, hence `|G_n|<=M_n^gamma`. Therefore `log|G_n|/log M_n -> h` (after the harmless exclusion of the impossible eventually-one scale). Cartesian powers preserve this ratio and all projection upper bounds while making the scale tend to infinity. Taking `T=n` gives (3) with `F` empty and a *uniform exact* projection upper bound at the new scale.

A full-exponent restriction remains extremal at the same scale, and a Cartesian power remains extremal with scale and exponents raised together. Enlarging `F` by boundedly many entries preserves (3). `ht(t)=T^o(1)` is preserved by boundedly many field operations. The construction does not require any growth comparison between `M` and `T`.

Status: **verified**, including the bounded-scale case that requires Cartesian powers.

### R-G4: Maximizing triple and the supremum `q` (lines 54--60)

For the chain construction, exact entropy calculations give
`H(A,B)=2h-x_s`, `H(B,C)=2h-x_v`, and `H(A,B,C)=3h-x_s-x_v`.
The displayed `o(1)` terms are therefore unnecessary. Also `Q<=x_u+x_v<=2+o(1)`, so subsequential limits are at most 2.

The diagonal attainment argument for `q` is legitimate for *moving* triples whose heights are `T^o(1)`: choose successive triples with heights at most `T^(1/j)` and errors tending to zero. On the resulting subsequence, any available moving triple with `Q>=q+delta` infinitely often would itself yield a subsequential limit above `q`. Thus the upper bound `Q<=q+o(1)` applies to later moving triples, not merely to fixed rational triples. It is not a uniform assertion for parameters of height as large as `T`; the source only claims it for small/available parameters.

Status: **verified**, with the last restriction made explicit.

### R-G5: First cut (4) and its parameter avoidances (lines 72--90)

Given `B,Z`, `d(C)` and then `C` are determined. For `t` distinct from `s,v`, the displayed affine identity is correct, with
`t'=v+lambda(t-v)/(t-s)`. A bounded translate of `R_gamma` can simultaneously avoid `s,v,F` and the inverse image of `F`; all resulting `t,t'` remain small. Applying (2) to `B|Z` and the definition of `q` gives
`2h-1-z <= gamma(q-z)+o(1)`.
Here `x_v<=1+o(1)` is used in the correct one-sided direction. Rearrangement and `gamma downarrow h` give `z<=(hq-2h+1)/(h-1)+o(1)`.

Status: **verified**. The same argument applies to a moving small `lambda`, which is essential later.

### R-G6: Second cut (5), saturation, and exact cubic algebra (lines 92--157)

From `A,Y` one recovers `C`, then `B` using the two distinct parameters `s,v`. From `(P_u(A),Y)` one recovers `P_v(B)`. The chain-rule computation yields
`y>=h+q-x_u-x_v+o(1)>=h-rho+o(1)`, where `rho=2-q`.
For available `r` other than `s,u`, the displayed decomposition of `Y` is correct. With `lambda=c(r-s)/(r-u)`, (4) gives `H(Y,P_r(A))<=1+z0+o(1)`. Applying (2) to `A|Y` and letting `gamma downarrow h` yields exactly the claimed upper bound
`y<=h-C(h)/(h-1)^2-h^2 rho/(h-1)^2+o(1)`, where `C(h)=h^3-4h+2`.

Independent SymPy expansion (not the author's code) gave
`(upper-lower)*(h-1)^2=-C(h)-(2h-1)rho`.
On `h>=alpha`, `C(h)>=0`; since `2h-1>0` and `rho>=0`, saturation forces `C(h)=rho=0`, hence `h=alpha`, `q=2`, and `y=h+o(1)`. At `q=2`, `z0=1/(h-1)`. The identity `b=a/h` differs by `-C(h)/(h(h-1))`, so it is exactly valid at the cubic root. Equality in the *exact* conditional-entropy form of the last (2) application gives `x_s>=1`; availability gives `x_s<=1+o(1)`. The claims `x_u=x_v=x_s=1+o(1)` and all three lines of (7) follow.

Additional exact checks: `p(3/2)=-5/8` and `p(12/7)=62/343`; `p` is increasing beyond `3/2`, so `alpha<12/7`.

Status: **verified**, including the source's potentially confusing use of `equality` to derive `x_s`.

### R-G7: Consequence (6) and its uniform height downgrade (lines 127--157)

Direction uniqueness means `D=d(C)` determines `C`, hence also `p=P_v(B)`. Conditional on `p`, `X` and `D` are independent. Since `D` determines `p`, this gives
`H(X|D)=H(X|p)=H(X,p)-H(p)=Q-x_v=q-x_v+o(1)`.
Also `H(D)=h`, because `C` is uniform on the graph and directions are unique. Therefore the valid joint-entropy chain is
`H(D,X)=H(D)+H(X|D)=h+Q-x_v=h+q-x_v+o(1)=h+1+o(1)`.
There is no additional subtraction after `H(D)+H(X|D)`; the term `-x_v` comes only from converting `H(X|p)` to `H(X,p)-H(p)`. Taking `c=1/lambda` makes `Y=X+(1/lambda)D`, so `H(D+lambda X)=H(Y)=h+o(1)`. Height is invariant under reciprocal, so every nonzero small `lambda` is covered.

For (7), `H(P_r(A)|Y)<=1+z0-y=b+o(1)`. If this failed by a fixed margin along a smaller height bound `T'` with `log T'=o(log T)`, a worst moving parameter would be small relative to `T` and contradict the moving-`lambda` form of R-G5/R-G6. Thus the claimed uniformity has a valid diagonal justification.

Status: **verified**.

### R-G8: Popular-family supremum `kappa` (lines 174--175 only)

Total difference representations give `|K|M^(h+o(1))<=|D|^2=M^(2h+o(1))`, so `|K|<=M^(h+o(1))`; `{0}` gives the lower endpoint. The same diagonal argument as for `q` justifies attainment on a subsequence and the later use of maximality against moving popular families. As with `q`, this is not a uniform bound for arbitrary families without passing to the attaining subsequence.

Status: **only the global supremum/quantifier aspect verified**. The later C-S, four-walk, translation, and Petridis steps are E4 for this audit.

### R-G9: Final numerical contradiction and endpoint logic (lines 277--298)

`f(z)=sum_{j=0}^4 z^j(a_j+z d_j)` has degree at most five. Six evaluations determine it. Its top coefficient is `d_4`; unique directions recover `g_4`, and downward subtraction recovers all five lines. Thus `|G|^5<=prod_i|S_i|`, giving `5h<=6a+o(1)` and then `5h<=12h-12`. This is `h>=12/7`, incompatible with `h=alpha<12/7`.

No `eta=0` case is hidden in this qualitative contradiction. The progression section separately assumes `L>=k0`; for `L=ceil(N^eta)` it only addresses `eta>=1-1/beta`, and explicitly does not claim arbitrarily small positive `eta` or `eta=0`.

Status: **algebra and recovery maps verified**; the six bounds input to interpolation remain dependent on E4.

## Issue register before consulting any prior conclusions (I IDs)

- **I-G1 (cleared).** Possible circularity in removing a multiplicative constant: cleared by Cartesian powers in R-G1.
- **I-G2 (cleared).** Possible failure of extremal-sequence existence if `M_n` stays bounded: cleared by the ratio calculation and Cartesian powers in R-G3.
- **I-G3 (cleared with scope restriction).** Possible unjustified uniformity for `q` and `kappa`: the diagonal argument covers all *small moving* parameters on an attained subsequence, not arbitrary height-`T` choices. Later formulas (4)--(7) stay within that scope; the smaller-`T'` statement in (7) is justified by a worst-parameter subsequence.
- **I-G4 (cleared).** Possible sign error in deriving (4)/(5): the one-sided uses of `x_s,x_v<=1+o(1)` are in valid directions; independent exact algebra reproduces (4)--(7).
- **I-G5 (cleared).** Possible hidden dependence of the maximizing triple on `c`: the triple is fixed before the cuts, and only `Y,Z` vary with `c`; (6) therefore covers every nonzero small `lambda`.
- **I-G6 (open dependency, not a counterexample).** The complete qualitative theorem still requires independent verification of the dense relation/(10), conditional lifting/(11)--(12), and all six persistence steps. These are outside this direction's completed coverage; no theorem certification is made from the checks above.
- **I-G7 (not yet compared).** No matched counterexample or exact missing implication was found in the reconstructed global argument before comparison with other audits.

## Current conclusion before prior-report comparison

The global definitions, constant-one normalization, extremal-sequence construction, moving-height logic, `q` supremum, both cuts, saturation, and interpolation algebra survive independent reconstruction. This is a **bounded partial audit**, not a complete verification: E4 remains load-bearing. No numerical gap claim is used.

## Post-independence comparison and exact controls

Only after the source-first record above was complete did I read the coordinator's `REPORT.md`/`AUDIT.md` and the author's `sources/audit.md`. They did not supply the deductions above and raised no additional global counterexample. One wording difference is worth recording: `REPORT.md` line 28 prefers a multiplicative-constant formulation because a single tensoring changes `C` to `C^(1/m)`. The stronger source statement is nevertheless valid: for each fixed graph, apply the powered inequality, take the `m`th root, and then let `m` tend to infinity. This is R-G1, not an unresolved issue.

The independent exact control `cut_algebra.py` (output in `cut_algebra.txt`) checks the two boundary formulas, their `gamma` limits, the signed residual, `b-a/h`, `z0(q=2)`, both cubic evaluations, and the final threshold. It does not execute or import the author's code and is not used as a substitute for the entropy/combinatorial proof. `source-integrity.txt` records the expected 23,669-byte source size and local SHA-256 `b377f4fc27d2a375cc39a17a09a5847b213f19841fd6cd4392dd1d93761a3f0c`.

### Final issue severities

- **I-G1--I-G5: no remaining severity / cleared.** Each has a specific source-line resolution above.
- **I-G6: high if omitted, currently an explicitly bounded dependency.** The global audit alone does not certify the full qualitative theorem. The needed remaining checks are precisely the dense-relation extraction (lines 161--172), the popular-shift/BSG/translation/Petridis chain (174--235), conditional typical fibers and full outer lifting (239--275), and persistence through all six repetitions (279--284). No failure is asserted in these steps; they are simply outside the completed scope of this report.
- **I-G7: no confirmed issue.** I found neither a matched extremal counterexample nor an exact missing implication in the global definitions, cuts, suprema, constant normalization, or interpolation endpoint.
- **I-G8: application scope only (low, not a qualitative-proof gap).** The long-progression section has `L>=k0` and reaches only `eta>=1-1/beta`; it does not dispose of `eta=0` or arbitrarily small positive `eta`. The qualitative theorem itself does not use that application. Green 37's family with exponents tending to one is not obtained.

## Referee outcome

**Bounded partial audit.** R-G1--R-G9 were independently checked against exact source locations. E2/E3 are standard mathematical premises; E4 remains unverified by this direction; E5 is excluded. There is no confirmed global gap, but also no whole-theorem certification and no use of the `10^{-24000}` supplement.

## Entropy-chain recheck after referee correction

The first submitted artifact contained an erroneous displayed equality in R-G7 with an extra `-H(P_v(B))`; it has been removed and replaced by the valid chain above. I then rechecked every displayed entropy identity in this report:

- R-G4: `H(A,B)=2h-x_s`, `H(B,C)=2h-x_v`, and `H(A,B,C)=3h-x_s-x_v`, all exact before normalization errors.
- R-G5: `(B,Z)` and `(B,C)` determine each other, so `H(B|Z)=H(B,C)-H(Z)=2h-x_v-z+o(1)`.
- R-G6: `(A,Y)` determines `(A,B,C)`, so `H(A|Y)=3h-x_s-x_v-y+o(1)`; also `H(A,B|P_u(A),P_v(B))=2h-x_s-Q+o(1)`. These give `y>=h+Q-x_u-x_v+o(1)` without an extra marginal term.
- R-G7: the corrected (6) chain is `H(D,X)=H(D)+H(X|D)`, `H(X|D)=H(X|p)=H(X,p)-H(p)=Q-x_v`. For (7), `(X,Y)` and `(X,D)` determine each other, hence `H(X|Y)=H(X,D)-H(Y)=h+1-h+o(1)=1+o(1)`.

No similar entropy-chain error remains in the displayed formulas. The algebraic controls are unchanged and were rerun after this correction.
