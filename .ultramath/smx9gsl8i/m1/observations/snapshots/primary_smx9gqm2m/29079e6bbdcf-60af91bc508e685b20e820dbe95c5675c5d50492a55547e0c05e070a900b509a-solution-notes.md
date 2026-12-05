# Erdős 939, P2 support and exact standalone assembly

## Outcome

`Candidate.lean` is a self-contained `import Mathlib` source proving

`Erdos939.main : ∀ r ≥ 6, (Erdos939.Erdos939Sums r).Nonempty`.

It reproduces verbatim the canonical `Nat.Full`, `Finset.Coprime`, and `Erdos939.Erdos939Sums` definitions; it does not import or invoke any canonical theorem, sorry-backed or otherwise. `lean Candidate.lean` exited 0. The final `#print axioms Erdos939.main` reports only `[propext, Classical.choice, Quot.sound]`.

The direct mathematical component was developed by m1. P2 independently replayed it, then assembled a source-only copy and checked the whole argument again. Original member files were never edited.

## Mathematical proof map

For an odd exponent `j`, define the leg

`leg r q B c j = c * (q^r)^(r-j) * (B^r)^j`.

The signed binomial theorem over `ℤ` proves

`(x+y)^r = (x-y)^r + Σ j<r+1, if Odd j then 2*x^(r-j)*y^j*choose r j else 0`.

Casting under `y≤x` gives the natural identity used by `constructSet_sum`.

The witness is the insertion of `(q^r-B^r)^r` into the union of:
- unsplit legs `leg r q B (2*choose r j) j` for odd `j≤r`, `j≠3`;
- split legs `leg r q B (splitCoeff r t i) 3` for `i<t`, where `t=r/2-2`.

The zero-based split weights agree with `i+1` for `i+1<t`; the last weight is `2*choose r 3 - choose t 2`. They are positive, injective on `range t`, and sum to `2*choose r 3` for every `r≥6`.

Choose `N=2^(r+1)`, `B=N.factorial`, and a prime `q>B`. The bound `2*choose r j≤N` and `splitCoeff≤2*choose r 3≤N` show every coefficient divides `B` and is `<q`. In particular, absorbing the original binomial coefficients alone would be insufficient: the split weights themselves must divide `B`, as they do here.

For each leg, `leg_factorization` computes its `q`-factorization as `r*(r-j)`. This proves cross-index injectivity; split injectivity at fixed `j=3` follows by cancellation. Every non-difference leg is divisible by `B`. Since `B>1` and the difference power is coprime to `B`, it cannot equal any such leg. Thus no list/Finset collapse occurs. The odd indices have cardinal `(r+1)/2`; erasing `3`, adding `t` split legs and the difference leg yields `r-2` without a parity split. Odd `r` naturally includes `j=r`.

Fullness follows by prime-factor analysis. If a prime divides a leg and is not absorbed through `c` or `B`, it must be `q`; then `j<r`, so the needed `r`-th power divides the `q` factor. The `j=r` case instead uses `q∤c` and `q∤B`. The sum rewrites to `(q^r+B^r)^r`, hence is full. Joint coprimality uses the difference leg and any `B`-divisible other leg, with `B>1`.

## P2 reusable discoveries

- `Bridge.lean`: exact Finset transport `nonempty_of_image`, `coprime_of_pair`, Full multiplication/power and coefficient absorption, prime-factorization exponent adapters.
- `Index.lean`: constructor-tagged `diff|odd i|split i` index, membership iff and universal `(tags r).card=r-2` for `r≥6`; `odd i` encodes `j=2i+1`.
- `Split.lean`: alternative generic weight package with hypotheses `0<t` and `t*t<C`, including positivity, `Set.InjOn`, and exact sum.
- `Common.lean`: common modulus, prime selection, coprimality, term factorization, and cross/same-index distinctness.
- `Modulus.lean`: reusable factorial-bound parameter lemmas and prime existence.

All five compiled separately with direct Lean; their axiom reports contain no `sorryAx`.

## Checks and boundaries

Actual commands (run in this member directory) included:

```
lean Candidate.lean >Candidate.stdout.log 2>Candidate.stderr.log
LEAN_PATH="../m1:$LEAN_PATH" lean ../m1/Final.lean >audit-m1-final.stdout.log 2>audit-m1-final.stderr.log
```

Both exited 0. `Candidate.lean` has no `sorry`, `admit`, `axiom`, `unsafe`, or `native_decide`. Kernel examples include `r=6,7,8`, the odd terminal `j=r` coefficient guard, and a duplicate numeral Finset collapsing to card 1. `Index.lean` additionally has an adverse constant-family `Set.InjOn` failure and shows the split range is empty at `r=4`. No `r=4` existence, infinitude, admission, or release conclusion is made.

Environment evidence: `/opt/lean/bin/lean` is 4.35.0 while the repository `lean-toolchain` file says 4.33.1. The configured `LEAN_PATH` uses the prebuilt `/opt` Mathlib; repository manifest mathlib revision is `0df444a360eaa60ab8c11dca51a86af692955474`. Direct `import FormalConjectures.ErdosProblems.«939»` fails because the project module is absent from this path; see `probe_numeric.stdout.log`. Plain `import Mathlib` has neither project `Nat.Full` nor project `Finset.Coprime`; see `probe_full.stdout.log`. A Lake invocation started materialising dependencies and was interrupted; it is not claimed as a build or used for the result.

Failed API/notation probes and subsequent successful logs are retained. `Modulus.failed-01.stdout.log` and `Modulus.failed-02.stdout.log` record factorial notation failures before the working explicit `Nat.factorial` syntax.
