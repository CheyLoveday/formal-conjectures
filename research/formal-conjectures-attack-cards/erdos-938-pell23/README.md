# Erdős #938. Quadratic interlopers on the $23^3$ Pell orbit

**Result.** Let $A(t,s),b(t,s)\in\mathbb Q[t,s]$ be fixed, with $b$ of effective quadratic degree on $t^2-23s^2=2$. If $A^2b^3$ fits the strict adjacency window for arbitrarily large indices of the $23^3$ orbit, its value on the orbit must be the previously proposed rational candidate. The candidate has **reduced denominator 32 at every index**. This excludes the full fixed two-coordinate quadratic family, including a linear term or a $ts$ term in $b$. It leaves interlopers outside this family open. [Lean target](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/ErdosProblems/938.lean) · [Retained $7^3$ Pell-window work and adjacency predicate](https://github.com/CheyLoveday/erdos-code/blob/d76a4723314cf1df1d2064e94e33df1521786735/docs/research/p0938-pell-window-interlopers-1.md#3-window-events-three-members-and-adjacency)

## Source orbit and window

The linked erdos-code note treats $7^3$. For the $23^3$ transfer, use
$$
\lambda_j=t_j+s_j\sqrt{23}=(5+\sqrt{23})(24+5\sqrt{23})^j,\qquad
X_j+23Y_j\sqrt{23}=\lambda_j^{23}/2^{11}.
$$
Write $\alpha=5+\sqrt{23}$ and $\epsilon=24+5\sqrt{23}$. Since $\alpha^2=2\epsilon$, the latter expression equals $\alpha\epsilon^{11+23j}$. In $\alpha\epsilon^k$ the second coordinate is $1+25k\equiv1+2k\pmod{23}$, so $Y_j$ is integral. Norms give $X_j^2-23^3Y_j^2=2$. This is the full positive norm-two orbit for $23^3$. Indeed, multiplying any positive norm-two element of $\mathbb Z[\sqrt{23}]$ by a power of $\epsilon^{-1}$ puts it in $[\sqrt2,\sqrt2\epsilon)$. Its second coordinate is in $0\le s<5\sqrt2$, and $23s^2+2$ is square in that range only at $s=1$. The divisibility of the second coordinate by 23 then selects $k\equiv11\pmod{23}$.

The three terms are $(X-2)^2,(X-1)^2,X^2-2=23^3Y^2$, with common difference $2X-3$. The strict interloper interval is $((X-2)^2,X^2-2)$. In particular any product $A^2b^3$ fitting infinitely often has $b>0$ ultimately and, after a choice of sign for the fixed polynomial $A$, satisfies $A b^{3/2}=X+O(1)$ along those indices. Here
$$
X=P(t)=\sqrt2\,T_{23}(t/\sqrt2)
      =\frac{\lambda^{23}+(2/\lambda)^{23}}{4096}.
$$
In the Laurent coordinate $\lambda$, a rational polynomial in $t,s$ has paired coefficients $a_{-j}=2^j\bar a_j$, with bar denoting conjugation in $\mathbb Q(\sqrt{23})$. This follows from $t=(\lambda+2/\lambda)/2$, $s=(\lambda-2/\lambda)/(2\sqrt{23})$. Its effective degree is its greatest nonzero Laurent exponent. A nonzero expression has nonnegative effective degree. [Van Doorn's norm-two window method](https://arxiv.org/abs/2605.06697v1)

## The modulo 73 coefficient check

First take $b=t^2+Bt+C$ monic and $A\in\mathbb Q[t]$ with positive leading coefficient. A fit forces degree 20 for $A$. Put $z=1/t$, $R(z)=z^{23}P(1/z)$ and $H=(1+Bz+Cz^2)^{-3/2}$. The polynomial part of $t^{20}RH$ is forced to be $A$, and the coefficients $W_{21},W_{22}$ of $RH$ must vanish. Otherwise $A b^{3/2}-X$ has an unbounded term of degree 2 or 1. The computed system modulo 73 has only $(B,C)=(0,-1)$ and Jacobian $\operatorname{diag}(50,50)$. The pair $(0,-1)$ also solves the equations over $\mathbb Q$ by the exact coefficient computation. The valuation argument below justifies using that residue system even when $B,C$ start with arbitrary rational denominators.

For this pair, the multiplier has numerator
$$
128A=262144t^{20}-2621440t^{18}+11042816t^{16}-25427968t^{14}
 +34748416t^{12}-28659712t^{10}+13922560t^8-3736576t^6
 +488024t^4-23728t^2+151 .
$$
Direct expansion gives $P^2-A^2(t^2-1)^3=966t^{22}+O(t^{20})$. Thus it lies strictly above $(X-2)^2$ and below $X^2-2$ for large $t$. The obstruction is arithmetic. The recurrence $(t,s)\mapsto(24t+115s,5t+24s)$ gives the mod-8 cycle $(5,1),(3,1),(3,7),(5,7)$. Consequently $t^2-1\equiv8\pmod{16}$, while $128A(t)$ is odd. The value $A(t)^2(t^2-1)^3$ has valuation $2(-7)+3(3)=-5$ at 2 and no odd denominator.

## Allow both Pell coordinates in the quadratic

The general effective quadratic is
$$
b=c\lambda^2+d\lambda+e+2\bar d\,\lambda^{-1}+4\bar c\,\lambda^{-2},
\qquad c,d\in\mathbb Q(\sqrt{23}),\ e\in\mathbb Q.
$$
The leading terms force $c>0$, effective degree 20 for $A$, and $a_{20}^2c^3=4096^{-2}$. In particular $c=\gamma^2$ in the quadratic field, since $\gamma=1/(4096a_{20}c)$. Multiplying $b$ by a nonzero rational square and compensating in $A$ preserves the product. Put
$$
(q_1,q_2,q_3,q_4)=(d/c,e/c,2\bar d/c,4\bar c/c),\qquad
h_j=[w^j](1+q_1w+q_2w^2+q_3w^3+q_4w^4)^{-3/2},
\quad g_j=\gamma^{-3}h_j .
$$
Since $A-X/b^{3/2}=O(\lambda^{-3})$, the coefficients $a_{20-j}=g_j/4096$ are forced for $0\le j\le22$. The negative coefficients must pair with the positive coefficients, and the constant is rational. Thus the five scalar equations are
$$
g_{20}=\bar g_{20},\qquad
g_{21}=2\bar g_{19},\qquad
g_{22}=4\bar g_{18}.
$$
The latter two are each equations in the quadratic field. The first says the coefficient of $\sqrt{23}$ must vanish.

### Denominators and uniqueness of a lift

Here is the valuation check for both reductions. For $p>46$, the recurrence
$$
2j h_j=-\sum_{i=1}^{4}(2j+i)q_i h_{j-i}
$$
is $p$-integral through $j=22$, with $h_0=1$, $h_j=0$ for $j<0$. Use the rational $p$-valuation for the univariate problem. For the two-coordinate problem use the inert prime 53, where the valuation of a field element is the minimum of its two rational coordinate valuations. Conjugation preserves it. Rational square scaling makes $\gamma$ a unit. Then $q_4$ is a unit and $q_3$ has the same valuation as $q_1$.

In either application, suppose $m=\min(v(q_1),v(q_2)/2)<0$, taking the valuation of zero as infinity. Induction, or the binomial expansion, gives $v(h_j)\ge jm$. The two jet equations force $v(h_{21})>21m$ and $v(h_{22})>22m$. In the univariate application their other terms are $h_i$ with $i<j$ and integral coefficients, and the leading $R$-coefficient 2048 is a unit. In the two-coordinate application the right-hand terms have indices 19 and 18 and only unit prefactors.

If $m$ is an integer, replace $w$ by $p^{-m}w$ and reduce. Terms of degree 3 and 4 disappear because their valuations were strictly greater than $3m$ and $4m$. The reduction is $(1+aw+bw^2)^{-3/2}$ with $(a,b)\ne(0,0)$ and both coefficients 21 and 22 zero. If $b\ne0$, the displayed recurrence propagates the zeros backwards to $h_0=0$, a contradiction. If $b=0$, coefficient 21 is the nonzero unit binomial coefficient times $a^{21}$. If $m$ is a nonintegral half-integer, the unique lowest-valuation monomial in $h_{22}$ is $\binom{-3/2}{11}q_2^{11}$. Its coefficient is a unit, again a contradiction. Thus the parameters needed for each reduction are integral after the stated normalization.

At a residue point with nonsingular Jacobian minor, two rational solutions in the same chart and residue class must coincide. If distinct, their first differing $p$-adic digit is a nonzero vector annihilated by the Jacobian modulo $p$, by expanding the equations at the earlier equal digits. This argument requires uniqueness only. It does not assume any of the finite-field points lifts. Applied to the equations modulo 73 and the known exact root, it gives the univariate uniqueness used above.

### Exact inert-prime test

The [scan](inert_scan.cpp) tests all $54\cdot53^3=8,039,358$ regular chart points. The 54 representatives for nonzero $\gamma$ modulo rational scaling are $(1,g)$ and $(0,1)$ in the coordinate basis $1,\sqrt{23}$. The two coordinates of $d$ and $e$ run over the full residue field in their respective dimensions. The survivors all have $\gamma=(1,0)$ and second coordinate of $d$ zero:

| Real coordinate of $d$ | $e$ | Jacobian minor determinant modulo 53 |
| ---: | ---: | ---: |
| 0 | 0 | 30 |
| 4 | 20 | 26 |
| 22 | 21 | 34 |
| 31 | 21 | 34 |
| 49 | 20 | 26 |

The columns are the coefficient of $\sqrt{23}$ in $\gamma$ (with its rational coordinate fixed at 1), both coordinates of $d$, and $e$. The rows are the coefficient of $\sqrt{23}$ in $g_{20}$, both coordinates of $g_{21}-2\bar g_{19}$, and the rational coordinate of $g_{22}-4\bar g_{18}$. The [checker](check.py) independently evaluates the five equations at the returned points and computes the four-column minors by exact first differences modulo $53^2$. [Retained outputs](checks.json)

For a rational solution, the rational coordinate of $\gamma$ is a unit by the scan, so an exact rational scaling makes it 1. Conjugation preserves the equations and fixes every surviving residue tuple. The nonzero minors give equality with the conjugate solution. Hence $\gamma,d$ are rational and
$$
b=4\gamma^2(t^2-1)+2dt+e .
$$
Divide $b$ by the rational square $4\gamma^2$ and compensate in $A$. For the monic $b(t)$ write $A=U(t)+sV(t)$, with $U,V\in\mathbb Q[t]$, using $23s^2=t^2-2$. If $V\ne0$, its contribution has irrational leading coefficient at degree $\deg V+1\ge1$. It cannot match the rational Laurent coefficients of $X/b^{3/2}-U$ to error $O(t^{-3})$. Thus $V=0$, and modulo 73 and its local uniqueness force the canonical $b=t^2-1$. The actual value then fails integrality by the denominator calculation. Odd effective degree for a growing $b$ is also impossible by parity of $2\deg A+3\deg b=46$.

## Replay and Lean status

The exact replay recomputes the modulo-73 solutions, the rational coefficient and gap identities, eight strict-window controls, and the denominator on their orbit residues, as well as checking the inert-prime chart and Jacobians. The ordinary argument extends the residue cycle and all coefficient restrictions to the full orbit.

```sh
trial=$(mktemp -d)
clang++ -std=c++17 -O3 -Wall -Wextra -Werror inert_scan.cpp -o "$trial/inert"
"$trial/inert" > "$trial/inert.txt"
python3 check.py "$trial/inert.txt" > "$trial/checks.json"
cmp checks.json "$trial/checks.json"
```

The [Lean draft](Pell23Polynomial.lean) contains the integer gap identity, the mod-73 residue and Jacobian calculations, the orbit residue induction and the odd-over-32 theorem. It is **uncompiled** under the existing Lean 4.33.1 verification gate. The inert scan and local-lift proof are exact computational and ordinary mathematical evidence respectively. The classification speaks only about one fixed pair of rational polynomials on this orbit at arbitrarily large indices. Arbitrary integer kernels, higher even effective degrees and full-window adjacency remain open. [Pinned verification profile](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/bootstrap/W0.md#L41-L43)
