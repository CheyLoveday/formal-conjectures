# Independent Phase 1 precheck — Erdős #939, r=4

## Scope and independence

This bundle was derived and executed in `.ultramath/smx9ffsk9/m1/phase1/`
without reading any primary artifact under `.ultramath/smx9ff8n0/` and without
using any claimed witness or primary computation.  The target is positive
integers `a,b` with `a != b`, `gcd(a,b)=1`, and all of `a`, `b`, `c=a+b`
4-full.  Here `n>0` is **4-full** exactly when every exponent in its complete
prime factorization is at least 4; in particular `1` is 4-full vacuously.
This is an oracle/control precheck, not a witness search and not a finiteness
or nonexistence result.  No ABC-conjecture assumption is used.

All acceptance and rejection decisions in `precheck.py` use arbitrary-precision
integer arithmetic.  There is no floating-point acceptance test.

## Exact oracle and independent reference enumeration

`factor_trial` factors by exact trial division, reconstructs the input from its
factorization, and certifies primality of each retained factor.  The bounded
reference uses a separate smallest-prime-factor sieve and factors **every**
integer `1 <= n <= 1,000,000`; it also reconstructs every factorization.  A
number is selected exactly when all its factor exponents are at least 4.
The two factorization implementations are compared on all reference values up
to 10,000 and on the controls.

The second construction enumerates all positive quadruples `(x,y,z,w)` whose
product `x^4*y^5*z^6*w^7` is at most the stated inclusive bound.  Nested loops
use exact integer powers and products.  Values are inserted into a set only
after retaining the row-with-multiplicity list for duplicate tests.

### Universal generator coverage proof

The representation is not assumed from the bounded experiment.

* If `n=x^4*y^5*z^6*w^7`, then for each prime `p` occurring in `n`, its exponent
  is `4*v_p(x)+5*v_p(y)+6*v_p(z)+7*v_p(w)`.  At least one valuation is
  positive, so this exponent is at least 4.  Thus every generated value is
  4-full.
* Conversely, every integer `e >= 4` has nonnegative integers `A,B,C,D` with

  `e = 4A + 5B + 6C + 7D`.

  For `e=4,5,6,7`, take respectively `(1,0,0,0)`, `(0,1,0,0)`,
  `(0,0,1,0)`, `(0,0,0,1)`.  If `e>=8`, then `e-4>=4`; add 1 to the
  coefficient `A` in a representation of `e-4`.  This proves the claim by
  strong induction.  (The implementation uses the equivalent iterative
  quotient/remainder form and checks all `4 <= e <= 10,000`.)
* Given a 4-full `n=prod_i p_i^e_i`, choose such a representation for every
  `e_i`.  Put `x=prod_i p_i^A_i`, `y=prod_i p_i^B_i`,
  `z=prod_i p_i^C_i`, and `w=prod_i p_i^D_i`.  Then
  `n=x^4*y^5*z^6*w^7`.  Empty products equal 1, covering `n=1`.

For any bound `N`, exhaustively enumerating positive quadruples with product at
most `N` therefore gives exactly the 4-full integers at most `N`, after set
deduplication.  A *passed row scan*, however, is only as complete as its
actually executed loops and input bound; this precheck makes no claim beyond
its stated bound.

### Duplicate handling

Representations are not unique.  For example,

```
1024 = 4^5 = 2^4 * 2^6,
(x,y,z,w) = (1,4,1,1) =/= (2,1,2,1).
```

The checker finds exactly these two representations in its stated small search
ranges, confirms that the raw generator list contains 1024 twice, and compares
sets rather than counting representations as distinct integers.

## Executed controls and comparison

Final command (from the member directory):

```
python3 phase1/precheck.py > phase1/stdout.txt 2> phase1/stderr.txt
```

The final exit status is 0; `stderr.txt` is empty.  `stdout.txt` and
`results.json` are byte-identical JSON output.

* Positive controls `1`, `16=2^4`, `81=3^4`, and `3888=2^4*3^5`: PASS.
* Adverse exponent controls `2`, `4=2^2`, `8=2^3`, and `432=2^4*3^3`: all
  correctly rejected.
* `(a,b)=(16,81)`: `c=97=97^1`; the first two legs pass and the sum fails.
  The triple is correctly rejected despite positivity, distinctness and
  coprimality.
* `(16,16)`: all legs `16,16,32` are 4-full, but the legs repeat and their gcd
  is 16, so the target predicate rejects it.
* `(1296,2592)`: factorizations are `2^4*3^4`, `2^5*3^4`, and
  `3888=2^4*3^5`; all legs are 4-full and distinct, but `gcd=1296`, so the
  target predicate rejects it.  This also exercises set-union radical handling
  on a non-coprime adverse input.
* Inclusive bounds `1,15,16,80,81,97,255,256,1023,1024,4095,4096,10000,
  100000,1000000`: factor-based and generator sets agree at every bound.
  The inclusive/exclusive convention is explicitly checked at 16.
* At inclusive bound 1,000,000 there are 117 unique values and 156 generator
  rows with multiplicity.  The largest selected value is
  `1,000,000=2^6*5^6`.  The count at bound 10,000 is 25 and at bound 100,000
  is 57.

The full exact rows are in `results.json`; these checks are not a scan for the
three-leg identity.

## Necessary ABC and quality inequalities

Let `(a,b,c)` satisfy the exact target.  Since `c=a+b`,

```
gcd(a,c)=gcd(a,b)=1 and gcd(b,c)=gcd(b,a)=1,
```

so `a,b,c` are pairwise coprime.  Each prime dividing `abc` consequently
divides exactly one leg, with exponent at least 4.  Hence

```
rad(abc)^4 divides abc, and therefore rad(abc)^4 <= abc.
```

Distinctness and positivity give

```
c^2 - 4ab = (a-b)^2 >= 1,
```

hence `4abc < c^3`.  Combining the two displays yields the exact necessary
filter

```
rad(abc)^4 <= abc < c^3/4,
```

without any ABC-conjecture assumption.

For an actual witness `c>1` and `R=rad(abc)>1`.  Also `4R^4<c^3`, so
`R^4<c^3`.  Taking real logarithms only for this derivation gives
`3 log(c) > 4 log(R)`, i.e.

```
quality q = log(c)/log(R) > 4/3.
```

An executable equivalent acceptance comparison is the exact integer inequality
`c^3 > R^4`; the script uses that comparison, never a floating logarithm.
Finally, if `R>=c`, then `R^4>=c^4>c^3`, a contradiction.  Therefore `R<c`.
In particular every actual witness is an ABC triple.  This does **not** imply
that any incomplete, quality-thresholded, or bounded catalogue contains every
witness.

## Development discrepancies and residual limits

An initial recursive implementation of the exponent certificates reached
Python's recursion limit at large test exponents; it was replaced by the
iterative induction step and the complete final run passed.  Review of the
adverse non-coprime control also caught and corrected an initial radical helper
that multiplied repeated primes instead of taking their union.  Neither
intermediate development version is an acceptance artifact; the retained code,
stdout, stderr, status, JSON and hashes below all describe the corrected final
run.

Phase 2 witness replay, primary-artifact catalogue audit, and exact Lean Finset
semantics are **NOT_RUN (Phase 1)**.  No candidate witness is claimed here.
