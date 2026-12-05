# Huber’s cuboid parity conjecture (OEIS A375785)

**Theorem.** For every positive integer $n$, the number $a(n)$ of integer-sided cuboids with the surface area of a cube of edge $n$, counted up to reordering the edges, is odd. This resolves the parity question recorded by Felix Huber in September 2024. The proof below gives an exact counting formula at the same time. It uses classical reduction and ring class numbers. The connection with idoneal numbers supplies the idea of using binary quadratic forms. The proof uses their classical class-number formulas. The catalogue snapshot records the conjecture. Priority of this proof is unassessed. [OEIS record](https://github.com/oeis/oeisdata/blob/5a2bbe4e2ce4b3305cd79b97086d1bf308a33fb7/seq/A375/A375785.seq)

**1. Count signed reduced forms.** Write $N=3n^2$. Let $S$ count all reduced positive definite integral forms $[A,B,C]$ of discriminant $-4N$, including every content. Use the proper reduction convention $|B|\le A\le C$ with $B\ge0$ when either equality holds. Each primitive proper class has a unique such representative. Reduction commutes with scaling all coefficients by a positive integer. [Cox, *Primes of the Form x² + ny²*, Definition 2.7 and Theorem 2.8](https://www.math.utoronto.ca/~ila/Cox-Primes_of_the_form_x2%2Bny2.pdf)

- $B$ is even. The forms with $B=0$ correspond to $A C=N$, $A\le C$. Since $N$ is nonsquare, their count is $d=\tau(N)/2$.
- Each form with $B>0$ gives a sorted positive cuboid $(x,y,z)=(B/2,A-B/2,C-B/2)$. The reduction inequalities give $x\le y\le z$, and $xy+xz+yz=N$ by expansion. Conversely the form $[x+y,2x,x+z]$ recovers each such cuboid. Strictly increasing edges permit a second reduced form with $B<0$. If two edges coincide the boundary convention permits just the positive sign.
- Let $b$ count the cuboids with a repeated edge. There is a unique choice of its length $u$ even for the cube; let $s$ be the remaining edge length. Then $N=u(u+2s)$. Conversely each factorization $N=uv$ with $0<u<v$ and $u\equiv v\pmod2$ gives $s=(v-u)/2>0$. Every repeated-edge cuboid is counted exactly once.

Consequently $S=d+2a(n)-b$. For odd $n$ every factor pair has odd entries, hence $b=d$. For even $n=2^e m$ with $m$ odd, the two entries must be even. Dividing both by two shows $b=\tau(N/4)/2$, since $N/4$ is again nonsquare. Thus

$$
2a(n)= S -
\begin{cases}
0 & n\text{ odd},\\
\tau(3m^2)& n=2^e m,\ e\ge1,\ m\text{ odd}.
\end{cases}
$$

Indeed the consecutive exponents of two in $N$ and $N/4$ give $(\tau(N)-\tau(N/4))/2=\tau(3m^2)$.

**2. Evaluate $S$.** The field discriminant is $-3$ and the conductor of the order of discriminant $-4N$ is $2n$. Dividing a form by its content and using uniqueness of the conductor writes $S=\sum_{f\mid 2n} h(-3 f^2)$. Conversely each reduced primitive representative of discriminant $-3 f^2$ scales by $2n/f$ into this sum. The Eisenstein integers have class number one and six units. Every proper suborder has exactly the two units $\pm1$, since each other unit generates the maximal order. If $\chi(p)=(-3/p)$ is the Kronecker symbol, the order class-number formula therefore gives $h(-3)=1$ and
$3h(-3 f^2)=f\prod_{p\mid f}(1-\chi(p)/p)$ for $f>1$. [Cox, Theorems 7.7 and 7.24](https://www.math.utoronto.ca/~ila/Cox-Primes_of_the_form_x2%2Bny2.pdf)

The function $g(f)=f\prod_{p\mid f}(1-\chi(p)/p)$ is multiplicative and $g(1)=1$. Hence $3S=T(2n)+2$, where $T=1*g$ is the divisor sum of $g$ and

$$
T(p^j)=1+(p-\chi(p))(1+p+\cdots+p^{j-1}).
$$

The constant $+2$ accounts for the maximal order's extra units.

**3. Take residues.** Since $\chi(2)=-1$, one has $T(2)=4$ and $T(2^j)=3\cdot2^j-2\equiv2\pmod4$ for $j\ge2$. For odd $p\ne3$, $p-\chi(p)$ is even, so $T(p^j)$ is odd. Since $\chi(3)=0$, $T(3^s)=1+3+\cdots+3^s$ is odd precisely when $s$ is even.

If $n$ is odd, $4\mid T(2n)$, so $3S\equiv2\pmod4$ and $2a(n)=S\equiv2\pmod4$. For even $n=2^em$, put $s=v_3(m)$. If $s$ is even then $T(m)$ is odd, $3S\equiv0\pmod4$, and $\tau(3m^2)$ is twice an odd integer. If $s$ is odd then $T(m)$ is even, $3S\equiv2\pmod4$, and $4\mid\tau(3m^2)$. This uses $\tau(3m^2)=(2s+2)\prod_{p\mid m,\ p\ne3}(2v_p(m)+1)$. In either case $2a(n)\equiv2\pmod4$, as required.

**Independent controls.** At $n=1$ the cube is the single cuboid and both prescribed boundaries meet. At $n=2$ the diagonal correction is two; dropping it gives the wrong parity. Direct enumeration by the two smallest edges agreed with the formula for every $1\le n\le150$. The formula agreed term for term with all 10,000 rows of Huber's table (SHA-256 `7f3cd3518274034ae00839b3e23d00f1702b4eafd22de477c3fe72feb6a3737f`). The general result above is a human proof. [Huber’s table](https://oeis.org/A375785/b375785.txt) · [Reproducible checker](check_counts.py)
