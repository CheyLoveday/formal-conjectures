# Cubic and quadratic coefficients for the prime coefficient at 646

Put $q=F(646)=8163464078754032316632794368121$. Suppose $S>1$ is odd, $X=2S$, $F(X)=qz^2$ and $H=(S+1)/2=ch^3$ with $c$ positive and cube-free. Then **$c\le23$ forces $c=6$**, including without any fullness marks. In particular $H$ cannot be a cube on this twist.

If also $H F(X)^2$ is 3-full and $L=(S-1)/2=23bu^2$ with $23b$ squarefree, then **$b>1{,}492{,}801$ whenever $c\le23$**. A left defect with $v_{23}(L)=1$ gives this squarefree representation. The prime coefficient, upper bound on $c$, and marking hypotheses describe the scope of the second result.

## The same orientation at every prime

The generator $646-\alpha$ is totally positive of prime norm $q$. By the [ideal and unit argument](dyadic-kernel.md), for one $j\in\{0,\ldots,10\}$ the quotient $(X-\alpha)/(646-\sigma^j(\alpha))$ is a square in the degree-eleven field. Here $\sigma(\alpha)=2-\alpha^2$. At a split prime $p\ne q,23,2$, substitute each of the eleven roots $r$ of $F\bmod p$. The single residue $x=X\bmod p$ must satisfy

$$
x=4ch^3-2,\qquad
\frac{x-r}{646-\sigma^j(\alpha)(r)}\in(\mathbb F_p)^2
\quad\text{at all eleven roots }r.
$$

Here zero is an allowed square. For each of the 21 eligible coefficients through 23 and eleven orientations, the checker enumerates $x,h\bmod p$. It keeps $j$ fixed across the five primes.

| Prime added | Surviving $(c,j)$ | Remaining $c$ |
|---:|---:|---|
| 47 | 42 | All 21 |
| 137 | 21 | All 21, each with $j=0$ |
| 139 | 5 | $1,6,10,14,23$ |
| 229 | 2 | $6,23$ |
| 277 | 1 | $6$ |

The control $X=646$ has $S=323$, $H=162=6\cdot3^3$ and $L=161=23\cdot7$. It realizes $(c,j)=(6,0)$. Its upper half has 2-adic depth one.

## The marked residual coefficient

For $c=6$, testing the surviving orientation at each of the fourteen split primes below 1,000 gives a **unique** abscissa $X\equiv646\bmod p$ each time. At $q$ the oriented ideal itself requires $X\equiv646\bmod q$, since $646-\alpha$ vanishes at just that component. Consequently, at all fifteen primes,

$$
 23b u^2=L=(X-2)/4\equiv161\pmod p,
 \qquad \left(\frac{7b}{p}\right)=1.
$$

Since $F(X)$ is odd, the mark on $H F(X)^2$ forces $v_2(H)=1+3v_2(h)\ge3$. Hence $h$ is even. Now $L=6h^3-1\equiv-1\bmod8$ and $u$ is odd, which gives $b\equiv1\bmod8$. Reducing the same identity modulo 3 gives $b\equiv1\bmod3$. Thus $b\equiv1\bmod{24}$.

There are 54,316 squarefree $b\le1{,}492{,}801$ in this progression with $23\nmid b$. After the fourteen small-prime character tests four remain. Adding $q$ leaves just $b=1{,}492{,}801$, a prime. The equality $6h^3=1+23b u^2$ forces $6$ to be a cube modulo each prime dividing $b$. At the remaining prime the value of $6^{(b-1)/3}$ is $54{,}380\bmod b$, ruling it out. This proves the strict lower bound.

## Verification

The [standalone Python checker](fixed-kernel-shapes.py) proves primality of $q$ by the complete factorization of $q-1$ and the order of $11\bmod q$. It records every surviving $(c,j)$, the forced abscissas, coefficient counts and final cubic character. The bounded coefficient calculation imposes no upper bound on $h,u,z$ or $S$. [Certificate](fixed-kernel-shapes.json)

```sh
python3 fixed-kernel-shapes.py > /tmp/e366-fixed-kernel-shapes.json
cmp /tmp/e366-fixed-kernel-shapes.json fixed-kernel-shapes.json
```
