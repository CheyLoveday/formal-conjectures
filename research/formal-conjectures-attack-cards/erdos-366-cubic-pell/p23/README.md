# Erdős #366 at degree 23

**The degree-23 connector is a nonsquare for every integer $S>1$.** Here $Q_{23}=U_{11}-U_{10}$, where $U_j$ is the Chebyshev polynomial of the second kind. It is the factor in $T_{23}(S)+1=(S+1)Q_{23}(S)^2$. The curve $Y^2=Q_{23}(X/2)$ has exactly nine rational points, namely infinity and $(X,\pm1)$ for $X=-1,0,1,2$. This closes the square-connector case at 23 for every allowed predecessor and also settles the rational-point question for this curve. [Proof of the classification](round2/argument.md) · [Independent rank certificate](round2/jacobian-rank.md) · [Published rank input, Example 5.6](https://www.numdam.org/item/10.5802/jtnb.1120.pdf#page=26)

**For every odd integer $S>1$, the product of primes other than 23 occurring to odd exponent in $Q_{23}(S)$ exceeds ten million.** If a hypothetical Erdős #366 witness has trace index $k$ divisible by 23, its upper cube-full endpoint must satisfy $N+1>10^{42v_{23}(k)}$. At each of the last $v_{23}(k)$ steps a different, coprime private squarefree part contributes its full sixth power to that same endpoint. The theorem bounds the product of its prime factors. Individual prime factors can be smaller. [Proof and counts](round3/argument.md) · [Arithmetic transfer to the endpoints](round3/source-transfer.md)

Erdős #366 asks whether a positive powerful integer can be followed by a cube-full integer. The catalogue question remains open. The nonsquare coefficients above the proved bound remain unbounded, and the trace index need not contain 23. [Catalogue statement](inputs/366.lean) · [Problem record](https://www.erdosproblems.com/366)

## How to read the proof

| Round | Argument | Check |
|---|---|---|
| 1 | The exact polynomial and the bad prime 23 give a common local parameter for all rational points. | [Derivation and four independent logarithm directions](round1/argument.md) |
| 2 | A two-descent gives Jacobian rank four. An annihilating differential has nine simple zero residues, each already occupied by a rational point. The calculation includes rational denominators and the integration denominator 23. | [23-adic disks](round2/infinity-disks.md) · [Local arithmetic](round2/abelian-disks.json) |
| 3 | Positive generators in the real subfield of the 23rd cyclotomic field reduce 12,453 possible private coefficients to eleven. Two independent odd-prime tests exclude all eleven in every orientation. | [All three residue classes](round3/dyadic-kernel.md) · [121 least-prime exclusions](round3/least-prime.json) · [Independent check at other primes](round3/split-place-results.json) |

For the first realized large prime studied here, $q=Q_{23}(323)$, the perfect-cube predecessor half is also impossible. If its cube-free coefficient is at most 23, the only remaining value is 6. A single choice of prime above $q$ admits the original local marks everywhere even with that coefficient fixed. On this twist a marked left-defect endpoint would exceed $10^{5638}$. The remaining question concerns global integral points on the explicitly given cover. [Cube-free coefficient proof](round3/fixed-kernel-shapes.md) · [Finite height exclusions](round3/hard-height-crt.md) · [Local witnesses](round3/marked-ray-control.md)

The count of genuinely marked inputs at any fixed power of 23 and the density of candidate prime coefficients have different quantifiers. Their hypotheses, source populations and constants are given in the two proofs. [Marked inputs](round3/marked-source-count.md) · [Candidate prime coefficients](round3/ray-classes.md)

## Reproduce the research

With Python 3.11 or later, SnakeMath 0.1.0a5 and PARI/GP 2.17.3 on PATH, run this command from this directory. The generator rebuild reproduces the full prime-ideal table. A replay without the flag checks every supplied generator by norm, real signs and exact coverage.

~~~sh
python3 -B verify.py --rebuild-generators
~~~

The verifier replays the arithmetic, compares each frozen review and return with its on-disk evidence, verifies all three SnakeMath ZIPs, and re-exports them byte for byte. It also checks rejection of a changed archive member and a stale checkpoint. ODskills guided the independent descent, local checks, joint obstructions and counterexample searches. SnakeMath reserved each round and generated two follow-up cards from reviewed findings. Local Snakemake executed all three rounds. The campaign admits the three scoped research conclusions and leaves the catalogue claim open. These are mathematical proofs with computer-assisted arithmetic. Lean verification of the new results is outstanding. [Prospective plan](PLAN.md) · [Final checkpoint](records/checkpoint-3.json) · [Verification receipt](evidence/verification.json) · [Research ZIP](evidence/research.zip)
