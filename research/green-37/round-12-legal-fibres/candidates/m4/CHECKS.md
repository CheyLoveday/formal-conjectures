# Exact checks and replay record (m4, swarm smy8hzmhr)

All commands were run from `.ultramath/smy8hzmhr/m4/` with Python 3.  Outputs
and stderr logs are in `out/`.  No package installation, no edits outside this
directory, no Lean/journal/admission/release/public actions.

## Commands

```sh
python3 verify_graphs.py > out/verify_graphs.out 2> out/verify_graphs.err
python3 verify_chain.py  > out/verify_chain.out  2> out/verify_chain.err
sha256sum -c SHA256SUMS
```

Both `out/*.err` files are empty and both scripts exit with status 0.  The
scripts assert every recorded fact; the JSON in `out/` is the exact replay
transcript.

## `verify_graphs.py` — geometric / algebraic controls (outputs `out/verify_graphs.out`, `out/graphs.json`)

The exact line lists of the main finite controls are saved in
`out/graphs.json`; `out/curve_certificates.json` stores the explicit minimal
curve-degree vanishing polynomials.

Exact integer/rational arithmetic only (plus exact modular rank modulo the
prime `1000003` for full-rank certificates; floating values in the output are
display-only and never asserted).

1. **New K=8, N=34 nonlinear rational base map** (§5.1 of `THEOREMS.md`):
   34 directions, all distinct and nonzero; exact projections
   `|P_0|=|P_1|=|P_2|=8`; outside sizes
   `|P_3|=30, |P_{-1}|=29, |P_{1/2}|=31, |P_{2/3}|=34, |P_{3/2}|=29,
   |P_{-1/2}|=34`; `max_collinearity=8`; interpolation degree `33`; minimal
   plane curve degree `6` (modular full-rank certificate for degrees 1–5 plus
   explicit degree-6 polynomial in `out/curve_certificates.json`); exact
   assertion `34^3 > 8^5`; exponent `log_8 34 = 1.695820947...`.
2. **Secondary K=6, N=20 map** (§5.2): exact projections `6,6,6` at
   `0,1,2`, outside sizes `20,20,16,20,16,20`; interpolation degree `19`;
   minimal curve degree `5`; exact assertion `20^3 > 6^5`.
3. **Round-11 m7 62/12 replay** (§5.3): 62 directions, exact projections
   `12,12,12`; outside `61,61,58,59` at `3,-1,1/2,2/3`; interpolation degree
   `61`; minimal curve degree `10`.
4. **Quadratic sharpness** `a(d)=d^2`, `d=\pm1,\dots,\pm6`: `N=12`,
   `|P_0|=6=N/2`, interpolation degree `2`, minimal curve degree `2`;
   `|P_t|\ge6` on tested slopes.  Shows Theorem C/C.1 sharp.
5. **Rational reciprocal sharpness** `a(d)=1/d` on divisors of 60:
   `N=12`, curve degree `2`, `|P_{1/60}|=6=N/2`; max collinearity `2`;
   interpolation degree `11=N-1` (so interpolation degree is not the curve
   degree).  Shows Theorem B/B′ sharp.
6. **Rational quadratic graph** `a(d)=(d^2+1)/(d+2)`, `d=1..8`: exact
   curve degree `2`, `|P_t|\ge4` on all tested rational slopes.
7. **Affine hostile control** `a=7-2d`, `d=1..10`: `|P_2|=1` but
   `|P_0|=|P_1|=|P_3|=10`; interpolation degree `1`; demonstrates both the
   one-slope affine exception and why a second available slope is needed.
8. **Exact Szemerédi–Trotter checks**: exact integer predicate
   `I <= 4(N^{2/3}M^{2/3}+N+M)` (cubed comparison, no floating point) passes
   for the K=8/K=6/m7 graphs and for the `6x6` grid arbitrary-point control.
   The grid also records that a constant-1 roster bound `L<=K^2/N` is false
   already on the three-slope graphs (ratios `51/32`, `5/3`, `31/24`).
9. **Exact minimal curve-degree certificates**: `out/curve_certificates.json`
   contains explicit vanishing polynomials for K8 (degree 6), K6 (degree 5),
   m7 (degree 10), quadratic (degree 2), reciprocal (degree 2), affine
   (degree 1).  Each was substituted exactly into every point and asserted
   zero; degrees below it are certified by full column rank modulo `1000003`.
10. **Sheared-grid sharpness control (m6/d13, board f11/f16/f23)**: exact
    replay of `G={(a,d)=(y,x+y/E):1<=x,y<=L}` for `(L,K,E)=(4,3,8)` and
    `(8,4,13)`.  Directions are pairwise distinct; the `Theta(K^2)` slopes
    `t=1/(lambda-1/E)` have exact projection sizes at most `M=K(L-1)+1`
    (`M=10,29`; maximum attained).  This confirms the ST exponent `2-h` is
    order-sharp already on direction-unique source graphs (the plain grid in
    item 8 only shows sharpness without direction uniqueness).  The theorem
    itself was independently proved by m6/d13; our Theorem A agrees with it.
11. **Hostile exhaustive search**: `N in {2,3,4}`, directions in
    `{-3,-2,-1,0,1,2,3}`, intercepts in `{-2,-1,0,1,2}`, test slopes
    `{0,1,2,-1,1/2}`: 26,775 graphs checked exactly; zero violations of the
    interpolation-degree lemma (`deg A >= N/K` for non-affine graphs with a
    capped slope), zero affine two-slope cap examples, zero ST `C=4`
    violations.

## `verify_chain.py` — genuine-walk, full-J and collision controls

Exact rational probabilities; exact entropies represented in the
`Q`-span of `{log_2 p : p prime}` (unique factorization).  Certified sign
tests use rational intervals from the `atanh` series.  Checked on:

- **W5** (`5` lines, `10` walks), `s=0,v=1,u=2,r=3,c=1,t=-1`;
- **new K=8,N=34 graph** (`700` walks), `s=0,u=v=1,r=2,c=1,t=3`.

Asserts for both:
1. Genuine walk mass `1/(N deg_s deg_v)` sums to `1`; all walks legal with
   middle line; `(U,V)`, `(U,Z_r)`, `(Z_r,W_r)` recoveries checked on every
   walk; second-base identity `Y = ((u-s)/(t-s))T + ((t-u)/(t-s))S` checked.
2. Exact identities
   `I(Z;Y)=I(Z;W)+H(Y)-H(W)`,
   `I(Z;U|W)=H(Z)+H(U)-H(A)-I(Z;W)`,
   `J+K=H(W)-H(D|U)` and `(U,O_r)` recovers the full walk, in exact `LogVec`
   arithmetic.
3. Full-J controls: exact rational `T_r`, `T_r^{(J)}`, `E[1/L]`, `E C`;
   exact inequalities `T_r <= T_r^{(J)} <= B^2 T_r`,
   `(1/4)E[1/L] <= T_r^{(J)} <= 4 E[1/L]`, `T_r^2 <= E C <= T_r`.
   W5: `T_r=T_r^{(J)}=4/5`, `E[1/L]=4/5`, `E C=4/5`.
   K8: `T_r=52/85`, `T_r^{(J)}=1093/1360`, `E[1/L]=3241/4080`,
   `E C=9640515216533/17548092207360` (exact fraction; see output).
4. Certified sign `T_r >= 2^{-H(U|O_r)}` (positive interval) on both.
5. Exact multi-walk collision fibers (W5 `C_o=1/2`, K8 `C_o=29/49`) and
   exact rational `C_o >= 1/N` polarity check.
6. Multi-slope collision control: every off-diagonal pair collides at at most
   one of `{s,u,r,t}`; pairs colliding at `r,t != u` have `D != D'`, pairs at
   `u` have `D = D'`.  W5 collision counts by slope `(0:1, 2:2, 3:1, -1:0)`;
   K8 counts `(0:1026, 1:682, 2:429, 3:24)`.

## Known limitations of the checks

- Finite controls do not replace the asymptotic proofs; no finite experiment
  is presented as a Green-37 counterexample or as proof of the uniform joint
  cap.
- The exhaustive hostile search is bounded to the stated 26,775-graph domain;
  it is not global.  The interpolation-degree theorem itself is proved for all
  finite direction-unique rational graphs in `THEOREMS.md` §4.
- The Szemerédi–Trotter theorem is used as a standard external theorem with
  explicit constant `C_ST=4`; no independent formalization of ST is supplied.
