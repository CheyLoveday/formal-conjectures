# Erdős #366 · Cubic residues and Pell descent

**Erdős #366 remains open.** It asks whether any positive $N$ has every prime in $N$ to exponent at least two and every prime in $N+1$ to exponent at least three. Two exhaustive integer calculations show that any witness needs a prime at least 17 whose exponent in one endpoint is nonzero modulo three. The Pell descent also rules out every odd square divisor of the fundamental index of a smallest witness. These conclusions have no bound on $N$. [Problem record](https://www.erdosproblems.com/366) · [Pinned Lean question](inputs/366.lean) · [Prospective three-round plan](PLAN.md)

**Every possible solution also needs a prime $p\ge23$ with $v_p(N)$ odd or $3\nmid v_p(N+1)$.** The [integral descent campaign](p23/integral-descent/README.md) proves this with no size or index restriction. It closes the locally admissible degree-23 example at $h=2418$, strengthens the bound when $23\mid N$, $3\mid N+1$ and the index contains 23, and gives a [density theorem for necessary primes](p23/integral-descent/round5/argument.md). The remaining problem is to force a deficient prime on every viable source or find a source where all deficiencies are repaired.

**The degree-23 step from $H=6h^3$ with $6\mid h$ and sole simple lower defect 23 now requires $N+1>10^{435}$.** Two complete calculations exclude the cube-free part of the lower square multiplier through 10,000. The [five-round marked descent](marked-descent/README.md) also gives a uniform count at every upper cube-free coefficient, a bound across all traces with an odd prime in the index and an obstruction to deciding existence from simultaneous local tests.

The six-round follow-up excludes all squarefree lower coefficients $23b$ with $b\le1000$ and $23\nmid b$ at $H=6h^3$, $6\mid h$. It also gives exact required-prime prefixes, stronger fixed-degree counts and restrictions for perfect cube successors. [Closure follow-up](closure-followup/README.md)

The square-connector cases at **19 and 23** are closed on the odd-index left-defect progression. At 19 the proof applies to every $S>1$ with $S\equiv1\pmod{19}$. At 23 the genus-five curve has exactly nine rational points, and $Q_{23}(S)$ is a nonsquare for every integer $S>1$. For every odd $S>1$, the private squarefree part also exceeds $10^7$. Any witness whose trace index $k$ is divisible by 23 has $N+1>10^{42v_{23}(k)}$. The next eligible prime for the same square question is 31. [Degree 19](p19/README.md) · [Degree 23 proofs and replay](p23/README.md)

The subsequent descent closes the fixed-prime branch $q=Q_{23}(323)$ with $H=6h^3$, and every upper cube-free coefficient supported on primes below 389 on that twist. It also excludes $H-1=23t^2$ when $H=6h^3$ is cube-full, for any upper kernel. [Global reciprocity campaign](p23/coefficient-six/README.md)

## What the three rounds established

Write $N=a u^3$ and $N+1=b v^3$ with $a,b$ cube-free. These coefficients retain precisely the prime exponents modulo three. The left mark requires every prime of exponent one in $a$ to divide $u$. The right mark requires every prime of $b$ to divide $v$. Absorbing these divisibilities into coefficients $A,B$ gives an exact correspondence with **positive integral** solutions to $BV^3-AU^3=1$.

| Round | Result | Evidence |
|---|---|---|
| 1 · Reconstruct the cubic problem | Replayed the all-height exclusion through 11. The ordinary diagonal cubic is soluble at every finite prime precisely when it passes modulus 7, modulus 9 and the required cubic-residue tests at coefficient primes $p\equiv1\pmod3$. | [Reduction and replay](round1/argument.md) · [Local proof](round1/local-sieve.md) |
| 2 · Add 13 | Of 15,625 assignments of the six primes through 13, 1,162 fail only at 13. Two reductions agree on the 1,458 signed solutions for the nontrivial coefficient pairs after imposing the divisibility conditions. None has both roots positive. The unit pair has only $(U,V)=(-1,0),(0,1)$. Both calculations use the certified PARI Thue solver. | [Proof and counts](round2/argument.md) · [Unfiltered inverse](round2/independent.json) |
| 3 · Intersect with the Pell source | If a witness exists, the odd part of the smallest witness's fundamental index $k$ is squarefree. Each $p\ge5$ dividing that index has exponent three on the left, or three or four on the right. The exact depth at 3 admits three exceptional cases. | [Descent and controls](round3/argument.md) · [Exact 3-adic cases](round3/pell-and-local.md) |

### Two restrictions at every height

- **An index divisible by three.** Any such witness has **both** $a>1000$ and $b>1000$. Two integer classifications checked all 833 cube-free coefficients through 1,000 with unrestricted other endpoint. They recovered the same 57 oriented possibilities on 53 positive starts. Each start has an explicit deficient prime. [Inverse and proof](round2/endpoint_phase_notes.md) · [53 factored starts](round2/phase-1000.json) · [Independent comparison](round2/phase-1000-check.json)
- **A perfect cube on either side.** The quadratic factor $t^2\pm t+1$ next to the cube must contain a prime $p\ge37$, $p\equiv1\pmod3$, at an exponent nonzero modulo three. Its cube-free part must be at least 457. The first restriction uses the Eisenstein integers and the second uses the published integral-point tables for Mordell curves. [Proof, calculations and sources](round2/cube_endpoint.md) · [Intersection of the independent classifications](round2/cube_comparison.json)

### What happens above 11

After absorbing the power of two in the least witness's Pell index, follow the odd prime steps in ascending order. At each step, the next degree must equal the least prime that fails a fullness mark on the current pair. At a successful final step of degree **13, 17, 29, 37, 41, 53 or 61**, a new prime $q\equiv\pm1\pmod{2p}$ must divide the unsquared upper connector to an odd exponent at least three. Two exact polynomial calculations exclude square connector values at these primes at every height. For example $256Q_{13}(S)$ lies strictly between consecutive integer squares for every $S\ge2$. [Forced prime order](round3/forced-index.md) · [Seven-prime proof and certificates](round3/seven-primes.md) · [Even-index restriction for arbitrary primes](round3/even-index.md)

Tzanakis and Voutier’s Lemma 6.12 extends the prime-cube requirement to **every terminal prime $p>11$ congruent to 1 modulo 4**. It also holds for every $p>11$ when the predecessor defect is on the right or the fundamental index is even. The only way to escape this particular requirement is an odd fundamental index, a left defect and a square connector at a prime congruent to 3 modulo 4. The degree-19 and degree-23 proofs above move the first remaining such prime to 31. The seven direct computations supply independent certificates in the published class. [Exact identification with the published recurrence and remaining cases](supplement/published-square-class.md) · [Tzanakis–Voutier, Lemma 6.12](https://arxiv.org/pdf/2106.04523v4#page=22)

There is also a restriction for unbounded odd composite degrees. For every odd integer $S>1$ and odd composite $r>1$, $Q_r(S)$ cannot be a square. Akhtari's theorem bounds the number of quartic solutions for the same two halves. The connector factorization and Rotkiewicz's theorem eliminate the composite index. This deduction arrived after the third checkpoint. Its proof and 4,000 control pairs are retained separately and identified in the verification receipt. [Composite-index proof](supplement/composite-connector.md) · [Direct controls](supplement/composite-check.json)

## Where a global proof still needs work

For $3\mid k$, one integer $H$ must satisfy both $(H-1)(4H-1)^2=AU^3$ and $H(4H-3)^2=BV^3$. Testing the **same** $H$ introduces obstructions at 13 and 19 that the diagonal equation misses. The full test for all finite primes uses 7, 9, 13, 19 and cubic characters at split primes dividing $AB$. The finite part was checked on 63,696 unit coefficient pairs. [Local theorem and proof](round3/common_h_barrier.md) · [Finite checks](round3/common_h_checks.json)

Even this test admits coefficient pairs with every prime factor above any prescribed bound, with nonzero roots over every $\mathbb Z_p$ and with no positive integral lift. For the explicit raw pair $(1153,53{,}794{,}369)$, the exceptional 3-adic row has $H=6$. Bennett's uniqueness theorem leaves only the positive raw roots $(36,1)$, which fail the required right divisibility. This gives a concrete limit to extending the sieve to more primes. [Infinite construction](round3/common_h_barrier.md) · [Explicit example](round3/mixed-control.json) · [Bennett's Theorem 1.1](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3)

The first remaining question on the descent route is whether a last connector can have **all** its private primes repeated sufficiently often while both inherited halves meet their required depths. Primitive divisibility alone leaves a gap. On the fundamental seed $S=71{,}477{,}145$, the prime 53 divides $Q_{13}(S)$ to exact exponent three. Its successor exponent is six, so 53 disappears from the cube-free coefficient used by the residue sieve. A second global obligation covers initial fully marked pairs at fundamental index one, where there is no odd degree to remove. The tangent construction gives explicit nonintegral denominators for its candidate second solution. [Prime-cube control](round3/prescribed-private-cubes.md) · [Terminal obligations](round3/terminal-prime.md) · [Tangent calculation](round3/tangent.md)

## Verify and replay

The cubic, Pell and independent-review subagents used ODskills' bounded-round, joint-obstruction and computational-evidence instructions. SnakeMath reserved the starting card and generated the second and third cards from reviewed parent findings. Each round ran through Snakemake with a retained return and a separately recorded review. The final checkpoint has nine events. The assessment admits the three scoped research claims and leaves the catalogue question open. The new proofs have no Lean verification. [First reservation](records/reserve-1.json) · [Final checkpoint](records/checkpoint-3.json) · [Final packet](evidence/research.zip) · [Verifications and hashes](evidence/verification.json)

From this directory, with Python 3, PARI/GP and SnakeMath on PATH, run

```sh
python3 verify.py
python3 replay.py
```

The first command checks all three frozen round packets in a fresh directory, compares each independently exported ZIP byte for byte and checks that changed source bytes and a stale checkpoint are rejected. The second recomputes the integer classifications and local controls and uses the retained Mordell receipt for the intersection. To reproduce the Mordell lookup as well, put the authors' ten **negative** tables in increasing bands of $|k|$ in a directory as `t0.pdf` through `t9.pdf`, provide `pdftotext` on PATH and run the command below. A clean copy with PARI/GP 2.17.3 reproduced all 17 arithmetic outputs byte for byte, including the lookup against the ten source tables. [Arithmetic replay receipt](evidence/arithmetic-replay.json) · [Author's source tables](https://personal.math.ubc.ca/~bennett/BeGa-data.html)

```sh
python3 replay.py --mordell-dir /path/to/negative-tables
snakemath -m Mathfile.yaml packet verify evidence/research.zip \
  --admissions records/admissions-3.json --checkpoint records/checkpoint-3.json
```
