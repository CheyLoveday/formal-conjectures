# Independent shadow review notes — Erdős 939 r≥6

Scope: semantic/axiom review only. No admission, release, r=4, infinitude, or canonical closure claim.

## Pre-primary semantic freeze

- `semantic-checklist.md` was written and hashed before reading the brief/canonical/candidates.
- SHA-256: `86e1d5dfd1cdd18b259dad0d1efe16efd82a5b0780c77d9408a3ce3aef2b927e`.
- Command: `sha256sum semantic-checklist.md | tee semantic-checklist.sha256`.
- Frozen exact target: `∀ r ≥ 6, (Erdos939Sums r).Nonempty` against the existing canonical `Erdos939Sums`.
- Frozen semantics: `Finset Nat`; card exactly `r-2`; positive distinct members; `Finset.Coprime S = S.gcd id = 1` (joint); `r.Full` of total and every member; universal r≥6 including r=6 and both parities.

## Numeric controls (independently compiled)

Canonical `Erdos939Sums` source was inspected only after the checklist hash. It has exactly the expected conjunct order and definitions.

Direct `lean numeric_import_control.lean` rejected `import FormalConjectures.ErdosProblems.«939»` because no project olean/search path exists (`numeric_import_control.log`). The escaped numeric syntax itself parsed. A full canonical `r=5` replay is therefore NOT_RUN; the permitted basic Nat.Full/Finset alternative was run instead.

The two numeric modules were copied into this shadow directory and byte-diffed to their read-only originals. `Nat.Full` compiled unchanged. `Finset.Coprime` required deleting the absent `Batteries.Data.Nat.Gcd` import in a shadow-only copy (`numeric-finset-coprime-adapter.diff`); its definition and proofs were not changed. Active `lean` is 4.35.0 while the repository `lean-toolchain` says 4.33.1; these are not claimed equivalent environments.

- `api_controls.lean` / `.log`: PASS. Prints `Nat.Full k n = ∀ p ∈ n.primeFactors, p^k ∣ n` and `Finset.Coprime S = S.gcd id = 1`; proves `(6).Full 0` while zero is not positive; joint coprime `{6,10,15}` while `¬Nat.Coprime 6 10`; kernel-computes a concrete 6-full product.
- `adverse_duplicate_control.lean` / `.log` / `.exit`: EXPECTED FAIL, Lean exit 1. Both `[1,1,2].toFinset.card = 3` and `{1,2}.card = 5-2` are proved false by `decide`. Companion positive checks in `api_controls.lean` show length 3 but toFinset card 2.
- `boundary_and_q_controls.lean` / `.log`: PASS. Kernel checks r=6,7,8,9 split coefficients/counts: `(t,last)=(1,40),(1,70),(2,111),(2,167)`. Active prime API is `Nat.exists_infinite_primes`, with proved `∃q>B, q.Prime` and `B>0 → B<q → ¬q∣B`.
- Helper axiom printouts contain only `propext`, `Classical.choice`, and `Quot.sound` unless explicitly noted.

Actual commands are accumulated in `review-commands.log`; compiler output is in adjacent logs. Expected failures are not counted as passing candidates.

## Candidate snapshots and independent replay

Candidate source directory (read-only to this reviewer): `.ultramath/smx9gqm2m/`.

### m1

- `OddIdentity.lean`, SHA-256 `b4bfc5a2054ae8c66a9665d1e8c4e1882ed002186e14511ab8422a3371907a93`: independent PASS (`candidate-review/m1/OddIdentity.independent.log`). General integer odd-binomial identity; standard axioms only. `Core.lean` had the same hash at snapshot time. No Erdos939Sums target.
- `Split.lean`, SHA-256 `aaf49093c049c01aba184fbabd2e6e8f8d122eb5b134cd4bdeae95552283dbe4`: independent PASS (`candidate-review/m1/Split.v1.independent.log`). Proves strict split bound, positivity, injOn, and coefficient sum for t=r/2-2; standard axioms only. No Finset witness/target.
- `Guards.lean`, SHA-256 `34491be7d225c1bf19749dd3b14a7a9849494b68cc8556c81d8c382ccee48914`: independent PASS (`candidate-review/m1/Guards.v1.independent.log`). Leg positivity/factorization and cancellation of a nonzero r factor; standard axioms only. Caller still needs j,k≤r to turn r-j=r-k into j=k.

### m2

- Old `Bridge.lean`, SHA-256 `5118852f10f3f0dd0c1536807b81848280fadbc5dfafb238569b06d61b3a7a9a`: independent PASS for helper lemmas. Supplier's earlier saved log was stale relative to this source; my independent log is authoritative for this snapshot only.
- Later `Bridge.v2.lean`, SHA-256 `bb6117c66eb791b895df68fc2532a58ebce1095c78f57cedfe1f8a7acf838c12`: independent PASS (`candidate-review/m2/Bridge.v2.independent.log`). Adds a verbatim Erdos939Sums definition and `nonempty_of_image` transport. That transport requires hinj, exact source card, a coprime pair, Full sum, and positive Full legs, and concludes only `(Erdos939Sums r).Nonempty` for the fixed given r. It does NOT supply those guards or a universal r≥6 theorem. All printed helper/transport axioms standard only.
- `Index.lean` snapshot SHA-256 `966f05...`: independent FAIL in a newly added constant-map InjOn adverse example (`candidate-review/m2/Index.independent.log`). Supplier then corrected the example.
- `Index.v2.lean`, SHA-256 `2cd2583ef4f264e76c1ed2163fbcd93b782ba2d90b480b02e48d0b8358ef1729`: independent PASS (`Index.v2.independent.log`). `Index.replay.lean` adds only review controls (`Index.replay.diff`), and independently confirms last tags for r=6,7,8,9, including j=r for odd r, and exclusion of j=3. Standard axioms only. This is index card evidence, not numeric distinctness or an Erdos939Sums witness.
- `Split.v1.lean`, SHA-256 `0af572ffa177443a9f7eb3e62a4425e2561e3ff0e0e3902af43745855ef343f2`: independent FAIL (`candidate-review/m2/Split.v1.independent.log`) in `weight_injOn`, `sum_early_weights`, and `sum_weight`. Do not transfer m1's successful Split result to these different bytes.

## Exact unresolved acceptance checks

As of these snapshots, no file has declared/proved `∀ r ≥ 6, (Erdos939Sums r).Nonempty`. Therefore the following remain NOT_RUN for a complete candidate:

1. Exact elaborated target comparison against the frozen statement (including canonical namespace/constant identity).
2. A complete assembly of the integer identity over ℕ with X>Y and no truncated-subtraction gap.
3. Choice of positive B (and q>B prime) satisfying every coefficient/split-weight guard actually demanded by the Full and q-factorization lemmas. `full_mul_pow_of_dvd` requires c∣B, not merely that every prime of c divides B.
4. Full proofs for the diff leg, every unsplit/split leg, and `(X+Y)^r`; positivity for every leg.
5. Numeric transport injectivity/cardinality. Index injOn and split-weight injOn alone do not prove injectivity of the values after multiplication/powers or across tag families.
6. Joint coprimality from an actual coprime pair of witness legs (joint gcd alone is not pairwise coprimality).
7. Sum identity transport through the same image/index bijection used for card.
8. A single theorem universally quantifying all r≥6, with r=6 and odd/even corollary/axiom replays on the final assembled bytes.
9. `#print axioms` on the final target itself (not just helpers), rejecting sorryAx/new or unsafe-trust dependencies.

### Specific distinctness traps for final review

- Split j=3 terms share the same q-adic exponent; they must be separated by distinct split weights and nonzero common-factor multiplication.
- When r is odd, the j=r term is 2*Y^r and has q-adic valuation zero. The diff leg also has q-adic valuation zero when q∤X-Y. Exponent separation therefore cannot separate these two tags. A separate argument is required (for example, Y>1 divides every non-diff odd leg while Y is coprime to the diff leg).
- `leg_factorization_inj` concludes only r-j=r-k; the caller must prove j,k≤r before cancelling truncated subtraction.
- r=6 has t=1 and four legs: diff, j=1, j=5, one split j=3. The early-split list is empty and the last coefficient is 40.
