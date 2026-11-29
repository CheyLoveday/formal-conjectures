# Numerical semantic audit — coordinator verification log

- `JacobiSemantics.lean`: exit 0 in 2.39 s; standard axioms only.
- `semantics2.py` was initially rejected because it always used `1-2^{-s}` as
  denominator. After the member changed it to `1-J_mathlib(d,2)*2^{-s}`, it
  passed 48 cases (including even `d`) with worst deviation `5.16e-10`.
  The corrected regression at `d=46` now agrees with both raw Jacobi and
  primitive-character evaluations; the probe log is retained verbatim.
- The independently checked class/unit comparisons completed rather than the
  first five-minute attempt timing out. They report 243 imaginary-class checks
  (worst `1.034e-15`), 182 real-unit ratios (0 mismatches, plus five
  no-unit-found rows), and four Hurwitz comparisons (error up to `5.74e-16`).
- Independently recomputing the member's dense table after removing `d=±1`
  gives 24318 rows, no nonpositive sign, min `0.229426733936` at `d=-163`,
  max `5.302439483491` at `d=-18191`, and minimum scaled L-one value
  `5.190508052482` at `d=-163`. The data, not the whole dense computation, was
  used for this recomputation. One separate large-d table allocation was killed
  by the VM and was not treated as verified evidence.

Formal resubmission by the member is pending at the time of this bundle. This
is not a case-closed near-one sign or Pintz bound and does not implement a
bridge from the reciprocal Jacobi coefficient family to native `chi`.

## Resubmission verdict

**Accepted as a scoped semantic and numerical audit.** The corrected probe and
its native Lean semantic declarations were rechecked, and `smx1yko1h` has now
ended with eight accepted scoped results. No near-one sign/nonvanishing result,
quantitative L-one bound, or full A343099 closure is asserted by that verdict.
