# Arbitrarily many large primes in the final cube-free part

**Theorem.** Fix any number $t\ge1$ of required primes. There are distinct primes $p_1,\ldots,p_t\equiv1\pmod4$ and a threshold $R_0$ with the following property. For every integer $R\ge R_0$ there is an arithmetic progression of positive even integers $u$ giving
$$
H=1+u^2,\qquad S=2H-1,\qquad P=\prod_{j=1}^t p_j.
$$
For odd $m\ge1$ put $L_m=(T_m(S)-1)/2$ and $H_m=L_m+1=c_m h_m^3$ with $c_m$ cube-free. Then

* $L_m$ is a positive square. Both fullness requirements hold at every prime through $R$ **exactly when** $P\mid m$.
* Every odd $m$ has at least $1+\sum_{j=1}^t v_{p_j}(m)$ distinct prime divisors of $c_m$ above $R$. In particular the degrees passing the small-prime tests force at least $t+1$ such primes. For a cube-full $H_m$ every such prime has depth at least four.
* The set of $u$ with fundamental Pell coordinate $S$ has relative density one in the progression.

In a second progression all the same conclusions on large primes and fundamental coordinates hold, and the small-prime tests pass at **every** odd degree, including one. These are unconditional restrictions on integral traces. Neither progression is asserted to contain a globally marked lift.

## A Gaussian character

Work in $\mathbb Z[i]$. Since 11 is inert, for $11\nmid\alpha$ define
$$
\chi(\alpha)=\left(\frac{\alpha}{\bar\alpha}\right)^4\pmod{11}
\quad\text{in }\mathbb F_{121}.
$$
The ratio has norm one and hence twelfth power one. This multiplicative character takes cube-root values, kills Gaussian units and real integers, and inverts under conjugation. For a split prime $q=a^2+b^2$ its value on $a+bi$ is nontrivial exactly when $11\nmid ab(a^2-b^2)$. Indeed a ratio with fourth power one is $1,-1,i$ or $-i$, giving respectively $b=0$, $a=0$, $a=b$ or $a=-b$ modulo 11. Nontriviality therefore does not depend on the choice of prime above $q$.

This is a detection test for the [propagation theorem](propagation.md) in the order $\mathbb Z+11\mathbb Z[i]$. On invertible ideals prime to 11 apply $\chi$ to a generator of their extension to $\mathbb Z[i]$. Principal changes prime to the conductor have generator a unit in the order at 11, hence reduce to a real scalar and do not change the value. Cubes map to one. Equivalently, in the proof of the theorem one can use Gaussian factorisation directly. For $11\mid u$ all $Q_e(ui)$ reduce to $Q_e(0)=\pm1$ at 11, giving the required vanishing product of characters for every divisor $e$ of the odd degree. The resulting propagation preserves the **same** nontrivial character test on the primes it produces.

There are infinitely many split primes with nontrivial value. Given any finite list, take a Gaussian integer congruent to $2-i$ modulo 11 and to 1 modulo 2 and each odd prime on the list except 11. This is possible by applying CRT to the two coordinates. Its value is $5+8i\ne1$. The Gaussian prime factorisation therefore contains a prime with nontrivial value. It lies over a split prime outside the list, since inert prime factors are real up to units and the prime over two was avoided. Choose $t$ such primes $p_j$.

For each $p_j$ choose an odd prime $\lambda_j$ outside this set with $(p_j/\lambda_j)=-1$. To do this, take a positive integer nonsquare modulo $p_j$ and 1 modulo twice the product of the other selected primes. One prime factor is a nonsquare modulo $p_j$, and quadratic reciprocity applies since $p_j\equiv1\pmod4$. Choose $R_0$ at least 11 and at least all the $p_j$ and $\lambda_j$. The auxiliary primes will also give a size bound.

## Building the progression

Set $e=1$ for the first progression and $e=4$ for the second. Require every prime through $R$ except the $p_j$ to divide $u$. At each $p_j$ choose a root of $u^2=-1$ modulo $p_j$. Changing its sign exchanges the two Gaussian primes dividing $p_j$, so it selects which one divides $1+ui$. Choose the signs so that the product of the selected character values is nontrivial. If the first product is one, flipping one sign suffices. Each root is simple. Lift to $p_j^e$ and choose any of the $p_j-1$ lifts modulo $p_j^{e+1}$ which do not lift the root. This gives $v_{p_j}(H)=e$ exactly. All congruences combine by CRT.

The lower half $L_m=(uQ_m(-S))^2$ is a positive square and retains every prime of $u$. The only primes through $R$ in $H_m$ are the $p_j$, with depth $e+2v_{p_j}(m)$ by the connector valuations. This proves the small-prime claims.

## Distinct primes after all repairs

For each $p_j$ and each $1\le k\le v_{p_j}(m)$, propagation gives a distinct detected prime of $c_m$ outside $Hm$. Its first upper index has least prime factor $p_j$ with exponent $k$. All these primes exceed $R$.

For the extra prime, use $\chi(1+ui)=1$. As $H$ is odd, the Gaussian factors of $1+ui$ and $1-ui$ are coprime. The selected primes over $p_j$ have nontrivial product even after raising to $e\equiv1\pmod3$. Some other prime $q_0\mid H$ must therefore have nontrivial character and $3\nmid v_{q_0}(H)$. Necessarily $q_0>R$. If $q_0\nmid m$, it remains in $c_m$. Otherwise propagation at $q_0$ gives a prime of $c_m$ outside $Hm$ with first upper index of least prime factor $q_0$. Either way it is distinct from all the preceding primes.

## A further size restriction

For each $p_j$ the quadratic character $(\cdot/\lambda_j)$ gives a second propagation. Indeed $Q_d(S)\equiv1\pmod{\lambda_j}$ for every odd $d$, since $\lambda_j\mid u$ and $S\equiv1\pmod{\lambda_j}$. In the divisor sums of the [propagation proof](propagation.md), replace the ideal-class labels by 0 for quadratic residues and 1 for nonresidues modulo $\lambda_j$, working modulo two. At $d=p_j^k$ the inherited contribution is one. Hence some new nonresidue has odd connector exponent. Whenever that prime divides $m$, append it to $d$ as in the proof and repeat. The terminal prime again has first upper index with least prime factor $p_j$ to exact exponent $k$. It divides neither $H$ nor $m$.

Suppose $H_m$ is cube-full. For each $(j,k)$ the Gaussian character gives a terminal connector exponent at least two and prime to three. The quadratic character gives an odd terminal exponent at least three. If both terminal primes coincide the exponent is at least five. If different their exponents sum to at least five. The corresponding upper depths sum to at least ten in either case. These primes are disjoint across different $(j,k)$ and from the extra prime above. The residue labels $q\equiv\pm1\pmod{2p_j^k}$ therefore give
$$
H_m\ \ge\ (R+1)^4\prod_{j=1}^t\left(
 p_j^{e+2v_{p_j}(m)}
 \prod_{k=1}^{v_{p_j}(m)}\max(R+1,2p_j^k-1)^{10}
\right).
$$

## Fundamental traces and remaining condition

An even index would force $H$ square, impossible between $u^2$ and $(u+1)^2$. For $u\le Y$, a proper odd index means $S=T_d(x)$ for integers $d\ge3$, $x\ge2$. Since $T_d(x)\ge x^d$ by convexity, there are $O(Y^{2/3}\log Y)$ possibilities. Each gives at most one positive $u$. The fixed progression contains order $Y$ inputs. Removing the exceptional inputs therefore leaves relative density one, and the Pell power description identifies the remaining $S$ as fundamental for the squarefree part of $S^2-1$.

To settle even this family negatively one must still show a deficient prime at every possible degree. For a chosen $u$, any degree not divisible by every prime of $H$ of depth one or two already fails. These primes are all at least five since $H$ is odd and $-1$ is nonsquare modulo three. At every remaining odd degree one needs a prime outside $H$ of exponent **exactly one** in $Q_m(S)$ to rule out cube-fullness. Conversely a degree in this latter range with no such prime gives an actual ordered witness. The two characters and the size bound permit larger exponents. The [integer controls](gaussian.py) and [output](gaussian.json) exercise single, repeated and distinct index primes, the index-one case, and explicitly shallow large primes.

For example $u=43428$ gives $H=1885991185$ with both 5 and 13 at depth one. At degree 65 both have depth three and every prime through 13 meets the required marks. Three larger primes in the cube-free part are $41,24281,389$, of first upper indices $1,5,13$ respectively. Their final depths are $1,2,2$. Thus this particular trace fails the global requirement even though all its selected small-prime defects are repaired.
