# Independent verification of the elliptic obstruction

The two standard-library programs reconstruct the rank bound and the 19-adic tangent determinant using integer and rational arithmetic. The rank calculation uses explicit cyclotomic units and explicit generators of prime ideals. The tangent calculation implements the affine chord and tangent laws in the cubic field. Neither computation requires a number-field database.

## Prime ideals and real signatures

Write $\theta=2\cos(\pi/19)$, and let $C_a(\theta)=2\cos(a\pi/19)$. The degree-nine field $B=\mathbb Q(\theta)$ is the maximal real subfield of $\mathbb Q(\zeta_{19})$. The group of the degree-three extension over the cubic field $K$ acts on root labels through the subgroup $\{1,7,11\}$ of $(\mathbb Z/38)^\times/\{\pm1\}$. In this embedding $t=-C_1(\theta)-C_7(\theta)-C_{11}(\theta)$ has defining polynomial $t^3+t^2-6t-7$. Substitution checks $g(\theta)=0$ for the cubic $g$ of the proof. The three ordered blocks of conjugate roots are $(11,7,1)$, $(17,5,3)$ and $(15,13,9)$. In each block the real roots increase from left to right since the angles decrease.

The degree-nine power-basis discriminant is $19^8$, so the totally real Minkowski bound is at most $9!\,19^4/9^9<123$. For an unramified prime $q$ its residue degree is the order of $q$ in $(\mathbb Z/19)^\times/\{\pm1\}$. Among the primes through 122 the only unramified ones of ideal norm at most 122 are 37 and 113. The rational prime 19 is totally ramified by the cyclotomic construction. In the power basis, multiplication determinants give
$$
\operatorname{Norm}(\theta+2)=19,\qquad
\operatorname{Norm}(-2\theta-1)=37,\qquad
\operatorname{Norm}(\theta^2-2\theta-1)=-113 .
$$
The conjugates of these principal prime ideals exhaust each fiber by the Galois action. Every ideal class therefore has a principal representative by the Minkowski bound.

For $a=17,15,13,11,9,7,5,3$, the unit $C_a(\theta)$ has norm one. Its sign at the embedding labelled by $b$ is negative precisely when the least absolute residue of $ab$ modulo 38 exceeds nine. Adding $-1$ gives nine units with 512 distinct signatures, which exhaust all unit squareclasses by Dirichlet's theorem. At each real place a point on $Y^2=g(X)$ has $X$ above the greatest root or strictly between the least and middle roots. It gives negative-sign bits $(0,0,0)$ or $(0,1,1)$ within each ordered block. These patterns leave eight classes.

## Kernel and the place at two

The map $P\mapsto [X(P)-\theta]$ on $E(K)$, with the identity mapping to one, is a homomorphism. For a secant or tangent $Y=l(X)$ the identity $g(X)-l(X)^2=\prod_{i=1}^3 (X-X_i)$ at $X=\theta$ makes the product of the three factors $X_i-\theta$ a square. The vertical line case uses $X(P)=X(-P)$. Irreducibility excludes $K$-rational two-torsion.

The kernel is $2E(K)$. For the converse, if $X-\theta=r^2$ in $B$, take the three conjugates $r_i$ over $K$ and choose the sign of $r$ so $C=r_1r_2r_3=-Y$. Write $A=\sum_i r_i$ and $B_2=\sum_{i<j}r_i r_j$. A half of $(X,Y)$ is $(X+B_2,C-A B_2)$. Indeed $X+B_2-\theta_i=(r_i+r_j)(r_i+r_k)$ for the other indices $j,k$, and $A B_2-C=\prod_{i<j}(r_i+r_j)$ is nonzero since the three roots are distinct. The tangent at this point has slope $-A$. Substitution in the doubling law gives $(X,Y)$, and both coordinates of the half are symmetric, hence in $K$.

The global rank proof establishes even valuations of $X-\theta$ at every finite prime of $B$. Together with the class-number computation this places the image in the group of unit squareclasses. At the place above two, the residue fields of $B$ and $K$ have orders $512$ and $8$. The odd power-basis discriminants justify coefficientwise arithmetic modulo $4$ and $8$. In $\mathcal O_K/8$ there are 512 possible abscissae. Exactly 60 have $g(X)$ among the squares. For the corresponding units in $\mathcal O_B/4$ the fingerprint is $(u^{511}-1)/2\bmod2$. The nonintegral case also contributes the zero fingerprint by dividing $X-\theta$ by $(Y/X)^2$, a normalization congruent to one modulo four. The eight fingerprints in increasing binary encoding are $0,32,84,116,386,418,470,502$. This test leaves four of the eight real classes and proves the rank bound of two. The eight and four retained masks differ numerically from those in the PARI calculation because the chosen units differ. [Arithmetic and exact masks](independent_rank.json)

## The disk at 19

The second program checks the three stated points on the curve and computes $19R$ and $19T$ by doubling four times and adding $2R,R$ or $2T,T$. The $X$-coordinates have $1/X\in19^2(\mathcal O_K\otimes\mathbb Z_{19})$, so both points reduce to the projective identity. Both formal parameters $w=-X/Y$ lie in $19(\mathcal O_K\otimes\mathbb Z_{19})$. Direct inversion and reduction in the basis $1,t,t^2$ give the columns $(7,4,14)$, $(7,17,13)$ and $(2,10,9)$, where the last is the tangent $1/(2(t+2))$. Their determinant is $4\bmod19$. [Arithmetic and exact depths](independent_directions.json)

At the base point, $\operatorname{Norm}_{K/\mathbb Q}(t+2)=-1$, so it is a smooth point of the reduction even though the equation has bad reduction at 19. One sign of a putative point with rational $X=2+19^m d$ agrees with the base point modulo $19^m$. Translation by that smooth point identifies its neighborhood with the formal group. After division by $19^m$, the logarithm reduces to $d/(2(t+2))$, for $19\nmid d$. The two logarithms from the global group give a saturated plane in the three-dimensional $\mathbb F_{19}$ vector space $(\mathcal O_K\otimes\mathbb Z_{19})/19$. This vector space is a ring with nilpotents, so the use of a unit determinant over $\mathbb Z_{19}$ matters. The third column lies outside the plane. This excludes every positive depth, with the boundary point $X=2$ retained. No index of the displayed points in the Mordell–Weil group has to be computed.

Run `python3 independent_rank.py` and `python3 independent_directions.py` from this directory. The returned JSON is the recorded arithmetic evidence.
