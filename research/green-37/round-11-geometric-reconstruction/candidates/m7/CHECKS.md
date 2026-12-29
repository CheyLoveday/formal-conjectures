# Executed checks and preserved failures (m7 / d8)

All commands were run from this member directory with the system Python 3 and
`mpmath` present; no dependency installation was performed.

## 1. Main exact rational product-box check

```bash
python3 rational_product_box.py > rational_product_box.out 2> rational_product_box.err
```

Exit status 0; `rational_product_box.err` is empty (0 bytes); final line
`ALL CHECKS DONE`.

What is enumerated exactly:
* weighted boxes `(2,3,4)` (144 walks) and `(3,4,5)` (720 walks);
* equal boxes `L=3,5,7,9,11` (walks `L^5`: 243; 3,125; 16,807; 59,049;
  161,051);
* direction uniqueness of every line `g_v=(Pv,v)`;
* projection support sizes: `L^2` for slopes `0,1,2`, `L^3` for `3,4,5,-1`
  (generic outer-cap failure is also proved algebraically in THEOREM.md);
* constant `P_0` and `P_1` fibre sizes `L`;
* every mandatory recovery on every walk when exhaustive:
  `(U,Z)->A`, `(U,D)+(C direction)->B`, `(D,O_r)->A`, `(A,Y)->D`,
  `(W,Y)<->Z`, and second-base `(S,Y)<->T` at `t=3`;
* the exact identity `q = 2h - x_s` to 50-digit precision;
* exact rational entropy counts via `fractions`/counters (entropy values
  printed with 50-digit `mpmath` logs);
* off-diagonal `D != D'` on all `O_r` fibres at `r=1` (checked with sets);
* target margin at `h=3/2` (`13/6 = 2.166666666667`) and reverse `R(3/2)=1/3`.

Reported equal-box limits (consistent with the analytic theorem):
* `L=5`: `H(Z,W)/logM=2.145816633432`, margin `+0.067113667926`;
  `w=0.354183366568 > 1/3`.
* `L=7`: `2.124164741287`, margin `+0.165409855902`; `w=0.375835258713`.
* `L=9`: `2.111353308700`, normalized margin `+0.055313357967` (absolute `+0.243071739158`); `w=0.388646691300`.
* `L=11`: `2.102712008691`, margin `+0.306713144068`; `w=0.397287991309`.
* `q=2.000000000000`, `x_s=x_u=x_v=1.000000000000`, `h=1.500000000000`
  for every equal box tested.

## 2. Preserved finite failure (not waived)

The equal box `L=3` gives `H(Z,W)/logM = 2.193126721429 > 13/6` and
`w = 0.306873278571 < 1/3`.  The exact rational counts reproduce this; it is
not an asymptotic Sat(3/2) realization (`y=2.0529... > 3/2` because the two
sum entropies are not yet negligible relative to `log L`).  The theorem proves
the margin for every `L>8` by
`H(b_1+c_1) <= log(2L-1) < log(2L) < (4/3) log L`; the small-box failure was
kept and not used to weaken any claim.

## 2b. Shearer/Loomis-Whitney subset check

```bash
python3 shearer_subset_check.py > shearer_subset_check.out 2> shearer_subset_check.err
```

Exit 0, empty stderr; 500 random subsets for each of four diagonal
configurations ($D=3,4$; eigenvalue sets including a fourth residual
eigenspace) plus full-box checks; all satisfy $|S|^2\le|P_s(G)||P_u(G)||P_v(G)|$.

## 3. Finite-field linear cross-check

```bash
python3 linear_torsion_check.py
```

Exited 0 without stderr, enumerating the genuine chains over `F_p^3` for
`p=3,5,7` with `P=diag(0,-1,-2)` and `s=0,u=2,v=1,r=1`.  Observed convergence:
`q -> 2`, `y -> 3/2`, `x_s,x_u,x_v -> 1`, `H(Z,W)/logM -> 2`,
`w -> 1/2`.  The finite-field object is retained only as a cross-check; the
rational box in THEOREM.md is the theorem object.

## 3b. m2-locus rational box comparison (not a certificate)

```bash
python3 m2_locus_box_fast.py > m2_locus_box_fast.out 2> m2_locus_box_fast.err
```

Exit 0, empty stderr; exact enumeration for `L=2,3,4` (480 / 28,125 /
504,960 genuine walks).  Values reported in `EXPLORATION.md`; entropy-limit
proof not completed, so these finite values are comparison only and not a
theorem or full-premise counterexample.

## 4. Exploratory finite-field search (not a certificate)

`anneal.py`, `search_h.py`, `search_uniform.py`, `eval_f5.py`, `eval_uniform.py`
and their `.out`/saved states are bounded stochastic explorations of arbitrary
base maps on `F_5^2`.  They produced base assignments with all 24 directions
and `|P_0|=|P_1|=|P_2|=7` (`h=log24/log7=1.633>3/2`), or sizes 8 with fibres
2–4 (`h=log24/log8=1.528`), but projection entropies are far from uniform
(`x_s=0.56..0.99`, `q=1.38..1.88`, `y=1.02..1.53`), outer caps fail at slopes
3,4, and none is a Sat(3/2) or full-premise object.  These searches are
explicitly non-rigorous and are not used in THEOREM.md; they only show why the
diagonal product-box hypothesis cannot be silently broadened to arbitrary
finite-field base maps.

## 4b. Exact rational three-slope counterexample

```bash
python3 three_slope_counterexample_M12.py > three_slope_counterexample_M12.out 2> three_slope_counterexample_M12.err
python3 three_slope_counterexample.py > three_slope_counterexample.out 2> three_slope_counterexample.err
```

Both exit 0 with empty stderr.  M12: 62 lines/12 projection values each at
t=0,1,2 (after removing the forbidden d=0 pair), ratio 961/432>1, exponent
1.660881; M10: 45 lines/10 values, ratio81/40>1, exponent1.653213.  See
`THREE_SLOPE_COUNTEREXAMPLE.md`; these are three-slope projection
counterexamples, not full-premise Green-37 counterexamples.

## 4c. Post-review replay and corrections

See `CORRECTIONS.md`: sign of the eigenvalue/invertibility criterion in the
Theorem A remark and the restriction of the Theorem C.3 old-profile conclusion
to $-r\notin\operatorname{spec}(P)$ were corrected.  All certificates above
were re-run after the edits (exit 0, empty stderr); the L=3 failure and
non-closure scope are preserved.

## 5. File hashes

Generated after the final edit; see `MANIFEST.sha256`.
