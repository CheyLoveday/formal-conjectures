# Erdős #939, r=4 — independent shadow report

## Outcome

**No witness candidate arrived, and global existence remains unresolved. This
is not a nonexistence or finiteness claim and uses no ABC-conjecture premise.**

The main new shadow computation is an independently replayed, exhaustive direct
search which found **no target with `c <= 10^18`**. This bounded conclusion does
not depend on ABC catalogue completeness. The separate full catalogue replay
also found no hit and agreed exactly with primary m1. No integer witness was
available for radical/quality evaluation or Lean certification.

All work is confined to `.ultramath/smx9ffsk9/m1/`. Phase 1 was saved and hashed
before any primary artifact was read.

## Phase 1: independent exact precheck

Artifacts: `phase1/precheck.py`, `phase1/results.json`, `phase1/NOTES.md`, final
stdout/stderr/status, and `phase1/SHA256SUMS`.

* Exact definition: `n>0` is 4-full iff every prime exponent is at least 4;
  `1` qualifies vacuously.
* Trial-division and smallest-prime-factor implementations reconstruct their
  factorizations. A factorization of every integer through 1,000,000 gave 117
  values. The independent `x^4*y^5*z^6*w^7` generator agreed at all 15 tested
  inclusive bounds through 1,000,000; at that bound it had 156 rows before set
  deduplication and 117 values afterward.
* Universal generator coverage is proved in `phase1/NOTES.md`: every `e>=4`
  has `e=4A+5B+6C+7D` by bases 4,5,6,7 and induction step `e-4 -> e`.
  Distributing prime powers among the four bases proves both directions.
  Certificates were machine-checked through exponent 10,000.
* Duplicate control: `1024=4^5=2^4*2^6` has the two distinct tuples
  `(1,4,1,1)` and `(2,1,2,1)`; the raw list contains both and the set contains
  one value.
* Positive controls `1,16,81,2^4*3^5` passed. Adverse controls
  `2,4,8,2^4*3^3` failed as required. `(16,81)` has `c=97=97^1`, so only its
  first two legs pass. Repeated `(16,16)` and distinct noncoprime
  `(1296,2592)` were rejected even though all three legs in each adverse
  triple are 4-full.
* For an actual target, the notes derive `gcd(a,c)=gcd(b,c)=1`, hence
  `rad(abc)^4 | abc`, and distinctness gives `4abc<c^3`. Therefore

  `rad(abc)^4 <= abc < c^3/4`, `4*rad(abc)^4 < c^3`,
  `quality > 4/3`, and `rad(abc)<c`.

  The executable quality comparison is the exact integer test `c^3 > rad^4`,
  never a floating logarithm.

Frozen Phase 1 manifest SHA-256:

`e8e6e7c3b09c3087c36e8301af90a948a8a913b2864d697f5fd6e07e1b126caa`.

The subsequent `sha256sum -c` verification passed; verification logs do not
alter the frozen bundle.

## Phase 2A: source-independent direct replay

The reviewed primary m3 C++ source was copied read-only into
`phase2/direct_m3/`. Its source and copy both have SHA-256
`7559ba62c1013c2893e97f804cf8ce87c2972feafff62b5f539611ec0c54b78d`.
The shadow compiled its own binary with g++ 16.2.0.

The small validator passed all predicate controls, exponent controls, generator
count checks through 1,000,000, and exact brute-force sum comparisons at
`(r=2,X=20000)` and `(r=3,X=1,000,000)` and `(r=4,X=1,000,000)`.
See `validation.stdout.txt`.

Completed direct runs:

| inclusive `X` | generated 4-full values | tested viable `a<=b` pairs | all sum hits | coprime hits | status |
|---:|---:|---:|---:|---:|---|
| `10^14` | 21,661 | 215,276,034 | 88,627 | **0** | `COMPLETE`, exit 0 |
| `10^18` | 246,653 | 28,031,495,188 | 1,383,570 | **0** | `COMPLETE`, exit 0 |

Logs: `search_1e14.stdout.txt`, `search_1e18.stdout.txt` and corresponding
stderr/time/status files. The second run took 698.58 seconds under CPU
contention and explicitly emitted the expected `COMPLETE R=4 X=...` row.

### Why the direct replay covers its stated scope

This argument is recorded mechanically with exact regenerated counts in
`replay_certificate.json` and `certify_replay.py`.

1. The C++ prime-support recursion emits only r-full numbers and cannot emit
   duplicates: each emitted exponent is at least r and increasing prime
   supports give a unique recursion path. Its output is therefore a subset of
   the true 4-full set.
2. The shadow's proved complete generator independently produced exactly
   21,661 and 246,653 values at the two bounds. Equal finite cardinality of a
   subset implies exact set equality. This also removes any dependence on the
   floating-point root estimate used only to choose a sieve overestimate in
   the C++ code.
3. For any full `a<=b` with `a+b<=X`, necessarily `a<=X/2`. The C++ loops over
   every such `a`, then every full `b>=a` through `upper_bound(X-a)`. Its hash
   set contains every full sum through X. Each addition is bounded by X before
   execution, so it cannot overflow. Hence every target with `c<=X` is tested.
4. The code tests `gcd(a,b)=1`; positivity and full legs are built in. The
   target's distinctness causes no issue: a repeated coprime pair is `(1,1)`,
   whose sum 2 is not 4-full. Zero coprime hits therefore excludes all target
   witnesses in the stated domain.

This is an exact bounded computational negative, not a universal theorem.

## Phase 2B: independent full catalogue replay

The separate script `phase2/independent_catalogue.py` generated its own set and
streamed every row of the read-only primary gzip. Exact outcomes:

* compressed SHA-256
  `8d40b46d6962aa14b2f4723eafcbaa68644a786a5b35db0d706a22ce51fd912c`,
  matching primary; independent `gzip -t` passed;
* 461,648,558 decompressed bytes, SHA-256
  `a1f8a67ce3825fb2baf22de2b14a140ff7ef65c04f0a4714b3c2b0ee5f5aff6e`;
* 14,482,065 rows, all satisfying the strict `c,a` grammar, `0<a<b<c<10^18`
  and gcd/order checks; no duplicate `(c,a)` even nonadjacent within a `c`
  group; last row `999999998000000001 1`;
* 246,653 generated values and 513,206 raw generator representations;
* sorted-uint64-little-endian set SHA-256
  `479e8bb8acfd37fa4e6529c3467f19aafa22bad5ae53bc5d9e45a59b4f356a1a`,
  exactly equal to primary's binary set;
* 1,269,560 rows with c 4-full; 100,171 with exactly two 4-full legs;
  **zero witnesses**.

All decisive counts match primary `screen_report.json`. The retained report is
`phase2/independent_catalogue_report.json`.

`SOURCE_AND_SEMANTICS.md` audits the external coverage. Palenstijn's Chapter 7,
retained as `palenstijn_ch7.pdf` with SHA-256
`e8a3cc6be1cd3e7d0df5799e853aeee617c74bf126f0987b98f36b22aacc3e12`,
defines ABC triples by `a+b=c`, `a<=b`, gcd 1 and `rad(abc)<c`; proves the
radical-rectangle enumeration coverage; and reports the work-unit checks and
14,482,065 rows below `10^18`. The shadow did not rerun ABC@home. Thus the
catalogue-only inference uses that external completeness argument, while the
direct `10^18` replay above does not.

### Parser and current primary-code checks

Blank lines, unterminated rows, truncated gzip, decreasing c, equal legs,
noncoprime rows, and `c=10^18` were rejected; `c=10^18-1` passed the structural
boundary control. Primary rejects only adjacent duplicate rows: a diagnostic
nonadjacent duplicate was accepted, but the stronger independent real-file
scan found no duplicates. See `binary_and_controls.json`.

An initially read primary m1 version imposed pairwise gcds on generator bases
and had a failing self-test. It omitted the valid 4-full number
`512=2^9=2^4*2^5`. Primary removed those filters before the shadow copied its
source. Current snapshot SHA-256
`9bbeaa0a864265542888cf2c76f52be75f77d411db62a77ab1c1a9a9c46e3414`
passes its self-test, includes 512, and matches the factor reference at
200,000. The old defect is not attributed to the fixed artifact. The outdated
failed audit and its stderr are retained rather than hidden.

## Lean semantics and other submitted primary routes

Read-only inspection of canonical `939.lean`, `Nat.Full`, and `Finset.Coprime`
establishes that `(Erdos939Sums 4).Nonempty` uses a two-element `Finset Nat` of
positive full summands, Finset gcd 1, and a full sum. For `S={a,b}`, card 2 is
exactly `a!=b`, sum is `a+b`, and gcd is `gcd(a,b)`. `Nat.Full 4 n` requires
`p^4|n` for every prime factor. Sources and hashes are in
`SOURCE_AND_SEMANTICS.md` and `canonical_semantics_sources.sha256`.

No witness-specific Lean file arrived. **Candidate arithmetic, separate full
factorizations of witness legs, radical/quality evaluation, Finset construction,
no-sorry compilation, and `#print axioms`: NOT_RUN.** A generic project-import
probe failed because local project oleans were not built; it did not test any
candidate or change the source-level semantics conclusion.

Primary m4 (Gaussian specialization), m5 (transfer/Pell–elliptic), and m6
(quartic/Jacobian) notes report zero witnesses in their explicitly limited
scopes. Their scoped computations were inspected but not used as shadow
premises and were not independently replayed. Primary m5 leaves five Walsh
instances unresolved, not positive witnesses; large unresolved cofactors were
not factored by this shadow. The small mixed-exponent log inspected from
primary m2 reports zero valid witnesses only for its declared pure-power term
sets. Its broader claims, if any, were not used.

## Failed checks and exact residuals

* Phase 1 development recursion and adverse-radical helper defects were fixed
  before freezing; only the corrected final run is an acceptance artifact.
* The outdated primary-m1 defect hypothesis failed against the already fixed
  source and is explicitly retained in
  `primary_m1_outdated_assumption.stderr.txt`.
* The Lean import probe failed for missing project modules as described above;
  there was no witness compilation.
* No other final shadow oracle, direct-search, catalogue, parser, binary-set,
  or integrity assertion failed.

**NOT_RUN / unresolved at final observation (2026-12-04T20:54:53Z):**

1. Any target with `c>10^18`; global r=4 existence and both finiteness issues.
2. Primary m3's `X=10^20` run: only generator output and progress
   `next_i=163864/815514` were present, with no `COMPLETE`. It is not accepted
   as a negative result, and the shadow did not replay it.
3. `big_triples.gz`, curated `q>1.4`, high-merit, and unbeaten-table shadow
   screens: NOT_RUN. Such discovered/curated lists would not be universal
   without separate coverage proofs.
4. Full factorization of primary m5's five unresolved Walsh cases and the
   remaining unstructured/mixed-signature families: NOT_RUN.
5. Witness-only arithmetic, radical, quality, and Lean checks: NOT_RUN because
   no candidate exists.

All final code, self-contained notes, retained stdout/stderr/status files, and
hashes are under this member root. `SHA256SUMS` covers the final artifacts;
`SHA256SUMS.sha256` hashes that manifest. The post-manifest verification logs
are separately hashed in `HASH_CHECK.sha256`. No admission, release, campaign,
or canonical-file action was performed.
