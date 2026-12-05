# From A343099 to three multiplicity classifications

The integer $163$ has one primitive positive representation by three squares, $1^2+9^2+9^2$. It is an A343099 exception because the roots repeat. The SPRoUT companion explains how multiplying $163$ by $5^2$ produces a new order with exactly three primitive representations, all with distinct roots. The resulting integer, $4075$, is the largest with multiplicity three. The lift explains its **attainment**. The class-number bound and the finite classification explain its **maximality**. [Published A343099 paper](https://doi.org/10.5281/zenodo.24733464) · [SPRoUT companion](https://github.com/CheyLoveday/a343099/blob/2a5c97f81616d8127ba3480dd0a4132df6fc62eb/companions/sprout/SPROUT.pdf)

For each positive integer $n$, let $P(n)$ count triples $0<a\le b\le c$ with $a^2+b^2+c^2=n$ and $\gcd(a,b,c)=1$. The common gcd is part of the condition, and repeated coordinates are allowed. Wolfdieter Lang entered the counting sequence on 4 April 2013 and the three multiplicity sequences on 5 April. Alois P. Heinz conjectured their maxima on 6 April. The proof gives the full lists and confirms the three endpoints. [A223730](https://raw.githubusercontent.com/oeis/oeisdata/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A223/A223730.seq) · [A223732](https://raw.githubusercontent.com/oeis/oeisdata/5d3c6f683f5e0f2876df39773b7e49710c4f5f80/seq/A223/A223732.seq) · [A223733](https://raw.githubusercontent.com/oeis/oeisdata/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A223/A223733.seq) · [A223734](https://raw.githubusercontent.com/oeis/oeisdata/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A223/A223734.seq)

| Sequence | Multiplicity | Number of qualifying integers | Largest |
| --- | ---: | ---: | ---: |
| A223732 | 1 | 60 | 793 |
| A223733 | 2 | 147 | 1885 |
| A223734 | 3 | 185 | 4075 |

[Full proof and endpoint witnesses](../../A223732_A223733_A223734_first_attack_2026-12-04.md) · [Exact replay](README.md#intake-and-replay) · [Lean and odProof handoff](odproof/README.md)

## What SPRoUT made visible

Schinzel's 1959 Corollary 5 listed the thirteen exceptions in the class $3\bmod8$ for $n<23000$. His Hypothesis 2 proposed removing that restriction. Halter–Koch later developed criteria covering positive, distinct and primitive representations. The A343099 paper proves the unbounded statement recorded by Robert Israel and credits the earlier Open Math Agents work, including the estimates it uses from A004432. The identity $(2a+1)^2=8T_a+1$, where $T_a=a(a+1)/2$ and $T_0=0$, also gives the corresponding statement for three distinct nonnegative triangular numbers. [Schinzel, Corollaries 5–6 and Hypothesis 2](https://sandbox.dodona.be/en/activities/585694064/description/HGt6GNjS6Q-AFzve/media/Schinzel1958.pdf#page=35) · [Halter–Koch](https://doi.org/10.4064/aa-42-1-11-20) · [A343099 record](https://raw.githubusercontent.com/oeis/oeisdata/main/seq/A343/A343099.seq) · [Published proof and attribution](https://doi.org/10.5281/zenodo.24733464)

The companion then asked what information determines the count after a specified change to $n$. It writes $n=df^2$ with $d$ squarefree and $f$ odd on the class $n\equiv3\pmod8$. Multiplying by an odd prime square preserves the field $\mathbb Q(\sqrt{-d})$ and sends the order's conductor from $f$ to $pf$. For this family of moves, the existence of a distinct triple has exactly three predictive states. The exact primitive distinct count distinguishes every two starting integers, either at once or after one suitably chosen odd-prime-square multiplication. For example, $3$ and $19$ both start as exceptions. Multiplying by $9$ leaves $27$ exceptional and gives the distinct triple $(1,7,11)$ at $171$. [SPRoUT companion, S5 and S5-Q.1](https://github.com/CheyLoveday/a343099/blob/2a5c97f81616d8127ba3480dd0a4132df6fc62eb/companions/sprout/SPROUT.md)

The counts have to preserve the symmetry of the representations. Write $Q(n)$ for the primitive **distinct** positive count, $B(n)$ for the primitive positive count with exactly two equal coordinates, and $Z(n)$ for the primitive sorted triples with one zero and two distinct positive coordinates. For $n>3$, every positive primitive triple is counted by $Q$ or $B$, so $P=Q+B$. The signed ordered count records each triple according to its orbit size.

| Sorted absolute values | Permutations | Sign choices | Orbit size |
| --- | ---: | ---: | ---: |
| Three distinct positive coordinates | 6 | 8 | 48 |
| Exactly two equal positive coordinates | 3 | 8 | 24 |
| One zero and two distinct positive coordinates | 6 | 4 | 24 |

Thus $r_3^{\mathrm{prim}}(n)=48Q(n)+24B(n)+24Z(n)$ for $n>3$. Primitivity puts the all-equal positive triple at $n=3$, the one-zero repeated triple at $n=2$, and the two-zero triple at $n=1$. The positive counts at those three inputs are $P(1)=P(2)=0$ and $P(3)=1$. [Gauss's formula and its exceptional cases](https://link.springer.com/chapter/10.1007/978-3-030-56694-4_30) · [Proof, §1](../../A223732_A223733_A223734_first_attack_2026-12-04.md#1-primitive-orbits-and-gausss-formula)

Gauss identifies the signed count with an order class number. The class number $h(D)$ counts proper ideal classes of the imaginary quadratic order of discriminant $D$. Reduced primitive positive-definite binary quadratic forms give representatives for those classes. For $n>3$ in the class $3\bmod8$, all three coordinates are odd and $Z=0$. The signed count is $24h(-n)$, hence $h(-n)=2Q+B$. The genus number $g$ is the index of the subgroup of squares in the class group. It also counts the self-inverse classes, by applying the kernel and image formula to the squaring map. The other classes form $I=(h-g)/2$ inverse pairs, giving

$$
Q(n)=I(n)+\frac{g(n)-B(n)}{2}.
$$

The second term is a numerical deficit. The companion shows that $B=g$ when every prime divisor is $1$ or $3\bmod8$, and $B=0$ otherwise. For example, $627$ and $1419$ both have $g=B=4$. The former has class number 4 and no distinct triple, and the latter has class number 12 and four primitive distinct triples. This separated the class-group and repeated-root contributions before we chose the new targets. [SPRoUT companion, S1–S2](https://github.com/CheyLoveday/a343099/blob/2a5c97f81616d8127ba3480dd0a4132df6fc62eb/companions/sprout/SPROUT.pdf)

## Why the lift gives exactly three

For $n>3$ in residue class $3\bmod8$, the companion gives a transition for $h=h(-n)$ and $B=B(n)$. If the odd prime $p$ divides $n$, the lift multiplies $h$ by $p$ and preserves $B$. For a new odd prime $p$, it multiplies $h$ by $p-\chi_d(p)$, where $\chi_d(p)=\bigl(\frac{-d}{p}\bigr)$. It doubles $B$ for $p\equiv1,3\pmod8$ and sets $B$ to zero for $p\equiv5,7\pmod8$. The new distinct count then follows from $2Q'=h'-B'$. [SPRoUT companion, S5-Q](https://github.com/CheyLoveday/a343099/blob/2a5c97f81616d8127ba3480dd0a4132df6fc62eb/companions/sprout/SPROUT.md)

The starting order at $n=163$ has discriminant $-163$ and class number one. The primitive pair $(1,9)$ in $x^2+2y^2=163$ accounts for $B=1$. The move $T_5$ gives $4075=163\cdot5^2$ and conductor five. Since $-163\equiv2\bmod5$, its Kronecker character at $5$ is $-1$. The ring class formula multiplies the class number by $5-(-1)=6$. The prime $5$ is also outside the repeated-root support condition. It forces $B(4075)=0$. Hence $P(4075)=Q(4075)=(6-0)/2=3$. [Ring class formula, Voight, Lemma 2.13](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=5) · [SPRoUT companion, S5-Q](https://github.com/CheyLoveday/a343099/blob/2a5c97f81616d8127ba3480dd0a4132df6fc62eb/companions/sprout/SPROUT.md)

| $n$ | Order discriminant | Conductor | $h$ | $B$ | $Q$ | $P$ |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 163 | $-163$ | 1 | 1 | 1 | 0 | 1 |
| 4075 | $-4075$ | 5 | 6 | 0 | 3 | 3 |

The three sorted triples at $4075$ are $(5,9,63)$, $(23,39,45)$ and $(31,33,45)$. Scaling the old triple gives $(5,45,45)$, whose common gcd is five. In SPRoUT's square–cube form $n=s\,a^2b^3$, $s$ collects the primes of exponent one and $b$ the primes of odd exponent at least three. The two integers have coordinates $(s,a,b)=(163,1,1)$ and $(163,5,1)$. The squarefree core $d=sb$ stays at $163$, the square-root factor $f=ab$ grows from one to five, and $163$ remains a prime of exponent one. The pair illustrates why the classifier must include nonmaximal orders. [Endpoint certificates](../../A223732_A223733_A223734_first_attack_2026-12-04.md#7-endpoint-certificates)

## Why the lists are complete

To prove a maximum, we needed a bound that applies to every $n$ with $1\le P(n)\le3$. The A343099 criterion on squarefree $n>3$ in residue class $3\bmod8$ allows $h(-n)=g(n)=2^{\omega(n)-1}$ on compatible prime support. That genus number grows with the number of prime divisors. A fixed **positive** multiplicity gives a different bound, which makes a complete class-number catalogue applicable.

**1. Account for the zero coordinates.** For $n\equiv3\pmod8$, $h(-n)=2P-B\le2P$. For $n\equiv1,2,5,6\pmod8$, Gauss gives $12h(-4n)$ for the signed primitive count. Dividing the orbit identity by $12$ gives

$$
h(-4n)=4P-2B+2Z.
$$

Modulo eight, residue classes $0,4,7$ have no positive primitive triples. In classes $0,4$ all roots would be even, and in class $7$ the sum is impossible. The $3\bmod8$ argument already bounds its class number by $6$ when $P\le3$, with $h(-3)=1$ at the exceptional small input. [Gauss's formula, Voight, Theorem 30.1.3](https://link.springer.com/chapter/10.1007/978-3-030-56694-4_30)

**2. Use genus divisibility.** Suppose $Z>0$ and $n>3$. Each odd prime dividing $n$ is $1\bmod4$, and the exponent of two is at most one. In the Gaussian integers each odd prime power chooses one of its two conjugate factors. With $r$ odd primes and four Gaussian units this gives $4\cdot2^r$ ordered signed pairs. Each positive unordered pair contributes eight, so $Z=2^{r-1}$. In this case the conductor of $-4n$ is odd, and its genus field is obtained by adjoining the square roots of these $r$ distinct odd primes. This has degree $2^r$ over the imaginary quadratic field. Thus $2Z$ is the genus number and divides $h(-4n)$. Schinzel's Theorem 1 already compares the zero-coordinate count with the signed count to decide primitive positive existence. Here the same correction controls a **specified positive count**. Since $B\le P$ and $P>0$, $h(-4n)>2Z$. As a multiple of $2Z$, it is at least $4Z$. This yields

$$
Z\le2P-B,\qquad h(-4n)\le8P-4B\le8P.
$$

If $Z=0$, the orbit identity gives $h(-4n)\le4P$. For $P\le3$ the only possible positive values of $Z$ are $1,2,4$. The first two give $h\le14,16$. For $Z=4$, the identity gives $h\le20$ and the genus condition imposes $8\mid h$, hence $h\le16$. The bound is attained at $1885=5\cdot13\cdot29$, where $P=2$, $B=0$, $Z=4$ and $h(-7540)=16$. [Schinzel, Theorem 1](https://sandbox.dodona.be/en/activities/585694064/description/HGt6GNjS6Q-AFzve/media/Schinzel1958.pdf#page=33) · [Voight, Corollary 2.10](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=4) · [Derivation and boundary checks](REVIEW.md#global-bound)

**3. Enumerate the fields and all possible conductors.** Write the order discriminant as $D=\Delta f^2$, with $\Delta$ the fundamental discriminant. The ring class exact sequence gives $h(\Delta)\mid h(D)$, so $h(D)\le16$ implies $h(\Delta)\le16$. Watkins's complete classification supplies 1,225 fields of this size and the bound $|\Delta|\le34483$. In the ring class formula, each Euler factor is at least the corresponding totient factor, giving $h(\Delta)\varphi(f)\le16u$, where $u\le3$ is the unit index. In $\varphi(f)^2/f$ the only prime-power factor below one is $1/2$ for $2^1$. Thus $f\le2\varphi(f)^2\le4608$. These bounds set the search domain. The earlier idoneal census used the same field-and-conductor approach for $n=ab+ac+bc$. The three-square classifier regenerated its order data from Watkins's field bound and the ring formula. [Watkins, table on p. 23](https://magma.maths.usyd.edu.au/~watkins/papers/smallcn.pdf#page=23) · [Voight, Lemma 2.13](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=5) · [Related idoneal census](../idoneal/follow-ons/multiplicity/README.md#2-enumerate-every-admissible-conductor)

| Stage | Count | What determines coverage |
| --- | ---: | --- |
| Fundamental fields | 1,225 | Watkins's complete small-class-number classification |
| Quadratic orders | 1,933 | Complete conductor bound and exact ring class numbers |
| Candidate integers | 598 | Discriminant and residue filters, including $h\le6$ in residue $3$ |
| Qualifying inputs | 392 | Exact counts of sorted positive primitive triples |

Every input with one, two or three representations occurs among the 598 candidates. The largest candidate is $4075$. Checking the counts on that set yields the complete lists and the three maxima. The global cutoff uses the bound on $B$ supplied by $B\le P$. Exact repeated-root counts are used in the finite classifier and in the worked square lift. [Proof and candidate reconstruction](../../A223732_A223733_A223734_first_attack_2026-12-04.md#6-recovering-all-possible-n)

## What the checks establish

The round paired a mathematical reduction with separate direct enumeration and a source audit. The replay reproduced the order and candidate ledgers and all 392 complete witness sets. The direct census through one million recovered the same three lists. Alternative conductor recursion checked the order catalogue, PARI/GP checked its 1,933 class numbers, and the row counts and maxima matched Cremona's computation reported by Klaise. The class-number and conductor reductions provide coverage beyond the direct census. [Replay results](evidence/replay-02/result.json) · [Klaise, p. 19](https://warwick.ac.uk/fac/cross_fac/complexity/people/students/dtc/students2013/klaise/janis_klaise_ug_report.pdf#page=19)

The multiplicity proof uses published number theory and standalone Python enumerators. The mathematical transfer from SPRoUT consists of the orbit counts, the order-and-conductor description, and the way a symmetry contribution can be controlled by genus theory. The archived six-checker odProof assurance covers Theorem 1 of the original A343099 paper. The three multiplicity classifications have a prepared Lean candidate with the Gauss, genus, ring-class and Watkins results as explicit hypotheses. The odProof offline preview passed, and Lean execution on Modal is pending. Priority for the three classifications remains unestablished. [A343099 assurance](https://github.com/CheyLoveday/a343099/blob/d08b6888bade85b67c11fae8ef2fe8913338a747/paper/ASSURANCE.md) · [Current formal scope](odproof/README.md#selected-claims)

The companion's separate height-four witness conjecture S8 remains open. It asks for a witness for every squarefree $d>627$ with $d\equiv3\pmod8$ and prime divisors all $1$ or $3\bmod8$. A witness consists of a positive primitive pair in $d=x^2+2y^2$ and a nonzero linear combination with coprime coefficients of height at most four. An odd prime factor $\ell$ of that combination must split in $\mathbb Q(\sqrt{-d})$ and satisfy $4\ell^2<d$. The bounded census through $10^8$ covered 4,094,446 such cores with $d>3$ and left the ten known exceptions. [SPRoUT companion, S8 and finite replay](https://github.com/CheyLoveday/a343099/blob/2a5c97f81616d8127ba3480dd0a4132df6fc62eb/companions/sprout/SPROUT.pdf)
