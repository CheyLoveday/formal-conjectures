# Round-10 live launch — global closure

Attempt: `um-1d3f50c14e016013b66de4f99333421af4acb02d59d936190738379cbc8fa4f8`.

SnakeMath campaign validation passed with campaign SHA-256
`bac493b860fbcd4227f5b35e40471a5516643b5a53165f869084d9c235684cba`.
Requested-only launch preflight passed before any launch with context
`0a1dfc62464e3813e0dd37fb5243d9e62488064892c862e6d97bad5415cecf28`.
Safe brief SHA-256: `5e780ca2f88a6b12d50ed5eddc6b5730c1fe8de3aa1f92f9d8654520a2dc7c2c`.

## Actual roster

| Role | Swarm | Members | Minutes | Steps/member | Actual models |
| --- | --- | ---: | ---: | ---: | --- |
| Primary | `smy7q8r7q` | 10 | 240 | 200 | 6 `moonshotai/kimi-k3.1-pro`, 4 `z-ai/glm-5.4` |
| Shadow | `smy7q9lom` | 5 | 210 | 180 | 3 `moonshotai/kimi-k3.1-pro`, 2 `z-ai/glm-5.4` |
| Monitor | `smy7q9lt0` | 1 | 180 | 90 | 1 `moonshotai/kimi-k3.1-pro` |

Total: 16 members, 10 Kimi and 6 GLM, all at maximum reasoning. Actual limits
match the checked request; raw returned allocations are in
`launch-receipts.json`. The launch/capture chain verifies. Actual limit contexts are recorded in
`actual-limits.json`; the subsequent full direction gate is in
`direction-gate.json`.

## Direction and governance status

All 16 directions are registered. Full actual-roster `launch_preflight`
passed with context `e43a2b77a80c1f60b51da831580e4ac505ce887c54bf3f2f662c1e25842b5ac2`;
the five-event chain verifies. Seven primary reports (m1/d1, m2/d4, m3/d7, m4/d5, m5/d8, m6/d9 and
m10/d3) have scoped accepted residuals; the primary cohort is closed with three
additional abandoned, unsubmitted directions. Two shadow directions and the
monitor continue. Administrative primary `solved` is not Green-37 closure. No SnakeMath journal write, normalization,
dry-run, application, admission, release or owner acceptance has occurred.

The primary task is closure-first: prove the uniform joint cap or construct an
exact full-premise counterexample. The ten primary direction suggestions and
five shadow review lanes are in `campaign/research-notes.md`. Bounded
obstructions are fallback evidence only and are not Green-37 closure.

Two independent shadow reviews (m3/d4 and m5/d5) are accepted with the
consolidated corrections. The shadow cohort is closed with three additional
unsubmitted directions. The final monitor custody report is accepted for custody only. All runs are complete.
