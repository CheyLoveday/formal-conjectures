# Round 12 — exact budget ledger

## 1. Target and signed slack

Retain the Round-11 genuine-chain identities. With $a=2h-2$,
$\Sigma=h+a/h$, $R=a-a/h=2(h-1)^2/h$, $z_0=1/(h-1)$ and
$\delta=1+z_0-\Sigma$,
$$H(O_r)=H(A)+H(D\mid U)-H(U\mid O_r),$$
$$J_r+K_r=H(W_r)-H(D\mid U),\qquad
I(Z_r;Y)=K_r+H(Y)-H(W_r).$$
The normalized signed deficit is
$$\Omega=\Sigma-H(O_r)/\log M
=w-R+o(1)=(1-x)+(z_0-z)+K-\delta+o(1).$$
At $h=5/3$,
$$a=\frac43,\quad \Sigma=\frac{37}{15},\quad R=\frac8{15},
\quad z_0=\frac32,\quad\delta=\frac1{30}.$$
The abstract old-cap law still attains $\Omega=-1/30$, so no generic entropy algebra added
in Round 12 can close the target.

## 2. Witness-slope budget saturation

m10 localizes the first cut through generated pairs:
$$W_r=\frac{s-v}{t-v}P_t(B)+\frac{t-s}{t-v}P_{t'}(C),
\qquad t'=v+\lambda_r\frac{t-v}{t-s},$$
and
$$2h-x_v-z_r=\gamma^*_{R'}(Q^*_{R'}-z_r).$$
At a witness slope $t_0$,
$$H(P_{t_0}(A)\mid Y)/\log M\ge a/\gamma-o(1),
\qquad w_{t_0}\le a-a/\gamma+o(1).$$
Each of the three slack sources is at most $\delta(h)+o(1)$ at that slope. A cap carried by
one source therefore forces the other two to vanish there. This is a premise ledger and
saturation statement, not a new positive bound. The rejected Round-05 polarity overstatement
is not part of it; margin-zero remains open.

## 3. Degree–KL and central-window budget

For $\mu_t=N/|P_t(G)|$,
$$\Phi_t=\log_2|P_t(G)|-H(P_t(B))
=\frac1N\sum_g\log_2(d_t(g)/\mu_t)\ge0.$$
Exact controls are
$$\mathbb E[1/d_t]=1/\mu_t,\qquad
\Pr(d_t<\mu_t2^{-s})\le2^{-s},$$
$$\Pr(d_t>\mu_t2^s)\le(\Phi_t+2)/s,\qquad
\mathbb E|\log_2(d_t/\mu_t)|\le\Phi_t+4.$$
At saturated capped slopes, $\Phi_t=o(\log M)$. Thus noncentral $J$ strata have $o(1)$ walk
mass and contribute $o(\log M)$ to the log-fibre target. The equivalent central-window
obligation (CW) is stated in `FRONTIER.md`. MB is strictly stronger and fails on the exact
$Q=105$ control even where the reverse exponent holds.

## 4. Quantitative near-kernel budget

m2's likelihood-ratio and chi-square argument gives
$$K_r\ge\frac{\sigma_+(r)^2}{2}
\sum_w p_W(w)^2\log\frac1{p_W(w)}
\|(I-\Pi_r)(r_w-1)\|^2_{L^2(\pi_U)}.$$
The projector onto $\ker P_{Z_r\mid U}$ and the weights $p_W(w)^2\log(1/p_W(w))$ are
essential; a naive unweighted multiplicative version has a genuine countermodel with ratio
$0.671007<1$. The maximum-atom estimate $p_W(w)\le|P_s(G)|/N$ yields a normalized form.

At $h=5/3$, the covered regime
$\widetilde\Lambda_r\ge1/4+\varepsilon$ proves the cap. The surviving alternative is
$$\sigma_+(r)^2\mathcal Q_r<\frac1{10}+o(1),\qquad
I(U;W_r)>\frac2{15}\log M+o(\log M).$$
m15's asymptotic countercontrol proves that $K_r/\log N\to0$ and zero kernel do not alone
force singularity when $I(U;W_r)/\log N$ remains positive. Outer caps and the other
$\mathrm{Sat}(h)$ premises are therefore load-bearing.

## 5. Full-$J$ and collision polarity

The accepted hierarchy remains
$$T_r^2\le\mathbb E\mathcal C_{O_r}\le T_r,\qquad T_r\le T_r^{(J)}.$$
The max-atom weight is reciprocal to the **minimum** degree product in each output fibre,
not the maximum. Large Shannon entropy does not imply small collision probability, and the
same-$J$ inequality is not reversed. m3's product family has
$$\frac{\mathcal L_k}{\log N_k}\to\frac45\log_5 2-\frac14>\frac1{30},$$
so middle-bin loss cannot be dismissed as bin entropy or $O(\log\log N)$ in general. Its
failed outer caps prevent an adverse full-premise interpretation.

## 6. $Y$-fibre spread correction

m9's exact identity is
$$\sum_{r\in\mathbb Q}(L_r(\xi)-1)=n_{y(\xi)}-1.$$
The corrected averaged necessary condition has left correction
$$\log|R_n|-\log2-\Pr_w(n_{Y,J}<|R_n|)\log(1+|R_n|).$$
On admissible ranges it is $o(\log M)$. Therefore the identity repartitions the known loss
but yields no positive uniform gain. The initially submitted sign error is withdrawn.

## 7. Corrected conditional-independence identity

For every genuine chain with $r\notin\{s,u\}$,
$$I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U),$$
and
$$H(D\mid Z_r)=H(D)+H(Z_r\mid V)-H(Z_r).$$
The proof uses $(X,Z_r)\leftrightarrow A$, $D\perp A\mid U$, and $Z_r\perp D\mid V$.
The stale m11 code-header formula $I(X;D\mid Z_r)=H(Z_r)-H(V)$ incorrectly replaces
$H(Z_r\mid V)$ by $H(Z_r\mid B)$ and is false. No consequence $x_r\to1$ at every available
$r$ is accepted.

## 8. Modification and usage budgets

Deleting lines gives $\mathrm{TV}(\pi',\pi)=q$, where $q$ is the old mass of walks touching
the deletion and $k/N\le q\le3k/N$. Adding lines gives TV equal to the new mass touching an
added line, at most $3k/N'$. Audenaert–Fannes continuity then controls walk-function
entropies. Regular constant-fraction restriction preserves the saturated $x_t$ and $Q$
constraints; $y=h$ requires the stated deleted-walk $Y$-typicality condition.

Exact per-line usage identities are
$$u_A=|\Lambda_U|,\qquad u_B=\deg_s(U)\deg_v(V),\qquad
u_C=\sum_{U\in N_E(V)}\deg_s(U),$$
and each usage type sums to the total number of walks. These formulas do **not** imply the
claimed rigid-profile per-line $\Theta(M^{4/3})$ or total $\Theta(M^3)$ asymptotics.
Posterior reweighting after deletion is a separate entropy term; see `GEOMETRY.md` §7 and
`issues/06-m11-modification/README.md`.

## 9. Finite-roster exponents

m5's lifting recurrence is $\beta\mapsto2-1/(2\beta)$, with explicit exponents
$$7/4,\ 12/7,\ 41/24,\ 70/41,\ 239/140$$
and limit $1+1/\sqrt2$ from above. m14 gives the independent lower bracket
$1.67\le\beta(\{0,1,2,4/3\})$, while m5 gives the upper value $1.75$. No accepted budget
crosses below $5/3$, and no sequence $\beta_j\downarrow1$ is supplied.
