# m4 — nonlinear rational base maps beyond excluded classes (Round-12)

Swarm `smy8hzmhr`, member `m4`, direction `d5`, model
`deepseek/deepseek-v4.1-flash`.

## Outcome

Scoped **exclusion + sharp reconstruction** (Round-12 bankable classes 3 and
5, plus a new uniform geometric roster-height inequality).  No proof of the
uniform joint cap, no full-premise adverse sequence, no Green-37 claim.

Four exact contributions on the original direction-unique rational graph and
its outer roster:

1. **Szemerédi–Trotter height–scale barrier (Theorem A; independently and
   concurrently also proved by m6/d13, board f9/f23).**  Under the outer
   caps on the height-`T` rational roster, every outer-extremal sequence at
   exponent `h>1` obeys
   `T <= C M^{(2-h)/2+o(1)}`; at `h=5/3` this is `T <= C M^{1/6+o(1)}`,
   strictly improving Round-11's `T <= M^{1/2+o(1)}`.  Consequence:
   total projection defect obeys
   `B(G) >= |Lambda|(h-1)log M (1-o(1)) >= c T^2(h-1)log M(1-o(1))`,
   quantitatively refining Round-11 m10's divergence.
2. **Algebraic-curve cover degree lower bound (Theorem B).**  Any curve union
   of total degree `D` covering the scalar direction–intercept graph must obey
   `D >= (1-o(1)) N/K >= M^{h-1-o(1)}` (at `h=5/3`, `D >= M^{2/3-o(1)}`).
   This excludes bounded-degree rational base maps, finite unions of
   bounded-degree algebraic curves, and one-parameter rational
   parametrizations of degree `M^{o(1)}`.  A finite quantitative inequality
   `(1-DK/N)^2 <= 1/L + D^2/(L^2 N)` is proved for `L` capped slopes.
3. **Interpolation-degree obligation (Theorem C).**  Every finite
   direction-unique rational graph with a capped slope satisfies
   `deg A_G >= N/K`; hence every surviving outer-extremal base map must have
   interpolation degree at least `M^{h-1-o(1)}` (`M^{2/3-o(1)}` at `h=5/3`).
4. **New exact three-slope rational base-map records (Theorem D).**  A
   `34`-line graph with three projections of size `8` has exponent
   `log_8 34 = 1.6958209... > 5/3 > alpha = 1.67513...`; a `20`-line graph
   with three projections of size `6` has exponent `1.67195... > 5/3`.
   These strictly improve the Round-11 `62/12` record, refute three-slope
   exponent bounds below `log_8 34`, and fail outside caps (exact projection
   sizes recorded), so they are not Green-37 counterexamples.

## Files

- [THEOREMS.md](THEOREMS.md) — complete statements, proofs, dependency leaves,
  guards and non-claims.
- [CHECKS.md](CHECKS.md) — exact commands, control descriptions and replay
  record.
- `verify_graphs.py`, `verify_chain.py` — executable exact checks.
- `out/verify_graphs.out`, `out/verify_chain.out`,
  `out/curve_certificates.json`, `out/graphs.json`, empty `out/*.err` —
  replay outputs and exact graph line lists.
- `SHA256SUMS` — hashes of all deliverables.

## Relation to Round-11/12

Round-11 excluded bounded-degree finite-field algebraic families, affine
boxes, the m2 rational locus and bounded-defect/bounded-factor products; it
recorded only the pair-count height bound `T<=M^{1/2}` and the 62/12
three-slope example.  This directory excludes bounded-complexity rational
base maps over `Q`, adds the quantitative degree/height obligations, and
improves the three-slope record.  The exact target
`H(Z_r,W_r)/log M <= h+(2h-2)/h+o(1)` remains open; the combined surviving
obligations are listed in `THEOREMS.md` §6.
