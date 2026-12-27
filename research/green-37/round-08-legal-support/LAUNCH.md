# Live launch record

Attempt: `um-e3fa10db8769fa99f7079e9c14bf09686b7be7bab25d4137a7fae669be6054a1`.

Requested-only preflight passed before any launch. The exact role limits were primary 6/150/160, shadow 1/120/120, monitor 1/120/60 (members/minutes/model-steps), all `moonshotai/kimi-k3.1-pro` at maximum reasoning. The safe brief is `brief.md`, SHA-256 `2aca26d2581ca7a7751d5081afa408a52a4e278abefa61c73c7e1b44b2088350`.

Actual cohorts:

- Primary `smy0d8lw2`, 6 members, 150 minutes, 160 steps/member, budget 1920.
- Shadow `smy0d98md`, 1 member, 120 minutes, 120 steps, budget 240.
- Monitor `smy0d9pkm`, 1 member, 120 minutes, 60 steps, budget 120.

All eight actual directions are now registered and reconciled. Full actual-roster `launch-check` passed with launch context `789d7ceff7b95f72d1395a86520413095a95e1680264893bc96d406c8684ff2c`; the five-event launch/capture chain verifies. Primary direction mapping is m1/d4, m2/d1, m3/d2, m4/d5, m5/d6, m6/d3; shadow and monitor are m1/d1. No normalization, dry-run, application, journal write, admission, release or owner acceptance has occurred.

`PRELAUNCH.md` preserves the earlier drafting and Python-environment validation chronology.

## Terminal closeout

All primary and shadow reports have been judged and their cohorts are closed. Monitor `smy0d9pkm` exhausted its 60-model-call budget with 46 minutes left and did not submit; it is marked abandoned and unaccepted. The roster is now terminal with every member `ENDED`. No automatic replacement cohort, normalization, journal write, admission or release occurred.
