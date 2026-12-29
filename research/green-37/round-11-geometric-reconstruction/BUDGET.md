# Round 11 — exact budget ledger

## 1. Entropy ledger

On the genuine chain, with unnormalized entropies,
$$H(A,D)=H(\Xi)=H(A)+H(D\mid U),\qquad
H(O_r)=H(A)+H(D\mid U)-H(U\mid O_r),$$
$$H(O_r)=H(Z_r)+H(D\mid U)+J_r=H(Z_r)+H(W_r)-K_r,$$
$$J_r+K_r=H(W_r)-H(D\mid U),$$
$$I(Z_r;Y)=K_r+H(Y)-H(W_r),$$
$$I(Z_r;U\mid W_r)=H(Z_r)+H(U)-H(A)-K_r.$$
Under $\mathrm{Sat}(h)$ the last normalized expression is
$x_r+1-h-K_r+o(1)$, not $H(Z_r,W_r)/\log M-h$.
Also
$$I(X;D)=H(X)+H(V)-H(X,V),\qquad
I(X;Y)-I(X;D)=H(Y)-H(D).$$
See `candidates/m9/POSTERIOR_CALCULUS.md`,
`candidates/m5/THEOREM.md` and `candidates/m4/IDENTITIES.md`.

## 2. Target and signed slack

Put $a=2h-2$, $\Sigma=h+a/h$, $R=a-a/h=2(h-1)^2/h$,
$z_0=1/(h-1)$ and $\delta=1+z_0-\Sigma$. Then
$$\Omega:=\Sigma-H(O_r)/\log M
=w-R+o(1)=(1-x)+(z_0-z)+K-\delta+o(1)$$
$$=(1-x)+\Delta-J+o(1)=1+a/h-z-L+o(1),$$
where $\Delta=\Sigma-1-a$. The old-cap abstract profile has
$\Omega=-\delta$. At $h=5/3$,
$$a=\frac43,\quad \Sigma=\frac{37}{15},\quad R=\frac8{15},
\quad z_0=\frac32,\quad \delta=\frac1{30},\quad \Delta=\frac2{15}.$$
A violation forces the combined slack below $1/30$, hence the pointwise
bounds in `FRONTIER.md`. No identity in this ledger supplies a positive
uniform $\Omega$.

## 3. First-cut premium

For $q=2-\rho$ and $x_v=1-\alpha_v$, the general first cut is
$$z_r\le z_0(q,x_v)+o(1),\qquad
z_0(q,x_v)=\frac{hq-2h+x_v}{h-1}
=\frac1{h-1}-\frac{h\rho+\alpha_v}{h-1}+o(1).$$
Therefore
$$\Sigma-H(O_r)/\log M
\ge-\delta+\frac{h\rho+\alpha_v}{h-1}+o(1).$$
The cap holds when $(h\rho+\alpha_v)/(h-1)\ge\delta+o(1)$.
At $h=5/3$, it suffices that $q\le2-1/75+o(1)$ or
$x_v\le44/45+o(1)$. Exact $\mathrm{Sat}(h)$ supplies no fixed positive rate
for $\rho$ or $\alpha_v$, so this is a stability threshold, not closure.

## 4. Dyadic and collision hierarchy

With $a_o=\max\pi_o$, $\mathcal C_o=\sum\pi_o^2$ and
$T_r=\mathbb E a_o$,
$$T_r^2\le\mathbb E\mathcal C_{O_r}\le T_r,\qquad
H(U\mid O_r)\ge-\log_2\mathbb E\mathcal C_{O_r}\ge-\log_2T_r.$$
Stratifying by $J$ increases the sum of maxima:
$$T_r\le T_r^{(J)}\le B^2T_r,\qquad B=1+\lfloor\log_2N\rfloor,$$
$$\frac14\mathbb E[1/L_{O,J}]\le T_r^{(J)}
\le4\mathbb E[1/L_{O,J}].$$
Thus $T_r\le M^{-R+o(1)}$ is stronger than
$\mathbb E\mathcal C\le M^{-R+o(1)}$, which is stronger than the entropy
bound. The dispersion $D_r=T_r2^{w_r}$ can be arbitrarily large on genuine
rational chains. Equality $D_r=1$ requires uniform posteriors **and**
constant fibre entropy almost surely.

The effective dyadic count $N_o=Z_o2^{j^*(o)}$ satisfies
$$1/(4N_o)<a_o\le1/N_o,\qquad
H_o=\log_2N_o+S_o+R_o,\quad S_o\ge0,\quad R_o\in[0,2].$$
At the old profile, a violating sequence has genuine output mass at least
$1/31-o(1)$ with
$$N_o\le M^{31/60+o(1)},\qquad
L_{o,j^*}\le4M^{31/60+o(1)},\qquad
\mathcal C_o,a_o\ge M^{-31/60+o(1)}.$$
The conventional collision exponent is at most $31/60$, not at least.
See `candidates/m2/artifacts/THEOREM.md` and
`candidates/m8/RESULTS.md`.

## 5. Exact pencil balance

With $\gamma_w(U)=\Pr(A_U,W_r=w)$ and pencil-incidence matrix $\mathcal N_r$,
$$K_r=0\quad\Longleftrightarrow\quad
\mathcal N_r\gamma_w=\Pr(W_r=w)\mathbf n/N\quad\text{for every occurring }w.$$
If $\ker\mathcal N_r=0$, exact independence forces $z_r=a$. This is not a
quantitative $K_r\to0$ theorem. The full-$J$ legal loss is
$$\mathbb E\log(n_{Z,J_s}/|L_J|)
=I(A;W_r,J_v\mid Z,J_s)-\mathbb E D_J,\qquad D_J\in[0,2),$$
and agrees with $I(A;Y\mid Z)$ up to $O(\log\log N)$. Its three nested-set
losses are direction membership, legal middle completion and middle-degree
bin membership. See `candidates/m11/G1_legal_transversal.md` and the erratum.

## 6. Slope and rank budgets

- Finite-slope transport: $|R|=m\ge2$ and $SD(R,\beta)$ imply
  $\beta\ge m/(m-1)$ (`candidates/m6/SMALL_SLOPE_COUNTERMODELS.md`).
- Bounded-degree finite-field algebra: $\sum_t\operatorname{corank}DP_t\le n$
  (`candidates/m1/artifacts/THEOREM.md`).
- Literal linear interface:
  $$\sum_{\lambda\ne0}(d-\operatorname{rank}(U+\lambda D))
  \le\dim(\operatorname{row}U\cap\operatorname{row}D).$$
  At the $h=5/3$ old linear profile this intersection has dimension $2$
  (`candidates/m5/THEOREM.md`).
- Total defect: $\mathcal B/\log|G|$ must diverge under P1 at $h>1$;
  bounded-defect classes have exponent $L/(L-b)$
  (`candidates/m10/GLOBAL_DEFECT.md`).
- Exact rational three-slope counterbudget: $62^2/12^3=961/432>1$ and
  $\log62/\log12=1.660881057804\ldots$, below $5/3$ and without outside caps
  (`candidates/m7/THREE_SLOPE_COUNTEREXAMPLE.md`).

These budgets remove adverse regimes; none supplies the missing $1/30$ on the
full rational source.
