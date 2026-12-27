# Report: bounded full-chain conditional-copy obstruction

The below-cubic target is not solved and no full-premise counterexample is
claimed. At $h=5/3$, an exact adverse entropy assignment satisfies the fixed
outer cap, first-cut cap, saturated scalar identities, both genuine Markov
laws, direction-uniqueness and all encoded recovery maps while attaining
$H(Z,Y)=5/2$, $K=0$, $b=5/6$, and $w=1/2$. The target instead requires
$37/15$, $K=1/30$, $b=4/5$, and $w=8/15$; every residual is $1/30$.

`certificate.py` verifies the assignment with exact integer arithmetic and
`certificate.out` records the successful replay. The sharp polytope remains at
$5/2$ after grouped ZY/MMRV, up-to-four-copy ZY, two-copy MMRV, and 7,232
conditional-Ingleton checks. This rules out those deductions from the encoded
full-chain inputs only; it is not a genuine sampled-walk law and does not model
moving-height uniformity, the global moving-$q$ supremum, legal support or $J$.
The first missing implication is from those global graph premises to positive
$K_r$ (or an equivalent exclusion of this boundary profile).

See `obstruction.md` for the proof, exact table, premise audit and scope.
