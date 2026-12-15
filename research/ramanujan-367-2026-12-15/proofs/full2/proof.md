# The cubic critical polynomial is impossible

**Round 2, full2.** Under the [two-pole criterion](../full1/proof.md) for $r=7$, pole order $d=9$ is impossible, even allowing arbitrarily many sites in a fixed block. Together with Round 1 this forces $d\ge12$ for that criterion. It leaves the fixed-block target itself open.

Suppose that $P$ has poles of order nine at zero and infinity, coefficients in a real quadratic field $K$ with $P^\sigma(T)=P(1/T)$, and local degree seven at all finite nonzero critical points, with rational critical values. The logarithmic derivative operator gives
$$
TP'(T)=\lambda T^{-9}Q(T)^6,\qquad [T^9]Q(T)^6=0
$$
for a nonzero $\lambda$ and monic squarefree cubic $Q$ with nonzero constant. One critical value cannot serve all three points. Its fibre would have multiplicity at least 21, whereas $T^9(P(T)-c)$ has degree 18.

## Exactly two values

Let $t$ be the unique critical point over the singleton value. Then $t\in K$ with $t^\sigma=1/t$ by reciprocal conjugation of the critical factors. Replacing $P(T)$ by $P(tT)$ preserves the hypotheses and makes the singleton point 1. Thus
$$
Q=(T-1)(T^2+uT+v),\qquad u,v\in K,\quad v^\sigma=1/v.
$$
Write $a_i=[T^i]Q^6$, $C=a_9$ and
$$
J(T)=\sum_{0\le i\le18,\ i\ne9}\frac{2520 a_i}{i-9}T^i .
$$
As $C=0$, the polynomial $J$ is $2520 T^9(P-\text{constant})/\lambda$, where the subtracted constant is the constant Laurent coefficient. Write $J\equiv J_0+J_1T$ and $T^9\equiv W_0+W_1T$ modulo $T^2+uT+v$. Equality of $P$ on the two distinct roots requires $D=J_1W_0-J_0W_1=0$.

Set $V=v+1/v\in\mathbb Q$. The exact elimination identity is
$$
\operatorname{Res}_u(C,D)=10^{14}11^{10}v^{48}
\big[v^3(V^3+27V^2+186V+668)\big]
\big[v^3(4V^3-297V^2+3012V-5752)\big]^6 .
$$
It follows that one of the two cubics in $V$ has a rational root. Such a root is integral at 23 by the leading coefficients, but neither cubic has a root modulo 23.

For reproducibility, [check.py](check.py) expands $C,D$ with integer coefficients, obtaining bidegrees $(6,4)$ and $(8,13)$ in $(u,v)$. The Sylvester determinant has degree at most $8\cdot4+6\cdot13=110$ in $v$. The right hand side after clearing the displayed inverses has degree at most 90. The checker verifies equality at the 111 integers from 0 through 110 by fraction-free exact determinants of unchanged dimensions, so the identity holds as a polynomial. It also verifies the two root exclusions by exhausting the residues.

## Three distinct values

Each critical point now lies in $K$ with norm one. Write $Q=T^3+bT^2+cT+e$ and use the [Round 1 invariants](../full1/proof.md)
$$
A=bc/e,\qquad B=b^3/e+c^3/e^2,\qquad x=A+2\ne0.
$$
Both are rational by $b^\sigma=c/e$, $c^\sigma=b/e$, $e^\sigma=1/e$. The middle coefficient condition gives $3xB=-2(A^3+9A^2+9A+1)$. Put
$$
F(x)=x(x^3+6x^2-27x+8),\qquad
G(x)=x^6-3x^5+33x^4-176x^3+363x^2-330x+121.
$$
Then
$$
A^2-4B+18A-27=\frac{11F(x)}{3x^2},\qquad
B^2-4A^3=\frac{4G(x)}{9x^2}.
$$
The left sides are the squares of the Vandermonde product of the three roots divided by $e$ and of $b^3/e-c^3/e^2$, respectively. Each of these square roots changes sign under $\sigma$, by inversion of the three roots in the first case and the displayed coefficient relations in the second. Thus their product is rational and $33F(x)G(x)$ is a rational square. Also $G(x)>0$ and **cannot be a rational square**. Indeed $G(A+2)=A^6+9A^5+63A^4+128A^3+99A^2+18A+1$ has no rational root by testing $\pm1$. The second square above is then the square of a nonzero real element sent to its negative by $\sigma$. A nonzero rational square would have only rational square roots.

Write $x=a/b_0$ in lowest terms with $b_0>0$, and put $F_0=b_0^4F(x)$, $G_0=b_0^6G(x)$. Let $z$ be the positive squarefree part of $G_0$, so $zG_0$ and $33zF_0$ are integer squares. Every prime dividing $z$ outside 3 and 11 divides both $G_0$ and $F_0$. Such a prime cannot divide $b_0$ by monicity, so it divides the resultant
$$
\operatorname{Res}_x(F,G)=3^6\,11^2\,13^3\,17^3.
$$
Consequently $z\mid 3\cdot11\cdot13\cdot17$. For each of these 16 divisors, the checker tests both square conditions **on the same coprime residue pair** $(a,b_0)$, allowing any pair with $\gcd(a,b_0,M)=1$ modulo each $M$.

| Modulus $M$ | Divisors passing both square tests |
|---|---|
| 32 | $1,17,33,561$ |
| 81 | $1,13,187,2431$ |

Only $z=1$ remains. This contradicts the nonsquare condition on $G(x)$ and rules out the last case.

Run the following from this directory with Python 3.10 or later. The [expected output](checks.json) records both tests. No external packages or conjectural inputs are used.

~~~sh
python3 -E -B check.py | diff -u checks.json -
~~~

The obstruction concerns only the specified map with **three** critical points. For four or more, rationality of the critical values, the zero middle coefficient and the fixed-denominator specialization are all still required. A construction outside this family could also settle the original question.
