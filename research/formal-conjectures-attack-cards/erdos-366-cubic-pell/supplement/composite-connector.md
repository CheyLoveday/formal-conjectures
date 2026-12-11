# Square connectors across successive odd lifts

Let $S>1$ be odd, $H=(S+1)/2$, $L=(S-1)/2$, and use positive half-connectors $Q_r$ on $H$ and $P_r$ on $L$. For every odd $r\ge1$,

$$H Q_r(S)^2-L P_r(S)^2=1.$$

If $Q_r(S)=z^2$, then $(z,P_r(S))$ is a positive solution of $H X^4-L Y^2=1$. The index $r=1$ gives $(1,1)$. The values $Q_r(S)$ increase strictly with $r$, since their positive squares equal $(T_r(S)+1)/(S+1)$. Akhtari's Theorem 1.1 gives at most two positive solutions for fixed $H,L$. Hence for any fixed $S$ at most one odd $r>1$ can have a square connector. In particular two consecutive square-connector steps are impossible, because the positive connectors obey

$$Q_{ab}(S)=Q_a(S)Q_b(T_a(S)).$$

This bound uses positivity of both halves. [Akhtari, Theorem 1.1](https://arxiv.org/pdf/0903.1742#page=1)

In fact every square at odd $r>1$ must have **prime** index. If $r$ is composite, let $p$ be its largest prime divisor and $h=r/p>1$. The common prime divisors of $Q_p(S)$ and $Q_h(T_p(S))$ divide $h$, since the former divides $(T_p(S)+1)/2$, whose gcd with the latter divides $h$. On the other hand every prime of $Q_p(S)$ equals $p$ or is a private prime congruent to $\pm1$ modulo $2p$. The finite-field order is $2p$ at a private prime, as shown in the terminal-step proof. Thus the only possible common prime is $p$. If the product $Q_r(S)$ were square, all exponents in $Q_p(S)$ away from $p$ would be even. Consequently $Q_p(S)$ would itself be a square or $p$ times a square. Rotkiewicz's Theorem 5, applied with the coprime parameters $2(S-1),-1$ as in the terminal-prime note, excludes $p$ times a square, including for $p=3$. The remaining possibility gives squares at indices $p$ and $r$, contrary to Akhtari's bound. This holds for every odd integral seed $S>1$. Single-prime terminal steps and the initial fundamental index still require separate arguments.

The connector parameters and valuation formulas are explicit in the last-step proof. [Pell connector and its parameters](../round3/terminal-prime.md) · [Rotkiewicz, Theorem 5, printed p. 182](https://www.impan.pl/shop/en/publication/transaction/download/product/103738#page=11) · [Luca–Walsh, Theorem R1](https://www.impan.pl/shop/publication/transaction/download/product/83508#page=2)

Direct checks include prime powers, products of distinct primes and the actual square $Q_3(41)=81$. [Arithmetic controls](composite-check.json) · [Checker](check_composite.py)
