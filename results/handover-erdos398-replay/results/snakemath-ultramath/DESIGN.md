# Ultramath-native SnakeMath integration

Status: reviewed design and tested prototype, adapter schema v1  
Tested with: SnakeMath 0.1.0a1, Snakemake 9.20.0, Python 3.12.14, Lean 4.35.0

## 1. Decision

**Ultramath remains the only agent scheduler and research coordinator. SnakeMath supplies deterministic contracts, evidence checks, ordered state, and portable packets.**

The integration must not create a second agent control plane. In particular:

- no Snakemake rule calls `ultramath_start`, `ultramath_stop`, or `ultramath_verdict`;
- SnakeMath does not assign work to members or decide which model to run;
- Ultramath members do not write the SnakeMath journal, admissions, or reviews;
- an accepted Ultramath report is a candidate, not automatically a qualified SnakeMath return;
- SnakeMath qualification and admission remain distinct governance steps;
- the lead Ultramath agent is the only lifecycle owner and the only journal writer.

The current SnakeMath runner uses Snakemake with `--cores 1` and deterministic local rules. This is not a limitation on Ultramath research parallelism. Snakemake handles reproducible ingestion and publication; Ultramath handles open-ended exploration.

## 2. Responsibilities

| Component | Role | May run concurrently? | May write SnakeMath authority? |
| --- | --- | --- | --- |
| SnakeMath `validate`, `source`, `plan`, `status` | Read frozen campaign context | Yes, read-only | No |
| Adapter `schedule` | Propose card-to-swarm assignments | Read-only planning | No |
| Adapter `brief` | Compile one assignment and its frozen inputs into an Ultramath task | Read-only planning | No |
| Ultramath lead | Select assignments, start/stop swarms, judge reports | Yes, across reports and swarms | Sole writer when ingesting |
| Ultramath members | Explore distinct proof, refutation, computation, or review directions | Yes | No |
| Lean, finite computations, and other checkers | Check exact artifact bytes | Yes, in isolated directories | No |
| Adapter `normalize` | Bind a checked report to campaign/card/attempt identities and UTF-8 artifacts | Local, side-effect limited to output JSON | No |
| Adapter `review` | Record a separate review attestation after actual checks | Local, side-effect limited to output JSON | No |
| SnakeMath `run --round` | Validate and apply selected returns/reviews in order | **No overlapping writer on one authority** | Yes |
| SnakeMath `assess`, `packet verify` | Recompute assessment and packet integrity | Yes, after the selected checkpoint | No |

### Different kinds of shared state

- The **Ultramath board** contains working directions, leads, partial findings, and unverified claims. It is research memory.
- The **SnakeMath journal** contains ordered attempt and review events. It is governance state.
- The **SnakeMath derivation graph** closes only over exact claim revisions, reviewed evidence, and independently admitted routes.
- A board finding enters SnakeMath only through the checked return/review protocol below.

## 3. Ultramath-led protocol

### 3.1 Freeze the campaign independently

A campaign owner selects the Mathfile, source members, cards, budgets, allocation authority, and admission policy. The adapter does not generate or relax these choices.

### 3.2 Propose a schedule

The lead runs the adapter against a frozen SnakeMath checkpoint. The output is only a proposed `snakemath-ultramath/schedule-v1` document. It must be persisted before starting agents so that attempt identifiers and delegation can be reconciled after interruption.

### 3.3 Delegate through Ultramath

For each selected card, the lead renders `brief.md` and calls `ultramath_start` explicitly. One card maps to one swarm and one SnakeMath attempt. The lead chooses the model; the schedule never overrides the user's model selection.

Members receive the same exact task and register genuinely different directions. Their work directories, proof attempts, and local checks can proceed in parallel. Suggested direction names are a vocabulary, not fixed member assignments.

### 3.4 Judge reports as they arrive

The lead reads the cited files and reruns available checks. Accepting one member does not require stopping the others; the lead may retain independent checks or finish the swarm when more exploration has no value.

Rejected reports receive a concrete gap. Losing directions within an otherwise successful swarm remain research history, not additional SnakeMath attempts. If every direction fails, the lead may construct an honest residual or obstruction return.

### 3.5 Normalize the selected candidate

After accepting a candidate, the lead constructs the normalized member report and verifies:

- campaign, card, checkpoint, and attempt bindings;
- artifact hashes and exact UTF-8 bytes;
- member-local path containment and absence of aliases;
- elapsed wall time against the card reservation;
- allowed return kind and assigned conclusion lanes;
- separate lead-produced verification artifacts.

The adapter emits a strict SnakeMath return and embeds the normalized report at `ultramath/provenance.json`. JSON Schema validation checks structure only; it is not mathematical verification.

### 3.6 Review independently

A non-author reviewer or mechanical checker examines the exact return. For a proof candidate, compilation of the unchanged source is a strong `INDEPENDENT_CHECK`. A textual proof still requires careful `INDEPENDENT_REVIEW`.

A qualified return cannot use `SELF_REVIEW`. The review binds `sha256(canonical_json(return))` and every reviewed derivation identity. Admissions are selected independently; the adapter never creates them.

### 3.7 Apply through one writer

The lead first runs SnakeMath with `--dry-run`, then applies the same return/review pair with `run --round`. There must be no concurrent `run --round` or `--advance` process against the same allocation authority.

Parallel research therefore ends at a narrow, ordered ingestion boundary. SnakeMath preflights a selected batch, but receipt application remains serial. Duplicate delivery is acceptable only when it is byte-identical to the already recorded attempt phase.

### 3.8 Schedule the next evidence wave

Qualified adaptive findings deterministically produce child cards. The next adapter scheduling pass offers those children to Ultramath. SnakeMath does not execute the mathematical follow-up itself. Avoid overlapping `--advance`; explicit waves preserve Ultramath's control over delegation.

Only after qualification and independent admission can the new evidence ground a claim. Packet export and verification then freeze the result. `release` and `owner_acceptance` remain `NOT_REQUESTED` unless a separate owner process selects them.

## 4. Scheduling rule

The scheduler takes a SnakeMath round plan and its `checkpoint_sha256`.

### 4.1 Eligibility and priority

A card is eligible only when its SnakeMath `stop_reason` is `null`. Existing attempts with `reserve`, `unknown`, or `retained` states must be recovered or completed, not duplicated. Qualified or budget-stopped cards are deferred with their SnakeMath reason.

Cards retain authored campaign order. Adaptive children follow their parents in the round plan. This deterministic order represents campaign priority; the scheduler does not invent mathematical priorities.

### 4.2 Resource caps

Defaults in the prototype:

- maximum new swarms: `S = 1`;
- global active Ultramath member cap: `U = 6`;
- requested members per swarm: `M = 4`;
- model-call limit per member: `B = 100`.

All can be selected explicitly within the implemented limits. If `A` members are already active outside this schedule, `U - A` slots remain. Each assignment receives

`members = min(M, 16, remaining_member_slots)`.

Fewer than two available slots defers the card with `ULTRAMATH_MEMBER_CAP`. Exceeding `S` defers with `ULTRAMATH_SWARM_CAP`.

For card reservation `seconds`, the proposed swarm deadline is

`minutes = min(1440, floor(seconds / 60))`.

If `minutes < 5`, the card is deferred with `ULTRAMATH_MINIMUM_FIVE_MINUTES`. The floor and cap ensure that the Ultramath deadline cannot exceed the SnakeMath card reservation. Actual elapsed wall time may be shorter and is measured by the lead.

### 4.3 Project campaign budgets before parallel start

Each proposed assignment immediately charges its full future reservation for scheduling purposes:

- `existing_attempts + proposed_assignments <= total_attempts`;
- `sum(existing_reserved_seconds) + sum(proposed_card_seconds) <= total_seconds`.

Without this projection, two individually eligible cards could overcommit one parent budget when their returns are later ingested. Failures use `PROJECTED_ATTEMPT_BUDGET` or `PROJECTED_WALL_BUDGET` rather than starting work SnakeMath cannot admit.

### 4.4 Stable attempt identity

For campaign hash `C`, checkpoint hash `K`, and card hash `H`, the attempt is

`um-SHA256(canonical_json({schema: "snakemath-ultramath/attempt-v1", campaign_sha256: C, checkpoint_sha256: K, card_sha256: H}))`.

The exact preimage is in `adapter.py`. Repeating a scheduling pass on unchanged state gives the same assignment and attempt. A terminal journal update changes the checkpoint and therefore subsequent attempts.

Before starting a swarm, the lead must reconcile this document with active assignments. Stable identity prevents accidental duplicate delivery; it does not justify launching the same attempt twice.

### 4.5 Scheduling examples covered by tests

| Situation | Required outcome |
| --- | --- |
| Two 600-second cards, two attempts, but only 1000 total reserved seconds | Assign the first; defer the second with `PROJECTED_WALL_BUDGET` |
| Six-member global cap, five externally active members | Start no member; defer with `ULTRAMATH_MEMBER_CAP` |
| Card reservation below 300 seconds | Defer with `ULTRAMATH_MINIMUM_FIVE_MINUTES` |
| Unchanged campaign and checkpoint | Byte-identical schedule and stable attempt |
| Qualified parent with a 300-second adaptive child | Defer parent as `QUALIFIED_RETURN`; offer child in the next wave |

## 5. Adapter schemas

The versioned local schemas are:

- [`schedule.schema.json`](schedule.schema.json): proposed assignments and explicit deferrals;
- [`ultramath-report.schema.json`](ultramath-report.schema.json): coordinator-normalized candidate report.

The `$id` values use `example.invalid`; they are identifiers, not network dependencies.

### 5.1 Schedule assignment

Each selected assignment contains:

- full SnakeMath plan card and its SHA-256;
- canonical retained parent returns for any adaptive input hashes (`input_returns`);
- stable attempt identity;
- round and reservation seconds;
- members, minutes, and member steps;
- suggested direction vocabulary;
- campaign and checkpoint hashes in the enclosing schedule.

Every unscheduled card has a structured deferral reason. There is no silent dropping.

### 5.2 Normalized member report

Required identity fields are `campaign_sha256`, `card_sha256`, `attempt`, `swarm`, `member`, `direction`, and `model`.

The candidate selects a SnakeMath `kind`: `proof_candidate`, `counterexample`, `finite_result`, `obstruction`, or `residual`. It also supplies scope, residual text, stop reason, exceptions, and an explanatory summary.

Each artifact has:

- a safe relative `path` in the assigned member directory;
- a portable artifact `name` in the SnakeMath return;
- the SHA-256 of its exact bytes.

Artifacts must decode as UTF-8. The adapter adds the normalized report as provenance and may add lead-produced verification text.

An optional derivation selects one evidence artifact and one or more assigned conclusion lanes. Version 1 deliberately supports only leaf derivations with no premises and no witness joins. More complex derivation graphs require a new schema version, not hidden inference by the adapter.

Optional adaptive `obligations` use SnakeMath's existing trigger vocabulary. In the installed wheel, `obligations[].claim` and governed return exception `claim` values are checked against `Campaign.revisions` keys, which are **lane identifiers** such as `main`. The adapter test covers this behavior.

### 5.3 Generated SnakeMath records

`normalize` emits the exact fields required by `snakemath.rounds._return`, including `observed.wall_ms` and `native_assurance`. The installed wheel requires `native_assurance: NOT_RUN`; a separately run Lean check is retained as a verification artifact and review basis, not misreported as SnakeMath-native assurance.

`review` emits `return_sha256`, `decision`, `basis`, `reviewer`, `findings`, and reviewed derivation identities. Rejected reviews contain no qualified derivation IDs.

## 6. Parallelism and failure handling

- **Inside a swarm:** members work simultaneously on different directions and may share leads on the board.
- **Across swarms:** independent cards may run together only within member, swarm, attempt, and wall-budget caps. The prototype defaults to one swarm.
- **Verification:** reports can be checked while other members continue.
- **Ingestion:** a single lead serializes journal writes. Do not mistake this for serializing research.
- **Compute capacity:** members share the VM's CPUs and memory. More agents can reduce throughput; concurrency caps must be measured rather than assumed optimal.
- **Crash or restart:** reconcile `.ultramath`, the persisted schedule, and SnakeMath status. Resume an interrupted swarm where possible. Finish an existing reserved attempt instead of creating another.
- **Stale report:** reject changed campaign/card/attempt bindings. Never edit an old return to fit a new campaign.
- **Late report:** reject `wall_ms > card.seconds * 1000`.
- **No candidate:** return an accurate residual or obstruction, or record a rejected attempt. Never convert silence into a proof.
- **Conflicting qualified evidence:** keep the returns distinct and review the mathematical conflict; do not overwrite journal history.

## 7. Prototype files and commands

[`adapter.py`](adapter.py) imports the installed SnakeMath package. It never starts a swarm and never invokes SnakeMath ingestion itself.

For a real governed Mathfile:

```sh
ADAPTER='.research-venv/bin/python results/snakemath-ultramath/adapter.py'

$ADAPTER schedule \
  --mathfile research/Mathfile.yaml \
  --authority research/allocation \
  --active-member-cap 6 --max-swarms 1 \
  --members-per-swarm 4 --member-steps 100 \
  --schedule-out .scratch/um/schedule.json \
  --plan-out .scratch/um/plan.json

$ADAPTER brief \
  --schedule .scratch/um/schedule.json \
  --card-id CARD_ID --output .scratch/um/CARD_ID.brief.md
```

The lead then reads the assignment and calls `ultramath_start`; there is intentionally no shell command for that operation.

After checking a report:

```sh
$ADAPTER normalize \
  --schedule .scratch/um/schedule.json --card-id CARD_ID \
  --report .scratch/um/CARD_ID.report.json \
  --artifact-root .ultramath/SWARM/m1 \
  --wall-ms ELAPSED_MS \
  --lead-artifact verification.txt=.scratch/um/CARD_ID.verification.txt \
  --output .scratch/um/submissions/CARD_ID.json

$ADAPTER review \
  --submission .scratch/um/submissions/CARD_ID.json \
  --decision QUALIFIED --basis INDEPENDENT_CHECK \
  --reviewer 'lead coordinator with named checker' \
  --findings 'Exact artifact bytes compiled unchanged; statement and hashes checked.' \
  --output .scratch/um/reviews/CARD_ID.json

.research-venv/bin/snakemath \
  --mathfile research/Mathfile.yaml --authority research/allocation \
  run --round ROUND_ID \
  --submissions .scratch/um/submissions --reviews .scratch/um/reviews \
  --directory .scratch/um/work --dry-run
```

Remove `--dry-run` only after the same files pass preflight and the lead confirms single-writer ownership. Admissions and packet release remain separate owner-controlled operations.

## 8. Verification results

Run the reproducible suite:

```sh
TMPDIR="$PWD/.scratch/snakemath-ultramath-tests" \
  .research-venv/bin/python results/snakemath-ultramath/test_adapter.py
```

Current result: **11 tests passed**. Coverage includes:

- schema rejection of unknown fields;
- deterministic schedule and attempt generation;
- self-contained brief generation;
- full adapter CLI schedule/brief/normalize/review flow;
- projected wall-budget and external-member caps;
- sub-five-minute deferral;
- artifact tampering and stale binding rejection;
- late-report and self-review rejection;
- Lean compilation of exact proof bytes;
- real SnakeMath dry-run and verified journal application;
- qualified adaptive child generation, next-wave scheduling, and child briefs containing the exact retained parent return;
- independently admitted grounded assessment;
- deterministic research packet export and verification.

A separate **live Ultramath artifact test** used swarm `smx76vzmv` with three `moonshotai/kimi-k3.1-pro` members. They independently registered direct rewriting, `omega`, and `ring` directions. All three submitted exact standalone Lean proofs; the lead independently compiled all three unchanged and accepted them.

The selected m1 direct-rewriting proof was normalized and passed real SnakeMath dry-run, verified ingestion, grounded assessment, and packet verification:

- proof SHA-256: `f47dcad9d8e2135f312811f60f347f716a6cf34964eefb51475f26f9a771213c`;
- return SHA-256: `6bbd7a08dec1cbde91efa66a51e87ee246c32a2a7d9095da3043e564d345c226`;
- packet SHA-256: `042883b42374727935f565a6dd9ed45c4a6eb2d3d24497d7c07eb61795c593a6`;
- final card stop reason: `QUALIFIED_RETURN`;
- disposition after fixture admission: `GROUNDED`;
- release: `NOT_REQUESTED`.

See `live-test/result.json`, the exact proof and return/review records, verification log, and command log in this directory.

### Scope of the live claim

The agents were launched from an equivalent controlled mathematical task before the schedule/brief renderer existed. The live portion therefore proves:

`real parallel member artifacts -> lead verification -> adapter normalization -> real SnakeMath ingestion and packet verification`.

It does **not** claim that the adapter autonomously launched those agents. Scheduling and brief generation are covered independently by the 11-test fixture suite. The admission used in both controlled tests exercises SnakeMath mechanics; it is not owner acceptance of a real research campaign.

## 9. Limits before production use

1. The adapter intentionally leaves `ultramath_start`, verdicts, and ingestion to the lead. A future integration may add a tool wrapper, but it should not move scheduling into Snakemake.
2. Version 1 handles leaf proof/finite derivations only. Premises, witness compatibility, and multi-artifact mathematical dependencies need explicit schemas and adversarial tests.
3. Brief generation currently inlines selected UTF-8 inputs. Production use needs source-size limits and a safe artifact-bundle mechanism for large campaigns.
4. Artifact and budget caps are local policy values, not measurements of token cost or provider price. SnakeMath currently reports zero provider budget and does not account for Ultramath model use.
5. Reviewer independence is a procedural guarantee, not something JSON Schema can enforce. Record who checked which bytes and how.
6. Multi-swarm execution has been designed and budget-tested but not load-tested on this VM. Start with one swarm and measure throughput.
7. The prototype imports SnakeMath Python modules whose interfaces may change. Pin the tested wheel and rerun the suite on every upgrade.
8. No real open mathematical claim was researched. All claims were known-answer controls.
