# Lead review of corrected R3 candidate `smx7hieol/m1`

## Retained and excluded material

Retain the exact `synthesis.md` whose hash is
`d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72`.
The lead did not author it. This is non-author review in the current
conversation, not fresh-context or completely independent mathematical
qualification. R1/R2 evidence is inherited only for the explicit bounded
claims in the source crosswalk.

Do **not** qualify the earlier R3 m2 return. Its historical host acceptance
could not be revoked with a second verdict because no submission waited for a
verdict, but its `superseded/01-m2-algebraic-gap/` record explicitly rejects it
as a self-contained derivation before review/application. Its small exact
controls and valid complement example remain usable observations, not a
retained proof. Monitor `smx7hk3ik/m1` and shadow `smx7hjp6p/m1` produced
complete readable files but stopped/exhausted without submitted solutions.
Lead review of those files is not a fabricated accepted shadow or monitor
verdict.

## Mathematical crosswalk

### Same original witness

For positive solutions of $n!+1=x^2$, replace $x$ by $|x|$ if needed. For an
actual solution $n\ge2$, $x$ is odd. The consecutive coprime factorization
$a=(x-1)/2$, $b=(x+1)/2$ gives $b-a=1$, $\gcd(a,b)=1$, $ab=n!/4$; hence
$4\mid n!$, which excludes $n=2,3$. Direct evaluation excludes $n=1$ (and
optional $n=0$). Conversely, positive consecutive integers with
$ab=n!/4$ recover $x=2a+1$ and the original equation. The report correctly
retains a particular original pair $(n,x)$ through these transformations.

Each complete odd-prime Legendre block $q=p^{v_p(n!)}$ belongs to one
cofactor, and for $s=v_2(n!)$, the two valuations are $\{1,s-1\}$. The unique
high-2-adic sign $\delta$ is not automatically the bounded-cofactor sign
$\varepsilon$ or any prime-block sign. The examples
$K(10)=1,K(12)=2$, $\omega(4)=1,\omega(6)=2$ prove that the existential
condition cannot become a both-sign condition. They are valid on actual
solutions, not unrelated countermodels.

For fixed $n\ge4$, writing $O=n!/2^s$ and $O=ST$, every odd-block subset gives
$A=2S$, $B=2^{s-1}T$. Actual solutions are exactly those with $|A-B|=2$ and
$x=(A+B)/2$. Product equality and the difference condition recover
$x^2-1=n!$. Complementing $S$ does not switch the coefficient labels: both
complements retain the same valuation pattern $(1,s-1)$ and need not preserve
the difference condition. The concrete $(6,4)\mapsto(2,12)$ example is a
counterexample only to the isolated switching assertion, not to all-subsets
enumeration. Likewise $71\equiv11\pmod{15}$ blocks a single composite-modulus
sign despite the componentwise signs at $9$ and $5$.

### Fixed exponent cap

The imported elementary maximum-exponent estimate is guarded by
$X>1,X\mid n!,n\ge2$. Its prime-support/count step is sound; only the stated
classical Chebyshev upper estimate supplies
$X\le e^{3nK(X)/2}$. The report does not rely on Naciri's faulty lower
Chebyshev endpoint. With $q=K(x-\varepsilon)\le k-1$, $x\ge3$,

$$(n/e)^n\le n!\le2(x-\varepsilon)^2\le2e^{3nq}\le2e^{3n(k-1)}.$$

Taking positive $n$th roots gives
$n\le2^{1/n}e^{3q+1}\le2^{1/n}e^{3k-2}\le2^{1/4}e^{3k-2}$ for $n\ge4$.
The displayed $q$-form in the candidate is therefore correct.
At $k=2$, $n\le64$ and exact finite search produces the three squarefree-branch
classifications. The separate $k=7$ numerical range is not claimed as a newly
searched domain.

### Fixed number of distinct primes, including the corrected $e^n$ step

For $X>1,X\mid n!$ and $t=\omega(X)$, Legendre's inequality
$v_p(n!)\le n/(p-1)$ and splitting at $at+1$ give
$X\le n^{n/a}(at+1)^{nt}$. Monotonicity permits replacing actual $t$ by a fixed
upper bound $r$. With $C=ar+1$, the factorization and lower Stirling estimate
give for $a>2$

$$(n/e)^n\le2n^{2n/a}C^{2nr}.$$

Dividing by $n^{2n/a}$ and multiplying by $e^n$ gives the required corrected
intermediate statement

$$n^{n(1-2/a)}\le2e^nC^{2nr}.$$

The outer positive power $a/[n(a-2)]$ is well-defined and gives

$$n\le2^{a/(n(a-2))}e^{a/(a-2)}C^{2ar/(a-2)}.$$

The left exponent identity is exact. The factor $e^{a/(a-2)}$ is a permitted
(looser) choice, even though a sharper $e$ variant is also possible; it is not
mistakenly presented as an optimal bound. Since $a>2$ and $n\ge4$, the first
factor is at most $2^{a/[4(a-2)]}$. At $a=4$ the familiar
$n\le2^{2/n}e^2(4r+1)^{4r}$ follows. At $a=8,r=1$,
$2^{1/3}e^{4/3}9^{8/3}<1957.86801$ by strict rational cube-root upper bounds,
hence integer $n\le1957$. This sharpens the separate $a=4,r=1$ range
$n\le6531$, without conflict or an assertion of optimization over $a$.

The retained exact control enumerates every integer $0\le n\le6531$, using
exact `isqrt` then equality, and records only $(4,5),(5,11),(7,71)$. Exact
trial factorization of both small cofactors shows that only $(4,5)$ has a
prime-power side. That completes the stated **existential** prime-power
classification, not global Brocard. It also enumerates all $2{,}890$ subsets
for $4\le n\le29$, again finding only those three. No larger asymptotic
coverage follows.

### Source metadata warning

The retained monitor notes that `plan.source.path` names the prior R2 report
whereas `plan.source.sha256` is the R3 statement/revision hash. They are not
used here as a matching-file receipt. In the frozen harness convention the
former is an external source locator while the actual locked
`source.member` is `statement.md`, whose identity is checked by SnakeMath.
The distinction should remain explicit in reports and any future reader
interface; it is not silently repaired by rewriting the frozen R3 card.

## Checks actually performed by the lead

- `sha256sum -c` in m1: all seven submissions and retained controls passed.
- Replayed m1 exact control from an outside-member copy: exit 0 and
  byte-identical output, including all-integer square search and 2,890 subset
  candidates. Its artifact hashes are unchanged from those later submitted.
- Replayed R3 m2's own small control separately: exit 0 and byte-identical
  output. That confirms its finite examples but is **not** accepted as a
  general proof of its false rearrangement.
- Replayed the shadow's independent standard-library control from its original
  path: exit 0, reproducing the exact 0..6531 and all-subset outputs. An initial
  attempted relocation changed `Path(__file__).parents[3]` and failed to find
  the sources; those diagnostics are preserved and are not counted as a
  successful replay. The original bytes were not altered to conceal that
  dependency.
- Replayed the shadow's algebraic countercheck: exit 0. Exact $e<11/4$ proves
  $(1000/e)^{750}>(4000/11)^{750}>2\cdot9^{2000}$. Here $n=1000$ is only an
  algebraic test, not a claimed Brocard solution.
- The closing monitor's final checksum manifest passed. It independently
  noticed the same algebraic gap and status distinctions, but lacked a
  submission for `ultramath_verdict`; its README-like report is evidence read
  by the lead, not a completed monitor acceptance.

## Limitations

The new text proof was not compiled in Lean. Governed native assurance remains
`NOT_RUN`. Classical Chebyshev/Stirling results are used as stated elementary
inputs rather than reproved formally. No cutoffs are upgraded to an asymptotic
cofactor cover. The untouched canonical declaration still contains `sorry`.
No $10^9$ replay, Berndt–Galway rerun, weak-ABC import, admission, release or
owner acceptance is claimed. Qualification, if performed below, concerns only
this exact scoped R3 card and corrected return.
