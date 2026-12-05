# A223732–A223734 Modal verification attempts

**Full assurance remains INCOMPLETE at this snapshot.** The repaired candidate
and independent reference compiled under Lean 4.35.0. Export coverage and
the strict all-exported axiom audit passed. Four checkers accepted the
export. The two remaining checkers exhausted the first full replay's memory
allocation, so the final protected comparison remains outstanding.

| Attempt | Verified outcome |
| --- | --- |
| [01, original source](01-elaboration/inspection.json) | Candidate elaboration stopped on three arithmetic branches. The [authenticated build output](01-elaboration/result/stage-logs/candidate-build/stdout.bin) identifies every failed goal. Cleanup confirmed. |
| [02, repaired source](02-memory/inspection.json) | Candidate and reference built and exported. Coverage was complete. The four checker successes and two resource failures are recorded below. odProof recovered the committed receipt after controller stream loss and confirmed cleanup. |
| [03, larger memory](03-larger/reviewed-preview.json) | Same repaired source. Submitted with 112 GiB checker memory, 128 GiB VM memory and a six-hour lease. Live when this snapshot was committed. |

## Attempt 02 results

| Check | Outcome |
| --- | --- |
| leanchecker | PASS |
| leanchecker-paranoid | PASS |
| lean4lean | PASS |
| nanoda | PASS |
| con-leche | OUT_OF_MEMORY at 36 GiB |
| con-ron | OUT_OF_MEMORY at 36 GiB |
| Strict all-exported axiom audit | PASS across 9,520 units. Only propext, Classical.choice and Quot.sound were used. |
| Independent protected statement and definition comparison | Pending after the two checker failures |
| Candidate and reference coverage | PASS |
| Authenticated receipt and VM cleanup | VERIFIED and CONFIRMED |

[Native result](02-memory/authenticated-readback/native-result.json) · [Coverage](02-memory/authenticated-readback/coverage-coverage.json) · [Strict audit, gzip](02-memory/authenticated-readback/strict-axiom-audit-inspect.json.gz) · [Comparison against exact requested evidence](02-memory/acceptance.json)

The original candidate came from commit 9e03562f4e9a7902fe7c2800c4cfb394211e2003.
Both subsequent attempts bind to the [repair commit](https://github.com/CheyLoveday/formal-conjectures/commit/b76a7bbd9068a0fa82a7c59e74417ff4afd8ac68).
The repaired candidate archive has SHA-256
c0190fe3ade420667173724200221b61fff44b9aad3b68c8ff4ab39e142b5e97 and
the reference archive has SHA-256
8e67ae87ffee11163af58bd3127f5406c5e025fe1c54316b88cf44451d30144f.
The reference independently transcribes the conclusion types and uses the
shared proof support to inhabit them. The global declarations assume
PublishedInputs. The two support declarations have no mathematical
hypotheses. Claim Closure is outside this selection.
[Native request and complete pins](02-memory/authenticated-readback/native-request.json)

Use the installed formal-code to check the compact bound controller records.
Run these commands from this directory.

~~~sh
formal-code inspect 01-elaboration/result --request 01-elaboration/result.expected.json
formal-code inspect 02-memory/result --request 02-memory/result.expected.json
~~~

Both original inspections return exit 3 for the incomplete verification.
The directories retain expected-request, intent and receipt records for
these inspections. The reviewed arguments describe the historical
submission environment. The authenticated native request records the exact
source manifest, Lean version, dependency revisions and individual tools.
