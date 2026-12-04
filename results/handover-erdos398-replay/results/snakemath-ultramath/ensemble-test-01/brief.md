# Ultramath research card: prove-mul-add-two

Campaign SHA-256: `c1aa22645fdd5f7f5c927dfb516e45c6157fc51e26dc48c3139d11deee83cfac`
Card SHA-256: `035250a7df77e6784d148516f7babb5f046cd5efe9bd87a8f5d6d68f63f98ced`
Attempt: `um-f1ef5ad4769dfb5a5a8967b6cfa1d65c0fa07ac48a9913b41fe4eb825debf139`
Checkpoint SHA-256: `034ad20bcc9095b99e2f3959f9009807c0bb00ee9e74914382e4fb41b3a7c673`
Maximum elapsed wall time: 1800 seconds.

## Exact task

Obligation lane: `main`
Claim revision: `552b1d5b9d14f4a0d4c8ea54a283d61b261ba0bc005960095a3e21e1083768ac`
Scope gap: `open_premise`
Route: `missing_lemma`
Method: Construct the exact proof, with shadow reproduction and monitored evidence gates.
Required representation: Lean 4 source
Preservation: exact statement revision
Adverse condition: A changed statement, unchecked artifact, duplicated attempt, or shadow copied before independent work does not qualify.
Stopping condition: Stop all roles within the shared 1800-second attempt after a checked candidate and independent shadow check.
Re-entry condition: Resume only the same unfinished attempt after reconciling the persisted ensemble manifest.
Return contract: A standalone Lean file importing Mathlib and declaring theorem mul_add_two exactly.

## Frozen source inputs

--- statement.md (sha256 552b1d5b9d14f4a0d4c8ea54a283d61b261ba0bc005960095a3e21e1083768ac) ---
Controlled ensemble test 01.
For every natural number n, n * (n + 2) = n * n + 2 * n.
The exact Lean declaration must be `theorem mul_add_two (n : Nat) : n * (n + 2) = n * n + 2 * n`.
No sorry, admit, new axioms, unsafe shortcuts, or altered theorem statement are permitted.


## Parallel research

Register a genuinely distinct direction before research. Suggested direction
vocabulary (not preassigned member identities): direct_proof, counterexample_search.
Share useful findings on the Ultramath board, but do not treat a board assertion
as verified evidence. Work only in your assigned `.ultramath` member directory.

Produce complete UTF-8 proof, counterexample, computation, obstruction, or
residual artifacts. Run available checks and name exact artifact paths. Do not
edit the Mathfile, campaign sources, adapter schedule, admissions, reviews,
SnakeMath journal, or another member's files. Do not claim that an unrun check
was run. The lead coordinator will judge the report, verify it independently,
and construct any SnakeMath return and review.
