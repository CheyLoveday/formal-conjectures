# Independent shadow audit of the final round-03 primary routes

## Outcome and scope

No complete witness was found or claimed. No nonexistence, finiteness,
admission, release, or bound-completion conclusion is made.

The primary transcripts grew during this review. This note audits the final
submitted artifacts in the three `smx9hxdu7/m{1,2,3}` directories, not just
their earlier draft messages. Earlier notes/scripts are preserved with suffix
`pre-final-tail`; they are superseded where the final transport differs.
Source hashes are in `reviewed-sources.sha256`.

The exact target output of the raw Pythagorean transfer is important:
from coprime opposite-parity `0<a<b` with `4ab` 4-full and `c=a+b,d=b-a`
powerful, the original witness legs are

```
alpha=4ab, beta=d^2, gamma=c^2.
```

They sum, are distinct by parity, and are coprime because `gcd(a,d)=gcd(b,d)=1`
and d is odd. The square of a powerful integer is 4-full. No `ab`-square guard
is needed for this raw squared output. The guard **is** needed to interpret
`4ab=E^2` as an integer Pythagorean even leg: 4-full does not imply square
(`32=2^5`). The full equivalence, signs, swaps, and adverse control are in
`independent-controls.md`.

Summary of the final routes:

| Route | Independent verdict | Exact unresolved condition |
|---|---|---|
| P1 cube/Pell primitive transfer | Valid original map and residual; new algebraic factorization, not a larger old scan | `A0` and `C` powerful. |
| P2 sixth-Gaussian/Pell branch | Valid primitive/norm/coprimality arguments; product-level valuation criterion is exact | `AL` 4-full and `oddpart(uvRS)` 4-full on the Pell sequence. |
| P3 coupled Jacobian/square cover | Valid new second curve and Pythagorean parametrization; earlier draft was only an old-condition rename and was abandoned | `Odd4(mn(m^2-n^2))` on its explicit primitive square-cover branch. |

All displayed computations were recomputed in `route_audit.py`; its successful
stdout/stderr is `route_audit.log`. Small examples are controls, not new
search bounds.

## 1. P1: cube/Pell primitive-Pythagorean synthesis

For coprime positive odd `m<n`, put

```
R=(n^3+m^3)/2, S=(n^3-m^3)/2,
A0=R^2+S^2=(m^6+n^6)/2,
W=R^2-S^2=(mn)^3,
D=R^4-S^4=A0 W,
C=R^4+S^4=(m^12+6m^6n^6+n^12)/8,
E=2R^2S^2.
```

Then R>S>0 are coprime and have opposite parity: a common divisor divides
`R+S=n^3` and `R-S=m^3`, and their sum is odd. Also `gcd(A0,W)=1`, since it is
odd and divides `2R^2,2S^2`. Consequently W is powerful and
`D powerful iff A0 powerful`. Independently expanded identities are exactly
those in the submitted derivation.

The halved seed is `(a0,b0,c0,d0)=(S^4,R^4,C,D)`, so
`4a0b0=E^2`. But the **actual original legs** are

```
alpha=E^2=4R^4S^4,
beta=D^2=(A0(mn)^3)^2,
gamma=C^2.
```

Primitivity and opposite parity give sum, positivity, distinctness and joint
coprimality. `E^2` is always 4-full (at 2 its valuation is `2+4t>=6`).
Since a square is 4-full exactly when its square root is powerful, the exact
completion criterion inside this family is

```
A0 is powerful and C is powerful.
```

There is no extra requirement that C itself be 4-full: that would confuse the
halved seed with the squared original output. Every powerful N has a
cube-square representation `N=f^3x^2` (even exponent `2k` goes into x; odd
exponent `2k+3` contributes one cube to f and k squares to x). Thus the exact
remaining Diophantine system is

```
0<m<n, m,n odd and coprime,
m^6+n^6=2 f^3 x^2,
m^12+6m^6 n^6+n^12=8 g^3 y^2.
```

The last two equations are respectively `A0=f^3x^2` and `C=g^3y^2`.
This is a new structural factorization `D=A0(mn)^3`, not a larger m5 seed
enumeration, and it makes no completeness claim outside the family.

### Exact output controls

For `(m,n)=(1,3)`, R,S=(14,13), `A0=5*73` and C=66977, so

```
alpha=2^6*7^4*13^4=4388797504,
beta=3^6*5^2*73^2=97121025,
gamma=66977^2=4485918529.
```

The identity and gcd/distinctness guards hold and alpha is 4-full, but beta
fails at 5,73 and gamma at 66977. The halved seed factors are
`a0=13^4`, `b0=2^4*7^4`, `d0=3^3*5*73`; they were also independently checked.

For `(m,n)=(1,7)`, R,S=(172,171), `A0=5^2*13*181`, and

```
alpha=2^10*3^8*19^4*43^4,
beta=5^4*7^6*13^2*181^2,
gamma=17^2*241^2*422321^2,
```

with `422321` prime. Again only alpha passes, exactly as the residual predicts.

## 2. P2: sixth-Gaussian/Pell norm construction

Define

```
Z=u^2+v^2, A=u^2-v^2,
K=u^2-4uv+v^2, L=u^2+4uv+v^2,
R=3u^2-v^2, S=u^2-3v^2.
```

Exact expansion of `(u+iv)^6=X+iY` gives

```
X=AKL=u^6-15u^4v^2+15u^2v^4-v^6,
Y=2uvRS=6u^5v-20u^3v^3+6uv^5,
X^2+Y^2=Z^6.
```

The Pell substitution `u=r+2v`, `r^2-3v^2=1` gives K=1 and L=2Z-1.
The recurrence `(r,v)->(2r+3v,r+2v)` preserves the Pell equation. On this
branch u,v are coprime and opposite parity, u>2v>0, and `X=AL,Y=2uvRS` are
positive.

The submitted primitive Gaussian-power argument is valid. If a rational odd
prime divides both coordinates, every Gaussian prime over it divides
`(u+iv)^6`, hence divides `u+iv`. Split-prime conjugate pairs or an inert prime
then force it to divide both u,v; the ramified prime 2 is excluded by parity.
Thus `gcd(X,Y)=1`. If a prime divides Z and one coordinate, the norm forces it
to divide the other, so `gcd(XY,Z)=1`. The explicit formulas also show X odd
and Y even, with `v_2(Y)=1+v_2(uv)`.

After interchanging X,Y if necessary so `M>m>0`, put

```
a=(M-m)^4, b=8XY Z^6, c=(M+m)^4.
```

The quartic identity gives a+b=c; a,c are fourth powers. The norm and
primitivity arguments give `gcd(a,b)=1`, and positivity/distinctness follow as
in the final derivation. Also

```
v_2(b)=3+v_2(Y)=4+v_2(uv)>=4.
```

For odd primes, `gcd(AL,uvRS)=1` and Z shares with neither, so no `Z^6` weight
can repair either product. Therefore the exact final residual is

```
AL is 4-full, and oddpart(uvRS) is 4-full.
```

This product form is essential. A prime can be split between displayed
factors, so requiring every polynomial factor separately to be 4-full would
be stronger than necessary. In particular `gcd(A,L)` can be 3. Exact
multiplicity controls from the audit include:

* Pell index 1: `v_3(A)=v_3(L)=1` (the total in AL is 2);
* index 4: valuations 2,1 (total 3);
* index 13: valuations 3,1 (total 4). Thus AL passes at 3 even though L alone
  has valuation 1;
* index 26: `v_3(u)=3` and `v_3(S)=1`, so `v_3(uvRS)=4`;
* index 27: `v_3(v)=3` and `v_3(R)=1`, again total 4.

When `3^k||u`, the formula `S=u^2-3v^2` has `v_3(S)=1`; similarly
`3^k||v` gives `v_3(R)=1`. The product criterion retains these weights
without any heuristic primitive-divisor claim. These are valuation controls
only, not assertions that the remaining cofactors are 4-full.

At the first Pell parameter `(r,v,u)=(2,1,4)`,

```
X=495=3^2*5*11, Y=4888=2^3*13*47, Z=17,
a=23^4*191^4=372430133805601,
b=2^6*3^2*5*11*13*17^6*47=467218371597120,
c=7^4*769^4=839648505402721.
```

The outer legs and all guards pass; b fails at 3 (exponent 2) and at
5,11,13,47 (exponent 1). The coordinate norm `17^6` is not an integer fourth
power because 6 is not divisible by 4. Hence this point is genuinely outside
the old fourth-Gaussian family. The transcript's earlier failed GP
`polirreducible` probe is not used as evidence.

## 3. P3: final coupled Jacobian and square-cover construction

### Coupled identity and valuations

Let `0<f<g` be coprime, opposite parity, with `f+g=S^2`, and set

```
T=g-f, H=f^2+6fg+g^2,
a=16fgS^4, b=T^4, c=H^2.
```

Independent expansion proves `a+b=c`. Also `H=2S^4-T^2`. The submitted gcd
proofs are correct: `gcd(fg,S)=gcd(T,fg)=gcd(T,S)=1`, hence `gcd(a,b)=1`;
even a and odd b are distinct.

Because `gcd(fg,S)=1` and S is odd,

```
v_2(a)=4+v_2(fg)>=4,
```

while odd-prime valuations in fg are unassisted and those in S are multiples
of four. Therefore `a` is 4-full exactly when `Odd4(fg)` holds. The leg b is
always 4-full, and c is 4-full exactly when H is powerful. This leaves exactly
`Odd4(fg)` plus `H` powerful on the stated f,g branch.

The final Jacobian interpretation also checks exactly. With A=fg,

```
(X,Z)=(S^2,ST) lies on Z^2=X^3-4AX,
H^2=A(2S)^4+T^4.
```

For `V^2=A U^4+1`, the forward/inverse maps are

```
X=2(V+1)/U^2, Z=4(V+1)/U^3,
U=2X/Z, V=(X^2+4A)/(X^2-4A).
```

Substitution of `(U,V)=(2S/T,H/T^2)` gives `(S^2,ST)`. On the near miss,
`(A,U,V)=(8,6/7,113/49)` maps to `(9,21)` and back exactly in rational
arithmetic. No rank, generator, or primitive-divisor hypothesis is used.

### The new square-cover second curve

The stronger condition H=F^2 gives

```
F^2+T^2=2S^4.
```

The submitted Pythagorean reparametrization was independently expanded. Let
m,n be positive, coprime and opposite parity, with

```
m^2+n^2=S^2,
T=m^2-2mn-n^2>0,
F=m^2+2mn-n^2,
f=n(m+n), g=m(m-n),
A=mn(m^2-n^2).
```

Then T>0 implies m>n, f,g satisfy all the hypotheses above, and
`fg=A, f+g=S^2, g-f=T, H=F^2`. The four factors `n,m+n,m,m-n` are pairwise
coprime; the last pair divides `2m,2n` and is odd. The resulting unconditional
polynomial identity is

```
16mn(m^2-n^2)(m^2+n^2)^2 + T^4 = F^4.
```

So the exact remaining condition in this square-cover branch is precisely

```
Odd4(A)=Odd4(mn(m^2-n^2)),
```

with the displayed coprimality, parity, Pythagorean and positivity guards.
Then b=T^4 and c=F^4 are automatically 4-full and the other guards follow.
This second equation and primitive parametrization are materially new
structure, not just larger m6 coefficient or point bounds.

The initial P3 draft (before its final submission) merely wrote `V=m^2n^3`
for a powerful square root and reused an old near miss; that draft was
correctly rejected as a renamed old filter. The final square-cover bridge
above does not rely on that draft and must be judged separately.

### Fully factored controls

For f=1,g=8,S=3,

```
a=2^7*3^4=10368, b=7^4=2401, c=113^2=12769.
```

Both summands pass and are coprime/distinct; only c fails, at exponent 2.
Dropping 16 gives `648+2401=3049 != 12769`. For f=1,g=3,S=2, the polynomial
identity gives `768+16=784` but `gcd(a,b)=16`, catching the parity/gcd defect.

For m=35,n=12,S=37, T=241 and F=1921. Also
`A=2^2*3*5*7*23*47`, and

```
a=2^6*3*5*7*23*37^4*47=13614505235520,
b=241^4=3373402561,
c=17^4*113^4=13617878638081.
```

The outer legs b,c pass and gcd/distinctness hold; a fails at 3,5,7,23,47.
This exactly isolates `Odd4(A)` and was independently fully factored.

## 4. Remaining obligations and NOT_RUN items

1. P1: solve the two displayed cube-square equations, then factor the actual
   `(E^2,D^2,C^2)` output. Do not substitute the halved seed as the target.
2. P2: find a Pell-sequence parameter satisfying the exact product condition.
   Preserve all shared valuations and original sign/order/gcd guards.
3. P3: find a square-cover parameter with `Odd4(A)`. The earlier mixed
   powerful-representation draft is not evidence of novelty; the new second
   curve is the retained mechanism.
4. Raw transfer pairs with nonsquare ab remain outside integer primitive
   Pythagorean translation, but their raw squared output must not be dismissed.
5. No candidate survived. Radical/quality acceptance checks and an Erdos939Sums
   nonemptiness proof are **NOT_RUN**. Fifth/seventh Gaussian branches are
   **NOT_INSPECTED** beyond the failed exploratory command. Earlier draft
   recurrences are **NOT_REVIEWED as final claims**.

Reproduction from this member root:

```
python3 independent_controls.py
python3 route_audit.py
sha256sum -c independent-controls.sha256
```

Actual final and replay logs, source hashes, development failures, and the
review diff are retained beside this note. No claim rests on board prose or
on an unexecuted primary summary.
