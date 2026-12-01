# CLASSNUM-EST-05 — source-qualified obstruction

## Outcome

No class-number/exceptional-zero supply for the frozen moving-point sign was
obtained.  The selected published effective route does not reach the point where
the native Pintz argument evaluates `Lreal`.  There is, in addition, an exact
interval mismatch, now proved in Lean on the actual `LargeBad` domain.  This is a
source-specific obstruction, not a claim that the frozen proposition is false or
mathematically impossible by every method.

Only one primary mathematical source was used:
A.-S. Elsenhans, J. Klüners, F. Nicolae, *Imaginary quadratic number fields with
class groups of small exponent*, arXiv:1803.02056v1, p. 3, Lemmas 2–4 and the
displayed class number formula.  Primary text:
<https://arxiv.org/html/1803.02056v1>.  A local PDF and `pdftotext -layout` copy
are `ekn-1803.02056v1.pdf` and `ekn-1803.02056v1.txt` in this member directory.

## Proved and replayed (no analytic hypothesis)

Write

```
K(d) = ceil(1000*d*(log d+16)),  X(d) = 1000*K(d),
β(d) = signPoint d = 1 - 1/log X(d),  a(d) = 1 - 1/(4*log d).
```

`ClassNumberGap.lean` proves

```
A343099.ClassNumberGap.signPoint_lt_tatuzawa_start
  {d : ℕ} (hd : 100000000 ≤ d) : β(d) < a(d)

A343099.ClassNumberGap.signPoint_lt_tatuzawa_start_of_largeBad
  {d : ℕ} (hd : A343099.Consolidated.Cutoff.LargeBad d) : β(d) < a(d).
```

The proof is elementary and uses the exact natural ceiling.  Since
`log d ≤ d-1`, for `d ≥ 10^8` one has

```
K(d) < 1000*d*(log d+16)+1 ≤ d^3.
```

Consequently

```
log X(d) < log(1000*d^3) = log 1000 + 3*log d < 4*log d,
```

where the last step uses `d > 1000`.  Also `X(d)>1`, so inversion gives
`1/(4*log d) < 1/log X(d)`, exactly `β(d)<a(d)`.  This is not asymptotic and does
not estimate `signPoint` by a different point.

Focused replay:

```
ROOT=$(git rev-parse --show-toplevel)
export LEAN_PATH="$ROOT/.scratch/a343099-additions/native:$ROOT/verification/analytic:$ROOT/verification/root-equality:$ROOT/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate:$PWD:$LEAN_PATH"
/usr/bin/time -v lean ClassNumberGap.lean > ClassNumberGap.log 2>&1
```

from `.ultramath/smx44bych/m4/`.  Exit status was 0, elapsed 3.47 s, maximum RSS
6,907,672 KiB.  Both `#print axioms` commands report exactly
`[propext, Classical.choice, Quot.sound]`.  See `ClassNumberGap.log`.
Neither theorem asserts an L-value sign, a zero-free statement, or a new closure
wrapper.

## Source-qualified facts and exact hypotheses

For every fundamental `D<0`, EKN defines `χ_D(n)=(D|n)` (Kronecker symbol) and
states, for `D<-4`,

```
h(D) = sqrt(|D|)*L(1,χ_D)/π.
```

Thus this is the negative-discriminant imaginary-quadratic formula, with no real
quadratic regulator.

EKN Lemma 2 assumes `0<ε<1/2`.  It says there is at most one
`|D| ≥ max(exp(1/ε),exp(11.2))` satisfying
`L(1,χ_D) ≤ 0.655*ε/|D|^ε`; in that case `L(s,χ_D)` has a real zero with
`1-ε/4 < s < 1`.

EKN Lemma 3 assumes `|D|>exp(11.2)` **and** the additional nonvanishing hypothesis
`L(s,χ_D) ≠ 0` throughout `[a(|D|),1)`.  Only then it concludes
`h(D) > (0.655/(π*e))*sqrt(|D|)/log|D|`.  Its proof obtains
`L(1,χ_D)>0.655/(e*log|D|)` by taking `ε=1/log|D|` in Lemma 2 and then applies
the class number formula at `s=1`.

EKN Lemma 4 instead provides lower class-number bounds with at most one global
exception.  Such an exception is not identified by a residue condition.  Nothing
in Lemma 4 says that an exceptional discriminant cannot satisfy `LargeBad`, and
nothing in Lemmas 2–4 asserts nonvanishing throughout `[β(d),1)`.

For a native application, `LargeBad d` gives squarefree `d`, `Bad d` (hence
`d%8=3`), prime support, and `d≥10^8`.  The native coefficients are exactly
`chi d n = jacobiSym n d`, and `complexCharacter d` is their complex Dirichlet
character, not the reversed even character.  Mathematically, on squarefree
`d≡3 mod 4`, quadratic reciprocity identifies this primitive quadratic family
with `χ_{-d}` and `D=-d` is fundamental, so the displayed negative-discriminant
formula is the relevant classical one.  That mathematical identification is not
by itself a formal supplier.

The formal status must remain split:

* `Cutoff.h` is the native card of `Cutoff.reducedForms`; `A343099.hPrim` is the
  separately defined card of `reducedPrimFormTriples`.  The bridge
  `RootLower.archiveH_eq_hPrim` concerns the explicitly reconstructed
  `archiveH`; neither equation may be silently substituted for the classical
  class-number theorem.
* `Tatuzawa.ClassNumberFormula` is a proposition-valued `def`, not a proved
  instance for native `Lreal`.  No checked theorem located at the pinned HEAD
  supplies `hPrim d = sqrt d * Lreal d 1 / π` (or the equivalent native
  `complexCharacter` statement).
* No `IsPrimitive (complexCharacter d)` theorem at squarefree `d` was located in
  the checked source.  This does not contradict the mathematical correspondence;
  it means the correspondence cannot be treated as an accomplished Lean input.

## Exact remaining deficit

Even if one supplied the native class number formula and EKN's full
near-one-zero-free hypothesis, those facts concern `s=1` and `[a(d),1)` only.
The compiled inequality `β(d)<a(d)` leaves the entire open subinterval
`(β(d),a(d))` uncovered.

Indeed, continuity and a positive value at `1` would turn a hypothetical negative
value at `β(d)` into a zero in `(β(d),1)`, but that zero could lie in
`(β(d),a(d))`, outside EKN's hypothesis.  The logical step needed to rule out
this alternative fails exactly at the attempt to apply the source lower bound
`a(d) ≤ γ` to such an intermediate zero `γ`.

A successful class-number/locality route still needs at least one separately
proved item: zero-freeness extending left to the actual `β(d)`, or a quantitative
variation estimate across `(β(d),a(d))` strong enough to preserve the endpoint
sign.  A finite class-number table, the at-most-one exception clause, or mere
positivity at `s=1` supplies neither item.  The actual primitive-character/class
formula bridge would additionally have to be formalized before any literature
result could be used for the native target.

Accordingly, no positive delta, no-Siegel/GRH premise, `C≤14` substitution,
moving-point sign theorem, `LOneLower`, `OddIntervalSign`, Gauss result, or OMA
registration is claimed here.
