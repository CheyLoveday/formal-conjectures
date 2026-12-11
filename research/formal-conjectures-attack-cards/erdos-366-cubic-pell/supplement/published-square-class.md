# Which prime indices can still have a square connector?

A published result extends the seven direct calculations to an entire congruence class. Let $S>1$ be an odd integer, as required at the predecessor of an odd-degree step on the marked Pell orbit. Define $Q_{2j+1}(S)=U_j(S)-U_{j-1}(S)$. Then $Q_1=1$, $Q_3=2S-1$ and $Q_{2j+3}=2S Q_{2j+1}-Q_{2j-1}$. These are exactly the two initial values and recurrence of $t_j(2S)$ in Tzanakis and Voutier. Their parameter is $a=2S$, and their subscript $j$ corresponds to the odd Pell degree $2j+1$. [Paper, definition of the sequences](https://arxiv.org/pdf/2106.04523v4#page=3) · [Lemma 6.12 and its proof](https://arxiv.org/pdf/2106.04523v4#page=22)

Lemma 6.12 is unconditional. For $j>1$ a square requires odd $j$ and either $(j,S)=(3,3)$ or $j\ge9$ with $2j+1$ prime. Thus for degrees greater than 11 a square requires a **prime $p\ge19$ congruent to 3 modulo 4**. At any fixed $S$ at most one $j>1$ is possible. The restriction already covers all odd composite degrees greater than one. The exceptional control has $Q_7(3)=169=13^2$. The smaller degree $3$ sits outside the lemma, as illustrated by $Q_3(41)=81$. A direct comparison with the integer half-trace verifies 7,400 parameter and subscript choices, including the exceptional square and the degree-three boundary. [Reconstruction](check_recurrence.py) · [Controls](recurrence-check.json)

The separate Akhtari–Rotkiewicz argument proves the composite exclusion directly. [Composite argument](composite-connector.md) · [Independent square inequalities for seven primes](../round3/seven-primes.md)

## Consequence at the last odd prime of a least witness

The predecessor has a defect at $p$ in exactly one half. Write $H=(S+1)/2$ and $L=H-1$. For $p>11$ the following table gives the cases where a successful last step **must** have a prime $q\equiv\pm1\pmod{2p}$ of odd exponent at least three in its upper connector. The prime divides neither predecessor half, so $v_q(N+1)\ge6$ and $v_q(N+1)\equiv2\pmod4$.

| Predecessor defect | Covered degrees | Reason |
|---|---|---|
| Upper half | All primes $p>11$ | $v_p(Q_p)=1$ and Rotkiewicz excludes $Q_p=p z^2$. The missing odd exponent occurs at a private prime. |
| Lower half, even fundamental index | All primes $p>11$ | $H=x^2$ and Bennett–Walsh excludes $Q_p=T_p(x)/x$ being a square. |
| Lower half, odd fundamental index | Every prime $p>11$ with $p\equiv1\pmod4$ | Lemma 6.12 excludes a square. Since $p\mid L$, $Q_p$ is coprime to both $p$ and $H$. |

In each row cube-fullness of $H Q_p^2$ raises the necessary odd exponent in $Q_p$ from one to at least three. A terminal step escaping this conclusion must have an odd fundamental index, a left defect $v_p(L)=1$, and a square $Q_p(S)$ at a prime $p\ge19$, $p\equiv3\pmod4$. This is an implication about a least witness, without an assertion that any escaping case occurs. [Valuations, private-prime orders and the two cited square-class theorems](../round3/terminal-prime.md)

The forced prime need not appear in the cube-free coefficient $b$ of $N+1$. If $v_q(Q_p)=3$, then $v_q(HQ_p^2)=6$, which vanishes modulo three. This actually occurs at $p=13$, $S=71{,}477{,}145$ and $q=53$ on a fundamental seed. Other predecessor primes still fail a mark there. Consequently the new prime cannot simply be fed back into the cubic sieve as a nonzero coefficient prime. [Exact fundamental-seed calculation](../round3/prescribed-private-cubes.md)

For $p\equiv3\pmod8$, $Q_p(0)=-1$ by the recurrence at zero. Thus any prime $r\equiv3\pmod4$ dividing $S$ excludes the square escape as well. For example this applies whenever $4\mid S+1$. The first large prime left to test for a square escape is $p=19$ on the lower-defect branch. There the conditions include $v_{19}((S-1)/2)=1$, no prime $3\bmod4$ dividing $S$, all other predecessor marks, and $Q_{19}(S)$ square. If the goal is to exclude a terminal connector with no private prime cube at all, the square root must also be squarefree. Indeed every prime of this lower-owner connector is private, and the upper mark forces its depth in the connector to be at least two. Without a cube each such depth equals two. For $p=19$ this asks for $Q_{19}(S)=z^2$ with squarefree $z$ whose primes all lie in $\pm1\bmod38$. A different global argument would still be needed for the branches that do contain private prime cubes and for fundamental index one.
