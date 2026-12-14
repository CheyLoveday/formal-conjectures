# Simultaneous local repairs at every trace degree

For **every** fixed positive integer $k$, there are infinitely many pairs of fixed endpoint classes for which all of the following hold.

* At each prime there is a single local trace parameter satisfying both prescribed classes and both required depths. Even the ratios to the reference endpoints are integral sixth powers at that place.
* The same classes have positive real points.
* There is no positive integral marked lift, even after relaxing from sixth powers to the two raw cube-free coefficients.

We can take the reference traces at fundamental index exactly $k$. This phenomenon tests a proposed implication from simultaneous local solubility. It is compatible with either answer to the original problem.

## Force a global failure

Write $N(A)=(T_k(A)-1)/2$, $H(A)=N(A)+1$. Fix a prime $\ell\nmid6k$. Choose an integer $A_0>1$ by the following compatible conditions
$$
A_0\equiv1\bmod8,\qquad A_0\equiv1\bmod p^2\quad(p\text{ odd},\ p\mid 3k),
\qquad A_0\equiv1+\ell\bmod\ell^2 .
$$
Write $N_0=N(A_0)$ and $H_0=H(A_0)$. At all primes dividing $6k$, $N_0$ has depth at least two and $H_0$ is a unit. But $\ell\parallel N_0$ since $T_k(1)=1$ and $T'_k(1)=k^2$ by the Chebyshev recurrence.

Strip the two cube parts separately, $N_0=a u_0^3$, $H_0=b v_0^3$ with $a,b$ cube-free. Every positive integral pair with these coefficients and gap one gives $b v^3-a u^3=1$. By [Bennett's Theorem 1.1](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3), $(u_0,v_0)$ is the unique positive solution. Its failed lower mark excludes every global marked lift. In particular different $A_0$ give different coefficient pairs by strict growth.

## Repair both endpoints at the same local parameter

For each prime $q$, we require
$$
N(A_q)=N_0 x_q^6,\qquad H(A_q)=H_0 y_q^6,
\qquad A_q,x_q,y_q\in\mathbb Z_q,
$$
where the endpoints are nonzero and have either zero valuation or the required depth at $q$. The unmodified reference works at all good primes and at the real place. At every remaining prime $q\nmid6k$ exactly one endpoint fails.

Over the odd local integers each endpoint has a factorisation $f(A)^e g(A)$ around $A_0$ with $e=1$ or $2$, $f(A_0)\equiv0\bmod q$, $f'(A_0)$ and $g(A_0)$ units. Indeed, for $k$ odd the factors are $(A\pm1)/2$ times $Q_k(\pm A)^2$ with matching signs as in [round one](../round1/argument.md). For $k=2r$ the two endpoints are
$$
N(A)=(A^2-1)U_{r-1}(A)^2,\qquad H(A)=T_r(A)^2 .
$$
The reductions have only simple roots at the applicable boundary signs $A=\pm1$, and all other roots are exactly double. To see this, put $A=(z+z^{-1})/2$ over the algebraic closure. Then $T_k(A)\mp1=(z^k\mp1)^2/(2z^k)$. The $z$-roots inside the square are simple, and the parameter map has ramification two exactly at $z=\pm1$. In particular one can take $f$ to be the boundary linear factor or the displayed unsquared polynomial, respectively.

Hensel lift $f(A_q)=q^6 f(A_0)$ with $A_q\equiv A_0\bmod q$. Then the deficient endpoint ratio is $q^{6e}$ times a principal unit, and the other endpoint ratio is a principal unit. Both units have sixth roots because $q\nmid6$. All multipliers are integral and the depths suffice. At 2 the unchanged parameter is odd. Thus the cube roots after stripping $a,b$ are $u_0 x_q^2,v_0 y_q^2$, with the required local divisibilities. This proves simultaneous local solubility for the very coefficients excluded above. The parameters may vary from prime to prime.

## Fundamental traces and what finite evidence can do

For integer $B\ge2$ and $s\ge2$ one has $T_s(B)\ge B^s$ by convexity. Thus at most $O(\sqrt Z\log(2Z))$ of the positive integers up to $Z$ are proper integral traces. The progression defining $A_0$ has positive density, so we may exclude all proper traces and still have positive density. For such $A_0$, the ordinary Pell solution with real coordinate $A_0$ and radicand the squarefree part of $A_0^2-1$ is fundamental. Passing to $T_k(A_0)$ preserves the radicand by the Chebyshev identity, so the resulting fundamental index is $k$. In particular there are $\gg_k X^{1/k}$ excluded coefficient pairs with reference $N_0\le X$, choosing $\ell$ once in terms of $k$ and using $T_k(A_0)\le(2A_0)^k$.

For any finite list of primes the local data can be matched to any fixed precision by CRT, even with the trace parameter restricted to fundamental integer values by the same count. Such a finite approximation gives neither the global equations nor the exact factorisations. The [finite controls](controls.json) exercise both a simple and a double zero. The original degree-23 condition has additional guards on its precursor. The [separate construction there](../round3/argument.md) is what addresses the specified precursor equations.

The [control program](controls.py) uses the trace recurrence independently of the factors used for lifting. The first proposed double-root control at $k=4$, $A=5$, $q=7$ was rejected by the exact-depth assertion. Indeed $T_2(5)=49$, so the upper endpoint already has depth four. It remains a negative control. At $A=9$ the corresponding value $161$ has depth one and the endpoint starts at depth two, as required. These small double-root examples test individual places only.
