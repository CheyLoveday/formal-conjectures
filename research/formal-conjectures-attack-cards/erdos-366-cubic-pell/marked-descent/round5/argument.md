# Every trace index and the remaining existence question

We obtain two restrictions on solutions of [the ordered problem](../inputs/366.lean).

* **Any trace with an odd prime in its degree.** The number of such starts $N\le X$ that meet both marks is
$$
O\left(X^{1/10}/(\log(2X))^{19/12}\right).
$$
* **At every positive degree.** There are infinitely many fixed pairs of endpoint coefficients that admit a common trace parameter locally at every prime with both marks and even fixed sixth-power classes, but have no positive global marked lift. [Construction and proof](local.md)

These are counting and obstruction results. The existence of one genuine marked pair remains open in this campaign.

## A bound on all traces with an odd divisor

Use a trace $2N+1=T_k(A)$ with $A>1$ integral. For the fundamental version one takes the squarefree part $D$ of $N(N+1)$. It exceeds one because two consecutive positive integers cannot both be squares. The identity $(2N+1)^2-4N(N+1)=1$ gives a positive Pell solution, hence a power of the least positive solution of norm one. The argument below allows any such representation.

Fix an odd $m>1$ dividing $k$ and put $S=T_{k/m}(A)$, $H=(S+1)/2$. Then $S$ is odd, since $T_m(S)\equiv S\bmod 2$. The [two identities](../round1/argument.md) yield
$$
N=(H-1)Q_m(-S)^2,\qquad N+1=H Q_m(S)^2 .
$$
Each half is coprime to its connector outside $m$, by $Q_m(-1)=\pm m$. Consequently $H$ is cube-full away from $m$, and $H-1=d b^3 t^2$ where $d\mid\operatorname{rad}(m)$ is the product of all its simple primes, $b$ is squarefree and $(b,d)=1$. If $3\mid m$ then the first tripling gives $H_3=H(4H-3)^2$. Any simple factor of $4H-3$ away from $3m$ would have upper depth exactly two there and keep this depth through the lift by $m/3$. Hence $4H-3$ is powerful away from $3m$.

By convexity $T_m(S)\ge S^m$, so $H-1\le(2X+1)^{1/m}$. Each precursor determines at most one output at that degree. Apply the [joint sieve](joint-sieve.md) with $j=2$ for $3\mid m$, otherwise $j=1$, summing over the finitely many $d$. For fixed $m$ this gives
$$
O_m\left(X^{3/(10m)}/(\log(2X))^{3j/4+1/12}\right).
$$
At fixed upper **precursor** coefficient $C$ the [uniform bound](../round4/argument.md) is $O_m(X^{1/(5m)})$, with no $C$ in the constant.

To count the union over all indices with an odd prime factor, take $m$ prime. Degree 3 gives the asserted leading bound. For any prime $p\ge5$ use the weaker elementary estimate $O(X^{1/(3p)})$ with absolute constant. Indeed $H$ is a cube-full integer times $1,p$ or $p^2$, removing only the possible defect at $p$. The number of cube-full integers up to $Y$ is $O(Y^{1/3})$ by writing them as $i^4l^5v^3$ and summing $Y^{1/3}i^{-4/3}l^{-5/3}$. There are at most $O(\log(2X))$ possible degrees since $S\ge3$. This remainder is smaller than the contribution allowed for tripling. More specifically, if the odd part of the index is greater than one and prime to 3, take the fixed degree 5 separately and start the elementary estimate at 7. The bound is then $O(X^{3/50}/(\log(2X))^{5/6})$.

## Exact disposition of the three branches

| Fundamental degree | Necessary and sufficient conditions on an actual trace | What remains |
|---|---|---|
| $k=1$ | $A=2N+1$ is fundamental, $N=b^3t^2$, $N+1=Ch^3$, $b$ squarefree, $C$ cube-free and $\operatorname{rad}(C)\mid h$. | Round four applies. An index-one input has no smaller positive index. Arbitrary large coefficients remain. |
| $k=2^a$, $a>0$ | Put $x=T_{k/2}(A)$. Then $N=x^2-1$, $x$ must be powerful and the odd parts of $x-1,x+1$ must be powerful. | The test is exact but these conditions are not excluded for every $x$. For even $x$ this would be a triple of consecutive powerful numbers. |
| $k=2^a m$, $a\ge0$, $m>1$ odd | Rebase at $S=T_{2^a}(A)$. Each inherited defect must be repaired in $m$. A new upper prime at first odd index $r\mid m$ and connector depth one needs that prime in $m/r$. | The count above applies, including even $k$ with an odd divisor. It permits isolated solutions. A successful degree also needs the dyadic guard below. |

For even $k$, $T_2(x)=2x^2-1$ proves the formula. If $x$ is odd then $8\mid x^2-1$, and otherwise the product is odd. The two neighbours have coprime odd parts. Thus the entire product $(x-1)x(x+1)$ is powerful whenever the trace succeeds, including when one neighbour has 2-depth one. As a separate comparison, applying the width-three estimate **reported** in [Plymesser's preprint](https://hexagonmath.org/2611.00602v1) with $x\le\sqrt{X+1}$ gives $O_\epsilon(X^{77/640+\epsilon})$ for the even branch. This application depends on that external estimate. Neither our odd-divisor bound nor the equivalences use it.

## Deterministic termination

For the odd lift from a fixed base, a defective depth at 2 is permanent. Every initially defective odd prime must divide the degree. Conversely one copy of that prime adds at least two to the deficient depth, including at 3. At every new upper prime the first depth is twice the connector depth. Every subsequent multiplier adds twice its valuation at that prime, since a new upper prime is at least 5. All new lower depths already suffice. These facts give the [exact closure test](../round1/argument.md#corrected-fixed-base-argument) by adjoining **only** the new shallow primes whose first ranks divide the product already required. A first rank exceeds one and is smaller than the prime, so each addition is compulsory for every successful degree. If the set is finite, its squarefree product succeeds, including the empty product when the base is marked. For a specified odd degree with additional factors one must also test first ranks involving those factors. A finite compulsory set need not make every multiple successful.

The [previous exact prefix](../../closure-followup/round4/argument.md) can therefore be used with a height bound. If the current required product is $D_0$ and $S^{D_0}>2X+1$, stop that base through $X$. No bound on a least successful height follows from finite prefixes alone. [Perfect cube exclusions](../../closure-followup/round6/low-degree.md) at 3 and 5 leave cube-full noncubes open.

At degree 23 with $H=6h^3$, $6\mid h$, and sole simple lower defect 23, termination at 23 is exactly the absence of a simple prime in $Q_{23}(12h^3-1)$. The [complementary exclusion](../round2/argument.md) and [local obstruction](../round3/argument.md) leave the same unbounded global question. The upper connector must be tested on an integer satisfying **every** predecessor condition. A deep chosen prime, a locally marked lift, or zero density cannot replace that test. The [catalogue declaration](../inputs/366.lean) is affirmative. Proving the opposite would require its exact negation, covering all three branches.
