# Read-only monitor log — Erdős 398 R1 invariants

**Observer:** `smx7dvbkr/m1`  
**Attempt:** `um-db8ef16c1f91f49113b08c69ed4a2ff0fd34d3aa38000155b4c62ede804f1227`  
**Observed through:** 2026-12-03T10:08:29Z  
**Sources:** the live round files, primary/shadow member artifacts and transcripts, plus the observer checks listed below. Transcript assertions are not treated as checks until the underlying bytes or outputs were inspected.

This is an observational record, not mathematical qualification, lead review, controlled admission, journal application, or owner acceptance. No agent was launched and no project, campaign, journal, admission, review, primary, or shadow file was changed by this observer.

## 1. Requested and actual launches

The selected launches agree with `launch-request.json`, `launch-requested.json`, `roster-v2.json`, and the LAUNCH events:

| Role | Swarm | Members | Minutes | Member steps | Model | Reported start (UTC) | Canonical roots |
|---|---|---:|---:|---:|---|---|---|
| primary | `smx7druae` | 2 | 20 | 30 | `moonshotai/kimi-k3.1-pro` | 09:57:04.457 | `.ultramath/smx7druae/m1`, `m2` |
| shadow | `smx7dsyvf` | 2 | 18 | 35 | same | 09:57:57.054 | `.ultramath/smx7dsyvf/m1`, `m2` |
| monitor | `smx7dvbkr` | 1 | 18 | 35 | same | 09:59:46.830 | `.ultramath/smx7dvbkr/m1` |

The declared external roster had zero active members and cap 8; the selected five members fit that cap. The one card has a 1200-second wall budget. Host liveness and actual stop state were not independently exposed to this observer.

`roster-v2.json` still says `pending-direction` for every member. The transcripts resolve the actual directions, but the roster artifact was not observed being reconciled:

- primary `m2`: `d1`, normalized parity/gcd/2-adic and prime-power factorization;
- primary `m1`: `d2`, coprimality and external-prime residue filters (its first registration was correctly refused as duplicating `d1`);
- shadow `m2`: `d1`, independent parity/factor-bound proof before primary inspection;
- shadow `m1`: `d2`, reproducibility/evidence audit after an independent Lean control (two earlier registrations were refused as duplicates).

These transcript observations do not retroactively turn a pending roster into a verified normalization receipt.

## 2. Frozen provenance and hash checks

Directly recomputed SHA-256 values:

| File | SHA-256 | Cross-check |
|---|---|---|
| `campaign/statement.md` | `6abec1275f43c07d1fc31e23d5f9743a8a899c30394eca271c062aae8f8b0a9e` | equals claim revision and frozen-input digest |
| `brief.md` | `69e24d8ac31ef4e51011f8c250dfb3ed4f768e532270759d5e9bbc2052bb40db` | equals LAUNCH event detail |
| `launch-request.json` | `fb54ed60afcbeef10891af8548acfe2ad7be54d2a10f8498157d6fa262eb2e07` | equals LAUNCH event detail |
| `schedule-v1.json` | `990880675cb51cb76175aa4628336c91b17d6039d7adfcae8c211d3a02c98faf` | equals requested/actual schedule digest |
| `plan.json` | `fee987db579da8c3805a8adb67c3a854135ffd02a032bd0afdeb90165fe7eb94` | equals schedule `source_plan_sha256` |
| `events.jsonl` | `59cabae82aa858490268c3c4e64e312228b6d3898b00ae9cbdb72ea6448f2a4f` | equals `head.json.log_sha256` |

The retained head is sequence 4, event hash `da760b5f…c926`, and four LAUNCH events were present. Campaign digest `49a0b7ee…2689`, card digest `c188e8b5…ddf4`, and checkpoint digest `88266748…79b5` are recorded identifiers; their canonical derivations were not independently recomputed here. The original `FormalConjectures/ErdosProblems/398.lean` still contains the open `Erdos398.erdos_398` theorem with `sorry`; no whole-Brocard proof was observed.

## 3. Excluded launch incidents — not evidence

`launch-incidents.json` lists ten R1 primary launches, `smx7dobbq`, `smx7dozqk`, `smx7dpc7e`, `smx7dq1le`, `smx7drcf1`, `smx7dsb3q`, `smx7dsmul`, `smx7dtbf9`, `smx7dtvkf`, and `smx7dum4z`. Each reportedly returned **8 members, 360 minutes, 100 member steps**, rather than the requested primary values, and is marked “stopped immediately and excluded from evidence.”

Those are lead-recorded operational incidents only. This observer did not obtain independent host stop receipts or liveness. No artifacts, absences, failures, or mathematical statements from these default cohorts are used as evidence for or against any candidate.

## 4. Candidate chronology, roots, and current bytes

### A. Primary `m2` — first completed and submitted candidate

The candidate is under the actual root `.ultramath/smx7druae/m2/`, in the nested relative directory `results/erdos398/round-01-invariants/`. It was the first complete candidate and the only observed primary `ultramath_submit`; submission returned `{direction:"d1",submitted:true}`. Arrival order is not a qualification decision.

| Artifact | Bytes | Final observed SHA-256 |
|---|---:|---|
| `m2-structural-proof.md` | 5240 | `a1647c69e860ffc6149a29885d4b691acc2a06d68f740a839e2ac571f70f1349` |
| `m2-normalized-invariants.lean` | 812 | `2cc9f629261911041497fdb4d7db4052cf7993fd1a8de184c2c36d0035a1a957` |
| `m2-bounded-check.py` | 1944 | `8c32d16f741568676dbbd15ca581f964c7ddcdfa082f6a0fc574b1aa7e78e5c3` |
| `m2-verification.txt` | 1665 | `8f6984fa5ca46956d5a1572fc899a751a87334c6762c37e6b93a43477145e361` |
| `m2-SHA256SUMS` | 382 | `88f9f7fe8b2c937cea04efc80a1d2aad207d52070affddb5d388869584afe8e8` |

The submitted path list contains the note, Lean, Python, and verification text, but not the separately retained manifest. Observer `sha256sum -c` passed all three declared source entries. The Lean file and Python checker both exited 0.

### B. Primary `m1` — later artifacts, no submit observed

Current files are directly under `.ultramath/smx7druae/m1/`:

| Artifact | Bytes | Final observed SHA-256 |
|---|---:|---|
| `ExternalResidueInvariants.lean` | 6261 | `536233ef649082a1027f4870b707111be91098a7d410aea543fbd52b3b5f3760` |
| `bounded_residue_check.py` | 2738 | `a2703d2bae17242db1712b1bb423e7be9dcc1717be82be758c3982e929e7f8ab` |
| `bounded_residue_check.json` | 5472 | `b22ccef31f9c969a60c32ee162701ef4b7540a4f106b1ba29f6b9c680820d089` |

Final Lean mtime is 10:03:18.388Z. It compiles with exit 0 and contains no `sorry`. Running the Python checker in a captured, non-writing subprocess exited 0; its stdout was both JSON-equivalent and **byte-identical** to the stored JSON, with the same `b22cce…d089` hash. An independent integer recomputation checked all 28 nonsolution residue certificates for `0<=n<=30` and the three positive controls.

There is an earlier board lemma post, but no `ultramath_submit` for `m1` in the transcript through the cutoff. Earlier failed drafts and the final bytes must not be conflated. In particular, shadow `m1` recorded primary Lean hash `249cdb4c…9091b3` at 10:02:23, before the final `536233ef…3760` bytes; that shadow replay is stale for final `m1` review.

### C. Shadow `m1` — independent controls and partial replay, no submit observed

The chronology shows independent work first: `independent_controls.lean` initially failed on `Nat.dvd_sub'`, was corrected to `Nat.dvd_sub`, and compiled at exit 0 before the primary listing/read. An independent exact script then exhausted `n=0..30`, finding only the three known pairs and explicitly making no claim for `n>=31`. Only afterward did the member read and replay primary files.

Observed hashes include independent Lean `eb8525b8…17ee`, independent Python `ec0d1308…2a48`, and its log `d77219e4…96da`. Primary replay gave exit 0 to `m2` Lean and Python, whose target hashes remain the current values above. It also gave exit 0 to the then-current `m1` Lean, but that target later drifted as just recorded. No shadow submission or final review report was observed. Its primary listing preceded `m2`’s later human-proof note/manifest/verification bundle, so the replay does not cover the whole final `m2` derivation.

### D. Shadow `m2`

The transcript contains registration and reading of guidance/brief material, but no independent artifact, primary replay, submission, abandonment, or final report through the cutoff. This is missing evidence, not a negative mathematical verdict.

## 5. Observer-run checks

From `.ultramath/smx7dvbkr/m1/`, without creating outputs in primary/shadow roots:

```bash
lean ../../smx7druae/m1/ExternalResidueInvariants.lean                 # exit 0, final bytes
lean ../../smx7druae/m2/results/erdos398/round-01-invariants/m2-normalized-invariants.lean  # exit 0
python3 ../../smx7druae/m2/results/erdos398/round-01-invariants/m2-bounded-check.py        # exit 0
(cd ../../smx7druae/m2 && sha256sum -c results/erdos398/round-01-invariants/m2-SHA256SUMS) # exit 0
```

The Python checker printed exhaustive `n=0..12` output and the three expected pairs. Separate exact observer code checked every displayed modular nonresidue and positive control. Primary `m1`’s own final axiom audit reported only `propext`, `Classical.choice`, and `Quot.sound` for the sampled theorems; this is author-reported transcript output, not a substitute for the observer compile.

## 6. Denials, failures, and downstream status

Observed control failures include repeated pre-registration board reads returning `invalid_input` for nonexistent direction names, correct duplicate-direction registration refusals, file-service invalid paths/missing files, and failed Lean probes (unknown identifiers and early tactics). These are process history, not proofs or counterexamples. No successful prohibited write and no actual `permission_denied` event was identified in the reviewed primary/shadow operations; that does not prove a host-wide denial test occurred.

The round directory still ends at launch records: no normalized return/receipt, final-byte verification manifest, lead/native review, dry-run, apply, idempotent replay, assessment, admission, or owner acceptance was present. Neither member submission, shadow replay, nor this monitor log upgrades that state.

## 7. Post-cutoff observation (2026-12-03T10:11:40Z)

After the review snapshot, shadow `m2` created `Probe.lean` (342 bytes, mtime 10:09:06.919Z, SHA-256 `ab70831b6083795bb9e467e1699b887b52e05e655bdf7de2b0732296c6cd7e5b`). Its only executed check returned exit 1 on unknown `#check` identifiers `Nat.coprime_succ_self`, `Nat.coprime_succ_self_left`, and `Nat.factorial_even`. This is a failed exploratory probe, not an independent compiled lemma, countercontrol, review, or submission; it does not change the incomplete disposition. Final primary `m1` and `m2` source hashes were rechecked and remained `536233ef…3760` and `a1647c69…1349`, respectively. No downstream round file had appeared.
