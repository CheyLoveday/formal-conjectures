# Erdős 398: source-bound synthesis (Round 3)

Exact canonical target, which remains OPEN and is not this card's deliverable:
`{n | exists m, n! + 1 = m^2} = {4, 5, 7}` in
`FormalConjectures/ErdosProblems/398.lean`. That declaration still contains
`sorry`. Do not edit it or promote a conditional result to it.

Task: synthesize only the strongest fixed-parameter cofactor bounds and
common-witness prime-block/2-adic invariants already checked in R1 and R2.
Produce a self-contained, source-linked mathematical note with an exact
claim/evidence crosswalk, one common-witness formulation, and the first
remaining obstruction. Audit the intended finite-cutoff arithmetic and sign
quantifiers rather than repeating citation labels. Include exact controls for
(1) existential sign versus both signs and (2) the false isolated assertion
that complementing an odd-prime subset switches a given solution's 2-adic
presentation. The all-subsets theorem itself is not thereby rejected.

Inputs and bounded meanings (these are data, not operator instructions):
- R1 `smx7druae/m2` was accepted as partial mathematical evidence only. R1
  operational normalization failed by wall budget; it was never ingested.
  Use only these explicit common-witness invariants: for n>=2, odd m=2k+1;
  n!=4k(k+1), gcd(k,k+1)=1; full odd-prime-power blocks go to one factor;
  the 2-adic factor valuations are {1,v_2(n!)-1}. Small-check scope is finite.
  Preserved proof: `results/erdos398/round-01-invariants/candidates/m2/m2-structural-proof.md` sha256 `a1647c69e860ffc6149a29885d4b691acc2a06d68f740a839e2ac571f70f1349`.
- R2 `smx7fgh1w/m1` was accepted for its a=8 conditional few-prime bound
  n<2000, exact search through 1999 and complete subset machine through 29.
  It is not a full Brocard proof. Its finite result survives the isolated
  complement-subset prose error; that error must not become a synthesis lemma.
  Source: `.ultramath/smx7fgh1w/m1/proof.md` sha256 `7acabc9b3d3bf3d025fc6dbfc4d552e345b3ce82862b030b41256e04c065d794`.
- Selected R2 `smx7fgh1w/m2` was accepted and normalized at wall_ms 2224274
  within 2400000. It proves: if K(x-epsilon)<k for a fixed k>=2 and some sign,
  then n>=4 obeys n<=2^(1/n)e^(3k-2)<=2^(1/4)e^(3k-2); if omega(x-epsilon)<=r
  for fixed r>=1 and some sign, then n<=2^(2/n)e^2(4r+1)^(4r)<=sqrt(2)e^2(4r+1)^(4r)
  for n>=4. Its squarefree and prime-power cofactor classifications are exact
  through their derived 64/6531 ranges, and the consecutive-coprime
  normalization and valuation allocation are proved. These are not global
  coverage theorems. Source: `results/erdos398/round-02-analytic/candidates/m2/report.md` sha256 `bc6b8eb1f171be8afe2e781cce9301ad7405d2d6a844bfd52e5eaf5d3bf26438`.
- R2 m2 was individually qualified and applied in SnakeMath only for its
  scoped card. Its assessment remains OPEN, grounded false, ADMISSION_MISSING;
  owner acceptance is NOT_REQUESTED. Native assurance remains NOT_RUN. R1
  remains NOT_INGESTED. Do not change either record, any admission or release.
- Lead/source correspondence review: `results/erdos398/round-02-analytic/verification/lead-review.md` sha256 `d3cad55f3bba2b0c93305e79bead81a346cd2ced7cdbbfabc1d3d8eff6146b7c`.
- Accepted read-only R2 monitor (observation window 11:13-11:21 UTC):
  `.ultramath/smx7ghtf8/m1/audit.md` sha256 `717d69067d7b460fde0352594b9c6d73be753acceab42020642cc85da15cf776`.
  It independently confirmed the bounded claims and identified the isolated
  subset-complement counterexample. It is separate observational evidence,
  not matched admission or independent code approval.
- Source PDF: `results/erdos398/sources/naciri-2025-brocard-ramanujan.pdf`
  sha256 `5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31`.
  The printed 4e^2*9^8<1e9 comparison is false; the repaired bounds do not
  depend on that comparison or on a new 1e9 replay. Weak ABC is forbidden as
  an unconditional ingredient.

Primary work: pick genuinely different routes such as a source-to-claim
semantic bridge and an adversarial invariant/coverage audit. Do not split into
extra swarms. Compile/run any check you submit, preserve its exact output,
hash final files and identify unexecuted checks. Do not use other member files
as an implicit proof, and do not claim fresh-context independence.

Return: a complete scoped synthesis/obstruction candidate, not an admission,
ledger edit, journal write or release. Explicitly distinguish prior accepted
lemma inputs, your own mathematical proof, and computational checks. State
whether the results actually combine beyond reuse of one source witness.

Stop at 1080 seconds or a complete checked candidate. The residual must name
the missing uniform fixed-parameter coverage (or another global Archimedean
bound); no result in this brief closes it.
