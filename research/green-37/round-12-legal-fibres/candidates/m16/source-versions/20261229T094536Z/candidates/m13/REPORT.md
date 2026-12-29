# Round-12 m13: exact full-`J` oracle and hostile controls

## Status and non-claim

Implemented and replayed an exact finite oracle on direction-unique rational
graphs and the genuine sampled three-line legal chain. It cross-checks direct
sampling against legal middle-line completion, retains both middle-degree bins
and genuine posterior masses, and certifies the exact collision/counting
identities with rational arithmetic and prime-log interval enclosures.

**No uniform joint cap, strict asymptotic slack, full-premise adverse sequence,
or other bankable Green-37 outcome is claimed.** The oracle controls are finite.
The separate matched-pencil kernel family in Section 7 is asymptotic only by
exact symbolic formulas, not by finite trends. No graph or family here is shown
to satisfy `Sat(h)`, the growing-height outer caps, fresh global `q`-maximality,
or any uniform asymptotic error bound required by the target.

Attempt: `um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde`.
The frozen Round-12 campaign statement has SHA-256
`c2a2e81ee6ad26de5c3a14a4a88d737f15f55b45c437f1835b4838239dd600cd`.
The brief, all named Round-11 files and the mandatory correction notice were
read in full. Actual source hashes are in `source_hashes.json`.

## 1. Exact source object and two enumerations

Let `G` be a finite set of lines `(a,d)` in a rational vector space, with
pairwise distinct directions, and let `P_t(a,d)=a+t d`. Fix `s!=v`, `u!=s`,
`c!=0`, and `r notin {s,u}`. The genuine sampler is:

1. choose `B` uniformly from `G`;
2. choose `A` uniformly from the `P_s(B)` fibre;
3. independently choose `C` uniformly from the `P_v(B)` fibre.

For `U=P_s(A)=P_s(B)` and `V=P_v(B)=P_v(C)`, every legal walk
`xi=(A,B,C)` has exact mass

```
w_xi = 1/(N deg_s(U) deg_v(V)),    N=|G|.
```

The oracle also uses

```
D=d(C), X=P_u(A), Y=X+cD, Z=P_r(A),
W=U+lambda D, lambda=c(r-s)/(r-u), O=(Z,Y),
J(xi)=(floor(log2 deg_s(U)), floor(log2 deg_v(V))).
```

`enumerate_direct()` implements the sampler literally.
`enumerate_completion()` instead enumerates every outer pair `(A,C)`, forms
`(U,V)=(P_s(A),P_v(C))`, and retains the pair exactly when the unique ambient
middle line `B(U,V)` belongs to `G`. Since `s!=v`, two projections determine
`B`; direction uniqueness determines `C` from `D`. The two enumerations must
return the same triples and every same observable field. This is an exact
legal-middle support check, not an output-only graph substitution.

All masses are stored as integers over a common denominator `DEN`. The
independent replay in `independent_check.py` deliberately does not import the
oracle and uses only the literal scalar sampler.

## 2. Exact predicates and guards

For an output fibre `o` and a full-`J` cell `(o,j)`, the oracle computes

```
T   = sum_o max_{xi in o} w_xi
    = (1/N) sum_o 1/min_{xi in o}(deg_s(U_xi) deg_v(V_xi)),
TJ  = sum_{o,j} max_{xi in (o,j)} w_xi,
EC  = sum_o (sum_{xi in o} w_xi^2)/(sum_{xi in o} w_xi),
E[1/L] = sum_{o,j} Pr(o,j)/L_{o,j}.
```

It checks exactly, with `B=1+floor(log2 N)`,

```
T^2 <= EC <= T,
T <= TJ <= B^2 T,
(1/4) E[1/L] <= TJ <= 4 E[1/L].
```

The minimum in the first formula is essential: maximum genuine mass is the
reciprocal of the **minimum** middle-degree product.

Within one full-`J` cell, the corrected posterior bracket is checked by exact
integer inequalities:

```
L_{o,j} pi_{o,j}(xi) in (1/4,4).
```

Thus the within-cell divergence `D_J` satisfies `0 <= D_J < 2` bits; the older
`[1/2,2]` bracket is not used. The oracle also checks the exact full-`J` loss
identity

```
E log n_{Z,J_s} - E log L
  = I(A; W,J_v | Z,J_s) - E D_J,
```

where `n_{z,j_s}` counts lines in the `P_r=z` pencil whose `s`-degree lies in
bin `j_s`.

Entropies are exact rational linear combinations of natural prime logarithms.
If `H` denotes natural-log entropy, the implemented counting sandwich is

```
E log L - 2 log 2 <= H(Xi|O) <= E log L + H(J|O),
H(Xi|O) = H(Xi|O,J) + H(J|O).
```

Equivalently, in bits, the constant is `2`, not a normalized `M`-exponent.
Required signs are certified by rational interval enclosures; exact zero is
detected from prime-log coefficients. The oracle checks the corrected identities

```
J_info + K = H(W) - H(D|U),
I(Z;Y) = K + H(Y) - H(W),
I(Z;U|W) = H(Z) + H(U) - H(A) - K.
```

All certificates are **unnormalized**. Floating bit values are diagnostics
only. No finite value is divided by `log M` and promoted to a `Sat(h)` exponent.

### Interval contract

For `1<=y<=2`, put `z=(y-1)/(y+1) in [0,1/3]`. The code uses

```
log y = 2 sum_{i>=0} z^(2i+1)/(2i+1)
```

and bounds the tail after `n` terms by

```
2 z^(2n+1)/((2n+1)(1-z^2)).
```

A positive rational is reduced to `2^k y` with `y in [1,2)`, and `log 2` uses
the same series. All endpoints are rational. Prime-log equality uses exact
factorization and unique factorization, not floating equality.

## 3. Hostile controls and complete finite coverage

| control | genuine walks | outputs | full-`J` cells | exact principal results |
|---|---:|---:|---:|---|
| six-line rational | 14 | 13 | 13 | `T=TJ=17/18`, `EC=14/15`; hostile max-product formula `11/12` |
| nine-line rational | 32 | 29 | 31 | `T=97/108 < TJ=53/54`, `EC=13/15`; two multi-bin outputs and one nonuniform full-`J` cell |
| 25-line rational | 211 | 208 | 211 | `T=74/75 < TJ=1`, `EC=2347/2400`; hostile max-product formula `19/20` |
| same 25 lines scaled by `1/2` | 211 | 208 | 211 | all masses and statistics unchanged; exhaustive multi-height pair audit |
| six-line vector rational control | 11 | -- | -- | dimension two; direct/completion and all applicable recoveries pass |

The scaled 25-line audit covers every one of its `22,155` unordered distinct
walk pairs at every slope in `{3,-1,1/2,5/7}`: **88,620** pair/slope
comparisons. It compares actual output equality with the literal unique-slope
formula `r=(a'-a)/(d-d')`, checks `W` equality on collisions, and checks that
colliding walks share none of `A,B,C`. The roster heights are
`[3,1,2,7]`.

The nine-line witness came from a seeded development search, but that search is
not evidence of coverage. The final hard-coded witness is exhaustively replayed
on all 32 walks. See `DEVELOPMENT.md`.

## 4. Analytical 25-line polarity construction

For a nonzero rational `lambda`, scale both coordinates of every line by
`lambda`. It suffices to describe the unscaled graph `G`:

```
{(0,0), (-3,1), (-6,2), (-12,4)}
union {(-3,d): 100<=d<=104}
union {(-6,d): 200<=d<=210}
union {(-12,400), (-12,401)}
union {(100,-108), (200,-208), (300,-308)}.
```

Use `s=0,v=1,u=2,r=3,c=1`. Directions are distinct. The first four lines are
exactly the `P_3=0` fibre: every additional line has nonzero `a+3d`.

Because `c=r-u=1`, for a legal walk with `Z=P_3(A)=0`,

```
Y = P_2(A)+d(C) = d(C)-d(A).
```

Thus `Y=0` iff `d(C)=d(A)`, hence `C=A` by direction uniqueness. The `(U,V)`
middle recovery then forces `B=A`. Therefore `O_3=(0,0)` has exactly the four
diagonal walks on the first four lines, with no additional legal completion.

Their degree pairs, genuine masses, and bins are exactly

| line `(a,d)` | `(deg_s,deg_v)` | mass | `J` |
|---|---|---|---|
| `(0,0)` | `(1,1)` | `1/25` | `(0,0)` |
| `(-3,1)` | `(6,1)` | `1/150` | `(2,0)` |
| `(-6,2)` | `(12,1)` | `1/300` | `(3,0)` |
| `(-12,4)` | `(3,4)` | `1/300` | `(1,2)` |

The output mass is `4/75`, so the genuine posterior is

```
(3/4, 1/8, 1/16, 1/16).
```

Its collision probability is

```
C = 9/16 + 1/64 + 2/256 = 75/128 > 1/2.
```

Its natural-log entropy is exactly

```
H = (19/8) log 2 - (3/4) log 3.
```

Consequently

```
H - log 2 = (11 log 2 - 6 log 3)/8 > 0,
```

because `2^11=2048>729=3^6`. Thus `H>1` bit while `C>1/2`. The four walks occupy
four distinct full-`J` cells, each a singleton. This single exact output
falsifies the finite shortcuts "large Shannon entropy implies small collision"
and "singleton full-`J` cells determine the unconditioned posterior".
Globally on this graph, `T=74/75<TJ=1`, also falsifying the reversed polarity
`TJ<=T`. Rational coordinate scaling preserves every value.

This is a proved finite geometric control, **not** a `Sat(h)` realization and
not an adverse asymptotic sequence.

## 5. Round-11 max-product discrepancy found by the hostile audit

The genuine-mass definition gives

```
max_{xi in o} w_xi = 1/(N min_{xi in o}(deg_s deg_v)).
```

On the six-line genuine rational chain, direct enumeration gives `T_3=17/18`;
the minimum-product formula agrees, while a maximum-product formula gives
`11/12`. At output `Z=W=9`, the two legal walks have degree products `2,3` and
masses `1/12,1/18`, posterior atoms `3/5,2/5`, and the same bin `J=(1,0)`.

Accordingly, the maximum-product display in Round-11 m11
`G1_legal_transversal.md` Lemma 4 (line 107) and the corresponding
`best = max(...)` in `g1_exact.py` (line 140) are false on this genuine chain.
Round-11 m8's minimum-product display is the correct one. The 25-line control
independently gives direct `T=74/75` versus max-product `19/20`.

This is a source-code/formula audit only. No Round-11 byte was edited, and the
finding is not represented as a Green-37 asymptotic outcome.

## 6. Exact diagonal legal-fibre identity

A useful exact corollary of the Round-11 legal-fibre formula applies whenever
`c=r-u`. For any line `A` with `P_r(A)=z`,

```
D^A_y = (z-P_u(A))/(r-u) = d(A).
```

Direction uniqueness gives `C=A`; then `(U,V)=(P_s(A),P_v(A))` forces `B=A`,
which is legal. Conversely every diagonal walk `(A,A,A)` has `Y=Z=P_r(A)`.
Therefore, on every finite direction-unique rational graph (in any dimension),

```
L(z,z) = {(A,A,A): A in G, P_r(A)=z},
Pr(O=(z,z)) = sum_{A:P_r(A)=z} 1/(N deg_s(P_s(A)) deg_v(P_v(A))),
L_{(z,z),J} = #{A:P_r(A)=z and J(A)=J}.
```

On the entire genuine chain, `Y=Z` iff `A=B=C`. Thus, when `c=r-u`, diagonal
outputs require **no additional legal-middle loss**: their full-`J` fibres and
genuine weights are exactly the outer-pencil degree data. Off-diagonal outputs,
and all outputs when `c!=r-u`, remain outside this simplification.

The oracle checks this identity on every applicable output, including masses,
bins, and the event equivalence. It verified 62 diagonal outputs and 71
diagonal walks: six-line `(5 outputs, mass 1/2)`, nine-line `(7, 41/108)`,
25-line and scaled 25-line `(22 each, 9/50)`, and vector `(6, 17/24)`. The
separate literal sampler independently verifies the six- and 25-line formulas.
The kernel family is a negative control: there `c=2` but `r-u=-2`, so the
identity is inapplicable.

For fixed `c=r-u`, let `D={o:z=y}`. Since `D` is determined by `O`, the
reverse entropy splits exactly as

```
H(Xi|O) = sum_{o in D} Pr(o) H(Xi|O=o)
        + sum_{o notin D} Pr(o) H(Xi|O=o).
```

The first sum is now outer-pencil data. The strictly remaining obligation is
the asymptotic mass/entropy of `D` together with the second, off-diagonal sum
(and the other parameter choices `c!=r-u`). This obligation is nonredundant on
the original finite source class: the independent nine-line replay has an
off-diagonal cell at `(Z,Y)=(10,15)`, `J=(1,1)`, with masses `1/54,1/36` and
posterior `(3/5,2/5)`. It also has `A=(1,3)`, `C=(-1,12)` giving an occurring
output `(10,19)` while the required middle `(U,V)=(1,11)` is absent; that outer
pair has zero legal-walk mass. Thus off-diagonal legal-middle support cannot be
discarded.

This is the candidate sharp reconstruction offered for lead judgment under
outcome 5: an exactly solved diagonal regime and a narrower, witnessed
off-diagonal obligation. It is not a uniform cap or adverse sequence, and no
acceptance or promotion is claimed by the member.

## 7. Recovery, adverse, and validity controls

The oracle checks, on every walk in each encoded control:

- `(U,O)` and `(D,O)` recover the full legal walk;
- `(A,Y)` recovers the full legal walk;
- `(U,W)` recovers `(B,C)`;
- `(Z,W)` and `(Z,Y)` are exact affine recodings;
- `(W,Y)` recovers `Z`, and at a second slope `(S,Y)` recovers `T`;
- the scalar shift sign `d(A_tau)=d(A)-tau/(r-s)` and projection signs;
- no shifted-line membership is asserted;
- no two walks collide at two distinct roster slopes;
- common `A`, `B`, or `C` is excluded inside an output fibre.

The six- and nine-line controls also contain outer `(A,C)` pairs with an
occurring legal output but no middle line in `G`. These pairs receive zero walk
mass and falsify only the proposed outer-membership-sufficiency lemma.

`independent_check.py` is a separate literal implementation, not a fresh-model
referee. It accepts unscaled and rationally scaled valid certificates and
rejects deliberate tampering with the max-product claim, collision value,
entropy proof, and middle-support witness. `verify_artifacts.py` checks strict
UTF-8/JSON, exact known answers, complete pair counts, source hashes, and those
rejection statuses.

### Round-12 kernel countercontrol replay

Board `d12/f2` (`m15`) supplied a matched-pencil perturbation intended to block
the inference "vanishing `K_r` plus a positive `z-a` gap forces eventual pencil
singularity". I read that construction, re-derived it in `kernel_replay.py`,
and replayed five cases without importing or executing the `m15` checker. The
cases contain 2,560 genuine walks in total. SymPy exact rank gives full column
rank and zero nullity in every case; the modified line in each group supplies a
distinct singleton `P_1` row, which is also the universal rank argument.

The replay checks genuine masses, singleton full-`J` outputs, `T=TJ=EC=1`, all
applicable recoveries, and the exact prime-log identities

```
H(Z)=log n+log(k)/n,       K=log(k)/n>0,
I(U;W)=log k,              z-a=I(U;W)=log k,
H(U|Z,W)=0.
```

At `(k,m,m')=(2,4,8)`, `n=32`, `N=64`, and `log N=6 log 2`, so exactly
`K/log N=1/192` and `(z-a)/log N=1/6`. For the symbolic family
`k=j,m=j^2,m'=j^3`, one has `n=j^5`, `N=j^6`, hence
`K/log N=1/(6j^5)->0` while `(z-a)/log N=1/6` and the kernel remains zero for
every `j`. These limits follow from the displayed exact formulas, not from a
finite trend.

The family has injective `P_2`, zero reverse residual, no growing outer roster,
and no fresh global `q` or `Sat(h)` realization. It is therefore only a hostile
control for the singularity inference and for unguarded near-kernel lemmas, not
a full-premise adverse sequence or a cap proof. Exact outputs are in
`kernel_replay.json` and `kernel_replay.out`.

## 8. Replay commands and artifacts

Authoritative replay from this directory:

```bash
bash run_all.sh
```

It runs:

```bash
python3 -B oracle.py > oracle_six_line.json
python3 -B controls.py > controls.out
python3 -B independent_check.py > independent_check.out
python3 -B kernel_replay.py > kernel_replay.out
python3 -B verify_artifacts.py > verify_artifacts.out
sha256sum -c SHA256SUMS
```

Final generated statuses are in `verification.json`, `verify_artifacts.out`,
and `SHA256SUMS`. Principal files:

- `oracle.py`: exact vector/rational engine, full-`J` statistics, recoveries,
  prime-log expressions and rigorous intervals;
- `controls.py`, `controls.json`, `controls.out`: deterministic hostile suite;
- `independent_check.py`, `independent_check.json`, `independent_check.out`:
  separate literal sampler and tamper controls;
- `kernel_replay.py`, `kernel_replay.json`, `kernel_replay.out`: exact rank and
  prime-log replay of the Round-12 matched-pencil countercontrol;
- `verify_artifacts.py`, `verification.json`, `source_hashes.json`: finite
  predicate/coverage and custody checks;
- `DEVELOPMENT.md`: failed development checks and repairs;
- `SHA256SUMS`: artifact hashes.

## 9. What remains unproved

No control here verifies the growing rational-height roster, bounded
exceptions, outer caps, fresh global `q`-maximality, all `Sat(h)` scalar
constraints, or a uniform `o(log M)` error. No exact full-premise adverse
sequence was constructed. No new uniform geometric inequality was proved. The
candidate diagonal reconstruction does not estimate the diagonal event's
asymptotic mass or bound the off-diagonal sum, so it does not close the target.

The remaining implication is still the frozen one: on the original extremal
source, outer caps + moving heights + fresh global `q`-maximality must imply

```
E log L_{O_r,J} >= R(h) log M + o(log M),
R(h)=2(h-1)^2/h,
```

uniformly, or an exact full-premise adverse sequence must be produced. This
oracle can falsify proposed finite predicates and replay exact legal weights;
it does not supply that asymptotic bridge. No Lean build, repository-wide test
suite, independent shadow-model review, canonical edit, normalization,
admission, release, or public submission was performed.
