# Erdős 398, Round 03: scoped source-bound synthesis (m1)

## Scope, provenance, and result

This note concerns positive integer solutions of
\[
(B)\qquad n!+1=x^2,
\]
with the harmless extension $n=0$ checked separately. Take $x>0$ (replace $x$ by $|x|$ if necessary). Put $K(d)=\max_p v_p(d)$ and $\omega(d)=\#\{p:p\mid d\}$ for $d>1$. Here $k$-free means $K(d)<k$. The phrase **some sign** always means
\[
\exists\,\varepsilon\in\{1,-1\}
\]
with the stated property of $x-\varepsilon$, for the **same original solution** $(n,x)$.

The synthesis is:

1. a simultaneous consecutive-coprime/prime-block/2-adic invariant for every solution;
2. conditional finite ranges for each fixed $k$ or $r$, and the explicit squarefree and prime-power classifications;
3. no global coverage theorem and no solution of Brocard's problem.

The **strongest preserved few-prime conclusion is the arbitrary-$a$ family**, not just its $a=4$ specialization. In particular, the preserved $a=8,r=1$ certificate gives $n\le1957$, sharper than the selected R2 $a=4$ range $n\le6531$. I do not claim an optimization over all $a$.

### Evidence and dependency crosswalk

All six preserved input hashes were checked locally and match the brief. The distinctions below are material.

| Label | Exact evidence used | Status and limitation here |
|---|---|---|
| E-R1 | `round-01-invariants/candidates/m2/m2-structural-proof.md`, SHA-256 `a1647c69e860ffc6149a29885d4b691acc2a06d68f740a839e2ac571f70f1349` | Accepted **partial** mathematical input, never operationally ingested. One-witness normalization, block allocation, and 2-adic split only; its finite check is not global. |
| E-R2a | `.ultramath/smx7fgh1w/m1/proof.md`, SHA-256 `7acabc9b3d3bf3d025fc6dbfc4d552e345b3ce82862b030b41256e04c065d794` | Accepted scoped arbitrary-$a>2$ bound, $a=8$ few-prime bound, exact search through 1999, and subset machine through 29. Its complement prose is false and unused. |
| E-R2b | `round-02-analytic/candidates/m2/report.md`, SHA-256 `bc6b8eb1f171be8afe2e781cce9301ad7405d2d6a844bfd52e5eaf5d3bf26438` | Selected R2, normalized and applied **only for its bounded card**: the sharper $a=4$ bound, fixed-$k$ bound, exact classifications through 64/6531, and valuation normalization. |
| E-L | `round-02-analytic/verification/lead-review.md`, SHA-256 `d3cad55f3bba2b0c93305e79bead81a346cd2ced7cdbbfabc1d3d8eff6146b7c` | Source correspondence review, not fresh-context independence or a Brocard proof. |
| E-M | `.ultramath/smx7ghtf8/m1/audit.md`, SHA-256 `717d69067d7b460fde0352594b9c6d73be753acceab42020642cc85da15cf776` | Separate observational confirmation and complement counterexample; not admission or code approval. |
| S-N | Naciri 2025 A71 PDF, SHA-256 `5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31` | Lemmas 1–2 and Theorem 1, pp. 3–5, read for hypotheses. Its printed $4e^2 9^8<10^9$ is false. No Berndt–Galway computation is replayed or needed below. |
| M | Sections 1–4 below | My self-contained algebra and derivations from the stated classical inequalities. Not a new formalization. |
| C | `exact_control.py` and retained output | My newly written standard-library exact finite/rational control; no member code imported. |

The classical inputs are $(n/e)^n\le n!$ $(n\ge1)$ and the Chebyshev **upper** estimate $\pi(t)\le3t/(2\log t)$ $(t\ge2)$. The former enters both analytic bounds; the latter enters only Lemma A. The faulty printed Chebyshev lower endpoint at $t=2$ is unused. No ABC statement is used. Neither R1 nor R2 establishes Brocard, and R2's bounded-card application is not promoted here.

## 1. One original witness: coprime and valuation invariants

**Proposition 1 (E-R1/E-R2b; derivation checked).** A solution with $n\ge2$ has $n\ge4$ and odd $x=2a+1$, $a\ge1$. With $b=a+1=(x+1)/2$, $s=v_2(n!)$,
\[
n!=4ab,\qquad b-a=1,\qquad\gcd(a,b)=1.                 \tag{N}
\]
Conversely, positive consecutive $a,b$ with $ab=n!/4$ reconstruct $x=2a+1$ and (B). Moreover,
\[
\{v_2(x-1),v_2(x+1)\}=\{1,s-1\}.                         \tag{V2}
\]
For each odd $p\le n$, with $q_p=p^{v_p(n!)}$, there is a unique $\varepsilon_p\in\{\pm1\}$ such that
\[
x\equiv\varepsilon_p\pmod{q_p},\qquad q_p\mid x-\varepsilon_p. \tag{VP}
\]
These signs coexist for one $x$. A unique $\delta\in\{\pm1\}$ also satisfies $v_2(x-\delta)=s-1$ and $v_2(x+\delta)=1$.

*Proof.* For $n\ge2$, $x^2-1=n!$ is even and positive, so $x$ is odd and at least 3. Substitution of $x=2a+1$ gives (N), and consecutive integers are coprime. Since $v_2(ab)=s-2$ and one of $a,b$ is odd, (V2) follows. It also forces $4\mid n!$, excluding $n=2,3$; $n=1$ is directly impossible. An odd prime cannot divide both $a,b$. Thus its full Legendre block divides exactly one of $a,b$, hence exactly one of $x-1,x+1$ (halving affects no odd prime). The converse in (N) is immediate. $\square$

The existential analytic sign $\varepsilon$ used later selects one side for a size restriction. It need not equal $\delta$ and need not equal any $\varepsilon_p$. All these signs are calculated from the same $x$; none introduces a fresh solution.

**Adversarial sign controls.**

* $(n,x)=(5,11)$: $x-1=10$ is squarefree but $x+1=12=2^2\cdot3$ is not. The squarefree theorem applies existentially; the both-signs upgrade is false.
* $(n,x)=(4,5)$: $x-1=4$ has $\omega=1$, whereas $x+1=6$ has $\omega=2$.
* At $(7,71)$, $71\bmod15=11$, neither $+1$ nor $-1$. Thus (VP) cannot be collapsed to one uniform sign at an arbitrary composite modulus $15\mid315$. Componentwise prime-power signs are essential.
* At $n=6,x=5$, $\gcd(x-1,x+1)=2$, but $(x-1)(x+1)=24\ne720$. Congruence and gcd conditions without the product/size condition do not reconstruct a solution.

### Exact all-subsets form, and the complement counterexample

Fix $n\ge4$, write $s=v_2(n!)$, and let $O=n!/2^s=\prod_{j=1}^q p_j^{e_j}$. For each subset $J\subseteq\{1,\dots,q\}$, set
\[
S_J=\prod_{j\in J}p_j^{e_j},\quad T_J=O/S_J,\quad
 A_J=2S_J,\quad B_J=2^{s-1}T_J.                         \tag{M}
\]
**Solutions for this $n$ are exactly the subset candidates with $|A_J-B_J|=2$, via $x=(A_J+B_J)/2$.** Necessity follows from Proposition 1 by taking $S_J$ to be the odd part of the factor of 2-adic valuation one. Conversely, $A_JB_J=n!$; the difference condition makes $(A_J,B_J)=(x-1,x+1)$ in one order.

At $n=4$, $O=3,s=3$. The actual solution uses $S=3$:
\[
(A,B)=(6,4),\qquad |A-B|=2,\qquad x=5.
\]
Its complementary subset has $S=1,T=3$, hence
\[
(A,B)=(2,12),\qquad |A-B|=10,
\]
which is **not** a solution presentation. Therefore complementing the odd-prime subset does **not** switch a given solution into an opposite 2-adic presentation. This refutes only that isolated prose assertion. It does not reject (M): the all-subsets theorem enumerates every $J$ and tests the exact difference, including both passing and failing complementary candidates.

## 2. The two divisor bounds, with hypotheses intact

**Lemma A (maximum exponent; E-R2b/S-N).** If $n\ge2$, $X>1$, $X\mid n!$, then every prime divisor is at most $n$ and
\[
X\le n^{K(X)\pi(n)}\le e^{3nK(X)/2}.                    \tag{A}
\]
Indeed there are at most $\pi(n)$ prime divisors, each base is at most $n$, and each exponent is at most $K(X)$; then use the stated Chebyshev upper estimate. Divisibility and $n\ge2$ are indispensable.

**Lemma B (few distinct primes; E-R2a/E-R2b/S-N).** If $X>1$, $X\mid n!$, $\omega(X)=t\ge1$, and $a$ is a positive integer, then
\[
X\le n^{n/a}(at+1)^{nt}.                              \tag{Bdiv}
\]
Legendre's formula gives $\alpha_p=v_p(X)\le v_p(n!)\le n/(p-1)$, **not** $n/p$. For $p\le at+1$, the exponent sum is at most $nt$; for $p>at+1$, it is at most $n/a$. Bounding the two products gives (Bdiv). If $\omega(X)\le r$, replace $t$ by $r$ because the right side is monotone in $t$.

For a solution with $n\ge4$, $x\ge5$ and both $d=x-\varepsilon>1$. Also $d\mid n!$ and, for $x\ge3$ and either sign,
\[
n!=(x-\varepsilon)(x+\varepsilon)\le2(x-\varepsilon)^2=2d^2. \tag{C}
\]
The two differences are $(x-1)(x-3)$ and $(x+1)(x+3)$.

## 3. Quantitative fixed-parameter consequences

### 3.1 Fixed exponent cap

**Theorem A.** Fix $k\ge2$. If (B) has some sign with $q=K(x-\varepsilon)<k$, then $n\ge4$ and
\[
 n\le2^{1/n}e^{3q+1}\le2^{1/n}e^{3k-2}
 \le2^{1/4}e^{3k-2}.                                   \tag{KA}
\]
Apply (A), square, use (C) and $(n/e)^n\le n!$, then take the $n$th root. The last step uses $n\ge4$. Thus each **fixed** $k$ gives finitely many pairs $(n,x)$.

| Cofactor hypothesis, some sign | Integer cutoff | Exact finite classification |
|---|---:|---|
| $K(d)\le1$ (squarefree, $k=2$) | $n\le2^{1/4}e^4<65$, so $n\le64$ | $(4,5),(5,11),(7,71)$ |
| $K(d)<7$ (7-free, $k=7$) | $n\le2^{1/4}e^{19}<10^9$ | **No new exhaustive search claimed** |
| $K(d)<k$, any fixed $k\ge2$ | (KA) | Finite for that fixed $k$ only |

My exact rational control certifies the first two displayed numerical inequalities and independently searches $0\le n\le6531$. All three square hits have a squarefree cofactor, proving the squarefree row. The 7-free numerical bound does not assert a search through that range.

### 3.2 Fixed number of distinct primes

**Theorem B (arbitrary-$a$ form).** Fix $r\ge1$. If some sign has $\omega(x-\varepsilon)\le r$, then for **every integer $a>2$**, $n\ge4$ and
\[
 n\le2^{a/(n(a-2))}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}
 \le2^{a/(4(a-2))}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}.         \tag{RB}
\]
Apply (Bdiv) with $r$, (C), and Stirling. Rearrangement requires $a>2$; $a=2$ is excluded and a limit as $a\to2$ proves no finite bound. Any two choices may be combined by taking the minimum of their right sides.

| Choice | Same-$n$ bound | Uniform bound for $n\ge4$ | $r=1$ consequence |
|---|---|---|---|
| $a=4$ (selected E-R2b) | $n\le2^{2/n}e^2(4r+1)^{4r}$ | $n\le\sqrt2e^2(4r+1)^{4r}$ | $n\le6531$ |
| $a=8$ (E-R2a) | $n\le2^{4/(3n)}e^{4/3}(8r+1)^{8r/3}$ | $n\le2^{1/3}e^{4/3}(8r+1)^{8r/3}$ | $n<1957.86801$, so $n\le1957$ |

For $a=8,r=1$, exact rational checks give
$2<(63/50)^3$, $3<(29/20)^3$, and $9<(21/10)^3$, hence
\[
2^{1/3}e^{4/3}9^{8/3}<195786801/100000=1957.86801<2000.
\]
Thus $n\le1957$ is the sharper synthesized prime-power range, while $n\le6531$ is the exact selected-R2 range. The independent search through 6531 and the cofactor table give
\[
\boxed{(B)\ \land\ \exists\varepsilon\in\{\pm1\}:\omega(x-\varepsilon)=1
 \quad\Longleftrightarrow\quad(n,x)=(4,5)}
\]
for positive integer pairs. Only $(4,5)$ among the searched hits has such a cofactor. This is a conditional classification, not an unrestricted solution-set theorem.

The source's looser parameter $l$ with $\omega<l$ should not be confused with $r=l-1$. At $l=2$ its printed formula uses $4e^2 9^8$. Since $e>5/2$,
\[
4e^2 9^8>25\,9^8=1,076,168,025>10^9,
\]
so the printed inequality $4e^2 9^8<10^9$ is false. My control separately certifies the weaker repair $\sqrt2e^2 9^8<10^9$ from $n\ge4$, as well as the much sharper $a=4,r=1$ and $a=8,r=1$ bounds above. No old or new $10^9$ computation is an ingredient.

### Exact cofactor table from the independent search

| $n$ | $x$ | $x-1$, $(K,\omega)$ | $x+1$, $(K,\omega)$ | $s$ | $(v_2(x-1),v_2(x+1))$ |
|---:|---:|---|---|---:|---|
| 4 | 5 | $2^2$, $(2,1)$ | $2\cdot3$, $(1,2)$ | 3 | $(2,1)$ |
| 5 | 11 | $2\cdot5$, $(1,2)$ | $2^2\cdot3$, $(2,2)$ | 3 | $(1,2)$ |
| 7 | 71 | $2\cdot5\cdot7$, $(1,3)$ | $2^3\cdot3^2$, $(3,2)$ | 4 | $(1,3)$ |

## 4. What combines, and the first remaining obstruction

For each individual solution, Proposition 1 and (V2)/(VP) hold simultaneously. If that same solution additionally has a restricted cofactor, Theorem A or B applies without changing witnesses. Consequently, within each fixed-$k$ or fixed-$r$ branch, one obtains both the finite range and the complete valuation allocation. The branches are existential and conditional; their conjunction with the invariant does not enlarge the branch to every solution.

The quantifier distinction is exact. The proved statements have the form
\[
\forall k\ge2\ \forall (n,x)\ \big[(B)\land\exists\varepsilon\,K(x-\varepsilon)<k
 \ \Longrightarrow\ n\le B_k\big],
\]
and similarly $\forall r\ge1$ with $B_{a,r}$ for each fixed $a>2$. Every individual integer $d$ trivially has *some* parameters $k=K(d)+1$ and $r=\omega(d)$. But this yields only
\[
 n\le2^{1/4}e^{3K(d)+1},\qquad
 n\le2^{a/(4(a-2))}e^{a/(a-2)}(a\omega(d)+1)^{2a\omega(d)/(a-2)},
\]
which still involve the unknown cofactor. Replacing those quantities by parameters that grow with $n$ is not a uniform finite range. Nor does $\omega(d)\le\pi(n)$ help: substituting $r=\pi(n)$ leaves an $n$-dependent inequality.

The first missing bridge is therefore:
\[
\exists\text{ fixed }k\ (\text{or }r,a>2),\ N_0\ \forall\text{ solutions with }n>N_0:
 \exists\varepsilon\text{ satisfying the corresponding cofactor restriction}. \tag{GAP}
\]
A fixed global $N_0$ alone is not enough unless all larger $n$ are covered. Alternatively, a new global Archimedean bound for consecutive coprime $a,b$ with $ab=n!/4$ would suffice. The all-subsets machine supplies exact algebraic coverage but exponentially many candidates and no size bound; CRT-compatible local signs need not produce an integer of size $\sqrt{n!+1}$. Accordingly, the R1/R2 evidence does **not** combine beyond reuse of the same witness inside restricted branches. It does not establish (GAP) or Erdős 398.

## 5. Controls actually run, hashes, and unexecuted checks

Run from `.ultramath/smx7hieol/m1`:
```sh
PYTHONDONTWRITEBYTECODE=1 python3 exact_control.py \
  > exact-control.stdout 2> exact-control.stderr
```
Python 3.12.14 exited 0; stderr was empty. The final script uses exact integers and `Fraction`. It derives an upper enclosure for $e$ from the series through $j=10$ and the geometric tail $(1/11!)\sum_{t\ge0}12^{-t}=12/(11\cdot11!)$, and clears the square/fourth-root inequalities rationally. No displayed decimal is a basis for a cutoff.

The executed control:
* certified $n\le64$, $n\le6531$, the 7-free bound below $10^9$, the $a=8$ rational cutoff, the source comparison error, and its stated repair;
* exhaustively tested squares for $0\le n\le6531$, finding exactly $(4,5),(5,11),(7,71)$;
* checked the same-witness valuations and cofactor table on those hits, the sign counterexamples, and the composite-modulus example;
* enumerated all $2,890$ subset candidates for $4\le n\le29$, obtaining the same hits, while distinguishing the failing $n=4$ complementary candidate.

Retained output is `exact-control.stdout`, `exact-control.stderr`, and `exact-control.exitcode`; final hashes are in `SHA256SUMS.txt`. These are new finite checks, not a fresh $10^9$ computation and not an unrestricted proof.

**Not run or not established:** no Lean file was authored or compiled (the proofs above are checked mathematical prose, not formalized theorems); no R1/R2 author script was imported or replayed; no external Berndt–Galway search was replayed; no general Chebyshev or Stirling theorem was newly formally verified; no uniform fixed-$r/k$ coverage was searched for or proved. The canonical `FormalConjectures/ErdosProblems/398.lean` was not edited, and this candidate makes no admission, assessment, ledger, journal, or release claim.
