# Executed checks, provenance, and replay contract

Working directory: `.ultramath/smy7zdvbv/m4/` (member m4, swarm `smy7zdvbv`,
direction d9).  Python 3.12.14, sympy 1.14.0, numpy 2.5.3, mpmath (bundled
with sympy).  No network, no dependency installation, no canonical/campaign
or other-member edits.  No Lean file was created or checked (no exact
mathematical lemma was selected for formalization).

Replay everything from this directory with:

```bash
bash run_all.sh
```

Final replay: every command exited 0 with **empty stderr**; log in
`run_all.log` equivalent is the stdout of `run_all.sh`; hashes are in
`SHA256SUMS.txt`.

| script | what it checks | result |
|---|---|---|
| `oracle.py` | exact engine: rational line graphs, genuine chain rows with integer weights over common denominator, `LogVec` exact entropy in the $\mathbb Q$-span of $\{\log_2 p\}$, recovery/collision/posterior helpers | library |
| `checks.py` + `run_checks.py` | 96 exact checks on W5, 96 on G2 (squares7), 96 on G3 (216-line, 46,656 walks), 8 shift checks: all recoveries, affine laws $(W,Y)\to Z$, $(S,Y)\to T$, conditional independences, entropy identities (A1)–(4), corrected vs false identities, collision equations, $r\ne u$ qualifier, two-slope disjointness, posterior formula, polarity, output-only virtual line posterior | 296/296 PASS, 0 failures |
| `incidence.py` + `run_incidence.py` | exact $T_\rho$, same-$J$ $T_{\rho,J}$, $\mathbb E\log L$, $H(U\mid O_\rho)$, $H(\Xi\mid O_\rho)$, $T_\rho\ge2^{-H(U\mid O_\rho)}$, Round-10 m1 Theorem 1 at $\delta=1/10$ on every output fiber, boundary scope $\rho=s$ skipped and reported | PASS on W5, G2, G3 |
| `run_samej.py` | $(O_\rho,J)$ fibers, uniform-on-fiber check, $\mathbb E\log L_{o,j}=H(\Xi\mid O_\rho,J)$, $H(U\mid O_\rho,J)$, $H(J)$ on W5, G2, G3 | PASS (4/4 equalities) |
| `verify_artifacts.py` | sympy exact $h=5/3$ arithmetic and $\delta=-F(h)/(h(h-1))$; minimal witnesses W3a/W3b/W5; scalar embedding $L=-97x+y$ and chord determinant on 12,960 colliding pairs; vector chord identity in $\mathbb Q^2$; exact G3 corrected/false identity values | ALL PASS |
| `verify_board_lemmas.py` | independent oracle check of board-claimed G2 rigidity (m3 f7): fibre affine law $D=\eta d(A)+\beta_o$, four linear relations, injectivity/distinctness, integer denominator divisibility ($q_r\mid\Delta$, $q_\eta\mid\Delta$, $|p_\eta|\mid(D-D')$) on scaled-W3a integer graphs with rational output slopes $5/2$ and $7/3$; m9 f9 identities $H(Z,W)=H(Z)+H(D\mid U)+I(U;W\mid Z)$ and $J+K=H(W)-H(D\mid U)$; m8 f1/f8 chain $T^2\le\mathbb E[\mathcal C]\le T\le T^{(J)}$ | ALL PASS |
| `witness_details.py` | prints exact fiber/pair/posterior and entropy details for W3a, W3b, W3c, W5 | exit 0 |
| `minimal_search.py` | exhaustive search over direction subsets of $\{-3..3\}$, intercepts in $\{-2..2\}$, $N=1..5$: minimal sizes are $N=2$ for $O_r$ collision ($r\ne u$) and entropy splits, $N=3$ for an $O_u$ collision, $N=5$ for the combined nondegenerate witness (`find_witness.py`) | exit 0 |

## Exactness and interval use

* Rational probabilities, weights, posteriors, collision probabilities,
  observations, line coordinates and recovery maps are Python
  `fractions.Fraction` / exact integers.
* Entropy is exact: for rational probabilities $n_i/D$,
  $H=\log_2 D-\frac1D\sum_i n_i\log_2 n_i$ is stored as a coefficient vector
  over primes; two entropies (or linear combinations with rational
  coefficients, including normalized identities multiplied through by
  $\log M$) are equal iff the coefficient vectors agree (unique
  factorisation).
* `mpmath.iv` directed-rounding interval arithmetic (dps=80–100) is used only
  where a rational number must be compared with $2^{-\text{(LogVec)}}$ or
  where a LogVec sign is needed: the $H_2\le H$ posterior check,
  $T_\rho\ge2^{-H(U\mid O_\rho)}$, the Round-10 Theorem 1 mass/collision
  comparisons, and the conventional-polarity exponent comparison.  Every
  such comparison is certified with strict interval separation (the only
  zero cases are handled exactly, e.g. $w=0$, $P(\mathcal G)=1$).
* No floating-point value is used as a certificate.

## Outputs and hashes

Outputs: `run_checks.out`, `run_incidence.out`, `run_samej.out`,
`verify_artifacts.out`, `verify_board_lemmas.out`, `witness_details.out`,
`minimal_search.out` (all `.err` files are empty).  All code and output
SHA-256 hashes are in `SHA256SUMS.txt`, e.g.
`oracle.py 240df2173d2ebb466c43666241dcf2e47072908c0c6ad827aaf34919bfad6304`,
`checks.py 63979c93f9e46ce288d862f0b195169b579870ec759d50e0a86e136160575298`,
`run_checks.out 7c73f329b8317efc6bdc294325f9314355d4f7246a478945ade88da7211e3725`,
`verify_artifacts.out 24e3481ddd7fe2a977ea54c9afde824841a9cd8c9a08f200f23f7c3f4c0684a1`.
A second independent `python3 run_checks.py` replay was byte-identical
(`cmp` clean); no wall-clock values are emitted.

## Complete finite domains covered

The claims tagged "verified on controls" are exhaustive over all legal walks
of the listed finite graphs:

* W5: 5 lines, 10 walks, common denominator 20; degrees (1,1,1,2) at both
  ends; $J\in\{(0,0),(0,1),(1,0),(1,1)\}$.
* G2: 7 lines ($d^2$, $|d|\le3$), 24 walks, common denominator 28; degrees
  in $\{1,2\}$.
* G3: 216 lines $((u\bmod3,0),(-u,4^j))$, 46,656 walks, common denominator
  46,656; degrees uniform $(72,3)$; single $J=(6,1)$.  Replays the round-09
  m1 46,656-row graph byte-independently from its definition.
* W3a/W3b/W3c: 3 lines, 5/8/9 walks.

Nothing here is claimed beyond these finite domains except the universal
proofs in `THEOREMS.md` (which are ordinary finite-chain derivations).

## Not run / not claimed

* No Lean compilation or formal correspondence.
* No asymptotic extremal graph computation, no moving-height or global
  $q$-maximality verification, no full-premise counterexample.
* No re-audit of the round-10 m2 finite-field family, the m5 transport
  theorem, or m10's height bound (other lanes); the F2^18 numbers cited are
  the corrected round-10 values.
