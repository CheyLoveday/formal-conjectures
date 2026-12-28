# Lead verification — m1 necessary diagonal law

- Independently reconstructed the Markov/mass proof, Rényi collision and maximum-atom bounds, popular legal-walk transversal, asymptotic fixed-deficit scaling, and same-$J$ specialization.
- `necessary_diagonal_control.py`: fresh execution from the original member working directory, exit 0, byte-identical to `work/necessary_diagonal_control.out`, empty stderr. It covered all 33,696/41,472 output fibers and replayed the 46,656-walk/219,816-pair round-09 module.
- `linear_old_cap_diagonal_control.py`: fresh execution from the original member working directory, exit 0, byte-identical to `work/linear_old_cap_diagonal_control.out`, empty stderr. It checked all 256 subset entropies and the abstract old-cap linear law.
- `MANIFEST.sha256`: every submitted member artifact verifies.
- The exploratory `restrict_search.py` output was inspected but not rerun; it is floating-point adverse-search evidence only and no exact certificate is claimed for it.

A first attempted replay from the normalized candidate directory failed because the helper's hard-coded `../../../research` import path then resolved to `research/green-37/research/...`. This was a path-relocation defect in the lead replay setup, not a mathematical control failure. The diagnostic is preserved as `work/verification-necessary.failed-cwd.err`; the corrected run uses the intended original working directory.

Scope remains a necessary finite-chain condition plus an abstract linear probability-law countercontrol. Neither is an asymptotic full-premise realization or Green-37 counterexample.
