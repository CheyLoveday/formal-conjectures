# An integral estimate and primes on both sides

Under the hypotheses and with the notation of the [short-interval proof](ramanujan.md), set $L=(\log N)^{1/4}$ and
$$
J(x,t)=\int_x^{x+t}\left(\frac1{\log u}-\frac1{2\log(u/2)}\right)\,du .
$$
For all $x$ in the first range and all but $O_\varepsilon(N\exp(-cL))$ integers $x$ in the second dyadic range, uniformly over the corresponding $h$,
$$
\pi_R(x+h)-\pi_R(x)=J(x,h)+O_\varepsilon(h\exp(-cL)).
$$
One may take $c=1/10$ for sufficiently large $N$. This is a refinement independent of abc.

**Proof.** Repeat the increment argument of that proof for integers $T\le t\le10N$. On a piece starting at $v\asymp N$ of length $w\ll N^{0.8}$, replacing $w/\log v$ by the integral of $1/\log u$ costs $O(w^2/(N\log^2 N))$ by differentiation. This and the error in [Guth and Maynard, Corollaries 1.3 and 1.4](https://arxiv.org/pdf/2405.20552#page=2) together cost $O_\varepsilon(w\exp(-L/2))$ at good starting points. The two logarithmic integrals for the upper and lower prime counts differ by $J(x,t)$ by a change of variables, up to an endpoint rounding error $O(1)$. The deterministic estimates apply on each piece of the longer increments as before.

For the almost-all assertion replace the grid ratio by $1+\exp(-L/4)$. There are $O(\exp(L/4)\log N)$ grid points. At either dyadic scale the exceptional set per length has cardinality $O_\varepsilon(N\exp(-3L/4))$ for large $N$, so the union has size $O_\varepsilon(N\exp(-L/3))$. Sandwich the two counts separately between their adjacent grid values. The integral variation on a mesh interval is $O(t\exp(-L/4))$ including rounding. Thus in either range
$$
D(x+t)-D(x)=J(x,t)+O_\varepsilon(t\exp(-L/4)).
$$
The integrand is at least $1/(3\log N)$ throughout $[N,12N]$ for large $N$. Therefore $J(x,t)-C_\varepsilon t\exp(-L/4)$ increases with $t$ over the required range. The same distant-tail comparison excludes $t>10N$ since $J(x,h)\le(1+o(1))N/\log N$ for $h\le x<2N$. Taking the minimum gives the integral estimate at $h$, since $0\le D(x)-\pi_R(x)\le T$ and $T\ll h N^{-\varepsilon/2}$. This proves the stated error.

**A concrete interval consequence.** For any fixed $17/30<\theta<1$ and every sufficiently large real $x$, both $(x,x+x^\theta]$ and $[x-x^\theta,x)$ contain a Ramanujan prime. On each side choose an integer-started subinterval of integer length $\lfloor x^\theta/2\rfloor$ strictly inside the requested interval. Its start is asymptotic to $x$ and the length exceeds the required power of that start for any $0<\varepsilon<\theta-17/30$. The positive main term dominates the error. This addresses the type of interval asked about in [this earlier question](https://math.stackexchange.com/questions/3578667/ramanujan-primes-in-short-intervals). No claim of first discovery is intended.
