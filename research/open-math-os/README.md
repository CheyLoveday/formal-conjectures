# Open Math OS research handoff

Start here for the checked results, replay code, and original inputs now
available in this checkout. The table distinguishes global arguments,
finite results, and open claims. Each packet gives its own proof and
assurance scope.

| Result | Evidence and present scope |
| --- | --- |
| **A223732, A223733 and A223734** | Maxima 793, 1885 and 4075, with complete classical lists of lengths 60, 147 and 185. The global Lean statements take the published classical inputs explicitly. The repaired candidate built on Modal. The [verification record](../a223732-a223734/evidence/odproof-modal/README.md) tracks the six-checker campaign separately. [Proof, original archive, replay, and Lean projects](../a223732-a223734/README.md) |
| **A343099** | The published theorem has its own six-checker assurance. The height-four companion recovers all 13 bounded residual cores, 61 complete witnesses and eight minimum menus. S8 remains open. [Height-four write-up on GitHub](https://github.com/CheyLoveday/a343099/blob/b217ab076f865fe8c0b58b0a9b2c306d27aff671/companions/sprout/height-four/README.md) · [Portable snapshot of the full A343099 repository](a343099-b217ab0.zip) |
| **Euler's idoneal numbers** | The external unconditional Lean proof gives the 65 numbers and maximum 1848. This repository carries the independent numerical replay, scoped Lean checks and follow-on research. The external proof and dependency pins are linked in the packet. [Claim and replay map](../idoneal/README.md) |
| **Erdős #939** | Two standalone Lean proofs supply existence for all $r\ge6$. The canonical transport and $r=4$ existence remain open. [Campaign and exact evidence](../../results/erdos939/README.md) |
| **A399995** | Exact finite results and conditional assertions about record jumps, first visits, suppliers and pair births. The all-index exclusion remains open. [Attack card and current results](../formal-conjectures-attack-cards/README.md) · [Three-round research packet](../../A399995_RESEARCH_PACKET.zip) · [Controller packet](../../A399995_CONTROLLER_BUNDLE.zip) · [Closure-attempt packet](../../A399995_FULL_CLOSURE_BUNDLE.zip) |
| **Other results and attack cards** | Includes the #467 reserve-completion theorem, #393 fixed-width transfer, #137 four-factor slice, and bounded or conditional work on other targets. [Research queue and exact continuation checkpoints](../formal-conjectures-attack-cards/README.md) · [Original tackle list](../formal-conjectures-tackle-list-2026-12-02.md) |

## Replay from the project checkout

The A343099 snapshot includes the pinned census script, transcript, new witness
ledger, mathematical write-up, publication sources and existing assurance
evidence. It can be unpacked in a scratch directory without fetching another
Git repository.

~~~sh
work=$(mktemp -d)
unzip -q research/open-math-os/a343099-b217ab0.zip -d "$work"
python3 "$work/a343099/companions/sprout/height-four/replay_height_four.py" \
  --output "$work/height-four-replay"
~~~

The numerical checks for the multiplicity packet use its original archive in
this checkout. See the verified output hashes and optional PARI/GP replay in
its [replay guide](../a223732-a223734/README.md).

~~~sh
python3 -B research/a223732-a223734/generate_lean_data.py --check
python3 -B research/a223732-a223734/check_lean_data.py
~~~

Use the included source pins to open a specific packet. Lean verification for
A223732–A223734 runs through the installed odProof CLI on Modal. A review of
the included source and retained receipts can be done independently of that
execution. The external dependencies and large ABC datasets for the #939
campaign are listed with their exact scope and hashes in its own README.
[Source pins and archive digests](sources.json)
