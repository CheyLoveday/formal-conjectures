# Accepted monitor comparison and isolated m1 prose caveat

The R2 monitor `smx7ghtf8/m1`, accepted for its read-only report under
`.ultramath/smx7ghtf8/m1/`, compared the two primaries and two shadow directions.
It correctly separated independent filtering from the full Brocard question and
noted the monitor's observational role.

One sentence in primary `smx7fgh1w/m1/proof.md` says that the complementary
subset covers the opposite choice of which even factor has 2-adic valuation one.
As a claim about a *given solution presentation*, that is false:

- With $n=4$, $V=v_2(4!)=3$ and $O=3$, choose $S=3$.
- Then $A=2S=6$, $B=2^{V-1}(O/S)=4$, and $|A-B|=2$, reconstructing $x=5$.
- The complement $S=O/S=1$ instead gives $(A,B)=(2,12)$, with difference 10.

Complementation changes which factor receives the small power of two as well as
the odd blocks; it need not preserve the difference-two condition. **Allowing
all subsets** nevertheless covers both possible assignments, so the primary's
exact enumeration theorem and its bounded results remain valid. The accepted
verdict explicitly excludes that prose strengthening; no ledger or formal claim
depends on it.

The monitor supplies `audit_checks.py` for this counterexample, 3,822 exact
few-prime divisor instances, 637 maximum-exponent divisor instances, 1,994
cofactor comparisons, and the primary m1 rational bound. The lead reran that
script with Python 3.12.14, obtaining exit code 0 and matching counts. The log
is `logs/monitor-independent-controls.stdout`; stderr is empty.

This is a narrow prose caveat, not a refutation of either accepted finite
classification. It also does not establish a global fixed-cofactor cover.
Monitor observations stop at its report time; later lead gates are verified
separately by the lead.
