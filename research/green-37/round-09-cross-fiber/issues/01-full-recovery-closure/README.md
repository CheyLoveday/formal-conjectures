# R9-M4/M5-01 — missing $(W,Y)\to Z$ recovery

## Original defect

The accepted two-base table and its variational extension omitted both $(W,Y)\to Z$ and $(S,Y)\to T$. They assigned $30H(WY)=70\ne75=30H(ZWY)$ and $30H(YS)=70\ne75=30H(TYS)$, contradicting both deterministic recoveries. The original tables are invalid under the full recovery premise. The lead's first acceptance, and the first partial repair covering only $(W,Y)\to Z$, are superseded by this erratum.

## Repair and verification

The reclosed scripts add both

$$W,Y\mapsto Z,\qquad S,Y\mapsto T.$$

The entries `YW`, `VYW`, `YWE`, `YS`, `VYS` and `YSE` become nonclosed and are removed. The retained 51 closed classes preserve the old-cap values, both $K_r=K_t=0$, the two-base joint entropy, and the variational segment with its exact maximal step. Tangent increments retain their original labels, which are not interchangeable with the newly recovered coordinates.

Lead verification performed before writing this record:

- m4 restored-closure replay: all 209,843 encoded rows passed, and the substantive output is byte-identical to the original scoped output.
- m5 restored-closure replay: all 419,686 endpoint rows passed, with the maximal-step control intact and byte-identical output.

The original tables remain preserved. The scoped two-base and variational obstructions are accepted only in their reclosed forms. A naive one-value patch $H(WY)=70\mapsto75$ was separately tested and rejected by a Shannon CMI assertion. A second partial repair that restored only $(W,Y)\to Z$ left the $(S,Y)\to T$ determinacy violation in place. The full pair repair is therefore required, not a cosmetic value edit. These remain entropy assignments, not graph realizations, genuine legal posteriors or Green-37 counterexamples.
