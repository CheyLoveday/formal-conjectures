# Replaying the local SnakeMath campaign

This campaign used the installed public odskills methods and SnakeMath’s generic campaign format. The initial targets were the exponent-seven field list and the exact mod-four declaration in Formal Conjectures. Exponent six entered through the same norm equation. The research run used local CPU workers and zero provider spend. [Initial statements](targets.json) · [Source lock](source-lock.json) · [Native attempt record](evidence/attempts.json)

| Stage | What ran | Retained result |
|---|---|---|
| Select and plan | Native campaign validation, two-lane planning and SQLite reservations. The source adapter extracted the race declaration and signature from the pinned Formal Conjectures Git object. | [Native intake](evidence/intake.json) |
| Structure and attack | Lamport Plus separated the old census, the analytic bound, the local symbol implication and exhaustive integer coverage. The class-number route tested the five possible ranks. The trace route changed variables to the least split prime and its generator trace. | [Seven](e7-arithmetic/README.md) · [Six](e6-arithmetic/README.md) · [Rank calculation](class-bands/README.md) |
| Execute | Primary exponent-seven mask and exponent-six CRT enumerations returned per-prime receipts. The first Snakemake graph ran independent exponent-seven code in 14 shards and collected all rows. The second graph ran the independent exponent-six sieve, table checks, signed-zero intervals and controls. | [Primary seven](e7-arithmetic/traces7.csv) · [Primary six](e6-arithmetic/traces6.csv) · [Independent seven](replication/traces7.json) · [Independent six](replication/traces6.csv) |
| Challenge and replay | Fresh code audited wheel membership and word bits. Known norm witnesses tested the zero-residue branches. Explicit-formula profiles supplied a second route to the finite domain. Another calculation checked the race contour, signs and moments. A Lean kernel replay checked six residue lemmas. | [Finite controls](evidence/sieve-controls.json) · [Profile outputs](evidence/analytic-profiles.txt) · [Prime-race review](prime-race/INDEPENDENT.md) · [Lean output](evidence/lean.txt) |
| Assess and return | The native journal finished both local attempts. A second campaign selection records the actual scientific dependencies, including external theorems and finite checks. The default owner admission policy is empty. The exact density declaration has no closing derivation. | [Return selection](Returnfile.yaml) · [Archive verification](packet-check.json) |
| Infrastructure control | SnakeMath’s separate W2 fixture processed the sum 42 in three disposable local runs and rejected a mutated 43. It exercised the scratch runtime and ledger paths for their fixture input. | [Mesh control and source identities](evidence/mesh-control.json) |

At the decision to change from class-number inequalities to traces we used the odskills structural-invariant and mathematical-claim attack methods. The adversarial tests concentrated on ramification, primes dividing the norm multiplier, interval endpoints, zero multiplicities and possible mass at the race threshold. Lamport Plus and the computational-evidence audit tied each conclusion to the exact step and artifact that supports it. The odskills source used for the method references was revision `6b9dbaa762a27e889798e5a7deefa27144c95f3d`.

## Replay from a new working directory

Use Python 3.12, PyYAML, Snakemake 9.20.0, a C++17 compiler supporting unsigned 128-bit integers, PARI/GP and FLINT 3.4.0. The two workflow files use local workers. The race replay accepts **FLINT_PREFIX** for its headers and libraries. On macOS its default is the bundled SageMath 10.9 FLINT installation. Lean replay uses Lean 4.35.0 and the pinned mathlib named in its note. The Git checkout for the source adapter must contain Formal Conjectures commit `7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc`. [Lean replay recipe](e7-arithmetic/LEAN.md) · [SnakeMath campaign CLI](https://github.com/CheyLoveday/SnakeMath/blob/ebd4ca7a74b3e6739f82da404ded960a776e873d/docs/campaigns.md)

Run the following from the Formal Conjectures repository root with a local SnakeMath checkout containing the named commit.

~~~sh
export FORMAL_CONJECTURES_SOURCE="$PWD"
campaign="$PWD/research/idoneal/follow-ons/snakemath"
work=$(mktemp -d)
git clone --quiet --no-hardlinks --no-checkout /path/to/SnakeMath "$work/engine"
git -C "$work/engine" checkout --quiet --detach ebd4ca7a74b3e6739f82da404ded960a776e873d
export SNAKEMATH_SOURCE="$work/engine"
python3 -B "$campaign/capture.py" replay --work "$work/proofs" --cores 4
python3 -B "$campaign/package_return.py" verify --source "$SNAKEMATH_SOURCE"
~~~

The first command running Python verifies the selected source, reserves the two native attempts, executes the two graphs, compares every trace branch and checks the recorded outputs. On the local run all 19 rules/jobs of the first graph and all 5 of the second completed. Exact repeat events are idempotent. The second Python command checks the scientific result selection, assesses it with the default empty admissions, exports the deterministic ZIP twice, compares the bytes, verifies both copies and requires rejection of a one-byte mutation. It also checks the local delivery files when present. The archive contains the selected research evidence and the native packet manifest. Package verification from an extracted archive uses the same command from its extracted root.

For a direct replay of each primary census, use the compiler and traversal commands in its proof. The portable program in `replication` is the independently written implementation invoked by the two graphs. The EKN field census below the lower cutoff is a cited theorem. Published algorithm code is linked for comparison. [Exponent-seven primary replay](e7-arithmetic/README.md#reproduction) · [Exponent-six primary replay](e6-arithmetic/README.md#reproduction) · [Independent C++ implementation](replication/verify.cpp)

To reproduce the alternate explicit-formula certificates, supply Yu’s v1.1 source ZIP to the three scripts. The checkers validate its selected digests. For the full PARI catalogue comparison, follow the data recipe in the catalogue audit. [Yu archive](https://zenodo.org/api/records/24658307/files/small-quadratic-residues-grh-v1.1.zip/content) · [Exponent-seven profiles](e7-analytic/REVIEW.md) · [Ramification-aware profiles](e7-analytic/EXPONENT_SIX.md) · [Catalogue data and checks](replication/CATALOGUE.md)

## What the native status means

The execution Mathfile identifies the two questions at intake. Its two `qualified` statuses record local mathematical returns. The expanded Returnfile is a different content-bound selection that also identifies the external premises, finite claims and conditional conclusions. Only the mathematical argument and the receipts justify the conditional results. The package verifier’s empty admission policy deliberately leaves each route unadmitted. No mutation of a Formal Conjectures declaration, canonical owner admission, publication or archive release was performed.
