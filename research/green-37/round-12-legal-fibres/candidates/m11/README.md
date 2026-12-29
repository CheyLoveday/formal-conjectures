# m11 / d15 — legal extremal modification and second-cut transfer (Round 12)

Status: **no uniform cap, no full-premise adverse sequence.** Bankable category 5
(reconstruction) with five exact finite theorems checked on genuine chains. All math and
the narrowed obligation are in `MODIFICATION_THEOREMS.md`.

## Files
- `MODIFICATION_THEOREMS.md` — theorems 1, 2, 3 (+ lemma 3a), 5, proposition 6, finite
  diagnostics, hostile controls, Obligation V, file index.
- `src/chain_core.py` — verbatim copy (before `__main__`) of Round-11 m11 `g1_exact.py`
  (genuine-chain engine; not new).
- `src/pencil_modification.py` — new checks P1 (pencil-intersection form), P2 (identity
  $I(X;D|Z_r)=H(D|Z_r)-H(D|U)$), P3 (invisible modifications: exact TV, entropy-change
  bound, additions), P4 (conditioning bound), E1 (matched-family independence controls),
  E2 (deletion diagnostics, optional).
- `src/per_line_effect.py` — per-line deletion effects and additivity (diagnostic).
- `src/summarize.py` — summary printer for the JSON run files.
- `out/` — run outputs (`run_all_quick.json` = P1–P4 + E1; `run_all.json` = also E2;
  `per_line_round09.json`, `per_line_small.json`, `per_line_ratio.txt`),
  `source_hashes.txt`, `replay.log`.

## Replay
```
python3 src/pencil_modification.py all          # ~1 min: P1-P4 on 5 chains + E1
python3 src/pencil_modification.py all e2       # ~3 min: adds E2 deletion diagnostics
python3 src/per_line_effect.py round09          # ~17 min: per-line effects
python3 src/summarize.py out/run_all_quick.json
```
Exact combinatorial checks are in rational arithmetic; entropies use 60-digit decimals
and are diagnostics of identities proved in the document, not certificates of asymptotics.

## Not done
No Lean file; no canonical/journal/admission edits; no other member's files touched; no
dependency installed. Obligation V (descent or pinned support) is open.
