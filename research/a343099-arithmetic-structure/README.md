# Arithmetic structure of the exceptional set — checked sketch and Lean

## Status

This continues A343099 with **new, reproducible finite arithmetic and a checked
binary-norm/root-type bridge**. The classification theorem itself already has a
separately replayed prime-mass proof. The additions here do not duplicate it,
do not import OMA, and do not introduce class-number or principal-genus premises.

No new `axiom`, `sorry`, `admit`, `unsafe` declaration or `native_decide` occurs.
The finite arithmetic uses `decide` and `decide +kernel`; this does not make a
global Gauss or class-group correspondence true by computation.

## Mathematical content

For a squarefree $n>3$ with $n\equiv3\pmod8$, positive unordered three-square
types split into strictly distinct and exactly-two-equal types. Their
signed/ordered representation weights are 48 and 24 respectively.

In the main-tree vocabulary already present in `DiagCount`:
- $D=(\operatorname{Dset}n).card$ indexes primitive all-distinct increasing types;
- $B_{\rm prim}=(\operatorname{Rset}n).card$ indexes primitive positive
  solutions of $2a^2+b^2=n$.

The already-proved diagonal count gives
$r_3(n)=24(2D+B_{\rm prim})$ wherever there is no distinct type. The existing
bad-definitional interface uses the same repeated-coordinate primitive orbits,
not an extra field-class-number assumption.

For the classical read of Gauss/genus theory, the additional statement is
carefully restricted to the same range. If `h` is the proper primitive binary
form class number of the fundamental discriminant $-n$ and $g=2^{\omega(n)-1}$,

$$
h=2R+B_{\rm prim}=g\,p(-n),\qquad
B_{\rm prim}=\frac12\prod_{p\mid n}\left(1+\left(\frac{-2}{p}\right)\right).
$$

Outside an adjusted primitive variant, this is **not** the universal statement
$B=2^{\omega(n)-1}$. Maximum $B$ requires every prime divisor to be $1$ or
$3\bmod8$. The minimal-genus number alone is not the criterion for exceptions:
for $35$ we have $h(-35)=g=2$ yet $1^2+3^2+5^2$ is the sole strictly distinct
positive type. At $59$, by contrast, with signs and ordering separated,
the two positive root types are $(1,3,7)$ and $(3,5,5)$, and $h(-59)=3$.
Thus there is *one all-distinct* and one repeated type. The associated form
class group is $C_3$; 627 has $(C_2)^2$.

**Classical scope warning:** that general representation/form-class connection,
principal-genus/duplication theory, and subsequent exponent-two interpretation
are not claimed as new Lean theorems here. `hPrim` is not silently identified
with an order ideal class number. The new Lean files check root/primitive types,
finite data, and the binary-normalized mapping. The larger class-field bridge
remains a separate mathematical task if desired.

## New Lean modules and boundaries

### `verification/gauss/ExceptionBTypes.lean` (independent member, replayed here)

Provides definitional `Rset`/`repeatedCoordSolutions` equivalence,
`h=2D+Bprim` at the listed exceptions above $3$, the bad repeated-orbit count,
finite counts at all twelve such exceptions, $Rset_{27}$ and $Rset_{99}$, and
the finite 35 control. The only nonfatal warning concerns an unused `hn3` in
the finite table assembly. Coordinator replay passed in 15.18 s.

### `verification/gauss/ExceptionalArithmetic.lean`

Defines the finite, nondecreasing positive `rootTypes`, `distinctRootTypes`,
`repeatedTypes`, and their primitive variants. It checks all thirteen
exceptions' absence of positive all-distinct types, complete examples at
3,27,99,627, the raw/primitive distinctions, and $h(35)=2$ and $h(59)=3$.

This deliberately discriminates the root triples `(3,3,3)` at 27 and `(3,3,9)`
at 99 from primitive form classes. It does not call total representation counts
primitive class counts. The table uses explicit coefficients in `[1,25]`, which
suffices for these exceptional values and for 59. No claim is made that lists
obtained in this finite box count all representations at arbitrary input.

### `verification/gauss/CoprimeDistinct.lean`

Proves the correctly scoped inequality $a\ne b$ from an Rset witness when
$3<n$. The need for this guard is mathematical: at $n=3$, coprimality does not
exclude $a=b=1$, and $2a^2+b^2=3$. Root classes called exactly-two-equal exclude
that special all-equal type.

### `verification/gauss/PrimitiveRight.lean` and `RepeatedTypeBridge.lean`

Gives the normalized membership characterizations on either orientation and
the primitive-to-Rset mapping. Above $3$ and at most 627 (the small table's
bound), an Rset solution `(a,b)` maps as appropriate to `(a,a,b)` or `(b,a,a)`.
The actual source invokes `primitive_left_iff` and `primitive_right_iff`,
never an untyped repeated-type count. The witnesses and return coprimality are
kept in each orientation; `Nat.coprime_comm` is used when required.

For the 59 norm witness, $(5,3)$ gives $2\cdot5^2+3^2=59$. Independently,
the positive root triple $(3,5,5)$ gives $9+25+25=59$. This complies with the
existing `2*a^2+b^2` convention; these are not claims about every root type.

### Its branch-free descriptive interpretation

At all thirteen listed exceptions, a complete finite enumeration checks that
no all-distinct positive type exists. At 27, the primitive repeated count is 1,
while $(3,3,3)$ is an imprimitive all-equal triple; at 99 the primitive and
total repeated counts are 2 and 3 respectively. $r_3(3)=8$ is not a special case
of the ordinary squarefree $n>3$ orbit calculation. The order/form class count at
$-27=3^2(-3)$ and $-99=3^2(-11)$ belongs to conductor-three orders, not to the
corresponding maximal-order fields.

## Reproduction and receipts

The package was registered in `verification/build_native_additions.py` and
replayed in its actual separate native/main configuration:

```
python3 verification/build_native_additions.py
```

- Exit status **0**.
- Elapsed time **13:41.08 seconds**.
- Maximum resident set size **7,552,692 KiB**.
- **836 axiom reports, zero nonstandard reports**.
- Zero `sorryAx`, `ofReduceBool`, `native_decide`, Lean errors, or failed modules.

The full receipt is `checks/full-replay-final.log`; its timings are
`checks/full-replay-final.time`. Focused declarations and axiom outputs are in
`checks/bridge-twentyfirst.log`, `checks/exceptional-olean.log`,
`checks/primitive-right.log`, `checks/coprime-distinct.log`, and
`checks/member-final-replay.log`. JSON/prose summarizes only what the replay
actually prints. The older member `build.log` showing its two option-wrapper
failures remains in `smxabdsd3`; the checked repair moves the options to the
file header without changing any numerical theorem.

All five modules are registered after `Card5Seed` and before `DiagCount` in
the main lane. No OMA registered namespace, foreign .olean, or updated proof
solution dependency is pulled into them. No large-field class group
automorphism or genus-principal-genus construction is smuggled in as a premise.

## Integrated replay after merging the later public proof work

The present combined branch preserves both the earlier prime-mass/publication
work and the five primitive/root modules. Index regeneration gives **358 files
and 3,118 declaration sites**, 1,460 of them in `verification`, still with zero
axiom declaration sites.

At that integration point, the registered replay again exited 0: **11:36.44
seconds**, maximum RSS **8,581,124 KiB**, **836 axiom reports, zero nonstandard
reports**, and no `sorryAx`, `ofReduceBool`, `native_decide`, Lean errors or
failed modules. The merged-tree log is `checks/integrated-replay.log`, with
`checks/integrated-replay.time`. The original 8c09ec66 receipt was not edited.
