# Every row on a second-visit excursion can be exact

There are two relaxed words with the same first 64 genuine terms, the same exact incoming edge to the same new strict record $s$, and different first children of $s$. Both produce 5 on their second visit to $s$. Every earlier departure of **every parent on the displayed excursion** is exact in its original prefix, including the incoming parent. This strengthens the earlier 155 controls, whose 15 or 16 rows had inaccurate earlier departures. An additional row outside the excursion rules out the new histograms on the source.

Choose $N\ge18$ congruent to 2 or 3 modulo 4. Set $v=27+\binom N2$, $s=v+1$ and $H=s-55$. Then $v$ is even and $s\ge181$. Both words begin with the genuine 64-term seed. Add the specified filler in increasing order, then the indicated suffix. Undesignated counts are those in the seed.

| First child | Low filler | High filler as label (number of copies) | Suffix |
| --- | --- | --- | --- |
| 2 | Set total multiplicity of 8 to $N$ | $H-1$ ($s-2$), $v-4$ ($(v-4)/2$), $v-22$ (one) | $H,s,2,6,16,v,s,5$ |
| 3 | Set total multiplicity of 8 to $v-22$ | With $z=v-4$, put $H-1$ ($s-2$), $z-4$ ($z/2$), $z-27$ (one), $s-1$ (one) | $H,s,3,6,15,z,s,5$ |

The total at $H$ is $2+(s-2)c(1)=s$. All high labels exceed $s/2$ and $H$ exceeds twice the largest low label. Before the first $s$ the positive count at $s$ is zero on branch 2 and one on branch 3. On the latter it is the old slot $(1,s-1)$. The high complementary labels for $s$ other than that slot are absent, as seen from the seed holes at 5, 9, 23, 32 and above 47.

On branch 2, the exact next edges are $2\to6\to16$. The count at 16 with the seed plus these arrivals and two copies of 8 would be 28. Replacing its midpoint count by $N$ gives $28-1+\binom N2=v$. At $v$, the two zero pairs and the slots with 4 and 22 contribute $2+(v-4)+3=v+1=s$. The arrival of $v=s-1$ creates the sole pair $(1,s-1)$.

On branch 3, the next edges are $3\to6\to15$. At 15 the count with two 8s would be 20. The constant $c(7)=1$ now gives $20+(v-22)-2=v-4=z$. At $z$ the two zero pairs and the slots with 4 and 27 contribute $2+z+3=z+5=s$. Its missing complement 5 prevents a birth at $s$, preserving the original singleton. On both branches the second $s$ supplies four zero pairs and one positive pair.

The parents $H,s,v$ or $z$ have no departures in the filler. Every earlier occurrence of 2, 3, 6 and 15 or 16 belongs to the genuine seed. Its last label 46 is outside the selected rows. This verifies the full selected departure histories, not just the suffix's last few edges. For $N=18$ the respective paths are $126,181,2,6,16,180,181,5$ and $126,181,3,6,15,176,181,5$.

**A source restriction outside the excursion.** Between the seed and the first $s$, all positive counts below 8 have their seed values. Monotonicity forces them to stay fixed throughout any proposed ordering of this filler. The frozen positive count at 8 is ten, from $1+7$, $2+6$ and $4+4$. Thus each new visit to 8 at rank $r$ forces the child $2r+10$. In particular the first extra 8 must emit 16. The only earlier 16 is the one already in the seed, and the terminal histograms before the first $s$ prescribe no further 16. The last filler transition is $H\to s$, so the extra 8 cannot be the last prefix term with an outgoing edge still pending. This eliminates both histograms for **every possible filler ordering**, rather than merely rejecting the displayed increasing filler. A proposed universal exclusion still needs a reason that some such off-excursion row contradicts each genuine candidate.

The [checker](whole_excursion.py) regenerates the seed by literal unordered pairs and reconstructs every selected departure including those in the seed. The [eight witness records](whole-excursion.json) include the two visit positions' actual positive positional pairs and the first wrong source edges. The words refute the bounded row criterion, not the original recurrence.
