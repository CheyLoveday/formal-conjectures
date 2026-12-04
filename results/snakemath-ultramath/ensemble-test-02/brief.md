# Ultramath research card: refute-odd-successor-prime

Campaign SHA-256: `8c60a88c0af12c26d619d61ece7b8764996dc5e9ebd0aebb0d7793e1d36e0301`
Card SHA-256: `ab73d88493eb284d7b1d7d4dae6a85e3d9105846051c478e99b87f21ac3a7838`
Attempt: `um-ff497df9ab89c1d17a194092524b84617ef8e2f11c49f4957738ba525a80dadb`
Checkpoint SHA-256: `6f2e9dbc424422b79eea8ebbba58b4b70f7e44b2a80e8b3cf885579faccb94ad`
Maximum elapsed wall time: 1800 seconds.

## Exact task

Obligation lane: `main`
Claim revision: `8525c9247ac6bec4862f12bbb53c88506422459cfa68efafca7b0f4c72520a13`
Scope gap: `open_premise`
Route: `counterexample`
Method: Find and independently verify an exact natural-number witness to the negation of the original universal claim.
Required representation: standalone Lean counterexample witness
Preservation: exact original statement revision
Adverse condition: An antecedent violation, primality error, bounded no-hit, timeout, or repaired theorem is not a counterexample to the original claim.
Stopping condition: Stop all roles within 1800 seconds after an exact witness and independent shadow check; otherwise return the bounded residual.
Re-entry condition: Resume only the same unfinished attempt after reconciling the persisted ensemble manifest.
Return contract: Standalone Lean source importing Mathlib and proving both the antecedent and negated primality conclusion for one explicit witness, plus replacement-substitution explanation.

## Frozen source inputs

--- statement.md (sha256 8525c9247ac6bec4862f12bbb53c88506422459cfa68efafca7b0f4c72520a13) ---
Controlled ensemble test 02: falsification.
Original universal claim: for every natural number n, n % 2 = 1 implies Nat.Prime (n + 1).
The exact Lean proposition is `∀ n : Nat, n % 2 = 1 → Nat.Prime (n + 1)`.
A counterexample must preserve the natural-number domain and satisfy both the antecedent and the negation of Nat.Prime (n + 1).
A bounded no-hit, revised statement, or invalid witness is not a counterexample to the original claim.


## Parallel research

Register a genuinely distinct direction before research. Suggested direction
vocabulary (not preassigned member identities): counterexample_search, direct_proof.
Share useful findings on the Ultramath board, but do not treat a board assertion
as verified evidence. Work only in your assigned `.ultramath` member directory.

Produce complete UTF-8 proof, counterexample, computation, obstruction, or
residual artifacts. Run available checks and name exact artifact paths. Do not
edit the Mathfile, campaign sources, adapter schedule, admissions, reviews,
SnakeMath journal, or another member's files. Do not claim that an unrun check
was run. The lead coordinator will judge the report, verify it independently,
and construct any SnakeMath return and review.
