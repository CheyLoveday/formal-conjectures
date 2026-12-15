# A separate obstruction at 5 for the symmetric construction

**Scope.** In the [order-twelve case of the two-pole criterion](../full1/proof.md), the set of four critical points cannot be stable under any involution $T\mapsto h/T$, even with $h$ in the algebraic closure. The proof needs only reciprocal conjugation of the critical polynomial and the zero middle coefficient. It makes no assumption on the number of distinct critical values. This independently rules out one construction for the $7/6$ target.

## The attempted map

Take a positive nonsquare rational $D$ and consider

$$
F(x)=\frac{x(x^2+B)^7 U(x^2)}{(x^2-D)^{12}},\qquad B>0,\quad \deg U\le4,
$$

with rational coefficients and $U(D)\ne0$. The pair $x^2=-B$ would share the value zero. Writing $Y=x^2$, the condition for the other two critical points to have $x^2=A$ with local degree seven is

$$
\big((15Y+B)(Y-D)-24Y(Y+B)\big)U(Y)
 +2Y(Y+B)(Y-D)U'(Y)=\lambda(Y-A)^6
$$

for some $\lambda\ne0$ and $A\notin\{0,-B,D\}$. Indeed the derivative is the left side times $(Y+B)^6/(Y-D)^{13}$. Degree comparison forces $\deg U=4$, so infinity is unramified. The coordinate $T=(x-\sqrt D)/(x+\sqrt D)$ sends the poles to zero and infinity, conjugation exchanges $T$ and $1/T$, and $x\mapsto-x$ acts by $T\mapsto1/T$. Thus the four critical points have the forbidden symmetry. In this particular case there is even a direct real obstruction. The monic critical polynomial is a product of two real reciprocal quadratics. On the unit circle its quotient by $T^2$ is real, so the average of the sixth power of that quotient is strictly positive. This average is the required zero middle coefficient.

## General symmetry, including a twist

Let $K$ be the quadratic coefficient field with conjugation $\sigma$ and write $Q=T^4+aT^3+bT^2+cT+e$ with $e\ne0$. By reciprocal conjugation,

$$
a^\sigma=c/e,\qquad b^\sigma=b/e,\qquad c^\sigma=a/e,\qquad e^\sigma=1/e .
$$

Assume the roots are stable under $T\mapsto h/T$ with $h\ne0$. Put $T=\sqrt h\,t$. The monic polynomial $q(t)=h^{-2}Q(\sqrt h\,t)$ has roots stable under inversion, so it has the form

$$
q=t^4+u t^3+v t^2+\eta u t+\eta,\qquad
\eta=\pm1,\qquad v=\eta v .
$$

Vanishing of the middle coefficient is invariant under this scaling. We have $e=\eta h^2$ and $c=\eta h a$. If $a=0$ then $c=0$, so $Q$ is quadratic in $T^2$ and the [quadratic obstruction](../full1/proof.md) applies directly. Explicitly, $b^2/e$ is rational and would solve $w^3+30w^2+90w+20=0$, Eisenstein at 5.

Otherwise $h=\eta c/a\in K$ and $h^\sigma=1/h$. Therefore $z=u^2=a^2/h$ is rational, and $v=b/h$ is rational as well because $v^\sigma=\eta v=v$.

For $\eta=-1$ the middle coefficient is $-10(2z^3+15z^2+18z+2)$. The only possible rational roots of the cubic are $\pm1,\pm2,\pm1/2$, all excluded by substitution.

For $\eta=1$ it is

$$
\begin{aligned}
C={}&v^6+30v^4(z+1)+120v^3z+90v^2(z^2+4z+1)\\
 &+120v(2z^2+3z)+20z^3+210z^2+180z+20 .
\end{aligned}
$$

Let $s=\operatorname{ord}_5 v$, $t_0=\operatorname{ord}_5 z$, allowing $+\infty$ for zero. If $\min(2s,t_0)<0$ and $2s\le t_0$, then $v^6$ has valuation $6s$ and every other term has valuation at least $1+6s$. This includes the tie $2s=t_0$. If $t_0<2s$ and $t_0<0$, then $20z^3$ has valuation $1+3t_0$ and every other term has strictly higher valuation. In particular $6s\ge 3t_0+3$. Both comparisons follow by assigning weights 1 and 2 to $v$ and $z$, since the weighted degree is at most six and only $v^6$ has coefficient prime to 5.

Hence $C=0$ would force $v,z$ integral at 5. Reduction modulo 5 gives $v\equiv0$. Reducing $C/5$ now gives

$$
-z^3+2z^2+z+4\equiv0\pmod5.
$$

The five residues at $0,1,2,3,4$ are $4,1,1,3,1$. This contradiction finishes the proof.

Run `python3 -E -B symmetric.py` to expand both polynomials by convolution and check the arithmetic. This is a proof about one family of rational maps. It does not bound the original fixed-block exponent from above.
