# Erdős 398: an explicit few-distinct-prime bound and a complete coprime-factor machine

## Scope and source

This is a restricted result, **not** a proof of Brocard's conjecture. I use the local
primary source `results/erdos398/sources/naciri-2025-brocard-ramanujan.pdf`
(Abderrahim Makki Naciri, *Integers* 25 (2025), #A71), especially Lemmas 1–2 and
Theorem 1 on pp. 3–5. Its SHA-256 is
`5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31`.
All formulas below were re-derived; no assertion in the source is used merely because
it is printed there.

Throughout, `n` and `x` are positive integers, `n!+1=x^2`, and `epsilon` is one of
`-1,+1`. Put `d=x-epsilon`. Then `d | n!`. Also `omega(d)` is the number of *distinct*
prime divisors, and `K(d)` is the largest exponent in its prime factorization.
The branch condition is existential: it suffices that **at least one** choice of
`epsilon` satisfies the stated condition on `d`. Replacing `x` by `|x|` handles integer
solutions of either sign.

## 1. Naciri's valuation-splitting lemma, with guards made explicit

**Lemma 1 (exact form used).** Let `d>1` divide `n!`, let `r=omega(d)>=1`, and let `a`
be a positive integer. Then

```
    d <= n^(n/a) (a r + 1)^(n r).                                      (L)
```

*Proof.* Write `d=prod p^alpha_p`. Every `p` is at most `n`, and Legendre's formula
`v_p(n!)=sum_{j>=1} floor(n/p^j)` gives

```
    alpha_p <= v_p(n!) <= n/(p-1).                                     (V)
```

Split the primes into `p<=ar+1` and `p>ar+1`. For the first group use `(V)` and
`p-1>=1`; the sum of their exponents is at most `nr`. For the second group use
`p-1>=ar`; the sum of their exponents is at most `n/a`. Bounding small `p` by
`ar+1` and large `p` by `n` yields `(L)`. No gcd, squarefreeness, or upper bound on
`alpha_p` other than `(V)` is assumed. QED.

**Elementary inputs.** `(V)` uses Legendre's formula. The size comparison below uses
`(n/e)^n<=n!`, valid for every `n>=1`; this is the lower Stirling inequality stated in
Naciri. Unlike the k-free estimate discussed in Section 4, the main theorem does not
use any prime-counting inequality.

## 2. A one-parameter finite bound and a sharper prime-power cutoff

First note `1!+1=2`, `2!+1=3`, and `3!+1=7` are not squares. Hence a solution has
`n>=4` and `x>=5`. For `x>=3` and either sign,

```
    n! = d(x+epsilon) <= 2 d^2.                                        (P)
```

Indeed, for `d=x-1` this is `x^2-1<=2(x-1)^2`, equivalent to
`0<=(x-1)(x-3)`; for `d=x+1` it is immediate.

**Theorem 1 (few distinct primes).** Assume that for some `epsilon` and integer
`r>=1`, `omega(x-epsilon)<=r`. Then for every integer `a>2`,

```
    n <= 2^(a/(n(a-2))) * e^(a/(a-2)) * (a r+1)^(2 a r/(a-2)).          (B_a)
```

In particular, choosing `a=8` and using `n>=4` gives

```
    n <= 2^(1/3) e^(4/3) (8r+1)^(8r/3).                                (B)
```

Thus, for each fixed `r`, there are finitely many solutions in this branch. If
`omega(x-epsilon)<l` for an integer `l>=2`, one may take `r=l-1` in `(B)`.

*Proof.* Apply `(L)` and `(P)`, then the lower Stirling inequality:

```
    (n/e)^n <= 2 n^(2n/a) (a r+1)^(2 n r).
```

Since `a>2`, rearrange and take the positive root of exponent `n(1-2/a)` to get
`(B_a)`. Substituting `a=8` and bounding `2^(4/(3n))<=2^(1/3)` proves `(B)`.
For each permitted `n`, `x` is determined up to sign, proving finiteness. QED.

**Adverse endpoint: `a=2` is not permitted.** It makes `1-2/a=0`; more
informatively, the displayed inequality after `(P)` collapses to
`e^(-n)<=2(2r+1)^(2nr)`, which contains no upper bound on `n`. Taking a limit
`a->2` in `(B_a)` is therefore not a proof. This controls a tempting but false
simplification of the proof.

**Corollary (prime power on either side).** If `x-1` or `x+1` is a prime power
`p^s`, `s>=1`, then `r=1`, and

```
    n <= 2^(1/3) e^(4/3) 9^(8/3) < 2000.                                (C)
```

The final numerical inequality has a rounding-free proof. Use `e<3` and

```
    2 < (63/50)^3,  3 < (29/20)^3,  9 < (21/10)^3.
```

Consequently

```
    2^(1/3) e^(4/3) 9^(8/3)
      < (63/50) * (3*29/20) * (81*(21/10)^2)
      = 195786801/100000 = 1957.86801 < 2000.
```

`verify.py` checks every rational inequality above exactly.

### True and false applications

The independently executed reference search enumerated **every** integer
`1<=n<=1999`, using exact `math.isqrt(n!+1)`. Its only solutions are
`(4,5),(5,11),(7,71)`. Among these:

* `(4,5)` is in the prime-power branch because `5-1=4=2^2`;
* `(5,11)` is not, since `10=2*5` and `12=2^2*3`;
* `(7,71)` is not, since `70=2*5*7` and `72=2^3*3^2`.

Thus the complete prime-power restriction leaves only `(4,5)`. The last two rows
are also a concrete refutation of the **wrong unrestricted inference** “the
prime-power corollary proves `(4,5)` is the only Brocard solution”: those rows
satisfy Brocard's equation but fail its extra antecedent.

## 3. A complementary coprime-prime-block machine

The following exact invariant characterizes all solutions for each `n>=4`.
Let `V=v_2(n!)`, `O=n!/2^V`, and let `O=prod_{j=1}^q p_j^{e_j}` be its factorization
into odd prime-power blocks.

**Theorem 2.** Solutions for this `n` correspond exactly to subset products
`S=prod_{j in J}p_j^{e_j}`, with `T=O/S`, for which

```
    A=2S,    B=2^(V-1)T,    |A-B|=2.                                    (M)
```

The solution is `x=(A+B)/2`. The complementary subset covers the opposite choice
of which consecutive even factor has 2-adic valuation one.

*Proof.* Since `n!` is even, `x` is odd and `gcd(x-1,x+1)=2`. Their 2-adic
valuations sum to `V`, one valuation is one, and the other is `V-1`. For every odd
`p`, coprimality forces the entire block `p^(v_p(n!))` into exactly one factor.
Taking `S` to be the odd part of the factor with valuation one gives `(M)`.
Conversely, `(M)` and `|A-B|=2` imply `AB=n!` and
`AB=((A+B)/2)^2-1`. QED.

Equivalently, for every odd `p<=n` there is a unique `epsilon_p` in `{−1,+1}` with

```
    x ≡ epsilon_p (mod p^(v_p(n!))).
```

This is a useful exact signature, not merely a modular necessary condition: the
subset difference test reconstructs the solution. `verify.py` enumerates all
`2^q` subset candidates for every `4<=n<=29` (2,890 candidates in total), independently
of its square-root search, and again gets exactly `(4,5),(5,11),(7,71)`.
`verification-output.json` records the actual 2-adic splittings, odd-prime signatures,
subset witnesses, and domain. It does **not** claim machine coverage beyond 29.

## 4. Source-constant checks; the k-free endpoint

These checks are separate from the self-contained Theorem 1.

* With `a=4`, Naciri obtains the valid general finite bound
  `n<=4e^2(4l+1)^(4l)`. But for `l=2`, the displayed right side is
  `4e^2 9^8 = 1272298545.376...`, **greater than** `10^9`, contrary to the printed
  `<10^9`. Thus that particular displayed numerical estimate does not by itself
  connect to a search through `10^9`. Corollary `(C)` above is an independent repair.
* If `d` is k-free in the standard sense `p^k ∤ d` for every prime `p`, then
  `K(d)<=k-1`, not merely `K(d)<=k`. Under the separately named hypothesis
  `(H_pi): pi(t)<=3t/(2 log t)` for integers `t>=2`, Naciri's Lemma 1 gives
  `log d <= 3nK(d)/2`. Combining this with `(P)` and Stirling yields
  `n<=2^(1/n)e^(3K(d)+1)`, hence `n<=2e^(3k-2)`. For `k=7`, this is
  `2e^19<10^9`. Substituting `k=7` into the looser `n<=2e^(3k+1)` instead gives
  `2e^22>10^9`; retaining `K<=6` is what repairs the source's 7-free endpoint.
  This k-free remark is not used for Theorem 1 or for the computation through 1999.
* The source's displayed lower Chebyshev inequality `t/log t<=pi(t)` already fails
  at `t=2` (`2/log 2>1=pi(2)`). Only the upper inequality enters its Lemma 1, so this
  bad lower endpoint does not invalidate the displayed k-free derivation when
  `(H_pi)` is used exactly as stated.

## 5. Exact remaining obstruction

For a fixed `r` (or fixed `k`), the bounds above apply only after one proves that a
solution has one factor `x±1` satisfying the corresponding restriction. Such a
factorization is automatic with *some* `r` or `k` depending on that solution, but this
does not supply one uniform constant for all solutions.

A sufficient missing coverage statement is, for example:

```
There are fixed r and N0 such that every Brocard solution with n>N0 has some
epsilon for which omega(x-epsilon)<=r.
```

Combining this with `(B)` would bound every `n`. No such uniform coverage follows
from the prime-block machine: its number of subsets grows like `2^(pi(n)-1)`, and a
signature generally uses many blocks. Likewise, k-free/prime-power cases are
branches, not the only remaining branch. The old or new finite searches cover only
their explicitly stated ranges and do not bridge this quantifier gap.

## 6. Artifacts and checks actually run

* `verify.py`: standard-library Python, exact reference and partition searches,
  rational analytic-bound certificate, source adverse controls.
* `verification-output.json`: complete machine-readable results, not search beyond
  the stated bounds.
* `run.log`: captured successful execution.
* `SHA256SUMS.txt`: final artifact hashes.

Executed: `python3 -m py_compile verify.py` and `python3 verify.py > run.log`.
Both completed successfully after correcting a checker indexing error (the key
`epsilon=-1` refers to `x+1`, not `x-1`); the corrected odd-part coprimality assertion
was then rerun. The direct search covers `1..1999`; the partition machine covers
`4..29`. No larger exhaustive search, external `10^9` computation, Lean proof, or
resolution of unrestricted Brocard is claimed.
