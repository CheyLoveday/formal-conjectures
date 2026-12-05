# A223732–A223734 Modal verification attempts

**The comparator-only replay passed at 16:26 UTC on 5 December 2026.**
It used the exact challenge export, solution export and comparator
configuration retained by attempt 04. Its receipt and Modal cleanup are
verified. Attempt 04’s original odProof receipt remains **INCOMPLETE**
at the earlier comparator timeout. [Supplemental replay](05-upstream-lake-replay/README.md) ·
[Original terminal inspection](04-linear/terminal/inspection.json)

| Attempt | Verified outcome |
| --- | --- |
| [01, original source](01-elaboration/inspection.json) | Candidate elaboration stopped on three arithmetic branches. The [authenticated build output](01-elaboration/result/stage-logs/candidate-build/stdout.bin) identifies every failed goal. Cleanup confirmed. |
| [02, repaired source](02-memory/inspection.json) | Candidate and reference built and exported. Coverage was complete. The four checker successes and two resource failures are recorded below. odProof recovered the committed receipt after controller stream loss and confirmed cleanup. |
| [03, larger memory](03-larger/inspection.json) | Five checkers passed. `con-ron` exited 2 when its expression arena reached capacity in the field-list distinctness theorem. The audit passed and cleanup was confirmed. |
| [04, linear distinctness proof](04-linear/reviewed-preview.json) | Six checkers, upstream Lake replay, strict audit and protected comparison passed. The separate upstream comparator timed out. The terminal receipt and cleanup are verified. [Result](04-linear/terminal/authenticated-readback/native-result.json) |
| [05, upstream comparator only](05-upstream-lake-replay/README.md) | All six kernels accepted the solution in `lake comparator --paranoid` on the original exports. The comparator returned 0, the receipt was read back and verified, and Modal reported terminal exit 0. [Verification](05-upstream-lake-replay/verification.json) |

## Attempt 04 terminal evidence

| Check | Authenticated outcome |
| --- | --- |
| Candidate and reference | Each submitted archive matches all 13 files in its project at `a9f3d9507d7a944eafb3f4aec0b3f219d0be1e57`. Lean 4.35.0 built both, and export coverage matched both inventories. [Bound native request](04-linear/terminal/authenticated-readback/native-request.json) · [Coverage](04-linear/terminal/authenticated-readback/coverage-coverage.json) |
| Six checkers | `leanchecker`, `leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche` and `con-ron` accepted the candidate export. [Stage outcomes](04-linear/terminal/acceptance.json) |
| Upstream Lake replay | `lake check --from-export` with `--paranoid` returned 0. The retained output records acceptance by the final Lean kernel. [Authenticated stdout](04-linear/terminal/result/stage-logs/upstream-check/stdout.bin) · [Log binding](04-linear/terminal/result/stage-logs/upstream-check/acquisition.json) |
| Strict axiom audit | All **9,549 exported units** were audited in proof-only mode. The used axiom set was `propext`, `Classical.choice` and `Quot.sound`. [Exact audit output, gzip](04-linear/terminal/authenticated-readback/strict-axiom-audit-inspect.json.gz) |
| Protected comparison | **Six selected declarations and 24 protected definitions** matched the independently transcribed reference with binder annotations and lossless interface observations checked. The global declarations retain their explicit `PublishedInputs` hypotheses. [Exact comparison output, gzip](04-linear/terminal/authenticated-readback/comparison-inspect.json.gz) |
| Auxiliary upstream comparator | The separate `lake comparator` invocation reached its wall deadline during its final Lean kernel replay. The stage recorded `timed_out=true` and exit `-9`. [Authenticated stdout](04-linear/terminal/result/stage-logs/upstream-comparator/stdout.bin) · [Log binding](04-linear/terminal/result/stage-logs/upstream-comparator/acquisition.json) |
| Terminal receipt and cleanup | The controller authenticated the readback for run `7c8c2bb658c246d690172d9bcbfa5072`. Native and VM cleanup were confirmed. Offline inspection revalidated the receipt and returned exit **3** for incomplete overall verification. [Receipt](04-linear/terminal/result/receipt.json) · [Acquisition context](04-linear/terminal/result.expected.json) |

From this directory, the pinned odProof CLI can inspect the compact terminal
records again. The authenticated native result binds the uncompressed inspection
data and both pairs of Lake log streams. The terminal checksum list covers the
retained files.

~~~sh
cd 04-linear/terminal
shasum -a 256 -c SHA256SUMS
formal-code inspect result --request result.expected.json
~~~

[Earlier six-checker snapshot](04-linear/progress-snapshot.json) ·
[Intake observation](04-linear/intake-observation.json) ·
[Final controller progress](04-linear/terminal/completed-progress.json)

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
