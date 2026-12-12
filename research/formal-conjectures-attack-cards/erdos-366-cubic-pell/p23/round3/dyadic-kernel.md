# A lower bound for the private squarefree kernel at index 23

Let $S>1$ be odd, $X=2S$ and $F(X)=Q_{23}(S)$. Write
$F(X)=23^e D z^2$, where $e\in\{0,1\}$ and $D$ is positive, squarefree and coprime to 23. Then **$D>10^7$ for every such $S$**. The argument bounds a coefficient throughout an infinite collection of inputs. It uses the existing rational-point theorem for the case $D=1$ and two local square conditions for $1<D\le10^7$. Values with larger coefficients remain possible.

## From the connector to a square in the real cyclotomic field

The real field $K=\mathbb Q(\alpha)$ with $\alpha=2\cos(\pi/23)$ has degree 11, ring of integers $\mathbb Z[\alpha]$, class number one, full unit signatures and inert prime 2. The defining polynomial $F$ is monic with discriminant $23^{10}$. Each totally positive unit is a square. [Field proof and certificate](../round2/jacobian-rank.md)

Each $q\ne23$ dividing $F(X)$ gives a simple linear root $X\bmod q$. Since $K/\mathbb Q$ is Galois, $q$ splits completely and $q\equiv\pm1\pmod{46}$. Only one of its prime ideals divides $X-\alpha$, and its valuation is $v_q(F(X))$. Over 23 there is one totally ramified prime of residue degree one. The positive element $2+\alpha$ has norm $-F(-2)=23$ and generates it. For each $q\mid D$, let $\gamma_q$ be a totally positive generator of one prime above $q$. Full unit signatures allow this choice. For some Galois automorphisms $\sigma_q$ the element

$$
\frac{X-\alpha}{(2+\alpha)^e\prod_{q\mid D}\sigma_q(\gamma_q)}
$$

is a square in $K$. Its ideal has even valuations everywhere and is therefore the square of a principal fractional ideal. The remaining unit is totally positive since $X>2$ and every root of $F$ lies in $(-2,2)$. Replacing a positive generator of a given ideal by another changes the quotient by a square.

The possible coefficients fall into three classes. For odd $S$, $F(X)\equiv1\bmod24$. Modulo 23 one has $F(X)\equiv(X+2)^{11}$. If $23\nmid F(X)$, then $D\equiv1\bmod24$ and $D\equiv\pm1\bmod23$, giving $1$ or $505\bmod552$. If $23\mid F(X)$, then $X\equiv-2\bmod23$. Since $F(-2)=-23$ and $F'(-2)\equiv0\bmod23$, one has $v_{23}(F(X))=1$ and $F(X)/23\equiv-1\bmod23$. Hence $D\equiv-1\bmod24$ and $D\equiv-1\bmod23$, giving $551\bmod552$. Here each prime factor of $D$ is $\pm1\bmod23$ and $-1$ is a nonsquare modulo 23. For $D=1,e=0$ the [degree-23 rational-point theorem](../round2/argument.md) excludes $X>2$. For $D=1,e=1$ the equality $F(X)=23z^2$ is impossible modulo 3.

## The condition at 2

For any unit $v$ at 2, set

$$
b(v)=\frac{v^{2047}-1}{2}\bmod 2\in\mathbb F_{2048}.
$$

The residue field's multiplicative group has order 2047. Multiplication adds these invariants and every square has invariant zero. Values depend only on $v\bmod4$. Here $b(X-\alpha)=b(2-\alpha)=0$ since $X\equiv2\bmod4$ and $2-\alpha$ is a totally positive unit of norm one. Direct powering gives $b(2+\alpha)=1$. Frobenius at 2 sends $\alpha$ to $2-\alpha^2$ and acts on the residue field by squaring. Its order is eleven. The necessary equation is therefore

$$
 \sum_{q\mid D} b(\gamma_q)^{2^{i_q}}=e,\qquad i_q\in\{0,\ldots,10\}.
$$

A common shift preserves the equation, since $e$ is fixed by Frobenius. The bit encoding places the coefficient of $\alpha^i$ at bit $i$. For $D=1657$ the totally positive generator with ascending coefficients $(4,1,-15,17,17,-33,-1,18,-4,-3,1)$ has invariant $949$. Every conjugate is nonzero, excluding this $D$ at all heights.

For several prime factors, their invariants can cancel. The genuine input $X=6$ gives $F(6)=229\cdot982789$. A checked factorization of $6-\alpha$ supplies the same positive invariant $1405$ at both primes. The represented unramified coefficient at $X=18$ is $505\bmod552$. For the ramified control $X=90$, both $2+\alpha$ and $(90-\alpha)/(2+\alpha)$ have invariant $1$, so their product has invariant zero. [Finite certificate and controls](kernel-sieve.json)

## The eleven remaining coefficients

The checker enumerates every squarefree $1<D\le10^7$ in the three classes with prime factors $\pm1\bmod46$. It verifies a multiplication determinant and eleven real signs for each of the 11,787 distinct prime generators. Rational isolating intervals and a derivative bound certify every sign. Unit signatures determine each positive normalization. The 12,453 candidate coefficients leave eleven after the test at 2.

| $D\bmod552$ | $e$ | Candidates | Eliminated at 2 | Remaining |
|---:|---:|---:|---:|---:|
| 1 | 0 | 4,124 | 4,122 | 2 |
| 505 | 0 | 4,162 | 4,160 | 2 |
| 551 | 1 | 4,167 | 4,160 | 7 |

Each row below has one orbit of eleven allowed orientations. The shifts refer to the initial primes specified by the generator table. [Normalized generators, invariants and orientations](kernel-sieve.json)

| $D$ | Private primes | $e$ | Shifts up to simultaneous rotation |
|---:|---|---:|---|
| 6,234,289 | 139, 44851 | 0 | $(0,9)$ |
| 9,373,513 | 461, 20333 | 0 | $(0,10)$ |
| 980,857 | 277, 3541 | 0 | $(0,9)$ |
| 5,385,817 | 5385817 | 0 | $(0)$ |
| 1,165,271 | 47, 24793 | 1 | $(0,5)$ |
| 1,208,327 | 139, 8693 | 1 | $(0,1)$ |
| 3,308,687 | 137, 24151 | 1 | $(0,1)$ |
| 3,845,783 | 643, 5981 | 1 | $(0,10)$ |
| 5,124,767 | 1013, 5059 | 1 | $(0,9)$ |
| 8,749,751 | 8749751 | 1 | $(0)$ |
| 8,922,527 | 47, 229, 829 | 1 | $(0,2,0)$ |

For each oriented denominator $\Gamma=(2+\alpha)^e\prod\sigma_q(\gamma_q)$ take the least $p\mid D$. The residue algebra at $p$ has eleven components, labeled by the roots of $F\bmod p$. Let $r$ be the unique root at which $\Gamma$ vanishes. Since $p$ divides $F(X)$ at that same component, $X\equiv r\bmod p$. At every other root $r'$, squareness of $(X-\alpha)/\Gamma$ forces $(r-r')/\Gamma(r')$ to be a nonzero square modulo $p$. Every one of the 121 orientations has a nonsquare among these ten values. This exhausts the coefficient range in all three classes. The independent checker exhaustively recalculates the allowed shifts and records, for each row, $r$, the number of failing components, the least failing root $r'$ and its nonsquare value. The genuinely represented inputs $X=6,p=229$ and $X=90,p=47$ pass. Omitting $2+\alpha$ at $X=90$ causes ten failures. [Least-prime verifier](least-prime.gp) · [Odd-prime witnesses](least-prime.json)

## Replay

Run the following in this directory. The first pair of commands requires Python 3 and its standard library. The second uses PARI/GP. The two outputs reproduce the supplied receipts.

```sh
python3 kernel_sieve.py > /tmp/e366-kernel-sieve.json
cmp /tmp/e366-kernel-sieve.json kernel-sieve.json
gp -q -f least-prime.gp > /tmp/e366-least-prime.json
cmp /tmp/e366-least-prime.json least-prime.json
```

The [generator table](kernel-generators.tsv) gives a prime, a tab and the ascending coefficients of one generator for that prime. The [table producer](generate-kernel-table.gp) uses PARI/GP 2.17.3. It selects the first prime over $q$ from `idealprimedec`, applies `bnfisprincipal`, and converts the result to the power basis. A fresh run reproduced every byte of the table. The Python verifier accepts its entries only after the independent sign, norm and coverage checks. `python3 kernel_sieve.py --first-prime` replays the standalone $1657$ check and controls without the table.
