# Independent audit: graph inequality to Green--Ruzsa transport

Scope: direction d8. This note was derived from pinned `strict.md` and the primary Katz--Tao and Green--Ruzsa sources before consulting the prior strict-improvement report. It audits the interface, not Davis's internal Sections 1--5.

Pinned source: `strict.md`, 23,669 bytes, local SHA-256 `b377f4fc27d2a375cc39a17a09a5847b213f19841fd6cd4392dd1d93761a3f0c`. Relevant source lines are cited below. Source keys: `strict.md` means `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`; Katz--Tao line numbers refer to `research/green-37/round-01-lower-transport/sources/katz-tao-math0102135.txt`; Green--Ruzsa line numbers refer to `.ultramath/smxxk2pb9/m6/sources/green-ruzsa-1712.02108.txt`; pinned Lean lines refer to `research/green-37/round-01-lower-transport/sources/upstream-main-37.lean`.

## External inputs and local claims

* **E1 (the sole new unverified premise).** There are $\beta<\alpha$, finite $R\subset\mathbb Q$, and $0<C_R<\infty$ such that, for every finite nonempty graph $G$ of lines with distinct directions in every rational vector space,
  $$|G|\le C_R\bigl(\max_{t\in R}|P_t(G)|\bigr)^\beta.$$
  This is the target formulation. `strict.md` lines 9--16 state the $C_R=1$ version and its one-line-per-direction consequence. No internal step of Davis's proof is certified here.
* **E2 (standard finite type calculation).** Multinomial type classes have log-cardinality $nH+o(n)$, and finite-support entropy is continuous under approximation of the probability masses. This is also the method in Green--Ruzsa lines 396--432.
* **E3 (problem definition).** Green--Ruzsa lines 50--55 define $F_k(N)$ using a $k$-AP for every $d=1,\dots,N$; the pinned Lean source lines 48--54 and 95--103 identify the same $m(N,k)$ and the actual open fixed-$k$ assertion.
* **E4 (old comparison only).** Katz--Tao Definition 3.1, local text lines 136--145, defines $SD(\alpha)$ with an $\varepsilon>0$ quantifier; lines 319--325 state the iteration yielding $SD(\alpha)$. This does not by itself give one fixed finite certificate at exponent exactly $\alpha$.

Claim IDs below are interface claims, conditional on E1 where indicated.

## R1: arbitrary-family/direction form of E1 (verified)

For an arbitrary finite family $F$ of lines, let $d(F)$ be its direction set. Select one line per direction to obtain a graph $G\subset F$ with $|G|=|d(F)|$. Restriction cannot increase any projection cardinality. Hence
$$|d(F)|\le C_R\bigl(\max_{t\in R}|P_t(F)|\bigr)^\beta. \tag{D}$$
This is exactly the operation asserted in `strict.md` line 16; no extra premise is needed.

Coordinates: for integer random variables $X,Y$, use the line $g=(Y,X-Y)$, so $P_t(g)=tX+(1-t)Y$ and its direction is $X-Y$. This agrees with `strict.md` line 18. The sum-difference target is the direction projection, not an additional finite slope.

## R2: constant-free entropy inequality (verified, conditional on E1)

For every finitely supported integer random pair $(X,Y)$,
$$H(X-Y)\le \beta\max_{t\in R}H\bigl(tX+(1-t)Y\bigr). \tag{E}$$

Proof. First suppose all joint probabilities are rational. For a sufficiently divisible $n$, let $\mathcal F_n$ be the family of $n$-words of lines $(y_i,x_i-y_i)$ having the joint empirical type of $(Y,X-Y)$. Its distinct direction words are exactly the type class of $X-Y$, so
$$\log |d(\mathcal F_n)|=nH(X-Y)+o(n).$$
For each fixed $t$, $P_t(\mathcal F_n)$ lies in the type class of $tX+(1-t)Y$, hence
$$\log |P_t(\mathcal F_n)|\le nH(tX+(1-t)Y)+o(n).$$
Apply (D) in dimension $n$, take logarithms, divide by $n$, and let $n\to\infty$. The graph constant contributes only $(\log C_R)/n\to0$. Since $R$ and $\beta$ were fixed before this limit, there is no exponent endpoint interchange. Continuity on the fixed finite support extends (E) to irrational probability masses.

**Load-bearing point:** applying (D) directly to one progression graph would leave the factor $C_R^{1/\beta}$. The type limit is what proves the exact constant-one lower bound below.

## R3: explicit finite AP transport (verified, conditional on E1)

Enumerate $R=\{t_1,\dots,t_J\}$. Choose a positive integer $Q$ such that $Qt\in\mathbb Z$ for every $t\in R$ (for example, the lcm of their denominators). Choose an integer
$$M\ge2,\qquad M>\max_{t\in R}|1-t|,$$
and put
$$K(R):=2MQ.$$
This is finite and computable once an actual $R$ is supplied.

Fix $N\ge1$ and a finite $A\subset\mathbb Z$ containing a $K(R)$-term AP of difference $d$ for every $d=1,\dots,N$. Choose one such AP $\{a_d+jd:0\le j<K(R)\}$ for each $d$, and sample $d$ uniformly. Define
$$X=a_d+MQd,\qquad Y=a_d+(M+1)Qd.$$
Then $X-Y=-Qd$, so $H(X-Y)=\log N$. For each $t\in R$,
$$tX+(1-t)Y=a_d+j_td,\qquad j_t=Q(M+1-t)\in\mathbb Z.$$
Moreover $j_t-MQ=Q(1-t)$ and $|j_t-MQ|<MQ$, so
$$0<j_t<2MQ=K(R).$$
Thus $tX+(1-t)Y\in A$, and its entropy is at most $\log|A|$. Substitution in (E) gives
$$\log N\le\beta\log|A|,\qquad |A|\ge N^{1/\beta}.$$
Taking a minimum-sized $A$ proves
$$\boxed{m(N,K(R))\ge N^{1/\beta}\quad(N\ge1).} \tag{T}$$

No large-$N$ assumption, hidden multiplicative loss, or choice of $Q,M$ depending on $N$ or $A$ occurs.

## R4: all larger fixed lengths (verified)

If $k\ge K(R)$, every set admissible for $m(N,k)$ is also admissible for $m(N,K(R))$ by truncating each progression. Therefore $m(N,k)\ge m(N,K(R))$, and (T) yields
$$\boxed{m(N,k)\ge N^{1/\beta}\quad(N\ge1,\ k\ge K(R)).} \tag{U}$$
The phrase "fixed $k$" is compatible with the stronger statement that the inequality holds simultaneously for all $k\ge K(R)$.

## R5: exact quantitative improvement and its cost (verified, conditional on E1)

Nontrivial instances of E1 force $\beta\ge1$ (take arbitrarily many directions with lines meeting at one parameter in $R$), so reciprocals are meaningful. The transported lower exponent exceeds the Katz--Tao cubic scale by
$$\delta:=\frac1\beta-\frac1\alpha=\frac{\alpha-\beta}{\alpha\beta}>0. \tag{G}$$
Since Katz--Tao supplies $SD(\alpha+\varepsilon)$ only for $\varepsilon>0$, Davis's fixed $\beta<\alpha$ is also smaller than every such $\alpha+\varepsilon$. No numerical gap is needed here.

The bottleneck is now completely explicit at the interface: an effective transported $K$ requires an effective finite $R$; then $Q=\operatorname{lcm}(\operatorname{den}t)$ and any $M>\max|1-t|$ give $K=2MQ$. E1's nonconstructive existence proof supplies no numerical $R$, $\beta$, or $K$. Cartesian powers/reuse of the same certificate do not change $\beta$ or remove this cost.

## R6: long-progression consequence in `strict.md` Section 6 (verified, conditional on E1)

Normalize $R$ into $\{0,\dots,k_0-1\}$ as follows. Choose an affine $\ell(t)=\lambda t+\mu$, $\lambda\ne0$, so that $\ell(R)$ consists of nonnegative integers. Given any graph $G$, form the auxiliary graph $H$ by replacing each line $(a,d)$ with $(a+\mu d,\lambda d)$. Then $P_t(H)=P_{\ell(t)}(G)$ for every $t$, and $H$ still has distinct directions. Applying E1 to $H$ gives
$$|G|\le C_R\bigl(\max_{t\in R}|P_{\ell(t)}(G)|\bigr)^\beta,$$
so $\ell(R)$ is a witness for $G$ with the same constant. Enlarging the resulting finite integer parameter set to an initial interval only enlarges the maximum on the right. This reconstructs the normalization in `strict.md` lines 16 and 28. Let $L\ge k_0$, and let $q=2^\nu\le L/k_0$ be maximal. Then $q>L/(2k_0)$. For each residue $r\bmod q$, put
$$B_r=\{(s-r)/q:s\in S,\ s\equiv r\pmod q\}.$$
For each odd $d\le N$, the index of the AP term in residue $r$ is unique modulo $q$, and the selected every-$q$th terms give at least $\lfloor L/q\rfloor\ge k_0$ terms. After normalization they form a $k_0$-AP of difference $d$ in $B_r$. Only distinct differences, not consecutive numbering, is needed below. For each fixed $r$, choose one such normalized AP start $b_{d,r}$ for every odd $d\le N$, and form the graph $G_r=\{(b_{d,r},d):d\le N,\ d\text{ odd}\}$. Its directions are distinct, and $P_t(G_r)\subset B_r$ for every integer $t=0,\dots,k_0-1$. Apply E1 **directly** to this graph (not the longer-$K(R)$ entropy transport). If $N'$ is the number of odd steps, then
$$|B_r|\ge (N'/C_R)^{1/\beta}\ge C_R^{-1/\beta}(N/2)^{1/\beta}.$$
The sets $B_r$ partition $S$ up to affine bijections, so
$$|S|\ge qC_R^{-1/\beta}(N/2)^{1/\beta}>c_0LN^{1/\beta},\qquad c_0=\frac{C_R^{-1/\beta}2^{-1/\beta}}{2k_0}.$$
Davis's statement has $C_R=1$, recovering `strict.md` lines 300--310 exactly, including the endpoint $L\ge k_0$. For $L=\lceil N^\eta\rceil$, fixed $\eta>0$, it gives exponent $\eta+1/\beta$, hence the Green--Ruzsa (1.1) conclusion when $\eta\ge1-1/\beta$. One fixed $\beta$ does not cover arbitrarily small $\eta$.

## R7: the old Katz--Tao iteration cannot amplify a below-cubic certificate (verified)

By R1 and the coordinate change $r=(1-t)/t$ (with $t=0$ giving $r=\infty$), E1 implies Katz--Tao's $SD(\beta)$: for each $\varepsilon>0$, the same finite slope set works at exponent $\beta+\varepsilon$, since projection cardinalities are at least one and the implicit constant $C_R$ is allowed. Katz--Tao Theorem 4.1 (local primary text lines 319--325) then gives, for $1<\gamma\le2$,
$$SD(\gamma)\Longrightarrow SD(f(\gamma)),\qquad f(\gamma)=\frac{3\gamma^2+2\gamma-2}{\gamma^2+3\gamma-2}.$$
Its denominator is positive, and the exact residual is
$$f(\gamma)-\gamma=-\frac{\gamma^3-4\gamma+2}{\gamma^2+3\gamma-2}.$$
The cubic is strictly negative on $(1,\alpha)$: it is negative at $1$, has its only possible interior turning points at $\pm2/\sqrt3$, and increases on $[2/\sqrt3,\alpha]$ to zero. Consequently
$$1<\gamma<\alpha\quad\Longrightarrow\quad f(\gamma)>\gamma.$$
Thus applying the old iteration to a new certificate below $\alpha$ moves the exponent in the wrong direction. Moreover
$$(\gamma^2+3\gamma-2)^2f'(\gamma)=7\gamma^2-8\gamma+2>0\qquad(\gamma\ge1),$$
so $f(\gamma)<f(\alpha)=\alpha$. This is an exact obstruction to getting a second improvement merely by feeding Davis's output back into Katz--Tao. A genuinely new source inequality is required; the AP transport itself introduces no loss and will transport any such improved exponent unchanged.

## R8: precisely what a family tending to one would yield (verified)

Suppose, instead of one E1, there were finite sets $R_j$ and exponents $\beta_j\to1$, each with the graph inequality and an arbitrary fixed constant $C_j$. The construction in R3 still gives finite $K_j=K(R_j)$ and
$$m(N,k)\ge N^{1/\beta_j}\qquad(N\ge1,\ k\ge K_j).$$
For each $\varepsilon>0$, first fix $j$ with $1/\beta_j>1-\varepsilon$, and then take $k\ge K_j$. This has exactly Green 37's fixed-$k$ quantifier and yields exponents tending to one. Equivalently, one may select $j(k)\to\infty$ only after $k$ is large enough that $K_{j(k)}\le k$. The potentially rapid growth of $K_j$ does not obstruct this order of limits, because $j$ is fixed before $k\to\infty$.

Likewise, R6's long-progression thresholds $\eta_j=1-1/\beta_j$ tend to zero, so such a family would cover every fixed $\eta>0$ in Green--Ruzsa (1.1). The single certificate supplied by E1 has neither property. This identifies the smallest missing extension premise at this interface: a family of finite graph certificates with $\beta_j\to1$, not a better handling of constants or AP sampling.

## R9: integer versus natural-number sets (verified)

R3 is stated over $\mathbb Z$, matching Green--Ruzsa. It also applies to the pinned Lean definition over $\mathbb N$: translation of any finite integer set by a sufficiently large integer preserves its cardinality, its APs, and their common differences. Conversely a natural-number set is already an integer set. Hence no quantitative loss or additional hypothesis occurs in identifying the two versions of $m(N,k)$.

## Independent exact controls (supplementary, not a proof)

`interface_controls.py`, written for this audit with only the Python standard library, checks the AP index formula on four rational parameter sets (including negative and fractional parameters), the corrected affine normalization on a rational example, all 294 small choices of $1\le N\le7$, $1\le k_0\le4$, $k_0\le L<4k_0+3$ for the residue construction (1,568 odd-step/residue APs), and a fully enumerated 12-word joint-type example. Its complete output is preserved in `controls.out` and ends `All independent exact controls passed.` These controls do not execute or import the author's numerical-gap code and do not verify E1.

## Post-independence comparison with the prior report

After recording R1--R6, I read the prior `REPORT.md`. Its lines 34--56 use $r=(1-t)/t$, and its lines 62--73 use $\tau_r=Qr/(1+r)$. For $t\ne0$,
$$\tau_r=Q(1-t),\qquad MQ+\tau_r=Q(M+1-t),$$
so its AP indices and threshold are exactly those independently derived in R3; $t=0$ is its $r=\infty$ case. I found no discrepancy in the transport. This comparison is not evidence for Davis's internal proof.

## Issues inventory

* **I1 (scope/critical unresolved outside this track).** E1 itself is not proved by the interface audit. All improvements above are conditional on Davis's qualitative graph theorem. No numerical $10^{-24000}$ claim is used.
* **I2 (minor presentational, resolved).** `strict.md` displays constant one whereas the target theorem allows $C_R$. R2 proves that either version yields exactly the same constant-free entropy/AP conclusion. Dropping the type argument would only prove a constant-coefficient bound.
* **I3 (quantifier warning, resolved).** Katz--Tao's $SD(\alpha)$ has $\varepsilon>0$ and does not directly justify an $\eta=0$ finite-certificate endpoint. The comparison in R5 avoids that unjustified endpoint; it uses only the fixed $\beta<\alpha$ from E1.
* **I4 (effective-information limitation).** $K(R)$ is explicit as a function of an actual slope set, but E1 is existential. Therefore no effective numerical length threshold or exponent gap follows from the qualitative assertion alone.
* **I5 (not a solution of Green 37).** One pair $(R,\beta)$ gives one fixed exponent below $\alpha$, not certificates $\beta_j\downarrow1$ or $c_k\to0$. The long-progression threshold $1-1/\beta$ remains positive. Green 37 stays open.
* **I6 (minor errors in this audit's first draft, corrected).** My first R6 draft proposed the entropy transport for general $C_R$, but the residue argument supplies only $k_0$ terms rather than $K(R)$ terms. It now applies E1 directly and puts $C_R^{-1/\beta}$ into $c_0$. The same draft wrote the inverse affine change of coordinates; R6 now uses $H=(a+\mu d,\lambda d)$, for which $P_t(H)=P_{\lambda t+\mu}(G)$. Neither correction indicates an error in `strict.md`, whose constant-one direct graph argument was already valid.

## Interface verdict

The graph-to-entropy and entropy-to-AP dependency chain is complete under E1, with exact quantifiers (U). I found no interface counterexample or missing implication. This is a conditional verification of the transport, not independent certification of Davis's theorem. The decisive remaining dependency is E1 itself; the extension bottleneck is the absence of a family of finite certificates with exponents tending to $1$.
