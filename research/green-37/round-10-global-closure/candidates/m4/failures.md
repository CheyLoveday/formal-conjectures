# Development failures and negative controls

This file preserves failures whose original output filenames were reused by
successful reruns.  No failed check is cited as mathematical evidence.

## 1. Two invalid Copy-Lemma LP row implementations

Command during development:

```bash
python3 copy_lp.py --mode singletons --output copy_lp_singletons.json
```

The first version returned, at its first case,

```text
NONFEASIBLE_OR_UNRESOLVED {"B": "0", "C": "A", "status": 2,
"message": "The problem is infeasible. (HiGHS Status 8: model_status is Infeasible; ...)"}
```

This was a programming failure, not infeasibility of an independent copy.
The elemental CMI row had incorrect signs.  After correcting that row, the
same infeasible result persisted.  A deliberately constructed independent
copy then exposed a second bug: the monotonicity row used `s-i` instead of
`s^(1<<i)`.  The diagnostic was

```text
independent_control_max_AUB 12.0
violations 73
```

After both corrections, the same control gave

```text
independent_control_max_AUB 0.0 violations 0
equality_error 0.0
solver 0 Optimization terminated successfully.
```

The successful rerun passed all 1,024 singleton-copy cases; see
`copy_lp_singletons.json`.  A subsequent run passed all 210 disjoint
recovery-closed base/copy programs; see `copy_lp_closed.json`.  These are
feasibility controls for the fixed old-cap polymatroid, not a graph
construction or a proof that every copy program is feasible.

## 2. Over-strong discarded $E$ search predicate

An exploratory search for the $B$-side coordinate $E$ tested five million
random rank-four candidates with the additional condition
$H(Y,E)\le12$ bits.  It reported

```text
no E; elapsed 24.639139083862304
```

That condition is **not** in the checked two-base premise list and was
removed rather than asserted.  With exactly the listed outer/recovery and
cross-$q$ predicates, a candidate was found after 57 trials:
$E=[7176,1221,4173,15555]$.  The final certificate independently checks
all of its required properties.  It has $H(Y,E)=14$ bits, which is allowed
by the displayed premise list.

## 3. Incorrect recovery assertion in the first two-base script

The first version of `linear_two_base_realization.py` incorrectly asserted
$D\to(U,V)$ and failed with

```text
AssertionError: ('D', 'D U V')
```

The original traceback is preserved in
`linear_two_base_realization.failed-initial.err`, with corresponding output
in `.failed-initial.out`.  The valid statements are $D\to V$ and
$(U,V)\to B$; no $D\to U$ recovery is used.  The corrected script exits 0.

## 4. Heuristic non-Shannon searches (not failures of the inequalities)

* `nonshannon_search.json`: 5,000,000 randomly sampled closed-state grouped
  Zhang--Yeung quadruples on the 353-state shared-$U$ assignment; no
  positive violation.
* `zy_ascent.json`: 20,000 coordinate-ascent starts; no positive violation.

Neither is exhaustive and neither is presented as a universal proof.  The
subsequent explicit entropic realization is stronger for the scoped
interface because every information inequality holds on an actual
probability law.

## 5. Checks not run

No asymptotic algebraic graph sequence, growing-height availability,
fresh global moving-$q$ supremum, geometric legal-support replay, or Lean
formalization was run.  Those omissions are part of the residual scope,
not successful checks.
