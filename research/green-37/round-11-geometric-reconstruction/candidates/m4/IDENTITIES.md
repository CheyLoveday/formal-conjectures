# Verified and refuted identities / guards (exact finite oracle)

All checks use exact rational probabilities and exact entropy arithmetic:
each entropy is represented as a $\mathbb Q$-linear combination of
$\log_2 p$ over primes $p$ (`LogVec` in `oracle.py`).  Equality of two such
combinations is decided exactly by unique factorization, since
$\sum_p q_p\log p=0$ with $q_p\in\mathbb Q$ forces all $q_p=0$.  The four
graphs exercised are:

| id | lines | ambient | walks | parameters |
|---|---|---|---|---|
| W3a | $d\in\{-3,-2,-1\},\ a=(-2,1,-2)$ | 1D | 5 | $s=0,v=1,u=2,c=1,r=3$ |
| W3b | $d\in\{-3,-2,-1\},\ a=(0,-2,-2)$ | 1D | 8 | $s=0,v=1,u=2,c=1,r=3$ |
| W3c | $d\in\{-3,-2,-1\},\ a=(-2,-2,-2)$ | 1D | 9 | $s=0,v=1,u=2,c=1,r=3$ |
| W5 | $d\in\{-2..2\},\ a=(0,-2,-2,2,-1)$ | 1D | 10 | $s=0,v=1,u=2,c=1,r=3,t=-1$ |
| G2 | $d\in\{-3..3\},\ a=d^2$ | 1D | 24 | $s=0,v=1,u=2,c=1,r=3,t=-1$ |
| G3 | lines $((u\bmod3,0),(-u,4^j))$, $u<6,\ j<36$ (round-09 216-line graph) | 2D | 46656 | $s=0,v=1,u=2,c=2,r=1,t=-2$ |

G3 has a direction-unique scalar embedding $L(x,y)=-97x+y$ injective on every
direction and variable value occurring on legal walks; the embedded scalar
graph has identical exact entropy profiles (`verify_artifacts.py`).

## A. Guards that are confirmed exactly (all controls, all walks)

1. **Affine slope law** $X=\alpha_\rho Z_\rho+\beta_\rho U$,
   $Y=\alpha_\rho Z_\rho+\beta_\rho W_\rho$ for $\rho\in\{r,t\}$ (and every
   other tested $\rho$), with $\alpha_\rho=(u-s)/(\rho-s)$ and
   $\beta_\rho=(\rho-u)/(\rho-s)$ both nonzero.
2. **$(W,Y)\to Z$ and $(S,Y)\to T$**:
   $Z_\rho=(Y-\beta_\rho W_\rho)/\alpha_\rho$ and
   $T=(Y-\beta_t S)/\alpha_t$ on every legal walk; inverse formulas match
   the direct definitions.  On G3 the pair recovery was checked on all
   46,656 walks.
3. **Every stated recovery** including $(U,Z_\rho)\to A$,
   $(Z_r,Z_t)\to A$, $(U,V)\to B$, $(A,Y)\to D\to$ walk,
   $(U,W_\rho)\to(U,D)$, $(U,O_\rho)\to$ walk, $(D,O_\rho)\to$ walk,
   $(O_r,O_t)\to$ walk, $(W_r,W_t)\to(U,D)$, $(Z_t,W_r,Y)\to$ walk:
   deterministic on all legal walks and matching explicit formulas.
4. **Legal middle support**: all rows are true legal walks
   $A,B,C\in G$ with $P_s(A)=P_s(B)$ and $P_v(C)=P_v(B)$; the posterior
   formula of round-10 m6,
   $q_o(u)=\mathbf 1_{A_{u,z}\in G}\,\mu_u(d_u)$, matches the brute-force
   posterior on every fiber of W5/G2/G3 at $\rho=r$ and $\rho=t$, and
   $\Pr(O_\rho=o)=Q_o/|G|$ holds exactly.
5. **Conditional independence**: $A\perp D\mid U$, $A\perp D\mid V$,
   $Z_\rho\perp W_\rho\mid U$ ($\rho=r,t$), $A\perp B\mid U$,
   $B\perp C\mid V$; exact integer-weight row checks on all controls.
6. **Corrected round-10 identities**:
   $I(Z;Y)=K+H(Y)-H(W)$ and $J+K=I(A;Y)-H(Y)+H(W)$ (note the *minus*
   $H(Y)$), $J=I(U;Y\mid Z)=I(U;W\mid Z)$,
   $I(Z;U)=H(Z)+H(U)-H(A)$,
   $I(Z;U\mid W)=I(Z;U)-K=H(Z)+H(U)-H(A)-K=H(Z,W)-H(W)-H(A)+H(U)$.
7. **Normalized guard**: the exact unnormalized identity is
   $I(Z;U\mid W)=H(Z)+H(U)-H(A)-K_\rho$ (A4).  Dividing by $\log M$ gives
   $x+u-h-K$ with $u=H(U)/\log M$ and $K=K_\rho/\log M$; under
   $\mathrm{Sat}(h)$, $u=1+o(1)$ so this is $x+1-h-K+o(1)$.  This is the
   formula used; the round-10 m1 Section-5 expression $H(Z,W)-h$ is false
   (below).
8. **Collision equations and sharp $r\ne u$ qualifier** (Theorem B):
   on every off-diagonal collision at $\rho\in\{s,u,r,t\}$ the exact vector
   identities $\Delta U=(s-\rho)\Delta d(A)$,
   $\Delta D=(\rho-u)\Delta d(A)/c$, $\Delta X=(u-\rho)\Delta d(A)$ hold;
   $\Delta D\ne0\iff\rho\ne u$, $\Delta U\ne0\iff\rho\ne s$; at $\rho=u$ all
   collisions have $D=D'$ (W3b, W5, G2/G3 empty at $u$ where no collision
   occurs), at $\rho\ne u$ all have $D\ne D'$.
9. **Two-slope disjointness**: max common fiber $=1$ for every pair of
   distinct slopes among $\{s,u,r,t\}$ on W5, G2, G3 (checked over all legal
   walks; e.g. 33,696 and 41,472 outputs on G3 at $r=1,t=-2$ with 46,656
   walks).
10. **Chord/determinant form**: on all 12,960 colliding pairs of the scalar
    G3 control at $\rho=1$, $A(\alpha)-A(\alpha')=-\rho(\alpha-\alpha')$
    (and vector form in $\mathbb Q^2$); the $D$-shift equation also holds.
11. **Shift convention**: for $A_\tau=(a+\frac{\tau r}{r-s},
    d-\frac{\tau}{r-s})$ (with $P_\ell=a+\ell d$),
    $P_\ell(A_\tau)=P_\ell(A)+\frac{\tau(r-\ell)}{r-s}$ and
    $d(A_\tau)=d(A)-\frac{\tau}{r-s}$; with
    $C_\tau=(a_C+\frac{v\tau}{\lambda_r},D-\frac{\tau}{\lambda_r})$ one has
    $P_v(C_\tau)=P_v(C)$, $W_r(A_\tau,C_\tau)=W_r$, $Y(A_\tau,C_\tau)=Y$.
    The opposite sign $\frac{\tau(\ell-r)}{r-s}$ is refuted by exact
    evaluation (`shift_checks`).
12. **Output-only virtual lines retain the posterior**: for
    $L=(Z_r,Y-Z_r)$, $L\leftrightarrow O_r$, $H(\Xi\mid L)=H(U\mid O_r)$
    exactly, and $L$-fibers contain pairs of distinct legal walks with
    $U\ne U'$, $D\ne D'$.  (Output-only lines add no *new* observation or
    full-walk direction uniqueness, per the correction; they do not lose
    the genuine conditional walk law.)
13. **Collision polarity (at most)**: for an output with exact rational
    $\mathcal C_o$, $\mathcal C_o\ge M^{-e}$ is equivalent to
    $e_o=-\log_M\mathcal C_o\le e$; certified with rational interval bounds
    on $\log_2$ primes (`lv_sign_interval`, `exact_ge_rat_vs_2neg`).
    Example W3a at $r=3$: $\mathcal C_o=5/9$, $p_o=1/2$, $\max_\xi\pi_o=2/3$,
    $M=|G|=3$: $5/9\ge 3^{-1}$ and $-\log_3(5/9)=0.5350\le1$; the opposite
    "exponent at least $e$" claim fails.
14. **Round-10 m1 necessary-reservoir inequality** (scope
    $r\notin\{s,u\}$): on W5, G2, G3 and every tested output fiber with
    $\delta=1/10$, the theorem's conclusions
    $\Pr(\mathcal G)\ge\delta/(2T-\delta)$,
    $\mathcal C_o\ge2^{-\tau}$, $\max_\xi\pi_o\ge2^{-\tau}$ and the
    transversal mass bound hold with certified interval comparisons.
15. **Legal transversal mass** $T_\rho=\sum_o\Pr(O_\rho=o)\max_\xi\pi_o(\xi)$:
    $T_\rho\ge2^{-H(U\mid O_\rho)}$ and the same-$J$ version
    $T_{\rho,J}\ge2^{-H(U\mid O_\rho,J)}$ hold on all controls for
    $\rho\notin\{s,u\}$ (G3 at $r=1$: $T=13/18\ge2^{-5/9}$; at $t=-2$:
    $T=8/9\ge2^{-2/9}$).  Exact same-$J$ checks: on W5/G2/G3 the posterior
    is uniform on each $(O,J)$ fiber and
    $\mathbb E\log L_{o,j}=H(\Xi\mid O,J)$ holds exactly.
16. **Old-cap rational arithmetic** (sympy exact): $R=8/15$, $a=4/3$,
    $z_0=3/2$, $b_{\rm old}=5/6$, $a/h=4/5$, target $37/15$, old $5/2$,
    $\delta=1/30$, and $\delta=-F(h)/(h(h-1))$ with $F(h)=h^3-4h+2$.

## B. Claims refuted exactly (with minimal witnesses)

### B1. The round-10 m1 Section-5 identity
$I(Z_r;U\mid W_r)=H(Z_r,W_r)-h\log M$ (in unnormalized form with
$h\log M:=H(A)$) is **false**.  By (A4) the exact difference is
$H(U)-H(W_r)$:
$$I(Z_r;U\mid W_r)-\bigl(H(Z_r,W_r)-H(A)\bigr)=H(U)-H(W_r).$$
It holds iff $H(W_r)=H(U)$.  Exact refutations:

* W5 ($r=3$): $I(Z;U\mid W)=0$ bits, $H(Z,W)-H(A)=0.4$ bits,
  $H(U)-H(W_r)=-0.4$ bits.
* G3 ($r=1$): $I(Z;U\mid W)=0$ bits exactly, $H(Z,W)-H(A)=7.199331947$
  bits, $H(U)-H(W_r)=-7.199331947$ bits.  The exact unnormalized identity
  gives $H(Z)+H(U)-H(A)-K=6.169925+1.584963-7.754888-0=0$ bits; the false
  value $H(Z,W)-H(A)=7.199$ bits.  (In the normalized notation the constant
  $1$ is $H(U)/\log M$, which equals $1+o(1)$ only under $\mathrm{Sat}(h)$;
  on G3 with $M=|G|$ it is $H(U)/\log M=0.2044$, and
  $x+u-h-K=0.7956+0.2044-1-0=0$ bits per bit, matching $I=0$.)
* On round-10 m4's $\mathbb F_2^{18}$ law the correction's numbers are
  $6+6-10-0=2$ bits (true), vs $15-10=5$ bits (false); consistent with
  (A4).

### B2. The false round-10 f10 identities
Both $K_r=I(Z_r;Y)$ and $J_r+K_r=I(A;Y)$ are **false**.  Exact differences
from (A1)–(A2):
$$I(Z_r;Y)-K_r=H(Y)-H(W_r),\qquad
I(A;Y)-(J_r+K_r)=H(Y)-H(W_r).$$
* W5 ($r=3$): $H(Y)-H(W_r)=-0.037744$ bits; $K_r=1.521928\ne
  I(Z;Y)=1.484184$ and $J_r+K_r=1.521928\ne I(A;Y)=1.484184$.
* G3 ($r=1$): $H(Y)-H(W_r)=4.655764585$ bits; $K_r=0$ while
  $I(Z;Y)=4.655765$; $J_r+K_r=1.029407$ while $I(A;Y)=5.685172$.

### B3. $r\ne u$ is necessary for $D\ne D'$ (qualifier sharp)
* W3b and W5 have off-diagonal collisions at $\rho=u=2$; every such pair
  has $D=D'$ and $U\ne U'$ (W3b: 2 pairs, W5: 2 pairs).
* W3a, W5 and G3 have off-diagonal collisions at $\rho\notin\{s,u\}$; every
  such pair has $D\ne D'$ and $U\ne U'$ (W3a: 1 pair at $r=3$; G3: 12,960
  pairs at $r=1$ and 5,184 at $t=-2$).
* At $\rho=s$, collisions force $U=U'$ and $D\ne D'$ (Theorem B(1)); W5 has
  one off-diagonal collision at $s=0$.

### B4. Scope of $T_\rho\ge2^{-H(U\mid O_\rho)}$ at $\rho=s$
W5 at $\rho=s=0$: $O_s=(U,Y)$ contains $U$, so $H(U\mid O_s)=0$ and
$2^{-H(U\mid O_s)}=1$, while $T_s=19/20<1$ and $H(\Xi\mid O_s)=1/10>0$.
Thus the round-10 legal-transversal inequality is false at $\rho=s$ and its
scope $\rho\notin\{s,u\}$ is sharp.  (At $\rho=u$ and all nonbase slopes it
passed.)
