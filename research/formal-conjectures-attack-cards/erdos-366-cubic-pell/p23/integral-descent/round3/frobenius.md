# A prime forced by cubic reciprocity

For an integer $C\equiv3\pmod6$ put
$$
f(Z)=Z^3+5Z+C,\qquad B=500+27C^2 .
$$
Assume $B$ squarefree. Let $u\in\mathbb Q$, $H=1+B u^2$, and suppose
$$
v_2(H)\ge3,\qquad v_2(H)\not\equiv2\pmod3.
$$
**There is an odd prime $p$ such that $v_p(H)>0$, $3\nmid v_p(H)$ and $f$ is irreducible modulo $p$.** This excludes $H=6h^3$ even for rational $h$ with $v_2(h)\ge1$. In fact it excludes every $H=ch^3$ with positive cube-free integer $c$, $v_2(c)\in\{0,1\}$ and every odd prime dividing $c$ splitting completely in the splitting field of $f$, provided $8\mid H$ in $\mathbb Z_2$. Examples include $c=1,2,3,6,9,18$.

## Global obstruction

The discriminant of $f$ is $-B$. The polynomial is irreducible modulo 2 and splits into three distinct linear factors modulo 3. The splitting field $M$ has group $S_3$ by irreducibility and the nonsquare discriminant. Its quadratic subfield is $K=\mathbb Q(\sqrt{-B})$, with $M/K$ cyclic of degree three. The prime 2 splits in $K$ since $B\equiv7\pmod8$. Both primes over 2 have Frobenius of order three in $M/K$ by the reduction of $f$. Here and below Frobenius acts on the three distinct reduced roots by the residue-field power map.

The extension $M/K$ is everywhere unramified. Primes outside $B$ are unramified already over $\mathbb Q$ by separability modulo the prime. Every $p\mid B$ exceeds 3 and differs from 5, since $5\mid C$ would give $25\mid B$. The repeated root modulo $p$ is double, since a triple root would have to annul $6Z$ and $3Z^2+5$. The remaining simple root is rational modulo $p$ and lifts over $\mathbb Q_p$. Thus the local decomposition group in $S_3$ fixes one root and has trivial intersection with $A_3$. Finally $K$ is imaginary. By [Artin reciprocity for unramified abelian extensions, Corollary 3.5](https://math.uchicago.edu/~may/REU2016/REUPapers/Moreland.pdf#page=7), the Frobenius map on fractional ideals of $K$ annihilates principal ideals, as well as cubes of ideals since its target has order three.

Consider
$$
\beta=(1+u\sqrt{-B})/2,\qquad
\beta+\bar\beta=1,\qquad \beta\bar\beta=H/4.
$$
An ideal prime fixed by conjugation has class of order dividing two, since its product with its conjugate is principal. It contributes trivially. At a split prime the two valuations of $\beta$ are those of $\beta,\bar\beta$ at one chosen place. By their sum being one, either both valuations are equal and negative, or both are nonnegative with minimum zero. In the negative case the factor is a power of a rational principal ideal. In the nonnegative case only one prime can contribute, to the power $v_p(H/4)$.

At 2 this power is positive and nonzero modulo three. Its Frobenius contribution is nontrivial. As $(\beta)$ is principal, some odd split prime must also contribute nontrivially. It has positive depth prime to three in $H$, and its Frobenius is a 3-cycle. This proves the assertion.

For a hypothetical powerful $N$ followed by cube-full $N+1$, take $H=N+1$ when $N$ has squarefree part $B$. The same theorem applies to an earlier upper half $H$ with lower half $H-1=B u^2$ before a Pell step. In either case the conclusion concerns the coefficient of this particular $H$. If $H$ itself is cube-full the forced odd prime has depth at least four. In the degree-23 application with $23\mid B$, this also follows from cube-fullness of the final upper endpoint since every $p\mid H$ differs from 23 and the upper connector is $-23$ modulo $p$.

## An unbounded family for every prime cutoff

Fix any $R\ge5$. Impose $C\equiv213\pmod{15870}$, where $15870=2\cdot3\cdot5\cdot23^2$, and $C\equiv0\pmod p$ for every prime $7\le p\le R$ other than 23. These conditions define an arithmetic progression by the Chinese remainder theorem. Along it $v_{23}(B)=1$ since $B(213)=23\cdot53281$ and $23\nmid53281$. All other primes of the progression modulus divide no $B$. No odd prime at most $R$ can give the required 3-cycle. At 3 the polynomial splits, at 5 cubing is bijective, at 23 the discriminant vanishes, and at every other tested prime zero is a root.

Infinitely many $B$ on this progression are squarefree. Write $C=C_0+D n$ with $D$ its modulus. For $p\nmid D$ the quadratic in $n$ giving $B$ has at most two simple roots modulo $p$, hence at most two roots modulo $p^2$. Avoiding the square divisors up to any fixed cutoff $W$ retains a proportion at least $\prod_{p\ge7}(1-2/p^2)>0$ in the limit by CRT. For $1\le n\le Y$ any $p^2\mid B$ has $p\le c_D Y$ for a constant depending on the progression. The remaining bad count is at most
$$
2Y\sum_{p>W}p^{-2}+2\pi(c_D Y).
$$
Here $\pi(x)=o(x)$ already follows by upper bounding the density of primes by the density of integers coprime to a fixed primorial and letting the primorial grow, using divergence of the harmonic series in the Euler product. Taking $W$ sufficiently large then $Y$ large proves positive lower density among progression indices. Hence infinitely many lower squareclasses force an upper coefficient prime exceeding $R$ under the theorem's dyadic hypotheses. We make no assertion that all these classes pass separate local tests.

## A class passing the local marks at every odd degree

Take $C=213$, $B=1225463=23\cdot53281$, $H=6h^3$, $L=H-1=B u^2$ and $S=2H-1$. For an odd positive degree $j$, the lifted endpoints are $LQ_j(-S)^2$ and $HQ_j(S)^2$, with $T_j(S)+1=(S+1)Q_j(S)^2$. The [integer replay](frobenius.py) and [output](frobenius.json) verify the factors, the exceptional lifts, and the connector tests through prime 100.

There are two choices of local data. One choice meets the powerful and cube-full marks for **every odd degree** including one. The second has a left defect of depth one at 23 and meets both marks for every odd $j$ divisible by 23. Within each choice the same local points work simultaneously at all indicated degrees. At every finite place $53281\mid u$ locally, and in the first choice $23\mid u$ as well.

* At 2 take $h=4$, at 3 take $h=3$. The ratio $L/B$ is a unit square by its residue 1 modulo 8 or 3, respectively. The upper depths are 7 and 4. The lower half is a unit.
* At $p=53281$ take $u=p$. At 23 take $u=23$ in the first choice and $u=1$ in the second. At 7 take $u=7$. Lift $6h^3=1+B u^2$ starting with $h\equiv6674,3,3$ at $53281,23,7$ respectively. The derivative $18h^2$ is a unit. The lower depths are three at $53281$, three or one at 23, and two at 7. Since $S\equiv1\pmod p$, $Q_j(S)\equiv1$ and $Q_j(-S)\equiv(-1)^{(j-1)/2}j\pmod p$. This repairs the depth-one case whenever $23\mid j$.
* At every other prime up to 100 the replay supplies $h,u$ nonzero modulo $p$. At 5 choose $(4,1)$ modulo 5. Above 100, outside the preceding cases, the smooth projective cubic $6h^3=1+B u^2$ has at least $p+1-2\sqrt p$ points by [Hasse's bound, Theorem 7.3](https://math.mit.edu/classes/18.783/2022/LectureNotes7.pdf#page=1). Removing the point at infinity and at most five points with $hu=0$ leaves a unit pair.
* At the real place take any $h>1$ with $u=\sqrt{L/B}$.

For a unit pair in the third case, set $z+z^{-1}=2S$ in $\mathbb F_{p^2}$. The two roots are distinct since $HL\ne0$ modulo $p$. The recurrence gives
$$
Q_j(S)=\frac{z^j+1}{z^{(j-1)/2}(z+1)} .
$$
A zero at odd degree requires order $2d$ with $d$ odd, and then occurs precisely at odd multiples of $d$. Since $p\nmid d$, the zero of $z^d+1$ is simple. The maps from $z$ to $2S$ and from $h$ to $2S=24h^3-2$ have unit derivatives. Thus $Q_d(12h^3-1)$ has a simple zero in $h$ and can be made zero modulo $p^2$ by lifting $h$ one digit. At every odd multiple $dj$ the factorization $Q_{dj}(S)=Q_d(S) Q_j(T_d(S))$ gives at least the same depth. Choose any positive integral representative of the resulting $h$ residue, or of the original residue if no such $d$ exists. The equation lifts in $u$ by its unit derivative. The upper mark now holds at every odd degree and the lower connector is squared. At 5 the root has order three, so no adjustment is needed. For instance at 11 the initial $h=3$ has a simple defect in $Q_5$, and $h=80$ removes it.

### The fundamental index in finite approximations

Fix finitely many of these local conditions at arbitrary finite precision, adding the conditions at 2 and 5 if necessary. CRT gives a progression of positive $h$ and compatible residues for $u$. By including the one extra digit used above and the indicated exceptional depths, the marks at those places survive simultaneously at all the stated degrees. We can choose $S=12h^3-1$ to be the fundamental real coordinate in the ordinary integral Pell equation on the squarefree part of $S^2-1$.

Indeed an even index would force $H$ to be a square by $T_2(t)=2t^2-1$, contrary to $v_2(H)=7$. Index three would give $S=T_3(t)$, but $S\equiv2\pmod5$ and $T_3(t)=4t^3-3t$ takes only $0,1,4$ there. For $h\le Y$, any higher index $m\ge4$ gives $T_m(t)\le12Y^3$ with integer $t\ge2$. Since $T_m(t)\ge t^m$ by convexity applied to $t\pm\sqrt{t^2-1}$, there are only $O(Y^{3/4}\log Y)$ such traces. A fixed progression contains a positive proportion of all $h$, and $S$ increases strictly with $h$. This proves the assertion. The approximations give actual fundamental traces and the chosen finite congruences. The global obstruction proves that no such trace realizes the full equation $L=B u^2$ over the rationals with this $H$.

## Extending the local test to every positive degree

In the $C=213$ example the same local construction can meet the marks at **all positive degrees**, allowing a refinement of the selected lifts above. Keep the stated choices at $2,3,7,23,53281$. If $H$ has depth at least three, $T_n(-1)=(-1)^n$ gives divisibility of $H_n$ for odd $n$ or $L_n$ for even $n$ by $H$. If $L$ has depth at least two use $T_n(1)=1$. In the left-defect choice at 23 apply this argument after the first degree-23 step. For unit pairs elsewhere use the [root-of-unity lift](local-classes.md) for $X=4H-2$, then lift $h,u$ with the chosen residues. The adjustment to $X$ vanishes modulo $p$, preserving the special residue at 5. This establishes simultaneous marks for every positive degree in the first choice and every positive multiple of 23 in the second.
