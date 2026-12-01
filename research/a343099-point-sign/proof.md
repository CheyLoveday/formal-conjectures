# A343099 moving-point analytic record

**Status: NOT YET: goal #1 is open.** The exact native moving-point nonnegative
value has not been proved, and the new negative allowance has not been proved.
These results do not close `LOneLower` or the registered
`OMA.S_oeis_a343099.main`. This document records the checked
partial results and their exact gaps, not a solution of A343099.

## What is established

1. **Real differentiability and the MVT reduction.** The exact native
   `JacobiAbel.Lreal d`, for `d % 8 = 3`, is real-differentiable at positive real
   arguments. Its derivative is the real part of the derivative of the continued
   complex `L`-function. `RealMVT.lean` and `RealMVTCorollaries.lean` prove the
   real interval-variation estimates and their native corollaries.
2. **Exact remaining margin gate.** A uniform derivative magnitude $B_d$ on the
   selected segment and an independently proved lower endpoint bound $A_d$ yield
   nonnegativity only if $B_d/\log X(d)\le A_d$. Neither required analytic input
   nor that arithmetic comparison is supplied. Here
   $X(d)=1000\lceil1000d(\log d+16)\rceil_{\mathbb N}$ and
   $\beta(d)=1-1/\log X(d)$, without replacing the ceiling or selected point.
3. **Pintz negative allowance as a strict generic weakening.** The selected-point
   proof loses exactly $\delta/(1-\beta)$ when its hypothesis is weakened from
   $0\le L(\beta)$ to $-\delta\le L(\beta)$. At the selected point this is
   $\log X\delta$; the unchanged endpoint conclusion follows from
   $\log X\delta\le0.008502$. The native instantiation proves
   `NegativeAllowance → LOneLower`, where the allowance is
   $-0.008502/\log X(d)\le Lreal_d(\beta(d))$ for every `LargeBad d`. It is an
   explicit implication with an open universal analytic hypothesis, not a proof
   of that implication's premise.
4. **Checked adverse controls.** EKN's interval is to the right of the selected
   point on `LargeBad`; a negative selected value entails a real zero strictly
   to its right, while a zero exactly at the point is compatible with
   nonnegativity. The quadratic-log derivative-envelope control is compiled for
   $\kappa\ge1$ against the candidate scales. The finite cutoff gap estimate has
   right-hand side at least $1/2$ in its intended test, for every cutoff $N$
   satisfying the hypotheses of the compiled obstruction.
   These are precise obstructions to particular strategies, not impossibility
   theorems for all analytic proofs.

The local `PointClosure` wrappers remain conditional consumers. Local
`RegisteredSpec.MainType` is a copy of the registered proposition; its conditional
proof is neither an imported OMA `main` nor an independent OMA admission. The
native and main trees retain separate incompatible homonymous declarations.

## Checks completed

Focused coordinator replays, starting from the stored member files, passed for
real differentiability, the real MVT and corollaries, the target and point
audits, the EKN/class-number domain controls, the generic negative margin, the
repaired native margin export, the source-estimate arithmetic, and the native
finite-gap estimates. No new theorem introduces `sorry`, `native_decide`, a
custom axiom, a no-Siegel-zero assumption, or an imported registry solution.

The two primary estimate excerpts read in this stage are
Elsenhans--Klüners--Nicolae, [arXiv:1803.02056v1, Lemma 3](https://arxiv.org/abs/1803.02056v1),
and Sumaia Saad Eddin,
[arXiv:1705.03596v1, Theorem 1 and Application A](https://arxiv.org/abs/1705.03596v1).
EKN retains its nonvanishing/class-formula qualifications. Saad Eddin's theorem
requires Stieltjes index $n\ge2$, so does not provide the $n=1$ derivative bound.
Neither is being treated as a locally replayed theorem. The exact excerpts and
source-qualified reports are preserved in `work/` along with the proof-status
logs in `checks/`.

`work/INTEGRATION-09.md` records the native adapter repair verbatim and the
focused replay timings. The inventory was regenerated at base `b3726e7d`:
348 files and 3,017 declaration sites, with zero axiom declaration sites.

## Remaining mathematical obligations

- Supply a uniform, correctly identified derivative magnitude and an independently
  proved positive endpoint bound with the required arithmetic margin, or another
  genuinely new proof of the original point sign.
- Alternatively, prove the newly identified native `NegativeAllowance` directly.
- Neither route is closed, and no broader Gauss or OMA completion is claimed.

## Expanded replay and ledger gate

`python3 verification/build_native_additions.py` completed **exit 0 in
9:29.24 seconds**, with peak RSS **7,216,136 KiB**. Both the expanded native
and separate main lanes reached their final completion message. The raw receipt
is [expanded-replay.log](checks/expanded-replay.log), with timings in
[expanded-replay.time](checks/expanded-replay.time).

The consolidated axiom scan is
[expanded-axioms.log](checks/expanded-axioms.log): **813 axiom reports, zero
nonstandard reports**, with no `sorryAx`, `ofReduceBool`, `native_decide`, Lean
errors or failed modules. Warnings in older analytic sources remain non-fatal.

The operative Siege gate was then rerun and still says:

```text
NOT YET: the goal #1 is open
```

Passing these checks does not prove the original point sign,
`NegativeAllowance`, `LOneLower`, Gauss, or OMA `main`. The check concerns the
inherited and new **partial** results recorded above, not unconditional target
closure.
