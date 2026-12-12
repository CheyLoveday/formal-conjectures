# Degree 23 has exactly nine rational points

Write $F(X)=Q_{23}(X/2)$ and take the smooth projective completion of $Y^2=F(X)$. Its rational points are

$$
\{\infty,\ (-1,\pm1),\ (0,\pm1),\ (1,\pm1),\ (2,\pm1)\}.
$$

Every integer $S>1$ gives $X=2S>2$, so $Q_{23}(S)$ is a nonsquare. This settles the selected progression and every other integer predecessor $S>1$. The boundary $Q_{23}(1)=1$ and the degree-seven square $Q_7(3)=169$ check the quantifiers and orientation.

The [two-descent proof](jacobian-rank.md) computes the genus-five Jacobian rank from the exact curve. It gives explicit generators for all prime ideals needed by Minkowski's bound, all real unit signatures, five independent local divisor classes at 2 and four global classes. Its upper bound agrees with the published full descent.

The [23-adic proof](infinity-disks.md) puts every rational point, including ones with denominators divisible by 23, in a single disk at infinity after passing to a finite extension of the local field. Four independent abelian logarithms give an annihilating differential. Its primitive has exactly nine possible zero residues and a unit derivative at each. Thus each residue can contain at most one rational point. Nine displayed points attain the bound. The argument uses the full integral primitive, including the term of degree 23 lost by premature reduction. Checking lifts modulo $23^2$ and $23^3$ independently exercises the calculation. [Exact rank receipt](rank-certificate.json) · [Integral and lifting receipt](abelian-disks.json)

For the original question this means a successful degree-23 left-defect step must have an odd-exponent private prime in its connector. The transfer to other orientations and the first possible nonsquare class are separate arithmetic questions for the next card.
