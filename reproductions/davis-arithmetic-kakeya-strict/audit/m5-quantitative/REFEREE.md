# Referee report: the quantitative supplement `gap.md`

## Outcome

**Bounded partial audit; no counterexample to the explicit gap was found.**
The scalar inequalities, combinatorial loss exponents, one-lift budget,
six-iteration budget, and final interpolation contradiction in `gap.md` are
consistent. I verified them with independent exact controls. Conditional on
the qualitative inputs E1–E3 below, the supplement proves

$$h<\alpha-10^{-24000},$$

and therefore the infimum definition supplies a finite rational witness with
exponent $\beta=\alpha-10^{-24000}$. This report does **not** certify E1–E3 or
use the numerical gap as evidence for the qualitative theorem.

There is one minor, repairable wording error at `gap.md:173`: it cites the
post-sixth deficit where the sixth input condition requires the fifth
deficit bound. The corrected exact check is below.

Sources were read first: pinned `strict.md` (23,669 bytes) and `gap.md`.
I did not run or read the author's `gap_check.py`. My independent claims and
issues were recorded in `independent_notes.md` before reading any prior report
or the author's audit. Line references are one-based lines in those source
files.

## Claim and dependency inventory

| ID | Source claim | Result and exact evidence |
|---|---|---|
| **R1** | Cubic identities and bounds, `gap.md:5-11`; `strict.md:139-145` | **Verified exactly.** Sign changes at $1675/1000,1676/1000$, positive derivative on that interval, polynomial remainder for $b=a/\alpha$, and rational interval bounds give $1.675<\alpha<1.676$, $0.80<b<0.81$, $A_0<12$, $B_1>6$. |
| **R2** | General-deficit cuts and (A)–(B), `gap.md:21-69` | **Verified from the cut premises in E1.** Direct elimination gives the displayed $A_0,B_1$ formula, $\rho\le3e$, and losses $3,12,15,16,4,7$ exactly as claimed. |
| **R3** | Dense relation after powering, `gap.md:71-77` | **Counting verified, conditional on typicality E2.** Retained-line and neighbor exponents are at least $g-3e\ge\alpha-4e$; restricted sums have exponent at most $\alpha+12e$. |
| **R4** | Popular-shift levels and telescoping, `gap.md:81-105` | **Verified.** $0\le p(\tau)\le g+\tau$; 1700 increments of $10^{-3}$ would have range $1.7$, while the final level has $p\le g+200\cdot10^{-6}<1.7$. |
| **R5** | Four-walk shrink and $\mathcal D_*$, `gap.md:107-116`; `strict.md:176-193` | **Verified.** Walk exponent $3\kappa-10\tau$, difference exponent $\kappa+4\Delta+10\tau$, $|\mathcal D_*|$ exponent at least $g-\tau$, and retained degree at least $\kappa-3\tau$. |
| **R6** | Two restrictions, translations, and Petridis budget (C), `gap.md:118-140` | **Verified from E2–E3.** The constants $32,35,96,97,167,212,214,2141$ all follow by the counting below. |
| **R7** | One return to the outer graph, `gap.md:144-169` | **Verified from E2–E3.** Inner deficit at most $30e$, sum exponent at most $a+0.043$, lifted deficit at most $35\tau\le10^{3920}e$. |
| **R8** | Six repetitions and final contradiction, `gap.md:171-181`; `strict.md:277-298` | **Verified with I1 corrected.** Inputs $e_0,\ldots,e_5$ satisfy the hypothesis; final deficit is $e_6=10^{-480}$ and the strict counting margin is at least $0.010-5\cdot10^{-480}$. |
| **R9** | Conversion to the stated $\beta$, `gap.md:181` | **Verified from E1.** Since witnesses exist for every exponent strictly above the infimum $h$, $h<\beta$ supplies a finite rational witness at exponent $\beta$. No effective size or height follows. |

### External inputs not certified by this direction

- **E1 — qualitative endpoint and cuts.** The construction $h\le\alpha$,
  extremal sequences, moving finite witnesses, conditional entropy inequality
  (2), maximizing triple, and both cuts: `strict.md:26-125`. These are premises
  for R2, R8, and R9, not conclusions of the numerical checks.
- **E2 — information typicality and fibers.** Dense-relation typicality,
  moving-power weak-law arguments, conditional fiber (12), full outer-fiber
  lifting, and their uniform $o(1)$ errors: `strict.md:163-172,249-275` and
  `gap.md:17,71-77,144-152`.
- **E3 — prescribed-parameter structure and persistence.** The parameter
  exclusions and identity (10), together with persistence under the required
  powers, restrictions, and six exceptional-list enlargements:
  `strict.md:174-235,279-292`; `gap.md:83,118,152,173`.

These are the complete load-bearing qualitative dependencies used here. The
arithmetic controls do not discharge them.

## Independent reconstruction

### 1. Cuts and conditional losses (R1–R2)

Put $g=\alpha-f$, $0\le f\le e$, and $q=2-\rho$. The first cut is

$$z\le z_*=\frac{\alpha q-2g+1}{\alpha-1}
 =\frac{1+2f-\alpha\rho}{\alpha-1}.$$

Solving $3g-2-y\le\alpha(1+z_*-y)$ for $y$ and using
$\alpha^3-4\alpha+2=0$ gives, exactly,

$$y\le\alpha+A_0f-B_1\rho,\qquad
A_0=\frac{3+2\alpha/(\alpha-1)}{\alpha-1},\quad
B_1=\frac{\alpha^2}{(\alpha-1)^2}.$$

Together with $y\ge\alpha-f-\rho$ this yields
$(B_1-1)\rho\le(A_0+1)f$. Since $A_0<12$ and $B_1>6$, $\rho\le3e$.
The joint-marginal entropy inequality gives $x_u,x_v\ge1-\rho$, hence (A).
For (B), writing $a=2\alpha-2$ and $a'=3g-x_s-x_v-y$ gives

$$a'\ge3g-2-y\ge a-(3+A_0)e>a-15e.$$

Also

$$H(X\mid Y)=H(D,X)-y\ge1-f-(3+A_0)e>1-16e.$$

For available $r$,

$$H(P_r(A)\mid Y)\le1+z_*-y
\le b+\Bigl(1+\frac2{\alpha-1}\Bigr)f
+\Bigl(1-\frac\alpha{\alpha-1}\Bigr)\rho
\le b+4e=:b_*,$$

because the $\rho$ coefficient is negative and
$1+2/(\alpha-1)<4$. Conditional inequality (2) from E1 then gives
$a'\le\alpha b_*=a+4\alpha e<a+7e$.

For R3, typical pairs have exponent at least $g+1-3e$. The $X$-support has
exponent at most one, so after deleting vertices below half average degree,
remaining degrees have exponent at least $g-3e$. Direction degree is at most
$g$, hence surviving vertices have exponent at least $1-3e$. Typical marginal
probabilities give at least $g-1$ outer preimages per vertex; consequently
keeping all those lines has exponent at least $g-3e\ge\alpha-4e$.

### 2. Popular shifts and the $2141\tau$ loss (R4–R6)

Counting representations gives $0\le p(\tau)\le g+\tau$. The levels are
$\tau_j=200^je$, $0\le j\le1699$, and the increments also involve
$200\tau_{1699}=200^{1700}e$. The input hypothesis bounds this last argument
by $200\cdot10^{-6}$, so the telescoping range is strictly below $1.7$.
Some increment is therefore at most $\Delta=10^{-3}$.

For R5, the ordered edge density $\delta$ has exponent at least $-2\tau$.
The strict.md graph-averaging lemma leaves $K'$ with
$\log_M|K'|\ge\kappa-2\tau$. Each retained endpoint pair has at least

$$M^{(\kappa-2\tau)+2(\kappa-4\tau)+o(1)}
 =M^{3\kappa-10\tau+o(1)}$$

four-walks. Each difference in $K'-K'$ therefore has that many distinct
ordered lists of four edge differences. The edge-difference set is controlled
by $p(2\tau)\le p(200\tau)\le\kappa+\Delta$, proving

$$\log_M|K'-K'|\le\kappa+4\Delta+10\tau.$$

For the direction restriction, write $\kappa'=\lim\log_M|K'|$, so
$\kappa'\ge\kappa-2\tau$. Every shift in $K'$ still has at least $g-\tau$
witnesses. Incidence counting, dividing by the actual $|K'|=M^{\kappa'+o(1)}$,
gives $|\mathcal D_*|=M^{g-\tau+o(1)}$ and retained degrees at least
$\kappa'-\tau\ge\kappa-3\tau$. This justifies the source's potentially
ambiguous one-line explanation.

The two dense-relation inputs have deficits at most $2\tau$ and $8\tau$.
Their fourfold losses give retained exponent $\alpha-32\tau$ and restricted
sum cap $\alpha+96\tau\le g+97\tau$. For each prescribed translation,
counting $(d,k)$ pairs gives at least $\kappa-35\tau$ good shifts, each with
at least $g-35\tau$ witnesses. Cauchy–Schwarz then gives pairwise intersection
exponent at least

$$2(g-35\tau)-(g+97\tau)=g-167\tau.$$

Choose a row attaining the resulting average. Keeping intersections above
half the threshold loses at most $167\tau$ in the translation-set exponent;
the retained differences are bounded by $p(167\tau)\le\kappa+\Delta$.
Thus the translation set has exponent at most $\kappa+\Delta+167\tau$.
Representation counting yields

$$\log_M|L_i-K'|
\le(\kappa+\Delta+167\tau)+(\kappa+4\Delta+10\tau)-(\kappa-35\tau)
=\kappa+5\Delta+212\tau.$$

Dividing by $|K'|$ adds $2\tau$, so the expansion ratio is at most
$5\Delta+214\tau$. Petridis growth for at most ten summands, with
$c\ge1$ and $|J|\le|K'|=M^{\kappa+o(1)}$, gives exponent at most
$\kappa+50\Delta+2140\tau$. Finally $\kappa\le g+\tau\le\alpha+\tau$,
which is exactly (C):

$$\log_M\left|\sum_{j=0}^4w^jP_w(G')\right|
\le\alpha+50\Delta+2141\tau.$$

### 3. One outer-fiber return (R7)

From $a'\ge a-15e$, $b_*=b+4e$, and $\alpha b=a$,

$$\alpha-\frac{a'}{b_*}\le
\frac{\alpha b_*-a+15e}{b_*}
=\frac{(4\alpha+15)e}{b_*}<30e,$$

since $b_*>0.80$ and $\alpha<1.676$. The inner construction supplies a level
$30e\le\tau\le10^{-6}$. Its output has outer size exponent at least
$b_*(\alpha-32\tau)\ge a-32b_*\tau$.

The conditional fiber cap and $a'\le a+7e$ give

$$\log_{B_0}|U|
\ge a-32b_*\tau-(a'-1+16e)
\ge1-32b_*\tau-23e\ge1-34\tau.$$

Here $b_*\le0.81$ follows from the outer smallness of $e$, not merely from
$b<0.81$. For the sumset, the exact excess over $a$ is at most

$$4\alpha e+b_*(50\Delta+2141\tau)
\le\frac{316758251}{7500000000}
=0.042234433466\ldots<0.043,$$

using $e\le\tau/30$, $\tau\le10^{-6}$, and $\Delta=10^{-3}$.
Full outer lifting therefore has size exponent at least
$g-34\tau\ge\alpha-35\tau$. Integer comparison gives

$$35\tau\le35\cdot200^{1699}\cdot30e,
\qquad 35\cdot30\cdot200^{1699}<10^{3920}.$$

The actual amplification constant has about $3912.472$ decimal orders; the
source's $3920$ is a safe upper bound.

### 4. Six iterations and the endpoint (R8–R9)

Assume $h\ge\alpha-\delta$, $\delta=10^{-24000}$. Define the deficit bounds
used as inputs by

$$e_i=10^{-24000+3920i},\qquad i=0,\ldots,6.$$

Applications $0,\ldots,5$ require $30\cdot200^{1699}e_i\le10^{-6}$. The
largest input is $e_5=10^{-4400}$, and exact integer arithmetic gives

$$30\cdot200^{1699}\cdot10^6<10^{4400}.$$

After six applications the graph has size exponent at least $\alpha-e_6$,
where $e_6=10^{-480}$. Six distinct parameters and the injective degree-five
interpolation map from `strict.md:286-298` would therefore imply

$$5(\alpha-10^{-480})\le6(a+0.043).$$

But $a=2\alpha-2$ and $\alpha<1.676$ give

$$5\alpha-6(a+0.043)-5\cdot10^{-480}
=12-7\alpha-0.258-5\cdot10^{-480}
>0.010-5\cdot10^{-480}>0,$$

a contradiction. Hence $h<\alpha-\delta$.

## Issues

- **I1 — minor wording error, locally repaired, no effect on the exponent.**
  At `gap.md:173`, the input condition is justified using the deficit after
  six steps. That justification is literally insufficient: at $e=10^{-480}$,
  $30\cdot200^{1699}e\le10^{-6}$ is false, since
  $30\cdot200^{1699}\cdot10^6>10^{480}$. Only six applications are claimed,
  however, and their inputs stop at $e_5=10^{-4400}$. The exact comparison in
  R8 repairs the argument without changing any budget.
- **I2 — unresolved certification boundary, not a mathematical
  counterexample.** E1–E3 remain external to this quantitative audit. In
  particular, no passing numerical script verifies the uniform entropy,
  typical-fiber, or moving-parameter claims. Accordingly this report supports
  only the conditional explicit-gap proposition, not an unconditional
  certificate of Davis's qualitative theorem.

## Exact controls and reproducibility

`quantitative_controls.py` is independent of the author's code. It uses
`fractions.Fraction`, arbitrary-precision integers, and exact SymPy polynomial
remainder; it performs no floating-point comparison. `controls.out` records
**25 passed controls**, including the cubic identities, all displayed constant
bounds, the $0.043$ budget, both sides of I1, and the final strict margin.

The initial control run is preserved in `controls-initial-failure.out`. Its
last failure was an error in my own test encoding: at $\kappa=\tau=1$ I compared
$(\kappa-2\tau)+2(\kappa-4\tau)$ with $-10$ instead of $3\kappa-10\tau=-7$.
The source identity was correct; I corrected the assertion and reran all
controls. No Lean formalization was undertaken in this direction.
