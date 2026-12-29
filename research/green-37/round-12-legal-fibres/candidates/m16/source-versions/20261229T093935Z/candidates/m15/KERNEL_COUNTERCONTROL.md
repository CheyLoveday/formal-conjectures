# Independent genuine-rational countercontrol to asymptotic pencil-singularity inference

## Outcome and precise scope

I construct an explicit sequence of finite direction-unique rational graphs and
genuine sampled three-line chains for which, at the fixed parameters
$s=0$, $v=2$, $u=3$, $r=1$, $c=2$:

1. every pencil-incidence matrix $\mathcal N_r$ has **zero kernel**;
2. $K_r=I(Z_r;W_r)>0$ for every $k\ge2$, but $K_r\to0$ even before
   normalization;
3. $I(U;W_r)=\log k>0$, and along $n=k^5$ the normalized gap is exactly
   $$\frac{I(U;W_r)}{\log N}=\frac16,\qquad N=kn;$$
4. all genuine walk masses, both middle-degree coordinates, the full-$J$
   posterior, the recoveries, and
   $T_r^2\le\mathbb E\mathcal C_{O_r}\le T_r$, $T_r\le T_r^{(J)}$ are retained
   in the executable controls.

Consequently, **small or vanishing $K_r$ alone does not force eventual
singularity of $\mathcal N_r$**, even when $z_r-a_r$ has a fixed positive
normalized gap. This is an exact asymptotic countercontrol, not an inference
from finite trends.

This is **not** a $\mathrm{Sat}(h)$ realization, an outer-extremal sequence, a
full-premise adverse construction, or a proof/disproof of the Round-12 joint
cap. In this family $P_2$ is injective and $H(U\mid Z_r,W_r)=0$; those failed
premises are essential to the scope. The construction also does not refute a
correctly normalized quantitative near-balance theorem: small $K_r$ can still
imply small absolute probability imbalance through Pinsker. It refutes only
the stronger eventual-zero-kernel/singularity inference and any proposed lemma
that uses that inference without additional hypotheses.

## 1. Construction

Let $k,m,m'\ge1$, put $n=mm'$, $N=kn$, and $L=2m+1$. For
$1\le j\le k$, $1\le x\le m$, $1\le y\le m'$, start with the rational lines
$$
a_{j,x,y}=(jL,0),\qquad d_{j,x,y}=(x-jL,y).
$$
Write $g_{j,x,y}=(a_{j,x,y},d_{j,x,y})$. In each group $j$, replace only the
line with $(x,y)=(1,1)$ by
$$
\widetilde a_j=(jL,0),\qquad \widetilde d_j=(M_j,1),\qquad
M_j=(k+j+1)L^2.
$$
All other lines are unchanged. Write
$\widetilde g_j=(\widetilde a_j,\widetilde d_j)$.

Use $P_t(a,d)=a+td$ coordinatewise and the genuine sampler: $B$ is uniform on
$G$; conditional on $B$, $A$ and $C$ are independent and uniform in the
$P_0(B)$- and $P_2(B)$-fibres. Set
$$
U=P_0(A)=P_0(B),\quad D=d(C),\quad X=P_3(A),\quad Y=X+2D,
$$
$$
Z_r=P_1(A),\qquad W_r=U-D,
$$
so $\lambda_r=c(r-s)/(r-u)=2(1)/(1-3)=-1$. All entropies below are
unnormalized unless a display explicitly divides by $\log N$; write
$a_r=H(D\mid U)$ and $z_r=H(W_r)$.

## 2. Exact projection and direction facts

### Direction uniqueness

For an unmodified line, $x-jL<0$; for a modified line, $M_j>0$. Among
unmodified lines, $L>m$ makes the intervals containing $x-jL$ disjoint for
distinct $j$, so $(j,x,y)$ is recoverable from the direction. The $M_j$ are
strictly increasing. Hence all $N$ directions are distinct.

### The $P_0$-fibres

$P_0(a,d)=a$, so there are exactly $k$ values $U_j=(jL,0)$, each of degree
$n$. Thus $H(U)=\log k$.

### $P_2$ is injective and $C=B$

For an unmodified line,
$$P_2(g_{j,x,y})=(2x-jL,2y),$$
whose first coordinate is negative because $2x\le2m<L\le jL$. For a modified
line,
$$P_2(\widetilde g_j)=(jL+2M_j,2),$$
whose first coordinate is positive and strictly increasing in $j$.

If $2x-jL=2x'-j'L$, then $2(x-x')=(j-j')L$. The left side has absolute value
at most $2m-2<L$, forcing $j=j'$ and then $x=x'$; the second coordinate gives
$y=y'$. Thus $P_2$ is injective. Every genuine $P_2$-fibre is a singleton, so
$C=B$ almost surely and $\deg_2(B)=1$.

### The $P_1$-values and the pencil rank

For unmodified lines, $P_1(g_{j,x,y})=(x,y)$. The value $(1,1)$ is absent,
because that line was modified in every group. Every other $(x,y)$ occurs in
all $k$ groups. For modified lines,
$$P_1(\widetilde g_j)=(jL+M_j,1)=:z_j.$$
These $k$ values are distinct and disjoint from all unmodified values.

The matrix $\mathcal N_r$ has rows indexed by $P_1(G)$ and columns by $P_0(G)$,
with entry one exactly when a line has that pair of projections. The row for
$z_j$ is a singleton in column $U_j$, because $\widetilde g_j$ is the only
line with $P_1=z_j$. These $k$ singleton rows are distinct. Therefore
$$
\operatorname{rank}\mathcal N_r\ge k.
$$
There are only $k$ columns, so $\operatorname{rank}\mathcal N_r=k$ and
$\ker\mathcal N_r=\{0\}$ for every $k,m,m'$.

## 3. Genuine law and exact entropy formulas

Since $C=B$ and each $P_0$-fibre has size $n$, there are $Nn=kn^2$ genuine
walks, all of mass $1/(kn^2)$. Conditional on the group $j$, $A$ and $B$ are
independent uniform lines in that group.

### $W_r$ determines $B$ and $U$

For an unmodified $B=g_{j,x,y}$,
$$W_r=U-D=(2jL-x,-y),$$
with positive first coordinate. For a modified $B=\widetilde g_j$,
$$W_r=(jL-M_j,-1),$$
with negative first coordinate. For two unmodified values, equality of their
first coordinates gives $2(j-j')L=x-x'$; since $|x-x'|\le m-1<2L$, this
forces $j=j'$, then $x=x'$, and the second coordinate gives $y=y'$. The
modified values are strictly decreasing in $j$. Hence $W_r$ determines $B$,
and therefore also $U$ and $D$. It follows that
$$
H(W_r)=\log N,\qquad H(U\mid W_r)=0,\qquad H(U,W_r)=\log N,
$$
and
$$\boxed{I(U;W_r)=\log k.}\tag{1}$$
Also $D=d(B)$ is uniform over the $N$ distinct directions, while conditional
on $U=U_j$ it is uniform over the $n$ directions in that group. Thus
$$\boxed{H(D)=\log N,\qquad H(D\mid U)=\log n.}\tag{2}$$

### The law of $Z_r$

Conditional on $U=U_j$, $A$ is uniform among the $n$ lines in group $j$. Its
$P_1$-value is uniform on $n$ distinct values: the $n-1$ shared values
$(x,y)\ne(1,1)$ and the one modified value $z_j$. Hence
$H(Z_r\mid U)=\log n$.

Unconditionally:

- each of the $n-1$ shared values has probability $1/n$;
- each of the $k$ modified values $z_j$ has probability $1/(kn)$;
- $(1,1)$ has probability zero.

Therefore
$$\begin{aligned}
H(Z_r)
&=(n-1)\frac1n\log n+k\frac1{kn}\log(kn)\\
&=\boxed{\log n+\frac{\log k}{n}}.\end{aligned}\tag{3}$$
Given $W_r$, the group $j$ and $B$ are fixed, while $A$ remains uniform in
that group independently of $B$. Thus $H(Z_r\mid W_r)=\log n$, and (3) gives
$$\boxed{K_r=I(Z_r;W_r)=H(Z_r)-H(Z_r\mid W_r)=\frac{\log k}{n}.}\tag{4}$$
In particular $K_r>0$ when $k\ge2$.

Given $U$, $Z_r$ is a function of $A$ and $W_r$ is a function of $(U,B)$, with
$A\perp B\mid U$; hence $Z_r\perp W_r\mid U$. The two chain-rule expansions of
$I(U,Z_r;W_r)$ give
$$J_r+K_r=I(U;W_r),\qquad J_r:=I(U;W_r\mid Z_r),$$
so
$$\boxed{J_r=\left(1-\frac1n\right)\log k.}\tag{5}$$
Finally, $W_r$ determines $U$, so
$$\boxed{H(U\mid Z_r,W_r)=0.}\tag{6}$$
Given $(Z_r,W_r)$, $W_r$ determines $B=C$ and $U$, and $(U,Z_r)$ determines
$A$ inside its group. Thus every output fibre is a singleton. There is one
full-$J$ degree bin, namely $(\lfloor\log_2n\rfloor,0)$, and all full-$J$
posteriors are trivial. Consequently $T_r=T_r^{(J)}=\mathbb E\mathcal C=1$,
which satisfies the required polarities with equality.

## 4. The asymptotic countercontrol

Take $j\ge2$ and
$$k=j,\qquad m=j^2,\qquad m'=j^3.$$
Then $n=j^5$ and $N=j^6$. Equations (1)–(4) give, with normalization by
$\log N$ explicitly stated,
$$\boxed{K_r=\frac{\log j}{j^5}\longrightarrow0,}\qquad
\boxed{\frac{K_r}{\log N}=\frac1{6j^5}\longrightarrow0,}\tag{7}$$
while
$$\boxed{\frac{I(U;W_r)}{\log N}=\frac{\log j}{6\log j}=\frac16}\tag{8}$$
for every $j\ge2$, and $\ker\mathcal N_r=\{0\}$ for every $j$. Since
$H(W_r)=H(D\mid U)+I(U;W_r)$, the normalized $z_r-a_r$ gap is also $1/6$.

This is fully proved by the displayed formulas; no limit is inferred from the
finite computations. It is consistent with exact $K_r=0$ rigidity: here
$K_r>0$ for every $j\ge2$. It shows precisely why exact rigidity cannot be
converted into eventual singularity merely from $K_r\to0$ and a positive
$z_r-a_r$ gap.

## 5. Failed premises and non-claims

- $P_2$ is injective, so the family does not satisfy the required outer cap at
  $v=2$ on an $h>1$ extremal scale.
- The genuine reverse residual is zero by (6), not the old $1/2$ or required
  $8/15$ at $h=5/3$.
- No global moving-$q$ maximality, growing available-height roster, or
  $\mathrm{Sat}(h)$ scalar profile is asserted.
- The normalized gap in (8) uses $\log N$; it is not relabeled as the
  Round-12 normalization by $\log M$ or as the $h=5/3$ old-cap profile.
- This is not an excluded algebraic/product adverse family offered as a
  counterexample. It is a genuine-rational hostile control for a specific
  logical inference.
- No uniform joint cap, full-premise adverse sequence, quantitative
  near-kernel stability theorem, Davis/Green–Ruzsa transport, or Green-37
  closure is claimed.

## 6. Executable verification

From `.ultramath/smy8hzmhr/m15/`:

```bash
python3 -B kernel_countercontrol.py > kernel_countercontrol.out 2> kernel_countercontrol.err
```

The command exited $0$ and `kernel_countercontrol.err` is empty. The run checks
five exact-mass genuine rational cases, including $N=64$ and $2{,}048$ walks:
direction uniqueness, singleton $P_2$-fibres, full-column-rank pencil matrices
by exact Fraction Gaussian elimination, all walk masses, both degree-bin
coordinates, $(W_r,Y)\mapsto Z_r$, a second-base $(S,Y)\mapsto T$ recovery,
singleton full-$J$ output fibres, and the collision/max-atom polarities. It
compares the exact-mass entropy diagnostics with (1)–(6). Floating logarithms
are diagnostics only; the asymptotic result is proved symbolically above.
