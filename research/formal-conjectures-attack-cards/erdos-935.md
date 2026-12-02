# Erdős #935(iii) · Fixed defects in consecutive products

## Run directive

**Catalogue declaration** · `Erdos935.erdos_935.parts.iii` at `339eb89`.

1. **Lead.** Pin the catalogue declaration, Bennett's Theorem 1.2 and the erdos-code application below. Select the Mahler family $n=8y^2$, $n+1=x^2$, with positive integers $x,y$ and exact third defect $d(n+2)=10$. Use $(8,9,10)$ and $(288,289,290)$ as the controls. Keep the literal start and ordered square classes on each row.
2. **Producer.** Write the substitution into Bennett's equations in `transfer.md`. In `lifts.json`, record the squarefree class of $(n+2)/10$ when integral, its square multiplier, and the exact defect of the original third term. Return the decisions for classes $1$ and $29$ and formulate one necessary condition on the varying class.
3. **Independent checker.** Reconstruct the literal integers by substitution, check the two unit differences in Bennett's order, and factor the original terms. Stop after the two labelled controls and a statement of what would bound the remaining classes. Record the cited theorem, finite arithmetic and open family claim separately in `review.md`.

## Closure target

Decide `Erdos935.erdos_935.parts.iii`. For each fixed $\ell\ge2$ let
$P_\ell(n)=\prod_{i=0}^{\ell}(n+i)$ and let $Q_2(N)$ be the product of prime
powers appearing in $N$ to exponent at least two. The statement asks for
$Q_2(P_\ell(n))/n^{\ell+1}\to0$ as $n\to\infty$. For $\ell=2$, a
sequence of unbounded starts with a uniformly bounded exponent-one part of
$P_2(n)$ would refute the target. The affirmative route is to prove finiteness for
every fixed triple of individual exponent-one parts, using the reduction
below. [Pinned Lean statement and definition](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/935.lean#L79-L90) ·
[Definition of the powerful part](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/367.lean#L33-L37)

## Existing work and first gap

Write $d(N)=N/Q_2(N)$ for the squarefree product of primes of exponent one.
The ratio for a fixed $\ell$ is asymptotic to $1/d(P_\ell(n))$. A prime
greater than $\ell$ occurs in at most one entry, so increasing the window
from three entries can remove only primes at most $\ell$ from the
exponent-one part of the first three. For triples the quotient
$d(n)d(n+1)d(n+2)/d(P_2(n))$ is 1 or 2, from sharing the prime 2.
Bounded defects therefore reduce to one fixed triple of defects along an
infinite subsequence. The all-unit profile is the original E364 condition.
A product defect of 1 is the length-three witness sought in the
[#137 card](erdos-137.md). E364's reviewed chart
and exclusions give a workflow whose divisibility and coprimality marks
must be re-established for any non-unit profile.
[E364 source chart](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/e364-global-closure-20261119/ROUND_DECLARATION.md#target-and-exact-operation) ·
[Reviewed scope of exclusions](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/e364-global-closure-20261119/reviews/FINAL_MATH_READBACK.md#1-claim-level-readback)

ASA’s guarded Pell return can carry the anchor $(8,9)$ and the valuation-one marks at 2 and 5 on the site two steps after 8. To recover the exact defect 10 at a returned site, also rule out every further prime of exponent one. [ASA guarded Pell returns](https://github.com/CheyLoveday/ASA/blob/d284ad05e3aacb02edc15540ff305f98ba263fd3/maths/GUARDED_PELL_RETURN.md#input-and-state)

## First attack

Apply the fixed-coefficient uniqueness theorem before doing any point search. For the selected slice $n+2=10z^2$ with $\gcd(z,10)=1$, substitute $(a,b,c)=(10,1,2)$ and $(X,Y,Z)=(z,x,2y)$ into $aX^2-bY^2=bY^2-cZ^2=1$. Bennett's Theorem 1.2 gives at most one positive solution for these fixed coefficients. The start $8$ gives $(X,Y,Z)=(1,3,2)$ and passes the defect guard. This lists every start in the slice. The earlier quartic $W^2=5(8y^2+1)(4y^2+1)$, with $W=5xz$, remains a check on the substitution. [Bennett, Theorem 1.2](https://personal.math.ubc.ca/~bennett/paper14.pdf) · [erdos-code application to complete square-class labels](https://github.com/CheyLoveday/erdos-code/blob/f1a1be593acbcfe16fca87429d4e314f0e7dac27/docs/research/e364-global-closure-20261119/REPORT.md#35-bennett-uniqueness-is-a-real-global-constraint-with-a-sharp-limit)

### Strategy to test

For exact third defect 10 write $n+2=10s^3t^2$ with $s$ squarefree and $\gcd(st,10)=1$. Indeed the cofactor after removing the exponent-one primes is powerful and coprime to 10. Now use $(a,b,c)=(10s,1,2)$ and $(X,Y,Z)=(st,x,2y)$. Each fixed $s$ still allows at most one positive point. A known point with $s\nmid X$ rules out that entire label for this profile. Try this first on $s=29$. Then ask what condition on the actual Mahler orbit would force the set of *admitted* $s$ to be finite. Uniqueness per label alone allows infinitely many different labels.

## Intermediate checks

1. **Reduce the window length.** Work with $n>0$. For each fixed
   $\ell\ge2$, compare $d(P_2(n))$ and $d(P_\ell(n))$. The first is at
   most the second times the product of the primes up to $\ell$, since
   every prime lost by extending the window divides a nonzero difference
   of entries. Thus $d(P_2(n))\to\infty$ suffices for all lengths.
2. **Reduce the defect.** For three entries only 2 can be shared.
   Their defect product is either $d(P_2(n))$ or $2d(P_2(n))$.
   Bounded product defect on an unbounded sequence therefore allows a
   fixed triple of individual defects by finite pigeonhole. Conversely
   each fixed individual triple bounds the product defect.
3. **Check the reverse map.** For a fixed positive squarefree $s$ coprime to 10, a point of the two Bennett equations gives an admitted start if $Z$ is even, $s\mid X$ and $\gcd(X,10)=1$. Put $y=Z/2,\ t=X/s,\ x=Y$. Then $n=2Z^2=8y^2$, $n+1=Y^2$ and $n+2=10s^3t^2$ has exactly the two exponent-one primes 2 and 5. Positivity fixes the signs.
4. **Distinguish a bound on labels from a bound on points.** By uniqueness and the inverse, finitely many admitted $s$ give finitely many starts here. Infinitely many admitted labels give distinct starts since $s$ is the unique squarefree class of $(n+2)/10$. Such a family refutes part (iii) at length three. Finiteness on this Mahler family leaves the other fixed profiles and pair families to be covered.

## Controls and decision

- **Positive.** At $s=1$ the unique point $(1,3,2)$ gives $(8,9,10)$ with defects $(1,1,10)$, product defect 5 and quartic control $(y,W)=(1,15)$.
- **Adverse.** At $s=29$, $(X,Y,Z)=(1,17,12)$ gives the two differences $290-289=289-288=1$. The point fails $29\mid X$, and $290=2\cdot5\cdot29$ has defect 290. Bennett's uniqueness excludes any alternative point at that label, including one with the required divisibility.
- **Decision.** Record one admitted start at label 1 and an all-height rejection at label 29. A proposed filter on further labels must preserve every original start with third defect 10. Supply the first unbounded label condition that it leaves open.

## Using ODskills and SnakeMath

Use `lamport-plus` for the quantified reduction and `derive-structural-invariants` for the ordered coefficients and inverse. Use `audit-computational-evidence` on the two factorization rows. Pin `935.lean` and its `367.lean` dependency at `339eb89`. For a local SnakeMath round, the producer writes the two rows and the checker reads the original triples. Bind both outputs, `transfer.md`, the source revision and evidence hashes to the selected Mathfile. The two arithmetic controls have finite scope. The all-height verdict per fixed label uses the published theorem and its checked substitution.

Run `snakemath --mathfile Mathfile.yaml validate`, `snakemath --mathfile Mathfile.yaml plan` and `snakemath --mathfile Mathfile.yaml run --dry-run`. To package the checked files, use the commands below and verify the ZIP in the returned directory. [SnakeMath evidence scope and packaging](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Handoff

Return the coefficient-to-start map, controls for labels 1 and 29, and the remaining estimate on varying $s$. Keep the other starting families and defect profiles visible in the statement of scope.
