# Claim inventory

Coverage: **partial; at least 19 owned results/assertions inventoried**. The main theorem and its full qualitative dependency chain are covered. Side remarks, the two applications, and the quantitative supplement are included at headline level; every minor prose assertion is not yet exhaustively indexed, so the total is not claimed complete.

| id | location | statement (exact scope) | proof | depends on | role |
| --- | --- | --- | --- | --- | --- |
| R1 | Statement, (1) | Some finite rational parameter set and $\beta<\alpha$ bound every line graph by a fixed-constant power of its largest selected projection. | given | R2–R17 | main |
| R2 | §1, paragraph after hypothesis | Parameter translates avoid bounded forbidden sets; dimension one and integer direction coordinates suffice. | sketched | E1 | step |
| R3 | §1, (2) | Graph projection inequalities imply conditional entropy inequalities with the same exponent. | given via joint types | R1 framework | step |
| R4 | §1, (3) | Extremal graph sequences exist with size $M^{h+o(1)}$ and all available small-height projections $M^{1+o(1)}$. | sketched | R2, definition of $h$ | step |
| R5 | §2, maximizing triple | A maximizing chain has $Q=q+o(1)$ and all later available pairs bounded by $q+o(1)$. | given by subsequence selection | R4 | step |
| R6 | §2, (4), first cut | The first mixed projection has $z\le(hq-2h+1)/(h-1)+o(1)$. | given | R3–R5 | step |
| R7 | §2, (5), second cut | $h-\rho+o(1)\le y\le h-(h^3-4h+2)/(h-1)^2-h^2\rho/(h-1)^2+o(1)$. | given | R3–R6 | step |
| R8 | §2, saturation | Under $h\ge\alpha$, the cuts force $h=\alpha$, $q=2$, $y=h$, and the relevant projection entropies equal one. | given | R7 | main step |
| R9 | §2, (6) | The direction/projection pair has joint exponent $h+1$ while every nonzero small linear image has exponent $h$. | given | R8 | step |
| R10 | §2, (7) | Conditional exponents are $a=2h-2$, $1$, and at most $b=a/h$, with the stated smaller-height uniformity. | given | R8–R9 | step |
| R11 | §3, dense relation | A full-exponent direction/projection relation has uniform degrees and small restricted sums for any fixed finite coefficient list. | given | R9 | step |
| R12 | §3, (8) | A maximal popular-shift family can be shrunk without exponent loss so $|K-K|\le M^{\kappa+o(1)}$. | given via four-walk count | R11 | step |
| R13 | §3, (9) | Finitely many translation restrictions imply $|L_1+\cdots+L_m|\le M^{\kappa+o(1)}$. | given | R12, E3 | step |
| R14 | §3, (10) | At every small prescribed $w$, a full-exponent subgraph has five-term projection sum size $M^{h+o(1)}$. | given | R11–R13 | main step |
| R15 | §4, (12) | A conditional typical family $E\subset G^m$ has the stated size, projection caps, conditional-fiber caps and full outer-fiber minima. | given | R4, R10 | step |
| R16 | §4, (11) | Applying R14 inside $E$ and lifting all outer fibers yields an outer-extremal graph with one improved five-term sum bound $B_0^{a+o(1)}$. | given | R14–R15 | main step |
| R17 | §5 | Six repetitions and degree-five interpolation give $5h\le12h-12$, contradicting $h=\alpha<12/7$. | given | R16 | main step |
| R18 | §6 | For all sufficiently long AP lengths, $|S|\ge c_0LN^{1/\beta}$ follows. | sketched | R1, E2 | application |
| R19 | §7 | A self-power residue lower bound follows from Hu's transfer theorem. | given as transfer | R1, supplement R20, E4 | application |
| R20 | `gap.md` headline | The qualitative gap can be quantified as $10^{-24000}$. | given separately | R1–R17 | quantitative supplement |

## Main proof strategy

R4 produces graphs on which all available projections are nearly minimal. R5–R10 show that if $h\ge\alpha$, two cuts saturate exactly at $h=\alpha$. R11–R14 turn the resulting restricted-sum information into ordinary sumset control. R15–R16 move this control from a conditional family back to an outer-extremal graph. Six repetitions give six evaluation bounds; R17 interpolates a degree-five polynomial and contradicts $\alpha<12/7$.

# External inputs

| id | reference as used | where used | source obtained |
| --- | --- | --- | --- |
| E1 | Katz–Tao, *New bounds on Kakeya problems*, Definition 3.1 and advanced iteration | definition/benchmark for $h,\alpha$ | yes, `research/green-37/round-01-lower-transport/sources/katz-tao-math0102135.pdf` |
| E2 | Green–Ruzsa, *On the arithmetic Kakeya conjecture of Katz and Tao*, §2 and (1.1) | entropy/progression formulations and R18 | yes, `.ultramath/smxxk2pb9/m6/sources/green-ruzsa-1712.02108.pdf` |
| E3 | Petridis growth/Plünnecke argument | R13 | source statement reconstructed in the paper; primary paper not independently re-read in this reproduction yet |
| E4 | Xiyu Hu, arXiv:2609.05652v2, Theorem 2.4 | R19 only | not used in the qualitative theorem; not independently re-read here |
| E5 | Lasu Shin's Katz–Tao Lean development | conceptual source for the chain/couplings, per author audit | not an additional mathematical premise if R5–R10 are verified directly |
