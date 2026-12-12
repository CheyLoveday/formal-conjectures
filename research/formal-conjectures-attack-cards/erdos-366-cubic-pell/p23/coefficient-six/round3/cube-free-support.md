# Upper cube-free support at the fixed prime $q=F(646)$

Let $S>1$ be an odd integer with $F(2S)=qz^2$ and $q=8163464078754032316632794368121$. Write $H=(S+1)/2=c h^3$ with $c$ positive and cube-free. If every prime divisor of $c$ is at most **388**, then $c=6$, $h$ is odd, and $h\equiv3\bmod q$. In particular every such upper endpoint has
$$v_2\!\left(H F(2S)^2\right)=1,$$
so the cube-full requirement of Erdős #366 fails. The bound concerns the support of $c$. It imposes no bound on $c$ itself, on $h$, or on the size of either endpoint.

## Fixing the cover and screening the support

Use $X=2S=4H-2$ and the real cyclotomic field $K=\mathbb Q(\alpha)$ with $\alpha=2\cos(\pi/23)$. The ideal factorization for $F(X)=qz^2$ gives a positive squareclass $(X-\alpha)/(646-\sigma^j\alpha)$ for some $j$ modulo eleven, using class number one and the unit signature calculation of the degree-23 campaign. Here $\sigma(\alpha)=2-\alpha^2$. The finite calculation checks the denominator and square condition across all eleven components at each of 47 and 137. The first retains $j=0,4$ and the second retains only $j=0$. Thus the same generator $\delta=646-\alpha$ applies throughout. [Prior ideal factorization](../../round3/dyadic-kernel.md)

For each rational prime $p\mid c$, $p\mid H$ gives $X\equiv-2\bmod p$. The primes 2 and 3 occur in the exact control $H=162$, so the support screen allows both. At 23 the congruence $X\equiv-2$ would force $v_{23}(F(X))=1$ and is incompatible with the fixed twist. At $q$ the ideal equation forces $X\equiv646$, so $H\equiv162\ne0$. Therefore $23$ and $q$ are excluded. At any other odd prime $p$, $\beta=2+\alpha$ and $\delta$ are units in each component above $p$. If $p$ splits in $K$, the residue of $-\beta/\delta$ must be a square at all eleven components. If $p$ is inert, the norm on the residue field detects square classes and the single necessary condition is
$$\left(\frac{-23q}{p}\right)=1.$$
These rules use that $K/\mathbb Q$ is cyclic of degree eleven and $p$ splits exactly for $p\equiv\pm1\bmod 46$ among odd unramified primes. Through 388 exactly 32 primes survive the support screen.

## Cubic character restrictions

At each odd split prime $\ell\equiv1\bmod3$ other than $q$, retain all $x\bmod\ell$ for which each of the eleven values
$$\frac{x-r}{646-r}\qquad(F(r)=0\bmod\ell)$$
is a square or zero. All denominators are units. Choose a cubic character $\chi_\ell:\mathbb F_\ell^\times\to\mathbb F_3$ by applying the $(\ell-1)/3$ power and identifying its image with the three powers of a chosen primitive cube root. If the abscissa menu contains $-2$, $H$ could vanish modulo $\ell$ and we omit that row. Otherwise $H\ne0$ and $\chi_\ell(H)=\chi_\ell(c)$ because $H=c h^3$. Hence the reduction of $c$ has character in the set of characters of $(x+2)/4$ over the retained $x$. At $q$ the same necessary restriction uses the single abscissa $646$ given by the ideal equation.

Every menu includes the exact control $H=162=6\cdot3^3$. Subtract its character $\chi_\ell(6)$ from each row. Then the allowed differences contain zero and the coefficients of the row on a prime support set are the values $\chi_\ell(p)$. The homomorphism property shows that the row tests precisely the differences between candidate prime exponents in $c$ and those in 6, modulo three. The calculation keeps those exponents fixed across all primes.

The verifier tests all 272 split primes $\ell\equiv1\bmod3$ through 60,000 and the selected component over $q$. It retains 51 informative rows. Of these, 22 impose exact linear equalities and 29 impose two allowed values. At support bound 388, the equalities have rank 22 in 32 columns, leaving 59,049 vectors. The verifier checks each against all two-value rows. The zero difference vector is the unique survivor. It also retains one nonzero vector that passes all 22 equalities and fails twelve two-value rows. This exercises the effect of the additional conditions. Allowing support through 389 gives exactly three surviving exponent vectors, including the one for 6. The other two are survivor controls for the stated sieve. [Coefficient vectors and evidence](cubic-support.json)

Finally the [Hilbert reciprocity theorem](../round2/argument.md) applies to $c=6$. It forces $h$ odd and $h\equiv3\bmod q$. Since $v_2(6h^3)=1$ and $F(2S)$ is odd, this closes the stated support range for the cube-full endpoint.

## Replay

Run `python3 -B cubic_support.py` from this directory. It reads the unit verifier from the previous round. The verifier checks primality of the fixed $q$, reconstructs its split-prime panel, and evaluates $F$ at each generated root. It uses a quadratic finite field only to generate the complete set of eleven distinct roots when $\ell\equiv-1\bmod46$. All subsequent character and linear algebra calculations are exact.
