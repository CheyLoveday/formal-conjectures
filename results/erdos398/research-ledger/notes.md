# Work ledger for Erdős 398

## Target and scope

Verify and use structural bounds on $n!=(m-1)(m+1)$ and reliable finite evidence without claiming the full conjecture. Current human-readable status: falsifiable/open per erdosproblems show 398 dated 2025-08-31. Main primary source: Naciri 2025 #A71 and its permitted restricted cofactor bounds; general Brocard remains unsolved.

## Round plan

1. RIGOROUS structural invariants and finite controls, not an unproved shortcut.
2. Reconstructed/analytically derived finite factor-family bounds with documented assumptions and a competing direct attack.
3. Independently check all synthesized results, compute coverage, and delimit the precise unsolved restatement.

## Settled steps from Round 3

1. For an actual solution with $n\ge4$, one fixed pair $(n,x)$ has the consecutive-coprime representation $a=(x-1)/2$, $b=(x+1)/2$, with $ab=n!/4$; complete odd-prime blocks go to one side and the 2-adic valuations of $x\pm1$ are $\{1,v_2(n!)-1\}$. The converse recovers the same solution. All odd-block subsets $A=2S$, $B=2^{v_2(n!)-1}T$ give an exact difference-two characterization, but complementation alone need not preserve that difference and does not swap a given solution's 2-adic valuation labels. See `work/r3-source-synthesis.md`.
2. For fixed $k\ge2$ and some sign with $K(x-\varepsilon)<k$, $n\ge4$ implies $n\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}$. For fixed $r\ge1$ and some sign with $\omega(x-\varepsilon)\le r$, every integer $a>2$ gives $n\le2^{a/(n(a-2))}e^{a/(a-2)}(ar+1)^{2ar/(a-2)}$. At $a=8,r=1$ the exact bound $n<1957.86801$ gives $n\le1957$. Squarefree-some-sign solutions are exactly $(4,5),(5,11),(7,71)$; prime-power-some-sign solutions are exactly $(4,5)$. These remain conditional classifications, not the original unrestricted goal. See `work/r3-source-synthesis.md` and `checks/r3-m1-read.md`.
3. The separate R3 m2 intermediate inequality $(n/e)^{n(1-2/a)}\le2(ar+1)^{2nr}$ is false as general algebra. A verified algebraic control at $n=1000,a=8,r=1$ falsifies it, using $e<11/4$ and exact integers. It is not a Diophantine counterexample. The correct rearrangement is $n^{n(1-2/a)}\le2e^n(ar+1)^{2nr}$, giving the retained fixed-$r$ bound. See `checks/r3-algebraic-gap.md`. The host's prior m2 acceptance cannot be revoked via a second verdict, so this erratum is explicit rather than silently erased; m2 was never reviewed or applied in SnakeMath.

**Current missing bridge:** uniform coverage of all sufficiently large original solutions by one fixed cofactor parameter $k$ or $r$ (existential sign), or a new global Archimedean bound for the consecutive-coprime representation. Finite ranges and local valuation allocation do not establish this. No weak-ABC assumption, new $10^9$ search, Lean proof or global-finiteness claim is recorded.

## Round 4 outcomes

- **Weighted support envelope (selected).** With $W_t=\sum_{j\le t}\log(p_j)/(p_j-1)$, every $X\mid n!$ with $2X^2\ge n!$ has $\log X\le nW_{\omega(X)}$. Both $x-1$ and $x+1$ of every actual solution satisfy the size guard, so both receive the lower support bound. Some sign with $\omega(x-\varepsilon)\le r$ implies $\log n\le1+2W_r+\log(2)/n$. Mertens and Chebyshev give the separate asymptotic lower growth $c\sqrt n/\log n$. See `work/r4-m1-support.md` and its read/compute checks.
- **Coverage/finiteness equivalence.** Eventual fixed-$k$ or fixed-$r$ coverage is equivalent to finiteness of the solution set. Coverage after $N_0$ gives a finite range from the existing fixed-$k$ estimate or new fixed-$r$ estimate; a finite solution set permits vacuous coverage beyond its last solution. Thus entry #8's coverage route cannot avoid the original finiteness question, and no non-vacuous bounded-complexity sign exists on a cofinal sequence of solutions.
- **Other accepted scoped routes.** Independent checks retained a sharper each-sign bound $n<11\,3^{R-1}$ (m4), factorial-kernel/Pell-index invariants (m5), exact Matveev budget obstructions (m2), a guarded Dirichlet fixed-window Wilson-sieve no-go (m3), and odd-height/relaxed-product countermodels plus exact growing budgets (m6). These remain separate bounded-candidate evidence under `../round-04-uniform-coverage/candidates/`; only m1 was selected for the SnakeMath application.

The selected m1 return passed strict non-author review, fresh preflight, dry-run, application and exact idempotent replay. Its generated assessment is `OPEN`, `grounded:false`, `ADMISSION_MISSING`. The first remaining obligation is finiteness of the original solution set, or a different global mechanism that implies it. No canonical theorem edit, admission, release or owner acceptance is claimed.
