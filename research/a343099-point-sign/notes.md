# Current dependency map and bounded next attack

## What is established at this checkpoint

- `A343099.PintzCutoff.lOneLower_of_pintzPoint` gives the exact quantitative
  bound for all `LargeBad d` from one nonnegative value of the actual native
  `Lreal d` at `signPoint d`. The other character convolution/series/size inputs
  are already supplied locally.
- `A343099.PointClosure.target_of_pintzPoint` composes that native bound with
  the independently checked quaternion/Pintz assembly to produce `A343099.Target`.
- `A343099.PointClosure.registered_of_pintzPoint` changes that result to
  `A343099.RegisteredSpec.MainType`, the local verbatim reproduction of the
  registered OMA proposition. No new target was defined to hide the remaining
  condition. Both final theorems compile with only the three standard axioms.

The missing mathematics is the nonnegative moving-point value itself. OMA `main`
is not imported or postulated, and the upstream statement still has a placeholder
rather than an admission receipt in this local replay.

## Proposed bounded derivative-margin attack

Let `X(d) = 1000 * ceil(1000*d*(log d+16))` and `β(d) = signPoint d`.
`β(d) = 1 - 1/log X(d)`. A direct approach to the point sign is to show that the
variation from one to `β(d)` is smaller than the positive endpoint value.

One candidate endpoint bound, in the source language of the quoted EKN Lemma 3
for imaginary quadratic fields, is

```
A_d = 0.655 / (exp 1 * log d) > 0.
```

That source step has its own preconditions: the right character, the concrete
class-number correspondence, and its near-one-no-zero hypothesis. None may be
silently assumed. The local proof of positivity at 1 is a different fact: it
does not fix this magnitude everywhere near 1.

The needed margin has the exact form

```
|Lreal d 1 - Lreal d β(d)| < A_d.
```

If `0 ≤ A_d`, a bound `≤ A_d` is also sufficient for the contracted `0 ≤ Lreal d β`.
If an analytic derivative estimates gives `B_d` with
`|Lreal' d t| ≤ B_d` for `t ∈ [β(d),1)`, one sufficient version is

```
(1/log X(d)) * B_d ≤ A_d,
```

or strictly `< A_d` for strict positivity. If using the quadratic-log estimate
`B_d = κ (log d)^2`, it must be evaluated at the actual β. A bare big-O with
unspecified κ is not enough; a bound that gives `(1/log X)*κ(log d)^2` larger
than `A_d` loses the margin. A near-one-zero hypothesis required by EKN cannot
simply be used by choosing β near one and asserting it exists: its interval must
be compared with `β(d) ≥ 1 - 1/(4 log d)` where applicable, and the Lchi/Lreal
identification must also be proved.

This is still at risk of encountering the logarithmic local-zero and derivative
magnitude explicitly: neither the existence of the necessary derivative bound nor
the EKN preconditions is established by the generic Pintz theorem.

## Bounded sequence and stop conditions

1. **Source/definitional audit first.** Check `PintzPoint.signPoint`, its actual
   ranges, the local character convention and the positive-real derivative
   identification before choosing an API. No change to β.
2. **Explicit estimate screen.** At most two primary sources for admissible
   derivative/class-number estimates. Record their full hypotheses, constant and
   domain. Reject big-O-alone and local almost-effective exceptions which cannot
   be eliminated for all LargeBad.
3. **Generic math if admissible.** Prove and replay a real interval/mean-value
   magnitude bound and its specialization to `β(d)`, using the real-variable
   differentiability supplied by the existing positive-real continuation.
4. **Arithmetic gate.** Compare actual margin against actual positive endpoint
   lower bound. Stop if it does not reach `A_d` or if the only route requires
   global no-Siegel-zero/GRH, an omitted zero-free interval, or confusion of
   `hPrim` with `Cutoff.h`. No proxy interval formulation promoted to progress.
5. **Full gate only if the sign arrives.** Then use the already compiled wrapper,
   print axioms and run the full native/main replay. No admission of OMA merely
   through an unconditional externally merged alternative proof.

Budget: 20 model calls, 45 minutes, at most two primary sources and one focused
Lean process at a time. Local work only: no Ultramath (explicitly disabled for
this step), no donor rebuild, no new Mathlib installation, no mass numeric grid
scans. If the derivative margin fails, return the actual source-specific
obstruction and stop. If the class-number step is unavoidable and unproved,
name it separately rather than folding it into the closure theorem as a premise.

`REPORTED` state: wrapper verified. Attack outline registered, not claimed
completed. Exact next outcome statuses: SOURCE-VERIFIED MARGIN, COMPILED GENERIC
MARGIN, POINT SIGN PROVED, or STOPPED WITH EXACT DEFICIT.

## Outcome of the subsequent bounded run, `smx44bych`

The eight directions have all been independently reviewed, replayed and accepted
as **scoped partial results**. They do not solve the moving-point goal or assert
mathematical closure of the registered theorem.

1. Real differentiability of the actual native `Lreal` is proved on the positive
   real axis, using `HasDerivAt.real_of_complex` and the exact positive-real
   continuation identity. This supplies regularity, not a magnitude or sign.
   See `work/REAL-DERIV-01.md`.
2. The real mean-value argument and native derivative corollaries are proved.
   The remaining gate is a uniform derivative bound $B_d$ and an independently
   obtained endpoint lower bound $A_d$ with $B_d/\log X(d)\le A_d$.
   See `work/REAL-MVT-02.md`.
3. Exact target/cast, selected-point range, counterexample and zero-right
   controls are proved. A negative selected value forces a zero strictly right
   of the selected point; a zero exactly at the point is compatible with the
   nonstrict target. See `work/POINT-COUNTER-07.md` and
   `work/TARGET-AUDIT-08.md`.
4. The selected point is strictly left of the EKN interval start
   $1-1/(4\log d)$ on `LargeBad`. EKN's separate no-zero premise and the actual
   native primitive class-number correspondence are not supplied. See
   `work/CLASSNUM-EST-05.md`.
5. The generic Pintz proof has been genuinely relaxed. At the same frozen point,
   a value merely at least $-0.008502/\log X$ suffices for the unchanged
   quantitative endpoint conclusion. All other native hypotheses are discharged
   in `PintzMarginExport.lean`, proving `NegativeAllowance → LOneLower`.
   **The new allowance is still open.** The old sign condition is a special case.
   The precise loss is $\delta/(1-\beta)$, and the residual numerical budget is
   exactly $2(1.4356-0.008502)=2.854196$. See `work/PINTZ-MARGIN-04.md`.
6. The checked EKN/Saad Eddin derivative-source route stops with exact source
   and arithmetic obstructions. EKN assumes near-one nonvanishing away from the
   selected point; Saad Eddin's theorem excludes the first derivative ($n\ge2$).
   The compiled margin screen applies to $\kappa\ge1$ quadratic-log envelopes,
   not to every conceivable derivative estimate. See `work/SOURCE-EST-03.md`.
7. An explicit finite Dirichlet-polynomial gap and its native `Lreal` bound are
   proved. For every cutoff $N$, the particular absolute-value cutoff RHS is at
   least $1/2$ in the intended LargeBad margin test. This is an exact deficiency
   of this estimate, not an impossibility theorem for cancellation approaches.
   See `work/POSITIVE-CANCEL-06.md`.

The independent ledger records the output: #17 is the conditional relaxed native
consumer, #19/#21 are the checked arithmetic controls, #24 records their failure
to supply the derivative/endpoint pair, and #25 is the optional still-open
native allowance. The main goal #1 remains open, and the gate remains `NOT YET`.
