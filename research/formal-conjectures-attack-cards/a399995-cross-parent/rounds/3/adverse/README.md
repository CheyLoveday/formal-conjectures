# What a joint parent matching can certify

The two controls use the original 64-term prefix. Write $R_i(p)$ for the number of unordered, positive position pairs summing to $p$ among the first $i$ positions. Each positive parent $p$ at position $i$ of rank $r$ owes its child the exact value $2r+R_i(p)$. At a fixed terminal length $T$, freeze the child from position 64 and reserve position $T$ for the last departure. For an intervening departure, the interval from $2r+R_{64}(p)$ through $2r+R_{T-1}(p)$ contains every possible exact child when the intermediate values are reordered subject to those fixed boundaries. The endpoint pair counts depend only on the respective multisets.

## A strict cut across two parents

After the checkpoint take the candidate multiset in the order $44,46,46,48,50$. The first 44 is required by the seam, and 50 is reserved for the final parent 48. Each of the two parent values 44 and 46 can individually place all its outputs in increasing rank order. But the rank-two departure from 44 must use the only available 48, and the rank-three departure from 46 must use that same slot. These demands and their menus survive any reordering of the free intermediate multiset that preserves the two fixed boundary edges. Their two-element set violates Hall's condition. Deleting either demand allows all surviving demands to be assigned distinct child slots. The certificate contains both deletion assignments.

## Every parent can have a time-compatible matching and still emit 5

The second witness agrees with the genuine sequence through position 75. It ends with $57,109,5$ at positions 105–107. Both final departures are exact for the supplied word. The strict record 109 has precisely three positive positional representations, at $(22,101),(24,101),(31,98)$. Two share the value pair $14+95$ and the third is $17+92$. The successive positions in this one word provide a simultaneous matching for all child slots and give a connected chronological path. Every positive parent's first departure has its exact value.

For two successive departures from $p$ with child values $b,b'$, the exact recurrence requires $b'-b-2$ to equal the number of positive $p$-pairs born between them. The relaxed word can pay every nonnegative demand $b'-b-2$ from distinct pairs in its own interval. The later endpoint of each pair lies after the previous departure and no later than the current departure. For the first departure after the checkpoint take the initial account to be $2c_{64}(p)+R_{64}(p)$. This yields 356 distinct charged pairs. Different parent values have different target sums. Consecutive intervals for the same value have disjoint birth times. Thus the assignments are simultaneously valid even with these time and uniqueness constraints.

At position 75 the next 46-departure has demand zero but five new 46-pairs. Their one-based positions are $(3,72),(7,71),(11,73),(15,74),(21,73)$. The exact child is 55, whereas the proposed child is 50. There are 19 inexact departures in this word. Every deficit stays nonnegative and nondecreasing on each row. Genuine iteration gives 67 at position 107. The artificial word therefore disproves sufficiency of this particular global matching relaxation for first-visit exclusion of 5.

A new argument can use *compulsory* births. Here any one of the five displayed births contradicts the deficient edge. To deduce exclusion for the sequence, one would need to identify such a compulsory discrepancy in **every** candidate history ending in a hazard, or derive another universally valid contradiction. This example supplies no such theorem.

## Replay

Run `python3 -B hall_controls.py` in this directory and compare its standard output bytewise with `hall-controls.json`. The checker regenerates the seed and the genuine competing endpoint from the defining unordered-pair recurrence.
