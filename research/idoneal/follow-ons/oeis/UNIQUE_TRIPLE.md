# Integers with a unique strict representation (OEIS A093669)

**Theorem.** Exactly 23 positive integers have just one representation $n=ab+ac+bc$ with $0<a<b<c$. In increasing order they are

```text
11 14 17 19 20 27 32 34 36 43 46 49 52 64 67 73 82 97 100 142 148 163 193
```

This answers T. D. Noe's question whether further terms occur. It also gives the maximum 193 in A094377 at index 1. The previously reported direct search extended to one million. The following reduction puts every possible solution within that interval and a fresh calculation checks the complete finite set. [Pinned A093669](https://github.com/oeis/oeisdata/blob/5a2bbe4e2ce4b3305cd79b97086d1bf308a33fb7/seq/A093/A093669.seq) · [A094377](https://oeis.org/A094377)

**1. Transfer the strict count to proper classes.** Write $-4n=f^2D_K$ with $D_K$ fundamental. Count all reduced positive definite integral forms of discriminant $-4n$, allowing imprimitive forms. A positive strict triple corresponds to $[a+b,2a,a+c]$, with $0<2a<a+b<a+c$. Its inverse has middle coefficient $-2a$. They are two distinct reduced representatives. Conversely each inverse pair of distinct reduced representatives arises this way by taking the one with positive middle coefficient $B$ and setting $(a,b,c)=(B/2,A-B/2,C-B/2)$. Here $B$ is even since the discriminant is divisible by four. Interior forms with $B=0$ and boundary forms with $|B|=A$ or $A=C$ are self-inverse. For the latter two conditions this follows by a shear or swap to the reduced sign representative. Scaling by the content preserves each boundary. Thus precisely one inverse pair of non-self-inverse classes occurs across all the orders with conductors dividing $f$. [Cox, Definition 2.7, Theorem 2.8 and §3 on inversion](https://www.math.utoronto.ca/~ila/Cox-Primes_of_the_form_x2%2Bny2.pdf)

**2. The full order must contain that pair.** For $g\mid f$ extension of ideals induces a surjection $\mathrm{Pic}(\mathcal O_f)\to\mathrm{Pic}(\mathcal O_g)$. One description uses the group of maximal-order ideals prime to $f$. Every lower-order class has such a representative since every primitive proper class represents an integer prime to $f$. Contract that ideal to $\mathcal O_f$ and extend to $\mathcal O_g$ to recover the original class. A group of exponent dividing two can only have quotients of exponent dividing two. Therefore the sole non-self-inverse pair must already occur in $G=\mathrm{Pic}(\mathcal O_f)$. There are exactly $|G[2]|+2$ elements of $G$. The subgroup size $|G[2]|$ divides that total, hence is 1 or 2. The class number is accordingly 3 or 4. Surjectivity to the maximal order also gives $h_K\le4$. [Cox, Corollary 7.17 and Proposition 7.20](https://www.math.utoronto.ca/~ila/Cox-Primes_of_the_form_x2%2Bny2.pdf)

**3. Bound the conductor and enumerate.** Watkins's classification gives maximum absolute fundamental discriminants $163,427,907,1555$ for class numbers $1,2,3,4$. For imaginary quadratic orders the unit index is at most three, and the Kronecker symbol at each prime is at most one. The order class-number formula gives $h(-4n)\ge\varphi(f)/3$, hence $\varphi(f)\le12$. Since $\varphi(p^j)^2/p^j=p^{j-2}(p-1)^2$, every prime-power factor contributes at least one, except $2^1$, which contributes $1/2$. Thus $f\le 2\varphi(f)^2\le288$. Computing the 288 totients by gcd gives maximum eligible $f=42$, whence

$$
n=f^2|D_K|/4\le 42^2\cdot1555/4=685755.
$$

[Watkins, Table 4](https://magma.maths.usyd.edu.au/~watkins/papers/smallcn.pdf) · [Cox, Theorem 7.24](https://www.math.utoronto.ca/~ila/Cox-Primes_of_the_form_x2%2Bny2.pdf)

For this bound $L$, iterate $a\le\sqrt{L/3}$ and $a<b\le\sqrt{L+a^2}-a$. Each such pair generates the progression $ab+(a+b)c$ for $c=b+1,b+2,\ldots$ up to $L$. These bounds follow from $n>3a^2$ and $n>b^2+2ab$. Every strict representation increments the corresponding count once. Capping counts at two retains exactly the predicate of interest. The checker found the displayed 23 entries and agreed against exact division for every $1\le n\le1000$. For the largest, the witness is $(4,7,15)$. Equal edges are excluded throughout. This argument uses the low-class-number theorem; an existence theorem for one strict representation alone gives no upper bound on its multiplicity. [Reproducible checker](check_counts.py)

## With equal coordinates allowed (OEIS A093670)

T. D. Noe also asked whether further positive integers have exactly one representation with $1\le a\le b\le c$. The answer is **no**. The complete list has 16 members. [Pinned problem and earlier search](https://github.com/oeis/oeisdata/blob/5a2bbe4e2ce4b3305cd79b97086d1bf308a33fb7/seq/A093/A093670.seq)

```text
3 5 7 8 9 12 13 14 16 25 28 34 37 46 82 142
```

Every representation with distinct coordinates also meets the weak inequalities. Consequently a weak singleton has either zero or one strict representation. The first case is exhausted by the 65 Euler numbers, by the idoneal-number completeness theorem. The second is exhausted by the 23 integers proved above. These lists are disjoint. For each of the 88 candidates and each $1\le a\le\lfloor\sqrt{n/3}\rfloor$, test $a\le b\le\lfloor\sqrt{n+a^2}\rfloor-a$ and retain integer $c=(n-ab)/(a+b)$ with $c\ge b$. This counts all weak representations and gives exactly the displayed list. Its final entry has witness $(1,10,12)$. [Euler completeness](../../README.md) · [Finite checker](check_counts.py)
