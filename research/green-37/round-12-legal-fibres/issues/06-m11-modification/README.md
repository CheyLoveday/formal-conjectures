# m11/d15 correction and scope notice — modification calculus

## Accepted mathematical core

The lead accepts only the following, within their stated finite or asymptotic hypotheses:

1. Theorem 1's pencil-intersection parametrization, exact output masses and posteriors,
   and $H(B\mid W_r=w)=H(U\mid W_r=w)$.
2. Theorem 2's deletion/addition total-variation identities and entropy-continuity bounds.
3. Theorem 3's stability of the listed $\mathrm{Sat}(h)$ constraints under **regular**
   constant-fraction restriction, with the proof corrections below.
4. Theorem 5's finite restricted-intersection and reweighted-posterior formulas, and the
   exact usage identities
   $$u_A(g)=|\Lambda_{U_g}|,\qquad u_B(g)=\deg_s(U_g)\deg_v(V_g),\qquad
   u_C(g)=\sum_{U\in N_E(V_g)}\deg_s(U).$$
5. Proposition 6's correct identity
   $$I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U).$$

No uniform cap, positive $1/30$ gain, full-premise adverse sequence, pinned-support
classification, strict variational inequality, or Green-37 closure is accepted.

## Mandatory exclusions and corrections

### 1. Stale false P2 header

The `src/pencil_modification.py` docstring still asserts
$$I(X;D\mid Z_r)=H(Z_r)-H(V),$$
and derives projection inequalities and $x_r\to1$ at every available $r$. The identity and
those consequences are false and are excluded. The correct body result is Proposition 6,
which is what `identity_XDZ` computes. On the `matched` chain the lead control obtains
$I(X;D\mid Z_r)=1.5219280948873624$ bits but $H(Z_r)-H(V)=-1.5219280948873624$ bits.
The submitted P2 header must not be cited.

### 2. Walk-mass typographical errors

Section 0 and Section 8 of `MODIFICATION_THEOREMS.md` print
$1/(N\deg_s(U)\deg_s(V))$. The genuine mass is
$$1/(N\deg_s(U)\deg_v(V)),$$
as used by the code and proved in the source chain.

### 3. Conditioning proof and Theorem 3(ii)

Lemma 3a's proof omits $h_2(\theta)$ in an alleged equality. The correct chain-rule identity is
$$\theta H(f\mid E)=H(f,E)-h_2(\theta)-(1-\theta)H(f\mid E^c),$$
so the stated lower bound remains valid after using $H(f,E)\ge H(f)$.

The written Theorem 3(ii) comparison with conditioning on $E^{(2)}=\{A,B\in G'\}$ is not
justified by (R), which conditions on $E_n=\{A,B,C\in G'\}$. This step is replaced, not
retained: apply the already established continuity statement directly to
$f=(P_u(A),P_v(B))$ and the event $E_n$. Its support has size at most $M^{2+o(1)}$ and
$\Pr(E_n)\ge\eta_0$, so Lemma 3a gives $H_{G'}(f)=2\log M+o(\log M)$. Thus Theorem 3(ii)
still holds, without the erroneous $E^{(2)}$ comparison.

### 4. Defective whole-pencil E1(c) control

In `matched_independence_controls`, the whole-pencil branch constructs `S3` but builds
`keep` using the earlier matched-deletion set `S`. The submitted output's `N_prime=18`
therefore does not test whole-pencil deletion. The lead control actually deletes `S3`,
obtains $N'=20$, and verifies exact independence with zero balance deviation. The
mathematical whole-pencil statement survives through this corrected lead control; the
submitted E1(c) receipt does not establish it.

### 5. Unsupported rigid-profile incidence asymptotic

The Section 4 corollary's claims that the rigid old-cap profile gives
$u_A+u_B+u_C=\Theta(M^{4/3})$ **for each line**, that there are $\Theta(M^3)$ incidences,
and that a visible descent consequently requires deleting $\Theta(N)$ lines are not proved.
The exact usage formulas hold, but saturation and the accepted m1 degree theorem give
concentration in probability, not uniform per-line $\Theta$ bounds or control of every
degree-product moment. These asymptotic assertions are excluded from acceptance.

The same corollary also omits posterior reweighting when it infers a necessary constant-factor
fibre shrinkage. A lead exact control on the Round-09 graph deletes one line and finds an
output with $L_{\rm old}=L_{\rm new}=2$, while its posterior changes from
$(1/2,1/2)$ to $(71/143,72/143)$ and its entropy decreases from $1$ to
$0.9999647242701452$ bits. This finite control is not an asymptotic counterexample; it
demonstrates the missing reweighting term in the asserted necessity argument.

### 6. Obligation V remains an open programme

Section 7's V1/V2 alternative, the claimed route from V1 to the target, and V2's impossibility
are not established by the accepted lemmas. In particular, the unsupported deletion corollary
may not be used to simplify V2. Obligation V is retained only as a proposed next question,
not as an accepted classification or a new cap.

## Verification

The original 16-entry `SHA256SUMS` passes. Lead `all` and `all e2` replays were
byte-identical to the submitted outputs (59.35 and 229.93 seconds respectively); captured
stderr contained only the external `/usr/bin/time` receipt. `independent_controls.py`
passed with empty stderr and checked the corrected whole-pencil deletion, direct usage
enumeration, stale-header countercontrol, and unchanged-support reweighting witness.
The approximately 17-minute `per_line_effect.py` diagnostic was not rerun and no claim
depending on it is accepted.
