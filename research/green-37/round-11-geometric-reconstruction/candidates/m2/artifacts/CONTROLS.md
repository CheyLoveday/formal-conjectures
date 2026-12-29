# Executed controls for the dyadic/adverse-fibre reconstruction

Member m2 (`smy7zdvbv`, direction `d6`).  One executable:

```bash
python3 work/dyadic_controls.py > work/dyadic_controls.out 2> work/dyadic_controls.err
```

Exit status `0`; `work/dyadic_controls.err` is empty (SHA-256
`e3b0c442...b855`).  Runtime about 40 s.  Script SHA-256
`e6cbb319ea94406db04412dc570595df4ffef11f71e49b290a0fa0cde2837072`,
output SHA-256 `95056493935fbe487c4dc03241a747f3e5e599f38d158e688eb56e3b414465eb`.

## What is exact and what is certified

* Lines, projections, directions, fibre degrees, all legal walks, output
  groups, walk masses $1/(N d_s d_v)$, output masses, posterior weights,
  collisions, max atoms, bin counts $L_{o,j}$, $T_r$, $T_r^{(J)}$,
  $\mathbb E[1/L_{O,J}]$, $\mathbb E[C_{O_r}]$, $N_o$, $\Theta_o$ and the
  brackets of Lemma 2.1/3.1/4.2 are computed in exact
  `fractions.Fraction`/integer arithmetic.  Every walk is inspected
  individually (no sampling).
* Entropies $H(U\mid O_r)$, $\mathbb E\log_2 L_{O,J}$, $H(J)$, and every
  exponent comparison ($\log_2T_r$, $\log_2\mathbb E C$, $h$, $R(h)$,
  $w_r/\log_2M$ versus $R(h)$, $T_r$ versus $M^{-R(h)}$) are enclosed in
  **rigorous rational intervals**.  Each $\log_2$ bound is obtained from the
  exact atanh series with a certified geometric remainder
  ($\log_2 x=m+\ln y/\ln2$, $y\in[1,2)$, $z=(y-1)/(y+1)\in[0,1/3]$,
  $|\text{remainder}|\le z^{2s+1}/((2s+1)(1-z^2))$).  No floating-point
  number decides an inequality.  In the printed output the intervals happen
  to be displayed to 12 significant digits.

## Complete finite domains

1. **216-line rational graph** (the round-09/10 `46656`-walk law):
   $G=\{((u\bmod3,0),(-u,4^j)):u<6,\ j<36\}$, $s=0,v=1,u=2,c=2$,
   $r\in\{1,-2\}$.  All $216$ lines and all $46{,}656$ genuine walks at each
   base are enumerated.  Degrees are constant ($72$, $3$), so there is one
   dyadic bin pair and weights are uniform.  All recoveries and
   $(U,O),(D,O)$ injectivities are checked on every walk.
2. **Q=105 squares rational graph**: $G=\{(d^2\bmod105,d):1\le d\le104\}$,
   $s=0,v=1,u=2,c=1$, $r\in\{3,4,-1\}$.  All $104$ lines and all $1{,}970$
   genuine walks at each base are enumerated.  Projection sizes are
   $|P_0|=23,|P_1|=42,|P_2|=57,|P_3|=67,|P_4|=71,|P_{-1}|=42$.  Multi-bin
   outputs occur (140, 75, 80 outputs respectively; up to 3 bin pairs).
   Single-output dyadic entropy excess $H_o-\log_2(1/a_o)$ (certified
   intervals): at $r=3$ max $[0.811346590776,0.811346591426]$ bits; at $r=4$
   max $[0.595765160543,0.595765161541]$ bits; at $r=-1$ max
   $[0.666691573237,0.666691574519]$ bits.  These are exact instances of the
   dyadic spread $S_o+R_o$ of Lemma 2.1(3).
3. **Union graph**: the 216-line graph embedded in $z=0$ of $\mathbb Q^3$
   plus a 216-line $s$-bush $((0,0,1),(0,D,0))$ in $z=1$ with $D$ ranging
   over 216 positive integers avoiding $\{1,4,16,64\}$.  $N=432$, all
   $93{,}312$ genuine walks enumerated at $s=0,v=1,u=2,r=1,c=2$.  Directions,
   projection values in the two blocks and output supports are disjoint;
   $T_r=31/36$, $H(U\mid O_r)=5/18$ bits, so $T_r>2^{-H}$ strictly.
4. **Nonlinear finite-field family, $p=3$**: all $p^5=243$ lines and all
   $p^9=19{,}683$ genuine walks at $s=0,u=v=1,r=2,c=1$ enumerated over
   $\mathbb F_3$.  Every output has exactly $3$ legal walks, all degrees
   $9$, one bin pair, $T_r=T_r^{(J)}=\mathbb E[1/L]=\mathbb E C=1/3$,
   $H(U\mid O_r)=\log_2 3$ bits (normalized $1/3$).  This is a finite-field
   control only; the $P_2$ outer cap fails and no rational lift is asserted.
5. **Certified strictness certificate** on the Q=105 chain at $r=4$ with the
   finite roster $\{0,1,2,4\}$, $M=71$, $h=\log_{71}104$:
   - $w_r/\log_2M \ge 0.0185429967095$, $R(h)\le0.0147193256155$;
   - $\log_2T_r\ge-0.0702159374651 > -0.0905201303048\ge -R(h)\log_2M$;
   - $\log_2\mathbb E C\ge-0.0809462886608 > -0.0905201303048$;
   - $\mathbb E[1/N_{O_r}]$ lies in $[T_r,4T_r)$, so it also exceeds
     $M^{-R(h)}$.
   Thus $w_r\ge R(h)\log_2M$ while both $T_r$ and $\mathbb E C$ exceed
   $M^{-R(h)}$.  This graph is not a $\mathrm{Sat}(h)$ realization (it has
   $x_s,x_u,x_v<1$ and fails the full joint inequality) and is not presented
   as a Green-37 counterexample.

## Checks that must hold and did hold

For every enumerated chain:
* direction uniqueness; $P_s(A)=P_s(B)$, $P_v(B)=P_v(C)$; every displayed
  recovery $(U,Z_r)\mapsto A$, $(U,W_r)\mapsto(B,C)$,
  $X=\alpha_rZ_r+\beta_rU$, $Y=\alpha_rZ_r+\beta_rW_r$,
  $(W_r,Y)\mapsto Z_r$, and the mandatory second-base recovery
  $(S,Y)\mapsto T$ (tested at $t=3$ for the 216 and union graphs, $t=5$ for
  Q=105); injectivity of $(U,O_r)$ and $(D,O_r)$ on walks.
* total mass $\sum_\xi1/(d_sd_v)=N$.
* exact brackets $1/(4N_o)<a_o\le1/N_o$, $\frac14<N_o\le L_o$,
  $a_o^2\le C_o\le a_o$, $T_r\le T_r^{(J)}$,
  $T_r^2\le\mathbb E C\le T_r$,
  $\frac14\mathbb E[1/L_{O,J}]\le T_r^{(J)}\le4\mathbb E[1/L_{O,J}]$.
* the exact dyadic sandwich (Round-6) with certified log intervals:
  $\mathbb E\log L_{O,J}-2\le H(U\mid O_r)$ and
  $H(U\mid O_r)\le\mathbb E\log L_{O,J}+H(J)$.
* $h=5/3$ arithmetic: $R=8/15$, $37/15$ vs $5/2$, gap $1/30$.

## Deliberately not run / not claimed

No asymptotic graph sequence, moving-height or global-$q$ computation, Lean
build, repository test suite, or full-premise counterexample.  No file
outside `.ultramath/smy7zdvbv/m2/` was modified.  The finite-field $p=3$
check is labelled as finite-field, not rational.
