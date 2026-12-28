# Final staged checks

- Staged files are confined to `research/green-37/round-10-global-closure/`:
  230 files, including all post-checkpoint accepted results and the final
  monitor package. No unrelated path is staged.
- `git diff --cached --check` reports five trailing-space lines in preserved
  member artifacts: four Markdown hard line breaks in
  `candidates/shadow-m3/review.md` (lines 3–6) and one Python trailing space in
  `candidates/shadow-m5/check_m6.py` (line 34). Those original evidence bytes
  and their hashes are deliberately preserved, not normalized.
- The same check with those two preserved evidence files excluded passes every
  other staged file. No lead-authored file has a whitespace error.
- Candidate artifacts: 253 hashes pass. Final monitor: all nine SHA256SUMS
  entries pass. JSON/JSONL validation passes. Local links: 23 in 18 documents,
  no issues. Canonical Green-37 source identity is unchanged; no Lean build was
  run. The final manifest has 309 entries plus itself.
