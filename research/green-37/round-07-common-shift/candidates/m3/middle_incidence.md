# Middle-line incidence: exact support reduction and an outer-only obstruction

## Outcome and scope

This note gives two exact finite results for G37-S2.

1. **Legal-support reduction.** Once a shifted first line is known to lie in the
   *legal* support of the observed $Y$-fiber, direction uniqueness and the two
   joining recoveries force both other lines and make middle-line viability
   automatic. Before degree stratification, the full common-shift set is
   exactly a one-line legal-support condition. Thus $K_B$ need not cause an
   additional loss after that stronger condition has been proved.
2. **No outer-only survival theorem.** For every finite set $T$ of nonzero
   rational shifts there is a direction-unique graph and a genuine realized
   three-line chain for which every $t\in T$ has both shifted outer lines in
   $G$, preserves $Z_r,Y,W_r$ exactly, and yet has its uniquely reconstructed
   middle line outside $G$. Hence no lower bound for middle survival can follow
   from outer viability counts or densities alone.

These are new deductions and finite adverse controls, **not** a proof of the
requested asymptotic bound, not a positive-exponent reservoir construction,
and not a full-premise counterexample. The finite model does not establish
$q$-maximality, the growing-height outer caps, moving-height uniformity, or a
slope-roster/$M$ relation. Degree bins are outside this note except for the
exact way their label enters the support reduction.

There is also a basic source-audit problem: under Davis's explicit convention
$P_t(a,d)=a+td$, the frozen target's mandated **plus** sign for $d(A_t)$ is
incompatible with its own interpolation formula. The geometrically correct
sign is minus. This is an inconsistency in the round-07 shift audit, not a
counterexample to Green 37.

## 1. Sourced setup

The following facts are sourced from

- `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`,
  Sections 1--2;
- `research/green-37/round-05-conditional-defect/evidence/d4-sumset/reverse_fiber_sumset.md`,
  Sections 1 and 4; and
- `research/green-37/round-07-common-shift/campaign/common-shift-brief.txt`,
  Sections 2--3 (used only after checking its algebra).

A line is $g=(a,d)$, with $P_t(g)=a+td$ and $d(g)=d$. A graph has distinct
directions, so a direction determines at most one line in $G$. The genuine
chain law chooses $B$ uniformly on $G$, then chooses $A,C$ independently and
uniformly in the $P_s(B)$- and $P_v(B)$-fibers, respectively, where $s\ne v$.
All three marginals are uniform. Also
$$Y=P_u(A)+cD,\qquad D=d(C),\qquad Z_r=P_r(A),$$
$$W_r=P_s(B)+\lambda D,\qquad
\lambda=c\frac{r-s}{r-u},\qquad c\ne0,$$
with $r\notin\{s,u\}$. Direction uniqueness and $s\ne v$ give the recovery:
from $(A,Y)$ recover $D$, then $C$, then $B$ from its values at $s,v$.
Conversely a legal chain determines $(A,Y)$.

The projective identity from the second cut is
$$Y=\frac{u-s}{r-s}Z_r+\frac{r-u}{r-s}W_r.\tag{1}$$
Thus an observed $(z,w)$ also fixes $y$.

## 2. Shift audit: the interpolation and the sign

Fix a realized chain and put $\xi_0=P_s(B)$. For a shift $t$, impose
$$P_r(A_t)=P_r(A)=z,\qquad P_s(A_t)=\xi_0+t.$$
Two projections determine a line, and affine interpolation gives
$$\boxed{P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}\,t.}\tag{2}$$
In particular, since $d(g)=(P_r(g)-P_s(g))/(r-s)$,
$$\boxed{d(A_t)=d(A)-\frac{t}{r-s}.}\tag{3}$$
Equation (3) also follows by subtracting two instances of (2), or by
differentiating (2) in $\ell$. Therefore the plus sign mandated in the frozen
round-07 statement cannot simultaneously hold with (2) under Davis's
coordinates. The untrusted source's minus sign for $d(A_t)$ was correct.

The remaining shift formulas are consistent. From (2) at $\ell=u$ and fixed
$Y$,
$$P_u(A_t)=P_u(A)+\frac{r-u}{r-s}t,$$
$$D_t:=\frac{Y-P_u(A_t)}c=D-\frac{r-u}{c(r-s)}t
=D-\frac{t}{\lambda}.\tag{4}$$
Consequently the required exact invariances hold:
$$\boxed{P_u(A_t)+cD_t=Y,}\tag{5}$$
$$\boxed{(\xi_0+t)+\lambda D_t=\xi_0+\lambda D=W_r.}\tag{6}$$
The proof of (5) uses (2) and (4), not the erroneous plus version of (3).

For a concrete check, take $A=(3,5)$, $r=2$, $s=0$, $t=4$. Then (2) gives
$A_t=(7,3)$, so $d(A_t)=3=5-4/2$, whereas the mandated plus formula gives $7$.
The runnable control checks this and the exact $Y,W$ identities with rational
arithmetic.

## 3. Exact middle-incidence/support lemma

Fix a finite direction-unique graph and its genuine chain law. For each
occurring $y$, define the **legal first-line support**
$$S_y:=\{a\in G:\Pr(A=a,Y=y)>0\}.\tag{7}$$
This is generally smaller than the set of all graph lines algebraically
compatible with $y$.

### Lemma (unique completion)

Every $a\in S_y$ has exactly one legal completion $(a,B,C)$ with $Y=y$. It is
obtained by
$$D=(y-P_u(a))/c,$$
then taking $C$ to be the unique line of direction $D$ in $G$, and taking $B$
to be the unique ambient line satisfying
$$P_s(B)=P_s(a),\qquad P_v(B)=P_v(C).\tag{8}$$
Conversely, an ambient line $a$ having such a legal completion belongs to
$S_y$.

**Proof.** Existence of a completion is the definition of positive support
probability. Its $D$ is forced by $Y=P_u(a)+cD$ and $c\ne0$; its $C$ is forced
by direction uniqueness; and its $B$ is forced by (8) because $s\ne v$. The
converse is immediate from positivity of every atom in the genuine chain
law's support. $\square$

Now fix an original chain with observations $(z,w)$ and let $y$ be given by
(1). Define $A_t$ by (2), $D_t$ by (4), and $B_t$ by (8) whenever $A_t\in G$
and $D_t\in d(G)$. As in the campaign brief, put
$$K_A=\{t:A_t\in G\},\quad K_C=\{t:D_t\in d(G)\},\quad
K_B=\{t:B_t\in G\}.$$
Let $J_t$ be the endpoint-degree-bin pair of a fully legal reconstructed
chain.

### Theorem (one-line form of the full intersection)

With exactly the shift maps above,
$$\boxed{\{t:A_t\in S_y\}=K_A\cap K_C\cap K_B,}\tag{9}$$
and, for a prescribed bin pair $j$,
$$\boxed{\{t:A_t\in S_y,\ J_t=j\}
=K_A\cap K_C\cap K_B\cap K_J.}\tag{10}$$

**Proof.** If $A_t\in S_y$, the unique-completion lemma supplies a legal chain
with the same $y$. By (2), its $Z_r$ is $z$, and by (5)--(6) its $W_r$ is $w$.
Uniqueness makes its outer and middle lines precisely the reconstructed ones,
so all three memberships hold. Conversely, any member of the right-hand side
is a legal chain with the same $Y=y$, hence its first line belongs to $S_y$.
The degree label is determined by that unique chain, proving (10). $\square$

Equivalently, for a candidate reservoir $K$,
$$K\cap K_A\cap K_C\cap K_B=\{t\in K:A_t\in S_y\}.$$
There is no independent middle-line failure left after membership in $S_y$
has been established. Testing only $A_t\in G$ and $D_t\in d(G)$ is strictly
weaker, as Section 4 shows.

For reference, without using shift coordinates the legal-walk count can be
written
$$L_{z,w,j}=\#\{a\in S_y:P_r(a)=z,\ W(a,y)=w,\ J(a,y)=j\},\tag{11}$$
where $(B_{a,y},C_{a,y})$ is the unique completion and
$W(a,y)=P_s(B_{a,y})+\lambda d(C_{a,y})$. This is an exact finite support
statement, not a lower bound on its cardinality.

### Consequence for a proposed common-shift proof

If a popular-shift argument proves that its reservoir lies in $S_y$, then the
combined outer/middle failure fraction is exactly the legal-support failure
fraction; no additional union-bound term for $K_B$ is needed. By contrast,
Davis's global direction differences $d+k\in d(G)$ do not by themselves prove
this fiber-relative statement: their representations may use different
intercepts and different $P_r$- or $Y$-fibers. A successful reservoir argument
must preserve the exact legal support, not merely direction occurrence.

No large $S_y$-reservoir is constructed here. In fact, exhibiting enough
elements of a fixed $(z,w)$-fiber of $S_y$ is the original counting problem,
so (9)--(11) should be used to prevent a false composition step, not presented
as closure.

## 4. Arbitrarily many outer-viable shifts with no middle survivor

The following new finite family makes the preceding distinction explicit.
Take
$$s=0,\qquad u=2,\qquad v=1,\qquad r=3,\qquad c=1,$$
so $\lambda=3$. Let $T$ be any finite subset of $\mathbb Q\setminus\{0\}$ and
put $T_0=T\cup\{0\}$. Choose $\alpha,\gamma\in\mathbb Q$ satisfying the finite
set of avoidance conditions
$$\alpha\ne0,\quad \gamma\ne0,\quad
3\alpha,3\gamma\notin T,$$
$$3(\alpha-\gamma)\notin(T_0-T_0),\qquad
\gamma-\alpha\notin T.\tag{12}$$
Such choices exist because (12) excludes only finitely many rational values.
For example, $\alpha=10,\gamma=20$ works for $T=\{1,2\}$ and for
$T=\{1,\ldots,8\}$.

Define lines
$$B_0=(0,0),\qquad A_t=(t,\alpha-t/3)\quad(t\in T_0),$$
$$C_0=(-\gamma,\gamma),\qquad C_t=(0,\gamma-t/3)\quad(t\in T),$$
and let
$$G=\{B_0\}\cup\{A_t:t\in T_0\}\cup\{C_t:t\in T_0\}.$$
The conditions on the first two lines of (12) are exactly enough to make all
directions in $G$ distinct. The original triple $(A_0,B_0,C_0)$ is legal since
$$P_0(A_0)=P_0(B_0)=0,\qquad P_1(B_0)=P_1(C_0)=0.$$
It has positive probability under the genuine chain law on $G$.

For each $t\in T$, define the ambient middle line
$$B_t=(t,\gamma-4t/3).$$
Direct affine calculation gives
$$P_0(A_t)=P_0(B_t)=t,\qquad P_1(B_t)=P_1(C_t)=\gamma-t/3,$$
$$P_3(A_t)=3\alpha,\qquad
P_2(A_t)+d(C_t)=2\alpha+\gamma,$$
$$P_0(B_t)+3d(C_t)=3\gamma.$$
Thus $A_t,C_t$ are the required outer reconstructed lines and all three
observations are unchanged. The last condition in (12), together with
$t\ne0$, ensures $B_t\notin G$: its intercept rules out equality with $B_0$ or
any nonzero-$t$ $C$-line; equality with $C_0$ is incompatible with its
direction; and equality with $A_s$ forces $s=t$ and $t=\gamma-\alpha$.

Therefore every prescribed $t\in T$ belongs to $K_A\cap K_C$ but not to $K_B$.
In particular, outer failure fractions can both be zero on a reservoir $T$
while its middle and full-legal survival fractions are zero. By (9), this is
equivalent to $A_t\notin S_y$ for every $t\in T$. The size of $T$ is arbitrary,
so no fixed density or cardinality threshold depending only on outer viability
can repair this implication.

This family does **not** assert that zero is the only full shift, and it is not
an asymptotic fiber-size estimate. It refutes only an outer-only composition
lemma.

## 5. Full-premise audit and unresolved steps

| Premise or obligation | Status of the finite family/results |
|---|---|
| Direction uniqueness | Exact by (12), exhaustively checked |
| Genuine sampled-walk law and conditional independence given $B$ | Exact; chain support and weights enumerated |
| Uniform $A,B,C$ marginals | Exact rational check |
| Direction and two-projection recovery maps | Exact |
| Correct $Y,W_r$ invariance | Exact for every prescribed shift |
| $q$-maximality | **Not established** |
| Outer projection caps | **Not established** |
| Moving-height uniformity | **Not modeled** |
| Slope-roster size versus $M$ | **Not modeled** |
| Positive-exponent common reservoir | **Not constructed** |
| Dyadic degree-bin margin | Only the exact label identity (10); no margin proved |
| Full Green-37 counterexample | **No** |

The unresolved asymptotic step is now sharply stated: construct many shifts in
the legal support $S_y$ of one observed $(z,w)$-fiber (and then retain a degree
stratum), using the full global premises. Separate popular direction shifts,
outer graph membership, or independent viability of $A_t$ and $C_t$ do not
answer that step.

At Davis's actual cubic saturated branch, the previously audited second-cut
argument in `reverse_fiber_sumset.md` Section 2 already proves the entropy form
of the target; this note does not replace or weaken that proof. The support
reduction applies equally below the cubic, where the requested new counting
input remains open.

## 6. Runnable controls

Files in this member directory:

- `.ultramath/smy0bfqy5/m3/middle_incidence_control.py`
- `.ultramath/smy0bfqy5/m3/middle_incidence_control.out`
- `.ultramath/smy0bfqy5/m3/middle_incidence_control_8.out`

Run from `.ultramath/smy0bfqy5/m3/`:
```bash
python3 middle_incidence_control.py
python3 middle_incidence_control.py --shifts 1,2,3,4,5,6,7,8
```

Both runs passed. The script uses only exact `Fraction` arithmetic. It checks
unique directions, normalization and uniform marginals of the genuine chain
law, the original chain's support, all reconstruction equations, fixed
$Y,Z,W$, outer membership, middle nonmembership, and absence from $S_y$ for
all prescribed nonzero shifts. It also checks the sign counterexample and six
instances of interpolation. No floating point, finite-field quotient, local
XOR model, or dependency installation is used. Passing these finite controls
is not evidence that the omitted global asymptotic premises hold.
