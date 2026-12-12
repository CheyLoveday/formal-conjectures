# A noncube ideal class forces distinct final primes

Take $H=1+B u^2>1$ with $B$ squarefree, $u$ a nonzero integer, $S=2H-1$ and $z=u\sqrt{-B}$. For odd positive $m$ put
$$
H_m=(T_m(S)+1)/2=H Q_m(S)^2=c_m h_m^3
$$
with $c_m$ cube-free. Use any order $R$ of $K=\mathbb Q(\sqrt{-B})$ containing $z$, such as $\mathbb Z[z]$ or $\mathbb Z+fO_K$ with $f\mid u$. Write $G=\operatorname{Pic}(R)/3\operatorname{Pic}(R)$. A split prime away from the conductor has either two nonzero classes in $G$ or two zero classes, since conjugation changes the sign. Call it detected in the first case.

**Theorem.** Let $P$ be the set of detected primes $p\ge5$ dividing $H$. For every odd $m$,
$$
\omega(c_m)\ \ge\ \sum_{p\in P}
\left(v_p(m)+\mathbf 1_{3\nmid v_p(H)+2v_p(m)}\right).
$$

For each $p\in P$ and $1\le i\le v_p(m)$ there is a distinct detected prime $q_{p,i}\nmid Hm$ dividing $c_m$, with
$$
q_{p,i}\equiv\pm1\pmod{2p^i},\qquad v_{q_{p,i}}(H_m)\text{ even and prime to three}.
$$
If $H_m$ is cube-full this depth is at least four. The term with the indicator counts $p$ itself. In particular each detected $p\ge5$ with $p\parallel H$ contributes at least one prime for **every** odd degree. No assumption of minimality, cube-fullness or a squarefree index is needed for the count.

## One choice of prime ideal for all divisors

Use the [one-step identity](../round3/transport.md) without dividing by two. For $e\mid m$,
$$
1+T_e(z)=(1+z)Q_e(z)^2,\qquad
\operatorname N Q_e(z)=Q_e(S),\qquad
\operatorname N(1+T_e(z))=H_e .
$$
The element $1+T_e(z)$ divides $1+T_m(z)$ by composition. Its trace is two. The connector norm is odd and prime to $Bu$, since $Q_e(S)\equiv1$ at every odd prime of $Bu$. The discriminant of $R$ divides $-4Bu^2$, the discriminant of $\mathbb Z[z]$. Every odd prime of $H_m$ is therefore away from the conductor and the field discriminant. It splits, because it divides the norm and the two conjugate elements of trace two are coprime there. The same choice $\mathfrak p_q$ over $q$ is selected at every occurrence. It is the unique one dividing $1+T_m(z)$. Thus the principal ideal $(Q_e(z))$ gives
$$
\sum_{q\mid Q_e(S)} v_q(Q_e(S))[\mathfrak p_q]=0
$$
in $G$ for each $e\mid m$. This also works when $H$ itself has depth one or two at 2, since the sum uses only odd primes.

## Isolating the first appearance of each prime

For an odd $q\mid H_m$ let $r_q=1$ if $q\mid H$. Otherwise take $w+w^{-1}=2S$ in $\mathbb F_{q^2}$. Then $w\ne\pm1$ and $T_j(S)=(w^j+w^{-j})/2$ modulo $q$. Its upper half vanishes exactly at $w^j=-1$. The order of $w$ is $2r_q$ with $r_q>1$ odd, $r_q\mid m$ and $2r_q\mid q-1$ or $q+1$ by Frobenius. In particular $r_q<q$. At odd degrees, $q\mid H_j$ if and only if $r_q\mid j$.

For $q\ge5$ put $b_q=v_q(Q_{r_q}(S))$, taking $Q_1=1$. For $r_q\mid j$,
$$
v_q(Q_j(S))=b_q+v_q(j/r_q).
$$
Indeed after reaching $H_{r_q}$ every prime step of degree $s$ starts with trace $-1\bmod q$. The connector reduces to $\pm s$, and at $s=q$ its depth is exactly one by the [derivative calculation](../round3/transport.md). Connector multiplication gives the formula. At 3 there is no $r_3>1$ because the possible orders divide 2 or 4. For degrees prime to 3 an inherited 3 contributes nothing to the connector.

For each divisor $d>1$ of $m$ prime to 3, sum the principal relations for $e\mid d$ with coefficients $\mu(d/e)$. For $q\ge5$ the coefficient of $[\mathfrak p_q]$ is now
$$
\sum_{e\mid d}\mu(d/e) v_q(Q_e(S))
=\begin{cases}
 b_q & d=r_q>1,\\
 1 & d=r_q q^j,\quad j\ge1,\\
 0 & \text{otherwise}.
\end{cases}
$$
This follows by expanding $v_q(e/r_q)$ as a sum of divisibility indicators. A prime of the second type must be the largest prime factor of $d$ since $r_q<q$. Hence at most one such prime occurs. The first type always has $q\equiv\pm1\pmod{2d}$.

## Following a contribution until it persists

Start with $d=p^i$ for one of the required indices. The unique prime of the second type is $p$, with nonzero class. The sum vanishes, so some prime $q$ of the first type is detected with $3\nmid b_q$. If $q\nmid m$ its final depth is $2b_q$, as required.

Otherwise replace $d$ by $dq$. This divides $m$ since $r_q=d<q$ and $q\mid m$. The new divisor has a unique second-type prime $q$, again with nonzero class. Repeat. Every step strictly enlarges a divisor of $m$ and appends a prime exceeding every prime factor already present. The procedure must end. The last prime has first index whose least prime divisor is $p$ with exact exponent $i$. Since first indices are unique, the terminal primes for different $(p,i)$ cannot coincide. All lie outside $H$. For each initial $p$ the valuation formula gives $v_p(H_m)=v_p(H)+2v_p(m)$, proving the indicator and the theorem.

When $H_m$ is cube-full, primes counted outside $H$ also give
$$
H_m\ge H\prod_{p\in P}\prod_{i=1}^{v_p(m)} (2p^i-1)^4.
$$
This is a size bound. The displayed integers need not be prime. The argument still allows every such forced prime to arrive with enough depth. That is the remaining obstruction to deriving a contradiction.

## Starting at a prime first seen later

There is a version for a detected prime $r$ with first index $D>1$ prime to 3 and $D\mid m$. For each $1\le j\le v_r(m)$ start instead at $d=D r^j$. Its unique inherited prime is $r$. The same argument produces a detected prime outside $Hm$ with first index
$$
D r^j q_1\cdots q_b,\qquad r<q_1<\cdots<q_b,
$$
where the appended factors may be absent. This prime exceeds $r$ and contributes to $c_m$. If $v_r(Q_D(S))=1$, then $v_r(H_m)=2+2v_r(m)$. Thus $r$ and its descendants give at least
$$
v_r(m)+\mathbf 1_{3\nmid 2+2v_r(m)}
$$
primes of the coefficient. This is at least one, and at least two when $H_m$ is cube-full, since then $r\mid m$. Only the latter implication uses the mark.

Suppose the chosen primes $r$ are all above a common threshold and every $D$ has all factors below that threshold. The first index of the new prime recovers both $r$ and $j$ by taking the least factor above the threshold and its exponent. These counts can therefore be added over the chosen primes. The new primes have first index divisible by a prime above the threshold, distinguishing them also from the starting primes. No general disjointness with paths starting at primes of $H$ is assumed.

[Direct checks](propagation-review.json) include $H=125$ with degrees 5 and 25 and the anomalous factor of three at $B=59,u=2$. Here $v_3(Q_3(S))=3$, so treating the first 3-step as always adding one connector factor would be wrong. [Further checks](orders.json) exhibit both loss and replacement at 41.
