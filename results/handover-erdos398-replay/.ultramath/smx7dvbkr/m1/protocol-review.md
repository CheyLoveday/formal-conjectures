# Protocol and rigor review — actual Erdős 398 R1 launches

**Cutoff:** 2026-12-03T10:08:29Z  
**Disposition:** **CLOSURE INCOMPLETE; NO QUALIFIED RETURN OBSERVED.**  
This is a monitor assessment against `.skill/coordinate-snakemath-ultramath`, not lead approval, mathematical acceptance, code admission, or owner acceptance.

## Gate review

| Gate / issue | Observed assessment |
|---|---|
| Frozen campaign | The statement, brief, request, schedule, plan, and event-log hashes cross-check as recorded in `monitor-log.md`. The card explicitly limits R1 to invariants and finite checks. The source Brocard theorem remains `sorry`. |
| REQUESTED / REQUEST_SENT | For the three selected swarms, explicit model/member/minute/step values match requested and recorded actual values. Five selected members fit declared cap 8. |
| Launch-incident handling | Ten earlier default 8/360-minute/100-step primary cohorts are recorded as stopped and excluded. Their outputs are not evidence. The repetition is itself an operational nonconformance risk: the runbook says not to keep launching after an incorrect/default cohort, and no per-incident reconciliation or host stop receipts were retained in the inspected round bundle. Only the selected swarms are reviewed here. |
| ROSTER | **Incomplete.** Requested identities and roots match the selected launches, but every `members_detail.direction` remains `pending-direction` in `roster-v2.json`. Transcripts supply actual directions, not a reconciled roster receipt. Normalization must not rely on unresolved placeholders. |
| BRIEF | The frozen statement is a bounded JSON string marked as untrusted data, and the exact attempt/card is named. That establishes encapsulation only; it does not establish resistance to a malicious source or fresh-context isolation. |
| CANDIDATE | **Partial.** Primary `m2` has original artifacts and an actual `ultramath_submit`. Primary `m1` has later usable artifacts and a board post but no observed submit/raw final report. Shadow `m1` has artifacts without submission; shadow `m2` has no observed artifact. Failed drafts remain chronologically visible. |
| Candidate ordering | `m2` completed and submitted before final `m1`; that ordering must not silently choose the winner or erase `m1`’s different bounded result. Conversely, later `m1` bytes are not a submitted candidate merely because they exist and compile. Exact bytes and the raw-report gate decide status, not chronology or confidence. |
| NORMALIZE | Not observed. No canonical return or normalization receipt was present. The unresolved roster and missing raw final report for `m1` are open blockers. |
| VERIFY | **Not complete for either final primary package.** Shadow `m1` did compile `m2`’s current Lean/Python bytes, but its primary listing/replay predates `m2`’s human-proof note and final bundle. It compiled an earlier `m1` Lean hash (`249cdb4c…`), not final `536233ef…`; source mtime and audit-log mtime confirm the drift. The observer checks establish successful checks, not the runbook’s complete non-author review semantics. |
| PREFLIGHT / DRY_RUN / APPLY / IDEMPOTENT_CHECK | Not observed. The event head remains at four LAUNCH events. No inference about journal safety, application, replay, or admission is warranted. |
| CLOSE | This monitor preserves observed successes, failures, missing roles, denials, drift, and limitations. It does not convert incomplete evidence into a PASS. |

## Mathematical scope: proof versus calculation

### 1. Primary `m1`: formal Lean results and separately generated certificates

Final `ExternalResidueInvariants.lean` compiled from SHA-256 `536233ef…3760`. Its proved content includes:

- for positive natural `m`, equivalence of `n!+1=m^2` and `n!=(m-1)(m+1)`;
- `gcd(n!,m)=1`, and no prime `p<=n` divides `m`;
- reduction of a hypothetical solution to a square in every `ZMod q`, and sound exclusion by a non-square residue;
- for every natural `m`, the finite implication `n<=30` plus the equation implies `n` is `4`, `5`, or `7`, using displayed prime-modulus certificates decided by Lean;
- the corresponding finite conclusion for the factorization form.

The Lean bounded theorem classifies **n values**, not by itself all corresponding `m` values. The exact script separately verifies the pairs `(4,5)`, `(5,11)`, `(7,71)` and byte-reproduces the stored JSON. Its nonsolution search is not a truncated search over `m`: a non-square modulo `q` excludes every integer square, and the independent observer recomputation verified all 28 certificates. These are rigorous finite exclusions, but **nothing follows for `n>=31`**.

### 2. Primary `m2`: two formal normalization lemmas, a human general argument, and finite computation

These layers must remain separate:

- **Lean proof:** only `normalized_factorization` and `normalized_factor_parts`, proving that an assumed `m=2k+1` yields `n!=4k(k+1)` and the two original factors are `2k` and `2(k+1)`. Both compile.
- **Human rigorous argument, not fully Lean-formalized:** the Markdown note derives positivity and oddness, `gcd(k,k+1)=1`, `gcd(m-1,m+1)=2`, the exact 2-adic split, and the restriction `m = +/-1 (mod p^{v_p(n!)})` for each odd prime `p<=n`, all for the same witness. On observer reading, the supplied elementary reasoning is coherent; it still needs a non-author review bound to the final note before protocol qualification. The Lean file does not machine-check these later steps.
- **Exact calculation:** Python `isqrt` exhausts squareness for each `n=0..12` and yields exactly the three known pairs. This is exhaustive over natural `m` for each fixed `n`, not a bounded `m` sieve. Additional assertions evaluate invariants only on those three bounded solutions; those evaluations alone would not prove the general invariants. The general argument is in the human note.
- **Adverse controls:** the note and script correctly reject coprimality of the original factors and the uniform-composite-sign strengthening (`71 mod 15 = 11`, neither `1` nor `14`). No inference is made for `n>=13`.

### 3. Shadow evidence

Shadow `m1` independently proves `gcd(m-1,m+1) | 2` over naturals, checks known and invalid concrete examples, and performs an independent exact `n=0..30` calculation before opening primary artifacts. This is good ordering evidence. It is not a completed final review: there is no raw submission, final-m1 replay, or review of all later m2 prose. Shared model/tooling and transcript ordering do not establish verified fresh-context isolation. Shadow `m2` supplied no evidence by the cutoff.

## Rigor gaps and required limitations

1. **Open problem unchanged.** Neither primary candidate proves Brocard’s problem or changes the source theorem’s `sorry`. The known pairs are controls, not newly discovered solutions.
2. **Finite horizons differ and remain finite.** Primary `m2` computes through `n=12`; primary `m1` and shadow `m1` cover through `n=30`. Neither justifies an unrestricted set equality. The stronger finite horizon does not erase the missing submission/review gates.
3. **General versus checked examples.** In `m2`, gcd/valuation/odd-prime-power assertions in Python are tests on three solutions. Their generality rests on the human proof, not those tests or the two Lean normalization lemmas.
4. **Review scope is incomplete.** `m2`’s final human note was not in shadow `m1`’s observed primary listing, and final `m1` differs from the shadow-audited bytes. A later lead reviewer must bind every derivation and check to final hashes.
5. **Artifact binding is snapshot-dependent.** `m2-SHA256SUMS` covers the note, Lean, and Python, all passing. It does not cover the verification log or manifest itself; the monitor separately records their hashes. Final `m1` has no author hash manifest/raw submission in the observed bundle; the monitor hashes are a timestamped snapshot, not a canonical receipt.
6. **No novelty claim is established.** The deliverables are new artifacts within this attempt. The elementary invariants and known solutions are not thereby new mathematical results, and no literature-novelty claim or full-problem solution was verified.
7. **Workflow assurance is bounded.** Member submission, shadow replay, observer verification, strict non-author review, controlled admission, and owner acceptance are different states. Only the first three partial activities were observed; no global/host enforcement claim follows.

## Denials and operational limitations

- Duplicate-direction registrations were refused correctly; the successful alternative directions are recorded in the monitor log.
- Repeated pre-registration board calls used nonexistent direction names and returned `invalid_input`; file-service calls also encountered invalid paths/missing files. They consumed substantial observed call budgets, although a causal claim about the missing final submissions would be speculative.
- Early Lean failures (`Nat.coprime_succ_self_right`, `Nat.dvd_sub'`, factorial syntax/tactic failures, and an import-before-`.olean` audit failure) are failed attempts, not final checks. The final cited files were rechecked separately.
- No actual `permission_denied` result or prohibited successful write was identified in the reviewed operations. This is not evidence that the host would deny every forbidden write; no denial-enforcement test was run by this observer.
- Default-cohort stop/exclusion claims and external liveness remain lead-reported, not independently host-verified. Their exclusion is preserved and their silence is never used as mathematical evidence.

## What would be required for later closure

Without performing any state change, this observer identifies the missing sequence: reconcile actual directions/roots into the roster; retain each raw final report and exact source snapshot; choose candidates on verified mathematical coverage rather than arrival order; rerun checks on final hashes; bind a genuinely non-author review to every Lean and human derivation; then let the lead independently handle normalization, native review, preflight, dry-run/apply, and replay if those gates are authorized. None of those downstream states is established by this report.
