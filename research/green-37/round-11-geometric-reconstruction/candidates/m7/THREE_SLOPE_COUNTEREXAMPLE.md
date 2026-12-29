# Exact rational three-slope counterexamples: $62$ directions / three projections of size $12$, and $45$ / $10$

Member m7 (Flash 7), direction d8.  These are exact rational direction-unique
graphs in 1D line coordinates $(a,d)\in\mathbb Z\times\mathbb Z$ with
$P_t(a,d)=a+td$.  They refute the naive three-projection product inequality on
rational graphs and push the rational three-slope obstruction well above
$3/2$.  They are **not** full-premise Green-37 counterexamples: the outer caps
fail at slopes outside $\{0,1,2\}$, and there are no moving heights or fresh
global $q$-maximality.

## 1. Primary counterexample ($|G|=62$, $|P_0|=|P_1|=|P_2|=12$)

Take
$$\begin{aligned}
X&=\{9,23,25,57,59,67,69,79,83,113,127,129\},\\
Y&=\{35,40,57,62,63,64,65,69,70,86,87,92\},\\
Z&=\{1,11,13,45,47,55,57,61,71,105,115,117\}.
\end{aligned}$$
For every distinct **nonzero** difference $d=y-x$ arising from $x\in X$,
$y\in Y$ with $2y-x\in Z$, choose one witnessing pair and set the line
$(a,d)=(x,d)$.  This gives $|G|=62$ lines with pairwise distinct nonzero
directions and exactly
$$P_0(G)=X,\qquad P_1(G)=Y,\qquad P_2(G)=Z,\qquad
|P_0|=|P_1|=|P_2|=12.$$
Exact certificate: `three_slope_counterexample_M12.py`
(`three_slope_counterexample_M12.out`, empty `.err`).  Note: the raw pair set
for these $X,Y,Z$ has one additional zero difference $d=0$ at $(57,57,57)$
which is a forbidden zero direction; it is removed, leaving 62 lines and still
all three projection sets of size 12.  (Zero-direction removal was enforced
after first noticing it; no count including $d=0$ is claimed.)

Consequences:
* $\displaystyle\frac{|G|^2}{|P_0||P_1||P_2|}
  =\frac{62^2}{12^3}=\frac{961}{432}>1$ (ratio $2.2245\ldots$): the naive
  three-projection Loomis-Whitney product inequality fails on rational
  direction-unique graphs.
* For Cartesian powers $G^{\times n}\subset\mathbb Q^n\times\mathbb Q^n$
  (with $P_t(g_1,\ldots,g_n)=(P_tg_1,\ldots,P_tg_n)$), directions are
  distinct $n$-tuples and
  $$|G^{\times n}|=62^n,\qquad |P_t(G^{\times n})|=12^n\quad(t=0,1,2).$$
  Hence for every $C$ and every
  $$\beta<\frac{\log 62}{\log 12}=1.660881057804\ldots,$$
  $|G^{\times n}|>C(12^n)^\beta$ eventually.  Thus
  $\mathrm{SD}(\{0,1,2\},\beta)$ fails for every such $\beta$.  This strictly
  improves the m6/d5 f5 lower threshold $m/(m-1)=3/2$ for $m=3$ ($3/2$ is not
  tight for $R=\{0,1,2\}$).  It does not reach $5/3=1.6666\ldots$.
* Outer caps outside $\{0,1,2\}$ fail: exact sizes are
  $|P_3(G)|=61$, $|P_{-1}(G)|=61$, $|P_{1/2}(G)|=58$,
  $|P_{2/3}(G)|=59$.  Cartesian powers preserve these normalized failures, so
  this is not a full-premise counterexample.
* Diagnostic genuine-chain metrics for $s=1,u=v=2,r=0,c=-2$ (1748 walks):
  $h=1.660881$, $x_s=0.99104$, $x_u=x_v=0.99638$, $q=1.91679$,
  $y=1.86666$, $H(Z_r,W_r)/\log M=2.57272$, $w_r=0.42250$ (target cap at this
  $h$ is $2.45670$).  The scalar Sat equalities do not hold exactly; no
  asymptotic tuning is claimed.

## 2. Smaller valid counterexample ($|G|=45$, sizes $10$)

With
$X=\{16,20,24,26,38,42,44,48,66,70\}$,
$Y=\{33,35,44,46,47,49,51,58,60,63\}$,
$Z=\{22,28,46,50,54,68,72,76,78,100\}$,
the same construction gives $45$ lines, all three projections size $10$,
$|G|^2/\prod=2025/1000=81/40>1$, exponent
$\log45/\log10=1.653212513775\ldots$, and outside sizes
$|P_3|=|P_{-1}|=40$, $|P_{1/2}|=41$, $|P_{2/3}|=30$.
Certificate: `three_slope_counterexample.py`/`.out`.
Diagnostic chain at $s=0,u=v=1,r=2,c=1$ (1080 walks): $q=1.84868$,
$y=1.81298$, $x_s=0.99099$, $x_u=x_v=0.96440$,
$H(Z,W)/\log M=2.59021$, $w=0.41404$ (cap $2.44345$); not exact Sat.

## 3. Interpretation

* The affine-linear diagonalizable exclusion in `THEOREM.md` is sharp: an
  arbitrary nonlinear base map $v\mapsto a(v)$ on a rational direction-unique
  graph can beat the $3/2$ Shearer/Loomis-Whitney boundary already for three
  slopes, and even rationally in one dimension.
* Therefore any proof of the Green-37 cap must use more than the three base
  slopes $\{s,u,v\}$ (or their scalar entropies): the full moving-height outer
  roster/global $q$-maximality and genuine legal support must enter.  Conversely
  the product/power constructions here only satisfy three-slope caps, not the
  full Sat(h) roster, and are explicitly not presented as Green-37
  counterexamples.

## 4. Files

`three_slope_counterexample_M12.py/.out/.err`,
`three_slope_counterexample.py/.out/.err`, `int_candidate_M10.json`,
and bounded search scripts `int_search*.py` (the certificates themselves are
deterministic exact integer arithmetic; search randomness is not relied upon).
