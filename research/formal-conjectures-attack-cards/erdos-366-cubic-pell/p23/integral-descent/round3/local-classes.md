# An infinite family passing the local tests at every trace degree

Let $B>0$ be squarefree and suppose $3$ divides the class number of $K=\mathbb Q(\sqrt{-B})$. Put $a=4$ if $B\equiv7\pmod8$, and $a=1$ otherwise. There are infinitely many rational primes $\ell\nmid 6B$ for which, with $c=a\ell$, the equation

$$
H=ch^3,\qquad L=Bu^2,\qquad H-L=1
$$

has **no integral solution**. Nevertheless it admits integral local solutions at every finite prime, and a positive real solution, satisfying the following stronger conditions. Write $S=2H-1$, take the Chebyshev polynomial $T_n$ with $T_n(\cos\theta)=\cos(n\theta)$, and put

$$
L_n=\frac{T_n(S)-1}{2},\qquad H_n=\frac{T_n(S)+1}{2}.
$$

At each prime $p$ one can use **one pair** $(h_p,u_p)$ for every integer $n\ge1$ at once. Both outputs are nonzero, $v_p(L_n)$ is zero or at least two, and $v_p(H_n)$ is zero or at least three. This includes both the original pair at $n=1$ and the degree-23 pair at $n=23$.

If $23\mid B$, a second choice at 23 gives $v_{23}(L)=1$ and the same output conditions for all multiples of 23. This is a separate test with a genuine left defect. Both constructions allow an odd valuation of $H$ at a fixed place, preventing even predecessor trace index in integral approximations. Neither construction fixes the squarefree part of the upper connector.

## Choosing the primes

Let $M$ be 72 times the product of the distinct primes $p\ge5$ with $p\le100$ or $p\mid B$. Choose a unit $d$ modulo $M$ with $d\equiv1\pmod8$ and $ad\equiv1\pmod{M/8}$. The automorphism $\zeta_M\mapsto\zeta_M^d$ fixes $K$. Indeed $\mathbb Q(\zeta_8)$ contains $i,\sqrt2$. For each odd prime $r\mid B$, the quadratic Gauss sum $g_r=\sum_{j\bmod r}(j/r)\zeta_r^j$ satisfies $g_r^2=(-1/r)r$ and is fixed since $d$ is a square modulo $r$. For the identity, conjugation multiplies $g_r$ by $(-1/r)$, and in $g_r\overline{g_r}$ substituting $j=tk$ for $k\ne0$ gives inner sum $r-1$ at $t=1$ and $-1$ elsewhere, for total $r$. This handles the quadratic conductor also when $2\mid B$.

Choose a quotient of the ideal class group of $K$ of order three. [Class field theory for the trivial modulus](https://math.mit.edu/classes/18.785/2021fa/LectureNotes28.pdf#page=6) realizes it by an unramified cyclic cubic extension $E/K$, with the image of each prime class given by Frobenius. Conjugation acts on ideal classes by inversion since $\mathfrak a\overline{\mathfrak a}$ is principal. Thus it preserves the kernel and acts by inversion on the quotient. Consequently $E/\mathbb Q$ is Galois with group $S_3$. Its maximal abelian subextension is $K$, so $E\cap\mathbb Q(\zeta_M)=K$.

A nonidentity element of $\operatorname{Gal}(E/K)$ and the automorphism given by $d$ agree on this intersection. They therefore extend together to the compositum. [Chebotarev's theorem](https://math.mit.edu/classes/18.785/2015fa/LectureNotes25.pdf#page=6) gives infinitely many unramified primes $\ell>100$ coprime to $M$ in the resulting conjugacy class. Each satisfies $\ell\equiv d\pmod M$ and splits in $K$. Both primes of $K$ over $\ell$ have nonidentity image in the chosen quotient and hence **noncube** ideal class. This last condition matters if the class number is divisible by nine.

## The global obstruction

If $a=1$, an even $h$ gives $8\mid H$ and $Bu^2\equiv7\pmod8$, impossible unless $B\equiv7\pmod8$. Thus $H$ is odd and $A=1+u\sqrt{-B}$ has norm $\ell h^3$. Its ideal and the conjugate ideal are coprime since their sum of generators is two and the norm is odd.

If $a=4$, then $u$ is odd and $A=(1+u\sqrt{-B})/2$ is integral since $B\equiv7\pmod8$. Its norm is again $\ell h^3$, and its trace one gives coprimality even over two.

In either case, no inert or ramified prime can divide $(A)$ since it would also divide the conjugate ideal. At a split prime, only one of the two prime ideals can occur, with exponent equal to the exponent in the norm. Thus

$$
(A)=\mathfrak l\,\mathfrak a^3,\qquad \mathfrak l\mid\ell .
$$

This would make $[\mathfrak l]$ a cube, contradicting the construction. The argument allows $\ell\mid h$ and uses neither endpoint threshold.

## Local solutions with simultaneous marks

Use the degree-23 connector $F(X)=Q_{23}(X/2)$, so $X=4H-2$, $H_{23}=HF(X)^2$ and $L_{23}=LF(-X)^2$. We also arrange that $F(X)$ is a unit at every finite place in this choice of local points.

**Small primes and factors of $B$.** At each odd $p\mid M$, set $u=p$, $H=1+Bp^2$. Then $H/c$ is one modulo $p$ and, at 3, one modulo nine. It is a cube of a unit. For $p\ne3$ use the simple root one. At 3 the cubes of $1+3t$ are $1+9(t+3t^2+3t^3)$, with the parenthesis surjective on $\mathbb Z_3$ by Hensel lifting. If $p=2$ and $a=1$, use $u=2$ and take the cube root of the odd unit $H/c$. All these choices have $v_p(L)\ge2$. Since $T_n(1)=1$, the identity $T_n(S)-1=(S-1)P_n(S)$ with $P_n$ integral gives $v_p(L_n)\ge2$ and $H_n$ a unit, including at two. Also $X\equiv2\pmod p$ and $F(2)=1$.

**Places with deep upper half.** At two when $a=4$, take $h=2$, so $H=32\ell$ has depth five and $(H-1)/B\equiv1\pmod8$ is a square in $\mathbb Z_2$. At $p=\ell$ take $h=\ell$. At one further split prime $p>100$ outside $M\ell$ take $h=p$. Such a prime exists by Chebotarev. At both odd places $-1/B$ is a nonzero square modulo $p$, so $(H-1)/B$ is a square by Hensel lifting. The respective depths of $H$ are four and three. In every case $T_n(-1)=(-1)^n$ implies that $H_n$ for odd $n$, or $L_n$ for even $n$, is divisible by $H$. The other output is a unit and $F(X)\equiv F(-2)=-23\pmod p$ is a unit. All choices so far have rational integer $H>1$, so no output is zero.

**Every remaining prime.** Here $p>100$ and $p\nmid6Bc$. Over $\mathbb F_p$ the equation $Bu^2=ch^3-1$ is a nonsingular elliptic curve with one point at infinity. The [Hasse bound](https://math.mit.edu/classes/18.783/2022/LectureNotes7.pdf#page=1) gives at least $p+1-2\sqrt p>72$ points. Discard infinity, at most two points with $h=0$, at most three with $u=0$, and at most $2\cdot33=66$ with $F(4ch^3-2)=0$. The last polynomial has degree 33 with nonzero leading coefficient. Fix one remaining solution.

Write $\bar X=4ch^3-2$ at this solution. It differs from $\pm2$. A root $\bar z$ of $Z^2-\bar XZ+1$ in $\mathbb F_{p^2}$ is distinct from its inverse. Lift it in the unramified quadratic extension to the root of unity $z_0$ of the same order dividing $p^2-1$, by Hensel lifting. Frobenius fixes it or inverts it, so $X_0=z_0+z_0^{-1}\in\mathbb Z_p$. Set

$$
X=X_0+p^2,\qquad H=(X+2)/4,\qquad L=H-1.
$$

Both $h^3=H/c$ and $u^2=L/B$ lift by the nonvanishing derivatives at the selected solution. The lift $z$ of $\bar z$ satisfying $z+z^{-1}=X$ has $v_p(z-z_0)=2$, since $X-X_0=(z-z_0)(1-1/(zz_0))$ and the second factor is a unit. Consequently

$$
L_n=\frac{(z^n-1)^2}{4z^n},\qquad H_n=\frac{(z^n+1)^2}{4z^n}.
$$

Every positive lower depth is at least two. If $\bar z^n=-1$, uniqueness of the lift among roots of unity of order prime to $p$ gives $z_0^n=-1$. Thus $z^n+1$ is divisible by $p^2$, giving upper depth at least four. Neither output vanishes. Indeed every complex embedding of the algebraic number $X_0+p^2$ is real and exceeds two, whereas a sum of a root of unity and its inverse lies in $[-2,2]$. The selected unit condition on $F(X)$ is preserved.

**Real place and odd index.** At the real place take $u=1$ and the positive cube root of $(1+B)/c$. For finite approximations one may approximate each local $h$ by a single positive integer by Chinese remaindering, keeping $H=ch^3$ exact and the lower equation to the prescribed finite precisions. At the auxiliary split prime the odd depth three precludes a square $H$. An even predecessor index would force $H$ to be a square by $T_2(y)=2y^2-1$.

**Separate left defect.** For $23\mid B$ replace only the point at 23 by $u=1$, $H=1+B$. The cube root of $H/c$ lifts from one, and $v_{23}(L)=1$ by squarefreeness. Now $F(X)$ is a unit and $F(-X)$ has depth one because $F(-2)=-23$ and $F(Z)\equiv(Z+2)^{11}\pmod{23}$, so $F'(-2)\equiv0\pmod{23}$. Thus $L_{23}$ has depth three. The identity $T_{23m}=T_m\circ T_{23}$ preserves this lower depth or increases it for every $m\ge1$, with upper output a unit. In particular at $B=23$ one may choose $u=23$ for the original marks or $u=1$ for the repaired defect. Here the class number is three, as witnessed by the three reduced forms $[1,1,6]$, $[2,1,3]$, $[2,-1,3]$ of discriminant $-23$.

The two endpoint conditions thus survive every local test described above on one equation with fixed $B$ and $c$. The contradiction is to a single global integral lift. It leaves other coefficients and squareclasses open. In particular the independently chosen local upper units give no specified global squareclass for $F(X)$.
