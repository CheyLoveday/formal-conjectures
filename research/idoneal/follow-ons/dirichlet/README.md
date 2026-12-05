# Euler's idoneal problem and Dirichlet GRH follow-ons

The idoneal-number question and prime races share an analytic input. The archived Dirichlet GRH theorem applies to every Dirichlet character of every positive modulus and every zero in the open critical strip. Modulo four it supplies the hypothesis in Kaczorowski's disproof of the Knapowski–Turán natural-density conjecture. A second calculation bounds the lower logarithmic density in the ordinary Rubinstein–Sarnak race strictly above $4/5$. The existence of its logarithmic density remains open in this analysis. [Archived theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Main.lean#L10) · [Exact type](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Statements.lean#L10-L12) · [Quantitative proof](VARIANCE.md)

## What the catalogue asks

The pinned Formal Conjectures entry uses the strict lead set $A=\{n:\pi(n;4,3)>\pi(n;4,1)\}$ with primes counted through $n$. It marks the conditional Knapowski–Turán refutation as solved and retains GRH for $\chi_4$ as an explicit premise. It marks existence of a logarithmic density in $(1/2,1)$ as open. Both theorem bodies in the source snapshot are placeholders. We use the external Dirichlet theorem and the analytic papers cited below as mathematical inputs. [Catalogue statements](https://github.com/CheyLoveday/formal-conjectures/blob/7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc/FormalConjectures/Wikipedia/ChebyshevBias.lean)

| Target | Consequence of the cited results | Remaining work |
| --- | --- | --- |
| Knapowski–Turán | The strict mod-four lead set has upper natural density below one. Historical conjecture refuted. | A full Lean proof needs Kaczorowski's analytic theorem. |
| Rubinstein–Sarnak, modulo four | The lower logarithmic density is at least $25000/31129$ and the upper logarithmic density is strictly below one. | Show the lower and upper limits agree. [Argument](VARIANCE.md) |
| Inverse-square-root-weighted mod-four race | The usual leader has natural density one. Each sufficiently large multiplicative window still contains many reversals in the ordinary race while the weighted race keeps its usual leader. | The generic intersection step is checked in Lean. [Local proof](PrimeRaceWindows.lean) |
| Erdős 985 | For every odd prime $p$, a prime below $p$ has order $p-1$ modulo $p$. The existing named resolution is independently reproduced below. | The finite check is exact Python. The analytic theorem is cited. [Catalogue](https://github.com/CheyLoveday/formal-conjectures/blob/7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc/FormalConjectures/ErdosProblems/985.lean) |

## Strict windows and their consequences

**1. Specialize the 1992 theorem.** For coprime $a,q$ with $a\not\equiv1\bmod q$, Kaczorowski assumes GRH for the Dirichlet $L$-series modulo $q$. For each fixed $u>0$, Corollary 2 supplies $c,d>0$ such that every sufficiently large interval $(Y,cY)$ contains more than $dY$ integers with $\pi(m;q,a)-\pi(m;q,1)>u\sqrt{m}/\log m$. The same interval contains more than $dY$ integers with the difference below $-u\sqrt{m}/\log m$. These are counts of integers and both comparisons are strict. Take $q=4,a=3$ and apply the archived Dirichlet theorem. [Kaczorowski, Corollary 2, (1.14)–(1.15), printed p. 230](https://www.numdam.org/item/AST_1992__209__227_0.pdf#page=5)

**2. Convert windows to densities.** Fix $u=1$ and choose an integer $K>\max(c,1)$. For $X$ large, apply step 1 with $Y=\lfloor X/K\rfloor$. Both strict lead sets then have counting function at least $dX/(2K)$ through $X$. This gives a positive lower natural density for both leaders. In particular $A$ cannot have density one. For the strict opposite leader, write $B(t)$ for its counting function. The identity $\sum_{n\le X,\ n\in B}1/n=B(X)/X+\int_1^X B(t)/t^2\,dt$ gives lower logarithmic density at least $d/(2K)$. Since the two strict leads are disjoint, the upper logarithmic density of $A$ is strictly less than one. Ties need no convention in this argument.

**3. Compare the weighted race.** Put $W(x)=\sum_{p\le x,\ p\equiv3\bmod4}p^{-1/2}-\sum_{p\le x,\ p\equiv1\bmod4}p^{-1/2}$. Hayani's Corollary 1.2 gives natural density one for $W(x)>0$ under GRH for $\chi_4$. Its statement uses Lebesgue measure. Since $W$ is constant on $[n,n+1)$, the integer count has the same density. For each fixed $u>0$, take the reverse-lead windows from step 1 with their $d,K$. The number of exceptions to $W(n)>0$ below $KY$ is $o(KY)=o(Y)$. Consequently every sufficiently large $[Y,KY)$ contains at least $dY/2$ integers simultaneously satisfying $D(n)<-u\sqrt n/\log n$ and $W(n)>0$. The finite-set counting lemma used here has a local Lean proof. [Hayani, arXiv v3, Corollary 1.2](https://arxiv.org/html/2512.23302v3) · [Lean proof](PrimeRaceWindows.lean)

## Erdős 985

McGown, Treviño and Trudgian prove under GRH for Dirichlet $L$-functions that the least **prime** primitive root $\widehat g(p)$ satisfies $\widehat g(p)<\sqrt p-2$ for every prime $p>2791$. Thus $q=\widehat g(p)$ is prime, $q<p$, and its residue has multiplicative order $p-1$. The archived theorem supplies the analytic assumption. For each of the 405 odd primes $p\le2791$, the checker searches primes in increasing order and computes the order by repeated multiplication. It checks the returned witness again by modular exponentiation at $(p-1)/r$ for each prime divisor $r$ of $p-1$. The largest least prime witness is 53, attained only at $p=2791$. These two ranges exhaust the catalogue statement. The catalogue already records this deduction. [Original Theorem 1](https://arxiv.org/abs/1508.05182) · [Erdős Problems discussion](https://www.erdosproblems.com/forum/thread/985) · [Finite check](check_primitive_roots.py)

Two attractive-looking catalogue entries have different analytic requirements. For Erdős 233, the recorded RH consequence has fourth power of the logarithm in the upper bound while the target asks for second power. For Green 93, the recorded Breuillard–Varjú premise concerns Dedekind zeta functions of number fields generated by roots of zero-one polynomials. The available Dirichlet theorem does not furnish that premise for general such fields. [Erdős 233](https://github.com/CheyLoveday/formal-conjectures/blob/7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc/FormalConjectures/ErdosProblems/233.lean) · [Green 93](https://github.com/CheyLoveday/formal-conjectures/blob/7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc/FormalConjectures/GreensOpenProblems/93.lean)

## Reproduce locally

From the repository root:

~~~sh
python3 -B research/idoneal/follow-ons/dirichlet/check_variance.py
python3 -B research/idoneal/follow-ons/dirichlet/check_primitive_roots.py
python3 -B research/idoneal/follow-ons/dirichlet/check_races.py
~~~

The race scan verifies the first opposite strict leads at $26861$ and $26862$. It finds 3,406 integers from 3 through $10^6$ where $D(n)<0$, and certifies $W(n)>0$ throughout this finite interval using integer enclosures scaled by $2^{50}$. The limiting assertions use the proofs above.

The window lemma was replayed with Lean 4.35.0 and Mathlib revision 56a005855ea17e0b0958f73ec801ae140b0a1679, using the locally prepared import path. Its axiom report lists propext, Classical.choice and Quot.sound. The dependency below is specific to this workspace. In another checkout with the same Mathlib prepared, run Lean in that project's Lake environment.

~~~sh
export LEAN_PATH="$(cat .scratch/euler-idoneal-replay/resolved-lean-path.txt)"
"$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean" research/idoneal/follow-ons/dirichlet/PrimeRaceWindows.lean
~~~
