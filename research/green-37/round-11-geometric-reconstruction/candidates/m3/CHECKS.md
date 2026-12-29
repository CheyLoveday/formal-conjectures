# Executed checks, outputs, and preserved failures

All commands were run from `.ultramath/smy7zdvbv/m3/` (the member directory).
The files under `work/` are self-contained Python 3 scripts; they use only the
standard library and sympy (for `locus_symbolic.py`), no network, no Lean.

## Commands and results

1. `python3 work/locus_symbolic.py` -> `work/locus_symbolic.out`
   * exit 0, empty stderr; final line `ALL SYMBOLIC CHECKS PASSED`.
   * verifies `P_t`, direction-uniqueness inverse `l=2(am+bn-d3)`, generic
     inverse with denominators `t(t-1)(t-2)`, special-slope formulas at
     $t=0,1,2$, the four collision relations (A3), and rank $2$ of the
     difference-coefficient matrix.

2. `python3 work/box_projection_formulas.py` -> `work/box_projection_formulas.out`
   * exit 0, empty stderr; final line
     `ALL BOX PROJECTION FORMULA CHECKS PASSED`.
   * exact cardinalities of balanced boxes $H=L^2$ for $L=2,\dots,6$ verify
     $(L^2+1)(L+1)^2$, $(L+1)^2(3L^2+1)$, $(L+1)^4$ for $|P_0|,|P_1|,|P_2|$,
     and generic injectivity $|P_t|=N$ for $t=-1,3,1/2,5/2,1/3,4/3$; rectangular
     box bounds checked on sampled $(H,L)$ including equality when $H\ge2L$.

3. `python3 work/rational_box_checks.py > work/rational_box_entropy.out 2> work/rational_box_entropy.err`
   * exit 0; stderr file size 0; ~20 s wall.
   * exact integer-key cardinalities for the raw $p$-boxes and balanced boxes;
     exact enumeration of the genuine sampled chain at $s=0,v=1,u=1,r=2,c=1$
     for $(L,H)=(2,2),(3,3),(2,4),(3,9),(4,16)$, including the exact recovery
     check $H(U,O_r)=H(A,B,C)$ and $H(Z,W)=H(O_r)$ (support dictionaries
     identical; numerical discrepancies $\le3.1\cdot10^{-10}$ are floating
     summation only). Entropy numbers are diagnostic floats, not exact
     certificates.

4. `python3 work/collision_rigidity_checks.py > work/collision_rigidity_checks.out`
   * exit 0, empty stderr; final line `ALL CONTROL GROUPS PASSED`.
   * genuine rational graphs and walks; verifies (A1)-(A4), (B1), (C1),
     distinctness $U,A,B,C,D$ on colliding pairs, the exact collision
     budget identity (D1) and the logarithmic deficit budget (D4)
     $\sum_t(N/|P_t|-1)\le N-1$, $B(G)\le N-1$ on $N=14$ (twice), $N=5$
     and $N=30$ graphs, and the two-slope interpolation determinants
     (E1)-(E3) on pairs $(r,t)=(5/2,7/3)$, $(2,3)$ and $(7/3,-1/2)$.

5. `python3 work/linear_pencil_check.py > work/linear_pencil_check.out`
   * exit 0, empty stderr; final line `ALL LINEAR-PENCIL CHECKS PASSED`.
   * rank-3 and rank-2 symbolic pencils: verifies the minor determinant has
     degree at most r, finds rational exceptional roots (with true rank drops
     at constructed slopes), and checks injectivity on a box at all other
     tested rational slopes.

## Hashes (sha256)

Hashes are printed by the command below (recompute to verify):
```
sha256sum work/locus_symbolic.py work/locus_symbolic.out \
  work/box_projection_formulas.py work/box_projection_formulas.out \
  work/rational_box_checks.py work/rational_box_entropy.out \
  work/rational_box_entropy.err \
  work/collision_rigidity_checks.py work/collision_rigidity_checks.out \
  work/collision_rigidity_checks.first_failure.txt \
  work/linear_pencil_check.py work/linear_pencil_check.out \
  rational_lift_obstruction.md collision_fiber_rigidity.md CHECKS.md
```
(see `work/SHA256SUMS` in this directory for the actual values).

## Preserved failures

* `work/collision_rigidity_checks.first_failure.txt`: the first version of the
  collision control wrongly asserted $q_\eta\mid(D-D')$ on posterior fibers.
  It failed at the genuine collision with $q_\eta=3$, $D-D'=16$, while
  $p_\eta=8\mid16$. This is a genuine correction: Theorem C (C1) now states
  $q_\eta\mid\Delta d_A$ and $|p_\eta|\mid\Delta d_C$. No mathematical text
  retains the wrong divisibility claim.
* An initial draft of `work/rational_box_checks.py` had a tuple-length coding
  error (3-coordinate $X$ key added to a 5-coordinate $D$ key, `IndexError`);
  this was a script bug only, was fixed by using full 5-vectors, and the final
  run exited 0 with empty stderr. It is not a mathematical failure.
* Earlier exploratory random small graphs for the rational-slope control did
  not contain any $r=5/2,c=3/4$ output collisions (`0` colliding pairs); the
  final control graphs were constructed to contain exact collisions
  ($A=(0,20),A'=(15,14)$ with $P_{5/2}=50$, etc.). The zero-collision search
  was only a search, not a test of any claim.

## Checks not run

* No Lean formalization or build.
* No asymptotic exhaustive search beyond $L=4$ in the chain entropy
  enumeration (projection cardinalities were checked up to $L=6$).
* No verification of general non-algebraic rational adversariness (open).
* No Round-11 global $q$-maximality check (not used by this artifact).
