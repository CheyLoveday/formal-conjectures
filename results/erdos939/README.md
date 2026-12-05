# Erdős #939 research campaign

## Status and closure map

**The r=4 existence problem is still open: no exact witness has been found.**  This repository contains research evidence and candidates only. Nothing here is an admitted proof, release decision, owner acceptance or finiteness result.

The remaining existence pipeline is:

1. positive distinct coprime integers `a,b` with `a,b,c=a+b` all 4-full;
2. exact factorization/gcd/distinctness checks and a standalone no-sorry Lean witness for `(Erdos939Sums 4).Nonempty`;
3. transport of the already accepted standalone `∀ r ≥ 6, (Erdos939Sums r).Nonempty` proofs to the canonical constant;
4. only then, assemble those pieces with the canonical r=5 example into the upstream `erdos_939` existence theorem.

The upstream transport queue is [round-04-upstream-transport/QUEUE.md](round-04-upstream-transport/QUEUE.md). It has no launched swarm and no canonical edit. Canonical `FormalConjectures/ErdosProblems/939.lean` was not changed.

## Main rounds

### Round 1 — bounded searches and independent replay

- Direct exact exhaustion reports no target with `c <= 10^20`: 815,514 four-full values, 306,824,607,475 unordered pairs, 5,159,378 sum hits and zero coprime hits. The full member run was checked through its implementation, completion log and independent generator/bisection/boundary controls; it was not rerun by the lead.
- The shadow independently completed direct exhaustion through `10^18` and the lead independently completed `10^14`.
- The complete published below-`10^18` ABC file has 14,482,065 rows and zero target rows, independently streamed by primary, shadow and lead. Its completeness is a published source assertion; the direct search removes that premise for the same domain.
- The discovered-only large-c file has 9,345,651 rows in `[10^18,2^63)` and zero targets in both corrected scans. This is not exhaustive interval coverage. The initial off-by-one and stale-metadata failures are retained under `large-c/superseded/`.
- Mixed-exponent search at `N=2^63-1`, coefficient kernels `<=100000`, all 64 signatures: 61,139,842,832 pairs, 821,385 raw matches and zero coprime distinct witnesses. Any missed low-c witness must have a canonical coefficient above 100000 or an alternative included representation.
- Gaussian, transfer/Pell-elliptic and quartic/Jacobian scoped packages have independent control logs and explicit residuals; they do not combine into nonexistence.

### Round 2 — standalone r>=6 formal existence proof

Two independently produced, lead-accepted Lean proofs exist:

- [.ultramath/smx9gqm2m/m1/Erdos939SixPlus.lean](../.ultramath/smx9gqm2m/m1/Erdos939SixPlus.lean), SHA-256 `c667db07ac64ede4ea9db64512e2b4bc013d851193e63b3721c246510f6117f0`.
- [.ultramath/smx9gqm2m/m2/Candidate.lean](../.ultramath/smx9gqm2m/m2/Candidate.lean), SHA-256 `37b7c9efc53bfc69b48540cf856029a354f24634122321d24a8a6b760f4c366d`.

Both compile with only `propext`, `Classical.choice` and `Quot.sound`; both handle split positivity/injectivity/sum, q-factorization/B-coprimality distinctness, exact Finset card, joint gcd, positivity and Full guards including r=6 and odd j=r. Actual Lean is 4.35.0 while the project declares 4.33.1, and canonical import/build has not been replayed. They are standalone proof artifacts, not admitted upstream patches.

### Round 3 — new constructive mechanisms

- [Cube/Pell bridge](../.ultramath/smx9hxdu7/m1/derivation.md): exact Pythagorean/cube map; residual `A` and `C` powerful.
- [Sixth-Gaussian/Pell bridge](../.ultramath/smx9hxdu7/m2/derivation.md): exact sixth-power norm construction; residual `AL` and `oddpart(uvRS)` 4-full.
- [Coupled Jacobian/square-cover bridge](../.ultramath/smx9hxdu7/m3/DERIVATION.md): exact second curve and Pythagorean parametrization; residual `Odd4(mn(m^2-n^2))` on its explicit branch.

All three have fresh exact controls and Lean algebra certificates. No candidate survived, and none of these bridges is a nonexistence claim.

## Verification and monitoring

Round-specific verification is under `round-01-abc-identities/verification/`, `round-02-lean-six-plus/verification/` and `round-03-new-mechanisms/verification/`. Read-only monitor packages for R1–R3 preserve chronology, roster changes, failures, stale manifests and outstanding liveness questions. Monitor acceptance concerns evidence custody, not mathematical approval.

Important negative-control provenance is retained: old generator defects, early Lean sign errors, outdated manifests, off-by-one bounds, failed first import attempts and stale report metadata. Do not use superseded logs as if they were the current proof.

## Commit inventory and exclusions

The campaign source, derivations, Lean files, scripts, report JSON/Markdown, monitor snapshots, compressed logs and relevant raw Ultramath member artifacts for swarms `smx9ff8n0`, `smx9ffsk9`, `smx9fg29d`, `smx9gqm2m`, `smx9gr36x`, `smx9gsl8i`, `smx9hxdu7`, `smx9hydfx`, and `smx9hyqjd` are included. Generated virtualenvs, Python bytecode, native executables, Lean build objects and temporary build directories are excluded.

The following large inputs remain local rather than being committed, with exact hashes retained here and in the round manifests:

| Local file | Bytes | SHA-256 | Treatment |
|---|---:|---|---|
| `.ultramath/smx9ff8n0/m1/abctriples_below_1018.gz` | 187442951 | `8d40b46d6962aa14b2f4723eafcbaa68644a786a5b35db0d706a22ce51fd912c` | Canonical ABC@home dataset; too large for a GitHub single-file push. |
| `round-01-abc-identities/data/big_triples.gz` | 138738310 | `a7e6b9c755a156f44407fb944d425faf688e9a1398ca66015f8ca6afd0979c2b` | Canonical discovered-only large-c dataset; too large for a GitHub single-file push. |
| `.ultramath/smx9ff8n0/m2/weighted_2p63_k1e5_all.log` | 128760463 | `8d430f9449112c95fe713a11acce6c39f762de54fbf5b889c6ec7450295878d1` | Complete contents committed as [evidence-compressed/weighted_2p63_k1e5_all.log.gz](round-01-abc-identities/evidence-compressed/weighted_2p63_k1e5_all.log.gz); decompression reproduces exactly this digest. |

ABC dataset URLs:

- `https://pub.math.leidenuniv.nl/~desmit/abc/abctriples_below_1018.gz`
- `https://pub.math.leidenuniv.nl/~desmit/abc/big_triples.gz`

The gzip-compressed mixed-exponent log passed `gzip -t`; its decompressed SHA-256 is the original `8d430f...` above. No large file was silently truncated or omitted from the mathematical record.

## Final obligations

- Find and certify the r=4 witness, or establish a genuinely new global mechanism that justifies a different closure statement.
- Compile and review canonical r>=6 transport under the reconciled project dependency path and toolchain.
- Keep discovered-only catalogues, bounded negatives and scoped bridge results distinct from closure.
- Do not infer finiteness, SnakeMath admission, release or owner acceptance from local commits or pushes.
