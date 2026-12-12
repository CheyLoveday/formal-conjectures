# Hilbert reciprocity excludes every even coefficient-six parameter

Let $K=\mathbb Q(\alpha)$ with $\alpha=2\cos(\pi/23)$, $F$ its monic polynomial, $\beta=2+\alpha$ and $\delta=646-\alpha$. Put $q=\operatorname{Norm}_{K/\mathbb Q}(\delta)=8163464078754032316632794368121$. The theorem is that
$$24h^3-2-\alpha=\delta v^2,\qquad v\in K,$$
has no positive even integer $h$. Every solution with $h$ a positive integer also has $h\equiv3\bmod q$. The proof uses two explicitly checked units, with no class-group or elliptic rank assumption.

## The element to which reciprocity applies

Take $M=K(\gamma)$ with $\gamma^3=9\beta$. The absolute norm of $\beta$ is 23. The prime $(\beta)$ is the unique prime above 23 and has valuation one on $\beta$. In particular the cubic equation is irreducible by Eisenstein there. At primes of $K$ above 3, $3$ is unramified and $\beta$ is a unit. The integral generator $\eta=\gamma^2/3$ has $\eta^3=3\beta^2$, also Eisenstein there. Thus at 3 and 23 there is one prime of $M$ above each prime of $K$, with residue degree one.

For a putative solution define
$$r=\frac{6h-\gamma}{18-\gamma}\in M^\times.$$
The numerator has relative norm $9\delta v^2$ and the denominator has relative norm $9\delta$. Hence $\operatorname{Norm}_{M/K}(r)=v^2$. The coefficient $v$ is nonzero because $24h^3=\beta$ is impossible. At every real embedding of $M$, both $6h-\gamma$ and $18-\gamma$ are positive. Indeed their cubes before subtraction have differences $9\delta v^2>0$ and $9\delta>0$, respectively. Thus $(r,u)_w=+1$ at every archimedean place $w$ for any global unit $u$.

At each odd finite prime of $K$ away from 3, 23 and $(\delta)$, the polynomial of $\gamma$ is separable modulo that prime because its discriminant $-27(9\beta)^2$ is a unit. A positive valuation of $6h-\gamma$ can occur at only one degree-one factor of the local residue algebra, namely the component having the simple root $\gamma\equiv6h$. Its valuation equals the valuation of the relative norm and is even. The denominator is a unit there. At primes above 3 and 23 the residue degree is one and the square relative norm forces $r$ to have even valuation. As $u$ is a unit, the odd local Hilbert symbol is $+1$ at all these places. This leaves the dyadic places and the three places over $(\delta)$.

## Dyadic places

The prime 2 is inert in $K$ and its residue field is $\mathbb F_{2048}$. The cubic $t^3-9\beta$ is separable modulo 2 with one root in that field, since cubing is bijective on $\mathbb F_{2048}^\times$. The other factor is irreducible of degree two. The two completions of $M$ at 2 are therefore unramified of absolute residue degrees 11 and 22. For a local unit $u$, raising it to the odd power $m=2^{22}-1$ preserves its squareclass and makes its residue one in both fields. Write $b(u)=(u^m-1)/2\bmod2$ in their product of residue fields. Directly
$$\frac{r-1}{2}=\frac{3h-9}{18-\gamma},\qquad
\frac{r-1}{2}\bmod 2=
\begin{cases}
\gamma^{-1} & h\text{ even},\\
0 & h\text{ odd}.
\end{cases}$$

For units $1+2a,1+2b$ in an unramified dyadic field the Hilbert symbol has bit $\operatorname{Tr}_{k/\mathbb F_2}(\bar a\bar b)$. For a unit $a$, use the Eisenstein uniformizer $\theta=\sqrt{1+2a}-1$. The norm of $s+t\theta$ is $s^2-2st-2at^2$. For a norm congruent to one modulo 2, $s\equiv1\bmod2$, so the congruence modulo four is $\bar b=\bar t+\bar a\bar t^2$. This congruence is soluble exactly when $\operatorname{Tr}(\bar a\bar b)=0$. The derivative of $t+at^2$ is a unit, so Hensel lifts a solution to the exact norm of $1+t\theta$. If $a$ is even, the square root of $1+2a$ gives a split or unramified quadratic algebra, and its norm includes all units.

The checked dyadic bit for each of the two units is one for even $h$ and zero for odd $h$. The certificate computes the trace of $\gamma^{-1}b(u)$ in the product of both residue fields. The relative trace in basis $(1,\gamma,\eta)$ is three times the constant coefficient. The final trace to $\mathbb F_2$ is the trace of multiplication on the eleven-dimensional residue field of $K$.

## The three roots over the selected prime above $q$

The positive integer $q$ is prime by the included Lucas certificate. Its prime $(\delta)$ has residue degree one, residue value $\alpha=646$ and valuation one on $\delta$. At this prime $9\beta\equiv18^3$. For the chosen primitive cube root $\zeta$ modulo $q$, the three local factors of the polynomial of $\gamma$ have simple roots indexed by $\gamma_i\equiv18\zeta^i$ for $i=0,1,2$. The cover forces $(6h)^3\equiv 18^3$, so $6h$ matches exactly one index $i$. The denominator has valuation one at index zero and vanishes at no other index. The numerator has odd valuation at the matching index and is a unit at the others, by its relative norm $9\delta v^2$. Thus the parity vector of $r$ at these places is $e_i+e_0$ even when the $q$-valuation of $v$ is arbitrarily large. In particular the matched index zero gives the zero vector.

For either unit $u$ let $\epsilon_i$ be the nonsquare bit of $u$ evaluated at $\alpha=646,\gamma=\gamma_i$. At the selected prime, the product of the three odd local Hilbert symbols has bit $\epsilon_i+\epsilon_0$. The two units have nonsquare vectors $(1,1,0)$ and $(1,0,1)$. Their required dyadic bits therefore match at index zero for odd $h$ and at no index for even $h$. Hilbert reciprocity gives the theorem. [Quadratic Hilbert symbol and reciprocity](https://www.ma.imperial.ac.uk/~anskor/arith_geom_files/TCCnotes.pdf#page=9)

## Witnesses and marked-source correspondence

The unit coefficients are the two triples in [the verifier](hilbert_units.py), in increasing powers of $\alpha$ for each entry. They are integral since $\gamma$ and $\eta$ satisfy monic polynomials over $\mathcal O_K$. Each has absolute norm one. The verifier calculates its relative norm for coefficients $A+B\gamma+C\eta$ as
$$A^3+9\beta B^3+3\beta^2 C^3-9\beta ABC,$$
then uses the determinant of multiplication for the absolute norm. Its receipt records the independent local evaluations and explicit excluded residue indices. The known exact point $h=3,v=1$ gives $r=1$ and satisfies the reciprocity conditions. [Arithmetic certificate](hilbert-units.json)

For the fixed prime $q=F(646)$ the preceding orientation sieve identifies $\delta$ as the prime generator for every integral positive source in the branch. If $H=6h^3$ and the upper endpoint is cube-full, then $h$ must be even because $F(24h^3-2)$ is odd and $v_2(H)=1+3v_2(h)$. Thus the fixed-prime, coefficient-six marked case is excluded at every height, before any additional requirement at 23 or $q$. Consequently the earlier cube-class sieve excludes all marked cube-free coefficients $c\le23$ on the same fixed prime twist.

The independent PARI/GP replay uses absolute polynomial resultants of degree 33 instead of the relative norm determinant. It also computes the two dyadic trace summands separately. They are $(0,1)$ for the first unit and $(1,0)$ for the second. Both methods recover the same unit residues and signs at the three places over the selected prime. The checked norm-one identities suffice for unit status. The class-group computation used to locate the units supplies no premise to the proof. [Independent verifier](hilbert_review.gp) · [Independent exact results](hilbert-review.json)

The [earlier local points](../../round3/marked-ray-control.md#the-same-covering-with-h6h3) still meet the endpoint marks place by place. For the choice $h=4$ at 2 and $h\equiv3\bmod q$ at $q$, each unit gives bit one at the dyadic places and bit zero at $q$. Reciprocity prevents these local choices from arising from a single global integer. The other two root choices at $q$ are also excluded, one by each unit.
