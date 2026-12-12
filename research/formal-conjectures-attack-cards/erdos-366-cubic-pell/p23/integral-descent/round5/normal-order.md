# The least possible coefficient support over all odd degrees

Fix a positive squarefree $B$. Use $H=1+B u^2$ and $H_m=c_m h_m^3$ as in the [propagation theorem](propagation.md). For any fixed $\epsilon>0$ and all but $o(Y)$ positive integers $u\le Y$,
$$
(1-\epsilon)\log\log Y
\ \le\ \min_{m\ge1,\ m\ {\rm odd}}\omega(c_m)
\ \le\ (1+\epsilon)\log\log Y.
$$
The same holds in any fixed arithmetic progression. There is no primality, size or fullness restriction on $m$. Throughout, $\omega$ counts distinct prime factors and logarithms are natural.

## Finding a useful order

Write $K=\mathbb Q(\sqrt{-B})$. We can obtain arbitrarily high 3-rank in a **fixed finite list** of orders, with at least one applicable to almost every $u$ up to a prescribed error. Choose $a\ge2$ and $\delta>0$. Take a finite pool of primes $l\equiv1\bmod 12B$ outside the fixed progression modulus. Their reciprocal sum can be made arbitrarily large by the prime number theorem in a fixed progression. In a uniform residue modulo the product of the pool, the events $l\mid u$ are independent with means $1/l$. Their count has variance at most its mean. Choose the pool so that fewer than $a$ hits have probability below $\delta$ by Chebyshev. Split into finitely many residue classes according to that product. In each good class choose $f$ to be the product of $a$ hits. Then $R=\mathbb Z+fO_K$ contains $u\sqrt{-B}$.

Write $3^b=|\operatorname{Pic}(R)/3\operatorname{Pic}(R)|$. We have $b\ge a-1$. Indeed the kernel of extension to $O_K$ is
$$
(O_K/fO_K)^\times\big/\big((\mathbb Z/f\mathbb Z)^\times\operatorname{im}(O_K^\times)\big).
$$
To see this, use ideals prime to $f$. A principal extension is specified by a generator modulo $f$ up to units, and a scalar unit residue gives a principal contraction. Conversely each invertible residue lifts to an element prime to $f$, giving such a contraction. This is the [earlier kernel argument](../round3/argument.md) with the units retained. All $l\mid f$ split by quadratic reciprocity, since the field discriminant divides $12B$. Thus before dividing by the cyclic unit image the group is $\prod_{l\mid f}\mathbb F_l^\times$. Each factor has order divisible by three. The unit image costs at most one dimension modulo cubes. For any finite abelian group the quotient by three and the subgroup killed by three have equal size. The latter subgroup of the kernel injects into that of the class group. This avoids assuming an injection after reduction modulo three.

## Counting detected prime divisors

For each fixed $R$ the split rational primes detected by $R$ have natural density $(1-3^{-b})/2$. Indeed the [ring class field and Artin map](https://math.mit.edu/classes/18.783/2021/LectureNotes21.pdf#page=4) give an extension of $K$ with group $\operatorname{Pic}(R)/3\operatorname{Pic}(R)$ on taking the fixed field of the cubes. It is Galois over $\mathbb Q$ since complex conjugation takes an ideal to its inverse class. The required Frobenius elements are the nonidentity elements in the subgroup over $K$, a union of conjugacy classes. Apply [Chebotarev, including natural density for number fields](https://math.mit.edu/classes/18.785/2021fa/LectureNotes28.pdf#page=8). For a fixed prime set of natural density $\theta$ among primes this gives reciprocal sum $(\theta+o(1))\log\log x$ by partial summation and the prime number theorem.

Restrict to primes $p\le Y^{1/5}$ away from $6B$, the pool and the progression modulus. For a split prime the event $p\parallel H$ occupies exactly $2(p-1)$ residues modulo $p^2$ by simple lifting. Distinct primes are independent under uniform reduction modulo the product of their squares. On an interval in the fixed progression the error in the single probability is $O(p/Y)$ and in a joint probability $O(pq/Y)$ by counting the allowed residues, with constants allowed to depend on the progression and pool. These errors sum to $o(1)$ even for the second moment.

Thus the number of detected $p\parallel H$ in this range has mean $(1-3^{-b}+o(1))\log\log Y$ and variance $O(\log\log Y)$. Each contributes at least one prime to **every** $c_m$ by propagation. Choose $a$ large enough that $3^{1-a}<\epsilon/2$. Chebyshev proves the lower bound except on a proportion with limit superior at most $\delta$. Let $\delta$ tend to zero. All field and progression estimates were taken with the finite pool fixed.

For the upper bound take $m=1$. Use all split primes up to the cutoff and the event $p\mid H$, of probability $2/p$ before interval errors. Its count has mean $(1+o(1))\log\log Y$ and variance $O(\log\log Y)$ by the same calculation. Inert primes cannot occur away from $2B$, and the number above the cutoff is bounded since $H\le1+BY^2$. Hence $\omega(c_1)\le\omega(H)$ gives the result.

The stronger [forced-prime bound](forcing.md) uses cube-fullness. It cannot hold with this unrestricted minimum.

## A second proof with rational residues

There is a short proof of this particular normal order without ring class fields. Use the same $a$ primes $l$ dividing $u$ and label a prime by its residue modulo cubes at each $l$. All $Q_e(S)$ are 1 modulo $l$ since $S\equiv1\bmod l$. Thus all the principal relations in [propagation](propagation.md) hold in the product of these cubic quotients. None of the primes involved divides $u$. Among split primes the fraction with all labels zero is $3^{-a}$ by CRT and the prime number theorem for the fixed modulus $8Bf$. The split condition is determined modulo $8B$, independently of the $a$ cubic tests. Replacing $b$ by $a$ gives exactly the same estimates. The ideal argument also applies to individual inputs lacking these factors of $u$.
