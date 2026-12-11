# Seven terminal index primes force a larger prime cube

For each $p\in\{13,17,29,37,41,53,61\}$ and every integer $S\ge2$, the right connector $Q_p(S)$ is never a square. Here $Q_{2j+1}=U_j-U_{j-1}$ in terms of the Chebyshev polynomials of the second kind. The result covers every height and includes both parities of the fundamental index.

Apply this to the last odd prime step of a globally least ordered witness. At that step the old half-pair has a defect at $p$ and no other prime. If it is on the left, $Q_p(S)$ is coprime to $p$ and to the old upper half $H=(S+1)/2$. Some prime $q$ divides this nonsquare connector to an odd power. A successful last step needs $HQ_p(S)^2$ cube-full, so its previously absent divisor $q$ must occur at least three times in $Q_p(S)$. If the old defect is on the right, the independent square-class argument excludes $Q_p(S)=p t^2$ and $v_p(Q_p)=1$. The identical conclusion follows from an odd-exponent divisor of $Q_p/p$. In both cases the order argument gives $q\equiv\pm1\pmod{2p}$ and $q\ge2p-1$. A private prime means here that it divides neither old half. [Last-step proof for both signs](terminal-prime.md)

## Why the finite calculation covers every input

The recurrence gives $Q_p(S)$ of even degree $(p-1)/2$ with square leading coefficient for these primes. Match the leading terms of its formal square root down to degree zero. Clearing denominators gives a positive integer scale $D$ and an integer polynomial $C$, with $R=D^2Q_p-C^2$ of degree below that of $C$. In each case $R$ has an eventual constant sign $e\in\{1,-1\}$. Once $C>0$, $eR>0$ and $2C+e-eR>0$, the integer $D^2Q_p(S)$ lies strictly between $C(S)^2$ and $(C(S)+e)^2$. A square value of $Q_p$ is then impossible.

| Index prime | Start of the polynomial inequality | Remaining integers $2\le S$ below that start |
|---|---:|---:|
| 13 | 2 | 0 |
| 17 | 3 | 1 |
| 29 | 29 | 27 |
| 37 | 661 | 659 |
| 41 | 2,265 | 2,263 |
| 53 | 49,217 | 49,215 |
| 61 | 318,634 | 318,632 |

For $p=13$, take $D=16$ and $C=128S^3-32S^2-84S+11$. Then $R=-208S^2+312S-377<0$ for $S\ge2$. At $S=t+2$ the other required difference $2C-1+R$ is $256t^3+1264t^2+2128t+892>0$. Thus the consecutive-square inequality already covers every input. [Separate derivations for 13 and 17](lower-terminal.md)

The producer verifies polynomial positivity by expansion about the listed start. The independent checker reconstructs $Q$ by the recurrence $Q_{j+2}=2S Q_j-Q_{j-2}$, verifies each polynomial identity by exact interpolation, and proves positivity using forward differences in the binomial basis. For the finite ranges the programs use different residue sieves and exact integer square roots for every survivor. [Integer polynomial certificates](large-connectors.json) · [Independent check](large-connectors-check.json) · [Producer](large_connectors.py) · [Checker](check_large_connectors.py)

For any other fixed prime $p\equiv1\pmod4$, the same expansion gives an effective finite square test. The polynomial $Q_p$ has simple roots, so its remainder cannot vanish identically. The seven rows above are the completed classifications. A prime cube in the connector can actually occur on a fundamental seed. At $S=71{,}477{,}145$ the value of $Q_{13}$ has exact exponent three at $53$. A terminal exclusion still has to control all the other primes at that same step. [Fundamental-seed control](prescribed-private-cubes.md)
