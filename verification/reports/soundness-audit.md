# Independent soundness and statement-fidelity audit of the A343099 development

Member m1, swarm smx1yknwj. Direction d8: proof-soundness tooling, orthogonal to the
transport mathematics. Everything below is machine-produced by the files in this
directory; nothing is quoted from the repository's own README.

## 1. The tool: `Audit.lean` (compiled, Lean 4.35.0, imports only `Lean`)

Commands (all usable on any compiled module set):

| command | report |
| --- | --- |
| `#audit n` | axiom set (`Lean.collectAxioms`), shortcut markers, declaration kind, transitive dependency count, statement hypotheses |
| `#audit_cone n` | the non-toolchain part of the dependency cone |
| `#audit_hyp n` | the hypothesis telescope of the statement |
| `#audit_discharge n pre` | for every closed propositional hypothesis of `n`, whether any declaration below `pre` proves it (definitional equality, `withTransparency .default`), and which axioms that proof uses |
| `#audit_scan pre` | every constant below the name prefix `pre`: axiom declarations, `sorryAx` users, native-decision users, unsafe definitions |
| `#audit_mod_scan pre` | the same, but for every constant **declared in a module** whose name starts with `pre` (namespace independent) |

### A soundness-relevant technical point

In Lean 4.35.0 `native_decide` does **not** produce `Lean.ofReduceBool`; it declares an
*axiom* whose name contains `_native` (observed:
`T.natDec._native.native_decide.ax_1_1`; `Lean/Meta/Native.lean: nativeEqTrue`). A
soundness check that looks only for `Lean.ofReduceBool`/`trustCompiler` therefore
**silently passes a `native_decide` proof** on this toolchain. `Audit.lean` tests for
`_native` in axiom names as well. Demonstrated on a test file (`Test.lean`,
log `test.log`): `sorryAx`, a custom `axiom`, and a `native_decide` axiom are each
caught; plain kernel proofs are reported clean.

## 2. Audit of the merged development (`RepoScan.lean`, log `reposcan.log`)

Source: the 35 modules imported by `A343099.lean`, elaborated from the build
artifacts already present in the repository (nothing in the repository was modified).

Module-level scan (namespace independent):

```
MODSCAN A343099 modules=206 constants=2262 theorems=1966
        axiomDecls=0 sorryUsers=0 nativeUsers=0 unsafe=0 unusualAxiomUsers=0
```

Namespace scans, all with the same five zero columns:
`A343099` 1764, `A343099Audit` 101, `A343099Track` 45, `A343099Red` 156,
`A343099TwoSquare` 56, `A343099S` 24, `A343099Rep` 72, `A343099B` 6, `OMA` 15
constants.

Axiom sets of the final theorems (computed, not printed by the project):

* `OMA.S_oeis_a343099.main_of_gauss_and_comparison` — `propext, Classical.choice, Quot.sound`
* `OMA.S_oeis_a343099.main_of_gauss_and_reducedFormLowerBound` — same
* `OMA.S_oeis_a343099.main_of_classNumberComparison_of_chunkedFinite` — same
* `A343099.Interior.strictInteriorSplitPrimeForm`, `A343099.Interior.exists_interior_form`
  — same

Hypotheses, read from the kernel-level statements:

* `main_of_gauss_and_comparison` : `A343099.OneSidedGauss`,
  `A343099.BadSquarefreeClassNumberComparison`, `n`, `n % 8 = 3`
* `main_of_gauss_and_reducedFormLowerBound` : `A343099.OneSidedGauss`,
  `A343099.ReducedFormLowerBound`, `n`, `n % 8 = 3`
* `main_of_classNumberComparison_of_chunkedFinite` : `PrimeSupportObstruction`,
  `SmallSplitPrimeObstruction`, `BadSquarefreeClassNumberComparison`, `n`, `n % 8 = 3`

`strictInteriorSplitPrimeForm` and `exists_interior_form` have no hypotheses beyond the
variables of their own statement and no axioms: they are unconditional.

Discharge search (`#audit_discharge`, over every declaration in modules `A343099.*`,
and separately over the `A343099Audit` namespace):

```
OPEN  A343099.OneSidedGauss
OPEN  A343099.BadSquarefreeClassNumberComparison
OPEN  A343099.ReducedFormLowerBound
```

No declaration in the development, under any name or namespace, has a type
definitionally equal to any of these three. So the two final theorems are genuinely
conditional, and the repository's "conditional" status is confirmed rather than
assumed. (A search over one environment cannot *prove* unprovability; it establishes
that nothing in the development currently discharges the inputs.)

## 3. Statement fidelity: `OneSidedGauss` has no slack

`check_statements.py` re-implements the two counting functions directly from the Lean
source text (`A343099/Structural.lean`: `reducedPrimFormTriples`, `primRepTriples`) and
the "three distinct positive odd squares" predicate. It is cross-checked against the
real definitions by Lean `#eval`:

```
Lean:  (hPrim 11, r3prim 11) = (1, 24)     Python: (1, 24)
Lean:  (hPrim 19, r3prim 19) = (1, 24)     Python: (1, 24)
Lean:  (hPrim 27, r3prim 27) = (1, 24)     Python: (1, 24)
Lean:  (hPrim 35, r3prim 35) = (2, 48)     Python: (2, 48)
Lean:  (hPrim 43, r3prim 43) = (1, 24)     Python: (1, 24)
```

Kernel-checked instances on the real definitions (`SlackZero.lean`, `decide`, axioms the
standard three): `r3prim 11 = 24 * hPrim 11` and `r3prim 19 = 24 * hPrim 19`. Cost note:
`decide` enumerates `(2n+1)^3` triples in the kernel, so `n = 19` already exceeds the
default heartbeat budget; that is why the repository's certificates are structural.

Range `n ≤ 5000`, `n ≡ 3 (mod 8)`, `3 < n` (624 values), log `statement-check.log`:

* `24 * hPrim n ≤ r3prim n` fails **0** times;
* `24 * hPrim n = r3prim n` holds in **624 of 624** cases.

So `OneSidedGauss` is not a loose inequality on this range — it is the exact classical
count `r3prim n = 24 · hPrim n`. Consequences for the work package:

1. No strategy can prove `OneSidedGauss` "with room to spare"; any proof must produce
   the class/representation correspondence (or an exact count) itself.
2. The constant `24` is sharp; dropping or weakening it changes the statement.
3. Since the statement is an equality in the range, a numerical refutation is not
   available either: the difficulty is exactly the classical Gauss correspondence.

The same script checks the 13-exception list: for every `n ≡ 3 (mod 8)`, `n ≤ 5000`,
"not a sum of three distinct positive odd squares" agrees with membership in
`[3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627]` — **0 mismatches**.

## 4. The erdos-code candidate sources

`erdos-code/docs`: 109 `.lean` files, **0** top-level `axiom`/`constant` declarations,
**0** real `sorry` tokens, **0** `native_decide`, and **0** build artifacts (`.olean`).
They are clean by inspection but have never been elaborated in this tree, so their
statement-to-source correspondence remains unverified by the kernel.

## 5. A compiled refutation of the *pure-integral* norm-p lift

The work package states the transport core as "an integral **pure** `beta` with
`N(beta) = p` and `alpha*beta = r*beta (mod p)`". For `d = 3 (mod 8)` — which forces
`a`, `b` odd, since `a` even gives `2a^2 = 0 mod 8` and `b^2 = 3 mod 8` has no
solution — that statement is **false for every odd `p > d`**.

`PureLiftObstruction.lean` (compiled; axioms `propext, Classical.choice, Quot.sound`):

```
PureLiftObstruction.even_norm_of_orth :
  Odd a -> Odd b -> a*(x+y) + b*z = 0 -> Even (x^2+y^2+z^2)
PureLiftObstruction.sq_pairing_le :
  (a*x+a*y+b*z)^2 <= (2*a^2+b^2)*(x^2+y^2+z^2)          [Lagrange identity]
PureLiftObstruction.no_pure_lift :
  Odd a -> Odd b -> d = 2a^2+b^2 -> 1 < p -> Odd p -> d < p ->
  x^2+y^2+z^2 = p -> p | a*x+a*y+b*z -> False
PureLiftObstruction.d3_p13_no_pure_lift :
  not exists x y z : Z, x^2+y^2+z^2 = 13 and 13 | x+y+z
```

The argument: `Re(alpha*beta) = -<alpha,beta> = -(a(x+y)+b*z)`, so the eigenline
congruence forces `p | a(x+y)+b*z`; Cauchy-Schwarz gives `|a(x+y)+b*z| <= sqrt(d*p) < p`
when `p > d`, so the pairing vanishes exactly; then odd `a`, `b` force `N(beta)` even,
contradicting `N(beta) = p` odd.

Bridge **not** compiled here: `Re(alpha*beta) = -<alpha,beta>` for `alpha = ai+aj+bk`
and pure `beta` — the quaternion-vs-coordinate identity that d1/m6 are pinning.

Consequences.

1. The formulation that is actually true is PT2 of
   `source/prime-transport/PROOF.md`: a general **integral quaternion** `beta` (the
   box/counting argument there produces `N(B) in {p, 2p, 3p}` and then normalises).
   Any restatement demanding a *pure* `beta` must add `p <= d` or replace `p` by `2p`.
2. This strictly contains the three-square obstruction "no pure integral `beta` has
   norm `= 7 (mod 8)`" (member m7/d7): here *every* odd `p > d` is excluded, not only
   `p = 7 (mod 8)`, and the reason is parity, not the Legendre three-square theorem.
3. `d = 3, p = 13` (`6^2 = -3 mod 13`) is the smallest instance; `d = 3, p = 7` is
   excluded independently because `7` is not a sum of three squares.

## 6. Sharpness controls (kernel-checked) and exceptions

`GuardSharp.lean` (imports `A343099.Structural`, axioms: standard three):

```
GuardSharp.hPrim_three        : A343099.hPrim 3 = 1                (by decide)
GuardSharp.r3prim_three       : A343099.r3prim 3 = 8               (by decide)
GuardSharp.guard_is_necessary : not (24 * hPrim 3 <= r3prim 3)     (by decide)
GuardSharp.no_guard_free_variant :
  not (forall n, n % 8 = 3 -> 24 * hPrim n <= r3prim n)
```

So the hypothesis `3 < n` inside `OneSidedGauss` cannot be dropped, and the
guard-free variant is false, decided by the kernel. (For every other checked
`n = 3 mod 8` the inequality is an equality, so `n = 3` is the unique failure.)

At the 13 listed exceptions the boundary count is exact (`exception-check.log`):

```
d=3 w=1 hPrim=1 2^(w-1)=1 | d=51 w=2 hPrim=2 2 | d=99 hPrim=2 | d=123 hPrim=2
d=627 w=3 hPrim=4 2^(w-1)=4 | d=11,19,27,43,67,163 hPrim=1 | d=187,267 hPrim=2
```

i.e. `hPrim d = 2^(omega d - 1)` for all thirteen, and `r3prim d = 24 * hPrim d`
except at `d = 3` (where `r3prim 3 = 8`, the reason for the guard).

## 7. Proof-reading the transport normalisation (not compiled)

PT2 of `source/prime-transport/PROOF.md` is sound as written. The step that looks
like a gap is the division in the `k = 2` and `k = 3` branches: one must show
`(alpha - r) * B * conj(delta) / k` is divisible by `p` entrywise. Since
`B = delta mod k` gives `B * conj(delta) = delta * conj(delta) = N(delta) = k = 0 mod k`,
and `(alpha - r) * B = 0 mod p` gives `(alpha - r) * B * conj(delta) = 0 mod p`, and
`p` is coprime to `k in {2,3}`, the product is `0 mod k p`; dividing by `k` leaves
`0 mod p`. The eigenline congruence, `N(beta) = p`, and integrality all survive.

## 8. What was not done

* `make check` was not re-run and no repository source was re-elaborated; the audit ran
  on the existing build artifacts. All `A343099/*.lean` sources except `Strength.lean`
  and `CrtSmallWheelCertificate.lean` have up-to-date `.olean` files; those two are
  outside the import cone of `A343099.lean` (the Makefile does build `Strength.lean`),
  so they are not covered by the module scan.
* `#audit_discharge` reports the outcome of a search; it does not prove that a
  hypothesis is unprovable.
* The numeric tables are evidence, not proof.

## Files

* `Audit.lean` — the tool (compiled; `Audit.olean` present)
* `Test.lean`, `test.log` — tool regression test with a planted `sorry`, axiom and
  `native_decide`
* `RepoScan.lean`, `reposcan.log` — the audit of the development
* `check_statements.py`, `statement-check.log` — independent re-implementation and range check
* `PureLiftObstruction.lean`, `purelift.log` — compiled refutation of the pure-integral lift
* `AuditPure.lean`, `auditpure.log` — the tool applied to that file
* `swarm-scan.log` — textual soundness scan of the other members' source files
* `GuardSharp.lean`, `guard.log` — the `3 < n` guard is necessary (kernel-checked)
* `exception-check.log` — `hPrim d = 2^(omega d - 1)` at the 13 exceptions
* `SlackZero.lean`, `slack.log` — kernel-checked `r3prim = 24 * hPrim` at n = 11, 19
