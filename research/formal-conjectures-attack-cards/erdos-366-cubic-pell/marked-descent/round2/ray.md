# A joint cubic-field obstruction

Take $6h^3-1=23b^3t^2$, $6\mid h$, $b$ squarefree and $23\nmid bt$. Write $t=cw^3$ with $c$ cube-free. The [basic tests](argument.md) require $(c,138)=1$, $c\equiv\pm4\bmod 9$ and a cube root of 6 modulo every prime of $c$. We obtain a second test with **no height or coefficient cutoff**.

Put $K=\mathbb Q(a)$, $a^3=6$. Its ring of integers is $\mathbb Z[a]$, its class number is one and its fundamental unit up to inversion and sign is $\epsilon=1-6a+3a^2$. [Certified PARI check](ray_generators.gp) · [Field and generator data](ray_generators.jsonl). Its units reduce modulo 3 to the scalars $\{\pm1\}$. Normalize the constant coefficient to one, then label generators by
$$
1+sa+ta^2\longmapsto (s,t+s^2)\in\mathbb F_3^2 .
$$
The letters in this finite ring are local variables. Since $a^3=0$ modulo 3, multiplication adds both coordinates. These labels describe the ray class group of finite modulus $3\mathcal O_K$. Every ideal prime to 3 has a generator, changing generator changes its residue only by a scalar, and each normalized residue occurs. A generator $u+va+wa^2$ with $u\equiv1\bmod3$ has norm
$$
u^3+6v^3+36w^3-18uvw\equiv1+6v\pmod9.
$$
Thus the first coordinate is fixed by the norm up to sign.

Use also the **other prime above 23**. The polynomial factors as $(X-8)(X^2+8X+18)$ modulo 23. In the quadratic residue field $\mathbb F_{529}$ let $A$ be the image of $a$ and $\omega=3A$, of exact order three. For a generator $g$ prime to this quadratic ideal, give it third coordinate $z$ when $g(A)^{176}=\omega^z$. This is additive on products. The check gives $\epsilon(A)^{176}=1$, so the coordinate is independent of the generator. Rational units here have value zero. By CRT the three coordinates together give a surjective character map onto $\mathbb F_3^3$ on ideals prime to the two moduli, factoring through their ray class group.

For $p\nmid6$ let $V_p$ contain the three-coordinate labels of its degree-one primes. Since $6h^3\equiv1\bmod23$ we have $h\equiv3\bmod23$. The element $ha-1$ has label $(0,0,1)$, since $(3A-1)^{176}=\omega$. For every prime in its norm the only prime ideal occurring is the one with $a\equiv h^{-1}\bmod p$. Its residue degree is one. Its exponent equals the rational depth. The factor $(bw^2)^3$ of the norm contributes zero to the sum. Thus
$$
\boxed{\quad (0,0,1)\in V_{23}+\sum_{p\mid c} 2v_p(c)V_p.\quad}
$$
A multiple here means scalar multiplication of one choice of label. The necessary condition can still allow choices not realized by a common $h$. At 23 the generator $-5-a+2a^2$ gives $(2,0,0)$. At 5 the generator $a-1$ gives first two coordinates $(2,1)$. Thus $c=5$ passes the basic tests but fails already modulo 3. At $c=59$ only the third coordinate fails. At $c=49$ both tests pass.

We computed the [modulo-three ray classes](ray.gp) and independently [reduced explicit generators](ray_generators.gp). Both give 271 failures and 294 survivors on 565 inputs. The [joint test](ray_3_23.gp) leaves 116. The [finite image computation](distribution.py) checks the span and proportions below.

## Exact loss on prime coefficients

Among prime coefficients passing the basic tests, the joint test removes a proportion tending to **$68/81$**. This concerns the population of coefficients. It gives no such proportion of actual solutions.

Use [ray class reciprocity](https://math.mit.edu/classes/18.785/2016fa/LectureNotes21.pdf#page=9) and [Chebotarev](https://math.mit.edu/classes/18.785/2021fa/LectureNotes28.pdf#page=8). Let $E=K(\zeta_3)$ be the splitting field of $X^3-6$, with group $S_3$. Let $R/K$ denote the abelian extension of degree 27 cut out by our three coordinates, with Frobenius corresponding to the generator convention above. For prime $c=p$ the test asks whether $(2,0,2)$ occurs in $V_p$.

* When $p\equiv5\bmod9$ there is one linear prime. The odd-degree extension $R/K$ and the quadratic extension $E/K$ are disjoint over $K$. Degree-one primes of $K$ thus have equidistributed labels independent of the sign of $p$ modulo 3. Prime ideals of higher residue degree contribute negligibly to a norm count. At the negative sign there is just one such prime per rational prime. Fixing first coordinate 2 selects $5\bmod9$. This case has density $1/6$ among all primes and exactly $1/9$ of the case survives in the limit.
* When $p\equiv4\bmod9$, a linear prime requires complete splitting in $E$. Take the compositum over $E$ of all three conjugates of $R$. Its group over $E$ injects by restriction into three copies of the label group. The three first coordinates agree, and the three pairs of remaining coordinates sum to zero. To see this, check Frobenius at degree-one primes of $E$. The corresponding three primes in $K$ multiply to $(p)$, of label zero, and the norm fixes the first coordinate. Every element over $E$ occurs this way by Chebotarev, since the group is abelian and degree-one primes suffice.

In the split case the image is the entire five-dimensional space
$$
(x,v_1,v_2,v_3),\qquad v_i\in\mathbb F_3^2,\qquad v_1+v_2+v_3=0 .
$$
Conjugation over $\mathbb Q$ permutes the three labels by $S_3$, since the embeddings use their transported copies of $a$ and each ray field is abelian over its own cubic field. The records at 181 and 499 in [the exact data](ray_3_23.jsonl) have respectively
$$
((1,1),(0,1),(2,1)),\qquad ((2,1),(2,2),(2,0))
$$
as their lists of $v_i$. Subtract a transposition of each element from itself. This supplies differences supported on two positions, separately for each coordinate of $v_i$. All their permutations span the full four-dimensional kernel of $x$. At 7 the first coordinate is nonzero. This proves the image assertion.

Condition on $x=2$. The two free vectors give 81 equally weighted ordered triples. Of these, $3\cdot9-3+1=25$ contain the target $(0,2)$ by inclusion-exclusion. Counting primes of $E$ gives the same proportion among split rational primes, since the test is permutation invariant and each contributes six degree-one primes. The split progression has density $1/18$. Combining both cases gives basic density $1/6+1/18=2/9$ and survivor density $(1/6)(1/9)+(1/18)(25/81)=26/729$. The surviving fraction is $13/81$.

## Where the test loses force

A zero-sum triple of vectors is either constant or an affine line of three points, since for two different points the third is determined. Each of the four possible directions occurs for 18 of the 81 triples, from three parallel lines with six orderings each. Thus for each direction the rational primes giving that direction have density $(1/6)(18/81)=1/27$ without fixing $x$. If $c$ has two primes giving different directions, their contributions fill the whole plane because $2v_p(c)$ is nonzero modulo three. The first coordinate condition follows from $23c^2\equiv-1\bmod9$. Such a coefficient automatically passes the joint test once the basic tests hold.

A rejected coefficient must therefore avoid at least three direction sets as well as the density-$1/3$ set where 6 has no cube root. These sets are disjoint. There are four choices for the allowed direction. The ordinary integer sieve of [the counting argument](estimate.md) bounds the total number of these additional rejections up to $Z$ by $O(Z/(\log(2Z))^{4/9})$. This last bound concerns only rejections among inputs that passed the basic tests.
