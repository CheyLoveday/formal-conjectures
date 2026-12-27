# Independent derivation: conditional reverse-fiber bound

## Scope and independence record

This record was written before inspecting any primary member artifact for attempt
`um-30a132a17e3e51f24d4dbe8910e84a3447a5ecc6b764a56d933192ce677c48bf`.
The mathematical inputs used were the three documents named in the task and the
accepted chain source `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`.
Entropies below are normalized by `log M` only when an `o(1)` appears; the
recovery identities are exact at each finite stage.

I prove the target on the full maximizing Davis chain (in particular, after its
forced saturation `h=alpha`, `q=2`, `y=h`). This is not a claim to prove a
stronger below-cubic assertion after deleting any of those conclusions.

## 1. Recoveries and exact entropy identities

Let `D=d(C)`, `X=P_u(A)`, `Y=X+cD` with `c != 0`, and `Z_r=P_r(A)`.
The following maps are used.

1. Given `(X,Y)`, recover `D=(Y-X)/c`; conversely `(X,D)` gives `Y`. Given `Y`,
   the variables `X` and `D` therefore determine one another. Hence
   `H(X,Y)=H(X,D)` and `b_u:=H(X|Y)=H(D|Y)`.
2. Given `(A,Y)`, recover `X`, then `D`. Direction uniqueness recovers the line
   `C` from `D`. The two joining parameters `s != v` recover `B` from
   `P_s(B)=P_s(A)` and `P_v(B)=P_v(C)`. Thus `H(A,Y)=H(A,B,C)`.
3. For `r != u`, `(Z_r,X)` recovers `A` by two projections. Conversely `A`
   determines `(Z_r,X)`. Combining this with the first recovery shows that,
   given `(Z_r,Y)`, the variables `A`, `X`, and `D` determine one another.
   Consequently
   `w_r:=H(A|Z_r,Y)=H(X|Z_r,Y)=H(D|Z_r,Y)`.

Writing `b_r=H(Z_r|Y)`, chain rule and the third recovery give the exact
identities

```
a_y := H(A|Y) = b_r + w_r,                 (1)
I(Z_r;D|Y) = H(D|Y)-H(D|Z_r,Y) = b_u-w_r.  (2)
```

Thus the two formulations in the target are exactly equivalent, including the
error term. Conditioning also gives `0 <= w_r <= b_u`, but this elementary
bound alone is insufficient.

## 2. What the complete maximizing chain supplies

Take the selected maximizing subsequence in Davis's argument. The outer
projection caps give `H(P_t(A)) <= 1+o(1)` uniformly for available `t`, and
`H(D)=h+o(1)` by uniformity of `C` and direction uniqueness. The three-line
sampling law gives

```
H(A,B,C)=3h-x_s-x_v+o(1).
```

Conditional independence in that sampling law yields the accepted identity
`H(X|D)=q-x_v+o(1)`, hence `H(X,D)=h+q-x_v+o(1)`.

The quantity `q` is the supremum over all moving available triples, not merely
the value at the displayed triple. On the selected subsequence, every other
available triple has `Q <= q+o(1)`. For the first cut put
`Z=P_s(B)+lambda d(C)` and `z=H(Z)`. Direction uniqueness recovers `C` from
`(B,Z)`, so `H(B|Z)=2h-x_v-z+o(1)`. Applying the outer entropy projection
inequality (2) of `strict.md`, with exponent `gamma>h`, along the moving
parameters in that cut gives

```
2h-1-z <= gamma(q-z)+o(1).
```

Letting `gamma` decrease to `h` yields the first cut

```
H(Z) <= z_0+o(1),    z_0=(h*q-2h+1)/(h-1).  (3)
```

For available `r` outside `{s,u}`, put
`lambda=c(r-s)/(r-u)`. The second-cut linear identity expresses `Y` using
`Z_r` and this `Z`, so (3) and the outer cap on `Z_r` give the joint cap

```
H(Y,Z_r) <= 1+z_0+o(1).                     (4)
```

For the lower cut on `y=H(Y)`, recovery 2 and chain rule give

```
a_y <= x_u+H(A,B|X,P_v(B))
    = x_u+2h-x_s-q+o(1).
```

Since `a_y=3h-x_s-x_v-y+o(1)`, this is
`y >= h+q-x_u-x_v+o(1) >= h-rho+o(1)`, where `rho=2-q >= 0`.
In the reverse direction, the second application of the outer entropy
projection inequality and (4) give, after again letting `gamma` decrease to
`h`,

```
3h-2-y <= a_y+o(1) <= h(1+z_0-y)+o(1).
```

Substitution of (3) therefore gives

```
h-rho <= y+o(1)
      <= h-F(h)/(h-1)^2-h^2*rho/(h-1)^2+o(1),
F(h)=h^3-4h+2.
```

On `1<h<=2`, `h^2/(h-1)^2>1`; on `h>=alpha`, `F(h)>=0` (there `F'(h)=3h^2-4>0`).
As `rho>=0`, the last display forces `F(h)=0`, `rho=0`, and `y=h+o(1)`.
Thus the complete maximizing chain gives

```
h=alpha,  q=2,  y=h+o(1),                   (5)
```

where `alpha^3-4 alpha+2=0` and `1<alpha<2`. Since `q=2` and
`Q <= H(X)+H(P_v(B)) <= x_u+x_v <= 2+o(1)`, the maximizing value also gives
`x_u=x_v=1+o(1)`. At saturation (3)--(5) yield

```
z_0=1/(h-1),  b_r <= b+o(1),
b := 1+z_0-y = 1+1/(h-1)-h.                 (6)
```

It is important not to stop with the inequality `3h-2-y <= a_y`: at saturation
both sides of the last projection application are equal. More explicitly,

```
2h-2+o(1) = 3h-2-y <= a_y
           <= h(1+z_0-y)+o(1) = h*b+o(1).
```

The cubic implies `h*b=2h-2` (checked algebraically in section 5), so
`a_y=2h-2+o(1)`; equivalently `x_s=1+o(1)`. Also

```
b_u=H(X,Y)-H(Y)=H(X,D)-H(Y)
    =(h+1)-h+o(1)=1+o(1).                    (7)
```

## 3. Reverse-fiber conclusion

Substitute (1), (6), and `a_y=2h-2+o(1)`:

```
w_r = a_y-b_r >= a_y-b+o(1)
    = 2h-2-(1+1/(h-1)-h)+o(1)
    = (1-1/h)a_y+o(1).                       (8)
```

The last equality uses `b=a_y/h+o(1)`. Equivalently, by (2),

```
I(Z_r;D|Y) <= b_u-(1-1/h)a_y+o(1).
```

This uses q-maximality and the full chain; no data-processing inequality for
conditioning on `Y` is asserted.

## 4. Moving-height quantifier

For each fixed available `r != s,u`, (4) is the second-cut estimate. It remains
valid for moving available parameters because the q-supremum bound applies to
every available moving triple on the selected subsequence and all the
coefficients are boundedly many field operations in small parameters. The
outer cap (3) in `strict.md` is also uniform in height.

Consequently (8) is uniform for all available `r` outside `{s,u}` in the same
smaller-height range as `strict.md` (7): choose `T' -> infinity` with
`log T'=o(log T)`. If a fixed positive defect occurred for some choice of such
`r` on a subsequence, choosing a worst offending parameter would produce a
moving available parameter violating the uniform joint cap (4), a
contradiction. The endpoints `r=s,u` are not included in the original second
cut and must not be silently added to the quantifier.

## 5. Algebraic endpoint check

At `h=alpha`,

```
h*b = h + h/(h-1) - h^2.
```

Therefore `(h-1)(h*b-(2h-2)) = -(h^3-4h+2)=0`. Since `h != 1`,
`h*b=2h-2=a_y`, and hence `b=(1/h)a_y`. Also
`(1-1/h)a_y=2(h-1)^2/h`. These are exact identities at the endpoint, not
additional entropy assumptions.

## 6. Boundary of the result

This proof closes the conditional reverse-fiber target **with the full forced
saturation and original smaller-height exceptions**. It does not assert the
same inequality from the local recoveries alone, nor for an arbitrary
pre-saturation scalar cut assignment. The low-`b_u` graph family in the round-3
document remains only an adverse control: it violates generic outer projection
caps and does not model the available-q supremum or moving-height uniformity.
Likewise an XOR example can refute a proposed data-processing shortcut but is
not a full-premise counterexample to (8).

As a quantifier control, the excluded parameter `r=u` genuinely cannot be
added. Since `(X,Y)` and `(X,D)` determine one another,

```
w_u=H(A|X,D)=(3h-2)-(h+1)+o(1)=2h-3+o(1),
```

whereas `R-w_u=(2-h)/h>0` at `h=alpha`. This is not a counterexample to the
stated target; it shows why its exclusion of `u` is essential. The proof above
uses Davis's original range `r not in {s,u}` and makes no separate claim at
`r=s`.
