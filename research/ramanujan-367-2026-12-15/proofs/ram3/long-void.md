# Long prime-free intervals containing many doubled primes

**Theorem.** Fix any real $C>0$ and integer $M\ge1$. For any fixed $\lambda>\max(C,2M)$, put $L=\log X$, $h=\lfloor\lambda L\rfloor$. For every sufficiently large integer $X$, at least $c_{\lambda,M}X$ integers $t$ in $(X,2X]$ satisfy both

$$
\pi(t+h)-\pi(t)=0,\qquad
\pi((t+h)/2)-\pi(t/2)\ge M,
$$

with $c_{\lambda,M}>0$. In particular the length can be arbitrarily large in units of the mean prime spacing. This is an unconditional argument using the suppression method of [OpenAI, *Positive lower density of large prime gaps*, 25 September 2026](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/Positive-lower-density-of-large-prime-gaps-September-25-2026/main.pdf) (OAI).

The extra point here is to detect doubled primes **inside** the interval whose ordinary primes are being suppressed. On a doubled prime the coordinate for that very shift disappears by Möbius cancellation. The two detector calculations below implement this observation, including the local correction at 2. We need only one prime mark in any asymptotic formula.

## 1. The suppression input

Use OAI's notation $I=\{h+1,\ldots,2h\}$, with expectation over integer $X<m\le2X$. Let $A$ count primes among $m+I$ and $B$ count twice-primes there. We may use $t=m+h$ and discard the last $h$ origins.

Fix $\tau=1/8$. For $1\le j\le k$, let $f_j$ be real, smooth, symmetric and compactly supported in the **interior** $s_i>0$, $\sum s_i<\tau$. Write $F_j(v)=\int_{s_i\ge v_i}f_j(s)\,ds$ and allow a scalar $F_0=f_0$. For a set $S=\{a_1,\ldots,a_j\}$ put

$$
D_S(m)=\sum_{d_i\mid m+a_i}\left(\prod_i\mu(d_i)\right)
F_j((\log d_i/L)_i),\qquad
Z=\sum_{S\subset I,\ |S|\le k}D_S,\quad
w=\sum_{j=0}^k\frac{\lambda^j}{j!}\|f_j\|_2^2 .
$$

By OAI Propositions 3.1 and 4.2 and the proof of Proposition 2.1, for any $\varepsilon>0$ we can fix $k$ and this family with $w>0$ so $W=Z^2/w$ satisfies

$$
E W\to1,\qquad \limsup E(WA)\le\varepsilon,\qquad E(W^2)=O_{\lambda,\varepsilon}(1).
$$

Indeed OAI's logarithmically weighted ordinary count dominates $A$. We will show for **every** such fixed family that

$$
E(WB)\to\lambda/2,\qquad
\limsup E(W B^2)\le K_\lambda=\lambda/2+4\lambda^2 c_G^2, \tag{1}
$$

where $G$ is a single real smooth compactly supported function with $G(0)=1$, $G(u)=0$ for $u\ge\tau$, and $c_G=\int_0^\infty G'(u)^2\,du$. In particular $K_\lambda$ is independent of $\varepsilon$.

## 2. The mixed-moment calculation and its two changes

We spell out the changes to OAI Proposition 5.1. In its equations (13)–(14), a product of smooth divisor sums on $r$ distinct shifts has mean

$$
L^{-r}\left(\mathcal C\,\mathfrak S+O(L^{-1/2}(\log L)^a)\right).
$$

The same formula applies with one extra distinct ordinary prime shift weighted by $\vartheta(n)=(\log n)\mathbf1_{n\ {\rm prime}}$. The total support budget must be below 1 unmarked or below $1/2$ marked. The exponent $a$ is fixed and the error uniform for shifts of size $O(L)$. The local factor of $\mathfrak S$ is $(1-\nu_p/p)(1-1/p)^{-s}$, with $s=r$ or $r+1$ respectively, counting occupied residues $\nu_p$ among all $s$ shifts. With multiplicities at most two, $\mathcal C$ integrates the product of signed complete mixed derivatives, setting singleton variables to zero and integrating a common variable for each paired shift. Thus in $D_S D_T$ only $S=T$ contributes a main term, of coefficient $\|f_{|S|}\|_2^2$, by vanishing on coordinate faces.

### One doubled prime

Extend $\vartheta$ by zero off the positive integers. For $b\in I$ with $m+b=2p$ and $p$ prime, every $D_S$ with $b\in S$ vanishes for large $X$. Divisors $p,2p$ are outside support and the contributions of $1,2$ cancel because $F_j$ is constant in that coordinate near zero, uniformly in the others. Hence in $Z^2\vartheta((m+b)/2)$ restrict both sets to avoid $b$.

With this distinct mark the formula above acquires a factor $1/2$ and counts $b+1$ in place of $b$ **only modulo 2** in the singular series. Here are the details of the extension.

* In OAI §5.1 the divisors have squarefree least common multiple $q\le X^{2\tau}$, specifying one class $m\equiv u\pmod q$ when compatible. For $n=(m+b)/2$ the condition is $2n\equiv u+b\pmod q$. At odd primes dividing $q$ this is reduced exactly when $u+b$ is nonzero there. A nonreduced class gives no prime since $n>q$. For even $q$ we need $u+b$ even, then there is one class modulo $q/2$, whose totient is $\varphi(q)$. Thus the allowed density is $1/(2\varphi(q))$ since the interval for $n$ has length $X/2$. At 2 a selected divisor shift must have the **same** parity as $b$, so the forbidden residue is $b+1$.
* The progression error bound of OAI Lemma 5.2 applies at $\lfloor X/2\rfloor$, translating the endpoints by $O(L)$, with any fixed distribution exponent strictly between $1/4$ and $1/2$. Each odd modulus comes from at most two values of $q$. The divisor multiplicity is bounded by a fixed constant to the power $\omega(q)$ as in OAI §5.1. The endpoint cost per modulus before multiplicity is $O(L^2)$, so both this and the summed progression error after normalization are $O_N(L^{-N})$ for each fixed $N$.
* In OAI §5.2 after extracting $1/2$ the allowed-subset Euler factors change only at 2. In that section's notation $P_2(0)=2-\nu_2$ with the changed residue, $B_2(0)=(1-1/2)^r$. The pole factors are unchanged. The modified finite sum defining $P_2$ has bounded derivatives near zero, so on the truncated frequencies its quotient by $B_2$ differs from its value at zero by $O(L^{-1/2})$. The additive product estimate of §5.2 therefore works also when the local factor vanishes. The remaining integral and $\mathcal C$ are unchanged.
* The mean singular series over distinct ordered shifts in $I$ is still $1+o(1)$ by the proof of OAI Lemma 5.4. Translation of the independent marked residue modulo 2 permutes its complete residue average. All odd factors, including the large-prime tail bounds, are unchanged.

For $r=|S\cup T|$, summing the errors over $O(h^{r+1})$ choices and dividing by $L$ gives $o(1)$ for each fixed pattern. Using the diagonal terms yields

$$
E\left(Z^2\sum_{b\in I}\frac{\vartheta((m+b)/2)}{L}\right)
=\frac{h}{2L}\sum_{j=0}^k\binom{h-1}{j} L^{-j}\|f_j\|_2^2 + o(1)
\longrightarrow \lambda w/2 .
$$

Each nonzero normalized log weight is $1+O(1/L)$ uniformly. Positivity of $Z^2$ gives the first part of (1).

### Two doubled primes

For distinct $b,c\in I$ write $Z_{b,c}$ for the sum omitting sets that meet $\{b,c\}$. Put

$$
U_b=\sum_{\substack{d\mid m+b\\2\nmid d}}\mu(d)G(\log d/L).
$$

When $m+b$ is twice a prime, $U_b=1$. By the same exact cancellation as before,

$$
Z^2\mathbf1_{m+b,\ m+c\ {\rm both\ twice\ primes}}
\le Z_{b,c}^2 U_b^2 U_c^2.
$$

This is unmarked, with six factors of total budget at most $6\tau=3/4<1$. Apply the same mixed-moment calculation with $r=|S\cup T|+2$. In §5.1 simply restrict the divisor tuples. In §5.2 the factor at 2 forbids all divisor coordinates for $b,c$, so

$$
P_2(0)=1-\nu_2(S\cup T)/2,\qquad B_2(0)=(1-1/2)^r.
$$

This gives four times the ordinary dyadic factor for $S\cup T$ alone, taking the empty factor as one. The same bounded-derivative argument applies. All odd factors involve the full set of $r$ shifts as usual. Hence the complete residue average in §5.3 is 4, with the same tail estimate. Both new shifts occur twice, giving an additional coefficient $c_G^2$. The errors summed over $O(h^r)$ choices per pattern are $o(1)$. Summing ordered pairs gives

$$
E(Z^2 B(B-1))\le
4c_G^2 h(h-1)\sum_{j=0}^k\binom{h-2}{j}L^{-j-2}\|f_j\|_2^2+o(1)
\longrightarrow 4c_G^2\lambda^2 w
$$

where the limit refers to the upper bound. This proves (1).

## 3. Removing the weight

By Cauchy–Schwarz, $E(WB)\le (M-1)EW+(E(WB^2) E(W\mathbf1_{B\ge M}))^{1/2}$. Thus

$$
\liminf E(W\mathbf1_{B\ge M})\ge
\delta=\frac{(\lambda/2-M+1)^2}{K_\lambda}>0 .
$$

Choose $\varepsilon<\delta/2$ in §1. The weighted mass lost to $A>0$ is at most $E(WA)$. Consequently $A=0,\ B\ge M$ has weighted lower mass at least $\delta/2$. A second application of Cauchy–Schwarz using the bound for $E(W^2)$ gives positive lower probability under ordinary counting measure. This proves the theorem.

## 4. Which objects have positive density?

* Each good interval lies in a gap between ordinary primes of length greater than $C\log X$. Its first doubled prime begins a string of $M$ consecutive doubled primes in that gap. Each such first point can serve at most $h$ integer origins, so there are $\gg_{\lambda,M}X/\log X$ distinct doubled-prime starts. The union of the containing gaps has length $\gg_{\lambda,M}X$. A single ordinary gap can serve many doubled-prime starts. **A positive proportion of distinct ordinary gaps satisfying both conditions remains unproved here.**
* Let $D(u)=\pi(u)-\pi(u/2)$ and $M_2(u)=\min_{v\ge u}D(v)$, the count of Ramanujan primes through $u$. Each good $t$ has $D(t)-M_2(t)\ge M$. The same lower bound holds at a positive proportion of ordinary prime indices. Indeed take the first doubled prime of each good interval and the ordinary prime $p$ it pops in the [last-in, first-out matching](../ram2/maynard.md). These $p$ are distinct for distinct first points. Since there is no intervening rise inside the interval, $D(p)=D(t)$ and $M_2(p)\le D(t+h)\le D(t)-M$. Thus $\gg_{\lambda,M}X/\log X$ primes $p\le 3X$ have this deficit. Taking $X=\lfloor Y/3\rfloor$ proves the lower-proportion claim through every large $Y$ by the prime number theorem.
* The last doubled prime of each good interval likewise takes at most $h$ origins. Its popped prime begins at least $M$ consecutive non-Ramanujan primes. The preceding $M-1$ pops removed later rises, and every rise between this popped prime and its matching fall must have been cancelled by then. This gives another route to fixed-length runs. See the [companion argument](proof.md) for short intervals and growing lengths.

All constants here allow dependence on the fixed thresholds. No prime-tuple conjecture, exact frequency or rate uniform in those thresholds is used.
