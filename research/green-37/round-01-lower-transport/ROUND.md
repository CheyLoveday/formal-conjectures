# Green 37 — Round 01: lower-bound transport

## Outcome

**The proposed two-scale/tensor mechanism does not reduce the entropy loss.** It produces a weighted average of the scale exponents, never something smaller than the best exponent already available at one scale. The known Katz–Tao input consequently still gives limiting transport constant $\alpha=1.675130870566\ldots$, not $1$.

This is a precise obstruction to the handover's proposed mechanism, **not** a refutation of Green 37, arithmetic Kakeya, or every possible multiscale argument. The canonical conjecture remains open. No Lean file or acceptance status was changed.

The source check also corrects a quantifier in the preceding handover: Katz–Tao's definition of $SD(\alpha)$ carries an arbitrary $\eta>0$ loss. It does not directly provide one finite slope certificate at the endpoint $\alpha$.

## Bounded brief

| Field | Round choice |
| --- | --- |
| Target and owner | `Green37.green_37_lower_bound` in `FormalConjectures/GreensOpenProblems/37.lean`: find $c_k\to0$ such that, for each fixed $k>0$, $N^{1-c_k}\le C_km(N,k)$ eventually in $N$. The work here uses the equivalent finite integer-set formulation. |
| Starting evidence | Green–Ruzsa §2 (entropy/progression transport), Katz–Tao Definition 3.1 and §4 ($SD(\alpha)$), and Tao's 2025 normalization $SD(R;-1)$. The preceding handover supplied the upper construction and the missing lower-deficit diagnosis. |
| One question | Does allowing slope certificates to vary over tensor scales make $\log N\le E_k\log|A|+O_k(1)$ with $E_k=1+o_k(1)$, or does the loss remain bounded away from $1$? |
| Method and inputs | Reconstruct the random variables and progression-length threshold exactly; state the Katz–Tao consequence with its $\eta$ quantifier; calculate the exponent produced by two and then arbitrarily many tensor scales. |
| Checks and limits | Positive control: recover the known exponent tending to $1/\alpha$. Adverse controls: test the unjustified $\eta=0$ endpoint, unequal scale weights, and the claim that an average could beat its best component. Stop after proving or rejecting this inequality mechanism. No finite search, new Lean proof, or fixed-$N$ recurrence. |
| Possible outcomes | A valid $E_k\to1$ would supply the missing mathematical theorem and justify independent review before Lean work. A persistent gap would close only this route and leave Green 37 untouched. |

## 1. Exact entropy-to-progression transport

Let $R\subset\mathbb Q\cup\{\infty\}$ be finite, with $-1\notin R$, and suppose that for all finitely supported integer random variables $X,Y$,

$$
H(X-Y)\le E\max_{r\in R}H(X+rY),
\tag{1}
$$

where $X+\infty Y:=Y$. Then there is an explicit finite $K(R)$ such that, for every $k\ge K(R)$, every $N\ge1$, and every finite $A\subset\mathbb Z$ containing a $k$-term AP of every difference $1\le d\le N$,

$$
\log N\le E\log|A|.
\tag{2}
$$

### Construction of $K(R)$

For each finite $r\in R$, write

$$
t_r:=\frac{Qr}{1+r}.
$$

Choose $Q$ so that every $t_r$ is an integer: if $r=p/q$ in lowest terms, then $r/(1+r)=p/(p+q)$, and $p+q\ne0$ because $r\ne-1$. A common multiple of the finitely many denominators suffices. Then choose $M\ge2$ so large that $|t_r|<MQ$ for every finite $r\in R$. Put

$$
K(R):=2MQ.
$$

Monotonicity in $k$ means it suffices to prove (2) for $k=K(R)$: a $k$-term AP contains a $K(R)$-term AP when $k\ge K(R)$.

### Random variables

For each $d\in\{1,\dots,N\}$, select one progression

$$
\{a_d+jd:0\le j<K(R)\}\subset A.
$$

Choose $d$ uniformly and define

$$
X:=a_d+MQd,\qquad Y:=a_d+(M+1)Qd.
$$

Both are elements of $A$: the indices $MQ$ and $(M+1)Q$ lie in $\{0,\dots,2MQ-1\}$, using $M\ge2$ for the second. Also

$$
X-Y=-Qd,
$$

so $X-Y$ is uniform on $N$ values and $H(X-Y)=\log N$.

For finite $r\in R$,

$$
\begin{aligned}
X+rY
&=(1+r)a_d+\bigl(MQ+r(M+1)Q\bigr)d\\
&=(1+r)\left(a_d+\left(MQ+\frac{Qr}{1+r}\right)d\right)\\
&=(1+r)(a_d+(MQ+t_r)d).
\end{aligned}
$$

The condition $|t_r|<MQ$ gives $0\le MQ+t_r\le2MQ-1$, so $X+rY\in(1+r)A$. Since $1+r\ne0$,

$$
H(X+rY)\le\log|(1+r)A|=\log|A|.
$$

For $r=\infty$, directly $H(Y)\le\log|A|$. Substitution into (1) proves (2). Taking a minimum-size $A$ gives the same inequality with $|A|=m(N,k)$.

This is Green–Ruzsa's §2 argument with the denominator, endpoint, $\infty$-slope, and monotonicity checks made explicit.

## 2. Katz–Tao input: corrected quantifiers and a diagonal bound

Let $\alpha$ be the largest root of

$$
\alpha^3-4\alpha+2=0,
$$

so

$$
\alpha=1.675130870566646\ldots,\qquad
\frac1\alpha=0.596968283237315\ldots.
$$

Katz–Tao Definition 3.1 says that $SD(\alpha)$ means:

> for every $\eta>0$, there is a finite set $R_\eta$ of proper slopes for which $SD(R_\eta,\alpha+\eta)$ holds.

Their §4 proves this statement for the displayed $\alpha$. After the standard tensor sharpening of the implicit multiplicative constant and Green–Ruzsa's set-to-entropy conversion, (1) holds with $R=R_\eta$ and $E=\alpha+\eta$. The transport above therefore gives:

> **($\eta$-statement).** For every $\eta>0$ there is a finite $K_\eta$ such that, for all $k\ge K_\eta$ and all $N\ge1$,
> $$m(N,k)\ge N^{1/(\alpha+\eta)}.$$
> Here $K_\eta=2M_\eta Q_\eta$ depends on the selected finite slope set $R_\eta$.

The cited definition does **not** justify setting $\eta=0$ after selecting one fixed $R$, so the earlier handover's clean endpoint assertion “$m(N,k)\ge N^{1/\alpha}$ for all $k\ge k_0$” is stronger than the argument supplied there. Green–Ruzsa's prose that the best known $\varepsilon$ is approximately $0.67513$ does not remove the $\eta$ quantifier in Katz–Tao's definition.

A standard diagonal choice gives a convenient asymptotic formulation. Take $\eta_j=1/j$, choose $R_j,K_j$ as above, and replace the thresholds by a strictly increasing sequence $\kappa_j\ge K_j$. For $k\ge\kappa_1$, let

$$
j(k):=\max\{j:\kappa_j\le k\},\qquad \eta(k):=\frac1{j(k)}.
$$

Then, for all $N\ge1$ and all $k\ge\kappa_1$,

$$
\boxed{\log N\le(\alpha+\eta(k))\log m(N,k)}
\tag{3}
$$

or equivalently $m(N,k)\ge N^{1/(\alpha+\eta(k))}$. Since $j(k)\to\infty$,

$$
E_k:=\alpha+\eta(k)\longrightarrow\alpha,
\qquad
1-\frac1{E_k}\longrightarrow1-\frac1\alpha
=0.403031716762684\ldots.
$$

This is a valid strengthening of the fixed-$\eta$ packaging, but only by diagonalization; it is not a new projection theorem and supplies no effective rate without quantitative control of $R_j,K_j$. It also makes the remaining signed gap exact: the transport constant tends to $\alpha$, whereas Green 37 requires transport constants tending to $1$.

## 3. Two-scale and tensor calculation: the loss averages

Suppose scale $i$ supplies an entropy/transport inequality with exponent $E_i=1+\varepsilon_i$. On a product of $n$ scales, write $L_i$ for the logarithmic size budget assigned to scale $i$. The scale inequalities add to

$$
\sum_{i=1}^n\log N_i
\le \sum_{i=1}^n E_iL_i
= \left(\sum_{i=1}^nL_i\right)\bar E,
\qquad
\bar E:=\frac{\sum_iE_iL_i}{\sum_iL_i}.
\tag{4}
$$

For identical tensor coordinates $L_i=L$, the product object has logarithmic size $nL$ and (4) becomes

$$
\log\prod_{i=1}^nN_i\le\bar E\,(nL),
\qquad
\bar E=\frac1n\sum_{i=1}^nE_i
=1+\frac1n\sum_{i=1}^n\varepsilon_i.
\tag{5}
$$

Thus tensoring changes the *packaging* of the inequality but not its loss in the constant-certificate case: if every $E_i=E$, then $\bar E=E$. Allowing different slope sets at different scales gives only the weighted mean of their exponents.

Three adverse checks settle the proposed improvement mechanism:

1. **No improvement over one scale.** Always
   $$\min_iE_i\le\bar E\le\max_iE_i.$$
   Direct transport using a scale attaining $\min_iE_i$ is at least as strong as the averaged tensor conclusion.
2. **The Katz–Tao loss persists.** If $E_i=\alpha+\eta_i$, then
   $$\bar E=\alpha+\frac{\sum_i\eta_iL_i}{\sum_iL_i}\longrightarrow\alpha$$
   under the diagonal choice $\eta_i\to0$, not to $1$. The corresponding lower exponent tends only to $1/\alpha$.
3. **A vanishing average already assumes the conjectural input.** Sum-difference exponents satisfy $E_i\ge1$ (independent uniform variables on increasingly large intervals force this). If $\bar E\to1$, then for every $\delta>0$ some selected scale must eventually have $E_i\le1+\delta$; otherwise every weighted mean would be at least $1+\delta$. Hence a sequence of tensor averages tending to $1$ already contains finite slope certificates with exponents tending to $1$. That is precisely the entropy arithmetic-Kakeya assertion
   $$\inf_R SD(R;-1)=1,$$
   not a consequence obtained for free from tensoring.

The same calculation applies when scale sizes differ: unequal $L_i$ merely replace the arithmetic mean by a weighted mean. Tensor amplification can remove fixed multiplicative constants by taking roots; it does not make the exponent itself telescope.

### Scope of the obstruction

This rejects the proposed “reuse projection inequalities at several scales and telescope their losses” mechanism. It does not rule out a genuinely new cross-scale identity involving conditional entropies or selected-progression structure. Such an argument would have to exhibit an actual cancellation that is not the weighted average in (4), and its final $E_k\to1$ would still amount to proving the open arithmetic-Kakeya entropy assertion.

As an additional adverse control, Tao's 2025 Theorem 1.3 shows that for a **fixed number of slopes**, increasingly complicated rational output slopes drive $SD(R;s)$ toward $2$, with quantitative upper and lower bounds governed by rational complexity. That theorem does not cover every sequence of growing slope sets and is not used as an impossibility proof here. It does show why slope count alone cannot be assumed to give $E\to1$.

## Decision after new evidence

| New result and scope | Effect on the original claim | Next move |
| --- | --- | --- |
| Exact transport lemma (2) and diagonal bound (3) are proved from the cited entropy inputs. | Recovers only $E_k\to\alpha$ and lower exponents tending to $1/\alpha$; corrects the unsupported endpoint wording in the old handover. | Retain (2)–(3) as the control statement. |
| Tensor losses satisfy the weighted-average identity (4), and $\bar E\ge\min_iE_i$. | The proposed two-scale/tensor route cannot supply the required $E_k\to1$. Green 37 remains entirely open. | Do not start Lean work on this route. A new round needs a non-averaging mathematical mechanism or a direct proof of $\inf_RSD(R;-1)=1$. |

## Verification and boundaries

- Read directly: Green–Ruzsa §2; Katz–Tao Definition 3.1 and §4; Tao §1.1 and Theorem 1.3. Local source copies are under `sources/`.
- Reconstructed the transport algebra, the $K=2MQ$ threshold, both AP endpoints, finite and infinite slopes, and the diagonal quantifier order.
- Recomputed $\alpha$, $1/\alpha$, $\alpha-1$, and $1-1/\alpha$ with SymPy; see `verification.txt`.
- Current upstream `main` was fetched and still has `sorry` for `green_37_lower_bound`; see `sources/upstream-main-37.lean` and `verification.txt`.
- The local canonical file remains byte-identical at SHA-256 `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f`.
- **No independent mathematical reviewer was used.** This note has a same-agent audit only. The handover's Ultramath-off instruction remains in force.
- **No Lean build was run**, because the mathematical gate did not produce a strengthened theorem worth transporting. No repository-wide tests were run.
- No canonical edit, commit, push, PR, release, or acceptance-status change was made.

## First remaining obligation

Produce a genuinely new lower-bound mechanism. In the entropy formulation, the precise missing theorem is a family of finite slope sets $R_j$ with $SD(R_j;-1)\to1$; a structural AP-cover argument would need to imply the same vanishing-deficit lower bound. Repeating or varying the known certificates over tensor scales does not meet this obligation.
