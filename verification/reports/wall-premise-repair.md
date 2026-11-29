# Wall premise repair: independent witnesses and source compatibility

## The defect

The first `PT5WallAdapter.WallEquation` incorrectly used the selected modular
root `r` as the integral coordinate witness. At `d=11,p=3,r=7`, every
antecedent holds (`3∣49+11=60` and `3∤7`), but for `c ∈ {1,2,4}`

```text
11*k² + 49 = 9*c
```

has no integer solution: the left is at least 49, while the right is at most
36. This was a source-correspondence and nonvacuity error, not a kernel error.
The conditional implication compiled correctly from an impossible premise.

A second documentation error asserted that `p∤k` does not imply `k≠0`. That is
false, because every integer divides zero. Non-divisibility now has the direct
proof `WallAdapter.k_nonzero_of_not_dvd`; its axiom report is `[propext]`.

## The repair

`PT5WallAdapter.WallEquation` is now an **abbreviation** of the already
checked `A343099.WallEq.WallZ`, not a new duplicate predicate. Its relevant
shape at an odd split prime `p` is

```lean
∃ b k : ℤ, k ≠ 0 ∧ ¬ (p : ℤ) ∣ k ∧
  ∃ c : ℤ, (c = 1 ∨ c = 2 ∨ c = 4) ∧
    (d : ℤ) * k ^ 2 + b ^ 2 = c * (p : ℤ) ^ 2
```

The integral `b` is independent of the modular representative `r`, as in the
reported source. No new assumption is substituted for a theorem.
`PT5WallAdapter.transportInt_of_wall` extracts that witness and reduces the
cases as before: `c=2` is impossible modulo four, `c=1` doubles, `c=4` is
already in transport form. The `p∤b` root-tied lemma remains true in its
special setting but does not justify the repaired interface.

The existing correct bridge was also found in the preserved wall package:

```text
WallEq.WallZ → WallEq.transportRel_of_wallZ → PT5.Transport
             → PT5.NativeUpper → PT5ConditionalTarget
```

The repaired native `WallAdapter.WallEquation` aliases this same source shape.
`PT5ConditionalTarget` is unchanged in source because its argument points to
the repaired abbreviation. The independent quaternion/Pintz assembly did not
consume the defective premise. No reliance on the uninspected Shallit theorem
is added, and `LOneLower` remains open.

## Durable regression

`verification/transport/WallPremiseAudit.lean` retains the old predicate only
under the clearly diagnostic name `RootTiedWallEquation`. It proves:

```lean
not_rootTiedWallEquation_eleven : ¬ RootTiedWallEquation 11
independent_witness_eleven_three : WallEq.WallAtZ 11 3
```

The positive witness is `(b,k,c)=(5,1,4)`: `11*1²+5²=4*3²=36`.
In particular `b=5` need not equal `r=7`. The audit uses only `norm_num`,
`positivity`, and `nlinarith` for this arithmetic; its reports and those of the
wall consumer/target are limited to the allowed foundational axioms.

Focused checks, sequential and with the repaired cached dependencies:

```text
PT5WallAdapter       exit 0, standard axioms
PT5NativeUpper       exit 0, standard axioms
PT5ConditionalTarget exit 0, standard axioms
WallPremiseAudit     exit 0, standard axioms
```

The new premise audit was inserted after `PT5ConditionalTarget` in
`verification/build_native_additions.py`. The final full native/main replay
passed as job `jmx28me0m`, exit 0 in 430.64 seconds, with log
`.scratch/wall-interface-repair-replay.log`. All 454 native and 123 main
collected axiom reports use only the three permitted foundational axioms;
no `sorryAx` was found in the collected outputs.

The durable roles of this audit are source/supplier correspondence (G3) and
nonvacuity (G4). No broad MathAttack framework rewrite is claimed here.
The native target is still conditional and no source theorem is inferred from
the valid small witness. The original public conjecture is still unproved.
