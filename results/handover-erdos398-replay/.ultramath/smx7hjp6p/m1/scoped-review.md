# Shadow scoped review: Erdős 398 round-03 source-bound synthesis

## Verdict and audited identities

**Scoped result: the frozen R1/R2 conclusions survive, and the primary finite
controls replay successfully. One local algebraic sentence in primary m2's
candidate is false and should be replaced; the final fixed-$r$ bound is correct
after the displayed repair.** This is a review recommendation, not a
qualification, admission, or release decision.

The principal primary prose artifact audited was
`.ultramath/smx7hieol/m2/candidate.md`, SHA-256
`52c07bc3e87f5977396ae66812b08f9e658d07cd5be09c357058ce21a6d6e41d`.
Its checker was `control.py`, SHA-256
`4cbb5a8c1a1b65c3ba0f614b8523d73192bc9cc3c6df2a70276bade54333aad0`.
The replayed primary m1 checker snapshot was `exact_control.py`, SHA-256
`8686a00b24140540082e9fbd4ac0b5281947860a3baadc813b1c5047ed886a7d`.
At review time m1 had supplied that computational artifact but no prose
candidate; consequently this review makes no claim about later m1 prose.
Exact audited identities are in `primary-snapshot.sha256`.

I completed `independent-precheck.md` and executed `independent_control.py`
**before** opening primary work. This denotes a separately written derivation
and implementation in this run, not a fresh-context or admission-independent
review.

## 1. Bounded claims checked against their complete hypotheses

For positive $n,x$ with $n!+1=x^2$, the condition is on the **same original
witness** and for **some** $\varepsilon\in\{1,-1\}$:

* For each fixed integer $k\ge2$, $K(x-\varepsilon)<k$ implies, for $n\ge4$,
  $$n\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}.$$
  Specializations are $n\le64$ at $k=2$, $n\le1304$ at $k=3$, and the finite
  (unsearched) $k=7$ range below $10^9$. The last step for Lemma A uses the
  stated classical Chebyshev upper estimate; it is not newly formalized here.
* For each fixed integer $r\ge1$, $\omega(x-\varepsilon)\le r$ implies, with
  $a=4$,
  $$n\le2^{2/n}e^2(4r+1)^{4r}\le\sqrt2\,e^2(4r+1)^{4r}.$$
  At $r=1$ this gives $n\le6531$. The preserved $a=8$ route gives
  $n<1957.86801<2000$ for a prime-power cofactor. Its general $a>2$ formula is
  valid; $a=2$ is excluded.
* Together with exact finite searches, these prove only the filtered
  classifications: squarefree-some-sign solutions $(4,5),(5,11),(7,71)$ and
  prime-power-some-sign solution $(4,5)$. They do not cover solutions outside
  their antecedents.

The common-witness normalization is also sound: for $n\ge4$,
$a=(x-1)/2,b=(x+1)/2$ are consecutive coprimes with $ab=n!/4$; each odd prime
power $p^{v_p(n!)}$ lies wholly on one side; and with $s=v_2(n!)$ the two
valuations are $\{1,s-1\}$. These are necessary and (in the consecutive-product
form) reconstructive identities, not an Archimedean bound.

Primary m2's sign table is correct. In particular $(5,11)$ has
$K(10)=1,K(12)=2$, and $(4,5)$ has $\omega(4)=1,\omega(6)=2$. Hence the
existential hypotheses cannot be changed to both signs. The bounded-cofactor
sign also must not be identified with the high-2-adic sign $\delta$.

## 2. Required local correction in primary m2's derivation

After stating the valid divisor and Stirling inputs, candidate Section 2 says
that the few-prime rows yield
$$(n/e)^{n(1-2/a)}\le2(ar+1)^{2nr}.$$
This is **not** the rearrangement of the preceding inequalities and is false as
general algebra. Put $C=ar+1$. The actual inputs give
$$(n/e)^n\le2n^{2n/a}C^{2nr},$$
hence
$$n^{n(1-2/a)}\le2e^nC^{2nr}.$$
Taking the positive power $a/[n(a-2)]$ gives the correct final formula
$$n\le2^{a/(n(a-2))}e^{a/(a-2)}C^{2ar/(a-2)}.$$

My `algebraic_step_control.py` certifies a concrete failure of the intermediate
display without asserting any new Diophantine fact. At $n=1000,a=8,r=1$, an
exact Taylor/geometric-tail estimate gives $e<11/4$, and exact integer
cross-multiplication proves
$$(1000/e)^{750}>(4000/11)^{750}>2\,9^{2000}.$$
Thus the candidate's displayed intermediate inequality fails there. Here
$n=1000$ is an **algebraic test value, not an asserted Brocard solution**. The
finding refutes the inference as written, not the final theorem or (B).
Replacing that one display by the two corrected rearrangements above makes the
self-contained derivation agree with the already frozen R2 proofs.

No other mathematical defect was found in the audited m2 candidate's scoped
claims. Its numerical controls test cutoffs and examples; they do not by
themselves prove the general divisor lemmas, Stirling, or Chebyshev.

## 3. Independent complement and composite-modulus controls

The complement criticism can be made uniformly, not only through a switched
presentation. For $O=n!/2^s=ST$, every subset gives
$$A=2S,\quad B=2^{s-1}T,\qquad v_2(A)=1,\quad v_2(B)=s-1.$$
Complementation gives $A^c=2T,B^c=2^{s-1}S$, so
$v_2(A^c)=1,v_2(B^c)=s-1$: it **preserves the coefficient valuations**. It also
need not preserve $|A-B|=2$. At $(4,5)$, $(A,B)=(6,4)$ has difference $2$ while
its complement $(2,12)$ has difference $10$ and the same valuation labels
$(1,2)$. This rejects only the isolated complement-switching assertion.

My independent checker nevertheless exhausts every subset for $4\le n\le29$
(2,890 candidates), reconstructing exactly the square hits in that range and
checking $A B=n!$ and $x^2=n!+1$. The all-subsets characterization stands.
My exact search over every $1\le n\le6531$ independently found only
$(4,5),(5,11),(7,71)$, with the some-sign filtered classifications above.
Neither computation says anything beyond its stated finite domain.

At the original witness $(7,71)$, $15\mid315$, the odd part of $7!$, but
$71\equiv11\pmod{15}$, neither $\pm1$. The full-block signs are mixed:
$71\equiv-1\pmod9$ and $71\equiv+1\pmod5$. Componentwise signs therefore cannot
be aggregated into a uniform sign modulo an arbitrary composite divisor.

## 4. Executed verification and provenance

Actual commands in this member directory used system Python with bytecode
writing disabled:

```text
python3 independent_control.py                 exit 0
python3 algebraic_step_control.py              exit 0
python3 replay-m2-control.py                   exit 0
python3 replay-m1-control.py                   exit 0
```

The independent output is `independent_control.json`, status `PASS`; its stderr
is empty. The algebraic control output records both exact comparisons and
corrected exponent identities. Both replay stderr files are empty. Replayed
stdout compared byte-for-byte equal to the audited primary logs (`cmp` exit 0);
see `replay.status`. Primary m2's retained manifest also passes, and my
recheck of the five exact snapshot hashes passes.

These primary replays are execution/provenance checks, **not independent proof
by running author code**. The separately written `independent_control.py`
provides the distinct exact reference predicate and full-subset control. No
Lean proof, external $10^9$ replay, general formal proof of Chebyshev/Stirling,
or search beyond the stated bounds was run. The canonical
`FormalConjectures/ErdosProblems/398.lean` was read-only at SHA-256
`bad00332795365b3d3b95594b1b169f4f88b51bd70bf71edd8227bec27bdf26a`; its theorem
still contains `sorry` and was not edited.

Final artifact hashes are in `SHA256SUMS`.

## 5. Status separation and exact residual

R1 remains **partial mathematical evidence only, NOT_INGESTED**. Selected R2
m2's qualification remains confined to its scoped card; that does not ingest
R1 or qualify unrestricted Brocard. Its recorded assessment remains OPEN,
grounded false, ADMISSION_MISSING; owner acceptance is NOT_REQUESTED and
native assurance NOT_RUN. The R2 m1 complement prose error remains isolated
from its valid bounded search and all-subsets theorem.

The missing statement is still uniform coverage: fixed $r,N_0$ (or $k,N_0$),
independent of the unknown solution, such that every sufficiently large
solution has **some sign** with $\omega(x-\varepsilon)\le r$ (respectively
$K(x-\varepsilon)<k$), or a new global Archimedean bound. The trivial
solution-dependent choices (for example $r=\pi(n)$) do not meet this
requirement. No finite search, valuation allocation, subset enumeration, or
conditional fixed-parameter bound above supplies it. Weak ABC is not used,
and no full Brocard/global-finiteness claim is supported.
