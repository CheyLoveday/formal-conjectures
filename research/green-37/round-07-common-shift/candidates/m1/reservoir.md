# Exact outer-shift reservoir and the relaxed common-survival bottleneck

## Status

This is a bounded G37-S1/S3 artifact, not a below-cubic closure. It constructs a large reservoir on which the shifted first line is legal, proves a positive exponent margin, and states an exact relaxed criterion for the remaining same-shift $C,B,J$ survival. It does **not** assert that Davis's direction-popular shifts supply that survival. The literal original Davis branch is already closed by the direct entropy argument in `proof.md`.

All entropies in Section 2 are unnormalized until explicitly divided by $\log M$.

## 1. The exact $A$-shift reservoir

Fix a realized walk $\gamma$, its first line $A$, an available $r\ne s$, and $z=P_r(A)$. Put
$$\mathcal F_{r,z}=\{a\in G:P_r(a)=z\},\qquad n_z=|\mathcal F_{r,z}|.$$
For every $a\in\mathcal F_{r,z}$ define
$$t(a)=P_s(a)-P_s(A).$$
The shifted line determined by $P_r=z$ and $P_s=P_s(A)+t(a)$ is exactly $a$. Two distinct values of $t(a)$ cannot give the same $a$, and conversely two distinct $a$'s cannot give the same $t(a)$, since projections at the distinct parameters $r,s$ determine an affine line. Thus
$$K^A_\gamma:=\{t(a):a\in\mathcal F_{r,z}\}$$
has cardinality exactly $n_z$, contains the zero shift, and every one of its shifts is $A$-legal by construction. No popularity or direction-set hypothesis is needed for this outer reservoir.

Under Davis's convention $P_\ell(a,d)=a+\ell d$, its direction is $d(a)=d(A)-t(a)/(r-s)$, consistently with `proof.md` Section 7. The reservoir argument itself uses only projection values and is independent of that sign convention.

## 2. Genuine-distribution size and tail

The first marginal $A$ of the genuine three-line law is uniform on $G$. Consequently $Z_r=P_r(A)$ has atoms $p_z=n_z/|G|$, and
$$\boxed{\mathbb E\log n_{Z_r}=\log|G|-H(Z_r).}\tag{2.1}$$
This is an exact finite identity, with the expectation under the genuine sampled-walk law (which has the same $(A,Z_r)$ marginal).

The extremal outer cap gives $H(Z_r)\le(1+o(1))\log M$, while $\log|G|=(h+o(1))\log M$. Hence
$$\mathbb E\log n_{Z_r}\ge(h-1+o(1))\log M.\tag{2.2}$$

There is also a strong probability statement, not just an expectation statement. For every fixed $\delta>0$,
$$\begin{aligned}
\Pr\!\left(n_{Z_r}<|G|M^{-1-\delta}\right)
&=\sum_{z:n_z<|G|M^{-1-\delta}}\frac{n_z}{|G|}\\
&\le |P_r(G)|M^{-1-\delta}
=M^{-\delta+o(1)}.\tag{2.3}
\end{aligned}$$
Here the last equality uses the cardinality form of the extremal outer projection cap. Therefore, choosing $\delta\to0$ sufficiently slowly relative to the uniform $o(1)$ cap error,
$$n_{Z_r}=M^{h-1-o(1)}
\quad\text{with genuine sampled-walk probability }1-o(1).\tag{2.4}$$
The same statement holds after pairing the walk with any further observations, because the bad event depends only on $(A,Z_r)$ and its probability is already computed under the correct joint law. It does not say that every $(z,w,j)$ fiber is large.

## 3. Positive net margin

Under the saturated scalar values (forced on Davis's actual branch, and separately added if one studies $1<h<\alpha$),
$$a_y=2h-2+o(1),\qquad
\ell:=\left(1-\frac1h\right)a_y=\frac{2(h-1)^2}{h}+o(1).$$
The outer-reservoir exponent has the exact margin
$$\boxed{\Delta(h):=(h-1)-\frac{2(h-1)^2}{h}
=\frac{(h-1)(2-h)}{h}>0}\qquad(1<h<2).\tag{3.1}$$
At $h=5/3$, for example, $h-1=2/3$, $\ell=8/15$, and $\Delta=2/15$. Thus there is room for a fixed small fractional survival loss; the sufficient criterion need not demand an $o(1)$ failure fraction.

## 4. A relaxed same-shift survival criterion

The following is an exact asymptotic counting deduction, **not an existence theorem for its premise**.

Suppose there are $\eta<\Delta(h)$ and a good collection of genuine realized outputs of probability $1-o(1)$ such that, on each good output, one can select a same-shift candidate set
$$K_{z,w,j}\subset K^A_\gamma$$
with
$$|K_{z,w,j}|\ge M^{h-1-o(1)},$$
and whose subset surviving **all** the required $C$-direction, reconstructed-$B$, and $J$ tests has size
$$|K_{z,w,j}\cap K_C\cap K_B\cap K_J|
\ge M^{-\eta-o(1)}|K_{z,w,j}|.\tag{4.1}$$
Then on every good output,
$$L_{z,w,j}\ge M^{h-1-\eta-o(1)}.$$
On every realized non-good output the zero shift gives $L_{z,w,j}\ge1$, hence $\log L\ge0$. Taking the genuine expectation therefore gives
$$\begin{aligned}
\mathbb E\log L_{Z_r,W_r,J}
&\ge (1-o(1))(h-1-\eta-o(1))\log M\\
&=(h-1-\eta-o(1))\log M\\
&\ge \left(\ell+\Delta(h)-\eta-o(1)\right)\log M.\tag{4.2}
\end{aligned}$$
Since $\Delta(h)-\eta$ is fixed and positive, this is at least $\ell\log M+o(\log M)$, with a positive net margin before asymptotic errors. This relaxes the launch brief's average-failure-$o(1)$ criterion to a fixed $\eta<\Delta$ fractional-survival criterion on good genuine mass.

The exact finite legal-support identity explains why this is the correct remaining condition: before $J$,
$$K_A\cap K_C\cap K_B=\{t:A_t\in S_y\},$$
where $S_y$ is the legal $A$-support at $Y=y$. Thus the missing premise is a large same-$(Y,J)$ subreservoir of the $P_r$-fiber, not another independent outer-direction count.

## 5. Quantifier and premise audit

* The construction in Section 1 is exact for every realized $\gamma$ and every $r\ne s$; no subsequence or typicality is used there.
* Equation (2.1) uses the genuine uniform first marginal. Equations (2.2)--(2.4) use the extremal outer projection cap and its uniform $o(1)$ form.
* The margin (3.1) uses saturation only where explicitly stated. It holds at the forced cubic endpoint and in the separately added below-cubic scalar regime.
* Criterion (4.1) is evaluated on the **same shifts** and the same realized output for $A,C,B,J$. Separate positive densities of those tests do not imply it.
* No claim is made that direction-popular shifts, small $I(X;V)$, or separate $A_t,C_t$ viability proves (4.1). The explicit rational graph in `controls.py` shows that outer viability can coexist with a missing middle line.
* No slope-roster average or polynomial-in-$M$ roster assumption is used.
* No full-premise counterexample, below-cubic common reservoir, or new finite graph exponent is claimed.

The remaining asymptotic step is precisely to prove (4.1), or a replacement with the same expected-log consequence, from $q$-maximality, moving-height uniformity, conditional independence, direction uniqueness, and the chain recoveries. On the literal Davis branch this detour is unnecessary because `proof.md` proves the target directly from the second cut.

## Verification

`python3 controls.py` checks the exact margin algebra, including $\Delta(5/3)=2/15$, as well as the shift and legal-incidence controls. Its genuine-chain-law check enumerates every legal walk, verifies that the chain masses sum to one, and checks that the two walks in the completed example each have posterior mass $1/2$ at their common observation. The output ends with `ALL EXACT CONTROLS PASS`.
