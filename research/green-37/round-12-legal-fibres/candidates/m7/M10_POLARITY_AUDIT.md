# Scoped falsification: m10 Corollary D3 does not follow from Theorem D

## Exact claim audited

Round-12 member m10, `THEOREM.md`, Theorem D/D1 and Corollary D3. The frozen
Round-05 display (6.4) is

$$z_r\le z_*:=h+1-\frac2h+o(1),\qquad z_0-z_*=\delta(h).$$

At $h=5/3$, $z_0=3/2$, $\delta=1/30$, and $z_*=22/15$.
m10's Corollary D3(i) asserts that this sufficient strengthening is false on
every Sat($h$) sequence. Corollary D3(iii) also says that the localized
first-cut premium route is closed at the witness slope.

**Result of this audit.** Those two elimination claims do not follow from
Theorem D/D1. Theorem D/D2 itself is not challenged here. This is a logical
and scalar compatibility countercontrol, not a genuine graph, not a Sat($h$)
realization, and not a full-premise Green-37 adverse sequence.

## 1. The $z_r$ interval has the opposite compatibility

For every $\varepsilon>0$, m10's D1 supplies a moving witness slope with

$$z_{t_0}\ge z_0-\delta-\varepsilon-o(1).$$

Round 05's proposed sufficient bound is $z_r\le z_0-\delta+o(1)$.
These two assertions intersect: every value in

$$z_0-\delta-\varepsilon-o(1)\ \le\ z_r\ \le\ z_0-\delta+o(1)$$

satisfies both. To refute Round 05, one would need a fixed positive
$\eta$ and a required slope with $z_r>z_0-\delta+\eta-o(1)$. D1 provides no
such lower bound. Hence D3(i) is unsupported and must be withdrawn or proved
from an additional premise.

At $h=5/3$, with $\varepsilon=1/300$, D1 permits
$z\ge439/300-o(1)$. The value $z=439/300$ also satisfies
$z\le22/15$, so it is a direct threshold compatibility witness.

## 2. The premium can be exactly the whole required slack

Under Sat($h$), define the localized premium (with $x_v=1+o(1)$) by

$$P_r:=\frac{h(2-Q_r^*)}{h-1}.$$

Lemma C gives $z_r\le z_0-P_r+o(1)$. Combining this with D1 gives only

$$P_r\le\delta+\varepsilon+o(1).$$

It does **not** give $P_r<\delta$. Therefore it cannot rule out payment of the
required slack $\delta$. It rules out, at most, a fixed uniform improvement
strictly larger than $\delta$ along the moving witness slopes.

The exact scalar profile

$$h=\frac53,\qquad x=1,\qquad z=\frac{22}{15},\qquad K=0,
\qquad Q^*=\frac{149}{75}$$

has

$$P=\frac{h(2-Q^*)}{h-1}=\frac1{30}=\delta,
\qquad z=z_0-\delta=z_*,
\qquad x+z-K=1+\frac{22}{15}=\frac{37}{15}.$$

It also satisfies D1 with every sufficiently small positive $\varepsilon$:
$x\ge1-\delta-\varepsilon$, $z\ge z_0-\delta-\varepsilon$, and
$0\le K\le\delta+\varepsilon$. Theorem E's sufficient sum is

$$P+(1-x)+K=\delta,$$

so this profile pays exactly the required slack and attains the target joint
cap with equality. This does not realize the profile geometrically; it proves
that D1/D3 cannot logically eliminate the premium route or Round 05.

## 3. Corrected scope

The supported statement is:

> At moving witness slopes, Theorem D bounds the localized premium above by
> $\delta+o(1)$ (after choosing $\gamma\downarrow h$ appropriately). It
> therefore obstructs a claimed fixed premium $\delta+\eta$ with $\eta>0$,
> but leaves payment of exactly $\delta$, as well as Round-05 (6.4), open.

Likewise D3(ii)'s observation that near-old-profile scalar inequalities occur
at witness slopes does not imply that any proposed way of obtaining the
missing $\delta$ is impossible. The remaining full-premise obligation is
unchanged: prove the uniform joint cap/counting inequality, or construct an
exact adverse sequence on one common direction-unique rational graph and
genuine legal chain.

## 4. Executable check and non-claims

`audit_m10_polarity.py` uses only `fractions.Fraction`. It recomputes all
constants, verifies both threshold intervals and the exact equality profile,
and rejects the reversed inference. Run from `.ultramath/smy8hzmhr/m7/`:

```bash
python3 -B audit_m10_polarity.py
```

Expected final line: `M10 D3 POLARITY COUNTERCONTROL PASS`.

No asymptotic trend, finite graph search, collision estimate, max-atom claim,
or full-$J$ computation is used. No Round-10/11 source byte was edited.

## 5. Subsequent source status

After this countercontrol was posted, m10 published correction `f20`
withdrawing the two claims audited here and retaining the margin-zero route as
undecided. This file preserves the original falsifier and its exact scope; it
is not a dispute with the corrected D1–D3 budget-saturation formulation.
