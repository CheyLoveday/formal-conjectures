# Conditional reverse fibers: full-chain proof at Davis saturation and a sumset reduction below it

## Status and scope

This note separates two assertions which are easily confused.

1. **Davis's actual saturated branch.** In the argument of `strict.md`, one assumes
   $h\ge\alpha$, where $\alpha^3-4\alpha+2=0$. The two cuts force
   $h=\alpha$, $q=2$, $y=h$, and $x_s=x_u=x_v=1$. On that branch the requested
   reverse-fiber bound follows from the full second cut, uniformly for the
   required available parameters $r\notin F\cup\{s,u\}$. The proof below does
   **not** use the false implication
   $I(Z;D)=0\Rightarrow I(Z;D\mid Y)=0$.
2. **An independently imposed below-cubic saturation hypothesis.** If one
   assumes only
   $$\mathrm{Sat}(h):\qquad q=2,\quad y=h,\quad x_s=x_u=x_v=1$$
   at a fixed $1<h<\alpha$, the old second cut falls short by an explicit
   positive exponent. I do not prove or refute the target under this extra
   below-cubic hypothesis. Instead, I give an exact weighted-sumset
   representation of the full chain and isolate the missing fiber inequality.

Thus this is a complete proof in the actual Davis scope and a bounded partial
result below the cubic. It is not a full-premise counterexample, a new finite
graph exponent, or a solution of Green 37.

## 1. Exact recovery identities for every three-line chain

Write
$$X=P_u(A),\qquad D=d(C),\qquad Y=X+cD,\qquad Z_r=P_r(A),$$
where $c\ne0$ and $r\ne u$. Also put $V=P_v(B)$. The graph-chain recoveries are:

* $(A,Y)$ determines $D$, then $C$ by direction uniqueness, then $B$ from its
  two distinct joining projections; conversely $(A,B,C)$ determines $(A,Y)$.
* $(X,Y)$ and $(X,D)$ determine one another.
* $(Z_r,X)$ determines $A$ because $r\ne u$.

Consequently
$$H(Z_r,D,Y)=H(Z_r,X,D)=H(A,D)=H(A,B,C),\tag{1}$$
and $H(D,Y)=H(X,D)$. Expanding conditional mutual information and using (1)
gives the exact identity
$$\boxed{
 I(Z_r;D\mid Y)=H(Z_r,Y)+H(X,D)-H(Y)-H(A,B,C).
}\tag{2}$$
This holds before normalization and without saturation.

Now define
$$a_y=H(A\mid Y),\quad b_u=H(X\mid Y)=H(D\mid Y),\quad
b_r=H(Z_r\mid Y),\quad w_r=H(A\mid Z_r,Y).$$
For $r\ne u$, the recoveries also give
$$w_r=H(X\mid Z_r,Y)=H(D\mid Z_r,Y),\qquad a_y=b_r+w_r.\tag{3}$$
Hence
$$I(Z_r;D\mid Y)=b_u-w_r.\tag{4}$$

## 2. The full second cut closes the actual Davis branch

Under $\mathrm{Sat}(h)$, the chain entropies are
$$H(A,B,C)=3h-2+o(1),\qquad H(X,D)=h+1+o(1),
\qquad H(Y)=h+o(1).$$
Therefore $a_y=2h-2+o(1)$ and $b_u=1+o(1)$, and (2) simplifies to
$$I(Z_r;D\mid Y)=H(Z_r,Y)+3-3h+o(1)
                 =b_r+3-2h+o(1).\tag{5}$$
It follows that the three forms of the target are equivalent:
$$w_r\ge(1-1/h)a_y+o(1)
\iff b_r\le a_y/h+o(1)
\iff H(Z_r,Y)\le h+a_y/h+o(1).\tag{6}$$

For completeness, here is the full-chain joint cap. For
$r\notin F\cup\{s,u\}$ in the smaller-height available range, put
$$\lambda_r=c\frac{r-s}{r-u},\qquad W_r=P_s(B)+\lambda_rD.$$
To recall the first-cut derivation, take any nonzero small $\lambda$ and put
$W=P_s(B)+\lambda D$, $z=H(W)$. Given $(B,W)$ one recovers $C$, so
$$H(B\mid W)=2h-x_v-z+o(1)\ge2h-1-z+o(1).$$
For $t\ne s,v$, define
$$t'=v+\lambda\frac{t-v}{t-s}.$$
The line-chain coordinates give
$$W=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C).$$
Consequently $H(P_t(B),W)=H(P_t(B),P_{t'}(C))$. A bounded translate of the
finite witness for the graph entropy inequality can avoid the bounded
exception set and its inverse images under $t\mapsto t'$. On the maximizing
subsequence, the $q$-supremum therefore gives
$H(P_t(B),W)\le q+o(1)$ for every parameter in that translated witness.
Applying the conditional graph entropy inequality to $B$, conditioned on $W$,
and then letting its exponent $\gamma\downarrow h$, yields
$$2h-1-z\le\gamma(q-z)+o(1),\qquad
z\le z_0+o(1),\qquad z_0=\frac{hq-2h+1}{h-1}.$$
This is the moving-maximizing-triple first cut. The same worst-parameter
subsequence argument makes the estimate uniform for nonzero $\lambda$ in the
required small-height range. Taking $\lambda=\lambda_r$ gives
$H(W_r)\le z_0+o(1)$ uniformly. At $q=2$ this is $z_0=1/(h-1)$. The outer
extremal-sequence cap gives $H(Z_r)\le1+o(1)$. Moreover,
$$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r,\tag{7}$$
so
$$H(Z_r,Y)\le H(Z_r)+H(W_r)\le1+\frac1{h-1}+o(1).$$
Since $H(Y)=h+o(1)$,
$$b_r\le b_{\rm old}+o(1),\qquad
b_{\rm old}=1+\frac1{h-1}-h.\tag{8}$$
The source's worst-parameter subsequence argument makes this uniform on the
same smaller-height range used in (7) there.

The exact algebraic identity is
$$b_{\rm old}-\frac{2h-2}{h}
 =-\frac{h^3-4h+2}{h(h-1)}.\tag{9}$$
In Davis's actual saturated branch $h^3-4h+2=0$, so (8) is exactly
$b_r\le a_y/h+o(1)$. Equation (3) then yields, uniformly,
$$\boxed{w_r\ge(1-1/h)a_y+o(1)}.$$
Equivalently, by (4),
$$I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1).$$
This uses the extremal caps, moving-height uniformity, the maximizing chain
and $q$-supremum, conditional independence in the first cut, direction
uniqueness, and all the recovery maps in Section 1. It does not make any
data-processing claim after conditioning on $Y$.

## 3. The precise below-cubic deficit

Below the cubic, $\mathrm{Sat}(h)$ is an **added hypothesis**, not a conclusion
of Davis's saturation step. Put
$$F(h)=h^3-4h+2,\qquad R=(1-1/h)(2h-2).$$
For $1<h<\alpha$, $F(h)<0$, so the quantity
$$\delta(h):=-\frac{F(h)}{h(h-1)}>0\tag{10}$$
is exactly the shortfall of the old cut:
$$b_{\rm old}=\frac{a_y}{h}+\delta(h),\qquad
 a_y-b_{\rm old}=R-\delta(h).$$
Thus the old argument proves only $w_r\ge R-\delta(h)+o(1)$. A sufficient
stronger first-cut bound for the parameters occurring in Section 2 is
$$H(W_r)\le z_*(h)+o(1),\qquad z_*(h)=h+1-\frac2h,\tag{11}$$
because $z_0-z_*=\delta(h)$. Condition (11) is sufficient for the target, but
is not asserted to be necessary: the exact equivalent statement is the joint
cap in (6), not an entropy bound on $W_r$ alone.

There is a useful exact accounting of the slack in the old proof. The
coordinate identity (7) makes $(Z_r,Y)$ and $(Z_r,W_r)$ information-equivalent.
Put $x_r=H(Z_r)$, $z_r=H(W_r)$, and define the cross-information
$$K_r:=I(Z_r;W_r)=x_r+z_r-H(Z_r,Y)\ge0.$$
Under $\mathrm{Sat}(h)$,
$$b_r=x_r+z_r-h-K_r+o(1),$$
and hence the target is exactly
$$\boxed{K_r\ge x_r+z_r-h-\frac{2h-2}{h}+o(1).}\tag{12}$$
The old proof discards $K_r$. In the near-extremal case
$x_r=1+o(1)$ and $z_r=z_0+o(1)$, the required bound is precisely
$K_r\ge\delta(h)+o(1)$. Thus the missing below-cubic step can equally be
phrased as a positive cross-information lemma; improving $z_r$ alone is only a
sufficient alternative.

At $h=5/3$, for example,
$$a_y=\frac43,\quad R=\frac8{15},\quad b_{\rm old}=\frac56,
\quad \frac{a_y}{h}=\frac45,\quad\delta=\frac1{30}.$$
The old reverse-fiber lower bound is $1/2$, while the requested bound is
$8/15$.

Also, at $q=2$ the upper $q$-maximality constraint for a nonmaximizing $r$ is
scalarly vacuous:
$$Q_r:=H(Z_r,V)\le H(Z_r)+H(V)\le x_r+x_v\le2=q.$$
Any genuine improvement must therefore use the selected maximizing law or the
growing-height geometry, not merely restate $Q_r\le q$.

## 4. Exact conditional independence and weighted-sumset representation

The following representation uses the actual chain sampling, not just an
entropy relaxation.

**Lemma (exact factorization).** $A$ and $D$ are independent conditional on
$V$.

**Proof.** Condition on $V=v$. For every possible $B=b$ in this fiber, the law
of $C$ is uniform on the lines through $v$ at parameter $v$, so it depends
only on $v$, not otherwise on $b$. By construction, $A$ and $C$ are
conditionally independent given $B=b$. Hence
$$\Pr(A=a,C=c\mid B=b)=\Pr(A=a\mid B=b)\Pr(C=c\mid V=v).$$
Averaging over $B$ inside the fiber $V=v$ factorizes into
$\Pr(A=a\mid V=v)\Pr(C=c\mid V=v)$. Since $D=d(C)$ determines $C$ by direction
uniqueness, this proves the claim. $\square$

For each occurring $v$, define probability mass functions
$$\nu_v(a)=\Pr(A=a\mid V=v),\qquad
\mu_v(d)=\Pr(D=d\mid V=v).$$
Because $c\ne0$, the lemma gives the exact joint-mass formula
$$\boxed{
 \Pr(A=a,V=v,Y=y)=\Pr(V=v)\,\nu_v(a)\,
 \mu_v\!\left(\frac{y-P_u(a)}c\right).
}\tag{13}$$
Dividing by $\Pr(Y=y)$ gives the complete conditional law used in the target.
In particular, the $Y$-fibers are not arbitrary entropy assignments: they are
weighted fibers of the independent sum $P_u(A)+cD$ inside each $V$-fiber,
mixed according to (13).

There is also an exact support formulation. Let $T_v=\operatorname{supp}\mu_v$
and, for $r\ne u$, define
$$X_{v,r,z}=\{P_u(a):\nu_v(a)>0,\ P_r(a)=z\}.$$
Direction uniqueness makes $a\mapsto P_u(a)$ injective on every fixed
$P_r=z$ fiber. For fixed $r,z,v,y$, the reverse-fiber support is therefore
$$\boxed{
 \{P_u(a):\nu_v(a)>0,\ P_r(a)=z,\ P_u(a)+cT_v\ni y\}
 =X_{v,r,z}\cap(y-cT_v).
}\tag{14}$$
The full support at $(Z_r=z,Y=y)$ is the disjoint union of these sets over
$v$ (with $v$ recovered from $(A,Y)$). The requested $w_r$ is the Shannon
entropy of these intersection fibers under the weights (13). This is the
precise reverse-fiber/sumset bottleneck.

## 5. Entropy form of the sumset bottleneck

Assume $\mathrm{Sat}(h)$ and write $Q_r=H(Z_r,V)$. The recoveries give
$$H(Z_r\mid V)=Q_r-1+o(1),\qquad
\ell_r:=H(A\mid Z_r,V)=2h-1-Q_r+o(1).\tag{15}$$
Since $(Z_r,X)$ recovers $A$, also $H(X\mid Z_r,V)=\ell_r+o(1)$. The exact
factorization lemma implies that $X$ and $D$ are independent conditional on
$(Z_r,V)$, because $(Z_r,X)$ is a function of $A$. Furthermore
$$H(D\mid Z_r,V)=H(D\mid V)=h-1+o(1).$$
Define the within-$(Z_r,V)$ reverse-sum fiber entropy
$$f_r:=H(D\mid Z_r,V,Y)=H(X\mid Z_r,V,Y).$$
Then
$$f_r=\ell_r+h-1-H(Y\mid Z_r,V)+o(1).\tag{16}$$
Finally, $(A,Y)$ recovers $V$, and $(Z_r,V,Y)$ makes $A,X,D$
information-equivalent, so
$$\boxed{
 w_r=H(V\mid Z_r,Y)+f_r+o(1).
}\tag{17}$$
Together (16)--(17) isolate the missing implication exactly: prove a uniform
lower bound on the weighted intersection fibers (14), equivalently on
$H(V\mid Z_r,Y)+f_r$, of size $R+o(1)$. Ordinary independence of $X$ and $D$
inside a $(Z_r,V)$-fiber does not supply this; an XOR channel is precisely an
independent-sum law with small reverse fibers. The outer caps and maximizing
geometry must exclude that behavior.

## 6. Adverse controls and unproved steps

* The exact finite-field graph/distribution control in
  `research/green-37/round-03-subextremal-fibers/m1-entropy-counterexample/`
  realizes at $h=5/3$ the local value $H(P_1(A)\mid Y)=5/6$, hence $w=1/2$,
  rather than the desired $4/5$ projection cap and $8/15$ reverse-fiber bound.
  It deliberately lacks the growing-height and full maximizing-chain
  premises. It is an adverse control for a local entropy proof, **not** a
  counterexample to the full target.
* The restricted low-$b_u$ graph chain in
  `research/green-37/round-03-subextremal-fibers/m8-reverse-fiber/`
  likewise violates outer extremality and available-$q$ maximization. It is
  not used here as closure.
* No full-premise below-cubic counterexample was found. In particular, (11),
  the stronger joint cap in (6), and a uniform lower bound for (14) remain
  unproved below the cubic. No scalar assignment or passing finite script is
  treated as a universal proof.

The accompanying `controls.py` checks the exact algebra (9)--(11), the exact
projective coordinates (7), the exact factorization (13), and the support
formula (14) on an enumerated graph chain with distinct $s,u,v$. It also
numerically cross-checks the entropy identities (1)--(4). The support,
coordinate, and probability-mass checks are exact rational computations; the
entropy comparison is a floating-point control only.
