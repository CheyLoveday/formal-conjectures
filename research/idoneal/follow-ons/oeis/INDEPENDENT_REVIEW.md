# Independent checks on the order and multiplicity arguments

The OEIS workstream rederived these arguments separately from the author of the order search and global census. The two workstreams share the same workspace and model family. This is a second derivation and an independent arithmetic implementation, with no external expert review.

## Nonmaximal orders with class-group exponent exactly seven

I obtain the same seven discriminants. Let $d$ be the fundamental discriminant and $f>1$ the conductor. Extension onto the maximal order is surjective, so its group also has exponent dividing seven. Both group orders must be powers of seven, including one, and hence odd. For $d<-4$ the unit index is one. Each prime $q^a\parallel f$ contributes $q^{a-1}(q-(d/q))$ to the order of the kernel.

1. For odd unramified $q$, the last factor is even. Ramified odd $q$ must be seven. Since the field genus group has order $2^{t-1}$ for the $t$ prime discriminants dividing $d$, odd field class number forces $t=1$. Ramification of seven then forces $d=-7$. For $q=7$ Voight's local quotient at a ramified prime $q\ge5$ is cyclic of order $7^a$. Since it embeds in the ring class group for ordinary units, exponent dividing seven gives $a=1$. Class number alone would allow $a>1$.
2. At two, inert or ramified behaviour respectively contributes a factor 3 or 2. Splitting and exact valuation one in $f$ are necessary. Thus $f=7,14$ for the ramified-seven case, or $f=2$. In the latter case extension is an isomorphism. A split prime ideal of norm two then has principal seventh power. A generator is nonrational since the conjugate prime has distinct ideal valuation. Its norm is 128, while every nonrational integer of this field has norm at least $|d|/4$. Hence $|d|\le512$ and splitting and genus theory force $d=-p$ for a prime $p\equiv7\pmod8$.
3. At $d=-4$, an odd $q$ is split for $q\equiv1\pmod4$ and inert for $q\equiv3\pmod4$. Thus its local factor is divisible by four, and quotienting by the unit index two leaves even order. A power-of-two conductor gives class number a power of two. At $d=-3$, an unramified odd prime contributes an even factor surviving division by three. The remaining conductors are supported on two and three, and all their group orders have only those prime divisors.
4. In the finite list one need only retain groups of order seven, unless a group order divisible by 49 occurs. The author's checker explicitly rejects this unresolved branch. PARI/GP 2.17.3 independently returned the same seven by scanning all discriminants $-25000\le D<0$ of nonmaximal imaginary quadratic orders and inspecting actual cyclic invariants. The analytic split-prime cutoffs for other exponents were outside this review.

[Voight, Appendix A](https://jvoight.github.io/articles/quadforms-mcom-fixed-errata-071918.pdf#page=18) · [Cox, Chapters 3 and 7](https://www.math.utoronto.ca/~ila/Cox-Primes_of_the_form_x2%2Bny2.pdf) · [Ordered candidate calculation](../orders/check_orders.py)

The PARI input and output were as follows.

```gp
found=List(); forstep(D=-3,-25000,-1,if((D%4==0 || D%4==1) && coredisc(D)!=D, c=quadclassunit(D).cyc; if(#c && c[1]==7, listput(found,D)))); print(Vec(found))
[-284, -343, -604, -892, -1372, -1852, -1948]
```

## Coverage of the multiplicity census

Let $r(n)>0$ count strictly increasing triples. Dividing each reduced form by its content decomposes all proper classes over orders with conductors dividing the full conductor $f$. Each strict triple occurs as a distinct inverse pair. Extension onto every lower-conductor class group is surjective. Consequently the full group $G$ has a non-self-inverse element, and $h=|G|$ satisfies $h-|G[2]|\le2r(n)$. Since $G[2]$ is proper, $h\le4r(n)$. For weak counts $w$, this gives $h\le4w$ whenever $r>0$. If $r=0$ Euler supplies a separate complete list, including all weak counts that arise there. The implemented set equality check covers that branch. For multiplicity one the independent conductor bound and complete direct search recover 23 entries. [Independent multiplicity-one proof](UNIQUE_TRIPLE.md)

I also derived the ambiguous-form term by counting its two disjoint families. Diagonal classes number $(\tau(n)+[n\text{ square}])/2$. Nondiagonal ambiguous classes correspond exactly to repeated positive edges $u$ and satisfy $n=uv$ with $v>u$ of the same parity. For odd $n$ the square diagonal cancels the omitted equal factor pair. For $v_2(n)=1$ there is no same-parity pair, and for $v_2(n)\ge2$ the latter count is $(\tau(n/4)-[n\text{ square}])/2$. The total is $\max(1,v_2(n))\tau(n_{\rm odd})$ in all three cases. This checks both signs and the single count for a cube in the implementation.

The field table is a substantive source premise. Kimura's paper and accompanying tables report completeness through class number 1000; I did not replay the published global sieve or zero-free proof. The conductor formula bounds $\varphi(f)$ by the unit index times the class-number cap divided by the field class number. The code enumerates all admitted conductors via $f\le2\varphi(f)^2$ and restores the maximal-order term separately when summing class numbers. [Kimura's paper](https://arxiv.org/abs/2610.21511) · [Data and verification record](https://github.com/iwaokimura/cln-imq-2k)

I checked all 276 min/max/count values for multiplicities 0 through 45 by enumerating strict and weak integer triples directly through 200,000 and comparing against the delivered CSV. Each sorted pair $a,b$ generates the progression $ab+(a+b)c$, starting at $c=b+1$ or $c=b$. Saturation at 46 preserves all 46 exact multiplicities of interest. The argument above supplies the bound in class-number space needed for global coverage. This finite control alone covers $n\le200000$. CSV SHA-256 at review was `dd696bd7ad9418659dec75f4f5832926263bd9fe927f554d928b23305bc0ed3d`. [Independent checker](check_census_review.py) · [Reviewed CSV](../multiplicity/census.csv)

```sh
python3 -B research/idoneal/follow-ons/oeis/check_census_review.py research/idoneal/follow-ons/multiplicity/census.csv
```
