# A223732–A223734 Modal verification attempts

**All six checker stages passed in the live odProof progress stream.
Full assurance remained incomplete at the December 5 intake readback.**
The candidate and independent reference compiled under Lean 4.35.0,
and export coverage passed. The controller still reported the upstream
`lake check` stage. The strict audit, protected comparison and
authenticated terminal receipt were pending. Cleanup was unconfirmed.
[Six-checker progress snapshot](04-linear/progress-snapshot.json) ·
[Dated intake observation](04-linear/intake-observation.json)

| Attempt | Verified outcome |
| --- | --- |
| [01, original source](01-elaboration/inspection.json) | Candidate elaboration stopped on three arithmetic branches. The [authenticated build output](01-elaboration/result/stage-logs/candidate-build/stdout.bin) identifies every failed goal. Cleanup confirmed. |
| [02, repaired source](02-memory/inspection.json) | Candidate and reference built and exported. Coverage was complete. The four checker successes and two resource failures are recorded below. odProof recovered the committed receipt after controller stream loss and confirmed cleanup. |
| [03, larger memory](03-larger/inspection.json) | Five checkers passed. `con-ron` exited 2 when its expression arena reached capacity in the field-list distinctness theorem. The audit passed and cleanup was confirmed. |
| [04, linear distinctness proof](04-linear/reviewed-preview.json) | The same 1,225 sorted field rows, exact theorem targets, protected definitions and verification environment. The upstream replay was active at the [latest retained observation](04-linear/intake-observation.json). |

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

## Attempt 03 and the proof repair

`leanchecker`, `leanchecker-paranoid`, `lean4lean`, `nanoda`, and `con-leche`
all returned 0. `con-leche` peaked at 65.82 GiB. `con-ron` peaked at 52.26
GiB and declined `A22373x.fields_nodup` when its internal expression arena
reached capacity. This occurred below the cgroup limit. The strict audit
passed and protected comparison remained pending. [Authenticated checker log](03-larger/result/stage-logs/checker-con-ron/stderr.bin) · [Native result](03-larger/authenticated-readback/native-result.json) · [Strict audit, gzip](03-larger/authenticated-readback/strict-axiom-audit-inspect.json.gz)

The [new commit](https://github.com/CheyLoveday/formal-conjectures/commit/a9f3d9507d7a944eafb3f4aec0b3f219d0be1e57)
checks the 1,224 adjacent strict inequalities and derives pairwise
distinctness by transitivity. The original decision procedure compared all
749,700 pairs. The field rows, theorem statements and allowed axioms are
unchanged. The full run uses the same pinned tools and memory profile as
attempt 03.

The original candidate came from commit 9e03562f4e9a7902fe7c2800c4cfb394211e2003.
Attempts 02 and 03 bind to the [arithmetic branch repair](https://github.com/CheyLoveday/formal-conjectures/commit/b76a7bbd9068a0fa82a7c59e74417ff4afd8ac68).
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
formal-code inspect 03-larger/result --request 03-larger/result.expected.json
~~~

All three terminal inspections return exit 3 for incomplete verification.
The directories retain expected-request, intent and receipt records for
these inspections. The reviewed arguments describe the historical
submission environment. The authenticated native request records the exact
source manifest, Lean version, dependency revisions and individual tools.
