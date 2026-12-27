# Green 37: a transported strict improvement below the Katz–Tao exponent

## Status and scope

This is a **partial result, not a proof or refutation of Green 37**.

A full, unrefereed post-2025 proof by Cinna Davis [1] asserts that the unrestricted finite-slope arithmetic-Kakeya exponent is strictly below the Katz–Tao cubic root. I read the complete proof and its supplement, checked the cut, entropy-recovery, fiber-lifting and interpolation steps, and transport its qualitative conclusion to fixed-length integer AP covers. The complete sourced proof is preserved in `sources/strict.md`; the quantitative supplement is `sources/gap.md`.

My new deduction is the explicit entropy/AP transport below, including the constant-removal and quantifier details. It gives, for some unspecified finite slope set and some **fixed** $\beta<\alpha$,
$$m(N,k)\ge N^{1/\beta}\qquad(N\ge1,\ k\ge K),$$
where $K$ is finite and slope-dependent. This strictly improves the lower exponent $1/\alpha$ for sufficiently large fixed $k$. It does **not** give $\beta_j\to1$, does not give $c_k\to0$, and supplies no effective bound on $K$.

The source has no external refereeing or Lean verification. This report is a mathematical audit, not a formal verification. I use only its qualitative claim $\exists\,\beta<\alpha$, not its much more delicate numerical claim $\beta=\alpha-10^{-24000}$.

Throughout,
$$\alpha=1.675130870566646\ldots,\qquad \alpha^3-4\alpha+2=0.$$

## 1. Exact sourced graph theorem

For a line $g=(a,d)$ in a rational vector space, write $P_t(g)=a+td$ and $d(g)=d$. A *graph* is a finite nonempty family of lines with distinct directions. The qualitative theorem proved in [1, Sections 1–5] has the following consequence, adequate for all deductions here.

**Theorem S (Davis, 2026, unrefereed).** There are a real $\beta<\alpha$, a finite $T\subset\mathbb Q$, and a constant $C_T$ such that every graph $G$ satisfies
$$|G|\le C_T\Bigl(\max_{t\in T}|P_t(G)|\Bigr)^\beta. \tag{S}$$
Equivalently, for every finite family $F$ of lines, with repeated directions allowed,
$$|d(F)|\le C_T\Bigl(\max_{t\in T}|P_t(F)|\Bigr)^\beta. \tag{S'}$$
Indeed, keep one line per direction; the left side is unchanged and its projection images are subsets of those of $F$.

The source states (S) with $C_T=1$. That stronger packaging is unnecessary below. Simple tensoring alone does not remove a multiplicative constant exactly: it changes $C$ to $C^{1/n}$. My use of the $O_T(1)$ version avoids that assertion. Katz–Tao separately note a nontrivial sharpening of their implicit constants [3, Definition 3.1 and remark].

The source supplement [2] proposes the explicit gap $10^{-24000}$. No part of the AP consequence below depends on that numerical value.

## 2. Graph-to-entropy conversion (checked deduction)

Define $X+\infty Y:=Y$. From (S), put
$$R=\{(1-t)/t:t\in T,\ t\ne0\}\cup\{\infty:0\in T\}.$$
Thus $R$ is finite and $-1\notin R$.

**Lemma 1.** If (S') holds with exponent $\beta$, then for all finitely supported integer random variables $X,Y$, with arbitrary joint law,
$$H(X-Y)\le\beta\max_{r\in R}H(X+rY). \tag{1}$$

**Proof.** Let $\mu$ be the joint law of $(X,Y)$. Choose joint empirical types $\mu_n$, supported on the same finite subset of $\mathbb Z^2$, such that $n\mu_n(x,y)$ is an integer and $\mu_n\to\mu$. Let $S_n$ be the set of $n$-words of pairs having exact type $\mu_n$. Identify a word with a line in $\mathbb Q^n$ by
$$g=((y_i)_{i=1}^n,(x_i-y_i)_{i=1}^n),$$
and let $F_n$ be the resulting finite family of lines.

The direction law is the exact pushforward type $\nu_n$ of $X-Y$ under $\mu_n$. Every word with type $\nu_n$ occurs as a direction: permute the coordinates of one fixed word in $S_n$. Consequently $d(F_n)$ is the full $\nu_n$-type class and
$$\log|d(F_n)|=nH(\nu_n)+O(\log n). \tag{2}$$

For each fixed $t\in T$, all words in $S_n$ have the same output letter counts under $p_t(x,y)=tx+(1-t)y$: the count of an output value is the sum of the fixed joint-type counts of its preimages. Hence $P_t(F_n)$ lies in one output type class, whose law $\nu_{n,t}$ is the pushforward of $\mu_n$ under $p_t$. Therefore
$$\log|P_t(F_n)|\le nH(\nu_{n,t})+O(\log n). \tag{3}$$
The implicit errors in (2)–(3) depend only on the fixed supports, not on $n$.

Apply (S'), take logarithms, divide by $n$, and let $n\to\infty$. The constant $C_T$ and all $O(\log n)$ terms disappear. Continuity of entropy on the fixed finite support gives
$$H(X-Y)\le\beta\max_{t\in T}H(tX+(1-t)Y). \tag{4}$$
For $t\ne0$, division by the nonzero scalar $t$ preserves entropy and
$$tX+(1-t)Y=t\bigl(X+((1-t)/t)Y\bigr).$$
For $t=0$ the entropy is $H(Y)$. This proves (1). $\square$

**Endpoint control.** No endpoint inequality at an unproved exponent is inserted in this argument. The exponent $\beta$ and finite set $T$ are fixed before the type limit, and the multiplicative graph constant vanishes only as $n^{-1}\log C_T\to0$.

## 3. Fixed-$k$ AP-cover transport (checked deduction)

**Lemma 2.** Suppose a finite $R\subset\mathbb Q\cup\{\infty\}$, $-1\notin R$, satisfies (1). For each finite $r\in R$, write
$$\tau_r=\frac{Qr}{1+r},$$
where $Q$ is a positive integer chosen so that every $\tau_r$ is an integer. Choose an integer $M\ge2$ with $|\tau_r|<MQ$ for every finite $r$, and put $K=2MQ$. Then every finite $A\subset\mathbb Z$ containing a $k$-AP of every difference $1,\dots,N$, with $k\ge K$, satisfies
$$\log N\le\beta\log|A|. \tag{5}$$

**Proof.** By monotonicity in $k$, take $k=K$ and select $\{a_d+jd:0\le j<K\}\subset A$ for each $d$. With $D$ uniform on $\{1,\dots,N\}$, define
$$X=a_D+MQD,\qquad Y=a_D+(M+1)QD.$$
Both indices lie in $\{0,\dots,K-1\}$, so $X,Y\in A$. Also $X-Y=-QD$, hence $H(X-Y)=\log N$.

For finite $r\in R$,
$$X+rY=(1+r)\left(a_D+(MQ+\tau_r)D\right).$$
The index $MQ+\tau_r$ is an integer in $\{0,\dots,K-1\}$. Thus $X+rY$ takes values in $(1+r)A$, and $1+r\ne0$, so $H(X+rY)\le\log|A|$. For $r=\infty$, $H(Y)\le\log|A|$. Substitution into (1) proves (5). $\square$

Combining Theorem S and Lemmas 1–2 gives the claimed consequence.

**Corollary.** There exist $\beta<\alpha$, a finite slope set $R$, and a finite explicit-in-principle $K=K(R)$ such that
$$\boxed{m(N,k)\ge N^{1/\beta}\quad\text{for every }N\ge1\text{ and every fixed }k\ge K.} \tag{6}$$
In particular $1/\beta>1/\alpha=0.596968283237315\ldots$.

No multiplicative loss remains in (6): the graph constant was removed in Lemma 1 before the AP transport.

## 4. Why the sourced mechanism is not the rejected averaging route

The proof in [1] does not add inequalities at different tensor scales. Its structure is as follows.

1. Assume the infimum $h$ is at least $\alpha$ and take an extremal graph sequence. For every $\gamma>h$, a fixed finite witness is used; limits $\gamma\downarrow h$ are taken only after graph-sequence limits.
2. Three lines $A,B,C$ meet at two parameters. Two exact conditional-entropy cuts give, with $q=2-\rho$,
   $$h-\rho+o(1)\le y\le h-\frac{h^3-4h+2}{(h-1)^2}
   -\frac{h^2}{(h-1)^2}\rho+o(1).$$
   This first forces $h=\alpha$, then $\rho=0$, $q=2$, and $y=h$. This is saturation of one entropy inequality, not a weighted mean of scale exponents.
3. Near equality produces a dense direction/projection relation with many simultaneously small restricted sums. A popular-shift argument, a four-walk BSG count, and Petridis growth turn these into ordinary sumset bounds on full-exponent subgraphs.
4. Conditioning on a mixed output and taking Cartesian typical fibers produces a smaller extremal graph. Lifting back through all original fibers preserves the outer projection caps. Six repetitions yield one extremal graph and six distinct parameters $t_i$ with
   $$\left|\sum_{j=0}^4t_i^jP_{t_i}(G)\right|\le M^{2h-2+o(1)}.$$
5. For five arbitrary lines $g_j=(a_j,d_j)\in G$, the polynomial
   $$f(z)=\sum_{j=0}^4z^j(a_j+zd_j)$$
   has degree at most five. Its six evaluations determine it. The degree-five coefficient is $d_4$, which determines $g_4$ by direction uniqueness; subtract and repeat. Hence the evaluation map on $G^5$ is injective and
   $$5h\le6(2h-2).$$
   At $h=\alpha$ this is impossible because $\alpha<12/7$.

Cartesian powers are used for typicality and fiber lifting, while the exponent stays $h$. The decisive contradiction comes from information recovery and interpolation, with no quantity resembling $\sum_iE_iL_i/\sum_iL_i$.

## 5. Remaining obligation and adverse controls

* **Full Green 37 remains open here.** Let $h$ be the infimum of finite-slope exponents. The sourced argument asserts $h<\alpha$; Green 37 requires $h=1$ and a family of certificates approaching it. No certificate with exponent $1$ is claimed—indeed $\beta$ may be extremely close to $\alpha>1$.
* **Quantifier order.** Equation (6) fixes $R$ and $K$ first, then lets $N\to\infty$ with $k$ fixed. It therefore addresses the required order for the large-$k$ regime it covers. It says nothing new about $k<K$.
* **No diagonalization to one.** Reusing the same certificate at tensor scales leaves exponent $\beta$, exactly as in the rejected averaging control. A sequence $\beta_j\to1$ would require a new family of source arguments, not a limit inside one fixed certificate.
* **Numerical supplement.** `sources/gap_check.py` passed, but it checks polynomial identities and budgets, not the entropy/combinatorial proof. I do not rely on its explicit numerical gap.
* **Literature status.** The qualitative proof is complete enough to audit and is included locally, but remains an unrefereed source. Any use as an established theorem should carry that qualification until independently refereed or formalized.

The next mathematical obligation is therefore precise: extend the saturation/interpolation mechanism away from the cubic endpoint to produce certificates with exponents tending to $1$, or find a countermodel preventing such extension. Merely iterating the present result or averaging it over scales cannot meet that obligation.

## Sources

[1] Cinna Davis, “A strict improvement in the finite-slope sum-difference problem,” 11 December 2026, full proof: <https://github.com/1337isnot1337/solved-conjectures/blob/77db719ac21bf1eb4dfcf9634c3c79864dc99934/results/arithmetic-kakeya/strict.md>. Local copy: `sources/strict.md`.

[2] Cinna Davis, “An explicit, very small gap in the sum-difference exponent,” same repository and date. Local copy: `sources/gap.md`.

[3] N. H. Katz and T. Tao, “New bounds for Kakeya problems,” Definition 3.1 and Section 4, arXiv:math/0102135. Local source copy is in the round's shared source directory; no shared file was modified.

[4] B. Green and I. Z. Ruzsa, “On the arithmetic Kakeya conjecture of Katz and Tao,” Section 2, arXiv:1712.02108. Lemma 2 reconstructs its transport with the slope-height threshold made explicit.
