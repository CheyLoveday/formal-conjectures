# Non-author audit of primary m3 conditioned-BSG artifact

Reviewed submitted artifact paths:

- `.ultramath/smy0d8lw2/m3/conditioned_bsg_obstruction.md`
- `.ultramath/smy0d8lw2/m3/controls.py`
- `.ultramath/smy0d8lw2/m3/controls.out`

The independent rerun is `primary-m3-controls-review.out` in this review directory. It exits 0, including the exact rational chain factorization and numerical entropy checks. Passing assertions do not validate the prose polarity discussed below.

## Valid deductions

1. `2=H(X,V)<=H(A,B)=2h-1+o(1)` under Sat implies `h>=3/2`; fixed `h<3/2` is vacuous. This does not settle `h=5/3`.
2. `X` and `cD` are independent conditional on `(Z_r,V)`. This gives Tao's weak-dependence hypothesis with no loss, but not small sum.
3. With `Q=Q_r`, `ell=2h-1-Q`, `E=3h-2-Q`, `s=H(Y|Z,V)`, and `f=H(D|Z,V,Y)`, exact recovery gives `E=s+f` and `w=H(V|Z,Y)+f`. Conditional entropy also gives `f<=min(ell,h-1)`.
4. If SS is assumed with certified loss `kappa`, then `kappa>=|Q-h|/2` and `w>=H(V|Z,Y)+E/2-kappa`; hence `w>=R+Delta-2kappa`. The positive implication from uniform `kappa<Delta/2` is correct but its SS premise is unproved.

## Issue R8-M3-01: contradictory fixed-fiber polarity at `Q=2`

Section 2 correctly states the ceiling `f<=2h-3` at `Q=2`. Section 4 and `controls.out` instead say `f>=2h-3` (at `h=5/3`, `f>=1/3`). There is no such unconditional lower bound.

Indeed, in the nonvacuous range `1<h<2`, at `Q=2`:

```
ell=2h-3,  E=3h-4,  s>=max(ell,h-1)=h-1,
f=E-s <= (3h-4)-(h-1)=2h-3.
```

Also `f>=0`. Thus the actual range implied here is `0<=f<=2h-3`; at `h=5/3`, it is `0<=f<=1/3`. The SS implication `f>=E/2-kappa` goes the other way only when an upper-loss certificate `kappa` is assumed. The feasibility lower bound `kappa>=(2-h)/2` cannot be substituted into that implication to produce a lower bound on `f`. If one explicitly adds a *sharp* SS certificate with `kappa=(2-h)/2`, then the displayed direct lower bound follows and forces equality with the ceiling, but that certificate is precisely unproved.

The target decomposition `w=H(V|Z,Y)+f` gives the correct necessary mixing requirement

```
H(V|Z,Y) >= R-f >= R-(2h-3)=(2-h)/h,
```

which is `1/5` at `h=5/3`. The submitted report summary uses this correct ceiling/residual. The linked note's Section 4 sentences and the output label `direct f>=1/3` must be corrected or explicitly made conditional on sharp SS. This issue does not alter the correct conditional positive lemma or the conclusion that no legal-support reservoir is constructed.

My `checks.py` ends with an independent exact polarity check; its output in `checks.out` states `f<=2h-3` and the `1/5` mixing lower bound.

## Scope

No same-shift/same-Y/same-J survivor is produced. BSG copies are not shown to lie in the original legal support, preserve `(Y,W,J)`, or retain outer caps and moving-height/q-maximality. The artifact is a bounded obstruction after the above correction, not a target proof or full-premise counterexample.
