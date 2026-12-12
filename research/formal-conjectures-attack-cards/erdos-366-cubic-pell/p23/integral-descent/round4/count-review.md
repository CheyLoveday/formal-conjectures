# Independent count of the integral cubic forms

For the field $K=\mathbb Q(\sqrt{-B})$ let $G$ be its ideal class group. Fix a cube-free $C$ supported on split primes and choose one prime ideal $P_p$ above each of its prime factors. Write $A=\prod P_p^{v_p(C)}$. The ideals $I$ with $A I^3$ principal have either zero or $|G[3]|$ possible ideal classes. The latter occurs exactly when
$$
\sum_{p\mid C}v_p(C)[P_p]=0 \quad \text{in } G/3G.
$$
Both conjugate choices are counted, even if their images in $G/3G$ are equal. The exponents one and two simply permute the sign choices in this sum. For each admissible class representative $I$ the generators of $A I^3$ contribute $|O_K^\times|/2$ choices modulo sign, including two at $B=1$ and three at $B=3$. The empty support $C=1$ has one orientation and still requires every class of $G[3]$.

The [independent count](classes.gp) uses certified PARI class groups and coordinates of the two prime ideals at every split prime. It loops first over the support of $C$ and then assigns exponents. This is a different enumeration from searching directly for generators of prescribed norm in a reduced ideal basis. When $C$ is odd the odd-$H$ row uses $c=C$. At $B\equiv7\pmod8$ there is also an even-$H$ row, with $c=4C$ for odd $C$ and $c=C/2$ for even $C$.

The output has field rows $[B,|G|,|G[3]|,|O_K^\times|/2,\text{split primes},\text{row count},\text{form count}]$. Each coefficient row is $[B,c,b,C,\text{orientation count},\text{admissible orientations},\text{form count}]$ with $b=0$ for odd $H$ and $b=1$ for even $H$. A row with no admissible orientation remains in the count. The [full table](classes.json) checks the expected number per row. The class count alone does not solve a Thue equation or check any returned integer point.

The [eight-prime extension](classes19.gp) performs the same test through 19. Its [table](classes19.json) includes all 256 squarefree lower coefficients, 67 with nontrivial three-torsion. The [second reconstruction](rec.gp) uses representatives from the certified cyclic generators. For each coordinate with cyclic modulus $m$, it solves $3x=-v\pmod m$ by dividing by $\gcd(3,m)$ when possible, then combines the resulting lists. Multiplying one representative by each unit up to sign supplies all trace forms in a potentially different lattice basis. The [affine test](check_reduced.py) compares the corresponding number of forms and survivors per coefficient and parity row, including rows of count zero. [Receipt](reconstructed.json)
