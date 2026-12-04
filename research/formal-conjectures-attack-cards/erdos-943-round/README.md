# Erdős #943. Reversible gcd tags and exact square lifts

The gcd-tag reduction is an exact bijection on **ordered positive** representations. E365's signed cubic bound gives a uniform subpower count when the two square multipliers are fixed, including across the gcd and tag choices. In the one-tag test through original sum 12,000, **595 of 2,428** locally admissible candidates with one tagged prime on the left and a nontrivial cube modulus passed the exact square test. The conjectural uniform bound with both parameter pairs varying remains open. [Lean target](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/ErdosProblems/943.lean#L29-L37) · [Earlier attack card](../erdos-943.md)

## Reversible gcd tags

For positive $z$, define $t(z)=\prod_{p:\,v_p(z)=1}p$. The canonical form is $z=t(z)r^3u^2$, with $t(z),r$ squarefree and $\gcd(t(z),ru)=1$. A prime of depth one enters the tag. At depth $e\ge2$, choose the unique $e=3b+2c$ with $b\in\{0,1\}$ and $c\ge0$. This proves existence and uniqueness, including $z=1$. The singleton tags are already used in Heath-Brown's treatment of gcd-normalized squarefull triples. Here they give the following two-way predicate for the ordered pair at a fixed sum. [SPRoUT canonical form](https://github.com/CheyLoveday/sprout/blob/d0b50f2e6c52c75eecd26b4f936ca8f1389f4398/maths/reconstruction-and-transfer.md#L171-L193) · [Heath-Brown, `1](https://arxiv.org/html/2601.07817v1#S1) · [Chojecki's gcd obstruction](https://www.ulam.ai/research/erdos943.pdf#page=3)

Given powerful $a,b>0$ with $a+b=n$, set $d=\gcd(a,b)$, $x=a/d$, $y=b/d$ and $h=n/d$. The inverse multiplies $(x,y)$ by $d$. Its exact guards are
$$
d \text{ is positive and powerful},\qquad
x,y>0,\quad \gcd(x,y)=1,\quad d(x+y)=n,\quad t(x)t(y)\mid d .
$$

- The gcd of positive powerful integers is powerful, since its prime exponents are minima. If $v_p(x)=1$, then $v_p(d)\ge1$ is needed for $dx$ to be powerful. The same holds on the right, and coprimality makes the tags disjoint.
- Conversely, for a prime dividing $dx$, either it divides $d$ and gets at least two units of valuation there, or it divides only $x$. In the latter case the tag guard excludes exponent one. This proves powerfulness on both sides. Coprimality gives $\gcd(dx,dy)=d$, establishing the other composition.
- Every tag prime is coprime to $h=x+y$, because it divides exactly one quotient. Consequently a tag prime $p$ lies at the full depth $v_p(d)=v_p(n)\ge2$. In particular $(t(x)t(y))^2\mid d$.

The example $(72,108)$ gives $(d,x,y)=(36,2,3)$, with tags $(2,3)$. Removing the powerful-gcd guard would incorrectly accept $(d,x,y)=(2,2,1)$ and reconstruct the pair $(4,2)$. The positive-pair count uses orientation throughout. In Lean, zero is powerful, so for $n>0$ the two ordered zero-endpoint pairs must be added precisely when $n$ itself is powerful. At $n=0$ the only pair is $(0,0)$. [Ordered convolution](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjecturesForMathlib/Combinatorics/Additive/Convolution.lean#L49-L63) · [Powerful convention](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjecturesForMathlib/Data/Nat/Full.lean#L46-L59)

**Lean adapter.** The [source draft](GcdTags.lean) defines `singletonTags`, proves the powerful-product criterion using `TagsSupported`, and supplies `positiveRepEquivTagged` with both inverse obligations filled. Its carrier uses the catalogue's `Nat.Powerful`. It is **uncompiled**. The project profile for Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` is blocked at the ODproof gate. The draft is retained under research pending a native build and an axiom report for `Erdos943.GcdTags.positiveRepEquivTagged`. [Profile record](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/bootstrap/W0.md#L41-L43)

On a qualified native verification host, run from the pinned repository root.

```sh
lake build FormalConjecturesForMathlib.Data.Nat.Full
scratch=$(mktemp -d)
cp research/formal-conjectures-attack-cards/erdos-943-round/GcdTags.lean "$scratch/Audit.lean"
printf '\n#print axioms Erdos943.GcdTags.positiveRepEquivTagged\n' >> "$scratch/Audit.lean"
lake env lean "$scratch/Audit.lean"
```

## Fixed square multipliers and the E365 theorem

Write $x=t_1r^3u^2$ and $y=t_2s^3v^2$. For fixed $d,t_1,t_2,u,v$, set $A=t_1u^2$ and $B=t_2v^2$. The equation for the varying positive kernels is
$$
A r^3+B s^3=h .
$$
A genuine coprime pair forces $\gcd(A,B)=\gcd(r,s)=1$. The integer polynomial $f(T)=AT^3+B$ has degree 3, its degree-three homogenization has content one, and it is separable over $\mathbb Q$: its derivative is $3AT^2$ and its constant term is nonzero. The right-hand side $h$ is nonzero. Thus the positive ordered kernel pairs inject into the primitive signed homogeneous level of `E365Global.primitive_signed_level`. Its stated bound is $2800\cdot3^{1+\omega(h)}=8400\cdot3^{\omega(h)}$. This uses the signed cubic theorem rather than the separate E365 powerful-pair counting theorem. The authenticated GitHub file has SHA-256 `7fd578a719604d2f538c12c0e90d57fdbe2d13cacf7d96c7588f5d6cea7bc3b9`. [Exact donor declaration](https://github.com/CheyLoveday/erdos-code/blob/31d278288539d88ca941bd1958a821394650d061/research/papers/p0365-counting/qualification/stewart-unconditional/E365Global/Unconditional.lean#L15-L31)

There is also an elementary bound on this positive coprime fibre. The coefficients and both kernels are units modulo $h$. Each solution gives $\rho=rs^{-1}\bmod h$, a unit root of $\rho^3\equiv-BA^{-1}\pmod h$. Equal roots imply $h\mid r_1s_2-r_2s_1$, while positivity bounds the absolute determinant by less than $h^{2/3}/(AB)^{1/3}\le h$. It vanishes, and equality of the ratios and of the cubic levels forces equality of both coordinates. The cube-root count is at most $3^{\omega(h)}$ by the Chinese remainder theorem. At primes other than 3 roots are simple. At powers of 3 the ratio of any two roots is 1 modulo 3, and $z^3-1=(z-1)(z^2+z+1)$ has $v_3(z^2+z+1)=1$ when $z\equiv1\pmod3$. So there are at most three roots at any power of 3.

For fixed **reduced** multipliers $u,v$, sum across $d,t_1,t_2$. At each $p^e\parallel n$, a divisor $d$ can have depth 0 or at least 2. A depth less than $e$ contributes a factor 3 from $3^{\omega(h)}$ and gives no tag choice. At full depth $e\ge2$ there are at most three choices for the tag label, with no factor from $\omega(h)$. Summing depth-by-depth costs at most $3e$ at each prime. The bound is therefore $8400\,3^{\omega(n)}\prod_{p^e\parallel n}e$ from E365, or $3^{\omega(n)}\prod_{p^e\parallel n}e$ from the elementary argument. Both are $O_\varepsilon(n^\varepsilon)$ uniformly in $u,v$.

If the fixed multipliers refer instead to the **original** normal form $n=u_0^2r_0^3+v_0^2s_0^3$, divide by $\gcd(u_0,v_0)^2\gcd(r_0,s_0)^3$. The coefficients then have content one and the reduced kernel pair is primitive. The same signed theorem applies for each common kernel divisor, and those choices cost at most $\tau(n)$. This also gives $O_\varepsilon(n^\varepsilon)$ for fixed original multipliers.

## One tag. Check the square after the congruence

Take $t=t_1>1,\ t_2=1$ and fix $d,h$ and the two kernels. Put $A=t r^3,\ B=s^3$. The unknown multipliers now satisfy $Au^2+Bv^2=h$. An exact test enumerates positive $u$ with $Au^2\le h-B$ and $Au^2\equiv h\pmod B$. For $z=(h-Au^2)/B$, require $\gcd(t,u)=1$ and $\gcd(Au,Bz)=1$ and then check $z=v^2$ with $v>0$. Together with the branch guards (squarefree kernels, $t\mid d$, $\gcd(t,r)=1$ and $d$ powerful), these equations are equivalent to a true lift.

There is a second exact method at modulus $h$. A true lift gives the unit root $\rho=uv^{-1}\bmod h$ of $\rho^2\equiv-BA^{-1}\pmod h$. As with the cubic, at most one positive lift has a given root, by the determinant bound $|u_1v_2-u_2v_1|<h/\sqrt{AB}\le h$. In fact at most one of the two opposite roots can lift on this tagged branch. Otherwise $h\mid u_1v_2+u_2v_1$, whereas weighted Cauchy gives $0<\sqrt{AB}(u_1v_2+u_2v_1)\le h$ and $AB>1$. The Chinese remainder theorem bounds the root count by $2^{\omega(h)+1}$, including the extra factor at 2. Pairing opposite roots bounds the positive one-tag fibre by $2^{\omega(h)}$.

To recover the lift of a unit root without scanning the whole $u$ interval, take $1\le\rho<h$ and write $u=\rho v-hk$. A true lift has $0\le k<v$, $\gcd(k,v)=1$, and $uv\le h/(2\sqrt{AB})<h/2$. Thus $|\rho/h-k/v|=u/(hv)<1/(2v^2)$. By Legendre's continued-fraction criterion, $k/v$ occurs among the convergents. Enumerate the convergents of the rational $\rho/h$ (both finite expansions), recover $u$, and test positivity, the tag guards, coprimality and the exact norm. This uses $O(\log h)$ convergents per supplied root. It gives a short exact filter once a unit root is known. [Legendre's criterion](https://www.staff.science.uu.nl/~beuke106/getaltheorie/getalscript.pdf#page=88)

**Replay.** The [checker](check.py) compares literal powerful pairs with the gcd round trip, then reconciles the interval square test and the continued-fraction test, branch by branch. Here “one tagged side” allows multiple primes in its tag, and “single prime” is the narrower case. Run `python3 check.py` from this directory for the [recorded counts](checks.json).

| Scope through original sum 12,000 | Result |
| --- | ---: |
| Ordered positive powerful pairs passing the gcd round trip | 31,685 |
| Exact lifts with one tagged side, both orientations | 5,330 |
| Exact lifts with a single tag prime, both orientations | 5,184 |
| Single tag prime on the left, $B>1$, after congruence and gcd guards | 2,428 candidates |
| Actual square lifts among those 2,428 candidates | 595 |
| Unit square roots modulo $h$ across the same single-prime, $B>1$ coefficient branches | 22,982 roots, 595 lifts |

At $d=9,h=83,A=3,B=8$, $u=1$ passes the congruence and both gcd guards but gives $z=10$. The same branch has a true lift at $u=5,z=1$, giving $(675,72)$ at sum 747. At $d=4,h=3,A=2,B=1$, both unit roots $1$ and $2$ pass the norm congruence, and only 1 lifts, giving $(8,4)$. These controls distinguish the three counts: congruent candidates, admissible candidates and actual lifts.

## What the two fibres buy when parameters vary

For each fixed $d,t_1,t_2$, set $\kappa=t_1t_2$. Any real witness has $(rs)^3(uv)^2=xy/\kappa\le h^2/(4\kappa)$, so at least one of $rs,uv$ is at most $(h^2/(4\kappa))^{1/5}$. The number of ordered pairs of product at most $K$ is $O(K\log(2K))$ for $K\ge1$. Each remaining fibre is subpower by the cubic or square argument above. Thus this labelled sector has
$$
O_\varepsilon\!\left(h^{2/5+\varepsilon}\kappa^{-1/5}\right)
\ \ll_\varepsilon\ n^{2/5+\varepsilon}/\kappa
$$
representations, since $\kappa^2\mid d$. The total number of divisor and tag labels is subpower. In particular the whole sector $\kappa\ge T\ge1$ costs $O_\varepsilon(n^{2/5+\varepsilon}/T)$. Taking $T=1$ recovers the known full $2/5+\varepsilon$ exponent. [Chojecki, `3](https://www.ulam.ai/research/erdos943.pdf#page=5)

The first unresolved count is the **number of realised kernel pairs** $(r,s)$ at fixed $d,h,t_1,t_2$, uniformly in those data. In the one-tag lane the new filter identifies a realised pair by an actual positive primitive norm solution. A uniform subpower support bound for the small-tag sectors, including the tag-free case, would feed directly into the two-fibre argument. The finite rates here measure only the selected range and give no asymptotic support estimate. ODskills' structural-invariant and bounded-round workflows were used for the two-way guard and the arithmetic controls. The [earlier card's SnakeMath workflow](../erdos-943.md#using-odskills-and-snakemath) can package a continuation with the same ordered witness keys.
