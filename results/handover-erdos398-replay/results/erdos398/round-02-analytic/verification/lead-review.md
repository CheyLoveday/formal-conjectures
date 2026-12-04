# Lead semantic review: `smx7fgh1w/m2`

## Verdict and boundary

Accept the exact report bytes identified by the normalization receipt for the
**conditional** fixed-cofactor bounds, their finite classifications, and the
common-witness valuation allocation. Do not accept a global finiteness theorem
or a solution of Brocard's problem. The canonical target is outside this card;
this card asks only for the scoped analysis in `campaign/statement.md`.

The lead did not author the member candidate. This is a non-author review in
the current conversation, not a fresh-context independent approval. The lead
read Naciri A71 pp. 2--5 and the candidate in full, derived the implications,
and chose separate exact controls. Shadow and monitor reports remain separate.
The source PDF hash used by the member was checked, but no claim of a new
literature result or replay of the external Berndt--Galway search is made.

## Mathematical crosswalk

1. Positive integer solutions of $n!+1=x^2$ produce $x^2-1=(x-\varepsilon)
   (x+\varepsilon)$ for either choice of $\varepsilon\in\{1,-1\}$. The condition
   on a restricted cofactor is existential; the report keeps the same original
   pair $(n,x)$ rather than choosing unrelated witnesses for different primes.
   Replacing $x$ by $-x$ handles negative $x$. The values $n=1,2,3$ are not
   squares, so the subsequent $n\ge4$, $x\ge5$ specialization does not omit an
   actual positive solution.
2. If $X>1$ divides $n!$, its prime factors are at most $n$ and its number $r$
   of distinct factors is at most $\pi(n)$. With $K(X)$ the greatest exponent,
   $X\le n^{K(X)\pi(n)}$. Naciri invokes the classical upper Chebyshev estimate
   $\pi(n)\le3n/(2\log n)$ for $n\ge2$; its faulty printed lower estimate at
   $n=2$ is not used. The conclusion $X\le e^{3nK(X)/2}$ is consequently a
   conventionally sourced ingredient, not a new formalized Chebyshev proof.
3. Legendre's formula gives
   $\alpha_p\le v_p(n!)=\sum_j\lfloor n/p^j\rfloor\le n/(p-1)$, not $n/p$.
   Split primes at $ar+1$. The small-prime exponent sum is at most $nr$ and the
   complementary sum at most $n/a$. Therefore
   $X\le n^{n/a}(ar+1)^{nr}$. This proof does not need squarefreeness,
   coprimality, or a fixed upper bound on individual exponents other than the
   displayed Legendre bound.
4. For $x\ge3$, $x^2-1\le2(x-\varepsilon)^2$: the differences are
   $(x-1)(x-3)$ and $(x+1)(x+3)$. With $(n/e)^n\le n!$ and the divisor lemma
   for $K(x-\varepsilon)=q\le k-1$,
   $(n/e)^n\le2e^{3nq}\le2e^{3n(k-1)}$. Taking the positive $n$th root gives
   $n\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}$ for $n\ge4$ and fixed $k\ge2$.
   Thus $n\le64$ in the squarefree branch; no search through the separate
   seven-free range is claimed.
5. With $a=4$, $(n/e)^n\le2n^{n/2}(4r+1)^{2nr}$. Taking the $n$th root,
   $n/e\le2^{1/n}\sqrt n(4r+1)^{2r}$, and squaring yields
   $n\le2^{2/n}e^2(4r+1)^{4r}\le\sqrt2e^2(4r+1)^{4r}$ for $n\ge4$.
   At $r=1$ the real upper bound is $6531.06459\ldots<6532$, so an integer $n$
   is at most $6531$. This is consistent with, and sharper than, another
   member's independently derived weaker $n<2000$ certificate.
6. For $n\ge4$, $x$ is odd and
   $a=(x-1)/2,b=(x+1)/2$ are consecutive coprimes with $ab=n!/4$. Conversely
   positive consecutive integers with that product reconstruct $x=2a+1$ and
   the original equality. Each odd prime-power block $p^{v_p(n!)}$ belongs
   wholly to one cofactor. If $s=v_2(n!)$, the two-adic valuations are
   $\{1,s-1\}$; the componentwise signs are existential and must use one
   original $x$. This does not imply one sign across distinct moduli and does
   not bound $n$.
7. The exact search predicate is precisely `m = isqrt(n!+1)` followed by
   `m*m == n!+1`, over every integer $1\le n\le6531$. Incremental recurrence
   reproduces $n!$, and the equality check rules out a rounded-square root.
   The hits are $(4,5),(5,11),(7,71)$. Integer factorization of their two
   cofactors shows only $(4,5)$ has a prime-power cofactor for some sign and
   all three have a squarefree cofactor. Together with the finite ranges this
   proves only the two filtered classifications in the report. It leaves all
   nontrivial cofactors beyond its hypotheses uncovered.

## Actual lead checks

- Ran `sha256sum -c SHA256SUMS` in the original m2 member root. All four
  entries passed, including the selected PDF. Exit 0 is retained.
- Ran the exact `verify.py` custody snapshot with Python 3.12.14, captured
  stdout/stderr outside the member root, and compared its output byte-for-byte
  to the submitted `verification-output.json`. Both checks exited 0.
- Ran `verification/lead_controls.py` with system Python 3.12.14 and SymPy
  1.14.0. It performs no member imports. It certified the radical bounds by
  squaring/fourth-power comparison, used a separate Taylor sum with geometric
  tail to get $e<2.7185$, and obtained the three integer cutoffs as exact
  rational inequalities. It repeated the full square search using SymPy's
  `is_square` and `integer_nthroot`, factorized each found cofactor, checked
  637 explicit divisor pairs against the integer form of the divisor bounds,
  and checked the three reconstructed consecutive-coprime allocations. It
  exited 0.


## Preserved non-qualifying attempts and caveats

The first two lead-control drafts were not valid checks: one used the wrong
SymPy import, and one used the too-crude bound $e<22/7$ near the squarefree
cutoff. Their stdout/stderr are retained as `lead-independent-controls-attempt-1.*`
and `attempt-2.*`. They are not counted as mathematical failures or evidence.
The successful control uses exact rational estimates, not its diagnostic
floating-point display. The Chebyshev comparison on $2\le n\le100$ is labeled
an empirical control, not a general proof.

The candidate's text proof is not a Lean proof and was not compiled as one.
SnakeMath's governed `observed.native_assurance` remains `NOT_RUN`. A
SnakeMath `QUALIFIED` review concerns this exact card, return bytes and
recorded derivation; it is not admission of the canonical Erdos 398
declaration, a global proof, an owner acceptance, or release authorization.
Uniform coverage by one fixed $k$ or $r$ is still the missing bridge.
