# An explicit, very small gap in the sum-difference exponent

**Scope.** This supplement quantifies the [finite-slope proof](strict.md). It gives an explicit exponent but still no bound on the number or height of the slopes. The gap is too small to affect the usual decimal approximation. Author-checked, with no independent review or Lean verification.

Let $`\alpha`$ be the largest root of $`x^3-4x+2`$. We claim that (1) in the proof holds with

```math
 \beta=\alpha-10^{-24000}.
```

We retain the notation of the proof. The only input about the infimum $`h`$ needed below is $`h\le\alpha`$, either by Katz–Tao or by the two cuts through (5). Put $`a=2\alpha-2`$, $`b=a/\alpha`$. Thus $`1.675\lt\alpha\lt1.676`$ and $`0.80\lt b\lt0.81`$.

## Conventions

Use sequences as in (3), keeping the projection cap $`M^{1+o(1)}`$, the growing height bound and boundedly many exceptions. Now $`g`$ denotes the limiting exponent of the size of the graph. We may pass to subsequences to obtain limits of bounded quantities. Always $`g\le\alpha`$ by (1) with any fixed exponent greater than $`\alpha`$ and a bounded translate of its witness. Write $`e>0`$ for an upper bound on the deficit $`\alpha-g`$.

All exponents and normalized entropies in estimates below allow an additive $`o(1)`$, uniform across a displayed family. Constants such as $`e`$ and the levels used below are fixed before passing to a limit. A Cartesian power of order $`m`$ always replaces $`M`$ by $`M^m`$, including when $`m`$ varies with the index. Normalized cardinality exponents are unchanged for the corresponding product sets. We abbreviate a size lower bound $`M^{r+o(1)}`$ as “at least exponent $`r`$”, with the analogous convention for upper bounds. All sets and graphs are nonempty.

## 1. Two estimates from the chain

We use the maximizing triple and the two cuts from section 2 of the proof. Write $`q=2-\rho`$ and $`f=\alpha-g\in[0,e]`$. The entropies of the lines are now $`g`$ and we may let the witness exponent tend down to $`\alpha`$. The first cut gives

```math
 z\le z_*=\frac{\alpha q-2g+1}{\alpha-1}
 =\frac{1+2f-\alpha\rho}{\alpha-1}.
```

The second gives $`y\ge g-\rho`$ and $`3g-2-y\le\alpha(1+z_*-y)`$. Thus

```math
 \alpha-f-\rho\le y\le \alpha+A_0 f-B_1\rho,\qquad
 A_0=\frac{3+2\alpha/(\alpha-1)}{\alpha-1}\lt12,\qquad
 B_1=\frac{\alpha^2}{(\alpha-1)^2}>6.
```

In particular $`\rho\le3e`$. As before, the triple works for every nonzero small coefficient. With $`X=P_u(A)`$ and $`D=d(C)`$ we have

```math
 \begin{aligned}
 H(X)&\le1,\qquad H(X)\ge1-3e,
 \\ H(D,X)&=g+q-x_v\ge g+1-3e,
 \\ H(D+\lambda X)&\le\alpha+12e
 \quad(\lambda\ne0\text{ small}).
 \end{aligned}
 \tag{A}
```

With $`Y=X+D`$ let $`a'=H(A\mid Y)`$ denote a subsequential limit. The conditional estimates are

```math
 \begin{aligned}
 a-15e&\le a'\le a+7e,
 \\ H(X\mid Y)&\ge1-16e,
 \\ H(P_r(A)\mid Y)&\le b_*=b+4e
 \quad(r\text{ available},\ r\ne s,u).
 \end{aligned}
 \tag{B}
```

Indeed, $`a'=3g-x_s-x_v-y\ge a-15e`$, and $`H(X\mid Y)=H(D,X)-y`$. For the last line use

```math
 1+z_*-y
 \le b+\left(1+\frac{2}{\alpha-1}\right)f
       +\left(1-\frac{\alpha}{\alpha-1}\right)\rho
 \le b+4e.
```

Then (2) gives $`a'\le\alpha b_*\le a+7e`$. Uniformity up to the smaller height bound is as in (7).

**Dense relation after powering.** From (A) the following operation is possible on any input graph sequence of exponent $`g\ge\alpha-e`$. Choose an available parameter $`t=u`$, then any fixed list of nonzero small coefficients $`\lambda`$. In a Cartesian power of the graph there is a set $`V`$ of projected values at $`t`$ and a relation between directions and $`V`$ with the following properties.

- Keeping all lines with projection in $`V`$ retains exponent at least $`\alpha-4e`$.
- Each $`x\in V`$ has neighbors of total cardinality exponent at least $`\alpha-4e`$ in the relation.
- For each $`\lambda`$, the restricted sums $`d+\lambda x`$ have cardinality exponent at most $`\alpha+12e`$.

To verify this, take independent repetitions of $`(D,X)`$ and keep jointly typical words for the pair, its $`X`$ marginal and all the sums, as in (12). The power can depend on the index so the tolerances in the normalized logarithms tend to zero and the retained probability tends to one. The pair count has exponent at least $`g+1-3e`$ and the possible $`X`$ count at most $`1`$. Delete vertices on the $`X`$ side below half the average degree. Every remaining vertex has degree of exponent at least $`g-3e`$. The direction count has exponent $`g`$, so the surviving vertex count has exponent at least $`1-3e`$. Each such vertex has at least exponent $`g-1`$ of preimages under the projection because its original marginal probability is at least $`M^{-1+o(1)}`$ at the new scale and the line is uniform. The restricted sum bounds follow from typicality and (A).

## 2. Popular shifts with a budget

We quantify the structure argument for a graph of exponent $`g\ge\alpha-e`$ with direction set $`\mathcal D`$. For $`0<\tau`$ let $`p(\tau)`$ be the supremum of all subsequential limiting exponents of cardinalities of families of shifts $`K`$ with the following property. In **some Cartesian power** $`\mathcal D^m`$ each $`k\in K`$ has at least exponent $`g-\tau`$ of representations as a difference in $`\mathcal D^m`$, uniformly. Exponents here use the scale $`M^m`$. The order $`m`$ can be chosen freely at each index.

This nondecreasing function satisfies $`0\le p(\tau)\le g+\tau`$ by counting. Each supremum is attained on a subsequence by diagonal selection, allowing vanishing errors in the exponent bounds. Its upper bounds remain valid after subsequences and further Cartesian powers because a power of a power is one of the powers allowed at the outset.

Suppose

```math
 200^{1699}e\le 10^{-6}.
```

Among the 1,700 levels $`\tau=200^j e`$, $`0\le j\le1699`$, choose one with

```math
 p(200\tau)-p(\tau)\le \Delta=10^{-3}.
```

This follows by telescoping since $`g+200\cdot10^{-6}\lt1.7`$. Put $`\kappa=p(\tau)`$. We will obtain, for any prescribed small $`w`$, a subgraph of a power with exponent at least $`\alpha-32\tau`$ and

```math
 \log_M\left|\sum_{j=0}^4 w^j P_w(G')\right|
 \le \alpha+50\Delta+2141\tau ,
 \tag{C}
```

where $`M`$ always denotes the current scale.

Take a witnessing power for $`p(\tau)`$ and rename its direction set $`\mathcal D`$. Repeat the four-walk argument of section 3 on the witnessing $`K`$. Its ordered edge density is at least $`M^{-2\tau+o(1)}`$ because the average intersection has exponent at least $`g-2\tau`$. Each edge difference has at least exponent $`g-2\tau`$ of representations, so the edge differences have cardinality exponent at most $`\kappa+\Delta`$. The retained set, now called $`K'`$, satisfies

```math
 \log_M|K'|\ge\kappa-2\tau,\qquad
 \log_M|K'-K'|\le\kappa+4\Delta+10\tau .
```

Indeed the number of walks per endpoint pair has exponent at least $`3\kappa-10\tau`$, since the lower bound there is a constant times the cube of the original size times the fifth power of the density.

Keep those $`d\in\mathcal D`$ with at least half the average number of shifts from $`K'`$ taking $`d`$ back to $`\mathcal D`$. The set $`\mathcal D_*`$ retained has exponent at least $`g-\tau`$ since each shift has at least exponent $`g-\tau`$ of witnesses. Each retained direction supports at least exponent $`\kappa-3\tau`$ of shifts. All these estimates persist under simultaneous Cartesian powers of the sets involved.

Apply the dense relation operation to the lines over $`\mathcal D_*`$, with deficit at most $`2\tau`$, and then to the retained lines, with deficit at most $`8\tau`$. Use precisely the two parameter exclusions and the two coefficient lists in the proof of (10). At every powering take corresponding powers of the previously obtained sets, relations and restricted sum sets. The original estimates still hold. We obtain a graph of exponent at least $`\alpha-32\tau`$ and at most ten sets $`L_i`$ as in the proof of (10). Each $`\ell\in L_i`$ takes at least exponent $`g-32\tau`$ of elements of $`\mathcal D_*`$ by translation into a set $`S_i`$ of exponent at most $`\alpha+96\tau\le g+97\tau`$.

For each $`\ell`$, count pairs $`(d,k)`$ with $`d+\ell\in S_i`$, $`d+k\in\mathcal D`$, $`d\in\mathcal D_*`$ and $`k\in K'`$. Their cardinality exponent is at least $`g+\kappa-35\tau`$. Since $`|K'|`$ has exponent at most $`\kappa`$, at least exponent $`\kappa-35\tau`$ of choices for $`k`$ each have at least exponent $`g-35\tau`$ of witnesses $`d`$, by discarding those below half a uniform lower bound on the average.

Over every $`\ell\in L_i`$ the shifts $`\ell-k`$ just produced form a set $`T_i`$ of size at most exponent $`\kappa+\Delta+167\tau`$. Indeed for $`t\in T_i`$ the intersections $`(t+\mathcal D)\cap S_i`$ have size at least exponent $`g-35\tau`$. By Cauchy–Schwarz pairwise intersections on average have size at least exponent

```math
 2(g-35\tau)-(g+97\tau)=g-167\tau .
```

Fixing one $`t_0`$ and keeping intersections of at least half that average loses at most $`167\tau`$ in the exponent of $`|T_i|`$, since any intersection has exponent at most $`g`$. The retained differences $`t-t_0`$ are counted by the bound $`p(200\tau)`$ for the original sequence.

As in (9), for each $`\ell-k_0`$ with $`k_0\in K'`$ we have at least exponent $`\kappa-35\tau`$ of representations in $`T_i+(K'-K')`$. Thus

```math
 \begin{aligned}
 \log_M|L_i-K'|
 &\le(\kappa+\Delta+167\tau)+(\kappa+4\Delta+10\tau)-(\kappa-35\tau)
 \\ &=\kappa+5\Delta+212\tau .
 \end{aligned}
```

The union of all $`L_i`$ therefore expands $`-K'`$ by a factor of exponent at most $`5\Delta+214\tau`$. Apply the growth argument in (9) for at most ten summands. Since $`\kappa\le g+\tau`$, the interpolation of the two projections used in (10) gives (C).

## 3. Passing back to the original graph

Let the **outer** graph have deficit at most $`e`$, where $`200^{1699}\cdot30e\le10^{-6}`$. Use (B) and construct $`E`$ by the conditional typical-word argument of (12), keeping the smaller height bound there. In terms of the outer scale $`B_0`$, the size exponent of $`E`$ is $`a'`$ and its ordinary projection cap is $`b_*`$. For the selected parameter $`u`$, each occurring value has at most exponent $`a'-1+16e`$ of preimages in $`E`$, and at least exponent $`g-1`$ of preimages in the outer power. The former uses the lower bound on conditional entropy in (B) and the latter uses unconditional projection entropy at most one.

On the **inner** scale $`B_0^{b_*}`$ the graph $`E`$ has deficit at most

```math
 \alpha-\frac{a'}{b_*}\le\frac{4\alpha+15}{b_*}e\le30e .
```

Apply section 2 with input bound $`30e`$ and $`w=u`$. It yields a level $`30e\le\tau\le10^{-6}`$. If the inner argument takes a power, take the same power of the outer graph and of $`E`$, so all fiber bounds just obtained persist. Use $`B_0`$ for the updated outer scale. We have a subgraph $`E'`$ whose outer size exponent is at least $`b_*(\alpha-32\tau)\ge a-32b_*\tau`$. Consequently $`U=P_u(E')`$ satisfies

```math
 \begin{aligned}
 \log_{B_0}|U|
 &\ge a-32b_*\tau-(a'-1+16e)
 \\ &\ge1-32b_*\tau-23e\ge1-34\tau,
 \\ \log_{B_0}\left|\sum_{j=0}^4 u^j U\right|
 &\le b_*(\alpha+50\Delta+2141\tau)
 \le a+0.043 .
 \end{aligned}
```

The final bound uses $`b_*\le0.81`$, $`e\le\tau/30`$ and $`\tau\le10^{-6}`$. Lift to all outer lines projecting into $`U`$. Their size exponent is at least $`g-34\tau\ge\alpha-35\tau`$. The new deficit is bounded by

```math
 35\tau\le 35\cdot200^{1699}\cdot30e\le10^{3920} e .
```

## 4. Six steps

If $`h\ge\alpha-10^{-24000}`$, the extremal sequence from (3) has initial deficit at most $`10^{-24000}`$. Apply section 3 six times, avoiding the previously selected parameters. The input condition is satisfied each time, since even after six steps the deficit bound $`10^{-24000+6\cdot3920}`$ is at most $`10^{-480}`$. Earlier estimates remain valid under restriction and powering.

By the injective map in section 5 of the proof,

```math
 5(\alpha-10^{-480})\le6(a+0.043).
```

This is impossible because $`12-7\alpha>12-7\cdot1.676=0.268`$ while $`6\cdot0.043=0.258`$. Hence $`h\lt\alpha-10^{-24000}`$, which suffices by the definition of the infimum.

The [arithmetic check](gap_check.py) verifies the rational bounds, the polynomial identities used at the root and the numerical budgets. It does not verify the entropy or combinatorial arguments.
