# How few parents can account for all omitted births?

Freeze the genuine first 64 positions and its exact next child. A candidate has exact first departures. At every repeated positive parent the assigned child grows by at least two and the difference between the full pair count and the assigned child stays nonnegative and nondecreasing on each row. Previously unused births since that parent's last pre-checkpoint departure are available even when they precede the checkpoint. Stop on the first assigned 5. Record a hit when the full pair count at that departure also equals 5.

**Exactly three faulty parent labels suffice through position 101.** There is one hit among all candidates using at most three faulty rows through that position. It agrees with the source through 77 and ends $53,105,5$. The first 105 has positive positional pairs $(51,89),(57,89),(69,76)$. Its supplier 53 and its own final edge are exact. The only positive final deficits are 3 at parent 45, 12 at 47 and 35 at 51. All three labels are below half the hazardous value. The actual recurrence has a different child at position 78. The retained 109 word had ten faulty labels with total final deficit 112.

| Positions through | Maximum faulty parents | Other restriction | Nonterminal or no-5 prefixes inspected, including the checkpoint | Minimum proposed child | Exact first/second-visit 5 |
| ---: | ---: | --- | ---: | ---: | ---: |
| 101 | 3 | All birth omissions allowed | 3,594,717 | 5 | 1 / 0 |
| 164 | 2 | All birth omissions allowed | 14,052,982 | 10 | 0 / 0 |
| 420 | 1 | All birth omissions allowed | 3,495,240 | 31 | 0 / 0 |
| 4,096 | 1 | At most one omitted pair in total | 3,459,785 | 34 | 0 / 0 |

At a repeated visit to $p$, with current positive-pair count $R$ and preceding count $R_0$, the row can add exactly $k=0,\ldots,R-R_0$ to its existing deficit $d$. Its assigned child is $2r+R-d-k$. These choices are necessary by the two row conditions and sufficient since one can omit any $k$ distinct births in this interval. Pairs omitted on different rows have different sums. The algorithm branches on every permitted $k$, respecting the limit on affected rows or total debt. Each child determines $k$ uniquely. At a first departure or the seam it takes only the exact child. For the first three panels the implementation's total cap of one million exceeds $3\binom{420}{2}$ and is redundant. The prefix count includes the depth boundary, excludes terminal words stopped on a 5, and is not a count of complete histories of the maximum length.

Run `python3 -B check.py` here and compare stdout with [the retained census](census.json). A C++17 compiler is required. The [producer](census.cpp) counts by current complementary frequencies and backtracks on the omitted births. The [independent checker](check.py) regenerates the seed using literal position pairs, reconstructs every unpaid birth in the unique witness, and compares 16 small complete censuses to direct enumeration over candidate child values. The finite bounds leave the all-index exclusion open.
