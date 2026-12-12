# A two-descent certificate for the genus-five Jacobian

Let $C:y^2=F(x)$, with

$$
F(x)=x^{11}-x^{10}-10x^9+9x^8+36x^7-28x^6-56x^5+35x^4+35x^3-15x^2-6x+1 .
$$

**Theorem.** The rank of $J(\mathbb Q)$ is four, where $J$ is the Jacobian of $C$. Daniels, Lozano-Robledo and Wallace report this exact rank from a Magma two-descent for the same signed polynomial. Their general theorem gives the upper bound five. The certificate below gives both bounds using a standard-library Python checker. [Published Example 5.6](https://www.numdam.org/item/10.5802/jtnb.1120.pdf#page=26) · [Arithmetic checker](rank_certificate.py) · [Output](rank-certificate.json)

Write $B=\mathbb Q(\alpha)$ for $\alpha=2\cos(\pi/23)$. The half-trace recurrence gives the eleven roots $2\cos(a\pi/23)$ with odd $a=1,3,\ldots,21$. This identifies $B$ with the cyclic real cyclotomic field of conductor 23. The odd-degree two-descent map embeds $J(\mathbb Q)/2J(\mathbb Q)$ in $B^\times/B^{\times2}$. On an affine closed point with abscissa $x_P$, it is the norm of $x_P-\alpha$ from its field of definition after scalar extension to $B$. For a monic minimal abscissa polynomial $h$ and ordinate in $\mathbb Q(x_P)$, the norm is $(-1)^{\deg h}h(\alpha)$. The base point is infinity. The norm to $\mathbb Q$ of every image is square. Irreducibility of $F$ implies $J(\mathbb Q)[2]=0$. [Definition and injection in §2](https://www.numdam.org/item/10.5802/jtnb.1120.pdf#page=5)

## Reduction to explicit units

Represent a degree-zero divisor away from the branch points using the moving lemma. At each finite prime of $B$ of residue characteristic different from 23 the eleven roots of $F$ have distinct reductions, since $\operatorname{disc} F=23^{10}$. For an integral abscissa in a local component of its field of definition after extension to $B$, at most one difference with the roots has positive valuation. The product is $y_P^2$, so every such valuation is even. At a nonintegral abscissa the same conclusion follows from $2v(y_P)=11v(x_P)$. Norms to $B$ multiply valuations by residue degrees and add over the components. At the unique prime over 23 the square norm to $\mathbb Q$ and residue degree one also give even valuation.

Every ideal class has a representative with norm at most 900 by the totally real Minkowski bound $11!\,23^5/11^{11}<901$. The polynomial discriminant suffices as an upper bound for the field discriminant. The residue degree of an unramified prime $p$ is the order of $p$ modulo 23 up to sign. It is either one or eleven. Even the smallest inert prime has ideal norm $2^{11}>900$. Thus the only prime ideals needed are over 23 and the split primes $47,137,139,229,277,367,461,599,643,691,827,829$. The checker supplies a polynomial in $\alpha$ with absolute norm $p$ for every prime in this list including 23. Galois conjugation supplies generators for all ideals over each $p$. Every ideal of norm at most 900 is therefore principal, proving class number one. A class with all valuations even has a unit representative.

Use the eleven conjugates $u_a=2\cos(a\pi/23)$ as units. Each has norm $-1$. In embedding $b$ its sign is negative exactly when the least absolute residue of $ab$ modulo 46 exceeds 11. The eleven sign vectors generate all 2048 signatures. By Dirichlet's unit theorem they exhaust the unit squareclasses. Index the real roots in increasing order, equivalently by labels $21,19,\ldots,1$. For any real curve point away from the roots the first sign of $x_P-\alpha$ is positive and signs in positions $(2,3),(4,5),\ldots,(10,11)$ agree, since $F(x_P)>0$. Conjugate complex points supply positive products. Multiplicativity leaves 32 possible unit classes for the rational Jacobian.

## Five witnesses compute the image at two

The prime 2 is inert in $B$, so the residue field has $2^{11}$ elements. The odd discriminant allows the use of the power basis locally at 2. The local Kummer image has unit representatives since its norm is a square and the residue degree is odd. On local units define the additive fingerprint

$$
b(u)=(u^{2047}-1)/2\pmod 2\in\mathbb F_{2048}.
$$

It kills unit squares and only requires arithmetic modulo four. Represent a residue by the integer whose bits are its coefficients in the power basis. The five monic polynomials in the table are irreducible modulo 2. Each right-hand entry squares to $F(x)$ modulo eight in the indicated ring $\mathbb Z[x]/(h,8)$ and is a unit there.

| $h(x)$ | Root of $F(x)$ under squaring modulo eight | $b((-1)^{\deg h}h(\alpha))$ |
|---|---|---:|
| $x$ | $1$ | 1678 |
| $x+1$ | $1$ | 749 |
| $x+3$ | $1$ | 1561 |
| $x^2+7x+1$ | $2+x$ | 798 |
| $x^3+3x^2+1$ | $2+2x+x^2$ | 712 |

Hensel's lemma lifts each displayed ordinate in the unramified extension $\mathbb Q_2[x]/h$ because the error has valuation at least three and the derivative of its square has valuation one. The divisor consisting of its conjugate points, based at infinity, belongs to $J(\mathbb Q_2)$. The five fingerprints are independent. The compact group $J(\mathbb Q_2)$ has an open subgroup isomorphic to $\mathbb Z_2^5$ and no local two-torsion, since $F$ is irreducible over $\mathbb Q_2$. Thus $|J(\mathbb Q_2)/2J(\mathbb Q_2)|=2^5$. The five witnesses span the entire fingerprint image. The group-size formula follows by applying multiplication by two to the finite-index subgroup and its quotient.

Of the 32 real-admissible global unit classes, 16 have fingerprint in this local span. The checker lists their masks in the stated conjugate-unit basis. The global Kummer injection now gives $\operatorname{rank}J(\mathbb Q)\le4$.

## Matching lower bound

For $h=x-1,x,x+1,x^2-3$ the checker verifies $h\mid F-1$. Each $h$ with ordinate one gives a rational divisor class. Their fingerprints $1561,1678,749,1880$ are independent, proving the reverse inequality. At the boundary $x=2$ the fingerprint of $2-\alpha$ is zero. Independence of a proposed set of 23-adic directions that uses this boundary point must be checked in the logarithm calculation.
