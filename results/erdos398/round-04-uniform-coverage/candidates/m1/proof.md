# Route A: a weighted support lower envelope for large factorial divisors

## Status and exact result

This note proves an exact lower bound, not present in the frozen R3
synthesis, on the number of distinct prime factors of a large divisor of $n!$.
Transported without changing witnesses to a positive integer solution

$$
(B)\qquad n!+1=x^2,
$$

it applies to **both** $x-1$ and $x+1$.  It gives an explicit fixed-$r$
cutoff substantially stronger than the R3 cutoff, and a quantitative
non-vacuity obstruction for the requested fixed-$r$ coverage statement.
It does not prove Brocard's problem, finiteness of its solution set, or a new
Archimedean upper bound for $a,b$.

For ordered primes $p_1=2<p_2=3<\cdots$, define

$$
W_0=0,\qquad W_t=\sum_{j=1}^t\frac{\log p_j}{p_j-1}\quad(t\ge1),
$$

and, for integer $n\ge4$, define

$$
L(n)=\frac{\log n-1}{2}-\frac{\log2}{2n},
\qquad
\rho(n)=\min\{t\ge1:W_t\ge L(n)\}.
$$

The minimum exists because $W_t$ is unbounded: applying (W) below to
$X=n!$ gives $W_{\pi(n)}\ge n^{-1}\log n!\ge\log n-1$ by the
elementary factorial estimate below.  No prime-distribution theorem is used
in the exact cutoff proof.

**Theorem 1 (exact factorial-divisor lower envelope).**  If $n\ge4$,
$X\mid n!$, and $2X^2\ge n!$, then $\log X\le nW_{\omega(X)}$ and

$$
\boxed{\omega(X)\ge \rho(n).}
$$

No coprimality, unitary-divisor, square-free, or Diophantine hypothesis is
needed.  Thus the result concerns a strictly larger divisor population; the
Brocard conclusion below is a transport from that population, not a search
through arbitrary allocations.

**Theorem 2 (same-witness, both-sign Brocard conclusion).**  Every positive
integer solution of (B) with $n\ge4$ satisfies

$$
\boxed{\omega(x-1)\ge\rho(n)\quad\text{and}\quad
       \omega(x+1)\ge\rho(n).}
$$

Consequently, if some $\varepsilon\in\{1,-1\}$ has
$\omega(x-\varepsilon)\le r$, then

$$
\boxed{\log n\le 1+2W_r+\frac{\log2}{n}.} \tag{R-cut}
$$

For fixed $r\ge1$, the left side of (R-cut) strictly increases with $n$ and
the right side strictly decreases.  Let $N_r$ be the largest integer $n\ge4$
satisfying it.  Then every original solution with $n>N_r$ has both
$\omega(x-1)>r$ and $\omega(x+1)>r$.

The certified values at the end include

| $r$ | 1 | 2 | 3 | 4 | 5 | 10 | 20 | 50 | 100 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $N_r$ | 11 | 33 | 73 | 140 | 226 | 1156 | 5964 | 53151 | 272800 |

For comparison, R3's uniform $a=4$ bound was
$n\le\sqrt2e^2(4r+1)^{4r}$, and its specialized $a=8,r=1$ bound was
$n\le1957$.  The present bound is not obtained by choosing a parameter after
seeing a solution.

## 1. Proof of Theorem 1

Let $X=\prod_{p\in I}p^{\alpha_p}$, where $I$ is its set of prime divisors
and $t=|I|=\omega(X)$.  Divisibility by $n!$ and Legendre's formula give

$$
\alpha_p\le v_p(n!)=\sum_{i\ge1}\left\lfloor\frac n{p^i}\right\rfloor
\le n\sum_{i\ge1}p^{-i}=\frac n{p-1}.
$$

The function $u\mapsto\log u/(u-1)$ is strictly decreasing for $u>1$: its
derivative has numerator $(u-1)/u-\log u<0$.  Hence the largest possible sum
of these weights over $t$ primes is attained by the first $t$ primes, and

$$
\log X=\sum_{p\in I}\alpha_p\log p
\le n\sum_{p\in I}\frac{\log p}{p-1}
\le nW_t. \tag{W}
$$

Neither a valuation split at an $\omega$-dependent threshold nor a bound on
largest prime factor is used.

The elementary factorial lower bound $(n/e)^n\le n!$ follows from
$n^n/n!\le\sum_{j\ge0}n^j/j!=e^n$; this retains R3's corrected $e^n$ factor.
Combining it with $2X^2\ge n!$ yields

$$
\log X\ge\frac12\log n!-\frac12\log2
\ge\frac n2(\log n-1)-\frac12\log2=nL(n). \tag{S}
$$

Thus $nW_t\ge nL(n)$, so $W_t\ge L(n)$.  Because $W_t$ strictly increases,
the definition of $\rho(n)$ gives $t\ge\rho(n)$.  This completes the proof.

The size hypothesis is essential.  At $n=12$, $X=2\mid12!$ has
$\omega(X)=1$, but $\rho(12)=2$ and $2X^2=8<479001600=12!$.  This is an exact
countermodel to the relaxed lemma obtained by deleting only $2X^2\ge n!$; it
is not a Diophantine counterexample.

## 2. Transport to every original solution

For $n=1,2,3$, $n!+1=2,3,7$ is not a square.  Now suppose $n\ge4$ and
$x>0$.  Since $n!$ is even, $x$ is odd and $x\ge5$.  Put
$d=x-\varepsilon$ for either sign.  Then $d\mid n!$ because
$n!=(x-1)(x+1)$, and

$$
2d^2\ge n!. \tag{C}
$$

Indeed, for $d=x-1\ge4$, $n!=d(d+2)\le2d^2$; for $d=x+1$,
$n!=d(d-2)\le d^2$.  Theorem 1 therefore applies simultaneously to $d=x-1$
and $d=x+1$ for the **same original pair** $(n,x)$.  This proves the first
part of Theorem 2.

If additionally $\omega(x-\varepsilon)=t\le r$ for one sign, monotonicity of
$W_t$ gives $L(n)\le W_t\le W_r$, which is exactly (R-cut).  If $n>N_r$, the
inequality fails, so neither sign can have at most $r$ distinct primes.  No
existential sign is changed into a universal sign, and no prime-wise sign or
2-adic sign is used.

For the consecutive-coprime normalization $a=(x-1)/2$, $b=(x+1)/2$, dividing
by $2$ changes the number of distinct prime divisors by at most $1$.  Hence
also $\omega(a),\omega(b)\ge\rho(n)-1$ for the same solution.  This is a
support statement about the original $a,b$, not an Archimedean bound on them.

The sign distinction is real: at $(5,11)$, $K(10)=1$ while $K(12)=2$, so the
separate R3 statement $K(x-\varepsilon)<2$ cannot be upgraded to both signs.
At $(7,71)$ the two supports have sizes $3$ and $2$, also consistent with
the simultaneous lower bound (which is only $1$ at $n=7$).

## 3. Uniform asymptotic inversion and its theorem budget

The exact Theorems 1–2 use no analytic prime-distribution theorem.  The
following two classical inputs are used **only** to convert their threshold
into a familiar growth rate.

* **[M] Mertens' first theorem.**  There is an absolute $C_M$ such that for
  all real $y\ge2$,
  $\sum_{p\le y}(\log p)/p=\log y+O(1)$, with an error independent of $y$.
  Primary-source locator: F. Mertens, *Ueber einige asymptotische Gesetze
  der Zahlentheorie*, J. Reine Angew. Math. **77** (1874), 289–338,
  DOI `10.1515/crll.1874.77.289`.  The exact statement was checked against
  Eberl–Paulson's formal-development synopsis:
  <https://devel.isa-afp.org/entries/Prime_Number_Theorem.html>.
* **[C] Chebyshev's theorem.**  There are absolute $c_1,c_2>0$ and $y_0$
  with $c_1y/\log y\le\pi(y)\le c_2y/\log y$ for $y\ge y_0$.  Primary-source
  locator: P. L. Tchebychef, *Mémoire sur les nombres premiers*, J. Math.
  Pures Appl. (1) **17** (1852), 366–390,
  <https://www.numdam.org/item/JMPA_1852_1_17__366_0/>.  The same form is
  stated in Eberl's elementary formal development:
  <https://devel.isa-afp.org/browser_info/current/AFP/Prime_Distribution_Elementary/Elementary_Prime_Bounds.html>.

The extra series $\sum_p\log p/(p(p-1))$ converges absolutely, so [M] gives
$W_t=\log p_t+O(1)$ with an absolute error.  [C] gives
$p_t=O(t\log t)$, hence $\log p_t\le\log t+\log\log t+O(1)$ for large $t$.
No asymptotic primitive count or solution-dependent constant is introduced.

**Corollary 3 (growth of both supports).**  There are absolute $c>0$ and
$n_0$ such that every original solution with $n\ge n_0$ satisfies

$$
\boxed{\min_{\varepsilon\in\{1,-1\}}\omega(x-\varepsilon)
\ge c\frac{\sqrt n}{\log n}.}
$$

More generally the same lower bound holds for every $X\mid n!$ with
$2X^2\ge n!$ in that range.

*Derivation.*  Put $t=\omega(X)$.  Since $X\mid n!$, $t\le\pi(n)\le n$.
The threshold and the two inputs give

$$
\frac12\log n+O(1)\le W_t
\le \log t+\log\log n+O(1).
$$

Rearranging and exponentiating gives $t\ge c\sqrt n/\log n$.  Small $t$ are
absorbed into the absolute constants.  The population and size inequality
are unchanged, and the resulting statement holds for both signs.

Likewise, (R-cut) gives
$\tfrac12\log n+O(1)\le W_r\le\log r+\log\log r+O(1)$, hence
$N_r=O(r^2(\log r)^2)$ with an absolute implied constant.  This quantifies
exactly why no fixed $r$ can cover a cofinal sequence of solutions.

## 4. Coverage quantifiers: fixed coverage would itself imply finiteness

Let $\mathscr B$ be the set of positive integer pairs satisfying (B), and
consider the actual Round-4 predicates

$$
C_K(k,N_0):\quad \forall(n,x)\in\mathscr B\ (n>N_0\Longrightarrow
\exists\varepsilon\ K(x-\varepsilon)<k),
$$

$$
C_\omega(r,N_0):\quad \forall(n,x)\in\mathscr B\ (n>N_0\Longrightarrow
\exists\varepsilon\ \omega(x-\varepsilon)\le r).
$$

**Theorem 4 (exact coverage/finiteness equivalence).**

$$
\mathscr B\text{ is finite}
\iff \exists k\ge2,N_0\ C_K(k,N_0)
\iff \exists r\ge1,N_0\ C_\omega(r,N_0).
$$

*Proof of the fixed-$r$ implication.*  If $C_\omega(r,N_0)$ holds, every
solution with $n>N_0$ has a sign with at most $r$ primes.  Theorem 2 gives
$n\le N_r$ for every such solution.  Hence all solutions have
$n\le\max(N_0,N_r)$, a finite set of integers, and $x$ is determined
positively by $n$.  The reverse implication is vacuity: if $\mathscr B$ is
finite, choose $N_0$ above every occurring $n$ and choose any $r$.

*Proof of the fixed-$k$ implication.*  Preserve the corrected R3 estimate:
using $X\mid n!$, $X\le n^{K(X)\pi(n)}$, the Chebyshev upper bound
$\pi(n)\le3n/(2\log n)$, and (C), one gets for either sign

$$
K(X)\ge\frac{\log n-1}{3}-\frac{\log2}{3n}.
$$

Thus $K(x-\varepsilon)<k$ implies $K(x-\varepsilon)\le k-1$ and

$$
\log n\le 3k-2+\frac{\log2}{n}
\le 3k-2+\frac{\log2}{4},
\qquad n\le2^{1/4}e^{3k-2}.
$$

Every solution covered after $N_0$ therefore lies in a finite range; the
same conclusion follows.  Conversely finiteness gives vacuous coverage.
The displayed bound is the already-frozen R3 Lemma A/K-bound [R3 §3.1], not
a claim of novelty here.  The new fixed-$r$ argument is independent of it.

**Consequence.**  If $\mathscr B$ is infinite, no fixed $k,r,N_0$ whatsoever
can satisfy either coverage predicate.  If $\mathscr B$ is finite, either
predicate can be satisfied vacuously by placing $N_0$ beyond the last
solution (and might also hold on a bounded tail).  The new lower envelopes
exclude any assertion of a bounded-complexity sign on a **cofinal** sequence
of solutions.  This is a quantifier result, not an assertion that vacuous or
bounded-tail formulations are logically false.

## 5. Consumer map and first residual obligation

The AND/OR map on the original population is now:

| Required item | Paid here? | Exact scope |
|---|---|---|
| Same original solution and both complementary factorial divisors | Yes | Theorem 1 applied simultaneously to $x-1,x+1$ |
| Exact fixed-$r$ cutoff | Yes, improved | (R-cut), with uniform absolute $W_r$ |
| Growth of the smaller prime support | Yes | Corollary 3, using [M]+[C] uniformly |
| Existence of one low-$\omega$ sign for cofinally many solutions | **Excluded** | Both supports exceed every fixed $r$ eventually |
| Fixed $k$ or fixed $r$ coverage predicate | Equivalent to finiteness | Theorem 4, including vacuous finite case |
| New global Archimedean bound for consecutive $a,b$ | No | No upper bound on $n,x,a,b$ was obtained |
| Brocard classification or finiteness | No | Remains open |

The first residual global statement is therefore **finiteness itself**, or
a separate genuinely global Archimedean mechanism that implies it.  More
fixed-$r$ branch calculation cannot supply a non-vacuous low-support cover.
This note's $\sqrt n/\log n$ support growth is an arithmetic lower
complexity statement, not the requested Archimedean bound.

## 6. Executable controls and actual domains

The retained `exact_control.py` uses only standard-library integers and
`Fraction`.  Natural logarithms are enclosed by rational intervals from
$2\operatorname{atanh}z$ after binary range reduction ($0\le z\le1/3$).
The omitted positive tail is bounded geometrically, and every endpoint is
rounded outward to denominator $10^{90}$ using 100 series terms.  Displayed
decimals are diagnostics; every pass/fail decision compares exact rational
endpoints.  Certifying $\rho(n)$ proves both $W_{\rho-1}<L(n)$ and
$W_\rho\ge L(n)$.  Certifying $N_r$ proves the inequality at $N_r$ and its
strict failure at $N_r+1$; monotonicity supplies the rest of the domain.

Actual run:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 exact_control.py \
  > exact-control.stdout 2> exact-control.stderr
```

It exited `0` under Python 3.12.14, with empty stderr.  The retained
`exact-control.exitcode` is `0`.  A separately written
`numeric_crosscheck.py`, using a different 70-digit `Decimal.ln()` algorithm,
reproduced every displayed $\rho$ and $N_r$ value and also exited `0` with
empty stderr (`numeric-crosscheck.stdout/stderr/exitcode`).  The smallest
listed boundary margin was about $1.30\times10^{-6}$ at $N_{100}$ and
$-2.37\times10^{-6}$ at $N_{100}+1$.  This second run is numerical
cross-checking only; the `Fraction` interval run supplies the rigorous
computational certificates.

* All tabled $\rho(n)$ and $N_r$ values were certified, including
  $\rho(12)=2$, $\rho(1000)=10$, $\rho(10^6)=175$ (with $p_{175}=1039$), and
  $\rho(10^9)=3630$ (with $p_{3630}=33893$).
* Exact positive controls $(4,5),(5,11),(7,71)$ verified the squares,
  divisibility, size inequalities, factorizations, both-sign lower bounds,
  and raw inequality (W).
* The $(5,11)$ sign control and $(6,5)$ non-product reconstruction control
  passed.  The latter has $(x-1)(x+1)=24\ne720=6!$ and is not promoted to a
  solution.
* The $n=12,X=2$ adverse control verifies that deleting the size condition
  falsifies the relaxed lower-envelope lemma.
* Exhaustively, **111,412 divisors** of $n!$ for $4\le n\le20$ were
  generated, including **58,406** with $2X^2\ge n!$.  Every large divisor
  passed the certified $\rho(n)$ bound and raw inequality (W).  This domain
  includes arbitrary, not just unitary, divisors.  It is a test of the
  proved inequality, not evidence substituted for its proof.

No general Brocard search is claimed in this run.  No Lean file was authored
or compiled, and the AFP links verify external classical statements only;
they are not a formalization of this note.  No weak ABC, uniform-boundedness
assumption, heuristic density, fixed-$S$ finiteness theorem, or unrun large
search is used.

## Dependencies and source scope

* **[D]** Sections 1–4 above: self-contained elementary derivation; [M] and
  [C] occur only in Corollary 3 and the asymptotic form of $N_r$.
* **[R3]** `results/erdos398/round-03-synthesis/candidates/m1/synthesis.md`,
  SHA-256 `d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72`:
  only the preserved same-witness divisibility/size setup and the explicitly
  labelled fixed-$k$ comparison in Theorem 4.  The rejected R3 m2 algebra is
  not used.  The weighted bound (W) does not reuse R3 Lemma B.
* **[F]** Frozen R4 brief
  `results/erdos398/round-04-uniform-coverage/brief.md`, actual file SHA-256
  `fe35d2dd45820c5141285fb94bb5943f6d2dfd95669e9b776c9ff550af5f1b80`
  (its internal card identifier is `dd61927273c875325401d2d5653f7de66a375dad7746d204c913bfd006abe26b`):
  quantifier and control requirements, read as untrusted evidence.
* **[C-control]** `exact_control.py` and its retained outputs: finite
  certificates described above, independent of the general proof.

The canonical Erdős 398 declaration and all ledger/admission/release files
were left untouched.  This artifact makes no Brocard qualification claim.
