# Non-author primary artifact reviews — m3

This file contains review segments for stable submitted bytes. It is not an admission or qualification. Overall attempt status remains pending the other primary submissions.

## Primary m5 — scoped source-transfer residual

### Exact submitted hashes

- `source_transfer_residual.md`: `58ff5595a8b533399380f6ae9dcf395a060715ad587a6c69baa1642797e2c5f2`
- `controls.py`: `9a6c37461b1d8ab5e8a58a610abb979542a3cb37b55cd6ec6375ea98803e907d`
- `controls.out`: `79d3a904a2cefe42c55afc1ad0ec46cb4493e96c3a1ddc797ef9be905a130d7f`
- `recovery_reclosed.out`: `f8ab2a67dd57438f5fe1fb9dfdec65a59596f53296a505b3b01e7a54f0e66123`

### Checks I actually ran

I executed the hashed `controls.py` with `python3 -B` from my own directory. It exited 0 in 1.201 s, stderr was empty, and my stdout was byte-identical to submitted `controls.out` (SHA-256 `79d3a904...130d7f`). This reran six symbolic identities, two PDF hashes, and four finite-page diagnostics. I did **not** rerun the separate 209,843-row recovery script; only its submitted output was among the four submission paths. I independently rechecked the source-transport algebra and signed arithmetic below.

### Mathematical review

The mixed-page transport is correct. For `E=(Z,U+nu D)`, `F=(0,mu D)` with `mu != 0`, `(E,F)` determines `(Z,U,D)`, hence `(A,D)` when `r!=s`; `E-F`, `E+F`, and `E+2F` are exactly the three displayed pages. The reconstructed four-slope proof's two submodularity recoveries are also valid: the mixed scalar cancels, leaving the stated inequality. No conditional copy is mislabeled as a legal Green walk.

At `nu=0`, Sat gives `t_{-mu}<=6-5h+2t_mu+t_{2mu}+o(1)`. Substituting the old cap on the right yields `6-5h+3T_old`, which at `h=5/3` is exactly `31/6`; its excesses over `5/2` and `37/15` are respectively `8/3` and `27/10`. Thus this mechanism is far from closure and the report says so accurately.

The support-slack guard is also valid: `n>=|supp O_mu|>=M^(a+o(1))`, `a>=1`, makes the second slack alternative `O((log M)^4/n^2)=o(1)` in unnormalized entropy units. The minimum therefore supplies no fixed normalized gain. Direct Tao BSG fails its small-sum hypothesis by `(h-1)/2`, equal to `1/3` at `h=5/3`. The lifting identities are correct: `b*-a/h=-F(h)/(h(h-1))`, `hb*-a=-F(h)/(h-1)`, with values `1/30`, `1/18`, and inner exponent `8/5` at `h=5/3`.

### Limitations and failures

- The four finite-page controls use `math.log` floating entropies. They are useful diagnostics, not exact entropy certificates; the exact result rests on the written theorem proof. The report mostly distinguishes this, but the phrase "exact controls" should not be read as exact rational verification of those four numerical slacks.
- The replayed recovery table is explicitly an entropy assignment, not a graph, genuine posterior, legal-support sequence, or moving-global-`q` realization. I did not independently replay it in this lane.
- The report does not prove typical-output cross-`U` domination, a direct Shannon replacement, a uniform moving-height estimate, or a full-premise counterexample. Its `31/6` direct bound is worse than the old cap.
- Source faithfulness of Eriksson/Theorem 3.2 and Tao is outside my independently fetched-source audit in this lane; I checked the reconstructed algebra and the submitted hash checks, not every PDF statement line by line. The source-fidelity shadow should be consulted independently, not treated as my verification.

**Review conclusion:** a coherent bounded mixed-page theorem and obstruction, explicitly not closure. No false positive win is identified in this submission. The precise remaining gap is still the global implication from outer caps, moving heights, moving `q`, and the genuine legal posterior to output-weighted cross-`U` domination or a direct uniform Shannon bound.


---

## Primary m6 — legal-posterior BSG obstruction

### Exact submitted hashes

- `posterior_bsg_obstruction.md`: `101c092a5916e3d293ef9098795190e3047bf3c17eaf9fdf19b5b8613f5b547d`
- `posterior_bsg_controls.py`: `3e46ea08f4c02dddf8410e638edbf1d0f74ed903d8a4b3a58438be80a6ab55b2`
- `posterior_bsg_controls.out`: `c419b3eaad41c5006481bee0d493b54ebba19a91f304c781961b7748ad575b9a`
- `posterior_bsg_controls.failures.md`: `b4bff67eae1ba554152b191597e0b96d71fd8261530fa72c08bb7139b60cee8e`

### Checks I actually ran

I executed the hashed control with `python3 -B` from my own directory. It exited 0 in 2.575 s, stderr was empty, and stdout was byte-identical to submitted `posterior_bsg_controls.out` (SHA-256 `c419b3ea...575b9a`). This replayed 46,656 legal walks, all encoded recovery maps, exact integer-mass conditional independence, and both output bases. I independently checked the deterministic recovery theorem and its entropy consequences. I did not rerun the two intentionally failing development versions; their diagnostics are preserved in the submitted failure note.

### Mathematical review

The central theorem is correct and useful as a route obstruction. Fix `O=(Z_r,Y)`, `r` outside `{s,u}`. Given `O`, `U` determines `A` through `(U,Z)`, `A` determines `X`, and `(X,Y)` determines `D`; conversely `D,Y` determine `X`, and `(X,Z)` determines `A,U`. Thus all four variables are information-equivalent on each legal output fiber. Consequently `H(A|D,O)=0` and

`I(A;D|O)=I(X;D|O)=H(A|O)=H(U|O)`.

The same recoveries survive any walk-measurable event or degree label. Zero conditional mutual information therefore forces a trivial residual walk posterior on each conditioned output fiber. Independent same-output copies remain legal but do not inherit weak dependence of their natural `(X,cD)` coordinates. This blocks that exact BSG implementation, not a different mixed observation or a direct Shannon proof.

The report retains both formerly omitted recoveries, the `r!=u` guard, legal `mu_u` posterior weights, and the correct shift sign. Its final target leakage formula is equivalent to my independently derived `J_r<=h-H(Z)-R`.

### Defects and limitations

1. **Normalization ambiguity.** The exact finite theorem writes `H(U|O)=...=w_r`, but the campaign and the report's later exponent comparison use `w_r=H(U|O)/log M`. Literally, the finite equality is off by `log M`. It should either use an unnormalized fiber-entropy symbol or state `H(U|O)=w_r log M+o(log M)` in the asymptotic setting. The deterministic equivalence and obstruction are unaffected, but the displayed theorem needs this correction.
2. **Non-weak-dependence justification cites the target.** The report infers that dependence is non-`o(1)` from the target `w_r>=8/15`, which is not yet proved. The conclusion is repairable without circularity: at `h=5/3`, the already available old cap `H(O)<=5/2` and `H(O)=3-w_r+o(1)` give `w_r>=1/2+o(1)`. That established bound, not the target, should be cited.
3. **Control wording overstates a per-fiber numerical check.** The script proves information equivalence on every fiber, then computes global conditional entropies. Its line `every output fiber has ...=0.555555556 bits` does not establish that every individual fiber has that entropy. The valid statement is equivalence on every fiber and the displayed global conditional entropy. Entropy values use floating `log2`; exact integer arithmetic is used for support and CI, not for these numerical values.
4. No saturation sequence, uniform moving-height estimate, moving-global-`q` consequence, posterior collision bound, legal survivor, or full-premise counterexample is supplied. The finite graph is a control only.

**Review conclusion:** a sound bounded incompatibility theorem for natural same-output BSG coordinates, with two correctable wording/normalization defects and one output-label overstatement. It is explicitly not closure. The remaining requirement is a genuinely mixed legal observation with proved weak dependence and signed inverse-sum margin, or a direct uniform Shannon estimate.


---

## Primary m4 — explicit two-base old-cap linear probability law

### Exact submitted hashes

- `residual.md`: `153c18be076a5a6e887df3fb6054ca4fa9d1549740c8957928b826302b016ad7`
- `linear_old_cap_realization.py`: `e3f8ca464997743482f347a8fba57103da316fb0dc47432a2cc1a0a678d42d3f`
- `linear_two_base_realization.py`: `fd91956bb1271f8eb66b60fe339946b99aa19fd8674dc85853ed6536379a3938`
- `failures.md`: `ea0f8e6cb99ded9eafadda93f417aea1b7d5018d2b5d0af4fcbb7163de8d67b5`

Referenced auxiliary bytes also reviewed: one-page output `7c004037957e9d501283f2a745343f396fc707a83d4a6a24a46e65019de2e225`, two-base output `ed705c3ddf46235306f0479edeab3f8cc0155add51cb8a991b88087c0c29ccd5`, one-page JSON `efc2b3bfa0bef602d0b62bd6350a72509425313b0696e21b3e678a4f0b8b25bf`, and two-base JSON `803cc1627888692e7bbb1f849891cb9022fd4a7d63d6a5137765383b80a0ffc8`.

### Checks I actually ran

I ran both hashed scripts with `python3 -B` from my own directory. Both exited 0 (combined elapsed 2.092 s), both stderr files were empty, both stdout files were byte-identical to the primary `.out` files, and both regenerated JSON files were byte-identical to the primary JSON. This independently replayed all 256 one-page subset entropies, exhaustive `2^18` latent states, every displayed two-base recovery/cap/Markov row, and both exhaustive posterior enumerations. The arithmetic is exact integer rank/pivoting and exact multiplicities, not numerical entropy optimization.

### Mathematical review

The construction proves its scoped adverse claim. A uniform latent variable on `F_2^18` and linear-image coordinates give an actual probability law. Rank-`r` images have exactly `r` bits of entropy, so every universal Shannon or non-Shannon information inequality holds on the model. The replay verifies both `H(O_r)=H(O_t)=15` bits, `K=0`, and three bits of residual walk entropy; normalized by six, these are the old `5/2`, `K=0`, and `w=1/2`, each with signed deficit `1/30` from the target.

The abstract product law is also exact: `B=(U,V)` has ten bits, each of `A,D` has a uniform independent four-bit residual given `B`, and `(A,D)` is bijective to the latent walk. Each output has eight equally likely walks with distinct `U`; per output, same-`U` collision is `1/8` and cross-`U` fraction is `7/8`. The required sufficient threshold is `1-2^(-16/5)>7/8`, and the expected log legal count is `3` bits rather than `16/5`, a `1/5`-bit (`1/30` normalized) deficit. Both mandatory inverse recoveries and off-diagonal `U!=U'`, `D!=D'` checks pass.

Consequently no deduction using only the displayed scalar/recovery/Markov/cap antecedents and universal information inequalities can prove the target. This is stronger than an entropy assignment, and the report correctly does not claim that it reproduces every entry of every earlier polymatroid or every global premise.

### Exact remaining gaps and limitations

- There is no algebraic line graph, no geometric direction uniqueness, and no Davis legal middle-line support. Identifying `C` with `D` and constructing an abstract `B`-conditioned product law does not fill those premises.
- There is no growing available-height sequence, no uniform moving-`r` estimate, and no fresh global moving-`q` supremum. Only the seven displayed pair caps are realized.
- The posterior is genuine for the abstract chain, not for a realized Davis graph. Tensoring or asymptotically scaling this finite law would not by itself supply the missing geometry or global quantifiers.
- The negative ZY searches are heuristic/scoped and are not needed for the adverse conclusion; the actual probability law is the decisive evidence.
- **Auxiliary LP custody/encoding defect.** Shadow d1's findings f23/f25 prompted an added source inspection. The current primary `copy_lp.py` (SHA-256 `1b5cd7dd5b2e63faec3c0f2e338f6e732dade457fb04383fb6900afd47e0d4fd`) still assigns coefficient `-1` to `H(S+i+j)`, although its own displayed `-I(i;j|S)` formula requires `+1`; its monotonicity loop covers only the lowest set bit of each subset. The 1,024 completed solver cases (JSON SHA-256 `5eddf1bcd130c6961d1a706d052140d27a0d150e5d34511d76c3655638d88900`) therefore use a non-equivalent, reduced constraint system and are not full copy-lemma verification. I did not rerun those optimizers and do not rely on their success. This defect does **not** affect the independently replayed exact linear probability law. The separate false `D->(U,V)` assertion was corrected and preserved.

**Review conclusion:** a valid and materially useful bounded adverse probability law, explicitly not a full-premise counterexample. It sharpens the missing implication: a successful proof must use geometric direction-unique legal support and moving/global-`q` information false or absent in this law; another universal information inequality on the displayed interface cannot supply the `1/30` gain. The auxiliary LP-success prose should be corrected/scoped, but is not load-bearing for this conclusion.


---

## Primary m1 — necessary low-entropy posterior reservoirs

### Exact submitted hashes

- `residual.md`: `eb7187c3215c164fd265c72b8252a1ec2bd5a7ee3ec5e3a6b43bc2993b702136`
- `work/verification.txt`: `7331785782d98a4e4c49ef9b72c1d5c502f95b3c0ab266050bfe1b0ddfa04eab`
- `work/necessary_diagonal_control.py`: `3d04a4effad760c911b0d726af5c5856e6796cf56b4a6cf94cf0cf5b6b285c47`
- `work/linear_old_cap_diagonal_control.py`: `84ef73a7f88e41bc3ddd70f42c726e46530b37df4986eff0cb8a5371ab063896`

Auxiliary submitted-run outputs reviewed: necessary control `d271c6d10aca4c74873a3973d2fae18872cb1ba9be910b5226273166fd6e918b`, linear control `2a0ab820bfe6e60ece54d1f0d227f976c0ef904771ec53a40b93cccd7863a2fc`, and exploratory restriction output `8443d67051f19ef8d18316e2db82ffbf7511eb2f51a10a5513a02c2cbfc5eff3` (read only, not rerun).

### Checks I actually ran

I ran both hashed control scripts with `python3 -B` from my own directory. Both exited 0 (combined elapsed 6.083 s), stderr was empty, and both stdout files were byte-identical to the primary outputs. The first replay imported and reran the checked 46,656-walk law, including its 219,816-pair same-`Y` partition, then checked all 33,696/41,472 output fibers. The second replayed the copied exact linear-law construction and diagonal constants. I did not rerun the separate exploratory restriction search or the primary `py_compile` command.

### Mathematical review

Theorem 1 is correct. If `g` is the genuine mass of outputs with `H_o<=tau=T-delta/2`, nonnegativity gives `w>=(1-g)tau`, hence `g>=delta/(2T-delta)`. On those outputs `H_2<=H` gives `C_o>=2^(-tau)`, and `C_o<=max_xi pi_o(xi)` gives the popular-atom bound. Selecting one maximum-atom legal walk per output yields an output transversal of genuine mass at least `g2^(-tau)`. This is a genuine necessary condition, not a restatement of the sufficient cross-`U` criterion.

The asymptotic substitution is also valid after absorbing fixed-deficit/`o(1)` errors. At the old `h=5/3` profile, `epsilon=1/30`, so `epsilon/(2R-epsilon)=1/31` and `R-epsilon/2=31/60`. The same-`J` extension follows from `H(Xi|O,J)=H(Xi|O)-H(J|O)` and `H(J)=o(log M)`; popular witnesses remain in their observed legal degree stratum.

### Terminology/polarity defects and limitations

1. **“Diagonal-dominated” is too strong.** The theorem proves a lower bound on diagonal collision `C_o` and an upper bound `Gamma_o/p_o^2<=1-2^(-tau)`. It does **not** prove `C_o>1/2` or diagonal mass exceeding cross-`U` mass. Indeed the accompanying old-cap law has diagonal fraction `1/8` and cross-`U` fraction `7/8`, and my independent aggregate control allows global cross-`U` fraction tending to one while low-entropy outputs persist. “Low-entropy” or “collision-lower-bounded at the required scale” is the accurate description.
2. **Collision-exponent wording reverses the conventional exponent.** From `C_o>=M^(-R+epsilon/2+o(1))`, the conventional exponent `e_o=-log C_o/log M` satisfies `e_o<=R-epsilon/2+o(1)`, not `e_o>=...`. The formulas and numerical constants are correct; phrases such as “collision exponent at least `31/60`” must be read only as a lower-bound scale and should be corrected to avoid the wrong polarity.
3. Finite-fiber entropies use floating `log2`, so those replay values are diagnostics; the universal theorem and exact support/multiplicity arguments carry the mathematical claim. The exploratory restriction search is explicitly floating and not evidence about other sequences.
4. **Section 5's conditional-information identity is false.** The report displays `I(Z;U|W)=H(Z,W)-h`. Correctly, conditional independence `Z independent W|U` gives `K=I(Z;U)-I(Z;U|W)`, so `I(Z;U|W)=x+1-h-K=H(Z,W)-z+1-h`. A board finding by shadow m1 (d3, f20/f22) prompted this added check; I independently verified it on primary m4's exact linear law: `H(Z,W)=15,H(U,W)=14,H(W)=9,H(Z,U,W)=18,h=10` bits, so the actual conditional information is `15+14-9-18=2` bits, not the displayed `15-10=5`. This error is in closure-attempt prose, not in Theorem 1 or its replay.
5. The linear old-cap law remains abstract, without algebraic direction-unique legal geometry, moving heights, global `q`, or Davis middle-line support. Neither control is an asymptotic `Sat(h)` realization or counterexample.

**Review conclusion:** a valid bounded necessary-reservoir theorem with explicit mass and popular-legal-walk constants, but the diagonal/exponent prose needs the polarity corrections above and Section 5's false conditional-information identity must be corrected. None of these defects supplies closure, and the main theorem does not depend on the false identity. The exact remaining step is to contradict these fixed-mass low-entropy posterior sets using full geometric/global premises, or realize them in a full-premise adverse sequence.


---

## Primary m3 — conditioned-`q` and linear-pencil obstruction

### Exact submitted hashes

- `conditioned_q_residual.md`: `700b36068b664eb74ecd9ed9553ac05a20ddfaaf3028f614a2b12f50e4a71d6b`
- `controls.py`: `45788cc1e9f5760ef6c547763b485d7b76cd2aa0f34357adef662d3922e8ef91`
- `controls.out`: `f603c8baeaebd934b2cd4a2956c8264bbb55f9defe363d5a0bcc6ac182f8cf26`
- `controls.initial-failure.err`: `5f35f16a34472de7ff262d57e931286d256a4c524853adb44274d772f4ecddea`

### Checks I actually ran

I executed the hashed `controls.py` with `python3 -B` from my own directory. It exited 0 in 0.304 s, stderr was empty, and stdout was byte-identical to submitted `controls.out`. This replayed all 36 legal walks, recoveries, exact CI/product multiplicities, eight nontrivial output fibers, shift signs, exponent arithmetic, 81 determinant controls, and the collision-polarity example. I did not rerun the intentionally failing initial shift version; its traceback is preserved.

### Mathematical review

The exact output-fiber degeneration is valid: for `O_r=(Z_r,Y)`, every `Z_t` with `t!=r` (using `U,X` directly at `s,u`) is information-equivalent to `U` conditional on `O_r`, so all non-`r` projections have the same residual entropy. Reapplying the conditioned graph inequality gives no gain. Also `H(Z_r,Z_t|Y)=H(A,D|Y)` by two-projection recovery.

Theorem 4.1 is correct for its stated fixed finite-dimensional rational linear pencil. With `F` injective, identify `F` with an isomorphism onto its image. The component in that image is `(L+tau I)F_0 xi`; `det(L+tau I)` is monic of degree `dim W`, so all but at most `dim W` rational parameters recover `xi`. Hence every nonexceptional projection has full-chain entropy `3h-2` under Sat, leaving no non-full roster for that fixed linear enrichment. Nonlinear and nonuniform constructions are expressly outside its scope.

The signed exponent ledger, both mandatory recoveries, the `r!=u` guard, and the direct mixed-page `31/6` failure all agree with my independent calculations.

### Conceptual correction and limitations

1. **Output-only pencils do not lose the posterior.** Proposition 3.1 proves `L<->O_r`, hence `H(Xi|L)=H(Xi|O_r)` and, more strongly, the entire conditional walk law is unchanged. The report's statements that output-only lines “cannot preserve a nontrivial genuine `U|O` posterior” and the submission summary's “lose the genuine `U`-posterior” are therefore inaccurate. What is lost is one-line-per-walk/full-walk direction uniqueness and any new legal graph information. The output construction is merely a recoding of `O_r`, so it cannot by itself add a constraint beyond the original cap. This correction does not rescue a `q` application, but it changes the stated obstruction.
2. The determinant theorem excludes only fixed full-walk **linear** enrichment. It supplies no impossibility result for nonlinear, nonuniform, mixed-page, or direct Shannon mechanisms.
3. The finite 36-walk chain is not a saturation sequence. No moving-height uniformity, fresh global `q`, legal surviving reservoir, or full-premise counterexample is obtained. The initial failed shift assertion is preserved, not counted as a pass.

**Review conclusion:** the exact entropy degeneration and determinant theorem are sound bounded results. The output-only interpretation should say “no new observation/full-walk legal direction uniqueness,” not “posterior lost.” The remaining direction-specific need is a genuinely mixed direction-unique legal/output-weighted observation with non-full available projections and controlled global-`q` transport, or a direct uniform Shannon bound.


---

## Primary m2 — nonlinear finite-field adverse family

### Exact submitted hashes

- `adversary_residual.md`: `93bfc8c11034f229fea73ffe000e835b2db206770b3032e4ebeb12336efad710`
- `quadratic_saturation_control.py`: `5e3f16dd6b4ac6083ee4377110bf4bc1f838e12101435ddfa84eb7b5581f31f4`
- `quadratic_saturation_p3.out`: `5f19f9c70eedd56269b99ec9d8e7a11b8ee791c4ad7849a73de20a380be44035`
- `quadratic_saturation_p5.out`: `6355110c4e53aa8033b2a037c3cb92dd8ea5814f1a1239e71563795ea0fb866c`

### Checks I actually ran

I ran the hashed control independently at `p=3` and `p=5` with `python3 -B`. Both exited 0 (combined elapsed 15.717 s), both stderr files were empty, and both stdout files were byte-identical to the submitted outputs. This replayed 19,683 and 1,953,125 genuine walks, exact support/multiplicity counts, all encoded recoveries, both output posterior laws, and exhaustive `p=3` conditional independence. I independently checked the universal algebraic CI, entropy, and posterior derivations below.

### Mathematical review

The graph and chain laws are correct. Direction `d` reads `a,b,m,n` and recovers `l`, so directions are unique. The exact projection fibers are `p^2,p^2,p` on `P_0,P_1,P_2`, respectively, giving `P_2` support `p^4`. The latent nine-variable parameterization gives `p^9` equal legal walks and constant joining degrees.

The moving-pair calculation is exact: off-diagonal `(e,f)!=(a,b)` pairs have multiplicity `p`, diagonal occurring pairs have multiplicity `p^2`, yielding

`H(X,V)=(6-p^(-2))log p`,  `q=2-1/(3p^2)->2`.

The full `Y` support bounds `p^4-p^2 <= #fiber <= p^4+p^3` are valid, so `y->5/3`. Most importantly, from `(Z,Y)` one recovers all parameters except `l`; exactly its `p` choices remain legal. Therefore every output has a uniform `p`-walk genuine posterior, `H(O)=8log p`, `H(U|O)=log p`, and `L=p` in the sole degree stratum. With `log M=3log p`, the joint exponent is `8/3` and `w=1/3`, each with fixed residual `1/5` from the required values. All recoveries, including both mandatory inverse maps and the `r!=u` off-diagonal distinction, check out.

### Exact failed premises and limitations

- `H(P_2)/log M=4/3`, not `1+o(1)`. This is a direct failure of the available-`r` outer cap, not a small asymptotic error. Consequently this is not the sharpest old profile with `x_r=1,K_r=0`.
- The family is finite-field with fixed slopes, not a rational growing-height extremal sequence. No global moving-triple `q` supremum or moving-height uniformity is proved. Only the displayed two-slope branch saturates asymptotically.
- Its posterior cross-`U` fraction `1-1/p` tends to one but the collision scale `p^-1` is much larger than required `p^(-8/5)`, a useful concrete confirmation of the output-scale caution. This does not repair the failed outer/global premises.
- Other floating-point graph searches and failed constructions are exploratory only. No unrun `p=7`, rational lift, or full-premise claim is made.

**Review conclusion:** a valid new asymptotic genuine-chain adverse object with exact legal posteriors and a larger `1/5` defect after the outer cap is dropped. It is explicitly not a full-premise counterexample. The precise adversarial lift would need to reduce `P_2` to exponent `1+o(1)` and supply rational growing-height/global-`q` premises while retaining saturation and the one-parameter legal posterior; no such lift is given.


---

## Primary m10 — hardness transfer, squares graph, and adversary budget

### Exact submitted hashes

- `residual.md`: `2c11f0a3f40f1886bad3abc981171c3c30c7f0608765269e6e55c3ca80ffa664`
- `checks.py`: `daaeb4f2183abc56d9e2da0c37df76969ead79cd1ca1fe7ffd81eed4dd6d6855`
- `checks.out`: `8f8bf722d624111d8eff470e87feb1c670eea3fb690ca24ac27fef1fef5d318e`
- `MANIFEST.sha256`: `edbbd84605760c64e3c8da0464feaf1e0f2720ab4d017d4cf50e7ea23439ea54`

### Checks I actually ran

I executed the hashed `checks.py` with `python3 -B -u`. It exited 0 in 53.271 s with empty stderr. Every output line except the runtime-dependent final line was byte-identical to submitted `checks.out`; my runtime was 53.24 s. The submitted manifest also passed `sha256sum -c` for all five listed files. This replayed 1,970 genuine walks and the exact support/CI cells, all ten floating-entropy identity diagnostics, 2,155 slopes on six squares graphs, and the separate failed-saturation diagnostic. I independently checked the displayed proofs of Theorems 1/4 and Propositions 5/6.

### Mathematical review

The translate argument in Theorem 1 is correct: a bounded forbidden set cannot meet all `J|R|+1` bounded-height translates of a finite roster, and a fixed translate then turns P1 into a lower bound exceeding every `beta<h`. Two projections give the needed scale divergence. Proposition 6's diagonal choice `beta_n=h^*-1/n`, Cartesian powering, and upper comparison at every `gamma>h^*` correctly construct an extremal sequence at `h_SD`. Thus a full-premise adversary at `h>=3/2` would indeed force `h_SD>=3/2` and refute `SD(1)`; this is necessary, not sufficient, and the report keeps the second Sat/profile realization step open.

The ten entropy identities are correct. In particular the repaired identity is

`I(Z;Y)=K+H(Y)-H(W)`,  `I(A;Y)=J+K+H(Y)-H(W)`,

not the earlier uncorrected board simplification. The violation window follows: with `Sigma=h+a/h=1+z_0-delta`, failure gives `K<x+z-Sigma`, hence `x>1-delta`, `z>z_0-delta`, and `0<=K<delta`. At `h=5/3`, these are `29/30`, `22/15`, and `1/30`. These are weaker necessary windows than the full `epsilon,K`-dependent signature and do not close it.

### Proposition 3 proof omission and repair

Part (a)'s interval/residue bound is valid and the replay verifies its finite domain. As written, part (b) jumps from an **upper** bound on `log M_r` to the effective-height conclusion; that alone has the wrong direction. The conclusion is nevertheless repairable from a simple omitted lower bound: `t=0` is allowed, so

`M_r(T_r)>=|P_0(G_r)|=sigma_Q-1>=Q2^(-r)-1`.

Combined with the report's upper bound `log M_r<=log Q-0.128r+O(log r)`, this gives `log M_r=log Q-O(r)` on both sides. Since `log Q~r log r`, one obtains `log M_r=(1-O(1/log r))log Q`, hence `log|G_r|/log M_r=1+O(1/log r)` and `|G_r|<=M_r^(1+epsilon)` eventually. This step should be inserted; the finite sweep alone would not prove the asymptotic statement.

### Limitations

- The entropy-identity checks use floating logarithms; exact support and rational mass checks are exact, while the universal identities rest on the written proofs.
- `(S,Y)->T` is explicitly not checked. It is not used in these identities, so the bounded results stand, but the report is not a complete every-recovery/full-premise audit under the campaign's blanket requirement.
- Part C fails `h>=3/2` and saturation and is correctly labeled diagnostic only. No rational growing-height `Sat(h)` chain or fixed full-premise violation is supplied.
- I checked the displayed deductions from the report's `SD` definitions. I did not independently refetch Katz–Tao's `SD(alpha)` statement or the Green–Ruzsa implication chain in this lane; those external-source assertions remain for the source-fidelity review.

**Review conclusion:** valid bounded hardness/adversary bookkeeping after inserting the elementary Proposition 3(b) lower-bound step. No full-premise counterexample or cap proof is obtained. The first adversarial premise remains construction of an extremal sequence at exponent at least `3/2`; independently, one would still need Sat and the rigid legal-posterior profile inside it.
