# Erdős #137 · A powerful product of consecutive integers

The [four-factor follow-up](erdos-137-four-factors/README.md) classifies
all product square classes dividing 6 and verifies every integral point
of the selected curve. This card covers the separate length-three search.

The retained length-three population is now exhausted. Each of its 46 gap-one completions and 269 gap-two triples has a verified prime of exponent one. [Rejection certificates and scope](full-closure-review/README.md#why-the-erdős-shortlist-ranks-lower-for-full-closure)

## Run directive

**Catalogue declaration** · `Erdos137.erdos_137` at `339eb89`.

1. **Lead.** Freeze length three with even first factor $a>0$ and the
   46 distinct literal gap-one pairs in the pinned Ledger audit.
   Deduplicate by ordered endpoints and retain every source locator.
2. **Producer.** Apply the two completion branches below. In
   `completion-rows.jsonl`, key each row by the ordered pair and record its
   literal triple, odd half, and either a rejection prime, a full positive
   certificate or the unresolved cofactor. The controls $(8,9)$ and $(675,676)$
   must give odd halves $5$ and $337$, respectively.
3. **Independent check.** Reconstruct the factors directly from each pair,
   then check a rejection prime or combine verified prime powers for a positive witness.
   The control products must have 2-adic valuations $4$ and $3$ and fail
   at exponent-one primes $5$ and $337$, respectively. One person may
   perform both passes if the checker works from the original factors.
   Stop at a certified witness or after every pair is reconciled.
   Return the witness or a roster reconciliation in `review.md`, including unresolved rows.

## Closure target

Decide `Erdos137.erdos_137`. To answer yes, give natural numbers $n,k$
with $k\ge3$ and certify that every prime divisor of
$\prod_{i=1}^{k}(n+i)$ appears with exponent at least two. The first
round seeks one length-three witness with even first factor $a=n+1$.
A negative answer to the full question would require all $n$ and all
$k\ge3$. The statement about many primes of exponent one in long products
is a separate declaration.
[Pinned Lean statements](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/137.lean#L30-L64)

## Existing work and first gap

The criterion reviewed in open upstream PR #8328 checks three odd parts and the
middle integer modulo 4. For an even start $a$, the shared prime 2 is supplied
by both endpoints, exactly one of which has valuation one. Consequently the
other endpoint and the middle must form a positive powerful pair, and
the odd half of the remaining endpoint must be powerful. The Ledger's
28 November audit retained 46 distinct gap-one pairs and bound the actual
endpoints and source locators. The gap is the additional odd-half condition on
the completion of one of those literal pairs. The first round uses the
retained roster as its population.
[Three-term criterion and review](https://github.com/google-deepmind/formal-conjectures/pull/8328) ·
[Ledger inputs, scope, and endpoint keys](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/61a9540b2b05b92c6775342f6ce58cf8ce3108a6/docs/research/p0364-word-atlas-w13/ordered-spectrum/multiplier-pair-check.md)

## First attack

Lock the gap-one rows of the Ledger's retained
`var/powerful-multiplier-pair-audit-20261128/` with `INPUTS.json`. Dedupe
by the literal ordered pair. From a pair $(s,s+1)$ with $4\mid s$, use
$a=s$ and test $u=(s+2)/2$. With $4\mid s+1$, use $a=s-1$ and test
$u=(s-1)/2$, keeping $a>0$. Verify the original factors and product from
any passing $u$, including primality of the factors used in the certificate.
Use the ODskills structural-invariants route for the two-way source map and
the computational-evidence audit for factorization and corpus coverage.
Stop after every distinct retained gap-one pair has a witness, rejection,
or explicit unverified factorization.

### Strategy to test

**Try a short rejection certificate first.** For each odd half $u$, a single prime $\ell$ with $\ell\mid u$ and $\ell^2\nmid u$ settles that row. At the two controls, $\ell=5,337$ respectively. An odd prime cannot divide either of the other two entries, so the checker can also test $\ell\mid P$ and $\ell^2\nmid P$ directly on the literal triple product $P$. This lets the producer stop factoring a rejected row immediately. If no such prime is found, retain the cofactor and seek a complete powerfulness certificate. Handle $u=1$ by the empty prime factorization.

## Intermediate checks

1. **Check the valuation equivalence.** An odd prime can divide at most
   one factor of a length-three product because its pairwise gaps are one
   or two. For an even start, the prime 2 divides both endpoints and
   exactly one has valuation one. Check both implications between the
   original powerful-product predicate and the powerful adjacent pair
   together with the powerful odd half.
2. **Check literal source recovery.** For each pair, preserve which
   endpoint is divisible by four, use the corresponding branch, and
   convert the reconstructed start to the Lean variable $n=a-1$.
   Verify both $a>0$ and that the three factors match the same source row.
3. **Check completion and coverage.** Verify a failing prime directly on each rejected product. For a proposed witness,
   check the full odd-half and source-pair factorizations and independently
   reconstruct the prime powers of the original product. Reconcile accepted, rejected and unresolved rows to
   the 46 distinct pairs. A complete census covers this retained roster.

## Controls and decision

- Positive controls for the join. $(8,9)$ must generate $(8,9,10)$ with
  $u=5$, and $(675,676)$ must generate $(674,675,676)$ with $u=337$.
  In each case the product's 2-adic valuation must be at least two.
- Adverse controls for the decision. The first triple must fail at 5 and the
  second at 337. Reject joins with mixed endpoints. If neither a rejection
  prime nor a complete positive certificate has been verified, keep the row open.
- A fully factored powerful product answers #137 affirmatively. Exhaustion
  without a witness records the result for the frozen roster. Missing
  endpoints or factorizations leave their cases unresolved. An odd-start or
  longer-block extension needs its own source population.

## Using ODskills and SnakeMath

Use `derive-structural-invariants` for step 1 and
`audit-computational-evidence` for the row reconciliation and the product
certificate. Pin the Lean target at `339eb89`, the criterion PR head at
`4679d6b9a985dcf761068fa610d08e7ea5782eaa`, and the Ledger sources and
prepared rows by `INPUTS.json` plus their own byte counts and hashes.
The proposed custom producer returns one decision row per literal pair.
For a rejection, the checker verifies the prime and its exact depth in the
original product. For a positive result it verifies the complete factorizations
of all three factors. A changed prime exponent must fail.
[Criterion source at reviewed head](https://github.com/google-deepmind/formal-conjectures/blob/4679d6b9a985dcf761068fa610d08e7ea5782eaa/FormalConjectures/ErdosProblems/137.lean)

Use a later `snakemath/campaign-v1` selection with the roster's finite claim
revision and the producer and checker artifacts as hashed members.
From the local packet directory use
`snakemath --mathfile Mathfile.yaml validate`,
`snakemath --mathfile Mathfile.yaml plan` and
`snakemath --mathfile Mathfile.yaml run --dry-run`. The roster join and
factorization need their own adapter. Package the checked decisions and unresolved rows with the returned output directory.

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

[SnakeMath separate producer and checker example](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/campaigns/formal-conjectures/p3-followup/README.md#replay-and-skills) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Return a table of original pair locators, completed triples, odd halves,
factorizations or verified failing primes, and unavailable inputs. Preserve an
independently verified certificate if any row gives a witness.
