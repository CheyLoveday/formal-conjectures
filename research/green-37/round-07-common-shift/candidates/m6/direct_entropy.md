# Direct conditional entropy: exact Davis-branch closure and the below-cubic boundary

## Outcome and scope

There are two different assertions in the sources.

1. **Literal Davis maximizing branch.** Assume Davis's contradiction hypothesis $h\ge\alpha$, where $\alpha^3-4\alpha+2=0$. The full maximizing-chain premises force $h=\alpha$, $q=2$, $y=h$, and $x_s=x_u=x_v=1$. On that branch the requested legal-walk bound is already a consequence of the two cuts and exact recovery. A self-contained reconstruction is given below. No common-shift reservoir is needed.
2. **Independently imposed below-cubic saturation.** If one merely assumes $1<h<\alpha$, $q=2$, $y=h$, and $x_s=x_u=x_v=1$, the same cuts leave a fixed positive defect. I do not prove or refute that extrapolation. Section 6 gives a relaxed, exact weighted-log reservoir criterion and identifies the remaining nonscalar step.

Thus this note closes the literal saturated-branch target, not the below-cubic strengthening and not Green 37.

## 1. Source facts and notation

The following are sourced from `strict.md`, Sections 1--2, rather than reproved here.

* $G$ is an extremal graph sequence: $|G|=M^{h+o(1)}$, directions are unique, and every available projection has normalized entropy at most $1+o(1)$, uniformly in the moving-height range.
* For every $\gamma>h$ there is a finite slope witness for the conditional graph entropy inequality. Bounded translates can avoid any bounded exceptional list.
* $B$ is uniform on $G$. Given $B$, the lines $A,C$ are independent and uniform on the respective fibers through $P_s(B)$ at $s$ and through $P_v(B)$ at $v$. Both marginals are uniform.
* The selected moving triple maximizes $Q=H(P_u(A),P_v(B))$ at $q+o(1)$. On its subsequence every other available moving triple has the corresponding joint entropy at most $q+o(1)$.

All entropies below are normalized by $\log M$. Put
$$X=P_u(A),\qquad D=d(C),\qquad Y=X+cD,\qquad Z_r=P_r(A),$$
where $c\ne0$ is small, and
$$a_y=H(A\mid Y),\quad b_u=H(X\mid Y),\quad b_r=H(Z_r\mid Y),\quad w_r=H(A\mid Z_r,Y).$$
Also put $x_t=H(P_t(B))$, $y=H(Y)$, $F(h)=h^3-4h+2$, and $\rho=2-q\ge0$.

The required parameter range is exactly Davis's: available $r\notin F\cup\{s,u\}$, with height at most the smaller moving bound $T'$. No assertion at $r=s$ or $r=u$ is used.

## 2. Exact recoveries and conditional information

Direction uniqueness makes $C$ and $D$ information-equivalent. The following finite recoveries are exact.

* $(A,Y)$ determines $D=(Y-X)/c$, then $C$, then $B$ from its meetings with $A$ at $s$ and $C$ at $v$. Conversely a chain determines $(A,Y)$. Hence
  $$H(A,Y)=H(A,B,C)=3h-x_s-x_v+o(1).\tag{2.1}$$
* $(X,Y)$ and $(X,D)$ determine one another, so $b_u=H(D\mid Y)$.
* For $r\ne u$, $(Z_r,X)$ determines $A$. Given $(Z_r,Y)$, each of $A,X,D$ determines the other two: $D,Y$ give $X$, while $X,Z_r$ give $A$. Therefore
  $$w_r=H(X\mid Z_r,Y)=H(D\mid Z_r,Y),\qquad a_y=b_r+w_r.\tag{2.2}$$
  In particular
  $$\boxed{I(Z_r;D\mid Y)=b_u-w_r.}\tag{2.3}$$

Conditional independence also gives independence of $A$ and $D$ after conditioning on $V=P_v(B)$: average the product law over $B$ in a fixed $V$-fiber and use direction uniqueness. Consequently
$$H(X,D)=H(X,V)+H(D\mid V)=q+h-x_v+o(1).\tag{2.4}$$

For available $r\notin F\cup\{s,u\}$, define
$$\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.$$
Interpolation on $A$, together with $P_s(A)=P_s(B)$, gives exactly
$$\boxed{Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r.}\tag{2.5}$$
Both coefficients are nonzero, so $(Z_r,Y)$ and $(Z_r,W_r)$ determine one another.

## 3. The two cuts

For completeness, this section reconstructs the sourced cut argument with the quantifiers needed later.

For nonzero small $\lambda$, put $W=P_s(B)+\lambda D$ and $z=H(W)$. Since $(B,W)$ recovers $D$ and $C$,
$$H(B\mid W)=2h-x_v-z+o(1).\tag{3.1}$$
For $t\ne s,v$, put $t'=v+\lambda(t-v)/(t-s)$. The two meeting identities give
$$W=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C).$$
A bounded translate of the graph-entropy witness avoids $s,v,F$ and the inverse images of $F$ under the nonconstant fractional-linear map $t\mapsto t'$. Moving-$q$ maximality therefore gives
$$H(P_t(B),W)\le H(P_t(B),P_{t'}(C))\le q+o(1).$$
Apply the conditional graph entropy inequality to $B$ given $W$, then let $\gamma\downarrow h$:
$$2h-1-z\le h(q-z)+o(1),\qquad
\boxed{z\le z_0+o(1),\quad z_0=\frac{hq-2h+1}{h-1}.}\tag{3.2}$$
The same argument along a worst moving sequence makes this uniform for nonzero small $\lambda$; bounded field operations keep $\lambda_r$ small in the required $r$-range.

For the second cut, $(X,Y)$ determines $D,C,V$, and hence
$$a_y\le x_u+2h-x_s-q+o(1).$$
Using (2.1), this is equivalently
$$y\ge h+q-x_u-x_v\ge h-\rho+o(1).\tag{3.3}$$
By (2.5), (3.2), and the outer cap on $Z_r$,
$$\boxed{H(Y,Z_r)=H(Z_r,W_r)\le1+z_0+o(1)}\tag{3.4}$$
uniformly in the required smaller-height range. Apply the conditional graph entropy inequality to $A$ given $Y$, with a witness avoiding $s,u,F$:
$$3h-2-y\le h(1+z_0-y)+o(1).$$
Substitution of $z_0$ and $q=2-\rho$ yields
$$\boxed{y\le h-\frac{F(h)}{(h-1)^2}-\frac{h^2\rho}{(h-1)^2}+o(1).}\tag{3.5}$$
Combining (3.3) and (3.5) gives
$$F(h)+(2h-1)\rho\le o(1).\tag{3.6}$$

## 4. Saturation and the conditional reverse-fiber bound

Under Davis's actual hypothesis $h\ge\alpha$, $F(h)\ge0$. Since $(2h-1)\rho\ge0$, (3.6) forces
$$h=\alpha,\qquad q=2,\qquad \rho=0.$$
Then (3.3) and (3.5) give $y=h+o(1)$. Also $q\le x_u+x_v\le2+o(1)$ forces $x_u=x_v=1+o(1)$. At $q=2$,
$$z_0=\frac1{h-1},\qquad b:=1+z_0-h=1+\frac1{h-1}-h.$$
The two-sided estimates for $a_y$ now give
$$2h-2+o(1)\le a_y\le h(1+z_0-y)+o(1)=hb+o(1).$$
Exact algebra gives
$$\boxed{b-\frac{2h-2}{h}=-\frac{F(h)}{h(h-1)}.}\tag{4.1}$$
At $F(h)=0$ the two sides coincide, so $a_y=2h-2+o(1)$; comparison with (2.1) also gives $x_s=1+o(1)$. Finally (2.4) yields $H(X,D)=h+1+o(1)$ and $b_u=1+o(1)$.

For every required $r$, (3.4) and $y=h$ imply
$$b_r=H(Y,Z_r)-H(Y)\le1+z_0-h+o(1)=b+o(1)=\frac{a_y}{h}+o(1).$$
The recovery identity $a_y=b_r+w_r$ therefore gives, uniformly,
$$\boxed{w_r\ge(1-1/h)a_y+o(1).}\tag{4.2}$$
Equivalently, by (2.3),
$$I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1).$$
This uses the moving-$q$ supremum, outer caps, moving-height uniformity, conditional independence, direction uniqueness, and every recovery map above. It does not use conditional data processing from unconditional independence.

## 5. Conversion to the genuine legal-walk count

Let $\Xi=(A,B,C)$ be the genuine sampled walk. By (2.5), $(Z_r,W_r)$ and $(Z_r,Y)$ are information-equivalent. Since $(A,Y)$ recovers the whole walk,
$$H(\Xi\mid Z_r,W_r)=H(A\mid Z_r,Y)=w_r.\tag{5.1}$$

Now condition on an arbitrary realized $(Z_r,W_r)$. Let $\pi_\xi$ be the genuine posterior weights of its legal completions and let $J_\xi$ be the pair of floor-logarithm dyadic labels of $\deg_s$ and $\deg_v(V_\xi)$. The chain sampling weight is proportional to
$$\frac1{\deg_s(P_s(B_\xi))\deg_v(V_\xi)}.$$
Within one dyadic pair $j$, degree products therefore have ratio less than $4$. If $L_j$ candidates have that label, the largest normalized conditional atom is at most $4/L_j$, and hence
$$\log L_j-\log4\le H(\Xi\mid Z_r,W_r,J=j)\le\log L_j.\tag{5.2}$$
Taking expectations and using $H(\Xi,J)=H(\Xi)$ gives
$$\mathbb E\log L_J-\log4\le H(\Xi\mid Z_r,W_r)
\le\mathbb E\log L_J+H(J).\tag{5.3}$$
Each label has at most $1+\lfloor\log_2|G|\rfloor$ values, so $H(J)\le2\log(1+\lfloor\log_2|G|\rfloor)=o(\log M)$. Consequently
$$\frac{\mathbb E\log L_{Z_r,W_r,J}}{\log M}=w_r+o(1).\tag{5.4}$$
Combining (4.2) and (5.4) proves the literal target
$$\boxed{\mathbb E\log L_{Z_r,W_r,J}\ge(1-1/h)a_y\log M+o(\log M).}$$
Here the final $a_y$ is interpreted as the unnormalized exponent $H(A\mid Y)/\log M+o(1)$, exactly as in the campaign statement.

## 6. Below-cubic boundary and a relaxed weighted-log criterion

Now separately assume only $q=2$, $y=h$, $x_s=x_u=x_v=1$ at $1<h<\alpha$. Put
$$a=2h-2,\qquad R=(1-1/h)a=\frac{2(h-1)^2}{h}.$$
The old cap supplies only
$$b_r\le b+o(1),\qquad w_r\ge a-b+o(1)=R-\delta(h)+o(1),
\qquad \delta(h)=-\frac{F(h)}{h(h-1)}>0.\tag{6.1}$$
Equivalently, with $x_r=H(Z_r)$ and $z_r=H(W_r)$, the bijection (2.5) gives
$$K_r:=I(Z_r;W_r)=x_r+z_r-H(Z_r,Y)\ge0,$$
and the target is exactly
$$K_r\ge x_r+z_r-h-\frac ah+o(1).\tag{6.2}$$
The old cuts discard $K_r$ and prove only $K_r\ge0$. Chain-rule rearrangements of the $V$-conditioned sum law return (2.2), not a positive lower bound for $K_r$.

The common-shift criterion in the brief is stronger than necessary at the weighted-log level. The following exact observation gives a smaller replacement target. On the saturated branch define
$$\ell=(1-1/h)a_y=R,\qquad
\Delta:=h-1-\ell=\frac{(h-1)(2-h)}h>0.\tag{6.3}$$

**Relaxed criterion.** Let $K_\gamma$ be a candidate same-shift set associated with a realized output stratum, with $0\in K_\gamma$, and let $S_\gamma=K_\gamma\cap K_A\cap K_C\cap K_B\cap K_J$ be its legal survivors. Suppose, on genuine sampled-output probability $1-o(1)$,
$$|K_\gamma|\ge M^{h-1-o(1)},\qquad
|S_\gamma|\ge M^{-\eta-o(1)}|K_\gamma|$$
for one fixed $\eta<\Delta$. Then
$$\mathbb E\log L_{Z_r,W_r,J}
\ge(\ell+\Delta-\eta-o(1))\log M,$$
which is stronger than the required bound. More generally, it is enough that
$$\mathbb E\log|K_\gamma|\ge(h-1-o(1))\log M,\qquad
\mathbb E[\log|K_\gamma|-\log|S_\gamma|]\le\eta\log M+o(\log M),$$
since $L=|S_\gamma|$ for the corresponding output stratum. The zero shift makes $S_\gamma$ nonempty for a realized legal stratum.

**Proof.** On the good event, $\log L\ge(h-1-\eta-o(1))\log M$; outside it use $\log L\ge0$. The complementary probability is $o(1)$, so its loss after normalization is $o(1)$. The expectation form is immediate by linearity. $\square$

For comparison, the brief asks for average failure fraction $o(1)$. The relaxed criterion permits a fixed power loss $\eta<\Delta$ and therefore does **not** require $1-o(1)$ survival. Davis's unconditional $P_r$-fiber is a natural candidate source: if $n_z=|\{a\in G:P_r(a)=z\}|$, marginal uniformity of $A$ gives
$$\mathbb E\log n_{Z_r}=\log|G|-H(Z_r)\ge(h-1-o(1))\log M.$$
Moreover, for fixed $\theta>0$,
$$\Pr(n_{Z_r}<|G|M^{-1-\theta})\le|P_r(G)|M^{-1-\theta}=M^{-\theta+o(1)}.$$
This supplies only the outer $A$-fiber. It does not construct a same-$Y$, same-$J$ legal subreservoir. Proving the required survival inside that fiber, including middle-line incidence, remains the unresolved nonscalar step. No average-failure or reservoir assertion is being cited as if it were a construction.

## 7. Shift-sign audit (not used in the entropy proof)

The campaign's interpolation identity is unambiguous. If $P_r$ is fixed and $P_s$ moves by $t$, then for every $\ell$,
$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t.$$
Writing $P_\ell(a,d)=a+\sigma\ell d$ with $\sigma\in\{1,-1\}$ gives
$$d(A_t)=d(A)-\frac{\sigma t}{r-s}.$$
Thus Davis's pinned `strict.md` convention $P_\ell=a+\ell d$ ($\sigma=1$) gives a **minus** sign; the campaign's requested plus sign corresponds to the opposite direction convention $P_\ell=a-\ell d$ ($\sigma=-1$). Mixing the two conventions is invalid.

Independently of $\sigma$, the campaign formulas for $P_u(A_t)$ and $D_t=d(C_t)$ give
$$P_u(A_t)=P_u(A)+\frac{r-u}{r-s}t,\qquad D_t=D-\frac t{\lambda_r},$$
and therefore
$$P_u(A_t)+cD_t=P_u(A)+cD=Y,$$
because $c/\lambda_r=(r-u)/(r-s)$. Also
$$P_s(B_t)+\lambda_rD_t=P_s(B)+t+\lambda_rD-t=W_r.$$
These are the only shift identities needed for the relaxed criterion; the main entropy proof uses none of them.

## 8. Verification and unresolved steps

`controls.py` in this member directory uses SymPy for exact rational/symbolic checks of (2.5), (4.1), (6.1)--(6.3), both direction conventions, and exact $Y/W$ shift invariance. `controls.out` records its actual run.

Not proved here: the below-cubic joint cap (6.2), existence of the same-$Y$/same-$J$ reservoir in Section 6, or a full-premise below-cubic counterexample. Local XOR, finite-field, or capped models do not settle those steps. The endpoint proof uses sourced asymptotic graph-entropy and extremal-sequence facts; only its algebra, recovery deductions, counting conversion, and criteria are reconstructed/checked here.
