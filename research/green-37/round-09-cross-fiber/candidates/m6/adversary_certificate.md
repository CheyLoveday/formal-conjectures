# Exact nonlinear three-slope graph certificate and adversary residual

## Outcome

I did **not** prove the uniform joint cap and did **not** construct a
full-premise counterexample.  The result is a bounded negative certificate of
the kind allowed by item 3 of the round statement, with a precisely bounded
finite domain:

* an explicit graph of $1024$ lines in $(\mathbb F_5)^6$, not just an entropy
  assignment;
* exactly $64$ values at each of three projections, hence
  $|G|=1024=64^{5/3}$;
* unique directions and every required recovery map;
* the genuine sampled three-line probability law, with exact rational masses;
* all $12$ available chain orientations and all four nonzero coefficients in
  $\mathbb F_5$;
* exact conditional-independence checks and two explicitly exported posterior
  laws on distinct $Y$-fibers.

Every orientation fails $\mathrm{Sat}(5/3)$, for two independent reasons:
$q<2$ and $y>h$.  Consequently this nonlinear multi-fiber family supplies no
counterexample.  Growing heights, the global moving-$q$ supremum, and the
weighted $J$-stratification are outside this certificate.  No same-base clone
or tensor argument is used.

## 1. Graph and parameters

`graph.json` contains $1024$ triples $(x,y,z)$ of integer six-vectors with
$x+y+z=0$.  Reduce coordinates modulo $5$ and associate to a triple the line
with intercept $x$ and direction $y-x$.  Thus $P_t(x,y)=(1-t)x+ty$.  The three
parameters are

$$t\in S=\{0,1/2,1\}\subset\mathbb F_5,$$

where $1/2=3\pmod5$.  The controls verify directly that

$$|P_0(G)|=|P_{1/2}(G)|=|P_1(G)|=64,\qquad |d(G)|=1024.$$

The small projection at $1/2$ is visible from $2P_{1/2}=x+y=-z$, but all
statements, including direction uniqueness, are checked after reduction modulo
$5$.  The exact zero-sum provenance is only a compact way to encode the graph;
no external parity-separation theorem is assumed.

Write $M=64$ and normalize entropies by $\log M=6\log2$.  Then

$$H(A)=H(B)=H(C)=\frac{\log1024}{\log64}=\frac53.$$

For every ordered $s,v\in S$ with $s\ne v$, sample $B$ uniformly.  Given $B$,
choose $A$ and $C$ independently and uniformly in the $P_s(B)$- and
$P_v(B)$-fibers.  For $u\in S\setminus\{s\}$, let $r$ be the remaining member
of $S\setminus\{s,u\}$.  There are $12$ such triples $(s,u,v)$.  For each
$c\in\{1,2,3,4\}=\mathbb F_5^\times$, define

$$X=P_u(A),\quad D=d(C),\quad Y=X+cD,\quad Z=P_r(A),$$
$$W=P_s(B)+\lambda D,\qquad
\lambda=c\frac{r-s}{r-u}\in\mathbb F_5^\times.$$

This is the actual chain law, not a capped entropy relaxation.  The main sweep
covers $3,979,656$ genuine chain tuples and $15,918,624$ coefficient-specific
outputs.

## 2. Exact recoveries and posterior checks

The controls check, on every sampled output:

1. $D\leftrightarrow C$ by direction uniqueness;
2. $(A,Y)\mapsto(A,B,C)$: recover $D=(Y-P_u(A))/c$, then $C$, then $B$ from
   $(P_s(A),P_v(C))$;
3. $(Z,X)\mapsto A$ and $(U,Z)\mapsto A$, where $U=P_s(A)=P_s(B)$;
4. $(Z,Y)\leftrightarrow(Z,W)$ using
   $$Y=\frac{u-s}{r-s}Z+\frac{r-u}{r-s}W;$$
5. $(U,W)\mapsto(B,C)$: recover $D=(W-U)/\lambda$, then $C$, then $B$ from
   $(U,P_v(C))$.

They also verify the exact factorizations

$$A\perp D\mid U,\qquad Z\perp W\mid U.$$

The first is the round-08 $U$-fiber product law; the second follows from it.
The checks compare rational products of probabilities, not numerical entropy
identities.

`posteriors.json` exports two genuine normalized laws of $U\mid Z,Y$ on two
distinct $Y$-values.  Both have two-point support.  Their respective posterior
probabilities and collision probabilities are

$$\left(\frac{77}{162},\frac{85}{162}\right),\qquad
\mathcal C=\frac{6577}{13122},$$
$$\left(\frac{110}{229},\frac{119}{229}\right),\qquad
\mathcal C=\frac{26261}{52441}.$$

These are the actual sampled-walk posteriors obtained by summing the chain
masses, with $(U,Z)$ recovering $A$.  They demonstrate that the certificate is
genuinely multi-base; no posterior-collision upper bound or entropy gain is
claimed.

## 3. Rigorous entropy intervals and saturation residuals

Every output law is accumulated with `fractions.Fraction`.  Natural logarithms
are bounded by the atanh series after removing powers of two.  Every logarithm
and every entropy summand is rounded outward at integer scale $10^{18}$;
exported endpoints are rounded outward again at $10^{-12}$.  Thus the verdicts
below use conservative rational bounds, not optimizer values or floating-point
entropy comparisons.  Midpoints below are only readable diagnostics; full
endpoints are in `certificate.json`.

Across all $12$ orientations,

$$\boxed{\ q\le \frac{479702413947}{250000000000}
=1.918809655788<2.\ }$$

Hence the common signed upper residual is

$$\max q-2\le-\frac{20297586053}{250000000000}
\approx-0.081190344212.$$

Independently, across all $12\times4=48$ sampled $Y$-laws,

$$\boxed{\ y\ge\frac{1881181721243}{1000000000000}
=1.881181721243>\frac53,\ }$$

with

$$\min y-\frac53\ge\frac{643545163729}{3000000000000}
\approx0.214515054576>0.$$

Thus no orientation/coefficient in the encoded domain has either $q=2$ or
$y=5/3$.  The $q$-maximizing orientation is
$(s,u,v,r)=(0,1,1/2,1/2)$.  Its full profiles are:

| $c$ | $y$ | $x_r$ | $z_r$ | $H(Z,W)$ | $w$ | $K$ |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 2.009078755 | 0.981750175 | 1.917409547 | 2.769036037 | 0.261850110 | 0.130123685 |
| 2 | 2.247210355 | 0.981750175 | 2.081278944 | 2.884794357 | 0.146091790 | 0.178234762 |
| 3 | 2.246998625 | 0.981750175 | 2.074232661 | 2.881576358 | 0.149309789 | 0.174406479 |
| 4 | 2.008941034 | 0.981750175 | 1.915532520 | 2.768857439 | 0.262028708 | 0.128425257 |

For comparison, the required values at $h=5/3$ are exactly

$$\frac{37}{15}=2.466666\ldots<\frac52,\qquad
\frac8{15}=0.533333\ldots>\frac12,\qquad K\ge\frac1{30}.$$

All four displayed joint entropies exceed even the old $5/2$ cap, and all four
$w$ values lie below the old $1/2$ value.  Their positive $K$ values do not
repair anything: this graph does not satisfy the saturation premises in the
first place.  Exact intervals for $b_r$ and $a_y$ are also included in the
JSON artifact.

## 4. Premise boundary and exact remaining residual

| Obligation | Status here |
|---|---|
| Outer projection caps | Exact support cap $64$ at all three fixed parameters |
| Moving-height uniformity | **Not modeled**; no sequence or uniformity claim |
| Moving $q$-maximality | Exhausted over all $12$ fixed available orientations; **not** the global growing-height supremum |
| Conditional independence | Exact rational factorization checks for $A\perp D\mid U$ and $Z\perp W\mid U$; $A\perp C\mid B$ holds by the sampling rule |
| Direction uniqueness | Exactly $1024$ distinct directions |
| Recovery maps | All five groups above checked on every sampled output |
| Genuine sampled-walk posterior | Exact rational output masses; two distinct-base laws exported |
| $J$ bins / weighted legal-walk count | **Not modeled**; no degree-stratification or counting claim |
| Probability/graph realization | Both: an explicit graph and its genuine probability law |
| Full-premise counterexample | **No**: $q<2$ and $y>h$ throughout the encoded domain |

The first unresolved global implication remains:

> For an extremal growing-height sequence satisfying $\mathrm{Sat}(h)$, prove
> that cross-fiber structure forces $H(Z_r,W_r)\le h+(2h-2)/h+o(1)$, or
> construct such a sequence with a fixed positive violation.

More specifically for this adversary route, one would need a sequence of
nonlinear multi-fiber graphs retaining the three-projection caps while taking
$q\to2$ and $y\to h$, and then realize a fixed joint-cap defect.  This finite
certificate supplies neither the sequence nor a general nonexistence theorem.
It rules out only the completely encoded graph/orientation/coefficient domain.

## 5. Replay

Run from this member directory:

```bash
python3 controls.py > controls.out 2>&1
```

The completed run exited zero after approximately 220 seconds and ends with
`ALL EXACT GRAPH, RECOVERY, PROBABILITY, POSTERIOR, AND INTERVAL CHECKS PASS`.
It regenerates `certificate.json` and `posteriors.json`.  `controls.out` is the
actual captured output.  The script uses only the Python standard library.

A separate implementation, `shadow_check.py`, independently recomputed the
maximizing $c=1$ profile and both exported posteriors.  Its actual output is
`shadow_check.out`; every floating replay value lies inside the corresponding
certified interval, and both exact posterior laws and collision probabilities
match.  This is an independent implementation replay, not a claim of an
independent mathematical shadow review.
