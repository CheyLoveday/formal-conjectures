# Erdős #938 · Consecutive powerful terms on a Pell orbit

**Separate $23^3$ follow-up.** The two-coordinate coefficient classification excludes all fixed polynomial interlopers with an effective quadratic kernel in the $23^3$ family. [Proof and exact checks](erdos-938-pell23/README.md)

## Run directive

**Catalogue declaration** · `Erdos938.erdos_938` at `339eb89`.

1. **Lead.** Lock the pinned norm-two orbit and half-open windows $I_j$.
   Use the finite panel $0\le j\le299$ and squarefree $2\le b\le5000$,
   excluding $b=7$. Label each surviving index with its coverage ceiling.
2. **Producer.** Compute $x_j$ via the integer recurrence and retain one
   row in `kernel-hits.jsonl` per orbit revision and checked $(j,b)$,
   with $x_j$ and the hit value when present. Return survivor
   indices and the omitted-tail domain. For $j=0$, reconstruct the four
   literal interlopers $130533497,130560500,130561227,130572800$.
3. **Independent check.** Recreate the orbit by multiplication in
   $\mathbb Z[\sqrt{343}]$ and check both integer multiplier bounds
   independently of the producer. For $j=16$, expect survival through
   $b=39$ and a genuine interloper at $b=313$. The cited forum panel's
   comparison is 15 survivors with smallest $j=23$. Reconcile a mismatch
   before using that benchmark. The same person can use both algorithms.
   Stop with `review.md`, the verified panel and the missing uniform same-orbit tail
   bound in the first unchecked range.

## Closure target

Decide whether there are finitely many three-term arithmetic progressions
consisting of consecutive entries of the increasing powerful-number
sequence. To give a negative answer it suffices to produce infinitely many
distinct consecutive triples in one Pell family. To give a positive answer
requires finiteness across the full sequence. For this card, use van Doorn's
family $((x_j-2)^2,(x_j-1)^2,x_j^2-2)$ with
$x_j^2-343y_j^2=2$, starting at $(x_0,y_0)=(11427,617)$.
[Pinned Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/938.lean#L33-L39) ·
[Van Doorn's construction and conjecture](https://arxiv.org/abs/2605.06697v1)

## Existing work and first gap

The retained review uses the unique representation $b^3u^2$ with $b$
squarefree. In $I_j=[(x_j-2)^2,x_j^2)$, kernel 1 gives the two squares and
kernel 7 gives the third term. Adjacency requires only that there be no extra
powerful number between the first and last entries. The enlarged-window test
also checks $x_j^2-1$, the one integer in $I_j$ beyond the last entry. If this
is the only extra occupant, the test rejects a genuinely consecutive triple.
For a fixed $M\ge7$, let $G_M$ be the orbit indices with no hit at any squarefree
$2\le b\le M$, $b\ne7$, and $T_M$ those with a hit from a squarefree
$b>M$ in the same window. A sufficient inequality is
$\underline d(G_M)>\overline d(T_M)$ on orbit indices. The published
per-kernel result and the ambient integer-window estimates leave this joint
orbit bound open.
[Exact window and conditional density bridge](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0938-pell-window-interlopers-1.md#3-window-events-three-members-and-adjacency)

## First attack

Start with $M=5000$ from the 300-index forum comparison cited in the retained
review. Ask what uniform
dyadic-band estimate on the actual Pell orbit would pay for the omitted
kernels. Use the exact integer window and recurrence to count pairs $(j,b)$
with $0\le j<J$, $B<b\le2B$, $b$ squarefree, and $b^3u^2$ in the window for a
positive integer $u$.
The uniqueness of $u$ per $(j,b)$ gives a count usable in a union bound.
Apply the ODskills incidence-budget method and look for a summable main term
and total error $o(J)$ through the last band permitted by
$b^3\le x_{J-1}^2-1$. Record the first range of $B$ where a gain or uniform
error is missing. The fixed-$M$ lower
density of $G_M$ is a separate obligation. Use the existing finite panel only
to check that both methods count the same events.

### Strategy to test

**Count only interlopers that could change the answer.** Within the true adjacency interval, test $(x_j-2)^2<b^3u^2<x_j^2-2$ for the additional kernels. Compute the enlarged-window indicator alongside it for comparison with the retained panel. Their only possible extra integer is $x_j^2-1$ after the two known endpoints are assigned to kernels 1 and 7. If that integer is powerful, the three consecutive integers starting at $x_j^2-2$ are all powerful, furnishing an immediate #364 witness once factored. For a density proof using the existing $G_M$, try bounding $|G_M\cap T_M\cap[0,J)|$ directly. Interlopers at an index already killed by a small kernel cost nothing. Compare its upper density with the lower density of $G_M$ before attempting the larger unconditional tail estimate. [#364](erdos-364.md) · [Middle factor on the same orbit](erdos-367.md)

## Intermediate checks

1. **Bind the orbit.** Lock $x_0=11427$, $x_1=2984191388685$ and
   $x_{j+2}=2(130576328)x_{j+1}-x_j$. Independently verify the first values
   by multiplication in the quadratic ring. Carry $j$ on each row and
   verify the Pell equation and three endpoints before comparing kernels.
   [Source orbit and recurrence](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0938-pell-window-interlopers-1.md#1-the-source-family-and-its-orbit)
2. **Check the event and its scope.** For squarefree $b\ge2$, take
   $u=\lfloor\sqrt{\lfloor(x_j^2-1)/b^3\rfloor}\rfloor$. Test $u>0$ and
   $b^3u^2\ge(x_j-2)^2$ using integers. Since the interval for $u$ has
   length $2/b^{3/2}<1$, one hit counts one pair. Flag $x_j^2-1$ separately.
   A survivor in the checked kernel panel remains a panel survivor.
3. **Check the density margin.** A candidate bound per dyadic band is
   $CJB^{-1/2}$ plus an error, with $C$ uniform and errors summing to
   $o(J)$ over every permitted band. This would pay $O(JM^{-1/2})$
   candidates in the tail. The band estimate and the strict comparison
   against a proved lower density for $G_M$ remain open on the same orbit.

## Controls and decision

- Positive control. Recover the seven entries in the retained $j=0$ window,
  including the expected kernel-7 term, using exact integer comparisons.
- Adverse control. The prefix through kernel 39 leaves $j=16$, but kernel
  313 removes it. A checker must distinguish survival in a panel from
  completeness of the source window.
- A summable orbit bound gives the large-kernel contribution for comparison
  with a proved lower bound on $G_M$. A bound restricted to fixed kernels
  or a panel with censored tails leaves the required comparison open.
  [Retained controls and cutoffs](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0938-pell-window-interlopers-1.md#8-data-along-the-orbit)

## Using ODskills and SnakeMath

Use `derive-structural-invariants` for the literal hit predicate,
`reframe-mathematical-bottleneck` for the dyadic incidence budget, and
`audit-computational-evidence` for a finite panel if selected. A custom
producer would use the pinned orbit and census files under
`p0938-pell-window-interlopers-1-lean`. An independent checker would use the
integer square-root interval rather than the producer's event
implementation, and would replay the seven entries at $j=0$ and the
kernel-313 failure at $j=16$. Retain a row for every checked range with
`j`, its kernel ceiling, the hits, and the uncovered tail.
[Retained census source](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0938-pell-window-interlopers-1-lean/numerics/P938NumCensus.lean)

A later `snakemath/campaign-v1` Mathfile would hash the inputs, row table
and checker readback and mark the revision and claim scope as finite.
From the local packet directory use
`snakemath --mathfile Mathfile.yaml validate`,
`snakemath --mathfile Mathfile.yaml plan` and
`snakemath --mathfile Mathfile.yaml run --dry-run`. The orbit producer
and checker are custom steps. Package the checked rows and verify the returned archive.

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

[SnakeMath bounded trajectories and censored rows](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/campaigns/formal-conjectures/p3-followup/README.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Return the same-index density budget with the exact windows, recurrence,
band range, counting multiplicity, and the first range with missing
uniformity. Keep the finite survivor count and the density comparison
as separate fields in the readout.
