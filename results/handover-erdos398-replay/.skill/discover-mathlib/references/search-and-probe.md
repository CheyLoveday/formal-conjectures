# Search and probe runbook

## 1. Bind the environment

From the receiving project's root, inspect its tracked configuration and resolved dependencies. The following are read-only commands for a typical existing Lake checkout; adapt paths for the actual workspace. Do not fetch or update dependencies as a side effect of discovery.

```sh
git rev-parse HEAD
cat lean-toolchain
cat lake-manifest.json
git -C .lake/packages/mathlib rev-parse HEAD
```

Compare the resolved Mathlib commit with the manifest, not just a branch or release name. Read `lakefile.lean` or `lakefile.toml`, the consumer imports and the actual checker rules. Record the allowed execution environment, dependencies and import/axiom policy. If the local checkout is absent, use revision-addressed source or a verified source snapshot; label evidence accordingly. Never claim access to unavailable private projects or transmit them to public search services.

## 2. Bounded search ladder

| Lane | What to search | Evidence and limits |
| --- | --- | --- |
| Exact source | Current imports, local declarations, namespace, symbol names, definitions, docstrings, instances | Actual source at the pin; default-branch GitHub search is a lead only |
| Mathematical concepts | Synonyms, alternate representations, generalized theorem, generic homomorphism, basis or equivalence | Read exact candidate source; preserve extra assumptions |
| Type-directed | Lean `#find` (if imported and available), editor completion, `exact?`, `apply?`, `rw?`, `#check`, `#print` | Search only sees the imported environment; tactic failure or truncation is not nonexistence |
| External discovery | Mathlib documentation, LeanSearch, Loogle or other available indices, relevant upstream work | May be stale or newer than target; verify exact source, type and eligibility; never send private goals to external services without authority |
| Prior work | Receiving repository, authorised related repositories, prior proved lemmas | Bind source pins, exact interfaces, permission and transitive dependencies; distinguish mathematical method from importable proof |

Example shell searches, run only where the relevant local source exists:

```sh
rg -n 'normSq|self_mul_star|basisOneIJK|equivTuple' .lake/packages/mathlib/Mathlib
rg -n -i 'quaternion|four.square|multiplicative norm' .lake/packages/mathlib/Mathlib
rg -n 'Quaternion|normSq' --glob '*.lean' --glob '!.lake/**' .
```

Search relevant namespaces for structures, instances and theorem families, not just `theorem` declarations. For example, a multiplicative norm may be a bundled `MonoidWithZeroHom`, so the supplier of multiplicativity is a generic `map_mul` theorem. Read nearby section variables; they can impose hypotheses absent from the declaration line.

Log source/ref, query or exact path, coverage, returned hits and limitations. A search result is not a proof or a commitment to import. Search sufficient adjacent representations to justify a custom-infrastructure decision; do not require exhaustive traversal of the library for each trivial tactic goal.

## 3. Check and probe

A discovery-only scratch environment can use broader **permitted** imports for indexing, but final supplier admission must be demonstrated under the receiving project's permitted imports. Avoid changing its build files. Example for the pinned quaternion source (not a compilation receipt):

```lean
import Mathlib.Algebra.Quaternion

#check @Quaternion.normSq
#check @Quaternion.normSq_def'
#check @Quaternion.self_mul_star
#check @Quaternion.normSq_star
#check @Quaternion.normSq_smul
#check @QuaternionAlgebra.basisOneIJK
#check @QuaternionAlgebra.equivTuple

example (a b : Quaternion ℤ) :
    Quaternion.normSq (a * b) = Quaternion.normSq a * Quaternion.normSq b := by
  exact map_mul Quaternion.normSq a b
```

If `Mathlib.Tactic.Find` exists at the target pin and is allowed in the probe, `#find` supports result-type patterns. For example, the pinned [Find.lean source](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Tactic/Find.lean) documents `#find _ + _ = _ + _`. Use `exact?` to search for a proof of the current goal, `apply?` to find a lemma that can refine it, and `rw?` to find a rewrite in either direction. Try them on the concrete goal under the selected imports. Inspect the suggested lemma's type, hypotheses and remaining goals, then check the explicit proof step. [Lean library search tactics](https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/#tactic-ref-search)

At Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`, `polyrith` is retired because its Sage service shut down. The pinned source points to `grobner` for Gröbner-basis proofs. Verify the tactic and its imports at the receiving pin. [Pinned Mathlib source](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Tactic/Polyrith.lean)

In an existing, approved local environment, run `lake env lean <path-to-probe.lean>`; otherwise hand the file and exact pins to the approved checker (e.g. odProof in a cloud-only project). Do not execute a local build if policy requires the remote checker. Record the real command, output, exit code, source hashes and pins. Inspect `#print axioms <declaration>` and the receiving theorem's actual axiom footprint when required. An elaborated name confirms visibility, not applicability; a compiled consuming example confirms that particular interface, not the whole mathematical target.

## 4. Decision and re-entry

A wrong assumption (e.g. characteristic zero used over `ZMod p`), mismatch of left/right action, reversed implication, changed statement or forbidden transitive import disqualifies direct use. Try a valid alternate result, an exact adapter, or expose the remaining premise. New infrastructure must be minimal and justified by this ledger, not the absence of a familiar name.

Reuse an earlier ledger only when its goal, mathematical representation, supplier source and project/import policy still match. Recheck after changes to any of them, including a different checker or project. Cache search evidence if useful; do not cache proof admission across changed constraints.
