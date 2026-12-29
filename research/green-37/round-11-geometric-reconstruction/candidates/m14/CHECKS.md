# m14 / G4 — executed checks (exact) and preserved failures

All commands run from this directory; outputs under `out/`; hashes in `MANIFEST.sha256`.

| Command | Exit | Output | Covers |
|---|---|---|---|
| `python3 lift_family.py 3`, `5` (v2 engine) | 0 | `out/lift_p3.v2.out`, `out/lift_p5.v2.out` | p-box lift: every walk (11,223 / 693,675), direction uniqueness asserted, exact posterior, identity residual <= 1.3e-14 |
| `python3 balanced_box.py 3`, `4`, `5` (v2 engine) | 0 | `out/balanced_box_L{3,4,5}.v2.out` | balanced box: every walk (458,688 / 4,667,125 / 30,880,944), `U` distinct on every output, identity residual <= 2.1e-13 |
| `python3 pairs_q.py 3..6` | 0 | console (summary in THEOREMS.md) | independent pair-only computation of `q`; reproduces `1.7164, 1.7304, 1.7443` of the full engine |
| `python3 f2_common_info.py` | 0 | `out/f2_common_info.out` | rowspace intersections of `U,X,Z,T` over F_2 (dimension 0) |
| `python3 f2_inequality_search.py` (corrected) | 0 | `out/f2_inequality_search.out` | Davis (2) on the F_2^18 law: exhaustive 1-dim (262,143), 10 variables, 21 pairs, 20,000 random subspaces |

Preserved failures (not deleted, not used):
* `out/lift_p3.buggy-first.out`, `out/lift_p5.buggy-first.out`: first engine used
  `np.unique(return_index=True)` as sorted-fibre starts; produced `U distinct on every output: False`
  (two walks of one output sharing `U`, impossible by Theorem 1). Fixed with cumulative counts.
* `out/balanced_box_L{3,4,5}.out`: count-based entropies for `Y,W,(Z,W)`; violates
  `H(Z,Y)=H(A,B,C)-H(U|Z,Y)` by up to `0.0075`; superseded by `*.v2.out` (walk-mass weighted).
* `out/f2_inequality_search.buggy-first.out`: wrong test (mutual informations instead of conditional
  entropies) flagged every `W`; corrected test finds no violation.
* `lift_family.v0_unused.py`: first draft, never run to completion.

Not run / not claimed: any Lean elaboration; any asymptotic computation beyond `L<=5` (full chain) or
`L<=6` (pairs); nonlinear or two-copy side information on the `F_2^18` law; graphs over `Q` of
dimension other than `5`; no check of `(S,Y)->T` (no second-base variable is defined on the box
lifts); no moving-height, global-`q` or extremality verification (the families are three-slope graphs).

## Review record (first submission rejected)

Judge: finite controls at `L<=5` (q at `L<=6`) do not support asymptotic claims; Lemma 2's
`M^{o(1)}` step lacked scale and `h_2` bound. Corrections: THEOREMS.md P3 and COUNTERMODELS.md now
state finite values with all limits undetermined; Lemma 2 is stated in exact finite form with the added
hypotheses `|R'|>=2` and `log(m_2/m_2°)=o(log m)`. Board finding f35's asymptotic wording is
superseded by the correction note posted after it. Preserved failures above are untouched.
