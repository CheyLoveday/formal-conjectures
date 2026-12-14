# Averaging both coordinates before an odd step

Under the [round-four assumptions](../round4/argument.md), count all precursor solutions through $X$, with fixed $d,m$ and variable cube-free $C$. Keep $j=1$ in general and take $j=2$ if $4H-3$ is powerful away from $3m$. We prove the stronger bound
$$
O_{d,m}\left(X^{3/10}/(\log(2X))^{3j/4+1/12}\right).
$$
The improvement uses the variation in $C$ twice. The two sieves are **alternative upper bounds** on the same block. Their densities are never multiplied together.

## The range where both variables vary

Use $U=X^{1/5}$, $C=i l^2$, $g=\gcd(il,m)$ and $H=Av^3$, $A=i^4l^5/g^3$ as in round four. Thus $i,l$ are coprime squarefree. The tail $A>X^{9/10}$ already costs $O_m(X^{1/3-63/1000})$. The part with $l>X^{1/100}$ costs $O_{d,m}(X^{3/10-1/400})$ by summing the smaller of $U$ and $X^{1/3}i^{-4/3}l^{-5/3}$ up to constants. Indeed summing over $i$ first with cutoff $X^{1/10}l^{-5/4}$ gives $O(X^{3/10}l^{-5/4})$, including cutoffs below one. Now $i\le X^{2/25}$ costs $O_{d,m}(X^{1/5+2/25+1/100})$ by the uniform bound. All three exponents are less than $3/10$.

At fixed remaining $l$, break $i$ into dyadic intervals $I\le i<2I$. Thus $I\ge X^{2/25}/2$ and $P\ge i/(2m)>U^{1/3}$ for sufficiently large $X$ in terms of $m$. Write
$$
L=\log(2X),\qquad V_0=(X+1)^{1/3} I^{-4/3} l^{-5/3}.
$$
We may use the whole box of positive $v\le m V_0$ and all integers $I\le i<2I$ once a necessary residue test is derived. For a nonempty block $m V_0\ge X^{1/30}$. The coordinate lengths in both sieves are at least a constant times $X^{1/30}$.

## Uniform box sieve

For each of the two tests below use primes $q\nmid 6dml$ with forbidden density $\rho(q)\le 2/q$ modulo $q$ or $q^2$ in a rectangle of side lengths $B_1,B_2$. Take Selberg weights of level $z=X^{1/1000}$. Use the [square of the divisor sum](../round2/estimate.md#sifting-the-class-group-count) for the product of primes where the forbidden event holds. The Chinese remainder theorem gives multiplicative densities. For a squarefree least common multiple $n\le z^2$ of two weight indices the error from counting residue classes is at most
$$
O\big(n^2(B_1+B_2)+n^4\big).
$$
Indeed a single class modulo $n^2$ in the two coordinates has error $O((B_1+B_2)/n^2+1)$ and there are at most $n^4$ classes. Summing gives $O(z^6(B_1+B_2)+z^{10})$, which saves a fixed positive power relative to the area.

Before omitting primes of $l$, suppose the density sum through $w$ is $\kappa\log\log w+O_{d,m}(1)$. As in [round four](../round4/argument.md#varying-all-coefficients-before-a-trace-step), use $w=z^\eta$ and the product weights with a small absolute $\eta>0$. The expected log of the divisor is at most $2\sum_{q\le w}\log(q)/q$, so at least half of the product weight lies below $z$. Omitting the primes of $l$ costs at most
$$
W(l)=\prod_{q\mid l,\ q>3}(1-2/q)^{-1}.
$$
The resulting bound on the sifted count is $O_{d,m}(B_1 B_2 W(l)L^{-\kappa})$. Here $\sum_{l\ge1}l^{-5/4} W(l)<\infty$ by the Euler product.

## First test on the smaller lower variable

If $t\le U$, use $(i,t)$ and Bennett uniqueness at fixed $i,l,t$. Otherwise $b\le U$. In this second case the estimates for large $P$ in round four cost $O_{d,m}(U^{19/20+\epsilon}+U^{49/60+\epsilon})$ per $i$ aside from at most one solution per $b$. For these remaining solutions use $(i,b)$. With $\epsilon=1/100$ the discarded terms summed over $i$ fit inside $O_{d,m}(IU/L^{1/3})$.

For either lower variable $y=t$ or $b$, a prime $q\mid y$ requires $il^2h^3=1\bmod q$. At $q\equiv1\bmod3$ forbid $y=0\bmod q$ and $il^2$ a nonzero noncube. This leaves out the additional obstruction $q\mid i$, which only enlarges the count. The density is $2(q-1)/(3q^2)$ at these primes and zero elsewhere. Mertens in the progression gives $\kappa=1/3$. Thus the block count is
$$
\ll_{d,m} W(l)\,IU L^{-1/3}.
$$

## Second test on the two upper variables

Fix a divisor $g\mid m$ and test $(i,v)$ with $H=i^4 l^5 v^3/g^3$ modulo $q^2$ for $q\nmid 6dml$. Forbid exact depth one of $H-1$ and, if $j=2$, also of $4H-3$. On pairs of units the map $(i,v)\mapsto i^4v^3$ is onto, since $i=u$, $v=u^{-1}$ maps to $u$. Each unit therefore has exactly $\varphi(q^2)$ inverse images. Each bad factor accounts for $q-1$ unit targets and the two sets are disjoint already modulo $q$. Nonunits in either coordinate cannot give a root. The density is $j(q-1)^2/q^3$ at all eligible primes, so $\kappa=j$. Summing over the finitely many $g$ gives
$$
\ll_{d,m} W(l)\,X^{1/3} I^{-1/3}l^{-5/3} L^{-j}.
$$

Use the first test below $I=X^{1/10}l^{-5/4}L^{-3(j-1/3)/4}$ and the second above it. Both dyadic sums are geometric, bounded by a constant times the first bound at the crossover even if the crossover lies outside the interval of use. The resulting logarithmic exponent is $1/3+3(j-1/3)/4=3j/4+1/12$. Summing over $l$ now proves the assertion. The [finite residue audit](controls.py) checks the cardinalities of both events directly.
