# Erdős 398 — current checked result

**Status: NOT YET — the full Brocard problem remains open.**

Siege gate: **`NOT YET: the goal #1 is open`.**

The exact target is
$\{n\mid\exists m,\ n!+1=m^2\}=\{4,5,7\}$.
`FormalConjectures/ErdosProblems/398.lean` remains unchanged and contains
`sorry`. No unconditional proof, new counterexample, global-finiteness theorem,
independent admission, owner acceptance or release is claimed.

## Established results

For positive solutions $n!+1=x^2$ (replace integer $x$ by $|x|$), actual
solutions have $n\ge4$. For one fixed solution and
$a=(x-1)/2,b=(x+1)/2$,

$$b-a=1,\qquad ab=n!/4,\qquad\gcd(a,b)=1.$$

The converse is exact. Each complete odd-prime Legendre block lies wholly on
one side, while with $s=v_2(n!)$, the two-adic valuations of $x\pm1$ are
$\{1,s-1\}$. Enumerating all odd-block allocations through
$A=2S,B=2^{s-1}T$ and requiring $|A-B|=2$ exactly reconstructs solutions for a
fixed $n\ge4$. None of these conditions alone gives an Archimedean bound.

Complementation need not preserve the difference condition and does not swap a
given solution's two-adic valuation labels: $S=3$ gives $(6,4)$, while its
complement gives $(2,12)$. This corrects the isolated R2 m1 prose assertion;
it does not affect the all-subsets theorem. A given sign $\varepsilon$ for a
bounded cofactor is existential and need not equal the high-2-adic sign or
another prime-wise sign. In particular $71\bmod15=11$, not $\pm1$.

For fixed $k\ge2$ and one sign with $K(x-\varepsilon)<k$, using the guarded
divisor bound and classical Chebyshev upper estimate,

$$n\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}\qquad(n\ge4).$$

For fixed $r\ge1$ and one sign with $\omega(x-\varepsilon)\le r$, every integer
$a>2$ gives

$$n\le2^{a/(n(a-2))}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}
\le2^{a/(4(a-2))}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}.$$

Crucially, the correct intermediate rearrangement is
$n^{n(1-2/a)}\le2e^n(ar+1)^{2nr}$. The retained proof is primary
`smx7hieol/m1`, not the earlier R3 m2 draft that omitted this factor.

At $a=8,r=1$, exact rational estimates give
$n<1957.86801$, so $n\le1957$. The independent search over every integer
$0\le n\le6531$ finds exactly $(4,5),(5,11),(7,71)$. Therefore, conditionally:

- squarefreeness on some side leaves exactly those three pairs;
- a prime power on some side leaves exactly $(4,5)$.

The all-subsets check through $n=29$ enumerates exactly $2{,}890$ candidates
and recovers the same three pairs. No new search through $10^9$ is claimed.
Naciri's printed comparison $4e^2 9^8<10^9$ is false, but the retained
cutoffs do not depend on it.

## Checks and their scope

The retained corrected proof is [work/r3-source-synthesis.md](work/r3-source-synthesis.md).
The lead's reading is [checks/r3-m1-read.md](checks/r3-m1-read.md), and exact
recomputation is [checks/r3-m1-compute.md](checks/r3-m1-compute.md). A
separately written shadow control reproduced the large finite outputs; a
shadow algebraic control and lead replay verified the rejection of m2's bad
intermediate display. See [checks/r3-algebraic-gap.md](checks/r3-algebraic-gap.md).

Ledger checks: **model** and **compute** on the bounded classification entry;
**compute** on the isolated algebraic refutation. No Lean check was run on this
prose synthesis. Classical Chebyshev and Stirling were not newly formalized.
The external historical $10^9$ search was not replayed and is not used for the
classifications above.

The earlier R3 m2 host acceptance was examined after a shadow finding and is
now explicitly errata-bearing. The host would not accept a second verdict on
an already-accepted report. Through the lead-controlled channel, however, m2
was never reviewed, admitted or applied; its normalized bytes are archived as
an unqualified, rejected derivation. The retained m1 return was normalized,
reviewed, dry-run, applied and exactly replay checked. Shadow and monitor
files were reviewed by the lead but their cohorts stopped/exhausted without
judgeable submissions, so no completed accepted shadow/monitor review is
claimed for R3.

## First remaining obligation

Uniform coverage is still missing: fixed $k,N_0$ or $r,N_0$, independent of
an unknown solution, such that every sufficiently large solution has some sign
satisfying the corresponding $K$ or $\omega$ cofactor restriction. Alternatively
one would need a new global Archimedean bound for the consecutive-coprime
representation. Any fixed result yields solution-dependent parameters, not a
uniform cover. This remains OPEN as ledger entry #8; the conditional results
above do not close it.
