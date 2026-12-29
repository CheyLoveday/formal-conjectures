# Global projection defect and exclusion of bounded product adversaries

## Status and exact outcome

I did **not** prove the uniform joint cap and did **not** construct a full-premise adverse sequence. The result here is a rigorous exclusion of a previously available construction regime, together with an exact finite-slope inequality on direction-unique rational graphs.

For a finite graph $G$ with distinct directions, define its total logarithmic projection defect by

$$\mathcal B(G)=\sum_{t\in\mathbb Q}\log\frac{|G|}{|P_t(G)|}.$$

The sum is finite (Lemma 1). It is additive under Cartesian products. Every P1-extremal sequence at exponent $h>1$ must satisfy

$$\boxed{\frac{\mathcal B(G_n)}{\log|G_n|}\longrightarrow\infty.}$$

Consequently, no such sequence can lie in a class on which $\mathcal B(G)/\log|G|$ is uniformly bounded. In particular, **full Cartesian products of uniformly bounded-size factors cannot be extremal at any $h>1$**. Arbitrary restrictions of products whose factors have one common finite collision-slope roster are excluded as well. This narrows any rational product lift of the current countermodels to a genuinely high-defect, varying-geometry regime.

This uses only Davis's P1 outer-extremality premise. It does not use or replace the genuine sampled chain, does not supply the missing $1/30$, and does not prove Green 37.

## 1. Source population and definitions

Work over any rational vector space, with $P_t(a,d)=a+td$ and pairwise distinct directions $d$ on $G$. Put $N=|G|$ and

$$D_t(G)=\log\frac N{|P_t(G)|}\ge0.$$

Only rational finite slopes enter $\mathcal B$; the direction projection at infinity is injective by assumption and would add zero. Logarithms may have any fixed base, since all conclusions involving $\mathcal B/\log N$ are base-independent.

The quantity $D_t$ is a **cardinality projection defect**, not a posterior collision probability or a conventional collision exponent. No inference about the genuine output posterior is made from it.

For $T\ge1$, let $\mathcal R_T=\{t\in\mathbb Q:\operatorname{ht}(t)\le T\}$. This is a finite set and $|\mathcal R_T|\to\infty$ as $T\to\infty$.

## 2. Finiteness and an exact finite-slope inequality

**Lemma 1 (finite collision roster).** At most $\binom N2$ rational slopes have $D_t(G)>0$. Hence $\mathcal B(G)$ is a finite nonnegative sum and

$$0\le \mathcal B(G)\le \binom N2\log N.$$

*Proof.* If $D_t>0$, choose two distinct lines $g=(a,d)$ and $g'=(a',d')$ with $P_t(g)=P_t(g')$. Their directions differ. Equality at another slope $t'$ would give

$$(t-t')(d-d')=0,$$

so $t=t'$. Thus a chosen unordered pair witnesses at most one noninjective slope. Choosing one such pair for each slope proves the cardinality bound. At every such slope $1\le |P_t(G)|\le N$, so $0\le D_t\le\log N$. $\square$

**Theorem 1 (exact roster inequality).** For every nonempty finite $\Lambda\subset\mathbb Q$, with $L=|\Lambda|$,

$$\boxed{\max_{t\in\Lambda}|P_t(G)|\ge N\exp\!\left(-\frac{\mathcal B(G)}L\right).}$$

Equivalently,

$$\left(\frac{N}{\max_{t\in\Lambda}|P_t(G)|}\right)^L
\le \prod_{t\in\mathbb Q}\frac N{|P_t(G)|},$$

which is an exact rational inequality.

*Proof.* The minimum of $D_t$ over $\Lambda$ is at most the average, hence at most $\mathcal B(G)/L$. If $t_*$ attains both the minimum defect and the maximum projection size, the first display follows. The second display is obtained by exponentiating, and its right side has only finitely many factors different from $1$. $\square$

**Corollary 1 (bounded-defect class has finite-slope exponents tending to $1$).** Fix $b\ge0$ and let $\mathcal C_b$ be the class of direction-unique rational graphs satisfying $\mathcal B(G)\le b\log|G|$. For every $G\in\mathcal C_b$ and every finite slope set $\Lambda$ of size $L>b$,

$$\boxed{|G|\le \left(\max_{t\in\Lambda}|P_t(G)|\right)^{L/(L-b)}.}$$

This is exact, with no implicit constant. In particular, the restricted class $\mathcal C_b$ satisfies the finite-slope sum-difference bound with exponent $L/(L-b)$, which tends to $1$ as $L\to\infty$. For the alternative SD route, $L>3b$ already gives exponent below $3/2$ on $\mathcal C_b$. This is **not** an assertion of $SD(1)$, or of a uniform $\beta<3/2$, for all graphs: $\mathcal B(G)/\log|G|$ may be unbounded across the whole graph population, and exactly that unbounded sector remains.

## 3. Cartesian products and common-roster restrictions

**Lemma 2 (product additivity).** If $G=\prod_{i=1}^mG_i$ is the Cartesian product of direction-unique graphs in the direct-sum rational vector space, then $G$ is direction unique,

$$|P_t(G)|=\prod_i|P_t(G_i)|,\qquad
D_t(G)=\sum_iD_t(G_i),\qquad
\boxed{\mathcal B(G)=\sum_i\mathcal B(G_i).}$$

*Proof.* Projection is coordinatewise. A product direction is zero exactly when every component is zero, so direction uniqueness follows from the factors. Cardinalities multiply. The defect identity follows by addition of logarithms, and Lemma 1 permits summation over $t$ term by term because all terms are nonnegative and each factor has a finite collision roster. $\square$

It follows that $\mathcal C_b$ is closed under all finite Cartesian products: if every factor belongs to $\mathcal C_b$, then

$$\mathcal B\!\left(\prod_iG_i\right)
\le b\sum_i\log|G_i|=b\log\left|\prod_iG_i\right|.$$

In particular, taking a Cartesian power $G^k$ leaves the normalized defect exactly invariant:

$$\frac{\mathcal B(G^k)}{\log|G^k|}=\frac{\mathcal B(G)}{\log|G|}.$$

Thus powering can amplify a fixed finite-slope example, but it cannot repair a bounded normalized defect. In the diagonal construction of extremal sequences, the changing base graphs themselves must have normalized defects tending to infinity if $h>1$.

**Theorem 2 (bounded-product exclusion).** Fix $b\ge0$. No P1-extremal sequence at any exponent $h>1$ can consist of finite Cartesian products of factors in $\mathcal C_b$. In particular, this excludes full products of factors whose sizes are uniformly at most $N_*$, with the explicit choice

$$b=\binom{N_*}2.$$

*Proof of the size bound.* For a factor of size $N_i\le N_*$, Lemma 1 gives

$$\mathcal B(G_i)\le \binom{N_i}2\log N_i
\le \binom{N_*}2\log N_i.$$

Product closure and the P1-divergence theorem in Section 4 finish the proof. $\square$

There is also a stronger statement for a special class of **arbitrary restrictions**.

**Theorem 3 (common-roster restricted products).** For each $n$, let $H_n$ be an arbitrary nonempty subset of a finite product $\prod_iG_{n,i}$. Suppose there is one finite set $\mathcal F_*\subset\mathbb Q$, independent of $n$, containing every noninjective slope of every factor. Then $(H_n)$ cannot be P1-extremal at any $h>1$, even when the forbidden sets $F_n$ in P1 vary, provided $|F_n|$ remains bounded.

*Proof.* Outside $\mathcal F_*$, every factor projection is injective, so the product projection and its restriction to $H_n$ are injective. Thus $|P_t(H_n)|=|H_n|$. Choose a fixed finite $\Lambda\subset\mathbb Q\setminus\mathcal F_*$ with more elements than the uniform bound on $|F_n|$. For all sufficiently large $n$, every $t\in\Lambda$ has height at most $T_n$, and some $t_n\in\Lambda$ lies outside $F_n$. P1 therefore gives

$$|H_n|=|P_{t_n}(H_n)|\le M_n^{1+o(1)},$$

whereas $|H_n|=M_n^{h+o(1)}$. Taking logarithms forces $h\le1$. $\square$

Theorem 2 concerns **full** products with bounded normalized defect. Theorem 3 concerns restrictions only with a common finite collision roster. Arbitrary moving restrictions of bounded factors are not claimed to be covered by either theorem.

## 4. Necessary divergence under the exact P1 premise

**Theorem 4 (P1 forces unbounded normalized total defect).** Let $(G_n)$ satisfy Davis's outer-extremality premise at a fixed $h>1$:

$$|G_n|=M_n^{h+o(1)},\qquad
|P_t(G_n)|\le M_n^{1+o(1)}
\quad(t\in\mathcal R_{T_n}\setminus F_n),$$

where $M_n,T_n\to\infty$, $|F_n|\le J<\infty$, and the errors are uniform over the displayed moving slope roster. Put $\kappa=1-1/h>0$. Then

$$\boxed{\frac{\mathcal B(G_n)}{\log|G_n|}\longrightarrow\infty.}$$

More precisely, for every fixed integer $L>0$,

$$\liminf_{n\to\infty}\frac{\mathcal B(G_n)}{\log|G_n|}\ge L\kappa.$$

*Proof.* For every available $t$ there is a uniform sequence $\epsilon_n\to0$ such that

$$\begin{aligned}
D_t(G_n)
&=\log|G_n|-\log|P_t(G_n)|\\
&\ge (h-1-\epsilon_n)\log M_n
=(\kappa-o(1))\log|G_n|.
\end{aligned}$$

The second equality uses $|G_n|=M_n^{h+o(1)}$ and $h>1$. Now fix $L$ and choose a fixed finite $\Lambda\subset\mathbb Q$ of size $L+J$. For all sufficiently large $n$, $\Lambda\subset\mathcal R_{T_n}$ and at least $L$ elements of $\Lambda$ are available. Summing their nonnegative defects and using uniformity gives

$$\frac{\mathcal B(G_n)}{\log|G_n|}\ge L(\kappa-o(1)).$$

Taking the liminf proves the fixed-$L$ statement. Since $L$ is arbitrary, the ratio tends to infinity. $\square$

No rate in $T_n$ is asserted: multiplying a uniform $o(1)$ by the full growing roster would require an additional $|\mathcal R_{T_n}|o(1)$ budget. At $h=5/3$, $\kappa=2/5$, so the exact fixed-roster conclusion is $\liminf\mathcal B(G_n)/\log|G_n|\ge2L/5$ for every fixed $L$.

For an explicit finite-slope consequence, take products of factors of size at most $3$. Then $b=3$, and every slope set $\Lambda$ of size $8$ gives, on every such finite product,

$$|G|\le \left(\max_{t\in\Lambda}|P_t(G)|\right)^{8/5}.$$

Here $8/5<5/3$. This is incompatible with P1 extremality at $h=5/3$: take any fixed roster of more than $8+J$ slopes; for all large $n$ it contains an available eight-element subset, to which the exact exponent applies. More generally, the condition $L>b/\kappa$ is exactly equivalent to $L/(L-b)<h$.

## 5. Separation of the current adverse models and the remaining obligation

The exact $\mathbb F_2^{18}$ two-base law has no geometric graph, so $\mathcal B$ is not defined on it; this note does not assign it a fictitious value. The nonlinear finite-field graph has $N=p^5$, projection sizes $p^3,p^3,p^4$ at $0,1,2$, and injective projections at all other slopes. Its finite-field analogue therefore has

$$\mathcal B=(2+2+1)\log p=\log N,\qquad \mathcal B/\log N=1.$$

This is an exact structural diagnostic only, not a rational realization. It shows why bounded-defect product lifts cannot repair the failed outer premise: Theorems 2--4 force any successful rational $h>1$ reconstruction to leave the bounded-defect sector rather than merely tensor a fixed model.

The sharper remaining adverse obligation is therefore:

> Construct a direction-unique **rational** sequence with $\mathcal B(G_n)/\log|G_n|\to\infty$, P1 at $h\ge3/2$, the genuine maximizing sampled chain and all of Sat($h$), while also realizing the old-cap profile (at $h=5/3$: $x_r>29/30+o(1)$, $z_r>22/15+o(1)$, and $K_r<1/30+o(1)$); or prove the required joint cap in this remaining high-defect regime.

The first missing implication is consequently

$$\text{divergent normalized defect}+\mathrm{Sat}(h)+\text{genuine legal chain}
\quad\Longrightarrow\quad
H(Z_r,W_r)/\log M\le h+(2h-2)/h+o(1),$$

uniformly on Davis's available smaller-height roster, or an exact adverse construction in that same regime. The defect theorem alone supplies no reverse-entropy, maximum-atom, same-$J$, or cross-$U$ estimate.

## 6. Premise and non-closure audit

**Dependency leaves.** Lemma 1 uses only direction uniqueness and two-projection recovery. Theorem 1 uses nonnegative averaging. Lemma 2 uses coordinatewise projection and finite products. Theorem 4 additionally uses exactly P1, its bounded varying forbidden sets, $T_n\to\infty$, and uniform errors. No other campaign theorem is a dependency.

* **Outer caps / moving heights:** used exactly through P1 in Theorem 4, with bounded varying forbidden sets and uniform errors retained. Divergence is proved on fixed finite rosters; no unproved growing-roster error product is used.
* **Moving $q$-maximality and Sat($h$):** not needed for the exclusion theorem and not silently strengthened. They remain in the residual obligation.
* **Genuine chain, legal middle support, posterior and same-$J$ weights:** untouched by the graph theorem. No replacement chain or conditional graph is introduced.
* **Collision polarity:** the defect is $\log(N/|P_t|)$, not a collision exponent. No unweighted two-walk collision budget is substituted for output-weighted posterior control.
* **Recoveries and guards:** the only recovery used is that two distinct projections determine a line. No $r=u$ collision assertion, entropy identity, output-only posterior argument, or shift is used.
* **Scope:** bounded-defect and specified product adversaries are excluded. High-defect nonproduct or moving-restriction constructions remain open. No uniform cap, Davis transport, Green–Ruzsa transport, fixed-$k$ exponent claim, or Green-37 closure is asserted.

## 7. Executed checks

`global_defect_checks.py` uses only Python integer and `Fraction` arithmetic. It exhaustively constructs finite scalar and two-coordinate rational graphs, enumerates every pair-witnessed collision slope, verifies projection sizes and generic-slope injectivity, checks the exact rational form of Theorem 1 for many rosters, verifies product additivity directly and by explicit product enumeration, and checks the $h=5/3$ constants above. It also checks the common-roster restriction mechanism and preserves the moving-restriction scope boundary rather than claiming additivity for arbitrary subsets.

Run from this member directory:

```bash
python3 -B global_defect_checks.py > global_defect_checks.out 2> global_defect_checks.err
```

The expected final pass line is `ALL EXACT GLOBAL-DEFECT CONTROLS PASS`. These are finite controls for universal algebraic proofs, not asymptotic saturation evidence and not a cap computation.
