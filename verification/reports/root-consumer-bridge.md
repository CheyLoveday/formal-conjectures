# m5 / direction d6 — build integration and namespace correspondence for `roots_card_eq_partialCoeff`

Lean 4.35.0 (`lean --version` = 4.35.0, commit eb6cafb), Mathlib at
`56a005855ea17e0b0958f73ec801ae140b0a1679` (the installed `/opt/mathlib`,
the revision the handoff `lakefile.toml` pins). Project root:
`/workspace/nucleus/work/projects/p-24f7164bc4ad48abaa62ac19757d123f/repo`.
Everything below was run; the commands are in `run.sh`.

---

## 1. The primary archived source does not exist any more — verified

The task names
`var/intake/2026-11-29-a343099-formal-conjectures-discovery/proof/A343099/ConcreteDensity.lean`
at commit `f8a27d8581ee198b36387e6c7e9b4904fd234611` of `CheyLoveday/odskills`.

| request | status |
|---|---|
| `raw.githubusercontent.com/CheyLoveday/odskills/f8a27d8.../.../ConcreteDensity.lean` | HTTP 404 |
| `api.github.com/repos/CheyLoveday/odskills` | 404 `{"message":"Not Found"}` |
| `api.github.com/repos/CheyLoveday/odskills/commits/f8a27d8...` | 404 |
| `github.com/CheyLoveday/odskills` | 404 |
| `raw.githubusercontent.com/CheyLoveday/odskills/HEAD/README.md` | 404 |
| `codeload.github.com/CheyLoveday/odskills/tar.gz/f8a27d8...` | 404 |

The repository is private or deleted; this is not a wrong path. There is also
**no local copy** of `ConcreteDensity.lean`, `LocalRootCounts.lean` or
`RootCRT.lean`:

* `git grep` across all 3295 commits: no hit for `ConcreteDensity`;
* `rg --hidden -i 'concretedensity|localrootcounts|rootcrt'` over the entire
  project directory (repo, `$HOME` container dir, `attachments/`, every
  member directory): no hit;
* the two archives under
  `erdos-code/docs/research/2026-11-29-a343099-completion/source/*.zip`
  contain only `FiniteDensity.lean`, `FormReduction.lean`, `PrimeLift.lean`
  and the prime-transport material;
* the four `odskills/…` trees vendored in the repository contain no
  `ConcreteDensity.lean`.

So the archived *proof body* cannot be replayed, by this member or any other.
Any `roots_card_eq_partialCoeff` in this repository is a reconstruction and
must be labelled as one; anything presented as "the archived proof, recovered"
is not checkable against the archive.

## 2. The native chain does compile — this is the fixed point to build on

`build.py` vendors the import closure of the handoff modules into
`bridge/native/` (byte-identical copies, verified with `sha256`) and compiles
them in topological order with

```
LEAN_PATH=<m5>/bridge/native:$LEAN_PATH lean -R <m5>/bridge/native \
  -o <mod>.olean -i <mod>.ilean <mod>.lean
```

Result: **34/34 modules check** from a clean tree (`find bridge -name '*.olean' -delete`
first; total wall clock 11 m 14 s), including every module of the "source-only
candidate, UNCOMPILED" tree that the root-density argument needs.  Timings from
that clean run:

| module | wall time |
|---|---|
| `FormReduction`, `FiniteDensity`, `A343099.{Target,IssueReduction,Arithmetic}` | 9.9, 12.0, 2.5, 4.1, 4.9 s |
| `Coverage` | 219.7 s (Mathlib-scale computation; dominates the build) |
| `Assembly`, `StatementAudit`, `SignedRepresentation`, `NonsplitLift`, `PrimeNormTwo`, `SplitLift`, `SquarefreeAssembly`, `Closure`, `Constants` | 6.1, 6.4, 5.8, 10.5, 6.8, 7.8, 4.7, 3.7, 5.9 s |
| `OrderedEta`, `CutoffJoin`, `RootDensity` | 5.9, 7.5, 9.5 s |
| `SplitForm`, `SquarefreeBoundary`, `GaussCount`, `FiniteConvolution`, `FiniteHyperbola`, `HyperbolaError`, `RemainingAudit` | 3.6, 8.7, 15.4, 2.8, 3.5, 5.3, 3.7 s |
| `PintzCutoff`, `PeriodicSum`, `JacobiCharacter`, `JacobiAbel`, `JacobiHyperbola`, `PintzJoin` | 13.4, 3.3, 8.3, 7.4, 9.1, 177.7 s |
| `A343099.H2Reconstruction` (h2 tree), `QuadraticRootLift`, `PrimePowerRoots` | 15.8, 12.8, 9.0 s |

(An earlier first-ever run was 2-3x slower per module — 678 s for `Coverage` —
while other swarm members were compiling at the same time; the numbers above
are the uncontended reproducible ones.)

Axiom footprint printed by the sources themselves, all clean:

```
A343099.RootDensity.roots_card_eq                : [propext, Classical.choice, Quot.sound]
A343099.RootDensity.roster_bound                  : [propext, Classical.choice, Quot.sound]
A343099.RootDensity.cutoff_density_from_roster    : [propext, Classical.choice, Quot.sound]
A343099.RemainingAudit.density_from_roots_and_tail: [propext, Classical.choice, Quot.sound]
A343099.RemainingAudit.registered_from_count_and_analytic_inputs : same
A343099.RemainingAudit.exact_target               : [propext, Classical.choice, Quot.sound]
A343099.FiniteConvolution.partialAlt_eq           : [propext, Classical.choice, Quot.sound]
A343099.JacobiCharacter.{period_sum, partialChi_real_bound, nonzero_of_one_le}: same
```

Note for direction (b)/d4: the local root-count layer *does* exist locally and
compiles — `PrimePowerRoots.lift_root_to_prime_power`,
`PrimePowerRoots.lift_distinct_roots`, `QuadraticRootLift.lift_simple_root`.
It is not the missing archived `RootCRT`, but it is a real compiled substitute
for the prime-power part; what is missing is the CRT multiplicativity step, not
the local counts.

## 3. Definition / namespace correspondence — the part that is decidable

Three separate trees in this repository carry the names the archived statement
uses. `bridge/local/Diagnostics.lean` prints the literal definitions; the output
is reproduced here verbatim:

```
def A343099.RootDensity.roots : ℕ → ℕ → Finset A343099.RootDensity.RootData :=
fun d X =>
  {t ∈ Finset.Icc 1 X ×ˢ Finset.Icc 1 X ×ˢ Finset.range X |
    t.1 ^ 2 * t.2.1 ≤ X ∧ t.2.2 < t.2.1 ∧ t.2.1 ∣ A343099.RootDensity.polynomial✝ d t.2.2}
def A343099.JacobiCharacter.chi : ℕ → ℕ → ℤ :=
fun d n => jacobiSym (↑n) d
def A343099.FiniteConvolution.coeff : (ℕ → ℤ) → ℕ → ℤ :=
fun f n => ∑ m ∈ n.divisors, f m
def A343099.FiniteConvolution.partialCoeff : (ℕ → ℤ) → ℕ → ℤ :=
fun f N => ∑ n ∈ Finset.Icc 1 N, A343099.FiniteConvolution.coeff f n
def A343099.PintzCutoff.RootLower : Prop :=
∀ (d : ℕ), A343099.Consolidated.Cutoff.LargeBad d →
    A343099.FiniteConvolution.partialCoeff (A343099.JacobiCharacter.chi d) (d ^ 4) ≤
      ↑(A343099.RootDensity.roots d (d ^ 4)).card
```

`bridge/local/ConcreteDensityBridge.lean` reproduces the archived namespace as a
*redirection layer* (`A343099.ConcreteDensity.roots/chi/coeff/partialCoeff` as
`abbrev`s of the native declarations) and proves the correspondences by `rfl`:

```
roots_eq_native, chi_eq_native, coeff_eq_native, partialCoeff_eq_native : by rfl
partialCoeff_chi_eq_H2 (d X) : partialCoeff (chi d) X = A343099H2.partialCoeff d X  := rfl
chi_eq_H2 (d n)              : chi d n = A343099H2.chi d n                        := rfl
```

All ten declarations of that file report exactly
`[propext, Classical.choice, Quot.sound]`.

**What Mathlib already provides.**  Searching the installed Mathlib for the four
names: `jacobiSym (a : ℤ) (b : ℕ) : ℤ` exists
(`Mathlib/NumberTheory/LegendreSymbol/JacobiSymbol.lean:86`) and is the whole
body of `A343099.JacobiCharacter.chi`; `Squarefree` exists as `Nat.Squarefree`.
There is no `partialCoeff` anywhere in Mathlib, and no `roots` of this shape
(`Cubic.roots : Multiset R` in `Mathlib/Algebra/CubicDiscriminant.lean:391` is
unrelated); the many `coeff` declarations in Mathlib are power-series/linear
coefficients, not divisor sums.  So `roots`, `coeff` and `partialCoeff` must come
from the repository tree, and only the χ layer is imported.

**Which `partialCoeff`?**  There are three declarations with that name:

| declaration | type | accepts `partialCoeff (chi d) X`? |
|---|---|---|
| `A343099.FiniteConvolution.partialCoeff` | `(ℕ → ℤ) → ℕ → ℤ` | yes |
| `A343099H2.partialCoeff` (h2 tree, `H2Reconstruction.lean:50`) | `ℕ → ℕ → ℤ` | no |
| `A343099RealAbel.partialCoeff` (h3 tree, `RealAbelSign.lean:22`) | `ℕ → ℕ → ℤ` | no |

The archived argument shape therefore pins the definition at elaboration time.
`bridge/local/PinFails.lean` is an expected-fail file that produces this:

```
error: Application type mismatch: The argument
  A343099.JacobiCharacter.chi d
has type
  ℕ → ℤ
but is expected to have type
  ℕ
```

Even so, the two orders agree on values (`partialCoeff_chi_eq_H2`, by `rfl`), so
the h2/h3 lemmas (`partialAlt_eq`, `partialAlt_real_eq`, …) remain usable.

## 4. Using the statement on the native consumer (not restating it)

`RootCountStatement` in the bridge file is the archived *type* with the archived
binders, over the native definitions:

```
def RootCountStatement : Prop :=
  ∀ (d X : ℕ), Squarefree d → d % 8 = 3 →
    ((roots d X).card : ℤ) = partialCoeff (chi d) X
```

It is a `Prop`-valued definition: a type, not a proof.  Four compiled theorems
consume it at the native interfaces:

| theorem | conclusion |
|---|---|
| `statement_apply` | the archived binder shape `(d X : ℕ) (hsf) (hd)`, applied |
| `rootLower_of_statement` | `A343099.PintzCutoff.RootLower` (the declared handoff consumer) |
| `displayed_consumer_bound` | the handoff document's displayed form `∑ n ∈ Icc 1 (d^4), ∑ m ∈ n.divisors, chi d m ≤ (roots d (d^4)).card`, by unfolding `partialCoeff`/`coeff` only |
| `rootCount_at_fourth_power` | the literal `hroot` shape of `RemainingAudit.density_from_roots_and_tail` at `f := chi`, `X := d^4` |
| `density_from_statement` | `A343099.Consolidated.Cutoff.Density L` via that native theorem, only the analytic tail `htail` left |
| `h2_from_statement` | `OMA.R_oeis_a343099_R1.H2` via `A343099.PintzCutoff.h2_from_pintz`, given `UpperCount` and `LOneLower` |

That is the "use it on the consumer" requirement discharged *modulo the
statement itself*: the identity is a hypothesis, and no renamed copy of it is
introduced.  The consumer needs only the `≤` direction and gets it
(`rootLower_of_statement` uses `.symm`).

## 5. Acceptance instances (the interface is not vacuous)

Kernel-checked, at the native definitions:

```
rootCountStatement_at_three_four  : ((roots 3 4).card : ℤ) = partialCoeff (chi 3) 4
rootCountStatement_at_eleven_four : ((roots 11 4).card : ℤ) = partialCoeff (chi 11) 4
```

built from `(roots 3 4).card = 3` and `(roots 11 4).card = 4` (`decide +kernel`)
and from `partialCoeff (chi 3) 4 = 3`, `partialCoeff (chi 11) 4 = 4`, which are
derived from `jacobiSym.at_two`, `jacobiSym.mul_left`,
`jacobiSym.quadratic_reciprocity_three_mod_four`, `jacobiSym.one_left` and
`jacobiSym.eq_zero_iff_not_coprime`.  These are interface checks, not the
theorem.

## 6. Collision inventory (why a bare name is unsafe here)

**Duplicate source files.**  Of the 274 distinct `.lean` file names in the
repository, 38 occur under more than one path.  All the candidate/odskills/h2/h3
copies of the root-density files are byte-identical, e.g. `RootDensity.lean`
(`sha256 d68d82264e23…`, 2 copies), `FiniteConvolution.lean` (`f42a4662a80c…`),
`JacobiCharacter.lean` (`a90b13e5dfd8…`).  So a replay may use any of them; the
copies carry no information difference.

**Divergent same-named modules.**  Module name, not file name, is what `import`
resolves, and these differ in content:

| module | copies | note |
|---|---|---|
| `A343099` | `repo/A343099.lean`, `…-h2/lean/A343099.lean`, `…-h3/lean/A343099.lean` | three different files |
| `A343099.Sieve` | `repo/A343099/Sieve.lean` vs `…-h2/lean/A343099/Sieve.lean` | different |
| `A343099.Assembly`, `A343099.Closure` | `repo/A343099/*.lean` vs candidate top-level `Assembly.lean`/`Closure.lean` | different modules, same last component |
| `CatalogueTail` | candidate/catalogue-tail/finite-candidate vs finite-reference | different |
| `ExactTypes` | catalogue-tail vs finite-candidate | different |

Which one `import A343099` means is decided by search-path order, not by the
import graph — `lean --deps` on a file importing `A343099` reports
`…/repo/A343099.olean` with the repository root first, and
`…-h2/lean/A343099.olean` (respectively `…-h3/lean/…`) with the h2 (h3) tree
first.  This is why `build.py` builds from a single vendored root and why the
bridge uses one `LEAN_PATH` root only.

**`open` is partly protective.**  Verified in
`bridge/local/{OpenPrecedence,AmbiguityFails}.lean`:

* in *term* position, with both `A343099.RootDensity` and
  `A343099.ConcreteDensity` open, `roots` is rejected as
  `Ambiguous term … Possible interpretations: A343099.ConcreteDensity.roots …,
  A343099.RootDensity.roots …`, in **both** open orders (exit 1);
* `#check roots`, by contrast, prints one interpretation without complaint and
  silently takes the **first** namespace named: with
  `open A343099.ConcreteDensity A343099.RootDensity` it prints
  `A343099.ConcreteDensity.roots`, and with the order reversed it prints
  `A343099.RootDensity.roots`.

Because the two `roots` here *are* definitionally equal, this instance is
harmless — but the same `#check` output would look identical if they were not.
Every statement in the bridge therefore uses fully qualified names; the
`#check` behaviour is recorded so that no later file relies on it.

## 7. What is *not* settled here

* `RootCountStatement` is not proved here, and no proof of it exists in this
  repository for these definitions.  My file takes it as a hypothesis; the
  proofs belong to directions (a) and (c).
* The archived `LocalRootCounts.lean` and `RootCRT.lean` do not exist locally;
  their role is partly covered by `PrimePowerRoots`/`QuadraticRootLift`
  (compiled, §2), the CRT step is not.
* The two real-analytic suppliers (`htail` / `LOneLower` / `UpperCount`) are
  untouched.
* `roots_card_eq` (`A343099.RootDensity`, compiled, clean axioms) is *not* the
  archived identity: it counts roots against reduced forms, not against
  `partialCoeff (chi d) X`.  Conflating the two would be exactly the
  "renamed equivalent" the task forbids.

## 8. Files and commands

```
build.py                                 import-closure builder (topological, -o/-i)
run.sh                                   exact reproduction script
bridge/native/                           30 vendored modules (byte-identical copies)
bridge/local/ConcreteDensityBridge.lean  the bridge + consumer integration + instances
bridge/local/Diagnostics.lean            #print/#check dump of the native declarations
bridge/local/OpenPrecedence.lean         compiled: #check precedence + qualified statement
bridge/local/AmbiguityFails.lean         expected-fail: term-level ambiguity, both orders
bridge/local/PinFails.lean               expected-fail: type pin on partialCoeff
```

```bash
cd .ultramath/smx1yknqk/m5
./run.sh
```
