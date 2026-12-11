# Cubic phases on a last index-three step

Write $2N+1=T_k(F)$ on the canonical integer Pell orbit. If $3\mid k$, take $A=T_{k/3}(F)$. The identity $T_3(A)=4A^3-3A$ forces $A$ odd, with $A>1$ for a positive start. Put $H=(A+1)/2$. The two endpoints are $(H-1)(4H-1)^2$ and $H(4H-3)^2$. This reduction covers all indices divisible by three, including those with other prime factors.

Both cases have the form $E=JW^2=hR^3$, with $h$ the positive cube-free part, $R>0$, and $W=4J+3\sigma$. For the left endpoint $J=H-1,\sigma=1$. For the right endpoint $J=H,\sigma=-1$. We classify every integral trace with the chosen endpoint phase. This lets the other endpoint have arbitrary size and prime support.

## A small divisor on a cubic equation

Write $R/W=m/n$ with $m,n>0$ coprime. Multiplying $J/W=h(m/n)^3$ by the denominators gives

$$J D=3\sigma h m^3,\qquad D=n^3-4h m^3.$$

The sign of $D$ is $\sigma$, and $\gcd(D,m)=1$. Therefore $|D|$ is a positive divisor of $3h$. For each such $d$, solve $X^3-4hY^3=d$ in integers. On the left use $(n,m)=(X,Y)$; on the right use $(n,m)=(-X,-Y)$. Test positivity, coprimality, $J=3h m^3/d$, $W=4J+3\sigma$, and $R=Wm/n$ integral. Verify $E=hR^3$ and the original two positive half-traces. Prime-certified factorisations check both fullness predicates at that same start. In the $h=2$ case the polynomial splits. Set $z=X-2Y$ so that $z(X^2+2XY+4Y^2)=d$. Every integral solution has $z>0$ dividing $d$. The quadratic $12Y^2+6zY+z^2-d/z=0$ gives the complete finite solution list.

## Independent coefficient allocation

Take $g=\gcd(J,W)=\gcd(J,3)$, so $g=1$ or $3$. Every prime of $h$ is allocated to exactly one of the coprime factors $J/g=c s^3$ and $W/g=e t^3$. An exponent $r=1,2$ in $h$ becomes exponent $r$ in $c$ when assigned to the first, or exponent $3-r$ in $e$ when assigned to the second. This gives $2^{\omega(h)}$ allocations. Then $e t^3-4c s^3=3\sigma/g$. Conversely test the exact $g$, positivity and both endpoints. The second program solves these original binary forms and compares every lifted pair. Both programs use PARI/GP's unconditional Thue initialization. They differ in their reduction, coefficients, admissible constants and inverse. [PARI/GP reference](https://pari.math.u-bordeaux.fr/dochtml/html-stable/General_number_fields.html#thueinit)

## Arbitrarily large phase primes on perfect powers

If a genuine witness has $N+1=z^{2^s3^t}$ with $s\ge0,t\ge1,z>1$, its left cube-free coefficient contains at least $t(s+1)$ distinct primes. For each $1\le i\le t,0\le j\le s$ there is a prime $\ell$ with exact order $2^j3^i$ for $z$ modulo $\ell$, and $v_\ell(N)$ is nonzero modulo three. In particular all are $1\bmod3$. In the mirror case $N=z^{2^s3^t}$, the right cube-free coefficient contains at least $t$ distinct primes, with respective orders $2^{s+1}3^i$.

For the first case inspect the cyclotomic factors of $z^{2^s3^t}-1$ with indices $d=2^j3^i$. At $j=0$ these are $w^2+w+1$ with $w=z^{3^{i-1}}$; at $j>0$ they are $w^2-w+1$ with $w=z^{2^{j-1}3^{i-1}}$. Each factor is odd and has 3-adic depth zero or one by reduction modulo 9. A prime $\ell>3$ in this factor has exact order $d$, because $\ell\nmid 2^s3^t$ and $X^{2^s3^t}-1$ has simple roots over its residue field. It divides no other factor. If all these primes had exponents divisible by three, this cyclotomic factor would have to be a cube or three times a cube.

For $w>1$, the positive solution to $w^2+w+1=y^3$ has $w=18,y=7$ by the Ljunggren classification. The minus sign is obtained by replacing $w$ by $w-1$, which gives $w=19$ for $w>1$. To solve $w^2+w+1=3y^3$, put $X=12y,Y=12(2w+1)$. Then $Y^2=X^3-432$. The rational numbers $(36+Y)/(6X)$ and $(36-Y)/(6X)$ have cubes summing to 1. Fermat's theorem at exponent three forces a zero coordinate. Thus $w=1$ or $-2$, with the positive minus-sign case $w=2$. In the first case of the theorem these exceptions can arise only at base $z=2,18,19$, respectively. The starts $z^3-1$ then have a singleton at $7,17,127$, respectively, which persists upon raising $z^3$ to any power of 2 and 3 by lifting the exponent at that odd prime. Thus all required factors contribute primes, and their orders separate them. [Persson, introduction and Ljunggren reference](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6836-11512_2007_Article_BF02590466.pdf#page=1)

For $N+1=z^{2^s3^t}+1$, take the factors with $d=2^{s+1}3^i$. They equal $w^2-w+1$ at $w=z^{2^s3^{i-1}}$. The same order argument applies inside $z^{2^{s+1}3^t}-1$. The exceptional base $z=19$ requires $s=0$ and then $19^3+1$ has a persistent singleton at five. For $z=2,s=0$, at $t=1$ the right endpoint is 9. For $t\ge2$ the singleton at 19 in $2^9+1$ persists under the further odd powers of three. Only genuine original sources are covered.

## Executed classification

PARI/GP 2.17.3, with certified initialization, returned 959 integer rows for the 8,605 positive divisor constants attached to the 833 cube-free coefficients $1\le h\le1000$, including the elementary reducible rows. The inverses gave 57 positive oriented sources on 53 distinct traces. Of these 26 use the left endpoint and 31 use the right. Direct prime-certified endpoint factorizations reject all 53 pairs. The independent coefficient-allocation implementation solved 5,906 primitive-possible equations for the same population, including the reducible forms through PARI, and recovered all 57 original rows and their deficiencies. At $h\le100$ the counts were 85 phases, 647 divisor constants, 110 integer rows, and 17 oriented lifts on 15 distinct traces. The independent check used 446 equations. These classifications run over all values of $A$, with no leastness condition.

For $h=1$, the positive normalized constant 1 gives only $(X,Y)=(1,0)$, and the constant 3 gives only $(-1,-1)$. The latter yields $H=1,N=0$ in the right-hand orientation. Thus every positive last-tripling trace has both endpoints noncubes even before imposition of either fullness condition. The controls at $A=3,5,7$ return $N=49,242,675$, including the 3-full successor $243$ with a left singleton at 2. The largest start in the $h\le1000$ ledger is $15\,256\,100\,239\,164\,680\,895$, whose successor has $h=847$ and whose left and right endpoints have singletons at 5 and 7, respectively. A strict source with index divisible by three must have both cube-free coefficients greater than 1000.

Run `python3 endpoint_phase.py 1000 > phase-1000.json` and `python3 endpoint_phase_check.py phase-1000.json 1000` to replay the main and independent calculations.
