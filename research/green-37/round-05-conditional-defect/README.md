# Conditional reverse-fiber defect — closure-first ensemble record

## Mathematical status

**The cubic endpoint is proved. The below-$\alpha$ conditional defect remains open. No full-premise counterexample was found, and Green 37 remains open.**

Six primary directions and one shadow submitted bounded reports; all were accepted only within those scopes. The monitor's custody report was also accepted, for custody only. Administrative swarm completion does not change the mathematical status.

## What was proved

On Davis's actual maximizing branch, the two cuts force $h=\alpha$, $q=2$, $y=h$, and $x_s=x_u=x_v=1$. For available $r\notin F\cup\{s,u\}$ in the original smaller-height range, the second cut gives

$$H(Y,Z_r)\le1+z_0+o(1).$$

At the cubic endpoint this yields $H(Z_r\mid Y)\le a_y/h$. Exact recovery gives $a_y=H(Z_r\mid Y)+w_r$, hence

$$w_r\ge(1-1/h)a_y+o(1),$$

equivalently $I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1)$. This uses q-maximality, outer projection caps, conditional independence, direction uniqueness, and all recovery maps—not conditional data processing.

The frozen statement's abbreviated $r\ne u$ wording is **not** silently widened: the proved statement retains Davis's exact exclusions $r\notin F\cup\{s,u\}$. No claim at $r=s$ is made.

## Exact below-cubic remainder

With $W_r=P_s(B)+c(r-s)(r-u)^{-1}D$, the projective identity makes $(Z_r,Y)$ and $(Z_r,W_r)$ information-equivalent. The missing joint cap is

$$\boxed{H(Z_r,W_r)\le y+\frac{a_y}{h}+o(1).}$$

The old cut leaves the fixed deficit

$$\delta(h)=-\frac{h^3-4h+2}{h(h-1)}>0\qquad(1<h<\alpha).$$

Equivalently, with $K_r=I(Z_r;W_r)=x_r+z_r-H(Z_r,W_r)\ge0$, the target is exactly

$$K_r\ge x_r+z_r-h-\frac{a_y}{h}+o(1).$$

A stronger individual bound on $W_r$ is sufficient, not necessary. Unconditional independence and $Q\le2$ alone supply no positive $K_r$. This also reconciles the round-04 status tension: the endpoint estimate was already supplied by Davis; the unproved assertion is the below-cubic strengthening.

## Structural and adverse evidence

- `evidence/d1-direct/`: full endpoint proof and $K_r$ deficit, with Lean scalar checks.
- `evidence/d2-projective/`: exact joint-cap identity, affine covariance, pole-injectivity and virtual-line obstructions.
- `evidence/d3-finite-control/`: deterministic nonlinear full-chain model at $h=5/3$ with local available-$q$ maximum, exact $y=h$, all source-(6) inputs, and $w_2=0$. Its outer cap fails at $P_2$, so it is not a full-premise counterexample.
- `evidence/d4-sumset/`: exact $A,D\mid V$ factorization and reverse fibers $X_{v,r,z}\cap(y-cT_v)$, identifying the remaining weighted-intersection entropy bound.
- `evidence/d5-dual/`: independent dual saturation proof and the rational-height bound checked on 244,904 tuples.
- `evidence/d6-linear/`: exact cap boundary and the linear-model kernel bound $m(h-1)n\le hn$, ruling out growing-height linearization for saturated $h>3/2$.
- `evidence/shadow/`: independent saturated proof and below-$\alpha$ joint-cap audit. Its primary-transcript review predates final primary artifacts, so it is not treated as final-artifact independent shadow review.
- `evidence/monitor/`: custody chronology, denials, stale statuses and open checks, accepted for custody only.

The precise next obligation is therefore to prove the below-cubic joint cap using global $q$-maximality and growing-height geometry, or construct a counterexample satisfying every one of those premises. Local XOR and capped finite-field models do not decide it.

## Workflow and governance status

- Frozen Mathfile/card validated.
- Requested launch preflight: **PASS**.
- Actual roster reconciliation: **PASS** after adding required member counts; the initial validation failure is preserved in `launch/events.jsonl`.
- Correct cohorts: primary 6/120m/150 steps, shadow 1/90m/120, monitor 1/90m/60, all `moonshotai/kimi-k3.1-pro` at maximum reasoning.
- Three unintended default cohorts (`smy060c09`, `smy061mwf`, `smy062beo`) were stopped and excluded; see `launch/launch-incidents.json`.
- Lead mathematical verdicts and monitor custody are recorded in `evidence/final-roster-reconciliation.json`; the original roster is historical, not a current-state claim.
- Normalization, ingestion preflight, dry-run and application: **NOT_RUN**, because the below-cubic result is unresolved.
- SnakeMath admission, release and owner acceptance: **NOT_REQUESTED**. No journal was written.

## Verification actually run

Independent controls passed for all six primary reports and the shadow, including exact algebra/projective identities, exhaustive graph-chain and finite-field checks, 244,904 rational-height tuples, the deterministic $p=5$ and $p=7$ models, and Lean `Algebra.lean`. The monitor did not independently verify mathematics; lead checks are separate from its custody acceptance. See `verification.txt` and `MANIFEST.sha256`.

No repository-wide test suite was run. No canonical file was edited and no commit, push, PR, release, or acceptance-status change was made.
