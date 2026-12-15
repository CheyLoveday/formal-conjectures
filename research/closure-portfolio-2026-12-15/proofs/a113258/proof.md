# A113258 · The last nontrivial power is the cube at four

**The answer is no.** For every $n\ge5$ the integer
$$
A(n)=\sum_{i=1}^n(i!)^{(n+1-i)!}
$$
is not a nontrivial perfect power. This negates [the pinned existential statement](../../inputs/113258.lean) after shifting the summation index by one. The proof uses an explicit theorem on two logarithms and a finite modular certificate. It does not depend on abc.

[Left to Solve](https://lefttosolve.com/p/OeisA113258.conjecture) credits WillyNilsson with an earlier Lean disproof on 27 November 2026, using the same general strategy. See [the prior submission](https://github.com/lefttosolve2/open-math-agents/pull/5945). This is a separate ordinary proof and computation. No novelty claim or replay of that Lean project is intended.

## 1. The dominant term

At $n=4$ the sum is $125=5^3$. At 5 and 6 direct evaluation gives
$$
A(5)\equiv11\cdot23\pmod{23^2},\qquad
A(6)\equiv304\cdot661\pmod{661^2}.
$$
The two moduli are squares of primes. The simple prime in each value rules out any exponent greater than one.

Let $n\ge7$ and $M=(n-1)!\ge720$. The $i=2$ term is $2^M$. For $3\le i<n$, $(i+1)!\le(i!)^2$ and $n+1-i\ge2$, so terms from $i=3$ onwards are nonincreasing. Including the initial $1$ in the error gives
$$
0<A(n)-2^M\le(n-1)6^{(n-2)!}<2^{3(n-2)!}\le2^{M/2}.
$$
Indeed $6^3<2^8$ and $n-1\le2^{n-2}<2^{(n-2)!/3}$.

If $A(n)=b^e$ with $b,e>1$, take a prime $p\mid e$ and write $A(n)=y^p$. For $p<n$, $p\mid M$, so the next $p$-th power above $2^M$ exceeds it by at least $p\,2^{M(1-1/p)}>2^{M/2}$. It remains to exclude $p\ge n$.

## 2. A two-sided gap for large prime exponents

We prove the following slightly stronger assertion for **any** integer $M\ge720$. No integer $y\ge2$ and prime $p\ge6000$ satisfy
$$
0<|y^p-2^M|\le3\cdot2^{M/2}.
$$

Suppose they did. Then $2^{M-1}<y^p<2^{M+1}$. Hence $y$ cannot be a power of two, including 2 itself. The positive integers $2,y$ are multiplicatively independent and $y\ge3$. Put $\Lambda=|p\log y-M\log2|$ with natural logarithms. Using $|\log(1+t)|\le2|t|$ for $|t|<1/2$ gives
$$
\log\Lambda\le\log6-(M/2)\log2<-(M/2-3)\log2 .
$$

Apply [Bennett, Bugeaud and Mignotte, Theorem 3.1, p. 944](https://numdam.org/item/ASNSP_2013_5_12_4_941_0.pdf#page=4), their rational specialization of Laurent's two-logarithm estimate. Their heights are $h(2)=1$, $h(y)=\log y$ and the two positive coefficients are $M,p$. Thus
$$
\log\Lambda\ge-25.2\max\{\log b'+0.38,10\}^2\log y,\qquad b'=M/\log y+p.
$$
Here $b'<3p$ because $\log y>(M-1)(\log2)/p$ and $\log2>2/3$ by strict convexity of $1/x$ on $[1,2]$. Also $\log y<(M+1)(\log2)/p$. Combining the bounds forces
$$
\frac{357}{721}\le\frac{M/2-3}{M+1}
<\frac{25.2}{p}\max\{\log(3p)+0.38,10\}^2 .
$$
The right side decreases for real $p\ge6000$, by differentiating the two branches separately. At $6000$ it is below $25.2(10.5)^2/6000<357/721$, since $18000<2.7^{10}<\exp(10)$. This proves the assertion.

In particular whenever $M$ is divisible by all primes below 6000, the nearest perfect powers on either side of $2^M$ are exactly $(2^{M/2}-1)^2$ and $(2^{M/2}+1)^2$. Indeed those lie in the tested neighbourhood. For a smaller prime exponent the central term is itself a $p$-th power. For $p\ge3$ dividing $M$, the gap on either side is at least $2^{M(1-1/p)}\ge2^{2M/3}>3\cdot2^{M/2}$ by the difference of powers. This permits arbitrary changes of the tail strictly inside the two adjacent square gaps for $n\ge6000$.

## 3. Exact finite domain

There remain exactly 2,170,044 pairs $7\le n\le p<6000$ with $p$ prime. For each $p$ take primes $q=kp+1$ in increasing order. As $q>p\ge n$, every $i!$ is a unit modulo $q$. Evaluate
$$
s=\sum_{i=1}^n(i!\bmod q)^{(n+1-i)!\bmod(q-1)}\pmod q .
$$
Fermat's theorem makes this exactly $A(n)\bmod q$. If $A(n)=y^p$ then **either** $s=0$ **or** $s^k=1\bmod q$. Remove an index only when both tests fail. Every prime exponent finishes with the empty set.

The [certificate](panel.tsv) has one line per trial. The first three entries give $p,q$ and the survivor count, followed by all surviving indices in increasing order. Start each $p$ at the full interval $7,\ldots,p$. The [producer](produce.cpp) uses a complete table of powers of a primitive root modulo $q$ and the corresponding logarithms. The [checker](verify.cpp) independently sieves the primes, verifies the domain, and reconstructs every line. For a full row it fixes $i$ and iterates $u_1=i!$, $u_j=u_{j-1}^j\bmod q$, accumulating in the slot $n=i+j-1$. Sparse rows use direct modular exponentiation. It tests the power obstruction directly without discrete logarithms. In both programs $q\le6000001$ and $n<6000$, so products of two residues and sums of at most $n$ residues fit in unsigned 64 bits.

The [checker output](report.json) covers 780 prime exponents and 1,326 trials, with 2,170,967 residue evaluations. All 144 zero residues were retained for further testing. The largest modulus was 407707. There are no survivors. The [controls](controls.py) also recompute the exceptional cube, the two simple primes and the numerical cutoff, test small rows by explicit power sets, and require rejection of five malformed or incomplete panels. [Control outputs](controls.json)

## Replay

Run from this directory with a C++17 compiler and Python 3. The producer and direct checker were run separately with Apple clang 21.0.0 and Python 3.12.3. The checker uses four local threads.

~~~sh
set -e
t=$(mktemp -d)
c++ -std=c++17 -O3 produce.cpp -o "$t/produce"
c++ -std=c++17 -O3 -pthread verify.cpp -o "$t/verify"
"$t/produce" > "$t/panel.tsv"
cmp panel.tsv "$t/panel.tsv"
"$t/verify" < panel.tsv > "$t/report.json"
cmp report.json "$t/report.json"
python3 -B controls.py "$t/verify" > "$t/controls.json"
cmp controls.json "$t/controls.json"
~~~
