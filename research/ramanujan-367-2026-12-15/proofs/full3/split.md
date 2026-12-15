# A 3-adic obstruction to four critical points in small fibres

**Result.** In the [two-pole criterion](../full1/proof.md) for $r=7$ and $d=12$, it is impossible that each rational critical value has at most two critical points over it. This excludes the partitions $1+1+1+1$, $2+1+1$ and $2+2$ of the four critical points. The argument uses neither an upper bound on the shifts nor abc.

## From small fibres to square roots of rational numbers

Let $K$ be the real quadratic coefficient field and $\sigma$ its nonidentity automorphism. The monic critical polynomial $Q$ is a quartic with four distinct nonzero roots. It must satisfy
$$
[T^{12}]Q(T)^6=0,
$$
because $TP'(T)=\lambda T^{-12}Q(T)^6$ for a nonzero scalar $\lambda$. The rational critical values group the roots into factors over $K$ with reciprocal conjugation, as proved in Round 1.

A singleton root is in $K$. For a quadratic factor $T^2+uT+v$ one has $v^\sigma=1/v$ and $u^\sigma=u/v$. If $u\ne0$, then $u^2/v$ is rational and the discriminant is $u^2(1-4v/u^2)$. If $u=0$ and $v\ne1$, take $h=1-v$. With $N(h)=h h^\sigma$ we have $-v=h^2/N(h)$. When $u=0$ and $v=1$ the roots are square roots of $-1$. Thus all four roots lie in one field obtained from $\mathbb Q$ by adjoining square roots of rational numbers. The exceptional zero linear coefficient does not require a larger extension.

## A uniform local obstruction

We prove more generally that a quartic with four nonzero roots in such a field cannot have its sixth power's middle coefficient equal to zero. Work in the 3-adic field
$$
L=\mathbb Q_3(i,\omega),\qquad i^2=-1,\quad \omega^2=3.
$$
All the required square roots are available there. Indeed, after removing a square and at most one factor of 3, a nonzero rational number is a 3-adic unit. Either that unit or its negative is 1 modulo 3 and has a square root by lifting the simple root 1 one digit at a time. Adjoining $i$ and $\omega$ therefore suffices, and we can extend an embedding of the given number field into a 3-adic algebraic closure with image inside $L$.

Normalize the valuation by $\nu(3)=1$. For $a,b\in\mathbb Q_3$, the valuation of $a+bi$ is $\min(\nu(a),\nu(b))$ since $-1$ is nonsquare modulo 3. Thus the residue field of $\mathbb Q_3(i)$ is $\mathbb F_9$. In $L$, a sum $z+w\omega$ for $z,w\in\mathbb Q_3(i)$ has valuation $\min(\nu(z),\nu(w)+1/2)$, since the finite valuations in the two terms have different fractional parts. Every integral element therefore differs from some $j+ki$, $j,k\in\{0,1,2\}$, by an element of valuation at least $1/2$.

Order the roots $t_1,\ldots,t_4$ by nondecreasing valuation. Scaling the variable by $t_2$ and removing a nonzero constant rewrites the quartic as
$$
q(T)=(1-aT)(T-b)(T-1)(T-c),\qquad
a=t_2/t_1,\quad b=t_4/t_2,\quad c=t_3/t_2.
$$
All three parameters are integral. Vanishing of the middle coefficient is unchanged by these scalings. The ordering avoids assuming that the original roots or their ratios are units.

Replace $a,b,c$ by the Gaussian integer representatives above, giving $q_0$ and $q=q_0+\delta$ where every coefficient of $\delta$ has valuation at least $1/2$. In the binomial expansion of $q^6-q_0^6$ the linear and quadratic terms have multipliers 6 and 15, both divisible by 3. Terms of order at least three already have valuation at least $3/2$. Thus all coefficients of this difference have valuation strictly greater than 1. If the middle coefficient of $q^6$ vanishes, the Gaussian integer $[T^{12}]q_0^6$ must have valuation greater than 1, hence **both its integer coordinates must be divisible by 9**.

The [exact enumeration](split.py) tests all $9^3=729$ triples, including zero residues and coincidences. Exactly 122 give zero modulo 3, and **none give zero modulo 9**. The program multiplies the four linear factors in $(\mathbb Z/9\mathbb Z)[i]$, cubes the result, then squares. Two controls give the middle binomial coefficients of $(T-1)^{12}$ and $(T-1)^{24}$ after allowing for the monomial factor. Replay from this directory against [split.json](split.json) with Python 3.10 or later.

~~~sh
python3 -E -B split.py | diff -u split.json -
~~~

This contradiction covers all the indicated partitions. A three-point critical fibre need not split in the field used here, and the argument supplies no exclusion for that case by itself.
