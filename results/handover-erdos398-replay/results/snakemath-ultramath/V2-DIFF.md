# Bounded v2 diff summary

## Changed files

- `adapter.py`
  - additive keyword-only `make_brief` options: JSON-escaped source mode and input byte/count caps;
  - default legacy calls retain their original behavior.
- `test_adapter.py`
  - adds only an optional fixture-statement override for bounded/injection tests; existing fixtures remain valid.
- `adapter_v2.py` (new)
  - requested-only and actual-roster reconciliation;
  - authority/freshness and exact-recorded-retry checks;
  - canonical roster/root/raw-report/artifact/wall binding;
  - non-author verification manifests with exact derivation scope;
  - JSON-escaped safe briefs/artifact/return limits;
  - append-only events, external-head verification, invocation cwd and output-payload logging.
- New sidecar schemas
  - `launch-v2.schema.json`
  - `normalization-receipt-v2.schema.json`
  - `verification-manifest-v2.schema.json`
  - `gate-event-v2.schema.json`
- `test_adapter_v2.py` (new)
  - 27 focused v2 positive and adversarial cases, including public CLI calls and real SnakeMath dry-run/application with exact retry reconciliation.
- Documentation and retained run evidence.

Neither the installed SnakeMath wheel nor any production campaign/claim source was changed. No new startup, admission, release or owner-acceptance mechanism was added.

## Review and additional hardening

Three independent planning reviews were accepted. Two current-code review directions were also launched, but both ended without final reports. One produced five useful partial findings; those led to fixes and regression cases for:

- forged replay rows disagreeing with a fresh authority history;
- roster caps not reconciled with the approved schedule's global caps;
- a v1 briefing default that unintentionally capped input count;
- long errors suppressing their denial record;
- unknown-card and pre-read failures bypassing denial logging.

The reviewer supplied no completed code approval. Event validation now precedes append, raw/root aliases are rejected, requested-only preflight is separated from actual-roster reconciliation, and command stdout/stderr payloads persist beside their hash-linked events.

## Focused test result

Command:

```sh
TMPDIR="$PWD/.scratch" \
  .research-venv/bin/python results/snakemath-ultramath/test_adapter_v2.py
```

**38 tests passed in 26.970 seconds.** That comprises 27 new v2 cases and the 11 imported legacy compatibility cases.

Covered behavior includes:

- requested/actual limit mismatch including the `2/25/40` versus `8/360/100` incident;
- declared shared-attempt shadow roles, duplicate primaries and unknown/undeclared external allocations;
- current authority re-reads, stale checkpoints and exact-only recorded replay;
- identical bytes under the wrong member root and symlinked root/raw-report rejection;
- raw snapshot, model/direction and measured-wall binding;
- stale/forged/wrong-log verification checks and partial derivation coverage;
- source instruction encapsulation, UTF-8 failure, aggregate/lead/provenance byte limits;
- denied events, event alteration/truncation, required gate order and externally retained heads;
- retained command output-payload hash failure and legal empty command arguments;
- actual SnakeMath dry-run/application, zero writes during dry-run and exact recorded replay afterward;
- full v2 `launch-check` → `safe-brief` → `normalize` → `review` → `preflight` → `verify-log` CLI behavior.

See `V2_TEST_RESULTS.txt` for the captured output and `V2-DESIGN.md` for the remaining procedural/security limitations.
