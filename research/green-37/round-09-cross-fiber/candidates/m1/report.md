# Report: exact two-walk cross-fiber collision law

## Outcome

No uniform below-cubic cap and no full-premise counterexample was obtained.
The bounded result is an exact probability-law theorem on two independent
genuine walks, together with a complete finite replay.

For $r\ne s$, output collisions split as
$C_r=\delta+\Gamma_r$, where $\delta$ is the full-walk diagonal and
$\Gamma_r$ contains only collisions with $U\ne U'$.  On each genuine output
fiber, the full-walk and $U$-posterior collision probabilities coincide and
equal $1-\Gamma_o/p_o^2$.  All same-$Y$ off-diagonal pairs have a complete,
disjoint partition by their unique finite meeting slope, same-$U$ meeting at
$s$, or no finite meeting.  This is the two-base/global mechanism: the
off-diagonal mass is invisible in a same-$U$ clone section, and no tensor
recursion is used.

A second exact coordinate probability law rules out a tempting
period-to-fresh-product shortcut.  At $h=5/3$ it satisfies all displayed
saturated scalar entropies, exact $U,V$ conditional independence, and
$X\perp D$, $X\perp Y$, but its period coset $T$ has
$I(A;D\mid T)=1$ bit $=1/6$.  It is a coordinate chain law, not an algebraic
pencil graph or full-premise counterexample.

The exact sufficient condition for the target is cross-$U$ domination
$\Gamma_o/p_o^2\ge1-M^{-R(h)+o(1)}$ on genuine output mass $1-o(1)$.  It gives
$w_r\ge R(h)+o(1)$, the joint cap, and the weighted legal-walk count through
the usual dyadic sandwich.  It is sufficient, not necessary.  The first
unproved implication is to derive this output-weighted domination from outer
caps, moving heights, and moving $q$-maximality, or to replace it by a direct
Shannon estimate.  The meeting partition records exactly the same-$U$,
no-finite-meeting, and out-of-roster residuals that such a proof must control.

At $h=5/3$, the artifact explicitly retains
$R=8/15$ versus old $1/2$, joint cap $37/15$ versus $5/2$, and sharpest
$K_r=1/30$ versus $0$.

## Artifacts and checks actually run

* `cross_fiber_collision.md`: self-contained theorem, recoveries, genuine
  posterior formulas, premise audit, exact remaining implication, and the
  complete period counterexample construction.
* `controls.py`: standard-library exact integer-weight replay.
* `controls.out`: successful recorded run; `controls.err` is empty.
* `period_counterexample.py`: exhaustive $2^{18}$ coordinate-law replay.
* `period_counterexample.out`: successful run;
  `period_counterexample.err` is empty.

The successful run checked all $46{,}656$ genuine walks and all $219{,}816$
ordered same-$Y$ pairs, with nonzero cross-$U$ masses at two bases
$r=1,t=-2$.  It also checked the conditional $U$-product law, all used
recoveries, per-output posterior identities, the global meeting partition,
and the genuine dyadic-$J$ sandwich.  The graph has one degree bin $(6,1)$;
no varying-degree or asymptotic coverage is claimed.  The separate period
script also passed all $262{,}144$ rows with exact integer multiplicities.

The first certificate is a probability law on one finite graph plus universal
algebra; the second is explicitly only a coordinate chain probability law.
Neither is an entropy-only assignment, and neither is an asymptotic
$\mathrm{Sat}(h)$ realization.  Outer caps, growing heights, and moving
$q$-maximality remain inputs to the named unproved implication.
