# Erdős #366 · Testing the last repair

**The existence question remains open.** We need a positive powerful integer $N$ with a cube-full successor. A calculation at all heights excludes a further family at degree 23. The counting argument also applies to every trace degree with an odd prime divisor. Neither result rules out a single exceptional pair.

[Question and direction](inputs/366.lean) · [Exact degree-23 criterion](round1/argument.md) · [All three index cases](round5/argument.md#exact-disposition-of-the-three-branches) · [Verification receipt](evidence/verification.json)

## What would settle the degree-23 case?

Put $H=6h^3$, $6\mid h$, $h>0$, $S=2H-1$ and assume $23\parallel H-1$. For odd $r=2j+1$, let $Q_r=U_j-U_{j-1}$ with $U_j$ the Chebyshev polynomials of the second kind. The two endpoints after the step are
$$
N=(H-1)Q_{23}(-S)^2,\qquad N+1=H Q_{23}(S)^2.
$$
The lower condition is exactly $H-1=23 b^3 t^2$ with $b$ squarefree, $b,t>0$ and $23\nmid bt$. On this **same input**, finding one prime of exact depth one in $Q_{23}(S)$ rules out this step. If no such prime exists and the lower condition holds, the resulting pair answers the original question affirmatively.

Knowing the depth of just one selected prime can mislead. On a [checked example](round1/argument.md#controls-and-custody), 47 occurs twice in the connector and 137 occurs once. The lower condition also fails. This rules out an inference about the chosen prime. It leaves the existential question intact.

## What the five rounds establish

| Result | Scope and evidence |
|---|---|
| A newly deficient prime must have connector depth exactly one. | [Equivalence, valuations and inherited marks](round1/argument.md). The earlier damaged display is restated separately, preserving the original. |
| Write $t=cw^3$ with $c$ cube-free. Every viable input has **$c>10000$** in addition to **$b>1000$**. Hence **$N+1>10^{435}$** in this family. | [Proof and short calculation](round2/argument.md). There is no bound on $h$ in these exclusions. Two [longer checks](full-check/README.md) solved all 565 equations left by the elementary restrictions. |
| Even the same two lower coefficients and the same upper connector class admit simultaneous repairs at every prime without an integral lift. | [The example at $h_0=72$ and infinite families](round3/argument.md). The reference fails the lower mark. |
| For **every** cube-free $C$, the number of actual starts $N\le X$ with $N+1=Ch^3$ is $O(X^{1/5})$ with an absolute constant. | [Proof](round4/argument.md). The split-prime restriction and a bound on repeated lower coefficients handle small and large moduli separately. |
| Among starts with a trace index divisible by any odd prime, the total count is $O(X^{1/10}/(\log(2X))^{19/12})$. | [Index transfer](round5/argument.md) and [two joint sieves](round5/joint-sieve.md). [Local failures](round5/local.md) persist for every fixed index, including one and powers of two. |

A useful intermediate test forces **one common unit exponent** at the complementary primes. For $c=1813$ the two individual tests allow exponents 0 and 1 respectively, with empty intersection. The [joint calculation](round2/joint-ray.md) is stronger than either alone. For prime $c$ the two fixed places 3 and 23 alone rule out a limiting fraction $68/81$ among those passing the elementary conditions. This fraction concerns primes used as coefficients. [Density proof and loss for composite coefficients](round2/ray.md)

## What to try next

Keep the integral equation
$$
6h^3-23c^2Y^3=1,\qquad Y=bw^2
$$
and the upper connector on the same $h$. The next promising distinction is whether a globally integral point survives the inverse divisibility tests when $c$ varies. Write $c=d^2e$ with $d,e$ squarefree and coprime. In the normalized equation $6h^3-23de^2 y^3=1$ we need $d\mid y$. By uniqueness an integral point with $d\nmid y$ excludes its entire coefficient. At $h_0=72$ this obstruction is $d=97369$, $y=1$. A proposed stronger method should explain this failure and still recover the changed-coefficient positive controls.

Use ODskills to test the specific global implication, then challenge it against the [simultaneous local constructions](round3/argument.md) before increasing any search range. For a further SnakeMath run, pin this checkpoint and the catalogue source in a fresh allocation. Reserve before computing, require a second reconstruction of each putative witness, and keep a failed test on a chosen prime separate from an exclusion for all primes. Any positive answer must include complete factorisations of both adjacent integers. For a negative answer the index-one and pure dyadic cases still require separate arguments.

## Custody and replay

The [parent at 297b27fa](https://github.com/CheyLoveday/formal-conjectures/commit/297b27fabf5660cefca54c0d1e03cad79e1418a2) already contained six completed rounds. Its live journal reproduced the [18-event checkpoint](../closure-followup/records/checkpoint-6.json). The old [second reservation](../closure-followup/records/reserve-2.json) is event four. Both [earlier](evidence/integral-replay.json) and [parent](round1/parent-replay.json) replays matched their retained receipts. They remain separate from the present five rounds.

The [new plan](PLAN.md) used ODskills for mathematical attacks, structural invariants, bounded rounds, reframing and computational review. The controller assigned proof, arithmetic and independent audit work. SnakeMath generated four follow-up cards from reviewed findings. For each round, the local campaign workflow ran a dry run and a live Snakemake execution with a reservation, retained return and independent review. The [checkpoint](records/checkpoint-5.json) has 15 events. The [frontier](evidence/frontier.json) admits five scoped arguments under the [local research policy](records/admissions-5.json) and leaves the catalogue open. There was no Lean verification or release. The two longer calculations finished after the second return and are retained separately from the [five-round packet](evidence/round-5.zip).

From this directory in a checkout containing the full parent directories, use Python 3.13, PARI/GP 2.17.3 and SnakeMath 0.1.0a5 on PATH.

~~~sh
python3 -B verify.py | cmp - evidence/verification.json
snakemath -m Mathfile.yaml packet verify evidence/round-5.zip \
  --checkpoint records/checkpoint-5.json --admissions records/admissions-5.json
~~~

The [retained result](evidence/verification.json) came from a clean extraction of the staged Git tree. The [verifier](verify.py) checks source and parent hashes, reruns the short arithmetic including the 54 certified Thue solves, compares the long receipts, verifies every packet and reproduces all five ZIPs byte for byte. It also requires rejection of changed catalogue bytes and a stale checkpoint. To recompute the two longer panels as well, use the [full comparison instructions](full-check/README.md). A packet check alone establishes evidence integrity. The ordinary proofs require mathematical review.
