# Green 37 link audit

## Current scope

The active Markdown surface is `research/green-37/` and `reproductions/davis-arithmetic-kakeya-strict/`, excluding the frozen raw monitor transcript `research/green-37/round-08-legal-support/candidates/monitor-m1/custody-ledger.md`. External URLs are checked only for syntax by the parser; reachability is not tested.

The checker is `.skill/link-management/scripts/check_links.py`, run with `/usr/bin/python3` and `markdown-it-py 3.0.0`. An initial attempt using `.research-venv/bin/python` failed before checking with `ModuleNotFoundError: No module named 'markdown_it'`; no dependency was installed.

## Repairs and frozen exclusions

- Added the missing Davis checker `reproductions/davis-arithmetic-kakeya-strict/source/gap_check.py` from byte-identical programme copies, SHA-256 `542e3eea42981426463969e1d7d5d6de8318053a033f242be43e625a2fcb8bf9`. Fresh execution passed 5,760 cut tests and 1,024 distinct interpolation codes. This repairs the three `missing-target` findings in `source/audit.md`, `source/gap.md`, and `source/strict.md`.
- The frozen monitor ledger has two relative links to `independent-attempt.md` and `primary-m3-audit.md` that were valid only in the shadow member's original directory. It is excluded rather than rewritten. [The reader note](round-08-legal-support/candidates/monitor-m1/README.md) gives the actual destinations.

The final command and JSON result are in `verification/link-audit.json` under this directory. The checker reports local path/anchor validity only, not visual rendering or mathematical fidelity.
