# Round-12 m5 report — constructive finite-roster SD bounds

## What was done

Direction `d2` (m5, constructive finite-roster SD proof with at least four
slopes).  This is an **alternative-SD-route** result only; it does not touch
or replace the exact legal-chain/Sat(h) source obligations of Lanes A–D.

Main artifacts:

- `THEOREM.md`: full self-contained proofs.
- `sd_constructions.py`, `sd_constructions.out`, `sd_constructions.err`:
  exact rational/symbolic construction, iteration, classification, barrier
  algebra, and controls (exit 0, empty stderr).
- `rosters.json`: exact rational roster lists and construction steps.
- `independent_check.py`, `independent_check.out`, `independent_check.err`:
  independent replay from `rosters.json` (exit 0, empty stderr).

## Exact results proved

1. **Dictionary.**  The finite-roster direction-unique
   $\mathrm{SD}(R,\beta)$ of Round-11 m6 is equivalent, with the same
   exponent and constant, to Tao's $\mathrm{SD}_\pi(R^*;-1)$ for
   $R^*=\{(1-t)/t:t\in R\}$ (via $E_G=\{(a+d,a)\}$ and fiber-section over
   $\pi_{-1}$).
2. **Dual-pair $7/4$ lemma (self-contained, constant 2).**  In Tao
   coordinates, if a finite roster contains $0,\infty$ and two distinct
   dual pairs $T_\sigma(a),T_\sigma(b)\in R^*$ for
   $T_\sigma(r)=r/(\sigma-r)$ ($T_\sigma(\sigma)=\infty$), then
   $|\pi_{-1}(E)|\le 2(\max_{r\in R^*}|\pi_r(E)|)^{7/4}$ for every finite
   $E\subset\mathbb Q^2$.  Proof: collision set $V$, parameter $\nu$, two
   dual maps, sequential popularity refinement, pair counting using
   two-slope uniqueness, then Cauchy--Schwarz.
3. **Explicit four-slope finite rosters at $7/4$.**  For any two-element
   $S\subset\mathbb Q\setminus\{0,1\}$ and $\sigma\ne0$, with
   $T_\sigma(t)=((\sigma+1)t-1)/(\sigma t)$,
   $R=\{0,1\}\cup S\cup T_\sigma(S)$ satisfies $\mathrm{SD}(R,7/4)$ with
   constant 2.  Explicit instances:
   $\{0,\frac13,\frac12,1\}$ (classical), $\{0,\frac12,1,2\}$ (new;
   cross-ratio orbit $\{3/2,2/3,-1/2,-2,3,1/3\}$),
   $\{0,\frac13,\frac37,1\}$, and the family
   $\{0,\frac1{a+1},\frac1{a+2},1\}$ for $a\in\mathbb Q\setminus\{-2,-1,0\}$.
4. **Classification of normalized four-slope dual-pair certificates.**
   For $\{0,\infty,C,D\}$ with $C,D\in\mathbb Q\setminus\{0,-1\}$,
   $C\ne D$, the certificate holds iff up to swap:
   $D-C=\pm1$, or $D^2-DC-C=0$ / $C^2-CD-D=0$, or $CD+C+D=0$.
   This also gives an explicit $7/4$ upper bound on the affine roster
   $\{0,1,2,4/3\}$ that m14's accepted four-slope obstruction lower-bounds
   by $1.67$ (bracketing that roster, not a cap proof).
5. **One-step roster-lifting theorem.**  If
   $S\subset\mathbb Q\setminus\{0,1\}$, $|S|=k\ge2$,
   $\mathrm{SD}(S,\beta)$ holds with constant $C_0$, then for every
   $\sigma\ne0$, $R=\{0,1\}\cup S\cup T_\sigma(S)$ satisfies
   $\mathrm{SD}(R,\,2-\frac1{2\beta})$ with constant
   $C_0^{1/(2\beta)}2^{(k/2)(1+1/\beta)}$.  Proof adapts the KT
   popularity refinement without imported constants; all details are in
   `THEOREM.md`.
6. **Explicit constructive iteration.**  From $S_1=\{0,\frac13,\frac12,1\}$
   and exact rational translations/duals $\sigma=1/2$, explicit rosters
   $S_1,\dots,S_5$ of sizes $4,8,17,35,71$ are constructed with exponents
   $7/4,12/7,41/24,70/41,239/140$, decreasing monotonically to
   $1+1/\sqrt2=1.70710678\ldots$ from above.  The exponents, not the
   finite constants, are the content; every constant is finite per roster.

## Relation to the Round-12 target and honest limits

All constructed exponents are $>5/3$ (indeed $1+1/\sqrt2>5/3$ because
$9>8$).  The Katz--Tao record satisfies $\alpha>67/40>5/3$ exactly
($p(67/40)=-37/64000<0$, $p(5/3)=-1/27<0$, $p'>0$ on $[5/3,2]$,
$p(2)=2>0$), so $\alpha-5/3>1/120>10^{-24000}$ and Davis's
$\beta_D=\alpha-10^{-24000}$ is also $>5/3$.  Therefore the alternative SD
route at the primary diagnostic still requires a genuinely new
finite-roster inequality with $\beta<5/3$ (which would improve the 2001
Katz--Tao record and, by Round-11 m6 Theorem A, exclude all $h=5/3$
P1/Sat adverse sequences).  This note does **not** prove such a bound, does
not prove the uniform joint cap, and does not construct an adverse
sequence.  It supplies a constructive, guarded, self-contained four-slope
and multi-slope upper-bound family and an exact barrier statement.

## Guard and control coverage

- All SD statements are graph-only cardinality inequalities; no entropy
  normalization, collision polarity, outer cap, moving height, legal
  middle support, full-J posterior, or genuine chain premise is asserted.
- Failed-premise controls: one-slope bush (no finite $\beta$); two-slope
  grid with $|G|=n^2$ and both projections $n$ (exact exponent $2$ sharp,
  every $\beta<2$ fails); outside-roster projection blow-up diagnostic
  showing why $T_\sigma(S)\subset R$ is used in the proof; the Round-11
  m7 $62/12$ finite graph's exact inequality $12^5>62^3$
  ($\log62/\log12<5/3$) as a three-slope lower control; seeded finite
  sanity checks of $|G|\le2M_R(G)^{7/4}$ on rational graphs for three
  explicit rosters.
- No other member's files, canonical sources, journals, or repositories
  were modified.  No Lean build, admission, release, normalization, or
  public submission was performed.  All outputs are in this directory.
