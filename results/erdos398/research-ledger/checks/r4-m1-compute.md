# Recompute check for Round-4 support/coverage entry

## Scope and identities

Checked the selected artifact `work/r4-m1-support.md`, SHA-256
`5318c7ed7290a5c50d9f8efceac6d266059ce98ae06f6c596725498a54186693`.
The proof's global argument is reviewed separately in `r4-m1-read.md`.
This check covers numerical transitions, arbitrary finite divisor populations,
adverse controls and source/version identity. It does not replace that argument
and does not prove Brocard finiteness or a uniform cofactor cover.

## Executed controls

From the project root, the lead ran:

```sh
(cd .ultramath/smx7qu942/m1 && sha256sum -c SHA256SUMS.txt)
PYTHONDONTWRITEBYTECODE=1 python3 \
  .ultramath/smx7qu942/m1/exact_control.py \
  > results/erdos398/round-04-uniform-coverage/verification/logs/m1-exact-replay.stdout \
  2> results/erdos398/round-04-uniform-coverage/verification/logs/m1-exact-replay.stderr
PYTHONDONTWRITEBYTECODE=1 python3 \
  .ultramath/smx7qu942/m1/numeric_crosscheck.py \
  > results/erdos398/round-04-uniform-coverage/verification/logs/m1-numeric-replay.stdout \
  2> results/erdos398/round-04-uniform-coverage/verification/logs/m1-numeric-replay.stderr
```

The original manifest passed all ten files. Both commands exited 0 with empty
stderr; `cmp` against each original stdout exited 0. The independently run
results are retained under
`results/erdos398/round-04-uniform-coverage/verification/logs/`.

## Actual coverage and outcomes

- Exact `Fraction` intervals bounded every logarithm and its atanh tail with
  outward rounding to denominator `10^90`, not floating-point decisions.
  Every displayed threshold was rechecked: `rho(12)=2`, `rho(1000)=10`,
  `rho(10^6)=175`, `rho(10^9)=3630`, and fixed-$r$ cutoffs
  `11,33,73,140,226,1156,5964,53151,272800` for the tabled values of $r$.
  Both the $W_{\rho-1}<L\le W_\rho$ and adjacent-$N_r$ pass/fail transitions
  were proved by exact rational endpoints; monotonicity covers the other $n$.
- A separately implemented 70-digit `Decimal.ln()` computation independently
  reproduced every displayed $\rho$ and $N_r$ and their numerical margins.
  This is cross-checking only; the interval run supplies the rigorous
  computational certificate.
- The complete enumeration generated **111,412 arbitrary divisors** for
  $4\le n\le20$ (not just unitary divisors), including **58,406** satisfying
  $2X^2\ge n!$. Every size-qualified divisor passed both the certified support
  threshold and raw weighted inequality $\log X\le nW_{\omega(X)}$.
- Known original solutions $(4,5),(5,11),(7,71)$ passed their square,
  divisibility, size, both-sign and raw-weight assertions. The sign-only
  countercontrol at $(5,11)$ and the non-product case $(6,5)$ passed.
  At $n=12,X=2$, deleting only the size hypothesis fails: $2X^2=8<12!$ while
  $\rho(12)=2$. These are controls on the claimed lemmas, not Diophantine
  counterexamples.
- The normalized custody check was rerun: report bytes, receipt/return hashes
  and every normalized artifact match the member originals. The lead mirror
  was subsequently completed and its ten files also passed.

The computations are finite evidence for the stated certificates and adverse
controls only. No general Brocard search, Lean proof or asymptotic conclusion
is inferred from them. Mertens and Chebyshev support only the separately
labelled analytic corollary; their exact forms were checked in the cited AFP
external pages during review, not formally rederived here.
