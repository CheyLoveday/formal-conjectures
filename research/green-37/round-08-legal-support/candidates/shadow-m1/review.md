# Independent non-author shadow review — round-08 below-cubic legal support

Review cutoff: 2026-12-23T17:46:28Z. Attempt reviewed: `um-e3fa10db8769fa99f7079e9c14bf09686b7be7bab25d4137a7fae669be6054a1`.

## 1. Outcome

No reviewed artifact proves the uniform below-cubic bound and none constructs an exact full-premise counterexample. The honest common residual remains the joint cap/cross-information inequality, or a same-shift, same-$Y$, same-$J$ legal-support survivor with fixed loss below $\Delta(h)$.

Five primary notes are internally consistent within their explicitly bounded scopes. Primary m3 has one localized but real polarity contradiction at $Q_r=2$, described in Issue R8-M3-01 below; its submitted summary has the correct fixed-$V$ ceiling, but the linked note and recorded output still contain the reverse inequality.

The additional range deduction in m1/m3 is correct:

$$2=H(X,V)\le H(A,B)=2h-1+o(1)$$

under $\mathrm{Sat}(h)$, so no fixed $h<3/2$ satisfies the full premises. The nonvacuous below-cubic range is therefore $3/2\le h<\alpha$. This does not solve $h=5/3$ or any other nonvacuous point.

This review makes no admission, normalization, journal, release, or evidence-qualification decision.

## 2. Review order and independent derivation

Before opening any primary artifact, I read only:

- `research/green-37/round-08-legal-support/brief.md`;
- `research/green-37/round-08-legal-support/campaign/statement.md`;
- `research/green-37/round-08-legal-support/campaign/research-notes.md`.

I recorded `.ultramath/smy0d98md/m1/independent-attempt.md` before inspecting `.ultramath/smy0d8lw2/`. It contains the independent scalar budget, recovery maps, common-shift signs, and an unsuccessful proof/counterexample attempt with its first unproved implication. Only afterward did I inspect the cited earlier-round sources and the primary artifacts.

The independent algebra gives

$$R(h)=\frac{2(h-1)^2}{h},\qquad
\delta(h)=-\frac{h^3-4h+2}{h(h-1)}>0,$$

$$R_{\rm old}=R-\delta=\frac{3h^2-6h+2}{h-1},\qquad
\Delta(h)=(h-1)-R=\frac{(h-1)(2-h)}h.$$

At $h=5/3$,

$$R=\frac8{15},\qquad R_{\rm old}=\frac12,\qquad
\delta=\frac1{30},\qquad \Delta=\frac2{15}.$$

Thus the missing improvement is exactly $1/30$, while the outer $h-1=2/3$ reservoir has surplus $2/15$ over the target.

With $\lambda_r=c(r-s)/(r-u)$, the forward and inverse observation recoveries are

$$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r,$$

$$W_r=\frac{s-u}{r-u}Z_r+\frac{r-s}{r-u}Y.$$

Also $D=(Y-P_u(A))/c$, and $(Z_r,X)$ recovers $A$ when $r\ne u$. Under the pinned convention $P_\ell(a,d)=a+\ell d$, a common shift by $t$ satisfies

$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t,
\qquad d(A_t)=d(A)-\frac{t}{r-s},$$

$$d(C_t)=D-\frac{t}{\lambda_r},$$

and these preserve $Z_r,Y,W_r$ exactly. The inverse recovery coefficient $s-u$ and both minus direction signs were checked symbolically and on a finite direction-unique chain.

I did not obtain the target uniform cap or a full-premise adversary. The exact missing entropy statement is

$$H(Z_r,W_r)\le h+\frac{2h-2}{h}+o(1),$$

equivalently

$$K_r\ge x_r+z_r-h-\frac{2h-2}{h}+o(1),$$

uniformly on Davis's available smaller-height range. The counting alternative still requires one common $t$ in $K_A\cap K_C\cap K_B\cap K_J$, on genuine output mass $1-o(1)$, with loss $\eta<\Delta(h)$.

## 3. Exact primary versions reviewed

The hashes below are also saved in `.ultramath/smy0d98md/m1/primary-reviewed.sha256`.

| Member | Primary note / control | SHA-256 (note, then control) |
|---|---|---|
| m1 | `.ultramath/smy0d8lw2/m1/adversarial_signature.md`; `controls.py` | `c6b24415bf2487a9099de0612a9d0eb34d901cecb17380fd9b8d33de5ec8d358`; `002a42458453acd3b2e972783896173eb0fe39e5881eb72aebb829247dafd48c` |
| m2 | `.ultramath/smy0d8lw2/m2/obstruction.md`; `certificate.py` | `7037f19425a69585c081a6d8eaafc5dcf1226f0ec0ca4dba5a39a78de31c0abc`; `3901d7d9b79e4823cc8c0ae48a5ee4abf4f0a03ab9f848be67462081120356c8` |
| m3 | `.ultramath/smy0d8lw2/m3/conditioned_bsg_obstruction.md`; `controls.py` | `fffffb61190322afb5e037f9edbe667461b914685462f1921a7239eb61a49694`; `ea163b0cf3706dfee6c8aa4a179ed00a33834d3acead0fc861c76100ba37386f` |
| m4 | `.ultramath/smy0d8lw2/m4/u_fiber_moment.md`; `controls.py` | `3597f1702b9d440b74ec245f622eeb255b3fd17bff24ab1e2d8b5382802d77df`; `4a7d25448edeb9753458cff7995636b69d88f4bbcf498844108bf9daca1ddd4b` |
| m5 | `.ultramath/smy0d8lw2/m5/cross_slope_tensor_obstruction.md`; `controls.py` | `5c42a78b322f66ad3fded89c6cfc72e4d736315be921201d9f841c72a48552d7`; `58b1fe7e7b984f9a67fd530a450485601a0b2d59d7e878c4e0aa6b80e488d9d9` |
| m6 | `.ultramath/smy0d8lw2/m6/recursion_obstruction.md`; `controls.py` | `dafc6fc5cfafcb0897f518b3cda6b35b967320591a516de5942250d45b9462a2`; `ded79cb74e4d8acf4f3f49de1cae1164dd46e4ace54723023a1c01803e4d695a` |

An m4 control failure seen during drafting was corrected by the author before this cutoff. The table is the corrected version, which I reran successfully. An abandoned m5 search script is not used as evidence; the reviewed m5 result is the final clone/quotient artifact above.

## 4. Artifact-by-artifact mathematical audit

### m1 — adversarial signature: consistent bounded deduction

The failure parameterization is correct. If $w_r=R-\varepsilon$, then

$$b_r=\frac ah+\varepsilon,\qquad
K_r=x_r+z_r-h-\frac ah-\varepsilon,$$

so

$$0\le K_r\le\delta-\varepsilon,\quad
x_r\ge1-\delta+\varepsilon+K_r,\quad
z_r\ge z_*+\varepsilon+K_r.$$

The $A\mid Y$ own-scale exponent $g_A=a/(a/h+\varepsilon)<h$ and the $B\mid W_r$ ratio identity

$$h-\rho_B=\frac{(h-1)(z_0-z_r)}{2-z_r+(z_0-z_r)}$$

are also correct. At the sharpest failure $\varepsilon=\delta$, the windows force $K_r=0$, $x_r=1$, $z_r=z_0$, and $\rho_B=h$. At $h=5/3$, $g_A=8/5<5/3$ and the uniform lower bound $\rho_B\ge13/8$ follows.

Outer caps and moving-$q$ first-cut inputs are used, not proved anew. Moving-height quantifiers stay on the alleged bad subsequence. Conditional independence, direction uniqueness, and all cited recoveries are consistent. No common-shift reservoir or fresh-chain inheritance is claimed. The note correctly concludes only a necessary dual-fiber signature for an adversary.

### m2 — exact entropy polytope: valid adverse certificate, no probability law

The closure rules implement direction uniqueness and the stated recoveries. Both Markov families are legitimate: $A\perp(D,V)\mid U$ from the uniform $A$-law in a $U$-fiber, and $A\perp D\mid V$ from averaging over $B$ in a $V$-fiber. The assignment attains

$$H(Z,Y)=\frac52,\quad b=\frac56,\quad w=\frac12,\quad K=0,$$

with target residuals $1/30$. Since the old caps already imply $H(Z,Y)\le5/2$, the exact point proves sharpness of the encoded relaxation.

The final certificate passed independently: base Shannon/Markov checks, grouped ZY/MMRV, product-copy inequalities, and 7,232 conditional-Ingleton instances. The conditional-Ingleton premises include the required determinacy, and accidental zero informations in the certificate are not treated as genuine-chain premises. This distinction is necessary: the broader exploratory enumeration finds nine negative instances under accidental premises, which are correctly excluded.

This is not a graph distribution, genuine posterior, moving-height sequence, global moving-$q$ construction, or legal $J$-stratum. It does not exhaust arbitrary vector groupings across copies, all non-Shannon inequalities, or all slopes. Its correct conclusion is only that the listed entropy deductions cannot improve the old cap from the encoded inputs.

### m3 — conditioned BSG: valid budgets plus Issue R8-M3-01

The exact conditional independence $X\perp cD\mid(Z_r,V)$ is proved correctly and gives weak dependence with no loss. With $Q=Q_r$,

$$\ell=2h-1-Q,\quad E=3h-2-Q,\quad E=s+f,\quad
w=H(V\mid Z,Y)+f.$$

The small-sum feasibility bound $\kappa\ge|Q-h|/2$ and, assuming SS with certified loss $\kappa$,

$$w\ge H(V\mid Z,Y)+E/2-\kappa,
\qquad w\ge R+\Delta-2\kappa,$$

are correct. Thus uniform $\kappa<\Delta/2$ would close the target, but SS is unproved and the BSG conclusion is unnecessary for that conditional implication.

**Issue R8-M3-01.** Section 2 correctly proves $f\le2h-3$ at $Q=2$. Section 4 and `controls.out` instead assert $f\ge2h-3$ (at $h=5/3$, $f\ge1/3$). These contradict one another. The correct unconditional deduction is

$$\ell=2h-3,\quad E=3h-4,\quad s\ge h-1,
\quad\Longrightarrow\quad 0\le f\le2h-3.$$

An SS certificate gives $f\ge E/2-\kappa$, but the feasibility *lower* bound on $\kappa$ cannot be substituted to reverse it. A sharp SS certificate with $\kappa=(2-h)/2$ would give the displayed direct lower bound and force equality, but that extra hypothesis is absent and unproved.

Consequently, the correct necessary mixing bound is

$$H(V\mid Z,Y)\ge R-f\ge R-(2h-3)=\frac{2-h}{h},$$

which is $1/5$ at $h=5/3$. The submitted m3 summary uses this correct ceiling. The linked Section 4 sentences and output label `direct f>=1/3` need correction or an explicit sharp-SS hypothesis. This does not invalidate the fixed-$V$ ceiling, conditional positive lemma, or the conclusion that no legal-support transport is supplied. See `.ultramath/smy0d98md/m1/primary-m3-audit.md` and the executable polarity check in `checks.py`.

The note correctly states that BSG copies are not shown to lie in $S_y$, preserve $(Y,W,J)$, retain global caps, or complete a middle line. No same-shift/same-$Y$/same-$J$ reservoir is constructed.

### m4 — $U$-fiber product representation: consistent exact reformulation

Lemma 1 correctly gives a uniform $A$-law in each $U$-fiber and $A\perp D\mid U$. Since $(U,Z_r)$ recovers $A$,

$$w_r=H(U\mid Z_r,Y).$$

The identities $K_r+J_r=I(A;W_r)$ and $I(A;Y)=I(Z_r;Y)+J_r$ have the correct chain-rule conditioning. At $h=5/3$, near $x_r=1$, the old and required leakage bounds are respectively $J_r\le1/6$ and $J_r\le2/15$.

The exact posterior weights

$$q_{z,y}(u)=\mathbf1_{\{A_{u,z}\in G\}}\,
\mu_u\!\left(\frac{y-\alpha_rz-\beta_ru}{c}\right)$$

include direction and middle-line legality through $\mu_u$. The collision formula and Jensen bound have the correct reverse-fiber polarity. A uniform $\mathbb E\mathcal C\le M^{-R+o(1)}$ would suffice, but no global bound on this moment is proved.

The corrected current control passed on all 46,656 legal walks, including exact rational posterior/collision formulas and numerical entropy identities. Moving-height uniformity and moving-$q$ consequences remain missing, and no new same-$J$ stratification is claimed.

### m5 — same-base tensor obstruction: consistent bounded result

The clone-degeneracy theorem is exact. On $O_r=(Z_r,W_r)$, any $Z_t$ with $t\ne r$ recovers $A$, and any $W_\mu$ with $\mu\ne\lambda_r$ recovers $D$ via

$$W_\mu-W_r=(\mu-\lambda_r)D.$$

Hence every nonempty same-base joint section has conditional entropy $w_r$; independent products multiply it. This correctly rules out a gain from same-base multidimensional sections alone, not coupling different base fibers or constructing a fresh chain.

The quotient model's ranks, pair recoveries, collision sum $31/256$, and second-power sum $267/65536$ check exactly. Its normalized $a=4/3$, $b=5/6$, $w=1/2$ profile is adverse only. It has no outer extremal graph, maximizing genuine chain, growing-height caps, or legal posterior. The linear-pencil exclusion and the optional all-range scalar specification are algebraically consistent. No target proof or full-premise counterexample follows.

### m6 — two-scale recursion: consistent zero-net-gain obstruction

For a fresh inner graph with $g=h-\eta$ and $q=2-\rho$, the generalized cuts give

$$C(h)\eta\ge F(h)+(2h-1)\rho+o(1),
\qquad C(h)=h^2+3h-2.$$

At $(g,q)=(h,2)$, forcing the inner small-sum cap from these cuts is exactly $Z\le z_*(h)$, the original unresolved strengthened first cut. The $h=5/3$ overshoot $1/12$ and thresholds $\rho_{\rm cons}=1/63$, $\rho_{\rm ss}=1/75$ check exactly.

The note properly distinguishes an actual fresh chain from a scalar window point. Outer $\mathrm{Sat}(h)$ does not transport the inner maximizing law, conditional independence, or entropy normalization. Direct recursion on the original reverse fiber is inert because $H(P_t(A)\mid Z_r,Y)=w_r$ for $t\ne r$, yielding only $w_r\le h w_r$. No legal survivor or improved posterior bound is claimed.

## 5. Global premise and quantifier matrix

| Obligation | Audit result across the six artifacts |
|---|---|
| Outer projection caps | Correct where used. m1 uses them in signed windows; m2 saturates only fixed-$r$ caps; m3/m4 do not derive their missing positive estimate; m5's quotient model does not satisfy global outer caps; m6 assumes inner caps without transporting them. |
| Moving-height uniformity | No artifact proves a new uniform positive bound. m1 preserves the alleged bad-subsequence quantifier; m2 does not model heights; m3's positive lemma is conditional on uniform SS; m4's moment bound is explicitly uniform but unproved; m5's genuine-chain theorem is pointwise; m6 keeps inner/outer height mechanisms separate. |
| Moving $q$-maximality | Correctly not replaced by the vacuous scalar $Q_r\le2$. m1 uses the sourced first cut; m2 explicitly omits the global supremum; m3/m4 do not smuggle in $Q_r=h$; m5 does not claim a quotient realization; m6 does not identify inner and outer suprema. |
| Conditional independence | m2/m3/m4 prove the relevant $U$- or $V$-fiber factorizations from the genuine law. None assumes independence after conditioning on $Y$. m6 correctly refuses to reuse the old independence for a fresh inner chain. |
| Direction uniqueness and recovery maps | The cited recoveries are consistent with $D\mapsto C$, $(A,Y)\mapsto(A,B,C)$, $(Z_r,X)\mapsto A$, and $(Z_r,Y)\leftrightarrow(Z_r,W_r)$. My independent script verifies the affine maps and a finite chain. |
| Same shift / same $Y$ / same $J$ | No artifact constructs the required survivor. m3 explicitly identifies missing copy-to-$S_y$ and $J$ transport; m4 uses the genuine posterior but not a new $J$ bound; m2 and m5 are adverse only. |
| Genuine expected-log posterior | m4's weights and the established dyadic sandwich are compatible. No artifact improves the asymptotic expected log count. Entropy assignments, quotient models, and scalar window points are not genuine-posterior counterexamples. |
| Signed margins | The required $8/15$ versus old $1/2$, $\delta=1/30$, and $\Delta=2/15$ are consistently distinguished. The exception is m3's localized $f_r$ polarity error, which reverses one fixed-$V$ statement but not the final target arithmetic. |

## 6. Literature hypotheses checked

### Tao entropy BSG

I inspected `research/green-37/round-08-legal-support/sources/tao-0906.4387v5.pdf`, SHA-256 `e64249fbae096316a60e5e5b32041fbe9adbc7e7740ea34d0408dd996b3472c0`. Theorem 3.1, equations (24)--(28), requires both

$$H(X,Y)\ge H(X)+H(Y)-\log K$$

and

$$H(X+Y)\le\frac{H(X)+H(Y)}2+\log K.$$

Its conclusion concerns the specified conditional-copy construction, with entropy retention losses $\log K$ and an additive $7\log K$ independent-sum loss.

Direct application to $Y=X+cD$ uses the pair $(X,cD)$. At saturation, $H(X)=1$, $H(cD)=h$, and $H(Y)=h$, so the small-sum defect is

$$h-\frac{h+1}{2}=\frac{h-1}{2}>0\qquad(h>1).$$

Thus $\log K$ would have to grow at least linearly in $\log M$; direct low-loss BSG is invalid. m3's conditioned weak-independence statement is valid, but its SS hypothesis remains unproved and its copies have no automatic legal-support interpretation.

### ZY/MMRV and conditional Ingleton

The m2 script's ZY/MMRV signs match the finite-random-variable inequalities. I checked the original MMRV statement in Makarychev–Makarychev–Romashchenko–Vereshchagin, *A new class of non-Shannon-type inequalities for entropies*, Theorem 1 (author PDF `https://konstantin.makarychev.net/pdf/nonshann.pdf`, inspected SHA-256 `521f8ba44c7f8af56a84eff459f1eddfa618a6088701ca2c2f1cfe2104c28cdc`). It applies to arbitrary random variables $u,v,z,x_1,\ldots,x_n$; the auxiliary-copy step removes the temporary conditional-independence assumption. No additional hypothesis is silently required in m2's formula. The conditional-Ingleton uses are restricted to antecedents actually implied by the genuine chain and determinacy.

## 7. Checks actually run

All commands below were run from `.ultramath/smy0d98md/m1/`. Outputs in that directory are exact records, not claims of unrun checks.

```bash
python3 checks.py | tee checks.out
python3 ../../../.ultramath/smy0d8lw2/m1/controls.py | tee primary-m1-controls-review.out
python3 ../../../.ultramath/smy0d8lw2/m3/controls.py | tee primary-m3-controls-review.out
python3 ../../../.ultramath/smy0d8lw2/m4/controls.py > primary-m4-controls-review.out 2>&1
PYTHONDONTWRITEBYTECODE=1 python3 ../../../.ultramath/smy0d8lw2/m5/controls.py | tee primary-m5-controls-review.out
python3 ../../../.ultramath/smy0d8lw2/m6/controls.py | tee primary-m6-controls-review.out
PYTHONDONTWRITEBYTECODE=1 python3 -u ../../../.ultramath/smy0d8lw2/m2/certificate.py | tee primary-m2-certificate-review.out
```

Results:

- `checks.py`: exit 0; exact scalar, affine, finite-chain, wrong-sign, BSG-defect, and m3-polarity controls pass. `checks.out` records the final passing version.
- m1: exit 0; all exact algebra controls pass.
- m2 final certificate: exit 0 in 250.196 seconds; all 2,822,086 counted checks pass, including 7,232 conditional-Ingleton checks. Earlier Shannon/ZY LP runs are also saved as `primary-m2-chain-lp-shannon.out`, `primary-m2-chain-lp-zy.out`, and copy/MMRV variants.
- m3: exit 0 for its assertions and finite-chain checks; this does not validate the erroneous printed inequality discussed above.
- m4 corrected version: exit 0 in 24.442 seconds; all 46,656-walk checks pass. `REVIEW_EXIT_STATUS=0` is appended to the captured output.
- m5: exit 0; exact quotient/tensor/scalar controls pass.
- m6: exit 0; exact scalar and shift controls pass.

No Lean file, repository-wide suite, or asymptotic graph test was run. The checks are symbolic or finite controls only; none is evidence by itself of the moving-height theorem.

## 8. Exact remaining gaps and scope

The reviewed artifacts isolate several equivalent missing inputs but do not prove any of them:

1. the uniform joint cap or $K_r$ inequality stated in Section 2;
2. a same-$Y$, same-$J$ common-shift survivor with loss $\eta<\Delta(h)$ and genuine output mass $1-o(1)$;
3. m3's uniform SS with $\kappa<\Delta/2$, or a legal-support/mixing transport of BSG copies;
4. m4's uniform posterior collision bound;
5. a fresh maximizing inner chain for m6, or a coupling of different base fibers for m5;
6. exclusion of m1's dual-fiber failure signature or of m2's $K=0$ boundary by the full growing-height/global-$q$ premises.

The saturated endpoint $h\ge\alpha$ is not used as an answer. XOR, capped, finite-field, quotient, scalar, and entropy-polytope models remain adverse controls only. Within that scope, the review supports the bounded residual conclusions, with the explicit m3 correction above, and finds no below-cubic closure or exact full-premise counterexample.
