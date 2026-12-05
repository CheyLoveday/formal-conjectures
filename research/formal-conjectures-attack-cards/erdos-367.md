# Erdős #367(i) · Powerful parts in a fixed window

## Run directive

**Catalogue declaration** · `Erdos367.erdos_367.parts.i` at `339eb89`.

1. **Source reviewer.** Freeze the $k=3$ instance of the catalogue target and the positive $D=7$ Pell orbit in the pinned #938 source. Work on every $j\ge0$ in this one orbit for the analytic question. Freeze $j\in\{0,97,98\}$ and primes $\{2,197\}$ for finite valuation controls, with the separate window $(8,9,10)$ for the product convention. Save the source and scopes in `source-lock.json`.
2. **Arithmetic analyst.** In `valuation-budget.md` express the shortfall as $\log B_2(x_j^2-1)=o(j)$ and account for local factors with the key `orbit revision, j, x_j, middle x_j^2-1, prime`. For `split-valuations.json` use the custom producer with $x_0=11427$, $x_1=2984191388685$ and $x_{j+2}=261152656x_{j+1}-x_j$. Keep both adjacent factors and the unresolved prime contribution on the same index.
3. **Independent checker.** Reconstruct the selected Pell states by modular norm-one powering, then compute each prime valuation directly on the middle and on its two factors. The 197-adic depths must be $1,1,2$ at $j=0,97,98$, respectively. At $j=0$ the full middle factorisation gives powerful part 8. The window $(8,9,10)$ must give individual-product 72 and whole-product 144. Write `independent-check.json`.
4. **Reviewer.** Stop with `orbit-verdict.md`. A uniform subpower estimate pays this length-three orbit. A power-sized middle contribution on an unbounded subsequence refutes #367(i). Finite controls certify the stated rows, and an uncovered large-prime estimate stays open with its needed bound.

From the local evidence directory, use `snakemath --mathfile Mathfile.yaml validate`, `snakemath --mathfile Mathfile.yaml plan`, and `snakemath --mathfile Mathfile.yaml run --dry-run`. After the valuation producer and independent checks supply their files, use the packaging commands below. The packet binds the finite rows. Any unbounded conclusion needs the orbit argument.

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Closure target

For every fixed integer $k\ge1$, prove $\prod_{i=0}^{k-1} B_2(n+i)\le n^{2+o(1)}$ as $n\to\infty$. Here $B_2(m)$ retains each prime power of $m$ with exponent at least two. In $\varepsilon$-form, the bound $n^{2+\varepsilon}$ must hold eventually for every $\varepsilon>0$, with the threshold allowed to depend on $k,\varepsilon$. A negative answer needs one fixed $k$, one $\varepsilon>0$, and arbitrarily large violations. The stronger $O_k(n^2)$ question is already answered negatively for $k\ge3$. [Pinned Lean statement and lower bound](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/367.lean#L30-L86) · [Construction discussion](https://www.erdosproblems.com/forum/thread/367)

## Existing work and first gap

The SPRoUT work records the exact coordinate $d(m)=\prod_{v_p(m)=1}p$, so $B_2(m)=m/d(m)$. The question is equivalent to a lower bound of $k-2$ on the liminf of $\sum_i\log d(n+i)/\log n$. At $k=3$ the first substantive threshold is one. A source for testing a method is the retained Pell orbit $x_j^2-343y_j^2=2$, where both outer terms of $(x_j^2-2,x_j^2-1,x_j^2)$ are powerful. The middle contributes the whole factor above the product of the outer two. The result at prime 197 illustrates exact valuation transport under the cited D7 hypotheses. [SPRoUT formulation](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/sprout/source/supplied-consolidated-formulation-20261026.md) · [Pell orbit and valuation sources](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0938-pell-window-interlopers-1.md#L123-L195)

## First attack

Can the exact factorisation of $x_j^2-1=(x_j-1)(x_j+1)$ supply $\log B_2(x_j^2-1)=o(j)$ on the retained Pell orbit? Since $\log x_j$ grows linearly in $j$, this is the local budget for the subpower bound. Use ODskills' theorem-budget method to write the two factor contributions, the allocation at the common prime 2, and the residual from primes outside the panel with proved valuation laws. Keep all valuations on the same $j$. Compare the available bounds with the required budget and name the first unbounded prime contribution that remains. A proof of the orbit estimate would pay the corresponding length-three sector.

### Strategy to test

**Try one square-divisor bound in place of many valuation bounds.** For $m=x_j^2-1$, let $s_j$ be the largest integer with $s_j^2\mid m$. Prime by prime, $s_j^2\le B_2(m)\le s_j^3$, since $2\lfloor e/2\rfloor\le e\le3\lfloor e/2\rfloor$ for $e\ge2$. The orbit target is therefore equivalent to $\log s_j=o(j)$. At $j=0$ the checker gets $s_0=2$ and $B_2(m)=8$, with equality in the upper bound. Try to bound the *product* of all square divisors contributed by the two flanks, using the exact allocation at 2. A bound for the largest individual prime square leaves that product open. A fully powerful middle would also give a triple for #364. [Shared orbit and endpoint test](erdos-938.md)

## Intermediate checks

1. **Checked reduction.** The outer factors contribute $(x_j^2-2)x_j^2$. For $n=x_j^2-2$, their product divided by $n^2$ tends to 1. For the length-three orbit, this reduces the target to the middle subpower bound. Exponential growth of $x_j$ converts it to $\log B_2(x_j^2-1)=o(j)$.
2. **Checked allocation and conditional input.** The factors $x_j-1$ and $x_j+1$ have gcd 2 and exactly one has depth one at 2. Consequently $B_2(x_j^2-1)=2B_2(x_j-1)B_2(x_j+1)$ on this orbit. The stated $197$-adic formula gives an $O(\log(j+1))$ logarithmic contribution at that prime under its D7 inputs.
3. **Open.** Bound the retained depth-weighted sum over all other primes by $o(j)$ on the same original orbit. If it stays above a positive multiple of $j$ on an unbounded subsequence, the orbit already refutes #367(i). A proved subpower estimate consumes only this length-three sector.

## Controls and decision

- **Positive control.** At the initial orbit point $x_0=11427$, use $x_0^2-1=2^3\cdot29\cdot197\cdot2857$ to check $B_2(x_0^2-1)=8$. Retain both powerful outer terms.
- **Adverse control.** In the window $8,9,10$, the product of individual $B_2$ values is $72$, while $B_2(8\cdot9\cdot10)=144$. The allocation must preserve the distinction between the #367 and #935 observables. An $O(n^2)$ upper-bound attempt must also survive the reported $n^2\log n$ lower construction.
- **Decision.** A uniform subpower estimate closes this length-three orbit. A power-sized lower bound along an unbounded subsequence of this orbit disproves #367(i). Finite observations or a bound on a fixed prime panel alone identify where to look for the remaining contribution.

## Using ODskills and SnakeMath

Use `reframe-mathematical-bottleneck` to align the prime-by-prime budget with the single $o(j)$ target. Use `attack-mathematical-claim` to stress-test any transfer from a fixed prime panel to its complement and the proposed sharing rule at 2. Lock the exact recurrence in the pinned #938 note, the SPRoUT reformulation and the chosen finite index and prime ranges. A custom producer would write one split-factor valuation table with the original factors, certified depths and any unresolved cofactors. Use `audit-computational-evidence` for a checker that reconstructs $x_j$ independently and compares direct valuations of the middle with the two-factor allocation.

Bind the producer and checker outputs as Mathfile members for a planned SnakeMath finite claim. The installed campaign workflow validates and packages the bound inputs and receipts. An orbit-wide growth conclusion requires a separate argument in its stated scope. [SnakeMath campaign input and assessment](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Retain the exact recurrence, factor identity, fixed-prime coverage and the uncovered-prime inequality with its height parameter. Record the other length-three sources and larger $k$ as independent obligations. [SnakeMath finite and reviewed evidence records](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md)
