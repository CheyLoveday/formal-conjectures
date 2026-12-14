# Erdős #366 closure follow-up

The existence question remains open. The six rounds exclude the degree-23 coefficient-six case at every height for 580 lower squareclasses in the tested range, sharpen fixed-degree counting bounds, and give exact restrictions on perfect cube successors.

| Round | Result | Evidence |
|---|---|---|
| 1 | Replayed the 20 arithmetic outputs and five packets from the parent. Independently checked the fixed-base criterion and subset propagation. | [Audit](round1/argument.md) |
| 2 | Prescribed arbitrary private depths on fixed progressions with \(H=6h^3\) and exact lower defect at 23. An actual first step has one deep noncube prime and a separate shallow one. A larger inherited lower defect persists. | [Proof and control](round2/argument.md) |
| 3 | At \(H=6h^3\), write \(H-1=23bu^2\). No squarefree \(b\le1000\) prime to 23 works when \(6\mid h\). Two ways of counting the descent forms agree and all 108 certified equations are empty. The fixed-degree sieve gives at least one log power per divisor of the degree. | [All-height panel and sieve](round3/argument.md) |
| 4 | Computed exact required-prime prefixes two ways. At \(H=125\) the prefix through 100,000 looks stationary, but degree 31 needs prime 3,240,904,363. Successful odd degrees are closed under gcd and taking their squarefree part. | [Proof and late-prime certificate](round4/argument.md) |
| 5 | An odd perfect \(3^k\)-th power successor forces an ideal class of exact order \(3^k\). The conductor-two test excludes pure cube successors for at least \(5/6-o(1)\) of the squarefree \(B\equiv3\bmod8\), with \(H-1=Bu^2\). The stronger \(17/18-o(1)\) bound uses \(3\mid B\) and the powerful lower mark. | [Exact class restrictions](round5/argument.md) |
| 6 | Excluded every trace degree divisible by 3 or 5 for a perfect cube upper half. Excluded five more lower-owner primes at the least successful odd degree when its upper half is a cube. | [Terminal restrictions](round6/argument.md) |

The frontiers are a private connector exponent of one under the **global** inherited marks, larger degree-23 squareclasses, and arbitrary fully marked initial pairs. The sieve estimates hold for fixed degree. A required prime chosen by a residue test can arrive with exponent two in the connector, giving an allowable upper exponent of four.

## Replay

From this directory with Python 3, PARI/GP and SnakeMath 0.1.0a5 on PATH, run

~~~sh
python3 -B verify.py
~~~

This checks the original source and parent pins, reruns the exact computations, verifies each new packet and reproduces it byte for byte. It checks the frozen reviews and parent card identities. To rerun the parent computations as well, run `python3 -B ../p23/integral-descent/verify.py`. [Replay receipt](evidence/verification.json) · [Final packet](evidence/round-6.zip) · [Final checkpoint](records/checkpoint-6.json)

The [plan](PLAN.md) predates the six rounds. ODskills guided method changes and independent checks. The local SnakeMath and Snakemake workflow recorded each reservation and produced five follow-ups from reviewed returns. The all-height integral classifications depend on the certified PARI solver, including in the changed-basis checks. The new mathematical proofs have no Lean verification.
