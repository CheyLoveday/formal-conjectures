# A compulsory cube-free prime at every degree-23 step

Let $H>1$, $S=2H-1$, $m$ odd and $a=v_{23}(m)>0$. Suppose $H_m=(T_m(S)+1)/2$ is cube-full, $23\mid H_m-1$ and $3\mid H_m$. No minimality hypothesis is needed. This includes every successful left-defect lift from $H=6h^3$ at an odd multiple of 23. For a general trace index first absorb its power of two into the base.

**Theorem.** There are distinct $q_i\nmid Hm$ for $1\le i\le a$ with
$$
q_i\equiv\pm1\pmod{2\cdot23^i},\qquad
q_i\not\equiv\pm1\bmod 9,\qquad
v_{q_i}(H_m)\ge4,\quad 3\nmid v_{q_i}(H_m).
$$
Each occurs at its own step when the $a$ factors of 23 are applied last. In particular
$$
H_m>10^{42a}\prod_{i=1}^{a}(2\cdot23^i-1)^4.
$$

## Proof

First remove the full 3-part $g=3^{v_3(m)}$ of the degree by starting at $H'=H_g$, $S'=T_g(S)$, $n=m/g$. Since no odd first index greater than one is possible at 3, $3\mid H'$. As $3\nmid n$ the remaining connector is a unit there, so $27\mid H'$. Also $23\nmid H'$ since $H'\mid H_m$. For every $e\mid n$,
$$
Q_e(S')\equiv Q_e(-1)=(-1)^{(e-1)/2}e\pmod9 .
$$
In particular every such connector is a unit modulo 9. Isolate $\Phi_d(S')=\prod_{e\mid d}Q_e(S')^{\mu(d/e)}$ as in [the propagation proof](propagation.md). At $d=23^i$ the product reduces to $-23$, a noncube modulo 9. At every $d$ with two or more distinct prime factors it reduces to one by multiplicativity.

At $23^i$ the only possible inherited prime would be 23 with first index one, but $23\nmid H'$. Hence a new prime nontrivial in $(\mathbb Z/9)^\times/\{\pm1\}$ appears with connector exponent nonzero modulo three. If it divides $n$, append it to $d$. At the enlarged divisor the product has trivial class and the unique inherited prime has nontrivial class to exponent one. Continue as in propagation until reaching a new prime $q_i\nmid n$. Its first index over $S'$ has the form $23^i w$ with $w\mid n/23^a$ and all factors of $w$ greater than 23. Thus $q_i$ is outside $Hm$, with the required congruences and an even terminal depth nonzero modulo three. Cube-fullness makes that depth at least four.

Write $m=m_0 23^a$ and $C_i=Q_{23}(T_{m_0 23^{i-1}}(S))$. The first-index condition puts $q_i$ in $C_i$ and in no earlier layer. Each $C_i$ is prime to the preceding upper half, since a common prime could only be 23. Thus every prime of $C_i$ retains its doubled exponent in $H_m$ and the connectors are pairwise coprime. Let $A_i$ be the product of primes with odd exponent in $C_i$. By the [earlier all-height private-kernel theorem](../../round3/source-transfer.md), $A_i>10^7$. Each such exponent must be at least three. The exponent of $q_i$ is at least two and nonzero modulo three. If it is also odd, it is at least five. Consequently
$$
A_i^3 q_i^2\mid C_i
$$
even in the overlap case. Squaring and multiplying gives the bound, since $q_i\ge 2\cdot23^i-1$.

The same reasoning works with an auxiliary prime $\ell\equiv1\bmod3$ dividing the **starting** $H$, with 23 a noncube modulo $\ell$. Start after the $3$- and $\ell$-parts of $m$ and use the cubic quotient modulo $\ell$ in place of the quotient modulo 9. The required relation is $Q_e(-1)=(-1)^{(e-1)/2}e$. The resulting $q_i$ are noncubes modulo $\ell$ in place of the displayed condition modulo 9. We do not assume the existence of such an auxiliary prime for every $H$.
