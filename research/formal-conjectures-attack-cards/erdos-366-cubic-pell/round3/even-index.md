# An explicit index bound from the upper endpoints of even traces

Suppose a strict Erdős #366 start has fundamental index $k=2m$. Let $A$ be the positive fundamental integral real coordinate on its retained squarefree Pell radicand $D>1$, and let $x=T_m(A)$. Then $N+1=x^2$ and $x$ is powerful. The squarefree part
$$
d=\prod_{v_q(N+1)\equiv2\bmod4}q
$$
is the squarefree part of $x$. Each prime $q\mid d$ has $v_q(x)$ odd and at least three.

If $d=1$, the square-coordinate theorem of Cohn gives $m\in\{1,2\}$. Suppose $d>1$. For each $q\mid d$, let $\delta_q$ be the first positive index at which $q$ divides the real coordinate. For odd $q$ the Pell equation at index $m$ gives $q\nmid D$ and $(D/q)=(-1/q)$. The reduction $z$ of the fundamental unit lives in $\mathbb F_q^\times$ or in the norm-one group of $\mathbb F_{q^2}^\times$, of order $q-(D/q)$. Since $T_m(A)=(z^m+z^{-m})/2=0\bmod q$, we have $z^{2m}=-1$. The order of $z$ equals $4\delta_q$, and
$$q\mid T_j(A)\quad\Longleftrightarrow\quad j/\delta_q\text{ is an odd integer}.$$
Indeed, putting the order equal to $4\delta$ gives $z^{2j}=-1$ precisely for $2j\equiv2\delta\bmod 4\delta$. If $2\mid d$, the recurrence modulo 2 instead gives $A$ even, $m$ odd and $\delta_2=1$, with the same odd-multiple criterion.

Bennett–Walsh Theorem 1.2 says that the real-coordinate index $m$ is the least positive index at which $d$ divides the real coordinate, since $x=d t^2$ with squarefree $d>1$. Write $r=\operatorname{lcm}_{q\mid d}\delta_q$. Since all $m/\delta_q$ are odd integers, $r/\delta_q$ is also odd for each $q$. Hence $d\mid T_r(A)$, forcing $r=m$. We have the explicit necessary condition
$$
m\ \Bigm|\ \operatorname{lcm}_{\substack{q\mid d\\q>2}}
      \frac{q-(-1/q)}4,
$$
where an empty least common multiple is 1. This includes the full power of two in $m$.

For each odd prime $p\mid m$, some $q\mid d$ does not divide $T_{m/p}(A)$, since $d$ cannot occur at an earlier index. This prime is odd and its $\delta_q$ is divisible by $p$. Thus $4p\mid q-(-1/q)$ and $v_q(N+1)\ge6$ with $v_q(N+1)\equiv2\bmod4$. Distinct $p$ may use the same $q$. No assumption of global minimality was used. The conclusion depends on the retained squarefree radicand and fundamental, rather than an arbitrary Pell base. [Cohn as Theorem 1.1, Bennett–Walsh Theorem 1.2](https://personal.math.ubc.ca/~bennett/BW-PAMS.pdf#page=2) · [LAB source construction](https://github.com/CheyLoveday/erdos-364-lab/blob/d1815fc11077a30268515ce39f795eb42627a7d5/Erdos364/Related/Erdos366/TracePell.lean#L85-L115)

The independent finite test evaluates 498 fundamental-sequence coordinates at most $10^{12}$ for squarefree $2\le D\le200$. It includes six square coordinates, nine powerful coordinates and five rank conditions involving $p>11$. The large-index-prime examples test the rank and sign assertions on actual Pell coordinates. Their non-powerfulness leaves the conditional depth-six conclusion to the proof.

