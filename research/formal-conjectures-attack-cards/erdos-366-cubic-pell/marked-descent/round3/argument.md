# Even the two lower coefficients and the connector can pass together

Let $h_0$ be any positive multiple of six with $23\parallel L_0=6h_0^3-1$. Use the functions of [round one](../round1/argument.md) and subscript zero for evaluation at $h_0$. Put $M=L_0/23$. Choose squarefree $b$, cube-free $c$ and positive rational $w_0$ uniquely by
$$
M=b^3c^2 w_0^6,\qquad
v_p(b)=v_p(M)\bmod2,\quad
v_p(c)=2v_p(M)\bmod3
$$
with least nonnegative residues. For depths $0,1,2,3,4,5$ the corresponding depths of $w_0$ are $0,-1,0,0,0,0$, and adding six to the input adds one to the output. Thus the denominator of $w_0$ is exactly the product of the **simple** prime factors of $M$.

## A global exclusion for every failed reference point

**Fix $c$ alone.** If $h>0$ satisfies $6h^3-23c^2Y^3=1$ with $Y$ a positive integer, then $h=h_0$. Indeed put $d=\prod_{p^2\mid c}p$ and $e=c/d^2$. Then $c^2=d e^2 d^3$. Both $dY$ and $d b w_0^2$ are positive integers, the latter because each denominator prime of $w_0$ divides both $b$ and $d$. Both are second coordinates in
$$
6x^3-23d e^2 y^3=1 .
$$
[Bennett's uniqueness theorem](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3) forces equality of both coordinates. If $M$ has even one simple prime, $b w_0^2$ is nonintegral and this is impossible. If $M$ has none, the sole possible predecessor is $h_0$ and any simple prime of $F_0$ excludes it as a terminal step. There is no need to bound the height of a second solution.

## Nevertheless there are simultaneous integral points at every prime

Fix both $b,c$ and the actual values $F_0,G_0,H_0,L_0,N_0,N_0+1$. For each prime $p$, one common local $h$ gives
$$
L=23b^3 c^2 w^6,\qquad F=F_0 v^6,\qquad G=G_0 u^6
$$
with $h,w,u,v$ integral locally, $h\in6\mathbb Z_p$, the exact defect at 23 there and the required depths in both final endpoints at $p$. Even the ratios of the new $h,H,L,F,G,N,N+1$ to their corresponding reference values are sixth powers of elements of $\mathbb Z_p$. The choices can vary with the place.

* At every unproblematic place take $h=h_0$. This includes 2, 3 and 23. The 23 in the lower side is repaired by $G_0$. At the real place all ratios are one and $w_0>0$.
* If $p\parallel M$, solve $L(h)=p^6L_0$ with $h\equiv h_0\bmod p$. The derivative $18h_0^2$ is a unit. Here take $w=pw_0$, which clears the denominator at $p$. The lower depth becomes seven. Both connectors are units since $S\equiv1$ and $p\ne23$.
* If $p\parallel F_0$, solve $F(h)=p^6F_0$ with $h\equiv h_0\bmod p$. The upper depth becomes fourteen. Indeed $F_0$ is coprime to $H_0L_0$ and is one modulo 23, so $p\nmid138h_0$. The roots of $Q_{23}(X/2)$ are simple there. In the substitution $X=z+z^{-1}$ they come from the simple roots of $(z^{23}+1)/(z+1)$, none equal to $\pm1$. The derivative of $X=24h^3-2$ is a unit at $h_0$. Also $G_0$ is a unit because the final endpoints are consecutive.

These disjoint cases use the simple-root form of Hensel's lemma. At each changed place all unmodified factors have ratios in $1+p\mathbb Z_p$, hence sixth powers since $p\nmid6$. If $L/L_0=r^6$ set $w=w_0r$. This is integral in all cases. The endpoint identities give the claimed sixth powers, and no unlisted prime needs a change. Simultaneous finite congruences to any precision now follow by CRT. They do not give a global factorisation.

The obstruction also survives the [common unit test](../round2/joint-ray.md). In the cubic field $a^3=6$ the ratio $(ha-1)/(h_0a-1)$ is a local sixth power at every modified place. At an upper repair it is one modulo $p$ in every component. At a lower repair just one linear component has a nonunit denominator. All other components have ratio one modulo $p$, and the full norm ratio is $p^6$, so the remaining component is a sixth power as well. Thus the orientation and unit exponent from the reference can be kept. For the analogous algebra with $\alpha$ a root of $Q_{23}(X/2)$ the same proof works for $(4H-2-\alpha)/(4H_0-2-\alpha)$. At an upper repair exactly one linear component changes valuation and the norm ratio is $p^6$. This uses separability away from 2 and 23. These are local lifts of specific covers, not an assertion about every conceivable obstruction.

## How large is this obstruction?

For $1\le h_0\le Y$ there are $22Y/(6\cdot529)+O(1)$ references. The unique root modulo 23 is 3, and one of its 23 lifts solves the equation modulo 529. Exactly one $h_0$ can lead to a given $c$ by the same Bennett argument. By the [preceding count](../round2/estimate.md) at most $O(Y^{3/5}/(\log(2Y))^{1/3})$ references have $M$ powerful. Every other one gives a distinct globally excluded $c$ passing the specified simultaneous local tests. In particular $c\le M^2<Y^6$ gives $\gg Z^{1/6}$ distinct such coefficients up to $Z$. This is a lower bound on examples of the failed inference. It does not imply a positive proportion of all eligible coefficients.

We can force **both** coefficients beyond arbitrary bounds. For a large prime $\ell\equiv2\bmod3$ different from 2 and 23, impose $\ell\parallel M$ by taking a nonvanishing lift of the unique root modulo $\ell$. This condition and $6\mid h_0$, $23\parallel L_0$ combine by CRT. Then $\ell\mid b$ and $\ell^2\mid c$. If a simple failure at the reference connector is wanted too, impose $47\parallel F_0$ by a simple root lift at 47 independent of the preceding primes, excluding $\ell=47$. The [prior arrival construction](../../closure-followup/round2/argument.md) supplies the root. Even after any fixed finite set of local approximations, the [proper trace bound](../../p23/integral-descent/round3/argument.md#why-finite-tests-can-still-hit-fundamental-traces) allows fundamental traces in the resulting progression.

## An explicit control beyond both cutoffs

At $h_0=72$ one has $M=97369$ prime, $b=97369$, $c=9480722161$ and $w_0=1/97369$. There are eight distinct simple primes in $F_0$. The [producer](local.py) constructs all nine repairs to precision $p^{13}$ and checks sixth-power ratios after removing their exact valuations. It joins the selected residues at a single integer and forces an extra, untested lower failure at 7. [Exact rows and CRT integer](local.json)

Consequently even these stronger local tests can leave arbitrarily large false candidates. The global uniqueness proof disposes of this family. It does not force a shallow prime for an unknown $h$ that already meets every inherited mark.

## Extension to other prime degrees

Let $C$ be any fixed positive integer, and let $p\ge5$ be a prime not dividing $C$ for which $C$ is a cube modulo $p$. The same construction works with $H=Ch^3$ and degree $p$. Use $6\operatorname{rad}(C)\mid h_0$ and force depth one in $Ch_0^3-1$ at $p$ and an auxiliary $\ell\equiv2\bmod3$ prime to $6Cp$. Simple roots and CRT give a progression. The starting upper mark is automatic. Put $M=(Ch_0^3-1)/p$ and keep exactly the same $b,c,w_0$ formulas. Uniqueness now applies with coefficients $C$ and $pde^2$. At $\ell$ the denominator precludes a global solution. Again there are $\gg_{C,p} Z^{1/6}$ distinct such $c\le Z$.

At $p$, $Q_p(-1)=\pm p$ and $Q'_p(-1)$ is divisible by $p$ since its absolute value is $p(p^2-1)/12$ by the recurrence. Thus the final lower depth there is three. At a deficient lower prime other than $p$ the derivative $3Ch_0^2$ is a unit. At a simple upper connector prime the derivative argument uses $(z^p+1)/(z+1)$ and $12Ch_0^2$. Neither kind of repair occurs at a prime dividing $6Cp$. This proves the same assertions for the two local endpoints and their sixth-power ratios. The density argument using the preceding count was only needed for the stronger frequency statement at $(C,p)=(6,23)$.

The [independent checker](local_audit.py) rebuilds the endpoints directly in PARI, certifies the prime factors and verifies the local roots and the external failure. [Audit rows](independent.jsonl)

An initial checker draft put a GP quit line before the supplied rows and reused the polynomial variable as a local vector name. The expected-count assertion rejected the empty output. The reviewed version reads all nine rows before EOF, differentiates in the polynomial variable, and returns 13 checks including the three small places and the adverse control.
