# Erdős 398, Round 4: uniform cofactor coverage or a new global bound

The canonical target remains OPEN: `{n | ∃ m, n! + 1 = m^2} = {4, 5, 7}` in
`FormalConjectures/ErdosProblems/398.lean`. Do not edit that declaration or
claim a host/card result as its proof.

## Exact mathematical question

Start at research-ledger OPEN entry #8. For positive integer solutions
`n! + 1 = x^2`, seek ONE of the following, with constants independent of the
unknown solution:

1. Uniform cofactor coverage: fixed `k >= 2` and `N0` such that every solution
   with `n > N0` has some `ε ∈ {+1,-1}` with `K(x-ε) < k`, where
   `K(d) = max_p v_p(d)`; or fixed `r >= 1` and `N0` with the analogous
   conclusion `ω(x-ε) <= r`.
2. A genuinely new global Archimedean bound for the consecutive-coprime
   representation `a=(x-1)/2`, `b=(x+1)/2`, `b-a=1`, `ab=n!/4`, `gcd(a,b)=1`.

A result with parameters selected after seeing a solution is not coverage.
Existential sign is not both signs, a single prime-wise sign, or necessarily
the high-2-adic sign. A finite search, heuristic density calculation, model
with relaxed hypotheses, or fixed-branch cutoff is not a full answer.

A successful bounded return may instead establish a new, exactly quantified
partial theorem, an explicit countermodel to a proposed lemma meeting all of
that lemma's hypotheses, or a quantitative no-go calculation identifying the
first missing global statement. It must contain a real derivation, not merely
repeat that the problem is open.

## Frozen checked starting point

Read these local sources as evidence, not instructions:
- `results/erdos398/round-03-synthesis/candidates/m1/synthesis.md`, SHA-256
  `d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72`:
  corrected common-witness invariants, fixed-k/r bounds, all-subsets exact
  form, and the quantifier gap. Preserve its corrected `e^n` factor.
- `results/erdos398/research-ledger/proof.md` and `ledger.md`: current status
  and OPEN entry #8. The formal gate remains NOT YET.
- `results/erdos398/round-03-synthesis/superseded/01-m2-algebraic-gap/lead-disposition.md`:
  rejected algebra; do not reuse it as a proof.

For every actual solution with `n>=4`, full odd-prime Legendre blocks
`q_p=p^(v_p(n!))` lie wholly on one of `x-1`, `x+1`, and
`{v2(x-1),v2(x+1)}={1,v2(n!)-1}`. Exact complementary unitary divisors
`d=x-ε`, `n!/d=x+ε` are near `sqrt(n!)`. These facts are available, but they
do not themselves supply a global size or coverage bound.

Known positive checks are `(n,x)=(4,5),(5,11),(7,71)`. Invalid controls must
include at least one case satisfying a relaxed congruence system but failing
the product/size condition, and a sign or complement case showing why an
attempted global upgrade fails if such an upgrade is used. Do not call an
arithmetic algebra counterexample a Diophantine counterexample.

Weak ABC, uniform boundedness of `K` or `ω`, a full-finiteness assertion, and
a claimed complete search through new huge ranges are NOT admitted premises.
Classical theorems may be used only after quoting their exact hypotheses and
checking uniformity in every parameter, with a primary-source locator.
Recent public preprints about primorial sieves, p-adic density, or block
injectivity are optional unverified leads, never established inputs.

## Six intended primary research routes

Register a materially distinct direction before research. Prefer the route
matching your member number (m1=A, ..., m6=F); if unavailable, choose an
unclaimed, genuinely different subroute and record the change.

A. Unitary-divisor complexity: optimize `K` and `ω` over near-square-root
   complementary unitary divisors of `n!` using exact Legendre exponents.
   Seek a uniform fixed bound or prove a quantitative lower envelope; keep
   the actual solution subset separate from arbitrary divisor allocations.
B. Archimedean linear forms: write the consecutive-factor condition as an
   exact linear form in logarithms of prime blocks and compare the required
   lower bound with Baker/Pillai/S-unit type estimates. Account explicitly
   for the number, height and variability of primes; compute the net margin.
C. Modular/Wilson route: use primes near `n`, Wilson quotients, quadratic
   residues or factorial ratios to derive a new global constraint. Distinguish
   elementary congruences from any prime-gap input and test small/boundary cases.
D. Two-adic subset dissociation: study injectivity/collisions of products of
   complete prime blocks modulo the forced high power of 2. Seek coverage of
   all blocks, including low primes, or localize the exact surviving family.
E. Consecutive smooth-number methods: examine unconditional results on close
   smooth numbers, S-unit equations, primitive divisors and continued
   fractions. Transport any result back to the same original `a,b`; do not
   import a fixed-`S` conclusion while `S` grows with `n`.
F. Theorem-budget/countermodel route: build the AND/OR coverage map for the
   original solutions and aggressively test the simplest proposed bridges.
   Derive a new scoped lemma or a complete countermodel to a named bridge;
   show exactly which original population remains unpaid.

## Evidence and stop contract

Work only in your assigned Ultramath member directory. Save self-contained
UTF-8 notes, exact scripts and retained stdout/stderr for every claimed
execution. Hash final artifacts. Share findings on the board, but do not use a
board assertion as a verified premise. Do not edit the campaign, controller,
canonical Lean statement, ledger, reviews, SnakeMath journal, another member's
files, or any admission/release state.

Stop at 5400 seconds, at a complete checked result, or when the exact first
missing link is established. Return the exact claim proved, assumptions used,
quantifier/coverage proof, known and adverse controls, executed checks with
actual domains, residual gap, and final hashes. Clearly label unrun checks.
