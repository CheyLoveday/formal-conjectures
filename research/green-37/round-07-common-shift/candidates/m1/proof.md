# Common-shift audit and proof of the literal Davis-branch target

## Result and scope

**Main result.** On Davis's original full maximizing extremal branch, the requested bound holds uniformly for available
$r\notin F\cup\{s,u\}$ in the smaller-height range:
$$
\mathbb E\log L_{Z_r,W_r,J}
 \ge \left(1-\frac1h\right)a_y\log M+o(\log M).
$$
No popular-shift reservoir is needed for this literal statement. The proof uses the two Davis cuts, including the moving-$q$ supremum, and the exact degree-stratification identity. On that branch the cuts themselves force
$$h=\alpha,\qquad q=2,\qquad y=h,\qquad x_s=x_u=x_v=1,$$
where $\alpha^3-4\alpha+2=0$ and $1<\alpha<2$.

This is not a claim about an independently imposed below-cubic regime $1<h<\alpha$, and it is not a new finite-graph exponent or a solution of all of Green 37. In that stronger, added regime the old cut still leaves the positive defect displayed in Section 9. No full-premise counterexample is constructed here.

The source inputs are Davis's `strict.md`, especially Sections 1--2, and the exact finite degree-stratification lemma from round 06. Sections 2--5 recheck the argument rather than treating a scalar entropy assignment as a premise. Section 7 is a new audit of the common-shift formulas; it is not used in the endpoint proof.

## 1. Notation and sourced full-chain facts

Until Section 6, normalize all entropies by $\log M$. Write
$$X=P_u(A),\quad D=d(C),\quad Y=X+cD,\quad Z_r=P_r(A),$$
$$a_y=H(A\mid Y),\quad b_u=H(X\mid Y)=H(D\mid Y),\quad
b_r=H(Z_r\mid Y),\quad w_r=H(A\mid Z_r,Y).$$
Also put $V=P_v(B)$ and $x_t=H(P_t(B))$ (or the corresponding projection entropy of a uniform line).

The following are the frozen Davis inputs, not new assumptions.

1. **Extremal sequence and outer caps.** A uniform line has entropy $h+o(1)$, and every available projection has entropy at most $1+o(1)$, uniformly over the stated available-height family.
2. **Conditional graph entropy inequality.** For every $\gamma>h$ there is a fixed finite slope witness $R$ such that, for a random line $L$ and conditioning variable $E$,
   $$H(L\mid E)\le\gamma\max_{r\in R}H(P_r(L)\mid E).$$
   A bounded translate of $R$ avoids any bounded exceptional list and bounded inverse images under the fractional-linear parameter maps below.
3. **Genuine three-line law.** $B$ is uniform on $G$. Given $B$, the lines $A,C$ are independent and uniform on the respective fibers through $P_s(B)$ and $P_v(B)$, with $s\ne v$. Both marginals are uniform. Direction uniqueness holds on $G$.
4. **Moving $q$-maximality.** The selected triple satisfies $H(X,V)=q+o(1)$. On its subsequence, every other available moving triple has the corresponding pair entropy at most $q+o(1)$.
5. **Smaller-height quantifier.** The target range is available $r\notin F\cup\{s,u\}$, with the same smaller-height bound $T'$ as Davis's source (7), $\log T'=o(\log T)$. No statement at $r=s$ or $r=u$ is smuggled in.

The sampling law gives
$$H(A,B)=2h-x_s+o(1),\qquad H(B,C)=2h-x_v+o(1),$$
$$H(A,B,C)=3h-x_s-x_v+o(1).\tag{1.1}$$

## 2. Recovery maps and exact entropy identities

Direction uniqueness makes $C$ and $D=d(C)$ information-equivalent. The following recoveries are exact for every finite chain.

* From $(A,Y)$ recover $D=(Y-P_u(A))/c$, then $C$, and then $B$ from
  $P_s(B)=P_s(A)$ and $P_v(B)=P_v(C)$. Conversely a chain determines $(A,Y)$. Hence
  $$H(A,Y)=H(A,B,C),\qquad a_y=3h-x_s-x_v-y+o(1),\tag{2.1}$$
  where $y=H(Y)$.
* The invertible change $(X,Y)\leftrightarrow(X,D)$ gives
  $$H(X,Y)=H(X,D),\qquad H(X\mid Y)=H(D\mid Y).\tag{2.2}$$
* For $r\ne u$, $(Z_r,X)$ determines $A$. Given $(Z_r,Y)$, each of $A,X,D$ determines the others with the help of those observations: $D=(Y-X)/c$, and $(Z_r,X)$ recovers $A$. Therefore
  $$w_r=H(X\mid Z_r,Y)=H(D\mid Z_r,Y).\tag{2.3}$$
  Since $Z_r$ is a function of $A$, the chain rule yields
  $$\boxed{a_y=b_r+w_r}\tag{2.4}$$
  and consequently
  $$\boxed{I(Z_r;D\mid Y)=b_u-w_r.}\tag{2.5}$$

Finally, $A$ and $D$ are independent conditional on $V$. Given $B=b$, the law of $C$ depends only on $P_v(b)$; averaging the conditional product law over $B$ in a fixed $V$-fiber preserves the factorization. Since $V=P_v(C)$ is determined by $D$,
$$H(X,D)=H(X,V,D)=H(X,V)+H(D\mid V)
=q+h-x_v+o(1).\tag{2.6}$$
This is the required use of conditional independence, not an invalid conditional data-processing claim after observing $Y$.

## 3. First cut: the moving-$q$ cap

Let $\lambda\ne0$ be small and put
$$W=P_s(B)+\lambda D,\qquad z=H(W).$$
Given $(B,W)$ one recovers $D$, hence $C$, so (1.1) gives
$$H(B\mid W)=2h-x_v-z+o(1).\tag{3.1}$$
For $t\ne s,v$, define
$$t'=v+\lambda\frac{t-v}{t-s}.$$
The two meeting identities give exactly
$$W=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C).\tag{3.2}$$
Thus $H(P_t(B),W)$ is at most the corresponding maximizing-chain pair entropy, and moving $q$-maximality gives
$$H(P_t(B),W)\le q+o(1)\tag{3.3}$$
when $t,t'$ are available. Applying the conditional graph entropy inequality to $B\mid W$ over a bounded translated witness, using $x_v\le1+o(1)$, and letting $\gamma\downarrow h$ yields
$$2h-1-z\le h(q-z)+o(1),$$
hence
$$\boxed{z\le z_0+o(1),\qquad z_0=\frac{hq-2h+1}{h-1}.}\tag{3.4}$$

Davis's worst-offending-witness subsequence makes (3.4) uniform for nonzero small moving $\lambda$. The witness list is finite for each fixed $\gamma$; the inverse images of the bounded exceptions under $t\mapsto t'$ remain bounded. This is the moving-height input, not an unjustified fixed-$\lambda$ limit.

## 4. Second cut and forced saturation

For available $r\ne s,u$, define
$$\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.$$
Because $A$ and $B$ meet at $s$, interpolation on $A$ gives
$$X=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}P_s(B),$$
and therefore
$$\boxed{Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r.}\tag{4.1}$$
Both coefficients are nonzero, so $(Z_r,Y)$ and $(Z_r,W_r)$ determine one another. By the outer projection cap and (3.4),
$$\boxed{H(Y,Z_r)=H(Z_r,W_r)\le1+z_0+o(1)}\tag{4.2}$$
uniformly in the required smaller-height family.

For completeness, here is the saturation deduction. From $(X,Y)$ one recovers $D,C,V$. Hence
$$H(A,B,C)\le H(X,Y)+H(A,B\mid X,V)
\le y+x_u+2h-x_s-q+o(1).$$
Together with (1.1)--(2.1), this gives
$$a_y\le x_u+2h-x_s-q+o(1),\qquad
y\ge h+q-x_u-x_v+o(1).\tag{4.3}$$
Apply the graph entropy inequality to $A\mid Y$ using a witness satisfying (4.2), and let $\gamma\downarrow h$:
$$3h-2-y\le h(1+z_0-y)+o(1).\tag{4.4}$$
Put $\rho=2-q\ge0$ and $F(h)=h^3-4h+2$. Substitution of $z_0$ in (4.3)--(4.4) gives
$$h-\rho+o(1)\le y\le
h-\frac{F(h)}{(h-1)^2}-\frac{h^2\rho}{(h-1)^2}+o(1),$$
so
$$F(h)+(2h-1)\rho\le o(1).\tag{4.5}$$
On Davis's branch $h\ge\alpha$, both terms are nonnegative. Thus $F(h)=\rho=0$, namely $h=\alpha$ and $q=2$; then (4.3) forces $y=h+o(1)$. Since $q=H(X,V)+o(1)\le x_u+x_v+o(1)\le2+o(1)$, also $x_u=x_v=1+o(1)$.

At $q=2$, $z_0=1/(h-1)$. The unweakened consequence of the graph-entropy step preceding the weakening in (4.4) is
$$a_y\le h\left(1+\frac1{h-1}-h\right)+o(1)=2h-2+o(1),$$
where the last equality uses $F(h)=0$. But (2.1), $x_v=1$, and $y=h$ now say $a_y=2h-1-x_s+o(1)$; hence $x_s\ge1+o(1)$, and the outer cap gives $x_s=1+o(1)$. Therefore
$$a_y=2h-2+o(1).\tag{4.6}$$
Also (2.2) and (2.6) give
$$b_u=H(X,Y)-H(Y)=H(X,D)-h=1+o(1).\tag{4.7}$$

## 5. Reverse-fiber closure

Set
$$b^*=1+z_0-h=1+\frac1{h-1}-h.$$
At $h=\alpha$, exact algebra gives
$$h b^*=2h-2=a_y+o(1).\tag{5.1}$$
Indeed,
$$h b^*-(2h-2)=-\frac{F(h)}{h-1}.$$
From (4.2), uniformly for every required $r$,
$$b_r=H(Y,Z_r)-H(Y)\le b^*+o(1)=\frac{a_y}{h}+o(1).\tag{5.2}$$
The exact recovery identity (2.4) now yields
$$\boxed{w_r=a_y-b_r\ge(1-1/h)a_y+o(1).}\tag{5.3}$$
By (2.5), equivalently,
$$I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1).$$
The uniformity is inherited from (3.4), (4.2), and the outer caps; a fixed-margin failure at a moving sequence of available $r$ would contradict those uniform bounds on a subsequence.

## 6. Exact conversion to weighted legal-walk counts

Now write the conditional entropies in this paragraph unnormalized, while retaining $a_y$ and $w_r$ as the normalized quantities from Section 1. By (4.1), $(Z_r,Y)$ and $(Z_r,W_r)$ are information-equivalent, so
$$H(A\mid Z_r,Y)=H(A\mid Z_r,W_r).$$
Let $\Xi$ be a legal reconstructed three-line walk conditional on $(Z_r,W_r)$, under its genuine posterior law. Since $(A,Y)$ recovers the whole walk, $H(\Xi\mid Z_r,W_r)=H(A\mid Z_r,W_r)$.

Let $J$ be the pair of dyadic endpoint-degree bins, let $L_{z,w,j}$ be the number of legal candidates in stratum $(z,w,j)$, and use $\log0=0$ only for zero-probability strata. Within a stratum the posterior weights differ by a factor less than $4$. The exact finite entropy inequalities from round 06 are
$$\mathbb E\log L_{Z_r,W_r,J}-\log4
\le H(\Xi\mid Z_r,W_r)$$
and
$$H(\Xi\mid Z_r,W_r)
\le \mathbb E\log L_{Z_r,W_r,J}
+2\log(1+\lfloor\log_2|G|\rfloor).$$
Because $|G|=M^{h+o(1)}$, the additive errors are $O(\log\log M)=o(\log M)$. Consequently
$$\mathbb E\log L_{Z_r,W_r,J}
=H(A\mid Z_r,Y)+o(\log M).$$
Multiplying (5.3) by $\log M$ proves the main result. The expectation is over the actual sampled-walk law; no uniform output-fiber assumption or degree-regularity theorem is used.

## 7. Mandatory common-shift audit: a further sign inconsistency

This section is independent of the proof above. Use Davis's convention $P_\ell(a,d)=a+\ell d$. Fix an original walk, put $\xi_0=P_s(A)=P_s(B)$, and let $\xi=\xi_0+t=P_s(B_t)$. Keeping $P_r(A_t)=P_r(A)$ and $P_s(A_t)=\xi$ forces
$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t.\tag{7.1}$$
Writing $A_t=(a_t,d_t)$, this is equivalently
$$a_t=a+\frac{r}{r-s}t,\qquad
\boxed{d_t=d(A)-\frac{t}{r-s}.}\tag{7.2}$$
The sign follows immediately by differentiating (7.1) in $\ell$, or from
$d_t=(P_r(A)-\xi_0-t)/(r-s)$. Thus the round-07 statement's mandated **plus** sign for $d(A_t)$ contradicts its own (correct) interpolation formula. The untrusted brief's minus sign was the consistent one under Davis's coordinates.

With $\lambda=c(r-s)/(r-u)$, define
$$D_t=d(C_t)=D-\frac{t}{\lambda}.$$
The exact checks are
$$P_u(A_t)=X+\frac{r-u}{r-s}t,$$
$$P_u(A_t)+cD_t
=X+\frac{r-u}{r-s}t+cD-\frac{r-u}{r-s}t=Y,\tag{7.3}$$
and
$$P_s(B_t)+\lambda D_t=\xi_0+t+\lambda D-t=W_r.\tag{7.4}$$
These identities use the correct $P_u(A_t)$ from (7.1). The erroneous plus-direction assertion is not an additional term in (7.3); it simply cannot coexist with (7.1). If one instead fixes $P_r$ and uses that plus direction, the meeting value at $s$ becomes $\xi_0-t$, not $\xi_0+t$.

For fixed $(z,w)$, every legal alternative is parameterized by $t=P_s(B')-P_s(B)$. With $K_A,K_C,K_B,K_J$ defined as outer-line membership, direction membership, reconstructed-middle membership, and degree-bin preservation, respectively,
$$L_{z,w,j}=|K_A\cap K_C\cap K_B\cap K_J|.\tag{7.5}$$
Separately viable $A_t,C_t$ do not imply $B_t\in G$. More precisely, if $S_y$ is the **legal** $A$-support at $Y=y$, then direction uniqueness and the two recoveries give a unique legal completion of each $A\in S_y$, and
$$K_A\cap K_C\cap K_B=\{t:A_t\in S_y\}.$$
Thus a reservoir proved to lie in $S_y$ already includes middle survival; a reservoir merely proved to lie in $G$ does not.

The executable control below gives an exact rational graph with unique directions, $r=2,s=0,u=1,v=3,c=1,t=4$:
$$A=(3,5),\quad B=(3,2),\quad C=(-3,4),$$
$$A_t=(7,3),\quad C_t=(3,2),\quad B_t=(7,2/3).$$
Both observations are $(Z_r,W_r,Y)=(13,11,12)$. In the four-line graph $\{A,B,C,A_t\}$, $A_t$ and $C_t$ occur but the reconstructed $B_t$ is absent. Adding $B_t$ produces a second legal walk in the same dyadic degree-bin pair, with equal genuine posterior weight. These are finite interface/adverse controls only, not full-premise asymptotic models.

## 8. Collision and slope-roster audit

Fix $y,j$ and let $L_{y,j}$ count legal walks, equivalently legal $A$'s in $S_y$ with bin $j$. For distinct projection parameters in a finite roster $R$, write $L_{r,z,y,j}$ for the $P_r=z$ fiber sizes. Two distinct affine lines can share at most one projection value, so
$$\boxed{\sum_{r\in R}\sum_z\binom{L_{r,z,y,j}}2
\le\binom{L_{y,j}}2.}\tag{8.1}$$
This is only an upper collision budget; it does not imply the desired reverse-fiber lower bound.

No polynomial relation between roster size and $M$ is assumed or needed in Sections 3--5. For each fixed $\gamma$, the conditional graph entropy witness is a fixed finite set. The smaller-height family is moving, with $\log T'=o(\log T)$, but this alone does not license treating its cardinality as a power of $M$. The proof uses the finite-witness inequality and worst-parameter uniformity, never a collision average over a pretend $M^{\Omega(1)}$ slopes.

## 9. Full-premise checklist and unresolved below-cubic step

* **$q$-maximality:** used in (3.3) for moving available pairs and in the saturation $\rho=0$.
* **Outer projection caps:** used for $x_v,x_u,x_s\le1+o(1)$ and for $H(Z_r)\le1+o(1)$ in (4.2).
* **Moving-height uniformity:** used for $\lambda_r$ in (3.4) and uniformly for $r$ in (4.2), (5.2).
* **Conditional independence:** used in (2.6), hence in $b_u=1+o(1)$ and the saturation accounting.
* **Direction uniqueness:** used for $C\leftrightarrow D$ and every chain recovery.
* **Every recovery map:** $(A,Y)\leftrightarrow(A,B,C)$, $(X,Y)\leftrightarrow(X,D)$, $(Z_r,X)\leftrightarrow A$, $(B,W)\leftrightarrow(B,C)$, and $(Z_r,Y)\leftrightarrow(Z_r,W_r)$ are stated and used above.

No common-popular-shift criterion is cited as a substitute for a proof. G37-S1 and G37-S2 are therefore bypassed on the literal Davis branch, not claimed as new reservoir theorems. G37-S3 is supplied exactly in Section 6.

If one **adds** the below-cubic scalar hypothesis $q=2,y=h,x_s=x_u=x_v=1$ with $1<h<\alpha$, the argument proves only
$$b_r\le b^*+o(1),\qquad w_r\ge a_y-b^*+o(1),$$
and
$$\boxed{\delta(h):=b^*-\frac{2h-2}{h}
=-\frac{F(h)}{h(h-1)}>0.}\tag{9.1}$$
For example, at $h=5/3$, the proved lower bound is $1/2$, while the requested bound is $8/15$, leaving $1/30$. A below-cubic proof must close this fixed positive joint-entropy deficit; neither the finite graph in Section 7 nor an XOR/local capped model decides it. No below-cubic common shift reservoir or full-premise counterexample is asserted here.

## 10. Verification

Run from `.ultramath/smy0bfqy5/m1/`:
```bash
python3 controls.py
```
The fresh output is in `controls.out` and ends with `ALL EXACT CONTROLS PASS`. The script checks the symbolic shift and $Y,W$ identities, the plus-sign inconsistency, the projective and saturation algebra, the cubic and $h=5/3$ deficit identities, exhaustive legal-walk reconstruction in both rational graphs, degree bins and exact posterior weights, and a finite collision-budget instance. It does not test the universal asymptotic theorem.
