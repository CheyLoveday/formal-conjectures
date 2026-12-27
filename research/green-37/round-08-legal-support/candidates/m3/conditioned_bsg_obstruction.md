# Conditioned restricted sums: exact BSG feasibility boundary and residual

## Status

This is a **bounded obstruction and a conditional positive lemma**, not a
below-cubic proof and not a full-premise counterexample.  It concerns the
restricted-sum/affine-grid route through Tao's entropy
Balog--Szemeredi--Gowers theorem after conditioning on $(Z_r,V)$.

The main conclusions are:

1. The conditioned variables really are independent, so the weak-dependence
   hypothesis costs nothing.  However, a small-sum hypothesis with loss
   $\kappa<Δ(h)/2$ would already imply the target directly, with margin
   $Δ(h)-2κ$, without using the conclusion of entropy BSG.
2. An $o(1)$-loss small-sum hypothesis is feasible only when
   $Q_r:=H(Z_r,V)=h+o(1)$, and then it gives the stronger exponent
   $h-1+o(1)$.  It cannot treat a worst slope with $Q_r$ near $2$.
3. In the regime $Q_r>Q_*:=h+2Δ(h)$, merely satisfying the small-sum
   hypothesis requires loss $κ>Δ(h)$.  The precise mixing entropy left over
   by the direct estimate is displayed below.  The BSG copy construction does
   not itself supply that entropy or a legal same-$(Y,J)$ reservoir.
4. Independently of the restricted-sum analysis, $\mathrm{Sat}(h)$ is
   inconsistent for fixed $h<3/2$.  The nonvacuous below-cubic range is
   therefore $3/2\le h<\alpha$, where the scalar-hard interval is always
   present.

Thus a low-loss conditioned-BSG application cannot be an incremental repair
in the hard regime.  The first unproved implication is either the very strong
small-sum bound in the positive lemma, or a new copy-to-legal-support transport
that also controls the mixing residual.

## 1. Setup and exact chain factorization

Use the pinned Davis convention $P_\ell(a,d)=a+\ell d$.  Let
$$X=P_u(A),\qquad D=d(C),\qquad Y=X+cD,\qquad Z_r=P_r(A),$$
with $c\ne0$ and $r\ne s,u$.  Put $V=P_v(B)$.  All entropies below are
normalized by $\log M$, as in Davis's `strict.md`; errors are uniform in the
same smaller-height range when that assumption is stated.

The following recoveries are exact:

* $D$ determines $C$ by direction uniqueness, and $V=P_v(C)$, so $V$ is a
  function of $D$.
* $(X,Z_r)$ determines $A$, since $r\ne u$.
* $(A,Y)$ determines $D$, then $C$, then $B$ from its values at $s,v$; in
  particular it determines $V$.
* $(X,Y)$ and $(X,D)$ determine one another.

The genuine chain law chooses $B$ uniformly, then $A$ and $C$ independently in
the two joining fibers.  Averaging over $B$ inside a $V$-fiber proves that
$A$ and $D$ are independent conditional on $V$.  Since $Z_r$ is a function of
$A$, this gives the further exact factorization
$$\boxed{\quad X\ \hbox{and}\ cD\ \hbox{are independent given }(Z_r,V).\quad}$$
Consequently Tao's weak-dependence hypothesis for these conditioned variables
holds with $K=1$.  This is a genuine sampled-walk law statement, not an
entropy-only relaxation.

Under $\mathrm{Sat}(h)$, write
$$Q_r=H(Z_r,V),\qquad \ell_r=H(X\mid Z_r,V).$$
The joining recoveries and $x_s=x_v=1$ give
$$H(A,V)=H(A,B)=2h-1+o(1).$$
Since $(X,V)$ is a function of $(A,B)$ and $q=H(X,V)=2+o(1)$, monotonicity
of entropy gives $2\le2h-1+o(1)$.  Consequently **no fixed $h<3/2$ admits
the separately imposed $\mathrm{Sat}(h)$ premises**.  The target is vacuous
in that range; the remaining analysis therefore assumes
$3/2\le h<\alpha$.

Returning to $Q_r$, we have
$$\ell_r=H(A\mid Z_r,V)=2h-1-Q_r+o(1).$$
Also $q=2$ and the exact factorization give
$$H(X\mid V)=1+o(1),\qquad H(D\mid Z_r,V)=H(D\mid V)=h-1+o(1).$$
Therefore the conditioned pair-entropy budget is
$$\boxed{\quad E_r:=H(X\mid Z_r,V)+H(cD\mid Z_r,V)
 =3h-2-Q_r+o(1).\quad}$$

Put
$$s_r=H(Y\mid Z_r,V),\qquad
 f_r=H(D\mid Z_r,V,Y)=H(X\mid Z_r,V,Y).$$
The invertible change $(X,D)\leftrightarrow(X,Y)$ gives the exact bookkeeping
identity
$$\boxed{\quad E_r=s_r+f_r+o(1).\quad}$$
Finally, because $V$ is recovered from $(A,Y)$ and $(Z_r,X)$ recovers $A$,
$$w_r:=H(A\mid Z_r,Y)=H(V\mid Z_r,Y)+f_r+o(1).\tag{1}$$
Under the checked target interfaces, $w_r\ge R(h)+o(1)$ is equivalent to the
requested expected-log bound after degree stratification, where
$$R(h)=\frac{2(h-1)^2}{h},\qquad
 Δ(h)=h-1-R(h)=\frac{(h-1)(2-h)}h.$$

## 2. Fixed-$V$ reverse entropy has a hard ceiling

Independently of any inverse-sumset theorem,
$$f_r\le\min(\ell_r,h-1)+o(1).$$
If $Q_r>h$, the minimum is $\ell_r$, and hence
$$f_r\le 2h-1-Q_r+o(1).$$
Define $Q_0=h+Δ(h)=2h-1-R(h)=3-2/h$.  Whenever $Q_r>Q_0$, even the
largest possible fixed-$V$ reverse entropy is strictly below $R(h)$.
Moreover, (1) shows that reaching the target in this regime necessarily
requires the mixing contribution
$$\boxed{\quad H(V\mid Z_r,Y)\ge Q_r-Q_0+o(1).\quad}$$
The required exponent is positive when $Q_r-Q_0$ has a fixed positive gap.
Thus no argument that estimates only the independent-sum fibers at fixed
$(Z_r,V)$ can prove the target uniformly.  At $Q_r=2$, for example, the fixed
fiber term is at most $2h-3$, and the necessary mixing contribution is at
least $(2-h)/h$.  This is an exact recovery-decomposition obstruction, not a
finite-model counterexample.

## 3. Small sum is feasible only near $Q_r=h$

For independent random variables, conditioning on either summand shows that
their sum has entropy at least either summand's entropy.  Applying this inside
every $(Z_r,V)$-fiber gives
$$s_r\ge \max(\ell_r,h-1)+o(1).\tag{2}$$
Suppose the exact conditioned small-sum hypothesis holds in the form
$$\boxed{\quad s_r\le \frac{E_r}{2}+κ+o(1).\quad}\tag{SS}$$
This is Tao's hypothesis with $\log K=(κ+o(1))\log M$ after replacing his
second variable by $cD$.  Combining (SS) with (2) yields the necessary
**feasibility condition**
$$\boxed{\quad κ\ge \max(\ell_r,h-1)-E_r/2+o(1)
 =\frac{|Q_r-h|}{2}+o(1).\quad}\tag{3}$$
There is no assumption here that (SS) actually follows from the Davis
premises; (3) is precisely a barrier to proving it.

Independently of (2), (SS) and $E_r=s_r+f_r+o(1)$ give
$$f_r\ge E_r/2-κ+o(1),$$
and (1) gives the direct lower bound
$$w_r\ge H(V\mid Z_r,Y)+E_r/2-κ+o(1).\tag{4}$$
Since $Q_r\le h+2κ+o(1)$ by (3), discarding the nonnegative mixing term gives
$$\boxed{\quad w_r\ge h-1-2κ+o(1)
 =R(h)+Δ(h)-2κ+o(1).\quad}\tag{5}$$
Equivalently, if $w_r\le R(h)-\varepsilon+o(1)$ for a fixed
$\varepsilon>0$, then any instance of (SS) must have
$$κ\ge\frac{Δ(h)+\varepsilon}{2}+o(1).$$
Writing $\delta(h)=-(h^3-4h+2)/(h(h-1))$ for the old-cut deficit, the direct
bound (5) improves the old exponent $R(h)-\delta(h)$ only when
$κ<(Δ(h)+\delta(h))/2$.

### Conditional positive lemma

If (SS) holds uniformly for the required available $r$ with a fixed
$κ<Δ(h)/2$, then
$$w_r\ge R(h)+(Δ(h)-2κ)+o(1),$$
so the below-cubic target follows through the established entropy and dyadic
interfaces.  In particular, an $o(1)$-loss (SS) implies
$$Q_r=h+o(1),\qquad w_r\ge h-1+o(1)=R(h)+Δ(h)+o(1).$$
This positive implication is exact but its hypothesis is unproved.  It is much
stronger than the desired fixed-power reservoir loss, and the BSG conclusion
is not needed for it.

For comparison, the unconditioned variables have entropies $H(X)=1+o(1)$,
$H(D)=h+o(1)$ and $H(Y)=h+o(1)$.  Their small-sum loss is at least
$(h-1)/2+o(1)$.  Conditioning on $(Z_r,V)$ removes the weak-dependence loss,
but does not make (SS) automatic or uniformly small.

## 4. The exact residual and the hard regime

Define
$$Q_*:=3h-2-2R(h)=h+2Δ(h)=6-h-\frac4h.$$
Then $E_r/2=(3h-2-Q_r)/2+o(1)$, so (4) reaches $R(h)$ from the displayed
mixing term provided
$$\boxed{\quad H(V\mid Z_r,Y)\ge
 κ+\frac{Q_r-Q_*}{2}+o(1).\quad}\tag{6}$$
Condition (6) is the residual **of this estimate**, not a new necessary
condition for the original theorem.  If the right side is negative, the
$f_r$-term in (4) already suffices.

If $Q_r>Q_*$, then $Q_r>h$, and feasibility (3) sharpens to
$$κ\ge\frac{Q_r-h}{2}
 =Δ(h)+\frac{Q_r-Q_*}{2}+o(1)>Δ(h)+o(1).\tag{7}$$
Thus a small-sum application in this regime necessarily has loss exceeding
the whole outer-reservoir margin $Δ(h)$; more importantly, the direct criterion
in Section 3 is already unavailable.  Substituting the minimum feasible loss
into (6) leaves a positive mixing requirement of at least
$Δ(h)+(Q_r-Q_*)+o(1)$.

There are two useful thresholds.  Put $Q_0=h+Δ(h)=3-2/h$.  At the minimum
feasible loss $κ=(Q_r-h)/2$ for $Q_r\ge h$, the direct bound (5) reaches $R(h)$
exactly at $Q_r=Q_0$.  At $Q_r=Q_*$, the minimum loss is $Δ(h)$ and the direct
reverse-entropy bound is only $R(h)-Δ(h)$.

The entropy domain also imposes $Q_r\le2h-1+o(1)$ from $\ell_r\ge0$, while
the outer cap and $H(V)=1+o(1)$ give $Q_r\le2+o(1)$.  In the nonvacuous
range $h\ge3/2$, the second bound is the sharper one.  Moreover
$$2-Q_*=\frac{(2-h)^2}{h}>0,$$
so the scalar interval $Q_r>Q_*$ is always nonempty there.  This does not
assert that every $Q_r$ value is realized by a full-premise graph sequence;
it shows that the hard regime cannot be dismissed by entropy-domain bounds.

At $Q_r=2$, the minimum small-sum loss and resulting reverse bound are
$$κ\ge\frac{2-h}{2},\qquad f_r\ge2h-3.$$
Reaching the target through (4) would then require the separate mixing bound
$$H(V\mid Z_r,Y)\ge R(h)-(2h-3)=\frac{2-h}{h}.$$

### The required $h=5/3$ check

Here
$$R=\frac8{15},\qquad Δ=\frac2{15},\qquad
 Q_0=\frac95,\qquad Q_*=\frac{29}{15}.$$
The positive criterion requires $κ<1/15$.  Since the old deficit is
$\delta=1/30$, beating the old exponent $1/2$ through (5) requires
$κ<(Δ+\delta)/2=1/12$.  At $Q_r=2$, feasibility requires
$κ\ge1/6$, and (4) gives only $f_r\ge1/3$.  A further
$$H(V\mid Z_r,Y)\ge\frac8{15}-\frac13=\frac15$$
would still be needed to reach $8/15$.  No saturated-endpoint identity or
$h^3-4h+2\ge0$ is used.

## 5. Why the BSG copies are not legal-support closure

Tao's Theorem 3.1 (arXiv:0906.4387v5) assumes weak dependence and small sum.
Its conclusion constructs conditional copies whose entropies are retained up
to $\log K$ and whose conditioned independent sum is controlled with an
additive $7\log K$ loss.  For the variables above, the copies are built by
conditioning first on the second summand $cD$ and then on a first-summand copy
$X_1$.

Even when (SS) holds, this does **not** prove any of the following:

* that the final pair of summands lies in the original legal-chain support;
* that its conditioning event is an observed sampled-walk event
  $(Z_r,W_r,J)$;
* that the copies preserve $Y$, $W_r$, or a dyadic endpoint-degree bin $J$;
* that they belong to the legal first-line support $S_y$;
* that outer projection caps, moving $q$-maximality, or the growing-height
  uniformity survive the copy conditioning.

Indeed, conditioned independence of two summands is not positive probability
of their pair in the original support.  Without that support membership there
is no reconstructed middle line, so the exact identity
$$\{t:A_t\in S_y\}=K_A\cap K_C\cap K_B$$
cannot be applied to the copies.  An affine-grid conclusion for an independent
sum would still need a separate map into $S_y$ and a same-$J$ stratum.

If such a transport is attempted by common shifts, the pinned convention must
be retained:
$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t,\qquad
 d(A_t)=d(A)-\frac{t}{r-s},$$
$$D_t=D-\frac{t}{λ_r},\qquad
 λ_r=c\frac{r-s}{r-u}.$$
These formulas preserve $Y$ and $W_r$ but do not make the copied pair legal.
No shift construction is asserted in this note.

## 6. Full-premise audit

| Obligation | What is proved here / what remains |
| --- | --- |
| Below-cubic range | The exact inequality $q=H(X,V)\le H(A,B)=2h-1+o(1)$ rules out fixed $h<3/2$ under Sat.  No nonvacuous closure is claimed for $3/2\le h<\alpha$. |
| Outer projection caps | Only $H(Z_r)\le1+o(1)$ and the resulting $Q_r\le2+o(1)$ are used.  They do not imply (SS). |
| Moving-height uniformity | Every entropy inequality is pointwise in $r$; the thresholds can be applied uniformly if (SS) is uniform.  A worst moving slope may lie in $Q_r>Q_*$, so averaging over slopes is not used. |
| Moving $q$-maximality | Gives $Q_r\le2+o(1)$, but does not give $Q_r=h+o(1)$.  No stronger consequence is claimed. |
| Conditional independence | Proved exactly for $X,cD\mid(Z_r,V)$ from the genuine sampled-walk law. |
| Direction uniqueness and recoveries | All recoveries used in Section 1 are stated and checked on a finite genuine chain. |
| Correct shift direction | No shift is used.  Any future copy transport must use $d(A_t)=d(A)-t/(r-s)$, never plus. |
| Legal support and middle completion | Not constructed.  BSG copies have no automatic membership in $S_y$ or middle-line completion. |
| Same-$J$ reservoir | Not constructed; no degree-bin survival loss is claimed. |
| Genuine expected-log target | A uniform positive $w_r$ bound would transport through the established interfaces.  The small-sum premise needed for that bound remains unproved. |
| Full-premise counterexample | None.  The finite script audits algebra and chain identities only. |

## 7. Exact remaining obligation

For this restricted-sum direction, the first missing implication is one of the
following, with no hidden weakening:

1. prove (SS) uniformly with $κ<Δ(h)/2$, which by (5) would close the target
   immediately; or
2. from the actual BSG copies (or another restricted-sum structure), prove the
   mixing/fiber lower bound (6), preserve the legal support and one $J$
   stratum, and account for all copy and height losses.

In particular, in the scalar-hard regime $Q_r>Q_*$, any attempt to start with
(SS) must first overcome the feasibility loss (7).  Restating Theorem 3.1,
constructing its independent-sum copies, or giving them an affine-grid
envelope does not address either legal-support membership or (6).

## 8. Runnable controls

`controls.py` uses SymPy for exact exponent identities and exact rational
probability masses for an eight-line genuine finite chain.  It checks:

* the formulas for $R,Δ,Q_0,Q_*$, feasibility, residual, the $h=5/3$
  values, and the $\mathrm{Sat}$ consistency cutoff $h\ge3/2$;
* direction uniqueness, joining equations, all recovery maps, and exact
  $A,D\mid V$ and $X,D\mid(Z,V)$ factorizations;
* numerically, $E=s+f$, $w=H(V\mid Z,Y)+f$, and the independent-sum lower
  bound (2) for two non-singular finite test slopes.

Run with `python3 controls.py`.  The recorded output is `controls.out`, and
`python3 -m py_compile controls.py` also passes.  These are controls for the
written proofs, not asymptotic evidence and not a full-premise model.
