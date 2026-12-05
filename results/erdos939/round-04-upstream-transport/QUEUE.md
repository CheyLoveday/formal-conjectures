# Queued separately: upstream Lean transport for Erdős 939

Status: **QUEUED — no swarm, campaign attempt, canonical edit, admission or release action started.**

This task is deliberately separate from the constructive r=4 witness rounds. It transports already accepted standalone r>=6 proofs to the canonical project constant; it does not supply the missing r=4 witness or infinitude.

## Frozen inputs

- `.ultramath/smx9gqm2m/m1/Erdos939SixPlus.lean`, SHA-256 `c667db07ac64ede4ea9db64512e2b4bc013d851193e63b3721c246510f6117f0`, lead-accepted standalone proof.
- `.ultramath/smx9gqm2m/m2/Candidate.lean`, SHA-256 `37b7c9efc53bfc69b48540cf856029a354f24634122321d24a8a6b760f4c366d`, lead-accepted standalone assembly.
- Canonical `FormalConjectures/ErdosProblems/939.lean` and its `Erdos939Sums` definition, still read-only at queue creation.
- Canonical `Nat.Full` and `Finset.Coprime` sources.

## Entry prerequisites

1. Reconcile active swarms before any launch. Constructive round 03 and the older monitors occupy the current roster; do not exceed eight active members.
2. Reconcile the actual project toolchain (`lean-toolchain` says 4.33.1) with the verified standalone builds (active `/opt/lean/bin/lean` is 4.35.0). Do not install, downgrade, update dependencies or rewrite pins without explicit agreement.
3. Build the actual project import `FormalConjectures.ErdosProblems.«939»` or an approved exact dependency path. Resolve the recorded `Batteries.Data.Nat.Gcd.olean` blocker rather than deleting the import from a canonical consumer artifact.
4. Keep both original standalone files unchanged. Work on integration copies in a new result directory, not in canonical files or member roots.

## Work package and intended ownership

One primary integration specialist plus one independent semantic/shadow reviewer; add a monitor if a separate cohort is launched. The primary imports the canonical definitions, removes duplicate local definitions from the integration copy, and produces an exact theorem of the form `∀ r ≥ 6, (Erdos939.Erdos939Sums r).Nonempty` using the canonical constant. The shadow independently compares elaborated constants and replays compilation and axiom dependencies. The lead alone owns any lifecycle or SnakeMath writes.

The transport may reuse either proof, but must not rely on the other proof's acceptance as a theorem premise. All required source-level bridges must compile with the pinned project environment, not only against standalone Mathlib.

## Acceptance gates

- Exact elaborated target: `∀ r ≥ 6, (Erdos939.Erdos939Sums r).Nonempty` with the **canonical** `Erdos939.Erdos939Sums`, not a redefinition.
- No `sorry`, `admit`, new axioms, `unsafe` or `native_decide`; final `#print axioms` has no `sorryAx`.
- Import/build uses the reconciled actual project dependency path and versions, with toolchain differences explicitly dispositioned.
- All split positivity/injectivity/sum, q-factorization/B-coprimality distinctness, joint gcd, card and Full guards still elaborate after duplicate definitions are removed.
- r=6/7/8 checks and adverse r=4/duplicate controls remain valid.
- Independent semantic review and a fresh lead replay use the same final integration bytes and hashes.
- Canonical edits and any SnakeMath admission remain separately requested. No admission, release, owner acceptance, infinitude or r=4 closure follows from transport alone.

## Downstream use after transport and an r=4 witness

Combine: the accepted r=5 witness proof in the canonical file, this transported r>=6 existence theorem, and a separately certified r=4 witness. Only then is the full upstream `erdos_939` existence theorem eligible for a proof patch. The separate finiteness statements are untouched.
