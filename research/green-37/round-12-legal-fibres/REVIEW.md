# Round 12 — review and verification record

## Target, branch and custody

- Canonical target: `FormalConjectures/GreensOpenProblems/37.lean`, SHA-256
  `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f`.
- `Green37.green_37_lower_bound` still contains `sorry`. The file was not edited.
- Round-12 base: `c00bc02fe8c6352f38b527e4e6b9ca8bae021820`.
- A clean checkpoint commit, `827acd63a6244e226043e24790264f7d3ead1537`, was already
  present when this continuation began. The closeout changes are built on it.
- Round-10 and Round-11 bytes are preserved. No Lean build was run in Round 12.

Swarm `smy8hzmhr` returned the requested 16 members, 1,440 minutes, 500 model steps/member,
budget 16,000 and maximum reasoning: 5 DeepSeek Flash, 2 Kimi, 5 GLM and 4 Mistral Flash.
Fourteen mathematical lanes plus independent shadow m15 and custody monitor m16 ran inside
that single swarm. It finished with 14 scoped acceptances and two abandoned unsubmitted
directions, m8/d11 and m12/d4. Neither abandoned direction was restarted. The host's
`solved` state is administrative only.

## Review independence

The lead wrote none of the primary member artifacts and reviewed them as a non-author.
m15 supplied an independent in-swarm shadow derivation and selected-byte review; m16 supplied
custody evidence only. This is lead-led non-author mathematical review with one independent
shadow and deterministic replay, **not** external peer review, full fresh-context referee
coverage, SnakeMath admission or release certification.

The accepted report scopes and exact replay claims are recorded in
[`candidates/lead-verdicts.json`](candidates/lead-verdicts.json). The main execution evidence
is:

| Member | Accepted scope | Lead evidence |
|---|---|---|
| m14/d8 | exact four-slope SD obstruction | two byte-identical exact replays; shadow endpoint correction |
| m15/d12 | independent pencil and MIN-degree countercontrols | three replays and selected-byte checks |
| m13/d3 | diagonal legal-fibre identity and full-$J$ oracle | full byte-identical oracle replay and tamper controls |
| m16/d1 | deterministic custody only | eight source gates, 413/413 Round-11 entries, hostile tests, separate finalization |
| m10/d14 | old-cap ledger and witness-slope saturation | corrected `verify.sh` replay and manifest |
| m6/d13 | dual-pencil incidence capacity | byte-identical replay, 78 capped checks, vector/full-$J$ controls |
| m1/d9 | degree concentration and central-window localization | exact `verify.py` replay and manifest |
| m3/d10 | arbitrary degree profiles and non-negligible bin loss | byte-identical `checks.py` replay |
| m4/d5 | algebraic-degree exclusions and three-slope records | two byte-identical replays, generated JSON, 26,775 hostile checks |
| m5/d2 | constructive finite-roster SD bounds | two replays, roster JSON and manifest |
| m7/d6 | fixed-atom exclusion and recurrence | two byte-identical replays and manifest |
| m2/d7 | quantitative near-kernel stability | byte-identical replay and 220 random-chain controls |
| m9/d16 | exact $Y$-fibre partition and corrected spread | replay and all six manifest entries; one terminal-newline difference |
| m11/d15 | restricted exact modification core | original 16/16 manifest, byte-identical `all` and `all e2`, new independent controls |

Executing the same checker is custody/replay, not an independent proof of its mathematical
predicate. Load-bearing implications were separately reconstructed in the verdicts and the
correction notices. Finite checks are not asymptotic proof.

## Rejected, repaired and excluded claims

Two initial submissions were rejected and then repaired:

1. **m10:** Round-05 polarity was overstated. The corrected report leaves margin-zero (6.4)
   open and is accepted only for the premise ledger and witness-slope budget.
2. **m9:** the spread correction had the wrong sign. The accepted averaged form gives only
   an $o(\log M)$ correction on admissible ranges.

Other scoped exclusions are preserved in `issues/01` through `issues/04`, including the
minimum-degree-product control and the ST constant typo.

### m11 mandatory scope

m11 was not accepted wholesale. The stale code header
$$I(X;D\mid Z_r)=H(Z_r)-H(V)$$
and its claimed projection consequences are false. The accepted body identity is
$$I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U).$$
The lead also recorded the $\deg_v$ walk-mass typos, restored the missing $h_2(\theta)$ term
in the Lemma 3a proof display, replaced Theorem 3(ii)'s unjustified two-line conditioning
comparison with a direct full-survival-event argument, and corrected the whole-pencil E1(c)
control.

The claimed per-line $\Theta(M^{4/3})$, total $\Theta(M^3)$, necessary constant-factor fibre
shrinkage and forced $\Theta(N)$ deletion are not established and are excluded. Saturation
gives degree concentration in probability, not those uniform/moment asymptotics. A lead
control exhibits unchanged fibre cardinality with reweighted posterior, exposing the missing
case. Obligation V is retained only as an open question, not a pinned classification.
See [issue 06](issues/06-m11-modification/README.md) and
[the m11 lead review](candidates/m11/LEAD_REVIEW.md).

## m11 executions in this continuation

From `.ultramath/smy8hzmhr/m11`:

```sh
sha256sum -c SHA256SUMS
python3 src/pencil_modification.py all
python3 src/pencil_modification.py all e2
```

- Original manifest: 16/16 entries passed.
- `all`: exit 0 in 59.35 seconds; stdout byte-identical to `out/run_all_quick.json`, SHA-256
  `caa968936980d356bd14f628868f9c5e248dd53dd6f2f7c31bef4b0444ee4fc4`.
- `all e2`: exit 0 in 229.93 seconds; stdout byte-identical to `out/run_all.json`, SHA-256
  `9908cb738058deafa59da55aef4eda81fa46936f57a4156418e9da30bdf77784`.
- Captured stderr contained only the external `/usr/bin/time` receipt. The files are JSON
  streams of six sequential values, not standalone JSON documents.
- New `independent_controls.py`: exit 0 with empty stderr. It checked corrected whole-pencil
  deletion ($N'=20$, exact independence), direct usage formulas, the stale-header
  countercontrol and the unchanged-support posterior-reweighting witness.

An initial lead replay redirection used one directory level too many and exited 1 before
Python started; the corrected command above is the successful record. A background launch
was unavailable, so the extended replay ran in the foreground. The approximately 17-minute
`src/per_line_effect.py` diagnostic was not rerun, and no accepted claim depends on it.

## Final machine checks

The closeout includes deterministic candidate/root manifests, standalone-JSON and
JSON-stream validation, JSONL validation, replay-byte comparisons, original-manifest checks,
Markdown link checks and staged-path guards. Actual counts and results are in
[`verification/FINAL_RESULTS.json`](verification/FINAL_RESULTS.json) and the other files in
[`verification/`](verification/). The root manifest covers every commit-eligible regular file
in this round directory except itself; `.scratch/`, `__pycache__/` and `.pyc` caches are
explicitly excluded so the committed manifest does not reference ignored files.

A fresh custody command confirms m16's original manifest at **362/362** with empty stderr.
The later 367-entry finalization receipt currently matches **365/367**:
`artifact-validation.json` and `check-results.json` differ from its recorded hashes. Those
two mismatches are preserved as a historical-receipt boundary, not converted into a clean
current-manifest pass. See
[`verification/M16_FINALIZE_RECEIPT_CHECK.json`](verification/M16_FINALIZE_RECEIPT_CHECK.json).
One intentionally malformed m16 JSON fixture is likewise excluded from ordinary JSON
validity and explicitly counted as a hostile control, not silently treated as valid.

Separately created untracked Round-13 files and root scratch outputs in the shared workspace
were not reviewed, modified or included in Round-12 staging. They are outside this closeout.

## Not run / not established

- No Lean elaboration, kernel replay or statement-correspondence audit.
- No external fresh-context referee or repository-wide Lean test suite.
- No uniform joint cap, positive uniform $1/30$ gain, exact full-premise counterexample,
  Davis-to-Green–Ruzsa transport or fixed-$k$ lower exponents tending to $1$.
- No SnakeMath normalization, journal write, dry-run, application, admission, release,
  owner acceptance, public PR or upstream submission.
The staged-path checker initially misparsed Git's NUL-separated name-status output and then found one `git diff --cached --check` warning: `candidates/m11/src/chain_core.py:397: new blank line at EOF`. Both attempts are preserved. The member file remains byte-identical (SHA-256 `981354c0807464df468f4357f82f6cf7b2eab1ef0d32a9c931c8d59edc3450bc`); only this exact hash-bound warning is exempted, and all other staged whitespace errors fail the guard.
