# m2 report — quantitative near-kernel/pencil stability

**Direction `d7`, member m2, swarm `smy8hzmhr`.**

## What was obtained

1. **Exact finite quantitative near-kernel/pencil stability theorem**
   (`NEAR_KERNEL_STABILITY.md`, Theorem 3.1).  On every finite
   direction-unique rational graph and genuine sampled three-line legal
   chain, with $T=P_{Z_r\mid U}$ the pencil conditional-expectation operator,
   $\Pi_r$ the $L^2(\pi_U)$-orthogonal projector onto $\ker T=\ker\mathcal N_r$
   and $\sigma_+(r)>0$ the smallest nonzero singular value of $T$,
   $$K_r=I(Z_r;W_r)\ \ge\ \frac{\sigma_+(r)^2}{2}\sum_w p_W(w)^2
   \log\frac1{p_W(w)}\bigl\|(I-\Pi_r)(r_w-1)\bigr\|_{L^2(\pi_U)}^2.$$
   Here $r_w(u)=\Pr(W_r=w\mid U=u)/p_W(w)$ is the exact likelihood ratio and
   the weighted defect vanishes iff $K_r=0$ iff the exact m11 pencil balance
   $T(r_w-1)=0$ holds for every occurring $w$.  Under Sat(h), the exact
   maximum atom bound $p_W(w)\le|P_s(G)|/N=M^{1-h+o(1)}$ gives the normalized
   constant-margin form
   $$K_r\ \ge\ \frac{\sigma_+(r)^2}{2}(h-1)\log M\,(1-o(1))\,\mathcal Q_r,$$
   with $\mathcal Q_r=\sum_w p_W(w)^2\|(I-\Pi_r)(r_w-1)\|_{L^2(\pi_U)}^2$.
   This is a strict quantitative refinement of exact $K_r=0$ rigidity; it is
   not an entropy restatement and uses the pencil-incidence geometry.

2. **Strict positive uniform inequality on an exactly covered spectral
   regime** (Corollary 4.1).  With
   $$\widetilde\Lambda_r:=\frac{(h-1)\log M\,\sigma_+(r)^2\,\mathcal Q_r}
     {2I(U;W_r)},$$
   at $h=5/3$ any sequence satisfying all $\mathrm{Sat}(h)$ premises with
   $\liminf\widetilde\Lambda_r\ge1/4+\varepsilon$ for all available $r$ of
   the moving roster satisfies
   $$H(Z_r,W_r)/\log M\le 37/15+o(1).$$
   For general $h\in[3/2,\alpha)$ the threshold is
   $\Lambda_{\mathrm{crit}}(h)=\delta(h)/I_{\min}(h)$ with
   $\delta(h)=1+1/(h-1)-\Sigma(h)$ and $I_{\min}(h)=3-h-2/h$.  The finite
   exact rational 4-line chain $\{(6,9),(8,8),(2,10),(-3,-2)\}$ with
   $(s,v,u,r,c)=(0,1,2,3,1)$ has $\ker\dim=1$, exact $\sigma_+=1$,
   $\mathcal Q_r=5/8$, $\mathcal Q_r^{\log}=\log2$, and
   $I(U;W_r)=1.0397207708\ldots$ nats; at formal $h=5/3,M=4$ its
   $\widetilde\Lambda_r=5/18>1/4$.  This is a finite non-vacuity control, not
   a Sat realization.

3. **Sharp residual adverse alternative at $h=5/3$** (Corollary 4.2).  Any
   full-premise adverse sequence must have, on a subsequence and for some
   available $r$,
   $$\sigma_+(r)^2\,\mathcal Q_r<\frac{1}{10}+o(1),\qquad
     I(U;W_r)>\frac{2}{15}\log M+o(\log M),$$
   equivalently $\widetilde\Lambda_r<1/4+o(1)$.  A violation therefore
   forces the $p_W^2$-weighted non-kernel chi-square defect to be bounded by
   an **absolute constant**, while the full W-information still diverges
   like $(2/15)\log M$: the kernel/approximate-kernel of $\mathcal N_r$ must
   carry almost all of it at the exponential likelihood-ratio scale.
   Excluding this exact configuration from legal middle support, direction
   uniqueness, moving heights, outer caps and fresh global $q$-maximality is
   the remaining strictly narrower nonredundant geometric obligation.

## Controls and failed-premise coverage

`verify_m2.py` (exact rational arithmetic; output `verification.out`) checks:

- genuine walk mass, all recoveries, legal middle support and
  $|\Lambda_u|=\sum_{B\ni u}\deg_v(V_B)$ on every walk;
- exact rational balance equivalence $Z_r\perp W_r\iff T(r_w-1)=0$;
- QNS and log-QNS on the matched-pencil control (kernel dimension 5, $K=0$,
  $\mathcal Q_r=0$), on the 4-line control, and on 220 deterministic random
  rational chains (minimum slacks $0.505647\ldots$ and $0.519860\ldots$; 36
  nontrivial-kernel graphs with $\mathcal Q_r>0$);
- both divergence inequalities $\chi^2-D_{\mathrm{KL}}\ge0$ and
  $D_{\mathrm{KL}}-(p_W/2)\chi^2\ge0$ with strict positive margins;
- a product rational countermodel to the naive inequality
  $K\ge I(U;Z)I(U;W)/H(U)$: on
  $G=\text{matched}(5,4)\times\{(5,-5),(-1,-3),(1,-4)\}$ (2D genuine
  direction-unique rational product chain), the ratio is
  $0.671007\ldots<1$;
- exact $T_r^2\le\mathbb E\mathcal C\le T_r\le T_r^{(J)}$ and the $E[1/L]$
  bracket, using the corrected m13 minimum-degree-product $T_r$ formula and
  keeping both middle bins.

All 220 random controls plus matched and 4-line controls pass.

## What was not done

No proof of the uniform joint cap on the full original source, no
full-premise adverse construction, no Lean work, no canonical edits, no
Green-37 closure.  Davis/Green–Ruzsa transport and fixed-$k$ exponents tending
to $1$ remain separate.  The exact file paths are `NEAR_KERNEL_STABILITY.md`,
`REPORT.md`, `m2_engine.py`, `stability.py`, `verify_m2.py` and
`verification.out` in this member directory.
