# Formal Conjectures research handoff

The December 5 review strengthens Kani’s determinant reduction to $D<31$ and
extends both distinct odd three-square catalogues through multiplicity 31. Its
35-claim ledger gives the assumptions, evidence and remaining obligation for each
claim. Begin with the portable intake for a reader or with the original review for
the proof dossiers.

- [Portable Open Math OS intake](intake/formal-conjectures-open-math-os-intake-2026-12-05.zip) · [Extraction and replay instructions](intake/START-HERE.md)
- [Original December 5 review ZIP](intake/formal-conjectures-pro-review-2026-12-05.zip) · [Source pins and digests](sources.json)
- [Verification record for this intake](intake/verification.json)

The portable ZIP is distributed beside its extracted contents. To rebuild it
from this checkout, run `python3 -B research/open-math-os/intake/build.py build`
with an output ZIP path.

The original archive contains `review/REVIEW.md`, `CLAIM_LEDGER.csv`, the Lamport
proof dossiers, exact witnesses and controls, and the Lean declaration crosswalk.
Its 15 snapshots under `review/sources/` each equal the named Git blob plus one
trailing line feed. The source pins record both byte identities.

## Results and remaining obligations

| Result | Scope and evidence |
| --- | --- |
| **Kani’s rank-four forms** | The strengthened first-plane argument gives $D<31$, $abcd\le19$, $a=1$ and $b\le2$ under the stated classical inputs. Of 1,462 candidate matrices, 1,105 have primitive non-idoneal obstructions and 357 have explicit isometries to $D_4$, $A_4$, $A_3\oplus A_1$ or $A_2\oplus A_2$. Lean checks the finite plane certificates and conditional arithmetic bound. The lattice geometry, overgroup coverage and end-to-end Lean classification remain to be assembled. See `review/kani/KANI_REVIEW.md` in the original review. |
| **Three-square multiplicities** | The classical classifications cover 8,260 inputs with $1\le P\le15$ (positive sorted primitive triples, allowing repeats), 12,946 with $1\le Q\le31$ (strictly increasing odd primitive triples), and 12,175 with $1\le R\le31$ (strictly increasing odd triples with arbitrary gcd). At $n=14531$, $Q=R=31$ attains the $h=64$ bound. At $n=12011$, $Q=R=32$ and $h=65$. The Lean arithmetic retains explicit orbit and genus hypotheses. See `review/squares/LAMPORT_SQUARES.md` in the original review. |
| **A223732–A223734** | The complete classical lists have maxima 793, 1885 and 4075 and lengths 60, 147 and 185. The global Lean statements explicitly assume `PublishedInputs`. Six checkers and the upstream Lake replay passed. The strict audit covered 9,549 units, and the protected comparison matched six declarations and 24 definitions. The original odProof receipt records an incomplete verdict at the auxiliary comparator timeout. The supplemental rerun of that comparator passed on the same exports, with a verified receipt and confirmed cleanup. [Original terminal evidence](../a223732-a223734/evidence/odproof-modal/README.md#attempt-04-terminal-evidence) · [Comparator replay](../a223732-a223734/evidence/odproof-modal/05-upstream-lake-replay/README.md) |
| **Euler’s idoneal numbers and related questions** | The pinned external theorem gives the 65 numbers and maximum 1848. The workspace independently checked $1\le n<4{,}000{,}000$ and replayed selected Lean results. A fresh full replay of the external dependency chain remains outstanding. The exact ten-element admissible zero-$P$ list uses that completeness theorem. The December 5 review proves that classical almost-completeness allows at most one extra admissible input. The index also links the cuboid and Noe results. [Claim and replay map](../idoneal/README.md) · [Follow-ons](../idoneal/follow-ons/README.md) |
| **Quadratic fields** | The catalogues of 33 exact exponent-seven fields and 432 exact exponent-six fields are complete under the cited Riemann and Dirichlet RH inputs. The numerical and local Lean results have their own coverage records. [Proofs, assumptions and certificates](../idoneal/follow-ons/snakemath/README.md) |
| **Mod-four prime race** | Under the stated Dirichlet GRH and explicit-formula inputs, the lower logarithmic density of the ordinary strict lead is at least 0.969087 and the upper and lower densities differ by less than 0.03090034624. Ordinary density existence remains open. The Gaussian-smoothed race has a unique transition to eventual positivity, including at the critical value. The December 5 review derives the separate reverse Haar-mass bound $p>1.0777\times10^{-8}$ from the pinned moment inequality. [Ordinary race](../idoneal/follow-ons/race-ordinate/README.md) · [Gaussian smoothing](../idoneal/follow-ons/race-round2/smoothing/README.md) |
| **A343099** | The published theorem has separate six-checker assurance. The height-four companion supplies 13 bounded residual cores, 61 complete witnesses and eight minimum menus. S8 remains open. [Height-four write-up](https://github.com/CheyLoveday/a343099/blob/b217ab076f865fe8c0b58b0a9b2c306d27aff671/companions/sprout/height-four/README.md) · [Portable pinned snapshot](a343099-b217ab0.zip) |
| **A399995** | The new Lean identity connects literal distinct-position counting to histogram convolution on every actual prefix. An ordinary joint supplier-capacity theorem excludes a relaxed 91-position histogram that passes all singleton tests. Universal avoidance of 5 and 9 remains open. See `review/dynamics/LAMPORT_A399995.md` in the original review. [Attack cards](https://github.com/CheyLoveday/formal-conjectures/tree/34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1/research/formal-conjectures-attack-cards) · [Three-round packet](https://github.com/CheyLoveday/formal-conjectures/blob/34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1/A399995_RESEARCH_PACKET.zip) · [Controller bundle](https://github.com/CheyLoveday/formal-conjectures/blob/34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1/A399995_CONTROLLER_BUNDLE.zip) · [Closure-attempt bundle](https://github.com/CheyLoveday/formal-conjectures/blob/34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1/A399995_FULL_CLOSURE_BUNDLE.zip) |
| **Erdős #939 and other investigations** | Two standalone Lean proofs give existence for $r\ge6$ for #939. Canonical transport and existence at $r=4$ remain open. The research queue includes the #467 reserve-completion theorem, #393 fixed-width transfer, #137 four-factor slice and further attacks. [#939 campaign](https://github.com/CheyLoveday/formal-conjectures/tree/34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1/results/erdos939) · [Research queue](https://github.com/CheyLoveday/formal-conjectures/blob/34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1/research/formal-conjectures-tackle-list-2026-12-02.md) |

The original review’s Lean assurance covers **43 selected declarations** (28 new,
15 upstream) across the finite plane, arithmetic, and recurrence proof fragments.
Its receipts are independent of the A223732–A223734 Modal attempt. The local
intake checks cover archive integrity and selected mathematical replays.
See `review/lean/README.md` inside the original review for the declaration-level
assurance, the checker versions and the remaining proof obligations.
