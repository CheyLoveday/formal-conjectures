# A343099: prime transport structural closure

Date: 2026-11-29. Status: mathematical derivation + exact finite controls; NEW LEAN SOURCE UNCOMPILED. No OMA solution, hosted check or independent review is claimed.

## Sources and exact target

- Original: https://github.com/lefttosolve2/open-math-agents/blob/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean
- Consumer checkpoint: https://github.com/CheyLoveday/odskills/tree/af42aaa3eef8065de2deda133441888146db04e8/var/intake/2026-11-29-a343099-consolidated-closure
- Prior work: https://github.com/CheyLoveday/erdos-code/issues/339
- Existing Legendre seed proof: https://github.com/lefttosolve2/open-math-agents/blob/b61bde9852cf20b09baaba1e0e7021c568b41bcb/proofs/oeis-a267534.lean (merged PR https://github.com/lefttosolve2/open-math-agents/pull/37487). Inspect and attribute `ThreeSquares.sum_three_squares_iff`, standalone helper extraction only; do not import the other problem's statement or its solution.
- Alternative seed supplier: https://github.com/lefttosolve2/open-math-agents/blob/b61bde9852cf20b09baaba1e0e7021c568b41bcb/proofs/oeis-a004215.lean (ATLAS-derived; preserve Apache notices if reused).
- External zero-free source: https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean
- Prior literature: Franz Halter-Koch, Acta Arithmetica 42 (1982), 11–20, DOI 10.4064/aa-42-1-11-20; Bhattacharjee (conditional classification), https://www.preprints.org/manuscript/202611.1131.

Let Bad(d) mean d=3 mod 8 and there are no three pairwise distinct positive odd squares summing to d. Assume d is positive and squarefree. The exact H1 inputs of the retained consumer are `SquarefreeObstructions` (PrimeSupport and NoSmallSplit) and `Cutoff.UpperCount`. This argument produces all three using ordinary integral quaternion coordinates, finite-field linear algebra and elementary factorization. It avoids Gauss's representation count, quadratic ideal classes, Hurwitz order, ideal principalization and lattice contraction. It still uses Legendre's three-square theorem for existence of the initial seed.

## PT1. Primitive seed

By Legendre, d=x²+y²+z². Modulo eight all three coordinates are odd and nonzero. Badness forces two equal absolute values. Change signs and permute to get d=2a²+b² with positive odd a,b. Squarefreeness implies gcd(a,b)=1. Let alpha=(0,a,a,b) in the integral Hamilton quaternions. Then alpha²=-d. The pure norm-two quaternion u=(0,1,-1,0) anticommutes with alpha. For any odd prime p|d, a is a unit modulo p, so (b/a)²=-2 modulo p. The quadratic reciprocity supplement implies p=1 or 3 mod 8. This proves PrimeSupport.

## PT2. Norm-p eigenline lift

ASSUME p is an odd prime, r in F_p is nonzero and r²=-d in F_p. PROVE there exists an integral quaternion beta with N(beta)=p and alpha*beta=r*beta mod p.

PT2.1: Consider left multiplication by alpha on F_p^4. Its square is r² times the identity. Because 2r is invertible, the two eigenspaces for r and -r form a direct sum (explicit projections (alpha+r)/(2r) and (r-alpha)/(2r)). Left multiplication by u is invertible (N(u)=2) and exchanges the eigenspaces. They both have dimension two. Thus T=L_alpha-rI has image cardinality p².

PT2.2: Let m=floor(sqrt p). The integer box {0,...,m}^4 has (m+1)^4>p² points, hence two distinct points with the same T-image. Their difference B is nonzero, satisfies (alpha-r)B=0 mod p, and 0<N(B)<=4m²<4p. Multiplication by conjugate B gives (alpha-r)N(B)=0; taking scalar parts yields -r N(B)=0 mod p. Thus N(B)=kp, k in {1,2,3}.

PT2.3: Normalize exactly, preserving the eigenline.
- k=1: beta=B.
- k=2: exactly two coordinates of B are odd since N(B)=2 mod 4. Choose delta with coordinates 0 or 1 congruent to B mod 2. N(delta)=2. B conjugate(delta)=delta conjugate(delta)=0 mod 2. Therefore beta=B conjugate(delta)/2 is integral, N(beta)=p, and the eigenline condition persists mod p.
- k=3: p=3 is impossible in this branch because m=1 and N(B)<=4. For p!=3, B is not all zero mod 3, since 9 does not divide 3p. Exactly three coordinates are nonzero mod 3. Choose delta in {-1,0,1}^4 congruent to B; N(delta)=3. Again B conjugate(delta)=0 mod 3. beta=B conjugate(delta)/3 is integral, norm p, and satisfies the same eigenline condition mod p.

## PT3. Transport preserves norm and integrality

Define alpha'=(conjugate(beta) alpha beta)/p. This quotient is integral because alpha beta=r beta mod p and conjugate(beta) beta=p. It is pure by conjugation and has norm d by multiplicativity. It satisfies alpha beta=beta alpha' and alpha' conjugate(beta)=conjugate(beta) alpha. All coordinates of alpha' are odd and nonzero by d=3 mod 8. If d is bad, alpha' has a repeated absolute coordinate; take a pure integral norm-two quaternion v supported on the two repeated positions with signed coefficients chosen to give dot product zero. Then v anticommutes with alpha'.

## PT4. Integral centralizer relation and nonzero coefficient

Define G=conjugate(u) beta v conjugate(beta). This is an integral quaternion with norm 4p². Use the anticommutation and transport identities to show alpha G=G alpha (two sign changes). Commuting with nonzero pure alpha means its imaginary part is collinear with (a,a,b), by the cross-product formula. As gcd(a,b)=1, Bezout shows the proportionality coefficient k is integral. Write G=(t,ka,ka,kb), so

    t² + k² d = 4p².

PT4.1: k cannot be zero. Otherwise t=±2p and multiplying the scalar identity by u on the left and beta on the right gives beta v=±u beta. Reduce modulo p. The first is a nonzero eigenvector of left multiplication by alpha with eigenvalue r, and the second has eigenvalue -r. Nonzero holds because beta is nonzero mod p (norm p) and u,v have invertible norm two. Since p is odd and r!=0, this is impossible.

Consequently every odd prime with nonzero root of -d satisfies the displayed relation with k!=0. In particular 4p²>=d, proving NoSmallSplit.

## PT5. Sharp prime interval and reduced-form boundary

If additionally 3p²<=d, the nonzero integer k must satisfy k²=1, so t²=4p²-d<=p². Odd d implies odd t. Equality |t|=p would make d=3p², excluded by squarefreeness, hence 0<|t|<p.

Take any primitive positive-definite reduced integral form [A,B,C] of discriminant -d, with -A<B<=A<=C and B>=0 when A=C. Then 3A²<=d. The equation B²+d=4AC gives B odd; modulo eight it gives A,C odd. For p|A:
- if p|d, then p|B; p²|A would give p²|d, impossible.
- if p does not divide d, B mod p is a nonzero root of -d. PT4 gives 4p²>=d. As p<=A<=sqrt(d/3), a further factor A/p>=2 is impossible: A²>=4p²>=d. Hence A=p.

If all prime factors of A divide d, the first case shows A|d and A|B. The reduced inequalities and oddness force B=A. This includes A=1.

Otherwise A=p, an unramified split prime, and PT5 gives t²+d=4p². Both t and B are odd with absolute value strictly below p, and t²=B² mod p. Primality gives t=±B mod p. Their parity lifts this to congruence mod 2p, and the size bounds force |t|=|B|. Hence C=(B²+d)/(4p)=p=A. This proves every reduced form is on the boundary, with no class group.

## PT6. UpperCount by injective factor pairs

For a boundary form define

    B=A: (s,t)=(A,4C-A), with t>=3s;
    A=C and B<A: (s,t)=(2A-B,2A+B), with s<t<3s.

In the second branch B>0 by oddness and reducedness. Both have st=d and s<t; d squarefree implies coprime factors. The image branch is recovered by the ratio test. The inverses are (A,B,C)=(s,s,(s+t)/4) and ((s+t)/4,(t-s)/2,(s+t)/4), respectively. Thus the map is injective into unordered coprime factor pairs. Because d is squarefree and nonsquare, exactly 2^(omega(d)-1) such pairs exist. This proves the exact `Cutoff.UpperCount` for the finite form count, as well as the stronger all-bad version.

## PT7. Scope of the deduction

Combine PT1, PT4 and PT6 with the existing formalized finite-tail and lifting consumers. The structural proof is ordinary mathematics, not yet checked in Lean. PT2's finite-field rank/cardinality and normalization, PT3's cast/divisibility, PT4's mod-p nonvanishing and PT5–PT6's exact reduced-form-to-consumer bridge are open formalization tasks. This does not prove H2 or an unconditional OMA solution.

## A1. Analytic bridge without a complex improper-integral identity

For the actual quadratic character chi_d(j)=Jacobi(j|d), use the existing Mathlib lemmas `jacobiSym.mod_left`, `jacobiSym.mul_left`, `jacobiSym.eq_zero_iff_not_coprime`, `jacobiSym.at_neg_one` and `MulChar.ofUnitHom` (or a direct monoid-hom construction) to identify the periodic coefficients with a complex Dirichlet character modulo d. Oddness makes the period sum zero and the character nonprincipal.

For Re(s)>0, set

    B_k(s)=sum_{j=1}^d chi_d(j) [(kd+j)^(-s) - (kd+d)^(-s)].

The subtracted term cancels exactly because the period sum is zero. On any compact subset of Re(s)>0, choose sigma>0 and M bounding Re(s) from below and |s| from above. Integrating the derivative of x^(-s) on [kd+j,kd+d] gives

    |B_k(s)| <= M*d²*(kd+1)^(-sigma-1).

The block series converges locally uniformly and is holomorphic. For Re(s)>1 the same block series is the absolutely convergent ordinary L-series. Apply the identity theorem on Re(s)>0 to Mathlib `DirichletCharacter.LFunction`, using its `differentiable_LFunction` and `LFunction_eq_LSeries`. For real s>0, incomplete-block remainder tends to zero (bounded by d*(kd+1)^(-s)); thus the original ordered real series equals the actual complex L-function, and is real and continuous. This avoids separately identifying a complex Abel integral with the L-function. The existing real Abel comparison for H2 can remain unchanged. Formal proof of A1 is still open.

Mathlib sources at prior packet pin 56a005855ea17e0b0958f73ec801ae140b0a1679:
- Mathlib/NumberTheory/LSeries/DirichletContinuation.lean
- Mathlib/NumberTheory/LegendreSymbol/JacobiSymbol.lean
- Mathlib/Analysis/Complex/SummableUniformlyOn.lean
- identity theorem `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` already used in `DirichletContinuation.lean`.

## Workbench execution lanes

1. Freeze authentic current OMA pins and assigned reduction suffix. Local branch remote is still af42aaa3...; newer temporary checkout was not accessible. Do not overwrite another open R1.
2. Reconstruct the seed from the existing standalone Legendre proof with source attribution, and replay at the authentic OMA pin.
3. Prove PT2–PT4 using the attached coordinate algebra draft and actual finite-field witnesses. Prove PT5–PT6 for the exact `Cutoff.reducedForms` definition. Gate: unconditional squarefree obstructions + upper count. No imported Gauss or class number theorem.
4. Reuse checked cutoff constants and formalize actual density, character and real Abel suppliers. A1 is a candidate route for the complex correspondence.
5. Isolate the real interval nonvanishing supplier. Direct OAI import remains disallowed by the inspected OMA linter. A nonconstructive `exists c>0` logarithmic gap is insufficient for the fixed 10^8 cutoff unless quantitative constants are separately derived. The pinned 7/8 theorem is sufficient mathematically but its source closure still requires an admissible route and exact replay.
6. Assemble checked H3/lifting/exclusions and only then run the unconditional OMA checker, allowed-axiom audit and clean replay. Workbench's competition evaluator is not OMA's checker; use its source/evidence model only until a separate OMA-bound lane is configured.

## Verification

The Python controls are exact and finite. They cover 1014 squarefree d=3 mod 8 through 10000, 903 repeated seeds, 9222 transported images (9078 distinct; 144 repeated), 298 selected norm-2p lifts and 208 extra norm-3p controls. The modular rank is checked for every transport. Boundary factorization is checked on all 18 reduced forms across the eleven bad cores. d=59 is a negative control; d=187,p=7 and d=627,p=13 confirm that the sharp interval cannot simply be excluded. These controls do not establish the universal result. No Lean executable or connected Workbench runner was available. No GitHub writes were made. See `a343099_prime_transport.log`.
