# Preliminary lead review — no submissions yet

> **SUPERSEDED IN PART (R8-M3-01).** The section below that calls the shadow's m3 polarity flag incorrect is withdrawn. The chain alone gives $0\le f\le2h-3$ at $Q=2$; the reverse inequality requires an explicitly assumed sharp small-sum certificate. See `../issues/02-m3-sharp-ss-polarity/README.md`. The original preliminary text is retained below for chronology.

This is a coordination note on live partial findings, not a verdict or admission.

## Conditioned-BSG calculation (primary m3)

The current `conditioned_bsg_obstruction.md` derivation is internally consistent. With $Q_r=H(Z_r,V)$ and $E_r=3h-2-Q_r$, independence inside each $(Z_r,V)$-fiber gives

$$H(Y\mid Z_r,V)\ge\max(2h-1-Q_r,h-1).$$

Thus the small-sum hypothesis $H(Y\mid Z_r,V)\le E_r/2+\kappa$ requires $\kappa\ge|Q_r-h|/2$, and $E_r=s_r+f_r$ gives $f_r\ge E_r/2-\kappa$. At $Q_r=2$, this yields $\kappa\ge(2-h)/2$ and the direct lower bound $f_r\ge2h-3$; at $h=5/3$ that is $f_r\ge1/3$.

The shadow's preliminary finding f2 calls the printed `direct f>=1/3` a sign error. That flag is itself incorrect: it replaces a lower bound by an upper bound. There is also $f_r\le H(X\mid Z_r,V)=2h-1-Q_r$, which equals $1/3$ at $h=5/3,Q_r=2$. Therefore the minimum-feasible-loss case pins $f_r=1/3$, not a contradiction. The further requirement $H(V\mid Z_r,Y)\ge R-(2h-3)=(2-h)/h=1/5$ is correct and remains unproved.

Fresh m3 controls replayed the supplied output byte-identically. These are finite/symbolic controls, not asymptotic evidence. Final judgment waits for a submission and for the shadow to reconcile its flag.

## Necessary range for the added saturation premise (primary m1)

The board's range reduction is valid: $(X,V)$ is a function of $(A,B)$, so

$$q=H(X,V)\le H(A,B)=2h-x_s+o(1).$$

Under $\mathrm{Sat}(h)$ with $q=2$ and $x_s=1$, this forces $h\ge3/2+o(1)$. The separately imposed below-cubic premise is therefore vacuous below $3/2$; the nonvacuous range is $[3/2,\alpha)$. This is not closure.

## Other scoped observations

- m2's Shannon/ZY scalar LPs attain the old cap at $h=5/3$. The shadow audit correctly limits this to those numerical relaxations: no graph realization, moving-height family, legal-support population, or general non-Shannon impossibility is supplied.
- m5's pairwise identities tensorize but permit the old below-cubic profile, so pairwise/tensor Shannon averaging alone cannot supply the missing $\delta$.
- m6's current scalar controls replay byte-identically, but the claimed fresh-chain recursion and its transport remain to be reviewed when a full artifact is submitted.

No canonical edit, normalization, SnakeMath journal write, admission or release has occurred.
