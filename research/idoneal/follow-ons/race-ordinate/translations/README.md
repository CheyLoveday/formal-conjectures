# Removing frequencies before looking for an extreme ordinate

Let $\Lambda^+$ be the distinct positive beta-zero ordinates, $\Gamma=\sum_{\gamma\in\Lambda^+}\mathbb Z\gamma$, $V=\mathbb Q\Gamma$ and $G=\widehat\Gamma$, with normalized Haar measure $m$. Write $\Lambda=\pm\Lambda^+$. The explicit formula gives the normalized ordinary race the limiting law of

$$
F(g)=1+\sum_{\gamma\in\Lambda}c_\gamma g(\gamma),\qquad c_\gamma=\frac{m_\gamma}{1/2+i\gamma},
$$

in Haar $L^2$. In particular every displayed coefficient is nonzero. A proof that $m(F=0)=0$ gives existence of the ordinary strict-sign logarithmic density by weak convergence. The arithmetic application uses the previously stated Dirichlet GRH and explicit-formula inputs. The two propositions below concern this Fourier representation, and apply with any nonzero conjugate-paired square-summable coefficients. [Analytic input](https://arxiv.org/pdf/1210.6946v2) · [Pinned previous argument](../inputs/round2.zip)

## 1. Removing a bounded initial segment over the integers

**Proposition.** Write $H_T=\sum_{\gamma>T}\mathbb Z\gamma$, with the sum over positive ordinates. For every level $u$,

$$
m(F=u)\le \frac1{[\Gamma:H_T]},
$$

with the right side zero for infinite index. Consequently unbounded tail indices suffice to settle the race. Conversely an atom of mass $p>0$ would force all the groups $H_T$ eventually to equal a single subgroup $H$ of finite index $d\le 1/p$. For every ordinate $v$, $dv$ would then have integer representations using arbitrarily distant, mutually disjoint finite blocks of ordinates.

1. **Pass to translations.** The annihilator $K_T=\{h\in G:h|_{H_T}=1\}$ is the dual of $\Gamma/H_T$. It has the same cardinality when the index is finite and contains arbitrarily large finite subsets when the index is infinite. Indeed discrete abelian groups have point-separating characters, by character extension to the circle. A finite dual identifies its double dual with a finite group of the same size.
2. **Distinguish two translates.** For distinct $h,k\in K_T$, the $L^2$ difference $F(gh)-F(gk)$ is a trigonometric polynomial supported on the signed ordinates below or equal to $T$. It is nonzero because the ordinates generate $\Gamma$ and their coefficients are nonzero. A nonzero such polynomial vanishes on a Haar-null set. Its frequencies generate a finitely generated free abelian subgroup. Restriction to that subgroup sends Haar measure to Haar measure on its dual torus, by extension of characters. The Laurent polynomial there has a null zero set by the one-variable root bound and induction with Fubini.
3. **Pack the level sets.** For any $k$ distinct elements of $K_T$ the corresponding translates of $\{F=u\}$ have pairwise null intersections. Thus $kp\le1$. Taking successively larger subsets gives the index bound. The $H_T$ decrease. A strict inclusion between finite-index groups increases the index by an integer factor of at least two, so bounded indices stabilize. The finite quotient $\Gamma/H$ has order $d$ and $d\Gamma\subset H$. Successively choose each new cutoff beyond the finite support of the preceding representation. This proves the disjoint-block assertion.

In particular the existence of even one ordinate whose classes have unbounded order modulo the tails would suffice. Finite-index quotients can detect distinctions between ordinates on the same rational line, for which a rational-span test sees nothing. The [annular argument](../arithmetic/README.md) also constrains the upper endpoint of the representing blocks.

## 2. A single extreme after deleting rational subspaces

**Proposition.** Choose finitely many rational vector subspaces $W_1,\ldots,W_r\subset V$, where $r\ge0$. Delete the ordinates in their union from $\Lambda$ to form $S$. Suppose $S$ contains $v$ outside the rational convex hull of $S\setminus\{v\}$. Then the whole law of $F$ is atom-free.

1. **Keep a level set under small translations.** Assume $E=\{F=u\}$ has measure $p>0$. Translation is continuous in $L^1(G)$, by density of continuous functions. For any fixed $r\ge1$, if $h_1,\ldots,h_r$ are sufficiently close to the identity then all $2^r$ translates by products $h_1^{e_1}\cdots h_r^{e_r}$, $e_i\in\{0,1\}$, have common intersection of positive measure. Bound the measure lost from $E$ by the sum of the measures of the symmetric differences.
2. **Arrange precisely the desired zeros of the multiplier.** Each countable rational vector space $V/W_j$ admits a rational-linear injection into $\mathbb R$. Compose it with the quotient map to obtain $\psi_j$ with kernel $W_j$. Set $h_j(\gamma)=\exp(it_j\psi_j(\gamma))$. These characters can be arbitrarily close to the identity with $h_j(\gamma)\ne1$ at every ordinate outside $W_j$. Exclude the countably many resonant choices of $t_j$ and take the remaining $t_j$ as close to zero as needed.
3. **Take a difference on the cube.** The iterated difference $P=(T_{h_1}-I)\cdots(T_{h_r}-I)F$, with $T_hF(g)=F(gh)$, vanishes almost everywhere on the common intersection from step 1, taking inverse translates if necessary. Its constant cancels. Its exact Fourier support is $S$, since the multiplier is $\prod_j(h_j(\gamma)-1)$. The coefficient at $v$ survives.
4. **Apply ordered Jensen.** Order the rational span so that $v$ is minimal in $S$. The cone generated by $w-v$ for $w\in S\setminus\{v\}$ omits zero by rational extremality and extends to a total group order. Then $\overline{g(v)}P(g)$ has only nonnegative frequencies and a nonzero constant coefficient. Ordered Jensen gives a finite lower bound for $\int\log|P|\,dm$. The positive part is integrable by $P\in L^2$, so the zero set of $P$ is null, contradicting step 3. For $r=0$ apply the same argument directly to $F-u$. The possible constant then adds zero to the support, which does not affect any nonzero extreme here. Indeed $S$ is symmetric and contains $\pm v$; a positive coefficient at zero in a convex representation can be removed by rescaling or writing zero as the midpoint of an opposite pair. [Ordered Jensen inequality](https://arxiv.org/pdf/math/9503213#page=2)

This gives a precise attack on one chosen ordinate. It is enough to exhibit finitely many rational subspaces avoiding it such that every rational convex representation by *other* signed ordinates uses at least one ordinate in their union. All competing representations must be hit by the same finite family. There is no growth condition on the auxiliary linear forms. A choice of a different subspace for each representation does not supply the required quantifiers.

## 3. A spectrum that separates the criteria

Take rationally independent positive $a,b$. In coordinates relative to $a,b$, use the signed spectrum with positive part

$$
A_m=ma\quad (m\ge1),\qquad B_n=a+nb\quad (n\ge1).
$$

Every $A_m$ is a convex combination of two other signed points (use $A_{2m}$ and $-A_{2m}$). Every $B_n$ lies halfway between $A_1$ and $B_{2n}$. Thus the full signed spectrum has no rational extreme. Every tail still generates $\mathbb Za+\mathbb Zb$ integrally, since adjacent axis terms give $a$ and adjacent off-axis terms give $b$. Every rational-linear form bounded by a constant times $\log(2+\gamma)$ on the spectrum vanishes on both $a$ and $b$ by taking limits along the two sequences.

Delete $W=\mathbb Qa$. The first coordinate of every remaining signed point is $1$ or $-1$. To represent $B_1$ as a convex combination, the first coordinate forces all terms to have positive sign. The second coordinate forces them all to have $n=1$. Thus $B_1$ survives as an extreme and the second proposition proves atom-freeness. This is an exact model for the analytical distinction. It establishes no incidence relation among beta zeros.

The [rational and integral checks](check.py) exercise these representation identities, the separating coordinate, and the independent integral-tail examples in cyclic groups. Their finite scope is recorded in the [scientific replay](../evidence/science.json).

**Open for beta.** The checked initial zeros do not determine which rational subspaces contain all high competitors, or the integral index of any actual infinite tail. The annular tests and model comparisons below identify further consequences of an atom that could be contradicted by beta-specific arithmetic. [Arithmetic attacks](../arithmetic/README.md)
