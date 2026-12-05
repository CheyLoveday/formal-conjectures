# Euler's 65 idoneal numbers

[Follow-on problems, proofs and computations](follow-ons/README.md)

Euler's list is complete and its largest entry is **1848**. For positive integers the criterion is that there are no integers `0 < a < b < c` with `n = ab + bc + ac`. The external Lean project proves that this predicate is equivalent to membership in the list, for every natural number. Its positivity condition excludes zero. [Unconditional theorem](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/IdonealUnconditional.lean#L15-L24) · [Grube's criterion in Kani, Proposition 17(a)](https://mast.queensu.ca/~kani/papers/2011K1.pdf#page=8)

## Which theorem was checked

On 2 December 2026 the Formal Conjectures catalogue tagged the problem `research solved` and stated `∀ n : ℕ, IsIdoneal n → n ∈ knownIdonealNumbers` with a `sorry` body. The external declaration `_root_.idoneal_numbers_completeness` has that type. I compared the full defining text of both `IsIdoneal` and `knownIdonealNumbers` at the two revisions. Both definitions match byte for byte, and the list has 65 distinct entries. [Catalogue statement](https://github.com/google-deepmind/formal-conjectures/blob/fd5737c67684dc91279cdb2d54f7627e5e924b3c/FormalConjectures/Wikipedia/IdonealCompleteness.lean) · [External definitions](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Defs.lean#L15-L26)

## How the proof rules out a 66th number

1. Write $u=a+b$ and $v=a+c$. A triple gives $n+a^2=uv$ with $2a<u<v$. Conversely, such a factorisation with $a>0$ gives the triple $(a,u-a,v-a)$. This connects Euler's question to strictly reduced binary quadratic forms. [Elementary equivalence](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Elementary.lean#L13)
2. Suppose a squarefree $n\geq 4{,}000{,}000$ has no triple. Counting reduced forms and bounding a Dirichlet $L$-value gives $\sqrt{n}\leq\pi\,\tau(n)(\log n+16)$, where $\tau(n)$ counts positive divisors. The analytic estimate uses nonvanishing on the real interval $[19/20,1)$ for nontrivial Dirichlet characters. The external zero-free theorem supplies it because its boundary $4374785349/5000000000$ is strictly less than $19/20$. [Analytic bound](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Analytic.lean#L113) · [Zero-free theorem](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/vendor/quasi-riemann-improved/lean/Transport/Nonvanishing.lean#L21)
3. For squarefree $n$ with $k$ prime factors, $\tau(n)=2^k$. The inequality leaves the six candidate ranges below. Every candidate has a triple. For a nonsquarefree number write $n=p^2m$ with $p$ prime. A triple for $m$ scales by $p$. If $m$ is on Euler's list and $n\geq 4{,}000{,}000$, then $m\leq 1848$ forces $p\geq 47$, and an explicit construction gives a triple for $p^2m$. Strong induction then covers all positive integers outside the list. [Thresholds](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Threshold.lean#L160) · [Complete induction](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Main.lean#L28-L74)

## Checks run in this workspace

**Lean.** The local module proves the classification for every `n ≤ 10000`, the cardinality and maximum of the explicit list, and the equivalence of the catalogue statement with the existence of a triple for every `n > 1848`. It also proves that the catalogue theorem gives cardinality 65 and greatest element 1848 for the set of *all* idoneal numbers. This last implication takes completeness as an explicit input. [Local Lean proofs](EulerList.lean)

The local replay used Lean `4.35.0` with Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. It compiled the external source for the elementary reductions, all 65 listed cases, the analytic bound and the threshold theorem. The four public declarations in the local module and the external `Idoneal.analytic_bound` reported only `propext`, `Classical.choice` and `Quot.sound`. Lean's `leanchecker EulerList` also replayed the local module from its imports.

The complete unconditional build and its axiom output come from the authors' Lean `4.34.1` run with Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`. Their two final theorems and the zero-free theorem report the same three axioms. A fresh local build of that entire dependency chain remains outstanding. [Author's build log](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/logs/2026-11-16/uncond.log) · [Author's axiom report](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/logs/2026-11-16/repo-axioms-unconditional.out)

**Independent arithmetic.** The Python checker found exactly Euler's 65 exceptions in `1 ≤ n < 4,000,000`. It recovered and substituted a triple for each of the other **3,999,934** integers. It also verified every squarefree candidate in the six higher ranges. [Python checker](check_finite.py) · [Finite domains in the external proof](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Compute.lean#L27-L55)

| Distinct prime factors | Lower bound, inclusive | Upper bound, exclusive | Verified triples |
| ---: | ---: | ---: | ---: |
| 5 | 4,000,000 | 13,000,000 | 290,063 |
| 6 | 4,000,000 | 50,000,000 | 247,573 |
| 7 | 4,000,000 | 210,000,000 | 108,712 |
| 8 | 4,000,000 | 900,000,000 | 24,888 |
| 9 | 4,000,000 | 3,900,000,000 | 2,386 |
| 10 | 4,000,000 | 17,000,000,000 | 43 |

The witness search is exhaustive. Since `2a < u < v` and `uv = n + a²`, one has `3u² < 4n`. For each eligible `u` the checker uses the largest `a` with `0 < 2a < u` and `a² ≡ −n (mod u)`. This choice maximises `v = (n + a²)/u`, so it finds a witness whenever any root for that modulus works. The high-range enumeration uses increasing tuples of distinct primes. The other `k − 1` factors have product at least that of the first `k − 1` primes, giving a finite sieve bound for the last factor.

Direct enumeration by `a, b, c` agreed through 10,000. A separate count of prime tuples reproduced all six row totals. The adjacent cases illustrate the strict inequalities. The search exhausts all possible pairs for 1848, while 1849 has the witness `(1, 4, 369)`.

## Reproduce

From this repository's root, run the arithmetic check with the Python standard library.

```sh
python3 -B research/idoneal/check_finite.py
```

For the Lean module, use the external proof checkout at `1d34517dcd0bf8c63b3def11d71023dd7de84953` with its pinned dependencies prepared. From its root run the following, setting `EULER_LIST_FILE` to the absolute path of the local Lean file. The two imported modules are sufficient for this focused check. [External build instructions](https://github.com/LW56e2/Idoneal-Completeness/tree/1d34517dcd0bf8c63b3def11d71023dd7de84953#build)

```sh
lake build Idoneal.ComputeCore Idoneal.Converse
lake env lean --stdin < "$EULER_LIST_FILE"
```
