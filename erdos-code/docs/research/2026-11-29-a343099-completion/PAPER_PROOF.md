# A343099 and quadratic orders with one class per genus

**Theorem.** A natural number $n\equiv3\pmod8$ is a sum of three distinct
positive odd squares if and only if it lies outside

$$
E=\{3,11,19,27,43,51,67,99,123,163,187,267,627\}.
$$

This resolves the integer classification posed in OEIS A343099 using
Halter-Koch's criterion for primitive representations, Bhattacharjee's
classification of quadratic orders, and the cited Dirichlet nonvanishing
theorem. [OEIS A343099](https://oeis.org/A343099)

## Proof

1. Suppose $n\equiv3\pmod8$ admits no such representation. The case $n=3$
   is in $E$. For $n>3$, the square residues $0,1,4\pmod8$ show that every
   representation by three integer squares has three odd, nonzero
   coordinates. Therefore a primitive representation with distinct squared
   coordinates would give the required positive odd squares by taking absolute
   values. Here primitive means that the three coordinates have common gcd 1.

2. Write $h_0(-n)$ for the number of proper classes of primitive
   positive-definite binary quadratic forms in the principal genus of
   discriminant $-n$. Halter-Koch's Satz 1(b), in the $n\equiv3\pmod8$ case,
   gives a primitive representation by three distinct squares whenever $n$
   has a prime divisor $5$ or $7\pmod8$, or $h_0(-n)>1$. Thus every prime
   divisor of $n$ is $1$ or $3\pmod8$ and $h_0(-n)=1$. The principal
   genus contains the identity and is the subgroup of squares in the proper
   form class group, so every class has order dividing two. This criterion
   concerns the order of discriminant $-n$ even when that discriminant is
   nonfundamental. [Halter-Koch, Satz 1(b), printed p. 12](https://doi.org/10.4064/aa-42-1-11-20)
   · [Bhattacharjee, §2 and equation (1)](https://www.preprints.org/manuscript/202611.1131)

3. Bhattacharjee's Theorem 3 under $H(11/12)$ places $-n$ among the 101
   negative discriminants in Appendix C. The proof uses primitive odd
   quadratic characters for the fundamental discriminants and then passes to
   nonfundamental orders. The external theorem gives nonvanishing for all
   Dirichlet characters when $\operatorname{Re}(s)>7/8$ away from the principal pole, so in
   particular it supplies the required nonvanishing. Taking absolute values
   in Appendix C, 34 entries are $3\pmod8$. Filtering these by the prime
   divisor condition in step 2 leaves exactly $E$.
   [Bhattacharjee, Theorem 3, §6 and Appendix C](https://www.preprints.org/manuscript/202611.1131)
   · [OpenAI, pinned Dirichlet nonvanishing theorem](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L19-L24)

4. For each $n\in E$, enumerate every $1\le a<b<c\le\lfloor\sqrt n\rfloor$
   with odd coordinates. The resulting set of triples with sum $n$ is
   empty in every case. This checks imprimitive triples as well. Together
   with steps 1–3 it proves the equivalence.

## Exact finite check

The rows below are the absolute discriminants in Appendix C already filtered by
$n\equiv3\pmod8$. The other direction can be checked independently by
enumerating every increasing odd triple up to the largest listed exception.
The existing all-orders deduction also records witnesses for all 21 removed
entries. [Appendix C](https://www.preprints.org/manuscript/202611.1131)
· [Witness table and full 101-entry transcription](../2026-11-29-a343099-h3/PAPER_DEDUCTION.md)
· [Finite check readback](evidence/pintz/paper-finite-readback.json)

```python
from itertools import combinations
from math import isqrt

candidates = (
    3, 11, 19, 27, 35, 43, 51, 67, 75, 91, 99, 115, 123, 147, 163, 187,
    195, 235, 267, 315, 403, 427, 435, 483, 555, 595, 627, 715, 795, 1155,
    1435, 1995, 3003, 3315,
)
exceptions = {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}

def prime_divisors(n):
    p = 2
    while p * p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n

assert len(set(candidates)) == len(candidates) == 34
assert all(n % 8 == 3 for n in candidates)
assert {n for n in candidates
        if all(p % 8 in (1, 3) for p in prime_divisors(n))} == exceptions

roots = range(1, isqrt(max(exceptions)) + 1, 2)
represented = {a*a + b*b + c*c for a, b, c in combinations(roots, 3)}
assert represented.isdisjoint(exceptions)
```

The paper's imported classification is from preprint v1. Independent review
of this deduction is pending. For native Lean, see the
[proof handoff](odproof-handoff/README.md) and the
[cutoff route](PINTZ_CUTOFF.md). Repository placement follows the
[2 October owner direction](../../../plans/source-observations/OWNER_DIRECTION_2026-10-02_ERDOS_CODE_ONLY.md).
