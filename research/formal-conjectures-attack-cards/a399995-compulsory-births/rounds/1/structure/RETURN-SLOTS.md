# Which labels may occur before a return emitting 5?

Let a positive value $s$ first emit $h$ and next emit 5. Let $B$ be the prefix through the first visit, and $Z$ the positions strictly between the visits, including $h$ if the visits are nonadjacent. The known cutoff gives $s>9$ on the genuine sequence. Its positive pair count is exactly one on the return. Thus $h=2$ or 3 from the first-visit formula; the visits are nonadjacent.

There is exactly one occupied complementary value slot at the return. If it is $u<s-u$, both labels occur exactly once. If it is the midpoint, there are exactly two midpoint positions. Every other unequal slot has at least one empty side, and the midpoint has at most one occurrence if it is outside the unique occupied slot. This follows by summing the nonnegative products of multiplicities and the midpoint binomial.

On the $h=3$ branch, the unique pair was already present in $B$. Every position of $Z$ with value $v<s$ has **no** earlier frozen occurrence of $s-v$. No two positions of $Z$ may sum to $s$. Conversely, these two conditions exactly preserve the unique frozen pair. They forbid using either endpoint label of the frozen pair again. On the $h=2$ branch, $B$ has no pair and the block must supply exactly one. Its two endpoints can both be new. A frozen complement of multiplicity two or more can therefore never be used, even when the opposite label first occurs in the block.

This also constrains births at another parent $p$. On the branch starting with 3, an old-new pair $u+v=p$, with $u$ old and $v$ new, can only use an old donor $u$ for which the translated label $u+(s-p)$ is absent in $B$ whenever this label is positive. Otherwise the same new position creates a second pair at $s$. A sharp test must place the child due from $p$ while obeying this translated restriction. Counting the two target sums independently loses it.

The [checker](return_slots.py) enumerates frozen and new multiplicities and compares the slot and no-new-pair tests with literal unordered pairs, including the diagonal. [Results](return-slots.json). These restrictions hold at any genuine return emitting 5. Realization of those returns remains open.
