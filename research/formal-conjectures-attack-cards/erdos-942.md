# Erdős #942 · The logarithmic maximum of square-cell occupancy

## Run directive

**Catalogue declaration** · `Erdos942.erdos_942` at `339eb89`.

1. **Lead.** Pin the SPRoUT checker and its retained JSON below. Freeze $X=32768$, $K=8$, widths $1,1/2,1/4$, four-kernel tiles, list orders 2–5 and moment orders 1–4. The witness key is the actual $(b_0,A,\mathrm{side})$ with the sorted interval indices and one exact companion row per selected interval.
2. **Producer.** Emit `pivot-rows.jsonl` from the guarded reconstruction and `moments.json` for the two sides of identity (5). Keep cross-side or different-pivot rows in the rejected controls. Read the finite fixture counts against the retained output.
3. **Independent checker.** Reconstruct companions by direct integer enumeration and count the subsets independently. Compare literal rows as well as aggregate counts. Then examine one symbolic halving split and return `review.md` with either a bound uniform in the source order or the first missing arithmetic estimate. The finite panel is complete at the stated widths and orders only.

## Closure target

Let $h(n)$ count powerful integers in $[n^2,(n+1)^2)$. Establish a finite positive $c$ with an eventual upper bound $h(n)<(\log n)^{c+o(1)}$ and an infinitely-often lower bound $h(n)>(\log n)^{c-o(1)}$, with one vanishing error function as in Lean. Equivalently the limsup of $\log h(n)/\log\log n$ is finite and positive. The published positive lower exponent supplies positivity. A polylogarithmic upper bound on the strict-cell maximum supplies finiteness, with the left-hand square added back. The exact value of the exponent is a separate question. [Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/942.lean#L32-L45) · [Lower-exponent source](https://www.impan.pl/shop/publication/transaction/download/product/83053)

## Existing work and first gap

The SPRoUT equal-denominator branch works on balanced multipliers and squarefree kernels at $B=T^{2/5}$, with height below $T$, strict joint span below $\delta$, least-kernel pivot $(b_0,A)$ and every companion multiplier coprime to $A$. The reviewed 16-point cap works on each short kernel interval at the same actual pivot and side. SPRoUT supplies an exact moment transfer from the occupied intervals. The open step is to bound growing-order coincidences across distinct intervals for the same $A$. Other height and mixed-denominator populations have their own obligations. [Source domain and attack map](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/research/p0942/EQUAL_DENOMINATOR_ATTACK_MAP.md) · [Moment transfer](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/research/p0942/EQUAL_DENOMINATOR_PROOFS.md)

ASA’s companion counts marked unions in original square cells and tracks marking and dilation multiplicities. Its values 27 and 32 share a square cell while lying in different prime segments. Use that control when transferring an ASA calculation back to square cells. The growing-order estimate below uses the SPRoUT signed-pivot domain. [ASA footprint and square-cell results](https://github.com/CheyLoveday/ASA/blob/8e7a88b2e0f5ffe8d1329c2e6790d52d1959d44f/research/FOOTPRINT_E942_DEBRIEF.md#what-was-counted) · [erdos-code determinant transfer](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-cross-erdos-intake/README.md#shared-determinant-method)

## First attack

For each fixed $b_0$ and side, keep the actual multiplier set $S_j$ for each occupied kernel interval $j$ under the source cost filter. If $L$ is the number of occupied intervals at an actual signed pivot, write $F_\ell=\sum\binom L\ell$. Audit one split $\ell\mapsto s=\lfloor\ell/2\rfloor$ in the exact extension identity. Seek a bound $F_\ell\le(\log X)^{C(\ell-s)}F_s$ with $C$ uniform through the source order $m$. In the extension sum, reconstruct actual convergents and impose the same $A$, side, cost and square-lift checks. Record any dependence on $\ell$ and charge it through the full chain. Alternatively, a direct $F_{\lceil m/32\rceil}\le X^{D+o(1)}$ with fixed $D$ pays this sector through the existing transfer inequality. [Exact extension identity and budget](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/research/p0942/EQUAL_DENOMINATOR_PROOFS.md#higher-order-closure)

### Strategy to test

**Locate the pivots that would consume the moment bound.** At the same signed pivots define $T(k)$ to be the number occupying at least $k$ eligible intervals. For $q=\lceil m/32\rceil\ge1$, summing Pascal's identity at each pivot gives

$$
F_q=\sum_{k\ge q}\binom{k-1}{q-1}T(k).
$$

Return the contributions by occupancy range beside the existing finite moments. Check $q=1$ against the total number of incidences and replay the abstract one-pivot concentration control. If a few high occupancies dominate, try a bound on their frequency via the simultaneous predecessor congruences at the same $A$ and side. Charge it against the displayed weights for growing $q$. An unweighted tail estimate or a fixed-order fit can miss the whole cost.

## Intermediate checks

1. **Build the right moment.** Fix $K,\alpha$, set $T=X+1$, $\delta=(\log X)^{-\alpha}$, $t=\lceil\log X/\log\log X\rceil$ and $m=t-1$. The interval catalogue uses companions of source cost $w>t$. For a given $b_0$, side and interval $j$, count each actual $A$ once in $S_j$. The bound of 16 counts companions per interval at that signed pivot. The small-cost companions have a separate $O_K(t)$ bound.
2. **Check the split exactly.** A choice of $\ell$ occupied intervals has $\binom{\ell}{s}$ marked $s$-subsets. For each marked set $I$, sum only over $A\in\bigcap_{j\in I}S_j$ and extend in $\binom{L-s}{\ell-s}$ ways at that same signed pivot. This gives identity (5) and handles $F_s=0$. It supplies an identity, with the uniform estimate on its right side still to prove.
3. **Price the missing bound.** Along a halving chain the increments $\ell-s$ sum to $m-1$. The proposed extension bound would give $F_m\le F_1(\log X)^{C(m-1)}=X^{O(1)}$ because $F_1=O_K(B^2)$ and $m\asymp\log X/\log\log X$. Alternatively, at $q=\lceil m/32\rceil$, the transfer raises $F_q$ to $m/q\le32$. Either conclusion controls the balanced equal-denominator lists. The other populations must still be bounded before using this route for the strict-cell maximum. [Transfer and proof status](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/research/p0942/EQUAL_DENOMINATOR_PROOFS.md#lemma-3-transfer-the-moments-of-occupied-tiles)
4. **Recover the catalogue quantifiers.** Adding the left square gives $h(n)$. If the other populations yield a polylogarithmic maximum, the published lower exponent gives a finite positive limsup $c$ for $a_n=\log h(n)/\log\log n$ at large $n$. For each $j$, start a block after $a_n<c+1/j$ holds eventually and end it after a term with $a_n>c-1/j$, choosing the next block start beyond the next upper threshold. The blockwise errors $1/j$ give the *same* vanishing function for both strict inequalities.

## Controls and decision

- Positive control. The saved slice at width 1 has 2,624 roots and list counts $(151,4,0,0)$ at orders 2–5. Compare with the independent integer enumeration and the per-order moment receipt.
- Adverse controls. At width 1 the triple with kernels $(57,61,79)$ and multipliers $(31,28,19)$ passes the two pivot pair tests and fails the joint span. The abstract concentration model passes fixed-order budgets and violates the growing-order budget. Require a claimed growing-order estimate to use an extra arithmetic restriction on genuine rows. [Retained controls](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/research/p0942/EQUAL_DENOMINATOR_CHECKS.json)
- A uniform extension bound pays the balanced equal-denominator sector through the existing transfer. A finite match validates the implemented join on its recorded domain. A failed estimate should name the arithmetic constraint or exponent loss responsible.

## Using ODskills and SnakeMath

- **ODskills.** Use `derive-structural-invariants` to inspect which joins fix $(b_0,A,\mathrm{side})$. Give `reframe-mathematical-bottleneck` the marked-subset identity, the chain length and the concentrated adverse model. Ask for the bound at the growing order and its total exponent cost.
- **SnakeMath.** For a finite claim, select the pinned SPRoUT checker, its inputs and the retained `EQUAL_DENOMINATOR_CHECKS.json`. Record the widths, $X$, $K$, orders and signed-pivot rosters. Compare direct integer enumeration to the continued-fraction reconstruction and recompute the two sides of (5) by counting subsets. The fixture’s four-kernel tile width exercises the implementation; the analytical cap uses its own scale. Hash the two readbacks and compare them before using the [campaign commands](README.md#using-odskills-and-snakemath). [Producer and recorded comparison](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/research/p0942/EQUAL_DENOMINATOR_PROOFS.md#exact-replay-and-claim-ledger)

From an isolated round directory, create the selection with `snakemath init`
if needed. Replace its example with this card’s exact claim and revision.
Include the source manifest, exact controls and checker output by byte
length and SHA-256. After the producer and checker supply the members,
run the following. Use the output directory returned by `run` for verification.

```sh
snakemath --mathfile Mathfile.yaml validate
snakemath --mathfile Mathfile.yaml plan
snakemath --mathfile Mathfile.yaml run --dry-run
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Handoff

Return the signed-pivot join and one extension inequality with its full growth cost, or the exact missing estimate. Record the unmatched populations and the boundary conversion back to $h(n)$.
