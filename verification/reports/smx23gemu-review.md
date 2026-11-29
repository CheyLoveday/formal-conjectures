# Coordinator review of `smx23gemu`

## Accepted scoped results

Eight submissions were independently read, replayed, and checked for axioms.
Their acceptance is for the precise declarations below, not for the unconditional
A343099 classification.

- **m1, `A343099.SqAudit`**: the bad-case/root-pair assembly and the exact
  squarefree/square-multiple split. `SquarefreeGaussBad` is identified with the
  appropriate root-pair inequality through the proved repeated-coordinate count.
  `BadCaseUpper ↔ InteriorRepWitness` is a reduction, not a proof of either.
  Preserved as `verification/main/SquarefreeBadCase.lean`; coordinator recompile
  of its source and consumer checks used 25+4 standard-axiom reports.
- **m2, `A343099.WallEq`**: the elementary wall adapter and the sharp `SquareAt`
  reduction into the genuine native factor-pair upper count. Preserved as
  `verification/transport/Wall{Core,PT5,FactorPair,Sharp}.lean`.
- **m3, `A343099.RealAbelSign`**: positivity at 1 and above, odd-series
  convergence, and zero-free-strip reductions for the actual native Lreal.
  Preserved as `verification/analytic/RealAbelSign.lean`; 21 new exports and 20
  supporting analytic exports all use only the permitted axioms.
- **m4, `A343099` PT4.1**: nonzero centralizer coefficient and its explicit
  consumer bounds, including the non-vacuous `187,7` data.
  Preserved as `verification/transport/PT4NonzeroCentralizer.lean`.
- **m5, `A343099Candidate` and `A343099Orbit`**: finite Gauss certificates at all
  twelve listed candidates above 3, including non-fundamental 27 and 99, plus
  the exact sign/rotation orbit count. Preserved in `verification/main/`.
- **m6, `A343099.PintzAudit`**: elementary premise and regulator/class-number
  audits. Preserved as `verification/analytic/PintzAudit.lean`.
- **m7, `A343099Min`**: the conditional minimal bad-case structural inputs.
  Preserved as `verification/main/MinimalBadInterface.lean`.
- **m8, `A343099.PT21` and `.PT22`**: pure-seed eigenspace cardinality and the
  general nonzero integral box/eigenline lift. Preserved in
  `verification/transport/`.

## Corrections that acceptance does not waive

1. The full m2 source hypothesis has `q ∤ k`, but the formally proved
   `wallRel_iff_transportRel` equivalence drops that side condition. The source
   implication is sufficient for the consumers; no reverse equivalence with
   that stronger full predicate is asserted.
2. The `equiv.py` rerun through 5000 agrees on 508/508 squarefree cases, but it
   finds 29 interior-free cases, including the representable number 35. It is
   not filtering to the bad population. Thus it cannot be used to assert that
   `SquareAt` is as hard as the original classification, or to disfavour an
   independent transport proof. The larger reported run was not independently
   reproduced by the coordinator.
3. m3 supplies an anchored sign argument and convergence, not the zero-free
   strip. Its `h2_of_seven_eighths` consumes a particular `NoRealZeroAbove`,
   not an admitted proof of the donor's full 7/8 theorem. Its elementary slack
   arithmetic is not a replay of a historical nonvanishing theorem.
4. m4's nonzero theorem does not produce the norm-p eigenline representative.
   m8's boxed lift leaves normalization. Neither, alone nor together without its
   remaining bridge, completes independent PT2/PT3.
5. m5 generalizes nothing at arbitrary `n`. The finite disjoint-family
   certificates are exact, but the full one-sided Gauss or Picard correspondence
   remains open. Classification-dependent corollaries are dependency statements.
6. m6 does not prove `GeneralPintzLower` or `LOneLower`; the class-number formula
   used by its regulator equivalence is explicitly conditional.
7. m1 and m7 expose smaller interfaces without closing the bad-case count,
   primitive-existence or effective-analytic inputs. Square multiples must not
   be mistaken for squarefree/primitive cases.

## Replay limits and current normalization work

The coordinator reran m2's clean package: exit 0 in 93.16 s with 108 axiom lines,
all standard. It independently replayed the other seven submissions and checked
all clean outputs against `.ultramath/smx23gemu` source hashes. The dimensions,
nonzero root, box-bound and quaternion commutation premises were reviewed at
their declarations, not inferred from commit or report titles.

A subsequent attempted integration in `.scratch/transport-closure/` has **not**
passed compilation and is excluded from the preserved proof. Its failed helper
casts and residual constructions are retained only as debugging history in
`.scratch/transport-closure/PT2Complete-draft.lean`. Focused run `smx25u2fd`
was then started to independently check that normalization bridge. It is not a
finished result yet; no normalized PT2 transport is asserted here.

The root/Jacobi equality and `PintzCutoff.RootLower` remain valid independently
of these limitations. The new replay driver includes all preserved accepted
sources and the two already-separated build environments. No native and main
`A343099.Bad` declarations are merged, and no unconditional public declaration
is claimed.

## Post-acceptance wall-premise correction

A later independent review found an additional correspondence defect in the
separate first `PT5WallAdapter.WallEquation`: it tied the integer wall witness
to the modular root. `d=11,p=3,r=7` makes it false: `11k²+49=9c` with
`c≤4` requires `49≤36`. This was not established by the original clean-axiom
replay and is precisely why a valid implication does not by itself validate an
introduced premise.

The independent-rooted `WallZ` in m2's *own preserved `WallCore.lean`* already
has the correct source shape. The first adapter has now been changed to alias
that interface rather than inventing a root-tied version. This is not a
correction to m2's checked `WallCore` arithmetic; it is a rejection of the
separate incorrect adapter. `WallPremiseAudit.lean` proves the old
counterexample, supplies the independent witness `(b,k,c)=(5,1,4)` at
`d=11,p=3`, and is part of the expanded replay. The repaired wall consumer and
hybrid conditional target also compile. The erroneous sentence claiming
`p∤k` does not imply `k≠0` has been corrected in the documentation.

The external supplier remains uninspected, `LOneLower` remains open, and the
independent quaternion conditional target was never dependent on the defective
adapter. See `verification/reports/wall-premise-repair.md`.
