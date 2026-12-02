# Orders with class-group exponent seven

**Subsequent result, 2 December 2026.** The full trace sieves now exclude every further fundamental discriminant of exact exponent six or seven under the stated RH inputs. Together with Theorem 1.3 this completes the two order tables under ERH. [Field proofs and computation](../snakemath/README.md)

**Exactly seven nonmaximal imaginary quadratic orders have Picard group of exponent seven.** Their discriminants are

$$
-284,\quad -343,\quad -604,\quad -892,\quad -1372,\quad -1852,\quad -1948.
$$

Each Picard group is cyclic of order seven. Aiken, Ross, Shvydkoy and Xue already list these seven among the 40 entries of Table A.7. The result here proves completeness of the nonmaximal part by a finite reduction independent of GRH and of the unsettled maximal-order classification. [Table A.7 and Theorem 1.3](https://arxiv.org/pdf/2605.26020) · [Finite checker](check_orders.py) · [Independent argument and PARI check](../oeis/INDEPENDENT_REVIEW.md)

## 1. Restrict the conductor

Write the discriminant as $df^2$, where $d$ is fundamental and $f>1$. Extension of invertible ideals maps $G_f=\mathrm{Pic}(\mathcal O_f)$ onto $G_1$. The kernel has cardinality

$$
\frac1u\prod_{p^a\parallel f}p^{a-1}(p-\chi_d(p)),\qquad
u=[\mathcal O_1^\times:\mathcal O_f^\times],
$$

where $\chi_d$ is the Kronecker character. Its description by residue classes is $(\mathcal O_1/f\mathcal O_1)^\times$ modulo scalar units and images of global units. Here $u=3$ for $d=-3$, $u=2$ for $d=-4$, and $u=1$ otherwise. Genus theory gives $|G_1[2]|=2^{\omega(|d|)-1}$. Since $G_f$ has exponent seven, it and every quotient have order a power of seven. [Voight, Corollary 2.12, Lemma 2.13 and Appendix A](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf)

1. For $d<-4$, each local kernel size is a power of seven. An unramified odd $p$ contributes an even factor. A ramified odd $p$ contributes $p^a$, so $p=7$. Odd $h(d)$ forces just one prime divisor of $d$. If seven ramifies, this gives $d=-7$.
2. An exponent of two or more at the prime two contributes an even factor. At valuation one, a ramified two contributes 2 and an inert two contributes 3. Thus two may occur only once and must split.
3. For $d=-7$, conductor divisible by 49 is impossible. Extension onto conductor 49 is surjective. Its kernel over the maximal order contains the class of $1+\sqrt{-7}$, a unit modulo 49 since it has norm 8. The coefficient of $\sqrt{-7}$ in its seventh power is $7-245+1029-343=448$, nonzero modulo 49. Thus this power is nonscalar modulo 49. The only global units are $\pm1$. This contradicts exponent dividing seven. This also follows from the cyclic local kernel at ramified primes at least five.
4. For $d=-3$, any unramified odd prime in $f$ gives an even factor surviving division by three. For conductors supported on two and three the class number has only these prime factors. For $d=-4$, every odd prime $p$ has $4\mid p-\chi_{-4}(p)$, so the order is even after division by two. A power-of-two conductor gives a power-of-two class number. Both special fields have class number one and yield no case.

Consequently an odd prime in the conductor gives precisely the candidates $(d,f)=(-7,7),(-7,14)$. Both give class number seven. Otherwise $f=2$ and two splits.

## 2. Finish the split-two case

When $f=2$ and two splits, the extension map is an isomorphism by its kernel size. Take one prime ideal $P$ above two. Then $P^7=(\alpha)$, with $\alpha$ of norm $2^7=128$. Since this is not a rational square, $\alpha$ is nonrational. Write $\alpha=(s+t\sqrt d)/2$ with $s,t$ integers, $t\ne0$. It follows that $512=s^2+|d|t^2\ge|d|$. The conditions that two splits and $h(d)$ is odd give $d=-p$ with $p\equiv7\pmod8$ prime.

For these 26 primes, compute the class number of $4d$ by counting primitive reduced positive forms $[A,B,C]$, with $|B|\le A\le C$, $B\ge0$ on the identified boundaries, and $A\le\sqrt{|4d|/3}$. No candidate has class number divisible by 49. Exactly $p=71,151,223,463,487$ give class number seven. The two ramified-seven conductors supply the other two discriminants. The checker tests the boundary sign convention, ordinary class numbers 1, 9 and 21, and the possible higher seven-rank branch. [Cox, Chapters 2 and 7](https://www.math.utoronto.ca/~ila/Cox-Primes_of_the_form_x2%2Bny2.pdf)

## 3. Where the fundamental problem remains

If $d$ is a fundamental discriminant with class-group exponent $e$ and $q$ splits, $P^e=(\alpha)$ for a prime $P$ above $q$. The ideal of any rational integer has equal valuations at the two primes above $q$. Thus $\alpha$ is nonrational, also when $e$ is even. Its norm is $q^e$, whence $|d|\le4q^e$.

Yu's preprint gives $q<(6/5)\log^2 |d|$ outside six stated exceptions, assuming RH for zeta and the primitive quadratic Dirichlet functions. For $e=7$ the field has odd class number. Outside the small even fundamental prime discriminants, $d=-p$ with $p\equiv3\pmod4$. The character is $(\cdot/p)$ by quadratic reciprocity, including the prime two. Yu's Theorem 1 therefore gives the stronger $q<\log^2 p$ for $p\notin\{3,5,163\}$. All exceptional discriminants lie below the published computer search. The required zero-on-the-line statements are among the statements in the external Lean RH project. This deduction uses Yu's preprint and that project as sources. Their complete proofs have not been independently replayed here. [Yu, Theorems 1 and 5](https://zenodo.org/records/24658307) · [External RH statements](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab/src/Statements.lean)

| Exact exponent | Published field search covers | Upper endpoint in Aiken et al. | Upper endpoint from Yu |
|---|---:|---:|---:|
| 6 | $3.1\cdot10^{20}$ | $2.5\cdot10^{25}$ | $2.5\cdot10^{21}$ |
| 7 | $3.1\cdot10^{20}$ | $3.9\cdot10^{30}$ | $2.2\cdot10^{25}$ |

For $e=6,7$ put $c=6/5,1$ respectively. The function $x/(\log x)^{2e}$ is increasing for $\log x>2e$. At the proposed upper endpoints $X$, positive rational Taylor sums prove $\log X<49.3,58.4$ respectively and $4(c\log^2 X)^e<X$. Thus **only the open interval between the published search endpoint and the new upper endpoint** requires further exclusion. Elsenhans, Klüners and Nicolae supply the lower search coverage, which is stronger here than the ordinary field class-number tables. In addition any further exponent-seven field would have Picard group $(\mathbb Z/7)^r$ with $r\ge4$, since Kimura's complete $h\le2000$ table lies below the published search and $7^3=343$. A new field would therefore have prime absolute discriminant and class number at least 2401. [Original search](https://arxiv.org/abs/1803.02056) · [Kimura, v2](https://arxiv.org/abs/2610.21511v2) · [Arithmetic of both endpoints](check_orders.py)

The local prime obstruction is explicit. At the lower endpoint $L=3.1\cdot 10^{20}$, $4\ell^6<L$ for every prime $\ell\le2063$ and $4\ell^7<L$ for every prime $\ell\le691$. Thus an exponent-six survivor has no split prime among the first 311 primes. For exponent seven all of the first 125 primes are unramified and must be inert. In particular $p\equiv3\pmod8$ and $(\ell/p)=-1$ for each of the 124 odd primes up to 691. These congruences are simultaneous necessary conditions. Elimination of every admissible discriminant in the interval still requires a proof.

The zero-free input also strengthens the rank condition. Lemma 3 of Elsenhans, Klüners and Nicolae applies when the real interval $[1-1/(4\log|d|),1)$ is zero-free. It gives $h(d)>0.655\sqrt{|d|}/(\pi e\log|d|)$. The ratio $\sqrt{x}/\log x$ increases for $x>e^2$. At $L$ we may use $\sqrt L>17\cdot10^9$, $\log L<48$, $\pi<4$ and $e<3$, which already give $h(d)>19\cdot10^6>7^8$. This elementary estimate already forces seven-rank at least nine. The sharper explicit class-number bounds of Lamzouri, Li and Soundararajan give **$11\le r\le15$** under GRH. [Derivation and exact source hypotheses](../kani/REVIEW.md). [EKN, Lemmas 1 and 3](https://arxiv.org/html/1803.02056)

## 4. Two published tables with an exceptional case

The same external zero-free theorem supplies the no-Siegel-zero input in Aiken et al., Theorem 1.3(2). Its exponent-two and exponent-four tables then have the completeness stated there. Two direct consequences illustrate the distinction between a transferred result and the new nonmaximal proof above.

- There are exactly **37** discriminants for which every CM point lies on the boundary in Theorem 1.2. Filter Tables A.1 and A.2 by odd $D$ or $D=-4$. The four class-group types contribute 9, 14, 10 and 4.
- For Voight's quadratic orders of type dividing $(2,\ldots,2,4)$ there are exactly **226 fundamental and 199 nonfundamental** discriminants. Take types with at most one $C_4$ factor in the complete Tables A.1, A.2 and A.4. The 425 discriminants were already listed in Voight's finite work. His theorem on pairs of forms representing almost the same primes was already proved in that paper. We checked the two counts from the authors' published group-type data, testing the fundamental-discriminant criterion on each integer.

[CM tables](https://github.com/erick-ross/research-data/tree/119301b8bcae42a891062d4877b77b6dbc8e820f/class-groups-small-exp) · [CM theorem](https://arxiv.org/abs/2605.26020) · [Voight, proof of Proposition 5.1 and Theorem 8.6](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf) · [External Dirichlet theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Main.lean)

Run from the repository root with `python3 -B research/idoneal/follow-ons/orders/check_orders.py`. To reproduce the two published table counts, add `--tables /path/to/class-groups-small-exp` using the pinned CM table directory linked above.
