# Independent non-author shadow review — round-09 cross-fiber attempt

## Verdict

I did not obtain the uniform joint cap or a full-premise counterexample in my independent attempt. None of the reviewed primary artifacts supplies one either. The strongest positive method artifact is primary m1's exact two-walk collision/meeting law; its remaining output-weighted domination implication is unproved. Primary m2 gives a valid exact-period collapse theorem and finite graph controls, not an asymptotic transport. Primary m3 gives a substantial corrected two-page entropy obstruction, not a probability law. Published m4 and m5 omit a genuine inverse recovery and their displayed tables violate the resulting determinacy equalities; independent repaired replays pass, but those repaired objects remain same-chain/same-$Y$ assignments rather than a cross-fiber escape.

This is a scope review, not an admission or qualification decision.

## 1. Independent derivation and attempt

Before opening primary reports I derived the budgets, recoveries, and clone obstruction in `independent-preactifact.md`. At $h=5/3$,

$$R=\frac{2(h-1)^2}{h}=\frac8{15},\qquad
h+\frac{2h-2}{h}=\frac{37}{15},$$

whereas the old joint cap is $1+1/(h-1)=5/2$ and the old reverse exponent is $1/2$. Both improvements are exactly $1/30$. Since $(Z_r,W_r)$ and $(Z_r,Y)$ are information-equivalent,

$$w_r=3h-2-H(Z_r,W_r)+o(1),\qquad
K_r=I(Z_r;W_r)=x_r+z_r-H(Z_r,W_r).$$

Thus, at the sharpest old profile $x_r=1$, $z_r=3/2$, $K_r=0$, the target is $K_r\ge1/30+o(1)$. The distinct outer-reservoir surplus is $(h-1)(2-h)/h=2/15$, not $1/30$.

The affine identity is

$$Y=\alpha_r Z_r+\beta_r W_r,\qquad
\alpha_r=\frac{u-s}{r-s},\quad \beta_r=\frac{r-u}{r-s}.$$

Both coefficients are nonzero. Therefore **any two** of $Z_r,W_r,Y$ determine the third, including $(W_r,Y)\mapsto Z_r$. Other needed maps are $(Z_r,X)\mapsto A$, $(U,Z_r)\mapsto A$, $(A,Y)\mapsto(A,B,C)$, and $(Z_r,D,Y)\leftrightarrow(Z_r,X,D)\leftrightarrow(A,D)$. In contrast, $(Z_r,D)$ alone need not recover $A$: $D$ recovers $C,V$ but not the other meeting line $B$.

For $O_r=(Z_r,Y)$ and $t\ne r$, $(O_r,Z_t)$ recovers the whole residual chain; a second channel with a different coefficient does likewise. Independent residual clones conditional on the same output therefore give only $n w_r$. In particular, the primary m4/m5 identity $H(O_t\mid O_r)=w_r$ is exactly this same-base obstruction, not an escape from it.

My direct cap attempt is recorded in `independent-attempt.md`. It uses the genuine $U$-posterior on multiple base fibers and does not produce the required collision bound or signed gain. `two_base_control.py` is a real nine-line graph law with 19 legal walks and six $U$-fibers. At output $(Z,Y)=(10,2)$, two different $U$ bases have exact posterior probabilities $2/5,3/5$; the global collision expectation is $43/45$. Every walk passes all output inverse maps, the listed chain recoveries, both conditional-independence families, and signed-shift coordinate checks. This is only a finite unit control: it does not realize Sat($5/3$), an extremal sequence, moving heights, or moving $q$.

## 2. Primary m1 — genuine two-walk collision law

**Artifacts:** `cross_fiber_collision.md`, `controls.py`, `controls.out`, `controls.err` (hash file `primary-m1-reviewed.sha256`).

I replayed the control in 5.1 seconds with empty stderr. It checks 46,656 genuine walks, 33,696 and 41,472 output fibers at two nonbase slopes, all 219,816 ordered same-$Y$ pairs, exact conditional independence, recoveries, posterior collisions, and the finite dyadic sandwich. Output: `primary-m1-controls.replay.out`.

The universal decomposition is valid on the campaign domain $r\notin\{s,u\}$. If $O_r=O'_r$ and $U=U'$, then $(U,Z_r)$ and $Y$ recover the whole walk, so the pair is diagonal. Off diagonal, $U\ne U'$, $D\ne D'$, and the two first lines meet only at $r$. If $p_o=\Pr(O_r=o)$, $\delta_o$ is the same-$U$ collision mass and $\Gamma_o$ the cross-$U$ mass, then

$$p_o^2=\delta_o+\Gamma_o,\qquad
\mathcal C_o=\frac{\delta_o}{p_o^2}=1-\frac{\Gamma_o}{p_o^2}.$$

The same-$Y$ partition into diagonal, same-$U$ meeting at $s$, no finite meeting, and a unique finite cross-$U$ meeting is also valid and keeps out-of-roster pairs explicit. This is genuinely different from an entropy assignment or same-output tensor section.

Two small formal corrections are needed, neither affecting the main criterion:

* The stronger assertion $D\ne D'$ must retain the hypothesis $r\ne u$. It is false at $r=u$. `m1_domain_control.py` gives a five-line genuine-chain counterexample with identical $O_u$ and $D$ but distinct $U$. For $\rho=u$ in the global partition, use $O_u=(X,Y)$ and $(U,X)\mapsto A$ directly; the partition itself survives.
* The necessity discussion should say that **large** Shannon entropy need not imply small collision probability. The present phrase “small Shannon conditional entropy” is the wrong direction/wording.

The sufficient criterion remains unproved: on typical outputs it requires $\Gamma_o/p_o^2\ge1-M^{-8/15+o(1)}$ at $h=5/3$, or a direct Shannon substitute. The finite graph is not an asymptotic Sat graph and supplies no moving-$q$ or outer-cap implication.

## 3. Primary m2 — exact coset collapse and graph-law controls

**Artifacts:** `coset_transport_audit.md`, `controls.py`, both prime outputs (hash file `primary-m2-reviewed.sha256`).

The collapse calculation is correct under its explicitly stated exact prime-field/global hypotheses. If $T$ is the period label and $\kappa=H(D\mid T)/L$, then

$$H(A\mid T)=\kappa L,\quad H(A,D\mid T)=(2h-2+\kappa)L,\quad
I(A;D\mid T)/L=\kappa-(2h-2).$$

Projection-fiber measurability and the outer cap give $H(P_t(A)\mid T)\le(1-h+\kappa)L$. The conditional graph entropy inequality then yields $(\gamma-1)\kappa\ge\gamma(h-1)$, hence $\kappa\ge h$ after $\gamma\downarrow h$. Since $\kappa\le h$, $T$ is trivial. A nontrivial exact product split is therefore incompatible with those global inputs. The report correctly warns that a rational-vector-space finite set has no nonzero exact translation period; approximate transport remains open.

I replayed $p=5$ and $p=7$, covering 3,125 and 16,807 chain atoms. My augmented copy `m2_controls_replay.py` adds the direct $Z=2Y-W$ decoder and verifies $|P_3(G)|=p^3$. Both runs pass (`primary-m2-controls-p5.replay.out`, `primary-m2-controls-p7.replay.out`). Every output has $p$ legal first lines in distinct $U$-fibers with uniform genuine posterior.

The model has $h=3/2$, not $5/3$, and satisfies the local target there. The $P_3$ growth confirms exactly why it does not meet the global outer-cap assumption. It is a valid local graph-law countercheck to the claimed product independence, not a full-premise Green-37 counterexample.

## 4. Primary m3 — corrected two-page non-Shannon obstruction

**Artifacts:** `report.md`, `controls.py`, `ingleton_elimination.cpp`, `legacy_replay_corrected.py` and outputs (hash files `primary-m3-reviewed.sha256`, `primary-m3-report-reviewed.sha256`).

The current m3 artifact correctly includes $(W,Y)\mapsto Z$ and removes the two inconsistent one-page classes. My independently rebuilt core replay passes in 15.7 seconds: 166,824 one-page grouped Ingleton rows, 245,760 two-page monotonicity rows, 860,160 CMI rows, 65,536 page-function conditional-independence pairs, and all lattice joins/meets/submodularity checks. See `primary-m3-controls.replay.out`.

The 353-state elimination is a proof by conservative eliminations, not a claim to have enumerated $353^4$ rows. I checked the code logic: strict subelements occur earlier in the ordering; common-meet and CMI skips are sound; and `possible_join` is exactly the Ingleton negativity expression. Zero returned candidates therefore certifies all 15,527,402,881 ordered closed quadruples, given the verified lattice premises. The J/CMI decompositions then cover every encoded vector-group instance of the ten selected DFZ inequalities and the full Matúš family.

I also independently ran the complete corrected legacy suite, not merely its recorded output. All 2,822,086 checks passed in 281.919 seconds; see `primary-m3-legacy-corrected.replay.out`.

The C3c transfer boundary is correctly stated in substance: within-page obstructions are not positive Green-37 theorems, and mixed cross-page scalars remain open. However, the report's “small erratum” paragraph about DFZ-8 is factually wrong for the pinned source. Direct `pdftotext -layout` extraction of the pinned PDF (SHA-256 `70d21515...`) shows Table 3 coefficient **1** on $I(B;C\mid A)$, agreeing with original DFZ and the controls. The paragraph claiming that the PDF displays 2 should be deleted. The executable uses the correct coefficient.

Scope remains exact: two pages share $U$, have distinct output fibers and exact conditional-copy independence at the entropy-assignment level, and both retain $H(O)=5/2$, $K=0$, $w=1/2$. There is no probability/graph realization, moving-height or global-$q$ transport, mixed cross-page scalar, legal support, $J$, or genuine posterior. Thus this is a valid bounded multi-output entropy obstruction, not closure.

## 5. Published m4/m5 — recovery determinacy gap and repaired replay

**Artifacts:** m4 `two_base_obstruction.md`, `two_base_certificate.py`; m5 `moving_height_variational.md`, `variational_certificate.py` (hash files `primary-m4-reviewed.sha256`, `primary-m5-reviewed.sha256`).

The published m4 table has

$$H(Y,W_r)=70/30=7/3,\qquad H(Z_r,Y,W_r)=75/30=5/2,$$

and the analogous $7/3<5/2$ discrepancy for $Y,W_t$. But $(W_r,Y)$ determines $Z_r$, so these entropies must be equal. The published m5 segment inherits the defect: at $\tau=0$ the difference is $20/120$, and at $\tau=1/4$ it is $17/120$ on both pairs. `recovery_map_audit.py` checks these exact discrepancies.

This is not an irreparable counterexample to the underlying vectors:

* `m4_corrected_replay.py` adds $(W,Y)\mapsto Z$ and $(S,Y)\mapsto T$, restricts the table to the resulting 51 closed classes, and passes all 209,843 encoded rows (`primary-m4-corrected-closure.replay.out`).
* `m5_corrected_driver.py` restricts both original endpoints to that full closure and passes all 419,686 endpoint rows, with the same exact blocking CMI (`primary-m5-corrected-closure.replay.out`). The repaired tangent has 20 nonzero entries, so the published 24-entry table itself should be corrected.
* Rebuilt exact C++ checks on the repaired m4 vector pass all 33,105,600 grouped-ZY assignments and all 158,838,240 order-two plus 451,725,120 order-three grouped-MMRV assignments. Negative controls on the superseded vector return status 1 with 24 and 48 violations respectively.

The published artifacts therefore need the recovery/table corrections before their certificates can be cited as full-recovery certificates. It would be wrong to hide this behind the successful but incomplete original replay.

Even after repair, m4/m5 are not cross-fiber escapes. Their bases are $(Z_r,Y)$ and $(Z_t,Y)$ on the same chain, and $(O_r,O_t)$ recovers the whole chain, giving $H(O_t\mid O_r)=w_r$. The $B$-side coordinate $E$ and its variation do not change that deterministic same-base relation. The valid conclusion is a bounded two-slope/cross-$q$ polytope obstruction and a variational face, not a multi-fiber probability-law result. Moving heights, global $q$, legal support, $J$, and genuine posterior remain absent, and there is still no $1/30$ gain.

## 6. Checks actually run and limits

`run_checks.sh` is the consolidated runnable check for the budgets, genuine two-base law, pinned m3/m4/m5 artifacts, recovery repairs, grouped certificates, and negative controls. Its output is `run_checks.out`. Separate replay outputs for m1 and m2 are named above. The hash files identify the exact primary bytes reviewed.

No higher-order m4 MMRV family beyond orders 2,3, full DFZ closure on m4/m5, mixed cross-page scalar closure, asymptotic graph computation, or Lean formalization was run. The primary m3 full Matúš/selected-DFZ conclusion is within its own 353-state lattice and decomposition scope. My finite genuine laws are controls, not capped counterexamples. No journal, admission, normalization, release, or canonical edit was performed.

## Exact remaining global gap

The missing implication is still a uniform genuine-chain estimate

$$H(Z_r,W_r)\le h+\frac{2h-2}{h}+o(1),$$

or equivalently $w_r\ge R(h)+o(1)$ / the appropriate positive $K_r$ bound. A collision proof must establish output-weighted cross-$U$ domination with the correct $M^{-R+o(1)}$ scale; an entropy proof must add a constraint outside the certified finite closures; a transport proof must retain approximate legal posterior, moving-height uniformity, and moving-$q$ maximality. None of the reviewed certificates supplies the required signed $1/30$ improvement at $h=5/3$.
