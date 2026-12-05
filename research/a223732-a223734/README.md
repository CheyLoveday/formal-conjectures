# A223732, A223733 and A223734

The reviewed classical argument and fresh replay give maxima **793, 1885 and 4075**, with **60, 147 and 185** qualifying integers, respectively. The count uses positive sorted triples, allows repeated coordinates and requires the gcd of all three coordinates to be one.

| Start here | Contents |
| --- | --- |
| [Explainability companion](COMPANION.md) | How A343099 led to the new proofs, from the lift of 163 to global finite coverage |
| [Received proof source (Markdown)](intake/A223732_A223733_A223734_first_attack_2026-12-04.md) | Frozen source with LaTeX delimiters |
| [Received archive](intake/A223732_A223733_A223734_first_attack_2026-12-04.zip) | Original proof, programs, ledgers, witnesses and source records |
| [Mathematical review](REVIEW.md) | Reconstructed proof, source correspondence and scope |
| [Fresh replay](evidence/replay-02/result.json) | All comparisons and the additional PARI/GP control |
| [Lean and odProof handoff](odproof/README.md) | Candidate, literal reference, precise hypotheses and Modal preview |

## Intake and replay

The received archive has SHA-256 `7a223d2af8f6c15dc79a1500e49d47316eac8a858b1a0197209dd364b9037abd`. All 41 manifest entries match. The standalone Markdown is byte-identical to the archive's `PROOF.md`, with SHA-256 `b06a8576dbc4bcd795bbe6e653382afc225e08d26a49394f87c8a5305dc077f2`. [Intake receipt](evidence/replay-02/intake.json)

Run from the repository root with a fresh evidence path.

~~~sh
python3 -B research/a223732-a223734/replay.py --out /tmp/a22373x-replay
python3 -B research/a223732-a223734/generate_lean_data.py --check
python3 -B research/a223732-a223734/check_lean_data.py
~~~

The replay verifies the archive before extracting a work copy and records the commands and exit statuses. Deterministic outputs match byte-for-byte. Run reports match after excluding the Python version and elapsed-time fields. [First comparison attempt](evidence/replay-01/failure.json) · [Successful comparison](evidence/replay-02/result.json)

The clean-checkout replay on 5 December matched 16 retained outputs and all 392 complete witness sets. The portable preview also reproduced the original preview bytes. [Clean-checkout checks](evidence/checkout-check.json)

The repaired Lean candidate and reference compiled on Modal. Six checkers, the upstream Lake replay, the strict axiom audit and the protected comparison passed. The original odProof receipt records an incomplete verdict after the upstream comparator timeout. A supplemental comparator-only replay on the same authenticated exports passed, with verified receipt and cleanup. [Original terminal evidence](evidence/odproof-modal/README.md#attempt-04-terminal-evidence) · [Supplemental replay](evidence/odproof-modal/05-upstream-lake-replay/README.md)
