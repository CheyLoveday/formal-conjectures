# The exponent-seven trace exclusion

**Conditional theorem.** Under the RH hypotheses of Yu’s Theorem 1, exactly **33 imaginary quadratic fields** have class-group exponent seven. The largest absolute discriminant is **118,843**. Under ERH the 40 orders in Aiken, Ross, Shvydkoy and Xue’s Table A.7 are consequently the complete list by their Theorem 1.3(6). The finite calculation below rules out *unconditionally* a further field above $L=3.1\cdot10^{20}$ with least split prime at most 3391. The analytic input ensures every hypothetical further field has such a prime. The published smaller field census and Yu’s split-prime theorem are external inputs. [Yu, Theorem 1](https://zenodo.org/records/24658307) · [Published census, Theorem 1](https://arxiv.org/pdf/1803.02056#page=1) · [Aiken et al., Theorem 1.3(6)](https://arxiv.org/pdf/2605.26020#page=3)

**1. Reduce to a split-prime trace.** A class group of exponent seven has odd order. Genus theory forces its fundamental discriminant $D$ to be a single prime discriminant. The even cases already lie in the published census. A further field therefore has $D=-p$ for a prime $p\equiv3\pmod4$, $p>L$. Let $q$ be its least split prime. A prime ideal $P\mid q$ has $P^7=(\alpha)$ with $2\alpha=x+v\sqrt{-p}$, $x,v\in\mathbb Z$. The distinct valuations $7,0$ of $(\alpha)$ above $q$ force $v\ne0$. Absolute norm gives
$$x^2+p v^2=4q^7.$$
Changing signs allows $x\ge0$ and $|v|\ge1$. The bounds become $x\le X_q=\lfloor\sqrt{4q^7-L}\rfloor$ and $|v|\le V_q=\lfloor\sqrt{4q^7/L}\rfloor$. [Norm lemma](https://arxiv.org/pdf/1803.02056#page=2) · [Genus and order conventions](../../orders/ORDERS.md)

**2. Bound the least split prime.** For $p\equiv3\pmod4$ the character at a prime $q$ is $(q/p)$. Under its stated RH hypotheses Yu's Theorem 1 gives $q<(\log p)^2$ except at three small primes. Thus $q<\log^2(4q^7)$. The function $\log^2(4t^7)/t$ decreases for $t\ge3400$. At $3400$ a finite rational partial sum of $\exp(58.308)$ exceeds $4\cdot3400^7$, and $58.308^2<3400$. Also $4\cdot691^7<L$. Therefore the eligible least split primes are precisely among the 353 primes $701\le q\le3391$. [Yu, Theorem 1 and Remark 1.3](https://zenodo.org/records/24658307) · [Exact endpoint checker](check_receipt.py)

**3. Express all small inert-prime constraints on the trace.** Every odd prime $r\le691$ lies below $q$ and below the ramified prime $p$. Therefore $(-p/r)=-1$. Put $F_q(x)=x^2-4q^7=-pv^2$. If $r\nmid v$, then $F_q(x)$ is a nonresidue modulo $r$. If $r\mid v$, its residue is zero and necessarily $r\le V_q$. The sieve retains exactly these two possibilities. Distinct squarefree parts and possible factorizations require no separate search at this stage. These congruences and the implication from a field to their common solution are unconditional. [Exact sieve](norm_sieve.cpp)

**4. Exhaust the integer intervals.** The first seven odd primes give allowed residue classes $a$ modulo $W=3\cdot5\cdot7\cdot11\cdot13\cdot17\cdot19$. Each lift uses every $a+jW$ for $0\le j<r$ before updating the modulus by $r$. For the completed wheel each trace lies in one progression $a+jW$. For $23\le r\le79$, precomputed 64-bit masks test 64 consecutive progression indices at once. The remaining prime filters run individually; the final bound $x\le X_q$ includes both endpoints of each branch. Powers and square-root comparisons use unsigned 128-bit integer arithmetic, and progression indices use 64-bit integers. The 353 branches together have 429,810,068,955,587 trace positions before sieving. **Zero traces survive.** The retained results have SHA-256 `9edb36d4e548c44930125177f66b59f194d73860fcaf5196d85c44e8d52839dc`. [Per-prime receipt](traces7.csv) · [Source and scalar controls](norm_sieve.cpp) · [Independent review](../e7-analytic/REVIEW.md)

The 2020 census already used a fixed least split prime and its principal power; its companion C program covers $q\le197$ and exponents up to eight. Here the prime-discriminant restriction simplifies the zero-residue case, and the newer split-prime bound makes the trace scan through $q=3391$ sufficient. [Authors' original algorithm](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Computeralgebra/Exponent/smallest_split_fixed.c)

## Reproduction

From this directory, use a C++17 compiler supporting unsigned 128-bit integers. The original source SHA-256 is `0aded211b415f35d4039ac19501ffb34b3df8c9367bae3e61abaeef921d84a98`. The independent Python checker verifies the prime domain, both bounds, wheel cardinalities, and the recorded survivor counts. Replaying the C++ enumerator recomputes the latter.

```sh
c++ -O3 -std=c++17 -Wall -Wextra norm_sieve.cpp -o /tmp/idoneal-norm-trace
/tmp/idoneal-norm-trace --control
/tmp/idoneal-norm-trace 701 3399 > /tmp/idoneal-traces7.csv
cmp /tmp/idoneal-traces7.csv traces7.csv
python3 check_receipt.py 7 traces7.csv
```
