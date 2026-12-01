# TARGET-AUDIT-08 — moving-point scope audit

## Outcome

The frozen moving-point target survived the source/type audit unchanged. No proof of its sign, no new closure wrapper, and no unconditional OMA theorem is claimed.

Audited repository HEAD: `b3726e7de6594ac11662a3d9eea1d0ae673d80c1`, branch `codex/a343099-completion`. The checked `verification/native/InterfaceAudit.lean` agrees byte-for-byte with HEAD (SHA-256 `a5104f91762df01b80dd53d5bbe7492b0196ad959e3ba92e6842959312340e75`).

## Kernel-checked controls

`TargetAudit08.lean` was replayed with the prescribed focused `LEAN_PATH`; output is in `TargetAudit08.log`.

* `signPoint_expand` is `rfl`. The argument of `Real.log` is exactly `1000 * ((Nat.ceil (1000*M*(log M+16)) : ℕ) : ℝ)`. There is no real ceiling, omitted cast, or replacement of `M = (d : ℝ)` by `d/2`.
* `one_sub_signPoint` proves the exact identity `1 - signPoint M = 1 / Real.log X(M)`, where `X(M)` is that same expression.
* `largeBad_mod_eight` extracts `d % 8 = 3` from the native `LargeBad` definition.
* `largeBad_signPoint_range` proves `19/20 ≤ signPoint d < 1` using the native bound `10^8 ≤ d`. These range statements need their hypotheses; they are not claims for arbitrary real `M`.
* `#check` confirms that `lOneLower_of_pintzPoint`, `PointClosure.target_of_pintzPoint`, and `PointClosure.registered_of_pintzPoint` all retain exactly `∀ d, LargeBad d → 0 ≤ Lreal d (signPoint (d : ℝ))`.
* `StatementAudit.target_matches_registration : Target = RegisteredSpec.MainType` and `representation_implies_domain` confirm the local frozen `n % 8 = 3` domain. The former remains only a comparison of local reproductions, not an OMA admission receipt.
* Every `#print axioms` in this control reports only `propext`, `Classical.choice`, and `Quot.sound` (or a subset).

## Real differentiation: correction after an ongoing file appeared

At frozen HEAD, `SubOneContinuation.lean` proves the positive-real identity and `continuousOn_Lreal_Ioi`; there is no tracked `RealDifferentiability.lean`. Thus a real derivative must not be inferred merely from the words “complex continuation”.

During this run an **untracked** `verification/analytic/RealDifferentiability.lean` appeared. I did not edit it. I independently replayed the exact file with SHA-256 `83bb0e368ea001e0d229bde9ccf044bade0a1337528bf9abb2876d27d200f8f4`; see `RealDifferentiability-replay.log`.

That proof is substantive, not an assertion. It applies `HasDerivAt.real_of_complex` to `DirichletCharacter.differentiable_LFunction`, obtaining the derivative `.re (deriv LFunction (s : ℂ))` of the real-part restriction, and then uses `HasDerivAt.congr_of_eventuallyEq` on the neighborhood `Ioi 0` together with `Lreal_eq_LFunction_re_of_pos`. It proves `hasDerivAt_Lreal_of_pos`, both `differentiableAt_Lreal_of_pos` variants, and `differentiableOn_Lreal_Ioi`. Replay succeeded, and all four axiom reports contain only the three standard axioms. It has no `sorry`, custom axiom, or pole argument.

Scope qualification: this is checked ongoing work at the stated untracked hash, not a declaration in frozen HEAD, and it supplies no derivative magnitude bound or point sign. A pointwise identity alone would not justify its congruence step; the neighborhood identity is essential.

## Primitive character and functional equation

The checked `ZeroSymmetry` interface was also printed in `TargetAudit08.log`.

* `isQuadratic_primitiveCharacter` concerns the primitive companion of native `complexCharacter d`, not an assertion that native `complexCharacter d` itself is primitive.
* `inv_primitiveCharacter` proves `ψ⁻¹ = ψ` for that companion.
* `LFunction_zero_one_sub` requires `ψ.IsPrimitive`, self-duality, and `0 < β < 1`, and turns a zero at `β` into a zero at `1-β`. Its proof uses `IsPrimitive.completedLFunction_one_sub`; nonvanishing of the gamma factor is treated separately.
* `Lreal_zero_iff_one_sub` first transfers between the imprimitive native Jacobi character and its primitive companion. The Euler factors are proved nonzero for positive real part; this is not a whole-strip nonvanishing assertion.

Invalid simplifications to avoid:

1. Replacing `primitiveCharacter` by `complexCharacter`, or asserting conductor `= d` merely from the name “Jacobi” or from squarefreeness, without a separate theorem.
2. Treating self-duality as `rootNumber = 1`, or the functional equation as a sign/nonvanishing theorem. The banked result reflects **zeros** only; an arbitrary negative value is not reflected into nonnegativity.
3. Dropping `d % 8 = 3`, `NeZero d`, or `0 < s` from the native continuation identity.
4. Treating complex differentiability, or equality of functions at one point, as an already elaborated real derivative of `Lreal`.
5. Treating differentiability or positivity at `1` as a quantitative derivative bound. Neither prevents a steep negative excursion immediately to the left of `1`.

## Reduction-name collision

The local candidate `A343099/IssueReduction.lean` defines the older four-obligation `OMA.R_oeis_a343099_R1.H1/H2/H3/H4`; in particular its local `H2` is the squarefree analytic cutoff. `CutoffJoin.lean` opens that local `H2`. These cannot be exchanged with the upstream two-way mod-16 reduction recorded in `PROOF_MAP.md` (`H1` for `n % 16 = 3`, `H2` for `n % 16 = 11`). A same-qualified-name import would be a source collision, not a semantic bridge.

I attempted to fetch the pinned upstream reduction at merge commit `c05d407be337b597a5ee90140cf06975971e7d2d`; `raw.githubusercontent.com` returned HTTP 429, so no automated retry was made. The pinned upstream text is therefore source-qualified here by the local `PROOF_MAP.md` record, not independently network-replayed in this audit. The local four-obligation definitions and frozen `n % 8` target were checked directly.

## Derivative-margin arithmetic screen

Let `X(d)` be the exact ceiling expression above, `β = signPoint d`, and suppose a separate endpoint bound `Lreal d 1 ≥ c / log d` with `c > 0`. A mean-value bound with `|Lreal' d t| ≤ B_d` on `[β,1]` would need

```
B_d / log X(d) ≤ c / log d,
 equivalently  B_d ≤ c * log X(d) / log d.
```

The ceiling bounds give `log X(d) = log d + O(log log d) + O(1)`, hence `log X(d)/log d → 1`. Therefore a putative fixed-constant bound `B_d = κ (log d)^2`, `κ > 0`, eventually violates the gate. After rearrangement its required inequality is `κ (log d)^2 * (log d/log X) ≤ c`, whose left side tends to infinity. This is a screen of that bound **shape**, not a claim that a particular published estimate has been checked. It also does not use or assume that `LargeBad` is nonempty.

## Still open / not done

The actual nonnegative moving-point value remains unproved. There is still no checked quantitative endpoint lower bound, derivative magnitude estimate, class-number/native-character correspondence, or zero-free hypothesis in this audit that could supply it. No full native/main replay was run; only the focused controls above were replayed. The conditional wrapper remains conditional and the untracked differentiability replay is not being promoted to repository integration or closure.
