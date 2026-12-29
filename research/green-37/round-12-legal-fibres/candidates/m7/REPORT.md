# Round-12 m7 report: full-premise adversary/global falsification

## Primary bankable outcome: a new adverse-class exclusion

`FIXED_ATOM_TYPE_CLASS_EXCLUSION.md` proves a projection-injectivity theorem
on the original direction-unique rational graph population.

For every fixed-atom coordinatewise word-graph sequence, including arbitrary
symmetric restrictions, arbitrary varying multiplicities, type classes and
Cartesian powers, there is a fixed finite set of atom-collision slopes outside
which every projection is injective. Consequently no such sequence can satisfy
Davis P1 at $h>1$ with unbounded rational heights and boundedly many varying
exceptions. This is not the Round-11 bounded-factor product exclusion:
arbitrary multiplicity-scaled type classes are covered directly.

For the new m14 16-atom certificate, the exact collision roster has only 17
slopes. At $t=3,-1,1/2$, $|P_t(G)|=N$ on every multiplicity-scaled type class,
so those projections fail the outer cap. The certificate's four-slope SD
obstruction is unaffected; only its use as a full-P1 adverse construction is
excluded.

The varying-atom extension gives a necessary recurrence law: if
$|F_n|\le J$, every fixed $(J+1)$-element rational roster contains a slope that
is an atom-collision slope infinitely often. Otherwise all $J+1$ projections
are eventually injective and pigeonhole contradicts P1. Thus at most $J$
slopes can be nonrecurrent collision slopes. This is a precise new geometric
obligation for growing-atom constructions; recurrence is not asserted to be
sufficient.

The proof is self-contained and asymptotic through exact injectivity and
bounded-exception quantifiers, not through finite trends. It leaves all
non-coordinatewise graphs and growing-atom recurrent families open.

## Secondary scoped falsification

`M10_POLARITY_AUDIT.md` identifies the polarity error in m10's original D3:
D1's lower bound $z\ge z_0-\delta-\varepsilon$ is compatible with Round-05's
upper bound $z\le z_0-\delta$, and the premium bound $P\le\delta+\varepsilon$
does not exclude $P=\delta$. The exact scalar control
$x=1,z=22/15,K=0,Q^*=149/75$ has premium $1/30$ and joint entropy $37/15$.
It is a logical compatibility control only, not a graph or Sat realization.
m10 subsequently issued correction `f20` withdrawing the audited claims.

## Executed checks

From `.ultramath/smy8hzmhr/m7/`:

```bash
python3 -B audit_m10_polarity.py > audit_m10_polarity.out 2> audit_m10_polarity.err
python3 -B fixed_atom_type_class_exclusion.py > fixed_atom_type_class_exclusion.out 2> fixed_atom_type_class_exclusion.err
sha256sum -c SHA256SUMS
```

Both Python runs exited 0 with empty stderr. Final lines are respectively
`M10 D3 POLARITY COUNTERCONTROL PASS` and
`FIXED-ATOM P1 EXCLUSION CONTROLS PASS`. The fixed-atom script recomputes the
17 slopes exactly, checks atom-level injectivity, exhaustively checks a
60-word type class (with a noninjective negative control), and checks the
bounded-exception pigeonhole control. `SHA256SUMS` records artifact hashes.

## What was not proved or run

No uniform joint cap, full-$J$ counting inequality, full-premise adverse
sequence, quantitative near-kernel estimate, or Green-37 result is claimed.
No growing-atom construction was shown to satisfy P1, Sat($h$), fresh global
$q$-maximality, or the genuine-chain entropy target. No Lean build, canonical
edit, other-member edit, journal write, normalization, admission, release or
public submission was performed.
