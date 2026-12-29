# m10 — Round 12 (swarm `smy8hzmhr`), direction d14: old-cap / fresh-global-q stability as a premise-set relation

## Status

**Green 37 remains open.** No uniform joint cap, no exclusion of the full adverse regime and no
full-premise adverse sequence is claimed. This member directory holds a checked **sharp
reconstruction** (card outcome 5) with exact controls:

* **Lemma A/B/C** — the old cap consumes the fresh global $q$-maximality premise only through
  $|R_\gamma|$ generated pair entropies $Q(v;t,t'_r(t))$ on one witness translate and never uses
  chain attainment; exact finite identity $z_r=z_0(\gamma^*,Q^*,x_v)$; localized first cut
  $z_r\le z_0(h,Q^*_r,x_v)+o(1)$, $Q^*_r\le q$.
* **Theorem D + Corollaries D1–D3** — under Sat(h) a fixed witness slope $t_0$ carries a required
  slope on an infinite subsequence with $H(P_{t_0}(A)\mid Y)/\log M\ge a/\gamma-o(1)$; hence
  $w_{t_0}\le R(h)+\varepsilon+o(1)$; the old-cap profile ($x\ge29/30-\varepsilon$, $z\ge22/15-\varepsilon$,
  $K\le1/30+\varepsilon$ at $h=5/3$) is approached there for every $\varepsilon>0$; the entropy target is
  tight there; and the slack budget is saturated there: no slack source (first-cut premium, cap slack,
  $K_r$) carries a fixed margin at $t_0$, a cap carried by one source forces the other two to vanish,
  and the premium is pinned ($Q^*_{t_0}\ge2-1/75-o(1)$). Round-05's strengthening (6.4)
  ($z_r\le z_0-\delta(h)+o(1)$, margin zero) is compatible and undecided — an earlier claim that D1
  refutes it was a polarity error and is withdrawn.
* **Theorem E** — three-source slack budget and the remaining obligation in sharp form.

Full statements, proofs, dependency leaves and a premise audit are in [THEOREM.md](THEOREM.md).

## Files

| file | content |
| --- | --- |
| `THEOREM.md` | the mathematics (UTF-8, self-contained). |
| `controls.py` | exact rational controls K1–K6 on the 62-line M12 graph (scale $M=12$) and a 9-line graph; writes `controls.out`, `controls.json`; exit 0 iff all checks pass. |
| `thresholds.py` | SymPy/Fraction checks of every threshold identity and the $h=5/3$ constants; writes `thresholds.out`; exit 0 iff all pass. |
| `verify.sh` | replay: runs both scripts afresh, compares with the preserved outputs, checks empty stderr, prints SHA-256 of artifacts. |
| `controls.out`, `controls.json`, `thresholds.out`, `*.err` | preserved outputs (stderr files are empty). |
| `SHA256SUMS` | hashes of the artifacts above. |

## Replay

```bash
cd .ultramath/smy8hzmhr/m10
./verify.sh          # reruns controls.py and thresholds.py; exit 0 on clean replay
```

Executed in this session with `python3` 3.12 (VM `python3` on PATH): both scripts exit 0 with empty stderr;
`controls.out` ends with `ALL_CHECKS_PASS`, `thresholds.out` with `ALL_THRESHOLDS_PASS`.

## Key exact control numbers (62-line graph, $M=12$, $h_{\rm eff}=1.6609$)

* Roster supremum $q/\log12=2.336324$ at $(s;u,v)=(0;3,-2)$; none of the four sampled chain triples
  attains it ($Q_{\rm chain}\le1.9303$) — local caps do not imply attainment.
* Localization: chain $(0,2,1,c{=}1,r{=}3)$: $Q^*=2.330722<q$, premium $0.014078$; chain
  $(1,2,0,1,3)$: $Q^*=q$, premium $0$.
* Non-degenerate localized identity: chain $(0,2,1,1,4)$, roster $\{2\}$: $\gamma^*=6.412>h_{\rm eff}$,
  $z_r=z_0(\gamma^*,Q^*,x_v)=1.84030$ exactly, asymptotic-form bound $1.29045$ fails on the finite
  graph (non-witness roster); roster $\{2,3\}$: $\gamma^*=1.009$, bound holds.
* Sumset lower bound $z_r\ge2h-x_s-x_v$ exact on every chain; thresholds $\delta=1/30$,
  $\varepsilon=1/75$, $R=8/15$, $T=37/15$ at $h=5/3$ verified symbolically.

## Not done

No Lean formalization; no moving-height or Sat(h) realization; no adversary; no claim on
$T_r,T_r^{(J)},\mathbb E\mathcal C$; no canonical edits, journal writes, normalization, admission,
release or public submission. Finite controls are not asymptotic evidence.
