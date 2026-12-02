# Erdős #935(iii) · Fixed defects in consecutive products

## Run directive

1. **Lead.** Freeze exactly the profile $(1,1,10)$ inside the Mahler
   family $n=8y^2$, $n+1=x^2$, $n+2=10z^2$ with $x,y,z$ positive
   integers and $\gcd(z,10)=1$. The first-round domain has no height
   cutoff. Its objective is effective coverage of this already finite
   slice, using the retained genus-one reduction.
2. **Producer.** Return the quartic and guarded inverse in `quartic.md`
   and the controls in `lifts.json`. Key a source row by the literal start
   $n$ and $(x,y,z)$, and keep any unresolved quartic point by $(y,Y)$.
   Record the scope of any effective completeness result. The valid row $(x,y,z)=(3,1,1)$ must give
   $(y,Y)=(1,15)$ and literal defects $(1,1,10)$.
3. **Independent check.** Recover positive integer square roots and
   factor the three literal sites. The $y=6,x=17$ control gives
   $(288,289,290)$ and $(n+2)/10=29$, so it fails the square lift and
   has third defect $290$. One person may use both paths if the checker
   uses direct factorization and substitution. Return `review.md` with a complete
   list of starts for this slice or the first missing effective
   completeness input.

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

Choose the realized profile $(1,1,10)$ and the original Mahler Pell family
$n=8y^2$, $n+1=x^2$, $x^2-8y^2=1$ with $y>0$. Ask whether the case
where $(n+2)/10=z^2$ admits an explicit list of all starts. The equations are $x^2-8y^2=1$ and
$5z^2-4y^2=1$, retaining $\gcd(z,10)=1$ and positivity. Apply the
ODskills structural-invariants and bottleneck methods to reconstruct the
literal $n$ and compare the two orbit descriptions before choosing a complete
point method. Stop at a checked model and its first missing arithmetic
obligation for this specific slice. Other kernels of $(n+2)/10$ and other
pair families stay as quantified parts of the original fixed-profile target.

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
3. **Check the selected Pell slice.** Lift simultaneous solutions with
   $x,y,z>0$ and $\gcd(z,10)=1$ to the literal triple
   $(8y^2,x^2,10z^2)$. Verify the two equations recover consecutiveness
   and that the last term has defect exactly 10. The reverse direction
   uses the chosen Mahler form and the square assumption on the last
   cofactor. Classify this guarded slice before testing different kernels
   or defect triples.
4. **Separate finiteness from listing the starts.** Put $Y=5xz$. The control $(x,y,z)=(3,1,1)$ maps to $(y,Y)=(1,15)$. The two equations give $Y^2=5(8y^2+1)(4y^2+1)$. The quadratic factors have simple, disjoint roots, so the smooth completion of this double cover has genus one. Siegel’s theorem gives finitely many integral $(y,Y)$, and a fixed positive $y$ determines at most one positive $(x,z)$. This already supplies finiteness for the selected slice. Listing its starts requires an effective completeness argument and the reverse checks in step 3. The larger profile still allows other powerful cofactors. [Siegel’s theorem for integral points](https://www.math.canterbury.ac.nz/~f.voloch/Pdfs/siegelams.pdf)

## Controls and decision

- Positive control. $(x,y,z)=(3,1,1)$ must reconstruct $(8,9,10)$, with
  individual defects $(1,1,10)$ and exact product defect 5.
- Adverse control. The next Pell pair $(288,289)$ completes to 290, whose
  third defect is 290. An adapter that only tests divisibility by 10 would
  wrongly accept this completion.
- Qualitative finiteness on this slice follows from intermediate check 4. An explicit
  classification identifies its starts. An
  unbounded family with the original fixed profile refutes part (iii).
  A single occurrence or an incomplete point list records a finite
  result. A failed guard exposes a mismatch to fix before reuse.

## Using ODskills and SnakeMath

Use `lamport-plus` to record the two reductions and their downstream
quantifiers, `derive-structural-invariants` to check the simultaneous
Pell lift and its map to the quartic, and `audit-computational-evidence` for any integral-point
certificate. Pin `935.lean` and its `367.lean` dependency at `339eb89`.
A custom producer would consume the two guarded equations and return
point candidates, excluded cases and the proof or missing input for
coverage. The independent checker verifies consecutiveness and factors
the three source integers directly. Keep the $(8,9,10)$ and
$(288,289,290)$ decisions with the replay.

In a later `snakemath/campaign-v1` Mathfile, bind the exact slice revision
and hash the model, checker readback and certificate as members.
From the local packet directory use
`snakemath --mathfile Mathfile.yaml validate`,
`snakemath --mathfile Mathfile.yaml plan` and
`snakemath --mathfile Mathfile.yaml run --dry-run`. The Pell arithmetic
requires a custom adapter. Package a bounded roster as finite evidence.
A reviewed argument for an explicit list of all starts requires its own
claim and coverage check. Once the selected checked artifacts are ready,
`snakemath --mathfile Mathfile.yaml run --directory results` packages them.
Read back with `snakemath --mathfile Mathfile.yaml packet verify results/research.zip`.
[SnakeMath evidence scope and packaging](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Return the fixed-profile coverage argument, the two-way simultaneous Pell
lift, and either a complete classification of the chosen slice or its first
missing input. Record the unaddressed profiles and pair families.
