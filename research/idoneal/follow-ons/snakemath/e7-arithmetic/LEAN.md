# Lean verification of the norm-to-sieve implication

Six declarations in [TraceBridge.lean](TraceBridge.lean) compile without warnings under Lean 4.35.0 (commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`) and mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. The source SHA-256 is `d5be60102a5b1f2ec48c61a00c60336c7771a828f6f57b820ab84eb2e6f4c636`. The `leanchecker -v TraceBridge` module replay printed `replaying TraceBridge` and exited 0. [Underlying mathlib Legendre symbol](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/NumberTheory/LegendreSymbol/Basic.lean)

Assume integers $D,x,q,v$ and a natural exponent $e$ satisfy $x^2-Dv^2=4q^e$. For every rational prime $r$, `trace_symbol` computes the Legendre symbol of $x^2-4q^e$. It is zero when $v=0$ in $\mathbb Z/r$, and equals $(D/r)$ otherwise. The proof uses mathlib’s multiplicative Legendre symbol and its value on a nonzero square.

- **Exponent six.** If $(D/r)\le0$, `trace_nonpositive` proves the trace symbol is nonpositive, including the ramified case. `reject_positive` converts a positive trace symbol into a contradiction. `exclude_covered_traces` permits a different prime witness for each $x$ in any specified set of integer traces.
- **Exponent seven.** If $(D/r)=-1$ and $0<|v|\le V$, `inert_retained` proves exactly the local disjunction used in the C++ sieve. The trace symbol is $-1$, or it is zero and $r\le V$. Lean derives the latter inequality from $r\mid |v|$ and $|v|>0$. `exclude_inert_covered_traces` converts a cover by failures of this disjunction into the impossibility of every candidate norm equality.

The cover hypotheses express exactly what the finite scans must establish for the hypothetical field. The program receipts, the earlier field census, the principal-ideal reduction and the analytic split-prime theorem remain external to these Lean declarations. [Exponent-seven proof and program](README.md) · [Exponent-six proof and program](../e6-arithmetic/README.md)

For each of `IdonealTrace.trace_symbol`, `inert_retained`, `trace_nonpositive`, `reject_positive`, `exclude_covered_traces` and `exclude_inert_covered_traces`, the exact ordered list from `#print axioms` was `[propext, Classical.choice, Quot.sound]`.

To replay from this directory in an environment with the pinned mathlib on `LEAN_PATH` and the matching Lean bin directory on `PATH`:

```sh
build_dir=$(mktemp -d)
export LEAN_PATH="$build_dir:$LEAN_PATH"
lean -o "$build_dir/TraceBridge.olean" TraceBridge.lean
leanchecker -v TraceBridge
lean --stdin <<'LEAN'
import TraceBridge
#print axioms IdonealTrace.trace_symbol
#print axioms IdonealTrace.inert_retained
#print axioms IdonealTrace.trace_nonpositive
#print axioms IdonealTrace.reject_positive
#print axioms IdonealTrace.exclude_covered_traces
#print axioms IdonealTrace.exclude_inert_covered_traces
LEAN
```
