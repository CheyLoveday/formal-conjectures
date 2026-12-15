# A fixed-width criterion from two poles

**Round 1, full1.** We prove a sufficient criterion for the seventh-full target. Existence of the required map for seven remains open here. The argument also explains the relevance of quadratic units and why the middle coefficient of a polynomial power must vanish.

## Criterion

For an integer $r\ge 2$, let $B_r(n)$ retain all prime powers of exact exponent at least $r$ in $n$. Take a real quadratic field $K$ with conjugation $\sigma$, a real embedding, and an algebraic integer unit $\epsilon>1$ with $\sigma\epsilon=\epsilon^{-1}$. Suppose a Laurent polynomial $P\in K[T,T^{-1}]$ satisfies the following.

1. Its highest and lowest exponents are $d,-d$ with $d>0$. Coefficientwise conjugation satisfies $P^\sigma(T)=P(1/T)$.
2. Every nonzero finite critical point has local degree exactly $r$. Its value under $P$ is rational. Several critical points may have the same value.

Then for one fixed $k$ there exist infinitely many positive integers $n$ with
$$
\prod_{i=0}^{k-1} B_r(n+i)\gg_P n^{r/(r-1)}.
$$
The unit and field are fixed throughout. For $r=7$ this gives the desired lower exponent $7/6$ without abc. The matching upper exponent uses the separate abc argument in the [earlier proof](../../../closure-portfolio-2026-12-15/proofs/e367/proof.md).

## Proof

Negate $P$ if necessary to make its leading coefficient positive. Write $C$ for its set of finite critical values. For each $c\in C$, let $Q_c$ be the monic polynomial whose roots are the distinct critical points above $c$. It belongs to $K[T]$ since it is the squarefree part of the common factor of $T^d(P-c)$ and $T^d TP'$. Its constant $q_c=Q_c(0)$ is nonzero. Put $m_c=\deg Q_c$. The polynomial $T^d TP'$ has degree $2d$ and nonzero constant, so
$$
(r-1)\sum_{c\in C}m_c=2d.
$$

Since $c$ is rational, inversion preserves its fibre upon conjugating the coefficients. Equating monic polynomials gives
$$
Q_c^\sigma(T)=T^{m_c}Q_c(1/T)/q_c,\qquad q_c^\sigma q_c=1.
$$
Choose $\alpha_c\ne0$ with $\alpha_c^\sigma=q_c\alpha_c$. Take $1+q_c^{-1}$ for $q_c\ne-1$ and any nonzero element of trace zero otherwise. Multiply by a fixed positive integer to make $\alpha_cQ_c$ integral over the ring of rational integers coefficient by coefficient. For $u=\epsilon^j$ with $j\ge1$ set
$$
L_c(u)=\alpha_c u^{-m_c}Q_c(u^2).
$$
Reciprocal conjugation makes this number fixed by $\sigma$, and it is an algebraic integer since $u$ is a unit. Thus $L_c(u)$ is a rational integer and $|L_c(u)|\asymp u^{m_c}$ as $j\to\infty$. Squaring the unit allows odd $m_c$ as well as even $m_c$.

Choose one positive integer $M$ clearing the coefficients of $P$ in the ring of integers of $K$ and all denominators of the $c$. The number $M P(u^2)$ is integral and fixed by conjugation. The quotient
$$
\frac{M(P(U^2)-c)}{(\alpha_c U^{-m_c}Q_c(U^2))^r}
$$
is a Laurent polynomial over $K$ because $Q_c(T)^r\mid T^d(P(T)-c)$. A fixed integer $H>0$ clears the coefficients of all these quotients. At $U=u$, for all large $j$, this shows $L_c(u)^r\mid H M(P(u^2)-c)$ in the rational integers, since the quotient after clearing is a rational algebraic integer. By prime valuations,
$$
\left(\frac{|L_c(u)|}{\gcd(|L_c(u)|,H)}\right)^r\ \bigm|\ M(P(u^2)-c).
$$
Only a bounded factor is lost. Grouping points by critical value *before* taking this divisor avoids any coprimality assumption for different factors on the same site.

Set $n=M(P(u^2)-\max C)$ and $k=1+M(\max C-\min C)$. These are integers, $k$ is fixed, and $n\asymp u^{2d}$ tends to infinity. All the sites $M(P(u^2)-c)$ are distinct positive integers in this block for large $j$. Each contributes its displayed $r$th power to the full part. The product is at least a constant times $u^{r\sum m_c}=u^{2dr/(r-1)}$, as claimed.

## Exact screens at seven

Let $Q=\prod_c Q_c$ have degree $m$. For $r=7$ the derivative must satisfy
$$
d=3m,\qquad TP'(T)=\lambda T^{-3m} Q(T)^6,\qquad [T^{3m}]Q(T)^6=0.
$$
The last condition holds because logarithmic differentiation in the sense of $T\,d/dT$ kills the constant term. Conversely it suffices for termwise Laurent integration. Reciprocal conjugation of $P$ and rationality of its critical values must still be checked.

* $m=1$ fails since $[T^3](T+q)^6=20q^3\ne0$.
* $m=2$ fails even without imposing rationality of the individual values, provided the combined critical polynomial has the reciprocal conjugation above. Write $Q=T^2+bT+q$. Then $b^\sigma=b/q$ and $z=b^2/q$ is rational. The middle coefficient divided by $q^3$ is $z^3+30z^2+90z+20$, irreducible by Eisenstein at 5.
* For $m=3$ put $Q=T^3+bT^2+cT+e$, $A=bc/e$, $B=b^3/e+c^3/e^2$. Both invariants are rational by reciprocal conjugation. Expansion of the middle coefficient divided by $10e^3$ gives
$$
2(A^3+9A^2+9A+1)+3(A+2)B=0.
$$
In particular $A=-2$ is impossible. If all three critical values are distinct, each root $t_i$ belongs to $K$ and satisfies $t_i^\sigma=t_i^{-1}$. The Vandermonde product $\prod_{i<j}(t_i-t_j)/e$ changes sign under conjugation, as does $b^3/e-c^3/e^2$. Their product is rational. Squaring it shows
$$
(A^2-4B+18A-27)(B^2-4A^3)
$$
is a rational square, using the cubic discriminant divided by $e^2$. Substituting for $B$ and multiplying by the square $(9(A+2)^2/2)^2$ gives the necessary square test
$$
33(A+2)(A^3+12A^2+9A-14)
(A^6+9A^5+63A^4+128A^3+99A^2+18A+1).
$$
This last test applies only with distinct critical values. The two-value case requires testing the actual critical fibres.

## Positive control at three

Take $s=\sqrt3$, $\epsilon=2+s$, and
$$
P(T)=(s-3/2)T^2+(6-2s)T+(6+2s)T^{-1}+(-s-3/2)T^{-2}.
$$
Direct differentiation gives $TP'=(s/\epsilon)T^{-2}((T-1)(T+\epsilon))^2$. The two critical values are $P(1)=9$ and $P(-\epsilon)=-9$, and conjugation exchanges the coefficients at opposite exponents. The criterion applies with $r=3$. For example $P(\epsilon^4)=9225$, and the two differences divided by 18 give 512 and 513, with $B_3(512)=512$ and $B_3(513)=27$. This last division is only a numerical check. The general proof clears denominators by multiplication and needs no congruence assumption on the sequence.
