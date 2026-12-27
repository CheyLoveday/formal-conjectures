# Independent shadow review — conditional reverse-fiber defect

Attempt reviewed: `um-30a132a17e3e51f24d4dbe8910e84a3447a5ecc6b764a56d933192ce677c48bf`.
Role: non-author mathematical reviewer only; no admission, journal, or release
action is taken or implied.

## Outcome and scope

The independent derivation in `independent_review.md` proves the target on the
**actual saturated Davis chain** `h=alpha`, `q=2`, `y=h`, uniformly for the
original smaller-height family of available `r` outside `{s,u}`. It uses the
moving-q supremum and both outer cuts, not conditional data processing. The
exact algebra checks pass in `independent_checks.out`.

This does **not** close a stronger pre-saturation or below-`alpha` assertion.
Indeed, the round-04 document had already noted that Davis's original
projection bound supplied the endpoint estimate. If the intended obligation is
the below-cubic repair rather than the literal saturated-chain statement, the
precise remaining gap is stated below.

## Primary evidence inspected

After recording the independent derivation, I inspected the available primary
tool-call records in:

* `.ultramath/smy05zxft/transcripts/m2.jsonl` (projective closure and scope correction),
* `.ultramath/smy05zxft/transcripts/m3.jsonl` (endpoint scope check),
* `.ultramath/smy05zxft/transcripts/m4.jsonl` (second-cut closure candidate),
* `.ultramath/smy05zxft/transcripts/m5.jsonl` (below-cubic adverse algebra),
* `.ultramath/smy05zxft/transcripts/m6.jsonl` (exact joint-cap reformulation).

At inspection time `.ultramath/smy05zxft/` contained no non-transcript member
proof/counterexample files. Thus these are reviews of reported partial claims,
not of a final primary submission. The launch event log itself stops at
`LAUNCH` and `BRIEF` and supplies no primary return artifact.

## Checked findings

### 1. The second-cut endpoint proof is valid, with its original quantifier

The primary m2/m4 partial claims have the correct inference direction. For
`W_r=P_s(B)+lambda_r D`, `lambda_r=c(r-s)/(r-u)`, the projective identity makes
`(Y,Z_r)` and `(W_r,Z_r)` determine one another. Therefore

```
H(Y,Z_r)=H(W_r,Z_r) <= H(Z_r)+H(W_r) <= 1+z_0+o(1).
```

At `h=alpha`, `q=2`, `y=h`, one has `z_0=1/(h-1)` and

```
b_r=H(Z_r|Y) <= 1+1/(h-1)-h = a_y/h+o(1).
```

The last equality uses the cubic and `a_y=2h-2+o(1)`. Direction uniqueness and
two-projection recovery give exactly `a_y=b_r+w_r`, hence the target. Conditional
independence gives `H(X,D)=h+q-x_v+o(1)`, so `b_u=1+o(1)` and the equivalent
conditional-information form follows from `I(Z_r;D|Y)=b_u-w_r`.

The moving-q supremum is essential in the first cut, and the outer projection
cap is essential for `H(Z_r)<=1+o(1)`. A worst-offending-parameter subsequence
gives the required smaller-height uniformity. None of these steps is an
`I(Z_r;D|Y)<=I(Z_r;D)` claim.

### 2. The below-cubic correction in primary m2/m5 is algebraically correct

In the branch `q=2`, `y=h`, `x_s=x_u=x_v=1`, the old cap is

```
b_old=1+1/(h-1)-h,
b_old-a_y/h = delta(h) := -(h^3-4h+2)/(h(h-1)).
```

For `1<h<alpha`, `delta(h)>0`; for example `delta(5/3)=1/30`. It vanishes
exactly at the cubic endpoint. Thus any unqualified use of the old second cut
as a below-cubic proof has a fixed positive gap, not merely an uncontrolled
`o(1)` term. The primary scope correction is necessary.

### 3. Individual auxiliary-sum cap versus exact joint cap

Some primary prose says one "needs" the stronger individual estimate

```
H(W_r) <= y+a_y/h-1
```

(in the displayed saturated branch, `H(W_r)<=h+1-2/h`). This is a **sufficient
strengthening for the one-`W_r` route**: together with `H(Z_r)<=1+o(1)`, it
implies the desired conditional cap. It is not a logically necessary
reformulation of the target without an additional equality such as
`H(W_r,Z_r)=1+H(W_r)+o(1)`, which would require independence/maximal-entropy
facts not supplied merely by `q=2`.

The exact target-level reformulation is instead the joint cap

```
H(Y,Z_r) <= y+a_y/h+o(1).
```

In the same branch this is `H(Y,Z_r)<=h+2-2/h+o(1)`, while the old second cut
gives only `H(Y,Z_r)<=1+1/(h-1)+o(1)`, with the same excess `delta(h)`.
Primary m6's saturated joint-cap algebra checks: its identities
`H(Z_r,D,Y)=H(A,D)=3h-2+o(1)` and `H(D,Y)=h+1+o(1)` imply
`I(Z_r;D|Y)=H(Z_r,Y)+3-3h+o(1)`, and the requested information bound is exactly
that joint cap. A proof must close this joint deficit, supply the stronger
individual cut, or use a different argument; calling the individual cut
necessary would be an inference gap.

### 4. Quantifier and counterexample controls

The endpoint `r=u` cannot be included:

```
w_u=H(A|X,D)=2h-3+o(1),
(1-1/h)a_y-w_u=(2-h)/h+o(1)>0.
```

This is a quantifier control, not a counterexample to the stated target. The
projective second cut divides by `r-s`; Davis's required family excludes
`r=s,u`. The present proof makes no separate claim at `r=s`, so a literal
request to include `s` would require an additional argument.

No inspected primary report claims a checked full-premise counterexample. The
round-03 graph family remains inadmissible as one: it violates generic outer
projection caps and does not model the available-q supremum or moving-height
uniformity. Scalar XOR only refutes the invalid data-processing shortcut.

## Residual obligation

For the saturated Davis chain and `r` outside `{s,u}`, the target is proved in
`independent_review.md`. For a genuinely below-cubic/general pre-saturation
claim, the old cut is insufficient by `delta(h)` in the displayed branch. The
unproved obligation is the stronger joint conditional cap (or a genuinely
different full-chain argument), with the same moving-height and q-supremum
quantifiers. No local model reviewed here decides that obligation.
