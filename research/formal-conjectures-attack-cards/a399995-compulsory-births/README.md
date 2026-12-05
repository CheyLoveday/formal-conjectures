# A399995 · which pair must have been omitted?

**The all-index exclusion of 5 remains open.** For words starting at the genuine $0,0,1$, the minimum number of omitted positive pairs needed to make an exact final 5 by position 256 is **three on a first visit** and **five on a second visit**, in the model below. Both minima have explicit witnesses. On the genuine sequence, a 5 arising through a value supplied by 3 cannot occur before position **6,696,175**. Other suppliers remain possible earlier. [Finite proof and witnesses](rounds/3/adverse/README.md) · [Genuine index bounds by visit and parity](rounds/3/SPARSE-CHILDREN.md) · [Pinned open statement for 5 and 9](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/OEIS/399995.lean#L105-L113)

At the $r$th visit to a positive parent $s$, the recurrence emits $2r+R(s)$, where $R$ counts unordered pairs of positive positions already present at that visit. Thus a parent emitting 5 has either three positive pairs on its first visit or one on its second. In the altered words used here, first departures and the seam child are exact. Later children from one parent increase by at least two. The difference between the exact count and the proposed child is nonnegative and never decreases along a parent's visits. An omitted pair is counted once when that difference increases. Its omission can continue to affect later departures. Each finite census states its seam and horizon. [Starting reduction](../a399995-cross-parent/rounds/3/LAST-DEPARTURES.md) · [Plan pushed before the first reservation](PLAN.md)

| Round | What the attack established |
| --- | --- |
| **1. Find a compulsory birth from different parents.** | In the altered history ending $109,5$, the later-finishing one of parents 44 and 51 necessarily owes an extra pair. Either parent alone can have zero shortfall using the selected information. From the longer genuine 64-term seam, exactly three faulty *parent labels* suffice by position 101; none of the histories with at most two faulty labels emits an exact 5 through 164. [Latest-parent proof](rounds/1/proof/PROOF.md) · [Census and $105\to5$ witness](rounds/1/adverse/README.md) |
| **2. Recover which positions were already present.** | A parent's last child must occur in time for that child's next departure, if there is one. Following those dependencies and counting earlier children reconstructs the **exact histogram at a chosen last departure** when every parent's list is known. From a 24-term seam, the altered return $78\to5$ needs five selected rows to exhibit the shortfall. All 20,475 four-row selections miss it. [Ordering and sharp example](rounds/2/proof/PROOF.md) · [Earlier tests that the histories pass](rounds/2/adverse/README.md) |
| **3. Test both forbidden visit ranks.** | In a specified infinite class of lower-half histograms, preserving the small pair count at $s$ permits only even extra contributions at its supplier, which needs exactly 21. This forces at least one omitted pair, for arbitrary numbers of additional large positions. The class extends the frozen 1,500,000-term prefix for every odd $s\ge2,126,587$ with the prescribed counts. Changing one low multiplicity repairs the two terminal equations. [Proof, scope and controls](rounds/3/structure/HIGH-HALF.md) · [Finite minimum number of omissions](rounds/3/adverse/README.md) |

The final-step counting obstruction also applies to first-visit 9 in that class. Separately, a single earlier omission in an altered word can already give an exact $20\to9$. No universal claim about 9 was admitted. [One-omission control](rounds/2/adverse/README.md)

## What still separates the candidates from the sequence?

For a positive label $u\ge2$ to occur $k$ times, at least $k$ **different parents** must each be capable of emitting $u$ by the relevant deadline. This excludes a whole family that otherwise defeats every fixed bound on the number of selected rows. In one example, 4,223 copies require a parent capable of emitting 380,636,032. Only 48 available parents could possibly reach that value. This failure survives reordering the entire proposed prehistory. For the reduced problem with an arbitrary supplied checkpoint, examples requiring arbitrarily many rows do exist. [Constructions](rounds/3/proof/PROOF.md) · [Stronger row controls](rounds/3/proof/balanced.md) · [Eligible-parent proof](rounds/3/RECORD-GUARD.md)

The open step is to force a shortage of eligible parents, or an earlier underpayment, whenever both terminal pair counts permit a first 5. The altered $109,5$ history passes the lower-half test, so the two terminal sums cannot supply that implication alone. Another restriction on the genuine sequence is that one supplier of a hypothetical first-visit 5 must gain at least 42 positive pairs in a single visit interval, including the first batch. On a return the two suppliers require batches of at least 43 and 44. [Birth-batch proof](rounds/2/SUPPLIER-BURSTS.md) · [Final review](rounds/3/REVIEW.md)

## Replay

The controller and three specialists used ODskills bounded-round and joint-obstruction methods. Each reviewed finding generated the next native SnakeMath card. The first ran with `--round last-departures`; the next two used `--advance`. The admissions file accepts the first round's conditional counting lemma. The later cards returned residuals on their universal targets. [Mathfile](Mathfile.yaml) · [Run receipt](workflow/receipt.json) · [Journal](workflow/attempts.sqlite) · [Verified research packet](workflow/research.zip) · [Related Ledger, erdos-code, ASA and SPRoUT resources](../README.md#research-repositories)

From this directory, with Python 3.10+, a C++17 compiler and the pinned [SnakeMath CLI](https://github.com/CheyLoveday/SnakeMath/blob/cea4f8351ea8feb9d4461f35c7393e1a712222ac/docs/campaigns.md), run:

```sh
python3 -B verify.py
python3 -B rounds/1/adverse/check.py
python3 -B rounds/2/proof/stack_counts.py
python3 -B rounds/3/adverse/check.py
python3 -B rounds/3/adverse/selection_checks.py
python3 -B rounds/3/sparse_children.py
python3 -B rounds/3/proof/balanced.py
```

The individual checkers print the records retained beside them. The packet verifier also checks both child identities and rejects an altered archive. To replay the two large-prefix calculations, set `table` to the [Irvine gzip](https://oeis.org/A399995/a399995_1.txt.gz) and use the committed continuation.

```sh
tail_file=../a399995-first-visits/continuation.txt.gz
python3 -B rounds/2/supplier_bursts.py "$table" "$tail_file"
python3 -B rounds/3/structure/large_family.py "$table" "$tail_file"
```

Lean checked the sublist and permutation rules for distinct position pairs and the two-parent underpayment implication. The general reconstruction, finite enumerations and numerical bounds have their own proofs and checkers.

```sh
trial=$(mktemp -d)
(cd ../a399995-first-visits && lean +leanprover/lean4:v4.35.0 -DwarningAsError=true -o "$trial/FirstVisits.olean" FirstVisits.lean)
(cd rounds/3 && LEAN_PATH="$trial" lean +leanprover/lean4:v4.35.0 -DwarningAsError=true CompulsoryBirth.lean)
```
