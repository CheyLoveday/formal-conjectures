# SOURCE-EST-03 report — exact derivative/endpoint deficit

## Outcome

**STOPPED WITH EXACT DEFICIT. No moving-point sign theorem was proved.**

For real `M`, write

```
X(M) = pointArgument M = 1000 * Nat.ceil(1000*M*(log M+16))
β(M) = signPoint M = 1 - 1/log X(M)
ℓ = log M, L = log X(M).
```

A variation estimate with `|L_d'(t)| ≤ B_d` on `[β(M),1]` and an independently
proved endpoint lower bound `A_d ≤ L_d(1)` certifies the point sign only when
`B_d/L ≤ A_d`.  The `target_scale` comparison below is not permission to assume
the Pintz conclusion as the endpoint input; that would be circular.

## Proved and replayed in Lean

See [SourceEst03.lean](SourceEst03.lean), with output in
[SourceEst03.log](SourceEst03.log).  The file imports the existing native
`PintzPointExport`, adds no axioms and contains no `sorry` or `native_decide`.

For all real `M ≥ 10^6`:

```
0 < L ≤ 1.05 * (log M + 16).
```

For all real `M ≥ 10^8` (hence every native `LargeBad d` with `M=d`):

```
16 ≤ ℓ,  L < 4ℓ,
β(M) < 1 - 1/(4ℓ).
```

The direct native-domain corollary is

```
largeBad_signPoint_lt_tatuzawa_window_start (d : ℕ)
  (hd : A343099.Consolidated.Cutoff.LargeBad d) :
  signPoint (d:ℝ) < 1 - 1/(4*log(d:ℝ)).
```

Thus EKN Lemma 3's hypothesized zero-free interval `[1-1/(4ℓ),1)` does not even
contain the frozen point.  It cannot directly supply the sign there.

For every real `M ≥ 10^8` and `κ ≥ 1`, the replay also proves

```
0.655/(exp 1 * ℓ) < κ*ℓ^2/L,
1/(2*(ℓ+16))       < κ*ℓ^2/L.
```

These are arithmetic certification obstructions, not inequalities against the
actual value of `L_d(β)`.

### Exact general arithmetic gate

For `B_d = κ ℓ^2`, positivity at the endpoint plus an MVT estimate reaches the
point sign only if the following conditions hold:

```
EKN candidate:    κ ℓ^2/L ≤ 0.655/(eℓ)
                  ↔ κ e ℓ^3 ≤ 0.655 L
                  ↔ κ ≤ 0.655 L/(e ℓ^3).

Pintz target scale: κ ℓ^2/L ≤ 1/(2(ℓ+16))
                  ↔ 2κ ℓ^2(ℓ+16) ≤ L
                  ↔ κ ≤ L/(2ℓ^2(ℓ+16)).
```

Since `L ≤ 1.05(ℓ+16) ≤ 2.1ℓ` on the whole LargeBad size range, the allowable
`κ` is at most `2.1*0.655/(eℓ^2)` in the first display and at most
`1.05/(ℓ(ℓ+16))` in the second.  In particular any fixed positive constant
eventually loses: the native `L` is `ℓ + O(log ℓ)`, so both tolerances are
`Θ(ℓ^-2)`.  A standard fixed-constant `O((log d)^2)` derivative envelope cannot
close the all-LargeBad margin, even before its unspecified constant is supplied.

Illustrative direct evaluation at `M=10^8` (not used as the proof) gives
`ℓ=18.42068074395`, `L=35.77484887007`, `β=0.97204740113`, while the EKN window
starts at `0.98642829744`.  The two exact tolerance formulas evaluate to
`0.00137913760` and `0.00153150002`; at `κ=1`, the variation envelopes exceed
the two endpoint candidates by factors about `725.09` and `652.95`.

## Exactly two primary sources inspected

### 1. Elsenhans–Klüners–Nicolae, arXiv:1803.02056v1, §3

Source: <https://arxiv.org/html/1803.02056v1>.
The relevant extracted text is [ekn-section3.txt](ekn-section3.txt); the fetched
source is retained as `ekn-1803.02056v1.html`.

For a fundamental discriminant `D<0`, their character is `χ_D(n)=(D/n)` and for
`D<-4`, `h(D)=sqrt(|D|) L(1,χ_D)/π`.

* Lemma 2: for `0<ε<1/2`, at most one `|D|≥max(e^(1/ε),e^11.2)` satisfies
  `L(1,χ)≤0.655 ε/|D|^ε`; in that case there is a real zero in
  `(1-ε/4,1)`.
* Lemma 3: if `|D|>e^11.2` **and** `L(s,χ)≠0` throughout
  `[1-1/(4 log|D|),1)`, then
  `h(D)>(0.655/(πe))*sqrt(|D|)/log|D|`; equivalently
  `L(1,χ)>0.655/(e log|D|)`.

This is not an available all-LargeBad endpoint bound: its near-one zero-free
hypothesis is unproved here, the primitive/native character identification and
class formula would also need separate proof, and the compiled location lemma
shows that its interval omits `signPoint d`.  Lemma 4/Lemma 5's “at most one
exception” alternatives do not quantify over every LargeBad discriminant and
are not usable without eliminating the exception.  No no-Siegel-zero or GRH
assumption was imported.

### 2. Sumaia Saad Eddin, arXiv:1705.03596v1, Theorem 1 and Application A

Source: <https://arxiv.org/html/1705.03596v1>.
The exact extracted statements are
[saad-eddin-statements.txt](saad-eddin-statements.txt); the fetched source is
`saad-eddin-1705.03596v1.html`.

For a primitive character modulo `q`, Theorem 1 bounds `|γ_n(χ)|/n!` only for
`n≥2` and only under

```
1 ≤ q < (π/2) * exp((n+1)/2)/(n+1).
```

Its `C(n,q)`, `D(n,q)`, and `θ(n,q)` constants are recorded verbatim in the
extract.  Since `(-1)^n γ_n(χ)=L^(n)(1,χ)`, this supplies **no first-derivative
bound at all** (`n=1` is excluded), and the size constraint certainly does not
apply to `q≥10^8` at `n=1`.

Application A requires `q≥150`, `N=4 log q`, and `|s-1|≤e^-1`; it bounds the
Taylor-tail error by `32.3/q^2.5`.  Its retained finite Taylor polynomial still
contains the uncontrolled `n=1` term.  Consequently neither statement supplies
`|L'(t)|` uniformly for `t∈[β(q),1]`.  The derivative constant needed above is
therefore **unavailable from this checked source**, rather than being an
explicit constant that might accidentally pass.

## Replay

Run from `.ultramath/smx44bych/m1` with the prescribed focused `LEAN_PATH`:

```
ROOT=/workspace/nucleus/work/projects/p-24f7164bc4ad48abaa62ac19757d123f/repo
export LEAN_PATH="$ROOT/.scratch/a343099-additions/native:$ROOT/verification/analytic:$ROOT/verification/root-equality:$ROOT/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate:$PWD:$LEAN_PATH"
/usr/bin/time -v lean SourceEst03.lean 2>&1 | tee SourceEst03.log
```

Final result: exit `0`, about `4.04 s`, maximum RSS `6,923,360 KiB` (about
`6.60 GiB`).  All six `#print axioms` results are exactly
`[propext, Classical.choice, Quot.sound]`.

## Still open / precise stop

1. An actual explicit bound `|L_d'(t)|≤K_d` on the whole native interval is not
   established by the two checked sources; no such bound is asserted here.
2. Even the usual fixed-constant quadratic-log shape cannot satisfy the exact
   gate uniformly.  A successful route needs `K_d ≤ A_d * L`; with the EKN
   candidate this has order `1` as `ℓ→∞`, not order `ℓ^2`.  It also needs a
   genuinely available endpoint lower bound.
3. EKN's zero-free premise remains absent and still would not cover the frozen
   point directly.
4. The frozen moving-point sign, `LOneLower`, and OMA registration remain
   unproved by this direction.  No derivative differentiability statement or
   generic MVT theorem is duplicated from the other directions.
