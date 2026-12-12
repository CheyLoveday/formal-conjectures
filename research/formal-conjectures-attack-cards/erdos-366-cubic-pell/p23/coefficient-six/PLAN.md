# Attack the degree-23 coefficient-six branch

The fixed prime is $q=F(646)=8163464078754032316632794368121$ with $F(X)=Q_{23}(X/2)$. Put $\alpha=2\cos(\pi/23)$, $K=\mathbb Q(\alpha)$ and $\delta=646-\alpha$. The branch uses $X=24h^3-2$, $S=X/2$, $H=6h^3$ and $L=H-1$. A marked point must have $h>0$, $6\mid h$, $v_{23}(L)=1$, and $X-\alpha=\delta v^2$ with $v$ integral and $q\mid\operatorname{Norm}_{K/\mathbb Q}(v)$. It also needs the powerful lower endpoint $L F(-X)^2$ and the cube-full upper endpoint $H F(X)^2$. [Previous result](../README.md) · [Fixed cover and local witnesses](../round3/marked-ray-control.md) · [Pinned conjecture](inputs/366.lean)

## First round

Transfer the marked point to an elliptic curve over $K$. Prove the correspondence with the original variables, including the possible rational denominators and the conditions required to return to an integral source. Compute a global descent preflight and identify which arithmetic data would permit a Mordell–Weil or rational-coordinate argument. Compare that route with a direct integral-point argument. Keep the point $h=3,v=1$ and the integral adelic construction as separate controls. The former exercises exact equality and fails the marks. The latter exercises the marks locally.

## Adaptive follow-ups

Use the first reviewed result to select a proof step that can change the outcome. A useful Mordell–Weil bound should be coupled to the rational-coordinate condition and the source marks. A rigorous obstruction on a subgroup should identify the exact classes it covers and what saturation or rank claim would extend it. If the descent has a substantial missing premise, seek a source-preserving quotient or a new verified exclusion. Keep the catalogue question and the selected branch open unless an argument covers their full scopes.

Each round reserves a card before running its calculation. Use ODskills to reframe the bottleneck, test the strongest proposed implication on the exact controls, and independently review the result. Use SnakeMath for the native follow-up card, journal, assessment and evidence packet. Work locally with the existing runtime. The seconds fields express reservations and impose no process deadline.
