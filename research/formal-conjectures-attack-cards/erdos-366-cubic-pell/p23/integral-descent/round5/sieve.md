# Keeping the final primes visible to the class group

Write $K=\mathbb Q(\sqrt{-B})$, $M=8B$, $R=\mathbb Z+fO_K$ for a fixed order, $h=|\operatorname{Pic}(R)|$ and $3^b=|\operatorname{Pic}(R)/3\operatorname{Pic}(R)|$. We call a split prime **detected** when its class modulo cubes is nonzero. This condition is unchanged by inversion.

The prime supply in the [forcing argument](forcing.md) uses $q\equiv1\bmod MD$. Here $D$ is squarefree, coprime to $Mf$, with $MD\le x^{0.02}$. We prove, uniformly for $x^{0.85}\le y\le x$, that
$$
\#\{q\le y:\ q\ {\rm prime},\ q\nmid f,\ q\equiv1\bmod MD,\ q\ {\rm undetected}\}
\ \le\ \frac{400}{3^b}\frac{y}{\varphi(D)\log y}
$$
for all sufficiently large $x$ depending on $B,f$. Primes dividing the conductor can be discarded separately. The leading constant is independent of the order. This is important because the order will be chosen to have large 3-rank. We give the details to avoid any assumption of Chebotarev uniformity in a growing modulus.

## Counting ideals in a fixed class

Away from $f$ we use the bijection between integral ideals of $O_K$ prime to $f$ and their contractions to $R$. It preserves products and norms since the orders agree locally away from $f$. Thus the ideals we use factor uniquely into prime ideals. Write $N$ for ideal norm or field norm as appropriate.

In a fixed class the number of ideals prime to $f$ of norm $\le T$ is
$$
A T+O_{B,f}(\sqrt T+1)
$$
with the same positive $A$ for every class. For the count, choose an invertible integral ideal $J$ in the inverse class prime to $f$. Such representatives are obtained by choosing a local generator simultaneously at the finitely many primes of the conductor using CRT on an ideal, then dividing the resulting principal ideal by that ideal. Write our ideals as $(\beta)J^{-1}$, $0\ne\beta\in J$, up to units of $R$. Count lattice points with $N\beta\le T N J$. The disk area is proportional to $T N J$ and the lattice covolume is proportional to $N J$. The condition at $f$ removes a fixed fraction independent of the class, since $J$ is the unit ideal locally there. The boundary error follows by covering the disk with fundamental cells, with $J$ chosen from a fixed finite list.

Now require the norm to be 1 modulo $D$. For any unit residue modulo $D$ the same density occurs,
$$
\gamma_D=\prod_{l\mid D}\frac{l-\chi_K(l)}{l^2},\qquad
\chi_K(l)=\left(\frac{\operatorname{disc}(K)}{l}\right).
$$
Indeed locally at $l\mid D$ the form $N\beta/NJ$ is the norm times a unit after choosing a generator of $J$. A nonzero norm value has $l-1$ representations in the split algebra and $l+1$ in the quadratic field modulo $l$. The conditions at $f$ and $D$ combine by CRT. Summing the lattice error over at most $O_f(D^2)$ cosets of $fD J$ gives, for any such residue, the count
$$
A\gamma_D T+O_{B,f}\big(D^2(\sqrt{T}+1)\big).
$$

In the original class with norm $\le y$ and norm 1 modulo $D$, impose divisibility by an ideal $a$ prime to $fD$. Divide by $a$, changing the class and the target unit residue. By the preceding calculation the count becomes
$$
\frac{A\gamma_D y}{Na}+O_{B,f}\big(D^2(\sqrt y+1)\big).
$$

## Upper sieve with an explicit denominator

Take $z=y^{1/100}$. Use the divisor-closed set of squarefree ideals $a$ prime to $fD$ with $Na\le z$, including the unit ideal. Define
$$
g(a)=\prod_{P\mid a}(NP-1)^{-1},\qquad G=\sum_a g(a).
$$
The sum of $1/Na$ over **all** integral ideals of norm at most $z$ prime to $f$ is $hA\log z+O_{B,f}(1)$ by the first count and partial summation. Group the ideals by the radical of their part away from $D$. For each such radical the unrestricted geometric sum over positive powers is $g(a)$. Allowing also every power of primes over $D$ therefore gives
$$
G\ \ge\ (hA\log z+O_{B,f}(1))
     \prod_{P\mid D}(1-1/NP).
$$

For completeness choose weights by the triangular system
$$
\sum_{a:\ j\mid a}\frac{\lambda_a}{Na}=\frac{\mu(j)g(j)}{G}
$$
on this set, where $\mu$ is ideal Möbius. Inversion gives $\lambda_1=1$ and $|\lambda_a|\le Na$ by the triangle inequality. For an ideal $I$ of prime norm above $z$, the square $(\sum_{a\mid I}\lambda_a)^2$ equals one. It is nonnegative for every ideal. The main factor on expanding the square over our class is
$$
\sum_{a,c}\frac{\lambda_a\lambda_c}{N\operatorname{lcm}(a,c)}
=\sum_j \frac{1}{g(j)}
  \left(\sum_{a:\ j\mid a}\frac{\lambda_a}{Na}\right)^2
=\frac1G.
$$
The first equality expands the norm of the gcd as a divisor sum, using squarefreeness. There are $O_{B,f}(z)$ weights by the first count. The total error is $O_{B,f}(z^4D^2(\sqrt y+1))$. Since $D\le y^{0.02/0.85}$, this and the primes up to $z$ are $o_{B,f}(y/(\varphi(D)\log y))$ uniformly.

Finally
$$
\prod_{P\mid D}(1-1/NP)
=\prod_{l\mid D}(1-1/l)(1-\chi_K(l)/l)
=\varphi(D)\gamma_D .
$$
Consequently $A\gamma_D y/G$ is at most $200y/(h\varphi(D)\log y)$ for sufficiently large $x$. Even allowing the error and small primes we may use 400 in place of 200. Every $q\equiv1\bmod MD$ splits by quadratic reciprocity. For an undetected prime away from $f$ the ideals above it lie in one of the $h/3^b$ classes in the subgroup of cubes. Summing the bound over these classes, dropping the congruence modulo $M$ in the upper bound, proves the estimate.

Choose $b$ so large that $400\varphi(M)/3^b<1/8$. Compared with the lower bound $y/(2\varphi(MD)\log y)$ used in the forcing argument, the discarded primes then cost at most one quarter. All constants requiring $x$ large are allowed to depend on the finitely many chosen orders.
