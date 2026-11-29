# Root-density completion report

- **Status:** proved for every squarefree `d` with `d % 8 = 3`, every `X`.
- **Exact declaration:**
  `A343099.Recover.roots_card_eq_partialCoeff (d X : ℕ) (hsf : Squarefree d)
   (hd : d % 8 = 3) :
   ((A343099.RootDensity.roots d X).card : ℤ) =
     A343099.FiniteConvolution.partialCoeff
       (A343099.JacobiCharacter.chi d) X`.
- **Actual consumer:** `A343099.PintzCutoff.RootLower`, derived in
  `RootLowerBridge.lean` by instantiating `X := d^4`.
- **Axioms:** `propext`, `Classical.choice`, `Quot.sound` only, on both
  independently checked theorems.
- **Replay:** the coordinator rebuilt `RhoBasic → RhoPrime → RhoPow → Count →
  Main` in 13.18 s and separately compiled the `PintzJoin` consumer bridge.
- **Provenance:** new reconstruction. The supplied historical archive URL
  returned 404, so no literal archived proof was replayed.

Files are under `verification/root-equality/`. This is a completed supplier;
it is not evidence that the larger A343099 conjecture has been proved.
