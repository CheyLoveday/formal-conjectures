from pathlib import Path
import hashlib

member = Path(__file__).resolve().parent
repo = member.parents[2]
canonical = (repo / "FormalConjectures/ErdosProblems/939.lean").read_text()
candidate = (member / "Erdos939SixPlus.lean").read_text()
full_src = (repo / "FormalConjecturesForMathlib/Data/Nat/Full.lean").read_text()
coprime_src = (repo / "FormalConjecturesForMathlib/Data/Nat/Prime/Finset.lean").read_text()

sums_decl = """def Erdos939Sums (r : ℕ) :=
    {S : Finset ℕ | S.card = r - 2 ∧ S.Coprime ∧ r.Full (∑ s ∈ S, s) ∧
      ∀ s ∈ S, 0 < s ∧ r.Full s}"""
full_decl = "def Full (k : ℕ) (n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p^k ∣ n"
coprime_decl = "@[reducible] def Finset.Coprime (S : Finset ℕ) : Prop := S.gcd id = 1"

checks = {
    "canonical Erdos939Sums declaration occurs verbatim in candidate":
        sums_decl in canonical and candidate.count(sums_decl) == 1,
    "canonical Nat.Full declaration occurs (modulo source spacing) in candidate":
        full_decl in full_src and
        candidate.count("def Full (k : ℕ) (n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p ^ k ∣ n") == 1,
    "canonical Finset.Coprime declaration occurs verbatim in candidate":
        coprime_decl in coprime_src and candidate.count(coprime_decl) == 1,
}
for name, ok in checks.items():
    print(("PASS" if ok else "FAIL") + ": " + name)
print("canonical 939 sha256=" + hashlib.sha256(canonical.encode()).hexdigest())
print("candidate sha256=" + hashlib.sha256(candidate.encode()).hexdigest())
if not all(checks.values()):
    raise SystemExit(1)
