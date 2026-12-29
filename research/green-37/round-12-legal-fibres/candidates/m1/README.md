# m1 — Round-12 full-J minimum-bin / degree-concentration work

Member `m1`, swarm `smy8hzmhr`, direction `d9`, Round-12 attempt
`um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde`.

## Outcome in one paragraph

Scoped exact theorem + regime exclusion + sharp reconstruction, **not** a
uniform joint-cap proof and **not** an exact full-premise counterexample.
On the exact direction-unique rational graph and genuine three-line chain
under $\mathrm{Sat}(h)$, we prove an exact finite degree–KL identity and
exact tail/$L^1$ bounds for projection-fibre degrees, then show that for
$t\in\{s,u,v\}$ the degrees $d_t$ concentrate at $M^{h-1+o(1)}$ in
probability and in $L^1$ (Theorem 3). This rigorously excludes the
degree-dispersed adverse regime: no fixed-power fraction of lines can have
$s$-, $u$- or $v$-fibre degrees deviating from $M^{h-1}$ by $M^{\pm\varepsilon}$
in any $\mathrm{Sat}(h)$ sequence, and the dyadic bin of the sampled walk is
asymptotically central (Theorem 4). We then isolate the strictly narrower
central-window legal-fibre obligation and a central-window adverse reservoir
(Theorem 5), and certify on the $Q=105$ genuine rational chain that the
minimum-degree-bin obligation (MB) is strictly stronger and can fail while
the reverse exponent holds. Full proofs, guards and exact rational controls
are in [THEOREM.md](THEOREM.md) and [verify.py](verify.py).

## Files

- [THEOREM.md](THEOREM.md) — complete proofs, exact quantifiers, premise
  audit, controls description, remaining obligation.
- [verify.py](verify.py) — executable exact/rational verification script.
- [out/verify.out](out/verify.out) — recorded JSON report and passing checks.
- [out/verify.err](out/verify.err) — empty error log.
- [STATUS.json](STATUS.json) — machine-readable scope/outcome summary.
- [SOURCE_RECORD.md](SOURCE_RECORD.md) — sources read in full and guards used.
- `MANIFEST.sha256` — hashes of artifacts.

## Executed check

From this directory:

```
python3 verify.py > out/verify.out 2> out/verify.err
```

Exit status `0`, empty `out/verify.err`, final line
`ALL EXACT CHECKS PASSED`. The script verifies exactly (rational arithmetic,
integer-power-certified rational intervals for logarithms):

- 216-line regular rational graph at $r=1$: $\Phi_s=\Phi_u=\Phi_v=0$, single
  dyadic bin, $E\log_2 L_{O,J}=E\log_2 L^{\min}=H(U\mid O_r)=5/9$ bits;
- $Q=105$ squares graph: nonregular degree histograms, all inverse-mean and
  tail/$L^1$ degree bounds, certified (MB) failure
  $E_{O_r}\log_2L^{\min}\le 310421/4368000<0.090520\ldots\le R(h)\log_2M$
  while $H(U\mid O_r)/\log_2M\ge0.018535\ldots>R(h)$ at $r=4$, $M=71$;
- pointwise witness output $(130,130)$ at $r=3$ with $L^{\min}=1$ and a
  second bin of count $2$;
- 48-line extreme nonuniform-degree rational `graph_bush` control where
  concentration fails and the exact finite bounds still pass.

## What is not claimed

No uniform joint cap, no full-premise adverse sequence, no Green-37 closure,
no Lean formalisation, no canonical edit, no SnakeMath journal write, no
admission/release. Finite controls are diagnostic and are not extrapolated
asymptotically.
