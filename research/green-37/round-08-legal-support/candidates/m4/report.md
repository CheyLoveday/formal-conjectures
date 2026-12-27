# Report: bounded $U$-fiber/moment result

No below-cubic closure or full-premise counterexample is claimed.

`u_fiber_moment.md` proves an exact new factorization of the genuine chain in
the $U=P_s(A)=P_s(B)$ fiber: $A$ is uniform in that fiber and $A\perp d(C)\mid U$.
Since $(U,Z_r)$ recovers $A$, the reverse entropy is exactly
$H(U\mid Z_r,Y)$. The note derives the equivalent leakage and cross-information
forms, an exact legal posterior-weight formula, and a sufficient posterior
collision budget with the correct reverse-fiber polarity.

At $h=5/3$, the remaining leakage improvement is from the old $J_r\le1/6$ to
$J_r\le2/15$ near $x_r=1$, equivalently $w_r$ from $1/2$ to $8/15$. The first
unproved implication is a uniform global-premise bound on the exact posterior
collision moment (or on either equivalent Shannon residual). No moving-height,
$q$-maximality, or outer-cap consequence is asserted without proof.

Verification actually run:

```bash
python3 -u controls.py
```

Output is in `controls.out`. All checks passed on all 46,656 legal walks of a
216-line direction-unique genuine-chain graph with nonuniform degrees. The
checks use exact rational arithmetic for the chain law, factorization, legal
posterior weights, and collision formula; entropy comparisons are numerical.
The script also checks all recovery identities, the uniform outer prior, the
minus shift sign, $Y,W$ preservation, and exact $h=5/3$ residual algebra.
These finite checks are not an asymptotic proof or a full-premise model.
