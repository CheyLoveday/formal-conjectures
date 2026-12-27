# Round 07 — common-shift legal-walk counting

## Current status

Round 07 is complete. Primary cohort `smy0bfqy5`, non-author shadow `smy0big2u`, and read-only monitor `smy0bmgmw` are closed: six primary reports, the shadow review, and the custody report were accepted **only within their stated scopes**. Green 37 remains open. No canonical file was edited, and no SnakeMath normalization, dry-run, application, journal write, admission, release or owner acceptance occurred. The distinct below-cubic continuation is `../round-08-legal-support/`.

The round's literal target on Davis's actual full maximizing branch follows from the two cuts, exact recovery and round-06 degree stratification. This is the saturated endpoint $h=\alpha$, not a below-$\alpha$ theorem, not a new finite-slope exponent and not a solution of `Green37.green_37_lower_bound`.

## Checked mathematical artifacts

| Member | Direction | Accepted scope | Lead verification |
| --- | --- | --- | --- |
| m1 | Shift calculus / reservoir | Full Davis branch; exact outer $A$-fiber reservoir and relaxed survival criterion | Proof checked against `strict.md`; controls replayed byte-identically |
| m2 | Height roster | Double-small $T'$ choice, roster and collision budgets; full Davis branch | 40 roster sizes, 1,000 exact height controls and all other controls replayed |
| m3 | Middle incidence | Legal-support reduction and outer-only adverse family for every finite rational $T$ | Controls for $|T|=2,8,20$ replayed byte-identically |
| m4 | Fiber/collision accounting | Full Davis branch, outer reservoir and weighted collision identity | Initially rejected for a source-convention error; revised text checked and controls replayed |
| m5 | Full-premise countermodel audit | Full Davis branch, excluded $r=u$ control, scalar/affine Lean algebra | 46,945 legal tuples replayed; nine Lean declarations compiled and axiom-audited |
| m6 | Direct conditional entropy | Full Davis branch and relaxed weighted-log criterion | Scalar/projective controls replayed byte-identically |

Exact member bytes are copied under `candidates/`; their source roots and hashes are in `candidates/manifest.json`. Lead replay outputs and the Lean audit are under `verification/`.

The shadow independently confirmed these scope boundaries and reran all primary controls. Its own four checks also passed, including an independent enumeration of all 46,656 round-06 legal walks. That audit shows the round-06 posterior is genuine on the implemented graph because every degree product is 216, but the graph exercises only bin pair $(6,1)$ and weight ratio 1; m5 supplies the varying-degree coverage. The shadow's initial opposite-convention sign note and final pinned-source correction are both preserved under `candidates/shadow-m1/`, with hashes in `candidates/shadow-manifest.json`.

## Main reusable deductions

### 1. Legal support makes middle completion automatic

For an occurring $y$, define $S_y=\{a\in G:\Pr(A=a,Y=y)>0\}$. Direction uniqueness and the two joining recoveries give each $a\in S_y$ one unique legal completion. Hence

$$\{t:A_t\in S_y\}=K_A\cap K_C\cap K_B,$$

with the analogous identity after adding the dyadic label $J$. Once a reservoir is proved to lie in legal support, no second $K_B$ failure budget is needed. Testing only $A_t\in G$ and $d(C_t)\in d(G)$ is strictly weaker: m3 constructs, for every finite rational $T$, a genuine-chain direction-unique graph in which every prescribed shift preserves $Y,Z,W$ and both outer lines but reconstructs $B_t\notin G$.

This is an exact finite reduction and an outer-only obstruction. It does not construct a large legal-support reservoir or satisfy the global asymptotic premises.

### 2. A large outer fiber leaves a positive power-loss margin

For $F_{r,z}=\{a\in G:P_r(a)=z\}$ and $n_z=|F_{r,z}|$, the shifts $t(a)=P_s(a)-P_s(A)$ are distinct and all $A$-legal. Uniformity of the first marginal gives

$$\mathbb E\log n_{Z_r}=\log|G|-H(Z_r)\ge(h-1-o(1))\log M.$$

At saturation, the requested exponent is $\ell=2(h-1)^2/h$, leaving

$$\Delta(h)=(h-1)-\ell=\frac{(h-1)(2-h)}h>0.$$

Therefore a sufficient relaxed condition is a same-shift surviving fraction $M^{-\eta-o(1)}$ on genuine mass $1-o(1)$ for some fixed $\eta<\Delta$, not necessarily $1-o(1)$ survival. Existence of that same-$Y$, same-$J$ surviving subreservoir remains unproved.

### 3. Height and collision audits delimit averaging routes

The choice

$$\log T'=\bigl(\min(\log T,\log M)\bigr)^{1/2}$$

gives $T'\to\infty$, $\log T'=o(\log T)$ and $\log T'=o(\log M)$. At most $2T'^2+1$ rational parameters have height at most $T'$, so this roster has size $M^{o(1)}$, though not necessarily polynomial size and not automatically compatible with an arbitrary $o(1)$ probability union bound.

For independent lines $A,A'$ under any finite law,

$$\sum_{r\in R}\bigl(\Pr(P_r(A)=P_r(A'))-\Pr(A=A')\bigr)\le1.$$

This exact cross-slope collision budget has the wrong polarity to supply the missing reverse-fiber lower bound.

### 4. The excluded endpoint really fails

At $r=u$, exact recovery gives $w_u=2h-3+o(1)$, while

$$(1-1/h)(2h-2)-(2h-3)=\frac{2-h}{h}>0.$$

Thus the requested bound cannot be extended to $r=u$; $r=s$ is singular in the projective formulas.

## Sign correction and launch custody

Issue I1 confirmed that the original round-07 campaign's attempted sign correction was itself wrong. Under Davis's pinned $P_\ell(a,d)=a+\ell d$,

$$d(A_t)=d(A)-\frac{t}{r-s}.$$

The original statement, brief and complete launch package are preserved under `issues/01-common-shift-sign/`. The original actual roster passed full `launch-check` before correction. The corrected statement and safe brief are installed, with a deterministic **unlaunched** revision under `correction/`; this does not authorize a duplicate cohort or normalization of the old cohort against new hashes. The initial refused brief overwrite is preserved in the correction event chain.

## Exact remaining obligation

For the separately imposed below-cubic saturation regime $1<h<\alpha$, the old cuts leave

$$\delta(h)=-\frac{h^3-4h+2}{h(h-1)}>0.$$

The exact missing joint cap remains

$$H(Z_r,W_r)\le y+\frac{a_y}{h}+o(1),$$

or, equivalently, the required positive lower bound on $K_r=I(Z_r;W_r)$. A sufficient counting alternative is the same-$Y$/same-$J$ surviving subreservoir above. Neither popular direction differences, separate outer viability, nor an $M^{o(1)}$ slope roster proves it.

## Verification boundary

Lead checks used Python/SymPy exact finite and symbolic controls. `Algebra.lean` was elaborated locally with Lean 4.37.0; all nine declarations reported only `propext`, `Classical.choice` and `Quot.sound`. The repository pin is 4.33.1, so pin compatibility was not established. These declarations cover scalar and affine identities, not the asymptotic graph-entropy theorem. No repository-wide test suite was run.

The canonical file remains SHA-256 `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f` and still contains `sorry`.
