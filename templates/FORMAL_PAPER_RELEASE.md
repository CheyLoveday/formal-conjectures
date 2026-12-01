# {{Paper title}} — release record for {{version or candidate}}

Copy this file into the paper repository. Fill in the fields in double braces, link
existing artifacts, and remove optional rows that add nothing to the selected
release. Record the reason when a requested check is unavailable. A prepared
release, a published release, and a successful verifier run each have their
own status.

## Result and release identity

- **Exact result** — {{statement or stable theorem anchor, with its domain,
  hypotheses, conclusion, and boundary cases}}
- **Scope** — {{what is formalised, what uses cited results or finite evidence,
  and any limits a reader needs to know}}
- **Article identity** — {{editable source, source SHA-256, edition and commit}}
- **Verification identity** — {{frozen source digest and run ID}}
- **Delivery** — {{candidate or published, intended audience, asset list,
  branch or tag, and actual release date/identifier if assigned}}

## Author credit, citation, and permissions

| Item | Record |
| --- | --- |
| Byline and affiliation | {{exact wording and confirmed precedent or author decision}} |
| Citation | {{citation file, title/version consistency, schema check and actual DOI or identifier if assigned}} |
| Contributions and assistance | {{prior mathematical work, imported proof suppliers, contributors, AI assistance actually used, and who performed each review}} |
| Original materials | {{licence for the article and figures, code, and original data or certificates, with scope and licence texts}} |
| Third-party materials | {{path or component, pinned source, copyright notice, terms and modifications, plus unresolved permissions}} |
| Release assets | {{files permitted for redistribution, including any automatic Git source archives}} |

Check the byline against the visible paper, PDF metadata, citation and release
notes. Record prospective terms as such. A repository licence label does not
establish redistribution rights for third-party material.

## Reader entry points and build

The repository landing page should lead with the exact result and scope.
Provide a short **Start here** for reading the paper, reconstructing the proof,
and checking its evidence.

| Reader purpose | Artifact and version |
| --- | --- |
| Read or edit the result | {{PDF or GitHub reading link, stable theorem anchor and editable source}} |
| Follow the argument | {{proof companion and theorem-to-Lean crosswalk}} |
| Inspect assurance | {{verified scope, receipt, commands and known gaps}} |
| Reproduce an included finite check | {{certificate, exact verifier, invocation and covered domain}} |
| Cite or reuse | {{release notes, citation and licence notice}} |

Use one editable publication source in its existing format. For each generated
view, record the source path and SHA-256, output path and SHA-256, generation
command and tool versions. Include the source path, generation command, source
hash, and a do-not-edit notice in each generated GitHub reading copy. Regenerate
it from the recorded source and compare the bytes. Label standalone HTML for
download unless it has a hosted reading URL.

Record source fidelity and reproducibility, parser and link checks, and visual
inspection separately. Review the article and the technical documents reached
from the landing page. Check theorem numbering, formulas, guards, exceptional
cases, references, and embedded code.

## Lamport-Plus and theorem-to-Lean correspondence

State the governing idea in a paragraph. Give the top-level proof steps fixed
labels. Expand the steps where a witness, case split, boundary, or imported
result drives the conclusion. Add reconstruction questions when they serve
the reader.

| Step and article anchor | Scoped premises and inference | Formal supplier and evidence | Remaining obligation |
| --- | --- | --- | --- |
| {{L1 and anchor}} | {{premises, witness or case split, conclusion, and the reason it follows}} | {{fully qualified declaration, file, and evidence identity}} | {{closed, conditional, or exact open obligation}} |

Where an authenticated export graph is available, verify that named suppliers
occur in the transitive closure of the claimed root and record the audit
artifact hash. This establishes formal dependency. The semantic review still
explains how each prose assertion matches its supplier and identifies which
statements and definitions received direct comparison. Keep human proof,
bounded computation, and Lean coverage separately visible.

## odProof verification

| Input or observation | Record |
| --- | --- |
| Candidate and independent reference | {{repositories, exact commits and archive digests, independently frozen statement, and any shared proof support}} |
| Selected contract | {{targets, protected definitions, premises, allowed axioms, coverage and requested Claim Closure scope}} |
| Execution identity | {{installed formal-code revision, Lean and dependency pins, checker builds, Modal image and environment digests, approved resource and spending envelope}} |
| Exact commands and attempts | {{check-only preview, reviewed submission, progress and any recovery or failure records}} |
| Individual outcomes | {{each required checker, build and export coverage, comparison and axiom audit, including check failures and cleanup}} |
| Retained evidence | {{result, independently acquired expected request, receipts, evidence hashes, and bulk artifact location}} |

For a new Lean run, use the installed odProof **formal-code** CLI on Modal.
Retain `verify --check-only` before submission with `--reviewed-preview` and
`--progress-json`. Use the approved selection and spending authority.
Recover interruptions with `formal-code recover` instead of starting a
duplicate run.

For full verification, record all six checkers separately: `leanchecker`,
`leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche`, and `con-ron`.
Require complete export coverage and strict auditing of all exported axioms.
The baseline permitted set is `propext`, `Classical.choice`, and `Quot.sound`,
with stricter policies recorded where applicable. Require comparison PASS
and Claim Closure MET when requested. A focused run has its own narrower
scope.

For retained evidence, record an offline inspection. When the pinned CLI
supports `--paper-coverage`, the file can bind reader notes to the candidate
archive digest:

```json
{
  "paper": "{{paper title}}",
  "source_archive_sha256": "{{verified candidate archive SHA-256}}",
  "gaps": ["{{documented coverage limit, or use an empty list}}"]
}
```

```sh
formal-code inspect "$formal_result" \
  --request "$expected_request" \
  --paper-coverage "$paper_coverage_notes"
```

Set the shell variables to the retained paths before running the command.
When the paper-notes option is unavailable, inspect with `--request` and
record paper correspondence separately. When using it, retain the report
and check `SOURCE_MATCHED`. Check exact source and environment binding,
individual outcomes, authenticated receipts and confirmed cleanup. Record
requested checks with missing or unsupported evidence as incomplete.

## Deliverables and disposition

- **Artifact manifest** — {{small explicit list, digests, reproducibility or
  unpack check, and public versus retained locations}}
- **Scale** — {{article pages and main theorem count, proof modules and
  project-owned declarations, export or artifact size, measured replay time}}
- **Mathematical and verification status** — {{proof and premises, mechanical
  verification result, Claim Closure if requested, and actual human review}}
- **Publication status** — {{prepared or published, exact commit or tag,
  authorised delivery destination and remaining release decisions}}

Recheck the release candidate against the exact theorem and the evidence.
Record who made the release decision and preserve the failed attempts and
earlier editions.
