# Exact finite countermodels (genuine rational direction-unique graphs)

Every model is a finite set of lines $g=(a,d)$ with pairwise distinct
directions $d$, genuine sampled chain $B$ uniform, $A,C$ uniform in the
$P_s(B),P_v(B)$ fibers ($P_t(g)=a+td$), and exact rational probabilities.
None is a full-premise Green-37 counterexample or an asymptotic sequence.

## 1. Minimality of the witnesses

Brute-force over direction subsets of $\{-3,\dots,3\}$ with intercepts in
$\{-2,-1,0,1,2\}$ (`minimal_search.py`, $s=0,v=1,u=2,c=1,r=3$; $N=1,\dots,5$)
gives the smallest possible sizes:

| phenomenon | minimum $N$ | example ($d$; $a(d)$) |
|---|---|---|
| off-diagonal $O_r$ collision at $r\notin\{s,u\}$ | 2 | $(-3,-2)$; $(1,-2)$ |
| off-diagonal $O_u=(X,Y)$ collision ($D=D'$) | 3 | $(-3,-2,-1)$; $(0,-2,-2)$ |
| $H(W_r)\ne H(U)$ (refutes false $I(Z;U\mid W)=H(Z,W)-h$) | 2 | $(-3,-2)$; $(-2,-2)$ |
| $H(Y)\ne H(W_r)$ (refutes f10 forms) | 2 | $(-3,-2)$; $(-2,-2)$ |
| all of the above with both $s$- and $v$-fiber max degree $\ge2$ | 5 | $(-2..2)$; $(0,-2,-2,2,-1)$ |

$N=1$ is constant on every variable (no collision, all entropies $0$);
$N=2$ exhaustive search finds no $O_u$ collision, so $N=3$ is minimal for
that qualifier boundary.  The minimal $N=2$ collision witness W2a has
$d\in\{-3,-2\}$, $a=(1,-2)$: 2 walks, both $\deg_s,\deg_v=1$, a single
output at $r=3$ with $p_o=1$, $\mathcal C_o=1/2$ and $D=-3\ne-2=D'$,
$U=1\ne-2=U'$; here $W_r\equiv-8$, $H(W_r)=H(Y)=0$, $H(U)=1$, so the false
identity has value $H(Z,W)-H(A)=-1$ while the true value is $0$ and the
difference $H(U)-H(W_r)=1$.  The minimal $N=2$ entropy witness W2c has
$a=(-2,-2)$, 4 walks: $H(U)=0$, $H(W_r)=1$, $H(Y)=2$, $H(Z,W)=2$,
false value $1$, true value $0$; $H(Y)-H(W_r)=1$ refutes both f10 forms.

## 2. W3a — sharp $r\ne u$ collision at $r=3$

$G=\{( -2,-3),(1,-2),(-2,-1)\}$ (pair $(a,d)$), $s=0,v=1,u=2,c=1,r=3$:
5 legal walks, $\deg_s\in\{1,2\}$, $\deg_v=1$.  At $\rho=r=3$ there is
exactly one off-diagonal output fiber:
$$o=(Z_3,Y)=(-5,-5),\quad L_o=2,\quad p_o=\tfrac12,\quad
  \pi_o=\left(\tfrac23,\tfrac13\right),\quad \mathcal C_o=\tfrac59,\quad
  \max_\xi\pi_o(\xi)=\tfrac23.$$
The two walks have
$(A,D,U)=((1,(-2)),(-2),(1))$ and $((-2,(-1)),(-1),(-2))$ (writing
$a(A),d(A)$), so $A\ne A'$, $D\ne D'$, $U\ne U'$, and
$\Delta D=(r-u)\Delta d(A)/c$.  The opposite polarity check:
$M=|G|=3$, $\mathcal C_o=5/9\ge3^{-1}$ and
$-\log_3(5/9)\approx0.5350\le1$ (at most, not at least).

## 3. W3b — collision at the boundary $\rho=u$ has $D=D'$

$G=\{(0,-3),(-2,-2),(-2,-1)\}$, $s=0,v=1,u=2,c=1$:
8 legal walks, $\deg_s\in\{1,2\}$, $\deg_v\in\{1,2\}$.  At the boundary
output $O_u=(X,Y)$ there are 2 off-diagonal fibers, each with two walks:
$$o=(-6,-9),\quad (A,A')=((0,-3),(-2,-2)),\quad D=D'=-3,\ U=0\ne-2,$$
$$o=(-6,-7),\quad (A,A')=((0,-3),(-2,-2)),\quad D=D'=-1,\ U=0\ne-2.$$
Every pair has $D=D'$ and $U\ne U'$, confirming that the premise $r\ne u$
is exactly what excludes $D=D'$; at $\rho\ne u$ (W3a, W5, G3) every
off-diagonal collision has $D\ne D'$.

## 4. W3c — entropy countermodel for the false identities

$G=\{(-2,-3),(-2,-2),(-2,-1)\}$ (constant intercept): 9 legal walks,
$\deg_s=(3)$ (so $U\equiv-2$, $H(U)=0$), $\deg_v=1$.  At $r=3$:
$H(A)=H(W_r)=\log_2 3$, $H(Y)=2.725481$, $H(Z_r,W_r)=3.169925$ bits,
$H(U)-H(W_r)=-\log_2 3$, $H(Y)-H(W_r)=1.140518$.
Hence the true $I(Z;U\mid W)=0$ while the false $H(Z,W)-H(A)=\log_2 3$
bits; and $K=I(Z;Y)$ / $J+K=I(A;Y)$ fail.

## 5. W5 — combined nondegenerate witness (5 lines, 10 walks)

$G=\{(0,-2),(-2,-1),(-2,0),(2,1),(-1,2)\}$ (pair $(a,d)$),
$s=0,v=1,u=2,c=1$, $r=3$, $t=-1$; $\lambda_r=-2$, $\lambda_t=1/3$;
$\deg_s=(1,1,1,2)$, $\deg_v=(1,1,1,2)$ (four dyadic $J$ bins).  Exact values:
- $H(A)=\log_2 5$; $H(U)=-0.4\log_2 2+\log_2 5=1.921928$;
  $H(D)=\log_2 5$; $H(Y)=2.284184$; $H(Z_r)=1.921928$;
  $H(W_r)=\log_2 5=2.321928$; $H(Z_t)=\log_2 5$; $H(W_t)=2.721928$;
  $H(Z_r,W_r)=H(Z_r,Y)=2.721928$; $H(X)=H(V)=1.921928$.
- $K_r=I(Z_r;W_r)=1.521928$; $J_r=I(U;Y\mid Z_r)=0$;
  $I(Z_r;U)=1.521928$; $I(Z_r;U\mid W_r)=0$ exactly;
  false value $H(Z_r,W_r)-H(A)=0.4$ bits; exact difference
  $H(U)-H(W_r)=-0.4$ bits.
- $H(Y)-H(W_r)=-0.037744$ bits, so $K_r=1.521928\ne I(Z_r;Y)=1.484184$
  and $J_r+K_r=1.521928\ne I(A;Y)=1.484184$: both f10 forms fail.
- Collisions: at $r=3$ one fiber $o=(5,5)$ with $L=2$, $p_o=2/5$,
  $C_o=1/2$, pair $A=(2,1),A'=(-1,2)$, $D=1\ne2$, $U=2\ne-1$;
  at $u=2$ two fibers each with $D=D'$ and $U\ne U'$;
  at $s=0$ one fiber with $U=U'$ and $D\ne D'$.
- Boundary failure: $T_s=19/20<1=2^{-H(U\mid O_s)}$ and
  $H(\Xi\mid O_s)=1/10>0=H(U\mid O_s)$.
- Same-$J$: 9 $(O,J)$ fibers at $r=3$; posterior uniform on each;
  $\mathbb E\log L_{o,j}=H(\Xi\mid O_r,J)=0.4$ bits.

## 6. G2 — squares graph (7 lines, 24 walks)

$d\in\{-3,\dots,3\}$, $a(d)=d^2$; $s=0,v=1,u=2,c=1,r=3,t=-1$.
Nonuniform degrees $\{1,2\}$ at both endpoints, three dyadic $J$ bins.
Exact values: $H(A)=H(D)=\log_2 7$; $H(U)=1.950212$; $H(Y)=3.753434$;
$H(Z_r)=2.235926$; $H(W_r)=3.235926$; $H(Z_r,W_r)=H(Z_r,Y)=4.280395$;
$K_r=1.191458$; $J_r=0.330183$; $I(Z_r;U\mid W_r)=0.187325$;
false $H(Z_r,W_r)-H(A)=1.473040$ (difference $H(U)-H(W_r)=-1.285714$);
$H(Y)-H(W_r)=0.517508>0$ refutes both f10 forms.
Three off-diagonal fibers at $r=3$; none at $t=-1$ or $u=2$.
Same-$J$: 22 $(O,J)$ fibers, $\mathbb E\log L_{o,j}=H(\Xi\mid O,J)=1/7$
bits, $T_{r,J}=25/28$.

## 7. G3 — the round-09 216-line, 46,656-walk rational control

Lines $g_{u,j}=((u\bmod3,0),(-u,4^j))$, $u=0,\dots,5$, $j=0,\dots,35$
(216 distinct directions); $s=0,v=1,u=2,c=2,r=1,t=-2$; $\lambda_r=-2$,
$\lambda_t=1$.  Here $\deg_s\equiv72$, $\deg_v\equiv3$ (one $J$ bin
$(6,1)$), all 46,656 walk weights equal.  Exact entropies (bits):
$H(A)=H(D)=\log_2 216=7.754887502$; $H(U)=\log_2 3=1.584962501$;
$H(V)=H(Z_r)=\log_2 72=6.169925001$; $H(X)=H(A)$;
$H(Y)=13.440059032$; $H(Z_t)=7.421554169$; $H(W_r)=8.784294447$;
$H(W_t)=8.060986114$; $H(Z_r,W_r)=H(Z_r,Y)=14.954219449$; $K_r=0$ exactly;
$J_r=1.029406945$; $I(Z_r;U)=0$; $I(Z_r;U\mid W_r)=0$;
false $H(Z_r,W_r)-H(A)=7.199331947$; $H(Y)-H(W_r)=4.655764585$.
Collisions: 12,960 pairs at $r=1$, 5,184 pairs at $t=-2$, 45,684 pairs at
$s=0$, none at $u=2$; all satisfy the vector chord identity in $\mathbb Q^2$
and the $D$-shift equation.  Scalar embedding $L(x,y)=-97x+y$ (injective on
every direction and variable value on legal walks) preserves all exact
entropy profiles; on the scalar graph the chord determinant
$A(\alpha)-A(\alpha')=-\rho(\alpha-\alpha')$ holds on all 12,960 pairs at
$r=1$ (scalar check; the vector identity was checked at every slope).
$T_r=13/18$, $T_t=8/9$; both $\ge2^{-H(U\mid O_\rho)}$; R10 Theorem 1 with
$\delta=1/10$ passes on all $r,t$ fibers.

## 8. Refuted claims summary

| claim | status | exact witness |
|---|---|---|
| $I(Z;U\mid W)=H(Z,W)-h$ (m1 §5, normalized) | false; diff $=H(U)-H(W)$ | W5, W3c, G3 (7.199 bits) |
| $K_r=I(Z_r;Y)$ (f10) | false; diff $=H(Y)-H(W_r)$ | W5, G2, G3 (4.656 bits) |
| $J_r+K_r=I(A;Y)$ (f10) | false; diff $=H(Y)-H(W_r)$ | W5, G2, G3 |
| $D\ne D'$ off-diagonal at $\rho=u$ | false; $D=D'$ forced | W3b, W5 |
| $T_\rho\ge2^{-H(U\mid O_\rho)}$ at $\rho=s$ | false; $19/20<1$ | W5 |
| collision exponent "at least" $e$ when $C\ge M^{-e}$ | false polarity | W3a ($5/9\ge1/3$, exponent $0.535\le1$) |
| output-only lines lose the posterior | false; $H(\Xi\mid L)=H(U\mid O_r)$ | all controls |
| wrong shift sign $P_\ell(A_t)=P_\ell(A)+\frac{t(\ell-r)}{r-s}$ | false | `shift_checks` |
