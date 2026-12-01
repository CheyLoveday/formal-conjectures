# Checked partial results from `smx2js8ff`

These are bounded, partial-return reusable results, not completion claims.
Each accepted report was read in full and replayed locally against the current
sources. m5/d6 was returned once for correction of a textual constant/sign
conclusion; its corrected resubmission is included, bounded to conditional scalar
arithmetic. The rejected claims are not part of this bank.

| direction | banked result and file | mathematical boundary | source/replay |
|---|---|---|---|
| m1 / wall semantic controls | `verification/transport/WallSemanticAdapter.lean`, `WallDonorShapeCheck.lean`, `OMAStatements/S_oeis_a004432.lean` | Exact local main-literal `Bad` → `WallZ` given the pinned external theorem. Local congruence supplies `¬4∣d`, local Legendre supplies sum-of-three-squares, root and integer divisibility conversions are complete; d=59,21,11 controls are compiled. Donor proof not replayed; separate candidate/OMA `Bad` bridge and full target consumption not attempted. | External statement f819bc658afbbdf8af8329decacc6335d1f13c9d; fresh `build.sh` exit 0. `md` import corrected to the actual `A343099.Defs` when preserved. |
| m2 / chirality | `verification/gauss/M2GaussChirality.lean` | Primitive v with pairwise different absolute coordinates gives disjoint sign/cyclic families and r3prim≥48, hence count at that n given hPrim≤2. Equal first absolutes give exact stabilizer. Explicit n=35 collision disproves the normalized-complement class bijection. No full Gauss. | File sha256 before banking `a1d0b68ced215f652021d47ad7dbca6c090aacf1868b9039e842b352107eade3`; coordinator lean exit 0. |
| m3 / unit frames | `verification/gauss/UnitFrame.lean` | Norm-two orthogonality iff a repeated square coordinate, with constructive frames. Forces n=2x²+z²; exact nonexistence at 35 and membership of the missed reduced form (1,1,9). Bounded obstruction to normalized complement only, not a theorem that Gauss must use a named class action. | Coordinator lean exit 0; all 14 reports standard. |
| m8 / seed and transport control | `verification/gauss/Card5Obstruction.lean`, `Card5Seed.lean` | Bad essential for quaternion transport: the non-bad 59 example satisfies all other hypotheses including seed while the norm equation is impossible. `bad_seed` gives 2a²+b²=n, a,b>0, for every bad n without squarefree or coprimality. Not distinct-coordinate existence. | Replay of both, including the same locally maintained Legendre source, exit 0 and standard axioms. |
| m6 / class-number window | `verification/analytic/LOneConstantLedger.lean` | Given the separate ClassNumberFormula, L-one is exactly the hPrim-reduced inequality. C≤2π suffices for its consumer; literal Tatuzawa/source constants leave explicit gaps. Logarithmic/trivial estimates do not reach the requirement. This does not prove the actual formula, its native identification, or necessity against other proofs. | Coordinator lean exit 0; all 15 reports standard, including odd/even character controls. |
| m7 / Pintz moving point | `verification/analytic/PintzPoint.lean`, `PintzPointExport.lean` | Generic Pintz really uses the sign once, at `signPoint M`. Native `lOneLower_of_pintzPoint` takes only ∀d, LargeBad d → 0≤Lreal d(signPoint d), with all other local character/convolution inputs supplied. That premise is still open; no sign or L-one bound is constructed from it yet. | New full generic and native coordinator replays both exit 0. Reports only propext/Classical.choice/Quot.sound. |
| m4 / diagonal multiplicities | `verification/gauss/DiagCount.lean`, `Audit.lean` | Positive primitive ordered representations decompose exactly into six Dset-bijections and three Rset-bijections. This is formal `Pos.card_eq`. The sign-factor step to the full odd triple formula and classical genus criteria are explicitly not compiled and not counted as delivered Gauss. | Fresh build plus Audit exit 0; all 13 records standard. |
| m5 / corrected scalar arithmetic | `verification/analytic/LoneArithmetic.lean` | Returns conditional hcnf + hPrim-count arithmetization and the small-card threshold, with precise `C≤2π` deficit and no claim that χ-only routes are impossible. Initial wrong Tatuzawa conclusion was withdrawn. Class-formula and Cutoff.h↔hPrim translation remain open. | Fresh replay of corrected source exit 0; all reports standard. |


The extra m4/d8 diagonal research was initially noticed after its first finding;
it is now explicitly bounded by `attack-cards/ATK-DIAGONAL-DECOMPOSITION-01.md`
and has its own stop conditions. m7 is a separate bounded Pintz-strengthening
screen. All eight directions have now ended with reviewed partial results, including
one correction. Administrative completion of the swarm is not mathematical closure.
No result above discloses an unconditional proof of LOneLower (or of its moving-point
sign), SquarefreeGauss, OddIntervalSign or the registered target.

## PointClosure verified wrapper (separate bounded audit)

At the base commit above, two further conditional exports were added to the
existing native `InterfaceAudit`: `A343099.PointClosure.target_of_pintzPoint`
and `A343099.PointClosure.registered_of_pintzPoint`. Both retain exactly the
moving-point sign assumption, feed the native `lOneLower_of_pintzPoint` and
independent quaternion target, and introduce no extra axiom or hidden premise.
Focus replay and the full native/main additions replay both completed; the latter
exited 0 in 449.33 s with 764 standard-axiom reports and no forbidden axiom
occurrences. The raw log, a self statement audit, skills used, and the still-open
sign obligation are in `research/a343099-point-sign/`. No further mathematical point-sign attack was run during that wrapper check.
The derivative-margin card was then registered separately. The subsequent
bounded run was `smx44bych`, with eight members using
`moonshotai/kimi-k3.1-pro` at maximum reasoning.

## Moving-point attack results from `smx44bych`

The original six scoped returns are preserved in `verification/analytic/`:

| direction | preserved result | boundary |
|---|---|---|
| REAL-DERIV-01 | `RealDifferentiability.lean` proves real differentiability of the actual native `Lreal` at positive reals and identifies its derivative with the real part of the continued complex derivative. | Regularity only; no magnitude, endpoint value, sign or nonvanishing. |
| REAL-MVT-02 | `RealMVT.lean` and `RealMVTCorollaries.lean` prove the real segment-variation bounds and their native corollaries. | A derivative bound and an independent positive endpoint bound must still satisfy the displayed margin inequality. Neither is supplied. |
| CLASSNUM-EST-05 / POINT-COUNTER-07 | `ClassNumberGap.lean`, `PointCounterAudit.lean` prove the selected point is strictly left of the checked near-one threshold and that a negative selected value entails a zero strictly to its right. | These are domain/counterexample controls, not a proof of a zero-free interval. A zero exactly at the point remains compatible with the nonstrict target. |
| TARGET-AUDIT-08 | `TargetAudit08.lean` audits the exact casts, point range, local registered predicate and conditional wrappers. | No upstream/OMA admission or native unconditional classification. |
| PINTZ-MARGIN-04 | `PintzMargin.lean`, `PintzMarginExport.lean` prove `NegativeAllowance → LOneLower`, with point allowance exactly `-0.008502/log X` at the same `signPoint`. | The negative allowance is not proved. This is a genuinely weaker sufficient input, not the original point sign or an unconditional L-one theorem. |
| SOURCE-EST-03 / POSITIVE-CANCEL-06 | `SourceEst03.lean` and `PositiveCancel.lean` preserve exact logarithmic and finite-gap arithmetic obstructions. | The compiled $\kappa\ge1$ quadratic-log screen is not itself a derivative estimate. The cutoff bound loses at least $1/2$ for each cutoff in its intended margin test; different cancellation methods are not ruled out. |

The two primary estimates examined by SOURCE-EST-03 were Elsenhans--Klüners--Nicolae,
[arXiv:1803.02056v1, Lemma 3](https://arxiv.org/abs/1803.02056v1), and Sumaia
Saad Eddin, [arXiv:1705.03596v1, Theorem 1 and Application A](https://arxiv.org/abs/1705.03596v1).
Their exact read excerpts are retained in `research/a343099-point-sign/work/`.
The first has an unproved near-one nonvanishing hypothesis and does not cover
the point. The second concerns Laurent--Stieltjes coefficients for $n\ge2$;
it supplies no first-derivative bound. Neither supplies the actual endpoint
and derivative magnitudes needed here. No no-Siegel-zero or GRH premise was
introduced. The successful compiled controls do not constitute a sign proof,
`LOneLower`, Gauss, or OMA `main`.

The preserved expanded source inventory now contains **348 files and 3,017
declaration sites**, with zero axiom declaration sites. The repaired native
export and all original additions were included in a complete replay of
`verification/build_native_additions.py`: exit 0 in **9:29.24 seconds**,
peak RSS **7,216,136 KiB**, and **813 axiom reports with zero nonstandard
reports**. The compiler log, timing and standalone error/axiom scan are under
`research/a343099-point-sign/checks/`. The append-only point-sign ledger still
reports **NOT YET: goal #1 is open**.
