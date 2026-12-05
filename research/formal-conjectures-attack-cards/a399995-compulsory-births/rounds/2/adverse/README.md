# Exact terminal 5s that pass the latest-row test

Three relaxed continuations evade the full latest-row obstruction at **every** checkpoint on their common genuine prefix for which the seam child is still exact. They have exact first departures, strictly increasing row children with gaps at least two, nonnegative nondecreasing row deficits, and an exact terminal 5. The first case extends 64 genuine positions. The two return cases extend 24. The assignments assume actual chronological positions in the candidate words. These histories contain identified erroneous earlier departures.

| Target and visits | Exact terminal event | First wrong departure | Positive final deficits by parent |
| --- | --- | ---: | --- |
| 109 at 102 | First visit emits 5 at 103 | 65 | 44 owes 1, 47 owes 9, 49 owes 14, 51 owes 28 |
| 78 at 62 and 78 | First visit emits 2, second emits 5 at 79 | 30 | 12 owes 16, 15 owes 15, 19 owes 25 |
| 89 at 74 and 84 | First visit emits 3, second emits 5 at 85 | 30 | 15 owes 11, 16 owes 18, 19 owes 23 |

At 109 the terminal parent has exactly three positive positional pairs. At 78 the sole positive pair is born between the visits. At 89 the pair already exists at its first arrival. The verifier reconstructs the full word, lists those position pairs, checks its first departure discrepancy against the genuine prefix, and gives an explicit successful block schedule for the strongest genuine checkpoint in each case. A fourth word reaches 85 twice via the first child 3. Its rows admit a schedule from checkpoint 24, but fail at 29.

## Why testing many earlier checkpoints cannot recover a missed obstruction

Suppose a positive-margin latest-row obstruction $S$ exists at checkpoint $C$. Increase the checkpoint along genuine departures to $B\ge C$. Retain the set $T$ of members of $S$ with a completed departure at or after $B$. If $T$ were empty, the true latest departure of $S$ would have positive deficit strictly before $B$, contradicting the exact prefix. For each $p\in T$ the old selected child positions are still visible: each is either in the newly frozen prefix or a child of a surviving row after its seam. Subtracting the last child of $p$ preserves this inclusion because it is the same position. Its rank stays fixed. Its lower margin can therefore only increase, and $T$ is a positive obstruction at $B$. This proof compares the same fixed terminal data. Once all the rows peel at the strongest admissible checkpoint, there can be no obstruction at an earlier genuine one. The checker also evaluates every such checkpoint directly.

## One omitted pair

After the first erroneous departure, a word with exactly one omitted positive pair and monotone deficits is determined: subtract one from every future full pair count at that parent and take every other departure exactly. A first omission is possible only when a repeated parent has gained at least one positive pair since its preceding visit. The [prior census](../../1/adverse/README.md) therefore covers every possible single permanent omission by branching on its first deadline.

From the genuine three-term seed the complete single-omission test through position 4,096 inspects 3,512,562 prefixes. It finds no first 5 whose terminal departure is exact, at either rank. A directly erroneous 5 already occurs at position 9 if the second 4 drops the compulsory pair $(3,7)$ of values $1+3$, taking 5 in place of 6. The distinction between an exact terminal edge and an earlier error matters.

For 9, one omitted birth **before** the hazardous visit suffices. At position 21 the repeated parent 8 chooses 13 in place of 14. The word then reaches a first 20 at position 27 with seven positive pairs and emits an exact 9. This is an altered continuation after a genuine 21-position prefix. The one-omission result for 5 stays finite.

Run `python3 -B check.py` from this directory and compare with [the results](checked.json). The verifier regenerates the seed, uses literal unordered position pairs, checks the two projected orders at the registered boundaries where available, and compiles the prior C++ census for the single-omission comparison. The [primary words](words.json) and [checkpoint control](checkpoint-control.json) keep observations and source comparison reproducible.
