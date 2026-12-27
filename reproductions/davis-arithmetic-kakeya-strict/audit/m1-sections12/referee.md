# Independent referee report — strict.md Sections 1–2

**Outcome.** I verify the complete local dependency chain in Sections 1–2 of the pinned source, from the definition of `h` and the graph inequality through the extremal-sequence construction, conditional entropy inequality (2), maximizing triple, cuts (4)–(5), saturation `h=alpha, q=2`, and consequences (6)–(7). I found no counterexample or missing implication in this scope. This is not, by itself, certification of Sections 3–5 or of the numerical supplement.

**Independence and controls.** The source-only claim/issue inventory below was saved as `independent_notes.md` before any prior `REPORT.md`, `AUDIT.md`, author `audit.md`, or `gap.md` was read. Exact controls in `exact_controls.py` were written independently, without running the author's code. They pass both displayed linear recovery identities, the substitution leading to (5), the residual `h^3-4h+2+(2h-1)rho`, and the cubic identity `hb=a`. The scripts are controls, not the basis for certification; the mathematical derivations are explicit below. A later comparison with the prior report found no additional Section 1–2 objection.

**Source integrity.** The pinned `strict.md` is 23,669 bytes, as specified. Source locations below are one-based lines from `nl -ba`.

---

# Independent source-only notes: strict.md Sections 1–2

Scope: pinned `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`, lines 5–157. These notes were written before reading `REPORT.md`, `AUDIT.md`, `audit.md`, or `gap.md`. Line numbers below are from `nl -ba` on the pinned file.

## Conventions

All entropies in the asymptotic part are divided by `log M`; `o(1)` is along the selected sequence. A small parameter has height `T^{o(1)}`; an available one is also outside the bounded exceptional set `F`. The graph has at most one line of each direction.

## Claim inventory and independent checks

* **R1 (lines 26–28): the infimum `h`.** `1<=h<=2`. The lower bound follows since `|P_t(G)|<=|G|`; the upper bound since evaluation at two distinct parameters is injective on a line. For each `gamma>h` some finite `R` witnesses (1). Translating `R` changes intercepts only. A fixed multiplicative constant can be removed by Cartesian powers: if `|G|<=C S(G)^gamma`, then `|G|^k<=C S(G)^{k gamma}`, and taking `k`th roots and then `k` large proves the constant-one statement for each fixed `G`.
* **R2 (line 28): dimension reduction.** Clearing denominators and applying an integer linear functional injective on the finite direction set preserves graph size and distinctness of directions and cannot increase projection sizes. Thus a one-dimensional failure remains a failure, and a one-dimensional upper bound transports back.
* **R3 (lines 30–37): conditional entropy (2).** For a fixed rational joint type and a `W`-word of that type, the `X`-words of the prescribed joint type are a graph in the product space. Their images at `r` lie in the corresponding conditional type class. Multinomial asymptotics and (1) give (2), with `log C/m` if a constant is retained. Rational laws are dense and finite-support conditional entropies are continuous.
* **R4 (lines 39–50): extremal sequences.** For `p_n=h-1/n<h`, the finite set `R_n={t:ht(t)<=n}` cannot witness (1). Choose a failure and let `M_n` be its maximum projection size over `R_n`. Then `|G_n|>M_n^{p_n}` and every projection with height at most `n` has size at most `M_n`. For every fixed `gamma>h`, eventually `R_gamma` is contained in `R_n`, giving `|G_n|<=M_n^gamma`; hence the graph-size exponent is `h+o(1)`. Cartesian powers make `M_n` tend to infinity without changing these logarithmic ratios. This gives (3) with empty `F` and a uniform projection error.
* **R5 (lines 54–70): chain laws.** Both `A` and `C` are uniform on `G`: for example, summing the conditional uniform fiber law over `B` gives `1/|G|`. The pair law is symmetric. Conditional independence given `B` and the fiber-count identities give `H(A,B)=2h-x_s+o(1)`, `H(B,C)=2h-x_v+o(1)`, and `H(A,B,C)=3h-x_s-x_v+o(1)`.
* **R6 (lines 57–60): the maximizing triple.** Projection support bounds give `Q<=2+o(1)`, so `q<=2`. The stated diagonal construction is legitimate: approximate the supremum on nested subsequences and choose indices sufficiently far out, with heights at most `T^{1/j}`. On the resulting subsequence, any fixed violation `Q>=q+epsilon` infinitely often by an admissible moving triple would yield a subsequential limit above `q`. Thus every admissible moving triple has `Q<=q+o(1)`.
* **R7 (lines 72–90): first cut (4).** Given `B,Z`, the direction of `C` is `(Z-P_s(B))/lambda`, and direction uniqueness recovers `C`. Hence `H(B|Z)=2h-x_v-z+o(1)`. The displayed fractional-linear identity is exact, and `(P_t(B),Z)` is recoverable from `(P_t(B),P_{t'}(C))` and conversely. The symmetric pair `(B,C)` makes this joint entropy a `Q` at joining parameter `v`, so it is at most `q+o(1)` when `t,t'` are available. Apply (2) to `B` conditioned on `Z`, with a bounded translate of `R` avoiding `s,v,F` and the inverse image of `F`. This gives `2h-1-z<=gamma(q-z)+o(1)`. Rearrangement before taking limits gives `z<=(gamma q-2h+1)/(gamma-1)+o(1)`; taking `limsup z` and then `gamma` down to `h` proves (4).
* **R8 (lines 92–125): second-cut recovery.** From `A,Y`, direction uniqueness recovers `C`, and the two distinct parameters `s,v` recover `B`. From `P_u(A),Y`, the same argument recovers `P_v(B)`. Writing `U=P_u(A)`, `V=P_v(B)`, one has `H(A|Y)=H(U|Y)+H(A,B|U,Y)<=x_u+H(A,B|U,V)`, because `(U,Y)` determines `(U,V)`. The last conditional entropy is `2h-x_s-q+o(1)`. The first inequality in (5) follows.
* **R9 (lines 103–125): second-cut upper bound.** The displayed interpolation identity for `Y` is exact for `r` distinct from `s,u`. It identifies `(Y,P_r(A))` with `(Z_r,P_r(A))`, where `Z_r` has nonzero small coefficient `lambda=c(r-s)/(r-u)`. Thus (4) and `x_r<=1+o(1)` give `H(Y,P_r(A))<=1+z_0+o(1)`. Applying (2) to `A` conditioned on `Y` proves `3h-2-y<=gamma(1+z_0-y)+o(1)`, and rearrangement followed by `gamma` down to `h` gives the upper bound in (5).
* **R10 (lines 116–127): saturation.** The two sides of (5) imply, up to `o(1)`, `h^3-4h+2+(2h-1)rho<=0`, where `rho=2-q>=0`. On `[alpha,2]`, the cubic is nonnegative and `2h-1>0`; therefore `h=alpha`, `rho=0`, and `y=h+o(1)`. Since `Q=2+o(1)` while `x_u,x_v<=1+o(1)` and `Q<=x_u+x_v`, both `x_u` and `x_v` are `1+o(1)`.
* **R11 (line 125): `x_s=1+o(1)`.** The source compresses this step, but it follows without circularity. At the endpoint `z_0=1/(h-1)`, `y=h+o(1)`, and `x_v=1+o(1)`. The exact conditional-entropy inequality before weakening gives `H(A|Y)<=h(1+z_0-h)+o(1)=a+o(1)`. Conversely, `H(A|Y)=3h-x_s-x_v-y+o(1)>=3h-1-1-h+o(1)=a+o(1)`, using only `x_s<=1+o(1)`. Hence `H(A|Y)=a+o(1)`, and substitution in the exact expression gives `x_s=1+o(1)`.
* **R12 (lines 127–137): consequence (6).** `C` is uniform and directions are unique, so `H(D)=h+o(1)`. Given `P_v(B)`, `A` and `C` remain independent: the conditional law of `C` depends only on `P_v(B)`, so averaging the original conditional independence over `B` preserves factorization. Also `D` determines `C`, hence `P_v(B)`. Therefore `H(X|D)=H(X|P_v(B))=q-x_v+o(1)=1+o(1)`, proving `H(D,X)=h+1+o(1)`. For `c=1/lambda`, `Y=c(D+lambda X)`, so entropy invariance under nonzero scaling and `y=h+o(1)` give the second line for every nonzero small `lambda`.
* **R13 (lines 139–157): consequence (7).** With `c=1`, R11 gives the first line. Since `(X,D)` and `(X,Y)` are in bijection, `H(X|Y)=H(X,D|Y)=H(X,D)-H(Y)=1+o(1)`. For available `r` other than `s,u`, `H(P_r(A)|Y)<=1+z_0-h+o(1)=b+o(1)`. At the cubic root, `hb=a`: indeed `h+h/(h-1)-h^2-(2h-2)=-(h^3-4h+2)/(h-1)=0`. For any `T'` tending to infinity with `log T'=o(log T)`, uniformity over `ht(r)<=T'` follows by selecting a worst parameter on a putative bad subsequence; that parameter is available and contradicts the moving-parameter bound.

## External inputs

* **E1:** elementary finite Shannon entropy chain rules, conditioning monotonicity, support bound, and continuity on a fixed finite probability simplex.
* **E2:** standard multinomial/type-class estimate: logarithmic size is `m` times conditional entropy plus `O(log m)` for fixed finite alphabets.
* **E3:** elementary rational-height bounds under a fixed number of field operations.
* **E4:** basic properties of the real cubic on `[alpha,2]`; no quantitative supplement is used.

No Katz–Tao or Green–Ruzsa theorem is needed for this internal Sections 1–2 implication.

## Issue register before prior-report comparison

* **I1 (exposition, resolved):** Source (1) is constant-one while the prompt states a multiplicative `C_R`. R1 verifies equivalence by Cartesian powers, so this is not a mathematical gap.
* **I2 (exposition, resolved):** The proof of `x_s=1+o(1)` is only one clause in line 125. R11 supplies the missing displayed inequalities; no circular appeal to (7) is needed.
* **I3 (quantifier clarification, resolved within scope):** (4) must apply to moving nonzero small coefficients and (7) uniformly over a smaller height scale. This follows from R6's bound for every admissible moving triple plus the finite-translate and worst-parameter arguments, not from a merely fixed-parameter interpretation of `q`.
* **I4 (scope limitation):** These notes check Sections 1–2 only. They do not certify the later use of (6)–(7), the ordinary-sumset argument, lifting, interpolation, or any numerical gap.

Preliminary conclusion: no failed step found in Sections 1–2. The complete internal chain from the definition of `h` and (1) through (6)–(7) has been reconstructed, with E1–E4 the only external standard inputs.

---

## Final issue severity and disposition

| ID | Severity | Evidence and disposition |
|---|---|---|
| I1 | Low, editorial; resolved | R1 proves that the source's constant-one (1) and the prompt's fixed-`C_R` formulation have the same exponent infimum by Cartesian powers. |
| I2 | Low, compressed proof; resolved | R11 supplies the endpoint upper and lower bounds proving `x_s=1+o(1)` without invoking (7) circularly. |
| I3 | Low, quantifier clarity; resolved | R6–R9 and R13 verify the moving-parameter and smaller-height uniformity needed by the cuts and (7). A fixed-triple reading of `q` would be insufficient, but the source explicitly takes the supremum over moving triples. |
| I4 | Scope boundary, not a source defect | Dense relations, popular shifts, BSG/Petridis, conditional typical fibers, lifting, interpolation, and `10^-24000` are not verified in this report. |

There are no unresolved load-bearing steps within Sections 1–2. No hidden `eta=0` certificate is used: R4 varies the graph exponent before selecting the extremal sequence, and R6/R10 use the moving-`q` supremum rather than assuming an endpoint object in advance.

## Post-independence swarm cross-check

The global auditor independently reports the same extremal-sequence, moving-`q`, cut, and saturation conclusions. The below-cubic direction's general residual is consistent with R10: nonnegative marginal deficits only strengthen the endpoint saturation at `h=alpha`. These comparisons were made after the independent record above and are not used as premises in it.
