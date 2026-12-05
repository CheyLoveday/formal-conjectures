# Coupled Jacobian / square-cover reparametrization (m3)

## Status and scope

No Erdos 939 witness is claimed or was found. This is a new exact sufficient
reparametrization and its first unresolved Diophantine conditions, not a
bounded search or a nonexistence/finiteness result. The old m6 near miss is
used only as an adverse control. No m6 coefficient/point bound was increased.

`Odd4(n)` below means that every odd prime `p` dividing `n` has
`v_p(n) >= 4`. `Pow2(n)` means that every prime dividing `n` has exponent at
least 2 (H is powerful). `Full4(n)` means every prime exponent is at least 4.

## 1. Coupled identity and valuation propagation

Let `0 < f < g`, `gcd(f,g)=1`, let `f,g` have opposite parity, and suppose
`f+g=S^2` for a positive integer `S`. Put

```
T = g-f,   H = f^2+6fg+g^2,
a = 16 f g S^4,   b = T^4,   c = H^2.
```

The exact identity is `a+b=c`. Indeed `S^4=(f+g)^2` and
`16fg(f+g)^2+(g-f)^4=(f^2+6fg+g^2)^2` by expansion.

The following elementary coprimality statements hold.

* `S,T` are odd, because `f,g` have opposite parity.
* `gcd(fg,S)=1`: a prime dividing `S` and `f` divides `g=S^2-f`, and
  similarly with `f,g` interchanged.
* `gcd(T,fg)=1` directly from `T=g-f` and `gcd(f,g)=1`.
* `gcd(T,S)=1`: an odd prime dividing both divides
  `2f=S^2-T` and `2g=S^2+T`, hence divides both `f,g`.

Consequently `gcd(a,T)=1` and hence `gcd(a,b)=1`. If `a=b`, this forces
`a=b=1`, contradicting `a>=16`; therefore `a != b` automatically.

For fullness, `b=T^4` is always 4-full. Since `gcd(fg,S)=1` and `S` is odd,

```
v_2(a) = 4+v_2(fg) >= 4,
v_p(a) = v_p(fg) >= 4       if an odd p divides fg,
v_p(a) = 4 v_p(S) >= 4      if p divides S but not fg.
```

Thus `a` is 4-full exactly under the standing hypotheses iff `Odd4(fg)`.
Finally `c=H^2` is 4-full exactly when `H` is powerful.

**First coupled residual.** Find coprime opposite-parity integers
`0<f<g` with `f+g` a square, `Odd4(fg)`, and `f^2+6fg+g^2` powerful.
No other divisibility, parity, coprimality, or distinctness condition remains.

### Near miss (not a witness)

`f=1,g=8,S=3` satisfies all structural hypotheses and `Odd4(fg)` vacuously,
but `H=113` is not powerful. It gives

```
10368 + 2401 = 12769,
10368 = 2^7*3^4,  2401 = 7^4,  12769 = 113^2.
```

The legs are positive, distinct and coprime. Exactly the sum fails, with
valuation 2 at 113. Dropping the factor 16 gives `648+2401=3049 != 12769`.

The tuple `f=1,g=3,S=2` is a separate parity/coprime defect control:
`768+16=784`, but both summands are even and their gcd is 16; also `f,g`
are not of opposite parity. This representation is rejected even though
the polynomial identity holds.

## 2. Exact Jacobian interpretation

Write `A=fg=(S^4-T^2)/4`. Then `(X,Z)=(S^2,ST)` lies on

```
E_A : Z^2 = X^3 - 4 A X,
```

because `S^6-4fgS^2=S^2(S^4-4fg)=S^2T^2`. Moreover
`H=2S^4-T^2` and the homogeneous quartic equation is

```
H^2 = A(2S)^4 + T^4.
```

The map from an affine quartic point `(U,V)` on `V^2=A U^4+1` to `E_A`
and its inverse are

```
X = 2(V+1)/U^2,       Z = 4(V+1)/U^3,
U = 2X/Z,             V = (X^2+4A)/(X^2-4A).
```

Substitution gives `(U,V)=(2S/T,H/T^2)`, mapping exactly to `(S^2,ST)`.
These are formulas over the rationals; no integrality exception is hidden.
On the near miss, `(A,U,V)=(8,6/7,113/49)` maps to `(X,Z)=(9,21)`,
and inversion recovers the same fractions. This couples the powerful-sum
condition `H` to the Jacobian coordinate rather than merely filtering an
old point list. The 2-descent relation `X(X^2-4A)=Z^2` explains where the
square coordinate `X=S^2` and the two factors `f,g` come from.

No assertion is made that this sufficient branch covers every possible
witness, and no rank or Mordell-Weil generators are assumed.

## 3. Exact square cover of H

Impose the stronger but automatic-fullness condition `H=F^2`. Since
`H=2S^4-T^2`, this is the exact second equation

```
F^2 + T^2 = 2S^4.
```

A primitive Pythagorean descent gives a particularly useful parametrization.
Take positive coprime opposite-parity `m,n` satisfying

```
m^2+n^2=S^2,       T0 = m^2-2mn-n^2 > 0,
```

and set

```
f = n(m+n),   g = m(m-n),
F = m^2+2mn-n^2,
A = mn(m^2-n^2).
```

Then `T0=g-f`, `f+g=S^2`, `H=F^2`, and `fg=A`. The four factors
`n,m+n,m,m-n` are pairwise coprime: the only non-obvious case is
`gcd(m+n,m-n)`, whose common divisors divide `2m,2n` and are odd because
`m+n` is odd. Also `f,g` have opposite parity, so all hypotheses of section
1 hold. Transport produces the explicit polynomial identity

```
16 mn(m^2-n^2) S^4 + (m^2-2mn-n^2)^4
    = (m^2+2mn-n^2)^4.
```

Equivalently, eliminate `S` using `S^4=(m^2+n^2)^2`.

**First unresolved condition in this square-cover branch.** Find positive
coprime opposite-parity `m,n` with `m^2+n^2` square,
`m^2-2mn-n^2>0`, and `Odd4(mn(m^2-n^2))`. Then all three legs are 4-full
and coprime and are distinct: the second leg and sum are fourth powers,
while section 1 proves the remaining properties. Conversely, within this
specific Pythagorean-descended square-cover branch, this is exactly the
remaining fullness condition. This is the precise place at which the
construction is unresolved; no heuristic primitive-divisor claim is used.

### Algebra/coprime positive transport control

`(m,n,S)=(35,12,37)` gives `(T0,F)=(241,1921)`. The identity holds, the
summands are coprime, and `c=1921^4=17^4*113^4` is 4-full. Here
`A=2^2*3*5*7*23*47`, so `Odd4(A)` fails and the tuple is not a witness.
This tests the square-cover transport without confusing a fourth-power sum
with a proof that the first leg is full.

## 4. Checks and unrun branches

`src/check_bridge.py` uses exact integers/fractions and independently checks
all identities, Jacobian forward/inverse maps, all factorization products,
fullness predicates, gcd/distinctness, the near miss, the dropped-16 factor,
the parity/coprime defect, and the square-cover transport. `Bridge.lean`
proves the general algebraic identities with `ring`, without `sorry`.

There is no candidate witness, so a target `(Erdos939Sums 4).Nonempty`
proof and rad(abc)/quality computation are deliberately `NOT_RUN`, as
permitted by the brief. No exhaustive search domain is asserted.
