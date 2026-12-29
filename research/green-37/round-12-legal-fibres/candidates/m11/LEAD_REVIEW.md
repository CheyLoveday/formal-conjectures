# Lead review — m11/d15 legal extremal modification

**Scoped outcome.** Accepted for the exact pencil-intersection and modification lemmas,
regular-restriction stability (with the corrected proof), exact restricted-fibre and usage
identities, and the corrected Proposition 6. Green 37 and the Round-12 local cap remain open.
No full-premise adverse sequence or pinned-support classification was obtained.

The mandatory correction and exclusion notice is
[`../../issues/06-m11-modification/README.md`](../../issues/06-m11-modification/README.md).
It is part of this verdict. In particular:

- the stale P2 header $I(X;D\mid Z_r)=H(Z_r)-H(V)$ and all its claimed consequences are false;
  the accepted identity is $I(X;D\mid Z_r)=H(D\mid Z_r)-H(D\mid U)$;
- the Section 4 per-line $\Theta(M^{4/3})$, total $\Theta(M^3)$, forced fibre-shrinkage and
  forced $\Theta(N)$ deletion assertions are not accepted;
- Section 7's Obligation V is an open research programme, not an accepted dichotomy or cap;
- finite per-line trends are diagnostics only.

## Source identity

- Swarm/direction: `smy8hzmhr` / `d15`.
- `MODIFICATION_THEOREMS.md` SHA-256:
  `69e771b5892c825d9d05b29bc22bb40d63f0918cc6ca424814e1389be435f4b8`.
- `src/pencil_modification.py` SHA-256:
  `757558811c39176ff0227788a5d11d80d37b3ab1573a6edc121981ad90c1f405`.
- The submitted member bytes are preserved here without editing the member's source.

## Checks actually run by the lead

From the submitted member root:

```sh
sha256sum -c SHA256SUMS
python3 src/pencil_modification.py all
python3 src/pencil_modification.py all e2
```

All 16 original manifest entries passed. The `all` replay took 59.35 seconds and its stdout
was byte-identical to `out/run_all_quick.json` (SHA-256
`caa968936980d356bd14f628868f9c5e248dd53dd6f2f7c31bef4b0444ee4fc4`). The `all e2`
replay took 229.93 seconds and was byte-identical to `out/run_all.json` (SHA-256
`9908cb738058deafa59da55aef4eda81fa46936f57a4156418e9da30bdf77784`). The captured
stderr files contain only the external `/usr/bin/time` line and no program diagnostics.
The outputs are JSON **streams** (six sequential values), not standalone JSON documents.

Five chains were exercised: Round-09 (46,656 walks; 33,696 outputs), matched pencil (144),
varying degree (95), single pencil (81), and the finite-field m2 control (19,683 walks;
6,561 outputs). All reported `bad_sets`, `bad_mass`, `bad_posterior`, and `bad_Sw` counts
were zero; all `usage_closed_forms` values were true. The exact deletion/addition TV and
posterior identities and the numerical entropy-identity controls passed.

From this normalized candidate directory:

```sh
python3 independent_controls.py
```

This exited 0 with empty stderr. It independently enumerated the usage formulas on the
matched, varying, and pencil chains; corrected E1(c) to actual whole-pencil deletion
($N'=20$, exact independence); produced a numerical countercontrol to the stale P2 header;
and found an exact unchanged-cardinality fibre whose posterior is reweighted from
$(1/2,1/2)$ to $(71/143,72/143)$.

**Not run:** the approximately 17-minute `src/per_line_effect.py` diagnostic. No accepted
claim depends on it. No Lean, canonical, SnakeMath journal, admission, release, or upstream
action was performed.

## Remaining mathematical obligation

A genuine variational argument must account for both support deletion **and posterior
reweighting**, prove any needed degree-product/incidence asymptotics from the actual
$\mathrm{Sat}(h)$ premises, and then establish a strict descent or rule out the pinned
regime. Restating V1/V2 without either step does not advance the uniform cap.
