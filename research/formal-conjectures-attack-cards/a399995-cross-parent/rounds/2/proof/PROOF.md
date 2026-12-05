# Round 2 · the two distinct suppliers of a return

Let $s>47$ first arrive at $i$ and next at $k$, after the two-zero seed. Write $p=a_{i-1}$, $q=a_{k-1}$. These are distinct: a fixed positive parent has strictly increasing children, since each new visit adds two zero-partners and its positive pairs persist. A zero cannot supply this $s$.

## Split at the first arrival

Split the histogram of positive positions through $k$ into $f$ through $i$ and $g$ from $i+1$ through $k$. Partition unordered pairs according to which side contains each endpoint. The exact total is
$$
R_k(s)=R(f,s)+\sum_{0<v<s} f(v)g(s-v)+R(g,s).
$$
The middle sum also counts $f(v)g(v)$ at a midpoint. Within each of $f,g$ use the binomial coefficient at a midpoint. The arrival of $s$ at either boundary cannot pair positively at that sum. If the first child was 3, $R(f,s)=1$, and one additional pair of either new kind prevents a second-visit 5. If the first child was 2, $R(f,s)=0$ and two such additional pairs suffice. A second copy of an old singleton midpoint can create a new pair even though its value is already in the histogram.

## A cross-parent exclusion valid at every such return

For each of the two suppliers select its earlier child **positions** through $k-1$ whose value $z$ satisfies $s/2<z<s$. For each selected position pair it with every position of value $s-z$ available through $k-1$. This counts no pair twice. The selected endpoint is always the larger one, and its position has just one immediate predecessor. The two suppliers therefore give disjoint witnesses even when both earlier children have the same numerical value or their witnesses share a smaller position.

If each of $p$ and $q$ supplies even one such earlier child with occupied complement, the second visit to $s$ is safe forever against 5 starting at that visit. At a hypothetical second-visit 5, one of these two distinct supplier rows has **zero** hits and their combined positional weight is at most one. If the first child was 3, any hit involving a position after $i$ already contradicts equality. These conclusions retain both time cutoffs without assuming the two witnesses were already present on the first visit.

One structural sufficient condition uses only the last earlier departure of each supplier before it emitted $s$. If both suppliers have such a departure and the increase in their respective positive pair counts since then belongs to $\{1,5,9\}$ on both rows, their two child offsets belong to $\{3,7,11\}$. This follows by subtracting consecutive outputs, whose difference is two plus the increase. All three offsets occur in the 64-term seed and are below $s/2$. This closes the whole stated subclass, including equal offsets. There is no general bound forcing both suppliers to have these earlier visits or these increments.

## Genuine controls

On the twice-visited value 284 at positions 411 and 433, the supplier 240 previously emitted 256 at position 348. Its sole hit is with the 28 at position 42. The second supplier 298 emitted 277 at 421, giving a second witness with the 7 at position 12. The first witness is old-old and the second old-new. On the panel of 4,772 second arrivals above 47 after position 64 through position 16,384, the larger-endpoint rule on either supplier alone gives two on 2,458 cases. Combining their positional witnesses gives two on 2,509, with **51** requiring a contribution from both rows under this rule. A surviving case for this rule is the return to 59 at position 87. Both selected rows give zero, although the complete count has 56 old-old pairs and one old-new pair. The all-index exclusion remains open.

Run `python3 -B rounds/2/proof/two_suppliers.py` from the campaign. It replays the panel and enumerates all pairs independently at the two displayed controls.
