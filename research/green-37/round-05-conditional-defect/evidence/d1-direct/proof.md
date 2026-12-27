# Conditional reverse fiber: closure at the cubic endpoint and the exact remaining deficit

## Outcome and scope

This note proves the requested uniform reverse-fiber estimate on the full maximizing Davis branch, where the extremal hypotheses force

$$h=\alpha,\qquad \alpha^3-4\alpha+2=0,\qquad q=2,\qquad y=h.$$

No additional premise is used on that branch. The proof does **not** use the false implication $I(Z;D\mid Y)\le I(Z;D)$. Instead, q-maximality is used in Davis's first cut to bound the joint entropy $H(Y,P_r(A))$; subtracting $H(Y)$ then bounds the conditional projection entropy directly.

For a formally assigned saturated scalar branch with $1<h<\alpha$, $q=2$, $y=h$, and $x_s=x_u=x_v=1$, the same argument gives only

$$w_r\ge (1-1/h)a_y-\delta(h)+o(1),\qquad
\delta(h)=-\frac{h^3-4h+2}{h(h-1)}>0.$$

Thus the below-cubic assertion is not closed here. Section 6 gives an exact entropy-deficit condition equivalent to the assertion, and Section 7 records an exact local graph/distribution adverse control attaining the gap at $h=5/3$. That control is not a full-premise counterexample. No stronger finite graph exponent and no solution of Green 37 are claimed.

Throughout, the required smaller-height range is Davis's range

$$r\text{ available},\quad \operatorname{ht}(r)\le T',\qquad
r\notin F\cup\{s,u\},\qquad \log T'=o(\log T).$$

This is the range used in source (7) and in the subsequent fiber lifting. The identity $a_y=b_r+w_r$ itself needs only $r\ne u$, but the displayed second-cut decomposition divides by $r-s$; this note does not silently include the deliberately excluded joining parameter $r=s$.

## 1. Source hypotheses and chain notation

All entropies below are normalized by $\log M$. The following are source hypotheses, not new scalar assignments.

1. $G$ is an extremal graph sequence: $H(L)=h+o(1)$ for $L$ uniform on $G$, and every available projection satisfies $x_t:=H(P_t(L))\le1+o(1)$, uniformly over the stated growing-height family.
2. For every fixed $\gamma>h$ there is a fixed finite witness set $R$ such that, for a random line $L$ supported on a graph and every finite random variable $W$,
   $$H(L\mid W)\le\gamma\max_{t\in R}H(P_t(L)\mid W).$$
   Bounded translates of $R$ may be used to avoid boundedly many exceptional parameters.
3. $B$ is uniform on $G$. Given $B$, the lines $A,C$ are independent and uniform on the respective fibers through $P_s(B)$ at $s$ and through $P_v(B)$ at $v$, with $s\ne v$. Both have uniform marginal law on $G$. Directions are unique on a graph.
4. With $X=P_u(A)$ and $V=P_v(B)$, the maximizing triple satisfies $Q(s;u,v)=H(X,V)=q+o(1)$. On the chosen maximizing subsequence, every other available moving triple has the corresponding pair entropy at most $q+o(1)$. This includes triples whose parameters move along a further subsequence.

Write $D=d(C)$, $Y=X+cD$ with $c\ne0$, $Z_r=P_r(A)$, and

$$a_y=H(A\mid Y),\quad b_u=H(X\mid Y)=H(D\mid Y),\quad
b_r=H(Z_r\mid Y),\quad w_r=H(A\mid Z_r,Y).$$

The chain sampling rule and conditional independence give

$$H(A,B)=2h-x_s+o(1),\qquad H(B,C)=2h-x_v+o(1),$$
$$H(A,B,C)=3h-x_s-x_v+o(1).\tag{1.1}$$

Direction uniqueness makes $C$ and $D=d(C)$ information-equivalent. Also $V=P_v(C)$ is determined by $C$, hence by $D$.

### Recovery maps used below

* $(A,Y)$ determines $D=(Y-X)/c$, hence $C$. It then determines $B$ from the two distinct projections $P_s(B)=P_s(A)$ and $P_v(B)=P_v(C)$. Conversely the chain determines $Y$. Therefore
  $$H(A,Y)=H(A,B,C),\qquad a_y=3h-x_s-x_v-y+o(1).\tag{1.2}$$
* $(X,Y)$ and $(X,D)$ determine one another, so $H(X,Y)=H(X,D)$ and $H(X\mid Y)=H(D\mid Y)$.
* For $r\ne u$, $(Z_r,X)$ determines $A$ by two projections at distinct parameters. Given $(Z_r,Y)$, the variables $A,X,D$ have the same residual information: $A$ determines $X,D$; $D,Y$ determine $X$; and $X,Z_r$ determine $A$. Consequently
  $$w_r=H(X\mid Z_r,Y)=H(D\mid Z_r,Y).\tag{1.3}$$
* Since $Z_r$ is a function of $A$, the chain rule gives the exact identity
  $$\boxed{a_y=b_r+w_r\qquad(r\ne u).}\tag{1.4}$$
  Equivalently, $I(Z_r;D\mid Y)=b_u-w_r$.

Finally, $X$ and $D$ are independent given $V$. To see the averaging step explicitly, $C$'s conditional law given $B=b$ depends only on $V=P_v(b)$; averaging the product law of $(A,C)$ given $B$ over a fixed $V$-fiber therefore factorizes the conditional law of $(X,D)$. Since $V$ is a function of $D$ and $H(D\mid V)=h-x_v+o(1)$,

$$H(X,D)=H(X,V,D)=H(X,V)+H(D\mid V)
       =q+h-x_v+o(1).\tag{1.5}$$

## 2. Q-maximality in the first cut

Let $\lambda\ne0$ be small, put

$$W=P_s(B)+\lambda D,\qquad z=H(W).$$

Given $(B,W)$, one recovers $D$ and hence $C$; conversely $(B,C)$ determines $W$. Thus

$$H(B\mid W)=H(B,C)-H(W)=2h-x_v-z+o(1).\tag{2.1}$$

For $t\ne s,v$, define

$$t'=v+\lambda\frac{t-v}{t-s}.$$

The affine identities for the two meeting lines give exactly

$$W=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C).\tag{2.2}$$

Therefore

$$H(P_t(B),W)\le H(P_t(B),P_{t'}(C))
=Q(v;t',t)\le q+o(1),\tag{2.3}$$

whenever $t,t'$ are available. This is the essential use of q-maximality: it bounds a joint entropy involving $W$, before any conditioning on $Y$.

For fixed $\gamma>h$, choose a bounded translate of its finite witness so that every $t$ is available and every $t'$ is available. The inverse image under the nonconstant fractional-linear map $t\mapsto t'$ of the bounded exceptional set is bounded, so such a translate exists. Applying the extremal entropy inequality to $B$ conditioned on $W$ gives

$$H(B\mid W)\le\gamma\max_t H(P_t(B)\mid W)
\le\gamma(q-z)+o(1).$$

Using (2.1), $x_v\le1+o(1)$, and then letting $\gamma\downarrow h$ yields

$$2h-1-z\le\gamma(q-z)+o(1),\qquad
\boxed{z\le z_0+o(1),\quad z_0:=\frac{hq-2h+1}{h-1}.}\tag{2.4}$$

### Moving-height uniformity

The bound (2.4) is uniform over nonzero small $\lambda$. Otherwise, for some fixed margin, choose a bad moving sequence $\lambda_n$. The witness sets and the finite collection of needed translates are fixed for a fixed $\gamma$; after passing to a subsequence, the same translate works. The resulting $t'_n$ are small and outside the bounded exceptions, so the moving-triple q-supremum still gives (2.3) with $o(1)$. Repeating the deduction along that sequence contradicts badness. Choosing $\gamma$ sufficiently close to $h$ before this argument makes the loss smaller than the fixed margin.

This worst-witness argument is important: the proof does not reinterpret a fixed-$\lambda$ estimate as an unproved uniform one.

## 3. The second cut and saturated scalar values

For available $r\ne s,u$, define

$$\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD,\qquad z_r=H(W_r).$$

Bounded field operations keep $\lambda_r$ small whenever $r$ belongs to the required smaller-height family. The affine identity is

$$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r.\tag{3.1}$$

Consequently, by (2.4) and the outer projection cap,

$$\boxed{H(Y,Z_r)\le H(W_r)+H(Z_r)\le1+z_0+o(1)}\tag{3.2}$$

uniformly in that family.

For completeness, here is the source's saturation deduction. First, $(X,Y)$ determines $D,C,V$, and conditioning on $(X,Y)$ is stronger than conditioning on $(X,V)$. Hence

$$H(A,B,C)\le H(X,Y)+H(A,B\mid X,V)
\le y+x_u+2h-x_s-q+o(1).$$

Together with (1.1)--(1.2), this gives

$$a_y\le x_u+2h-x_s-q+o(1),\qquad
 y\ge h+q-x_u-x_v+o(1).\tag{3.3}$$

Next apply the extremal entropy inequality to $A\mid Y$, using a finite witness whose members obey (3.2). After $\gamma\downarrow h$,

$$3h-2-y\le h(1+z_0-y)+o(1).\tag{3.4}$$

Put $\rho=2-q\ge0$ and $F(h)=h^3-4h+2$. Substitution of $z_0$ into (3.3)--(3.4) gives

$$h-\rho+o(1)\le y\le
 h-\frac{F(h)}{(h-1)^2}-\frac{h^2\rho}{(h-1)^2}+o(1),$$

and therefore

$$F(h)+(2h-1)\rho\le o(1).$$

On Davis's extremal branch $h\ge\alpha$, both terms are nonnegative. Thus $F(h)=\rho=0$, namely $h=\alpha$ and $q=2$. It follows that $y=h+o(1)$. Since $q=H(X,V)+o(1)\le x_u+x_v+o(1)$ and $x_u,x_v\le1+o(1)$, also $x_u=x_v=1+o(1)$. At these values $z_0=1/(h-1)$. Substitution into the unweakened form of (3.4), namely $a_y\le h(1+z_0-y)+o(1)$, together with $a_y=2h-1-x_s+o(1)$ and the cubic identity checked in Section 8, gives $x_s\ge1+o(1)$; the outer cap gives equality. Therefore

$$\boxed{a_y=2h-2+o(1),\qquad b_u=1+o(1),}\tag{3.5}$$

where the second equality follows from (1.5) and $H(X,Y)=H(X,D)$.

## 4. Closure on the full Davis branch

Set

$$b^*=1+z_0-h=1+\frac1{h-1}-h.$$

At $h=\alpha$, the cubic gives

$$h b^*=2h-2=a,\qquad a:=2h-2,$$

so $b^*=a/h$. For every available $r$ in the required smaller-height family outside $\{s,u\}$, (3.2) and $y=h+o(1)$ yield

$$\boxed{b_r=H(Y,Z_r)-H(Y)\le b^*+o(1)=a/h+o(1).}\tag{4.1}$$

The bound is uniform because (2.4) and the outer caps are uniform. The exact recovery identity (1.4) now gives

$$w_r=a_y-b_r\ge a-a/h+o(1)=(1-1/h)a+o(1).$$

Since $a_y=a+o(1)$, this is exactly

$$\boxed{w_r\ge(1-1/h)a_y+o(1)}\tag{4.2}$$

uniformly on Davis's required smaller-height range. Equivalently,

$$I(Z_r;D\mid Y)=b_u-w_r\le b_u-(1-1/h)a_y+o(1).$$

This closes the target on the full maximizing extremal branch used in Davis's finite-slope proof. It also explains why the unconditional statement $I(Z_u;D)=0$ was never asked to do the conditional work: the conditional estimate comes from (3.2).

## 5. What the same argument proves below the cubic

Suppose, as a separate formal scalar regime, that $q=2$, $y=h$, $x_s=x_u=x_v=1$, and $a_y=a=2h-2$, but do not assume $F(h)=0$. Equations (3.2) and (1.4) still give

$$b_r\le b^*+o(1),\qquad w_r\ge a-b^*+o(1).$$

The exact gap is

$$\boxed{\delta(h):=b^*-a/h=-\frac{F(h)}{h(h-1)}.}\tag{5.1}$$

Hence

$$\boxed{w_r\ge(1-1/h)a-\delta(h)+o(1).}\tag{5.2}$$

For $1<h<\alpha$, $F(h)<0$, so $\delta(h)>0$. Thus (2.4) is quantitatively insufficient by exactly $\delta(h)$. One may always intersect the conditional cap with the trivial bound $b_r\le x_r\le1+o(1)$, but that does not remove the positive gap in general.

At $h=5/3$,

$$a=4/3,\qquad b^*=5/6,\qquad a/h=4/5,\qquad
\delta=1/30,$$

so the proved lower bound is $w_r\ge1/2+o(1)$, whereas the target asks for $w_r\ge8/15+o(1)$.

### A numerical observation about q-maximality at q=2

At $q=2$, the moving supremum inequalities $Q\le q+o(1)$ impose no stronger numerical pair-entropy bound than the outer projection caps already do:

$$H(P_t(B),P_{t'}(C))\le x_t+x_{t'}\le2+o(1).$$

The extra information is the maximizing pair's equality $H(X,V)=2+o(1)$, equivalently asymptotic independence of $X,V$. Together with (1.5), this gives $I(X;D)=o(1)$ and $I(Z_u;D)=o(1)$. It does not, by itself, supply a nontrivial new upper bound on every $Q_r$ or a conditional data-processing inequality after $Y$. Any below-cubic proof must therefore extract more than the numerical q-supremum bound used above.

## 6. Exact bottleneck as an entropy deficit

The following reformulation keeps the missing interaction explicit. For fixed $r$, define

$$K_r:=H(Z_r)+H(W_r)-H(Z_r,Y)=x_r+z_r-H(Z_r,Y).$$

Because $Y$ is a function of $(Z_r,W_r)$ by (3.1),

$$0\le H(Z_r,W_r)-H(Z_r,Y),\qquad
0\le H(Z_r)+H(W_r)-H(Z_r,W_r),$$

so $K_r\ge0$. It is the sum of the pair's independence deficit and the information lost when replacing $W_r$ by $Y$ after $Z_r$ is known.

At $y=h$, the definition gives exactly

$$b_r=x_r+z_r-h-K_r.\tag{6.1}$$

Consequently the desired assertion $b_r\le a/h+o(1)$ is **exactly equivalent**, for each $r$, to

$$\boxed{K_r\ge x_r+z_r-h-a/h+o(1).}\tag{6.2}$$

The old cuts provide only $x_r\le1+o(1)$, $z_r\le z_0+o(1)$, and $K_r\ge0$, hence the gap (5.1). In particular, the single uniform additional premise

$$K_r\ge\delta(h)+o(1)\tag{6.3}$$

would suffice below the cubic, but it is stronger than necessary when $x_r$ or $z_r$ is strictly below its cap. Another sufficient, but likewise not necessary, strengthening is

$$z_r\le z_*:=h+1-\frac2h+o(1),\qquad z_0-z_*=\delta(h).\tag{6.4}$$

Thus the precise missing implication is not an unconditional mutual-information estimate. It is the conditional/joint entropy deficit (6.2), or an equivalent bound on $H(Y,Z_r)$. This note neither proves (6.2) from the full hypotheses nor constructs a full-premise law violating it.

## 7. Adverse controls and claim boundaries

1. **XOR control.** Independent uniform bits $X,D$, $Z=X$, $Y=X\oplus D$ satisfy $I(Z;D)=0$ but $I(Z;D\mid Y)=1$. This rules out the shortcut $I(Z;D\mid Y)\le I(Z;D)$. It is not a graph-chain counterexample.
2. **Exact local graph/distribution control at $h=5/3$.** The finite-field construction in `research/green-37/round-03-subextremal-fibers/m1-entropy-counterexample/entropy_lp_counterexample.md` has actual graphs and conditional affine fibers and realizes
   $$H(A\mid Y)=4/3,\qquad H(P_0(A)\mid Y)=1,\qquad
   H(P_1(A)\mid Y)=5/6,$$
   while $a/h=4/5$. Thus the local residual reverse fiber is $1/2$, short of $8/15$ by exactly $1/30$. It also realizes the local dense-relation entropy law (6). The construction deliberately lacks the growing-height all-available-projection caps and the full maximizing $B$-chain. It is an adverse control for the old-cut/one-witness route, **not** a counterexample to the full target.
3. No script in this note tests the universal theorem. The scripts check exact algebra and the preserved finite local model only. No full-premise counterexample has been found.

## 8. Verification

`controls.py` uses SymPy for exact rational arithmetic and symbolic checks of (2.2), (3.1), the saturation identity $hb^*=a$ modulo $F(h)$, and (5.1)--(6.4). It also evaluates the exact $h=5/3$ profile. `local_control.out` records a fresh run of the preserved exhaustive finite-field control cited in Section 7; its own output correctly labels the model local. `Algebra.lean` independently checks the main scalar identities in Lean.

The proof on the $h=\alpha$ branch is a self-contained reconstruction from the frozen source hypotheses. The below-cubic material is a bounded partial result with an explicit missing implication, not a claim that the target is false or that Green 37 is solved.
