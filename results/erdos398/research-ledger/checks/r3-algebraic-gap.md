# Exact refutation of the R3 m2 intermediate display

The rejected candidate `(n/e)^(n(1-2/a)) <= 2(ar+1)^(2nr)` is not a valid
general rearrangement of its preceding bound. This is an algebraic
assertion test, not an assertion that the selected n solves Brocard.

Choose n=1000, a=8, r=1. Its claimed exponent is 750 and C=ar+1=9.
The Taylor sum through 16! plus its geometric tail gives e<11/4 exactly.
Consequently
(1000/e)^750 > (4000/11)^750. Exact integer cross-multiplication shows
4000^750 > (2*9^2000)*11^750. Therefore the asserted display has a concrete
falsifier.

The corrected rearrangement from
(n/e)^n <= 2 n^(2n/a) C^(2nr) is instead
n^(n(1-2/a)) <= 2 e^n C^(2nr).
Then the positive power a/[n(a-2)], valid because a>2, gives the known final
bound. The power/exponent identities also passed the exact script.

The lead actually ran
`PYTHONDONTWRITEBYTECODE=1 python3 .ultramath/smx7hjp6p/m1/algebraic_step_control.py`;
it exited 0 with empty stderr and printed all four exact pass lines. Log:
`../../round-03-synthesis/verification/logs/shadow-algebra-step.*`.

This refutes only the intermediate algebra, not the final fixed-r bound or a
Diophantine solution. R3 m2 is kept as a partial observation with this
known erratum; no reviewer/application/admission status is based on it.
