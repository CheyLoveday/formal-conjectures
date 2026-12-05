# A343099 Lamport-Plus proof companion

[Theorem 1](A343099.md#theorem-1) fixes the target. For every natural
$n\equiv3\pmod{8}$, a representation by distinct positive odd squares
exists exactly when $n\notin E$, for the thirteen exceptions listed there.
The representation uses increasing natural indices $a < b < c$ and odd roots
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

- **Assume** that $d$ is squarefree and bad. Since $d\equiv 3\pmod{8}$ is not
  of the form $4^u(8v+7)$, Legendre's three-square theorem writes $d$ as a sum
  of three odd squares, two of which must coincide because $d$ is bad;
  squarefreeness yields $d=2a^2+b^2$ with $\gcd(a,b)=1$. Any prime $q\mid d$
  is odd with $q\nmid a$, so $(b/a)^2\equiv -2\pmod{q}$ and hence
  $q\equiv 1$ or $3\pmod{8}$.
- **Take** an odd prime $p$ and a nonzero root $r$ of $r^2+d\equiv 0\pmod{p}$.
  In the Lipschitz quaternions $\mathbb{H}(\mathbb{Z})$, the pure seed
  $\alpha=a\mathbf{i}+a\mathbf{j}+b\mathbf{k}$ has norm $d$ and anticommutes
  with $u=\mathbf{i}-\mathbf{j}$ of norm $2$. Lifting a mod-$p$ eigenvector
  $\alpha\beta\equiv r\beta\pmod{p}$ to an integral quaternion $\beta$ of
  norm $p$ makes $\alpha'=\bar{\beta}\alpha\beta/p$ pure and integral of
  norm $d$; badness of $d$ again forces two equal-square coordinates in
  $\alpha'$, supplying a pure norm-$2$ quaternion $v$ anticommuting with
  $\alpha'$. Then $G=\bar{u}\beta v\bar{\beta}$ has norm $4p^2$ and commutes
  with $\alpha$; coprimality $\gcd(a,b)=1$ forces $G=t+k\alpha$, giving
  $t^2+dk^2=4p^2$. Here $k\ne 0$, since $k=0$ would give $G=t=\pm 2p$ and
  hence $\beta v=\pm u\beta$, contradicting $\alpha\beta\equiv r\beta\pmod{p}$
  with $r\not\equiv 0\pmod{p}$.
- **Infer** that $d\le4p^2$. Thus a split prime cannot satisfy $4p^2 < d$.
  Unlike the A004432 classification—where split primes fall into the
  three-equation disjunction $k^2d+b^2\in\lbrace p^2,2p^2,4p^2\rbrace$—this
  single norm equation puts every split prime on the radius-two circle
  $c=4$, halving the circle count used in L3. Keep the norm witness available.

[Quaternion proof source](../verification/transport/PT5QuaternionTarget.lean)

## L3. Turn transport into a split-prime weight bound

- **Assume** $d>4$ and fix $X\ge1$. For each split prime $p\le X$ take
  the absolute values $b_p,k_p$ of its witness. Then $0 < k_p < p$. A nonzero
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
  exceeds the split weight from L3: with $t=\log(4d)\ge 22$ and
  $64mt\le\sqrt{d}$, the split weight is at most $7/16+45t/128$ (since
  $8mt/(4d)^4\le\sqrt{d}/(8(4d)^4) < 1/8$; the formal comparison helper
  `split_weight_four_five` uses the looser $8mt/(4d)^4\le 1$, giving
  $21/16+45t/128 < t-23/6$). Every prime there is coprime to $2d$,
  so at least one prime $R$ has no root.
- **Close by contradiction.** Apply the attributed determinant estimate at
  $R$ and add the split weight and the weight of the remaining primes
  dividing $2d$ (using $(\log 2)/2+(\log 3)/3 < 3/4 < 1$ from
  $\log 2 < 7/10$ and $\log 3=\log 2+\log(3/2) < 6/5$).
  The total lower bound then contradicts the upper bound by at least
  $647/1152$ in the scalar comparison. This uses the same-minor
  determinant estimate at the stated natural-number width.

[Density](A343099.md#density-at-the-cutoff) ·
[Prime-weight contradiction](A343099.md#prime-weights-and-the-large-core-contradiction)

## L5. Exclude the finite complement

- **Assume** a core in $10^8\le d<2^{34}$ satisfies L2. Divide by the
  19-wheel modulus $W=38{,}798{,}760$ to get unique quotient $j<443$ and
  remainder $a < W$. The wheel contains $a$ by the congruence and support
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

- **Positive direction.** L4 and L5 give $d < 10^8$. The earlier kernel
  certificate puts $d$ in the eleven-member core list $K$. Writing
  $d=2a^2+b^2$ for each $d\in K$, native prime lifting represents $dp^2$ for
  every odd prime $p$ except $(d,p)=(3,3),(11,3)$: when $-2$ is a square
  modulo $p$, write $p=x^2+2y^2$ ($x,y > 0$) and
  $dp^2=((x^2+2y^2)a+2xyb)^2+((x^2+2y^2)a-2xyb)^2+((x^2-2y^2)b)^2$, ruling
  out collisions with the third square modulo $q\in\lbrace 5,7,11\rbrace$
  for $d\ge 19$ and forcing $3\mid p$ for $d\in\lbrace 3,11\rbrace$; when
  $-2$ is a nonsquare modulo $p$, applying Euler's four-square rotation for
  $p=w^2+x^2+y^2+z^2$ to sign/coordinate variants of $(a,a,b)$ cannot
  always collide modulo $p$ without forcing $w=x=y=z=0$. The two explicit
  representations at $3\cdot9^2$ and $11\cdot9^2$ rule out $9\mid f$. Thus
  the only bad values are the eleven cores and $27,99$. For $n\notin E$, the
  assumption of badness is contradictory.
- **Negative direction.** If $n\in E$, the largest root of any
  representation would be at most 25. The finite negative check covers
  every ordered triple from the thirteen positive odd roots through 25.
- **QED.** The two directions give the registered equivalence for the
  arbitrary $n$ in its stated domain.

[Assembly and exact target](CROSSWALK.md#exact-target)

## How to check or reconstruct the proof

1. In L3, recover the $d\mid D$ calculation from the equality of labels.
   Where is $k_p < p$ used to make the chord positive?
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
$k_p < p$ argument needs its size guard, and the finite proof records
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
