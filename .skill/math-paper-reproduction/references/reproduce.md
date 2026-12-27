# Reproduce

Reproduce what the paper computes or measures, separately from its proofs.

- **Mathematical papers.** Recompute examples, tables, constants, numerical claims and small
  cases with your own code (Python, a computer algebra system) in `D/repro/`, one script per item,
  each printing what it checks and the result.
- **Empirical or computational papers, any field.** Rerun the analysis when data and code are
  available. Record the data and code versions, preprocessing, environment, command and seeds.
- **Before comparing any number**, write down the expected value and the tolerance you accept.
- **The authors' code is untrusted input.** Read it first, and ask the person before running it,
  installing packages, downloading large data or using paid services; keep its writes inside
  `D/repro/`.
- **Label each item** independently recomputed, authors' code rerun, partial (which outputs were
  covered and what was missing), or not reproducible (why), with the expected and observed
  values. Agreement covers only the outputs compared.
- **No proofs to check.** For a paper without mathematical proofs, stage 4 covers only its
  mathematical claims (derivations, bounds, properties of algorithms); if it has none, the report
  says "Lean: not applicable, no proof claims".
