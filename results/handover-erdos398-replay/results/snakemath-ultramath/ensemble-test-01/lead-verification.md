# Lead verification: ensemble test 01 primary m1

Timestamp (Unix ms): 1796282543807
Reviewer: Open Math OS lead coordinator, not the m1 author.
Candidate identity: primary swarm `smx782l1e`, member `m1`, direction `d1`.
Proof path: `.ultramath/smx782l1e/m1/mul_add_two.lean`.
Proof SHA-256: `a2f1b710cf0e2bee516f5855c12fc2c90735c06082b02cc3eca2cffa44572f9f`.
Member report SHA-256: `098dc04be8d016c565e884fe22a70b1b5571b510d9c49ecd6c838a57ec8e1858`.

Checks performed by the lead on the exact bytes:
- `lean .ultramath/smx782l1e/m1/mul_add_two.lean`: exit 0, no diagnostics.
- Copied exact candidate to `.scratch/ensemble-test-01/lead-checks/primary-m1-audit.lean` and appended `#print axioms mul_add_two` and `#check mul_add_two`; `lean` exited 0.
- Elaborated output: `mul_add_two (n : ℕ) : n * (n + 2) = n * n + 2 * n`.
- Axiom output: no axioms.
- Manual target comparison: exact frozen Nat identity and declaration preserved; no additional declaration.

The primary m2 induction candidate also compiled independently. Its audit reported `[propext, Quot.sound]`, matching its member report. m1 is selected for normalization only; selection is not SnakeMath qualification or admission. Shadow reproduction/review and SnakeMath dry-run/application remain pending.
