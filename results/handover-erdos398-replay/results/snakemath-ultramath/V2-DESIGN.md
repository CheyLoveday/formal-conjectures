# Bounded SnakeMath–Ultramath v2 preflight layer

## Scope

`adapter_v2.py` adds strict lead-side reconciliation for the six operational gaps found in the controlled ensembles. It does not start or stop agents, write a SnakeMath journal or admission, request release/owner acceptance, or execute commands found in a manifest.

The original schedule, member-report, attempt identity and SnakeMath return/review shapes are unchanged. V1 remains available as a legacy serializer/attestation path, not as evidence that v2 checks happened. The strict v2 path currently qualifies only `proof_candidate` and `counterexample` returns. `native_assurance` stays `NOT_RUN`.

Finite-result qualification, multi-hop derivations, general semantic assurance and production multi-swarm scheduling remain out of scope.

## Launch is two stages

### 1. Requested-only, before launch

Use `requested_launch_preflight` or `launch-check --requested-only`. Its input contains `role` and `requested` for each proposed cohort but no `actual` object. It checks:

- all limits and model fields are explicit: members, minutes, member_steps;
- exactly one scheduled attempt and matching schedule hash;
- primary values match the schedule;
- unique requested primary/shadow/monitor roles;
- external allocations match their actual members and are not `UNKNOWN` or already allocated to this attempt;
- requested ensemble members plus actual external members fit the cap;
- current/persisted plan equality, preferably from a fresh authority read.

No host defaults are substituted. No launch is attempted.

### 2. Actual roster, after a host launch returns

The full `launch-roster-v2` document records both `requested` and `actual` values, actual swarm/model/start timestamps, and exact member identities/directions/roots/statuses. Reconciliation requires requested/actual equality, actual roster/card limits, unique cohort/roles/roots and correct external totals. It then rechecks the current plan.

Primary, shadow and monitor cohorts deliberately sharing one attempt are allowed. Duplicate primaries or undeclared cohorts for that attempt are rejected. The function does not infer a fresh-role situation from a deterministic attempt ID alone.

The adapter cannot prevent an agent from starting before these returned values are reconciled. A wrong launch must be stopped by the lead; v2 blocks downstream use rather than silently accepting it.

## Freshness and exact replay

`authority_current_state` reloads the Mathfile and uses `rounds.journal` and `rounds.planned` to recompute state. The operational CLI requires `--authority`; direct library calls without it are comparison fixtures using explicit supplied-state JSON, not a fresh-host guarantee.

Before launch/ingestion, the strict checks cover:

- the schedule's source-plan hash against the exact persisted plan;
- unchanged current checkpoint/plan bytes;
- current roster and schedule bytes, including the same approved global cap/external count;
- supplied replay rows are accepted only when their bytes also match the freshly read authority history.

After an earlier application, an exact retry is accepted only as `IDEMPOTENT_RECORDED`: the current record must contain one retained return and one terminal review with byte-identical content and a consistent action. Changed return/review bytes under the same attempt fail. Launch cannot use an idempotent retry to create new work.

## Identity and size binding

Normalization requires:

- primary swarm/member/direction/model matching the actual roster;
- an exact canonical `.ultramath/<swarm>/<member>` artifact root;
- a separately retained raw-report snapshot outside the member root;
- an observation timestamp no earlier than the actual primary start; wall time is derived rather than accepted as an unchecked duration;
- report artifacts of the correct UTF-8 path/name/hash with retained v1 alias protections.

Selected report/artifact bytes move to the normalized return using the unchanged v1 normalizer. A separate `normalization-receipt-v2` binds raw-file hashes, roster/schedule/plan hashes, root identity, actual start/observation timings and final return hash.

Safe briefs JSON-encode source and retained-return text. Embedded headings/fences and requests remain data, not protocol. This is representation defense, not fresh-agent behavior proof. Card protocol outside the data still controls actions.

Limits, measured as UTF-8 bytes:

| Channel | Limit |
| --- | ---: |
| Source inputs | 16 |
| Aggregate source-input bytes for a brief | 65,536 |
| Overall safe-brief bytes | 262,144 |
| Report artifact count | 16 |
| Single report/lead artifact or raw report | 65,536 |
| Aggregate member/lead artifact bytes | 131,072 |
| Final canonical return | 262,144 |
| Gate-event detail JSON | 4,096 |

Size metadata is checked before reading ordinary files where feasible. Exact bytes/counts are checked again after reading; failures do not truncate or replace text.

## Acyclic verification chain

The evidence order is:

```text
schedule + current authority + roster + raw report/artifacts
        -> normalized native return
        -> lead-owned verification manifest
        -> native SnakeMath review
        -> separate hash-linked gate event
```

The manifest is never embedded into the return it authenticates. It binds:

- the final return and candidate identity;
- the actual lead or shadow reviewer and independence basis;
- toolchain and evidence status (`CURRENT`, `SUPPLIED`, `HISTORICAL`);
- command, exit code, outcome and target artifact hashes;
- exact retained stdout/stderr file hashes;
- the derivation IDs supported by every check.

A shadow reviewer must be present in the actual shadow cohort. Lead and reviewer identities must not equal the candidate author identity. A qualified proof requires actual `compile`/`exact_replay`; counterexamples require a real witness check. With two derivations, evidence for only one is rejected rather than silently qualifying both. Counterexamples must still have a successful check even with zero derivation IDs.

Checks are data: `review_strict` never executes their commands. A manifest schema pass is evidence linkage, not proof that a historical command ran or that independence was host enforced.

## Gate logs

`GateLog` appends one canonical JSON object per line. Events have sequence, previous hash, event/state/source/actor, attempt/context/timestamp, bounded detail and their own digest. A separately retained head stores the terminal sequence/hash and whole-log digest.

Every event is verified before append/read. `verify(expected_head=old_head)` lets a lead reject a self-consistent but rewritten later log using an older trusted head. This is hash linkage, not immutable storage or proof of complete external capture.

`run_and_log` records only explicitly invoked argv. It:

- requires a successful `PREFLIGHT` before `DRY_RUN`;
- requires a successful `DRY_RUN` before `APPLY`;
- captures argv, resolved cwd, exit code and both raw output streams;
- stores streams as `<log-stem>-NNNNNN.stdout` and `.stderr` beside the event log;
- verifies those retained payloads and hashes whenever the log is verified;
- records nonzero outcomes before raising.

`guarded` logs adapter denials. External denials may be retained as `monitor_supplied` or `member_supplied`; those labels must not be confused with direct adapter observation. The logger cannot see every host-denied action unless the host exports it. It is not evidence of exclusive host writing or an unbypassable v2 policy.

## Public commands

All paths below are illustrative lead-owned paths. The agent start itself is deliberately separate and lead-controlled.

```sh
V2='.research-venv/bin/python results/snakemath-ultramath/adapter_v2.py'

# Before starting agents: requested/actual values for existing cohorts are known;
# actual fields for the proposed cohort are omitted.
$V2 launch-check --requested-only \
  --schedule .scratch/r/schedule-v1.json --roster .scratch/r/requested-v2.json \
  --persisted-plan .scratch/r/plan.json --current-plan .scratch/r/plan.json \
  --authority .scratch/r/authority --log .scratch/r/events.jsonl --head .scratch/r/head.json

# After actual launch IDs/limits are recorded.
$V2 launch-check \
  --schedule .scratch/r/schedule-v1.json --roster .scratch/r/actual-v2.json \
  --persisted-plan .scratch/r/plan.json --current-plan .scratch/r/plan.json \
  --authority .scratch/r/authority --log .scratch/r/events.jsonl --head .scratch/r/head.json

$V2 safe-brief --schedule .scratch/r/schedule-v1.json \
  --card-id CARD_ID --output .scratch/r/brief.md \
  --log .scratch/r/events.jsonl --head .scratch/r/head.json

$V2 normalize --schedule .scratch/r/schedule-v1.json --roster .scratch/r/actual-v2.json \
  --persisted-plan .scratch/r/plan.json --current-plan .scratch/r/plan.json \
  --report .scratch/r/normalized-member-report.json \
  --artifact-root .ultramath/SWARM/m1 --raw-report .scratch/r/raw-member-report.md \
  --observed-at-ms OBSERVED_MS --authority .scratch/r/authority \
  --output .scratch/r/return.json --receipt .scratch/r/receipt.json \
  --log .scratch/r/events.jsonl --head .scratch/r/head.json

$V2 review --submission .scratch/r/return.json --receipt .scratch/r/receipt.json \
  --roster .scratch/r/actual-v2.json --manifest .scratch/r/lead/manifest.json \
  --trusted-root .scratch/r/lead --output .scratch/r/review.json \
  --log .scratch/r/events.jsonl --head .scratch/r/head.json

$V2 preflight --schedule .scratch/r/schedule-v1.json \
  --persisted-plan .scratch/r/plan.json --current-plan .scratch/r/plan.json \
  --submission .scratch/r/return.json --review .scratch/r/review.json \
  --receipt .scratch/r/receipt.json --roster .scratch/r/actual-v2.json \
  --manifest .scratch/r/lead/manifest.json --trusted-root .scratch/r/lead \
  --authority .scratch/r/authority --log .scratch/r/events.jsonl --head .scratch/r/head.json
```

For actual SnakeMath commands, use `ingestion_preflight` plus `run_and_log`, not an unlogged convenience wrapper. After applying an admission-independent verification operation, call `packet assess`/`packet export` separately through the project's normal owner policy.

V2 does not add an `--advance`, start/stop, admission install, deployment or release command.

## Remaining limits

- Lead custody, actual independent reasoning and fresh-source isolation still need evidence beyond JSON.
- Static instruction encapsulation does not establish model resistance to hostile prompts.
- Actual token/dollar/CPU/memory ceilings are not represented; roster/model-call/wall fields are the only current limits.
- `finite_result`, adaptive obligations, premises/joins and large binary certificates need separate versioned contracts.
- Skipping required v2 wrappers remains possible for a lead. The patch makes the strict path checkable and fail closed; it is not a global policy enforcement service.
