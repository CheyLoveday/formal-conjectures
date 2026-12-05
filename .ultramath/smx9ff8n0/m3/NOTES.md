# Erdős #939, r=4 — Route C direct exhaustive search

## Outcome (scoped negative, not a solution)

No exact witness was found. The computation **exhausted** every positive pair
`a <= b` of 4-full integers with `a+b <= 10^20`, including `a=1`, and checked
whether `a+b` was in the generated 4-full set. There were **zero** such sum
hits with `gcd(a,b)=1`.

Consequently there is no requested distinct coprime triple `(a,b,a+b)` with
`c <= 10^20`. This is only a bounded computation. It makes no nonexistence,
finiteness, ABC-conjecture, catalogue-completeness, or global problem-closure
claim. Because no witness was found, factorizations of a witness, `rad(abc)`,
quality, and a Lean existence proof are **NOT_APPLICABLE / NOT_RUN**.

This extends the reported prior general bound `max(a,b)>10^14` and the public
repository's reported `c<=9*10^18` scope, but neither external claim is needed
for this run. In particular this computation also independently covers
`c<10^18`, without relying on ABC@home.

## Exact completed domains

| X (all legs generated `1<=n<=X`) | Number N of 4-full values | Tested unordered `a<=b`, `a+b<=X` pairs | All three-leg sum hits before gcd | Coprime hits | Status |
|---|---:|---:|---:|---:|---|
| `10^18` | 246653 | 28031495188 | 1383570 | 0 | COMPLETE, exit 0 |
| `10^20` | 815514 | 306824607475 | 5159378 | 0 | COMPLETE, exit 0 |

The main run is recorded verbatim in `search_r4_1e20.stdout`,
`search_r4_1e20.stderr`, and `search_r4_1e20.exit` (`0`). Its search time was
3565.26 seconds and total time 3565.35 seconds. `/usr/bin/time -v` reported
maximum RSS 83200 KiB and exit status 0. Four OpenMP threads were requested;
the time report's average CPU utilization was 277%, so no claim of dedicated
four-core execution is made.

For comparison, generation alone at `X=9*10^18` produced `N=436945`, exactly
the value reported in the independently downloaded public README. Generation
at `X=10^14` produced `N=21661`. Running the downloaded independent NumPy
implementation at `10^14` also produced `N=21661` and zero coprime solutions,
including `a=1`.

The pair totals in the two completed logs were independently recomputed by
`pair_count_audit.py`, which regenerates the sorted values and uses bisection
for each `a` instead of repeating the search loop. It obtained precisely the
same totals; see `pair_count_audit.log`.

## Generator and exhaustive coverage proof

`search_r4_128.cpp` uses `__uint128_t` for all candidate values, sums, bounds,
division guards, and gcd operations. No floating point value is an acceptance
rule.

For each prime `p`, recursion starts with multiplier `p^4`, then repeatedly
multiplies by `p`, visiting exponents 4,5,6,.... It advances to the next prime
only after finishing that exponent loop, so each emitted value is a product of
prime powers with every exponent at least 4. Conversely, if a 4-full
`n<=X` has unique factorization `prod p_i^e_i`, every `e_i>=4`; the recursion
visits precisely that ordered support/exponent vector. All intermediate
products divide `n`, hence are at most `X`, so no bound test can prune that
vector. Unique factorization also prevents duplicate outputs. The code sorts
and explicitly rejects any adjacent duplicate.

Every supported prime satisfies `p^4<=n<=X`, so `p<=floor(X^(1/4))`. The sieve
therefore contains every required prime. A floating-point expression plus 3
only chooses the sieve extent; all generated powers and bound comparisons are
exact. At the main boundary the actual sieve included 100003, above the exact
fourth root 100000, and there is no marginal floating-point acceptance.

For the pair search, let the sorted generated vector be `L`, with hash table
`H` containing exactly its values. For each index `i`, exact `upper_bound`
finds every `j>=i` with `L[j]<=X-L[i]`. The code computes `s=L[i]+L[j]<=X`
without overflow and tests `s` in `H`. Thus every pair `a<=b` of 4-full values
with `a+b<=X` is tested exactly once, and every possible 4-full sum in the
bounded domain is recognized. Hits are then tested by exact Euclidean gcd.
Counters count pairs, all sum hits, and coprime hits separately.

Semantically, `gcd(a,b)=1` and `c=a+b` imply pairwise coprimality of `a,b,c`.
The search reports coprime hits even before imposing distinctness. For r=4,
a repeated coprime pair would force `a=b=1`, but `c=2` is not in the generated
set; hence a coprime hit would automatically give distinct target summands.
There were no coprime hits anyway.

The raw values `1..X` are generated for all three legs, so `1` is intentionally
included. The adverse case `(16,81,97)` cannot masquerade as a witness: 16 and
81 pass but 97 is prime and fails. Positivity excludes 0 throughout.

## Independent validation and controls

Commands were actually run; their retained outputs show success:

```sh
g++ -O3 -march=native -std=c++17 -fopenmp -Wall -Wextra -o search_r4_128 search_r4_128.cpp
g++ -O3 -march=native -std=c++17 -fopenmp -Wall -Wextra -o dump_generated dump_generated.cpp
python3 validate_generator.py
python3 pair_count_audit.py
```

`dump_generated.cpp` includes the identical generator definition and prints
its sorted values. `validate_generator.py` independently uses trial-division
factorization and compares the **entire emitted sorted set**, not just its
count, at X=1000,10000,100000,1000000. All comparisons passed.

The same script verifies positive predicate controls `1,16,81,2^4*3^5` and
adverse controls `2,4,8,2^4*3^3`; verifies `16` and `81` pass while their sum
97 fails; and compares the full search result against naive pair enumeration
and Python `math.gcd` for `(r,X)=(2,20000),(3,1000000),(4,1000000)`. Exact lists
of solutions agreed (109, 0, 0 solutions respectively). The r=2 control finds
`1+8=9`; the small r=3/r=4 zero counts are themselves checked against brute
force, not assumed.

Every exponent `e>=4` has `e=4q+s`, `0<=s<4`. If `s=0`, it is `4q`; if `s>0`,
then `q>=1` and `e=4(q-1)+(4+s)` with `4+s` in `{5,6,7}`. This demonstrates the
standard `x^4*y^5*z^6*w^7` representation as a secondary coverage explanation;
the executable generator itself directly enumerates all integer exponents
`e>=4`, so it does not rely on selecting such a representation. The script
checks this arithmetic explicitly for every e=4..502.

`reproduce.sh` is a convenience wrapper assembled from these commands. The
wrapper itself was NOT_RUN; its compilation, validation, audit, and search
components were run separately as logged. `sh -n reproduce.sh` was run for
syntax validation.

## Boundary and residual

The code includes `c=X`: `upper_bound` and all generation comparisons are
inclusive. At X=`10^20`, that value itself is generated (`2^20*5^20`) and all
required pairs are included.

A subsequent generation-only boundary check up to `100001^4` showed the first
4-full integer above the completed sum bound is

```
100001681864144640000 = 2^11 * 3^12 * 5^4 * 43^5.
```

See `boundary_values.txt` and `boundary_factorization.log`. Thus the first
untested 4-full sum value is exactly that integer, and more generally every
`c>10^20` remains untested by this route. The boundary generation does not
claim any pairs at that new value were tested.

## Provenance, artifacts, and limitations

Actual source URLs, domains, commit identifier, hashes, and access outcomes are
in `source_info.txt`. The source copies are only corroborating material. The
full `10^20` computation is original to this route and is not a catalogue
filter. No ABC@home, big_triples, S-unit list, or curated quality list was used
by m3.

A second complete search through `10^20` was NOT_RUN (time cap). Small
brute-force comparisons, independent bisection pair-count audits, matching
public-generator counts at `10^14` and `9*10^18`, and the separate `10^18` run
are the implemented controls. They do not turn the bounded negative into a
global theorem.

The canonical `FormalConjectures/ErdosProblems/939.lean`, campaign files,
journals, reviews, and other members' files were not edited. No Lean file was
created because there is no witness to formalize.
