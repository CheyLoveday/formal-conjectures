# A343099 Lamport-Plus proof companion

[Theorem 1](A343099.md#theorem-1) fixes the target. For every natural
$n\equiv3\pmod{8}$, a representation by distinct positive odd squares
exists exactly when $n\notin E$, for the thirteen exceptions listed there.
The representation uses increasing natural indices $a<b<c$ and odd roots
$2a+1,2b+1,2c+1$. Both directions are part of the claim.

## Governing idea

A bad squarefree core forces every odd split prime to give a point on one
circle. A residue label forces same-label points to be separated. The
number of labels and the separation bound limit the weight of split primes.
Above $2^{34}$, the total and inert prime estimates then contradict the
existence of a bad core. Below that threshold, finite certificates classify
the remaining cores. Odd scaling brings the conclusion back to the original
integer.

**Proof route.** L1 reduces a bad integer to a squarefree core. L2 produces
the squarefree obstructions and the points used in L3. L4 and L5 exclude
the two adjacent ranges beginning at $10^8$. L6 classifies the remaining
cores and finishes both directions.

## L1. Reduce a bad integer

- **Assume** $n\equiv3\pmod{8}$ and that $n$ has no representation.
- **Choose** the squarefree factorisation $n=df^2$. Since $n$ is odd, $f$ is
  odd and $f^2\equiv1\pmod{8}$. This gives $d\equiv3\pmod{8}$.
- **Infer** that $dg^2$ is bad for every positive $g\mid f$. A representation
  at $dg^2$ would scale by $f/g$ and retain positivity, oddness, and strict
  ordering. In particular $d$ is bad.

[Squarefree descent and assembly](CROSSWALK.md#proof-components)

## L2. Obtain the obstructions and transport witnesses

- **Assume** that $d$ is squarefree and bad. The native quaternion lemmas
  give prime support $p\equiv1,3\pmod{8}$ for all primes dividing $d$.
- **Take** an odd prime $p$ and a nonzero root of $r^2+d$ modulo $p$.
  The primitive repeated-square seed of $d$ and a norm-$p$ quaternion
  adapted to that root give integers $t,k$ with $k\ne0$ and
  $t^2+dk^2=4p^2$.
- **Infer** that $d\le4p^2$. Thus a split prime, meaning a prime with the
  stated nonzero root, cannot satisfy the strict small-prime inequality
  $4p^2<d$. Keep the norm witness available for L3.

[Quaternion proof source](../verification/transport/PT5QuaternionTarget.lean)

## L3. Turn transport into a split-prime weight bound

- **Assume** $d>4$ and fix $X\ge1$. For each split prime $p\le X$ take
  the absolute values $b_p,k_p$ of its witness. Then $0<k_p<p$. A nonzero
  root makes $p$ invertible modulo $d$.
- **Label** the point $(b_p/p,\sqrt{d}k_p/p)$ by $b_p/p$ modulo $d$.
  The label squares to $4$. The odd squarefree modulus has exactly
  $M=2^{\omega(d)}$ such labels by the Chinese remainder theorem.
- **Separate** two distinct primes with the same label. The integer
  $D=4pq-b_pb_q-dk_pk_q$ is divisible by $d$. The squared chord has
  numerator $2pqD$, which is positive because the normalised second
  coordinates differ. Hence $D\ge d$ and the chord length is at least
  $\sqrt{2d}/X$.
- **Count and sum** by projecting the quadrant to $x-y$, an interval of
  length 4 that preserves at least the chord separation. Summing the
  per-label count gives a bound of $2m+5mX/\sqrt d$ for $m=3M/5$.
  Partial summation with the decreasing weight $\log x/x$ for $x\ge e$
  gives the interval-weight inequality.

[Packing and partial summation](A343099.md#single-circle-packing)

## L4. Exclude the large range

- **Supply density.** The allowed primes below 64 give
  $64^{\omega(d)}\le4096d$. Check the endpoint for at most seven prime
  divisors and the endpoint for eight. The product bound propagates the
  latter comparison to all larger prime counts. This proves
  $64m\log(4d)\le\sqrt d$ for $d\ge2^{34}$.
- **Find an inert prime.** In $((4d)^4,(4d)^5]$, the total prime weight
  exceeds the split weight from L3. Every prime there is coprime to $2d$,
  so at least one prime $R$ has no root.
- **Close by contradiction.** Apply the attributed determinant estimate at
  $R$ and add the split weight and the weight of the remaining primes.
  The total lower bound then contradicts the upper bound by at least
  $647/1152$ in the scalar comparison. This uses the same-minor
  determinant estimate at the stated natural-number width.

[Density](A343099.md#density-at-the-cutoff) ·
[Prime-weight contradiction](A343099.md#prime-weights-and-the-large-core-contradiction)

## L5. Exclude the finite complement

- **Assume** a core in $10^8\le d<2^{34}$ satisfies L2. Divide by the
  19-wheel modulus $W=38{,}798{,}760$ to get unique quotient $j<443$ and
  remainder $a<W$. The wheel contains $a$ by the congruence and support
  restrictions.
- **Preserve** the corresponding bit. Interval clipping keeps it, and
  each test through 131 also keeps it because $4p^2<10^8$ for each
  tested prime. The preservation proof is an induction through the mask
  intersections.
- **Close by contradiction.** Lean's kernel checks that all twelve
  branches clear. A surviving bit contradicts the corresponding zero
  row. L4 handles the endpoint $d=2^{34}$.

[Finite complement source](../verification/prime-mass/PrimeMassFinite.lean)

## L6. Close the equivalence

- **Positive direction.** L4 and L5 give $d<10^8$. The earlier kernel
  certificate puts $d$ in the eleven-member core list $K$. For every
  odd prime $p$ dividing $f$, the native lift represents $dp^2$ except
  at $(d,p)=(3,3),(11,3)$. The two explicit representations at
  $3\cdot9^2$ and $11\cdot9^2$ rule out $9\mid f$. Thus the only bad
  values are the eleven cores and $27,99$. For $n\notin E$, the
  assumption of badness is contradictory.
- **Negative direction.** If $n\in E$, the largest root of any
  representation would be at most 25. The finite negative check covers
  every ordered triple from the thirteen positive odd roots through 25.
- **QED.** The two directions give the registered equivalence for the
  arbitrary $n$ in its stated domain.

[Assembly and exact target](CROSSWALK.md#exact-target)

## How to check or reconstruct the proof

1. In L3, recover the $d\mid D$ calculation from the equality of labels.
   Where is $k_p<p$ used to make the chord positive?
2. In L5, trace a hypothetical integer from its remainder and quotient to
   the same bit at every filter. Which step would fail if a bitset
   calculation were supplied without its preservation proof?
3. For transfer, suppose a different norm equation puts the points on
   a radius-$c$ quadrant and supplies a same-label separation
   $\delta/X$. Derive the per-label bound in terms of $c,\delta,X$.
   Identify the part of L3 that would still require a new arithmetic lemma.

The source review checks the endpoint at $2^{34}$, the transition from
seven to eight prime divisors, and both exception-multiplier paths.
The earlier proof notes give a concrete $d=3,p=7$ witness showing why the
$k_p<p$ argument needs its size guard, and the finite proof records
the two controls at 127 and 131. [Arithmetic controls](../research/a343099/PRIME_MASS_SECOND_PASS_2026-12-01.md)

## odProof evidence for the steps

The [leaf manifest](assurance/lamport-leaves.json) gives the exact Lean names
reachable from `A343099.solution` in the authenticated all-exported audit
graph. It also records the two selected roots' transitive standard axioms.
The six checkers replayed that source-bound export. The exact statement
comparison additionally protects the two selected theorem types and six
definitions. [Source-matched paper readback](assurance/odproof-paper-coverage.json) ·
[Verification scope and custody](ASSURANCE.md)

The reconstruction questions are for readers. The odProof result is
mechanical evidence for the Lean proof, alongside source review of the
human explanation. Claim Closure and independent human review have separate
scope.
