# Sixth-Gaussian/Pell construction bridge (P2)

## Result and scope

No Erdős 939 witness was found.  This note proves a new sixth-power Gaussian
reparametrization with an exact Pell factor deletion.  It is not the exhausted
fourth-power Gaussian specialization and it is not a larger direct or point
search.  The only computations on the construction branch are deterministic
transport and discriminating controls at its first parameter; there is no
nonexistence, finiteness, or asymptotic primitive-divisor claim.

Write `4-full` for a positive integer in which every prime divisor occurs with
exponent at least four; `1` is vacuously 4-full.  The **odd part** of a nonzero
integer is its quotient by its largest power of `2`.

## 1. Sixth-power Gaussian coordinates

For positive integers `u,v`, define

```
Z = u^2 + v^2,       A = u^2 - v^2,
K = u^2 - 4uv + v^2, L = u^2 + 4uv + v^2,
R = 3u^2 - v^2,      S = u^2 - 3v^2.
```

Expansion of `(u+iv)^6` gives `X+iY=(u+iv)^6`, where

```
X = A K L = u^6 - 15u^4v^2 + 15u^2v^4 - v^6,
Y = 2uvRS = 6u^5v - 20u^3v^3 + 6uv^5,
X^2 + Y^2 = Z^6.                                              (1)
```

These identities, including the alternative expanded coordinates, are proved
by `ring` in `PellNormBridge.lean` and independently evaluated by exact integer
Gaussian multiplication in `check_bridge.py`.

### Primitive Gaussian power lemma

If `gcd(u,v)=1` and `u,v` have opposite parity, then `X,Y` in (1) have opposite
parity, `gcd(X,Y)=1`, and `gcd(XY,Z)=1`.

*Proof.*  The norm `X^2+Y^2=Z^6` is odd, so `X,Y` are not both even.  Let an
odd rational prime `p` divide both `X,Y`.  Then `p` divides `(u+iv)^6` in the
Gaussian integers.  If `p` is inert, primality gives `p | u+iv`.  If
`p=pi*conj(pi)` splits, both Gaussian primes divide `(u+iv)^6`; primality gives
that both divide `u+iv`, and hence again `p | u+iv`.  In either case `p` divides
both `u,v`, a contradiction.  Thus `gcd(X,Y)=1`.  Finally, a prime dividing `Z`
and either coordinate divides the other coordinate by the norm identity, so
`gcd(XY,Z)=1`.  Opposite parity of `X,Y` follows because their squares sum to
an odd number. ∎

The explicit sixth-power formulas also show that `X=AKL` is odd and `Y=2uvRS`
is even: under the parity hypothesis, `A,K,L,R,S,Z` are all odd.  Consequently

```
v_2(Y) = 1 + v_2(uv).                                         (2)
```

No Gaussian ideal or primitive-divisor assertion beyond the displayed UFD
primality argument is used.

## 2. Exact Pell factor deletion

The quadratic factor satisfies

```
K = (u-2v)^2 - 3v^2.
```

Thus, starting with a positive solution `r^2-3v^2=1` and putting `u=r+2v`,
we obtain `K=1`.  This is an actual construction branch, not an enumeration of
old pairs.  One infinite sequence of such data is

```
(r_1,v_1)=(2,1),
r_(n+1)=2r_n+3v_n,  v_(n+1)=r_n+2v_n,  u_n=r_n+2v_n,          (3)
```

 equivalently `r_n+v_n*sqrt(3)=(2+sqrt(3))^n`.  The recurrence preserves the
Pell equation.  On this branch:

* `gcd(r_n,v_n)=1`, because any common divisor divides `r_n^2-3v_n^2=1`;
  hence `gcd(u_n,v_n)=gcd(r_n,v_n)=1`.
* The Pell equation modulo `2` shows that `r_n,v_n` have opposite parity;
  hence `u_n,v_n` have opposite parity.
* `u_n>2v_n>0`, so `A,L,R,S,X,Y` are all positive.
* `K=1` and `K+L=2Z`, so `L=2Z-1`.

The norm on this branch is therefore exactly

```
X = A L,  Y = 2uvR S,  X^2+Y^2=Z^6.                           (4)
```

Lean proves both directions of the Pell substitution, the recurrence, the
factor deletion, and `L=2Z-1`.  In particular, `K=1` is not an approximation
or a heuristic cyclotomic-primitive condition.

## 3. Transport to Erdős 939

Now suppress the subscript `n`.  Put `M=max(X,Y)` and `m=min(X,Y)`; opposite
parity makes `X != Y`.  Define

```
a = (M-m)^4,
b = 8XY Z^6 = 16uv A L R S Z^6,
c = (M+m)^4.                                                   (5)
```

Then the ordinary quartic identity gives the exact original relation

```
c = a+b,  because (M+m)^4=(M-m)^4+8Mm(M^2+m^2)
               and M^2+m^2=X^2+Y^2=Z^6.                       (6)
```

The outer legs `a,c` are fourth powers and hence 4-full.

### Coprimality and distinctness are automatic

`gcd(M,m)=1` and `gcd(Mm,Z)=1` follow from the primitive Gaussian power lemma.
Also `M-m` is odd and coprime to `Mm`.  If an odd prime divided both `M-m` and
`Z`, then `M=m (mod p)` and the norm would give `p | 2m^2`; hence `p | m`, and
then `p | M`, a contradiction.  Therefore

```
gcd(M-m, 8MmZ^6)=1,     gcd(a,b)=1.                            (7)
```

If `a=b`, coprimality forces `a=b=1`, while `c=a+b=2`; but `c=(M+m)^4 >= 16`,
a contradiction.  Thus `a != b`.  Positivity is immediate from (5).

### Exact 2-adic and odd-prime valuations

Using `b=8XY Z^6`, formula (2), and oddness of `X,Z`,

```
v_2(b) = 3 + v_2(Y) = 4 + v_2(uv) >= 4.                       (8)
```

For every odd prime `p`,

```
v_p(b) = v_p(AL) + v_p(uvRS) + 6v_p(Z).                       (9)
```

The three coordinates are pairwise nonsharing in the following exact sense:
`gcd(AL,2uvRS)=gcd(X,Y)=1`, and `gcd(Z,XY)=1`.  Thus no sixth-power `Z` factor
can lift a defect in `AL` or `uvRS`, and no prime can be split between those
two products.

## 4. The first unresolved Diophantine condition

For every parameter from (3), the triple (5) is an Erdős 939 witness **if and
only if**

```
(C)    AL is 4-full, and the odd part of uvRS is 4-full.
```

Equivalently, with the divisor quantifiers explicit,

```
if p is prime and p | AL, then v_p(AL) >= 4;
if p is an odd prime and p | uvRS, then v_p(uvRS) >= 4.        (10)
```

Sufficiency follows from (6)-(9).  Necessity also follows from (9) and the
coprimality statements: an odd prime occurs in at most one of `AL`, `uvRS`,
and `Z`, while its exponent in `Z^6` is already at least six.

This condition deliberately uses the **products** `AL` and `uvRS`, not a claim
that every displayed factor must separately be 4-full.  For example, a prime
may divide both `A,L`, and `3` has exceptional interactions with `u,S` or
`v,R`; requiring every factor separately would be stronger than necessary.
Condition (10) drops no factor and loses no shared valuation.

The exact first unresolved problem is therefore:

> Find a parameter in the Pell sequence (3) satisfying (10); equivalently,
> solve `4-full(AL)` and `4-full(oddpart(uvRS))` simultaneously on the
> sixth-power norm branch `X^2+Y^2=Z^6`.

No bounded search is substituted for this condition and no heuristic says
that its new prime divisors must be powerful.

## 5. Exact first control and its obstruction

The first parameter is `(r,v,u)=(2,1,4)`, giving

```
Z=17, A=15, K=1, L=33, R=47, S=13,
X=AL=495=3^2*5*11,
Y=2uvRS=4888=2^3*13*47.
```

Here `495^2+4888^2=17^6`.  Transport (5) yields

```
a = 4393^4 = 372430133805601 = 23^4 * 191^4,
b = 467218371597120
  = 2^6 * 3^2 * 5 * 11 * 13 * 17^6 * 47,
c = 5383^4 = 839648505402721 = 7^4 * 769^4,
a+b=c, gcd(a,b)=1, a!=b.
```

So the outer legs pass all guards, while the precise remaining defects in `b`
are `(3,2),(5,1),(11,1),(13,1),(47,1)`.  This is a failed control, not a
witness and not evidence for a general negative statement.  Its logged radical
is `rad(abc)=81056837351490`; the numerical quality printout is display-only
and no acceptance decision uses floating point.

## 6. Required discriminating controls

The retained executable checks include all of the following.

1. **Two full legs whose sum fails.**  `16=2^4` and `81=3^4` are coprime,
   distinct and 4-full, but `16+81=97` has exponent one and is not 4-full.
2. **Dropped required factor.**  At the first Pell parameter, replacing `b`
   by `8XY` (dropping `Z^6`) gives `19356480`, and
   `a+19356480 != c`; the difference is `467218352240640`.
3. **Fullness-positive but parity/coprime-defective representation.**  Common
   scaling of `(X,Y)=(2,1)` to `(20,10)` gives
   `a=10000=2^4*5^4`, `b=800000=2^8*5^5`, `c=810000=2^4*3^4*5^4`.
   All three are 4-full and the identity holds, but `X,Y` are both even and
   `gcd(a,b)=10000`, so this is correctly rejected as an Erdős witness.
4. **Valuation guards.**  The checker accepts `1` vacuously and a positive
   product with exponents `4,5,8`, and rejects explicit exponents `1,2,3`.

Python/Sympy reconstructs every displayed factorization using primality tests.
PARI/GP independently recomputes and compares every factorization, identity,
and gcd listed above.  Lean checks the algebraic core.  See the actual logs
`check_bridge.stdout.txt`, `factor_checks.stdout.txt`, and
`PellNormBridge.stdout.txt`; all final stderr logs are empty.

## 7. Reproduction

From this member directory:

```
python3 check_bridge.py > check_bridge.stdout.txt 2> check_bridge.stderr.txt
gp -q factor_checks.gp > factor_checks.stdout.txt 2> factor_checks.stderr.txt
lean PellNormBridge.lean > PellNormBridge.stdout.txt 2> PellNormBridge.stderr.txt
```

For the GP command, also require empty stderr and the marker
`PARI_INDEPENDENT_FACTOR_CHECKS_PASSED`, because GP can return process status
zero after a top-level diagnostic.  All three final commands passed.  The
Lean file contains no `sorry` and does not claim `(Erdos939Sums 4).Nonempty`.
