# A strict improvement in the finite-slope sum-difference problem

**Partial theorem.** This written proof is author-checked, with no independent review or Lean verification. See the [audit and source notes](audit.md) and the [project issue](https://github.com/1337isnot1337/solved-conjectures/issues/1381).

## Statement

Write $`P_t(g)=a+td`$ and $`d(g)=d`$ for a line $`g=(a,d)`$ in a rational vector space. A graph is a finite family of lines with distinct directions $`d`$. All sets below are finite and nonempty. Let $`\alpha=1.67513087\ldots`$ be the largest real root of $`x^3-4x+2=0`$.

**Theorem.** There exist a real $`\beta\lt\alpha`$ and a finite set $`R\subset\mathbb Q`$ such that, in every dimension and for every graph $`G`$,

```math
 |G|\le\left(\max_{t\in R}|P_t(G)|\right)^\beta .
 \tag{1}
```

One may take $`R`$ to be an initial interval of nonnegative integers by an affine change of parameter and enlargement. One may also replace the left side by the number of distinct directions of an arbitrary finite family, by keeping one line per direction.

In the usual sum-difference coordinates $`g=(y,x-y)`$, a finite parameter gives $`tx+(1-t)y`$, hence, up to scaling, a rational slope other than the target $`-1`$, with the coordinate projections included. This strictly improves the unrestricted finite-slope exponent of [Katz and Tao](https://arxiv.org/abs/math/0102135). A constructible graph certificate and the conjectured infimum one remain outside the claim.

[The explicit loss calculation](gap.md) gives the same result with a specified gap of $`10^{-24000}`$. [Exact checks](gap_check.py) cover the algebra, including the constants and a small interpolation example.

**Idea.** Suppose the Katz–Tao bound is sharp. In a chain of three random lines meeting at two specified parameters, two applications of the very exponent under study must then be sharp. One consequence is a dense relation between directions and a projection, with small restricted sums for many coefficients. A second consequence is that a conditional family is again extremal at a smaller scale. Inside that family we turn restricted sums into ordinary sums by counting popular translations and short walks in a graph. On lifting back, we can repeat at six distinct parameters. Interpolation then packs five independent lines into too few outputs.

## 1. Extremal sequences and conditioning

Let $`h`$ be the infimum of the exponents in (1), allowing $`R`$ to vary. Then $`1\le h\le 2`$, by taking large graphs and by using two distinct projections respectively. Suppose throughout the argument by contradiction that $`h\ge\alpha`$.

For each $`\gamma>h`$ there is a fixed finite witness $`R`$ for (1) with exponent $`\gamma`$. Every translate $`R+c`$ for rational $`c`$ works, by changing the intercept. If at most $`J`$ parameters are forbidden, one of the integer translates by $`0,\dots,J|R|`$ avoids all of them. This applies even if the forbidden parameters vary with the graph. Working in one dimension over the integers gives the same infimum. One can clear denominators and apply an integer linear functional injective on the finite direction set. Projected cardinalities cannot increase. Cartesian powers also remove any fixed multiplicative constant in (1).

For a random line $`X`$ supported on a graph and a finite random variable $`W`$, we have

```math
 H(X\mid W)\le\gamma\max_{r\in R} H(P_r(X)\mid W).
 \tag{2}
```

Indeed, first take a joint law with rational masses. Fix a word in $`W`$ of its prescribed type in length $`m`$ divisible by the denominators. The words in $`X`$ giving the prescribed joint type form a graph in the product space. By multinomial counting their logarithmic size is $`mH(X\mid W)+O(\log m)`$. For each $`r`$ their images lie in the corresponding conditional type class, with logarithmic size at most $`mH(P_r(X)\mid W)+O(\log m)`$. Divide the logarithm of (1) by $`m`$ and pass to the limit. Continuity gives (2) for arbitrary laws.

The height of a rational number is the larger of its absolute numerator and its positive denominator in lowest terms. We work with sequences of graphs $`G`$, scales $`M\to\infty`$, height bounds $`T\to\infty`$ and exceptional sets $`F\subset\mathbb Q`$ of bounded cardinality such that

```math
 |G|=M^{h+o(1)},\qquad
 |P_t(G)|\le M^{1+o(1)}
 \quad (t\notin F,\ \mathrm{ht}(t)\le T).
 \tag{3}
```

The latter error is uniform. Call these sequences extremal. They exist with $`F`$ empty. For each large integer $`n`$ use the failure of (1) at exponent $`h-1/n`$ for all slopes of height at most $`n`$ taken together. Take $`T=n`$ and $`M`$ the maximum projection size, raising to Cartesian powers if necessary. The upper bound in (3) for the graph size follows from the witnesses for all fixed $`\gamma>h`$.

We suppress sequence indices. A small parameter has height $`T^{o(1)}`$, and an available parameter is small and outside $`F`$. Boundedly many field operations on small parameters yield small parameters when defined. We can enlarge $`F`$ by boundedly many entries and pass to subsequences. We normalize all entropies by $`\log M`$ in what follows, so they measure exponents. Equalities with errors and one-sided estimates below are along the sequence.

## 2. A chain of three lines

For an extremal sequence take $`B`$ uniform on $`G`$. For available $`s,v`$ with $`s\ne v`$, conditionally on $`B`$ choose $`A,C`$ independently and uniformly from the lines through $`P_s(B)`$ at $`s`$ and through $`P_v(B)`$ at $`v`$, respectively. Both marginals are uniform on $`G`$. Write $`x_t=H(P_t(B))`$ and for available $`u\ne s`$ put

```math
 Q(s;u,v)=H(P_u(A),P_v(B)).
```

We allow $`u=v`$. The law of the pair $`(A,B)`$ is symmetric and depends only on $`s`$. Let $`q`$ be the supremum of all subsequential limits of $`Q`$ over such moving triples. It is at most two. Pass to a subsequence and take a triple with $`Q=q+o(1)`$. This is possible by taking successive indices tending to infinity with heights at most $`T^{1/j}`$ and errors tending to zero in the $`j`$th choice. On this subsequence every other available triple has $`Q\le q+o(1)`$, since a violation on a further subsequence would contradict the supremum. In particular the bound applies to the pair $`(B,C)`$ joined at $`v`$.

The chain rule gives

```math
 \begin{aligned}
 H(A,B)&=2h-x_s+o(1),
 \\ H(B,C)&=2h-x_v+o(1),
 \\ H(A,B,C)&=3h-x_s-x_v+o(1).
 \end{aligned}
```

**First cut.** For any nonzero small $`\lambda`$ put $`Z=P_s(B)+\lambda d(C)`$ and $`z=H(Z)`$. Given $`B,Z`$ we know $`C`$ because its direction determines the line. Thus $`H(B\mid Z)=2h-x_v-z+o(1)`$. For $`t\ne s,v`$ we have

```math
 t'=v+\lambda\frac{t-v}{t-s},\qquad
 Z=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C).
```

The map $`t\mapsto t'`$ is nonconstant fractional linear and $`t'\ne v`$. A bounded translate of the witness in (2) can avoid $`s,v,F`$ and the inverse image of $`F`$. Each $`t`$ in this translate then satisfies $`H(P_t(B),Z)\le q+o(1)`$ by the definition of $`q`$. Therefore

```math
 2h-1-z\le\gamma(q-z)+o(1).
```

Taking upper limits for fixed $`\gamma`$ and then letting $`\gamma\downarrow h`$ gives

```math
 z\le z_0+o(1),\qquad z_0=\frac{hq-2h+1}{h-1}.
 \tag{4}
```

**Second cut.** For any nonzero small $`c`$ let $`Y=P_u(A)+c\,d(C)`$ and $`y=H(Y)`$. From $`A,Y`$ we know $`C`$, then $`B`$ by the two distinct parameters $`s,v`$. From $`P_u(A),Y`$ we know $`P_v(B)`$ via $`C`$. Hence

```math
 \begin{aligned}
 3h-x_s-x_v-y+o(1)
 &=H(A\mid Y)
 \\ &\le x_u+H(A,B\mid P_u(A),P_v(B))
 \\ &=x_u+2h-x_s-q+o(1).
 \end{aligned}
```

In particular $`y\ge h+q-x_u-x_v+o(1)`$. On the other hand, for each available $`r\ne s,u`$,

```math
 Y=\frac{u-s}{r-s}P_r(A)+\frac{r-u}{r-s}
 \left(P_s(B)+c\frac{r-s}{r-u}d(C)\right).
```

By (4), $`H(Y,P_r(A))\le 1+z_0+o(1)`$. Another application of (2), avoiding $`s,u,F`$, gives

```math
 3h-2-y\le\gamma(1+z_0-y)+o(1).
```

Let $`\rho=2-q\ge0`$. Passing to the limit as in the first cut and substituting (4) gives

```math
 h-\rho+o(1)\le y\le
 h-\frac{h^3-4h+2}{(h-1)^2}
 -\frac{h^2}{(h-1)^2}\rho+o(1).
 \tag{5}
```

Since $`h\ge\alpha`$ and $`h^2/(h-1)^2>1`$, this forces $`h=\alpha`$, $`q=2`$, $`y=h+o(1)`$. Also $`x_u=x_v=1+o(1)`$ from $`Q`$, and $`x_s=1+o(1)`$ by equality in the last application of (2), using the exact expression for $`H(A\mid Y)`$.

The maximizing triple did not depend on $`c`$. We record two consequences.

1. For $`D=d(C)`$ and $`X=P_u(A)`$,

```math
 H(D,X)=h+1+o(1),\qquad
 H(D+\lambda X)=h+o(1)
 \tag{6}
```

for every nonzero small $`\lambda`$, by taking $`c=1/\lambda`$. Indeed, $`X`$ and $`D`$ are independent given $`P_v(B)`$, which is determined by $`D`$. Thus $`H(X\mid D)=q-x_v+o(1)=1+o(1)`$.

2. Take $`c=1`$, and put

```math
 a=2h-2,\qquad b=1+\frac{1}{h-1}-h=\frac{a}{h}.
```

The last equality uses the cubic. Then

```math
 \begin{aligned}
 H(A\mid Y)&=a+o(1),
 \\ H(P_u(A)\mid Y)&=1+o(1),
 \\ H(P_r(A)\mid Y)&\le b+o(1)
 \quad(r\text{ available},\ r\ne s,u).
 \end{aligned}
 \tag{7}
```

The second line follows from (6) and the invertible change $`(X,D)\mapsto(X,Y)`$. The last line follows from the joint entropy bound with $`Y`$. It holds uniformly up to any smaller height bound $`T'\to\infty`$ with $`\log T'=o(\log T)`$, outside $`F\cup\{s,u\}`$. Otherwise choosing a worst parameter on a subsequence contradicts that same bound.

## 3. Ordinary sumsets on a large part of an extremal graph

We now use (6) on **any** sequence satisfying (3). In particular we can start again after restricting to a subset of size $`M^{h+o(1)}`$. Here and below a subset of full exponent has the same limiting logarithmic size as its parent, with no assertion about positive density.

**Dense relation.** After a subsequence there is an available $`t`$ such that for any fixed number of nonzero small coefficients $`\lambda_i`$ there are a set $`V\subset P_t(G)`$ of size $`M^{1+o(1)}`$ and a relation $`\Gamma\subset d(G)\times V`$ satisfying

- every $`x\in V`$ has $`M^{h-1+o(1)}`$ preimages in $`G`$ under $`P_t`$ and degree $`M^{h+o(1)}`$ in $`\Gamma`$, uniformly,
- each restricted sum $`\{d+\lambda_i x:(d,x)\in\Gamma\}`$ has size at most $`M^{h+o(1)}`$.

The coefficients can be chosen after $`t`$. Indeed, take the maximizing triple above and $`t=u`$. For a finite variable $`L`$ write $`I_L=-\log_M\Pr(L=\ell)`$ at the sampled value $`\ell`$. If $`L`$ has support size at most $`M^{e+o(1)}`$ and $`H(L)=e+o(1)`$, then $`I_L\to e`$ in probability. The upper tail beyond $`e+\delta`$ has probability at most $`M^{-\delta+o(1)}`$ for fixed $`\delta>0`$, and integrating this bound gives $`\mathbb E (I_L-e)_+=o(1)`$. Use the mean for the other tail.

Apply this to $`(D,X)`$ and $`X`$ in (6), with exponents $`h+1`$ and $`1`$. For $`L=D+\lambda_i X`$ each fiber in the pair support has at most $`M^{1+o(1)}`$ elements. At most $`M^{h-\delta}`$ values can have $`I_L\le h-\delta`$. Their fibers give vanishing probability on pairs with $`I_{(D,X)}\ge h+1-\delta/2`$. Thus $`\Pr(I_L\le h-\delta)\to0`$, and since $`I_L\ge0`$ we have $`\mathbb E(h-I_L)_+=o(1)`$. The mean in (6) now gives the upper tail as well.

Keep pairs typical for all these quantities, with tolerances tending to zero sufficiently slowly that the retained probability tends to one. They number $`M^{h+1+o(1)}`$, and each sum has at most $`M^{h+o(1)}`$ retained values. Uniformity of $`A`$ gives the preimage count for each retained $`x`$. Delete vertices $`x`$ of degree below half the average on that side. At least half the edges remain, and the maximum degree is at most $`|G|`$. This proves the claim.

**Popular shifts.** Put $`\mathcal D=d(G)`$. Call a family of shifts $`K`$ popular if every $`k\in K`$ has $`M^{h+o(1)}`$ representations as a difference of two elements of $`\mathcal D`$, uniformly. Let $`\kappa`$ be the supremum of the limiting exponents of $`|K|`$ over all subsequences and popular families. It lies in $`[0,h]`$ by taking the zero shift and by counting representations. As for $`q`$, pass to a subsequence on which this supremum is attained.

We first make the maximizing $`K`$ have few differences. Write $`N_k=\{d\in\mathcal D:d+k\in\mathcal D\}`$. By Cauchy–Schwarz,

```math
 \sum_{k,l\in K}|N_k\cap N_l|
 \ge\frac{(\sum_k|N_k|)^2}{|\mathcal D|}
 =M^{2\kappa+h+o(1)}.
```

Join $`k,l`$ when their intersection size is at least half the average. There are $`M^{2\kappa+o(1)}`$ ordered edges and their differences lie in a popular family $`P`$ of size at most $`M^{\kappa+o(1)}`$. The following elementary form of the Balog–Szemerédi–Gowers argument gives, after shrinking $`K`$ without changing its exponent,

```math
 |K-K|\le M^{\kappa+o(1)} .
 \tag{8}
```

For details let $`n=|K|`$ before shrinking and $`\delta`$ be the ordered edge density, so $`\delta=M^{-o(1)}`$. Call a pair bad if it has fewer than $`\delta^2 n/128`$ common neighbors. A random vertex has expected neighborhood size $`\delta n`$ and the expected number of ordered bad pairs in its neighborhood is at most $`\delta^2 n^2/128`$. By averaging the neighborhood size minus $`64/(\delta n)`$ times the bad-pair count, there is a neighborhood $`W`$ of size at least $`\delta n/2`$ with at most $`|W|^2/32`$ bad pairs. Keep those members with at most $`|W|/4`$ bad partners in $`W`$. At least half remain. For any two retained endpoints, at least $`|W|/2`$ middle vertices form good pairs with both. Thus there are at least $`(|W|/2)(\delta^2 n/128)^2`$ walks of length four between the endpoints. Walks from a fixed endpoint give distinct ordered lists of four differences from $`P`$, summing to the endpoint difference. Counting lists proves (8).

Let $`\mathcal D_*\subset\mathcal D`$ consist of those $`d`$ with at least half the average number of shifts $`k\in K`$ taking $`d`$ back to $`\mathcal D`$. Thus $`|\mathcal D_*|=M^{h+o(1)}`$ and each of its members has $`M^{\kappa+o(1)}`$ such shifts, by popularity and counting incidences.

**Combining several restrictions.** Suppose that for each of a fixed number of sets $`L_i`$ there is a set $`S_i`$ of size at most $`M^{h+o(1)}`$ such that every $`\ell\in L_i`$ takes $`M^{h+o(1)}`$ elements of $`\mathcal D_*`$ into $`S_i`$ by translation. We claim that

```math
 |L_1+\cdots+L_m|\le M^{\kappa+o(1)} .
 \tag{9}
```

First, for any such $`S`$ a family $`T_0`$ of translations each taking $`M^{h+o(1)}`$ elements of $`\mathcal D`$ into $`S`$ has size at most $`M^{\kappa+o(1)}`$. Indeed the sets $`(t+\mathcal D)\cap S`$ have average pair intersection $`M^{h+o(1)}`$ by Cauchy–Schwarz. Fixing one $`t_0`$ leaves at least $`|T_0|M^{-o(1)}`$ values $`t`$ with intersection of size $`M^{h+o(1)}`$. Their distinct differences $`t-t_0`$ are popular. This proves the bound by maximality.

Now for fixed $`\ell\in L_i`$, count pairs $`(d,k)`$ with $`d\in\mathcal D_*`$, $`d+\ell\in S_i`$, $`k\in K`$ and $`d+k\in\mathcal D`$. There are $`M^{h+\kappa+o(1)}`$ such pairs. Hence $`M^{\kappa+o(1)}`$ shifts $`k`$ have $`M^{h+o(1)}`$ witnesses $`d`$ each. Use the same thresholds for all $`\ell`$ by taking half a uniform lower bound on the average. The translations $`\ell-k`$ so obtained, over **all** $`\ell\in L_i`$, take $`M^{h+o(1)}`$ elements of $`\mathcal D`$ into $`S_i`$. They form a set of size at most $`M^{\kappa+o(1)}`$ by the preceding paragraph. For any $`k_0\in K`$ we have

```math
 \ell-k_0=(\ell-k)+(k-k_0)
```

in $`M^{\kappa+o(1)}`$ distinct ways. The two summand sets have size at most $`M^{\kappa+o(1)}`$ each by the translation bound and (8). Therefore $`|L_i-K|\le M^{\kappa+o(1)}`$.

For completeness, let $`L=\bigcup_i L_i`$. Then $`|L-K|/|K|=M^{o(1)}`$. Here is the [Petridis argument](https://arxiv.org/abs/1101.3507) for the needed Plünnecke inequality. Choose a nonempty subset $`J\subset -K`$ minimizing $`c=|J+L|/|J|`$. For any finite $`C`$, order the translates $`J+t`$, $`t\in C`$. When adding one to the preceding union $`U`$, put $`J_0=\{j\in J:j+t\in U\}`$. After adding $`L`$, the contribution of this translate is at most $`|J+L|-|J_0+L|\le c(|J|-|J_0|)`$, since $`J_0+t+L`$ was already covered. Summing gives $`|J+C+L|\le c|J+C|`$. Iterating $`m`$ times bounds the $`m`$-fold sum of $`L`$ by $`c^m|J|\le M^{\kappa+o(1)}`$, proving (9).

**Structure at a prescribed parameter.** For every small $`w`$, even a member of $`F`$, after a subsequence there exists a full-exponent subgraph $`G'`$ such that

```math
 \left|\sum_{j=0}^4 w^j P_w(G')\right|\le M^{h+o(1)} .
 \tag{10}
```

The sum uses independent choices and $`w^0=1`$. To prove it, first restrict $`G`$ to directions in $`\mathcal D_*`$. Apply the dense relation claim with $`w`$ added to the exceptions. For its parameter $`t`$ use coefficients $`w^j`$ for $`0\le j\le4`$, omitting zeros. For the vertex set $`V_1`$ it gives, every $`w^j V_1`$ qualifies as an $`L_i`$ in (9), using the corresponding restricted sum as $`S_i`$. Indeed the degree of each vertex counts directions in $`\mathcal D_*`$ witnessing the required translation property. Retain the lines with $`P_t`$ in $`V_1`$. By the preimage counts this leaves $`M^{h+o(1)}`$ lines.

Apply the dense relation claim afresh to these lines, excluding both $`t`$ and $`w`$. For the resulting $`t'`$ use coefficients

```math
 w^j\frac{w-t}{t'-w},\qquad 0\le j\le 4,
```

again omitting zeros. Retain the lines projecting into the new vertex set $`V_2`$ at $`t'`$, giving a full-exponent subgraph $`G'`$. Each scaled $`V_2`$ qualifies for (9) with the **original** $`\mathcal D_*`$, since all new directions are still in $`\mathcal D_*`$ and maximality survives a subsequence. Now use

```math
 P_w=\frac{t'-w}{t'-t}\left(P_t+\frac{w-t}{t'-w}P_{t'}\right)
```

and (9) on both lists together. This proves (10).

## 4. Lifting a conditional family

Return to any extremal sequence (3) and use (7). We will pass to a subsequence and a full-exponent subset of a Cartesian power, obtaining one available $`u`$ with the improved bound

```math
 \left|\sum_{j=0}^4 u^j P_u(\widetilde G)\right|
 \le B_0^{a+o(1)},\qquad
 \widetilde G\subset G^m,\quad B_0=M^m,\quad
 |\widetilde G|=B_0^{h+o(1)}.
 \tag{11}
```

Choose $`T'\to\infty`$ as in (7) with $`\mathrm{ht}(u)=(T')^{o(1)}`$. For example take $`\log T'=\sqrt{(1+\log\mathrm{ht}(u))\log T}`$. At each index choose a sufficiently large power $`m`$. We claim there is a set $`E\subset G^m`$ with

```math
 \begin{aligned}
 |E|&=B_0^{a+o(1)},
 \\ |P_r(E)|&\le B_0^{b+o(1)}
 &&(r\notin F\cup\{s,u\},\ \mathrm{ht}(r)\le T'),
 \\ |\{g\in E:P_u(g)=x\}|&\le B_0^{a-1+o(1)}
 &&(x\in P_u(E)),
 \\ |\{g\in G^m:P_u(g)=x\}|&\ge B_0^{h-1+o(1)}
 &&(x\in P_u(E)).
 \end{aligned}
 \tag{12}
```

To see this, take $`m`$ independent copies of $`(A,Y)`$. For the joint sample impose typicality for the conditional probabilities of the words in $`A`$, $`P_u(A)`$ and all the indicated $`P_r(A)`$ given the word in $`Y`$, and for the unconditional probability of the word in $`P_u(A)`$. Namely, require their negative logarithms in base $`B_0`$ to be within a tolerance tending to zero of the respective normalized entropies. For each index there are only finitely many requirements. By the weak law of large numbers applied to the information variables, we may take $`m`$ so large that their intersection has probability at least $`3/4`$.

Fix a word in $`Y`$ for which the conditional probability of success is at least $`1/2`$, and let $`E`$ consist of the successful words in $`A`$ of positive conditional probability. For each such word that probability is $`B_0^{-a+o(1)}`$, which gives the size of $`E`$. Each occurring image under $`P_r`$ has conditional probability at least $`B_0^{-b+o(1)}`$. For $`P_u`$ it has conditional probability $`B_0^{-1+o(1)}`$, giving the third line. Its unconditional probability is also $`B_0^{-1+o(1)}`$ since $`x_u=1+o(1)`$. Uniformity on $`G^m`$ gives the fourth line. All errors are uniform by construction.

Now $`E`$ is an extremal sequence at scale $`B_0^b`$ with height bound $`T'`$ because $`a=bh`$. Use (10) with $`w=u`$. The resulting subset $`E'`$ of size $`B_0^{a+o(1)}`$ has image $`U=P_u(E')`$ satisfying

```math
 |U|=B_0^{1+o(1)},\qquad
 \left|\sum_{j=0}^4 u^j U\right|\le B_0^{a+o(1)}.
```

For the lower bound on $`|U|`$ use the third line of (12), and for the upper bound use (3) on the outer graph. Lift by taking **all** lines in $`G^m`$ with $`P_u`$ in $`U`$. By the fourth line of (12) this gives (11). The lifted graph is extremal at the outer scale $`B_0`$ with the original height bound $`T`$ and original exceptions.

## 5. Interpolation

Apply (11) six times, each time adding previously chosen parameters to the exceptional list to keep the six parameters distinct. Bounds already obtained persist under Cartesian powers, with both cardinalities and scales raised to the same power, and under restriction. Renaming the final graph and scale $`G,M`$, we have $`|G|=M^{h+o(1)}`$ and distinct $`t_1,\dots,t_6`$ with

```math
 \left|\sum_{j=0}^4 t_i^j P_{t_i}(G)\right|\le M^{a+o(1)}
 \quad(1\le i\le6).
```

Take five independent choices of lines $`g_j=(a_j,d_j)`$ in $`G`$ and evaluate the vector-valued polynomial

```math
 f(z)=\sum_{j=0}^4 z^j(a_j+zd_j)
```

at the six parameters. These evaluations determine the polynomial by interpolation. Its leading coefficient in degree five gives $`d_4`$, hence $`g_4`$ since directions are distinct. Subtract its contribution and continue downwards. The evaluation map is injective on $`G^5`$, so

```math
 5h\le6a=12h-12.
```

This requires $`h\ge12/7`$, whereas $`h=\alpha\lt12/7`$ by the cubic. The contradiction proves $`h\lt\alpha`$, and hence (1) for some $`\beta\lt\alpha`$.

## 6. A consequence for long progressions

There are constants $`c_0>0`$, $`k_0`$ and $`\beta\lt\alpha`$ such that an integer set $`S`$ containing a length-$`L`$ progression for every step $`1,\ldots,N`$ satisfies

```math
 |S|\ge c_0 L N^{1/\beta}\qquad (L\ge k_0).
```

Indeed, after translation and clearing denominators we may use a witness in $`\{0,\dots,k_0-1\}`$ in (1). Let $`q`$ be the largest power of two at most $`L/k_0`$. For each odd step and each residue modulo $`q`$, the first $`q`$ terms hit the residue once. Starting there, taking every $`q`$th term gives at least $`k_0`$ terms. Subtract the residue and divide by $`q`$ in that fiber. The resulting set contains progressions for at least $`N/2`$ distinct steps, so has size at least $`(N/2)^{1/\beta}`$ by (1). Sum over the $`q>L/(2k_0)`$ fibers.

For $`L=\lceil N^\eta\rceil`$ this proves the exponent-one lower bound in [Bourgain's question, Green and Ruzsa (1.1)](https://arxiv.org/pdf/1712.02108#page=4) whenever $`\eta\ge 1-1/\beta`$. The full question requires every fixed positive $`\eta`$.

## 7. A consequence for self-powers

This application uses [Xiyu Hu's transfer theorem, version 2, Theorem 2.4](https://arxiv.org/pdf/2609.05652v2#page=5). Set $`\beta=\alpha-10^{-24000}`$. For any fixed $`0\lt\theta\lt1`$ there is a constant $`c_\theta>0`$ such that for every prime $`p`$ and every $`p^\theta\le X\lt p`$,

```math
 \big|\{n^n\bmod p:1\le n\le X\}\big|
 \ge c_\theta X^{1/\beta}.
```

Indeed, the [quantitative supplement](gap.md) proves $`h\lt\beta`$. Choose a finite set of nonnegative integer parameters $`T`$ with exponent $`\kappa(T)\lt\beta`$ by the affine normalization in section 1. This is precisely [Hu's Definition 2.1](https://arxiv.org/pdf/2609.05652v2#page=5) since the second coordinate is the direction. In his theorem choose $`0\lt\epsilon\lt 1/\kappa(T)-1/\beta`$. His exponent $`1/\kappa(T)-\epsilon`$ then suffices. All constants involving $`T`$ and $`\epsilon`$ are absolute after this choice. The transfer itself is Hu's.
