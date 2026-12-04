# Naciri Theorem 1(ii): checked finite bound and its exact numerical frontier

## Scope and source identity

Source: Abderrahim Makki Naciri, “On the Brocard–Ramanujan equation with 7-free integers and prime powers,” *Integers* 25 (2025), #A71, DOI 10.5281/zenodo.16881781. The preserved PDF has SHA-256 `5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31`; see `pdfinfo.txt` and `SHA256SUMS`. PDF page 5, lines 231–256 of `naciri-2025-brocard-ramanujan.txt`, is the passage checked here.

Fix the source’s hypotheses: `n,x` are positive integers, `n!+1=x^2`, `x≥3`, `epsilon in {−1,1}`, and `y=x−epsilon` has fewer than `l` distinct prime divisors for a **fixed** integer `l≥2`. Put `r=omega(y)`. No assertion below covers the unrestricted Brocard problem, the 7-free branch, or Theorem 2.

## Derivation of the finite bound

First recheck the `a=4` case of Lemma 2. Write `y=product p_i^alpha_i`. Since `y|n!`, every `p_i≤n`, and Legendre’s formula gives `alpha_i≤n/(p_i−1)`. Separate indices with `p_i≤4r+1` from the rest. The small-prime exponents sum to at most `nr`; the large-prime exponents sum to at most `n/4`, because there `p_i−1>4r`. Consequently

    y ≤ (4r+1)^(nr) n^(n/4) ≤ (4l+1)^(nl) n^(n/4).       (L)

(When `r=0`, `y=1` and the same displayed bound holds.) Also

    n! = (x−epsilon)(x+epsilon) ≤ 2y^2,

using `x≥3`: for `epsilon=1`, `(x−1)(x+1)≤2(x−1)^2` is equivalent to `x≥3`; for `epsilon=−1`, `(x+1)(x−1)≤(x+1)^2≤2(x+1)^2`. Combining this with (L), writing `B=4l+1`, and applying `(n/e)^n≤n!` yields

    (n/e)^n ≤ 2 n^(n/2) B^(2nl).                         (A)

For every `n≥1`, taking the `n`th root and using `2^(1/n)≤2` gives the source’s safe estimate

    n ≤ 4 e^2 B^(4l).                                    (3)

This proves the scoped finiteness statement: for each fixed `l`, there are finitely many possible `n`, hence finitely many possible `x=sqrt(n!+1)`.

### Sharper form on the actual solution domain

An actual solution cannot have `n=1`, since that would give `x^2=2`; thus `n≥2`. In (A), now use `2^(1/n)≤sqrt(2)` instead:

    n/e ≤ sqrt(2n) B^(2l).

Squaring and dividing by positive `n` gives the sharper bound

    n ≤ 2 e^2 (4l+1)^(4l)       (l fixed, n≥2).           (R)

This is a proof repair for solutions, not a new universal estimate for arbitrary `y|n!` at `n=1`.

## Exact prime-power endpoint and the source’s numerical error

For a prime power `y`, `r=1<2`, so take `l=2`. Then (R) says `n≤2e^2 9^8`. The elementary series bounds `5/2<e<3` (the lower bound is just the truncation `1+1+1/2`; the upper follows by comparing the tail with a geometric series) give

    2e^2 9^8 < 18·9^8 = 774,840,978 < 1,000,000,000.

Since `n` is an integer, the proved range is **`2≤n≤774,840,977`**, in particular `n<10^9`.

By contrast, the paper prints `n≤4e^2 9^8<10^9`. That last comparison is false:

    4e^2 9^8 > 25·9^8 = 1,076,168,025 > 1,000,000,000.

Thus (3) remains a valid finite bound, but its displayed numerical comparison does not support the cited search reduction. The sharper (R), using the verified hypothesis `n≥2`, repairs exactly that gap.

Conditionally on the Berndt–Galway exhaustive search through `10^9` as cited by Naciri, this restores the conclusion that `(4,5)` is the only prime-power-side solution. That external search was **not replayed or independently verified here**, so this audit proves the finite bound and the reduction to the cited computation, not a fresh exhaustive classification.

The exact positive control `(n,x,epsilon)=(4,5,1)` has `y=4=2^2`, `4!+1=5^2`, `y(x+epsilon)=4·6=4!`, and `omega(y)=1<2`; the script checks it and its place in (R) using exact rational bounds.

## Deliberately invalid out-of-scope strengthening

The estimator cannot be extrapolated to a uniform `10^9` gate for all `l`. For every `l≥3`, monotonicity of `(4l+1)^(4l)` and `e>5/2` imply

    2e^2(4l+1)^(4l) ≥ 2e^2 13^12 > (25/2)13^12 > 10^9.

Hence the assertion “(R) itself proves `n<10^9` for `l=3`” is arithmetically false and is rejected by the negative control. **This does not produce a solution outside the search range, refute finiteness at `l=3`, or refute an independent proof of a stronger statement.** It only marks the exact boundary of this numerical inference: the sub-`10^9` certificate from (R) holds for positive integer `l=1,2`, and fails as an inequality on the estimator for every `l≥3`. Within the paper’s stated `l≥2` scope, only `l=2` receives this particular exhaustive-search bridge.

## Reproducible controls

Run from this directory:

    python3 boundary_checks.py

The executed output is in `boundary_checks.out`; its final line is `ALL EXACT CONTROLS PASSED`. The script uses only Python’s exact integers and `fractions.Fraction`, never floating point. `commands.txt` records the public entrypoint and status, and `SHA256SUMS` binds the source, extracted text, script, output, and command record.

Remaining limits: no exhaustive factorial-square search was performed; Berndt–Galway [2] was not obtained; no claim is made about arbitrary `n,x` without the few-prime-divisor side condition.
