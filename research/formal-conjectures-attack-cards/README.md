# Formal Conjectures attack cards

Reviewed 2 December 2026. Each of the sixteen cards opens with a **Run directive** that identifies the input domain, witness, owner of each step and stopping point. The card then states the full conjecture, checks the intermediate implications, and gives positive and adverse controls with expected outcomes. It includes its own ODskills and SnakeMath instructions.
[Original tackle list](../formal-conjectures-tackle-list-2026-12-02.md) ·
[Upstream catalogue snapshot](https://github.com/google-deepmind/formal-conjectures/tree/339eb89fa3ccad70e71e864ec31b33ec5810345e)

## Research repositories

| Repository | What to reuse | Pinned starting point |
| --- | --- | --- |
| [E364 Results Ledger](https://github.com/CheyLoveday/E364_RESULTS_LEDGER) | Retained powerful-pair rows for #137 and exact multiplier-key recovery at gaps one to three for #364 and #365. | [Multiplier-pair audit and replay](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/61a9540b2b05b92c6775342f6ce58cf8ce3108a6/docs/research/p0364-word-atlas-w13/ordered-spectrum/multiplier-pair-check.md) |
| [erdos-code](https://github.com/CheyLoveday/erdos-code) | The guarded #364 exclusions and the determinant method being transferred between #365 and #942. | [#364 frontier](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-global-closure-20261119/REPORT.md) · [Shared determinant method](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-cross-erdos-intake/README.md#shared-determinant-method) |
| [Arithmetic Segment Atlas (ASA)](https://github.com/CheyLoveday/ASA) | Prime-segment localisation for #364, guarded fixed-gap Pell returns for #365, and the original square-cell counting setup for #942. | [#364 localisation](https://github.com/CheyLoveday/ASA/blob/d284ad05e3aacb02edc15540ff305f98ba263fd3/docs/FEDERATION.md#5-lab-application-example-e364) · [Guarded Pell returns](https://github.com/CheyLoveday/ASA/blob/d284ad05e3aacb02edc15540ff305f98ba263fd3/maths/GUARDED_PELL_RETURN.md) · [#942 footprint and square-cell results](https://github.com/CheyLoveday/ASA/blob/8e7a88b2e0f5ffe8d1329c2e6790d52d1959d44f/research/FOOTPRINT_E942_DEBRIEF.md) |
| [SPRoUT](https://github.com/CheyLoveday/sprout) | Joins that preserve the literal shared witness and the #942 equal-denominator moment argument. | [Shared-witness rule](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/maths/composition/source-joins.md#exact-shared-witness) · [#942 higher-order gap](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/research/p0942/EQUAL_DENOMINATOR_PROOFS.md#higher-order-closure) |

## Start here

| Card | First decision to make |
| --- | --- |
| [OEIS A063880](oeis-a063880.md) | Can ordered prime supports be exhausted at exactly four distinct primes and valuation two at 2? |
| [Erdős #686](erdos-686.md) | Which length-five points, if any, lift to positive disjoint blocks at ratio 4? |
| [Erdős #938](erdos-938.md) | Can large-kernel interlopers be bounded along the same Pell orbit as the candidate progressions? |
| [Erdős #137](erdos-137.md) | Does the exact length-three join on retained gap-one pairs yield a certified witness? |
| [Erdős #935(iii)](erdos-935.md) | Siegel’s theorem gives finiteness on the selected simultaneous Pell slice. Which integral points lift to the fixed defect profile `(1,1,10)`? |

## Continue existing work

| Card | First decision to make |
| --- | --- |
| [Erdős #364](erdos-364.md) | Do the four marked progressions exclude the guarded coefficient-683 sector at $D=93$? |
| [Erdős #365(ii)](erdos-365.md) | Does a checked graph cover improve the count on one original compact-box interval? |
| [Erdős #366](erdos-366.md) | Can the odd connector meet the cube-full requirement after exact valuation screening? |
| [Erdős #367(i)](erdos-367.md) | Is the middle powerful part subpower on the selected length-three Pell windows? |
| [Erdős #933](erdos-933.md) | Can the inverse-residue endpoint condition be forced at the required scale along unbounded moduli? |
| [Erdős #942](erdos-942.md) | Does splitting a growing-order moment avoid accumulating a power of the height per extra interval? |

## Other transfers

| Card | First decision to make |
| --- | --- |
| [Erdős #943](erdos-943.md) | Can literal representations at one sum be counted by a small set of kernel pairs? |
| [OEIS A038552](oeis-a038552.md) | Orders one and two have larger same-class competitors. How can the comparison extend to higher orders of a prime above 2? |
| [Andrews–Curtis](andrews-curtis.md) | Can one checked family be carried into the upstream move relation with the original endpoints? |
| [Rule 30](rule-30.md) | What rules out a period-two tail on the trajectory from one live cell? |
| [Erdős #634](erdos-634.md) | Does every permitted real contact in a hypothetical 284-tiling survive the mesh encoding? |

## Shared dependencies

- **#137, #364, #935 and #367.** Reuse the square-cube normal form, the
  short-gap source recovery and the valuation bookkeeping where their guards
  apply. The proof targets have different quantifiers. A witness, an
  all-height exclusion, finiteness at a fixed defect and a uniform exponent
  bound each need their own evidence.
- **#364 and #366.** The square-lift theorem in LAB turns a powerful triple
  into an ordered powerful-to-cube-full pair. A global exclusion for #366
  would therefore settle #364. The planned index-three test has a narrower
  domain. [LAB square lift](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/Erdos364/Related/Erdos366/PowerfulTripleSquareLift.lean#L143-L153)
- **#365 and #942.** The smooth modular chart is a candidate supplier for
  one conic determinant step. Its receiving rows, columns and good-prime
  guards must agree before import. The growing-order moment in the #942 card
  remains a distinct counting task.
- **#686 and #938.** A parameter-space solution needs the original arithmetic
  lift. For #686 the lift preserves both blocks and their separation. For
  #938 it preserves the actual Pell index and adjacency in the complete
  powerful-number sequence.

## Coordinate a round

1. **Lead.** Assign the producer and checker from the chosen card. Freeze the source revisions and input digests, original witness identifiers, selected scope, controls, and available effort. If several cards run in parallel, use separate result directories and keep dependent results tied to the exact supplier revisions in **Shared dependencies**. The linked private source repositories require GitHub access.
2. **Producer.** Work through the card’s steps in order. Retain the original witnesses through every transformation, and record the observed outputs of both controls. Keep unvisited or unresolved cases in the result with their exact limits.
3. **Checker.** Read the frozen inputs directly and use the card’s independent check. Report the first mismatch with its literal witness. Verify the inference from the checked result to the selected statement before packaging any evidence.
4. **Lead.** Record the attained scope, witness or certificate, actual controls, coverage and remaining obligation. A result may certify one witness, exhaust the selected domain, refute a proposed argument, or stop at a specific unresolved step. Return that verdict with the producer and checker artifacts and any SnakeMath receipt.

## Using ODskills and SnakeMath

The installed ODskills experimental package
`0.1.0-experimental.h0583c640a97e` supplies the bounded-round brief, the
common-witness checks from `derive-structural-invariants`, and the map-first
closure runbook used for #365 and #942. For a formal transfer,
`audit-lean-correspondence` calls for checking the exact target predicate
and its proof evidence separately. [ODskills project](https://github.com/CheyLoveday/odskills-public) ·
[Source and witness guidance](https://github.com/CheyLoveday/odskills-public/tree/1a8b3d1ce993b4cc1f9e07fea90f1a088d78b105/skills/mathematics/derive-structural-invariants)

1. **Choose one implication.** Give the card’s named ODskill its exact statement, source pin, hypotheses, witness and adverse example. Ask for the first inference that needs an additional premise. For a finite check, specify the covered range and what a missing or failed row would mean.
2. **Prepare the mathematical evidence.** Use the card’s existing project checker or the proposed custom calculation. Retain its inputs, outputs and a second check via the original definitions. For a universal argument, record the proof and the exact finite or imported premises it uses. The P2 example binds a check to its eligible prefix. P3 keeps the trajectories that ended before an answer was known.
3. **Select and inspect the evidence.** Use a campaign-v1 Mathfile with the claim’s revision and scope. Put each selected file’s byte length and SHA-256 in `members`; point a derivation at its evidence digest. When premises concern the same original object, give the joined facts the same witness identity. A simple starting example is the SPROUT count panel. [Example Mathfile](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/examples/sprout-counts/Mathfile.yaml)

From the directory containing that Mathfile, the installed SnakeMath `0.1.0a1` supports these planning commands.

```sh
snakemath --mathfile Mathfile.yaml validate
snakemath --mathfile Mathfile.yaml plan
snakemath --mathfile Mathfile.yaml run --dry-run
```

When a round has produced its evidence, `snakemath --mathfile Mathfile.yaml run` writes a plan, an assessment and a research ZIP. Pass the resulting archive path to `snakemath --mathfile Mathfile.yaml packet verify PATH_TO_RESEARCH_ZIP`. This checks the packet against the selected files. Correctness of the arithmetic, the proof and its transfer to the conjecture is established at the indicated steps on the card. The default policy admits zero derivations. This review inspected sources, checked specific implications and controls, and checked the installed command interface. Campaign execution and Lean replay remain future work.
[SnakeMath campaign format](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) ·
[P2 first-hitting-time example](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/campaigns/formal-conjectures/p2-followup/README.md) ·
[P3 bounded-orbit example](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/campaigns/formal-conjectures/p3-followup/README.md)
