# All earlier departures from 2 and 3 can agree with the recurrence on both branches

Every sufficiently large child of 2 has many representations by earlier even children of 2. The analogous assertion for a child of 3 requires information beyond the two complete departure rows. There are matched relaxed words in which all departures from 2 and 3 are exact, 3 emits the same new record, and its first visit emits either 5 or 11.

Begin with the genuine first 66 terms. The last three are 46, 44, 48. The maximum is 48, there is one 1, two 2s and one 3. Choose any odd $A\ge53$ and $B\ge A+4$. Add two previously absent odd labels $u=A+2$ and $v=A-2$. Give them three and nine copies respectively on the first branch and exchange those multiplicities on the second. Write the $u$ block before the $v$ block. Then append the following *ordered* pairs to both words:

1. For $j=2,\ldots,B-1$, append $3,2j+2$.
2. For $r=3,\ldots,A$, append $2,2r$.
3. Append $3,s$ with $s=2B+A$.

At every visit to 2, its two zero partners per occurrence supply the whole count because the unique 1 has no second copy. At the $j$th visit to 3 the count is $2j+c(2)$ from the zero partners and the pairs $1+2$. The first appended group holds $c(2)=2$ throughout. The last 3 has $c(2)=A$. This accounts for every departure from 2 and 3 in either word, including all such departures in the genuine prefix. The next two values after the 64-term seed are the true 44 and 48. The first inaccurate transition is from 48 at position 66, which would give 46 and instead gives $u$. The new fillers have no source-realisation claim.

All added children preceding $s$ are even and at most $2B$. Every odd seed label and the repeated 3 are less than $A-2$, so none can meet a complementary even label at $s$. Label $v$ needs the absent $2B+2$. Label $u$ has the unique complementary label $2B-2$, occurring once from the earlier 3 at $j=B-2$. That even label exceeds $2A$ and the seed maximum. Thus the only positive numerical pair at $s$ is $(u,2B-2)$, of positional multiplicity three or nine. The new record is fresh and its two zero partners give outputs 5 and 11. All earlier labels avoid both 5 and 9. The two words have the same support, the same number of labels at each multiplicity and the same complete children of 2 and 3 through the record.

For $A=55,B=120$, the record is 295 and the sole positive pair is $(57,238)$. The verifier checks the source prefix directly, every departure from 2 and 3, the first off-row failure, and the actual position pairs on both branches for three parameter pairs. Run `python3 -B incoming_three_control.py` and compare the output with the [retained inventories](incoming-three-control.json). A true source exclusion for children of 3 can still use the histories producing the extra copies of 2, an appropriate bound on their ages, or other supplier rows.
