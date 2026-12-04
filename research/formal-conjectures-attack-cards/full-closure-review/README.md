# Full-closure selection · 4 December 2026

**Pick OEIS A399995.** The full declaration asks whether the sequence of
earlier-pair counts avoids both 5 and 9 at every positive index. Among
the problems reviewed against the project's existing work, this has the
shortest proof route I can substantiate. The recurrence, induction seed,
and implication from one precise record bound are in hand. The bound on
the generated sequence is open. Relative tractability is a research
judgment. [Current upstream declaration](https://github.com/google-deepmind/formal-conjectures/blob/4a79bdd806e91fa43e1c941ed45da245305c145e/FormalConjectures/OEIS/399995.lean#L114-L123) ·
[OEIS source](https://github.com/oeis/oeisdata/blob/69300b2bf22e51f574b763b527edd1b8f7a8fde7/seq/A399/A399995.seq)

## The one proof obligation

Let $D_t$ count distinct positive values in the first $t$ positions of
the actual sequence, and $M_t$ its maximum. At any new record
$w=a_{t+1}>M_t$ with $t\ge64$, try to prove
$$
w\le2D_t-15.
$$

Here is the implication to the full theorem. At position 64 the maximum
is 47. Every sum from 10 through 47 already has eight pairs of earlier
positions, and the next term is 44. If a record extends the interval up
to $w$, then for each newly exposed sum $s$ the distinct positive values
already seen supply at least $D_t-\lfloor s/2\rfloor$ unequal complementary
pairs. Indeed, each missing value in $[1,s-1]$ spoils at most one such
pair. The record bound makes this lower bound at least eight. At the
current newly appended positive entry, the two original zeros add two
further pairs for its value. Older pairs persist. Induction keeps every
term from position 65 onward at least ten, and the seed already avoids
both forbidden values. [Detailed induction and controls](../solution-sketches-a399995-erdos936.md)

**First attack.** At a record, group the contributions to $w$ by the
multiplicities of complementary values whose sum is the preceding term.
For two different values with positive counts $a,b$, use
$2ab=a^2+b^2-(a-b)^2$. At an even midpoint use $a(a-1)$.
Prove that the aggregate is at most $4D_t-30$ on reachable record
prefixes. One sufficient estimate replaces each $(a-b)^2$ by 1 when
the counts differ. A useful first test of any proposed induction is
whether it controls repeat visits while $D_t$ stays fixed. If this
estimate fails on a true prefix, test the original record bound there
before discarding the approach. A term equal to 5 or 9 would itself
disprove the declaration. [SnakeMath recurrence](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/campaigns/formal-conjectures/EXPLORATION.md#p1--earlier-pair-counts)

**Evidence.** The prior recurrence replay regenerated all one million
Irvine terms. In this review, a record-only checker recomputed each of
the 5,289 post-seed record transitions on that pinned table. The smallest
margin in the record bound was 10 at index 80. The stronger multiplicity
estimate also passed every record, extending the previous 10,000-position
test to one million. Its smallest margin was 10 at index 76 in the
doubled inequality. Omitting the unequal-count correction fails at indices
76 and 162. These measurements leave the all-index proof obligation open.
[Prior recurrence replay](../round-2026-12-04/README.md) · [Record checker](check_records.cpp)

From this directory, select the Irvine table with SHA-256
`ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b`.

```sh
trial=$(mktemp -d)
curl -fL https://oeis.org/A399995/a399995_1.txt.gz -o "$trial/table.gz"
printf '%s  %s\n' ed9692473c538baf3c14d1198e8e3bb07d42e05efab8a1fc7eda318525953e5b "$trial/table.gz" | shasum -a 256 -c -
c++ -std=c++17 -O3 check_records.cpp -o "$trial/check_records"
gzip -dc "$trial/table.gz" | "$trial/check_records"
```

## Why the Erdős shortlist ranks lower for full closure

| Candidate | What still separates existing work from the original question |
| --- | --- |
| [#137](../erdos-137.md) | One certified powerful product of any allowed length wins. All **46** gap-one even-start completions and **269** gap-two odd-start triples extracted from the retained Ledger corpus fail. The four-factor proof likewise gives a necessary two-prime condition. A witness hunt needs a new population. |
| [#393](../erdos-393.md) | The fixed-width count allows an infinite, sparse set of starts. The target needs eventual exclusion for every fixed width. |
| [#943](../erdos-943-round/README.md) | The reversible gcd reduction still needs a uniform subpower count while both sets of parameters vary. |
| [Grimm / #375](../grimm-round/README.md) and [#938](../erdos-938-pell23/README.md) | Grimm needs all possible matching obstructions controlled. For #938, excluding a family of candidate interlopers leaves adjacency in the complete powerful-number sequence undecided. |
| [#367(i) and #935(i)](../reuse-review-2026-12-04.md) | The transfer can identify two conjectures as equivalent. Both still require the common growth estimate. |

For #137 the [315 rejection certificates](ledger-triples.tsv) record the
ordered pair, original start $n$, rejecting prime $p$, and source locators
in the Ledger's `var/powerful-multiplier-pair-audit-20261128` roster. For
each row $p\mid n(n+1)(n+2)$ and $p^2\nmid n(n+1)(n+2)$. The starts 8
and 674 reject at 5 and 337 respectively. The gap-two family needs only
primes up to 29. The census covers precisely these reconstructed starts.
[Ledger audit and population](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/61a9540b2b05b92c6775342f6ce58cf8ce3108a6/docs/research/p0364-word-atlas-w13/ordered-spectrum/multiplier-pair-check.md)

The comparison also screened alternatives outside the shortlist. The
four-squares question excluding base 7 already has a published answer,
and the pointwise Colton conjecture has a reported proof. For the open
A067599 decimal-factorization fixed point a single certified witness
would suffice, but the reviewed prefix searches yielded none.
[Four-squares paper](https://arxiv.org/abs/2504.03467) ·
[Colton proof record](https://github.com/google-deepmind/formal-conjectures/issues/7724) ·
[A067599](https://oeis.org/A067599)
