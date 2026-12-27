# Available-height selection, roster size, and the exact Davis endpoint

## Outcome and scope

This note does two separate things.

1. **Literal full Davis branch.** Under Davis's contradiction hypothesis
   $h\ge\alpha$, where $\alpha$ is the largest real root of
   $x^3-4x+2=0$, the requested reverse-fiber and degree-stratified legal-walk
   bounds follow directly from the two cuts. No common-shift reservoir is
   needed. The argument below uses the outer projection caps, moving-height
   uniformity, the maximizing moving triple and $q$-maximality, chain
   conditional independence, direction uniqueness, and every recovery map.
2. **Below-$\alpha$ strengthening.** If one instead adds the formal
   saturation hypothesis $q=2$, $y=h$, $x_s=x_u=x_v=1$ with
   $1<h<\alpha$, the old cuts leave the known positive deficit
   $\delta(h)=-(h^3-4h+2)/(h(h-1))$. I do not close that stronger assertion.
   The height and collision results below show precisely why slope averaging
   or treating the roster as polynomial in $M$ cannot by itself remove it.

Thus this is a complete proof of the literal endpoint target, not a solution
of Green 37, not a stronger finite-slope exponent, and not a full-premise
counterexample below $\alpha$.

The source inputs are Sections 1--2 of
`research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`
(chain and two cuts) and
`research/green-37/round-06-degree-stratified/README.md` (the exact dyadic
lemma). The independent deductions here are the double-small height choice,
its exact roster consequences, the reconstructed entropy proof, and the
adversarial averaging/collision audit. The round-05 conditional-defect notes
were used only as an adversarial cross-check of the endpoint/below-endpoint
scope distinction.

## 1. Exact premises and notation

Write $P_t(a,d)=a+td$ for a line in a rational vector space. A graph has
pairwise distinct directions $d$. Entropies in Sections 2--5 are normalized by
$\log M$.

The extremal sequence has $|G|=M^{h+o(1)}$ and, uniformly for available $t$,
$$x_t:=H(P_t(B))\le1+o(1),$$
where $B$ is uniform on $G$. Available parameters are small relative to the
outer height bound $T$ and lie outside a boundedly sized exceptional set $F$.

For available $s,v$, $s\ne v$, choose $A,C$ independently given $B$, uniformly
among graph lines meeting $B$ at $s$ and $v$, respectively. All three line
marginals are uniform on $G$. For available $u\ne s$, put
$$X=P_u(A),\qquad V=P_v(B),\qquad Q(s;u,v)=H(X,V).$$
The selected maximizing triple has $Q=q+o(1)$, and every other available
moving triple on the selected subsequence has pair entropy at most $q+o(1)$.
Projection caps give $q\le2$. Put $\rho=2-q\ge0$.

For every fixed $\gamma>h$ there is a fixed finite witness roster for the
conditional graph entropy inequality
$$H(L\mid E)\le\gamma\max_t H(P_t(L)\mid E)+o(1).$$
A bounded translate may be chosen to avoid any bounded list of exceptional
parameters. This is used for both $B\mid W$ and $A\mid Y$.

Fix a nonzero small $c$ and put
$$D=d(C),\qquad Y=X+cD,\qquad Z_r=P_r(A),$$
$$W_r=P_s(B)+\lambda_rD,\qquad
\lambda_r=c\frac{r-s}{r-u}.$$
Also write
$$a_y=H(A\mid Y),\quad b_u=H(X\mid Y)=H(D\mid Y),\quad
b_r=H(Z_r\mid Y),\quad w_r=H(A\mid Z_r,Y),$$
and $y=H(Y)$, $x_s=H(P_s(B))$, $x_v=H(P_v(B))$.

Direction uniqueness makes $C$ and $D$ information-equivalent. The following
recoveries are exact:

* $(A,Y)$ determines $D=(Y-X)/c$, then $C$, and then $B$ from its projections
  at the two distinct parameters $s,v$. Hence
  $$H(A,Y)=H(A,B,C),\qquad a_y=3h-x_s-x_v-y+o(1). \tag{1}$$
* $(X,Y)$ and $(X,D)$ determine one another, so $b_u=H(D\mid Y)$.
* If $r\ne u$, then $(Z_r,X)$ recovers $A$. Given $(Z_r,Y)$, the variables
  $A,X,D$ carry the same residual information. Therefore
  $$w_r=H(X\mid Z_r,Y)=H(D\mid Z_r,Y),\qquad
  a_y=b_r+w_r. \tag{2}$$
  In particular $I(Z_r;D\mid Y)=b_u-w_r$.

Chain conditional independence also gives
$$H(A,B)=2h-x_s+o(1),\quad H(B,C)=2h-x_v+o(1),$$
$$H(A,B,C)=3h-x_s-x_v+o(1). \tag{3}$$
After averaging over $B$ in a fixed $V$-fiber, $X$ and $D$ are independent
conditional on $V$. Since $V$ is a function of $D$ and
$H(D\mid V)=h-x_v+o(1)$,
$$H(X,D)=H(X,V)+H(D\mid V)=q+h-x_v+o(1). \tag{4}$$

## 2. Height selection and the roster--$M$ relation

### 2.1 A double-small height bound

Both $\log T$ and $\log M$ tend to infinity. Choose
$$\log T'=\bigl(\min\{\log T,\log M\}\bigr)^{1/2}.$$
Then $T'\to\infty$ and simultaneously
$$\log T'=o(\log T),\qquad \log T'=o(\log M). \tag{5}$$
This is a permissible slowing of Davis's $T'$: it retains
$\log T'=o(\log T)$ and adds an exponent-level comparison with $M$.

Let $\mathcal H(T')=\{r\in\mathbb Q:\operatorname{ht}(r)\le T'\}$. If
$H=\lfloor T'\rfloor$, the rational zero contributes one element. Every
nonzero element has a representation $p/q$ with $1\le|p|\le H$ and
$1\le q\le H$, giving at most $(2H)H$ representations. Hence
$$|\mathcal H(T')|\le1+2H^2\le2T'^2+1.$$
(Duplicate unreduced representations only help the upper bound.) By (5),
$$\boxed{|\mathcal H(T')|=M^{o(1)}=T^{o(1)}.} \tag{6}$$
Consequently, summing a positive cardinality estimate over this entire height
roster costs only a factor $M^{o(1)}$, or $o(\log M)$ additively.

This does **not** say that the roster is polynomially large in $M$, nor that
an $o(1)$ probability error survives a union bound over it. A sequence can
have $N_n=M_n^{o(1)}$ and $\varepsilon_n=o(1)$ while
$N_n\varepsilon_n\to\infty$.

### 2.2 The coefficient $\lambda_r$ remains small

Rational-height arithmetic gives
$$\operatorname{ht}(r-s)\le2\operatorname{ht}(r)\operatorname{ht}(s),\qquad
\operatorname{ht}(r-u)\le2\operatorname{ht}(r)\operatorname{ht}(u),$$
and clearing numerators and denominators yields
$$\boxed{\operatorname{ht}(\lambda_r)\le4\operatorname{ht}(c)
\operatorname{ht}(r)^2\operatorname{ht}(s)\operatorname{ht}(u).} \tag{7}$$
For $r\ne s,u$, $\lambda_r$ is nonzero. If $\operatorname{ht}(r)\le T'$,
then (5), (7), and smallness of $c,s,u$ imply
$\operatorname{ht}(\lambda_r)=T^{o(1)}$. Thus the first cut for all nonzero
small moving coefficients applies to $\lambda_r$.

The outer cap is uniform on this smaller-height family. If the resulting
joint-cap estimate failed for a fixed margin at a moving sequence $r_j$,
then (7) would make $\lambda_{r_j}$ a nonzero small moving sequence and the
uniform first cut would give a contradiction. This is the exact
worst-parameter justification for the moving-$r$ estimates below.

## 3. First cut, uniformly for nonzero small coefficients

Let $\lambda\ne0$ be small, put $W=P_s(B)+\lambda D$ and $z=H(W)$. Given
$(B,W)$ one recovers $D$, hence $C$. Therefore
$$H(B\mid W)=2h-x_v-z+o(1). \tag{8}$$
For $t\ne s,v$, define
$$t'=v+\lambda\frac{t-v}{t-s}.$$
The exact projective identity is
$$W=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C). \tag{9}$$
Consequently, whenever $t,t'$ are available,
$$H(P_t(B),W)\le H(P_t(B),P_{t'}(C))\le q+o(1). \tag{10}$$
This is the essential use of moving-triple $q$-maximality.

Choose a bounded translate of the fixed witness roster avoiding $s,v,F$ and
the inverse exceptional images under $t\mapsto t'$. Applying the conditional
graph entropy inequality to $B\mid W$ gives, for each $\gamma>h$,
$$2h-1-z\le\gamma(q-z)+o(1).$$
Letting $\gamma\downarrow h$ yields
$$\boxed{z\le z_0+o(1),\qquad z_0:=\frac{hq-2h+1}{h-1}.} \tag{11}$$
The bound is uniform for nonzero small moving $\lambda$. Otherwise choose a
bad sequence with a fixed margin; for $\gamma$ sufficiently close to $h$, a
fixed finite collection of witness translates and moving $q$-maximality
reproduce (11) along that sequence, a contradiction.

## 4. Second cut, saturation, and the reverse-fiber bound

For every available $r\ne s,u$, the exact identity
$$\boxed{Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r} \tag{12}$$
and the outer cap $H(Z_r)\le1+o(1)$ give, uniformly on the smaller-height
roster,
$$H(Y,Z_r)\le H(W_r)+H(Z_r)\le1+z_0+o(1),$$
hence
$$b_r\le1+z_0-y+o(1). \tag{13}$$

For the saturation deduction, conditioning on $(X,Y)$ is stronger than
conditioning on $(X,V)$, because $(X,Y)$ recovers $D,C,V$. Thus
$$a_y\le x_u+2h-x_s-q+o(1).$$
Together with (1) this gives
$$y\ge h+q-x_u-x_v+o(1)\ge h-\rho+o(1). \tag{14}$$
Conversely, (1), the projection caps, and the conditional graph entropy
inequality applied to $A\mid Y$ using a witness roster satisfying (13) give
$$3h-2-y\le\gamma(1+z_0-y)+o(1).$$
After $\gamma\downarrow h$,
$$y\le\frac{hz_0-2h+2}{h-1}+o(1).$$
Substitution of $z_0=(hq-2h+1)/(h-1)$ and $q=2-\rho$ gives the exact scalar
sandwich
$$h-\rho+o(1)\le y\le
 h-\frac{h^3-4h+2}{(h-1)^2}
 -\frac{h^2\rho}{(h-1)^2}+o(1).$$
Equivalently, with $F(h)=h^3-4h+2$, the limiting form is
$$\limsup\bigl(F(h)+(2h-1)\rho\bigr)\le0. \tag{15}$$

On Davis's actual branch $h\ge\alpha$, both terms inside the limit are
nonnegative. Therefore $F(h)=0$ and $\rho=0$, namely
$$h=\alpha,\qquad q=2,\qquad y=h+o(1).$$
Then $q\le x_u+x_v+o(1)\le2+o(1)$ forces $x_u=x_v=1+o(1)$, and
$z_0=1/(h-1)$. Define
$$a=2h-2,\qquad b_{\rm old}=1+\frac1{h-1}-h.$$
The unweakened upper estimate for $a_y$, together with the cubic identity
$$b_{\rm old}-\frac{a}{h}=-\frac{F(h)}{h(h-1)}, \tag{16}$$
gives $a_y\le a+o(1)$. But (1) says $a_y=2h-1-x_s+o(1)$, so the outer cap
forces $x_s=1+o(1)$ and $a_y=a+o(1)$. Equation (4) and $H(X,Y)=H(X,D)$ also
give $b_u=1+o(1)$.

At the cubic, (13), (14), and (16) therefore yield uniformly
$$b_r\le b_{\rm old}+o(1)=\frac{a_y}{h}+o(1).$$
Exact recovery (2) now proves
$$\boxed{w_r\ge(1-1/h)a_y+o(1)} \tag{17}$$
uniformly for available $r\notin F\cup\{s,u\}$ with
$\operatorname{ht}(r)\le T'$. Equivalently,
$$I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1).$$
No conditional data-processing inequality is used.

## 5. Degree-stratified legal-walk form

For this section only, use unnormalized entropy $\mathsf H$. Let $\Xi$ be a
legal reconstructed three-line walk with its genuine posterior law given
$(Z_r,W_r)$. Its dyadic label is
$$J=\bigl(\lfloor\log_2\deg_s(\Xi)\rfloor,
\lfloor\log_2\deg_v(V_\Xi)\rfloor\bigr),$$
and $L_{z,w,j}$ is the number of legal candidates in stratum $j$.

Since $(A,Y)$ recovers the full walk, and (12) makes $(Z_r,Y)$ and
$(Z_r,W_r)$ information-equivalent, legal candidates $\Xi$ are in bijection
with the corresponding $A$-fibers and
$$\mathsf H(\Xi\mid Z_r,W_r)=\mathsf H(A\mid Z_r,Y)=w_r\log M. \tag{18}$$
Within a dyadic stratum, genuine posterior weights are proportional to the
inverse endpoint-degree product. Each degree ratio is less than $2$, so the
weight ratio is less than $4$. For a nonempty stratum, the largest atom is at
most $4/L_j$. The exact finite entropy sandwich is therefore
$$\mathbb E\log L_J-\log4
\le \mathsf H(\Xi\mid Z_r,W_r)
\le \mathbb E\log L_J+
2\log(1+\lfloor\log_2|G|\rfloor). \tag{19}$$
Zero-count strata have posterior probability zero and use the convention
$\log0=0$ only in the corresponding zero-weight term. Since
$|G|=M^{h+o(1)}$, both additive errors are $o(\log M)$. Combining (17)--(19)
gives
$$\boxed{\mathbb E\log L_{Z_r,W_r,J}
\ge(1-1/h)a_y\log M+o(\log M)} \tag{20}$$
under the genuine sampled-walk distribution, uniformly on the same Davis
height family. The degree-bin loss is therefore explicitly $o(\log M)$; no
fiber uniformity or degree-regularity assumption is added.

This proves the literal target without invoking the sufficient
common-popular-shift criterion, so no unconstructed reservoir is being
cited.

## 6. Mandatory shift audit (not needed in the proof above)

No shift argument occurs in Sections 3--5. Independently, the invariant
needed for any such argument is
$$P_u(A_t)=P_u(A)+\frac{r-u}{r-s}t,
\qquad d(C_t)=d(C)-\frac{t}{\lambda_r},$$
which gives exactly
$$P_u(A_t)+c\,d(C_t)
=P_u(A)+\frac{r-u}{r-s}t+cD-\frac{r-u}{r-s}t=Y. \tag{21}$$
There is a convention discrepancy in the source material for the coefficient
called $d(A_t)$: with $P_\ell(a,d)=a+\ell d$, interpolation between the two
anchors gives $d(A_t)=d(A)-t/(r-s)$; the campaign's plus sign corresponds to
the opposite direction convention. Equation (21), and the entire entropy
proof above, are independent of that notation discrepancy.

## 7. Adversarial audit: what height averaging and collisions cannot do

### 7.1 Exact cross-slope collision invariant

For any probability law $\nu$ on a graph, let $A,A'$ be independent samples,
$$\Delta=\Pr(A=A'),\qquad C_r=\Pr(P_r(A)=P_r(A')).$$
Two distinct lines with distinct directions can have equal projections at at
most one parameter. Hence for every finite set $R$ of distinct parameters,
$$\boxed{\sum_{r\in R}(C_r-\Delta)
=\Pr(A\ne A',\ \Theta(A,A')\in R)\le1,} \tag{22}$$
where $\Theta(A,A')$ is the unique meeting parameter.

In the unweighted fixed-$(y,j)$ population, let $N=L_{y,j}$ and let
$n_{r,z}$ be its $P_r$-fiber sizes. Then
$$\sum_{r\in R}\sum_z\binom{n_{r,z}}2\le\binom N2. \tag{23}$$
If every occurring fiber at every $r\in R$ has size at least $K>1$, then
$\binom n2\ge(K-1)n/2$ for $n\ge K$, so (23) implies the exact necessary
condition
$$|R|\le\frac{N-1}{K-1}. \tag{24}$$
At exponents $N=M^{a_y+o(1)}$ and $K=M^{\ell+o(1)}$ with
$\ell=(1-1/h)a_y$, this is only $|R|\le M^{a_y/h+o(1)}$.

Under the permissible choice (6), the whole height roster is $M^{o(1)}$, so
(24) is automatic at exponent level. After the source's tensor-power step,
the roster is fixed before $m$ is chosen and is again $B_0^{o(1)}$ relative
to $B_0=M^m$. Thus the collision budget has the wrong polarity to improve an
upper bound on $b_r$, and its strong-fiber necessary condition causes no
contradiction under the actual quantifier order.

### 7.2 Exact average-to-uniform budget

Let $p_r\in[0,1]$ for $r\in R$, $N=|R|$, and fix $\tau,\eta>0$.

* If $p_r\ge\tau$ for all $r$ and
  $N^{-1}\sum_rp_r\le\tau+\varepsilon$, then
  $$\#\{r:p_r>\tau+\eta\}\le N\varepsilon/\eta. \tag{25}$$
* More generally, if $p_r\ge\tau-\varepsilon$ for all $r$ and the same
  average upper bound holds, then
  $$\#\{r:p_r>\tau+\eta\}\le
  \frac{2N\varepsilon}{\eta+\varepsilon}. \tag{26}$$

Indeed, in (26), minimizing the average with $k$ bad coordinates gives
$\tau-\varepsilon+k(\eta+\varepsilon)/N\le\tau+\varepsilon$. If
$N\varepsilon\to0$, these bounds do uniformize the average estimate by the
usual fixed-margin/subsequence argument. An $o(1)$ average excess alone does
not: for the scalar control $N_n=n^2$, put $n$ coordinates equal to $1$ and
the rest equal to $\tau<1$. The average excess is $(1-\tau)/n=o(1)$, yet
there are $n\to\infty$ moving bad coordinates. This scalar example is not a
graph or full-chain model; it only disproves the general averaging
implication.

### 7.3 Exact below-cubic remainder

If one separately imposes $q=2$, $y=h$, $x_s=x_u=x_v=1$ at $1<h<\alpha$,
then (13) and (16) give only
$$b_r\le\frac{a_y}{h}+\delta(h)+o(1),\qquad
\delta(h)=-\frac{F(h)}{h(h-1)}>0,$$
and therefore
$$w_r\ge(1-1/h)a_y-\delta(h)+o(1). \tag{27}$$
At $h=5/3$, $\delta=1/30$. Neither (6), nor (22)--(26), nor a union bound
over an $M^{o(1)}$ roster supplies the missing fixed margin. A proof of that
strengthening must extract new chain geometry or prove the equivalent joint
cap $H(Y,Z_r)\le y+a_y/h+o(1)$.

## 8. Verification and claim boundaries

`controls.py` uses exact rational arithmetic and SymPy. A fresh run is in
`controls.out`. It checks:

* the roster bound for $H=1,\dots,40$ and (7) on 1,000 exact rational tuples;
* (9), (12), and (21) symbolically;
* the saturation sandwich and (16) symbolically;
* (22)--(23) on a nonuniform finite graph law;
* the dyadic weight ratio and stratum entropy sandwich on 289 candidates;
* the scalar averaging budget.

These are finite/symbolic controls, not a formal verification of the
asymptotic extremal-sequence argument and not a full-premise countermodel.
No local XOR, capped finite-field, or premise-dropping model is used as
evidence for the target. No full below-$\alpha$ closure is claimed.
