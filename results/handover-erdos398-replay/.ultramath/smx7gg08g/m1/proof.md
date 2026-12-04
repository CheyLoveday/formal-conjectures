# Erdős 398 / Naciri A71: independently checked scoped finite bounds

## Outcome and scope

For positive integers `n,x`, consider

    n! + 1 = x^2.                                                       (B)

Replacing `x` by `|x|` covers integer solutions of either sign. For `X>1`, let
`omega(X)` be the number of **distinct** prime divisors. The sign condition below is
existential: it requires one `epsilon` in `{+1,-1}`, not both.

I reprove Naciri's finite statement for a fixed few-prime-factor parameter and retain
`r=omega(x-epsilon)` to obtain a sharper range. In particular, the prime-power branch
has `n<=6542`. A fresh exact enumeration of that entire range proves that its only
solution is `(4,5)`. This is not an unrestricted Brocard proof.

Primary source: Abderrahim Makki Naciri, “On the Brocard–Ramanujan equation with
7-free integers and prime powers,” *Integers* 25 (2025), #A71, Lemma 2 and Theorem
1(ii), pp. 3–5. Local PDF:
`results/erdos398/sources/naciri-2025-brocard-ramanujan.pdf`, SHA-256
`5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31`.

## 1. The divisor bound, independently reconstructed

**Lemma.** If `X>1`, `X | n!`, `r=omega(X)`, and `a` is a positive integer, then

    X <= n^(n/a) (a r + 1)^(n r).                                       (L)

This is Naciri's Lemma 2 with its actual divisibility and distinct-prime hypotheses.

**Proof.** Write `X=prod p^alpha_p`. Divisibility gives `p<=n` and
`alpha_p<=v_p(n!)`. Legendre's formula gives

    alpha_p <= sum_{j>=1} floor(n/p^j) <= sum_{j>=1} n/p^j = n/(p-1).  (V)

Split the primes into `J={p:p<=ar+1}` and its complement. On `J`, (V) gives
`alpha_p<=n`, so the sum of at most `r` such exponents is at most `nr`. Off `J`,
`p-1>ar`; each exponent is below `n/(ar)`, and the sum of at most `r` of them is below
`n/a`. Bound small `p` by `ar+1` and large `p` by `n`, then multiply the two products.
This proves (L). The denominator is `p-1`, not `p`. QED.

For a solution of (B), `1!+1=2`, `2!+1=3`, and `3!+1=7` are not squares. Thus `n>=4`
and `x>=5`. Put `X=x-epsilon` for a sign satisfying the branch hypothesis. Then
`X>=4`, `X | n!`, and

    n! = (x-epsilon)(x+epsilon) <= 2X^2.                                 (P)

Indeed, with `X=x-1`, the inequality is equivalent to `(x-1)(x-3)>=0`; with `X=x+1`
it is immediate. The lower Stirling inequality `(n/e)^n<=n!` also holds for all
positive `n`.

## 2. Naciri's finite range and a sharper range

**Theorem A (fixed `l`).** Fix an integer `l>=2`. Every solution of (B) for which
`omega(x-epsilon)<l` for some sign satisfies Naciri's inequality (3),

    n <= 4 e^2 (4l+1)^(4l).                                              (N)

Consequently this branch has only finitely many solutions.

**Proof.** Apply (L) with `a=4`, `r=omega(X)`. Since `r<l`, both the base and exponent
in `(4r+1)^(nr)` may be enlarged to `l`, yielding
`X<=n^(n/4)(4l+1)^(nl)`. Combine with (P) and Stirling:

    (n/e)^n <= 2 n^(n/2) (4l+1)^(2nl).

Take `n`th roots and use `2^(1/n)<=2`; then square and divide by `n`. The result is
(N). For each admitted `n`, the positive `x` is uniquely determined by (B), so the
range contains finitely many pairs. QED.

Retaining `r` before the enlargement gives the following stronger statement.

**Theorem B (fixed `r`).** If `r=omega(x-epsilon)` for a sign at a solution, then

    n <= 2^(2/n) e^2 (4r+1)^(4r) <= sqrt(2) e^2 (4r+1)^(4r).            (S)

For each fixed `r`, the branch `omega(x-epsilon)<=r` is finite. In the `<l` branch one
may take `r<=l-1`, obtaining `n<=sqrt(2)e^2(4l-3)^(4l-4)`.

**Proof.** The steps of Theorem A before enlarging `r` give

    (n/e)^n <= 2 n^(n/2) (4r+1)^(2nr).

Taking `n`th roots, dividing by `sqrt(n)`, and squaring gives the first inequality in
(S). Since actual solutions have `n>=4`, `2^(2/n)<=sqrt(2)`. Monotonicity in `r`
proves the fixed-`r` statement. QED.

## 3. The source's numerical defect and an exact repair

For prime powers, Naciri takes `l=2` in (N) and then prints `4e^2 9^8<10^9`.
That numerical comparison is false. Since the exponential series gives `e>5/2` and
`9^8=43046721`,

    4e^2 9^8 > 4(5/2)^2 9^8 = 25*43046721 = 1076168025 > 10^9.

Thus this particular sentence does not justify connection to a search through
`10^9`. It does not invalidate the preceding finite estimate (N): for example,
`e<3` gives the unconditional but loose integer range `n<1549681956`.

More decisively, a prime power has `r=1`, so (S) directly gives

    n <= sqrt(2) e^2 5^4.                                              (C)

No old large computation is needed. The script rigorously certifies `e<68/25`: with

    U_12 = sum_{k=0}^{12} 1/k! + 1/(12*12!)
         = 2232105163/821145600,

the geometric estimate `(12+1+j)! >= 13!*13^j` gives `e<U_12<68/25`.
Also `sqrt(2)<283/200`, because `283^2=80089>2*200^2`. Hence

    sqrt(2)e^2 5^4 < (283/200)(68/25)^2 5^4 = 163574/25 = 6542.96.

Therefore every prime-power-cofactor solution has integer `n<=6542`.

## 4. Exact positive control, complete bounded check, and false strengthening

`audit_bounds.py` uses Python integer and `Fraction` arithmetic. The float printed for
`6542.96` is diagnostic only; every assertion and mathematical decision is exact.

**Positive control.** At `(n,x)=(4,5)`, `4!+1=25`, and selecting `epsilon=1` gives
`X=4=2^2`, with `X|4!` and `r=1`. Lemma (L) with `a=4` has integral right side
`4^(4/4)(4*1+1)^(4*1)=2500`, and indeed `4<=2500`. The script accepts this valid
branch witness and also accepts other literal prime powers such as `2` and `8` in
its factorization controls.

**Coverage and result.** The script checks every integer `1,...,6542`, without any
prefilter. It updates `n!` exactly and tests `isqrt(n!+1)^2=n!+1`; `checked==6542`
must hold. The complete square-hit list is

    [(4,5), (5,11), (7,71)].

Exact factorization then gives:

* `(4,5)`: `5-1=4=2^2`, so this is in the prime-power branch;
* `(5,11)`: `10=2*5` and `12=2^2*3`, so neither cofactor is a prime power;
* `(7,71)`: `70=2*5*7` and `72=2^3*3^2`, so neither cofactor is a prime power.

Combining (C), the rational cutoff, and this exhaustive range check proves:

**Prime-power corollary.** If `n,x` are positive integers satisfying (B) and `x-1`
or `x+1` is a prime power `p^s` (`s>=1`), then `(n,x)=(4,5)`.

**Deliberately invalid out-of-scope strengthening.** Remove the prime-power guard
and claim that this corollary shows `(4,5)` is the only unrestricted solution of (B).
That inference is rejected by the exact antecedent-satisfying witnesses
`5!+1=11^2` and `7!+1=71^2`, neither of which satisfies the prime-power guard.
The script explicitly asserts both the equation and failure of the guard. This control
targets the classification strengthening; it does not pretend to refute (S) itself.

## 5. Exact remaining gap and provenance

There is no proved fixed `r` covering every sufficiently large unrestricted solution:
both `x-1` and `x+1` may have at least two distinct prime divisors. Choosing `r` after
seeing the solution is not the fixed-parameter hypothesis. The finite computation
covers only `n<=6542`; it neither proves nor claims unrestricted coverage beyond it.
The original Erdős 398 question remains open.

Reproduction from this member directory:

    PYTHONPYCACHEPREFIX=.scratch/pycache python3 -m py_compile audit_bounds.py
    python3 audit_bounds.py

Under Python 3.12.14 both returned status 0. Captured output is
`final-control-run.log`; `source.txt` is the retained `pdftotext -layout` extraction,
and `provenance.log` records its command and source hashes. The initial unsuccessful
non-divisor control and its genuinely failing log are retained as
`audit_bounds_first_failed.py` and `control-run.log`, not represented as successful
validation. `SHA256SUMS` records final artifact identities.

I also inspected, read-only, `.ultramath/smx7fgh1w/m1/proof.md` and
`.ultramath/smx7fgh1w/m2/report.md` with their JSON outputs. They report sharper or
similar prime-power cutoffs (`n<2000` and `n<=6531`). I did not rerun or modify those
artifacts and do not rely on them here; the independently derived `6542` cutoff and
fresh enumeration above are self-contained.
