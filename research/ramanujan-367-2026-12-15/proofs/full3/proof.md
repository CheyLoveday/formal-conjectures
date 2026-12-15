# The two-pole construction needs pole order at least fifteen

**Theorem.** Under the [fixed-block criterion](../full1/proof.md) with local degree seven, no Laurent polynomial of pole order $d\le12$ exists. In particular allowing several critical points to produce divisors at the same site does not rescue these orders. This is an obstruction to one construction. The desired lower bound $7/6$ at one fixed length remains open.

Indeed $d=3m$ where $m$ counts nonzero finite critical points. The first round rules out $m=1,2$ and the [second](../full2/proof.md) rules out $m=3$. Consider $m=4$. Group the points by their rational critical values. The [local proof](split.md) excludes all partitions with parts of size at most two. One part of size four would cost $4\cdot7=28$ in a polynomial fibre of degree 24. Only the partition $3+1$ remains.

## Three points with the same value

Let $t$ be the singleton critical point. It belongs to the quadratic field $K$ and $t^\sigma=t^{-1}$ by the rationality of its critical value and [reciprocal conjugation](../full1/proof.md). Replacing $P(T)$ by $P(tT)$ preserves that conjugation law. Subtract the common value and divide by the leading coefficient to obtain
$$
T^{-12}A(T)^7 B(T),\qquad
A=T^3+aT^2+bT+c,\qquad B=T^3+uT^2+vT+w.
$$
Here $A$ is the monic factor of the three critical points over the common value and $B$ is the remaining monic cubic. In particular $c^\sigma c=1$. We need the conjugation law only for $A$, whose roots did not change upon subtracting and dividing.

Apply $T\,d/dT$ and cancel $T^{-12}A^6$. The remaining derivative has its only root at 1 with multiplicity six, and leading coefficient 12. Thus
$$
7TA'B+TAB'-12AB=12(T-1)^6.
$$
In descending degrees from five to zero this gives
$$
\begin{aligned}
5a+11u+72&=0,\\
4au-2b+10v-180&=0,\\
3av-3bu-9c+9w+240&=0,\\
2aw-4bv-10cu-180&=0,\\
-5bw-11cv+72&=0,\\
-12cw-12&=0 .
\end{aligned}
$$

Put $H=25-11c^2$. It is nonzero since $c^2$ has norm one whereas $25/11$ does not. Solving the outer four equations gives
$$
u=(-5a-72)/11,\qquad w=-1/c,\qquad
V=Hv=450-72c-10au,\qquad U=Hb=(2au-90)H+5V.
$$
Clearing the middle two equations now forces
$$
\begin{aligned}
F&=121(3caV-3cUu-9c^2H-9H+240cH)=0,\\
G&=121(-2aH^2-4cUV-10c^2uH^2-180cH^2)=0 .
\end{aligned}
$$

## A trace obstruction

The exact identity used is
$$
\operatorname{Res}_a(F,G)
=-86815346805000000\,c^3(11c^2-25)^4 c^{10} J(c+c^{-1}),
$$
where the eleven coefficients of $J$ in **ascending** order are in [triple.json](triple.json). The trace $c+c^{-1}$ is rational. It must be a root of $J$, since all other factors are nonzero. The leading coefficient $12478125$ is a unit at 13, so every rational root would be integral at 13. Yet the residues of $J$ at $0,\ldots,12$ are
$$
5,6,1,11,2,5,4,5,12,8,9,4,6 .
$$
This contradiction rules out the last partition.

The [integer determinant check](triple.py) proves the identity by polynomial interpolation. The bidegrees in $(a,c)$ are at most $(3,4)$ and $(4,6)$. Four rows from $F$ and three from $G$ bound the degree in $c$ by 34. The right side has degree at most 31 after replacing each $c^{10}(c+c^{-1})^i$ by $c^{10-i}(c^2+1)^i$. At each of 35 values of $c$ the checker recovers the coefficients in $a$ by exact forward differences and evaluates the unchanged seven-row Sylvester determinant by permutations. This includes specializations with a degree drop. Equality at all 35 points suffices. The same program checks the residues.

~~~sh
python3 -E -B triple.py | diff -u triple.json -
~~~

See also the independent [symmetric subcase](symmetric.md). Its hypothesis is unnecessary for the theorem. At the next order even the coincident residual pattern $(T-1)^5$ has middle coefficient $-\binom{30}{15}$ in its sixth power divisible by 9. The same local test alone cannot discard all reductions. A repeated residue does not require repeated characteristic-zero roots.
