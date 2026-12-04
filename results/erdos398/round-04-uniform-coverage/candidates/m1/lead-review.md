# Lead non-author review of selected Round-4 candidate `smx7qu942/m1`

## Selection and boundary

The selected proof is `proof.md`, SHA-256
`5318c7ed7290a5c50d9f8efceac6d266059ce98ae06f6c596725498a54186693`.
The selected return SHA-256 is
`ff62c25f768f3154bb642ab961bc348392b6195d4c4324f045a918b58c5e1c2d`.
The lead did not author the candidate. This is independent non-author review
in the current conversation, not fresh-context approval, Lean proof, Brocard
qualification, admission, release, or owner acceptance.

M1 is selected for one bounded return because it supplies a new exact
factorial-divisor support theorem, its transport to every original solution,
an explicit fixed-$r$ inequality, and a correct coverage/finiteness
quantifier equivalence. The other five accepted primary candidates, the
shadow report and the monitor report are separate evidence and are not joined
into this derivation. In particular, m5's Pell-index asymptotic is not used,
so the requested addition of an explicit general Pell-existence citation to
m5's source map does not affect this return.

## Exact support derivation checked independently

Let $W_t=\sum_{j\le t}\log(p_j)/(p_j-1)$. For $X\mid n!$ with
$t=\omega(X)$, Legendre's formula gives $\alpha_p\le v_p(n!)\le n/(p-1)$.
The weight $\log u/(u-1)$ strictly decreases for $u>1$, so the first $t$
primes dominate every other selection of $t$ primes. Therefore
$\log X\le nW_t$. This step needs neither coprimality nor a unitary-divisor
assumption and correctly extends to arbitrary factorial divisors.

If $2X^2\ge n!$, the elementary estimate $(n/e)^n\le n!$ yields
$\log X\ge nL(n)$, where
$L(n)=(\log n-1)/2-\log(2)/(2n)$. Thus $W_t\ge L(n)$ and $t\ge\rho(n)$.
Deleting the size guard really loses the theorem: at $n=12,X=2$, the
numerical values $2X^2=8<12!$ and $\rho(12)=2$ supply a valid relaxed-model
counterexample, not a Brocard counterexample.

For every actual $n!+1=x^2$ with $n\ge4$, both $d=x-1$ and $d=x+1$ divide
$n!$ and satisfy $2d^2\ge n!$. The same original pair consequently receives
both lower support bounds, with no existential-sign strengthening. If one
sign has $\omega(d)\le r$, monotonicity gives the exact inequality

$$\log n\le1+2W_r+\log(2)/n.$$

The left side increases and the right side decreases in $n$, so the certified
integer $N_r$ is indeed the largest passing integer. The finite controls
certify the transitions, not the general inequality; the preceding algebra
is the proof. The values $N_1=11$, $N_2=33$, $N_{10}=1156$ and
$N_{100}=272800$ were checked against both independent numerical
implementations.

## Asymptotic inputs and growth conclusion

Mertens' first theorem gives $\sum_{p\le y}(\log p)/p=\log y+O(1)$. The AFP
Prime Number Theorem synopsis independently confirms that exact classical
form. The absolutely convergent correction changes it to
$W_t=\log p_t+O(1)$. Elementary Chebyshev bounds, whose form is also exposed
in the cited AFP development, yield $p_t=O(t\log t)$. Since $t\le\pi(n)\le n$,
one obtains $W_t\le\log t+\log\log n+O(1)$, while the support threshold gives
$W_t\ge\frac12\log n+O(1)$. Exponentiating after rearrangement supports the
absolute eventual lower bound
$\min_\varepsilon\omega(x-\varepsilon)\ge c\sqrt n/\log n$.
Small indices are absorbed into absolute constants. This is lower
complexity growth, not an upper coverage result or a bound on $n$.

The exact Theorems 1--2 and fixed-$r$ inequality do not depend on these two
asymptotic imports. The growth corollary and $N_r=O(r^2(\log r)^2)$ do.

## Coverage/finiteness quantifier audit

For the fixed-$r$ predicate, coverage after some $N_0$ lets every such
solution use R-cut, hence every solution has $n\le\max(N_0,N_r)$. Positive
$x$ is determined by $n$, so finiteness follows. Conversely, a finite
solution set permits vacuous coverage by putting $N_0$ above its last
solution. The finite case is therefore handled correctly and is not confused
with a non-vacuous bounded-tail construction.

For fixed $k$, the corrected R3 maximum-exponent estimate and the same size
guard give $K(X)\ge(\log n-1)/3-\log(2)/(3n)$. If $K(X)<k$, then
$n\le2^{1/4}e^{3k-2}$ for $n\ge4$. Coverage after $N_0$ again bounds $n$,
and the converse is again vacuity. The report does not claim that these
predicates are likely, or that finiteness has been proved. Its correct
consequence is only that no bounded-complexity sign exists on a cofinal
sequence of solutions.

## Computational and provenance checks actually performed

- All ten original m1 manifest entries passed independently.
- The standard-library exact rational-interval control was replayed: exit 0,
  empty stderr and byte-identical stdout. It generated all 111,412 divisors
  for $4\le n\le20$, including 58,406 satisfying the size guard, and checked
  the raw weighted inequality as well as the threshold on every size-qualified
  divisor.
- The separately written 70-digit Decimal implementation replayed with exit
  0, empty stderr and byte-identical output. It reproduced every displayed
  $\rho(n)$ and $N_r$ boundary. This is numerical cross-checking only; the
  rigorous certificates come from the exact `Fraction` intervals.
- The interval implementation uses binary range reduction and a positive
  atanh-series tail with outward rounding to denominator $10^{90}$. Its
  $W_{\rho-1}<L\le W_\rho$ and adjacent-$N_r$ pass/fail decisions are proved
  in one direction by exact rational comparisons, not rounded diagnostics.
- The six normalized report/return/artifact custody checks passed. The lead
  mirror was subsequently completed and now also passes all ten entries.

## Unclosed obligations

No finite-$k$ or finite-$r$ uniform upper cofactor cover was obtained. No
finiteness proof, separate global Archimedean bound, new canonical Lean
proof, admission or release is present. The exact support result is retained
because it is valid on its own and sharpens the surviving question to
finiteness or a different global mechanism. SnakeMath qualification and any
application are restricted to this bounded card and this exact selected
return. Native assurance remains `NOT_RUN`.
