# Candidate report — m1

## Outcome

`proof.md` proves the literal target on Davis's original full maximizing branch, uniformly for available `r` outside `F ∪ {s,u}` in the original smaller-height range. The two cuts force `h=alpha`, `q=2`, `y=h`, and `x_s=x_u=x_v=1`; the joint cap then gives `H(Z_r|Y) <= a_y/h+o(1)`. Exact recovery gives the reverse-fiber bound, and the exact dyadic-stratification inequalities convert it to the requested genuine-distribution `E log L` bound. No popular-shift criterion is used as an unproved substitute.

This is not a below-cubic closure or a new solution of Green 37. In the added regime `1<h<alpha`, the old cut still has the exact positive defect `delta(h)=-F(h)/(h(h-1))`; no full-premise counterexample is claimed.

## New common-shift artifacts

* `proof.md` Section 7 proves that, with Davis's `P_l(a,d)=a+l d`, the interpolation formula implies `d(A_t)=d(A)-t/(r-s)`. The frozen mandate's plus sign is inconsistent with its own projection formula. Exact `Y` and `W` invariance checks are included.
* `reservoir.md` constructs the exact outer reservoir `K^A_gamma` from `P_r^{-1}(z)`, proves `E log n_Z=log|G|-H(Z)` and a `1-o(1)` genuine-mass large-fiber tail, and computes the positive margin `Delta=(h-1)(2-h)/h`. It derives a relaxed same-shift survival criterion with fixed loss `eta<Delta`, while explicitly leaving the common `C,B,J` survival premise unresolved.
* The finite rational example shows separately viable `A_t,C_t` with missing `B_t`; adding `B_t` gives two equal-posterior legal walks in the same degree bin. This is an adverse/interface control only.

## Verification

From `.ultramath/smy0bfqy5/m1/`, `python3 controls.py` passes and writes the displayed output in `controls.out`, ending `ALL EXACT CONTROLS PASS`. It checks symbolic shift/projective/saturation/margin algebra, exhaustive legal-walk enumeration, genuine chain masses and posteriors, degree bins, and a finite collision instance. No universal asymptotic claim is based on the finite script.
