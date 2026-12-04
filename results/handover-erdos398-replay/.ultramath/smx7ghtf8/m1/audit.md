# Audit: Erdős 398 round-02 analytic swarms

Audit time: 2026-12-03 11:13–11:21 UTC. This is an audit of restricted analytic results, not a solution of Brocard's conjecture.

## Artifacts reviewed

* `smx7fgh1w/m1/proof.md`, `verify.py`, `verification-output.json`, `run.log`, and `naciri-A71.txt`.
* `smx7fgh1w/m2/report.md`, `verify.py`, and `verification-output.json`.
* `smx7gg08g/m1/proof.md`, `audit_bounds.py`, `final-control-run.log`, and source/provenance files.
* `smx7gg08g/m2/boundary_analysis.md`, `boundary_checks.py`, and `boundary_checks.out`.
* The retained Naciri 2025 A71 PDF and its extracted text. The actual PDF SHA-256 is `5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31`, matching every report.

## Mathematical review

All four reports correctly preserve the existential sign condition: only one of `x-1`, `x+1` needs the restricted factorization. They also state fixed-parameter hypotheses and do not claim that these cover every Brocard solution.

The common few-distinct-prime lemma is valid. If `X>1`, `X|n!`, `r=omega(X)`, and `a` is a positive integer, Legendre's formula gives `alpha_p <= n/(p-1)`. Splitting at `p <= ar+1` yields

    X <= n^(n/a) (ar+1)^(nr).

The small-prime exponent sum is at most `nr`; on the other primes `p-1>ar`, so the exponent sum is at most `n/a`. The denominator `p-1` is essential. For a solution with `x>=3`, `n! = x^2-1 <= 2(x-epsilon)^2` for either sign. Together with `(n/e)^n <= n!`, this justifies the reported finite bounds. In particular, at `a=4`,

    n <= 2^(2/n) e^2 (4r+1)^(4r).

Since actual solutions have `n>=4`, this gives the prime-power bound used by primary m2 and shadow m1. Primary m1's general `a>2` rearrangement is also correct, including its explicit exclusion of `a=2`; at `a=8,r=1` it obtains `n <= 2^(1/3)e^(4/3)9^(8/3) < 2000` by valid rational estimates.

Primary m2's maximum-exponent argument is correctly guarded by `X|n!` and `n>=2`. For a squarefree cofactor (`K<=1`) it proves `n <= 2^(1/n)e^4 <= 65`; for fixed `k` with `K<k` it proves the stated finite range. The consecutive-coprime normalization and the odd-prime valuation allocations are correct.

Shadow m2 correctly derives the weaker repair `n <= 2e^2(4l+1)^(4l)` from `n>=2`. At `l=2`, `e<3` gives `n < 18*9^8 = 774840978 < 10^9`. Its negative control for `l>=3` is a valid statement about this estimator, not a Diophantine counterexample. Its prime-power classification is explicitly conditional on the un-replayed Berndt–Galway search and is not an independent exhaustive classification.

The reports correctly identify the source's numerical error: `4e^2*9^8 < 10^9` is false, because `e>5/2` gives `4e^2*9^8 > 25*9^8 = 1076168025`. This does not invalidate the preceding finite inequality.

### Substantive verdicts

* **Primary smx7fgh1w/m1: pass, with one isolated wording correction.** The prime-power bound and exhaustive `1..1999` search prove the scoped classification. The odd-prime-block subset characterization is correct. However, the sentence after Theorem 2 saying that the complementary subset covers the opposite 2-adic choice is false in general. At `(n,x)=(4,5)`, `S=3` gives `(A,B)=(6,4)`, but its complement `S=1` gives `(2,12)`, whose difference is 10. Allowing **all** subsets covers both assignments; complementation alone does not switch a given solution's presentation. This sentence is unused by the theorem and script, so the finite result stands.
* **Primary smx7fgh1w/m2: pass.** The squarefree cutoff `n<=64`, prime-power cutoff `n<=6531`, exact search, valuation invariant, adverse controls, and residual quantifier gap are valid.
* **Shadow smx7gg08g/m1: pass.** The independently certified bound `<6543` and exhaustive `1..6542` search prove the prime-power-cofactor classification `(4,5)` only. The geometric-tail estimate for `e`, prime-power test, and out-of-scope rejection are valid.
* **Shadow smx7gg08g/m2: pass at its stated weaker scope.** It proves a finite bound and a reduction to the cited old computation, not a fresh classification or unconditional full theorem.

No audited artifact settles unrestricted Erdős 398; the missing uniform fixed-parameter cofactor cover remains explicit.

## Independent execution and provenance

I copied the four verification scripts into my own directory and ran them with bytecode writing disabled. Both primary JSON outputs reproduced byte-for-byte. Shadow m2's output reproduced byte-for-byte; shadow m1's replay printed `RESULT PASS`, the three exact square hits, and only `(4,5)` in the prime-power branch. These are reruns of author code, not independent proof by execution.

My separate `audit_checks.py` verified 3,822 exact instances of the few-prime divisor inequality after clearing fractional exponents, 637 exact maximum-exponent divisor instances, 1,994 cofactor comparisons, primary m1's rational cutoff, and the complement-subset counterexample. Output is in `audit_checks.log`.

Checksum results: the final recheck at 11:21 UTC shows that all four manifests pass in full. During monitoring, shadow m2 briefly had two stale `commands.txt` checksum entries after appending to that file. At 11:20:38 UTC it regenerated `SHA256SUMS`; the final manifest passes for the report, script, output, command record, source files, and inspection notes. There is no remaining provenance defect.

Audit reruns and logs are under `audit-rerun/`; no target member file was modified.
