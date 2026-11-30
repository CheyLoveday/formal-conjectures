# Self review of the moving-point closure wrapper

Authored by coordinator: `lean-workflow` / `lean-statement-audit` review of only
the two new exports in `verification/native/InterfaceAudit.lean`.

- The exact hypothesis is the complete ∀ statement over `LargeBad d`, with the
  same `signPoint M` and real ceiling as the generic proof. There is no
  zero-free, full interval, GRH, classification or undischarged structural premise
  hidden in a custom `def`.
- `target_of_pintzPoint` applies the already checked native
  `lOneLower_of_pintzPoint` to exactly that hypothesis, then uses the proved
  independent `QuaternionTarget.target_of_pintz_lower`.
- `registered_of_pintzPoint` changes to `Target` and produces the same theorem. By
  the existing definitional registered reproduction, its type is
  `RegisteredSpec.MainType`. It does not consume `OMA.main`, its placeholder, an
  upstream merged `OMA.solution` or a public declaration of the same name alone.
- Existing quaternion structure, `RootLower`, the real/positive continuation,
  Lemma-level Pintz bound and coefficient hypotheses are not reintroduced as
  hidden premises. Only the actual moving-point sign remains open.

No assumed successor analytic estimate, source classification or imported free
hypothesis occurs in these two theorems. The review validates the conditional
wrapper, not the missing sign or the registered main theorem unconditionally.
