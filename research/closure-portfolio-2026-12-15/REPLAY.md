# How to reproduce the checks

Use this directory after extracting the whole bundle. The local run used Python 3.12.3, Apple clang 21.0.0 with C++17, and SnakeMath 0.1.0a5 on PATH. The standalone commands below need Python 3.10 or later and the same SnakeMath version. The full finite exhaustion also needs a C++17 compiler named c++. The direct residue checker uses four local threads. No paid service, Lean build or mutable campaign authority is needed.

~~~sh
shasum -a 256 -c SHA256SUMS
python3 -E -B verify.py --full
~~~

The verifier checks every pinned input, claim, retained artifact and review against the frozen records. It re-exports the internal packet, requires byte equality, re-evaluates three selections and fifteen frontiers, and requires rejection of both an altered prime-block source inside a test packet and a wrong admission policy. It replays the four Python panels and the separate Ramanujan-prime controls. With --full it compiles both A113258 programs in a temporary directory, reproduces the survivor panel and independently checks all rows and five adverse mutations. Without --full, the exhaustive C++ checks are skipped. The manifest covers the files alongside it, including these instructions.

For the optional online comparison of the ClassicalABC source hash, two Wiseman files, the #944 sources and external audit metadata, run the following with curl available. It only reads the downloaded files. It does not invoke Lean.

~~~sh
python3 -E -B external/check_sources.py
~~~

For native packet verification alone use the following.

~~~sh
snakemath -m Mathfile.yaml packet verify evidence/research.zip \
  --checkpoint records/checkpoint.json --admissions records/admissions.json
snakemath -m Mathfile.yaml frontier --target FC1215/e137 \
  --checkpoint records/checkpoint.json --admissions records/no-abc.json
~~~

## What actually ran

* After exploratory research the [plan](PLAN.md) and all [input declarations](inputs/) were frozen under [the Mathfile](Mathfile.yaml). One round named first reserved five attempts through native ingest. Five independent card identities share the same input set. The 5,400 seconds per card are an accounting allocation. No process was killed on a timer. The observed elapsed seconds from each reservation to the frozen return were 232.774 for A113258, 149.801 for A190969, 509.348 for #137, 700.557 for #367 and 573.842 for #936. These periods overlap.
* Three specialist agents contributed discovery or audit. Each final [return](records/returns/) was separately checked by an agent other than its author. [Review records](records/reviews/) capture the supplied verdicts against the exact return hashes. They are internal mathematical reviews. The final #137 return includes the subsequent threshold argument and a fresh review of those bytes.
* A native dry run preceded actual SnakeMath round dispatch with Snakemake. It applied five reviewed returns, inspected the frontier and emitted [no automatic children](evidence/followups.json). Snakemake then ran the plan, assessment and packet stages. It did not author the ordinary proofs or run a Lean kernel. The [workflow receipt](evidence/workflow.json), [plan](evidence/plan.json), [checkpoint](records/checkpoint.json) with 15 events and [verification](evidence/verified.json) are preserved. The live reservation database is outside this replay. Do not resubmit the cards to reproduce a frozen result.
* The scope is one claim per submission, including all four #936 declarations in one. Each derivation cites its primary proof digest. The review binds the complete accompanying files. External hypotheses and citations are carried in the scope and proofs. The no-abc selection manually omits all three abc-dependent submissions. Some component results inside those submissions are elementary. They are not separately scored.
* There is no new formal proof receipt. The input Lean statements retain their upstream placeholders. The independent #944 source comparison, historical credit and the Ramanujan short-interval consequence are outside the sealed five submissions.

| Item | SHA-256 |
|---|---|
| Campaign | 390155122380cac792fa385db86b61103c065383d0865b8dd5bd427dca478edc |
| Checkpoint | 1b02e98699ee86db97a25cffeb4e43a9e073ad80b572cd658e30e6628acff431 |
| Full selection | a312823dc7b2acc4e19a879ce4c6e905151cf8e2541dec46af0cf92ea495b6d9 |
| SnakeMath packet | 1bdac8ea5f48dbcd0ba4ba10a96687936d73e0c7cef1e6bd62d3a57855d1c428 |

The [original source licence](inputs/LICENSE) travels with the five unchanged catalogue inputs. Source links and exact revisions are listed in the [index](README.md) and [source inventory](evidence/sources.json).
