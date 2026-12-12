# Erdős #366 · The degree-23 coefficient-six descent

**The $H=6h^3$ case on the fixed prime $q=Q_{23}(323)$ is closed.** Here $H=(S+1)/2$ is the upper half before the degree-23 Pell step. Two exact unit identities and Hilbert reciprocity force $h$ odd. The upper endpoint then has depth one at 2. This excludes the case at every height, for either predecessor defect and every private depth at $q$. [Global proof](round2/argument.md) · [Transfer to the endpoints](round3/argument.md)

On the same fixed prime, the cube-free coefficient of $H$ must have a prime factor at least **389** for the upper mark to hold. The joint character tests reduce 59,049 exponent vectors to $c=6$. The same field also closes $H=6h^3$ on **13** certified prime kernels, including the original $q$. A Jacobi-symbol argument excludes $H=6h^3$ with $H-1=23t^2$ for every upper kernel. [Cube-free support](round3/cube-free-support.md) · [Thirteen prime kernels](round3/realized-primes.md) · [Lower-half theorem](round3/lower_unit_sign.md)

Erdős #366 remains open. Infinitely many larger coefficients on the original prime admit all the local marks. A different certified prime admits those marks locally with the lower coefficient fixed and both cubic-field ratios square at every place. This gives a concrete residual after the quadratic reciprocity tests. [Larger coefficients](round3/unbounded-local-support.md) · [Matched local control](round3/matched-adele.md) · [Original problem](https://www.erdosproblems.com/366)

## Three reviewed rounds

| Round | Result |
|---|---|
| Elliptic correspondence | The source marks transfer exactly. A marked point would give a class modulo doubles independent of the known point at $h=3$. This directed the attack to the relative cubic field. [Proof and controls](round1/argument.md) |
| Global descent | Two norm-one units give incompatible Hilbert signs for even $h$. A second implementation checks absolute norms and evaluates the two dyadic completions separately. [Proof](round2/argument.md) · [Independent receipt](round2/hilbert-review.json) |
| Transfer and extension | The source branch is closed. Cubic characters extend the coefficient range, and additional units close the three cases left over in the prime panel. [Final argument](round3/argument.md) |

ODskills guided reformulation of the elliptic rank obstacle, countercontrols, and the independent proof audits. SnakeMath 0.1.0a5 reserved each round separately and generated two child cards from reviewed returns. The two children ran through the native adaptive Snakemake workflow. The catalogue claim stays open. [Prospective plan](PLAN.md) · [Final checkpoint](records/checkpoint-3.json)

## Replay

With Python 3.11 or later, PARI/GP 2.17.3 and SnakeMath 0.1.0a5 on PATH, run this command from the campaign directory.

~~~sh
python3 -B verify.py
~~~

The verifier checks the pinned parent source bytes when present, reruns the exact arithmetic, verifies and regenerates all three evidence packets, and tests rejection of an altered archive member and a stale checkpoint. The proofs are written mathematics with exact arithmetic certificates. Lean verification is outstanding. [Verification receipt](evidence/verification.json) · [Final research ZIP](evidence/round-3.zip)
