# Route F: quartic/Jacobian search for an r=4 witness

## Outcome

No witness was found. This is a finite structured search, **not** a nonexistence
or finiteness claim, and it does not use the abc conjecture. No abc catalogue was
used, so there is no catalogue-completeness assumption in this route.

The final completed point search evaluated 53,680 point/coset pairs, discarded
26,840 exact duplicate ratios, and had zero bit-size skips and zero unresolved
sum factorizations. It tested all remaining 26,840 ratios for the required
fixed-coefficient integral forms. Exactly 296 had coprime, distinct, positive
summands of the forms `A*x^4` and `B*y^4` with `A,B` 4-full. Every sum was a
square `S^2`, and in all 296 cases `S` was certified not squareful, so the sum was
not 4-full. Counts: 934 analytic-rank-one curves, 38 analytic-rank-two curves,
zero generator errors, zero witnesses.

## Algebra and exact reduction

Let `A,B` be positive coprime 4-full integers, with `B=s^2` a square. Consider

```
A*x^4 + B*y^4 = S^2,          d=A/B.
```

Except at `x=0`, put `u=y/x` and `v=S/(s*x^2)`. Then `v^2=u^4+d`.
Its Jacobian model used in the computation is

```
E_d: Y^2 = X^3 - 4*d*X.
```

Birational maps, used in both directions below, are

```
X = 2*(v+u^2),  Y = 4*u*(v+u^2),
u = Y/(2*X),    v = (X^2+4*d)/(4*X).
```

Substitution proves the formulas: on the first map,
`X^3-4*d*X = [4*u*(v+u^2)]^2`; the inverse follows from
`Y^2=X^3-4*d*X`.

A nontrivial rational point `(X,Y)` produces the normalized ratio

```
a/b = (A/B)*(2*X/Y)^4 = A*(2*X)^4 / (B*Y^4).
```

The script puts this rational number in lowest terms, hence any resulting `a,b`
are coprime. It accepts a pair only if exact integer `x,y` exist with
`a=A*x^4`, `b=B*y^4`. Since `A,B` are 4-full, both summands are then 4-full.
The script separately asserts positivity, distinctness, `gcd(a,b)=1`, and that
`c=a+b` is a square `S^2`. Since the sum's prime exponents are twice those of
`S`, the sum is 4-full **exactly when `S` is squareful** (every prime exponent
in `S` at least 2). This extra squarefulness condition is essential: a square
alone is generally only 2-full.

For a complete representation of every 4-full `n>1`, write each prime exponent
uniquely as `e=4*q+r`, `q>=0`, `4<=r<=7`. Then `n=A*x^4` with residual
exponents `r` in `A` and exponents `q` in `x`. The independent coverage test
also uses `e=4*a+5*b+6*c+7*d`: if `e=4*q+s`, `0<=s<4`, use respectively
`(a,b,c,d)=(q,0,0,0),(q-1,1,0,0),(q-1,0,1,0),(q-1,0,0,1)`.
These formulas cover every exponent at least 4 and prove generator coverage.

## Exact searched scope

1. An exact smallest-prime-factor valuation sieve generated all 4-full
   `A <= 10^6` (117 values including 1), and selected all square 4-full
   `B <= 10^6` (54 values including 1). It examined every coprime pair:
   2,706 pairs.
2. For each pair, Sage computed `rank_bound()` and `analytic_rank()` for `E_d`.
   The 972 pairs with positive reported analytic rank were retained
   (934 rank 1, 38 rank 2). These ranks selected navigation only. No exhaustive
   rational-point or rank assertion is made for any curve.
3. On rank-one curves, points `k*P`, `1<=k<=20`, and all torsion translates were
   evaluated. On rank-two curves, points `i*P+j*Q`, `-4<=i,j<=4`, modulo the
   negation symmetry, and all torsion translates were evaluated.
   `E.gens(proof=False)` supplied navigation points. Every point identity
   `v^2=u^4+d` was then checked in exact rational arithmetic, so the numerical
   status of the rank computation does not enter any acceptance or rejection.
4. Duplicate rational ratios were removed exactly. The final run had a
   40,000-bit guard, but zero candidates reached it. The preceding clean
   no-cache run used an 8,192-bit guard and identified all 91 oversized cases;
   the final run completed all of them with no additional near misses.
5. For `S`, trial division through `10^6` either found a prime of exact
   valuation one, or removal continued with primality/perfect-power tests and
   completed factorization of residuals up to 384 bits. Any other residual
   would be logged `UNRESOLVED_TWO_LEG`; the final count is zero. No floating
   point is used for acceptance.

The 296 rejections split into 282 rank-one curve rows and 14 rank-two curve
rows. The most common proof is an explicit `p` with `p || S`; a few completed
factorizations also show valuation-one factors.

## Explicit residual near miss

For `A=1`, `B=729`, the Jacobian generator `P=(-1/27,1/81)` at `k=3` gives

```
(2*23*37)^4 + 3^6*(11*47)^4 = (5*313*4969)^2
8391473414416 + 52082245540809 = 60473718955225.
```

Full factorizations are

```
a = 2^4 * 23^4 * 37^4,
b = 3^6 * 11^4 * 47^4,
c = 5^2 * 313^2 * 4969^2.
```

Summands are distinct and coprime and both are 4-full, but the sum fails at all
three displayed exponent-two factors. `src/exact_checker.py` independently
rebuilds and factors this identity with SymPy.

## Residual untested family

Nothing is claimed for coefficient pairs outside `A,B<=10^6`, non-square
`B`, points outside the stated multiples/lattice, or other irrational points
on these curves. Nor does this restrict the entire problem to this square-B
family or to even sum exponents. The first internal size residual,
`(A,B)=(69984,117649)`, `k=14`, was reopened by the 40,000-bit run; no size-skipped
candidate remains within the final stated scope.

## Controls and reproduction

Environment: SageMath 10.8, Python 3.12.14, SymPy 1.14.0.

```
sage src/scan_jacobians.sage 1000000
sage src/search_torsion_and_rank2.sage 20 4 1000000 40000
python3 src/exact_checker.py selftest
python3 src/core_generator_test.py 200000
```

The actual final no-size-skip run used the optional fifth cache argument
`logs/search_elliptic_points_pilot.log` solely to avoid repeating generator
search; it still checked every point exactly. A separate no-cache clean run,
`logs/final_search.log`, recomputed generators and reproduced the same 296
rejections with the 8192-bit guard. Omitting that cache in the command above
recomputes everything. Development logs with the early `nth_root` bug are not
used for final counts.

Controls passed for positive values `1,16,81,2^4*3^5`, adverse values
`2,4,8,2^4*3^3`, a noncoprime pair, and `(16,81,97)`, whose two summands pass
but whose sum fails. The generator exactly matched an independent factor sieve
through 200,000 (72 values). No witness exists here, so Lean formalization,
radical and quality are NOT_RUN rather than fabricated. The executable checker
computes exact radical inequalities and a display-only quality for any future
input.

## Sources

External pages supplied background only, not search coverage or a theorem used
by the checker. Actual URLs, UTC access records, byte counts and hashes are in
`sources/acquisition.log` and `sources/source_hashes.sha256`:

* https://www.erdosproblems.com/939 (HTTP 200, 33,723 bytes)
* https://raw.githubusercontent.com/joaquimmj/erdos-939/main/README.md
  (HTTP 200, 5,574 bytes)

The Jacobian formulas and exact coverage arguments above are derived directly
and checked by the scripts; no primary-source theorem is assumed.
