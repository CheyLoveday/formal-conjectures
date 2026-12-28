# R10-SHADOW-M3-01 — corrections from the independent adversarial review

Shadow m3's non-author review is accepted with the following corrections.
Original primary artifacts and earlier lead verdicts remain preserved in Git
history; this notice controls their reading. No correction supplies closure or
a full-premise counterexample.

## 1. Primary m1 — false identity and collision terminology

Section 5's $I(Z_r;U\mid W_r)=H(Z_r,W_r)-h$ is false. Conditional
independence gives $K_r=I(Z_r;U)-I(Z_r;U\mid W_r)$, hence under Sat($h$)

$$I(Z_r;U\mid W_r)=x_r+1-h-K_r
=H(Z_r,W_r)-z_r+1-h.$$

On m4's exact linear law the actual value is
$15+14-9-18=2$ bits, not $15-10=5$ bits. The lead independently recomputed
this rank identity; see `verification/m1-conditional-identity-countercheck.out`.
The necessary-reservoir theorem and its replay do not use the false identity
and remain valid.

“Diagonal-dominated” is too strong: the theorem proves a lower bound on
posterior collision, not diagonal mass exceeding cross-$U$ mass. The
accompanying law has diagonal fraction $1/8$ and cross-$U$ fraction $7/8$.
Use “low-entropy” or “collision-lower-bounded” posterior reservoirs.

From $\mathcal C_o\ge M^{-e}$, the conventional exponent
$-\log\mathcal C_o/\log M$ is **at most** $e$, not at least $e$. At the old
profile the correct statement is collision scale at least $M^{-31/60+o(1)}$,
equivalently conventional exponent at most $31/60+o(1)$. Earlier lead prose
using “collision exponent at least $31/60$” is withdrawn.

## 2. Primary m3 — output-only posterior is retained

Proposition 3.1 gives $L\leftrightarrow O_r$, so the entire conditional walk
law is unchanged and $H(\Xi\mid L)=H(\Xi\mid O_r)$. Output-only pencils do
**not** lose the genuine posterior. They merely add no new observation or
one-line-per-walk/full-walk direction-unique legal graph. Earlier lead wording
“loses the genuine $U$-posterior” is withdrawn. The conditioned degeneration
and determinant obstruction are unaffected.

## 3. Primary m4 — auxiliary Copy-LP is not full verification

The current `copy_lp.py` assigns coefficient $-1$ to $H(S\cup\{i,j\})$,
although its displayed $-I(i;j\mid S)$ formula requires $+1$. Its monotonicity
loop also covers only the lowest set bit of each subset. Thus the reported
1,024/210 solver completions use a non-equivalent, reduced constraint system
and are not full Copy-Lemma verification. The earlier lead statement that the
LP history was fully corrected is withdrawn.

The independently replayed exact $\mathbb F_2^{18}$ two-base probability law
does not rely on that LP and remains valid adverse evidence.

## 4. Primary m6 — normalization and dependence wording

The exact deterministic theorem should read

$$I(A;D\mid O)=I(X;D\mid O)=H(A\mid O)=H(U\mid O),$$

without equating the unnormalized entropy literally to the campaign-normalized
$w_r=H(U\mid O)/\log M$. In asymptotic normalized form the common entropy is
$w_r\log M+o(\log M)$.

The non-$o(1)$ dependence claim must cite the established old bound
$w_r\ge1/2+o(1)$ at $h=5/3$ (from $H(O_r)\le5/2$ and $H(O_r)=3-w_r+o(1)$),
not the unproved target $8/15$. The control proves information equivalence on
every fiber but computes the displayed conditional entropy globally; its
output line must not be read as the same numerical entropy on every fiber.
The deterministic BSG obstruction remains valid.

## 5. Primary m10 — Proposition 3(b) lower-bound step

The effective-height argument needs the elementary lower bound omitted from
the submitted proof:

$$M_r(T_r)\ge |P_0(G_r)|=\sigma_Q-1\ge Q2^{-r}-1.$$

Together with the submitted upper bound
$\log M_r\le\log Q-0.128r+O(\log r)$, this gives
$\log M_r=\log Q-O(r)$. Since $\log Q\asymp r\log r$, the stated
$1+O(1/\log r)$ effective height follows. Insert this step rather than relying
on the upper bound alone. Theorem 1, Proposition 6 and the corrected entropy
identities are unaffected. $(S,Y)\to T$ is not used or checked by m10, so this
is not a blanket every-recovery/full-premise audit.

## 6. Other scoped notes

- m5's four finite-page entropy slacks are floating-point diagnostics, not
  exact rational entropy certificates. The written universal theorem and exact
  source algebra carry the result. The lead did run the separate 209,843-row
  recovery replay; shadow m3 did not claim to rerun it.
- m2's genuine nonlinear family and all reported checks remain unchanged:
  $P_2$ has exponent $4/3$, so it is not a full-premise counterexample.

## 7. Additional shadow-m5 notes

Shadow m5 independently confirms the m1 and m10 corrections. Its own Section
3b/C7 nevertheless repeats “output-only virtual lines lose the posterior”;
that wording is superseded by Section 2 above: the posterior is retained, and
only new observation/full-walk legal direction uniqueness is absent.

For primary m2, shadow m5 also proves the stronger outer-extremality failure:
for every $t\notin\{0,1,2\}$,

$$P_t=(ta,tb,l(1-t/2)+t(am+bn),(1-t)m,(1-t)n)$$

recovers all five parameters, so $H(P_t)=5\log p$ (exponent $5/3$). Thus the
only small projections are at $0=s$ and $1=u=v$. The family fails outer
extremality at every other slope, not merely at $r=2$.

The unsubmitted m9-transcript identity $H(Z_r,W_r)=h-1+Q(s;r,v)$ is false in
general and must not be used in any later proof. It does not affect an accepted
primary report.

## Evidence checked by the lead

All seven primary report hashes in shadow m3's review match the submitted
bytes. Its `hostile_controls.py` replay was byte-identical with empty stderr.
The lead independently recomputed the m1 rank countercheck and inspected the
m4 LP source. Shadow m3's pre-primary derivation, contact ledger, exact review
and all replay artifacts are copied under `candidates/shadow-m3/`.
