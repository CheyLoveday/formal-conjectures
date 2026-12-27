# Final non-author audit of primary m2

Reviewed final versions:

- `.ultramath/smy0d8lw2/m2/obstruction.md`, SHA-256 `7037f19425a69585c081a6d8eaafc5dcf1226f0ec0ca4dba5a39a78de31c0abc`.
- `.ultramath/smy0d8lw2/m2/certificate.py`, SHA-256 `3901d7d9b79e4823cc8c0ae48a5ee4abf4f0a03ab9f848be67462081120356c8`.

From `.ultramath/smy0d98md/m1/`, I ran

```bash
PYTHONDONTWRITEBYTECODE=1 python3 -u ../../../.ultramath/smy0d8lw2/m2/certificate.py
```

The captured `primary-m2-certificate-review.out` exited 0 in 250.196 seconds. It passed the base Shannon/Markov/recovery checks, 7,232 conditional-Ingleton checks, all listed grouped ZY/MMRV constraints, product ZY through four copies, and two-copy MMRV: 2,822,086 counted checks in total.

The exact assignment correctly attains the old boundary `H(Z,Y)=5/2`, `b=5/6`, `w=1/2`, and `K=0`, leaving residual `1/30` to the target. The recovery closure and the two genuine Markov families are consistent with the sampled chain. Conditional-Ingleton antecedents include the necessary determinacy; accidental zero-information relations are not used as chain premises.

Scope: this is an exact adverse polymatroid/entropy assignment, not a probability law on a graph. It has no genuine sampled-walk posterior, legal-support ensemble, dyadic `J`, growing-height sequence, or global moving-`q` supremum. It does not exhaust every non-Shannon inequality or all vector groupings across copies. It therefore proves only the stated polytope obstruction, not below-cubic closure, a general non-Shannon impossibility theorem, or a full-premise counterexample.

Earlier exploratory LP outputs in this directory concern superseded script revisions and are not the basis of this final audit.
