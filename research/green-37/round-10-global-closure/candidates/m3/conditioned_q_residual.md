# Conditioned global-$q$ transport: exact ledger and a canonical-pencil obstruction

## Status and domain

I did **not** prove the uniform joint cap and did **not** construct a
full-premise counterexample.  This is a bounded theorem/obstruction for
primary direction 5 (conditioned global-$q$ transport), after testing the
conditioned graph inequality, output-conditioned chains, and virtual-pencil
transport.  It is not a claim that other directions cannot close the target.

The exact finite results below apply to every finite direction-unique graph
in a rational vector space and its genuine three-line law: $B$ is uniform,
then $A,C$ are independent and uniform in the $P_s(B)$- and $P_v(B)$-fibers.
Write

$$U=P_s(A)=P_s(B),\quad D=d(C),\quad X=P_u(A),\quad Y=X+cD,$$
$$Z_r=P_r(A),\qquad W_r=U+\lambda_rD,\qquad
\lambda_r=c\frac{r-s}{r-u},\qquad r\ne s,u.$$

Direction uniqueness makes $D\leftrightarrow C$.  Also
$(A,Y)\leftrightarrow(A,D)\leftrightarrow(A,B,C)$ and
$(U,W_r)\leftrightarrow(U,D)\leftrightarrow(B,C)$.  With

$$\alpha_r=\frac{u-s}{r-s},\qquad \beta_r=\frac{r-u}{r-s},$$

we have $Y=\alpha_rZ_r+\beta_rW_r$.  Since both coefficients are nonzero,
**all three** pair recoveries among $Z_r,W_r,Y$ hold, including
$(W_r,Y)\mapsto Z_r$.  For a second base $t\ne s,u$, with $T=Z_t$ and
$S=W_t$, the same statement includes $(S,Y)\mapsto T$.

Saturation and normalized entropies are used only in Section 2.  There
$3/2\le h<\alpha$, $q=2$, $y=h$, $x_s=x_u=x_v=1$, and errors are $o(1)$ on the
selected maximizing subsequence.  No uniform moving-height conclusion is
asserted beyond the old first-cut input.

## 1. Exact conditional degeneration on an output fiber

Put $O_r=(Z_r,Y)$, information-equivalent to $(Z_r,W_r)$, and define

$$b_r=H(Z_r\mid Y),\qquad w_r=H(U\mid O_r),\qquad a_Y=H(A\mid Y).$$

Then, exactly for every finite chain,

$$\boxed{b_r+w_r=a_Y,\qquad H(O_r)=H(Y)+b_r.}\tag{1.1}$$

Indeed, $(Z_r,Y,U)$ recovers $A$, and $(A,Y)$ recovers the whole walk.  Thus
$w_r=H(A\mid O_r)$, and the chain rule gives (1.1).

More generally, for **every** $t\ne r$,

$$\boxed{H(Z_t\mid O_r)=w_r.}\tag{1.2}$$

Here $Z_s=U$ and $Z_u=X$ are used directly; no $W_u$ is introduced.  Given
$(O_r,Z_t)$, the two distinct projections $Z_r,Z_t$ recover $A$, after which
$Y$ recovers the whole walk.  Conversely $Z_t$ is a function of $A$.  Hence
$Z_t$ and $U$ are information-equivalent after conditioning on $O_r$.

**Consequence for conditioned graph transport.**  Apply the conditional
sum-difference entropy inequality to $A\mid O_r$, using any valid witness
roster containing at least one parameter other than $r$.  Every non-$r$
projection has conditional entropy $w_r$, by (1.2), while $H(A\mid O_r)=w_r$.
The application therefore degenerates to

$$w_r\le\gamma w_r,$$

with no exponent gain.  A roster containing only $r$ is not a valid way to
deduce $w_r=0$; the sum-difference witness cannot be chosen after discarding
all its independent projections.  This is an exact degeneration, not a claim
that some differently conditioned graph must also degenerate.

For two distinct nonbase parameters, (1.2) also gives the exact joint law

$$H(Z_r,Z_t\mid Y)=H(A,D\mid Y)=a_Y.\tag{1.3}$$

Thus additional same-output projections carry only the single residual
$U$-variable.  Tensoring this statement cannot produce a new gain.

## 2. The exact variational deficit

Under Sat($h$), put $a=2h-2$.  Then $a_Y=a+o(1)$ and $H(Y)=h+o(1)$, so (1.1)
shows that the target is exactly

$$\boxed{b_r\le\frac ah+o(1)},\qquad
w_r\ge R(h)+o(1),\qquad R(h)=a-\frac ah=\frac{2(h-1)^2}{h}.\tag{2.1}$$

The old first cut gives $z_r=H(W_r)\le z_0+o(1)$ with $z_0=1/(h-1)$.  With
$x_r=H(Z_r)\le1+o(1)$, subadditivity therefore gives only

$$b_r\le b_{\rm old}+o(1),\qquad b_{\rm old}=1+\frac1{h-1}-h.$$

Writing $F(h)=h^3-4h+2$, exact algebra gives

$$\boxed{b_{\rm old}-\frac ah=-\frac{F(h)}{h(h-1)}}.\tag{2.2}$$

This is the first-cut deficit; no assertion is made that the first cut is the
sharpest elementary bound at every individual $h$.

If $K_r=I(Z_r;W_r)$, then $H(O_r)=x_r+z_r-K_r$ and the target is equivalently

$$K_r\ge x_r+z_r-h-\frac ah+o(1).\tag{2.3}$$

At $h=5/3$, the exact values are

$$a=\frac43,\quad b_{\rm old}=\frac56,\quad\frac ah=\frac45,\quad
R=\frac8{15},\quad \frac{H(O_r)}{\log M}\le\frac{37}{15},$$
$$b_{\rm old}-\frac ah=\frac1{30},\qquad
1+z_0=\frac52,\qquad J:=3h-2=3.$$

The sharpest old profile $x_r=1,z_r=3/2,K_r=0$ has $w_r=1/2$ and must gain
exactly $1/30$ in (2.3).  The conditional graph inequality instead gives only
$\max_\rho b_\rho\ge a/h$ on a witness roster.  That is a lower bound for some
projection and has the wrong polarity to prove the required uniform upper
bound for every available $r$.

## 3. Output-only virtual lines cannot retain the reverse posterior

The following elementary observation prevents an implicit appeal to full-walk
direction uniqueness.

**Proposition 3.1.**  Let $L$ be a virtual line in any vector space.  Suppose
that at two distinct parameters its projections are information-equivalent to
$Z_r$ and $Y$, respectively.  Then $L$ is information-equivalent to $O_r$.
In particular $H(\Xi\mid L)=w_r$ for the genuine walk $\Xi$.

**Proof.**  Any two distinct projections determine a line.  Hence the two
displayed projections determine $L$, while conversely they are functions of
$L$ and are jointly information-equivalent to $O_r$.  Since $(U,O_r)$ recovers
$\Xi$, the residual entropy is exactly $w_r$.  $\square$

Consequently, selecting a direction-unique family of such $L$'s is only a
selection of **outputs**, not of legal walks.  It cannot preserve a nontrivial
genuine $U\mid O_r$ posterior by itself.  This does not rule out a direct
proof of an output cap on a new output graph; it rules out claiming that
original full-walk direction uniqueness and the genuine reverse posterior
have been inherited without an additional legal-support theorem.

The executable control constructs a six-line, 36-walk genuine chain with eight
nontrivial output fibers over two bases.  In one exhibited fiber, two distinct
walks have the same $(Z_r,Y)$, hence exactly the same output-only virtual line
$L=(Z_r,Y-Z_r)$, but different $U$ and $D$.  Both have genuine posterior weight
$1/2$ within that output.  The pair $(U,O_r)$ nevertheless recovers the full
walk.  This is a countercontrol for Proposition 3.1, not a saturation model.

## 4. Direction-injective full-walk linear pencils have no non-full moving roster

Enriching a virtual direction until it determines the full walk creates a
different obstruction.  The next theorem covers every fixed linear pencil
whose direction map is injective on $(A,D)$, not just the natural example
$(X-uD,D)$ with an extra coordinate adjoined.

**Theorem 4.1.**  Let $\mathcal W$ and $\mathcal E$ be finite-dimensional
vector spaces over $\mathbb Q$.  Let $E,F:\mathcal W\to\mathcal E$ be linear,
with $F$ injective.  For $\xi\in\mathcal W$ define the virtual line
$L_\xi=(E\xi,F\xi)$, so $P_\tau(L_\xi)=(E+\tau F)\xi$.  Then the directions
$F\xi$ are distinct.  Moreover, there is a finite set $\Sigma\subset\mathbb Q$,
of size at most $\dim\mathcal W$, such that

$$P_\tau(L_\xi)\text{ determines }\xi\qquad
\text{for every }\tau\in\mathbb Q\setminus\Sigma.\tag{4.1}$$

**Proof.**  Decompose $\mathcal E=\operatorname{im}F\oplus K$ and write
$F_0:\mathcal W\to\operatorname{im}F$ for the induced isomorphism.  Let
$E_\parallel$ be the component of $E$ in $\operatorname{im}F$ and put
$\mathsf L=E_\parallel F_0^{-1}$.  The component of $P_\tau(L_\xi)$ in
$\operatorname{im}F$ is

$$(E_\parallel+\tau F_0)\xi=(\mathsf L+\tau I)F_0\xi.$$

Whenever $\mathsf L+\tau I$ is invertible, this component recovers $F_0\xi$
and hence $\xi$.  Singular parameters are roots of
$\det(\mathsf L+\tau I)$, a monic polynomial of degree $\dim\mathcal W$.
It is not the zero polynomial, so there are at most $\dim\mathcal W$ rational
roots.  $\square$

Apply Theorem 4.1 to the finite-dimensional space of chain coordinates
$\xi=(A,D)$.  Original direction uniqueness and the recovery maps make
$(A,D)$ information-equivalent to the whole legal walk.  Thus injectivity of
$F$ certifies virtual direction uniqueness, but every nonexceptional
projection also recovers the whole walk.  Under Sat($h$), its entropy is

$$H(P_\tau(L_\xi))=H(A,D)=3h-2+o(1)=J+o(1)\qquad(\tau\notin\Sigma).$$

After normalization by $J\log M$, both the genuine line entropy and every
nonexceptional projection entropy are $1+o(1)$.  The graph entropy comparison
$J\le hJ$ is vacuous for $h>1$.  The finite exceptional set can be adjoined to
Davis's forbidden set, leaving **no non-full available moving-height roster**
on which a stronger outer or moving-$q$ cap could be applied.  At $h=5/3$,
$J=3$ exactly in exponent notation.

The two canonical alternatives are therefore exact:

* output-only pencils retain $O_r$ but lose the reverse posterior; and
* full-walk direction-injective linear pencils retain the walk, but all but
  finitely many projections have full-chain entropy.

Nonlinear or nonuniform graph observations are outside Theorem 4.1.  No claim
is made that they must fail.

## 5. Direction-specific first missing global implication

For this conditioned-$q$ direction, the first missing implication is now
precise:

> From the outer caps, moving-height uniformity and moving $q$-maximality,
> obtain a genuinely mixed graph observation which is not merely an encoding
> of $O_r$, preserves a full-exponent legal-walk posterior, is direction
> unique, and has an unbounded available roster of **non-full** projections;
> then prove that its genuine moving pair entropy is bounded by the outer
> value $q=2$ with output-weighted $o(1)$ losses.

Theorem 4.1 shows that fixed full-walk linear enrichment cannot supply this
implication, and Proposition 3.1 shows that output-only encoding does not
supply its posterior premise.  The required new observation would still have
to yield the signed inequality $b_r\le a/h$ (equivalently the $1/30$ gain at
$h=5/3$); the observation itself is not being presented as a sufficient
answer.  This direction-specific missing transport is not asserted to be
necessary for the legal-support, rank, or adversary directions.

The older global Shannon obligation also remains open:

$$\text{outer caps + moving heights + moving }q\text{-maximality}
\quad\Longrightarrow\quad b_r\le a/h+o(1)$$

uniformly for available $r\notin F\cup\{s,u\}$.  An output-weighted collision
replacement would need the usual cross-$U$ domination, but **large Shannon
conditional entropy need not imply small collision probability**.  No such
replacement is claimed here.

## 6. Failed closure attempts retained

1. **Condition and reapply the graph inequality.**  Equation (1.2) makes the
   $A\mid O_r$ application $w_r\le\gamma w_r$.
2. **Natural virtual line $E=(X-uD,D)$.**  Its direction depends only on $D$
   and can collide across the $X$-fiber.  Selecting one line per direction
   loses that fiber's information.  This agrees with the earlier round-05
   obstruction and was not treated as a valid $q$-application.
3. **Full-walk direction enrichment.**  Theorem 4.1 proves that fixed linear
   enrichment makes every nonexceptional projection full-chain entropy.
4. **Direct mixed-page C3c substitution.**  Using the checked m5 transport
   (credited, not reproved here) at $\nu=0$ gives
   $t_{-\mu}\le6-5h+2t_\mu+t_{2\mu}$.  The old cap on the right gives
   $6-5h+3(1+1/(h-1))$, equal to $31/6$ at $h=5/3$, which is worse than the
   old $5/2$ and the target $37/15$.  It supplies no signed gain.
5. **Collision-only shortcut.**  It was not used.  The controls include an
   explicit law with larger Shannon entropy **and** larger collision
   probability than another law, preserving the required polarity warning.

No full-premise adverse graph sequence was found.  In particular, the finite
36-walk control is not offered as a counterexample to Sat($h$) or to the cap.

## 7. Full-premise audit of this residual

| Obligation | Exact status here |
|---|---|
| Outer projection caps | Used only in the stated old bounds $x_r\le1$ and $z_r\le z_0$. No improvement is smuggled into Theorem 4.1. |
| Moving-height uniformity | Exact identities hold at each finite chain. The determinant theorem leaves only finitely many non-full parameters in its domain. No uniform target estimate is claimed. |
| Moving $q$-maximality | Used only through the old first cut. No fresh-chain $q$ value is assigned to an output-only or enriched virtual graph. |
| Conditional independence | The genuine $A\perp D\mid U$ law is checked exactly on all 36 walks. It is not transferred to a conditioned output without proof. |
| Direction uniqueness | Checked on the finite graph; addressed universally by Proposition 3.1 and Theorem 4.1. |
| Every recovery map | The control checks $(U,Z)\leftrightarrow A$, $(X,Z)\leftrightarrow A$, $(A,Y)$, $(U,W)$, $(U,O)$, $(D,O)$, all three pair maps among $Z,W,Y$, $(W,Y)\mapsto Z$, and $(S,Y)\mapsto T$ at a second base. |
| Legal support | The control uses only legal genuine walks and degree products $2\cdot3$. Shifted lines are algebra controls only and are not asserted to remain in $G$. |
| Genuine sampled-walk posterior | The exhibited two-walk output fiber has exact weights $1/2,1/2$ and distinct $U,D$. $(U,O)$ and $(D,O)$ injectivity are checked on every output. |
| $r\ne u$ correction | Both controlled bases $1,-2$ differ from $u=2$; every off-diagonal output pair is checked to have $U\ne U'$ and $D\ne D'$. No $r=u$ extension is made. |
| Shannon/collision correction | An explicit exact-collision control has larger Shannon entropy and larger collision probability; no large-Shannon-to-small-collision implication is used. |
| Shift convention | Under $P_\ell(a,d)=a+\ell d$, the executable check verifies $d(A_t)=d(A)-t/(r-s)$ and $P_\ell(A_t)=P_\ell(A)+(r-\ell)t/(r-s)$ for a vector-valued $t$. |
| Full-premise realization | **Not supplied.** There is no asymptotic Sat($h$) graph sequence or fixed positive violation. |

## 8. Executed checks and preserved failure

Run from this member directory:

```bash
python3 -B controls.py > controls.out 2> controls.err
```

The corrected run exited $0$ with empty `controls.err`.  It checks:

* all 36 legal walks, six unique directions, and the exact chain product law;
* all recoveries listed above at $r=1$ and $t=-2$;
* exact $A\perp D\mid U$ and uniform $A\mid U$ fibers;
* eight nontrivial output fibers, injectivity of $(U,O)$, $(D,O)$ and $(X,O)$,
  cross-base recovery from $(Z_r,Z_t)$, and the off-diagonal $U,D$ distinctions;
* the output-only virtual-line identification and its exact posterior;
* the signed shift formulas, with no shifted-support assertion;
* every normalized value in Section 2 and the residual identity (2.2);
* 81 exact determinant controls; and
* the exact collision values $7/12>1/2$ alongside
  $H(A)=2-\tfrac12\log_2 3>1=H(B)$.

`controls.initial-failure.err` preserves the first failed shift audit.  The
implementation had incorrectly replaced the ambient vector shift by $(t,t)$;
it was corrected to use the stated vector $t$ componentwise.  No failed
saturation, asymptotic, or numerical-optimizer check was converted into a
pass.  No Lean build, full asymptotic graph computation, or full-premise
probability simulation was run or claimed.
