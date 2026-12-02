# Kani's idoneal-valued forms

**Result.** In ranks 1, 2 and 3, Kani's Problem 47 has respectively **65, 28 and 14** integral equivalence classes. The lists in ranks 2 and 3 below include forms of nontrivial content. There is an effective finite search in each fixed higher rank. Forms satisfying the condition occur in arbitrarily high ranks.

The target is Definition 46 and Problem 47 in the journal version of Kani's paper. For a positive definite integral polynomial $q$ in $r$ variables, require that every value $q(v)\le |\Delta(q)|$ at a primitive integer vector belong to Euler's set $E$. A vector is primitive if its coordinates have gcd 1. Equivalence allows any integral basis change of determinant $\pm1$. Kani also classifies 15 **special** binary forms, which satisfy stronger conditions. The results here use the ordinary condition. Write $q(x)=x^tGx$ and $H=2G$. Watson's convention gives $|\Delta|=\det H$ in even rank and $|\Delta|=\det H/2$ in odd rank. [Journal text, pp. 219–221](https://www.labmath.uqam.ca/~annales/volumes/35-2/PDF/197-227.pdf#page=23) · [Watson, I.2, equation (7)](https://assets.cambridge.org/97805210/91817/excerpt/9780521091817_excerpt.pdf#page=5) · [Published classification of special forms](https://doi.org/10.1016/j.jnt.2013.12.006)

Euler completeness supplies the set $E$ in all ranks. Ranks two and three also admit a proof using the classical bound of two possible extras and the established list through 10,000, as shown below. All calculations use exact integers. A search of the primary literature and problem indexes found the published 15 special binary forms. The priority of the ordinary classifications and independent expert review remain open. [Source review](REVIEW.md#prior-results-on-ordinary-idoneal-valued-forms) · [Euler completeness theorem](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/IdonealUnconditional.lean#L15)

## Ranks one and two

1. In rank one $q(x)=ax^2$, the only primitive inputs are $\pm1$, and $|\Delta|=a$. This recovers exactly the 65 values of $a$.
2. In rank two use the Gauss-reduced representative $(a,b,c)$ of $ax^2+bxy+cy^2$ with $0\le b\le a\le c$. Proper reduction with its usual boundary convention gives this unique representative after identifying a form with its reflection $b\mapsto-b$. Dividing out its content gives the same statement for imprimitive coefficients. Since $D=4ac-b^2\ge3ac$, the primitive axis values $a,c$ must belong to $E$. Thus all candidates arise from pairs $a,c\in E$ and $0\le b\le a$.
3. For each candidate, the identities $4a q=(2ax+by)^2+D y^2$ and $4c q=(2cy+bx)^2+D x^2$ show that every vector of value at most $D$ has $x^2\le4c$ and $y^2\le4a$. Test all primitive vectors in the box, using simultaneous negation to take $y\ge0$. For $y=0$ the only primitive value is $a$.
4. Exactly 28 of the 150,652 candidates pass, including 13 forms of coefficient gcd 1. The table specifies the complete list by giving the possible $c$ at each $(a,b)$. Under proper equivalence alone there are 29 classes. The sole interior representative with $0<b<a<c$ is $(2,1,3)$, whose reflection gives the extra proper class. [Enumerator](binary_forms.py)

| $a$ | $b$ | $c$ |
|---:|---:|---|
| 1 | 0 | 1, 2, 3, 4, 6, 12 |
| 1 | 1 | 1, 2, 4 |
| 2 | 0 | 2, 4, 10 |
| 2 | 1 | 2, 3 |
| 2 | 2 | 2, 3, 6, 18 |
| 3 | 0 | 3 |
| 3 | 3 | 3, 4, 6, 12 |
| 4 | 0 | 6 |
| 4 | 4 | 4 |
| 6 | 0 | 6 |
| 6 | 6 | 6 |
| 10 | 10 | 10 |

## Rank three

**1. Every class has a representative in the search.** Equip $L=\mathbb Z^3$ with squared norm $q$. Choose shortest vectors $v_1,v_2,v_3$ successively outside the real span of earlier choices. Their squared lengths $a\le b\le c$ are the squared successive minima. Indeed at the $i$th successive minimum there exist $i$ independent vectors of that length or less, one outside the previous span. Write $C$ for the covolume of $L$. Minkowski's second theorem for the unit ball gives $(4\pi/3)\sqrt{abc}\le 8C$. Hadamard bounds the covolume of the three chosen vectors by $\sqrt{abc}$, so their index in $L$ is at most $6/\pi<2$. They are an integral basis. [Minkowski's second theorem for ellipsoids](https://www.math.leidenuniv.nl/~evertse/dio12-2.pdf#page=13)

**2. Bound the coefficients.** In this basis write

$$
q=ax^2+by^2+cz^2+ryz+sxz+txy.
$$

We have $D=|\Delta|=4C^2\ge\pi^2 abc/9>abc$. Each diagonal coefficient is therefore a primitive value at most $D$ and belongs to $E$. Replacing $v_j$ by $v_j\pm v_i$ for $i<j$ cannot shorten it by the greedy choice. This gives $|t|,|s|\le a$ and $|r|\le b$. Independent sign changes give $s,t\ge0$, with either sign permitted for $r$. If $ab\ge3$, all six values on pairs $v_i\pm v_j$ are at most $3c\le abc<D$ and belong to $E$. For $ab<3$ the code skips this pruning. Every enumerated matrix with $D>abc$ is positive definite by its leading principal minors.

**3. Test the primitive vectors, then identify equivalent survivors.** In these coordinates $D=4abc+rst-ar^2-bs^2-ct^2$. Cauchy–Schwarz for $G$ gives $x_i^2\le (G^{-1})_{ii}q(x)$. Hence for $q(x)\le D$ the squared coordinate bounds are $4bc-r^2$, $4ac-s^2$ and $4ab-t^2$. The search checks the defining predicate on this entire box. To test whether a source form represents the same class as a target, enumerate vectors of the three prescribed diagonal norms in the source, using the same bounds scaled by each norm divided by $D$. Accept a triple of columns exactly when its determinant is $\pm1$ and all three pairings are the prescribed ones. Necessity and sufficiency follow by writing the target as the source in the new basis.

**4. Classification.** Of 47,117 candidates, 48 pass, forming the following 14 equivalence classes. All 14 happen to have coefficient gcd 1. Each tuple has order $(a,b,c,r,s,t)$. [Enumerator and exact isometry test](ternary_forms.py)

```text
(1,1,1,-1,0,0)  (1,1,1,-1,0,1)  (1,1,1, 0,0,0)
(1,1,2,-1,0,0)  (1,1,2,-1,0,1)  (1,1,2,-1,1,0)
(1,1,2, 0,0,0)  (1,1,2, 0,0,1)
(1,1,3,-1,0,1)  (1,1,3,-1,1,0)  (1,1,3, 0,0,1)
(1,1,4,-1,0,1)  (1,1,6, 0,0,1)  (1,2,2,-2,0,1)
```

## Every fixed rank admits a finite classification algorithm

Let $r\ge3$. Use greedy vectors of squared lengths $a_1\le\dots\le a_r$, unit-ball volume $V_r$ and $C=\sqrt{\det G}$. Put $c_r=4^{\lfloor r/2\rfloor}$ and $\kappa_r=c_r(V_r/2^r)^2$. Minkowski's theorem gives $|\Delta|=c_r C^2\ge\kappa_r\prod_i a_i$. The greedy vectors generate a sublattice $M$ of index at most $2^r/V_r$ by Hadamard.

1. In the saturated plane $P=L\cap\operatorname{span}(v_1,v_2)$ the first two vectors still realize its successive minima. Applying the same index argument in dimension two shows that they generate $P$, since $4/\pi<2$. Hence $v_2+jv_1$ is primitive in $L$ for every integer $j$.
2. Choose signs so $t=2(v_1,v_2)\ge0$. The greedy inequality gives $t\le a_1$. For $0\le j\le65$ the 66 integers $a_2+jt+j^2a_1$ strictly increase and are at most $a_2+4290a_1\le4291a_2$. Since $E$ has only 65 members, idoneal-valuedness forces $|\Delta|<4291a_2$.
3. Dividing the two discriminant bounds by $a_2$ and using all other integral minima $\ge1$ gives $a_r<4291/\kappa_r$. All Gram entries in the greedy frame are bounded by Cauchy–Schwarz and lie in $\tfrac12\mathbb Z$. Enumerate these finitely many matrices for $M$. For each possible index $m\le2^r/V_r$, enumerate subgroups of $(\tfrac1m M)/M$ of order $m$ to recover all integral candidate overlattices. Evaluate primitive vectors through their individual discriminant cutoff and quotient by integral isometry. The real bounds can be enlarged to rational bounds using $V_r=\pi^{r/2}/\Gamma(1+r/2)$ and $\pi>3$.

This argument proves finiteness separately for each fixed rank. As a check on extending it to a rank cutoff, take $Q(v)=(v,v)/2$ on a direct sum of $k$ copies of the positive even unimodular lattice $E_8$. The integral Hessian has determinant 1, so $|\Delta|=1$ in rank $8k$. Every positive value at most the cutoff is 1 and belongs to $E$. Rank four is the next explicit enumeration. In rank four the index bound is $32/\pi^2<4$, so sublattice indices 2 and 3 have to be covered along with index 1.

## An alternative proof from the classical bound

Kani's Corollary 23(a) allows at most two idoneal numbers above 1848. Suppose the largest basis value $c$ in the binary or ternary reduction exceeds 1848. Choose signs so $u=2(v_1,v_{\rm last})$ lies in $[0,a]$. The primitive vectors $v_{\rm last}+jv_1$ for $j=0,1,2$ give three strictly increasing values between $c$ and $c+6a$. In rank two, $D\ge3ac\ge c+6a$. In rank three, $D\ge\pi^2abc/9>(17/16)ac\ge c+6a$ since $c\ge96$. Hence all three would have to be idoneal above 1848. This contradicts the classical bound. [Kani, Corollary 23](https://www.labmath.uqam.ca/~annales/volumes/35-2/PDF/197-227.pdf#page=12)

It follows that every diagonal value is at most 1848. The ternary pair pruning tests values at most $3c\le5544$. Every remaining rejected candidate has a primitive obstruction of value at most 10,000 by the second enumeration below. The accepted candidates take only members of the known list on the full required ellipsoid. Thus the two classifications can also be deduced without the unbounded Euler theorem. [Lean classification through 10,000](../../EulerList.lean)

## Controls and reproduction

From this directory run the first two commands with Python 3.9+ and the third with PARI/GP on the path.

```sh
python3 -B binary_forms.py
python3 -B ternary_forms.py
python3 -B check_pari.py
```

A second search used a fixed coordinate cube and direct substitution on the same coefficient domains. Every rejected binary matrix has a primitive obstruction of coordinate radius at most 5. The counts by least radius 1 through 5 are 149643, 901, 73, 4, 3. In rank three, radii 1 through 4 give 42891, 4157, 19, 2 exclusions. The survivors coincide with the exhaustive ellipsoid search in both ranks.

PARI/GP 2.17.3 ran 216 checks. Its Fincke–Pohst enumeration confirmed all 28 binary and all 48 ternary survivors. Its integral isometry routine distinguished all 91 pairs of ternary representatives and assigned each survivor to exactly one representative. These checks take the candidates from the Python code. The proof of their exhaustiveness is above. [Cross-check](check_pari.py)

Two nearby false variants have small controls. The accepted binary form $x^2+12y^2$ takes the non-idoneal value 36 at $(-6,0)$, whose coordinates have gcd 6. For the rejected ternary form $(1,1,3,-1,0,0)$, the primitive vector $(0,1,2)$ has value 11 exactly equal to $D$ and all smaller primitive values are idoneal. Thus discarding the endpoint changes the classification.

## Transfers to published classification problems

- Brandhorst–Sonel–Veniani's **integral bilinear lattice** classification now has exactly 577 idoneal genera. Their Remark 1.2 identifies the rank-two genus with $[1]\oplus[n]$ for $n\in E$. The proof is that a norm-one vector splits off integrally and the rank-one complement is determined by its determinant. Addendum 1.6 settles every rank above two. The rank counts from 1 through 13 are $1,65,110,122,107,76,47,24,13,6,4,1,1$. Their Theorem 3.16, Algorithm 4 starts from the rank $12-\lambda$ idoneal genera. Euler completeness therefore removes the rank-ten exception from Addendum 1.11 and yields exactly 550 co-idoneal lattices across all ranks. These are totals for genera and lattices, respectively. [BSV, Table 1 and §§1, 3.5](https://arxiv.org/pdf/2003.08914) · [Published data](https://doi.org/10.5281/zenodo.10617125)
- For Kani's **Problem 45** in the polynomial-form convention, a norm-one vector need not split off integrally for the associated half-integral pairing. The binary form $x^2+xy+y^2$ has a singleton genus, represents 1 and has discriminant $-3$. Its middle coefficient cannot be removed over $\mathbb Z$ to produce a diagonal form of the same discriminant, since diagonal discriminants are multiples of 4. Kani’s equation (5.1) says that a binary form representing 1 is equivalent to the principal form of its discriminant. Thus his solutions in rank two are exactly the principal forms whose genera are singletons, one per negative order discriminant with class-group exponent dividing two. Aiken et al. give 13 discriminants of exponent one and 88 of exponent two, hence **101** under their no-Siegel-zero hypothesis. This is the binary count for the full polynomial convention. [Aiken et al., Theorem 1.3 and Tables A.1–2](https://arxiv.org/pdf/2605.26020) · [Kani, §5 and Problem 45](https://www.labmath.uqam.ca/~annales/volumes/35-2/PDF/197-227.pdf#page=24)
- Kani's 2014 Theorem 1 settles the no-genus-two-curve condition on $E_1\times E_2$ when $\mathrm{Hom}(E_1,E_2)=\mathbb Z h\ne0$ over an algebraically closed field. Its exceptional degrees are 1 and the even idoneal numbers indivisible by 8. Intersecting the 65-element set with that condition eliminates the extra possible degree and gives exactly $1,2,4,6,10,12,18,22,28,30,42,58,60,70,78,102,130,190,210,330,462$. Kani had already identified this consequence conditional on Euler completeness. [Kani, Theorem 1](https://www.queensu.ca/academia/kani/sites/acadkaniwww/files/uploaded_files/Papers/jacisom2r.pdf#page=1)
