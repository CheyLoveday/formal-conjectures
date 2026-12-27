# Conditional-defect custody report

**Attempt:** `um-30a132a17e3e51f24d4dbe8910e84a3447a5ecc6b764a56d933192ce677c48bf`  
**Monitor:** `smy062z9i/m1`  
**Observation window closes:** `2026-12-23T14:25:09Z`

## Outcome

All six primary members and the bounded shadow submitted. Direct board outputs show primary-judge `accepted:true` verdicts for **d1, d2, d5, and d6**, each explicitly limited to a bounded cubic-endpoint/partial result and **not general below-cubic closure**. No verdict was visible for primary **d3/d4** or shadow **d1** in the available transcripts.

The SnakeMath launch log remained at **sequence 4**. It contains launch/brief custody events only: no mathematical verification, return/admission, independent-review acceptance, stopping gate, or journal event was observed. This report does not promote mathematical status or grant independence.

## Exact roots and roster

Project root: `/workspace/nucleus/work/projects/p-3518da958f1f49cea9a66daae728c73e/repo`.

Frozen/source roots:

- `research/green-37/round-05-conditional-defect/launch/brief.md` — SHA-256 `cccac94db1bb7646b4eed1bccb6986f0e62fd6707c9fa56a2769f3d7afd91d6d`.
- `research/green-37/round-05-conditional-defect/campaign/statement.md` — SHA-256 `2662da21ddc6ffb472eeb00243e5cdd7eb4429200c541308ef0a33529c65bd0d`.
- `research/green-37/round-05-conditional-defect/campaign/Mathfile.yaml` and `launch/{plan.json,schedule-v1.json,launch-requested.json,launch-request.json,roster-v2.json,events.jsonl,head.json,launch-incidents.json}`.
- Referenced context: `research/green-37/round-04-reverse-fiber/README.md`, `research/green-37/round-03-subextremal-fibers/m8-reverse-fiber/below_cubic_reverse_fiber.md`, and the shadow-declared additional source `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`.

Actual roster in `roster-v2.json`, matching requested bounds:

| Role | Swarm | Members | Minutes | Steps/member | Model |
|---|---|---:|---:|---:|---|
| primary | `smy05zxft` | 6 | 120 | 150 | `moonshotai/kimi-k3.1-pro` |
| shadow | `smy0618c1` | 1 | 90 | 120 | `moonshotai/kimi-k3.1-pro` |
| monitor | `smy062z9i` | 1 | 90 | 60 | `moonshotai/kimi-k3.1-pro` |

Active cap **8**, externally active **0**, total **8**. Attempt/card wall limit **7200 seconds**. `schedule-v1.json` separately records primary-schedule `max_swarms:1`, `members_per_swarm:6`.

## Submission and verdict custody

| Direction | Submitted artifact root/files | Observed outcome |
|---|---|---|
| primary d1 / m4 | `.ultramath/smy05zxft/m4/proof.md`, `controls.py`, `Algebra.lean`, `local_control.out` | Judge accepted bounded endpoint proof + exact deficit; not general closure |
| primary d2 / m2 | `.ultramath/smy05zxft/m2/projective_transfer.md`, `projective_controls.py`, `controls.out` | Judge accepted bounded transfer analysis + endpoint proof; not below-cubic closure |
| primary d3 / m5 | `.ultramath/smy05zxft/m5/saturated_chain_control.md`, `.py`, `.out`, `saturated_chain_control_p7.out` | Submission observed; no subsequent verdict visible |
| primary d4 / m6 | `.ultramath/smy05zxft/m6/reverse_fiber_sumset.md`, `controls.py`, `controls.out` | Submission observed; no subsequent verdict visible |
| primary d5 / m3 | `.ultramath/smy05zxft/m3/proof.md`, `controls.py`, `controls.out` | Judge accepted independent full-chain endpoint proof + quantifier audit; not below-cubic closure |
| primary d6 / m1 | `.ultramath/smy05zxft/m1/report.md`, `controls.py`, `controls.out` | Judge accepted bounded cap analysis + linearization no-go/control; not below-cubic closure |
| shadow d1 / m1 | `.ultramath/smy0618c1/m1/independent_review.md`, `shadow_review.md`, `independent_checks.py`, `independent_checks.out` | Submission observed; no verdict visible |

The four accepted verdicts were read directly from primary board tool outputs, not inferred from member prose. They are primary-swarm judge outcomes, not SnakeMath launch-gate events.

## Claims and controls kept separate

- Primary submissions consistently limit the claimed endpoint argument and leave a below-cubic/pre-saturation obligation open. No checked full-premise counterexample or Green 37 closure was reported.
- d3's deterministic `h=5/3` model reports `w_2=0` against target `8/15`, but its own output says **LOCAL TWO-CAP CONTROL ONLY**: `P_2` is injective, the outer cap fails, and growing-height/global-q premises are absent. Board kind `counterexample` therefore does not establish a valid counterexample.
- The shadow's derivation was written before its first observed primary-artifact search. Its submitted `shadow_review.md` explicitly audited primary transcripts before final primary proof files existed. Consequently, no independent shadow review of the final m3/m4—or later primary—artifacts is observed.
- The monitor did not rerun the mathematical controls. Recorded PASS outputs and submission prose are not mislabeled as monitor or lead verification.

## Denied, stopped, abandoned, and stale records

- **Stopped/excluded incidents:** `smy060c09` (shadow), `smy061mwf` and `smy062beo` (monitor) each unintentionally returned 8 members, 100 steps, and a 1600-minute budget-derived deadline after omitted explicit limits. `launch-incidents.json` records immediate stops of all eight members in each and disposition `STOPPED_EXCLUDED`. They are not valid cohorts or evidence sources; none of their artifacts was used.
- **Lead event 3, DENIED:** `2026-12-23T13:46:52.936Z`, actual-roster validation failed because monitor `launches[2].actual.members` was missing. **Event 4, VERIFIED:** `2026-12-23T13:47:00.518Z`, corrected actual launch with `requested_only:false`. Neither is mathematical acceptance.
- Valid-member transcripts also preserve malformed board lookups, duplicate-direction refusals, parent-path/bare-path file-tool denials, an oversized unread result, and a nonunique edit denial. These are operational events, not findings. A monitor delta-display bug in `scan-003.txt` printed premature removal lines; direct inventories corrected them, and only m3's scratch `probe.txt` removal was confirmed.
- **Abandoned directions:** no `ultramath_abandon` result observed in either valid cohort.
- **Stale roster:** event-4 `roster-v2.json` still says all primary members `RUNNING`, although all six later submitted. It is not current-state reconciliation.

## Unresolved checks for the lead

1. No lead mathematical gate or SnakeMath return was observed; head remains sequence 4 with log SHA-256 `5c7691ccff11f7660425ee22b45bfb2e2a757f9b5955ea4ef04dfd398b4e34ae`.
2. Verdicts remain unobserved for primary d3/d4 and shadow d1; `submitted:true` is only submission custody.
3. Final-primary-artifact shadow coverage is absent from the observed record; independence is not granted by role or chronology alone.
4. Candidates use available `r` outside `F ∪ {s,u}` in the smaller-height range; this must be reconciled explicitly with the frozen statement's abbreviated `r != u` wording. The below-cubic repair remains open in the bounded reports.
5. Round-04 calls the conditional estimate unproved while `strict.md` equation (7) supplies the saturated projection bound used by the candidates. This source-status tension needs lead reconciliation, not monitor promotion.
6. Re-entry requires the brief's roster/current-state reconciliation; the historical `RUNNING` roster is insufficient.

The complete chronological evidence, exact artifact hashes, transcript line references, denials, and corrections are in `.ultramath/smy062z9i/m1/evidence.md`; raw delta observations are in `scan-001.txt` through `scan-006.txt`.
