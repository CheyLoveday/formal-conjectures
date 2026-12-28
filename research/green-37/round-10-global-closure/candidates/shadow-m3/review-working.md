# Working non-author review ledger — m3 (not final)

## Status at 2026-12-28T20:43:18Z

Pre-primary derivation and checks are frozen in `preprimary-derivation.md`, `preprimary-contact-ledger.md`, and `preprimary-checks.out`. Primary contact began only afterward. No primary member had called `ultramath_submit` or posted a finding by the timestamp above. This file tracks live, mutable work; final review hashes must be recomputed on the submitted bytes.

## Primary bytes inspected after the firewall

- Round-10 brief, SHA-256 `5e780ca2f88a6b12d50ed5eddc6b5730c1fe8de3aa1f92f9d8654520a2dc7c2c` (matches live launch record).
- Live primary transcripts were inspected for member directions, artifact status, and submission calls only; they are mutable and will not be cited as final proof bytes.
- m4 `nonshannon_search.out`, then SHA-256 `2bdf199c69b3ec7cf6ca00e3b5df414cdaaf56d5b8979c1ae8620640d1c97beb`: 5,000,000 sampled ZY instances, no hits. Sampling is not exhaustive and no positive closure follows.
- m4 `zy_ascent.out`, then SHA-256 `2cee6f6e0c6dee2335862c36cc7bd7ad5ee75a66d3005a8037217845a6421205`: 20,000 heuristic coordinate-ascension starts, no hits; file itself says absence is not exhaustive.
- m2 `rational_probe.out`, then SHA-256 `a512cb683a9519a6c27d61ed5838288cb944c5f8becfa32b187d885b83b51e24`: float64 entropy diagnostics. Displayed `q` values are below 2 and displayed `y` values are above `5/3`; no saturation. The file labels the diagnostics float64, so they cannot be promoted to exact rational entropy bounds. Empty companion `rational_probe.err` had the standard empty SHA-256.

These are exploratory artifacts, not final submissions and not closure evidence.

## Independent hostile results ready for review

`hostile_controls.py` exited 0 with empty stderr; latest hashes are script `15dc8c07d2bd05c9b60d4cb79685597e5f0f16b637eb2eb0f71bee6d1970e7ab`, output `090f4c019dd50acef457d7b004d4c4e7deed213c8cc357095e0593bd0b1a3e12`.

1. **Aggregate-collision control.** For `n^2` deterministic outputs of mass `1/(2n^2)` and `n` posterior-uniform-on-`n` outputs of mass `1/(2n)`, global `Gamma/C=(n-1)/(n+1)->1`, yet bad genuine output mass is `1/2`, `E C_o->1/2`, and `H(U|O)=log(n)/2`. A proof using only global cross-U fraction or unweighted collision mass fails on this control. Not a graph/full-premise model.
2. **LARGE Shannon control.** One atom `1/2`, all others sharing `1/2`, gives entropy `log 2+log(n-1)/2` but collision `1/4+1/(4(n-1))->1/4`. Large entropy does not give small collision.
3. **Full defect window.** At `h=5/3`, a defect `epsilon=R-w` requires `0<epsilon<=1/30`, `0<=K<=1/30-epsilon`, `x>=29/30+epsilon+K`, `z>=22/15+epsilon+K`. Only `epsilon=1/30` forces the old corner `K=0,x=1,z=3/2`. Exact scalar nonsharp example: `epsilon=1/60,K=1/120,x=1,z=179/120`. Excluding only `K=0` is insufficient; the scalar example is not a graph realization.
4. **Moving-height quantifier control.** One bad moving index per stage gives every fixed index eventual defect zero while the moving supremum stays `1/30`. Fixed-`r` limits cannot be interchanged with uniform moving-`r` limits.
5. **XOR conditioning control.** Independent uniform `X,D`, `Z=X`, `Y=X xor D`: `I(Z;D)=0` but `I(Z;D|Y)=1` bit. Independence cannot be conditioned on `Y` without a new premise.
6. Exact sampled affine maps verify `(W,Y)->Z` and `(S,Y)->T`; `r!=u` remains necessary for `D!=D'` and for defining `W_r`.

## Mandatory final audit questions

- Is the final artifact a uniform full-premise proof, an exact full-premise counterexample, or only a bounded residual? No administrative solved state changes this.
- Does it introduce genuinely new mixed cross-page/global graph information rather than repackage same-base, scalar LP, outer-only, or unweighted collision arguments?
- Are outer caps and moving `q` maximality applied to the actual fresh conditioned chain, with direction collisions and asymptotic errors handled?
- Is the estimate uniform over Davis's available moving smaller heights, including out-of-roster/no-finite-meeting/same-`U` residual classes?
- Are all recoveries present, especially `(W,Y)->Z` and `(S,Y)->T`, and is `W_u` avoided?
- Is conditional independence proved after every new conditioning operation?
- Are legal middle lines, direction uniqueness, genuine posterior weights, and the dyadic-`J` conversion actually transported?
- Does the signed computation obtain the full fixed `1/30` at `h=5/3`, and does it handle nonsharp defects with `K>0`?
- Were computations run on the exact hashed submission, with exact rather than float entropy where a signed premise decision depends on it?

## Independence limits to retain

I derived the budget/recoveries/collision route and adverse laws before primary proof contact, using the campaign and named pre-round-10 evidence. I did not independently reprove Davis's original growing-height theorem or every imported prior certificate. Later review of live primary work is non-author but not temporally blind after first contact. Abstract hostile controls are not full-premise counterexamples. No qualification, normalization, admission, release, canonical edit, journal write, dependency installation, or nested agent is performed.
