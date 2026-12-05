# P2 discovery ledger (Erdos 939)

Environment: direct `/opt/lean/bin/lean` reports Lean 4.35.0; repository `lean-toolchain` says v4.33.1. `LEAN_PATH` is the prebuilt `/opt` Mathlib. Manifest mathlib rev `0df444a360eaa60ab8c11dca51a86af692955474`. Do not infer direct-Lean and repository-Lake equivalence.

Exact project source findings (read-only):
- `Nat.Full k n := ∀ p ∈ n.primeFactors, p^k ∣ n`, in `FormalConjecturesForMathlib/Data/Nat/Full.lean`.
- `Finset.Coprime S := S.gcd id = 1` (reducible), in `FormalConjecturesForMathlib/Data/Nat/Prime/Finset.lean`.
- `Erdos939Sums` is in namespace `Erdos939`, with card `r-2`, joint gcd, full sum, positivity and full legs.
- `Nat.mem_primeFactors : p ∈ n.primeFactors ↔ p.Prime ∧ p ∣ n ∧ n ≠ 0`.
- `Nat.primeFactors_mul`, `Nat.primeFactors_pow`, factorization APIs and `Finset.gcd` APIs identified in the active source tree.

Planned adapters: Full multiplication/power closure; coefficient absorption by a common B; joint gcd from one leg coprime to all others; prime-factorization exponent separation; image card/sum transport.

Controls: no proof uses canonical sorry-backed theorems. `probe_numeric.lean` deliberately tests the actual numeric import. A `lake env` probe was interrupted after it started materialising dependencies and is NOT a successful check; direct `lean` only thereafter.
