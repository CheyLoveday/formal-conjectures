# R8-M2-02 — missing $(W,Y)\to Z$ recovery

## Original defect

The original m2 entropy certificate omitted the genuine recovery $(W,Y)\to Z$. It assigned $6H(WY)=13$ but $6H(ZWY)=15$, contradicting the deterministic recovery $(Z,W,Y)\leftrightarrow(W,Y)$. The original table is therefore invalid under the requested every-recovery-map premise, despite passing the checks encoded in the old script. The lead's original acceptance did not detect this omission and is superseded by this erratum.

## Repair and verification

The corrected closure includes

$$W,Y\mapsto Z.$$

This closes $YW$ into $ZYW$, so the old `YW` and `VYW` entries are no longer closed classes and are removed. `candidates/m2/certificate_reclosed.py` preserves all other table values and the old-cap residuals $K=0$, $b=5/6$, $w=1/2$, while restoring the deterministic map.

The complete legacy replay was run by the lead against that corrected script, covering all 2,822,086 checks in 282.135 seconds with empty stderr. All substantive output lines match the original scoped output; only elapsed time differs. The original artifact and output are preserved for chronology; the repair does not convert the entropy assignment into a probability law, graph sequence or full-premise counterexample.

## Corrected acceptance scope

The scoped entropy-polytope obstruction is accepted only after this closure repair. Do not use the original `certificate.py` as evidence of full recovery. The repaired table still does not establish a probability law, growing-height/global-$q$ realization, legal-support stratum or Green-37 conclusion.
