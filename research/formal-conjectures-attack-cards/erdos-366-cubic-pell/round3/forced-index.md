# The odd factors of a least witness's index are forced in order

Assume there is a witness and choose its smallest start N. Keep its marked Pell source, with integral fundamental real coordinate F>1 and 2N+1 = T_k(F). The prime-deletion proof and the exact 3-adic depths appear in the companion proof. In particular the odd part of k is squarefree. [Prime deletion and marked-source map](pell-and-local.md)

Write k as a power of two times distinct odd primes in increasing order. Apply the power of two first. At any intermediate real coordinate S, let m>1 be the remaining odd product. The current half-pair is ((S−1)/2,(S+1)/2), in the same order as the desired marks. Call a prime deficient if its positive exponent fails the relevant threshold.

1. Every deficient prime of the half-pair divides m. The half-trace identity at degree m multiplies each half by a square, and the gcd of that half with its connector equals its gcd with m. A deficient prime outside m would retain its insufficient depth at the terminal witness.
2. Write p for the smallest prime in m and s=m/p. Deleting p at the terminal trace leaves a p-defect on one specified side at T_s(S). Otherwise that predecessor is a smaller positive witness. All prime factors of s exceed p, so s is coprime to p(p²−1). In the quadratic extension of the residue field take z with z+z⁻¹=2S. If T_s(S) is either 1 or −1 modulo p, then z^s is that same sign. Raising to the power s permutes the multiplicative group and fixes both signs. Thus S has the same residue. As p does not divide s, the intervening connector preserves the exact p-depth in that half. The defect already occurs at S.

Consequently the next degree p is exactly the least deficient prime of this half-pair. For a fixed dyadic starting coordinate this determines the only possible ascending odd-prime route to a globally least witness. A defect at 2 excludes such an odd continuation. If a half-pair along the way already has both marks, it is an actual witness in its own right. The decision rule neither bounds the length of an infinite continuation nor excludes a marked initial pair.

At a step of degree p, a newly deficient prime q must have been absent from both old halves. Lower primes newly introduced by a square already meet the left threshold two. An upper prime produces a new defect exactly when it divides the right connector once, giving depth two in the new endpoint. Such a q differs from p, is odd and is prime to S²−1. The unit z at q has z^p=−1 and z≠−1, hence has order 2p. Frobenius fixes z or interchanges it with its inverse, so q≡±1 modulo 2p. A primitive prime can occur at higher depth, which is exactly where the attempted infinite descent loses force. [Terminal square-class constraints](terminal-prime.md) · [Prescribed higher depths on fundamental seeds](prescribed-private-cubes.md)

At S=41 the first forced prime 3 repairs one of the defects 3, 5 and 7 and adds no new one. The connector is 81. At S=33 the lone defect 17 is repaired and two new upper defects appear. These controls test both possible outcomes of the step. [Direct calculations](pell-output.json)

## A global second-solution attempt

Bennett's uniqueness theorem would exclude a full solution if it forced another positive raw solution for the same two coefficients. At a positive solution b v³−a u³=1 let N=a u³ and Z=2N+1, the Pell real coordinate. The tangent to the projective diagonal cubic gives the opposite-sign rational solution with coordinates u(N+2)/Z and v(N−1)/Z. Substitution gives

$$N(N+2)^3-(N+1)(N-1)^3=(2N+1)^3.$$

The prime divisors of Z divide neither endpoint nor either multiplier. Moreover gcd(Z,N+2)=gcd(Z,N−1)=gcd(Z,3). Both reduced denominators are exactly Z/gcd(Z,3), greater than one for N≥2, and both corresponding endpoint denominators are its cube. At N=1 a transformed coordinate vanishes. Every prime of these denominators survives subsequent tangent iterations. Indeed for reduced t=X/Y the next ordered start equals (X+Y)(X−Y)³/[Y(2X+Y)³]. At an odd prime dividing Y the numerator and 2X+Y are units. The tangent route cannot produce an integral opposite pair. [Tangent calculation](tangent.md) · [Bennett, Theorem 1.1](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3)
