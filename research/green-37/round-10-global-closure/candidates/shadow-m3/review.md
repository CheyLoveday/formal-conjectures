# Independent non-author shadow review — Green-37 round 10

**Reviewer:** shadow m3, swarm `smy7q9lom`, direction d4 (hostile alternative/counterexample construction)  
**Primary reviewed:** `smy7q8r7q`  
**Attempt:** `um-1d3f50c14e016013b66de4f99333421af4acb02d59d936190738379cbc8fa4f8`  
**Hash/status cutoff:** 2026-12-28T22:32:50Z  
**Role boundary:** independent evidence and adversarial review only; no qualification, normalization, admission, release, journal write, canonical edit, dependency installation, or nested agent.

## 1. Outcome

**Neither the strict joint cap nor an exact full-premise counterexample was obtained.** Seven primary members submitted explicitly bounded residual objects. Primary m7, m8, and m9 had no member artifacts and no `ultramath_submit` call at the cutoff; their unsubmitted transcripts are not evidence. No administrative state should be read as mathematical closure.

I found no submitted uniform proof to validate. The main bounded results are useful:

- m4 gives an actual two-base linear probability law on the old-cap interface, ruling out every deduction from that interface using only universal information inequalities.
- m2 gives a genuine nonlinear finite-field graph sequence with asymptotic scalar saturation and a fixed `1/5` defect, but its available-`r` outer exponent is `4/3`, not `1`.
- m1 proves a necessary fixed-mass low-entropy posterior-reservoir condition for any counterexample.
- m5 proves an exact mixed-page inequality, but its direct signed bound is `31/6`, worse than both the old `5/2` and target `37/15`.
- m3 and m6 prove precise transport/conditioning obstructions; m10 proves a hardness transfer and adversary budget.

These do not supply the required new global implication. Several prose/computational defects require correction, detailed in Section 5; none changes the no-closure conclusion.

## 2. Pre-primary firewall and independent derivation

Before opening the round-10 brief or any primary byte, I froze `preprimary-derivation.md` at 2026-12-28T20:33:00Z. Its SHA-256 after the recorded correction is

`5d47bfa25e0db163ba4b313d0e532fa264e9192d2dcc175aaf2ca984fcbab8b2`.

The contact boundary and source hashes are in that file and `preprimary-contact-ledger.md`. Inputs were the reviewer task, campaign statement/notes, and named pre-round-10 evidence. I did not independently reprove Davis's original growing-height theorem or the established dyadic-`J` sandwich; those are explicitly imported interfaces.

Independently derived before primary contact:

- `h+(2h-2)/h=37/15`, `R(h)=2(h-1)^2/h=8/15`, and `Delta(h)=2/15` at `h=5/3`;
- all signed `1/30` residuals: `5/2-37/15`, `8/15-1/2`, `5/6-4/5`, and `1/6-2/15`;
- `H(O_r)=3h-2-w_r+o(1)`, hence the cap is equivalent to `w_r>=R(h)+o(1)`;
- all affine recoveries, including `(W,Y)->Z=(Y-beta W)/alpha` and `(S,Y)->T`, and the `r!=u` guard for `D!=D'`;
- the typical-output collision-to-Shannon implication and its output weighting;
- the full leakage equivalent `J_r<=h-H(Z_r)-R(h)+o(1)` and sharp-small-sum polarity guard.

I also constructed two exact abstract hostile controls before primary contact:

1. One posterior atom `1/2`, with the remaining `1/2` spread over `n-1` points, has `H=log 2+(1/2)log(n-1)` but collision `1/4+1/(4(n-1))->1/4`. Thus **large** Shannon entropy need not imply small collision.
2. Take `n^2` deterministic outputs of mass `1/(2n^2)` and `n` outputs of mass `1/(2n)`, each posterior-uniform on `n` points. Then
   `Gamma/C=(n-1)/(n+1)->1`, while bad genuine output mass is `1/2`, `E C_o=(n+1)/(2n)->1/2`, and `H(U|O)=log(n)/2`. Global cross-`U` fraction tending to one does not imply typical-output domination. This is an abstract channel, not a graph/full-premise counterexample.

`preprimary-checks.out` passed the exact arithmetic, `Delta=h-1-R`, aggregate law for every `n=2..100`, and sampled recoveries. Its first run failed because I had written an invalid symbolic Delta identity; that failure is preserved and the corrected identity was rerun. The later `hostile_controls.py` exited 0 with empty stderr, extending exact checks to `n=2..1000`, nonsharp defect windows, moving-height quantifiers, XOR conditioning, and recoveries (script SHA-256 `15dc8c07d2bd05c9b60d4cb79685597e5f0f16b637eb2eb0f71bee6d1970e7ab`; output `090f4c019dd50acef457d7b004d4c4e7deed213c8cc357095e0593bd0b1a3e12`).

## 3. Exact primary report hashes and scoped verdicts

All four submitted paths per member, with exact companion hashes, are listed in `primary-reviews.md` and reproduced in `final-capture.txt`.

| Primary | Report SHA-256 | Non-author assessment |
|---|---|---|
| m1 | `eb7187c3215c164fd265c72b8252a1ec2bd5a7ee3ec5e3a6b43bc2993b702136` | Necessary-reservoir theorem valid; Section 5 conditional-information identity false; diagonal/exponent prose needs polarity correction. |
| m2 | `93bfc8c11034f229fea73ffe000e835b2db206770b3032e4ebeb12336efad710` | Genuine nonlinear adverse family and exact legal posterior valid; fails `P_2` outer cap and global/rational premises. |
| m3 | `700b36068b664eb74ecd9ed9553ac05a20ddfaaf3028f614a2b12f50e4a71d6b` | Conditional degeneration and determinant theorem valid; output-only lines do **not** lose the posterior, contrary to summary wording. |
| m4 | `153c18be076a5a6e887df3fb6054ca4fa9d1549740c8957928b826302b016ad7` | Exact two-base old-cap linear probability law valid; auxiliary copy-LP constraint system remains misencoded/reduced. |
| m5 | `58ff5595a8b533399380f6ae9dcf395a060715ad587a6c69baa1642797e2c5f2` | Exact source transport valid; `31/6` direct bound and support/BSG/lifting failures correctly scoped. |
| m6 | `101c092a5916e3d293ef9098795190e3047bf3c17eaf9fdf19b5b8613f5b547d` | Legal-posterior BSG obstruction valid; normalization and nonweak-dependence wording need correction. |
| m10 | `2c11f0a3f40f1886bad3abc981171c3c30c7f0608765269e6e55c3ca80ffa664` | Hardness transfer and entropy identities valid; Proposition 3(b) needs an omitted lower-bound step, supplied in my review. |

Primary m7/m8/m9: **no submitted artifact/report hash exists**. Their transcript files were last modified at 20:56:14, 20:39:11, and 21:08:42 UTC respectively and their member directories were empty at the cutoff. I do not review live reasoning as a proof.

## 4. Checks I actually ran

All replays ran read-only from my own directory with `python3 -B` (plus `-u` for m10); generated outputs/JSON stayed in my directory.

| Primary artifact | Independent result |
|---|---|
| m5 `controls.py` | Exit 0, 1.201 s, empty stderr, stdout byte-identical to submitted `controls.out` (`79d3a904a2cefe42c55afc1ad0ec46cb4493e96c3a1ddc797ef9be905a130d7f`). |
| m6 posterior controls | Exit 0, 2.575 s, empty stderr, byte-identical output `c419b3eaad41c5006481bee0d493b54ebba19a91f304c781961b7748ad575b9a`; 46,656 walks. |
| m4 both linear scripts | Both exit 0, combined 2.092 s, empty stderr; stdout and regenerated JSON byte-identical. Exact `2^18` latent, all 256 one-page ranks, recoveries/caps/62 Markov rows, both posteriors replayed. |
| m1 both diagonal controls | Both exit 0, combined 6.083 s, empty stderr; byte-identical outputs `d271c6d10aca4c74873a3973d2fae18872cb1ba9be910b5226273166fd6e918b` and `2a0ab820bfe6e60ece54d1f0d227f976c0ef904771ec53a40b93cccd7863a2fc`. Included 46,656 walks, 219,816 same-`Y` pairs, all 33,696/41,472 outputs. |
| m3 conditioned-`q` controls | Exit 0, 0.304 s, empty stderr, byte-identical `f603c8baeaebd934b2cd4a2956c8264bbb55f9defe363d5a0bcc6ac182f8cf26`; 36 walks and 81 determinant controls. |
| m2 quadratic controls at `p=3,5` | Both exit 0, combined 15.717 s, empty stderr; byte-identical outputs `5f19f9c70eedd56269b99ec9d8e7a11b8ee791c4ad7849a73de20a380be44035` and `6355110c4e53aa8033b2a037c3cb92dd8ea5814f1a1239e71563795ea0fb866c`; 19,683 and 1,953,125 walks. |
| m10 `checks.py` | Exit 0, 53.271 s, empty stderr. Every line except runtime-dependent final timing was byte-identical; my time 53.24 s. Submitted manifest passed `sha256sum -c`. |
| m1 conditional-identity countercheck | Exact rank recomputation on m4's law: actual `I(Z;U|W)=2` bits, reported formula gives `5`; output hash `70e9f243e884b203c929008d79fd585c7a58331dfe43f93c061e7c88eba5fe5e`. |

I did **not** rerun m5's separate 209,843-row recovery script, m1's exploratory restriction search, primary `py_compile` commands, m4's LP optimizers, or intentionally failing historical versions. I ran no Lean build, repository-wide test suite, asymptotic rational graph computation, or external formalization. Floating-log entropy checks are diagnostics only; exact support/multiplicity arguments and written universal proofs carry the corresponding claims.

## 5. Failures and required corrections

### 5.1 Primary m1: false conditional-information identity

Section 5 states `I(Z;U|W)=H(Z,W)-h`. The correct identity is

`I(Z;U|W)=I(Z;U)-K=x+1-h-K=H(Z,W)-z+1-h`,

using `Z independent W|U`. Shadow d3/f20 and d5/f27 also flagged this; I independently verified it with exact integer ranks on m4's law: `H(Z,W)=15,H(U,W)=14,H(W)=9,H(Z,U,W)=18,h=10`, so the actual value is `15+14-9-18=2` bits, not `15-10=5`. The separate necessary-reservoir theorem does not use this false identity and remains valid.

The same report's “diagonal-dominated” wording is too strong: its own old-cap law has diagonal fraction `1/8` and cross-`U` fraction `7/8`. Moreover `C_o>=M^(-e)` implies conventional collision exponent `-log C_o/log M<=e`, not `>=e`. The displayed mass `1/31` and scale `31/60` are correct; only the terminology/polarity needs correction.

### 5.2 Primary m4: auxiliary copy-LP is not full verification

Prompted by shadow d1/f23/f25, I independently read current `copy_lp.py` (SHA-256 `1b5cd7dd5b2e63faec3c0f2e338f6e732dade457fb04383fb6900afd47e0d4fd`). It assigns `-1` to `H(S+i+j)`, while its own displayed `-I(i;j|S)` formula requires `+1`; its monotonicity loop includes only the lowest set bit per subset. The JSON does record 1,024 solver completions, but under a non-equivalent, reduced constraint system. Those results should not be described as full copy-lemma verification. The independently replayed exact linear probability law is unaffected and is the valid adverse evidence.

### 5.3 Primary m3: posterior interpretation

The proposition `L<->O_r` implies the entire conditional walk law is unchanged and `H(Xi|L)=H(Xi|O_r)`. Thus output-only pencils do not “lose the genuine `U`-posterior.” They merely recode the output and fail to add a new observation or one-line-per-walk/full-walk direction-unique legal graph. The exact determinant obstruction for fixed linear full-walk enrichment is valid.

### 5.4 Primary m6: normalization and nonweak-dependence wording

The exact finite display `H(U|O)=w_r` omits the campaign normalization by `log M`; it should use an unnormalized symbol or the asymptotic `w_r log M+o(log M)`. The claim that natural-coordinate dependence is non-`o(1)` should cite the established old bound `w_r>=1/2+o(1)` at `h=5/3`, not the unproved target `8/15`. Its output line also computes global conditional entropy, not the same numerical entropy on every fiber. The deterministic compatibility theorem is nevertheless correct.

### 5.5 Primary m10: Proposition 3(b) omitted inequality

The displayed upper bound on `log M_r` alone cannot prove effective height one. The conclusion is repaired by inserting

`M_r(T_r)>=|P_0(G_r)|=sigma_Q-1>=Q2^(-r)-1`.

Together with the report's upper bound this gives `log M_r=log Q-O(r)`, hence `log M_r=(1-O(1/log r))log Q` and the stated `1+O(1/log r)` height. The finite slope sweep is not itself an asymptotic proof. m10 also explicitly leaves `(S,Y)->T` unchecked; its bounded identities do not use that map, but this is not a complete every-recovery/full-premise audit.

## 6. Full-premise and adversarial assessment

No submission meets the strict positive or negative win condition.

- **New mixed/global information:** m5 supplies a genuine exact mixed-page relation, but its direct exponent is far too weak. m4 supplies a genuine probability law but no algebraic graph geometry. m1 supplies a new necessary posterior condition, not a contradiction. None proves new output-weighted cross-`U` domination or a direct uniform Shannon replacement.
- **Outer caps:** m2 fails decisively at `x_r=4/3`. m4 realizes only displayed abstract caps. No counterexample meets the full available-`r` cap.
- **Moving heights and moving `q`:** no submission realizes uniform Davis smaller-height availability or fresh global moving-`q` maximality. Fixed finite checks and displayed pair caps do not substitute.
- **Conditional independence:** m6 correctly shows why independence collapses after output conditioning. No legal posterior copy may assume the original product law without a new observation.
- **Direction uniqueness and legal support:** m2 has genuine direction-unique legal graph support but fails outer/global premises. m4 has only abstract `C<->D` identification and no Davis middle-line geometry.
- **Every recovery and `r!=u`:** the principal replayed constructions check both formerly omitted inverse maps and preserve `D!=D'` only for `r!=u`. m10's omission is scoped above. `W_u` remains undefined.
- **Genuine posterior and `J`:** m2 computes exact legal `p`-walk fibers in one stratum; m4 computes an exact abstract eight-walk posterior. Neither supplies a full-premise sequence. m1's same-`J` necessary-reservoir extension is valid.
- **Signed target:** no proof obtains the fixed `1/30` at `h=5/3`. A uniform proof must also handle nonsharp defects with `K>0`, not only the old `K=0` corner. My exact scalar control has `epsilon=1/60,K=1/120,x=1,z=179/120` satisfying the necessary windows; it is not a graph counterexample.
- **Collision caution:** no valid argument may infer small collision from large Shannon entropy, replace output weights with unweighted budgets, or reverse the collision-exponent inequality.

## 7. Precise remaining gaps

**Positive route.** Prove, uniformly for every available moving `r`,

`outer caps + moving-height uniformity + moving q-maximality + genuine legal global geometry`

`=> typical-output cross-U domination, or a direct Shannon estimate H(Z_r|Y)<=(2h-2)/h+o(1)`.

Equivalently, rule out m1's fixed-mass low-entropy legal posterior reservoirs. A successful argument must use geometric/global information absent or false in m4's old-cap probability law; another universal information inequality on the displayed scalar/recovery/Markov/cap interface cannot suffice.

**Adverse route.** Construct a rational growing-height extremal sequence at `h>=3/2` (necessarily forcing `h_SD>=3/2` and refuting `SD(1)`), then realize Sat and the rigid legal-posterior defect profile inside it. In particular:

- m2's family would need `H(P_2)/log M=1+o(1)` instead of `4/3`, rational growing heights, and global moving `q`, while retaining its legal one-parameter posterior;
- m4's abstract law would need genuine algebraic direction-unique legal support, moving heights, and global `q`;
- any sharpest old-profile adversary must have `x=1,z=3/2,K=0,w=1/2`, while nonsharp violations also remain to be excluded.

No such lift or full-premise counterexample is supplied.

## 8. Independence limitations

This is a non-author review, but not a claim of complete independent reproduction of every cited theorem. I used campaign and named prior evidence for the chain definitions and imported interfaces. External-source fidelity for Eriksson, Tao, Katz–Tao, Davis, and Green–Ruzsa was not exhaustively refetched in this lane; I checked the displayed deductions and local source-hash controls, and identify where the source-fidelity shadow is needed. Board notes prompted the added m1 conditional-identity and m4 LP checks; I independently verified both and attributed them above. All other mathematical judgments and replays are my own.

The abstract hostile controls are not full-premise counterexamples. Unsubmitted primary reasoning was not treated as evidence. I did not assess my own work as admitted, normalize any claim, write a journal, release anything, edit shared/lead/canonical files, install dependencies, or start nested agents.
