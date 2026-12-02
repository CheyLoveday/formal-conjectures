# Global counts for each fixed number of representations

For $n\ge1$ let $r(n)$ count the solutions $0<a<b<c$ of $n=ab+ac+bc$, and let $w(n)$ count those with $1\le a\le b\le c$. The six columns of the census give the least input, greatest input and number of inputs of each multiplicity, first for $r$, then for $w$. Each row is a statement about **all positive integers**. The cutoff in the proof is on the class number. Several of the OEIS entries report finite searches in the input $n$. [A094376](https://oeis.org/A094376) · [A094377](https://oeis.org/A094377) · [A094378](https://oeis.org/A094378) · [A094379](https://oeis.org/A094379) · [A094380](https://oeis.org/A094380) · [A094381](https://oeis.org/A094381)

The largest run processed **16,453,493 fundamental discriminants**. It classified 1,901,020 inputs with $r(n)\le500$ and 1,878,311 with $w(n)\le500$. At $k=500$ both maxima are 23,347,318. There are 17,661 inputs in the strict row and 18,497 in the weak row. The complete CSV has SHA-256 `57732a4dd628ac532e38a6823b70a5cf5893f5283f2ef809c1c5f50bccad569a`. [All 501 rows](census500.csv)

## 1. Turn small multiplicity into a bound on class number

Write $-4n=df^2$ for the unique negative fundamental discriminant $d$ and conductor $f$. A strictly increasing triple gives the strictly reduced form $[a+b,2a,a+c]$ and its inverse, obtained by negating the middle coefficient. The inverse pair determines the triple. For all positive definite integral forms of discriminant $-4n$, divide by the content. This gives a disjoint union of the proper primitive classes of discriminants $dt^2$ for $t\mid f$. Scaling gives the inverse map. Negation fixes precisely the classes represented by a reduced form with middle coefficient zero, or by a form on either reduction boundary. [Reduction and conductor maps in the multiplicity-one proof](../oeis/UNIQUE_TRIPLE.md)

For $r(n)>0$ at least one $\mathrm{Pic}(\mathcal O_t)$ therefore contains a non-self-inverse class. The full group $G=\mathrm{Pic}(\mathcal O_f)$ surjects onto it and has the same property. Put $h=|G|$ and $g=|G[2]|$. The full group contributes $(h-g)/2$ inverse pairs to $r(n)$. Its two-torsion subgroup is proper, so $g\le h/2$. Hence

$$
 h(d)\le h(-4n)\le4r(n)\le4w(n)\qquad(r(n)>0).
$$

This also proves that each positive strict multiplicity occurs only finitely often, by finiteness of fields of bounded class number and the conductor bound below. Together with finiteness of the zero row this gives $r(n)\to\infty$ and $w(n)\to\infty$ as $n\to\infty$. For the missing branch $r(n)=0$, Euler's classification gives precisely 65 positive inputs. The checker verifies that all 65 occur in the enumeration before accepting any weak row. In particular it covers the weak inputs whose triples all have repeated sides. [Euler classification and local verification](../../README.md)

## 2. Enumerate every admissible conductor

Given a maximum multiplicity $K$, set $H=4K$. Take every fundamental $d$ with $h(d)\le H$ from Kimura's table. The 2026 preprint proves completeness through $h=2000$ using an explicit zero bound and a sieve. This external theorem and the published tabulation are inputs. The checker authenticates the uncompressed data against the author's SHA-256. [Paper, v2](https://arxiv.org/abs/2610.21511v2) · [Pinned tables and checksums](https://github.com/iwaokimura/cln-imq-2k/tree/ebe695355f8e8d519264040819309fb6152030fd/lists)

For $f>1$, the ring class formula gives $h(df^2)=h(d)g_d(f)/u$, where $u=3,2,1$ for $d=-3,-4$, and ordinary units respectively, and
$g_d(f)=\prod_{p^v\parallel f} p^{v-1}(p-\chi_d(p))$. Here $\chi_d$ is the Kronecker character. Since $g_d(f)\ge\varphi(f)$, enumerate the conductors with $\varphi(f)\le uH/h(d)$. The elementary bound $f\le2\varphi(f)^2$ follows prime by prime, with only $p^v=2$ contributing a factor below one to $\varphi(f)^2/f$. For speed one can bound $f/\varphi(f)$ by the product of $p/(p-1)$ for the initial primes whose primorial fits under that quadratic bound. This gives an exhaustive small totient sieve. Include $f=1$ and retain only $4\mid df^2$ and $h(df^2)\le H$. Every input has a unique $(d,f)$. [Ring class number formula and units](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=5)

## 3. Recover both multiplicities exactly

Let $S=\sum_{t\mid f}h(dt^2)$ count all proper reduced forms, each with weight one. With $g_d(1)=1$, multiplicativity gives

$$
S=h(d)\left(1+\frac{T_d(f)-1}{u}\right),\qquad
T_d(p^v)=1+(p-\chi_d(p))(1+p+\cdots+p^{v-1}).
$$

The maximal-order term $h(d)$ occurs with its own unit group. In particular retaining the factor $u$ at conductor one would give wrong results for the square and Eisenstein fields.

The diagonal forms $[A,0,C]$ with $AC=n$ number $J=(\tau(n)+[n\text{ square}])/2$. The other self-inverse forms correspond to unordered repeated-edge triples $(u,u,s)$, hence to $n=uv$, with $u<v$ and $u\equiv v\pmod 2$, by $v=u+2s$. This counts the cube once. Their number $B$ is the strict factor-pair count of $n$ when $n$ is odd, zero when $v_2(n)=1$, and the strict factor-pair count of $n/4$ when $4\mid n$. Write $n=2^j m$ with $m$ odd. The square corrections cancel and give

$$
J+B=\max(1,j)\tau(m),\qquad
r(n)=\frac{S-J-B}{2},\qquad w(n)=r(n)+B.
$$

## 4. Reproduce the tables

From the repository root, using Python 3.9 or later, run

```sh
curl -fL -o /tmp/idoneal-fields-2000.xz https://raw.githubusercontent.com/iwaokimura/cln-imq-2k/ebe695355f8e8d519264040819309fb6152030fd/lists/imq_h2000.txt.xz
python3 -B research/idoneal/follow-ons/multiplicity/census.py /tmp/idoneal-fields-2000.xz /tmp/idoneal-census.csv --through 500
cmp /tmp/idoneal-census.csv research/idoneal/follow-ons/multiplicity/census500.csv
```

The separate $h\le1000$ file produced [the first 251 rows](census250.csv), byte-identical to the prefix of the larger table. A second method enumerated triples directly through 5,916,073 and recovered all 1,506 cells of that prefix. On the full file, PARI/GP enumerated positive divisors of $n+a^2$ for every $a\le\sqrt{n/3}$ at all 1,507 distinct inputs occurring as minima or maxima. These counts check attainment at every extremum. Exhaustiveness beyond those inputs comes from the class-number argument. Reproduce with `python3 -B research/idoneal/follow-ons/multiplicity/check_endpoints.py research/idoneal/follow-ons/multiplicity/census500.csv`. [Independent divisor checker](check_endpoints.py) · [OEIS comparison](../oeis/OEIS_COMPARISON.md)

A first run through $k=45$ is retained at the checksum pinned by the [independent review](../oeis/INDEPENDENT_REVIEW.md). Its 276 min/max/count entries admit a second check by generating the triples directly. [First table](census.csv) · [Direct enumeration](../oeis/check_census_review.py) · [Global enumerator](census.py)

For example, exactly 23 integers have a unique strict representation, with largest input 193. Exactly 16 have a unique weak representation, with largest input 142. At multiplicity 100 the strict and weak maxima are both 867,262, while the numbers of qualifying integers are 2,926 and 3,023. At multiplicity 250 the maxima separate to 5,916,073 and 5,554,642. The $k=1$ strict result has an additional proof using Watkins's older class-number-four classification and a smaller direct search. [Unique strict triples](../oeis/UNIQUE_TRIPLE.md)
