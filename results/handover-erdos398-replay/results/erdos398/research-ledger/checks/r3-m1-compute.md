# Recomputation record for corrected R3 synthesis

Exact retained tool runs used Python 3.12.14 with `PYTHONDONTWRITEBYTECODE=1`.

1. From the original `.ultramath/smx7hieol/m1` root,
   `sha256sum -c SHA256SUMS.txt` passed all seven entries. The record is at
   `../../round-03-synthesis/verification/logs/m1-source-hashes.stdout` from
   this delivery's project view; the canonical retained log is in that R3
   directory, not inside this proof directory.
2. The lead replayed `exact_control.py` from its custody copy. It exited 0,
   had empty stderr, and matched the submitted `exact-control.stdout`
   byte-for-byte. Output: exact rational cutoffs n<=64, n<=6531, 7-free
   below 1e9 (no search), the a=8 bound n<=1957 via 1957.86801, the three
   square hits for every 0<=n<=6531, 2,890 all-subset candidates for
   4<=n<=29, the bounded-cofactor signs, and the complement counterexample.
   Raw files: `../../round-03-synthesis/verification/logs/primary-m1-controls.*`.
3. The independently written shadow `independent_control.py` was replayed
   from its actual original path. It also exited 0, had empty stderr, and
   reproduced its stored JSON exactly: the exact square search and cofactor
   filters over 1..6531, all-subset reconstruction through 29, valuations of
   each reconstructed pair, and mixed prime-wise versus composite-modulus
   signs. Raw files: `../../round-03-synthesis/verification/logs/shadow-controls.*`.
4. An attempted replay from a moved path first failed because the script's
   hard-coded `Path(__file__).parents[3]` then chose the wrong project root.
   The two diagnostic files are kept as `shadow-controls-moved-root-attempt.*`.
   It was not called success; the source files were not edited to conceal it.

The code uses exact integer factorials, trial division, equality after
`isqrt`, and rational arithmetic. No binary floating-point square predicate
was used. These computations establish only their enumerated domains and
algebraic controls; they do not prove uniform fixed-parameter cofactor
coverage. No Lean check was run because this candidate is mathematical prose,
not an attempted formalization.
