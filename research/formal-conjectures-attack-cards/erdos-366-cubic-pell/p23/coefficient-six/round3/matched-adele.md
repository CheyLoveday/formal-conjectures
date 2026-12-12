# A marked local family preserves both global squareclasses

Put $h_0=2418$, $X_0=24h_0^3-2=339297087166$, $H_0=6h_0^3$ and $L_0=H_0-1$. We have
\[
H_0=2^4 3^4 13^3 31^3,\qquad L_0=23b_0,\qquad b_0=7\cdot526858831=3688011817.
\]
Let $q'=F(X_0)$ be the [certified prime](uniform-unit-signs.json), $\delta'=X_0-\alpha$, $\gamma^3=9(2+\alpha)$ and $\epsilon^3=6$. The two reference elements are $A_0=6h_0-\gamma$ and $B_0=h_0\epsilon-1$.

At every completion there is an integral local point on the same upper and lower coverings, with
\[
X=24h^3-2,\quad X-\alpha=\delta'v^2,\qquad
L=6h^3-1=23b_0^3t^2 .
\]
The points meet every original local fullness mark, the exact left defect $v_{23}(L)=1$, and $q'\mid\operatorname{Norm}(v)$. Additionally, $(6h-\gamma)/A_0$ and $(h\epsilon-1)/B_0$ are local squares in their corresponding algebras at every place. Thus every quadratic Hilbert pairing with either ratio is trivial on this family. This fixes both coefficient choices and both global squareclasses.

## Local repairs

Away from $7,526858831,q'$ and at the real place take $h=h_0$ and $v=1$. Then $t=1/b_0$ is integral at every such finite place, the upper half has the required depths, and every lower depth is zero or at least two after multiplying by its squared connector. At 23, $L_0$ has depth one and $F(-X_0)$ has depth one, giving final lower depth three. The place 13 retains $v_{13}(H)=3$. This is odd, so a positive integer lift with this valuation cannot have even predecessor index in a Chebyshev trace.

For $p=7$ or $526858831$, let $r_p\equiv h_0\bmod p$ be the simple root of $6r_p^3-1=0$. The reference $L_0$ has depth one at $p$, hence $v_p(h_0-r_p)=1$. Take
\[
h_p=r_p+p^2(h_0-r_p).
\]
The new lower depth is three. In the matching component of the lower cubic field $\epsilon=r_p^{-1}$, and $(h_p\epsilon-1)/B_0=p^2$. In all other components the denominator is a unit and the ratio is one modulo $p$. The upper ratios $(X-\alpha)/\delta'$ and $(6h_p-\gamma)/A_0$ are also one modulo $p$ since $F(X_0)\equiv F(2)=1\bmod p$. The upper endpoint is a unit. Taking norms from the lower cubic algebra shows that $L/L_0$ is a square of depth two, so $t$ is integral after dividing its square root by $b_0$.

At $q'$, lift the unique root $r\equiv h_0\bmod q'$ of $F(24r^3-2)=0$. The derivative is a unit, since the cyclotomic root is simple and $q'\nmid72h_0^2$. Then $v_{q'}(h_0-r)=1$. Use
\[
h_{q'}=r+q'^2(h_0-r).
\]
At the selected root $\gamma=6r$, $(6h_{q'}-\gamma)/A_0=q'^2$. At the other places over $q'$ it is one modulo $q'$. In the matching component of $K$, $(X-\alpha)/\delta'$ is $q'^2$ times the unit
\[
\frac{h_{q'}^2+h_{q'}r+r^2}{h_0^2+h_0r+r^2}\equiv1\pmod{q'} .
\]
This uses the exact cubic difference. All other components have unit ratios that reduce to one. Thus $F(X)$ has depth three at $q'$, the upper endpoint has depth six there, and $v_{q'}(\operatorname{Norm}v)=1$. The lower cubic ratio is one modulo $q'$ since $L_0$ is a unit there. Both predecessor halves are units at $q'$.

At all modified odd places the asserted squares lift by Hensel's lemma. The strict positivity condition holds at the real place. The [arithmetic replay](matched_adele.py) verifies the exact factorizations, the marked depths and the finite Hensel data modulo the fourth power of each modified prime. Chinese remaindering gives arbitrarily precise simultaneous finite approximations to these local points, including the depth at 13. Existence of a single global point on both fixed coverings with both fullness marks remains open.
