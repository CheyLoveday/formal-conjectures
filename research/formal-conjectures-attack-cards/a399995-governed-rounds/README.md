# A399995 · what can still produce 5?

**Every large value supplied by 2 is permanently excluded as a source of 5 from that arrival onward.** If a value supplied by 3 later produces 5, then 2 must already have appeared at least **802,615 times** before that child of 3 on the first-visit route, or **802,641 times** on the second-visit route. The first 1,500,000 actual terms contain just two occurrences of 2. The all-index exclusions of 5 and 9 and the uniform record-gap bounds of 7 and 15 remain open. [Pinned Lean declaration](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/OEIS/399995.lean#L105-L113) · [Visit-to-3 proof and counts](rounds/3/THREE-ROW.md)

At a record $w$ emitted at time $t$, let $G=2D_b-F$, where $b$ is its parent's first visit, $F$ its first child, and $D$ counts distinct positive labels. The loss since that visit is $A+2J-2U$. Here $A$ counts new positive pairs summing to the parent, $J$ counts its earlier children already present at $b$, and $U$ counts other new labels after setting aside its distinct new children. Thus $2D_t-w=G-(A+2J-2U)$. At position 706,264 the loss is $4708+2-2(1928)=854$, leaving a gap of 254,583. Each pair can now be assigned to a unique visit interval. A proof that the loss stays at most $G-7$ at every record, including $G\ge7$ at a fresh parent, is still missing. [Repeat-loss proof and control](rounds/2/proof/round2.md)

## The three rounds

| Question | Result | Evidence |
| --- | --- | --- |
| What happens when a record first exposes a sum? | The exact count splits into the support term minus $\lfloor s/2\rfloor$, empty complementary slots, a possible missing midpoint, multiplicity excess and midpoint pairs. At a record of gap 6, only the record itself, even and with all corrections zero, can fail the four-pair test. Histograms with identical multiplicity profiles can lead to 5 or 11. | [Proof](rounds/1/proof/round1.md) · [Matched histories](rounds/1/adverse/round1.md) · [Seed replay](rounds/1/seed-review.json) |
| Can chronological charging absorb the loss on a repeat? | Each new positive pair has a unique sum and birth time. Consecutive visits divide those births into disjoint intervals. The genuine loss of 854 is recovered exactly. A modified row at 80 passes the aggregate count but misses its first deadline. Any fixed genuine prefix and any finite depth of half-guarded incoming edges still permit opposite relaxed outcomes if the intervening departures are free. | [Time intervals and remaining inequality](rounds/2/proof/round2.md) · [Arbitrary guarded depth](rounds/2/GUARDED-SUFFIX.md) · [Complete inverse menus](rounds/2/adverse/round2.md) |
| What must happen on an actual visit emitting 5? | At visit rank $r$ the child equals $2r$ plus the positive pair count. Only $(r,R)=(1,3)$ or $(2,1)$ can give 5. The $j$th departure from 2 emits $2j$ and already has at least $j$ positive pairs at that sum for $j\ge3$. The 3-row restriction further narrows its possible suppliers. | [Proof on the source](rounds/3/proof/round3.md) · [Quantitative restriction](rounds/3/THREE-ROW.md) · [Second-visit controls](rounds/3/adverse/round3.md) |

For example, two relaxed histories give $100\to155\to2\to6\to16\to154\to155\to5$ and $100\to155\to3\to6\to15\to150\to155\to5$. Their first visits to 155 have zero and one positive pair respectively. Both return with exactly one. Enforcing the earlier departure from 16 in the first construction, or from 15 in the second, introduces a complementary label that destroys the proposed history. A source proof still needs a reason why the required complementary positions, or a missed deadline that prevents the visit, must occur in **every** surviving source history. The tested incoming row alone supplies only three of the 64 positive pairs at the genuine first arrival at 85. [Excursion details](rounds/3/adverse/round3.md) · [Source controls](rounds/3/proof/round3_checks.json)

## Use the campaign

The plan was pushed before the first reservation. A mathematical controller gave a proof worker and an adversarial worker a separate brief after each reservation. ODskills supplied the structural-invariant and falsification methods. Use the time intervals in Round 2 when assigning pair witnesses and test a proposed strengthening against both ordered excursions in Round 3. The controller picked the next question from the two actual returns. Root independently reviewed each submission. The installed SnakeMath v2 workflow ran Snakemake for all three rounds, retained the returns and reviews, and generated and dispatched two governed follow-ups. The controller sent worker assignments through agent messages. The imported eight-node board documents the earlier workflow. [Prospective plan](PLAN.md) · [Controller decisions and board](rounds/3/controller/READOUT.md) · [Imported board](inputs/board.json) · [ODskills and companion repository links](../README.md#research-repositories)

SnakeMath admitted the slot identity and the interval-accounting lemma as reviewed arguments. The last card retained the narrower source results and the open residual. Lean 4.35.0 separately compiled and kernel-replayed the slot arithmetic and the exact formulas at 2 and 3 in the standalone source model. The upstream Lean project build and a formal proof of the universal target remain outstanding. [Formal coverage](rounds/3/lean-checks.json) · [Native research packet](workflow/research.zip) · [Verified workflow receipt](workflow/receipt.json)

From this directory, use the installed SnakeMath revision `cea4f8351ea8feb9d4461f35c7393e1a712222ac` to verify offline. The verifier checks the three-card lineage, all nine database events, hashes of both workers' files and both earlier packet reconstructions. It challenges the final archive by altering a member. The local allocation is needed only to continue live scheduling. [Frozen checkpoint](workflow/checkpoint.json) · [SQLite journal](workflow/attempts.sqlite) · [Campaign protocol](https://github.com/CheyLoveday/SnakeMath/blob/cea4f8351ea8feb9d4461f35c7393e1a712222ac/docs/campaigns.md)

```sh
python3 -B workflow/verify.py
python3 -B rounds/1/replay_seeds.py
python3 -B rounds/2/guarded_suffix.py
```

For the large-source checks, set `table` to the pinned [Irvine gzip](https://oeis.org/A399995/a399995_1.txt.gz). The committed continuation supplies terms 1,000,001 through 1,500,000. Both checks below authenticate the input bytes. The adjacent first-visit checker rebuilds the frozen pair-count cutoffs using gmpy2. [Earlier source verification](../a399995-first-visits/README.md#replay)

```sh
tail_file=../a399995-first-visits/continuation.txt.gz
python3 -B ../a399995-first-visits/direct_visits.py "$table" --tail "$tail_file"
python3 -B rounds/3/three_row.py "$table" "$tail_file"
python3 -B rounds/3/controller/verify_three_budget.py "$table" "$tail_file"
python3 -B rounds/2/proof/round2_checks.py "$table"
python3 -B rounds/3/proof/round3_checks.py "$table"
PYTHONPATH=rounds/1/adverse python3 -B rounds/2/adverse/round2.py
PYTHONPATH=rounds/1/adverse:rounds/2/adverse python3 -B rounds/3/adverse/round3.py
```

For standalone Lean replay, run the following from the same directory.

```sh
trial=$(mktemp -d)
(cd ../a399995-first-visits && lean +leanprover/lean4:v4.35.0 -DwarningAsError=true -o "$trial/FirstVisits.olean" FirstVisits.lean)
(cd rounds/1 && lean +leanprover/lean4:v4.35.0 -DwarningAsError=true -o "$trial/ComplementSlots.olean" ComplementSlots.lean)
(cd rounds/3 && LEAN_PATH="$trial" lean +leanprover/lean4:v4.35.0 -DwarningAsError=true -o "$trial/SmallRows.olean" SmallRows.lean)
LEAN_PATH="$trial" leanchecker +leanprover/lean4:v4.35.0 -v ComplementSlots
LEAN_PATH="$trial" leanchecker +leanprover/lean4:v4.35.0 -v SmallRows
```
