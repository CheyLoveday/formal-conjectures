# What an index divisible by 23 forces in Erdős #366

Write $T_n$ for the Chebyshev polynomial with $T_n(\cos t)=\cos nt$. Suppose $A>1$ is an integer, $k>0$, $23\mid k$, $T_k(A)=2N+1$, and $N+1$ is 3-full. This includes every successful trace, for which $N$ must also be powerful. Put $S=T_{k/23}(A)$, $L=(S-1)/2$, and $H=(S+1)/2$. The identity $T_{23}(S)+1=(S+1)Q_{23}(S)^2$ gives $N+1=H Q_{23}(S)^2$. Since $T_{23}(S)\equiv S\pmod 2$, $S$ is odd even if the base or the predecessor index was initially allowed either parity. Also $S>1$. No minimality hypothesis is needed.

**Every such trace has a prime $q\equiv\pm1\pmod{46}$ with $q\nmid S^2-1$, $v_q(Q_{23}(S))$ odd and at least 3, and $v_q(N+1)\equiv2\pmod4$ at least 6.**

Write $F(X)=Q_{23}(X/2)$. The degree-23 rational point theorem excludes $Q_{23}(S)=z^2$ for every integer $S>1$. We also need to exclude $Q_{23}(S)=23z^2$ if $23\mid H$. The following elementary proof is specific to 23. The polynomial has $F(-1)=F(0)=F(1)=1$, so $F(X)\equiv1\pmod3$ at every integer. But $23z^2\equiv0,2\pmod3$. This gives an independent proof of the needed case of Rotkiewicz's square-class exclusion. [Degree-23 proof](../round2/argument.md) · [General Lehmer-number argument](../../round3/terminal-prime.md) · [Rotkiewicz's theorem in Luca–Walsh, p. 48](https://www.impan.pl/shop/publication/transaction/download/product/83508#page=2)

The Laurent polynomial identity

$$F(t+t^{-1})=\frac{t^{23}+1}{t^{11}(t+1)}$$

gives $F(X)\equiv(X+2)^{11}\pmod{23}$ by reduction in characteristic 23 and injectivity of substitution. Since $F(-2)=-23$ and $F'(-2)\equiv0\pmod{23}$, $F(-2+23u)\equiv-23\pmod{529}$. Thus $23\mid Q_{23}(S)$ precisely when $23\mid H$, and then $v_{23}(Q_{23}(S))=1$ and $Q_{23}(S)/23\equiv-1\pmod{23}$. The preceding two nonsquare results supply an odd-exponent prime $q\ne23$, in both orientations. The connector is positive and odd. Its values at $S=1,-1$ are $1,-23$, hence $q\nmid S^2-1$. For $w+w^{-1}=2S$ in $\mathbb F_{q^2}$ the Laurent identity gives $w^{23}=-1$, with $w\ne-1$. Its order is 46. Frobenius sends $w$ to $w$ or its reciprocal, giving $q\equiv\pm1\pmod{46}$. Because $q\nmid H$, its upper depth is exactly $2v_q(Q_{23}(S))$. The 3-full hypothesis excludes connector depth one.

## Repeated factors of 23

Write $k=23^a r$, $B=T_r(A)$ and $S_i=T_{23^{i-1}}(B)$ for $1\le i\le a$. Each $S_i$ is odd by backwards propagation of parity. At every stage the same two nonsquare results supply a private odd-exponent $q_i\ne23$, even before checking marks. Immediately $T_{23}(S_i)\equiv-1\pmod{q_i}$. Every subsequent input stays $-1$ and its connector stays $-23$ modulo $q_i$. Thus the $q_i$ are distinct and their upper-half depths persist to $N+1$, where every one is at least 6 and is 2 modulo 4. If $u+u^{-1}=2B$ in $\mathbb F_{q_i^2}$, then $u^{23^{i-1}}$ has order 46. This forces $u$ to have order exactly $2\cdot23^i$. Consequently

$$q_i\equiv\pm1\pmod{2\cdot23^i},\qquad N+1\ge\prod_{i=1}^a(2\cdot23^i-1)^6.$$

The right-hand factors give a lower bound on size. Divisibility by their product is not asserted.

## Which squarefree kernels can occur?

Let $D$ be the positive squarefree kernel of the private part, so $Q_{23}(S)=23^e D z^2$ with $e=1$ if $23\mid H$ and $e=0$ otherwise. The theorem gives $D>1$. Each prime of $D$ is $\pm1\pmod{46}$, hence $D\equiv\pm1\pmod{23}$. At a successful top, $D\mid z$, $D^3\mid Q_{23}(S)$ and $D^6\mid N+1$. In the repeated-factor argument this statement applies to each private kernel as well.

For odd $S$, $F(2S)\equiv1\pmod8$ by its first three coefficients $1,-6,-15$ and $2S\equiv2\pmod4$. The mod-3 identity gives $F(2S)\equiv1\pmod{24}$. In the unramified case $D\equiv1\pmod{24}$. Also $F(2S)\equiv(2S+2)^{11}\pmod{23}$. Euler's criterion gives its value $+1$ or $-1$. As $-1$ is a nonsquare modulo 23, the congruence $Dz^2\equiv F(2S)\pmod{23}$ fixes the sign of $D$ to that same value. In the ramified case $Q_{23}(S)/23\equiv-1\pmod{23}$ and $\equiv-1\pmod{24}$, so the private $D$ has both negative signs.

| Input | Required class of $D$ | First $D>1$ passing the class and prime labels |
| --- | --- | ---: |
| $23\nmid H$ and $(\frac{2S+2}{23})=1$, in particular $23\mid L$ | $1\pmod{552}$ | 1657 |
| $23\nmid H$ and $(\frac{2S+2}{23})=-1$ | $505\pmod{552}$ | 1609 |
| $23\mid H$ | $-1\pmod{552}$ | 1103 |

In the first row $553=7\cdot79$ and $1105=5\cdot13\cdot17$ fail their prime labels. In the second $505=5\cdot101$ and $1057=7\cdot151$ fail. In the third $551=19\cdot29$ fails. The three entries at right are prime. These are necessary arithmetic minima. The [local checks for 1657](local-1657.md) explain how a candidate can survive every single-prime test while its integral realisation remains a separate question.

## The private kernels multiply along the full trace

Suppose $a=v_{23}(k)\ge1$, and keep the $a$ successive predecessors $S_i$ above. Write $Q_i=Q_{23}(S_i)=23^{e_i}D_i z_i^2$. For **every** prime $q\mid D_i$, $q$ is private at stage $i$, including when $e_i=1$. If $H_i=(S_i+1)/2$, then $q\nmid H_i$ and $v_q(H_{i+1})=2v_q(Q_i)$. Since each later $S_j\equiv-1\pmod q$ and $Q_j\equiv-23\pmod q$, this valuation is unchanged through $H_{a+1}=N+1$, and $q$ divides no later $D_j$. Consequently the $D_i$ are pairwise coprime and every $q\mid D_i$ has $v_q(Q_i)\ge3$ odd. It follows that

$$\left(\prod_{i=1}^a D_i\right)^6\mid N+1.$$

Only cube-fullness of the final upper half enters here. The complete exclusion in all three rows gives $D_i>10^7$ at every step. Consequently $N+1>10^{42v_{23}(k)}$. [All three coefficient classes and their odd-prime checks](dyadic-kernel.md) When $23\nmid k$ the divisibility statement has empty product and the size comparison $N+1>1$ follows directly for $N\ge1$.

For the fingerprint check at 2 let $\alpha=2\cos(\pi/23)$, $b(u)=(u^{2047}-1)/2\bmod2$, with values in $\mathbb F_{2048}$. The positive generator of the unique prime above 23 is $2+\alpha$ because $\operatorname{Norm}(2+\alpha)=-F(-2)=23$ and all real conjugates are positive. As $2+\alpha\equiv -(2-\alpha)\pmod4$, $b(2+\alpha)=b(-1)+b(2-\alpha)=1$. Here $2-\alpha$ is a totally positive unit of norm one and hence a square by the full unit-signature calculation. For every odd $S$, $b(2S-\alpha)=b(2-\alpha)=0$. For a genuine squarefree factorization the sum of the fingerprints of the selected private prime ideals must therefore be $e_i$ in the prime field $\mathbb F_2\subset\mathbb F_{2048}$. In particular the unramified nonsquare-residue row has the same dyadic target zero as the left defect. The ramified row has target one. Reduction at 23 independently fixes the integer residue signs of the private kernel as in the table. [Signature and dyadic calculations](../round2/jacobian-rank.md) · [Independent parity, candidate census and repeated-index control](tower-controls.json)

The class in the table is constant throughout a 23-tower. Indeed $T_{23}(S)\equiv S^{23}\equiv S\pmod{23}$ by reducing the Laurent identity for $2T_{23}$. The private order calculation applies to every $q\mid D_i$ and gives $D_i\equiv\pm1\pmod{23^i}$. Its sign is already fixed modulo 23. In the unramified positive row $D_i\ge24\cdot23^i+1$ since $D_i>1$. In the ramified row $D_i\ge24\cdot23^i-1$ and $v_{23}(N+1)=v_{23}(H_1)+2a$. This extra power of 23 is coprime to all $D_i$. In the unramified negative row write $D_i=c23^i-1$. Its residue $1\pmod{24}$ gives $c\equiv22\pmod{24}$ at odd $i$ and $c\equiv2\pmod{24}$ at even $i$. These order bounds can be combined with any stronger per-kernel sieve bound.
