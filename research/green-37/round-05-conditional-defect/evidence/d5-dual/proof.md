# Conditional reverse-fiber bound: a dual-cut closure

## Outcome and scope

This note proves the requested bound in the full Davis three-line chain under its contradiction hypothesis $h\ge\alpha$, where $\alpha$ is the root in $(1,2)$ of

$$
h^3-4h+2=0.
$$

The proof uses the extremal-sequence caps, the maximizing moving triple and its supremum $q$, the chain conditional independence, direction uniqueness, and the recovery maps. It derives the saturation $q=2$, $y=h$, and $x_s=x_u=x_v=1$, rather than assuming these values only for the last calculation.

The required moving-height range is the one in Davis's second cut:

$$
r\ \text{available},\qquad r\notin F\cup\{s,u\},\qquad \operatorname{ht}(r)\le T',
$$

where $T'\to\infty$ is sufficiently below $T$. No claim is made here for the two deleted joining parameters. The conclusion is

$$
\boxed{\quad w_r\ge(1-1/h)a_y+o(1)\quad}
$$

uniformly in that range. Equivalently,

$$
I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1).
$$

No differentiability, fixed-support interior maximum, or other additional variational premise is used.

This is an endpoint proof for the full chain. It does not claim a stand-alone below-cubic repair after deleting the hypothesis $h\ge\alpha$; Section 7 makes that distinction quantitative.

## 1. Premises and notation

All entropies below are normalized by $\log M$. I use the following source premises from the frozen chain.

1. **Extremal sequence and caps.** The graph $G$ has distinct line directions, $|G|=M^{h+o(1)}$, and every available $t$ has $H(P_t(L))\le1+o(1)$ for a line $L$ uniform on $G$. Write $x_t=H(P_t(B))$.
2. **Conditional extremal inequality.** For every $\gamma>h$ there is a fixed finite set of slopes $R_\gamma$, and bounded rational translates of it avoiding any bounded exceptional list, such that

   $$
   H(L\mid W)\le\gamma\max_{t\in R_\gamma}H(P_t(L)\mid W)+o(1).
   $$

   This applies to a uniform random line $L$ on $G$ and an arbitrary finite conditioning variable $W$. It is the supporting-hyperplane (or dual) input used here; no stationarity argument is needed.
3. **Three-line sampling.** Starting with $B$ uniform on $G$, the lines $A,C$ are chosen conditionally independently given $B$, uniformly through $P_s(B)$ at $s$ and through $P_v(B)$ at $v$, respectively. All three marginals are uniform on $G$.
4. **Maximizing triple.** For

   $$
   Q(s;u,v)=H(P_u(A),P_v(B)),
   $$

   the selected moving triple attains the subsequential supremum $Q=q+o(1)$, and every other available moving triple on the selected subsequence has entropy at most $q+o(1)$. Since $q$ is a supremum of subsequential limits, projection caps give $q\le2$.
5. **Small parameters and moving heights.** Field operations on boundedly many small parameters remain small. A statement for every nonzero small moving parameter may be applied to a worst sequence of such parameters; this is what gives uniformity below.

Put

$$
D=d(C),\qquad X=P_u(A),\qquad Y=X+cD\quad(c\ne0),\qquad Z_r=P_r(A),
$$

and

$$
a_y=H(A\mid Y),\qquad b_u=H(X\mid Y),\qquad
b_r=H(Z_r\mid Y),\qquad w_r=H(A\mid Z_r,Y).
$$

Also write $y=H(Y)$. As in the second cut, $c$ is nonzero and small; any fixed nonzero rational qualifies, and the later Davis argument can take $c=1$.

## 2. Recovery and conditional-independence identities

Direction uniqueness makes $D$ and $C$ information-equivalent. The following deterministic recoveries are used.

* From $(A,Y)$, recover $X$, then $D=(Y-X)/c$, then $C$ by direction uniqueness. Since $A,B$ meet at $s$ and $B,C$ meet at $v$, the two meeting points determine $B$. Thus

  $$
  H(A,Y)=H(A,B,C,Y)=H(A,B,C).
  $$

* The invertible change $(X,D)\mapsto(X,Y)$ gives

  $$
  H(X,Y)=H(X,D),\qquad H(X\mid Y)=H(D\mid Y)=b_u.
  $$

  Moreover $(X,Y)$ determines $D$, hence $C$, hence $V:=P_v(B)=P_v(C)$.
* If $r\ne u$, then $(Z_r,X)$ determines $A$ by two projections of one line. Given $(Z_r,Y,D)$, recover $X=Y-cD$ and then $A$. Conversely, $(A,Y)$ determines $D$. Consequently

  $$
  w_r=H(A\mid Z_r,Y)=H(D\mid Z_r,Y)\qquad(r\ne u).
  $$

* Since $Z_r$ is a function of $A$,

  $$
  \boxed{\quad a_y=b_r+w_r\quad}\qquad(r\ne u). \tag{2.1}
  $$


The chain entropies are

$$
H(A,B)=2h-x_s+o(1),\qquad H(B,C)=2h-x_v+o(1),
$$

$$
H(A,B,C)=3h-x_s-x_v+o(1).
$$

It follows from the first recovery that

$$
\boxed{\quad a_y=3h-x_s-x_v-y+o(1).\quad} \tag{2.2}
$$


For later use, let $Q=H(X,V)=q+o(1)$ at the maximizing triple. The chain conditional independence gives $X$ and $D$ independent given $V$, while $V$ is a function of $D$. Hence

$$
H(X\mid V)=q-x_v+o(1),\qquad H(D\mid V)=h-x_v+o(1),
$$

and therefore

$$
H(X,D)=H(X,D,V)=h+q-x_v+o(1). \tag{2.3}
$$

In particular,

$$
b_u=h+q-x_v-y+o(1). \tag{2.4}
$$

The same conditional independence also yields the diagnostic unconditional identity

$$
I(Z_r;D)=x_r+x_v-H(Z_r,V)+o(1),
$$

but no data-processing step from this unconditional identity is used in the proof.

Finally, the recovery of $V$ from $(X,Y)$ gives the second-cut estimate

$$
\begin{aligned}
a_y
&\le H(X,V\mid Y)+H(A,B\mid X,V,Y)+o(1)\\
&\le x_u+H(A,B\mid X,V)+o(1)\\
&=x_u+2h-x_s-q+o(1).
\end{aligned}
$$

Combining this with (2.2) yields

$$
\boxed{\quad y\ge h+q-x_u-x_v+o(1).\quad} \tag{2.5}
$$


## 3. First cut: a bound for every nonzero small moving coefficient

For a nonzero small $\lambda$, put

$$
Z=P_s(B)+\lambda D,\qquad z=H(Z).
$$

Given $(B,Z)$, recover $D=\lambda^{-1}(Z-P_s(B))$, and then $C$ by direction uniqueness. Thus

$$
H(B,Z)=H(B,C)=2h-x_v+o(1),
$$

so

$$
H(B\mid Z)=2h-x_v-z+o(1)\ge2h-1-z+o(1). \tag{3.1}
$$


For $t\ne s,v$, define

$$
t'=v+\lambda\frac{t-v}{t-s}.
$$

Using $P_v(B)=P_v(C)$, direct expansion gives

$$
Z=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C). \tag{3.2}
$$

The map $t\mapsto t'$ is a nonconstant fractional-linear map and $t'\ne v$. Choose a bounded translate of the witness slope set avoiding $s,v,F$ and the inverse image of $F$. Then both $t,t'$ are available, and $q$-maximality implies

$$
H(P_t(B),Z)\le H(P_t(B),P_{t'}(C))\le q+o(1).
$$

Consequently

$$
H(P_t(B)\mid Z)\le q-z+o(1).
$$

Apply the conditional extremal inequality to $B$ conditioned on $Z$, and use (3.1):

$$
2h-1-z\le\gamma(q-z)+o(1).
$$

Taking upper limits and then $\gamma\downarrow h$ gives

$$
\boxed{\quad z\le z_0+o(1),\qquad z_0:=\frac{hq-2h+1}{h-1}.\quad} \tag{3.3}
$$

This sequential formulation is important: $\lambda$ may move with the graph index, provided it remains nonzero and small.

## 4. Transfer to the conditional projection fibers

Let $r$ be available, $r\ne s,u$, and define

$$
\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.
$$

Then $\lambda_r$ is nonzero and small whenever $r,s,u,c$ are small. Since $P_s(A)=P_s(B)$, direct expansion of $P_t(A)=a_A+td_A$ gives

$$
\boxed{\quad
Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r.
\quad} \tag{4.1}
$$

Indeed, the two terms on the right first reconstruct $X=P_u(A)$, while the $D$-coefficient is

$$
\frac{r-u}{r-s}\lambda_r=c.
$$

Therefore, by (3.3) and the outer projection cap $H(Z_r)\le1+o(1)$,

$$
H(Y,Z_r)\le H(W_r,Z_r)\le1+z_0+o(1),
$$

and hence

$$
\boxed{\quad b_r=H(Z_r\mid Y)\le1+z_0-y+o(1).\quad} \tag{4.2}
$$


### Uniformity in the smaller-height range

Choose $T'\to\infty$ with $\log T'=o(\log T)$ and with the heights of $s,u,v,c$ equal to $(T')^{o(1)}$; this can be arranged along the selected subsequence because those parameters are small relative to $T$. More quantitatively, rational-height arithmetic gives

$$
\operatorname{ht}(\lambda_r)
\le4\,\operatorname{ht}(c)\,\operatorname{ht}(r)^2
\operatorname{ht}(s)\operatorname{ht}(u). \tag{4.3}
$$

Indeed, $\operatorname{ht}(r-s)\le2\operatorname{ht}(r)\operatorname{ht}(s)$, and similarly for $r-u$; clearing numerators and denominators in $c(r-s)/(r-u)$ gives (4.3). For $\operatorname{ht}(r)\le T'$, the coefficient $\lambda_r$ is therefore nonzero and small relative to $T$.

If (4.2) failed uniformly with a fixed margin, select a worst sequence $r_j$ in this range. The corresponding $\lambda_{r_j}$ are a nonzero small moving sequence, so applying (3.3) to that sequence and then (4.1) gives a contradiction. Thus the $o(1)$ in (4.2) is uniform over the required range. The same worst-sequence argument applies to the final reverse-fiber bound.

## 5. The dual sandwich forces saturation

This section recalls the saturation deduction with the algebra made explicit. From (2.5), $x_u,x_v\le1+o(1)$, and $\rho:=2-q\ge0$, I have

$$
y\ge h-\rho+o(1). \tag{5.1}
$$

On the other hand, (2.2) and $x_s,x_v\le1+o(1)$ give

$$
a_y\ge3h-2-y+o(1).
$$

Apply the conditional extremal inequality to $A$ given $Y$, using a bounded translate of its slope set that avoids $s,u,F$. Every selected slope satisfies (4.2). Hence, for every $\gamma>h$,

$$
3h-2-y\le\gamma(1+z_0-y)+o(1).
$$

Letting $\gamma\downarrow h$ and solving for $y$ gives

$$
y\le\frac{hz_0-2h+2}{h-1}+o(1).
$$

Substituting $z_0=(hq-2h+1)/(h-1)$ and $q=2-\rho$, this becomes

$$
y\le h-\frac{h^3-4h+2}{(h-1)^2}
-\frac{h^2}{(h-1)^2}\rho+o(1). \tag{5.2}
$$

Combining (5.1) and (5.2), and writing $F(h)=h^3-4h+2$, yields

$$
\boxed{\quad F(h)+(2h-1)\rho\le o(1).\quad} \tag{5.3}
$$

Under the full-chain contradiction hypothesis $h\ge\alpha$, I have $F(h)\ge0$; also $(2h-1)\rho\ge0$. Therefore

$$
F(h)=0,\qquad \rho=0,\qquad\text{so }h=\alpha,\ q=2,
$$

and (5.1)--(5.2) give $y=h+o(1)$.

Since $q=H(X,V)\le x_u+x_v+o(1)\le2+o(1)$, saturation $q=2$ forces

$$
x_u=x_v=1+o(1).
$$

At these values $z_0=1/(h-1)$. Define

$$
a:=2h-2,\qquad \beta:=1+\frac1{h-1}-h.
$$

The scalar sandwich above now has equal endpoints:

$$
a_y\ge3h-2-y+o(1)=a+o(1),
$$

and

$$
a_y\le h(1+z_0-y)+o(1)=h\beta+o(1)=a+o(1),
$$

where the last equality uses the cubic:

$$
\beta-\frac ah=-\frac{h^3-4h+2}{h(h-1)}=0. \tag{5.4}
$$

Thus $a_y=a+o(1)$. Comparing this with the exact expression (2.2) gives $x_s=1+o(1)$. Also (2.3)--(2.4) give

$$
H(X,D)=h+1+o(1),\qquad b_u=1+o(1).
$$


## 6. Conditional reverse-fiber conclusion

At saturation, (4.2) and (5.4) give, uniformly in the required moving-height range,

$$
b_r\le\beta+o(1)=\frac ah+o(1)
=\frac{a_y}{h}+o(1).
$$

Using (2.1), $a_y=b_r+w_r$, I obtain

$$
\boxed{\quad
w_r\ge a_y-\frac{a_y}{h}+o(1)
=(1-1/h)a_y+o(1).
\quad}
$$

This is precisely the target. The recovery identity $w_r=H(D\mid Z_r,Y)$ also gives

$$
I(Z_r;D\mid Y)=H(D\mid Y)-H(D\mid Z_r,Y)=b_u-w_r,
$$

so the equivalent conditional-interaction form follows immediately:

$$
I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1).
$$


## 7. Adversarial checks and exact boundary of the argument

* **No DPI shortcut.** The proof never infers a conditional mutual-information bound from unconditional independence. It controls $b_r$ through the joint variable $(Y,Z_r)$, with $q$-maximality entering through (3.3).
* **The cubic is essential to the last comparison.** If one assumes only $q=2$, $y=h$, and $a_y=2h-2$, but not $F(h)=0$, the cap in (4.2) is $b_r\le\beta$, whereas the desired comparison is $b_r\le a_y/h$. Their difference is exactly (5.4):

  $$
  \beta-\frac{a_y}{h}=-\frac{F(h)}{h(h-1)}.
  $$

  This is positive for $1<h<\alpha$. Thus the first-cut cap alone does not prove a stand-alone below-cubic assertion. The full chain is what supplies $F(h)=0$ in Section 5.
* **Exact bottleneck in the below-cubic interpretation.** Suppose $q=2$, $y=h$, and put $z_r=H(W_r)$ and
  $$
  K_r:=x_r+z_r-H(Z_r,Y)\ge0.
  $$
  This is exact, and $K_r$ includes both the mutual information of $(Z_r,W_r)$ and the entropy lost by replacing $(Z_r,W_r)$ with $(Z_r,Y)$. Since $b_r=H(Z_r,Y)-h$, I obtain
  $$
  b_r=x_r+z_r-h-K_r.
  $$
  Thus the target $b_r\le a/h+o(1)$ is exactly
  $$
  K_r\ge x_r+z_r-h-a/h+o(1).
  $$
  Because $x_r\le1+o(1)$ and $z_r\le z_0+o(1)$, a uniform bound $K_r\ge\delta+o(1)$, where $\delta=\beta-a/h=-F(h)/(h(h-1))$, would suffice. The old cuts give only $K_r\ge0$. Moreover, when $q=2$, the maximality upper bound $Q\le q$ is numerically just the trivial pair cap $Q\le2$, so it does not by itself supply this positive compression term. This is a scalar bottleneck, not a full-premise counterexample.
* **No extra stationarity premise.** The quantity $q$ is a supremum over moving chain triples, not a differentiable maximum over an unrestricted probability simplex. Perturbing a joint law need not preserve uniform graph marginals or the recovery constraints, so a KKT argument would require unjustified regularity. This proof instead uses the valid variational inequality in Premise 2 and the exact maximality inequality $Q\le q+o(1)$.
* **Parameter scope.** Formula (4.1) requires $r\ne s,u$. These are exactly the parameters deleted in Davis's required smaller-height range. The proof does not silently extend the uniform projection cap to $r=s$ or $r=u$.
* **Nature of the controls.** `controls.py` checks the cubic comparison, the below-cubic gap, and both projective identities symbolically. Those are exact scalar controls, not independent proof of the asymptotic entropy argument and not a finite full-premise graph realization.

Accordingly, the conditional defect is closed in the full saturated Davis chain. If the target is instead reinterpreted as a new theorem before the saturation step, with $h\ge\alpha$ removed, this note proves only (4.2) and reduces the remaining task to the displayed lower bound on $K_r$; it does not relabel that weaker statement as closure.

## Source map

The extremal-sequence, chain-sampling, moving-$q$, recovery, and two-cut facts are from Sections 1--2 of `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`. The exact equivalence between $w_r$ and conditional mutual information is also recorded in `research/green-37/round-04-reverse-fiber/README.md`. The new work here is the explicit dual/saturation audit, the quantitative moving-height bound (4.3), and the exact $K_r$ bottleneck separating the full endpoint from a stand-alone below-cubic claim.
