# Sun's A190969 congruence for every odd prime

The [pinned declaration](../../inputs/190969.lean) asks for the following. Set $a_0=0$, $a_1=1$, $a_{n+2}=5a_{n+1}-8a_n$. For every odd prime $p$,
$$
S_p=\sum_{k=0}^{p-1}a_{4k}\binom{2k}{k}^{3}(-4096)^{-k}=0\bmod p^2.
$$
This is OeisA190969.conjecture_1. The contribution here is an ordinary proof of the nonsplit cases, using an elementary coefficient identity for the inert primes. The split cases use a separately verified theorem. The [OEIS Open results explorer](https://tadamcz.com/oeis-open/) also reports an accepted proof of the combined A190969 conjectures. The [catalogue at the chosen revision](https://github.com/google-deepmind/formal-conjectures/blob/d7374a80e898669310656782dac731c1739a4665/FormalConjectures/OEIS/190969.lean) labels the first question open. We make no claim of priority.

## Split and ramified primes

For $p\bmod7\in\{1,2,4\}$, use Chris Wiseman's [split-prime theorem](https://data.palomar-registry.org/entries/PALOMAR-2026-12-04-000075-v1.json). The [challenge](https://github.com/wiseguy325/formal-conjectures/blob/aa78e815d11fffa90c53ad44c2c85c7ebc3090af/oeis_190969_conj2/Challenge.lean) and [solution](https://github.com/wiseguy325/formal-conjectures/blob/aa78e815d11fffa90c53ad44c2c85c7ebc3090af/oeis_190969_conj2/Solution.lean) use the very same recurrence, sum, range and odd-prime assumptions. The theorem gives zero modulo $p^3$. Reduction to $p^2$ preserves the inverse powers since $p$ is odd. For $p=7$, the four terms $k=0,1,2,3$ are respectively $0,18,29,2$ modulo 49. The remaining terms vanish since $7\mid\binom{2k}{k}$.

## A square identity over the integers

Put $m=(p-1)/2$ and
$$
L(t)=\sum_{k=0}^m(-1)^k\binom mk\binom{m+k}k t^k,\qquad
H(t)=\sum_{k=0}^m\binom mk^2 t^k .
$$
Then $L\equiv H\bmod p$ since $m+j\equiv -(m+1-j)\bmod p$. We claim
$$
L(t)^2=\sum_{k=0}^m(-1)^k\binom mk\binom{m+k}k\binom{2k}k [t(1-t)]^k .
$$

For completeness work over the rationals. For $u=t(1-t)$, $M=m(m+1)$ one has $uL''+u'L'+ML=0$ by the coefficient ratio. The polynomial $L(1-t)$ satisfies the same equation, whose coefficient recurrence determines polynomial solutions up to the constant term. Comparing leading terms gives $L(1-t)=(-1)^mL(t)$. Consequently $Y=L^2=R(u)$ for a polynomial $R$ of degree $m$, by evenness in $t-1/2$. Differentiation gives
$$
u^2Y'''+3uu'Y''+\big((u')^2+uu''+4Mu\big)Y'+2Mu'Y=0.
$$
Substitute $Y=R(u)$, cancel $u'$ and use $(u')^2=1-4u$, $u''=-2$. The equation becomes
$$
u^2(1-4u)R'''+(3u-18u^2)R''+(1+(4M-12)u)R'+2MR=0.
$$
Thus $R_0=1$ and $(k+1)^3R_{k+1}=2(2k+1)(k(k+1)-M)R_k$, proving the claim by ratios.

For $0\le k\le m$ the following reduction is valid since $k!$ is a unit.
$$
(-1)^k\binom mk\binom{m+k}k
=\prod_{j=1}^k\frac{(2j-1)^2-p^2}{4j^2}
\equiv \frac{\binom{2k}k^2}{16^k}\pmod{p^2}.
$$
For $m<k<p$ the central binomial coefficient is divisible by $p$. Hence in any algebra over $\mathbb Z/p^2\mathbb Z$,
$$
\sum_{k=0}^{p-1}\binom{2k}k^3\left(\frac{t(1-t)}{16}\right)^k=L(t)^2 .
$$
It suffices to force $H(t)$ to vanish modulo $p$.

## An elementary transformation over the residue field

In characteristic $p$, define $D(A,B)=[x^m](x^2+Ax+B)^m$. Then
$$
D(A,B)=D(-2A,A^2-4B).
$$
Indeed the coefficient of $A^{m-2k}B^k$ on the left is $\binom m{2k}\binom{2k}k$. On the right expand $((x-A)^2-4B)^m$. The coefficient is
$$
(-1)^m\binom mk(-4)^k\binom{2m-2k}m.
$$
These agree since $\binom mk(-4)^k=\binom{2k}k$ in characteristic $p$, and
$$
\binom{2m-2k}m=(-1)^m\binom{m+2k}{2k}=(-1)^m\binom m{2k}
$$
there, using $2m=p-1$ and $2k\le m$.

In particular $D(-(1+T),T)=(-1)^m H(T)$ by factoring the quadratic. For $T=r^2$ and $1+r\ne0$, the transformed quadratic has roots $-(1+r)^2$ and $-(1-r)^2$. Factoring it gives
$$
(-1)^m H(T)=(1+r)^{p-1} H\left(\frac{(1-r)^2}{(1+r)^2}\right).
$$

## Inert primes and reconstruction of the recurrence

Suppose $p\bmod7\in\{3,5,6\}$, including $p=3$. Quadratic reciprocity gives $\left(\frac{-7}p\right)=\left(\frac p7\right)=-1$. Work in $R=(\mathbb Z/p^2\mathbb Z)[w]/(w^2-w+2)$, whose reduction modulo $p$ is the field with $p^2$ elements. Use either root $w$ or $1-w$. Set $r=w^2$, $T=w^4=2-3w$. Direct substitution gives
$$
T(1-T)=16,\qquad \frac{(1-r)^2}{(1+r)^2}=1-T,\qquad 1+r=w-1 .
$$
In the residue field $w-1$ is outside $\mathbb F_p$, so $(1+r)^{p-1}\ne1$. Since $H(1-T)=(-1)^m H(T)$ by the symmetry of $L$, the transformation forces $H(T)=0$. The same holds for $H(1-T)$. By reversal of coefficients $H(z)=z^mH(1/z)$ at a unit. Thus $H(t)=0$ in the residue field for $t=(1-T)^{-1}=T/16$.

Finally put $\alpha=w+2=-w^3$ and $\beta=3-w$. They are the two characteristic roots of the recurrence, and $(\alpha-\beta)^2=-7$ is a unit. From $T^2=T-16$ and $t=T/16$,
$$
\frac{t(1-t)}{16}=-\frac{T^3}{4096}=\frac{\alpha^4}{-4096}.
$$
Therefore the sum with $a_{4k}$ replaced by $\alpha^{4k}$ equals $L(t)^2=0$ in $R$, because $L(t)$ reduces to zero. The conjugate substitution gives the same result for $\beta$. Subtract and divide by $\alpha-\beta$ to recover $S_p$, using $a_n=(\alpha^n-\beta^n)/(\alpha-\beta)$ from the initial terms and recurrence. Constants inject into $R$ because its defining polynomial is monic. This proves the required congruence for all remaining primes.

## Checks and limits

[Exact finite checks](check.py) compare the original recurrence to the two quadratic-algebra sums and the squared polynomials, check the transformation coefficients, and retain counterexamples to unjustified stronger assertions. [Receipt](checks.json). The script also checks the statement text against the local catalogue source. The signed recurrence, finite sum and split-prime theorem signature match the corresponding declarations of the external challenge. This is a mathematical transfer of the external theorem. The present all-prime proof has not been checked in Lean.

The checks cover all 94 odd primes through 501. At $p=3$, $S_p=18\bmod27$, so the all-prime assertion cannot be strengthened to $p^3$. At the split prime 11 one individual quadratic-algebra sum is $115\bmod121$, so the inert vanishing argument cannot be applied to all primes. The sign in the square identity was checked against both roots separately.

Run the first command here for the finite panel. To repeat the source correspondence, place the two linked files from Wiseman's exact commit in the same directory and use the second command. Both modes were run. The optional source check verifies file hashes against the registry and matches the extracted declarations exactly. The external kernel run itself was not repeated.

~~~sh
python3 -B check.py | cmp - checks.json
python3 -B check.py --external /path/to/oeis_190969_conj2 | cmp - checks.json
~~~
