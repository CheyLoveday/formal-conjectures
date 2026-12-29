# Verification record — m6 high-defect incidence

## Read frozen sources

Read in full before developing the result:

- `research/green-37/round-12-legal-fibres/brief.md`, SHA-256 `55ba5649d47fb9cde391f7baccf3b54a5c9e10f3298ca36a48bfa53c93e6cb4c`;
- Round-11 `README.md`, `e0231a2e2e3aa19cb1092f4cfeaa887339e7cb96634f8ca626840f2f75af9cea`;
- Round-11 `FRONTIER.md`, `b60703b38943720750d48704b168896daba4e36048880a324e79e2256817ceb0`;
- Round-11 `THEOREMS.md`, `e30cd8243ab119e054def1562c76c1de32727d4097d1499278b157cbec1db447`;
- Round-11 `NEXT_ROUND.md`, `fcab397cd69369adccff22d5cfdc3d07ba628ee413b8bc0f692963252f916326`;
- mandatory correction `issues/01-lead-review-corrections/README.md`, `64820b1881a20bce5af12d59d685107f55c8f348c50cfe35494f946e83324d2e`.

Also read the Round-11 geometry, budget, countermodel, global-defect and full-$J$ incidence documents needed for the non-duplication/guard audit. The Szemeredi--Trotter DOI `10.1007/BF02579194` was confirmed by a publisher-indexed search result. A direct Springer page fetch returned HTTP 503; the artifact includes an elementary derivation of the explicit constant used, so the 503 is not a hidden proof dependency.

## Successful replay

Working directory: `.ultramath/smy8hzmhr/m6/`.

```bash
python3 -B incidence_checks.py > incidence_checks.out 2> incidence_checks.err
```

Observed status and byte counts (also in `replay.status`):

```text
exit_status=0
762 incidence_checks.out
  0 incidence_checks.err
762 total
```

Final stdout ends with `ALL EXACT HIGH-DEFECT INCIDENCE CONTROLS PASS`. It reports 78 explicit capped-theorem checks, direct sheared-grid projection checks, vector scalarization with seven source lines, and a genuine 14-walk/13-output/13-stratum chain control. The target full-$J$ posterior is exactly `(3/5,2/5)`; the control values are $T=17/18$, $\mathbb E\mathcal C=14/15$, and $T^{(J)}=17/18$, satisfying $T^2\le\mathbb E\mathcal C\le T$ and $T\le T^{(J)}$.

The complete finite sheared-grid domain is $2\le L\le7$, $1\le K\le6$, with $E=L+K+1$. Other enumerated graphs and the vector-valued example are identified in `incidence_checks.py`. These are bounded controls, not asymptotic saturation evidence.

## Preserved development failures

1. The first run stopped in the chain-control section on `UnboundLocalError: t` in a redundant recovery assertion. The graph, grid and scalarization controls had already passed. The faulty assertion was removed and all two-height joint sections were checked directly instead.
2. The next run reached the signed polarity control and failed because the checker asserted $1/2-8/15=1/30$. The correct signed gain is $8/15-1/2=+1/30$. This was corrected, not bypassed. The complete replay then passed with empty stderr.

## Final artifact hashes

```text
706bb303d515c31a9762d1e456eb2009ff2cd3282a34d62d6cd1c06bc52f47f9  HIGH_DEFECT_INCIDENCE.md
419ad61fbb67a4e36d2d1542d6220bcdbf08d9b3fa9c49afe3ee07b577707108  incidence_checks.py
f4747820a8e5dea070fb0985ad62d5fadf924a6a0fe4bed7b484fa663de3cfd9  incidence_checks.out
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  incidence_checks.err
7e080c1e5bcca1c2daaa54a9c000d7c3645aaca2212bfb6c0f5aaed763b467cd  replay.status
```

## What was not done

No uniform joint-cap or full-$J$ counting proof, full-premise adverse sequence, asymptotic $K_r\to0$ stability claim, Davis/Green--Ruzsa transport, fixed-$k$ exponent sequence, Lean build, canonical edit, other-member edit, SnakeMath journal write, normalization, admission, release, or public submission is claimed. The theorem is the finite dual-pencil capacity inequality and its explicitly scoped moving-roster/height consequences. Independent mathematical review remains with the swarm's reviewer and lead; this replay is not independent approval.
