# The connector generates a principal ideal

Let $H=1+B u^2>1$ with $B$ positive squarefree, $u$ a nonzero integer, $d=\sqrt{-B}$ and $z=ud$. Put $S=2H-1=1-2z^2$ and $Q_m=U_{(m-1)/2}-U_{(m-3)/2}$ for odd $m\ge1$, with $U_{-1}=0$. Suppose that $H$ is odd or $8\mid H$. This covers any predecessor of a cube-full upper half under an odd trace since $Q_m(S)$ is odd. Write $a=1$ in the odd case, $a=2$ otherwise, and $\beta=(1+z)/a$. In the latter case $B\equiv7\pmod8$ and $u$ is odd, so $\beta$ is integral.

Work in the maximal order of $\mathbb Q(d)$ or the fixed order $\mathcal O=\mathbb Z[\beta]$. In the odd case the discriminant of this latter order is $-4B u^2$, in the even case $-B u^2$. Thus every prime dividing $H$ is prime to the conductor. The same holds for every prime of $H'=H Q_m(S)^2$, since an odd divisor of $B u$ gives $S\equiv1$ and $Q_m(S)\equiv Q_m(1)=1$ modulo that divisor. In the odd case 2 is absent throughout. Consequently ordinary prime ideal factorisation applies to all the ideals below.

The Chebyshev identities give
$$
T_m(z)=zQ_m(-S),\qquad 1+T_m(z)=(1+z)Q_m(z)^2.
$$
For the first identity put $z=\cos t$ and use $Q_m(\cos 2t)=\cos(mt)/\cos t$ away from zero denominators, then extend as a polynomial. The second follows from the same identity with a half angle. Thus with the **signed** $u'=uQ_m(-S)$ we have
$$
\beta'=\frac{1+u'd}{a}=\beta\,\theta^2,\qquad
\theta=Q_m(z)\in\mathcal O,\qquad
\operatorname N(\theta)=Q_m(S).
$$
Indeed $1+B(u')^2=(T_m(S)+1)/2=H'$ by the double-angle identity. Taking norms gives the last equality since $Q_m(S)>0$. In particular $B$ is unchanged.

The trace of $\beta'$ is $2/a$, coprime to its norm $H'/a^2$. Hence each prime $\ell\mid H'$ splits and exactly one prime ideal $P_\ell$ above it divides $\beta'$. For inherited primes this is the prime already selected by $\beta$, since $\beta'=\beta\theta^2$. For new primes the element $\theta$ makes the choice. In additive notation for the ideal class group,
$$
\sum_{\ell\mid Q_m(S)} v_\ell(Q_m(S))[P_\ell]=0
$$
holds in the full group because the product ideal is $(\theta)$. In particular, if $H'=c'h'^3$ with $c'$ cube-free, taking classes of $(\beta')$ gives
$$
\sum_{\ell\mid H'} \big(v_\ell(c')-2v_\ell(a)\big)[P_\ell]=0
\quad\text{modulo three times the class group}.
$$
The first relation separates the connector contribution from the inherited half.

## One prime step

Suppose $m=p\ge5$ is prime and $p\mid H$. Then $\gcd(H,Q_p(S))=p$ and $v_p(Q_p(S))=1$. In fact $S=-1+2H$, $Q_p(-1)=(-1)^{(p-1)/2}p$, and $Q_p'(-1)=(-1)^{(p+1)/2}p(p^2-1)/12$ by the $U_j$ recurrence, so Taylor expansion works modulo $p^2$. If $[P_p]$ is nonzero modulo three times the class group, the principal relation forces a private prime $q\mid Q_p(S)$, $q\nmid H$, such that
$$
[P_q]\ne0\pmod{3},\qquad e=v_q(Q_p(S))\not\equiv0\pmod3.
$$
If there is only one such prime its weighted class is $-[P_p]$ modulo three times the group. The new upper depth is $2e$, so $q$ occurs in $c'$. If this particular upper half is cube-full, then $e\ge2$. A later step of degree divisible by $q$ can change its upper coefficient exponent again.

## Exact control

Take $B=31$, $u=7$, $H=1520=2^4\cdot5\cdot19$, $S=3039$ and $p=5$. Use the maximal order. The reduced primitive positive forms of discriminant $-31$ are $(1,1,8)$ and $(2,\pm1,4)$, by $a_{\rm form}\le\sqrt{31/3}$ and the reduced boundary convention. Hence the class number is three. An element of norm five would require $r^2+31s^2=20$ for integers $r,s$, which is impossible. Thus the prime above five has nonzero class modulo cubes. Here
$$
Q_5(X)=4X^2-2X-1,\quad \theta=-6077-14d,\quad
Q_5(S)=5\cdot7387201,\qquad u'=258637127.
$$
The single private prime has the opposite ideal class. Its upper depth is two. The inherited depth at five becomes three. This demonstrates the transfer and the need to test the actual depths separately. The [integer check](transport.py) verifies the arithmetic, primality and the oriented roots.
