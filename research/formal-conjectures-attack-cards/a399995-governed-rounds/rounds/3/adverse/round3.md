# Round 3 adverse return · two excursions from the same fresh record

There are seed-compatible relaxed histories with the same exact incoming edge, the same new record $s$, two exact visits to $s$, all earlier departures from $2,3,6$ exact, and different routes to a final 5. At $s=155$ they are
$$
100\to155\to2\to6\to16\to154\to155\to5,\qquad
100\to155\to3\to6\to15\to150\to155\to5.
$$
The former creates its sole positive pair $(1,154)$ between the two visits. The latter already has that pair and creates none. In each construction exactly one parent on the displayed excursion has any inexact earlier departure. These parents are 16 and 15 respectively.

## Construction for every odd $s\ge155$

Use the genuine first 64 terms. Their maximum is 47, with $c(0)=2,c(1)=1,c(2)=2,c(3)=1,c(4)=2,c(6)=4$, no 5, 9, 23 or 32, $c(22)=c(27)=3$, $c(7)=1$ and $c(8)=2$. Put $s=2r+25$ and $H=s-55$. In both histories, use $s-2$ copies of $H-1$ in the filler and end the filler with the first occurrence of $H$. This gives $Q(H)=2+(s-2)c(1)=s$. Indeed $H\ge100$ exceeds twice the maximum of the low seed labels, and the other high filler labels specified below exceed $H$. Positions at $H-1,H$ cannot contribute to sums $s,z$: their complements lie between 50 and 56 and are absent. No filler label reaches $s$, so it is a new strict record. Every high label in either construction exceeds $s/2$, hence two high labels cannot combine at either tested sum. Unspecified filler counts are zero.

**First child 2.** Put $z=s-1$. In the prehistory give 16 total multiplicity $r-1$, add $(z-4)/2$ copies of $z-4$ and one of $z-22$. At $s$ the corresponding complements 5 and 23 are absent, so there are zero positive pairs. The child is 2. At this new 2 the count is $2c(2)=6$, since $c(1)=1$. After arriving at 6 the count there is $2(5)+3(2)=16$. At the new 16 the positive pairs contribute 24, obtained by folding the fixed seed counts with the added 2 and 6. With $r$ copies of 16 the next value is $2r+24=z$. This is the first $z$. Its positive pairs contribute $2((z-4)/2)+3=z-1$, from partners 4 and 22, so it emits $s=z+1$. At the second $s$ the two visits give four zero pairs and the newly formed $(1,z)$ contributes one more.

The last prior occurrence of 16 was in the filler. At that time it had rank $r-1$ and positive-pair contribution 20, so its required child would have been $2(r-1)+20=z-6=s-7$. This label is missing. Including it would create the forbidden pre-existing pair $(7,s-7)$ and destroy the first-child-2 history.

**First child 3.** Put $z=s-5$. In the prehistory give 15 total multiplicity $r+2$ and add $z/2$ copies of $z-4$, one of $z-27$ and one of $s-1$. The first two high labels have absent complements 9 and 32 at sum $s$. The sole positive pair at its first visit is $(1,s-1)$. Appending the first child 3 gives $Q(3)=2(2)+2=6$. After inserting 6, $Q(6)=2(5)+2(2)+\binom22=15$. At the new 15 the positive pairs contribute 14. With $r+3$ copies, its child is $2(r+3)+14=z$. The new $z$ has positive pairs of total weight $2(z/2)+3$ from partners 4 and 27 and emits $s=z+5$ after the two zero partners. This $z$ has absent complement 5 at $s$, so the old single pair is still alone at the return, producing 5.

The last prior 15 had rank $r+2$ and positive-pair contribution 13, so its required child would have been $2(r+2)+13=z-3=s-8$. Including that missing label gives two additional pairs with the two copies of 8, incompatible with the first-child-3 history.

For both histories order the filler increasingly before appending $H$. All earlier departures of $2,3,6$ took place in the genuine seed. The only earlier departures of $H,z,s$ are the ones displayed. These histories violate the recurrence elsewhere, including the preceding 16 or 15 row. Their growing concentrations of filler multiplicities are also unconstrained by a uniform source proof.

## Short excursions and reflected earlier children

At a second visit producing 5, if the first child was 2 then the positive-pair count increased from zero to one. If every intervening label belonged to the original support, any off-diagonal pair in the interval also belonged to that original support. It could not have been newly realized. The sole exception to that support argument is an existing singleton midpoint that first gains a second copy. Consequently any proof based on new labels should also check that midpoint case. In the specific excursion $s\to2\to s\to5$ for $s>47$, inserting 2 cannot create a pair: the old 2 forces $s-2$ absent at the first visit and $s\ne4$ excludes a midpoint contribution. The proposed immediate child 5 is impossible.

The other immediate excursion $s\to3\to s\to5$ can occur in a relaxed state. Keep the seed, choose $s=162$, set $H=107$, give 3 total multiplicity 79 before arriving at $s$, add $s-2$ copies at $H-1$ and a singleton at $s-1$. After $H\to s\to3$ the new 3 has rank 80 and emits $160+2=s$. The old pair $(1,s-1)$ remains alone. Enforcing the previous 3 departure with $c(2)=2$ fixed demands $s-2$, which forms at least two additional pairs with 2.

More generally the seed has two copies each of 2 and 4. For $s>47$, previous children $s-2$ and $s-4$ present in the same history force at least four positive position pairs at $s$. Their numerical complementary pairs are distinct and off the diagonal. Literal enumeration on the unchanged seed plus those two labels for $95\le s\le200$ gives exactly four in each of 106 tests. This argument requires both earlier outputs in the actual prefix. The underlying mechanism forcing them remains a premise.

## Replay and surviving case

Run `python3 round3.py` beside `round1.py` and `round2.py` and compare its output with `round3.json`. The six parameter/branch cases have $s=155,165,225$. The checker independently records earlier ordered rows for every excursion parent, every literal positive position pair at each $s$ visit, the supplier's mandatory preceding child, and the effect of adding the missing label. It checks the separate $s=162$ immediate-three witness and the reflected-pair panel.

The remaining source question is whether every low-pair excursion from a genuine first visit has some earlier supplier departure that forces an incompatible reflected label by the second visit. These two families exhibit such a supplier, at excursion parents beyond 2, 3 and 6. They do not prove that every source excursion has one.
