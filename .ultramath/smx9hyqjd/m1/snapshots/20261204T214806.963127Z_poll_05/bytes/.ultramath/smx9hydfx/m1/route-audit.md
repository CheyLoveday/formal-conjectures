# Independent shadow audit of the three round-03 primary routes

## Outcome and scope

No complete witness was found or claimed. No nonexistence, finiteness,
admission, release, or bound-completion conclusion is made.

**Cross-cutting transfer correction.** Integer Pythagorean transfer requires
`ab` to be square in addition to the brief's 4-full and powerful guards.
A 4-full integer need not be square (`32=2^5`). The exact equivalence and an
adverse control are in `independent-controls.md`; the initial omission and its
correction are preserved. Every specialized P1/P2 map below already makes ab
square, so their subsequent algebra is unaffected.

The inputs inspected after the independent controls had been saved and hashed
were the three transcripts in `../../smx9hxdu7/transcripts/` and, for the
novelty check, the read-only old m6 notes and replay log listed in
`reviewed-sources.sha256`.  The source transcripts contain proposals and
computations, not independently verified witnesses.  Exact commands and all
factorizations quoted below are in `route_audit.py` and `route_audit.log`.
The computations are exact integer/rational calculations; small examples are
controls, not a new search bound.

Summary:

| Route | Algebraic verdict | Exact remaining condition / novelty verdict |
|---|---|---|
| P1 cube-sum/difference transfer | Valid after preserving all guards | `A0` powerful **and `C` 4-full**, not merely `C` powerful.  This is a genuine algebraic specialization with a new factorization, not just a larger seed scan. |
| P2 sixth-power Gaussian/Pell branch | Valid coordinate and norm identities; residual derived independently below | Exact Pell-branch powerful-value conditions, including exceptional 3-adic weights.  A point with coordinate norm `17^6` proves this branch is outside the old fourth-norm family. |
| P3 quartic/Jacobian mixed residual | Forward/inverse map valid on its stated nonzero domain; transport needs an extra gcd guard | `V` powerful is necessary and sufficient.  Writing `V=m^2 n^3` only renames that old sum filter.  The same non-square seed occurs in old m6 logs, so the presented reparametrization is not a new mechanism. |

## 1. P1: cube/Pell primitive-Pythagorean synthesis

### Checked map and corrected target residual

Let `m<n` be coprime positive odd integers and put

```
R=(n^3+m^3)/2,  S=(n^3-m^3)/2.
```

Then `R>S>0`, `gcd(R,S)=1` (a common divisor divides `m^3,n^3`), and
`R+S=n^3` is odd, so R,S have opposite parity.  Take primitive Pythagorean
parameters `u=R^2`, `v=S^2`.  The transfer legs are

```
D=R^4-S^4,  E=2R^2 S^2,  C=R^4+S^4.
```

Expansion, independently recomputed symbolically, gives

```
R^2-S^2=(mn)^3,
R^2+S^2=A0,                    A0=(m^6+n^6)/2,
D=(mn)^3 A0,
C=(m^12+6m^6 n^6+n^12)/8.
```

Every odd prime dividing m or n is coprime to A0.  Thus
`gcd((mn)^3,A0)=1`; `(mn)^3` is powerful, and consequently

```
D powerful  <=>  A0 powerful.
```

Also `E^2=4R^4 S^4` is 4-full, including at 2.  The original summands recovered
from the primitive triple are exactly

```
a=S^4,  b=R^4,  c=a+b=C,  d=b-a=D.
```

They are positive, distinct, coprime, and of opposite parity, and a,b are
fourth powers.  Hence this branch produces an original Erdos-939 witness
**if and only if**

```
A0=(m^6+n^6)/2 is powerful, and
C=(m^12+6m^6 n^6+n^12)/8 is 4-full.
```

The primary text called powerful C the only additional obstruction.  That is
sufficient for the weaker powerful-transfer seed, but not for the exact
4-full target: exponents 2 or 3 in C must also be excluded.  No additional
2-adic upgrade is needed for a,b here because both are already fourth powers.
This construction is a sufficient specialized family, not a reformulation of
all possible original solutions.

### Factor-based controls

For `(m,n)=(1,3)`, `(R,S)=(14,13)` and

```
a=13^4=28561,
b=2^4 7^4=38416,
c=66977 (prime),
d=3^3*5*73=9855,
4ab=2^6 7^4 13^4.
```

Thus a,b and 4ab pass, while c and d fail.  The identity
`d^2+4ab=c^2` nevertheless holds exactly.

For `(m,n)=(1,7)`, `(R,S)=(172,171)` and

```
a=3^8 19^4=855036081,
b=2^8 43^4=875213056,
c=17*241*422321=1730249137,
d=5^2 7^3*13*181=20176975,
4ab=2^10 3^8 19^4 43^4.
```

All three displayed factors of c and the factors 13,181 of d have exponent
one.  `422321` is prime in the completed independent factorization.

The new feature is the exact factor `D=(mn)^3 A0` and the resulting isolation
of A0, not another range of m5 seed pairs.  The transcript's scoped scan for
small m,n was not used as evidence here and was not extended.

## 2. P2: non-fourth norm/cyclotomic route

### Sixth-power coordinates and Pell deletion

Write the real and imaginary coordinates of `(u+iv)^6` as R6,I6.
Independent expansion gives

```
R6=u^6-15u^4 v^2+15u^2 v^4-v^6
  =(u-v)(u+v) P G,
I6=6u^5 v-20u^3 v^3+6u v^5
  =2uv H K,
R6^2+I6^2=(u^2+v^2)^6,
```

where

```
P=u^2-4uv+v^2,  G=u^2+4uv+v^2,
H=3u^2-v^2,     K=u^2-3v^2.
```

This uses `u^4-14u^2v^2+v^4=PG`; no cyclotomic or primitive-divisor theorem is
being invoked.  On the subfamily `P=1`, set `w=u-2v` to obtain the exact Pell
condition

```
w^2-3v^2=1,  u=w+2v.
```

Conversely, such a Pell solution has `gcd(u,v)=gcd(w,v)=1`, and u,v have
opposite parity by reducing the Pell equation modulo 2.  Positive, nonzero
coordinates still need the explicit sign/order guards: replace `(R6,I6)` by
their absolute values and interchange them if necessary to obtain `X>Y>0`.
The quartic identity is invariant under those operations.  One must also
exclude zero coordinates and `|R6|=|I6|`.

With coprime u,v of opposite parity, the raw coordinates are coprime.  One way
to see this is in the UFD `Z[i]`: a rational prime dividing both coordinates
of `(u+iv)^6` divides that power as a Gaussian integer.  Every Gaussian prime
over that rational prime therefore divides `u+iv`; split-prime conjugate pairs
or an inert prime force it to divide both u and v, while the ramified prime 2
is excluded by opposite parity.  The executable gcd guard is retained even
with this proof.

After the sign/order step, the original terms are

```
a=(X-Y)^4,
b=8XY(X^2+Y^2),
c=(X+Y)^4,
X^2+Y^2=(u^2+v^2)^6.
```

The last factor is 4-full because every occurring exponent is a positive
multiple of 6.  By the independent valuation control, b is 4-full exactly
when the odd parts of R6 and I6 are 4-full.  Opposite parity and the explicit
factor 8 make the 2-adic condition automatic.

### Exact remaining Pell-branch condition (including split weights)

Say an integer is **4-full away from 3** when every prime other than 3 occurs
with exponent either 0 or at least 4.  On `P=1`, the above odd-part condition
is exactly:

1. `|u-v|`, `|u+v|`, and `G=u^2+4uv+v^2` are 4-full;
2. the odd parts of u and v, and the absolute values of H and K, are 4-full
   away from 3;
3. if `3|u`, then `v_3(u)>=3`; if `3|v`, then `v_3(v)>=3`.
   Coprimality makes these mutually exclusive.  If `3` divides neither, no
   additional clause is needed beyond item 1.

Here is the valuation check that prevents dropped or double-counted weights.
Put `F=u^2-v^2`.  Under coprimality and opposite parity,

```
gcd(u-v,u+v)=1,
gcd(uv,F)=gcd(uv,G)=gcd(F,G)=gcd(F,H)=gcd(F,K)
          =gcd(G,H)=gcd(G,K)=gcd(H,K)=1.
```

The only sharing between the displayed odd factors is

```
gcd(v,H)=gcd(v,3),  gcd(u,K)=gcd(u,3).
```

These assertions follow from linear combinations such as `H-F=2u^2`,
`F-K=2v^2`, `G+H=4u(u+v)`, `G-K=4v(u+v)`, and `H-3K=8v^2`, together with
parity and a separate modulo-3 check for `gcd(F,G)`.  Hence every prime other
than the exceptional 3 occurs in only one remaining factor.

If `3^k || u` with `k>=1`, then

```
K=u^2-3v^2=3(3^(2k-1)U^2-v^2),  u=3^k U,
```

so `v_3(K)=1`.  No other displayed factor then contributes a 3, and therefore
`v_3(I6)=k+1`; the 4-full requirement is exactly `k>=3`.  Similarly, if
`3^k || v`, then `v_3(H)=1` and `v_3(I6)=k+1`.  If `3` divides neither u nor
v, only F contributes 3, through exactly one of `u-v,u+v`.  Requiring each of
H,K separately to be 4-full would therefore be wrong: it would discard the
possible combined weight at 3, while ignoring the weight would wrongly admit
`k=1,2`.

These conditions are the exact first unresolved Diophantine system for this
Pell branch.  There is no claim that any Pell point satisfies them and no
primitive-divisor hypothesis to prove.

### Exact new-family/adverse control

The first positive Pell point is `(u,v)=(4,1)`.  It gives

```
(R6,I6)=(495,4888)=(3^2*5*11, 2^3*13*47),
X=4888, Y=495, X^2+Y^2=17^6.
```

Transport to the original quartic identity gives

```
a=4393^4=23^4*191^4=372430133805601,
b=2^6*3^2*5*11*13*17^6*47=467218371597120,
c=5383^4=7^4*769^4=839648505402721,
a+b=c.
```

The two fourth-power legs pass and `gcd(a,b)=1`, `a!=b`; b fails at 3
(exponent 2) and at 5,11,13,47 (exponent 1).  This is a fully factored adverse
control, not a preliminary witness.

The old fourth-power Gaussian construction always has integer coordinate norm
`X^2+Y^2=N^4`.  Here the norm is `17^6`, and `6` is not divisible by 4, so this
control cannot be a renamed member of that old family.  The Pell deletion and
sixth-power norm are new algebraic structure, not a bound increase.

The transcript also contains an exploratory fifth-power/Thue command.  Its
`polirreducible` call errored and no irreducibility or primitive-divisor result
from that probe is relied upon here.

## 3. P3: coupled quartic/Jacobian route

### Map direction, domain, and doubling control

The assumption `d=r^2` is substantive: 4-fullness alone would not imply it.
For such d with `r>0`, the primary forward map from
`V^2=A U^4+d` with `U!=0`, `V+r!=0` is

```
X=2r(V+r)/U^2,  Z=4r^2(V+r)/U^3,
Z^2=X^3-4AdX.
```

On the forward image, the inverse is

```
U=2rX/Z,
V=r(X^2+4Ad)/(X^2-4Ad).
```

For inverse transport one must require `Z!=0` and `X^2-4Ad!=0`; these are
nonzero on the stated forward domain.  Direct expansion proves both
identities.  They were also checked with exact `Fraction` arithmetic at
`(A,d,U,V)=(128,2401,3,113)`, where `(X,Z)=(1764,57624)` and inversion returns
`(3,113)` exactly.

Ordinary elliptic-curve doubling does not preserve integrality of U,V.  At the
same point, the independently recomputed doubling transport is

```
U2=-33222/7967,  V2=12868460017/63473089,
```

and it satisfies `V2^2=A U2^4+d` exactly.  Thus denominator and original-gcd
checks are obligatory after every recurrence.  The large unreduced symbolic
expressions in the primary transcript are not treated as a proved new
recurrence or as any kind of primitive-divisor result.

### Corrected original-integer transport

Assume

```
A,d>0 are coprime 4-full, d=r^2, U,V>0,
V^2=A U^4+d,
gcd(U,d)=1, and A U^4 != d.
```

Put

```
a=A U^4,  b=d,  c=V^2.
```

Then a,b are positive, distinct, coprime 4-full integers and c=a+b.  Moreover

```
c is 4-full  <=>  V is powerful.
```

The extra condition `gcd(U,d)=1` is essential: coprimality of A and d alone
does not imply coprimality of `A U^4` and d.  Distinctness and positivity also
remain explicit guards.  If `V=m^2 n^3`, then the residual can equivalently be
written

```
m^4 n^6 - A U^4=d,
```

with the same coefficient, parity, gcd, and distinctness guards.  Conversely,
every powerful V has a representation `m^2 n^3`: use an even prime exponent
`e=2k` in m, and an odd exponent `e=2k+3>=3` as `m^2k n^3`.  The script
constructs and checks this representation.

Two exact original-integer controls show both remaining gates:

* `(A,d,U,V)=(128,2401,3,113)` gives
  `a=2^7*3^4=10368`, `b=7^4=2401`, `c=113^2=12769`.  The summands are coprime,
  distinct and 4-full, but c fails at exponent 2 and V=113 is not powerful.
* `(A,d,U,V)=(32,729,9,459)` gives
  `a=2^5*3^8=209952`, `b=3^6=729`, and
  `c=3^6*17^2=210681`.  Although A,d are coprime and a,b are 4-full,
  `gcd(U,d)=9` and `gcd(a,b)=729`.  The sum also fails at `17^2`.

### Novelty audit against old m6

The mixed equation alone is **not** a new mechanism.  The retained old m6
notes already use

```
A x^4+B y^4=S^2,
```

with arbitrary positive 4-full A (not only square A), square 4-full B, and
exactly the condition that S be powerful so that `S^2` is 4-full.  Setting
`y=1`, `(A,B,x,y,S)=(A,d,U,1,V)` is the primary's equation.  Its non-square A
is therefore not a new twist, and `V=m^2 n^3` is only the universal powerful
number representation of the already-present S filter.

More decisively, the old replay log contains

```
REJECT_TWO_LEG 128 2401 1 ('k', 2) x,y,Sbits 3 1 7 obstruction (113, 1)
```

which is exactly the first control above.  `route_audit.py` locates this row
and independently rebuilds/factors the integers.  A genuinely new P3 return
would need an additional proved second curve, recurrence constraint, or
descent mechanism, not this renaming or larger coefficient/point bounds.

## 4. Remaining review obligations and NOT_RUN items

1. P1: construct coprime odd `m<n` with A0 powerful **and C 4-full**, then
   transport and independently factor all original legs. Powerful C alone is
   not release-ready. Separately, do not treat nonsquare-ab raw transfer pairs
   as covered by the integer primitive-Pythagorean route.
2. P2: solve the displayed Pell residual system (or derive another genuinely
   non-fourth norm) with all sign/order/gcd guards.  Any proposed candidate
   needs full original a,b,c factorization; no primitive-divisor heuristic can
   replace it.
3. P3: first supply structure not already equivalent to the old powerful-S
   filter.  Include `gcd(U,d)=1` and rational denominator checks in any new
   recurrence.
4. No candidate survived, so radical/quality calculations and Lean
   formalization are **NOT_RUN**.  Fifth- and seventh-power Gaussian branches
   are **NOT_INSPECTED beyond the exploratory transcript command**.  The
   primary's large symbolic quartic duplication simplification is
   **NOT_INSPECTED as a claimed closed recurrence**; only the explicit
   birational maps and the numeric exact doubling control above were checked.
5. Reproduction commands, executed from this member root:

```
python3 independent_controls.py
python3 route_audit.py
sha256sum -c independent-controls.sha256
```

Both Python commands completed with exit status 0 in the retained final logs.
Earlier development failures are preserved separately and are not cited as
successful checks.  Source and artifact hashes are in the `*.sha256` files.
