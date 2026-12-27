# Full-premise countermodel audit and closure of the literal legal-walk target

## Outcome and exact scope

There is **no counterexample on the full maximizing Davis branch**: the branch's own two cuts prove the requested reverse-fiber bound, and the exact degree-stratification lemma then proves the legal-walk bound. This is a proof of the literal target, not the construction of a common-shift reservoir. The statement expressly permits proof through either equivalent entropy form, so such a reservoir is sufficient but not necessary.

The scope is important. Davis's contradiction hypothesis is $h\ge\alpha$, where $\alpha$ is the largest real root of $F(h)=h^3-4h+2$. The full chain forces

$$h=\alpha,\qquad q=2,\qquad y=h,\qquad x_s=x_u=x_v=1.$$

The argument below closes that branch uniformly for available $r\notin F_0\cup\{s,u\}$ in Davis's original smaller-height range. (I write $F_0$ for the exceptional parameter set, to distinguish it from the cubic $F(h)$.) It does **not** assert the stronger, separately imposed below-cubic scalar regime $1<h<\alpha$. In that regime the old cut has the positive deficit recorded in Section 7.

The source graph entropy inequality and extremal-sequence construction are used as source facts from `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`. The recovery, saturation, endpoint, and degree-stratified deductions are written out here rather than inferred from a local entropy model.

## 1. Premises and notation

Let $G$ be an extremal graph sequence, with unique line directions,

$$|G|=M^{h+o(1)},\qquad |P_t(G)|\le M^{1+o(1)}$$

uniformly for available $t$ in the growing-height range. Normalize asymptotic entropies by $\log M$, and put $x_t=H(P_t(L))$ for a uniform line $L$ on $G$. Thus $H(L)=h+o(1)$ and $x_t\le1+o(1)$ for available $t$.

The source entropy input is: for every $\gamma>h$ there is a fixed finite parameter set $R$ such that, for every random line $L$ supported on a graph and every finite random variable $O$,

$$H(L\mid O)\le\gamma\max_{t\in R}H(P_t(L)\mid O).\tag{1.1}$$

Bounded translates of $R$ may be used to avoid boundedly many exceptional parameters.

On Davis's contradiction branch, $1<\alpha\le h\le2$ and $q\le2$. Take $B$ uniform on $G$. For available $s\ne v$, choose $A,C$ independently and uniformly, conditional on $B$, from the respective $P_s(B)$- and $P_v(B)$-fibers. Both marginals are uniform on $G$. On the maximizing subsequence, $q$ is the moving-triple supremum of all $Q$ pair entropies; the selected triple attains $q+o(1)$, and every other available moving triple has pair entropy at most $q+o(1)$.

For available $u\ne s$, nonzero small $c$, and $r\ne s,u$, define

$$X=P_u(A),\quad D=d(C),\quad Y=X+cD,\quad Z_r=P_r(A),$$

$$\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.$$

Also write $V=P_v(B)$ and

$$y=H(Y),\quad a_y=H(A\mid Y),\quad b_u=H(X\mid Y),$$

$$b_r=H(Z_r\mid Y),\quad w_r=H(A\mid Z_r,Y).$$

The required uniform range is Davis's: $r$ is available, $r\notin F_0\cup\{s,u\}$, $\operatorname{ht}(r)\le T'$, with $T'\to\infty$ and $\log T'=o(\log T)$. Bounded field operations keep the associated parameters small.

## 2. Exact recovery maps and chain entropies

Conditional independence and uniform sampling give

$$H(A,B)=2h-x_s+o(1),\qquad H(B,C)=2h-x_v+o(1),$$

$$H(A,B,C)=3h-x_s-x_v+o(1).\tag{2.1}$$

Direction uniqueness makes $C$ and $D$ information-equivalent. The following recoveries are exact for every finite chain:

* $(A,Y)$ determines $D=(Y-X)/c$, hence $C$. Since $s\ne v$, the two values $P_s(A)$ and $P_v(C)$ then determine $B$. Conversely $(A,B,C)$ determines $(A,Y)$. Therefore

  $$H(A,Y)=H(A,B,C),\qquad a_y=3h-x_s-x_v-y+o(1).\tag{2.2}$$

* $(X,Y)$ and $(X,D)$ determine one another. Hence $b_u=H(D\mid Y)$.
* If $r\ne u$, then $(Z_r,X)$ determines $A$. Conditional on $(Z_r,Y)$, each of $A,X,D$ determines the others: $A$ determines $X,D$; $D,Y$ determine $X$; and $X,Z_r$ determine $A$. Thus

  $$w_r=H(X\mid Z_r,Y)=H(D\mid Z_r,Y),$$

  $$\boxed{a_y=b_r+w_r},\qquad
  \boxed{I(Z_r;D\mid Y)=b_u-w_r}.\tag{2.3}$$

* $V$ is a function of $D$. Moreover $X$ and $D$ are independent conditional on $V$: for each fixed $B=b$, the law of $C$ depends only on $V=P_v(b)$, so averaging the original product law over a $V$-fiber factorizes. Also $H(D\mid V)=h-x_v+o(1)$. Consequently

  $$H(X,D)=H(X,V,D)=H(X,V)+H(D\mid V)
  =q+h-x_v+o(1)\tag{2.4}$$

  on the maximizing triple.

These are all the recovery and conditional-independence inputs used below; no unconditional-to-conditional data-processing claim is made.

For the projective recovery, put

$$\alpha_r=\frac{u-s}{r-s},\qquad \beta_r=\frac{r-u}{r-s}.$$

Affine interpolation on $A$ gives $X=\alpha_rZ_r+\beta_rP_s(B)$, and therefore

$$\boxed{Y=\alpha_rZ_r+\beta_rW_r}.\tag{2.5}$$

Both coefficients are nonzero. Thus $(Z_r,Y)$ and $(Z_r,W_r)$ determine one another exactly and

$$H(Z_r,Y)=H(Z_r,W_r).\tag{2.6}$$

## 3. First cut, using moving $q$-maximality

For any nonzero small $\lambda$, put $W=P_s(B)+\lambda D$ and $z=H(W)$. Given $(B,W)$ one recovers $D$, hence $C$, so

$$H(B\mid W)=2h-x_v-z+o(1).\tag{3.1}$$

For $t\ne s,v$, define

$$t'=v+\lambda\frac{t-v}{t-s}.$$

Direct affine expansion yields

$$W=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C).\tag{3.2}$$

Hence, whenever $t,t'$ are available,

$$H(P_t(B),W)\le H(P_t(B),P_{t'}(C))=Q(v;t',t)\le q+o(1).\tag{3.3}$$

The last inequality is the essential use of the **moving** $q$-supremum, not merely subadditivity.

For fixed $\gamma>h$, choose a bounded translate of the finite witness in (1.1) avoiding $s,v,F_0$ and the inverse images of the bounded exceptions under $t\mapsto t'$. Applying (1.1) to $B$ conditional on $W$ gives

$$2h-1-z\le\gamma(q-z)+o(1).$$

After letting $\gamma\downarrow h$,

$$\boxed{z\le z_0+o(1),\qquad z_0=\frac{hq-2h+1}{h-1}}.\tag{3.4}$$

This estimate is uniform for nonzero small $\lambda$ in the required moving-height family. Otherwise a fixed-margin bad subsequence $\lambda_n$ could be selected. The same fixed finite witnesses and translates apply along that subsequence; the resulting $t'_n$ remain small and available, and the moving-triple supremum still gives (3.3). Repeating the deduction on the bad subsequence is a contradiction. This is the required worst-witness argument, not an unjustified fixed-to-moving limit.

## 4. The full branch saturates at the cubic

First, $(X,Y)$ determines $D,C,V$, and conditioning on $(X,Y)$ is stronger than conditioning on $(X,V)$. Thus (2.1)--(2.2) imply

$$a_y\le x_u+2h-x_s-q+o(1),$$

and hence

$$y\ge h+q-x_u-x_v+o(1).\tag{4.1}$$

Next apply (1.1) to $A\mid Y$, with a finite witness whose members satisfy (2.6), (3.4), and the outer projection cap. Since

$$H(Y,Z_r)\le H(Z_r)+H(W_r)\le1+z_0+o(1),\tag{4.2}$$

we obtain, after $\gamma\downarrow h$ and $x_s+x_v\le2+o(1)$,

$$3h-2-y\le h(1+z_0-y)+o(1).\tag{4.3}$$

Put $\rho=2-q\ge0$. Substitution of $z_0$ into (4.1)--(4.3) gives

$$h-\rho+o(1)\le y\le
 h-\frac{F(h)}{(h-1)^2}-\frac{h^2\rho}{(h-1)^2}+o(1),$$

and therefore

$$F(h)+(2h-1)\rho\le o(1).\tag{4.4}$$

On Davis's hypothesis $h\ge\alpha$ both terms are asymptotically nonnegative: $F'(h)=3h^2-4>0$ on $[\alpha,2]$, so $F(h)\ge0$, and $\rho\ge0$. Hence $F(h)=0$, $\rho=0$, and therefore $h=\alpha$ and $q=2$. Now (4.1) and the upper bound give $y=h+o(1)$. Since

$$2+o(1)=q=H(X,V)\le x_u+x_v+o(1)\le2+o(1),$$

the outer caps force $x_u=x_v=1+o(1)$. For the remaining projection, the unweakened form of (4.3) is $a_y\le h(1+z_0-y)+o(1)$. At the saturated values its right side is $h(1+1/(h-1)-h)=2h-2$ by the cubic, whereas (2.2) gives $a_y=2h-1-x_s+o(1)$. Thus $x_s\ge1+o(1)$, and the outer cap gives $x_s=1+o(1)$. Therefore

$$\boxed{a_y=2h-2+o(1)},\qquad z_0=\frac1{h-1}.$$

Finally (2.4), $H(X,Y)=H(X,D)$, and $y=h+o(1)$ give

$$\boxed{b_u=1+o(1)}.\tag{4.5}$$

## 5. Reverse-fiber closure, uniformly in $r$

At saturation define

$$a=2h-2,\qquad b^*=1+z_0-h=1+\frac1{h-1}-h.$$

The cubic gives the exact identity

$$\boxed{b^*-\frac ah=-\frac{F(h)}{h(h-1)}=0}\tag{5.1}$$

at $h=\alpha$. For every $r$ in the stated range, (4.2), $y=h+o(1)$, and uniformity of the first cut yield

$$b_r=H(Y,Z_r)-H(Y)\le b^*+o(1)=a_y/h+o(1).$$

The exact recovery identity $a_y=b_r+w_r$ therefore gives

$$\boxed{w_r\ge(1-1/h)a_y+o(1)}\tag{5.2}$$

uniformly in Davis's original smaller-height range. Equivalently, by (2.3) and (4.5),

$$\boxed{I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1)}.\tag{5.3}$$

Every full-chain premise has been used: $q$-maximality in (3.3), outer caps in (4.2) and the saturation values, moving-height uniformity in (3.4) and (5.2), conditional independence in (2.1) and (2.4), direction uniqueness and all recovery maps in Section 2.

## 6. Degree-stratified legal-walk count

Fix $r$ and write $O=(Z_r,W_r)$. In this section $H_{\mathrm{nat}}$ denotes ordinary unnormalized entropy, while $w_r$ and $a_y$ retain the normalized meaning of Sections 1--5. By (2.5), $O$ and $(Z_r,Y)$ are information-equivalent. Given $O$, a legal reconstructed walk $\Xi=(A,B,C)$ is uniquely determined by $A$: $Y$ is recovered from $O$, and $(A,Y)$ recovers $D,C,B$ by Section 2. Conversely every legal walk determines $A$. Hence the genuine posterior on legal walks satisfies the exact finite identity

$$H_{\mathrm{nat}}(\Xi\mid O)
=H_{\mathrm{nat}}(A\mid Z_r,Y)=w_r\log M.\tag{6.1}$$

For a legal walk $\xi$, let $d_s(\xi)$ and $d_v(\xi)$ be the two meeting-fiber degrees. The chain sampling probability is proportional to $(d_s(\xi)d_v(\xi))^{-1}$. Define

$$J_\xi=(\lfloor\log_2d_s(\xi)\rfloor,\lfloor\log_2d_v(\xi)\rfloor),$$

and let $L_{O,j}$ count legal candidates in stratum $J=j$ within output fiber $O$. Within one stratum, each degree ratio is less than $2$, so the unnormalized posterior-weight ratio is less than $4$. Consequently the largest normalized atom is at most $4/L_{O,j}$, and, whenever $L_{O,j}>0$,

$$\log L_{O,j}-\log4\le H_{\mathrm{nat}}(\Xi\mid O,J=j)\le\log L_{O,j}.\tag{6.2}$$

Zero-count strata have probability zero and use $\log0=0$ only as a bookkeeping convention. Taking expectations under the genuine sampled-walk law and using $H_{\mathrm{nat}}(\Xi,J\mid O)=H_{\mathrm{nat}}(J\mid O)+H_{\mathrm{nat}}(\Xi\mid O,J)$ gives

$$\boxed{\mathbb E\log L_{O,J}-\log4
\le H_{\mathrm{nat}}(\Xi\mid O)
\le\mathbb E\log L_{O,J}+H_{\mathrm{nat}}(J)}.\tag{6.3}$$

Each degree lies in $\{1,\dots,|G|\}$, so

$$H_{\mathrm{nat}}(J)\le2\log(1+\lfloor\log_2|G|\rfloor).$$

Since $|G|=M^{h+o(1)}$, both additive errors are $O(\log\log|G|)=o(\log M)$. Thus (5.2), (6.1), and (6.3) imply the requested weighted count, uniformly in $r$:

$$\boxed{\mathbb E\log L_{Z_r,W_r,J}
\ge(1-1/h)a_y\log M+o(\log M)}.\tag{6.4}$$

The frozen statement writes $a_y=H_{\mathrm{nat}}(A\mid Y)/\log M+o(1)$; on this branch $a_y=2h-2+o(1)$. Thus multiplying (5.2) by $\log M$ and inserting (6.1)--(6.3) gives exactly (6.4). There is no hidden degree-regularity assumption and no additional positive-margin hypothesis: the dyadic loss is only $o(\log M)$.

## 7. Why no full-premise countermodel survives; below-cubic boundary

An exact family satisfying all the premises in Sections 1--4 and violating (6.4) would contradict the implications (5.2) and (6.3). Thus the requested full-premise countermodel does not exist on the literal Davis branch. XOR laws, finite-field two-cap models, and models without the moving $q$-supremum do not test this implication.

For scope control, suppose one separately imposes $q=2$, $y=h$, and $x_s=x_u=x_v=1$ at $1<h<\alpha$. The old cut still gives $b_r\le b^*+o(1)$, but now

$$\delta(h):=b^*-\frac ah=-\frac{F(h)}{h(h-1)}>0,$$

so it proves only

$$w_r\ge(1-1/h)a-\delta(h)+o(1),\qquad a=2h-2.$$

At $h=5/3$, the proved lower exponent is $1/2$, the requested exponent is $8/15$, and $\delta=1/30$. This report makes no claim about that stronger regime. The preserved local graph model realizing a deficit deliberately fails the available outer cap and growing-height/full-$q$ premises; it is an adverse control, never a counterexample to (6.4).

The parameter exclusions are also genuine. At $r=u$, the exact recoveries give $w_u=H(A\mid X,D)=2h-3+o(1)$, while

$$(1-1/h)(2h-2)-(2h-3)=\frac{2-h}{h}>0.$$

Thus the requested lower bound cannot be extended to $r=u$. At $r=s$, the projective formulas divide by $r-s$. Neither excluded endpoint is silently included in (5.2) or (6.4).

## 8. Mandatory common-shift audit (and a convention warning)

The entropy proof above uses no shift argument. For completeness, fix $Z_r=P_r(A)$ and put $\xi_0=P_s(A)=P_s(B)$ and $\xi=\xi_0+t=P_s(B_t)=P_s(A_t)$. The two anchors at $s,r$ and affine interpolation always give

$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t.\tag{8.1}$$

In particular

$$P_u(A_t)=P_u(A)+\frac{r-u}{r-s}t.$$

Fixing $W_r$ gives $P_s(B_t)+\lambda d(C_t)=P_s(B)+\lambda d(C)$, hence

$$d(C_t)=d(C)-t/\lambda,\qquad \lambda=c(r-s)/(r-u).$$

Since $c/\lambda=(r-u)/(r-s)$,

$$\boxed{P_u(A_t)+c\,d(C_t)=P_u(A)+c\,d(C)=Y}\tag{8.2}$$

exactly.

There is a sign-convention inconsistency in the campaign instructions that must not be hidden. Under the convention $P_\ell(a,d)=a-\ell d$, (8.1) gives the stipulated

$$d(A_t)=d(A)+t/(r-s).$$

Under the pinned source `strict.md` and round-06 control convention $P_\ell(a,d)=a+\ell d$, exactly the same anchors give instead

$$d(A_t)=\frac{P_r(A_t)-P_s(A_t)}{r-s}=d(A)-t/(r-s).$$

Thus the mandated plus sign is valid only after explicitly using the former direction convention; it is not valid in the source's $a+\ell d$ convention. Equations (8.1)--(8.2), which are what enter $Y$, hold in either convention. No conclusion in Sections 3--6 depends on $d(A_t)$ or mixes these conventions.

## 9. Distinct-projection collision and roster audit

Fix $Y=y$ and a bin pair $j$. Every legal walk in this population is uniquely determined by its first line $A$. Two distinct affine lines agree at at most one projection parameter. Therefore, for any finite parameter set $R$,

$$\boxed{\sum_{r\in R}\sum_z\binom{L_{r,z,y,j}}2
\le\binom{L_{y,j}}2}.\tag{9.1}$$

This is an exact upper collision budget, not a reverse-fiber lower bound. A fixed finite Davis witness $R$ contributes only an $O(1)$ number of colors. By contrast, the full smaller-height available family cannot be called polynomial-sized in $M$ without a separate proved relation between its roster size, $T'$, and $M$; $\log T'=o(\log T)$ alone is not such a relation. No sum over a growing roster is used in the proof above, so no such extra hypothesis is smuggled into (6.4).

## 10. Controls and claim boundary

`controls.py` in this member directory checks the exact projective and common-shift identities in both direction conventions, the saturation and below-cubic algebra, and the degree-stratified inequalities on an enumerated finite chain. `controls.out` records its run. `Algebra.lean` independently checks the central scalar and affine identities; `lean.out` records the compiler run. These are algebra/finite controls, not computer tests of the universal asymptotic implication. The universal steps are the displayed entropy deductions from the pinned full-chain source hypotheses.

No common-shift reservoir, below-cubic theorem, stronger finite-graph exponent, or solution of Green 37 is claimed.
