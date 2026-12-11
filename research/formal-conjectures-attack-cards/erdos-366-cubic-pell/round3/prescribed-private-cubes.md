# A prescribed large prime cube can occur on a fundamental seed

Fix an odd prime $p\ge5$ and any finite set of primes $q\ne p$ with $q\equiv\pm1\bmod 2p$. Prescribe a positive exponent $e_q$ for each. There are infinitely many actual fundamental Pell coordinates $S$ whose first deficient prime is $p$ and for which $v_q(Q_p(S))=e_q$ at every specified $q$. One can prescribe $p$ to have lower depth one, upper depth one, or upper depth two. This assertion concerns the initial state and its first forced move. A terminal state would have to satisfy the remaining marks simultaneously.

For each $q$, choose an element $z$ of order $2p$ in $\mathbb F_q^\times$ when $q\equiv1\bmod 2p$, or in the order-$q+1$ norm-one subgroup of $\mathbb F_{q^2}^\times$ otherwise. Then $s=(z+z^{-1})/2$ belongs to $\mathbb F_q$ and differs from $\pm1$. The identity
$$
Q_p(s)=z^{-(p-1)/2}\frac{z^p+1}{z+1}
$$
shows that $s$ is a simple root. The numerator has simple roots at $z$ and the derivative of $(z+z^{-1})/2$ is nonzero there. There is a unique lift of $s$ to a root modulo $q^{e_q}$ and exactly one of its $q$ lifts is a root modulo $q^{e_q+1}$. Choosing any of the others enforces the requested exact depth.

Write $S=8n+1$ with $n$ odd. Choose $n$ modulo each odd prime $\ell<p$ to avoid the two roots of $n(4n+1)$. At $p$, specify the required side and exact depth by a residue modulo $p^3$. The private $q$ prescriptions transfer to $n$ since 8 is invertible there. Use the Chinese remainder theorem and the two-linear-form squarefree sieve on this fixed progression. In the upper-depth-two case the forms are $n,(4n+1)/p^2$. In the other cases take $n,4n+1$. At the constrained primes all necessary squarefreeness conditions have already been secured. At every remaining prime there are at most two excluded residue classes modulo its square. Thus infinitely many $n$ work. The halves are $4n,4n+1$, and the left depth at 2 is exactly two. No prime smaller than $p$ is deficient and the chosen prime is.

For the upper depth two case take $D=n(4n+1)/p^2$ and $Y=4p$. Otherwise take $D=n(4n+1)$ and $Y=4$. In either case $D$ is squarefree and $S^2-DY^2=1$. For $0<y<Y$,
$$
0<\sqrt{Dy^2+1}-Sy/Y
=\frac{1-(y/Y)^2}{\sqrt{Dy^2+1}+Sy/Y}<\frac{Y}{2S}.
$$
Since $\gcd(S,Y)=1$, the distance from $Sy/Y$ to the next integer is at least $1/Y$. For all sufficiently large $n$ this proves that $(S,Y)$ is fundamental.

The finite control uses $p=13,\ q=53,\ S=71477145,\ D=319311391084439,\ Y=4$. The lower half factors as $2^2\cdot2767\cdot3229$ and the upper as $13\cdot17\cdot23\cdot79\cdot89$. The right connector at degree 13 has exact 53-depth three. A separate lone-defect example is $S=33$, with halves $(16,17)$. Lifting at 17 repairs that defect and introduces 79153 and 263090369, both to depth one in the connector.

