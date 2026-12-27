# A genuine two-walk cross-fiber collision law and its exact residual

## Status

This is a bounded **probability-law and genuine-posterior certificate**, not a
proof of the below-cubic target and not a full-premise counterexample.  The
new content is a global two-walk law: output collisions at a nonbase slope
split exactly into the full-walk diagonal and pairs with **different** $U$
fibers.  Across all slopes, the latter have a complete same-$Y$ meeting
partition.  This identifies the precise cross-fiber mass that must dominate
on genuine output fibers for a Rényi/Shannon proof of the requested cap.

The theorem is exact for every finite direction-unique graph and its genuine
sampled three-line chain.  It does not use an entropy assignment, a capped
model, tensor-scale averaging, or a same-base joint section.  The executable
control checks the theorem on all $46{,}656$ walks of a finite graph and on
all $219{,}816$ ordered same-$Y$ walk pairs, with two nontrivial base slopes.

## 1. Genuine chain and recoveries

Let $G$ be a finite graph with unique directions and use
$P_\ell(a,d)=a+\ell d$.  The genuine law chooses $B$ uniformly, then chooses
$A$ and $C$ independently and uniformly in the $P_s(B)$- and $P_v(B)$-fibers.
Write a walk as $\Xi=(A,B,C)$, and put

$$U=P_s(A)=P_s(B),\qquad V=P_v(B)=P_v(C),\qquad D=d(C),$$
$$X=P_u(A),\qquad Y=X+cD,\qquad Z_r=P_r(A),$$
$$W_r=U+\lambda_rD,\qquad
\lambda_r=c\frac{r-s}{r-u},\qquad O_r=(Z_r,Y).$$

Here $s\ne v$, $c\ne0$, and $r\ne s,u$.  Direction uniqueness gives
$C\leftrightarrow D$.  The following are exact finite recoveries.

* Any two distinct projections among $U,X,Z_r,Z_t$ recover $A$.
* $(A,Y)$ recovers $D$, then $C$, then $B$ from $(U,V)$, and hence recovers
  the whole walk.
* $(U,D)$ recovers $(B,C)$, and $(U,W_r)\leftrightarrow(U,D)$.
* With
  $$\alpha_r=\frac{u-s}{r-s},\qquad\beta_r=\frac{r-u}{r-s},$$
  one has $X=\alpha_rZ_r+\beta_rU$ and
  $$Y=\alpha_rZ_r+\beta_rW_r.$$
  Both coefficients are nonzero, so **any two** of $Z_r,W_r,Y$ determine the
  third.  In particular $O_r\leftrightarrow(Z_r,W_r)$.
* Consequently $(U,O_r)$ recovers the whole walk: $(U,Z_r)$ recovers $A$ and
  $(A,Y)$ recovers the rest.  Likewise $(D,O_r)$ recovers the whole walk:
  $(D,Y)$ recovers $X$, $(X,Z_r)$ recovers $A$, and $(A,D)$ recovers the rest.

No shift is used, so no shift-sign premise enters the theorem.  The round-08
factorization $A\perp D\mid U$ also remains exact; it is checked in the
control, although the collision theorem itself needs only the recoveries.

## 2. Two independent walks: the exact cross-fiber decomposition

Let $\Xi,\Xi'$ be independent ordered walks with the genuine law.  Primes on
variables refer to $\Xi'$.  Define

$$\delta:=\Pr(\Xi=\Xi'),\qquad C_r:=\Pr(O_r=O_r'),$$
$$\Gamma_r:=\Pr(O_r=O_r',\ U\ne U').$$

**Theorem 1 (cross-$U$ collision decomposition).**  For every $r\ne s$,

$$\boxed{C_r=\delta+\Gamma_r.}\tag{1}$$

On every off-diagonal output pair, $A\ne A'$, and the two lines $A,A'$ have
their only finite meeting at $r$.  If in addition $r\ne u$, then also
$D\ne D'$.

**Proof.**  If $O_r=O_r'$ and $U=U'$, then $(U,Z_r)$ recovers $A=A'$.
Since $Y=Y'$, the map $(A,Y)$ recovers the whole walk, so $\Xi=\Xi'$.
This proves (1) and $U\ne U'$ on every off-diagonal output pair; in particular
$A\ne A'$.  Now suppose $r\ne u$.  If $D=D'$ as well, then $Y=Y'$ gives
$X=X'$, and $(X,Z_r)$ again recovers $A=A'$; the whole walks coincide.  Thus
in this range off-diagonal output pairs also have $D\ne D'$.  Finally
$Z_r=Z_r'$ says that $A,A'$ meet at $r$.  They cannot meet at a second finite
parameter, since two distinct projections recover a line.  $\square$

The decomposition uses two independently sampled base variables $U,U'$.
Its off-diagonal term is therefore invisible in a same-$U$ clone section;
it is not an $n w_r$ tensor assertion.

### Per-output form and the genuine posterior

Fix an occurring output $o$, write $p_o=\Pr(O_r=o)$, and define

$$\delta_o:=\Pr(O_r=O_r'=o,\ U=U'),\qquad
\Gamma_o:=\Pr(O_r=O_r'=o,\ U\ne U').$$

Summing these over $o$ gives $\delta$ and $\Gamma_r$.  Since $(U,O_r)$
recovers the walk, there is at most one legal walk above each pair $(u,o)$.
If $\pi_o$ is the genuine posterior on legal walks, then its full-walk
collision probability is exactly the collision probability of the induced
$U$-posterior:

$$\boxed{\mathcal C_o:=\sum_{\xi:O_r(\xi)=o}\pi_o(\xi)^2
=\sum_u\Pr(U=u\mid O_r=o)^2
=\frac{\delta_o}{p_o^2}.}\tag{2}$$

The per-output version of Theorem 1 is $p_o^2=\delta_o+\Gamma_o$, hence

$$\boxed{\mathcal C_o=1-\frac{\Gamma_o}{p_o^2}.}\tag{3}$$

Thus the posterior self-collision is small precisely when almost all of the
output-collision mass comes from **different** $U$ fibers.  Taking genuine
output expectation gives the exact identity

$$\boxed{\mathbb E\mathcal C_{O_r}
=\sum_o\frac{\delta_o}{p_o}
=1-\sum_o\frac{\Gamma_o}{p_o}.}\tag{4}$$

Equation (4) is an output-weighted statement.  Replacing it by an unweighted
bound on $\Gamma_r$ loses information and is not justified.

## 3. The complete same-$Y$ meeting partition

The two-walk law also specifies how different bases fit together.  Define

$$\Gamma_s:=\Pr(Y=Y',\ U=U',\ \Xi\ne\Xi'),$$
$$\Gamma_\infty:=\Pr(Y=Y',\ U\ne U',\ A,A'
\text{ have no finite meeting parameter}).$$

For every finite $\rho\ne s$, $\Gamma_\rho$ was defined above.  At $s$, the
analogous output is $O_s=(U,Y)$, and
$\Pr(O_s=O_s')=\delta+\Gamma_s$.

**Theorem 2 (global meeting law).**  With $C_Y:=\Pr(Y=Y')$,

$$\boxed{C_Y=\delta+\Gamma_s+\Gamma_\infty+
\sum_{\rho\ne s}\Gamma_\rho.}\tag{5}$$

Only finitely many summands are nonzero for a finite chain.  The displayed
events are pairwise disjoint and cover every ordered same-$Y$
walk pair.  In particular, for distinct $r,t\ne s$, the events $\Gamma_r$ and
$\Gamma_t$ are disjoint.  For any finite roster $\mathcal R$ not containing
$s$,

$$\sum_{\rho\in\mathcal R}\Gamma_\rho
=C_Y-\delta-\Gamma_s-\Gamma_\infty-
\Pr(Y=Y',\ U\ne U',\ \text{the unique meeting lies outside }\mathcal R).
\tag{6}$$

**Proof.**  On $Y=Y'$, the diagonal is $\Xi=\Xi'$.  Off diagonal, if $U=U'$
then the lines meet at $s$, giving $\Gamma_s$.  If $U\ne U'$, then $A\ne A'$.
Two distinct lines meet at most once.  If they have no finite meeting, the
pair belongs to $\Gamma_\infty$.  Otherwise their unique meeting is some
$\rho\ne s$, and equality of $Y$ makes $O_\rho=O_\rho'$, so the pair belongs
to $\Gamma_\rho$.  Theorem 1 proves the converse inclusion as well.  $\square$

In particular, (1) and (5) give, for every finite roster $\mathcal R$ with
$s\notin\mathcal R$,

$$\sum_{r\in\mathcal R}(C_r-\delta)
=\Pr(Y=Y',\ U\ne U',\ \text{the unique meeting lies in }\mathcal R).
\tag{6a}$$

This recovers the old upper cross-slope collision budget in the present
full-walk, same-$Y$ normalization, but now with its exact complement.  That old upper bound has the wrong polarity for (3)--(4):
the posterior route needs lower, output-weighted cross-$U$ domination, not
just (6a).

This is a fresh global chain law, rather than a sum of same-base conditional
entropies.  It also makes the height obstruction exact: before any small
height roster can help, one must control $\Gamma_s$, $\Gamma_\infty$, pairs
meeting outside the roster, and the output weights in (4).  Height averaging
alone does none of these.

## 4. A sufficient genuine-output criterion and the exact remaining gap

Write $R(h)=2(h-1)^2/h$.  Since Shannon entropy dominates Rényi-2 entropy,
for each output $H(U\mid O_r=o)\ge-\log\mathcal C_o$.  Equation (3)
therefore gives the following sufficient condition.

**Cross-fiber domination criterion.**  For a required $r$, suppose that on
genuine $O_r$-mass $1-o(1)$,

$$\boxed{\frac{\Gamma_o}{p_o^2}\ge1-M^{-R(h)+o(1)}}\tag{7}$$

with uniform errors.  Then, on the same outputs,
$\mathcal C_o\le M^{-R(h)+o(1)}$ and
$H(U\mid O_r=o)\ge R(h)\log M+o(\log M)$.  On the exceptional mass use
$H(U\mid O_r=o)\le\log N=O(\log M)$.  Hence the unnormalized entropy satisfies
$H(U\mid O_r)\ge R(h)\log M+o(\log M)$, so the normalized reverse exponent
$w_r:=H(U\mid O_r)/\log M$ satisfies $w_r\ge R(h)+o(1)$.

Under $\mathrm{Sat}(h)$, exact recovery gives
$H(O_r)/\log M=3h-2-w_r+o(1)$, so this proves the requested

$$\frac{H(Z_r,W_r)}{\log M}=\frac{H(O_r)}{\log M}
\le h+\frac{2h-2}{h}+o(1).$$

The established dyadic-degree sandwich then gives
$\mathbb E\log L_{Z_r,W_r,J}\ge R(h)\log M+o(\log M)$; no degree regularity
is needed for that conversion.  A stronger global alternative is
$\mathbb E\mathcal C_{O_r}\le M^{-R(h)+o(1)}$, which works by (4) and
Jensen.  Both conditions are sufficient, **not necessary**: small Shannon
conditional entropy need not imply small collision probability.

At $h=5/3$, the sufficient collision scale is $M^{-8/15+o(1)}$, whereas the
analogous old-exponent scale would be $M^{-1/2+o(1)}$.  Their exponent gap is
$1/30$.  In the sharpest old profile,

$$H(O_r)=\frac52,\quad w_r=\frac12,\quad K_r=0,$$

while the target is

$$H(O_r)=\frac{37}{15},\quad w_r=\frac{8}{15},\quad
K_r=1+\frac32-\frac{37}{15}=\frac1{30}.$$

Thus the certificate does not confuse $37/15$ with $5/2$ or $8/15$ with
$1/2$.  It does not assert that the old Shannon bound supplies an old
collision-moment bound.

### First unproved implication for this direction

The missing sufficient global implication is

$$\text{outer caps + moving-height uniformity + moving }q\text{-maximality}
\Longrightarrow (7)\text{ on genuine typical outputs,}$$

or a direct Shannon substitute.  A meeting-roster proof would have to use
(5)--(6) to establish the required **output-weighted** cross-$U$ domination,
not merely an unweighted collision inequality.  No such implication is proved
here.  In particular, (1)--(6) are compatible with every premise and do not
by themselves improve the old cap.

## 5. Full premise and scope audit

| Obligation | Exact status |
| --- | --- |
| Two-base/global escape | Two independent walks sample $U,U'$ independently.  $\Gamma_r$ contains only $U\ne U'$ pairs, and Theorem 2 couples all meeting slopes.  Two nontrivial bases are checked at $r=1,t=-2$. |
| Outer projection caps | Not needed for the exact identities.  They remain an input only to the unproved implication (7); none is silently strengthened. |
| Moving-height uniformity | (5)--(6) are exact for every finite roster and record all out-of-roster pairs.  No growing-height coverage or uniformity is claimed. |
| Moving $q$-maximality | Not used in the collision theorem.  A positive continuation must prove that it forces (7) or a direct Shannon bound; no fresh-chain $q$ value is assumed. |
| Conditional independence | The genuine chain and exact $A\perp D\mid U$ product law are checked.  Conditional independence is not transferred to a new conditioned variable without proof. |
| Direction uniqueness | Used for $C\leftrightarrow D$ and the $(A,Y)$ and $(D,O_r)$ recoveries. |
| Every recovery map used | Section 1 includes all two-projection $A$ recoveries, $(A,Y)$, $(U,D)$, $(U,O_r)$, $(D,O_r)$, and all three pair maps among $Z_r,W_r,Y$. |
| Genuine sampled-walk posterior | (2)--(4) use the actual walk probabilities and output mass $p_o$, including legal middle-line support.  The control also checks the dyadic-$J$ expected-log sandwich. |
| Same-base/tensor obstruction | No same-base joint section or tensor recursion is used.  Independence of two walks defines collision probabilities only; no $n w_r$ gain is claimed. |
| Shift convention | No shift is used. |
| Full-premise realization | **Not supplied.**  The finite control is a probability law on one graph, not an asymptotic $\mathrm{Sat}(h)$ graph sequence or a counterexample. |

## 6. Runnable finite certificate and exact coverage

Run

```bash
python3 -u controls.py
```

The script uses integer weights for every genuine walk probability.  It
checks:

* all $46{,}656$ legal walks, $216$ unique directions, the exact sampling law,
  uniform $A\mid U$ law, and $A\perp D\mid U$;
* every recovery used above, including both nontrivial affine second bases;
* every output fiber at $r=1$ and $t=-2$, including injectivity of $(U,O)$
  and $(D,O)$, equations (1)--(4), and nonzero cross-$U$ mass at both bases;
* **all $219{,}816$ ordered same-$Y$ pairs** in $12{,}654$ fibers, assigning
  each exactly once to the diagonal, same-$U$/s, no-finite-meeting, or one
  unique finite-meeting category, and verifying (5) and the two named bases;
* the genuine posterior collision/Rényi bound and the dyadic-$J$
  expected-log sandwich.  This graph has constant degree product $216$ and a
  single bin $(6,1)$; it is not advertised as a varying-degree test.

The recorded output is `controls.out`, and `controls.err` is empty.  The final
line before the scope warning is `ALL EXACT CROSS-FIBER CONTROLS PASS`.
These are finite probability-law checks plus universal proofs, not numerical
optima and not an asymptotic realization.

## 7. Exact adverse probability law for a period/product shortcut

A separate tempting two-fiber argument starts with exact independence of $X$
and $Y=X+cD$.  If all values lie in a finite abelian group, then for every
$x,x'\in\operatorname{supp}X$,

$$x+cD\overset{d}=x'+cD.$$

Consequently every difference $x-x'$ belongs to the period subgroup of $cD$.
Writing $cD=(T,S)$ with $T$ its period coset and $S$ uniform within that coset
is exact.  It is **not** valid to infer $A\perp D\mid T$ or a fresh legal
product chain.  The following exact law at $h=5/3$ certifies the gap.

### 7.1 Complete coordinate construction

Use campaign scale $6\log2$, so one bit is normalized $1/6$.  Let

$$e,r\in\mathbb F_2,\qquad j,k,j_c,k_c\in\mathbb F_2^2,$$
$$n,n_a\in\mathbb F_2^3,\qquad q_0,q_a\in\mathbb F_2$$

be independent and uniform.  Define

$$U=(e,r,j,k),\qquad X=(n_a,q_a,k),\qquad A=(e,r,j,k,n_a,q_a),$$
$$V=(e,r,n,q_0),\qquad B=(e,r,j,k,n,q_0),$$
$$C=(e,r,j_c,k_c,n,q_0),\qquad D=(e,r,q_0,j_c,k_c,n),$$
$$T=e,\qquad S=(r,q_0,j_c,k_c,n).$$

Thus $D=(T,S)$ up to coordinate ordering.  Embed $X$ in the nine-bit
$S$-group by $\iota(X)=(0,q_a,k,0,n_a)$ and put

$$Y=(e,\iota(X)+S).$$

The sampler chooses $B$ uniformly and then independently and uniformly fills
the four-bit residuals $(n_a,q_a)$ of $A$ and $(j_c,k_c)$ of $C$.  This is an
exact probability law on $2^{18}$ equally likely latent assignments, not an
entropy assignment.

### 7.2 Encoded premises that hold exactly

The following list is complete for this adverse certificate.

1. **Coordinate chain law.**  $B$ is uniform.  Given $B$, $A$ and $C$ range
   independently and uniformly over two $16$-point fibers.  Both marginals
   are uniform.  The encoding $D\leftrightarrow C$ is bijective,
   $(U,V)\mapsto B$ is bijective, $(A,Y)\mapsto(A,B,C)$ is bijective, and
   $(X,Y)\leftrightarrow(X,D)$.
2. **Exact scalar entropies.**  The exhaustive control verifies, in bits,

   $$H(A)=H(B)=H(C)=H(D)=H(Y)=10,$$
   $$H(U)=H(V)=H(X)=6,\qquad H(A,B)=H(B,C)=14,$$
   $$H(A,B,C)=H(A,D)=H(A,Y)=18,$$
   $$H(U,D)=14,\qquad H(X,D)=16,\qquad H(X,V)=12.$$

   Dividing by six gives respectively $h=5/3$, $x_s=x_u=x_v=1$,
   $2h-1=7/3$, $3h-2=3$, $q=2$, $H(X,D)=h+1=8/3$, and
   $H(A\mid Y)=8/6=4/3$.  Also $H(A\mid U)=4$ bits,
   $H(D\mid U)=8$ bits, and $H(D\mid V)=4$ bits, with normalized values
   $2/3,4/3,2/3$ respectively.
3. **Exact conditional independence.**  All latent assignments satisfy the
   product multiplicities for $A\perp D\mid U$, $A\perp D\mid V$,
   $X\perp D$, and $X\perp Y$.
4. **Exact period law and two distinct fibers.**  $S$ is uniform on
   $\mathbb F_2^9$ and independent of $(X,T)$, while $X$ is embedded in that
   period group.  The two coordinates $T$ and $S$ are genuinely different
   observations; this is not a same-base tensor copy.

These premises deliberately do **not** include an algebraic pencil or a
$Z_r,W_r$ model.  That omission is essential to the scope, not hidden.

### 7.3 Exact failure of the product inference

The shared bit $r$ occurs in both $A$ and $S$, but $T=e$ does not contain it.
Direct entropy calculation gives

$$I(A;D)=20-18=2\ \text{bits},\qquad I(A;T)=1\ \text{bit}.$$

Since $T$ is a function of $D$,

$$\boxed{I(A;D\mid T)=I(A;D)-I(A;T)=1\ \text{bit}=\frac16.}$$

Moreover

$$H(A\mid T)=9\ \text{bits}>8\ \text{bits}=a\log M,$$
$$H(U\mid T)=5\ \text{bits}>4\ \text{bits}=(h-1)\log M.$$

Thus the period coset does not capture all $A,D$ dependence, despite exact
$X,D$ and $X,Y$ independence and every scalar/conditional premise in Section
7.2.  Any asymptotic use of periods would first have to control this residual
dependence, in addition to the usual $o(\log M)$-versus-exact-independence
issue.

### 7.4 Scope and runnable negative control

Run

```bash
python3 -u period_counterexample.py
```

It exhausts all $262{,}144$ rows and checks the complete list in Section 7.2
with exact integer multiplicities.  Output is in
`period_counterexample.out`; `period_counterexample.err` is empty.

This is a **coordinate probability law**, not an algebraic graph realization.
It has no asserted $P_\ell(a,d)=a+\ell d$ representation, no algebraic
direction-unique pencil, no $Z_r,W_r$, no available outer caps, no growing
heights, and no global moving-$q$ supremum.  It is therefore not a
full-premise counterexample to Green 37.  Its sole adverse conclusion is
that the period-to-fresh-product implication is false even after the exact
saturated coordinate-chain premises in Section 7.2 are imposed.
