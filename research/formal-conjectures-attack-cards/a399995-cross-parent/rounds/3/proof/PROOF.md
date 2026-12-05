# Round 3 · mandatory departures compete for child positions

Fix a genuine checkpoint $B$ containing both zeros, a later horizon $T$ and a positive target $s$. Each selected duty is a **distinct completed departure**, with its child due by $T$. The child occupies one of the new positions $B+1,\ldots,T$. The seam departure from $a_B$ has the known child $a_{B+1}$ and, if used separately, its slot must be removed. There is no outgoing duty for the final parent at $T$. A positive parent $p$ at rank $r$ has child in
$$
[2r+R_B(p),\;2r+R_T(p)].
$$
Looser certified endpoint bounds also work. A fixed terminal histogram forces all ranks above $c_B(p)$ through $c_T(p)-[a_T=p]$ to have departed inside the block. An input without a known final parent must allow each possible terminal case. Known times restrict a duty to its allowed output slots; a fixed departure time $j$ consumes $j+1$. Unknown order in a histogram can instead be represented by occurrence tokens of each output value with its exact multiplicity. Keep any imposed deadlines compatible with the permitted ordering.

Give a duty $d$ at slot $j$ a set of allowed positive labels $L_{dj}$. It must contain the true label if that is the actual assignment. Remove an edge only after excluding every label. Let $w_{dj}$ be the minimum of $c_B(s-u)$ over its labels $0<u<s$, with cost zero assigned to each permitted label outside that interval. Here $c_B$ counts positive positions only. Positive cost pays old-new position pairs. No two duties use the same new position and a frozen position can pair separately with several new ones.

A source realization gives an injection from duties to eligible slots. If no such injection exists, this description of the block is impossible. For each $l\ge1$, let $\nu_l$ be maximum matching size on edges with $w_{dj}<l$. In any common assignment at least $|D|-\nu_l$ assigned edges cost at least $l$. For any finite $L$ this gives the valid lower bound
$$
R_T(s)\ge R_B(s)+\sum_{l=1}^L(|D|-\nu_l).
$$
Positive pairs involving additional, unselected new positions can only raise the result. The bound can also include new-new pairs between distinct duties. For example, if each of two duties has a fixed child and those values sum to $s$, add one for that pair of duties. Two equal midpoint children at different positions count once. More generally, minimize the old-new costs **plus** the sum of the new-new indicators jointly over complete slot injections and permitted labels. Every true assignment participates, so this minimum is a lower bound even if some optimizing assignments cannot realize the source. Disjoint pairs of duties are unnecessary: two indicators may share one endpoint, provided the unordered pair of duties differs.

This rules out a source subclass that separate row bounds miss. If at a return one pair is already frozen and two distinct parents' completed obligations can individually avoid a new pair only at a single common slot, at least one new pair is unavoidable. At a first arrival with three frozen pairs the same cut supplies the fourth. A missing source step is proving that such a capacity deficit must occur at an arbitrary hypothetical first 5.

## A genuine cut before the first arrival at 98

Freeze the first 74 terms; use the new positions up to 84, before 98 first arrives at 143. There are three frozen pairs at 98. Set aside the seam child 46 at 75, which costs zero. Forget the mapping of remaining child tokens to their duties. Parent 46 at rank 3 has child interval $[55,57]$, permitting token 55 at position 76 or 56 at 84. Parent 49 at rank 2 has interval $[56,63]$, permitting 61, 63 and the same 56. The frozen costs of 55, 61 and 63 are two each; only 56 costs zero. Both duties separately can use 56. Together they force two more pairs. Deleting either duty makes the two-unit cost disappear. This is a test of a compressed assignment on an actual prefix; it does not improve on counting the entire known history at that prefix.

## Off-excursion rejection on both 181 families

For the Round 2 families before the first $s$, freeze the 64-term seed and take terminal label $H=s-55$. All positive labels below 8 have the seed multiplicities, hence $R_B(8)=R_T(8)=10$. Each family forces extra copies of 8 while $H\ne8$. The third visit to 8 must therefore have departed and its sole possible child is 16. There is no new 16 token. The single-duty matching is infeasible in any ordering of either filler. This is an off-excursion rejection; a hypothetical source history with actual extra 16 tokens would require further analysis.

The checker verifies the genuine menus, an inclusion-minimal three-duty cost cut on a synthetic box, all 512 three-duty/three-slot menu graphs against explicit injections, midpoint duplication and eight members of the two rejected families. The projected menus give no universal contradiction for every first or second visit.
