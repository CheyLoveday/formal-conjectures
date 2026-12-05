# Formal Conjectures attack cards

**A399995 compulsory pair births.** Through position 256, an exact final 5 in the altered-history model needs at least three earlier omitted pairs on a first visit and five on a return. On the genuine sequence, any 5 reached through a value supplied by 3 has index at least 6,696,175. The full exclusion remains open. [Proofs, countermodels and verified rounds](a399995-compulsory-births/README.md)

**A399995 cross-parent witnesses.** Competing parents force a fourth pair at the first 55, and the two suppliers of 3,514 certify a second pair born by its return. An altered history ending in 109, 5 isolates the missing requirement on pair births. The all-index exclusion remains open. [Three rounds, Lean lemmas and replayable evidence](a399995-cross-parent/README.md)

**A399995 governed rounds.** A large child supplied by 2 can never emit 5 from that arrival onward. A dangerous child supplied by 3 requires at least 802,615 prior visits to 2. Three reviewed rounds narrowed both possible visit types. The all-index exclusions remain open. [Proofs, controls and governed packet](a399995-governed-rounds/README.md)

**A399995 first visits.** All 802,499 known positive parents are permanently excluded as sources of 5. Four rounds established the record bound through position 1,502,039 and isolated the first-visit and return terms needed for an all-index proof. [Proofs, counterexamples, continuation and SnakeMath packet](a399995-first-visits/README.md)

**Erdős #467.** The reserve-completion theorem is Lean-checked. Only the team without 2 can use a reserve prime for two holes. The wheel certificates exclude every $x\le20{,}000$. [Matching proof, eight strategies and checked certificates](erdos-467-reserve/README.md)

**A399995 repeat-count attack.** A new record criterion isolates repeat–repeat pairs on the jumps that the 64-term seed cannot protect. The million-term prefix also proves exclusion of 5 and 9 through index 1,002,336. [Proof, controls and SnakeMath packet](a399995-repeat-records/README.md)

**Full-closure pick.** Start with A399995. One bound on new records would exclude both 5 and 9 at every index. All 315 length-three candidates from the retained #137 pair roster have since been rejected. [Full-closure review and evidence](full-closure-review/README.md)

**4 December selection.** The closest ready theorem connects #367(i) and #935(i). The #137 centre lemma also opens an even-exponent case of #936, and a bound on new A399995 records would exclude both forbidden values. The new review ranks these against #398, the mod-four prime race and the other matches. [Which problems can use our existing mathematics?](reuse-review-2026-12-04.md) · [Two solution sketches](solution-sketches-a399995-erdos936.md) · [Executed ODskills round](round-2026-12-04/README.md)

**Erdős #393.** The width-one $O(X^{4/5})$ transfer extends to every fixed width. Counting witnesses with the same number of factors also gives a logarithmic deficit from $n$ on a set of natural density one. [Proof and exact controls](erdos-393.md)

**Erdős #137, four factors.** The only positive start with product squarefree part dividing 6 gives 24. Any powerful witness needs distinct primes at least five with odd exponents in two distinct factors. [Proof, integral-point replay and Lean draft](erdos-137-four-factors/README.md)

**Grimm’s conjecture.** Iterated private-prime deletion reduces the pinned ASA panel to two small matching checks. The three-site analysis reduces large obstructions to scaled square triples. [Proof, Lean draft and replay](grimm-round/README.md)

The sixteen cards below were reviewed on 2 December 2026. Each of the sixteen cards opens with a **Run directive** that identifies the input domain, witness, owner of each step and stopping point. The card then states the full conjecture, checks the intermediate implications, and gives positive and adverse controls with expected outcomes. It includes its own ODskills and SnakeMath instructions.
[Original tackle list](../formal-conjectures-tackle-list-2026-12-02.md) ·
[Upstream catalogue snapshot](https://github.com/google-deepmind/formal-conjectures/tree/339eb89fa3ccad70e71e864ec31b33ec5810345e)

[Choose the next attack](#which-attack-to-run-next) · [Start a Codex chat with an attack card](#start-a-codex-chat)

## Which attack to run next

| If you want… | Start with | What the first round can establish |
| --- | --- | --- |
| A direct proof attempt on a full conjecture | [A399995, the record bound](full-closure-review/README.md) | A uniform bound on record jumps and the verified seed would exclude 5 and 9 at every index. |
| A short symbolic argument with a precise remaining case | [#366, descend to the two half-factors](erdos-366.md#strategy-to-test) | For a least source of index three, test the smaller consecutive pair. Focus on depth one in the left half at 3 or depth one or two in the right half. |
| A reusable formal result | [Andrews–Curtis, forward move correspondence](andrews-curtis.md#strategy-to-test) | Transport the three source moves and the ordered endpoints. A checked forward bridge would carry the existing rank-two theorem for every family parameter. |
| A new counting argument using the powerful-number work | [#943, cross-divisibility at one sum](erdos-943.md#strategy-to-test) | A shared prime has exact depth 2 or 3 in the reduced sum. Test whether grouping by those primes gives a uniform estimate for the kernel pairs that remain. |
| A way to avoid duplicating prior work | [#935(iii), Bennett’s fixed-coefficient theorem](erdos-935.md#first-attack) | The selected square-cofactor slice has the unique start 8. Spend the next round on which other square classes can satisfy the defect conditions. |

For a longer analytic attack, [#933](erdos-933.md#strategy-to-test) admits any unbounded improvement over the reciprocal-height scale. For [#938](erdos-938.md#strategy-to-test), it suffices to show that the large kernels eliminate fewer indices than survive the small kernels, with a strict density margin on the same orbit. Both cards specify the inequality that would justify moving beyond the finite controls.

The 15 catalogue source files used here were unchanged between the original pin and the upstream revision checked on 2 December. The sixteenth card, #634, uses the proposed tiling predicate in open PR #8021. Each card’s **Strategy to test** identifies a calculation, test or transfer to try and the remaining mathematical obligation. [Checked catalogue revision](https://github.com/google-deepmind/formal-conjectures/tree/c6ed9003eae3683c41ecf9834e6c5f5d44d1b48d) · [#634 statement PR](https://github.com/google-deepmind/formal-conjectures/pull/8021)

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
| [Erdős #935(iii)](erdos-935.md) | Which further square classes can occur at fixed defects $(1,1,10)$ after Bennett’s theorem settles the square-cofactor slice? |

## Continue existing work

| Card | First decision to make |
| --- | --- |
| [Erdős #364](erdos-364.md) | Do the four marked progressions exclude the guarded coefficient-683 sector at $D=93$? |
| [Erdős #365(ii)](erdos-365.md) | Which term at the current global exponent $792193/3973536$ would an improved interval estimate lower? |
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
- **#367, #938 and #364.** At a #938 orbit index, the extra endpoint $x_j^2-1$ is the middle in #367. If it is powerful, $x_j^2-2,x_j^2-1,x_j^2$ give a #364 triple. Keep that endpoint as a separately reported event when checking adjacency. [Orbit window](erdos-938.md#strategy-to-test) · [Middle-factor budget](erdos-367.md#strategy-to-test)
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

### Start a Codex chat

Open a Codex chat in the **Formal Conjectures** project and select
`$run-snakemath`. Give the agent the exact Lean declaration and source
revision, the first attack to try, its stopping bound, and the evidence to
return. For one of the sixteen cards, give its path and say which step you
want run. The following prompt selects a worked example from SnakeMath.

> Use `$run-snakemath` and ODskills on `OeisA38771.conjecture2` at
> `fd5737c67684dc91279cdb2d54f7627e5e924b3c`. Test whether the least
> composite offset is below $2p^2$, where $p$ is the next prime. Check
> $n=0$–$9$ and $124$–$150$ in one 240-second local attempt.
> Independently verify minimality and retain the journal and verified packet.

### Which component does what

| Component | Responsibility | What it produces or checks |
| --- | --- | --- |
| Codex with `$run-snakemath` | Select the project Mathfile, invoke the installed CLI, and report the actual evidence scope. | The selected commands, attempt outcome, and packet verification receipt. |
| ODskills | Turn the exact source statement into a bounded attack and identify the implications, witness keys, and controls. Use `audit-computational-evidence` to check the computation’s scope and `audit-lean-correspondence` for a Lean transfer. | A scoped brief and the conditions that evidence must satisfy. |
| Project driver | Check the source revisions and hashes, record the reservation before launching the producer, enforce the shared deadline, compare the independent check, and record the terminal event. | The attempt `Mathfile.yaml`, SQLite journal, stage logs and verdict. |
| Producer and independent checker | The producer works on the card’s exact domain. The checker starts from the same pinned inputs and uses its own derivation, enumeration, or certificate check. | Literal witnesses or covered cases, control decisions, and unresolved rows or arguments. |
| SnakeMath and Snakemake | SnakeMath validates selections, journals attempts, assesses admitted evidence, and verifies packets. Snakemake executes the installed packaging workflow. | The evidence Mathfile selection, `plan.json`, `assessment.json`, and `research.zip`. |

For a new attack, use the card’s producer and checker if they exist. Otherwise the agent supplies them and a driver for the chosen scope. Use `snakemath init` for a starter Mathfile and replace its example with the actual statement, revision, scope, and budget. Select evidence files by byte length and SHA-256. When premises concern one original object, bind them to the same witness identity. Use `snakemath validate`, `snakemath plan`, or `snakemath run --dry-run` to inspect the selection. Put `--mathfile PATH` before the subcommand when selecting a specific file. [ODskills project](https://github.com/CheyLoveday/odskills-public) · [SnakeMath campaign format and journal protocol](https://github.com/CheyLoveday/SnakeMath/blob/7193d3fdc544944446141f6ed0bb982537f57fef/docs/campaigns.md) · [Example evidence Mathfile](https://github.com/CheyLoveday/SnakeMath/blob/7193d3fdc544944446141f6ed0bb982537f57fef/examples/sprout-counts/Mathfile.yaml)

### Worked example from Formal Conjectures

1. **Pin the claim and reduce the window.** For P4, let $Q$ be the product of the first $n$ primes and $p$ the next prime. If $Q+c$ is prime, a prime factor of $c$ below $p$ would also divide $Q$ and hence divide $Q+c$ properly. So a qualifying composite in $c<2p^2\le p^3$ has exactly two prime factors counted with multiplicity. A witness in this window and exclusions of all earlier eligible products certify the true minimum at that index. An exhausted window without a witness leaves larger offsets open. [Pinned Lean declaration](https://github.com/google-deepmind/formal-conjectures/blob/fd5737c67684dc91279cdb2d54f7627e5e924b3c/FormalConjectures/OEIS/38771.lean) · [P4 mathematical reduction](https://github.com/CheyLoveday/SnakeMath/blob/7193d3fdc544944446141f6ed0bb982537f57fef/campaigns/formal-conjectures/p4-followup/README.md#why-the-window-certifies-a-global-minimum-at-each-tested-index)
2. **Reserve and run.** The driver pins the Lean source and OEIS input, writes the attempt Mathfile, and records a `reserve` event with `snakemath ingest`. The producer scans composites with PARI/GP. The checker independently constructs the prime-pair menu, rules out earlier sums, and verifies a primality certificate for each winner. At $n=5$ it rejects the valid later offset $247$ because $221$ already works. [P4 driver and controls](https://github.com/CheyLoveday/SnakeMath/blob/7193d3fdc544944446141f6ed0bb982537f57fef/campaigns/formal-conjectures/p4-followup/run.py)
3. **Package and close the attempt.** The driver writes checked evidence and its local admission policy. `snakemath run` calls Snakemake to assemble the packet. The driver verifies the archive and records the terminal journal event. The top-level Mathfile selects the attempt and its budget. `packet-input/Mathfile.yaml` selects the checked evidence, so use it to verify `research.zip`. A packet verifies the evidence selection and bytes. The checker establishes mathematical minimality. [P4 replay guide](https://github.com/CheyLoveday/SnakeMath/blob/7193d3fdc544944446141f6ed0bb982537f57fef/campaigns/formal-conjectures/p4-followup/README.md#reproduce-and-inspect)

For a fresh attempt on Chey’s machine, use the pinned SnakeMath checkout
and its existing `work/p4-inputs` files. Have `snakemath`, `python3` and
`gp` on PATH. The documented PARI/GP version is 2.17.3. The driver checks
both input hashes before running. See the P4 replay guide if the inputs need
to be fetched.

```bash
cd /Users/chey/Coding_Projects/formal-conjectures
sm=/Users/chey/Coding_Projects/SnakeMath
trial=$(mktemp -d)
out="$trial/p4"

python3 "$sm/campaigns/formal-conjectures/p4-followup/run.py" \
  --inputs "$sm/work/p4-inputs" --out "$out"

snakemath -m "$out/Mathfile.yaml" status --journal "$out/attempts.sqlite"
snakemath -m "$out/packet-input/Mathfile.yaml" packet verify "$out/research.zip"
```

To inspect the retained attempt without rerunning the arithmetic, replay
the two journal events into a temporary database and verify the packet and
process streams. Run this from the same Formal Conjectures checkout.

```bash
sm=/Users/chey/Coding_Projects/SnakeMath
retained="$sm/campaigns/formal-conjectures/p4-followup/results/2026-12-02-r1"
python3 -B "$sm/campaigns/formal-conjectures/p2-followup/readback.py" "$retained"
```

The retained P4 attempt certified minima for all **37 selected indices** in
52.4 seconds of its 240-second reservation. The readback checked 12 process
streams and two journal events. The packet retains the results and
verification counts. A fresh attempt reruns the PARI certificate checks.
The universal semiprimality theorem remains open.
[Retained results and timing](https://github.com/CheyLoveday/SnakeMath/blob/7193d3fdc544944446141f6ed0bb982537f57fef/campaigns/formal-conjectures/p4-followup/results/2026-12-02-r1/summary.json) ·
[P2 first-hitting-time example](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/campaigns/formal-conjectures/p2-followup/README.md) ·
[P3 bounded-orbit example](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/campaigns/formal-conjectures/p3-followup/README.md)
