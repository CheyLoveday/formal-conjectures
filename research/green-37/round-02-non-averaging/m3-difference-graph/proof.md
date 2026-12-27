# Difference-graph restrictions do not improve sum–difference exponents

## Scope

This note closes one proposed route to Green 37; it does not solve the open problem. The selected-progression variables have an extra *difference-graph* property. We prove that this property alone gives exactly the usual sum–difference constants, not a stronger one. Thus it cannot improve the Katz–Tao exponent or produce transport constants tending to $1$.

Throughout, $R\subset\mathbb Q\cup\{\infty\}$ is finite, $s\in\mathbb Q\cup\{\infty\}$, and $s\notin R$. Put $\pi_r(x,y)=x+ry$ for finite $r$ and $\pi_\infty(x,y)=y$. Shannon entropy is $H$; logarithms may be taken in any fixed base.

## 1. The extra property of selected AP variables

Recall the Green–Ruzsa transport. For a finite slope set $R$ with $-1\notin R$, choose $Q,M$ and $K=2MQ$ as in the round-01 note. If $A\subset\mathbb Z$ contains a $K$-term AP of every difference $d\le N$, select one such AP $\{a_d+jd:0\le j<K\}$ for each $d$. With $D$ uniform on $\{1,\dots,N\}$, define

$$X=a_D+MQD,\qquad Y=a_D+(M+1)QD.$$

Then $X-Y=-QD$. Since $a_d$ is a deterministic selection, $D$ determines $(X,Y)$; conversely, $(X,Y)$ determines $D=-(X-Y)/Q$. Hence

$$\boxed{H(X,Y)=H(X-Y)=\log N.}\tag{1}$$

Equivalently, the support of $(X,Y)$ is a graph over its $\pi_{-1}$-projection. Also, for two slopes $r,t$ for which the matrix $\begin{pmatrix}1&r\\1&t\end{pmatrix}$ is invertible, $(\pi_r(X,Y),\pi_t(X,Y))$ determines $(X,Y)$.

The proposed mechanism was to prove a stronger sum–difference inequality under (1). The next section shows that this cannot change the exponent.

## 2. Fiber-section lemma

**Lemma 2.1 (fiber sections).** Let $E\subset\mathbb Q^2$ be finite and nonempty, and let $s$ be any slope. There is a subset $E_s\subset E$ with the following properties:

1. $\pi_s$ is injective on $E_s$;
2. $|E_s|=|\pi_s(E_s)|=|\pi_s(E)|$;
3. for every slope $r$, $|\pi_r(E_s)|\le|\pi_r(E)|$.

**Proof.** The nonempty sets $E\cap\pi_s^{-1}(z)$, as $z$ ranges over $\pi_s(E)$, partition $E$. Choose exactly one point from each part, and let $E_s$ be the set of chosen points. There is one point for each output value, proving (1) and (2). Property (3) is immediate from $\pi_r(E_s)\subset\pi_r(E)$. $\square$

No structure of $R$, arithmetic of $s$, or genericity of $E$ is needed.

## 3. Equality of the graph-restricted and unrestricted constants

Call a finitely supported $(X,Y)$ an *$s$-graph variable* if $\pi_s(X,Y)$ determines $(X,Y)$ almost surely. Define $SD_{\mathrm{graph}}(R;s)$ exactly as $SD(R;s)$, except that the infimum is taken only over $s$-graph variables. Thus the defining inequality is

$$H(\pi_s(X,Y))\le E\,\max_{r\in R}H(\pi_r(X,Y)).\tag{2}$$

**Theorem 3.1.** For every finite $R$ and every $s\notin R$,

$$\boxed{SD_{\mathrm{graph}}(R;s)=SD(R;s).}\tag{3}$$

**Proof.** The unrestricted inequality applies to graph variables, so $SD_{\mathrm{graph}}(R;s)\le SD(R;s)$.

For the reverse inequality, suppose (2) holds for all $s$-graph variables with exponent $E$. Let $E_0\subset\mathbb Q^2$ be finite and nonempty, and choose its fiber section $F:=(E_0)_s$ from Lemma 2.1. Let $(X,Y)$ be uniform on $F$. It is an $s$-graph variable, and

$$H(\pi_s(X,Y))=\log|\pi_s(F)|=\log|\pi_s(E_0)|.$$

For every $r\in R$, entropy is at most the logarithm of the support size, so

$$H(\pi_r(X,Y))\le\log|\pi_r(F)|\le\log|\pi_r(E_0)|.$$

Substitution into (2) gives

$$\log|\pi_s(E_0)|\le E\,\max_{r\in R}\log|\pi_r(E_0)|.$$

Equivalently,

$$|\pi_s(E_0)|\le \bigl(\max_{r\in R}|\pi_r(E_0)|\bigr)^E.\tag{4}$$

Since $E_0$ was arbitrary, (4) is the unrestricted projection-set formulation with exponent $E$. The standard equivalence between the projection-set and entropy formulations of $SD(R;s)$ therefore gives $SD(R;s)\le E$. Taking the infimum over admissible $E$ proves $SD(R;s)\le SD_{\mathrm{graph}}(R;s)$. $\square$

The entropy/projection-set equivalence used in the last paragraph is stated explicitly in Tao, *Sum–difference exponents for boundedly many slopes, and rational complexity*, arXiv:2511.15135, (1.1)–(1.2) and the sentence between them. The local primary text is `research/green-37/round-01-lower-transport/sources/tao-2511.15135.txt`, lines 32–62. The new deduction here is the fiber-section reduction, not that sourced equivalence.

### What does and does not follow

Equation (3) is an exact statement about the exponent. If a proposed proof uses only (1), or only support properties already implied by (1), then any exponent it obtains for selected AP variables is also available for arbitrary projection sets. In particular:

- It cannot improve the generic Katz–Tao constant $\alpha=1.675130870566\ldots$ without actually improving $SD(R;-1)$.
- A family of graph-only arguments giving transport constants $E_j$ yields the same family of unrestricted constants. Hence $E_j\to1$ would still be precisely the assertion $\inf_R SD(R;-1)=1$.
- Any successful AP-specific argument must use additional information not captured by the joint law of $(X,Y)$ at one selected scale—for example, genuine relations among several scales or among the unselected points of $A$.

This is an obstruction to a mechanism, not an impossibility theorem for arithmetic Kakeya.

## 4. Adverse control: a tempting $3/2$ bound is false even on graphs

The following formally plausible inequality is **false**:

$$H(X-Y)+H(X,Y)\le H(X)+H(Y)+H(X+Y).\tag{5}$$

If it were true, then under (1) it would imply $2\log N\le3\log|A|$ for slopes $\{0,1,\infty\}$. A finite counterexample already satisfies (1).

Take $(X,Y)$ uniform on

$$F=\{(1,1),(0,1),(1,0)\}.$$

Then $X-Y$ takes the three distinct values $0,-1,1$, so $F$ is a difference graph and

$$H(X,Y)=H(X-Y)=\log 3.$$

Each of $X$, $Y$, and $X+Y$ has one value of probability $1/3$ and another of probability $2/3$. Writing $h_2$ for binary entropy, all three therefore have entropy $h_2(1/3)$. The residual for (5), in bits, is

$$3h_2(1/3)-2\log_2 3=\log_2 3-2=-0.4150374992788438\ldots<0.$$

Thus the graph condition does not repair the failed submodularity step. `verify.py` recomputes this residual exactly with SymPy and checks the fiber-section identities on all subsets of a small grid.

## 5. Remaining obligation

The remaining obligation is unchanged: produce finite slope sets with $SD(R_j;-1)\to1$, or find an AP-cover argument using information beyond the one-scale difference graph. The present note neither improves $1/\alpha$ nor gives $E_k\to1$. It rules out claiming either advance solely from (1). The rejected tensor-averaging route is independent of this lemma and remains rejected; no endpoint $\eta=0$ or interchange of the $k,N$ limits is used here.
