# Supplied-manifest version custody

- `m13-SHA256SUMS.initial-reconstructed` is a manual reconstruction of the 19-line file returned by the earlier `fs_read`; it is not host-byte proof. Its reconstructed-byte SHA-256 is `1f1bf159b4351642de1dc9a0195cb16c309acc07a618438009a6894f50475f77`.
- `m13-SHA256SUMS.20261229T093718Z` was the first direct copy from `../m13/SHA256SUMS`. Its SHA-256 is `efbeef3a6a7f0194c16ec8d12db5099c68ccf03667017461d196bcb1f1c76569`.
- `m13-SHA256SUMS.20261229T094220Z` is the second direct copy, with SHA-256 `6664b1af5a50f51105f3ca4ef6d7f981fbf73e499f99afebd0891ee1e8e83ed3`.
- The current supplied-manifest report is `../supplied-manifest-checks.json`, captured at `2026-12-29T09:45:22Z`. The manifest is unchanged from the second direct copy; all 23 listed hashes passed and only `sha256_check.out` was unlisted. This is a coverage observation, not mathematical disapproval.
- Member files are live. Later inventories are preserved under `../inventory-history/NNNN/` before current reports are replaced; earlier observations are not retroactively edited.
