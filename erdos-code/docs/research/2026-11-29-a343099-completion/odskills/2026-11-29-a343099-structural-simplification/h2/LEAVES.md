# A343099 finite density and real Abel comparison

The finite density argument recovers each root from a reduced form and a
marked vector. One choice of reduction per input suffices. The real Abel
comparison uses an alternating sum to cancel the pole term before
integrating. These are ordinary mathematical arguments. The formal results
and remaining bridges are recorded separately. [Original H2 reconstruction](https://github.com/CheyLoveday/erdos-code/issues/339#issuecomment-7248488944)

## H2.D1. The root count gives a finite lower bound for the lattice count

Assume $d$ is positive and squarefree and $d\equiv3\bmod 8$. Put
$f(T)=T^2+T+(d+1)/4$ and $\chi(n)=(n/d)$. For $n\ge1$ let $R(n)$ count
the roots of $f$ modulo $n$ and put $a(n)=\sum_{m\mid n}\chi(m)$,
$A(X)=\sum_{1\le n\le X}a(n)$. Let $\mathcal Q_d$ be the primitive,
positive definite integral forms of discriminant $-d$ satisfying
$-a<b\le a\le c$ and $b\ge0$ when $a=c$, with $[a,b,c]$ denoting the
coefficients. For $Q\in\mathcal Q_d$, let $N_Q(X)$ count the integer
vectors with $Q(v)\le X$, including the zero vector. For every real $X\ge1$,

$$2A(X)\le\sum_{Q\in\mathcal Q_d}N_Q(X).$$

**⟨1⟩1. Construct a reduced form with a marked primitive vector.**
For a root $\bar x$ modulo $n$, take $0\le x<n$ and form

$$Q_0=[n,2x+1,((2x+1)^2+d)/(4n)].$$

The third coefficient is integral since $(2x+1)^2+d=4f(x)$. The form is
positive definite because its leading coefficient is positive and its
discriminant is $-d$. If a prime divided all coefficients, its square
would divide $d$.

Choose a nonzero integer vector minimizing the positive integer value of
$Q_0$. It is primitive because dividing out a common factor greater than
one lowers the value. Extend it to an oriented integral basis by Bézout.
Shear the second vector by a multiple of the first so the middle
coefficient is in $(-a,a]$. Minimality gives $c\ge a$. If $a=c$ and
$b<0$, the change $(v,w)\mapsto(w,-v)$ makes $b$ positive and keeps it
in $(-a,a]$. These determinant-one changes preserve discriminant and
primitivity. The reduced forms are finite in number because
$d=4ac-b^2\ge3ac$.

For each $(n,\bar x)$ choose one such matrix $T$ and set $Q=Q_0\circ T$.
Then $v=T^{-1}e_1$ and $w=T^{-1}e_2$ form an oriented basis. In that
basis $Q$ has leading coefficient $n$ and middle coefficient $2x+1$.

**⟨1⟩2. Recover the root class from the marked vector.**
Every oriented second column for the first column $v$ is $w+kv$ for an
integer $k$. Write it in the basis $(v,w)$ and compare determinants to
see that its $w$ coefficient is one. The middle coefficient changes by
$2kQ(v)=2kn$. Hence any oriented mate recovers $\bar x$ as $(B-1)/2$
modulo $n$, where $B$ is the middle coefficient. For $-v$, use the mate
$-w$. The middle coefficient stays the same, and $v$ and $-v$ are distinct.
[Lean root recovery](RootRecovery.lean)

**⟨1⟩3. Scale the marks and prove injectivity.**
For $g\ge1$ and $g^2n\le X$, map $(g,n,\bar x,\varepsilon)$ to
$(Q,\varepsilon gv)$, where $\varepsilon\in\{1,-1\}$. The coordinate
gcd of the output vector recovers $g$. Dividing by $g$ gives the signed
primitive vector, whose norm gives $n$. Step ⟨1⟩2 recovers $\bar x$,
and the chosen $v$ for $(n,\bar x)$ determines $\varepsilon$. The map
is injective, with image in the lattice points counted on the right.

**⟨1⟩4. Count the inputs.**
For each $m\ge1$,

$$\sum_{g^2\mid m}R(m/g^2)=a(m).$$

Both sides are multiplicative, using the Chinese remainder theorem for
the root counts. Also $R(1)=1$.

| Prime type | $R(p^e)$ for $e\ge1$ | $\sum_{j=0}^{\lfloor e/2\rfloor} R(p^{e-2j})$ |
| --- | --- | --- |
| Split | $2$ | $e+1$ |
| Inert | $0$ | $1$ for even $e$ and $0$ for odd $e$ |
| Ramified | $1$ at $e=1$, and $0$ thereafter | $1$ |

For odd $p$, use $4f(x)=(2x+1)^2+d$. Quadratic reciprocity identifies
$(p/d)$ with $(-d/p)$, including zero if $p\mid d$. An unramified root
has nonzero derivative $2x+1$ modulo $p$. Expanding $f(x+kp^e)$ modulo
$p^{e+1}$ gives a linear equation with exactly one solution $k\bmod p$
for every root modulo $p^e$. A ramified prime has the single root
$2x+1=0\bmod p$. A root modulo $p^2$ would force $p^2\mid d$. At $2$ the
constant term of $f$ is odd, so there are no roots, in agreement with
$\chi(2)=-1$. The last column equals $\sum_{i=0}^e\chi(p)^i$ in each case.

**⟨1⟩5. Conclude.**
Step ⟨1⟩3 gives $2\sum_{1\le m\le X}\sum_{g^2\mid m}R(m/g^2)=2A(X)$
distinct marked points in the reduced forms. Also $h=|\mathcal Q_d|\ge1$
because $[1,1,(d+1)/4]$ belongs to the set. With H2.D2 and the hyperbola
error at $X=d^4$, the substitution $t=\sqrt d$ gives the hypotheses of
the checked numerical density theorem. [Lean constants](Constants.lean)

## H2.D2. Four strips bound the lattice count

Take $Q=[a,b,c]$ with $1\le a\le c$, $|b|\le a$, and $d=4ac-b^2>0$.
For $X>0$ put $T=2\sqrt{aX/d}$ and $U=\sqrt{X/a}$. Completing the
square gives

$$Q(x,y)=a\left(x+\frac{by}{2a}\right)^2+\frac{d}{4a}y^2.$$

Every row has $|y|\le T$. Its interval in $x$ has length
$2U\sqrt{1-(y/T)^2}$, so the row has at most this length plus one
integer point. This follows from spacing between distinct integers.

**⟨1⟩1. Bound the sum of row widths.**
Partition positive $y$ into $(jT/4,(j+1)T/4]$ for $j=0,1,2,3$.
Because $\sqrt{1-(y/T)^2}$ is decreasing, the upper bounds on the
four strips are $1,1,7/8,2/3$. For the last two, use
$(7/8)^2\ge3/4$ and $(2/3)^2\ge7/16$. The bounds sum to $85/24$,
and each strip has at most $T/4+1$ integer rows. Include the central
row, both signs of $y$, and at most $2T+1$ rows for the extra point per
row. Then

$$N_Q(X)\le 2U\left(1+2(T/4+1)\frac{85}{24}\right)+2T+1
=\frac{85X}{12\sqrt d}+\frac{97}{6}\sqrt{\frac Xa}+4\sqrt{\frac{aX}d}+1.$$

**⟨1⟩2. Bound the error uniformly.**
The form inequalities give $d\ge3ac\ge3a$ and $a\ge1$. Thus
$\sqrt{X/a}\le\sqrt X$ and $\sqrt{aX/d}\le(2/3)\sqrt X$. The error
coefficient is at most $97/6+8/3=113/6<19$. This proves
$N_Q(X)\le85X/(12\sqrt d)+19\sqrt X+8$, even with $1$ in place of
$8$. At $X=0$ positive definiteness leaves only the zero vector.

## H2.A1. Real Abel comparison via the alternating convolution

Retain $\chi$, $a$ and $A$ from H2.D1. Write $\ell=\sum_{n\ge1}\chi(n)/n$
in its natural order, put $E(t)=A(t)-\ell t$, and extend $A(t)=0$ for
$0\le t<1$. Assume $|E(t)|\le(9/4)\sqrt{dt}$ for $t\ge4d$. For
$1/2<s<1$, let $L_\chi(s)$ and $\eta(s)$ be the ordered series with
coefficients $\chi(n)$ and $b(n)=(-1)^{n-1}$, respectively. Then

$$\frac{\eta(s)L_\chi(s)}{1-2^{1-s}}=-\frac{s\ell}{1-s}
+s\int_1^\infty E(t)t^{-s-1}\,dt.$$

**⟨1⟩1. Justify the ordered product.**
Both coefficient sequences have bounded partial sums. For $\chi$,
oddness pairs opposite residues to give zero over a period. Partial
summation gives convergence for $s>0$, with tails $O_{d,s}(Y^{-s})$
after index $Y$. It also gives
$L_\chi(s)=s\int_1^\infty S(t)t^{-s-1}dt$ for
$S(t)=\sum_{n\le t}\chi(n)$.

For $c=b*\chi$ split $\sum_{mn\le X}b(m)\chi(n)/(mn)^s$ at
$Y=\lfloor\sqrt X\rfloor$. Every pair has $m\le Y$ or $n\le Y$.
Subtract the duplicated $Y$ by $Y$ rectangle. In the first half,
replacing the inner sum by its full value incurs total error
$\sum_{m\le Y}m^{-s}O_{d,s}((X/m)^{-s})=O_{d,s}(X^{1/2-s})$.
The other half has the same bound. The errors tend to zero, and the
two products minus the overlap tend to one copy of $\eta(s)L_\chi(s)$.

**⟨1⟩2. Cancel the linear term before integration.**
From $b(n)=1-2\mathbf1_{2\mid n}$ we get
$c(n)=a(n)-2\mathbf1_{2\mid n}a(n/2)$. Its summatory function is
$C(t)=A(t)-2A(t/2)=E(t)-2E(t/2)=O_d(\sqrt t)$ at infinity. Partial
summation gives $\eta(s)L_\chi(s)=s\int_1^\infty C(t)t^{-s-1}dt$
because the boundary term tends to zero. If
$I=\int_1^\infty E(t)t^{-s-1}dt$, substituting $v=t/2$ yields

$$\int_1^\infty C(t)t^{-s-1}dt
=(1-2^{1-s})I+2^{1-s}\ell\int_{1/2}^1 v^{-s}dv
=(1-2^{1-s})\left(I-\frac{\ell}{1-s}\right).$$

**⟨1⟩3. Get the lower comparison and identify the remaining sign.**
Set $s=31/32$, $X=d^{3/2}$ and $u=d^{1/64}$ for $d\ge10^8$.
Split the integral of $E$ at $X$ and use $E=A-\ell t$ below $X$.
The prime-power table in H2.D1 gives $a(n)\ge0$ and $a(1)=1$, so
$A(t)\ge1$ for $t\ge1$. Above $X\ge4d$ use the assumed error bound.
Writing $F=\eta(s)L_\chi(s)/(1-2^{1-s})$ gives

$$F\ge1-u^{-93}-(9/4)(31/15)u^{-13}-31\ell u^3.$$

Pairing adjacent terms gives $\eta(s)\ge1-2^{-s}>0$, and the
denominator is negative. The open candidate-sign input
$L_\chi(31/32)\ge0$ would therefore imply $F\le0$. The concrete
hyperbola estimate, ordered product, strip count and full injection
still require Lean proofs. The numerical steps using the revised
constant have been checked. [Lean constants](Constants.lean)
