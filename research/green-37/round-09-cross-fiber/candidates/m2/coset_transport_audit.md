# Exact coset transport: a graph-law countercheck and a collapse theorem

## Status and outcome

This is a scoped multi-fiber structural certificate, not a proof of the
below-cubic target and not a full-premise counterexample to it. It decides a
precise auxiliary assertion arising in the exact period/product approach:

> If $X\perp Y=X+cD$ and $X\perp D$, with $D$ uniform on the direction set,
> does the resulting coset decomposition imply $A\perp D\mid T$?

The answer is **no**, even for a genuine direction-unique graph with the exact
saturated three-line chain, all restricted-sum entropy equalities, every
recovery map, and two distinct legal base lines in every tested output fiber.
An explicit linear graph over $\mathbb F_p^3$ proves this in Section 5.

There is also a general collapse theorem in the exact prime-field setting.
If the coset label $T$ has the projection-fiber measurability supplied by the
period argument, then the full outer caps and the conditional graph entropy
inequality force $T$ to be trivial. Thus the exact period mechanism does not
produce a fresh nontrivial conditioned graph under those additional global
premises. Approximate power-scale transport is a separate, still unresolved
problem.

All finite computations are on an actual graph probability law, **not** an
entropy assignment. They do not model growing-height uniformity or global
moving-$q$ maximality.

## 1. Exact domain for the general calculation

Work over a prime field $\mathbb F_p$. Let $G$ be a finite graph of affine
lines with unique directions and let $A,C$ have the uniform marginal line law
in the genuine three-line chain. Write

$$P_t(a,d)=a+td,\qquad X=P_u(A),\qquad D=d(C),\qquad Y=X+cD,$$

where $c,u-t\ne0$ for every projection parameter used below. Let
$\mathcal D=d(G)$. Direction uniqueness and uniformity of $C$ imply that $D$
is uniform on $\mathcal D$. Use a scale $M>1$ and write $L=\log M$. The exact
scalar saturation used in Sections 2--4 is

$$H(A)=H(D)=H(Y)=hL,\qquad H(X)=L,$$
$$H(A,D)=(3h-2)L,\qquad H(X,D)=(h+1)L. \tag{1}$$

The last equation and the invertible change $(X,D)\leftrightarrow(X,Y)$
give exact independence of both pairs $(X,D)$ and $(X,Y)$.

For the collapse theorem, additionally assume the source-like global inputs:

* every available $t\ne u$ has $H(P_t(A))\le L$;
* for every $\gamma>h$ there is a finite available witness $R_\gamma$,
  avoiding $u$, such that for every random line $E$ supported on $G$ and
  every finite conditioning variable $Q$,
  $$H(E\mid Q)\le\gamma\max_{t\in R_\gamma}H(P_t(E)\mid Q). \tag{2}$$

These are deliberately stated separately from the local saturation (1).
The finite control in Section 5 verifies (1), not these growing-height/global
witness assumptions.

## 2. The period and its coset label

Since $X\perp D$, the conditional law of $cD$ given $X=x$ is the unconditional
law for every occurring $x$. Since $X\perp Y$, the law of $x+cD$ is the same
for every occurring $x$. Consequently, for all $x,x'\in\operatorname{supp}X$,

$$x+cD\stackrel{d}=x'+cD.$$

Because $cD$ is uniform on $c\mathcal D$, this is equivalent to

$$x-x'+c\mathcal D=c\mathcal D.$$

Let

$$\mathcal H=\{\eta:\eta+c\mathcal D=c\mathcal D\}.$$

Then $\operatorname{supp}X-\operatorname{supp}X\subset\mathcal H$, so
$\operatorname{supp}X$ lies in one $\mathcal H$-coset. The set $c\mathcal D$
is a union of $\mathcal H$-cosets. Let $T$ be the coset label of $cD$, and
write $cD=(T,S)$, where $S$ is uniform on $\mathcal H$ independently of $T$.
Define

$$\kappa:=\frac{H(D\mid T)}L=\frac{\log|\mathcal H|}{L},
\qquad \frac{H(T)}L=h-\kappa. \tag{3}$$

Also $Y+\mathcal H=\operatorname{const}+T$, so $T$ is a function of $Y$; in
particular $X\perp T$.

**Torsion-free warning.** In a rational vector space, a finite nonempty
$c\mathcal D$ has only the zero translation period. Thus this exact nontrivial
coset construction cannot be applied literally to Davis's rational graphs.
Its relevance is to finite-field equality models and to identifying what an
approximate period argument would have to establish.

## 3. Measurability across distinct projection fibers

For a line $g\in G$, let $T(g)$ denote the coset $c\,d(g)+\mathcal H$.
Fix $t\ne u$ and suppose $P_t(g)=P_t(g')$. Put $\delta=d(g)$ and
$\delta'=d(g')$. Since $P_u=P_t+(u-t)d$,

$$P_u(g)-P_u(g')=(u-t)(\delta-\delta').$$

Both $P_u(g)$ and $P_u(g')$ belong to $\operatorname{supp}X$, so the left
side lies in $\mathcal H$. Over a prime field, the nonzero scalar $u-t$ is
invertible, and hence $c\delta-c\delta'\in\mathcal H$. Therefore

$$\boxed{\quad T(g)\text{ is a function of }P_t(g)\quad(t\ne u).\quad} \tag{4}$$

This is a genuinely cross-fiber statement: two distinct lines in one
$P_t$-fiber have the same transported coset label. In particular, $T$ is a
function of $A$ and of $D$. Equation (4) also explains why the privileged
parameter $u$ must be avoided in (2): $T$ need not be a function of $X$.

## 4. Exact information identity and collapse

Since $T$ is a function of both $A$ and $D$, equations (1) and (3) give

$$H(A\mid T)=\kappa L,\qquad
H(A,D\mid T)=(2h-2+\kappa)L.$$

Consequently, with $a=2h-2$,

$$\boxed{\quad \frac{I(A;D\mid T)}L=\kappa-a.\quad} \tag{5}$$

Nonnegativity gives $\kappa\ge a$, and $H(T)\ge0$ gives $\kappa\le h$.
The product assertion $A\perp D\mid T$ is exactly $\kappa=a$, not a formal
consequence of the existence of the period.

Now use the additional global inputs from Section 1. For every available
$t\ne u$, (4) yields

$$H(P_t(A)\mid T)=H(P_t(A))-H(T)
\le (1-h+\kappa)L. \tag{6}$$

Apply (2) to $A$ conditioned on $T$, with a witness avoiding $u$:

$$\kappa L=H(A\mid T)
\le\gamma(1-h+\kappa)L.$$

Thus $(\gamma-1)\kappa\ge\gamma(h-1)$. Letting $\gamma\downarrow h$ and using
$h>1$ gives $\kappa\ge h$. Together with $\kappa\le h$, this proves

$$\boxed{\quad \kappa=h,\qquad H(T)=0.\quad} \tag{7}$$

So only the trivial coset label survives the full exact outer-cap and graph
entropy premises. In particular a nontrivial product split would require
$\kappa=a<h$ for $h<2$, contradicting (7). At $h=5/3$, the product condition
would be $\kappa=4/3$, whereas collapse forces $\kappa=5/3$; the discrepancy
is $h-a=1/3$. This is a budget for the auxiliary period mechanism, not the
$1/30$ deficit in the main target.

## 5. Explicit graph probability law rejecting the product assertion

The collapse argument uses (2). The following simpler local control shows
that the product assertion already fails without it, even when every exact
scalar saturation and restricted-sum identity holds.

Let $p\ge5$ be prime and put $L_0=\operatorname{diag}(0,-1,-2)$ on
$\mathbb F_p^3$. Define

$$G=\{g_x=(L_0x,x):x\in\mathbb F_p^3\}.$$

Directions are unique. Set $s=0,u=1,v=2,c=1$ and $M=p^2$, so
$|G|=p^3=M^{3/2}$ and $h=3/2$. The three projection images at $0,1,2$ each
have size $p^2=M$.

For independent uniform $b_1,b_2,b_3,a_1,c_3\in\mathbb F_p$, define

$$B=(b_1,b_2,b_3),\qquad A=(a_1,b_2,b_3),\qquad C=(b_1,b_2,c_3).$$

Here the triples denote the direction parameter $x$ of $g_x$. Then $A,B$
join at $0$, while $B,C$ join at $2$. Given $B$, the lines $A,C$ are uniform
and independent in their joining fibers; all three marginals are uniform on
$G$. Direct calculation gives

$$X=P_1(A)=(a_1,0,-b_3),\qquad D=d(C)=(b_1,b_2,c_3),$$
$$Y=X+D=(a_1+b_1,b_2,c_3-b_3).$$

The following are exact:

* $X,V=P_2(B)$ are independent uniform variables on sets of size $p^2$,
  hence $q=2$;
* $X,D$ are independent with $H(X,D)=5\log p=(h+1)\log M$;
* $Y$ is uniform on $\mathbb F_p^3$, so $H(Y)=3\log p=h\log M$;
* $(A,Y)$ recovers $(A,B,C)$, and $H(A,B,C)=H(A,Y)=5\log p$;
* $H(A\mid Y)=2\log p=(2h-2)\log M$;
* for every $\lambda\in\mathbb F_p$,
  $$D+\lambda X=(b_1+\lambda a_1,b_2,c_3-\lambda b_3)$$
  is uniform on $\mathbb F_p^3$.

Nevertheless $D$ is uniform on the whole direction space, so its translation
stabilizer is the whole space and $T$ is trivial. Yet $A=(a_1,b_2,b_3)$ and
$D=(b_1,b_2,c_3)$ share $b_2$, with

$$I(A;D)=(3+3-5)\log p=\log p,
\qquad \frac{I(A;D)}{\log M}=\frac12=2-h.$$

Thus $A\not\perp D\mid T$. This also agrees with (5): here
$\kappa=h=3/2$ and $a=1$.

### Two-base legal posterior control

Take $r=2$, $Z=P_2(A)$, and $W=P_0(B)+2D$. Every occurring $(Z,Y)$ fiber has
exactly $p$ legal candidates. Their first lines $A$ are distinct, their
$P_s(A)$ values are distinct, and the genuine posterior is uniform. Indeed,
$Z=(2a_1,b_2,0)$; after fixing $(Z,Y)$, the remaining parameter $b_3$ ranges
over $\mathbb F_p$, with $c_3=Y_2+b_3$. The middle line is
$B=(Y_0-a_1,b_2,b_3)$. This is nonvacuous multi-base coverage, not a
same-base clone section or an entropy-only specification.

The exact interpolation identities are

$$X=\frac12Z+\frac12P_0(A),\qquad Y=\frac12Z+\frac12W.$$

All other recoveries used in the campaign are checked by the script:
$(X,Y)\leftrightarrow(X,D)$, $(Z,X)\mapsto A$,
$(P_0(A),Z)\mapsto A$, $(A,Y)\mapsto(A,B,C)$, direction recovery of $C$,
$(P_0(A),W)\mapsto(B,C)$, $(A,W)\mapsto(A,B,C)$,
$(B,W)\mapsto(C,D)$, and $(Z,Y)\leftrightarrow(Z,W)$. Both joining degrees
are identically $p$, so the dyadic $J$ label is constant and the displayed
uniform posterior is also the exact degree-stratified posterior. No shift
argument is used, and hence no direction-shift sign convention is needed.

## 6. Main-target arithmetic and exact residual

Nothing above proves or disproves the requested asymptotic joint cap. For
reference, at $h=5/3$ the required distinctions remain

$$a=\frac43,\qquad b_{\rm old}=\frac56,\qquad b_*=\frac45,$$
$$H(Z_r,W_r)_{\rm old}=\frac52,\qquad
H(Z_r,W_r)_{\rm target}=\frac{37}{15},$$
$$w_{\rm old}=\frac12,\qquad w_{\rm target}=\frac8{15},\qquad
\delta=\frac1{30}.$$

In the sharpest profile the required mutual-information change is still
$K_r=0$ to $K_r\ge1/30$. The separate exact-product obstruction in Section 4
has gap $1/3$ and must not be confused with this $1/30$ main deficit.

The first remaining global implication for this transport route is now
precise:

> Construct an **approximate** period/coset label with a fixed positive
> entropy exponent in the torsion-free asymptotic setting, quantify its
> projection-fiber measurability and genuine-chain posterior loss, and show
> how a fresh moving-$q$ maximum survives on the resulting conditioned graph.

Exact deterministic measurability cannot supply such a nontrivial label by
(7). Any positive escape must therefore control nonexact period defects,
not merely invoke a finite-field coset factorization. The uniform target cap,
moving-height uniformity, and the required improvement from $5/2$ to $37/15$
remain open here.

## 7. Runnable finite coverage

`controls.py` uses only the Python standard library. It exhaustively checks,
for every tested prime:

* all $p^5$ genuine chain atoms and every conditional-$B$ product fiber;
* unique directions, all three outer projection image sizes, and the exact
  saturated integer multiplicities;
* full product support for $(X,D)$ and its failure for $(A,D)$;
* every coefficient $\lambda\in\mathbb F_p$ in the restricted-sum check;
* every listed recovery identity on every chain atom;
* every $(Z,Y)$ output fiber, its $p$ distinct legal first lines, and its
  uniform genuine posterior;
* the exact $h=5/3$ rational budget $5/2$ versus $37/15$, $1/2$ versus
  $8/15$, and $K=0$ versus $1/30$, explicitly separated from this $h=3/2$
  graph control.

Run from this member directory:

```bash
python3 controls.py --p 5
python3 controls.py --p 7
python3 -m py_compile controls.py
```

The recorded outputs are `controls.out` and `controls_p7.out`. Both exhaustive
runs and byte-compilation passed. These are finite graph/probability controls,
not numerical evidence for an asymptotic realization and not a full-premise
counterexample.
