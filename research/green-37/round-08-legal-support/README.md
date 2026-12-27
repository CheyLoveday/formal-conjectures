# Round 08 — below-cubic legal support

## Final status

The bounded round is complete. Six primary reports and the independent shadow review were accepted only within their stated scopes. The custody monitor exhausted its 60-model-call budget without submitting and is **not accepted**. No uniform below-cubic proof and no exact full-premise counterexample was found. Green 37 remains open.

The exact remaining target, for $3/2\le h<\alpha$ under the separately imposed $\mathrm{Sat}(h)$ hypothesis, is

$$\mathbb E\log L_{Z_r,W_r,J}\ge R(h)\log M+o(\log M),
\qquad R(h)=\frac{2(h-1)^2}{h}.$$

At $h=5/3$, the required exponent remains $8/15$, versus the old $1/2$: a fixed deficit of $1/30$. The $h\ge\alpha$ endpoint was not accepted as an answer.

No canonical file was edited. No SnakeMath normalization, dry-run, application, journal write, admission, release or owner acceptance occurred. Administrative primary/shadow “solved” states cover scoped reports only.

## Primary results and lead verification

| Member | Accepted bounded result | Verification and exact boundary |
| --- | --- | --- |
| m1 | Necessary range $h\ge3/2$ and exact adversarial failure windows; dual-fiber signature | Controls and `py_compile` replayed. The sharpest failure would require $g_A<h=\rho_B$, but coexistence is not excluded. |
| m2 | Exact adverse entropy assignment attaining $H(Z,Y)=5/2$, $K=0$, $b=5/6$, $w=1/2$ | Full 2,822,086-check replay passed in 248.763 s with empty stderr; shadow independently passed it in 250.196 s. **Use the reclosed artifact:** original table omits $(W,Y)\to Z$ and is invalid; see R8-M2-02. Reclosed full replay passed in 282.135 s. This is a polymatroid, not a probability law or graph counterexample. |
| m3 | Conditioned-BSG feasibility and fixed-$V$ ceiling/mixing residual; conditional positive lemma | Controls replayed. **Subject to R8-M3-01:** unqualified `direct f>=...` is withdrawn; only an explicit sharp-SS certificate supplies the reverse bound. |
| m4 | Exact $U=P_s(A)=P_s(B)$ product representation, legal posterior and sufficient collision-moment criterion | All 46,656-walk controls replayed. The required global posterior-collision bound remains unproved. |
| m5 | Same-base clone degeneracy: every nonempty joint section has entropy $w_r$, and tensoring gives only $n w_r$ | Exact quotient, collision, tensor and scalar controls replayed. The quotient model is adverse only, not a full graph-chain realization. |
| m6 | Generalized two-scale cuts and direct reverse-fiber recursion obstruction | Controls replayed. At target scale the derived small-sum cap is exactly the original $z\le z_*(h)$ obligation, so there is zero net gain. |

Exact member bytes, source roots, hashes and scoped verdicts are preserved under `candidates/`. The independent shadow's [final audit](candidates/shadow-m1/review.md) checks all six pinned versions and confirms the same boundaries.

## Reusable mathematical deductions

### Nonvacuous range

Since $(X,V)$ is a function of $(A,B)$,

$$q=H(X,V)\le H(A,B)=2h-x_s+o(1).$$

Under $\mathrm{Sat}(h)$ with $q=2$ and $x_s=1$, this forces $h\ge3/2$. The added premise is therefore vacuous below $3/2$; the nonvacuous below-cubic interval is $[3/2,\alpha)$.

### Adversarial signature

Any failure $w_r=R-\varepsilon$ satisfies

$$b_r=\frac ah+\varepsilon,\qquad
K_r=x_r+z_r-h-\frac ah-\varepsilon,$$

with

$$0\le K_r\le\delta-\varepsilon,\quad
x_r\ge1-\delta+\varepsilon+K_r,\quad
z_r\ge z_*+\varepsilon+K_r.$$

The conditional $A\mid Y$ population is strictly subextremal, while $B\mid W_r$ is nearly extremal. At the sharpest old-defect profile, $K_r=0$, $x_r=1$, $z_r=z_0$ and $\rho_B=h$. This rules out low-$x_r$/low-$z_r$, capped, XOR and outer-only shortcuts, not the dual-fiber coexistence itself.

### Entropy-polytope obstruction

The m2 assignment satisfies the encoded Sat scalars, fixed outer and first-cut caps, both genuine Markov families and all encoded recoveries. It remains feasible after the listed grouped ZY/MMRV, product-copy and conditional-Ingleton families. Independent lead checks verified the primary MMRV formula, all enumeration counts, determinacy exclusions and a deliberate invalid-certificate rejection. Arbitrary cross-copy groupings, the full DFZ closure, all available slopes, moving heights and global $q$ geometry are not exhausted.

**Recovery erratum R8-M2-02:** the original table omitted $(W,Y)\to Z$ and is invalid as written. Use `candidates/m2/certificate_reclosed.py`; [the issue record](issues/03-full-recovery-closure/README.md) documents the defect and full replay. This correction does not change the scoped old-cap obstruction.

### Conditioned BSG and the m3 erratum

The exact factorization gives $X\perp cD\mid(Z_r,V)$. A certified small-sum loss $\kappa$ would imply

$$w_r\ge R+\Delta-2\kappa,$$

so uniform $\kappa<\Delta/2$ would close the target. That premise is unproved, and BSG copies have no automatic legal $S_y/Y/W/J$ interpretation.

[Erratum R8-M3-01](issues/02-m3-sharp-ss-polarity/README.md) is mandatory when reading m3. At $Q=2$, the chain alone gives $0\le f\le2h-3$. The inequality $f\ge2h-3$ follows only after explicitly assuming the sharp certificate $\kappa=(2-h)/2$. The necessary mixing bound remains

$$H(V\mid Z_r,Y)\ge R-(2h-3)=\frac{2-h}{h}.$$

The earlier lead dismissal of the shadow's concern was withdrawn.

### Exact $U$-fiber representation

Conditioned on $U=u$, $A$ is uniform in its $P_s=u$ fiber and independent of $D=d(C)$, with

$$\Pr(A=a,D=d)=\frac{\mu_u(d)}N$$

for $a\in G$ with $P_s(a)=u$. Since $(U,Z_r)$ recovers $A$,

$$w_r=H(U\mid Z_r,Y).$$

The legal posterior weights include direction and middle-line support, and

$$\mathbb E\mathcal C_{(Z_r,Y)}
=\frac1N\sum_{o:Q_o>0}\frac{\sum_u q_o(u)^2}{Q_o}.$$

Shannon/Rényi and Jensen give $H(U\mid Z_r,Y)\ge-\log\mathbb E\mathcal C$. Thus a bound $\mathbb E\mathcal C\le M^{-R+o(1)}$ would suffice with the correct reverse-fiber polarity. No such global estimate was obtained.

### Same-base and recursion obstructions

After fixing $O_r=(Z_r,W_r)\sim(Z_r,Y)$, any $Z_t$ with $t\ne r$ or $W_\mu$ with $\mu\ne\lambda_r$ recovers the whole residual chain. Every nonempty joint same-base section therefore has entropy $w_r$; independent Cartesian products only multiply it. A fresh cross-fiber inequality is needed.

Likewise, applying the two-scale cuts at the target scale returns exactly the original strengthened first-cut bound $z\le z_*(h)$. Direct reverse-fiber recursion yields only $w_r\le h w_r$. Neither is a new lower bound.

## Exact remaining obligation

The central missing uniform estimate remains

$$H(Z_r,W_r)\le h+\frac{2h-2}{h}+o(1),$$

or equivalently

$$K_r\ge x_r+z_r-h-\frac{2h-2}{h}+o(1).$$

A sufficient counting alternative is a same-shift, same-$Y$, same-$J$ legal-support survivor on genuine output mass $1-o(1)$ with fixed loss $\eta<\Delta(h)=(h-1)(2-h)/h$. Other exact sufficient inputs are m4's posterior-collision bound or an exclusion of m2's $K=0$ boundary by the full growing-height/global-$q$ premises. None was proved.

A further round should introduce a genuinely new cross-fiber or global-chain inequality, not repeat same-base tensor sections, outer-only shifts, scalar entropy rearrangements or unguarded BSG applications.

## Verification and custody boundaries

- Primary `smy0d8lw2`: six scoped reports accepted and stopped.
- Shadow `smy0d98md`: independent pre-artifact derivation and non-author review accepted and stopped.
- Monitor `smy0d9pkm`: direction abandoned after 60 model calls with 46 minutes remaining; no submission and no acceptance. Its 23 JSON captures and manifest verify, but the ledger is partial and includes the pre-erratum m3 verdict. See `candidates/monitor-disposition.json`. It was not restarted automatically.
- Full actual-roster `launch-check` passed before research; the roster is now terminal with all members `ENDED`.
- Lead and shadow control replays passed. No repository-wide test suite or asymptotic graph computation was run. No Lean formalization of the below-cubic target was produced.
- The canonical target remains SHA-256 `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f` and still contains `sorry`.
