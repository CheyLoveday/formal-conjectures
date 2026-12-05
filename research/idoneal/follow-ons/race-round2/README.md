# The ordinary mod-four prime race and its Gaussian averages

Under the cited Dirichlet GRH and explicit-formula inputs, the strict ordinary lead $\pi(x;4,3)>\pi(x;4,1)$ has **lower logarithmic density at least 0.96561501**. Its strict reverse has **lower logarithmic density greater than $10^{-8}$**. Thus the upper logarithmic density of the usual lead is strictly less than 0.99999999, and its upper and lower densities differ by less than 0.03438498. Both lower bounds hold uniformly over the starting point of a sufficiently long logarithmic window, in the limiting sense. Whether the ordinary upper and lower densities coincide remains open. Neither bound assumes linear independence of the full set of beta-zero ordinates. [Lower-bound proof](moments/README.md) · [Strict reverse proof](reverse/SCALAR.md) · [Sliding-window proof](existence/WINDOWS.md) · [Independent checks](existence/REVIEW.md)

For the Gaussian average of the normalized race in logarithmic time we obtain a complete sign-density result at every positive smoothing time. Both densities exist. A unique critical time $s_*$ lies in

$$
0.00133666944130<s_*<0.00133666944240 .
$$

Below that time both signs have positive logarithmic density. At and above it the usual lead has density one. At and above it the actual Gaussian average is strictly positive at every sufficiently large argument. Below it, the two logarithmic densities exist while neither natural density exists. Here $s$ is defined by the multiplier $e^{-s\gamma^2}$, equivalently Gaussian variance $2s$. The ordinary prime counts correspond to zero smoothing and their exact sign density remains the original open target. [Definition, theorem and endpoint proof](smoothing/README.md) · [Historical comparisons and independent review](smoothing/REVIEW.md)

## How the proofs fit together

| Question | Decisive calculation or lemma | Evidence |
|---|---|---|
| How much can repeated high zeros change the variance? | The jump in a signed zero count bounds each multiplicity. Partial summation bounds only the excess $m(m-1)$ and gives total variance below 0.155570206. | [Analytic bound](variance/README.md) |
| How often does the usual class lead? | A nonnegative majorant on the losing half-line uses separate coefficients for the largest modes and two polynomials in low-zero sums. The checker separates 61,945,300 frequencies and evaluates the remaining moments by rationals. | [Moment proof](moments/README.md) · [Receipt](moments/receipt.json) |
| How often does the reverse class lead? | A bounded degree-22 polynomial in nine phases has strictly negative mean when multiplied by the race. The finite check covers 2,300,409,629 signed combinations. A truncation transfers it to an explicit strict-density bound. | [Scalar certificate](reverse/SCALAR.md) · [Different eleven-mode certificate](reverse/README.md) |
| How closely do the low modes behave like independent phases? | For the first 32 positive ordinates, every nonzero integer relation would need a coefficient exceeding 1,453,561,151 in absolute value. The corresponding low sum is within $1.4274\cdot10^{-8}$ in Wasserstein distance of the independent-phase model. | [Lattice proof and coupling](lattice/README.md) |
| Why does smoothing change the result? | Positive heat time makes the phase function analytic along every orbit. Strictly positive Gaussian averaging makes its minimum strictly increase with smoothing time. A 64-dimensional bounded-relation certificate locates the transition without requiring full linear independence. | [Proof](smoothing/README.md) · [Finite endpoint data](smoothing/receipt.json) |
| What would settle the ordinary threshold? | One positive ordinate outside the rational convex hull of the other signed ordinates and zero would suffice. So would sufficiently small extreme ordinates along an unbounded sequence of truncations. Finite examples separate these conditions from full independence and show why a bounded relation test cannot settle the infinite question. | [Load-bearing lemmas and counterexamples](existence/RESEARCH.md) |

The Lamport Plus research record follows the indicator through its limiting law, Jensen inequality, and boundary-value step. The odskills mathematical-claim attack and bottleneck-reframing methods led to separate tests for the two signs, arithmetic countercontrols and the heat-averaged variant. The main remaining arithmetic obligation concerns the infinite beta spectrum. [Proof hierarchy](existence/RESEARCH.md) · [Exact Formal Conjectures signature](inputs/modfour.json)

## Reproduce the campaign

The run used the installed SnakeMath consumer CLI from revision `f1832f804b45d42a4f50690e340315c1ddb1e485`, Snakemake 9.20.0, Python 3.12, C/C++17 and FLINT 3.4.0. The default FLINT location is SageMath 10.9 on macOS. Set **FLINT_PREFIX** to an installation containing the headers and libraries elsewhere. PARI/GP is needed only for generating alternative lattice bases. The standard replay verifies the retained integer transformations independently. [SnakeMath consumer workflow](https://github.com/CheyLoveday/SnakeMath/blob/f1832f804b45d42a4f50690e340315c1ddb1e485/docs/campaigns.md)

Run these commands from the Formal Conjectures repository root.

~~~sh
card=research/idoneal/follow-ons/race-round2
scratch=$(mktemp -d)
python3 -B "$card/campaign.py" replay --work "$scratch" --formal-conjectures "$PWD"
snakemath -m "$card/Mathfile.yaml" packet verify "$card/research.zip"
~~~

For an extracted packet, pass the path of a local Formal Conjectures Git checkout containing the revision in the source lock. The command verifies the exact declaration bytes, runs the installed intake workflow, records the four scoped attempts, executes the numerical workflow and compares its eight scientific outputs, then runs the installed return workflow and tests packet integrity. The companion file `verification.json` in the checkout records the final archive digest and the one-byte rejection test. The earlier campaign ZIP is hash-pinned and supplies the zero-census data and verifier. Its earlier results remain reproducible separately. [Prior packet](inputs/round1.zip) · [Numerical workflow](Science.smk) · [Scientific return hashes](evidence/science.json)

All mathematical computation took place locally. The published zero count, explicit formula and analytic hypotheses are external inputs. The human proofs and finite certificates have local independent checks. The exact ordinary density has no closing route in the SnakeMath selection. Local attempt qualification records the return from each attack. No owner admission, global Lean proof, priority determination or publication has been established.
