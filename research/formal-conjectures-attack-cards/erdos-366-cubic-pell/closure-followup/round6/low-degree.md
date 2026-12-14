# An upper half that is a cube excludes factors 3 and 5 in the degree

Let $H>1$ be integral, $S=2H-1$, and $H_j=(T_j(S)+1)/2$. Neither $H_3$ nor $H_5$ is a cube. By Chebyshev composition, any trace of positive integral degree divisible by 3 or 5 can be evaluated with that prime as its last step. If the resulting coordinate is odd and greater than one, the earlier integer coordinate is also odd and greater than one. For odd $p$, $T_p(s)\equiv s\bmod2$, and $T_p(1)=1$. Thus a final upper half that is a cube forces the total Chebyshev degree to be prime to 15. This restriction does not require the lower mark or a condition on which side was deficient.

## Degree 3

Here $H_3=H(4H-3)^2$. Since $\gcd(H,4H-3)\mid3$, an upper cube gives $H=3^i h^3$ with $h>0$ integral and $i=0,1,2$.

- If $i=0$ and $3\nmid H$, then $4h^3-3=z^3$. The binary cubic $z^3-4h^3=-3$ has just $(z,h)=(1,1)$, giving $H=1$.
- If $i=0$ and $3\mid H$, then $v_3(H)\ge3$ and $v_3(4H-3)=1$, giving a final valuation not divisible by three. The same argument works if $i=2$, since $v_3(H)\ge2$ and $v_3(H)+2\equiv1\bmod3$.
- If $i=1$, then $H_3=(3h)^3(4h^3-1)^2$. The binary cubic $z^3-4h^3=-1$ has just $(z,h)=(-1,0)$.

## Degree 5

Here $H_5=H Q_5(S)^2$ with $Q_5(S)=4S^2-2S-1$. The gcd of $H$ and $Q_5(S)$ divides 5. If $5\mid H$ then $Q_5(S)=5-20H+16H^2\equiv5\bmod25$, so it has exact 5-depth one. Consequently an upper cube requires $Q_5(S)=y^3$ when $5\nmid H$, or $Q_5(S)=5y^3$ when $5\mid H$.

Set $t=4S-1$, $\epsilon=(1+\sqrt5)/2$, and $\alpha=(t+\sqrt5)/2$ in the integer ring of $\mathbb Q(\sqrt5)$. The norm of $\alpha$ is $(t^2-5)/4=Q_5(S)$. The only possible common prime ideal of $\alpha$ and $\bar\alpha$ is the ramified prime above 5, since their difference is $\sqrt5$. If $5\mid t$ then $v_5((t^2-5)/4)=1$. Otherwise the valuation is zero. The class group is trivial by the Minkowski bound $\sqrt5/2<2$.

The positive fundamental unit is $\epsilon$. A smaller unit $1<v<\epsilon$ with norm $-1$ would have trace in $(0,1)$. With norm $+1$ it would have trace in $(2,\sqrt5)$. Neither interval contains an integer. Also $\alpha=2S-1+\epsilon\equiv\epsilon^2\bmod2$, where $\epsilon$ has order 3 in $\mathbb F_4^\times$. Every nonzero cube modulo 2 is 1, and $\sqrt5$ is 1 modulo 2. Thus in either norm case the unit can be chosen as $\epsilon^{-1}$ by absorbing its remaining cube into the generator.

Write $\gamma=(a+b\sqrt5)/2$, $C=a^3+15ab^2$, and $D=3a^2b+5b^3$. In the case $Q_5(S)=y^3$, the conjugate ideals are coprime, hence $\alpha=\epsilon^{-1}\gamma^3$. Equating coordinates gives
$$
C-D=8,\qquad t=(-C+5D)/8,\qquad y=(5b^2-a^2)/4.
$$
The first equation has three integral pairs $(a,b)$. The corresponding $(S,y)$ are $(-18,11),(1,1),(0,-1)$.

In the case $Q_5(S)=5y^3$, the ideal of $\alpha$ is $(\sqrt5)$ times an ideal cube because the valuation at the ramified prime is one. Thus $\alpha=\sqrt5\,\epsilon^{-1}\gamma^3$, giving
$$
-C+5D=8,\qquad t=5(C-D)/8,\qquad y=(a^2-5b^2)/4.
$$
The equation $a^3-15a^2b+15ab^2-25b^3=-8$ has only $(a,b)=(-2,0)$, yielding $(S,y)=(-1,1)$. None of the outputs in either norm case has $S>1$.

At $S=-18$ the connector is $11^3$, and at $S=-1$ the 5-ramified connector is $5\cdot1^3$. At $S=1$ both steps have cube upper output, but $H=1$ means the lower half is zero. The exclusion concerns cube successors. A cube-full successor can have prime exponents not divisible by three.

The [GP script](low-degree.gp) uses the [unconditional Thue flag](https://pari.math.u-bordeaux.fr/dochtml/html-stable/Polynomials_and_power_series.html#thueinit) to compute the full solution sets, checks the inverse substitutions, and writes the [exact output](low-degree.json). Replay it with the command below.

    gp -q -f low-degree.gp | cmp - low-degree.json
