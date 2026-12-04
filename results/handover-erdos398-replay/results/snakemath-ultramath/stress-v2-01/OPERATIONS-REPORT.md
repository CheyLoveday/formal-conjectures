# V2 operational stress report

## Outcome

This was a controlled algebra proof plus an operational stress test, not an open-problem research result.

**Live operational status: `OPERATIONAL_FAILED_WALL_BUDGET`.** No SnakeMath ingestion or qualification occurred, and no journal events were created. The initial normalization and lead Lean check completed, but its later roster reconciliation failed. Corrected normalization reached the wall guard and was denied.

- Selected mathematical candidate: `smx7c662f/m1/add_three_mul.lean`, direct `omega`, SHA-256 `cd2b8a8b0b67982b14224f2e2ec8819c6c2abcacca389dce504af9ada9d7e47a`.
- Alternative primary: algebraic calc, SHA-256 `ca31314f16aeae4681c04922ac10cf51562a787d28be926aaf984adacc7064a8`.
- Initial normalized return: SHA-256 `9f6ea33b3e8634553a58e9027960db3a8e28ab04363e56f5e091bfc859836a84`.
- Unapplied checkout: preserved in `superseded/01/` with its earlier review and manifest.
- Reservation: 900,000 ms. Measured elapsed on timeout record: 1,061,142 ms; overrun 161,142 ms.
- `native_assurance`: `NOT_RUN`; release/owner acceptance: `NOT_REQUESTED`.

Candidate acceptance, operational preflight, mathematical review, SnakeMath qualification and owner acceptance are intentionally kept separate.

## Valid cohort evidence

| Role | Host return | Result |
| --- | --- | --- |
| Primary `smx7c662f` | 2 members, 15 min, 30 steps, budget 120 | Direct `omega` and algebraic calc accepted after independent lead compilation/semantics checks |
| Shadow `smx7cdq3z` | 2 members, 12 min, 30 steps, budget 120 | Two independent candidate-then-primary-replay reports accepted |
| Monitor `smx7cm1sj` | 1 member, 12 min, 30 steps, budget 60 | Exhausted without a final report; no `monitor-log.md` or `protocol-review.md` was created |

The lead and two shadow reports compiled the selected primary and alternative sources. The shadows documented candidate-before-primary-read ordering, including the fact that adding semantic commands afterward can produce a final file identical to a primary audit file. This is useful process evidence, not an access-control proof of independence.

The monitor status is explicitly **PARTIAL/NOT ACCEPTED**. At post-run inspection, `.ultramath/smx7cm1sj/m1/` was empty. There is no independent monitor evidence in this run; this report is the lead's reconciliation of actual artifacts and host records.

## Operational incidents kept, not hidden

`launch-incidents.json` records 16 accidental default cohorts, each with 8 members / 360 minutes / 100 steps instead of requested bounded cohorts. All were stopped immediately. None was used for normalization, mathematical evidence, shadow evidence or ingestion. The valid primary, shadow and monitor cohorts above are the only selected agent evidence sources.

These incidents caused real waste, contributed to the overrun, and are not presented as intentional negative tests. They show that requested-only documents and after-return must-checks are both necessary, and that a harness must suppress silent defaults before candidate evidence is consumed.

## Failures and fixes

| Finding | Cause exposed by tests/live run | Implemented correction and regression |
| --- | --- | --- |
| Returned host budget was initially compared with the wrong convention | The current tool returns two budget units per member step, not one | `capture_actual` validates `budget = 2 × members × member_steps` against the host receipt and preserves nonmatching denials |
| A mismatch could be raised before its guarded recorder, or duplicate capture could mask its reason with a budget error | Incorrect validation order | Duplicate-state check precedes limit calculation; guarded capture logs capture-specific denials without changing the roster |
| Frozen campaign/schedules could be regenerated under an old request | Changed source/revision after a valid request | `requested()` preserves the former request and logs a freeze denial, requiring a fresh campaign instead |
| Directions were pending at first normalization, then finalized and broke the roster hash | Early vs actual-direction reconciliation ordering is not the same object | `set_directions` requires nonempty final values; `_ready` denies `pending-direction` inside the guarded operation |
| Review/ingestion helpers could miss failure logs or produce non-intuitive failure text | Guard placement, function return shape and direct Exception formatting | Wrappers cover preflight, capture and explicit checks; error text is bounded without converting failure to success |
| A late roster update should not silently pass or alter accepted history | Strict receipt/current-roster binding invalidated the provisional receipt | `_supersede_preapplication_receipts` archives the old return/receipt/review/manifest and logs why another normalization is required before applying |
| Corrected recovery arrived after the shared 900-second reservation | Stopped launches and churn consumed real time | The late normalization was rejected rather than granted a deadline extension. Journal events remain zero |
| The monitor produced no report before exhaustion | A final independent review could not be claimed | Missing evidence is preserved as `PARTIAL`, rather than synthesized as a monitor pass |

The successful synthetic recovery test demonstrates that a roster arriving after a receipt can still recover **within budget**. This does not rescue the live run's late recovery; the actual outcome stays a resource failure.

## What worked

1. **Requested-only package.** The valid `launch-request.json` computed card/attempt/task bindings, passed current-plan validation and produced a JSON-encoded safe brief. Agent start remained outside the adapter.
2. **Actual receipts and directions.** Valid cohorts reached explicit roster/cap/model/root reconciliation with tool budget values 120, 120 and 60.
3. **Evidence normalization.** Exact primary bytes/roster/raw report/root/start/observation data produced the normalized return and receipt.
4. **Non-author check.** The lead invoked Lean itself on exact artifact bytes and retained output logs; shadow reviews remained separate evidence rather than misattributed command authorship.
5. **Fail-closed operational gates.** Stale/current roster mismatch and the subsequent over-budget recovery did not get rewritten as success.
6. **Reusable controller guidance.** The new `.skill/coordinate-snakemath-ultramath` package is discoverable and statically valid, with runbooks/checklists covering these transitions and controls.

## Verification

- `test_adapter_v2.py`: **38 tests passed** (v2 strict layer and legacy v1 compatibility; updated before this stress run).
- `test_harness_v2.py`: **9 tests passed**, including actual SnakeMath dry-run/application in synthetic known-answer controls, roster advancement recovery, injected instructions, wrong roots, invalid budgets, frozen rewrites, direction pending, and corrupt logging heads.
- `.skill/skill-tester/scripts/check_skill.py`: `STATIC_OK`; behavior was not thereby qualified.
- Live `smx7cm1sj`: no completed independent monitor review.
- Final live result: no applied campaign, release, owner acceptance or deployable assurance claim.

Retain this file, `result.json`, `launch-incidents.json`, `events.jsonl` and `head.json`, both shadow reports, the synthetic suite output, and raw `.ultramath` evidence together. The failed operational outcome is part of the test evidence, not a reason to silently broaden scope.

## Recommended next operational checks

1. Run a second fresh campaign with direction names established before the first normalization and a strict pre-submit deadline budget. Stop after the successful checked replay, not after exhaustion/retries.
2. Include one accepted monitor's `monitor-log.md` before claiming full ensemble observational coverage. Otherwise keep that gate explicitly incomplete.
3. Add a regression for a monitor/model ending without a solution or files, requiring the lead's post-run reconciliation rather than fabricated independent coverage.
4. Preserve explicit launch call arguments in a lead-only checked structure before every host call, and re-read the returned shape against the same structure before accepting work.
5. Treat any attempt to normalize a stale journal/roster/report path as a new preflight gate requiring recovery, never a reason to ignore current state.
