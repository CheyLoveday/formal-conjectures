# Erdős 398 — round-2 closeout

## Status

The source-bound analytic card is complete. Both primary reports were accepted
as **conditional mathematical results**, one shadow report was accepted at its
weaker scope, and the monitor was accepted as an observation report. The other
shadow member exhausted its run without a submitted solution. No excluded
default cohort is used as evidence.

Primary `smx7fgh1w/m2` was selected for the strict SnakeMath chain. Its
observed wall time at normalization was `2,224,274 ms`, below the
`2,400,000 ms` reservation. The authority journal has a retained, qualified
attempt and the selected SnakeMath run is `VERIFIED`; exact preflight retry is
`IDEMPOTENT_RECORDED`.

The generated assessment still has `claims[0].disposition = OPEN`,
`grounded = false`, the derivation blocked by `ADMISSION_MISSING`, and
`owner_acceptance = NOT_REQUESTED`. No independent fixture admission or owner
acceptance was requested or performed. The Siege goal remains OPEN; it was not
edited. `FormalConjectures/ErdosProblems/398.lean` remains the original
research-open declaration containing `sorry`.

## Mathematical outcomes and boundaries

For fixed $k\ge2$ and some $\varepsilon\in\{\pm1\}$ with
$K(x-\varepsilon)<k$, primary m2 proves for $n\ge4$

$$n\le 2^{1/n}e^{3k-2}\le 2^{1/4}e^{3k-2}.$$

For at most $r$ distinct primes in that same selected cofactor, it proves

$$n\le 2^{2/n}e^2(4r+1)^{4r}\le\sqrt2\,e^2(4r+1)^{4r}.$$

Thus the squarefree branch has $n\le64$ and exactly the three known solutions.
The prime-power-cofactor branch has $n\le6531$ and exactly $(4,5)$.

Primary m1 independently gives the weaker but compatible prime-power bound
$n<2000$, exhausted $1\le n\le1999$, and checked its odd-prime-block subset
machine for $4\le n\le29$ using $2{,}890$ subset candidates. It also supplies
the exact finite-range and prime-power classifications at its scope.

The two primaries establish the same common-witness allocation: odd
prime-power blocks of $n!$ go wholly to one of $x\pm1$, while the 2-adic
valuations are $\{1,v_2(n!)-1\}$. This is not one sign valid simultaneously
across all moduli. It gives no uniform bound on $n$.

The accepted shadow `smx7gg08g/m2` proves a weaker repair
$n\le2e^2(4l+1)^{4l}$ for actual solutions with $n\ge2$, hence
$n<774{,}840{,}978<10^9$ in its $l=2$ case. It explicitly reduces a possible
classification to the externally cited Berndt–Galway search, which it did not
replay. Its $l=3$ control rejects only an estimator extrapolation, not
finiteness for that parameter. Shadow m1 produced useful unfinished artifacts
and a board finding, but no submitted solution to judge; its work is not
promoted to accepted shadow evidence.

The monitor `smx7ghtf8/m1` independently checked bounded divisor and cofactor
cases and replayed the source scripts. It found an isolated m1 prose error:
complementing an odd-prime subset does not necessarily switch the assigned
2-adic valuations of a **given** solution. At $(n,x)=(4,5)$, $S=3$ gives
$(A,B)=(6,4)$ but $S=1$ gives $(2,12)$. The earlier statement quantifying
over **all** subsets is unaffected, as are m1's script and finite result.
This rejected prose strengthening is not carried into round 3. See
`verification/comparison-note.md`.

The printed source comparison $4e^2 9^8<10^9$ is false; it exceeds $10^9$.
The new independent cutoffs above do not rely on that comparison. The source's
lower Chebyshev endpoint is false at $n=2$, but only the upper estimate enters
the maximum-exponent proof used here. No unconditional ABC import, global
finiteness claim, new $10^9$ computation or full Brocard solution is made.

## Evidence chain

- Raw submission: `candidates/m2/raw-submission.txt`; normalized report:
  `member-report.json`.
- Exact artifacts are copied outside member roots under `candidates/m2/`.
- The selected member root is `.ultramath/smx7fgh1w/m2/` as recorded in
  `roster-v2.json`.
- Return/receipt: `return.json`, `receipt.json`; selected return SHA-256:
  `28641aa67b37dd3879992d974a0b63d359ffe3946af4af7d8c50fb1e389d0c63`.
- Non-author verification: `verification/manifest.json` and
  `verification/lead-review.md`, with actual logs under `verification/logs/`.
- Native review: `review.json`, `QUALIFIED`, basis `INDEPENDENT_CHECK`.
- Gate log/head: `events.jsonl`, `head.json`; wall budget is enforced by the
  adapter, not inferred from member confidence.
- Dry-run event 9 failed with `snakemath: unknown research round` because the
  harness passed hardcoded `r1`. The lead fixed the harness to select the
  actual card round and added a non-r1 apply regression.
- Preflight event 10, successful `r2` dry-run event 11 and application event 12
  were recorded subsequently and passed. Event-0 history was not overwritten.

The governed return retains `observed.native_assurance: NOT_RUN`: the
candidate is a human-readable source proof plus Python controls, not a new
Lean proof. The local external replays are separate from that native field.

`verification/lead_controls.py` independently uses SymPy 1.14.0 exact square
and integer-root implementations through $n=6531$, exact cofactor
factorization, rational radical/Taylor bounds and small divisor/allocation
checks. It passed. Two invalid lead-control drafts were rejected before use
and their logs are retained: one import error and one deliberately too-crude
upper estimate failing the squarefree numerical cutoff. They are not
mathematical counterexamples.

## Controller validation and residual work

Current direct runs from the project root used Python 3.12.14 with
`PYTHONDONTWRITEBYTECODE=1`:

```sh
.research-venv/bin/python results/snakemath-ultramath/test_adapter_v2.py
.research-venv/bin/python results/snakemath-ultramath/test_harness_v2.py
```

Final results: **38/38 adapter tests** and **10/10 harness tests**, retained
as `../snakemath-ultramath/ROUND2_ADAPTER_TEST_RESULTS.txt` and
`../snakemath-ultramath/ROUND2_HARNESS_TEST_RESULTS.txt`. The latter now also
executes a custom `r2` apply and idempotent retry; the earlier test failures
were non-ASCII-literal and fixture-path/budget/plan-shape errors subsequently
fixed. Tests run from `results/snakemath-ultramath/` itself were an invalid
invocation because the fixtures resolve project-relative member roots from
`cwd`; those errors are not product test passes.

Monitor acceptance covers its reported 11:13–11:21 UTC observation window,
not subsequently created lead normalization/review/application records. Lead
checks cover those later events directly. Primary/shadow/monitor role policy
steps and requested/actual rosters were reconciled; the supplied host budget
convention `2 × members × member_steps` was checked, not mistaken for an
independently measured model-call count.

The remaining mathematical obligation is unchanged: establish uniform
coverage by one fixed cofactor parameter for all sufficiently large
solutions, or a new global Archimedean bound for the consecutive-coprime
machine. Fixed-$k$/$r$ finiteness alone does not supply it. Round 3 is a
separate source-bound synthesis, not a new claim of an unrestricted proof.
