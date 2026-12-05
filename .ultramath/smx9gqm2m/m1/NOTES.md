# Erdős 939: checked $r\ge6$ existence proof

## Result and scope

`Erdos939SixPlus.lean` proves

`Erdos939.main : ∀ r ≥ 6, (Erdos939.Erdos939Sums r).Nonempty`.

The source has one import, `Mathlib`, and reproduces `Nat.Full`, `Finset.Coprime`,
and `Erdos939Sums` verbatim from the project definitions. `check_definitions.py`
checked those declaration texts against the read-only sources. No theorem from
the canonical 939 module is referenced. This is existence only: no infinitude,
no $r=4$ or $r=5$ result, no admission/release/full-problem closure claim.

## Compile and dependency evidence

From `.ultramath/smx9gqm2m/m1/`:

```
python3 assemble.py
lean Erdos939SixPlus.lean > erdos939-six-plus.stdout.txt 2> erdos939-six-plus.stderr.txt
```

Observed exit status: `0`, recorded in `erdos939-six-plus.exit-status.txt`.
The only diagnostics are deprecation and unused-variable/simp warnings. The
last stdout line is:

```
'Erdos939.main' depends on axioms: [propext, Classical.choice, Quot.sound]
```

There is no `sorryAx`. A semantic scan for `sorry`, `admit`, `axiom`, and
`unsafe` returned no matches (`semantic-scan.stdout.txt`; `rg` status 1 means
no matches). `Audit.lean` separately prints the theorem and set definition and
rechecks the axiom list; its observed status is also `0`.

The candidate deliberately does not import the canonical 939 module. The real
project `Nat.Full` source was successfully built into this member's `.build/`
(`canonical-full-build.*`, status 0), which validates that dependency source in
the pinned environment. Building the real `Finset.Coprime` dependency stopped
at the missing object `Batteries.Data.Nat.Gcd.olean`; the exact failure is in
`canonical-finset-build.stdout.txt` with status 1. Thus no canonical-import
replay is claimed. The self-contained definitions obviate that import mismatch.
`definition-check.*` records the verbatim-definition check and SHA-256 values.

## Mathematical construction

For $r\ge6$, let $t=r/2-2$ (natural division) and $C=2\binom r3$. The zero-based
split weights are

```
splitCoeff r t i = if i + 1 < t then i + 1 else C - t.choose 2.
```

The file proves:

* $t\ge1$, $t^2+t<C$, and $t+\binom t2<C$ (`split_large`, `split_bound`).
* Every weight is positive, at most $C$, injective on `range t`, and the weights
  sum to $C$ (`splitCoeff_pos`, `splitCoeff_le`, `splitCoeff_injOn`,
  `sum_splitCoeff`).

Let $N=2^{r+1}$, $B=N!$, and choose a prime $q>B$ by
`Nat.exists_infinite_primes`. Every unsplit coefficient $2\binom rj$ and every
split weight divides $B$ and is less than $q$. This follows from
$\binom rj\le2^r$, `Nat.dvd_factorial`, and positivity.

The odd-binomial identity is proved in `odd_binomial_int` by reflecting the
ordinary add/subtract binomial sums. The sign identity is
$(-1)^{(r-j)+r}=(-1)^j$ for $j\le r$. It is cast to naturals when $B^r\le q^r$
in `odd_binomial_nat`.

The actual `Finset` is the difference leg, the images of unsplit legs indexed by
odd $j\le r$ with $j\ne3$, and the image of the split legs at $j=3$ with indices
$i<t$. The odd index set is exactly the image of $k\mapsto2k+1$ on
`range ((r+1)/2)`, uniformly in the parity of $r$. Its cardinality is
$(r+1)/2$, so the constructed cardinality is

$$1+((r+1)/2-1)+t=r-2.$$

This proves distinctness rather than inferring it from a list or gcd:

* At an odd $j$, `leg_factorization` computes the $q$-factorization as
  $r(r-j)$. Hence equal legs at $j,k\le r$ have $j=k$.
* On the split family, cancellation of the common positive $j=3$ factor reduces
  equality to equality of split weights.
* Cross-family equality forces $j=3$, contradicting erasure of that index.
* Every odd-index leg is divisible by $B$. The difference leg is coprime to $B$,
  so it is distinct from every other leg (`diff_ne_leg`). This includes odd $r$
  and $j=r$, where the leg has no $q$-power.

`constructSet_sum` recombines the split weights with `sum_erase_add` and obtains
exactly $(q^r+B^r)^r$. Every leg is positive and $r$-full (`leg_full`), with the
$j=r$ no-$q$-factor case handled explicitly. The difference and sum are $r$th
powers. For joint coprimality, a common prime divisor of the difference leg and
the $j=1$ leg is shown to divide both $q$ and $B$, contradicting
`q.Coprime B`; no pairwise-coprime assumption is introduced.

## Controls run

* `Final.lean` and the standalone candidate instantiate the universal theorem
  at $r=6,7,8$.
* `Audit.lean` checks $r=6,7,8$ split-data examples and parity/index boundary
  computations.
* The duplicate pair `{16,16}` has `Finset.card = 1`, recorded directly in the
  candidate.
* `Audit.lean` proves a constant family on `range 2` is not `Set.InjOn`, so the
  cardinality interface cannot accept repeated legs.
* `AdverseR4Fail.lean` tries to apply the theorem at $r=4$. Its expected nonzero
  status is 1; `adverse-r4.stdout.txt` records that `decide` proves $4\ge6$
  false. No $r=4$ existence assertion is made.
* The observed $r=8$ weights are $1,111$; $r=6$ and $r=7$ each have the single
  weight $40$ and $70$, respectively.

## Files

* `Erdos939SixPlus.lean`: complete standalone candidate (primary artifact).
* `OddIdentity.lean`, `Split.lean`, `Guards.lean`, `Package.lean`, `Final.lean`:
  smaller compiled proof layers, with their own stdout/status logs.
* `assemble.py`: regenerates the standalone file from those layers.
* `Audit.lean`, `audit.*`: target/axiom/boundary/adverse checks.
* `erdos939-six-plus.*`, `candidate-olean.*`: actual compiler output/status.
* `definition-check.*`, `check_definitions.py`: source-definition comparison.
* `SHA256SUMS`: final artifact hashes.
