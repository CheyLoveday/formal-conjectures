# Primary-source frontier transfer: exact mixed-page law and scoped residual

## Outcome

I did **not** prove the uniform joint cap and did **not** construct a
full-premise counterexample.  I reconstructed the exact all-abelian-group
four-slope inequality of Eriksson (Theorem 3.1) from its primary text and
transported it to the genuine Green–Davis three-line law.  This gives a new
exact mixed-page relation, valid without an entropy assignment or a capped
model.  The natural direct substitution nevertheless gives only a bound worse
than the old cap.  The source's quantitative slack is support-dependent and
has no fixed power-scale gain.  Tao's entropy BSG theorem and Davis's lifting
step also fail at explicit, checked hypotheses below the cubic.

The result below is therefore a bounded theorem plus an honestly scoped
obstruction, not a win.  Its first missing global implication is stated in
Section 7.  For numerical orientation, at $h=5/3$ the target is joint cap
$37/15$ versus old $5/2$, reverse exponent $8/15$ versus old $1/2$, and
$K_r\ge1/30$ versus the old profile's $K_r=0$.

## 1. Primary sources and custody

* Lluis Eriksson, *Sharp Shannon and Non-Shannon Barriers at 7/4 for the
  4-Slope Katz–Tao Constant and an Exact All-Abelian-Group 185/106 Separation
  at Five Slopes*, v1, Theorem 3.1 and Theorem 3.2.  AIRR record:
  <https://airr.science/papers/ARR-2026-0A6RKD7CYT9H7REA/>.  The local primary
  PDF has SHA-256
  `70d21515fb381131e38b3499d435a3ae087fec93ed38fa92c83327ba98ac2eea`.
  The site describes it as an unscreened working paper.  I use its explicit
  proof of Theorem 3.1, not its search summary or its computational barrier
  claims.  Its final section expressly leaves mixed cross-page scalar forms
  open.
* Terence Tao, *Sumset and inverse sumset theorems for Shannon entropy*,
  arXiv:0906.4387v5, Theorem 3.1.  Primary record:
  <https://arxiv.org/abs/0906.4387v5>.  Local PDF SHA-256:
  `e64249fbae096316a60e5e5b32041fbe9adbc7e7740ea34d0408dd996b3472c0`.
* Cinna Davis, *A strict improvement in the finite-slope sum-difference
  problem*, pinned `strict.md`, Sections 2--5, in the campaign's reproduction
  package.  This is author-checked and unrefereed; it is used only to audit
  the lifting premise, not as an independently verified theorem.

The exact source hashes were rerun by `controls.py`; see `controls.out`.
Katz–Tao's *New bounds for Kakeya problems*, arXiv:math/0102135, Theorem 4.1,
was also read from the arXiv full text.  Its iteration proves the unrestricted
exponent and does not state the required conditioned joint-output estimate.

## 2. The reconstructed four-slope theorem

For clarity, use source variables $(\mathsf X,\mathsf Y)$ rather than the
Green variables $X,Y$.  Let them be finitely supported in any abelian group,
and put

$$\mathsf S=\mathsf X+\mathsf Y,\qquad
\mathsf A=\mathsf X+2\mathsf Y,\qquad
\mathsf D=\mathsf X-\mathsf Y.$$

**Theorem 2.1 (Eriksson, Theorem 3.1).**

$$3H(\mathsf X,\mathsf Y)+H(\mathsf D)
\le 2H(\mathsf X)+2H(\mathsf Y)+2H(\mathsf S)+H(\mathsf A). \tag{2.1}$$

**Reconstruction.**  Take a conditional copy
$(\mathsf X',\mathsf Y')$ of $(\mathsf X,\mathsf Y)$ given $\mathsf X$, so
$\mathsf X'=\mathsf X$ almost surely and the two pairs are conditionally
independent given $\mathsf X$.  Write

$$\mathsf F:=H(\mathsf X,\mathsf Y,\mathsf X',\mathsf Y')
=2H(\mathsf X,\mathsf Y)-H(\mathsf X).$$

On the copy put $\mathsf s=\mathsf X+\mathsf Y$,
$\mathsf u=\mathsf X'+\mathsf Y'$,
$\mathsf a=\mathsf X+2\mathsf Y$,
$\mathsf t=\mathsf X'+2\mathsf Y'$,
$\mathsf d=\mathsf X-\mathsf Y$, and define the mixed scalar

$$\mathsf k:=\mathsf Y-\mathsf t
=\mathsf Y-\mathsf X'-2\mathsf Y'
=\mathsf s-2\mathsf u=-\mathsf d-2\mathsf Y'.$$

The two submodularity steps in the source are valid verbatim:

1. $(\mathsf Y,\mathsf t,\mathsf s,\mathsf u,\mathsf k)$ recovers the whole
   two-page configuration, and $\mathsf k$ is determined by either
   $(\mathsf Y,\mathsf t)$ or $(\mathsf s,\mathsf u)$.  Hence

   $$\mathsf F+H(\mathsf k)
   \le H(\mathsf Y,\mathsf t)+H(\mathsf s,\mathsf u)
   \le H(\mathsf Y)+H(\mathsf A)+2H(\mathsf S).$$

2. $(\mathsf k,\mathsf Y',\mathsf d,\mathsf X)$ also recovers the whole
   configuration, while $\mathsf d=-\mathsf k-2\mathsf Y'$.  Thus

   $$\mathsf F+H(\mathsf d)
   \le H(\mathsf k,\mathsf Y')+H(\mathsf d,\mathsf X)
   \le H(\mathsf k)+H(\mathsf Y)+H(\mathsf X,\mathsf Y).$$

Adding cancels $H(\mathsf k)$ and substituting $\mathsf F$ proves (2.1).
All recoveries are integral; no division by $2$ or $3$ is used.  The
conditional copy is an arbitrary information-theoretic copy, **not** asserted
to be a legal Green walk.  $\square$

## 3. Exact transport to the genuine Green chain

Let $G$ be any finite direction-unique graph in a rational vector space and
sample $(A,B,C)$ by the genuine rule: $B$ is uniform, then $A$ and $C$ are
independent and uniform in the $P_s(B)$- and $P_v(B)$-fibers.  Use

$$U=P_s(A)=P_s(B),\quad D=d(C),\quad Z=P_r(A),\qquad r\ne s.$$

For every rational $\nu$, define the vector-valued observation and its exact
finite entropy

$$O_\nu:=(Z,U+\nu D),\qquad t_\nu:=H(O_\nu).$$

In particular $O_0=(Z,U)$ and $t_0=H(A)$, since two distinct projections
recover $A$.  The following is the bounded positive theorem of this note.

**Theorem 3.1 (mixed-page transport).**  For every $\nu$ and every nonzero
rational $\mu$,

$$\boxed{\quad
3H(A,D)+t_{\nu-\mu}
\le 2t_\nu+2H(D)+2t_{\nu+\mu}+t_{\nu+2\mu}.\quad} \tag{3.1}$$

**Proof.**  Apply Theorem 2.1 in the product abelian group to

$$E=(Z,U+\nu D),\qquad F=(0,\mu D).$$

Then $H(E)=t_\nu$ and $H(F)=H(D)$.  Since $\mu\ne0$, $(E,F)$ determines
$(Z,U,D)$, hence $A$ from $(Z,U)$; conversely $(A,D)$ determines $(E,F)$.
Therefore $H(E,F)=H(A,D)$.  Finally

$$E-F=O_{\nu-\mu},\qquad E+F=O_{\nu+\mu},\qquad E+2F=O_{\nu+2\mu}.$$

Substitution gives (3.1).  This uses the actual sampled-walk law and its legal
support; no outer-only or entropy-only probability model is introduced.
$\square$

Under Sat($h$), with all entropies normalized by $\log M$,

$$H(A)=H(D)=h+o(1),\qquad H(A,D)=H(A,B,C)=3h-2+o(1),$$

so (3.1) becomes

$$\boxed{\quad t_{\nu-\mu}
\le 6-7h+2t_\nu+2t_{\nu+\mu}+t_{\nu+2\mu}+o(1).\quad} \tag{3.2}$$

The relation genuinely couples different output pages.  For example, at
$\nu=0$ it is

$$t_{-\mu}\le 6-5h+2t_\mu+t_{2\mu}+o(1). \tag{3.3}$$

At $\nu=-\mu$ and $\nu=-2\mu$, respectively, it is

$$t_{-2\mu}\le6-5h+2t_{-\mu}+t_\mu+o(1),$$
$$t_{-3\mu}\le6-6h+2t_{-2\mu}+2t_{-\mu}+o(1).$$

These are exact finite inequalities before normalized asymptotic notation is
introduced.  They are not claims that the copied source pages are legal walks;
only the original $E,F$ are Green variables.

### Direct old-cap test at $h=5/3$

The old first cut and outer cap give, for nonzero small $\nu$,

$$t_\nu\le H(Z)+H(U+\nu D)
\le 1+\frac1{h-1}+o(1)=\frac{h}{h-1}+o(1)=:T_{\rm old}+o(1).$$

Using this on the right side of (3.3) gives only

$$t_{-\mu}\le 6-5h+3T_{\rm old}+o(1).$$

At $h=5/3$, $T_{\rm old}=5/2$ and this displayed bound is

$$6-5h+3T_{\rm old}=\frac{31}{6}.$$

Its signed excess over the old $5/2$ cap is $8/3$, and over the requested
$37/15$ cap is $27/10$.  Thus the direct transported theorem does not approach
the required saving.  The zero-index specializations displayed above are no
better; this is a statement about the natural substitution family (3.1), not
a universal impossibility proof for every possible source substitution.

## 4. The quantitative source slack does not repair the exponent

Eriksson's Theorem 3.2 gives, in unnormalized natural-log units, the following
support-dependent statement.  If

$$\mathscr H=\max\{H(\mathsf X),H(\mathsf Y),H(\mathsf S),H(\mathsf A)\},
\qquad n=|\operatorname{supp}\mathsf S|,$$

and $\mathfrak b=7\mathscr H-4H(\mathsf D)$, then

$$\mathfrak b\ge \min\left\{\frac{\mathscr H}{2},
\frac{\mathscr H^4}{165888n^2}\right\}. \tag{4.1}$$

Apply this to $E=(Z,U)$ and $F=(0,\mu D)$ as in the $\nu=0$ case above.
The source's support is $n=|\operatorname{supp}O_\mu|$.  On the task range,

$$H(O_\mu)\ge H(U+\mu D)\ge H(D\mid U)=2h-2+o(1)=a+o(1),$$

where $a=2h-2\ge1$.  Since $H(O_\mu)\le\log n$, we have
$n\ge M^{a+o(1)}$.  Meanwhile $\mathscr H=O(\log M)$.  Consequently the second
alternative in (4.1) is at most

$$\frac{O((\log M)^4)}{M^{2a+o(1)}}=o(1)$$

in **unnormalized** entropy units.  The first alternative already assumes a
slack of order $\log M$.  Therefore (4.1) supplies no positive lower bound on
$\liminf\mathfrak b/\log M$, let alone the required fixed $1/30$.  This is an
asymptotic scope failure, not a numerical optimizer conclusion.

## 5. Two other primary-source guards

### 5.1 Tao's entropy BSG theorem cannot be applied directly

Tao's Theorem 3.1 requires, for weakly dependent source variables
$(\mathsf X,\mathsf Y)$,

$$H(\mathsf X+\mathsf Y)
\le \frac{H(\mathsf X)+H(\mathsf Y)}2+\log K.$$

For the Green pair $(X,D)$, Sat($h$) gives
$H(X)=1$, $H(D)=h$, $H(X+D)=h$, and weak dependence
$H(X,D)=h+1$.  The small-sum hypothesis would therefore require

$$h\le\frac{1+h}{2}+o(1),$$

whose fixed shortfall is $(h-1)/2$, equal to $1/3$ at $h=5/3$.  It fails
throughout $h>1$.  Conditioning must not be invoked without proving this
hypothesis for the exact conditioned variables and retaining all output
weights.  No such application is made here.

### 5.2 Exact period transport is unavailable in the torsion-free setting

There is also a precise exact-equality obstruction.  Let $X,D$ be independent,
finitely supported variables in a torsion-free abelian group, and suppose
exactly that $H(X+D)=H(D)$.  Then $Y=X+D$ satisfies

$$I(X;Y)=H(Y)-H(D\mid X)=0.$$

For any $x,x'\in\operatorname{supp}X$, independence of $X$ and $Y$ gives

$$\Pr(D=y-x)=\Pr(Y=y\mid X=x)=\Pr(Y=y)
=\Pr(Y=y\mid X=x')=\Pr(D=y-x').$$

Thus every nonzero difference $x-x'$ is a period of the law of $D$.  A
finite-support nonzero law in a torsion-free group has no such period: an
infinite orbit would consist of infinitely many support points of equal
positive mass.  Hence $X$ is deterministic.

This exact proposition cannot be used at Sat($h$), where independence and the
entropy equality hold only up to $o(\log M)$.  Any approximate version must
quantify its period, population, and moving-$q$ losses.  In particular, it
cannot be replaced by a fresh legal product chain or by an unweighted
collision assertion.

## 6. Davis's lifting mechanism stops at a second cubic identity

Write $a=2h-2$ and use the old conditional projection cap

$$b^*=1+\frac1{h-1}-h=\frac{h(2-h)}{h-1}.$$

The cap required by the target is $a/h=2(h-1)/h$.  With
$F(h)=h^3-4h+2$, exact algebra gives

$$\boxed{\quad b^*-\frac ah=-\frac{F(h)}{h(h-1)}>0
\quad(3/2\le h<\alpha),\quad} \tag{6.1}$$

and

$$\boxed{\quad h b^*-a=-\frac{F(h)}{h-1}>0.\quad} \tag{6.2}$$

Davis's Section 4 applies the structure theorem to the conditional family as
an extremal graph at scale $B_0^{b^*}$, which requires $a=h b^*$.  By (6.2)
this is exactly the missing cubic equality.  The actual inner exponent is
$a/b^*<h$, so the family is strictly subextremal and the cited extremal
structure theorem cannot be invoked at the required scale.

At $h=5/3$,

$$a=\frac43,\qquad b^*=\frac56,\qquad \frac ah=\frac45,$$
$$b^*-\frac ah=\frac1{30},\qquad h b^*-a=\frac1{18},
\qquad \frac a{b^*}=\frac85=h-\frac1{15}.$$

Thus restoring the inner-extremality premise is exactly the same $1/30$
projection improvement that the source fails to provide.  Repeating the
popular-shift/BSG/interpolation argument without a new theorem for this
subextremal family would be circular.

## 7. Full premise audit and the first missing global implication

| Obligation | Status of the transported argument |
|---|---|
| Outer projection caps | Used only in the explicitly displayed old bound $t_\nu\le1+1/(h-1)$.  The exact relation (3.1) needs no cap and does not improve it. |
| Moving-height uniformity | (3.1) is exact for each fixed finite graph, $r\ne s$, and nonzero $\mu$.  Sat($h$) asymptotics were used only in (3.2).  No uniform estimate over Davis's smaller-height roster follows from the support slack (4.1). |
| Moving $q$-maximality | Used only through the old first-cut cap.  At $q=2$, $Q\le2$ alone adds no stronger numerical pair cap than the two outer caps.  The source relation does not extract the global maximizing-chain structure. |
| Conditional independence | The genuine chain has $A\perp D\mid U$.  The proof of Theorem 2.1 makes a fresh conditional copy of arbitrary source variables; it is not claimed to be a legal walk or to remain independent after conditioning on $Y$. |
| Direction uniqueness | Used for $D\leftrightarrow C$ and for the full-chain recovery from $(A,D)$.  Off-diagonal output collisions still require $r\ne u$ to assert $D\ne D'$; no $r=u$ extension is made. |
| Every recovery map | $(U,Z)\leftrightarrow A$, $(A,D)\leftrightarrow(A,B,C)$, and $(U,D)\leftrightarrow(B,C)$ are used above.  For $W=U+\lambda_rD$, $Y=\alpha_rZ+\beta_rW$ gives all three pair recoveries among $Z,W,Y$, explicitly including $(W,Y)\mapsto Z$.  For a second page $T=P_t(A)$, $S=U+\lambda_tD$, the identity $Y=\alpha_tT+\beta_tS$ likewise gives all three maps, explicitly including $(S,Y)\mapsto T$. |
| Legal middle-line support | The exact transport uses the genuine law and does not enlarge its support.  It constructs no same-shift/same-$Y$/same-$J$ surviving subreservoir and does not replace legal membership by outer membership. |
| Genuine sampled-walk posterior | All entropies in (3.1) are those of the actual chain.  No posterior collision bound follows.  In particular, **large** Shannon conditional entropy need not imply small collision probability. |
| Shift convention | No shift is used in (3.1).  In the Davis lifting audit the convention remains $P_\ell(a,d)=a+\ell d$ and $d(A_t)=d(A)-t/(r-s)$. |
| Full-domain limitation | This is a finite exact source inequality and a fixed-h obstruction.  It is not a graph sequence violating Sat($h$), not a uniform proof for available $r\notin F\cup\{s,u\}$, and not a full-premise counterexample. |

The first missing global implication remains

$$\text{outer caps + moving-height uniformity + moving }q\text{-maximality}
\Longrightarrow
\text{typical-output cross-}U\text{ domination},$$

namely, on genuine $O_r=(Z_r,Y)$ mass $1-o(1)$,

$$\frac{\Gamma_o}{p_o^2}\ge1-M^{-R(h)+o(1)},
\qquad R(h)=\frac{2(h-1)^2}{h},$$

or a direct uniform Shannon estimate replacing that conclusion.  The displayed
collision condition is sufficient, not necessary.  Equivalently, one may prove
$H(Z_r\mid Y)\le a/h+o(1)$ directly.  The source relation (3.1) does not supply
either implication, and Davis's lifting cannot be used until the
subextremal-fiber premise in Section 6 is replaced.

## 8. Executed checks and preserved failures

Run from this member directory:

```bash
python3 -B controls.py > controls.out 2> controls.err
python3 -B controls.py > controls.second.out 2> controls.second.err
cmp controls.out controls.second.out
cmp controls.err controls.second.err
python3 -B recovery_reclosed.py > recovery_reclosed.out 2> recovery_reclosed.err
```

The checks use SymPy exact rational/symbolic arithmetic for the target values,
(6.1)--(6.2), the $h=5/3$ inner exponent, the signed $31/6$ source margin, and
the Tao-BSG shortfall.  They also recheck both primary PDF hashes.  In
addition, the checker independently rebuilds the 216-line graph and all 46,656
genuine walks from the checked round-09 m1 control (source credited in the
code), and evaluates (3.1) at four $(\nu,\mu)$ choices; every signed slack is
nonnegative.  This finite graph is not claimed to satisfy Sat($h$), growing
heights, or any adverse-sequence premise.  The expected failed source
transfers are printed as `EXPECTED_FAIL`, not hidden or converted into passes.
No asymptotic graph computation, Lean build, or full-premise probability
simulation is claimed.  Separately, the byte-identical local copy of the
required 51-class `two_base_certificate_reclosed.py` was executed as
`recovery_reclosed.py`: all 209,843 encoded rows passed with empty stderr,
including both $(W,Y)\mapsto Z$ and $(S,Y)\mapsto T$.  As its own output
states, that is an entropy-assignment control only, not a graph/probability
realization or a genuine-posterior check.
