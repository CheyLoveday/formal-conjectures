# Erdős #366 · Integral descent and necessary primes

**Every possible solution needs a prime of at least 23 occurring to an odd exponent in $N$ or an exponent not divisible by three in $N+1$.** This applies at every height and at every Pell index. The [ordered question](inputs/366.lean) remains open. It asks whether a positive powerful integer can have a cube-full successor.

[All-height coefficient exclusion](round4/argument.md) · [Degree-23 result](round5/degree23.md) · [Consequences and remaining problem](round5/argument.md) · [Replay](#verify-the-campaign)

## What closed

The [previous local example](../coefficient-six/round3/matched-adele.md) admits no integral point satisfying the required divisibility conditions. The complete list with $h>0$ is
$$
6h^3-1=84824271791u^2\quad\Longrightarrow\quad (h,u)=(2418,\pm1).
$$
Both solutions leave 7 and 526858831 at exponent one in the lower half. Repeated degree-23 steps cannot fix either. The exclusion allows any upper coefficient after lifting.

For the original problem write $N=B u^2$ and $N+1=c h^3$ with $B$ squarefree and $c$ cube-free. The required divisibilities are $B\mid u$ and $\operatorname{rad}(c)\mid h$. Testing every assignment of primes through 19 to $B,c$ gives 65,536 possibilities. The ideal calculation produced 33,855 binary cubics. Necessary local conditions left 2,354 to solve. Their 533 integral solutions gave no positive pair with both marks. **The primes of $u,h$ and the sizes of both integers are unrestricted.** The earlier [bound using two cube-free coefficients](../../round2/argument.md) has a different lower coefficient.

## What changed for large primes

A prime of the upper half at exponent one or two forces a factor of the lifting degree. Products of required factors can expose further deficient primes. When a prime disappears from the cube-free coefficient, its contribution to a cubic residue or an ideal class can force another prime in its place.

* **At 23, without a density exception.** Suppose the trace index has $a>0$ factors of 23 counted with multiplicity, $23\mid N$ and $3\mid N+1$. A cube-full upper half must have a different prime in its cube-free coefficient for each step. Combining this with the [prior squarefree bound](../round3/source-transfer.md) gives $N+1>10^{42a}\prod_{i=1}^a(2\cdot23^i-1)^4$. [Proof](round5/degree23.md)
* **For almost all starting values.** Count starts up to $X$ among powerful lower halves or among cube-full upper halves separately. Outside a subset of relative density zero, there are at least $J=\lfloor\exp(b\log X/(\log\log\log X)^3)\rfloor$ primes required in every successful odd degree, for some absolute $b>0$. Each nonempty subset forces a different prime outside the initial upper half and the degree. Hence at least $2^J-1$ such primes survive in the final cube-free coefficient. [Quantifiers and transfer](round5/argument.md) · [How the subsets stay distinct](round5/subsets.md)
* **An exact example.** At degree 1,105 a new prime 4,421 has upper exponent two. Multiplying the degree by 4,421 twice raises that exponent to six, removing 4,421 from the coefficient. The prime 39,081,641 survives at exponent two, so this attempted repair fails. [Data](round5/subsets.json) · [Reconstruction](round5/subsets.py)

The outstanding issue for an unmarked predecessor is the exponent at first appearance. A connector prime arriving once creates a new obligation. A prime arriving twice already gives upper exponent four. The latter remains possible throughout these proofs. The [fixed-base criterion](round5/argument.md#exact-remaining-problem) explains exactly what must continue indefinitely to preclude a witness. The exceptional inputs include the possibility of a solution at index one.

## How the attack changed

| Round | Decision and result | Record |
|---|---|---|
| 1 | Count the ideal classes two ways and invert the lower equation. The class number 493240 leaves two trace cubics. | [Descent](round1/argument.md) |
| 2 | Solve both cubics in two bases and impose the marks. This closes the locally admissible example. | [Solutions](round2/argument.md) |
| 3 | Use noncube classes when the lower squareclass varies. This excludes infinite families, even with simultaneous local points across all degrees in the specified cases. | [Families](round3/argument.md) |
| 4 | Apply the same global reduction directly to both endpoints. Compare the recovered starts with independent affine tests and a direct search. | [Full calculation](round4/argument.md) · [Comparison](round4/crosscheck.json) |
| 5 | Follow first occurrences through arbitrary odd degrees, then use products of necessary primes. | [Propagation](round5/propagation.md) · [Normal order](round5/normal-order.md) · [Counting](round5/forcing.md) · [Cubic starts](round5/cube-side.md) · [Subset proof](round5/subsets.md) |

## Verify the campaign

The [plan](PLAN.md) and [source hashes](inputs/sources.json) precede the five rounds. ODskills guided the choice of method and the independent reviews. The public ODskills installation supplied the specialist skills. The adaptive coordinator came from the local ODskills source at revision 7fcc57c. SnakeMath reserved each attempt, generated four follow-up cards from the reviewed returns and ran the local Snakemake workflow for every round. The [workflow results](evidence/workflows.json) retain the output hashes and states, omitting machine-specific working directories. The [final checkpoint](records/checkpoint-5.json) has 15 events. The [local admission selection](records/admissions-5.json) accepts five scoped conclusions and leaves the catalogue question open.

Use Python 3.11 or later, PARI/GP and SnakeMath on PATH, from this directory. The recorded run used GP 2.17.3, SnakeMath 0.1.0a5 and Snakemake 9.20.0.

~~~sh
python3 -B verify.py
snakemath -m Mathfile.yaml packet verify evidence/round-5.zip \
  --checkpoint records/checkpoint-5.json --admissions records/admissions-5.json
~~~

[Verification receipt](evidence/verification.json) · [Final research ZIP](evidence/round-5.zip) · [Verifier](verify.py)

The verifier reproduces 20 arithmetic outputs and all five research ZIPs, checks the reviewed files, ancestry and source pins in the checkout, and tests rejection of a modified source and a stale checkpoint. The two integral solution calculations share PARI's [unconditional Thue solver](https://pari.math.u-bordeaux.fr/dochtml/html/Polynomials_and_power_series.html#thueinit). Earlier partial batches are excluded as described in the [execution history](round4/argument.md#execution-history). The analytic results are written mathematical arguments. Packet validation and integer controls cannot certify those proofs. No new Lean verification is claimed.
