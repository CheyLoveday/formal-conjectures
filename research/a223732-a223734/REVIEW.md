# Review of the low-multiplicity classification

4 December 2026. I reviewed the received proof and reconstructed the reduction against the published inputs. The fresh replays used separately written enumerators from the packet and a PARI/GP cross-check. External human review and priority remain open.

## Registered statements

The OEIS entries count representations with $0<a\le b\le c$ and $\gcd(a,b,c)=1$. The titles, comments and code settle the intended gcd condition in A223733 and A223734, whose formula summaries omit it. The finite controls include the repeated triple at $3$ and the triple $(6,9,26)$ at $793$, which has common gcd one and a pair with gcd three. The Lean statements use the literal cardinality of a finite set of triples with these exact conditions. [A223732 pinned record](https://raw.githubusercontent.com/oeis/oeisdata/5d3c6f683f5e0f2876df39773b7e49710c4f5f80/seq/A223/A223732.seq) · [A223733 pinned record](https://raw.githubusercontent.com/oeis/oeisdata/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A223/A223733.seq) · [A223734 pinned record](https://raw.githubusercontent.com/oeis/oeisdata/571197984aeda7b8b680fe3a1f6a43f9898cd441/seq/A223/A223734.seq)

## Global bound

Let $R,B,Z$ count the sorted primitive orbits with three distinct positive roots, exactly two equal positive roots, and a single zero, respectively. For $n>3$, their sizes in the signed ordered count are $48,24,24$. The other orbit types occur at $1,2,3$. Reduction modulo eight excludes $0,4,7$ from positive primitive counts and excludes a zero coordinate in residue $3$. Gauss then gives $h(-n)+B=2P$ in residue $3$, and $h(-4n)+2B=4P+2Z$ in residues $1,2,5,6$. The discriminants here are those of orders. [Voight, Theorem 30.1.3](https://link.springer.com/chapter/10.1007/978-3-030-56694-4_30)

If $Z>0$, primitivity in the Gaussian integers forces each odd prime power into one conjugate factor and allows at most one factor of two. If $r$ is the number of odd primes present, then $Z=2^{r-1}$ by the unit and conjugation count. The squarefree part of $n$ is $1$ or $2\bmod4$, so the conductor in $-4n=df^2$ is odd. The odd primes in the genus field have positive prime discriminants in this case. Adjoining their independent square roots over the imaginary quadratic field has degree $2^r=2Z$, including the cases of fundamental discriminant $-4$ and $-8$. Consequently $2Z$ divides $h(-4n)$. [Voight, Corollary 2.10](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=4)

When $P>0$, $4P-2B\ge2P>0$. Thus $h(-4n)>2Z$ and divisibility gives $h(-4n)\ge4Z$ if $Z>0$. For $P\le3$, this forces $Z\le6$, hence $Z\in\{1,2,4\}$. The cases $Z=0,1,2$ give $h\le12,14,16$. When $Z=4$, $h\le20$ and $8\mid h$, giving $h\le16$. The other admissible branch gives $h(-n)\le6$. The small inputs $0,1,2,3$ have counts $0,0,0,1$.

The ring class exact sequence gives $h(d)\mid h(df^2)$. Watkins's first sixteen rows count 1,225 fields and place them within $|d|\le34483$. The largest discriminant belongs to class number 15. Each conductor factor $p^{e-1}(p-\chi_d(p))$ is at least $p^{e-1}(p-1)$. Including the unit index gives $h(d)\varphi(f)\le16u(d,f)\le48$. In the prime-power product for $\varphi(f)^2/f$, odd-prime factors are at least one and the two-prime factor is at least one half. Hence $f\le2\varphi(f)^2\le4608$. Watkins and this inequality supply the finite domain independently of the observed conductor and discriminant maxima. [Watkins, table on p. 23](https://magma.maths.usyd.edu.au/~watkins/papers/smallcn.pdf#page=23) · [Voight, Lemma 2.13](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=5)

## Finite coverage and checks

The ring formula and discriminant branches produced 1,933 orders and 598 candidate integers, with largest candidate 4075. In particular, $4075=163\cdot5^2$ uses a nonmaximal order of class number 6. The reduced-form check counts both signs of the middle coefficient in the interior, with a single sign on a reduction boundary. The 16 order totals and maxima matched Klaise's table. [Voight, Proposition 2.4](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=3) · [Klaise, p. 19](https://warwick.ac.uk/fac/cross_fac/complexity/people/students/dtc/students2013/klaise/janis_klaise_ug_report.pdf#page=19)

| Check | Observed result |
| --- | --- |
| Exact classifier | 1,225 fields, 1,933 orders, 598 candidates and all three complete lists reproduced |
| Separate conductor recursion | Same order catalogue and class numbers |
| Direct census through 1,000,000 | Same lists of 60, 147 and 185 integers |
| Literal witness checker | All 392 witness sets verified. Four corruptions rejected and a valid reordering accepted |
| PARI/GP 2.17.3 | All 1,933 negative-order `qfbclassno` values matched |
| Lean data model in Python | All positive conductors with $\varphi(f)\le48$ found through 4608. Every bounded triple count through 4075 matched direct enumeration |

I found no gap in the reduction or finite coverage for the three positive multiplicities under review. The conclusion follows from the cited results and exact computation. The prepared Lean statement takes the published results in their numerical formulations as explicit hypotheses. [Replay evidence](evidence/replay-02/result.json) · [Lean data model](evidence/lean-data-check.json) · [Lean hypotheses](odproof/candidate/A22373x/ClassicalInputs.lean)

## Endpoint certificates

The replay verifies the complete positive primitive triple set at each maximum.

| Sequence | Maximum | Complete set of sorted triples |
| --- | ---: | --- |
| A223732 | 793 | $(6,9,26)$ |
| A223733 | 1885 | $(12,29,30)$, $(16,27,30)$ |
| A223734 | 4075 | $(5,9,63)$, $(23,39,45)$, $(31,33,45)$ |

The triple at 793 has common gcd one even though the first two coordinates share a factor of three. At 4075 the conductor-five order provides the class number for the endpoint. The candidate ledger and complete witness sets for all 392 qualifying inputs are in the [received archive](intake/A223732_A223733_A223734_first_attack_2026-12-04.zip). The [replay](README.md#intake-and-replay) extracts a work copy and verifies those witness sets again.
