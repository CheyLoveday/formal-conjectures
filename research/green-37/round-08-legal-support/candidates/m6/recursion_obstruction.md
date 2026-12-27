# Two-scale fresh-chain recursion: exact defect budget and circularity at the target scale

## Status and outcome

This is a **bounded obstruction**, not a below-cubic proof and not a full-premise counterexample. It separates the size exponent of a conditioned graph from the universal finite-slope exponent and derives Davis's two cuts in that generality. The conclusions are:

1. A fresh-chain recursion has an exact subextremality/independence defect inequality (Theorem 1).
2. At the requested target scale, obtaining the required inner small-sum cap from the same cuts is algebraically equivalent to the original strengthened first-cut bound $z\le z_*(h)$. Thus this recursion, by itself, has **zero net gain** over the old argument.
3. Even granting favorable fresh-chain marginal entropies, the cuts leave an explicit independence-versus-small-sum defect window. The original outer $\mathrm{Sat}(h)$ does not supply the fresh inner chain law needed to enter or exploit that window.
4. Applying the finite-slope inequality directly to the original reverse fiber is also inert: it yields only $w_r\le h w_r$ (Proposition 3).

The first missing implication is therefore located precisely: one must transport a **new maximizing three-line chain and its entropy law** to the conditioned graph, or supply a sharper joint-chain inequality. Reusing the old cuts does not do so.

All entropies below are normalized by the logarithm of the scale indicated in context. Asymptotic inequalities are understood after the same subsequential limits as in Davis's `strict.md`; explicit $o(1)$ terms are suppressed only in the displayed limiting algebra.

## 1. Original residual and notation

Write
$$F(h)=h^3-4h+2,\qquad a=2h-2,\qquad R(h)=\frac{2(h-1)^2}{h}.$$
Under the separately imposed $\mathrm{Sat}(h)$, the old uniform cap and the requested cap are
$$b_{\rm old}=1+\frac1{h-1}-h,\qquad b_*=\frac ah=\frac{2h-2}{h}.$$
Their exact difference is
$$\delta(h):=b_{\rm old}-b_*=-\frac{F(h)}{h(h-1)}>0\qquad(1<h<\alpha).$$
The old reverse-fiber bound is $a-b_{\rm old}=R-\delta$, while the target is $a-b_*=R$. Also recall the sufficient strengthened first-cut cap
$$z_*(h)=h+1-\frac2h,\qquad z_0:=\frac1{h-1},\qquad z_0-z_*=\delta(h).$$
At $h=5/3$,
$$a=\frac43,\quad b_{\rm old}=\frac56,\quad b_*=\frac45,\quad
\delta=\frac1{30},\quad R=\frac8{15},\quad R-\delta=\frac12,$$
and $z_0=3/2$, $z_*=22/15$.

There is also an elementary nonvacuity restriction. Since $(X,V)=(P_u(A),P_v(B))$ is a function of $(A,B)$,
$$2=q\le H(A,B)=2h-x_s=2h-1+o(1),$$
so $\mathrm{Sat}(h)$ is inconsistent in the limit for $h<3/2$. The only nonvacuous below-cubic range is therefore $[3/2,\alpha)$; this does not affect the $h=5/3$ calculation or close the target there.

The old conditional typical-word family has size exponent $a$ and available projection cap $b_{\rm old}$. At scale $N=M^{b_{\rm old}}$ its size exponent is therefore
$$g_0:=\frac a{b_{\rm old}}=\frac{2(h-1)^2}{h(2-h)}<h.$$
Explicitly,
$$\eta_0:=h-g_0=-\frac{F(h)}{h(2-h)}>0.$$
At $h=5/3$, $(g_0,\eta_0)=(8/5,1/15)$. Hence the old family is subextremal; minimality of $h$ cannot be invoked on it. If the requested cap $b_*$ were proved, then at scale $N_*=M^{b_*}$ its size exponent would instead be exactly $h$. This distinction drives the recursion analysis below.

## 2. A general two-scale cut lemma

**Theorem 1 (two-scale cuts).** Let $E$ be a graph sequence with line entropy $g+o(1)$ at scale $N$ and available projection entropies at most $1+o(1)$. Use only the universal conditional finite-slope graph inequality at exponents $\gamma\downarrow h$; $E$ need not be extremal at exponent $h$. Take a **fresh maximizing three-line chain** on $E$, with its own moving-$q$ supremum. Assume the favorable normalization
$$x_s=x_u=x_v=1+o(1),\qquad q=2-\rho+o(1),$$
and put $g=h-\eta$. Let $y$ be the entropy of the usual sum variable and $z$ the entropy in the first cut. Then
$$z\le Z+o(1),\qquad Z:=\frac{hq-2g+1}{h-1},$$
$$g-\rho\le y\le g+\Sigma_{\max}+o(1),$$
where
$$\boxed{\quad \Sigma_{\max}:=\frac{-F(h)+(h^2+3h-2)\eta-h^2\rho}{(h-1)^2}.\quad}$$
In particular, with $C(h):=h^2+3h-2$,
$$\boxed{\quad C(h)\,\eta\ge F(h)+(2h-1)\rho+o(1).\quad} \tag{1}$$

**Proof.** The proof is Davis's cut argument without replacing the graph's line entropy $g$ by $h$. For the first cut, the chain identities give
$$H(B\mid W)=2g-1-z+o(1).$$
Moving-$q$ maximality and the same fractional-linear slope map give
$$H(P_t(B)\mid W)\le q-z+o(1)$$
on a bounded finite witness avoiding all exceptions. Applying the conditional graph inequality with exponent $\gamma>h$ and then letting $\gamma\downarrow h$ yields
$$2g-1-z\le h(q-z)+o(1),$$
which is the claimed formula for $Z$. The usual worst-moving-parameter subsequence makes the estimate uniform on the corresponding smaller-height range.

For the second cut, exact recovery gives
$$H(A\mid Y)=3g-2-y+o(1).$$
On the other hand,
$$H(A\mid Y)\le 2g-1-q+1+o(1),$$
so $y\ge g+q-2=g-\rho$. The outer cap and first cut give
$$H(Y,Z_r)\le1+Z+o(1).$$
Applying the conditional graph inequality to $A\mid Y$ therefore gives
$$3g-2-y\le h(1+Z-y)+o(1).$$
Consequently $y\le U+o(1)$, where
$$U:=\frac{h-3g+2+hZ}{h-1}
=\frac{h^2(q+1)+2h-2+g(3-5h)}{(h-1)^2}.$$
Substitution of $g=h-\eta$ and $q=2-\rho$ gives $U=g+\Sigma_{\max}$. Finally,
$$U-L=\frac{C(h)\eta-F(h)-(2h-1)\rho}{(h-1)^2},
\qquad L:=g-\rho,$$
so $L\le U+o(1)$ proves (1). $\square$

At $\eta=\rho=0$, (1) is exactly Davis's scalar relation $F(h)\le0$ on a separately saturated below-cubic branch; it creates no new inequality.

## 3. Circularity at the requested scale

The proof of Theorem 1 also gives the exact identity
$$\boxed{\quad U-g=\frac{h}{h-1}\left(Z-Z_{\rm req}(g)\right),\qquad
Z_{\rm req}(g):=\frac{(g-1)(h+2)}h.\quad} \tag{2}$$
Thus the small-sum cap $U\le g$ obtained from these cuts is equivalent to a strengthened first-cut input $Z\le Z_{\rm req}(g)$.

At the target scale $g=h$ and $q=2$,
$$Z=z_0,\qquad Z_{\rm req}(h)=z_*(h),\qquad
U-h=\frac{h}{h-1}(z_0-z_*)=-\frac{F(h)}{(h-1)^2}.$$
Therefore a fresh-chain recursion at the requested scale needs precisely the original improvement $z_0\mapsto z_*$ to force its small-sum input from the same cuts. The corresponding overshoot in $U$ is $h\delta/(h-1)$. At $h=5/3$ the overshoot is
$$\frac{h}{h-1}(z_0-z_*)=\frac52\cdot\frac1{30}=\frac1{12}.$$
This is the zero-net-gain statement: reapplying the cuts does not weaken the first unresolved inequality.

## 4. Exact independence/small-sum defect window

Whenever $C(h)\eta-F(h)\ge0$, define
$$\rho_{\rm cons}:=\frac{C(h)\eta-F(h)}{2h-1},\qquad
\rho_{\rm ss}:=\frac{C(h)\eta-F(h)}{h^2}.$$
Theorem 1 makes $\rho\le\rho_{\rm cons}$ necessary for consistency of its two cut bounds, while $\rho\ge\rho_{\rm ss}$ is sufficient for the derived upper bound to satisfy $U\le g$. Their difference is
$$\rho_{\rm cons}-\rho_{\rm ss}
=\frac{(C(h)\eta-F(h))(h-1)^2}{h^2(2h-1)}\ge0.$$
These are statements about what the cuts prove, not assertions that an actual chain with $\rho<\rho_{\rm ss}$ must have $y>g$.

At the **target scale** $\eta=0$ and $1<h<\alpha$,
$$\rho_{\rm cons}=\frac{-F(h)}{2h-1},\qquad
\rho_{\rm ss}=\frac{-F(h)}{h^2}.$$
Thus $q=2$ leaves the small-sum overshoot $-F/(h-1)^2$, whereas forcing $U\le h$ from the cuts requires a fixed $q$-defect $\rho\ge-F/h^2$. That defect is precisely a loss of the independence used by Davis's popular-shift machinery. At $h=5/3$,
$$\rho_{\rm cons}=\frac1{63},\qquad \rho_{\rm ss}=\frac1{75}.$$
For example, the scalar values $\rho=1/70$ and $y=h-1/100$ satisfy all the displayed lower/upper cut bounds and have $U<h$, but they do not represent a constructed graph chain. Both defects and the overshoot tend to zero as $F(h)\to0$. Thus the window closes exactly at Davis's cubic endpoint; the fixed positive value of $-F(h)$ below the endpoint is the precise obstruction to repeating that recursion verbatim.

At the **old scale** $\eta=\eta_0$ and $h=5/3$,
$$\rho_{\rm cons}=\frac{19}{105},\qquad \rho_{\rm ss}=\frac{19}{125},$$
while $q=2$ gives only $U\le g_0+19/20$. The old-scale recursion therefore starts even farther from the required inner structure.

## 5. The missing transport is a fresh chain law, not scalar bookkeeping

Consider the typical $Y$-conditioned graph $E$ at either scale above. A new application of Theorem 1 requires a new three-line chain sampled from $E$. The original chain cannot simply be reused:

* After conditioning on $Y=X+cD$, one has $D=(Y-X)/c$. The original independence of $A$ and $D$ given $V$ does not supply conditional independence for a fresh chain on $E$.
* The original $B,C$ need not lie in $E$, so their recoveries do not define a three-line chain of that graph.
* The fresh moving supremum $q_E$ is not the outer $q=2$. Outer $q$-maximality gives no lower bound on $q_E$, and the fresh $x_s,x_u,x_v$ need not equal $1$.
* Even if one adds the favorable assumptions $x_s=x_u=x_v=1$, Sections 3--4 show that the same cuts still need either the original strengthened first cut or a new defect-transport argument.

Accordingly, the first unproved implication for this direction is exactly:
> Construct a fresh maximizing chain on the actual conditioned graph and transport enough of its $q,y,x$ law (including all powers, restrictions and moving heights) to feed a dense-relation/popular-shift recursion with a positive final margin.

No such transport follows from the outer $\mathrm{Sat}(h)$ as stated. At the target scale, trying to bypass that transport by repeating the cuts returns $z\le z_*$, the original residual.

## 6. Direct recursion on the original reverse fiber is inert

**Proposition 3.** For every $t\ne r$, with all variables conditioned on $(Y,Z_r)$,
$$H(P_t(A)\mid Z_r,Y)=H(A\mid Z_r,Y)=w_r. \tag{3}$$

**Proof.** Since $t\ne r$, $(Z_r,P_t(A))$ determines the affine line $A$. Also $P_t(A)$ is a function of $A$. Hence the chain rule gives
$$H(A\mid Z_r,Y)=H(P_t(A)\mid Z_r,Y)+H(A\mid Z_r,P_t(A),Y)
=H(P_t(A)\mid Z_r,Y).$$
$\square$

Thus, on any finite-slope witness containing a parameter other than $r$, the maximum conditional projection entropy in the graph inequality applied to $A\mid(Y,Z_r)$ is exactly $w_r$. The inequality becomes $w_r\le h w_r+o(1)$. It supplies no upper bound on $b_r$ and no lower bound on $w_r$. This rules out the direct reverse-fiber version of the recursion independently of the fresh-chain transport issue.

## 7. Full-premise and convention audit

* **Outer caps and moving heights.** Theorem 1 uses only the universal graph inequality at $\gamma\downarrow h$ and projection caps at the inner scale. The same bounded-translate and worst-parameter mechanisms as in `strict.md` preserve the smaller-height range; no height average is used. No improved cap for the original available $r$ is claimed.
* **$q$-maximality.** The outer and inner suprema are kept separate. The argument does not identify them.
* **Conditional independence and direction uniqueness.** Direction uniqueness underlies the recoveries $(A,Y)\mapsto(A,B,C)$, $(X,Y)\leftrightarrow(X,D)$, and $(Z_r,X)\mapsto A$ for $r\ne u$. These recoveries do not manufacture a fresh chain on $E$.
* **All recovery maps and the observation.** The original projective identity remains
  $$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r,$$
  so $(Z_r,Y)$ and $(Z_r,W_r)$ are information-equivalent. No alternative observation or sampled law is substituted.
* **Shift sign.** Under $P_\ell(a,d)=a+\ell d$, fixing $P_r$ and shifting at $s$ gives
  $$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t,\qquad
  d(A_t)=d(A)-\frac{t}{r-s}.$$
  With $d(C_t)=d(C)-t/\lambda_r$ and $\lambda_r=c(r-s)/(r-u)$, both $Y$ and $W_r$ are invariant. The runnable controls check these signs exactly.
* **Counting interface.** No same-$Y$/same-$J$ survivor, legal-support lower bound, or genuine-posterior improvement is asserted. Consequently the outer reservoir margin $\Delta(h)$ is not spent or claimed.
* **No forbidden theorem gap.** Tao's entropy BSG theorem is not invoked. All scalar examples here are adverse controls only, not finite or asymptotic counterexamples to the full target.

## 8. Verification and exact remaining residual

`controls.py` uses SymPy for exact checks of $Z,L,U$, equations (1)--(2), the equivalence $Z_{\rm req}(h)=z_*$, all $h=5/3$ values, both defect windows, a scalar window point, and the shift invariances. It was run with output saved in `controls.out`; the final lines are `ALL EXACT SCALAR CONTROLS PASS` and an explicit scope warning.

The target remains unresolved. The exact residual of this direction is the fresh-chain transport in Section 5, or a genuinely sharper joint-chain inequality. Without one of those, the two-scale recursion contributes no improvement to the old bound $R-\delta$; in particular it does not bridge $1/2$ to $8/15$ at $h=5/3$.
