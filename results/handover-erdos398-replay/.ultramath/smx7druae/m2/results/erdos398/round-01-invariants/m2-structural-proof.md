# Exact factorization invariants for Erdős 398 (member m2)

## Scope and source objects

Let `n,m` be **natural numbers**, with natural truncated subtraction in the
source equation

```text
(E)  n! = (m - 1)(m + 1).
```

This note proves invariants of every solution with `n >= 2` and separately
exhausts `0 <= n <= 12`. It does not assume or prove the unrestricted Brocard
conjecture. The Lean file verifies the algebraic normalization after an odd
witness has been supplied; the existence of that witness and the divisibility
consequences are proved below. No implication in the other direction is
claimed.

## General invariants (rigorous argument)

Assume (E) and `n >= 2`.

1. **Positive witness and square form.** Since `n! > 0`, `m` is neither 0 nor
   1. For `m >= 1`, `(m-1)(m+1)=m^2-1`; hence (E) is equivalent to
   `m^2=n!+1`. The right side is odd because `2 | n!`, so `m` is odd. Write
   uniquely `m=2k+1` with `k` a natural number. Positivity of (E) gives
   `k >= 1`.

2. **Normalized coprime factorization.** Substitution gives

   ```text
   m-1 = 2k,  m+1 = 2(k+1),  n! = 4k(k+1).                 (N)
   ```

   Any common divisor of `k` and `k+1` divides their difference, so
   `gcd(k,k+1)=1`. Consequently `gcd(m-1,m+1)=2`. These observations use one
   common original witness `(n,m)`, and `k` is not independently chosen.

3. **Exact 2-adic split.** Write `v2(x)` for the exponent of 2 in a positive
   integer `x`. Multiplicativity of `v2` applied to (N) gives

   ```text
   v2(n!) = 2 + v2(k) + v2(k+1),
   v2(m-1) = 1 + v2(k),  v2(m+1) = 1 + v2(k+1).
   ```

   Exactly one of `k,k+1` is even, hence one of the two valuations in the last
   line is exactly 1. If `A=v2(m-1)` and `B=v2(m+1)`, then

   ```text
   v2(n!) = A+B    and    {A,B} = {1, v2(n!)-1}.
   ```

   Also (N) forces `4 | n!`; therefore no solution has `n=2` or `n=3`, where
   `v2(n!)=1`. In particular a solution with `n >= 2` has `n >= 4`.

4. **Odd prime powers cannot split.** Let `p` be odd and prime, `p <= n`, and
   set `a=v_p(n!)`, `q=p^a`. Since `q | n! = 4k(k+1)` and `p` is odd,
   `q | k(k+1)`. Coprimality implies that `p` divides exactly one of `k,k+1`.
   If `p | k`, then `v_p(k+1)=0`, so `a=v_p(k)` and `q | k`; thus `q | m-1`.
   Otherwise `p | k+1`, similarly `q | k+1`, and `q | m+1`. Therefore, for the
   **same solution witness simultaneously for every such `p`**,

   ```text
   m ≡ +1 (mod q)  or  m ≡ -1 (mod q),  q = p^(v_p(n!)).      (P)
   ```

   Equivalently `k ≡ 0` or `-1 (mod q)`. By CRT this is a sign-labelled system
   modulo the odd part `R = product_{odd primes p<=n} p^(v_p(n!))`; the argument
   does not say that every formal sign pattern is attainable.

### Invalid relaxation (adverse case)

One cannot replace each prime modulus in (P) by an arbitrary composite divisor
of `R` while retaining one uniform sign. At the genuine solution `n=7,m=71`,
`R=315` and `15 | R`, but `71 ≡ 11 (mod 15)`, neither `+1` nor `-1`. The signs
differ modulo 3 and 5. Nor are parity and coprimality sufficient for (E): at
`n=6,m=5`, `gcd(m-1,m+1)=2`, but `24 != 720`.

## Lean 4 correspondence

`m2-normalized-invariants.lean` imports Mathlib and contains two proved,
`sorry`-free general theorems:

- `Erdos398.normalized_factorization`: from `m=2*k+1` and (E), proves (N)'s
  equation `n! = 4*(k*(k+1))` in natural numbers;
- `Erdos398.normalized_factor_parts`: for the same normalization, proves
  `m-1=2*k` and `m+1=2*(k+1)`.

These are intentionally normalization lemmas, not an assertion that the Lean
file derives oddness or closes Brocard's problem. The human proof above supplies
and guards that bridge.

## Bounded exhaustive computation and boundaries

`m2-bounded-check.py` uses only exact Python integers. For each `n=0,...,12`,
it computes `N=n!+1` and `r=isqrt(N)`. By definition `r=floor(sqrt(N))`; hence
`N` is a natural square exactly when `r^2=N`. Thus testing that single `r` is
exhaustive over all natural `m`, not a truncated search for `m`. It also checks
the source product form for every hit. Its exact result is

```text
0 <= n <= 12:  (n,m) = (4,5), (5,11), (7,71), and no others.
```

The boundaries `n=0,1,2,3` are included. There are no solutions there. The
script then checks (N), coprimality, the gcd and 2-adic identities, and (P) on
every bounded solution. Finally it checks the adverse examples above and a
perturbed-witness control `(n,m+1)`. Nothing is inferred for `n >= 13`.

## Verification

Run from `.ultramath/smx7druae/m2`:

```bash
lean results/erdos398/round-01-invariants/m2-normalized-invariants.lean
python3 results/erdos398/round-01-invariants/m2-bounded-check.py
sha256sum -c results/erdos398/round-01-invariants/m2-SHA256SUMS
```

Both Lean and Python exited 0. Lean produced no diagnostics. The complete
Python output, command exit codes, and hashes are in `m2-verification.txt`;
`m2-SHA256SUMS` covers this note, the Lean source, and the Python checker.

## Remaining obligation / honest limitation

For `n >= 13`, one would still need new bounds or another argument; neither the
identities nor finite exhaustion restricts the unrestricted solution set to the
three displayed pairs. No theorem, journal, admission, campaign, or review file
was edited.
