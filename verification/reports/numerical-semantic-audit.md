# A343099 / m6 — numerical + semantic audit of the analytic sign obligations

Direction d5.  No archive text was assumed: everything below was recomputed from
the definitions at the pin (Lean 4.35.0 / Mathlib 56a0058) and from independent
arithmetic.

---

## 1. The coefficient convention: a real, machine-checked trap

`Mathlib.jacobiSym a b` is the product of `legendreSym p a` over the prime factors
of `b` *with multiplicity* (`Mathlib/NumberTheory/LegendreSymbol/JacobiSymbol.lean`,
the definition of `jacobiSym`, line 86), and `legendreSym p a = quadraticChar
(ZMod p) a` (`.../Basic.lean`, line 109).  Therefore `legendreSym 2` is the
**trivial** character of `(Z/2)^*`, not the Kronecker symbol at 2:

```
jacobiSym (3:ℤ) 2 = 1,  jacobiSym (7:ℤ) 2 = 1,  jacobiSym (6:ℤ) 2 = 0
```

(all three machine-checked in `JacobiSemantics.lean`).  The supplementary law at
2 is lost, and `jacobiSym` is *not* the Kronecker symbol at even second argument.

Consequently `f(n) := jacobiSym d n` is completely multiplicative with
`f(2) = 1` for odd `d` and `0` for even `d`, and `f(p) = (d|p)` for odd `p`,
whereas the primitive quadratic character `χ_{D_d}` has `χ_{D_d}(p) = (d|p)` for
odd `p` and

```
χ_{D_d}(2) = (d|2)   if d ≡ 1 (mod 4)   (D_d = d odd)
           = 0       if d ≡ 2,3 (mod 4) (D_d = 4d).
```

Since `∑_n f(n) n^{-s} = (∑_{m odd} f(m) m^{-s}) · (1 - f(2)2^{-s})^{-1}` and
`∑_{m odd} χ(m) m^{-s} = L(s,χ)(1 - χ(2)2^{-s})`, the exact relation is

```
        ∑_n jacobiSym(d,n) n^{-s}  =  L(s, χ_{D_d}) · (1 - χ_{D_d}(2)·2^{-s})
                                                     / (1 - f(2)·2^{-s}).
```

| case | multiplier |
|---|---|
| `d ≡ 1 (mod 8)`, or `d` even | `1`  (`f = χ_{D_d}` exactly, and `n ↦ f(n)` is periodic mod `|D_d|`) |
| `d ≡ 5 (mod 8)` | `(1 + 2^{-s})/(1 - 2^{-s})` |
| `d ≡ 3 (mod 4)` | `1/(1 - 2^{-s})` |

At `s = 1` these are `1, 3, 2` (and `1` for even `d`); at `s = 31/32` they are
`1, 3.089549, 2.044775` (and `1`).

Verified numerically at `s = 7/4` and `s = 5/2` for 48 `(d, s)` pairs spanning all
four residue classes, including even `d = 2, 6, 10, 14, 22, 26, 34, 38, 58` and
`d = -6, -10, -14`: worst `|partial sum − predicted| = 5.16e-10`, which is the
`O(N^{1-s})` truncation tail of the partial sum (`semantics2.py`, self-test with an
`assert`).  The denominator is `1 − j2·2^{-s}` with `j2 = J(d|2) ∈ {0,1}`; for even
`d` it is `1` and the multiplier is `1`.  An earlier draft of the probe hardcoded
`1 − 2^{-s}` and therefore mispredicted the even-`d` cases (visible at `d = 46`);
that is fixed and a regression assertion for even `d` is now part of the script.

**What this does and does not affect.**

* The multiplier is `> 0` for every real `s > 0` (`two_factor_pos`, machine-checked),
  so the **sign** obligation `L_d(31/32) ≥ 0` is *independent* of the convention.
* The **value** is not: a factor of up to `3.09` at `s = 31/32`, and exactly `3` at
  `s = 1`.  The spread `2 = 3 - 1` at `s = 1` is `2500/49 ≈ 51.02` times the gap
  `1/2 - 288/625 = 49/1250` between the two constants of obligation (2)
  (`convention_swamps_constant_gap`, machine-checked).  So obligation (2)'s
  constant is not even well posed until the coefficient convention is fixed.

Because `χ_{D_d}(2) ∈ {-1,0,1}` and `f(2) ∈ {0,1}`, the multiplier
`(1-χ(2)·2^{-s})/(1-f(2)·2^{-s})` is `≥ 1` for every `s > 0`, case by case:
`χ(2)=1, f(2)=1` gives `1`; `χ(2)=0, f(2)=0` (even `d`) gives `1`; `χ(2)=0, f(2)=1`
gives `1/(1-2^{-s}) > 1`; `χ(2)=-1, f(2)=1` gives `(1+2^{-s})/(1-2^{-s}) > 1`.  So in the `jacobiSym` reading both
obligations are *easier* than for `χ_{D_d}` — by a factor in `[1, 3.09]` at
`s = 31/32` and in `{1,2,3}` at `s = 1`.  The verdicts below (sign positive,
constant slack `> 10×`) therefore hold in either convention; only exact constants
move.

### Scope of what is actually proved here

* Machine-checked in Lean: the *scalar* facts — `J(d|2) = 1` for odd `d` and `0`
  for even `d`; the square-part splitting and its failure off the units;
  `J(a|0) = 1`; the geometric series for the local factor; positivity of
  `(1 − c·t)/(1 − j·t)` for `c ∈ [-1,1]`, `j ∈ {0,1}`, `t = 2^{-s} ∈ (0,1)`;
  the arithmetic `49/1250` versus `2500/49`.
* **Not** machine-checked, and not claimed: any identity of the form
  `χ_D n = jacobiSym d n` inside Mathlib, the identification of the Dirichlet
  series with `DirichletCharacter.LFunction`, and the multiplicative
  Euler-product decomposition into the two local pieces.  Those are checked only
  numerically, at `s = 7/4` and `s = 5/2` (where the series converges), on the
  finite list above — **not** at `s = 31/32` or `s = 1`, where the series does not
  converge and the identity is a statement about analytic continuation.
* No `native chi d n = J(n|d)` bridge is supplied; the 2-adic factor is a
  numerically supported formula, not a theorem.
* The scans of §3 and §4 are **finite numerical evidence**, not proof of any
  statement quantified over all squarefree `d`.

**Square parts** (relevant to the "squarefree core" reduction):
`jacobiSym_sq_mul_of_coprime` and `jacobiSym_sq_mul_of_not_coprime` give, for
`n ≠ 0`,

```
jacobiSym (m^2 * d) n = jacobiSym d n   iff  gcd(m,n) = 1,
                      = 0               otherwise,
```

and `sq_part_counterexample : jacobiSym (3^2*5) 3 = 0` while `jacobiSym 5 3 = -1`.
So square parts drop out **only on the units**; the Dirichlet series picks up the
local factors `∏_{p | m} (1 - χ(p) p^{-s})` (value `1.34498` for `d₀ = 5`, `m = 3`
at `s = 31/32`).  The unconditional form of that step is false.

Also: `jacobiSym.zero_right : jacobiSym a 0 = 1`, so a Dirichlet series summed
from `n = 0` carries a spurious `+1` (`jacobiSym_at_zero`).

---

## 2. Validation of the numerical engine (three independent checks)

`dirl.py` computes `L(s,χ_D) = q^{-s} Σ_{a<q} χ_D(a) ζ(s, a/q)` with `q = |D_d|`,
using the *regularised* Hurwitz values `ζ(s,a) - 1/(s-1)` (the pole cancels
because `Σ_a χ(a) = 0`), evaluated by shifted Euler–Maclaurin and vectorised.

1. `|τ(χ)|² = q` for every fundamental discriminant tested, so `q` really is the
   conductor.
2. `L(1,χ_D)` vs `2πh/(w√|D|)` with `h` counted from reduced **definite** forms:
   243 imaginary quadratic fields, worst deviation `1.0e-15` (`checks2.py` V1).
3. `L(1,χ_D)·√D/(2 log ε_D)` is a positive rational integer for the **176** real
   quadratic fields `2 ≤ d < 300` whose fundamental unit the Pell search found,
   `0` mismatches.  Six fields (`d = 151, 166, 199, 211, 214, 271`) are **skipped,
   not passed**: their units exceed the brute-force bound and the continued-fraction
   route was not implemented, so `checks2.py` prints them as `SKIPPED` (`V2` line:
   `176 verified, 6 skipped, 0 mismatches`).  (Reduced **indefinite** forms count
   `h × period length`, not `h`; naive counting there is wrong, which is why this
   check uses the Pell unit `ε_D` and integer arithmetic instead of counting forms.)
4. `L(31/32,χ_D)` vs a 40-digit `mpmath` Hurwitz sum: agreement `2e-16`
   (`checks2.py` V3).

---

## 3. Obligation (1): the sign at 31/32

Dense scan of **all** `24318` squarefree `d ≠ ±1` with `|d| ≤ 19999`:

* `L_d(31/32) > 0` always.  `min = 0.2294267339` at `d = -163` (`q = 163`);
  `max = 5.3024394835` at `d = -18191`; `1381` values below `0.5`, `62` below
  `0.3`, none nonpositive.
* `min L_d(1) = 0.2460685276` at `d = -163` (matches `2π/(2√163)`, `h = 1`).

Sampled large `d`:

| range | `L_d(31/32)` | `L_d(1)(log|d|+16)` |
|---|---|---|
| `d ∈ [1e5, 4e5]` (12 values) | `0.554 … 1.811` | `16.33 … 36.5` |
| `d ≈ 1e7` (3 values) | `0.708, 0.913, 1.170` | `23.32, 28.96, 36.51` |
| `d = 100000007` (`q = 4·10⁸`) | `0.77032` | `26.42` |
| `d = 100000037` (`q = 10⁸`) | `0.61198` | `20.90` |

Grid over `σ ∈ {0.05, 0.1, 0.25, 0.4, 0.5, 0.6, 0.75, 0.85, 0.9, 0.9375, 0.96875}`
for `d ∈ {-163, -4, 5, 46, 206773, 10⁸+37}`: all values positive, but **31/32 is
not extremal** — for `d = 5` the grid minimum is `0.0240` at `σ = 0.05`, for
`d = 206773` it is `0.0976` at `σ = 0.5`, while for `d = -163` and `d = 10⁸+37` the
values decrease towards `σ = 1⁻`.  Nothing here transfers a sign along the
interval, and nothing here may be used for that.

**Verdict.** No numerical obstruction to `L_d(31/32) ≥ 0`; the empirical margin is
`≥ 0.229`.  But positivity for unbounded `d` is a zero-free statement: a real zero
`β ∈ (31/32, 1)` would force negative values just below `β`, and the classical
zero-free region only reaches `σ > 1 - c/ log q`, i.e. it covers `[31/32,1)` only
for `q ≲ e^{32c}`.  So the premise is genuinely a hypothesis for large `d`, not a
consequence of Landau's theorem.  Two further exclusions belong to the statement:
`d = +1` is the principal character with a pole at `s = 1`, and (per §1) the
coefficient function must be pinned before `L_d` has a definite value.

---

## 4. Obligation (2): the L-one constant

`min` over the same `24318` squarefree `d ≠ ±1`, `|d| ≤ 19999`, of
`L_d(1)·(log|d| + 16)` is **`5.1905081`**, attained at `d = -163`; `0` values below
`1/2`, `0` below `288/625`, `0` below `5`.  The eight smallest are at
`d = -163, 2477, 1133, 3533, 437, 9173, 10853, -427`
(`w = 5.19, 6.19, 6.32, 6.34, 6.43, 6.54, 6.64, 6.71`).  For large `d` the
quantity only grows: `16.3 … 36.5` at `d ≈ 1e5`–`1e7`, `20.9` and `26.4` at `1e8`.

**Verdict.** Both `c = 1/2` and `c = 288/625` hold with more than `10×` slack on
everything tested, so **no numerical experiment can distinguish them, or support
`1/2` over `288/625`**.  That distinction lives entirely in the inequality chain
(d3's scalar core), and per §1 the convention multiplier `1`, `2` or `3` at
`s = 1` is `51×` larger than the gap `49/1250`, so it must be fixed first.

### Diagnostic: what can `H(d)` be?

The chain quotes `L_d(1)·√d ≤ (18/5)·H(d)` together with `H(d) ≤ 32 y²`.

* If `H` is the class number and `d < 0`: `L(1)√|D| = 2πh/w ≤ πh < 3.6h`, so the
  inequality **holds always**.
* If `H` is the class number and `d > 0`: `L(1)√d = 2h log ε`, so the inequality
  is *equivalent* to `ε ≤ e^{9/5} = 6.04965`, and it **fails** at `d = 17`
  (`4.18943 > 3.6`), `d = 33` (`7.65634`), `d = 41` (`8.31825`), `d = 105`
  (`17.62628`).

So in the positive-`d` ("real-Abel", "bad squarefree core") reading `H(d)` is not
the class number, or the inequality as transcribed is false.  The scalar budget of
obligation (2) should not be used until `H` is identified from the archive.

---

## 5. Exact remaining mathematical obligations

1. **Fix the coefficient function.**  State whether `L_d(s)` is the Dirichlet
   series of `n ↦ jacobiSym d n` (then §1 applies verbatim) or of the primitive
   character `χ_{D_d}`.  Everything numerical below is for `χ_{D_d}`.
2. **Sign at 31/32.**  Prove `L_d(31/32) ≥ 0` for the intended class of `d`.
   Equivalent form: no real zero of `L(s,χ_{D_d})` in `[31/32, 1)` together with
   `L(1,χ) > 0`; the classical zero-free region does not reach `31/32` uniformly
   in `d`, so a Pintz-type input is genuinely required (d7's territory).
3. **Landau positivity is not available.**  Positivity of `L(σ,χ)` on all of
   `(0,1)` would forbid real zeros in `(1/2,1)`, i.e. Siegel zeros, whose absence
   is open.  Landau's theorem delivers `L(1,χ) ≠ 0` and no more.  Positivity at the
   single point `31/32` is strictly weaker than positivity on the interval, and
   neither implies the other without a zero-free statement.
4. **The L-one constant** needs its own proof; the values are far larger than
   either candidate constant, so the task is entirely "make the chain produce a
   `c`", not "find the true `c`".
5. **Identify `H(d)`** before using `L_d(1)√d ≤ (18/5)H(d)` for positive `d`.

---

## 6. Files

| file | content |
|---|---|
| `JacobiSemantics.lean` | 14 machine-checked theorems; `#print axioms` = `[propext, Classical.choice, Quot.sound]`, no `sorryAx`, no `native_decide` |
| `semantics2.py` | corrected exact/numerical verification of the 2-adic factor and square parts |
| `dirl.py` | Kronecker/character tables, regularised Hurwitz zeta, blocked `L`-values |
| `checks2.py` | the three validations of §2 plus the `H(d)` diagnostic |
| `loot.py`, `large.py` | dense scan `|d| ≤ 19999` (`rows_b.json`) and large-`d` samples (`rows_large.json`) |
| `semantics.py`, `eulerfactor.py`, `validate.py`, `checks.py` | **RETRACTED**, kept only so earlier board references resolve |

Reproduce: `python3 checks2.py`, `python3 semantics2.py`,
`python3 loot.py dense -20000 20000 b`, `python3 large.py 100000 400000 12`,
`lean JacobiSemantics.lean`.
