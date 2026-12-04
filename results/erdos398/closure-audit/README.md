# Erdős 398 — bounded closure audit

**Decision: `NO_GO_NEW_SOLVE_ROUND`**
**Qualified mechanisms with an actual second closure inequality: 0 / 6 route groups**
**Canonical status: OPEN** — this is a review/critique/diagnosis, not a new proof round.

## 1. Scope and resources actually used

The audit re-read and hashed the existing R1 structural proof, selected R2
report, corrected R3 synthesis, all six R4 primary candidates and the R4
shadow report. Exact paths and SHA-256 values are in
[source-hashes.txt](source-hashes.txt). It used the bounded-round,
mathematical-audit and representation-bottleneck runbooks already loaded in
this project. No new external theorem was imported.

No new Ultramath cohort, SnakeMath campaign, journal application, admission,
release, canonical Lean edit or broad numerical search was initiated. A small
standard-library control, [margin-controls.py](margin-controls.py), recomputed
selected margins and adverse cases only. The much larger mathematical replays
were already read from the frozen candidate evidence and are cited below; they
were not silently rerun under a different status.

## 2. Eligibility test used for ranking

A *qualified mechanism* must satisfy all of the following:

1. Define an arithmetic object using only $n$ or data from the same original
   solution—never a parameter chosen after looking at that solution.
2. Supply an already proved, solution-uniform first inequality for the object.
3. Supply an **independent second inequality** for that object, in the opposite
   direction or in a form that covers the complementary population.
4. Exhibit a signed margin that yields either $n\le N_0$ or an explicit finite
   exceptional family, after which exact finite classification can complete.
5. Transport the conclusion back to the original equation $n!+1=x^2$ without
   changing witnesses, signs or population.

Merely naming the second inequality does not qualify. A tautology, an
unproved conjecture, a bound depending on the unknown cofactor complexity,
or a reformulation of finiteness itself is not a second closure inequality.
The empty ranked list is intentional and is the main audit finding.

## 3. Ranked closure mechanisms

**None.** No existing mechanism currently meets all five requirements.
Accordingly, there is no justified new solving cohort to launch. Conditional
research targets are listed separately below, without ranks or evidence of
viability.

## 4. Route-by-route diagnosis

### 4.1 Structural/unitary-divisor route (R1, R3, R4 m6, shadow)

**Have.** Exact $ab=n!/4$, $b-a=1$, complete odd-prime blocks and a
difference-two all-subsets characterization.

**Would close.** A second global separation theorem for near-complementary
unitary divisors, strong enough to force $|A-B|\le2$ only finitely often, or
an independent Archimedean size estimate excluding all larger allocations.

**Margin and blockers.** Missing. Relative balance is not enough. R4 m6's
$n=69$ pair has $AB=69!$, exact complete blocks, $\gcd(A,B)=2$, ratio below
$1.000001$, $K=(32,65)$ and $\omega=(12,8)$, but $A-B\ne2$. The shadow's
$n=50$ near-square-root example independently shows that 0.1%-balance fails
for the same reason. The CRT local family can make both signs' complexity
arbitrarily large while preserving V2 and product divisibility.

**Judgment.** The second inequality is absent; balance does not imply
consecutiveness. Relaxed countermodels must not be mistaken for limitations
on actual solutions.

### 4.2 Fixed-$K$/fixed-$r$ and weighted-support routes (R2–R4 m1/m4/m6)

**Have.** R2's finite formula for $K<k$, arbitrary-$a>2$ fixed-$r$ estimates,
R4 m4's each-sign $n<11\,3^{R-1}$, R4 m1's exact
$\log X\le nW_{\omega(X)}$ for $2X^2\ge n!$, and R4 m6's growing-parameter
budgets with the corrected $e^n$ term.

**Would close.** A second, solution-independent inequality producing
Coverage by one fixed cofactor bound, or an independent global bound for the
original consecutive $a,b$.

**Margin audit.** R4 m1 has a computational fixed-$r$ sign margin

$$\delta_r(n)=1+2W_r+\frac{\log2}{n}-\log n.$$

The certified $N_r$ has $\delta_r(N_r)>0$ and $\delta_r(N_r+1)<0$. For actual
solutions, $\omega(x-\varepsilon)\le r$ requires $\delta_r(n)\ge0$. This is a
one-sided test on hypothetical solutions, not a proof that no such solutions
exist.

The m1–m4 integer bounds have the following exact comparison, checked by the
new margin control:

| $r$ | selected m1 $N_r$ | m4's largest integer guaranteed by $n<11\,3^{r-1}$ | m4 bound minus m1 bound |
|---:|---:|---:|---:|
| 1 | 11 | 10 | -1 |
| 2 | 33 | 32 | -1 |
| 3 | 73 | 98 | 25 |
| 4 | 140 | 296 | 156 |
| 5 | 226 | 890 | 664 |

So m4 is sharper at $r=1,2$, while selected m1 is sharper at $r=3,4,5$.
Both estimates still relate $n$ to the unknown cofactor support; they do not
supply the opposite coverage inequality.

**Judgment.** The coverage/finiteness equivalence proves that this family
cannot independently bypass finiteness. Optimizing constants is not a closure
mechanism.

### 4.3 Pell-index route (R4 m5)

**Have.** $n!=D_ny^2$, $x+y\sqrt{D_n}=\eta_n^j$, primitive-divisor bound
$j\le\max\{12,\lfloor n/2\rfloor+1\}$, factorial-kernel asymptotic
$\log D_n=n\log2+o(n)$, and

$$j\le\left(\frac1{\log2}+o(1)\right)\log n.$$

**Would close.** An **independent lower** Pell-index estimate
$j\ge A\log n$ with fixed $A>1/\log2$.

**Exact signed margin.** If $c=1/\log2\approx1.4426950408889634$, the required
upper-minus-lower comparison is

$$\Delta_A(n)=(c-A+o(1))\log n.$$

For $A>c$, $\Delta_A(n)<0$ eventually, which would contradict the hypothetical
solution and leave a finite residual range.

**Judgment.** The threshold is extremely precise, but no lower-index
inequality is present. The primitive-divisor estimate has the same upper
orientation and is far too weak asymptotically. The new Pell/ABC-style input
is not supplied by current artifacts; the shadow's requested general Pell
existence citation does not fill this inequality.

This is the cleanest **conditional research target**, but it is not a ranked
closure mechanism because its load-bearing second inequality is absent.

### 4.4 Prime-log/Matveev route (R4 m2)

**Have.** Exact $a/b=\prod p^{\sigma_pe_p}$, $b^2>n!/4$, Matveev's necessary
condition $L_n<M_n$, and an asymptotic proof that the current estimate has
$M_n/L_n\to+\infty$ on the required logarithmic budget.

**Would close.** A different approximation bound
$|R_\sigma-1|\ge e^{-D_n}$ for every allocation, with
$D_n\le L_n=\frac12\log(n!/4)$. Actual solutions have
$|R_\sigma-1|=1/b<e^{-L_n}$, so this would be contradictory.

**Exact signed test.** The no-solution condition is
$\log M_n-\log L_n\le0$ (equivalently $M_n/L_n\le1$). The current prime and
prime-block estimates go in the wrong direction. The audit controls reproduce

| $n$ | $\log M_n$ | $\log L_n$ | difference |
|---:|---:|---:|---:|
| 4 | 20.526049867887... | -0.109949099777... | 20.635998967664... |
| 100 | 140.295832196401... | 5.199471918324... | 135.096360278076... |

The written m2 proof gives the infinite-domain result; these numeric displays
are controls only. The two-base specialization is solution-dependent and
tautological, so it cannot count as the second inequality.

**Judgment.** Generic Matveev is not a route to a missing small $D_n$; a
materially different Legendre-specific approximation estimate is necessary.

### 4.5 Wilson-gap sieve (R4 m3)

**Have.** The congruence $F_dN_n\equiv A_d\pmod p$ for prime $p=n+d$, hence
$C_d\equiv F_d^2N_n$ in the nondegenerate branch, plus Wilson-prime and small
$d$ exclusions and bounded finite residuals.

**Would close.** A second global distribution statement guaranteeing suitable
nonresidue/degenerate primes for every sufficiently large $n$, or replacing
it with a global Archimedean bound.

**Blocker.** Fixed-window prime availability fails by elementary factorial
deserts. Stronger, guarded Dirichlet/reciprocity constructions produce
infinitely many nonsquare $N_n$ with $D<T(n)\le2^t+1$ for any fixed $D$.
A graphic numerical search therefore cannot be promoted to a fixed-window
coverage argument.

**Judgment.** No global second distribution inequality exists in the record.
Dirichlet's theorem is used correctly for the no-go result but supplies no
uniform control of $T(n)$ for Brocard itself.

### 4.6 Complete-block 2-adic dissociation (R4 m4)

**Have.** Exact necessary target congruences and finite all-subsets
enumeration with collisions retained.

**Would close.** An independent bound on actual integer differences or a
higher-resolution relation strong enough to exclude all but finitely many
all-subsets candidates.

**Blocker.** At $n=8$, $63\equiv-1\pmod{32}$ but
$|63-32\cdot5|=97\ne1$: the congruence does not supply the additive equation.
At $n=15$, the genuine complete-block products $125$ and $637$ differ by $512=
2^9$, so the tempting global dissociation premise is false.

**Judgment.** No independent second size bound. More local residues cannot
replace the Archimedean inequality.

### 4.7 Local odd-height normal form (R4 m6)

**Have.** Local block/V2 conditions equivalent to $x^2-1=hn!$ with positive
odd $h$, while real solutions are $h=1$. With $x^2\le Hn!$, $h\le H-1$.

**Exact window.** Odd $h=1$ is forced when $H\le3$, but at $H=4$ both $h=1$
and $h=3$ remain. The $(5,19)$ model realizes $h=3$ exactly and satisfies the
local conditions. An explicit infinite local-only family shows that no
Archimedean bound follows from Local alone.

**Judgment.** Actual-solution $h=1$ merely restates the factorization; it is
not an independent second inequality excluding large $h$.

### 4.8 Generic smooth-number/S-unit methods and finite replay

Variable prime support and growing heights invalidate any unguarded
fixed-$S$ import. Weighted support growth demonstrates that the relevant
primes cannot be absorbed into one fixed set. Existing exact searches bound
only their printed domains and cannot substitute for a missing global
inequality. No additional second estimate appears in any of these auxiliary
routes.

## 5. Conditional research backlog — deliberately unranked

These are specifications for what new mathematics would have to provide, not
endorsements that the statements are true or obtainable:

1. **Pell lower index:** derive $j\ge A\log n$ with $A>1/\log2$ and a proof
   independent of current upper estimates. This is the sharpest numerical
   threshold, but its truth is unestablished.
2. **Bespoke block approximation:** prove an all-allocation estimate with
   $D_n\le L_n$ while retaining the special factorial exponents, explicitly
   avoiding the demonstrated Matveev budget loss.
3. **Additive block separation:** derive a global bound sensitive to
   low-prime blocks and exact difference one, while explaining the $n=8$ and
   $n=15$ collision guards and relaxed near-balance examples.
4. **Global nonresidue control:** supply distribution linked to $n!+1$ rather
   than a constant Wilson window, or prove it cannot give closure and abandon
   that variant.
5. **A genuinely new global Archimedean representation:** any alternative
   that yields the original consecutive coprimes' size without selecting
   parameters from the unknown solution.

Each target starts with a lemma, not a cohort. A candidate that cannot state
its second inequality and margin remains research brainstorming, not a launch
brief.

## 6. Numeric checks and audit incidents

The corrected [margin-controls.py](margin-controls.py) exited **0** with empty
stderr. Its [stdout](margin-controls.stdout) checks:

- the known m5 Pell kernels and exact power indices plus the $1/\log2$
  threshold;
- every displayed $N_r$ and its adjacent failing inequality;
- the exact m1–m4 comparison for $r=1,\dots,5$;
- the Matveev sign comparison at $n=4,100$;
- the $n=8$ difference, $n=15$ collision and small Wilson valuation guards;
- the odd-height window and shadow's exact $n=12$ CRT certificate.

Two initial **audit-checker** failures were preserved, not counted as passes:

1. `margin-controls.failed-01.*` used an incorrect blanket conception of how
   m1's and m4's bounds compare. The corrected signed values distinguish m4's
   advantage at $r=1,2$ from m1's advantage at $r=3,4,5$.
2. `margin-controls.failed-02.*` compared $\log M_n$ with $L_n$ rather than
   $\log L_n$. It was corrected before the final replay. These were auditing
   code mistakes, not mathematical refutations of candidate theorems.

Final SHA-256 and execution status are in [AUDIT_RESULTS.json](AUDIT_RESULTS.json).

## 7. Outcome and next decision

The useful progress from R1–R4 is a network of one-sided conditional bounds,
exact transformations, lower support estimates and no-go results. There is no
object in the present record for which two independent uniform estimates
currently cross to exclude all large $n$.

**Therefore: stop here; do not open another general solving round.** Re-enter
only after supplying a specific second inequality with a verifiable closure
margin. If a future audit produces even one such mechanism, a targeted round
on that single mechanism can be justified. Until then, the appropriate
research status is OPEN with the reviewed partial results preserved.
