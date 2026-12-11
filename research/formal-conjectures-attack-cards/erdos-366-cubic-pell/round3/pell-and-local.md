# Odd divisors of a least trace and the limit of local cubic tests

## Source and stopping criterion

Let $N>0$ be the least start for which every prime of $N$ has depth at least two and every prime of $N+1$ has depth at least three, if such a start exists. Use a retained ordinary Pell trace $T_k(A)=2N+1$, where $k>0$, $A>1$ is the integral real coordinate of the fundamental positive norm-one unit, and $T_k$ is the first Chebyshev polynomial. This trace is available from the marked source. The forward statements below also hold when $A$ is an arbitrary integral base bigger than one and the marks and minimality are supplied independently. The smaller pair used in a descent only needs to satisfy the two original fullness conditions. Its trace base can be nonfundamental. [LAB marked-source transport](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/Erdos364/Related/Erdos366/TracePell.lean#L85-L162) · [Lean problem](https://github.com/google-deepmind/formal-conjectures/blob/1fc9b81b17e2094db0bd497ac068e40677984739/FormalConjectures/ErdosProblems/366.lean#L29-L36)

## Deleting an odd prime

For odd $r=2j+1$, write $Q_r(B)=U_j(B)-U_{j-1}(B)$ with $U_{-1}=0$. The sign in $Q_r(-B)$ disappears after squaring. Then

$$
\frac{T_r(B)+1}{2}=\frac{B+1}{2}Q_r(B)^2,\qquad
\frac{T_r(B)-1}{2}=\frac{B-1}{2}Q_r(-B)^2.
$$

Whenever $B$ is odd, the connectors are odd. Since $U_j(-1)=(-1)^j(j+1)$, we have $Q_r(-1)=(-1)^j r$. Thus $\gcd((B+1)/2,Q_r(B))=\gcd((B+1)/2,r)$, with the analogous identity for the left sign. For odd $r$, $T_r(B)\equiv B\pmod2$. In particular, if an odd-index lift has odd top coordinate, every odd-division predecessor on that lift is odd. Also $T_r(B)>B>1$ for $r>1$ and $B>1$, for instance by $T_r(B)=\cosh(r\,\operatorname{arcosh} B)$. [Exact connectors and source bridge](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0366-odd-connector-valuation-1.md#2-exact-valuations)

If $p$ is an odd prime dividing $k$, let $B=T_{k/p}(A)$, $L=(B-1)/2$, $H=(B+1)/2$. For each prime $q\ne p$ dividing a predecessor half, its matching connector is a $q$-unit. The corresponding predecessor depth equals that at the full endpoint. Both original marks therefore hold in $(L,H)$ away from $p$. Since $0<L<N$, leastness forces one of the mutually exclusive defects

$$
v_p(L)=1,\qquad v_p(H)=1,\qquad v_p(H)=2.
$$

If $p^2\mid k$, put $C=T_{k/p^2}(A)$. Then $B=T_p(C)$ and $T_p(C)\equiv C\pmod p$. Indeed, choose $z$ in $\mathbb F_{p^2}^{\times}$ with $z+z^{-1}=2C$. The trace formula and Frobenius give $T_p(C)\equiv C^p=C$. If $p$ divides a half of $B$, it divides the corresponding half of $C$ and the corresponding connector at $C$. Hence that half of $B$ has depth at least three. None of the three defects can occur. **The odd part of the index of any globally least strict source is squarefree.** The argument applies equally to even $k$ with an odd square factor.

For $p\ge5$, the pinned odd-connector valuation at either sign adds $2v_p(p)=2$ to the predecessor depth. Hence every such prime dividing the index satisfies precisely one of

$$
v_p(N)=3,\qquad v_p(N+1)=3,\qquad v_p(N+1)=4.
$$

For $p=3$, the three cases above give exact depths

$$
\begin{array}{c|c}
L=3w,\ 3\nmid w & v_3(N)=3+2v_3(4w+1)\\
H=3w,\ 3\nmid w & v_3(N+1)=3+2v_3(4w-1)\\
H=9w,\ 3\nmid w & v_3(N+1)=4 .
\end{array}
$$

These identities use $T_3(B)$ and $Q_3(B)=2B-1$ at the last tripling. They hold for all multiples of three, even when $B$ itself is a later trace coordinate. The three cases become necessary only under minimality of the original fully marked pair. At $B=5$ the upper depth is five and $242=2\cdot11^2$ fails the lower mark.

Write $N=a u^3,\ N+1=b v^3$ with $a,b$ positive cube-free and coprime. For $p\ge5$ dividing the least index, $p\nmid a$ and $p^2\nmid b$. If $p\mid b$, the full upper depth is four. For any left owner $p$, $b v^3\equiv1\pmod p$ requires $b$ to be a unit cube. For a right owner $p$, $a u^3\equiv-1\pmod p$ requires $a$ to be a unit cube. This applies even to index primes absent from both cube-free coefficients. For an index prime $p\equiv1\pmod3$, $p\nmid ab$, two cubic nonresidues are impossible. If only $a$ is a cube, the trace $2N+1$ must equal $-1\bmod p$. If only $b$ is a cube, it must equal $+1\bmod p$. The converse implications for constructing a source remain open.

When $3\mid k$, one top endpoint has depth at least three at 3. If $3\nmid ab$, its opposite coefficient must be a cube modulo 9, hence congruent to $1$ or $-1$. If only $a$ passes this unit test then 3 owns the upper endpoint. If only $b$ passes then 3 owns the lower. When neither passes, a locally soluble pair of unit coefficients must have $a,b\in\{4,5\}\pmod9$. Indeed the three unit cube classes up to sign are $1,2,4$, and among pairs chosen from $2,4$ only the sum $4+4\equiv-1\pmod9$ gives the required unit difference up to signs. Such a pair excludes 3 from a least trace index, even though the cubic equation can pass all prime-power tests.

## Testing every odd-divisor descent

Suppose a marked trace has a strictly smaller marked predecessor obtained by deleting an odd divisor $d>1$ from its index. Some deletion of a single prime dividing $d$ already gives a smaller marked pair.

To see this, assume every single-prime deletion for $p\mid d$ fails. The proof above did not use global minimality to show that $p^2\mid k$ implies a successful deletion of $p$. Thus $d$ is squarefree. Let $p$ be its least prime and $s=d/p$. The failure at index $k/p$ consists of a $p$-defect in one specified half. Every prime factor of $s$ exceeds $p$, whereas every prime factor of $p^2-1$ is smaller than $p$. Consequently $\gcd(s,p(p^2-1))=1$. Put $C=T_{k/d}(A)$. If $T_s(C)\equiv \pm1\pmod p$, choose $z\in\mathbb F_{p^2}^{\times}$ with $z+z^{-1}=2C$. Then $z^s=\pm1$, and powering by $s$ permutes $\mathbb F_{p^2}^{\times}$ and fixes both signs. Thus $C\equiv\pm1\pmod p$ with that same sign. The corresponding half of $C$ is divisible by $p$, and its connector to $T_s(C)$ is a $p$-unit since $p\nmid s$. The same defect survives at $k/d$. This proves the implication and includes $d=p$. It leaves deletions involving an even factor and descents to other Pell orbits available.

## Uniqueness gives an obstruction with unbounded coefficient primes

For $a,b$ as above, put $d=\prod_{v_p(a)=1}p$, $r=\operatorname{rad}(b)$. The original fullness requirements are exactly $d\mid u$, $r\mid v$. Equivalently the guarded equation is

$$
B V^3-A U^3=1,\quad B=br^3,\quad A=ad^3,\quad U,V>0.
$$

Bennett's Theorem 1.1 says that $|b v^3-a u^3|=1$ has at most one solution in positive integers for given $a,b$. An adjacent pair with a failed guard, or an adjacent pair in the opposite orientation, settles the whole ordered coefficient pair negatively. In particular if $|a-b|=1$, $(u,v)=(1,1)$ is the sole positive solution up to the sign in the equation, and its larger cube-free endpoint is bigger than one and fails cube-fullness. [Bennett, Theorem 1.1, printed p. 3](https://personal.math.ubc.ca/~bennett/B-Crelle2.pdf#page=3)

An actual positive adjacent pair whose two fullness marks hold at 3 gives a solution of the guarded equation in $\mathbb Z_p$ for every prime $p$. Its positive rational point $(u/d,v/r)$ supplies an integral point where both coordinates are $p$-integral. This includes $p=3$ by the hypothesis. At any other prime $p\mid d$ the unit $v/r$ solves $B V^3\equiv1\pmod p$. Set $U=0$ and lift the unit root by Hensel. At a missing right guard use $V=0$ and lift $A U^3\equiv-1\pmod p$. The other coefficient is a unit in each argument because $a,b$ are coprime. One can choose the replaced coordinate nonzero and divisible by $p$ if desired. Thus every prime-power congruence can hold despite the absence of a positive integral solution. For $N=4$, the guarded equation $625V^3-4U^3=1$ has the positive rational point $(1,1/5)$, which works away from 5, and a 5-adic point with $V=0,\ U^3=-1/4$. The sole positive unguarded solution of $5v^3-4u^3=1$ is $(u,v)=(1,1)$. Its upper guard fails. The trace has $D=5$, fundamental pair $(9,4)$.

This phenomenon persists at fundamental index one, beyond any specified finite list of tested primes. Choose an integer $m$ divisible by those primes and 3. Put $M=m^3$, and take $n>1$ with $n\equiv1\bmod M$ such that both $n$ and $b=M^2n+1$ are squarefree. There are infinitely many such $n$. Indeed, put $n=1+Mt$. At each prime $p\nmid M$ at most two classes of $t\bmod p^2$ are forbidden for the two linear forms, and at $p\mid M$ neither form vanishes. Counting classes at finitely many primes gives the product of positive local densities. For $0\le t\le X$ the contribution from a prime above $Y$ is collectively at most $O_M(X\sum_{p>Y}p^{-2}+\sqrt X)$ for both forms, because each is $O_M(X)$. Let $X$ and then $Y$ tend to infinity to obtain positive density.

Set $N=M^2 n$. Its phase pair is $(a,b)=(n,M^2 n+1)$, with positive unguarded solution $(m^2,1)$. The original endpoint tests hold at every chosen prime, since the left depth there is a positive multiple of six and the right depth is zero. The upper endpoint $b>1$ is squarefree, so the original source fails globally. Its guarded cubic is soluble at every prime power, but Bennett uniqueness excludes any positive integral lift at all heights. The ordinary Pell kernel is $D=nb$, since $n,b$ are coprime squarefree and $N(N+1)=M^2D$. The trace solution is
$(X,Y)=(2N+1,2M)$. For $1\le y<2M$, the bounds
$$
(Mny)^2 < D y^2+1 < (Mny+1)^2
$$
show that the given solution is fundamental. Enlarging the chosen set to all primes below any bound forces every prime of $n$ and $b$ outside that bound. This proves an infinite collection of all-height coefficient exclusions with arbitrarily large phase primes and explains the reach of the global uniqueness test.

A general least witness may occupy a previously unseen ordered coefficient pair whose unique positive unguarded solution does satisfy both marks. The squarefree odd-index result imposes no condition at index one. None of these arguments excludes this remaining case.

