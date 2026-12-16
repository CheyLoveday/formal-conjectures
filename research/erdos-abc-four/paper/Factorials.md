---
title: "Factorials, short intervals and the powerful part"
subtitle: "Four deductions for Erdős problems 393, 373, 977 and 935"
date: "16 December 2026  ·  Research draft"
---

# 1. A common question about prime divisors

The logarithm of $n!$ is asymptotic to $n\log n$, the logarithm of the
largest product of $n$ positive integers at most $n$. Yet the product of
its **distinct** prime factors has logarithm only of order $n$. What happens when we move just one step from the factorial,
or try to put all its factors into a short interval?

Write $\operatorname{rad}N=\prod_{p\mid N}p$ and let $P^+(N)$ be the largest
prime divisor of $N>1$. For an integer $r\ge2$, put

$$
 B_r(N)=\prod_{\substack{p^e\parallel N\\e\ge r}}p^e,\qquad
 W_\ell(n)=\prod_{i=0}^{\ell}(n+i).
$$

We use positive arguments and take empty products to be one. Thus
$B_2(72)=72$ and $B_2(2\cdot3\cdot4)=8$, although the separate powerful
parts in the latter product multiply to only $4$. Overlap matters.

**Results.** We use the classical $abc$ inequality in §2. The construction
in §7 is elementary and independent of that input.

- **393.** The least positive span $f(n)$ of distinct factors with product
  $n!$ satisfies, for every $\delta>0$ and all sufficiently large $n$,
  $$n-(1+\delta)\log_2 n\le f(n)\le n-2.$$
  Consequently $f(n)/n\to1$ and every fixed fibre is finite.
- **373.** There are only finitely many lists with
  $n!=a_1!\cdots a_k!$ and $n-1>a_1\ge\cdots\ge a_k\ge2$.
- **977, factorial variant.** We have
  $\liminf P^+(n!+1)/(n\log n)\ge1$. The same estimate holds for moving
  nonzero signed shifts of subpower size relative to $n!$.
- **935.** For fixed $\ell\ge1$ and $\varepsilon>0$,
  $B_2(W_\ell(n))<n^{2+\varepsilon}$ eventually. For fixed $\ell\ge2$
  the ratio to $n^2$ is unbounded along a sequence, whereas the ratio to
  $n^{\ell+1}$ tends to zero.

These are reconstructions of deductions with existing antecedents. The
article gives the arguments in full relative to the stated inputs. Section 8
identifies the sources, the narrower catalogue questions and the limits of
these conclusions. We make no priority claim.

\newpage

# 2. Two estimates for a short interval

All unmarked logarithms are natural. We use
$\vartheta(x)=\sum_{p\le x}\log p$, $\pi(x)=\#\{p\le x\}$ and the prime
number theorem $\vartheta(x)\sim x$, $\pi(x)\sim x/\log x$.
Stirling's estimate gives $\log n!\sim n\log n$. In particular,
$\log\operatorname{rad}(n!)=\vartheta(n)=o(\log n!)$.

**Classical input [1].** For each real $q>1$ there is a constant $K_q\ge1$
such that positive pairwise coprime integers $a+b=c$ satisfy

$$
 c\le K_q\operatorname{rad}(abc)^q. \tag{1}
$$

This is the constant form with $\varepsilon=q-1$. Enlarging the multiplier
to at least one and relaxing a strict inequality gives (1). We keep $q$
fixed whenever taking a limit.

**Lemma 1 (two endpoints).** If $0<u<v$ are integers and $d=v-u$, then

$$
 v\le K_q\bigl(d\operatorname{rad}(uv)\bigr)^q. \tag{2}
$$

*Proof.* Put $g=\gcd(u,d)$ and $(a,b,c)=(u/g,d/g,v/g)$. The first two
entries are coprime, hence so is either with their sum. If $a=b$, both
equal one. The primes of $ac$ divide $uv$, so
$\operatorname{rad}(abc)\le(d/g)\operatorname{rad}(uv)$. On multiplying
(1) by $g$ the residual factor is $g^{1-q}\le1$. This proves (2).
In particular, we can use it on any two members of an interval, even when
they share a large common divisor. $\square$

**Lemma 2 (the whole powerful part).** For $N\ge1$ and $r\ge2$,

$$
 B_r(N)^{r-1}\le (N/\operatorname{rad}N)^r. \tag{3}
$$

*Proof.* For $p^e\parallel N$ with $e\ge r$, the exponents compare as
$(r-1)e\le r(e-1)$. For $1\le e<r$, the left exponent is zero.
The same inspection shows that $D\mid N$ implies $B_r(D)\mid B_r(N)$.
In particular, if every prime of $D$ occurs at least twice and $D\mid N$,
then $D\mid B_2(N)$. $\square$

For the two factorial problems we also use a simple averaging observation.
For $t\ge2$ positive numbers with product $R$, the two smallest have
product at most $R^{2/t}$. Their logarithms have mean at most the mean
of all $t$ logarithms. We apply this to the radicals, keeping the two
integers on which those radicals occur.

\newpage

# 3. How short can a factorial factorisation be?

**Theorem 1 (393).** For $n\ge2$, let $f(n)$ be the least $m\ge1$ for which
there are a positive integer $a$ and a set $S\subseteq[a,a+m]\cap\mathbb Z$
containing both endpoints with $\prod_{x\in S}x=n!$. For every $\delta>0$,
eventually $n-(1+\delta)\log_2 n\le f(n)\le n-2$.

The factors are distinct. Interior points may be omitted. For instance,
$7!=70\cdot72$. The factors $2,\ldots,n$ give the upper bound when $n\ge3$.
At $n=2$, use $1\cdot2$, giving $f(2)=1$. The catalogue assigns zero
to the empty minima at $n=0,1$.

**First step. Bound the largest factor.** Fix any minimiser, and put
$m=f(n)$, $b=a+m$ and $t=|S|$. Thus $2\le t\le m+1\le n$ for $n\ge3$.
Since $ab\mid n!$, (2) with $q=2$ gives

$$
 \log b\le \log K_2+2\log n+2\vartheta(n)=O(n).
$$

Now $n!\le b^t$ forces $t\gg\log n$. We can improve the radical estimate
by using all $t$ factors before choosing the pair for (2). Write
$Y=n/\sqrt t$ and $R=\prod_{x\in S}\operatorname{rad}x$.
Each prime at most $Y$ occurs at most $t$ times. For $p>Y$ the number
of occurrences is bounded by its total valuation

$$
 v_p(n!)=\sum_{j\ge1}\lfloor n/p^j\rfloor
 \le n/(p-1)\le 2\sqrt t.
$$

Consequently

$$
 \log R\le t\vartheta(Y)+2\sqrt t\,\vartheta(n)=O(n\sqrt t).
$$

Take the two factors with smallest radicals and order them as $x<y$.
Their gap is at most $n$ and $\operatorname{rad}(xy)\le R^{2/t}$.
Since $b-y\le n$, a second application of (2) yields

$$
 b\le (K_2+1)n^2 R^{4/t},\qquad
 \log b=O(\log n+n/\sqrt t)=o(n). \tag{4}
$$

The constants are independent of the chosen minimiser.

**Second step. Account for every omission.** Put $h=n-m$ and let $E$ be
the product of the integers of $[a,b]$ missing from $S$. The full interval
has product $n!E$. At most $\lfloor m/p^j\rfloor+1$ of its integers are
multiples of $p^j$, and none are if $p^j>b$. Thus
$v_p(n!E)\le v_p(m!)+\lfloor\log_p b\rfloor$. Since
$n!/m!=\binom nh h!$, we obtain for every prime $p$

$$
 v_p(E)+v_p(h!)\le\lfloor\log_p b\rfloor. \tag{5}
$$

\newpage

For $p=2$, (5) gives $\lfloor h/2\rfloor\le\log_2 b=o(n)$, so $m\sim n$.
We still need to show that almost all the integers in that span were used.

Fix $z\ge2$ and put $Q_z=\prod_{p\le z}p$. At most
$\sum_{p\le z}v_p(E)\le\log b\sum_{p\le z}1/\log p=o(n)$ omissions
have a prime factor at most $z$. The remaining omissions lie in reduced
residue classes modulo $Q_z$. Their number is at most
$(m+1)\varphi(Q_z)/Q_z+Q_z$. For this **fixed** modulus,

$$
 \limsup_{n\to\infty}\frac{m+1-t}{m+1}
 \le\prod_{p\le z}(1-1/p).
$$

The reciprocal product is at least $\sum_{k\le z}1/k$, by geometric
expansion. Letting $z$ tend to infinity now gives $t\sim m\sim n$.
This argument allows primes greater than $n$ in the omitted product.

**Final step. Recover the constant one.** From $a^t\le n!\le n^n$ we get
$b\le n^{n/t}+n\le 2n^{n/t}$, whence

$$
 \log_2 b\le1+(n/t)\log_2 n=(1+o(1))\log_2 n.
$$

Equation (5) gives $h=O(\log n)$ first. Legendre's formula now gives
$v_2(h!)=h-s_2(h)$, where the binary digit sum satisfies
$s_2(h)\le1+\log_2 h=O(\log\log n)$. Substitution in (5) gives
$h\le(1+o(1))\log_2 n$, as required. $\square$

In particular $f(n)/n\to1$, so $f(n)\to\infty$. For fixed $m$, all
sufficiently large $n$ have $f(n)>m$. The proposed infinitude at width
one therefore has a **negative** answer. To see how large the deficit can
actually be, take $n=k!-1$ for $k\ge3$ [2]. The product of the integers
from $k+1$ to $n+1$ is $(n+1)!/k!=n!$. Hence $n-f(n)\ge k$ on this
subsequence, where $k\sim\log n/\log\log n$ by Stirling's formula.
The exact upper limit of $(n-f(n))/\log_2 n$ is a separate question.

# 4. Products of factorials

**Theorem 2 (373).** Only finitely many pairs $(n,L)$ satisfy

$$
 L=(a_1,\ldots,a_k),\quad n!=\prod_i a_i!,\quad
 n-1>a_1\ge\cdots\ge a_k\ge2.
$$

In the catalogue the empty list has head zero and subtraction on natural
numbers is truncated. An empty product forces $n\le1$, contradicting the
strict head condition. A singleton would have $a_1+2\le n$ and
$a_1!=n!$, also impossible. Write $a=a_1$, $A=a_2$, $m=n-a\ge2$.
Cancelling $a!$ leaves $\Delta=(a+1)\cdots n=\prod_{i\ge2}a_i!$.
Thus $A!\mid\Delta$ and every prime of $\Delta$ is at most $A\le a$.
In particular $(a,n]$ contains no prime.

\newpage

**Proof of boundedness.** Suppose there were a sequence of such pairs with
$n\to\infty$. Write $L_0=\log n$. The prime number theorem puts a prime
in $((1-\eta)n,n]$ eventually for each fixed $0<\eta<1$. Hence
$m=o(n)$ and eventually $a>n/2$. Also $A!\le\Delta\le n^m$ gives

$$
 A(\log A-1)\le mL_0,\qquad A=o(mL_0). \tag{6}
$$

For the second assertion fix $H>e$. If $A\ge H$ then $A/(mL_0)\le
1/(\log H-1)$, and otherwise it is at most $H/(2L_0)$. Take the limit
in $n$ before increasing $H$.

**Small $m$.** Put $G=\prod_{a<x\le n}\operatorname{rad}x$. Each prime
$p\le A$ occurs at most $\lfloor m/p\rfloor+1$ times. As
$v_p(m!)\ge\lfloor m/p\rfloor$, we have
$G\mid m!\prod_{p\le A}p$. Choose $x<y$ with the two smallest radicals.
Then $y>n/2$, $y-x<m$, and (2) and averaging give

$$
 \begin{aligned}
 L_0-\log 2
 &\le \log K_2+2\log m+(4/m)\log G\\
 &\le \log K_2+6\log m+4\vartheta(A)/m.
 \end{aligned}
$$

By (6) the last term is $o(L_0)$. If $m\le n^{1/12}$ infinitely often,
we get $L_0\le L_0/2+o(L_0)$ along that subsequence, a contradiction.

**Larger $m$.** We now have $L_0<12\log m$ and $m\to\infty$. If
$A>12m$, then $A(\log A-1)>12m\log m>mL_0$, contrary to (6).
Thus $A\le12m$. Write $\Delta=m!C$ with $C=\binom nm$. For each prime
$p$ the $j$th summand in Legendre's formula for $v_p(C)$ is

$$
 \lfloor n/p^j\rfloor-\lfloor m/p^j\rfloor-\lfloor (n-m)/p^j\rfloor
 \in\{0,1\}.
$$

It vanishes for $p^j>n$. Hence $p^{v_p(C)}\le n$ and $C\le n^{\pi(A)}$.
Comparing $(a+1)^m\le\Delta\le m^m n^{\pi(A)}$ gives, eventually,

$$
 \log((a+1)/m)\le \pi(A)L_0/m
 \le 24L_0/\log m <288.
$$

Here $\pi(A)\le\pi(12m)\le24m/\log m$ by the prime number theorem.
Thus $n<(1+e^{288})m$, contradicting $m=o(n)$.

Finally, bounded $n$ bounds every entry, and $2^k\le n!$ bounds the length.
This gives finitely many lists, including possible repetitions. $\square$

**Exact finite check.** Two enumerations through $n=10^6$ give four lists.
At $n=9$ the list is $(7,3,3,2)$, at $n=10$ they are $(7,5,3)$ and
$(7,6)$, and at $n=16$ it is $(14,5,2)$. The first enumeration uses
$P^+(\Delta)!\mid\Delta$. The second uses the binary valuation of each
whole prime gap. The accompanying record gives the coverage arguments.
Finiteness supplies no explicit cutoff at $10^6$.

\newpage

# 5. The largest prime in a shifted factorial

**Theorem 3 (977, factorial variant).** Let $A_n$ be nonzero integers with
$\log|A_n|=o(n\log n)$. Then $N_n=n!+A_n$ is eventually positive and

$$
 \log\operatorname{rad}N_n\sim n\log n,\qquad
 \liminf_{n\to\infty}\frac{P^+(N_n)}{n\log n}\ge1,\qquad
 B_r(N_n)=(n!)^{o(1)} \tag{7}
$$

for each fixed integer $r\ge2$. For $A_n=1$ this implies
$P^+(n!+1)/n\to\infty$.

**Why a small shift changes the radical.** Take any sequence of positive
integers $M\to\infty$ with $\log\operatorname{rad}M=o(\log M)$ and nonzero
integer shifts $A$ with $\log|A|=o(\log M)$. Eventually
$|A|\le\sqrt M<M$, hence $N=M+A>0$ and $N/M\to1$. Apply (2) to the
smaller and larger of $M,N$. Using
$\operatorname{rad}(MN)\le\operatorname{rad}M\operatorname{rad}N$ gives

$$
 \log\operatorname{rad}N
 \ge \frac{\log\max(M,N)-\log K_q}{q}
       -\log|A|-\log\operatorname{rad}M. \tag{8}
$$

After division by $\log M$ the lower limit is at least $1/q$ for every
fixed $q>1$. The upper limit is at most one since $\operatorname{rad}N\le N$.
Let $q\downarrow1$ after taking these limits. Thus
$\log\operatorname{rad}N\sim\log M$. In particular
$\log(N/\operatorname{rad}N)=o(\log M)$, so (3) bounds the logarithm
of the entire $r$-full part by $o(\log M)$.

**Passing to the largest prime.** Put $M=n!$. The estimates in §2 verify
the hypotheses. With $p=P^+(N)$, we have
$\log\operatorname{rad}N\le\vartheta(p)$, forcing $p\to\infty$.
The prime number theorem gives $\vartheta(p)/p\to1$, proving (7).
For $A=1$ there is a shorter route. Every prime of $n!+1$ exceeds $n$,
so the radical of $n!(n!+1)$ divides the product of the primes up to $p$.
Thus $\log n!\le\log K_q+q\vartheta(p)$ directly. This gives the same
lower limit by taking $q\downarrow1$, hence $p/n\to\infty$.

**Uniformity.** For fixed $B>0$ all integers $1\le|A|\le n^B$ satisfy
$\log|A|\le B\log n$ and $|N/M-1|\le n^B/n!$. Both estimates are
uniform, and (8) uses a single $K_q$ for the window. The minimum of
$p$ over this window tends to infinity by the same lower bound for the
radical. Hence, for every $\eta>0$, eventually *all* these shifts satisfy
$p\ge(1-\eta)n\log n$. The two logarithmic estimates are uniform as well.
$\square$

\newpage

## A boundary for powerful neighbours

The same calculation gives a useful way to test the role of the shift size.
Keep $\log\operatorname{rad}M=o(\log M)$. Fix $0\le\beta<1$ and
$0<|A|\le M^\beta$. Then $N=M+A\sim M$ uniformly, and (8) gives

$$
 N/\operatorname{rad}N\ll_q M^{1-1/q+\beta}\operatorname{rad}M.
$$

Fix $\varepsilon>0$. Choose $q>1$ so that
$r(1-1/q)/(r-1)<\varepsilon/2$. Absorb
$(\operatorname{rad}M)^{r/(r-1)}$ into $M^{\varepsilon/2}$ eventually.
Equation (3) yields

$$
 B_r(M+A)\ll_{r,\varepsilon} M^{r\beta/(r-1)+\varepsilon}.
$$

Call $N>1$ *$r$-full* if every prime exponent in $N$ is at least $r$.
For $\beta<1-1/r$ take $\varepsilon$ small enough that
$r\beta/(r-1)+\varepsilon<1$. An $r$-full neighbour would satisfy
$B_r(N)=N\sim M$, contradicting the bound above.

**The critical exponent is attained.** For every fixed $r\ge2$ there
are centres with $\log\operatorname{rad}M=o(\log M)$ and distinct
$r$th powers $N$ at distance $o(M^{1-1/r})$. Take an integer $j\ge2$,
let $Q=j$ and set $\alpha=2^j\,2^{1/r}$. Among the $Q+1$ fractional
parts of $h\alpha$ for $0\le h\le Q$, two lie in the same one of $Q$
equal subintervals of $[0,1)$. Subtracting gives integers $1\le q\le Q$
and $k$ with $0<|q\alpha-k|<1/Q$. Irrationality gives the strict lower
bound. This is [Dirichlet's approximation argument](https://www.math.uzh.ch/gorodnik/nt/lecture12.pdf).

Put $M=2(2^jq)^r$ and $N=k^r$. We have $\operatorname{rad}M\le2q\le2j$
and $\log M\ge rj\log2$. With $x=M^{1/r}=q\alpha$, factoring the
difference of powers gives
$$
0<|N-M|<r(x+1)^{r-1}/j=o(M^{1-1/r}).
$$
At radius $\sqrt M$ the square exclusion fails even for every factorial
$M=n!$, $n\ge2$. Bertrand's postulate gives a prime in $(n/2,n]$
(use $p=2$ for $n=2,3$), of valuation one in $n!$. For any nonsquare
$M$, put $a=\lfloor\sqrt M\rfloor$. The two positive gaps to the adjacent
squares sum to $2a+1$, so the smaller is at most $a<\sqrt M$. Taking
$M=2^{2j+1}$ gives the same conclusion with constant radical two.
The little-$o$ construction above allows general low-radical centres.

# 6. Cancellation for consecutive products

**Theorem 4 (935, parts i and iii).** For fixed $\ell\ge1$ and
$\varepsilon>0$, eventually $B_2(W_\ell(n))<n^{2+\varepsilon}$.
If $\ell\ge2$, then $B_2(W_\ell(n))/n^{\ell+1}\to0$.

**Constructing the endpoints.** For $\ell=2$, the identity
$(n+1)^2-n(n+2)=1$ supplies two close integers supported on the three
shifts. For general $\ell$ use the even and odd halves of a binomial row,
as in Prizmic [5]. Put $d=2^{\ell-1}$ and

$$
 U_\ell(X)=\prod_{\substack{0\le i\le\ell\\i\text{ even}}}
   (X+i)^{\binom\ell i},\qquad
 V_\ell(X)=\prod_{\substack{0\le i\le\ell\\i\text{ odd}}}
   (X+i)^{\binom\ell i}.
$$

Both are monic of degree $d$, by the binomial theorem at $1$ and $-1$.
Write $D_\ell=U_\ell-V_\ell$. We claim $D_\ell\ne0$ and
$\deg D_\ell\le d-\ell$. At width one, $D_1=-1$. For all widths,
$U_\ell(0)=0$ and $V_\ell(0)>0$, so the difference never vanishes
identically.

\newpage

Pascal's identity gives $U_{\ell+1}(X)=U_\ell(X)V_\ell(X+1)$ and
$V_{\ell+1}(X)=V_\ell(X)U_\ell(X+1)$. Subtracting,

$$
 D_{\ell+1}(X)=D_\ell(X)V_\ell(X+1)-V_\ell(X)D_\ell(X+1).
$$

In fact $\deg D_\ell=d-\ell$ with leading coefficient $-(\ell-1)!$.
For the induction step let $D_\ell$ have degree $m=d-\ell$ and leading
coefficient $c$. In
$D_\ell(X)(V_\ell(X+1)-V_\ell(X))-V_\ell(X)(D_\ell(X+1)-D_\ell(X))$,
the coefficient of $X^{m+d-1}$ is $cd-cm=c\ell$.
For $m=0$ the second difference is zero. The claim follows from $D_1=-1$.
Thus for all sufficiently large $n$,

$$
 0<|D_\ell(n)|\le S_\ell n^{d-\ell}, \tag{9}
$$

where $S_\ell$ is the sum of absolute coefficients. Nonzero polynomials
have finitely many roots, and $d\ge\ell$.

**Lower bound for the radical.** Each of $U_\ell(n),V_\ell(n)$ is at
least $n^d$ and all primes in their product divide $W_\ell(n)$. They
need not be coprime. Applying (2) to the smaller and larger, and then (9),

$$
 n^d\le K_q\bigl(S_\ell n^{d-\ell}\operatorname{rad}W_\ell(n)\bigr)^q.
$$

Consequently $\operatorname{rad}W_\ell(n)\gg_{\ell,q}
n^{\ell-d(q-1)/q}$. Given $\xi>0$, take $q=1+\xi/(2d)$ to obtain

$$
 \operatorname{rad}W_\ell(n)\gg_{\ell,\xi}n^{\ell-\xi}.
$$

For $n\ge\ell$, $W_\ell(n)\le(2n)^{\ell+1}$. Equation (3) now gives
$B_r(W_\ell(n))\ll_{r,\ell,\xi}n^{(1+\xi)r/(r-1)}$. Set $r=2$ and
$\xi=\varepsilon/4$. Once $n^{\varepsilon/2}$ exceeds the implied
constant we get the strict bound in part i. For part iii use
$\varepsilon=1/2$ to obtain, for $\ell\ge2$,

$$
 0\le\frac{B_2(W_\ell(n))}{n^{\ell+1}}< n^{3/2-\ell}
 \le n^{-1/2}\longrightarrow0. \quad\square
$$

The width is fixed before the threshold is chosen. For example, if
$\ell=n^4-n$, the product contains the powerful factor $n^4$, so a
single threshold for all widths would already fail for $\varepsilon=1$.

# 7. A large powerful part without abc

**Theorem 5 (935, part ii).** For each $\ell\ge2$ there are arbitrarily
large $n$ for which

$$
 B_2(W_\ell(n))>\frac{5}{3\log(3+\sqrt8)}\,n^2\log n. \tag{10}
$$

\newpage

**Proof.** We use the Pell construction attributed to van Doorn [6].
Set $\alpha=3+\sqrt8$. Writing $\alpha^j=x_j+y_j\sqrt8$ for $j\ge1$
gives positive integers with $x_j^2-8y_j^2=1$. Define

$$
 j_t=(3\cdot5^{t-1}-1)/2,\qquad n_t=8y_{j_t}^2=x_{j_t}^2-1,\qquad t\ge1.
$$

Both $n_t$ and $n_t+1$ are powerful. To get a third factor, observe in
$\mathbb Z[\sqrt8]$ that $\alpha^3=99+35\sqrt8=-1+5(20+7\sqrt8)$.
The binomial expansion of $(-1+5^tw)^5$ is $-1$ modulo $5^{t+1}$ for
$t\ge1$. Therefore $\alpha^{2j_t+1}\equiv-1\pmod{5^t}$.

Since $\alpha^{-1}=3-\sqrt8$, we have $\alpha^{2j_t}\equiv-\alpha^{-1}$
and $\alpha^{-2j_t}\equiv-\alpha$. Thus

$$
 4(n_t+2)=4(x_{j_t}^2+1)=\alpha^{2j_t}+\alpha^{-2j_t}+6
 \equiv0\pmod{5^t}.
$$

Hence $5^t\mid n_t+2$. Start at $t=2$ so $5^t$ is powerful.
Then $5^tn_t(n_t+1)$ is a powerful divisor of $W_2(n_t)$ and hence of
$W_\ell(n_t)$ for $\ell\ge2$. Lemma 2 gives
$B_2(W_\ell(n_t))>5^t n_t^2$. Finally
$n_t=(\alpha^{j_t}-\alpha^{-j_t})^2/4\to\infty$ and
$\log n_t<3\cdot5^{t-1}\log\alpha$, proving (10). $\square$

The first index gives $n_1=8$ but $B_2(8\cdot9\cdot10)=144<5\cdot8\cdot9$.
It is essential to wait one lift. At width one, the full product bounds
$B_2(n(n+1))/n^2\le1+1/n$, with equality on the Pell sequence. Thus the
limsup is exactly one. At each fixed width $\ell\ge2$, (10) and part i
give $\limsup\log B_2(W_\ell(n))/\log n=2$, with unbounded quadratic ratio.

**Integer recurrence for checking the construction.** The relation
$j_{t+1}=5j_t+2$ sends $\gamma=x+y\sqrt8$ to
$(17+6\sqrt8)\gamma^5$. Write
$(1+\sqrt2)\gamma=u+v\sqrt2$ with $u=x+4y$ and $v=x+2y$.
The new pair is obtained by taking the fifth power of $u+v\sqrt2$,
so $v'=v(5u^4+20u^2v^2+4v^4)$. Starting at $(x,y)=(3,1)$,
this raises the guaranteed power of five in $v$ at each step.
The identity $x^2+1=2(x-2y)(x+2y)$ proves the same divisibility
using integer arithmetic alone. In fact $v_5(n_t+2)=t$. Whenever
$5\mid v$, the norm equation implies $5\nmid y$, so $u\equiv2y$
and $x-2y\equiv-4y$ are units modulo five. The multiplier $v'/v$
is congruent to $5u^4$ modulo $25$. Thus each lift raises $v_5(v)$
by exactly one, starting at $v=5$.

\newpage

# 8. Scope and sources

The four questions share a radical estimate but use it in different ways.
For 393 and 373 one finds two factors whose radicals are small on average.
For 977 a small shift forces a large radical in the new value. For 935 the
binomial identity manufactures a pair with small gap and prescribed prime
support. The lower bound for 935 instead constructs a powerful divisor.

The sources below identify earlier arguments and the exact statements
used here. The ordinary proofs and formal implementations sometimes take
different routes. For instance, the proof of Theorem 2 uses $q=2$ and
splits at $n^{1/12}$. Prizmic's implementation uses $q=3/2$ and splits at
$n^{1/20}$. For Theorem 1 the accompanying Lean argument starts from
Liu's $n-f(n)\le8\lfloor\log_2 n\rfloor+8$. It then sieves the omissions
and uses Legendre's formula on $(n-f(n)-1)!$ to recover the constant one.

1. **Classical input.** OpenAI, [classical abc over the integers](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean),
   constant form at revision 0a7d702. Andrew Sutherland's
   [verification record](https://math.mit.edu/~drew/abc/) concerns the
   original challenge. A port and downstream deductions require separate checks.
2. **Span.** Steven Kearney, [Radicals, gaps and consecutive products](https://github.com/steven-khimba/open-math-agents/blob/a2cb6dd610a2190615a75ea39d444a4bf610adc8/research/ABCSix/Radicals.tex),
   source for the leading-constant argument. Peilin Liu's
   [direct formal proof](https://github.com/peilinliu66-dev/jsp-000324-lean/blob/9f0d9b6e45d706261bc6def704766d2480f344e8/JSP324/Direct/Span.lean)
   gives a logarithmic bound by a different count.
3. **Factorial products.** F. Luca, [*On factorials which are products of
   factorials*](https://doi.org/10.1017/S0305004107000308), Math. Proc. Cambridge Philos. Soc. **143** (2007), 533–542.
   Our interval argument adapts [Mark Vladimir Prizmic's proof](https://github.com/markprizmic1-source/erdos373-abc-lean/tree/7645045cff72e79a51639cb6081b43ac8bf2e939).
   Neither $n\le16$ nor uniqueness of the two-factor solution follows from
   the finiteness argument here.
4. **Factorial shifts.** M. Ram Murty and Siman Wong, *The ABC conjecture
   and prime divisors of the Lucas and Lehmer sequences* (2002), 43–54,
   as credited for the factorial consequence in the [977 catalogue](https://github.com/google-deepmind/formal-conjectures/blob/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems/977.lean).
   For the separate $2^n-1$ question,
   [Stewart, Theorem 1, equation (8)](https://arxiv.org/pdf/1008.1274#page=4)
   gives $P^+(2^n-1)/n>\exp(\log n/(104\log\log n))\to\infty$
   unconditionally by taking $a=2$, $b=1$.
5. **Cancellation.** Mark Vladimir Prizmic,
   [Erdős Problems 367 and 935 under the abc conjecture, with Lean formalizations](https://github.com/markprizmic1-source/oeis-conjecture-proofs/blob/b8bf9bcef11f6832802cbbe1bedb9827433b5bf3/paper/erdos935_abc.tex)
   (2026), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
   Section 6 recasts the binomial construction using (2).
6. **Questions and construction.** The Formal Conjectures Authors,
   [catalogue at revision 1888ddd](https://github.com/google-deepmind/formal-conjectures/tree/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems).
   See [935](https://www.erdosproblems.com/935) and the related
   [367](https://www.erdosproblems.com/367) for the Pell argument.

This draft records a reconstruction with AI assistance. Computational
controls and the declaration-by-declaration formal scope are recorded
in the accompanying verification material.
