# Erdős #364 · Three consecutive powerful integers

## Run directive

**Catalogue declaration** · `Erdos364.erdos_364` at `339eb89`.

1. **Source reviewer.** Freeze the catalogue statement, the erdos-code 607 archive and 683 follow-up linked below, and both original 403-label rosters. Take $m>0$ with $m\equiv\pm284178891,\pm4797086531\pmod{12556175860}$ and $F=(T_{31m}(12151)+3)/2$. Require $F$ powerful with exact depths 3 at 59 and 103, exactly six coefficient primes at most 100,000, and 683 present with 227, 293, 443 and 607 omitted from the coefficient. Save the revision, archive and input digests and the coverage map as `source-lock.json` and `coverage.json`.
2. **Arithmetic producer.** Freeze both nonzero 683 digits on each signed pair. Emit `phase-contacts.json` and `residuals.json` with the selected 40-probe vectors, every exclusion, and coverage for all four cells (full search counts or a checked projection exclusion). A local phase key is `source revision, signed representative, original m phase, anchor digit`. A full-hit support must lift to one common positive $m$ and the corresponding literal $F$. A proposed triple uses the same integer at each shared vertex, keyed by the original start and recovered endpoints.
3. **Independent checker.** Recompute the periods and roots from modular Pell powering, independently rebuild the 40-coordinate targets, and check each exclusion by projection or by the full complement search. Account for omissions. A planted five-letter sum must survive. A changed late digit must fail the full-vector check. A 683 contact with depth three at 227 must fail the phase rules. Keep the attempted 293 cube-only control and its actual outcome. Write `independent-check.json`.
4. **Reviewer.** Stop with `sector-verdict.md`. Four complete empty residuals and a checked all-height source map support an exclusion of the guarded 683 sector. A full match goes to common-index reconstruction. An uncovered phase or unresolved lift stays open. A factorised triple with all three original marks gives a counterexample to the catalogue statement.

From the local evidence directory, use `snakemath --mathfile Mathfile.yaml validate`, `snakemath --mathfile Mathfile.yaml plan`, and `snakemath --mathfile Mathfile.yaml run --dry-run`. Once the project-owned producer and checker have supplied the selected evidence, use the packaging commands below. The finite search and the implication covering all multiplier heights have their own evidence.

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Closure target

Prove that no natural number $n$ has $n,n+1,n+2$ all powerful, or exhibit a positive $n$ with complete prime factorisations verifying the three marks. Here a positive integer is powerful if every prime divisor occurs to exponent at least two. The Lean target permits $n=0$, whose window contains $2$, so it suffices to settle the positive range. The source also records a stronger gap-growth conjecture with a separate quantifier over the ordered powerful numbers. [Pinned Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/364.lean#L32-L47)

## Existing work and first gap

The Ledger recovers each unordered powerful pair at gaps one to three from its canonical multiplier key. A gap-$1,1,2$ triangle requires the same recovered integer at every shared vertex. The erdos-code frontier has a finite consumer and several uniform exclusions. The later S7 ordinary proof excludes 7 dividing the original left Pell index on its positive odd-index cube domain, updating the older frontier. Use the documented prospective $D=93$ follow-up on exactly six small coefficient primes with 683 present. [Ledger recovery](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/61a9540b2b05b92c6775342f6ce58cf8ce3108a6/docs/research/p0364-word-atlas-w13/ordered-spectrum/multiplier-pair-check.md) · [Global frontier](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-global-closure-20261119/REPORT.md) · [S7 theorem scope](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-kernel-obstruction-20261121/source/e364_s7_frontier_20261120/PROOF.md#theorem-and-exact-scope) · [D93 follow-up](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-d93-six-607-round-20261122/NEXT.md)

ASA’s C10 localises a hypothetical triple in one consecutive-prime segment. Within that segment the two gap-one records still need to reconstruct the same literal middle integer, as required by SPRoUT’s shared-witness rule. The coefficient-683 attack below uses its own arithmetic guards. [ASA localisation](https://github.com/CheyLoveday/ASA/blob/d284ad05e3aacb02edc15540ff305f98ba263fd3/docs/FEDERATION.md#5-lab-application-example-e364) · [SPRoUT shared-witness rule](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/maths/composition/source-joins.md#exact-shared-witness)

## First attack

Can the four marked progressions $m\equiv\pm284178891,\pm4797086531\pmod{12556175860}$ exclude the case with 683 present? Retain a positive original multiplier $m$, a powerful upper value $F=(T_{31m}(12151)+3)/2$, and the exact marks $v_{59}(F)=v_{103}(F)=3$. In the canonical representation $F=c_+^2 z^3$ with $c_+$ cube-free, require exactly six distinct coefficient primes, all at most 100,000. Require $683\mid c_+$ and omit 227, 293, 443 and 607 from $c_+$. Their depths in $F$ may still be positive multiples of three. [Retained 607 source and archive](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-d93-six-607-round-20261122/ROUND.md)

Pin the 403-label rosters, their original divisibility roots and the preceding 607 packet. Verify that the new branch is still uncovered and that every original source in scope supplies an entry in the proposed signed-pair and nonzero-digit residuals. Use ODskills' joint-source method to retain the literal midpoint, the original multiplier and each signed pair through the modular filters. Produce a coverage map, followed by a branch-specific exclusion or an exact survivor record. A survivor of necessary conditions needs reconstruction and all three powerfulness marks before it can qualify as a counterexample. [Exact follow-up domain and phase splits](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-d93-six-607-round-20261122/NEXT.md)

### Strategy to test

**Try to reject a sector with fewer coordinates.** For one signed pair and one 683 digit, project the exact target and all legal companion vectors onto a subset of the 40 probes. Keep every admissible five-companion choice, including each permitted digit. If no permitted projected sum equals the projected target, the checker can certify emptiness from those probes alone. A projected match selects a candidate for the remaining probes. Use the planted full match as a control, then choose a wrong target that agrees on the retained coordinates and differs on an omitted one. That mutation must survive projection and fail the full check. Record the probes that actually rejected each cell before allocating work to the rest.

## Intermediate checks

1. **Checked source map.** Recover each literal endpoint from its tagged gap-$1$ or gap-$2$ pair. A common multiplier key at a triangle vertex needs a common recovered integer there.
2. **Qualified predecessor.** The 607 packet excludes the stated 607 sector at every positive multiplier height, subject to its roster and complete finite search. The residue digit $d=v_p(c_+)$ satisfies $v_p(F)\equiv2d\pmod3$. Thus deleting a coefficient column generally permits cube depth in $F$. Start the 683 round from the two original rosters, including 4159 and 2887. [Predecessor scope and 683 instructions](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-d93-six-607-round-20261122/NEXT.md)
3. **Open.** Certify phase coverage and the whole 40-coordinate complement search for two signed pairs and both nonzero 683 digits. If a genuine source exists, its five companion primes yield one full match. Four empty residuals therefore imply exclusion in this sector once that implication is checked. A hit requires the original multiplier and endpoint marks before it supports a source witness.

## Controls and decision

- **Positive control.** Preserve a marked local contact at the correct 683 digit and test 293 as a candidate cube-only occurrence. The documented 227/683 incompatibility requires 227 to be a unit at a 683 contact, so use 227 as a rejection control.
- **Adverse control.** Mutate the digit or join two edges with the same multiplier but different recovered integers. For example, the multiplier $1$ occurs at $8$ in $(8,9)$ and at $27$ in $(25,27)$.
- **Decision.** Empty residuals with complete coverage exclude the named 683 sector. A surviving relaxation identifies the next reconstruction test. Uncovered phases, larger coefficient primes and other E364 sectors remain open.

## Using ODskills and SnakeMath

Use `derive-structural-invariants` to bind both signed representatives and every probe to the same marked $F$. Use `audit-computational-evidence` to design a checker that independently recomputes periods, roots, and complete vectors and rejects a changed late probe. Freeze the catalogue declaration, the erdos-code pin above, the archive's `inputs/rosters.json` and `FREEZE.json`, and the bounded 683 input and output digests.

The project-owned arithmetic producer would generate phase decisions and the four finite residual inventories. In SnakeMath 0.1.0a1, a `snakemath/campaign-v1` Mathfile can bind those files and their independent readback to a `finite_check` derivation. `snakemath --mathfile PATH plan` shows the selected plan. The installed `run` produces `plan.json`, `assessment.json` and `research.zip` from supplied evidence, and `packet verify` checks that archive. The all-height sector implication needs its own reviewed argument. [SnakeMath format and commands](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Record the source revision, roster digests, joint witness bindings, four residual outcomes and uncovered complement. Use the owner’s existing 683 brief for any subsequent run. SnakeMath’s witness-join and evidence-scope conventions fit this packet. [SnakeMath campaign guidance](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md)
