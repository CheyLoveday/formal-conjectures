# A343099 verification and reproduction

## Run results

The retained odProof run `1d349ad6bc204d10af2f657054f0400c` used Lean 4.35.0,
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, and the installed
`formal-code` CLI from `cecb980fe7c3c7573418027e3a7b05002fdda442` on Modal.
The [run summary](prime-mass/evidence/full/verification-summary.json) records
build and export coverage and the six individual PASS results, for
`leanchecker`, `leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche` and
`con-ron`. Strict auditing found only `propext`, `Classical.choice` and
`Quot.sound` across 78,901 exported units. Protected comparison of the two
theorems and six definitions passed. Native and Modal cleanup are confirmed.
Claim Closure was outside the selection and consumer acceptance is `NOT_ASSERTED`.

The [receipt](prime-mass/evidence/full/result/receipt.json) and [expected request](prime-mass/evidence/full/result.expected.json)
are unchanged. The portable intent omits the local budget-ledger path. Its
original hash and the removed field are recorded in `PROVENANCE.json`.
The native request, terminal record, coverage and compressed inspector
outputs are retained. Bulk exports and complete stage logs have separate
custody in the historical evidence; they are excluded from the packet.

## Check the archive offline

From packet root, with the pinned `formal-code` installed:

```sh
shasum -a 256 -c SHA256SUMS
archive_evidence=verification/prime-mass/evidence/full
readback_directory=$(mktemp -d)
cp "$archive_evidence/result/intent.json" "$archive_evidence/result/receipt.json" "$readback_directory/"
tar -cf "$readback_directory/input.tar" -C paper/assurance wire.json
formal-code inspect "$readback_directory" \
  --request "$archive_evidence/result.expected.json" \
  --paper-coverage paper/assurance/paper-coverage.json
python3 paper/assurance/check-leaves.py
```

Expected output includes `VERIFIED`, `COMPLETE`, `PASS`, `SOURCE_MATCHED`
and `CONFIRMED` cleanup. This reads historical evidence without executing Lean.

## Reconstruct the verified inputs

The extracted trees match the source archives and per-file manifests in
`proof/` and `specification/`. The original `prepare.py` is retained byte for
byte. Its wrapper uses the already selected source pool, regenerates the
donor modules and registration, and reconstructs both frozen trees. The
reference proposition comes from the independently retrieved registration.
The reference proof shares the frozen support.

```sh
donor_file=$(mktemp)
curl -fLSs https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f819bc658afbbdf8af8329decacc6335d1f13c9d/proofs/oeis-a004432.lean -o "$donor_file"
python3 -B verification/reconstruct.py "$donor_file"
```

The donor SHA-256 and registration blob are checked before generation.
No Lean or Lake process is used by reconstruction. The C++ audit may be
replayed using the [commands in its retained README](../certificates/independent-audit/README.md#reproduce)
in a disposable copy of that directory.

## Replay on Modal

The [frozen selection](https://github.com/CheyLoveday/formal-conjectures/blob/e63e8dacfef0f8174da1fd636287931c26634dcb/verification/prime-mass/evidence/full/SELECTION.md)
records all targets, strict axiom auditing, checker identities, environment
pins and original execution resources. For authorized new execution use the
installed, pinned `formal-code` CLI on Modal with the candidate
`proof/candidate`, reference `specification/reference`, and auxiliary input
`scratch/RegisteredAudit.lean`. Use an approved image, matched Mathlib
preparation, resource profile and campaign budget. Use a fresh result path and
run identity. Adapt the environment-dependent paths in the original
[check-only](https://github.com/CheyLoveday/formal-conjectures/blob/e63e8dacfef0f8174da1fd636287931c26634dcb/verification/prime-mass/evidence/full/preview.sh)
and [reviewed submission](https://github.com/CheyLoveday/formal-conjectures/blob/e63e8dacfef0f8174da1fd636287931c26634dcb/verification/prime-mass/evidence/full/submit.sh)
commands. Submit with `--reviewed-preview` and `--progress-json`, recover
interrupted runs with `formal-code recover`, and inspect retained evidence
against the independently retained request. Run Lean only through odProof on
Modal. The packet readback requires no paid execution.
