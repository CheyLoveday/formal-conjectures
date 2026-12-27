# Round-09 live launch

Attempt: `um-0352a17aae63de2c6685654b4b11654216c8fd94541ce543841d068eb2735ec7`.

Requested-only preflight passed before any launch. Safe brief SHA-256: `e635481dd786cf682c138c8e853716309620baa0aa2f3147d6ccc3ab7b219341`.

Actual cohorts:

- Primary `smy69ddkf`: 6 members, 180 minutes, 160 steps/member, budget 1920.
- Shadow `smy69dur7`: 1 member, 150 minutes, 140 steps, budget 280.
- Monitor `smy69e9ev`: 1 member, 120 minutes, 70 steps, budget 140.

All use `moonshotai/kimi-k3.1-pro` at maximum reasoning. All eight actual directions are registered and full actual-roster `launch-check` passed with context `15f969d027aa587f16bbfd59ab119d364ded1e2e733cf53107639172ba28a2a7`; the five-event launch/capture chain verifies. Primary direction mapping is m1/d1, m2/d5, m3/d3, m4/d2, m5/d6, m6/d4; shadow and monitor are m1/d1. No normalization, journal write, admission or release has occurred.

Setup note: the first campaign-validation invocation mistakenly used system Python and failed with `ModuleNotFoundError: No module named 'snakemath'`. Rerunning with `.research-venv/bin/python` succeeded before the requested preflight.
