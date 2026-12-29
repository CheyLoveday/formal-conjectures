# Round 12 — mathematical frontier

## Status

Green 37 is **open**. No accepted result proves the uniform joint cap, the equivalent
counting bound, a fixed positive share of the missing $1/30$, or an exact full-premise
adverse sequence. No result performs Davis-to-Green–Ruzsa transport or proves fixed-$k$
lower exponents tending to $1$.

The accepted work is a collection of exact identities, rigorous regime exclusions, finite
obstructions and sharper reconstructions. It changes where a proof must apply; it does not
close the inequality.

## What changed

1. **The degree-dispersed escape is removed.** Under saturation, projection degrees at
   $s,u,v$ concentrate at $M^{h-1+o(1)}$ in probability and in logarithmic $L^1$ norm.
   Noncentral dyadic strata carry vanishing walk mass and negligible normalized
   log-fibre contribution (m1).
2. **The minimum-bin sufficient route is too strong.** A $Q=105$ exact control satisfies
   the reverse-entropy target while violating the minimum-bin obligation. The correct
   localization is the central-window, sampled-bin count (CW), not MB (m1).
3. **A graph-geometric capacity bound is now available.** For $m\ge2$ capped slopes and
   $N\ge2M$, $mN\le512M^2$, order-sharp on sheared grids before adding chain premises.
   At $h=5/3$ this improves the moving-roster and height exponents to $1/3$ and $1/6$
   (m6). It is not itself an entropy cap.
4. **The near-kernel alternative is quantitative.** The exact spectral bound proves the
   joint cap when $\widetilde\Lambda_r\ge\delta(h)/I_{\min}(h)+\varepsilon$; at $h=5/3$
   the threshold is $1/4$. Any adverse sequence must instead satisfy
   $$\sigma_+(r)^2\mathcal Q_r<\frac1{10}+o(1),\qquad
   I(U;W_r)>\frac2{15}\log M+o(\log M)$$
   in the m2 normalization (m2).
5. **Middle-degree irregularity cannot be dismissed abstractly.** Every simple bipartite
   graph occurs as a middle-degree incidence graph. A genuine rational product family has
   $\Theta(\log N)$ full-$J$ loss, exceeding $1/30$ in the normalized limit, but it has
   effective height $1$ and fails outer caps (m3). Thus outer premises are indispensable.
6. **Several algebraic and finite-atom routes are excluded or bounded.** Algebraic curve
   and interpolation degrees are at least $M^{h-1-o(1)}$ under outer caps (m4); fixed-atom
   coordinatewise/type-class families fail P1 at $h>1$ (m7); constructive SD iteration
   approaches $1+1/\sqrt2$ from above (m5); and the m14 four-slope roster has
   $1.67\le\beta\le1.75$ (m5, m14).
7. **Exact fibre decompositions are available, but none is the missing inequality.**
   Diagonal outputs reduce to the outer pencil (m13); the $Y$-fibre has an exact slope
   partition whose corrected spread term is $o(\log M)$ on admissible ranges (m9); and
   legal fibres are intersections of two pencil subsets with explicit posterior masses
   (m11).
8. **Small modifications cannot move exponents, but macroscopic descent remains open.**
   The accepted m11 TV and regular-restriction lemmas do not prove the claimed rigid-profile
   $\Theta(M^{4/3})$ per-line asymptotic or a forced $\Theta(N)$ deletion. Posterior
   reweighting must be included; V1/V2 remains an open programme.

## First remaining obligations, ranked

### 1. Central-window legal-middle count

On the exact source, with both middle-degree bins and genuine posterior weights, prove for
every fixed $\varepsilon>0$
$$\mathbb E_\xi\!\left[\mathbf 1_{\{J(\xi)\in\mathcal W_\varepsilon(M)\}}
\log L_{O_r,J(\xi)}\right]
\ge R(h)\log M-o(\log M).$$
This is the strongest direct localization supplied by Round 12. It must use moving heights,
outer caps and fresh global $q$-maximality, not just support cardinality or an unweighted
collision budget. See [m1](candidates/m1/THEOREM.md).

### 2. Exclude the residual small non-kernel defect

Within the central-window regime, rule out
$$\sigma_+(r)^2\mathcal Q_r<\frac1{10}+o(1),\qquad
I(U;W_r)>\frac2{15}\log M+o(\log M)$$
at $h=5/3$, or construct a full-premise sequence realizing it. The proof must use legal
rational geometry; exact $K_r=0$ rigidity alone is insufficient, as m15's countercontrol
shows.

### 3. High-defect, high-degree, growing-atom rational geometry

The surviving source has divergent normalized projection defect, algebraic/interpolation
degree at least $M^{h-1-o(1)}$, and no fixed-atom reduction. Combine the m6 incidence
capacity and m4 degree lower bounds with genuine legal-chain information to prove a cap or
exclude this regime. Sheared grids and finite three-slope records fail later premises and
do not settle it.

### 4. A different finite-roster SD certificate

Find a finite rational roster with $\beta<5/3$ for the primary diagnostic, then
$\beta<3/2$, and ultimately $\beta_j\downarrow1$ with growing rosters. Repeating m5's
iteration only approaches $1+1/\sqrt2>5/3$; m14 supplies a lower obstruction, not an upper
certificate.

### 5. Optional variational route

A restriction argument must handle posterior reweighting as well as support deletion,
prove every claimed degree-product moment from the actual premises, and then produce a
strict descent or rule out the pinned regime. The unmodified m11 V1/V2 statement is not an
accepted shortcut.

## Adverse-construction requirements

A counterexample must use one common rational direction-unique sequence and simultaneously
verify unbounded moving-height outer caps with bounded exceptions, the genuine maximizing
sampled chain, every $\mathrm{Sat}(h)$ scalar constraint, legal middle support, full-$J$
weights and the rigid old-cap profile. It must survive the degree-concentration, spectral,
incidence, algebraic-degree and fixed-atom exclusions. All current constructions fail at
least one of these premises.
