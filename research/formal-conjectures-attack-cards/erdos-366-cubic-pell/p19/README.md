# The square connector at degree 19 in Erdős #366

**For every integer $S>1$ with $S\equiv1\pmod{19}$, $Q_{19}(S)$ is not a square.** Here $Q_1=1$, $Q_3=2S-1$ and $Q_{j+2}=2S Q_j-Q_{j-2}$ for odd $j\ge3$. The endpoint $S=1$ gives the square $1$.

A left defect at 19 puts $S$ in this progression. This closes the requested odd-index case for squarefree $z$ supported on $\pm1\bmod38$, as well as every other integer square root on the same progression. If a last step on this branch succeeds, its connector contains a private prime of odd exponent at least three. The original question about consecutive powerful and cube-full integers remains open. Among the still-eligible odd-index left defects above 11, the next prime for the square question is 23. [Source-to-result proof](round3/argument.md) · [Original problem](https://www.erdosproblems.com/366) · [Previous square-class result](https://github.com/CheyLoveday/formal-conjectures/blob/5c8fb0dd04e21512392d9d6d123f0cbb6d9f1d88/research/formal-conjectures-attack-cards/erdos-366-cubic-pell/supplement/published-square-class.md)

## Why the congruence at 19 is decisive

Put $X=2S$ and $F(X)=Q_{19}(X/2)$. The degree-nine polynomial splits into three conjugate cubics over the real cubic subfield of $\mathbb Q(\zeta_{19})$. On $X>2$, $X\equiv2\pmod{19}$, an integral square $F(X)$ lifts to a point with that same abscissa on one elliptic curve over the cubic field. Two-descent gives its Mordell–Weil group rank two. At the known point $X=2$, the two global elliptic logarithms and the tangent required by a rational displacement have determinant $4\bmod19$. Every nonzero integer displacement in that disk is therefore impossible. The proof treats arbitrary powers of 19 in $X-2$. [Elliptic descent](round2/elliptic-descent.md) · [Rank and local proof](round2/argument.md) · [Independent proof of the rank bound](round3/independent-review.md)

| Round | Result | Evidence |
|---|---|---|
| 1 | All prime divisors have the required labels. A putative square on a marked seed forces $S\equiv1\pmod{1368}$. | [Local argument](round1/argument.md) · [Exact controls](round1/controls.json) |
| 2 | The rank bound and the determinant exclude squares on the full $X\equiv2\pmod{19}$ progression for $X>2$. | [Global proof](round2/argument.md) · [Simon rank bounds](checks/simon.txt) |
| 3 | Separate integer and rational arithmetic checks reproduce the rank bound and determinant. The transfer gives the private prime and its exact exponent constraint. | [Independent integer checks](round3/independent_rank.json) · [Chord check](round3/local_chords.json) · [Transfer](round3/argument.md) |

As additional source checks, two enumerations agree that none of the 4,480,252 cube-full integers $2\le H\le10^{18}$ has a left neighbour $H-1$ with exactly the required marks. A published integral-point classification excludes another region at every height, comprising 51 Mordell curves in the coefficient range $h^2(19d)^3\le10^7$. An explicit control passes every test in a chosen finite congruence panel and fails globally. [Height census](checks/height.md) · [Mordell coefficients and inverse lifts](checks/mordell-wedge.md) · [Congruence control](checks/local_barrier.md)

## Reproduce the result

Python 3 alone runs the independent arithmetic checks. Use this directory as the working directory.

```sh
python3 -B round3/independent_rank.py
python3 -B round3/independent_directions.py
python3 -B round3/local_chords.py
```

With PARI/GP and SnakeMath installed, run `python3 verify.py` to replay the primary arithmetic and verify all three frozen packets. The verifier re-exports each ZIP byte for byte, checks its recorded return and review, and tests rejection of altered evidence. A full auxiliary replay adds `--with-height` (requires a C++17 compiler), `--mordell-dir /path/to/negative-tables` (the ten pinned negative PDFs with Poppler on PATH) and `--simon-dir /path/to/sage/ext_data/pari/simon` (the Simon GP scripts supplied by SageMath 10.9). [Verification receipt](evidence/verification.json) · [Final research ZIP](evidence/research.zip)

ODskills guided the three rounds of proof, counterexample search and independent review. SnakeMath 0.1.0a5 reserved each round, generated the next card from the reviewed findings and ran the local Snakemake workflow. The executed cards form the chain `normal → global → target`, with `target` the square case at 19. The plan also listed an unused alternative, `join`. The pinned Lean file supplies the statement of the wider conjecture. The elliptic proof is written mathematics with independently replayed arithmetic and has no Lean formalization. [Prospective plan](PLAN.md) · [Final checkpoint](records/checkpoint-3.json) · [Exact target declarations](inputs/statements.json) · [Pinned catalogue statement](inputs/366.lean)
