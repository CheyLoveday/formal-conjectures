# Fixed seeded prefixes and arbitrarily long matched incoming histories

The matched histograms in Round 1 already fail a simple test on the genuine orbit. At positions 64, 67 and 75 the value is 46. The two families allow just two copies of 46 for every even $M\ge100$. Counts never decrease. Neither family can occur at or after position 75. Before then no true record reaches 100. This excludes those particular histograms by a uniform source argument.

## A construction that survives any fixed prefix and incoming depth

Fix any finite prefix $P$ of the actual sequence containing the two zeros and its unique 1. Fix any nonnegative integer $d$. There are two relaxed histories with that exact ordered prefix, an identical ordered suffix of $d$ exact incoming edges into a fresh $M$, and the same exact record $M\to2M-1$. They have the same support and the same number of labels at each multiplicity at $M$. Each parent on this suffix appears for the first time and satisfies twice-current greater than current maximum. On the next edge the first history emits 5 and the second emits 11. If $P$ avoids 5 and 9 and has maximum at least 10, neither value occurs in the added history before this last edge.

Choose $q=\max(12,1+\max P)$, $b=q+1$, $h=2(b+1)$ and $M=4(d+2)(b+1)$. Let $y_i=M-(d-i)h$ for $0\le i\le d$. After $P$ put these filler values in any fixed order:

- One copy each of $q,b$.
- For each $0\le i<d$, exactly $y_{i+1}-2$ copies of $y_i-b$.
- At $M-b$ put $2M-15$ copies. At $M-1,M-q$ put $(3,9)$ copies in the first history and $(9,3)$ in the second.

Next append $y_0,\ldots,y_d=M,2M-1$. All high values exceed $M/2$. The low values lie at or below $b$, and two of them sum to less than $y_0$. Thus an unequal positive representation of $y_i$ must use one high value in $[y_i-b,y_i-1]$ and one low value. These intervals for different $i$ are disjoint. At $i<d$ the only such high value is $y_i-b$, with complement $b$ of multiplicity one. The two zeros contribute two more pairs, giving exactly $y_{i+1}$. All $y_i$ are fresh by the spacing and the strict separation from the low block. They exceed half every maximum up to their departure.

At $M$ the three contributing high values have complements $b,1,q$, each of multiplicity one. Adding the two zero pairs gives $(2M-15)+3+9+2=2M-1$ in both cases. Before inserting this record, its only possible positive representation is $(M-1,M)$, of weight three or nine. Inserting it contributes two zero pairs and so gives 5 or 11. Exchanging two high-endpoint multiplicities preserves the whole frequency profile. The displayed construction works for $d=0$ too.

This rules out deducing safety from a fixed checked prefix, any fixed number of incoming edges with the strict half-maximum guard, fresh ranks on the inspected parents, and the unlabelled frequency profile alone. The filler has arbitrary departures and large repeated counts. A condition on every intervening source transition, an additional energy bound, or constraints on all earlier records are stronger hypotheses. This construction supplies no counterexample to those hypotheses or to A399995.

The checker regenerates genuine prefixes and verifies the ordered-sum convolution independently of the construction. It also compares all position pairs in its two small cases. The largest selected example uses the genuine 1,024-term prefix and 24 identical guarded incoming edges. [Checker](guarded_suffix.py) · [Results](guarded-suffix.json)
