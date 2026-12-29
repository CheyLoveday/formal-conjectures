# Constructive posterior calculus on the genuine three-line chain

## Status

This note proves an exact finite-support reconstruction of the genuine
posterior, including its nonuniform legal-middle weights, and derives the
entropy identities needed to use it. It also gives a genuine rational-chain
countercontrol for exact uniform-weight simplifications and for the false
Round-10 identities.

It does **not** prove the uniform joint cap and does **not** construct a
full-premise adverse sequence. The normalized residual formulas in Section 5
are algebraically equivalent to the target, not a positive geometric gain.
Their sharpness on the Round-10 abstract old-cap law shows why a new geometric
input remains necessary. The finite graph in Section 6 is a control, not a
$\mathrm{Sat}(h)$ realization.

## 1. Source population and notation

Let $G$ be any finite direction-unique set of lines in a rational vector
space, with $N=|G|$ and $P_\ell(a,d)=a+\ell d$. Fix $s\ne v$ and sample the
genuine walk $\Xi=(A,B,C)$ by choosing $B$ uniformly from $G$, then $A$ and
$C$ independently and uniformly from the $P_s(B)$- and $P_v(B)$-fibres. Define
$n_s(u)$ and $n_v(v)$ to be the sizes of those projection fibres in $G$.

Fix $c\ne0$ and $r\notin\{s,u\}$, and put

$$
U=P_s(A)=P_s(B),\qquad V=P_v(B)=P_v(C),\qquad D=d(C),$$
$$X=P_u(A),\quad Y=X+cD,\quad Z=P_r(A),\quad
W=U+\lambda_rD,\quad \lambda_r=c\frac{r-s}{r-u},\quad O=(Z,W).
$$

Direction uniqueness identifies $D$ with $C$. Two distinct projections
identify a line; in particular $(U,V)$ identifies the legal middle line $B$.
For a second slope $t\notin\{s,u\}$, write $T=P_t(A)$ and
$S=U+\lambda_tD$. All entropies in Sections 1--4 are finite and unnormalized;
any one fixed logarithm base may be used.

## 2. Exact legal support and genuine posterior

For an ambient direction $d$ occurring in $G$, let $C(d)$ be its unique line.
Write $B(u,v)$ for the unique ambient line, when it exists, having
$P_s=u,P_v=v$. Define the legal compatibility indicator

$$
\chi(u,d)=\mathbf 1\{B(u,v(d))\in G\},\qquad v(d)=P_v(C(d)),
$$

with $\chi=0$ if $d$ is not a direction of $G$ or $B(u,v)$ does not exist.
Here and below membership of $C(d)$ in $G$ is part of the definition.

**Theorem 1 (exact chain and output posterior).**
For a line $a\in G$ and a direction $d$ occurring in $G$, with $u=P_s(a)$,

$$
\boxed{\quad \Pr(A=a,D=d)=
\frac{\chi(u,d)}{N\,n_s(u)n_v(v(d))}.\quad}\tag{1}
$$

For a non-occurring $d$ the probability is zero. Both $A$ and $D$ are uniform
on their respective line/direction sets. For every $u\in P_s(G)$ and every
direction $d$ occurring in $G$, also

$$
\Pr(D=d\mid U=u)=\mu_u(d):=
\frac{\chi(u,d)}{n_s(u)n_v(v(d))}.\tag{2}
$$

Extend $\mu_u$ by zero to non-occurring directions.

For an output $o=(z,w)$, let $A_{u,z}$ be the unique ambient line determined
by $P_s=u,P_r=z$, and put

$$
d_o(u)=\frac{w-u}{\lambda_r},\qquad
q_o(u)=\mathbf 1\{A_{u,z}\in G\}\,\mu_u(d_o(u)).\tag{3}
$$

The positive $q_o(u)$ are in bijection with the legal walks in the output
fibre, including their middle lines. If $Q_o=\sum_u q_o(u)$, then

$$
\boxed{\quad \Pr(O=o)=\frac{Q_o}{N},\qquad
\pi_o(\xi_u):=\Pr(\Xi=\xi_u\mid O=o)=\frac{q_o(u)}{Q_o}.\quad}\tag{4}
$$

Consequently

$$
T_r:=\sum_o\Pr(O=o)\max_\xi\pi_o(\xi)
=\frac1N\sum_o\max_u q_o(u),\tag{5}
$$

and, with $H$ applied to a finite probability vector,

$$
\boxed{\quad H(U\mid O)=\sum_o\frac{Q_o}{N}\,
H\!\left(\left(\frac{q_o(u)}{Q_o}\right)_u\right).\quad}\tag{6}
$$

**Proof.** For a compatible $(a,d)$, the line $B(u,v(d))$ is unique, and the
sampler assigns it mass $1/N$ and the two endpoints masses $1/n_s(u)$ and
$1/n_v(v(d))$. This proves (1). Summing over the $n_s(u)$ lines $a$ with
$P_s(a)=u$ gives (2), after dividing by $\Pr(U=u)=n_s(u)/N$. Uniformity of $A$
follows by summing, for each $B$ sharing its $P_s$-value with $a$, over all
$C$ in the $P_v(B)$-fibre; the degree factors cancel. Uniformity of $D$ is the
same argument with the endpoint roles reversed.

Given $o$ and $u$, the equations $P_s(A)=u,P_r(A)=z$ recover $A$, while
$D=(W-U)/\lambda_r$ gives $d_o(u)$. Direction uniqueness recovers $C$, and
$(U,V)$ recovers $B$. Thus (3) enumerates precisely the legal walks with
output $o$. Their probabilities are $q_o(u)/N$, proving (4)--(6). $\square$

### Exact-degree and dyadic-$J$ weights

Let $J=(j_s,j_v)$ label the dyadic bins

$$
2^{j_s}\le n_s<2^{j_s+1},\qquad
2^{j_v}\le n_v<2^{j_v+1}.
$$

On a fixed $(O,J)$-fibre, the posterior is obtained by restricting (4), not
by replacing it with an outer-support law. Two exact-degree classes in one
output are not merged. Within an exact degree pair $(n_s,n_v)$, all posterior
atoms are equal. Within a dyadic $J$ class,

$$
\boxed{\quad \frac{\max_\xi\pi_{o,J}(\xi)}
{\min_\xi\pi_{o,J}(\xi)}<4.\quad}\tag{7}
$$

Thus, if $L_{o,J}$ is the number of legal walks in that stratum,

$$
\log L_{o,J}-\log4 < H(\Xi\mid O=o,J)\le\log L_{o,J}.\tag{8}
$$

The first inequality uses $H\ge-\log\max\pi$ and $\max\pi<4/L_{o,J}$.
Equations (7)--(8) retain every atypical and exceptional stratum. They do
**not** assert exact uniformity in a dyadic bin. The same decomposition gives
$T_r=\sum_JT_{r,J}$ with

$$
T_{r,J}=\frac1N\sum_o\max_{u:J(u,o)=J}q_o(u).
$$

Independently of dyadic weights, no reverse entropy shortcut is used:
$\max\pi\ge2^{-H}$ fibre by fibre, and Jensen gives the correct general
inequality $T\ge2^{-H(U\mid O)}$ in base $2$. Small Shannon entropy forces a
large posterior collision probability; large Shannon entropy does not imply
small collision probability. If $\mathcal C_o\ge M^{-e}$, the conventional
exponent $-\log\mathcal C_o/\log M$ is **at most** $e$, not at least $e$.

## 3. Deterministic recoveries and output-conditioned residual

Define

$$
\alpha_\rho=\frac{u-s}{\rho-s},\qquad
\beta_\rho=\frac{\rho-u}{\rho-s},\qquad
\lambda_\rho=c/\beta_\rho .
$$

For $\rho\in\{r,t\}$,

$$
X=\alpha_\rho Z_\rho+\beta_\rho U,\qquad
Y=\alpha_\rho Z_\rho+\beta_\rho W_\rho.\tag{9}
$$

Both coefficients are nonzero. Hence any two of $Z_\rho,W_\rho,Y$ determine
the third, explicitly including

$$
Z=(Y-\beta_rW)/\alpha_r,\qquad T=(Y-\beta_tS)/\alpha_t.\tag{10}
$$

Also $(U,Z)\leftrightarrow A$, $(A,Y)\leftrightarrow(A,D)$, and
$(U,O)\leftrightarrow(D,O)\leftrightarrow\Xi$ on legal support. No assertion
$D=D'$ off diagonal is made without $r\ne u$; here $r\ne u$ is assumed.

**Theorem 2 (one residual posterior variable).**
On every occurring $O$-fibre, $U,A,X,D$ determine one another. Therefore

$$
\omega:=H(U\mid O)=H(A\mid O)=H(X\mid O)=H(D\mid O)=H(\Xi\mid O),\tag{11}
$$

$$
I(A;D\mid O)=I(X;D\mid O)=\omega.\tag{12}
$$

For every available $\rho\ne r$, including $\rho=s,u$ directly,

$$
H(Z_\rho\mid O)=\omega.\tag{13}
$$

The same statements hold after adding any walk-measurable label $J$ to the
conditioning. If an output-only virtual line $\mathcal L$ is
information-equivalent to $O$, its conditional walk law is exactly the same
posterior (4); it adds no new observation or legal full-walk graph.

**Proof.** Use the recoveries above. Given $O,D$, one gets $X=Y-cD$, then $A$
from $(X,Z)$, then $U$. Given $O,U$, one gets the whole walk. For (13),
$(O,Z_\rho)$ contains two distinct projections of $A$, and $Y$ then recovers
the walk. All maps persist after walk-measurable conditioning. $\square$

For the required shift convention, a fixed-$P_r$ shift satisfies

$$
d(A_\tau)=d(A)-\frac{\tau}{r-s},\qquad
P_\ell(A_\tau)=P_\ell(A)+\frac{r-\ell}{r-s}\tau.\tag{14}
$$

No shifted line is asserted to remain in $G$.

## 4. Exact entropy and mutual-information identities

Write

$$
\mathsf h=H(A),\quad \mathsf u=H(U),\quad \mathsf a=H(D\mid U),\quad
x=H(Z),\quad z=H(W),\quad y=H(Y),$$
$$J=I(U;W\mid Z)=I(U;Y\mid Z),\quad K=I(Z;W),\quad
L=I(Z;U\mid W).
$$

**Theorem 3 (constructive entropy ledger).**
For every finite chain in Section 1,

$$
H(A,D)=H(\Xi)=\mathsf h+\mathsf a,\qquad
H(O)=\mathsf h+\mathsf a-\omega,\tag{15}
$$

$$
\boxed{\quad H(O)=x+\mathsf a+J=x+z-K.\quad}\tag{16}
$$

In particular $J+K=z-\mathsf a$. Moreover

$$
I(A;Y)=y-\mathsf a,\qquad I(Z;Y)=K+y-z,\tag{17}
$$

$$
J+K=I(A;Y)-y+z,
$$

$$
I(Z;U)=x+\mathsf u-\mathsf h,
$$

$$
\boxed{\quad L=I(Z;U)-K=x+\mathsf u-\mathsf h-K
=H(O)-z+\mathsf u-\mathsf h.\quad}\tag{18}
$$

Finally

$$
H(U\mid W)=\mathsf u+\mathsf a-z,\qquad
L=H(U\mid W)-\omega,\tag{19}
$$

and

$$
H(A\mid Y)=\mathsf h+\mathsf a-y=H(Z\mid Y)+\omega.\tag{20}
$$

**Proof.** The genuine law gives $A\perp D\mid U$, and $U$ is a function of
$A$; this proves (15). Given $U$, the pair $(Z,W)$ is independent because $Z$
is a function of $A$ and $W$ is a function of $(U,D)$. Also
$H(W\mid U)=H(D\mid U)=\mathsf a$. Since $H(U\mid Z,W)=\omega$,

$$
H(W\mid Z)=H(U,W\mid Z)-\omega
=H(U\mid Z)+H(W\mid U)-\omega
=\mathsf a+J.
$$

This proves $H(O)=x+\mathsf a+J$; $H(O)=x+z-K$ is the definition of $K$.
Because $(A,Y)$ recovers the walk, $H(A,Y)=H(\Xi)$, hence
$I(A;Y)=H(A)+y-H(\Xi)=y-\mathsf a$. The interpolation bijection given $Z$
proves the formula for $I(Z;Y)$, and the chain rule gives
$I(A;Y)=I(Z;Y)+J$.

Conditional independence also gives $I(Z;W\mid U)=0$. Comparing the two chain
expansions of $I(Z;U,W)$ proves $K=I(Z;U)-L$. Since $(U,Z)$ recovers $A$,
$H(Z\mid U)=H(A\mid U)$, yielding $I(Z;U)=x+\mathsf u-\mathsf h$. Given $U$,
$W$ and $D$ determine each other, proving the first part of (19); the second
uses $H(U\mid Z,W)=\omega$. Equation (20) is the chain rule on $A\mid Y$.
$\square$

All terms $J,K,L,\omega$ are nonnegative. Equations (16)--(20) are exact, not
$o(\log M)$ asymptotics, and no independence is asserted after conditioning
on $O$ or $Y$.

## 5. Normalized residual and the exact missing gain

Now impose scalar $\mathrm{Sat}(h)$ saturation and divide all entropies by
$\log M$. Reuse $x,z,y,J,K,L$ for their normalized versions and set
$w=\omega/\log M$. With uniform $o(1)$ errors,

$$
\mathsf h=h+o(1),\quad \mathsf u=1+o(1),\quad y=h+o(1),\quad
\mathsf a=a+o(1),\qquad a:=2h-2.
$$

Define

$$
\Sigma=h+\frac ah,\quad R=a-\frac ah=\frac{2(h-1)^2}{h},\quad
z_0=\frac1{h-1},$$
$$\delta=1+z_0-\Sigma=-\frac{h^3-4h+2}{h(h-1)},\qquad
\Delta=\Sigma-1-a=\frac{(h-1)(2-h)}h.
$$

Let $\Omega=\Sigma-H(O)$ in normalized entropy. Substitution into Theorem 3
gives four expressions for the same residual:

$$
\boxed{\begin{aligned}
\Omega
&=w-R+o(1)\\
&=(1-x)+(z_0-z)+K-\delta+o(1)\\
&=(1-x)+\Delta-J+o(1)\\
&=1+\frac ah-z-L+o(1).
\end{aligned}}\tag{21}
$$

The second line is the combined-slack form. Since $1-x,z_0-z,K$ are
nonnegative up to the stated errors, it also displays exactly where the old
cap $H(O)\le1+z_0+o(1)$ loses $\delta$. The last two forms eliminate $K$ and
$x$, respectively, and are useful for hostile audits of proposed shortcuts.

At $h=5/3$,

$$
a=\frac43,\quad \Sigma=\frac{37}{15},\quad R=\frac8{15},\quad
z_0=\frac32,\quad \delta=\frac1{30},\quad \Delta=\frac2{15},
$$

while $1+z_0=5/2$. A fixed violation forces $w<R$, combined slack below
$\delta$, $J>(1-x)+\Delta$, and $z+L>1+a/h$, all with the corresponding fixed
margin. The sharp old profile

$$
(x,z,K,J,L,w,H(O))=
\left(1,\frac32,0,\frac16,\frac13,\frac12,\frac52\right)
$$

gives $\Omega=-1/30$ in every expression in (21). The exact Round-10
$\mathbb F_2^{18}$ two-base law realizes that profile on its represented
interface. Therefore no additional universal information manipulation of
(15)--(21) can supply the missing $1/30$; that law lacks the rational
geometric, moving-height, and global-$q$ premises and is not an adverse
Green-37 construction.

### First missing implication after this reconstruction

A positive continuation must use the affine legal support in (3), moving
heights, outer caps, and global $q$-maximality to prove one of the weighted
conclusions in (21) uniformly. For example, it suffices to prove

$$
\sum_o\frac{Q_o}{N}H(q_o/Q_o)\ge R\log M+o(\log M),
$$

or $J\le(1-x)+\Delta+o(1)$, directly on these genuine fibres. These are
sufficient reformulations, not results proved here. In particular, the
present note does not relabel them as closure. Any attempted proof that
replaces $q_o$ by uniform dyadic weights, drops exceptional $(O,J)$ strata,
or uses independence after output conditioning is invalid.

## 6. Exact rational countercontrols

Take $s=0,v=1,u=2,r=3,t=-1,c=1$ and the six lines

$$
G=\{(-3,0),(-3,4),(-2,1),(3,2),(3,3),(3,5)\}.
$$

There are 14 genuine legal walks and 13 outputs at $r$. At output $Z=W=9$,
the dyadic bin is $J=(1,0)$ and there are exactly two legal walks:

| $(A,B,C)$ | $(n_s,n_v)$ | genuine walk mass | posterior atom |
|---|---:|---:|---:|
| $((-3,4),(-3,4),(-3,4))$ | $(2,1)$ | $1/12$ | $3/5$ |
| $((3,2),(3,2),(3,2))$ | $(3,1)$ | $1/18$ | $2/5$ |

Thus exact uniformity even within a dyadic-$J$ output fibre is false. The
conditional entropy is

$$
H(3/5,2/5)=\log_25-\frac35\log_23-\frac25\ne1=\log_2L,
$$

because equality would imply $5^5=2^7 3^3$. The posterior collision
probability is $13/25$ and the maximum atom is $3/5$. This is an exact
finite-weight countercontrol only: the constant discrepancy does not refute
the asymptotic dyadic sandwich (8).

The same genuine chain gives

$$
K-I(Z;Y)=(J+K)-I(A;Y)
=-\frac79-\frac13\log_23+\frac5{36}\log_25\ne0,
$$

where nonzero-ness follows from unique prime factorization, and

$$
\boxed{\quad L-\bigl(H(Z,W)-H(A)\bigr)=-\frac12\log_23\ne0.\quad}
$$

These calculations refute the false f10 identities and the false conditional
identity on a genuine rational legal chain, rather than only on an abstract
entropy assignment. They do not give this finite graph $\mathrm{Sat}(h)$
or any adverse asymptotic interpretation.

## 7. Executed checks and dependency leaves

Run from `.ultramath/smy7zdvbv/m9/`:

```bash
python3 -B controls.py > controls.out 2> controls.err
python3 -B algebra_checks.py > algebra_checks.out 2> algebra_checks.err
```

Both commands exited zero with empty stderr. `controls.py` checks all 14
walks, 13 outputs and 13 output-$J$ strata using exact `Fraction` arithmetic.
It verifies (1)--(7), exact-degree uniformity, the dyadic ratio, all maps in
(9)--(14), $A\perp D\mid U$, $Z\perp W\mid U$, and every identity in Theorem 3.
Entropies are represented as exact rational linear combinations of prime
logarithms; no floating entropy equality is used as a certificate. Floating
values in `controls.out` are diagnostics only. The checker also evaluates
$T_r=17/18$ in two independent ways and retains every output stratum.
`algebra_checks.py` uses SymPy symbolic simplification for all four residual
forms and all $h=5/3$ constants.

The dependency leaves are the genuine sampler and direction uniqueness,
finite chain rule, conditional independence $A\perp D\mid U$, nonnegative
(conditional) mutual information, and the stated old outer/first-cut caps
only for the normalized comparison. No transport, Davis lifting,
Green--Ruzsa implication, fixed-$k$ statement, finite-$R$ SD theorem, or
full-premise adverse sequence is claimed. No Lean formalization or
repository-wide test was run. Round-10 bytes and all canonical/campaign
files were left unchanged.
