# A399995 · combining witnesses from different parents

Two parents can force the missing fourth positive pair on a genuine first visit, and the missing second pair by a genuine return. The reason is that the two parents need distinct positions for their children. Each parent can sometimes avoid making a pair only by taking the same position. **The all-index exclusion of 5 remains open.** A relaxed history still emits 5 while meeting the child assignments and matching all the pair births it requests. The research therefore stayed on 5 through the third round. [Pinned conjecture for 5 and 9](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/OEIS/399995.lean#L105-L113) · [Plan committed before the attempts](PLAN.md) · [Earlier results](../a399995-governed-rounds/README.md)

If a positive value $s$ is being visited for the $r$th time, its next term is $2r+R(s)$. The two zeros give $2r$. The remainder counts unordered pairs of distinct positive positions already present whose values sum to $s$. The only routes to 5 are $r=1,R=3$ and $r=2,R=1$. A fourth or a second pair respectively excludes the corresponding route. A pair can share one position with another witness.

| Round | What the different parents force | Where the rule runs out |
| --- | --- | --- |
| First visits | At the first 85, the incoming parent 67 accounts for $(4,106),(5,106),(31,97)$; adding parent 83 supplies $(23,107)$. Both 2s are distinct positions. On 8,700 first visits above 47 after the 64-term seed, adding the preceding parent raised the direct four-witness count from 799 to 3,087. | Even including every prior supplier of the incoming parent gives zero tagged witnesses at the genuine first 52. That prefix already contains 54 positive pairs at 52. [Row theorem](rounds/1/proof/PROOF.md) · [Panel](rounds/1/panel/README.md) · [Relaxed repeat rows](rounds/1/adverse/README.md) |
| Returns | On visits 4,842 and 4,945 to 3,514, parent 3,369 certifies $(246,4679)$ and parent 3,397 certifies $(69,4857)$. The latter was born between the visits. Using both arrival suppliers' earlier child labels gave two witnesses on 2,918 of 4,772 second visits; combining with the first-round rule covered 3,630. | At the return to 59, the selected rows supply zero pairs despite 57 actual pairs. Even requiring every earlier departure from every parent *on the excursion* to be exact admits altered return histories at 181. [Proof and qualifying cases](rounds/2/proof/PROOF.md) · [Births on genuine returns](rounds/2/panel/README.md) · [Excursion families](rounds/2/adverse/README.md) |
| Competing child positions | Before the first 55 at position 76 there are already three pairs at checkpoint 43. Parents 20 and 27 both need the only new 26 to avoid making another pair. One must emit 27, which pairs with the frozen 28. At the second 48 two parents similarly compete for the only free 24. | A relaxed word following the genuine 64-term seed still admits a complete chronological assignment and ends in $57,109,5$. The exact recurrence first diverges at position 75, where 46 must emit 55 and the word uses 50. [Matching argument](rounds/3/proof/PROOF.md) · [Genuine cuts](rounds/3/panel/README.md) · [Matched word](rounds/3/adverse/README.md) |

## What would close 5?

One route is to show that every proposed first occurrence of 5 must leave at least one born pair uncounted at some parent's last completed departure. It suffices to consider histories where deficits start nonnegative and never decrease along each parent's visits. In that class, zero deficits at all final departures force the full recurrence everywhere by chronological induction. In the matched word ending in 109, ten parents have positive final deficits. The genuine word of the same length has none. The missing theorem is to force a positive deficit for **every** candidate with either forbidden visit type. [Reduction and per-parent evidence](rounds/3/LAST-DEPARTURES.md)

There is also a quantitative restriction on any future source of 5. At a first visit its supplier must have had at least **644,854 positive pairs at the supplier's own value**. At a second visit the two different suppliers require at least **1,289,726 distinct positive pairs** between them. Pairs at those two values do not automatically supply a pair at the endangered value. For arrivals supplied by 3, combining its earlier bound with all the even outputs of 2 gives lower bounds for the endangered value itself. On the first-visit route these are 2,667,885 for odd values and 3,210,452 for even values. [All-supplier argument](rounds/2/SUPPLIER-COST.md) · [Second-visit and supplier-4 bounds](rounds/3/SMALL-SUPPLIERS.md)

## Transfer check for 9

An ancillary check after the three returns applies the same matching relaxation at the eight-pair threshold. An altered history avoiding 5 reaches a strict record 171 with exactly seven positive pairs and emits 9. Its first incorrect departure is at position 67. The true sequence has 97 at the comparison endpoint, position 164. Thus the assignment test alone cannot force an eighth pair on every candidate. The universal 9 lane stayed open. [Witness, independent replay instructions and scope](controls-nine/README.md)

## Replay

The three native SnakeMath rounds used a root controller and three specialists for proof, genuine-source panels and adverse examples. The controller used ODskills to require a common assignment, test deletion of a duty, and search for candidates that survive the joined constraints. It sent the two reviewed findings into SnakeMath's adaptive child generation. The driver ran the first card with `--round first-visits` and both generated cards with `--advance`. The two admitted conditional counting claims and the third-round residual are identified in the checkpoint. [Mathfile](Mathfile.yaml) · [Journal](workflow/attempts.sqlite) · [Packet](workflow/research.zip) · [Run receipt](workflow/receipt.json) · [Third-round review](rounds/3/REVIEW.md) · [Related Ledger, erdos-code, ASA and SPRoUT resources](../README.md#research-repositories)

From this directory, with Python 3.10+ and the [campaign revision of SnakeMath](https://github.com/CheyLoveday/SnakeMath/blob/cea4f8351ea8feb9d4461f35c7393e1a712222ac/docs/campaigns.md) on PATH:

```sh
python3 -B workflow_verify.py
python3 -B rounds/1/review85.py
python3 -B rounds/2/panel/return_panel.py
python3 -B rounds/3/panel/matching.py
python3 -B rounds/3/adverse/hall_controls.py
python3 -B rounds/3/last_departures.py
```

The portable verifier checks all three returns, the nine journal events, their evidence and both adaptive child identities. It also requires the native verifier to reject an altered ZIP. To reproduce the large numerical bounds, set `table` to the [Irvine gzip](https://oeis.org/A399995/a399995_1.txt.gz). The committed continuation and both input hashes are used by the checkers.

```sh
tail_file=../a399995-first-visits/continuation.txt.gz
python3 -B rounds/2/supplier_cost.py "$table" "$tail_file"
python3 -B rounds/3/panel/greedy_cost.py "$table" "$tail_file"
python3 -B rounds/3/small_suppliers.py "$table" "$tail_file"
```

The standalone Lean file proves the positive-pair decomposition and shared-position implication for two completed duties. The general matching estimate and the selection of the dated duties are justified in the mathematical reports. Replay the checked lemmas with Lean 4.35.0.

```sh
trial=$(mktemp -d)
(cd ../a399995-first-visits && lean +leanprover/lean4:v4.35.0 -DwarningAsError=true -o "$trial/FirstVisits.olean" FirstVisits.lean)
(cd rounds/3 && LEAN_PATH="$trial" lean +leanprover/lean4:v4.35.0 -DwarningAsError=true CrossParent.lean)
```
