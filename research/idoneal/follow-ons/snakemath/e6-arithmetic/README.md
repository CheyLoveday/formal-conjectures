# Imaginary quadratic class groups of exponent six

**Conditional theorem.** Assume RH for the Riemann zeta function and for the primitive quadratic Dirichlet functions of fundamental discriminants, as in Yu's Theorem 5. Then exactly **432 imaginary quadratic fields** have class-group exponent six, and the largest absolute discriminant is **5,761,140**. Under the ERH assumption of Aiken, Ross, Shvydkoy and Xue, their Table A.6 of **1,236 orders** is consequently complete by their Theorem 1.3(5). The finite exclusion below uses integer arithmetic. The analytic split-prime input is a preprint, and the field census below the lower endpoint is an imported published theorem. [Yu, Theorem 5](https://zenodo.org/records/24658307) · [Elsenhans–Klüners–Nicolae, Theorem 1 and Table 1](https://arxiv.org/pdf/1803.02056#page=1) · [Aiken et al., Theorem 1.3 and Table A.6](https://arxiv.org/pdf/2605.26020)

**1. A hypothetical further field produces a nonrational norm generator.** Let $D<0$ be its fundamental discriminant and put $L=3.1\cdot10^{20}$. The published field census handles $|D|\le L$. Let $q$ be the least split prime. For either prime $P$ above $q$, the group exponent gives $P^6=(\alpha)$. The valuations at $P$ and its conjugate are $6,0$, so $\alpha$ is nonrational. Since $\alpha$ is an algebraic integer, $2\alpha=x+v\sqrt D$ with $x,v\in\mathbb Z$. Taking norm gives $4q^6=x^2+|D|v^2$ with $v\ne0$. We may take $x\ge0$ by changing sign. Thus $|D|\le4q^6$ and $x\le\lfloor\sqrt{4q^6-L}\rfloor$. This step also applies when $D$ is even. [Split-prime norm lemma](https://arxiv.org/pdf/1803.02056#page=2)

**2. Bound the least split prime.** All six exceptions of Yu's Theorem 5 lie inside the published field census. Therefore $q<(6/5)(\log|D|)^2\le(6/5)\log^2(4q^6)$. The function $\log^2(4t^6)/t$ decreases for $t\ge2910$ by differentiation. At $2910$, a rational partial sum of $\exp(49.243)$ proves $\log(4\cdot2910^6)<49.243$, and $(6/5)(49.243)^2<2910$. Also $4\cdot2063^6<L$. Hence $q$ is one of the 110 primes from 2069 to 2909. [Exact endpoint and receipt checks](../e7-arithmetic/check_receipt.py)

**3. Exclude each trace.** For every odd prime $r\le691<q$, the field character $(D/r)$ is either zero or minus one. The identity $x^2-4q^6=Dv^2$ implies that its reduction modulo $r$ is either zero or a quadratic nonresidue. Retaining zero for every $r$ covers both ramification and divisors of $v$. The enumerator applies this necessary condition to every integer $0\le x\le\lfloor\sqrt{4q^6-L}\rfloor$. Over all branches the original intervals contain 2,792,824,812,301 trace positions. None survives. This establishes the exclusion for a least split prime in this range independently of RH. [Per-prime receipt](traces6.csv) · [CRT enumerator](crt_trace.cpp)

The enumerator builds admissible residue classes modulo $M=3\cdot5\cdot7\cdot11\cdot13\cdot17\cdot19$ and separately modulo $B=23\cdot29\cdot31\cdot37$. For $x=a+Mt$ in an admissible first class, the second constraint is $t+M^{-1}a\equiv M^{-1}b\pmod B$ for some admissible $b$. Scanning its sorted residues between the exact endpoints covers all eligible traces. A lookup modulo $41\cdot43\cdot47\cdot53$ precedes the remaining single-prime tests. A second, serial enumeration with the retained source reproduced the per-prime receipt byte for byte. Its SHA-256 is `e555655acda807235e3fea590035121f1c0775680a1fed97895edc8fce013ef0`. The floating estimate used to initialise a square root is corrected by exact 128-bit inequalities. The independent Python checker verifies the returned bounds by integer square root.

## Reproduction

From this directory, run the following with a C++17 compiler that supports unsigned 128-bit integers.

```sh
c++ -O3 -Wall -Wextra -std=c++17 crt_trace.cpp -o /tmp/idoneal-crt-trace
/tmp/idoneal-crt-trace --control
/tmp/idoneal-crt-trace 6 2064 2910 > /tmp/idoneal-traces6.csv
cmp /tmp/idoneal-traces6.csv traces6.csv
python3 ../e7-arithmetic/check_receipt.py 6 traces6.csv
```

For the positive control, the least split prime in $\mathbb Q(\sqrt{-163})$ is 41. The sixth and seventh powers of $(1+\sqrt{-163})/2$ give the trace magnitudes 122958 and 459199. Both are retained when using the odd primes below 41. Direct scalar enumeration agrees on all 873 and 1,001 surviving traces in those two control intervals. A fixed-least-split-prime norm search already appears in the published field census, whose authors supply code through $q=197$. [Original algorithm](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Computeralgebra/Exponent/smallest_split_fixed.c)
