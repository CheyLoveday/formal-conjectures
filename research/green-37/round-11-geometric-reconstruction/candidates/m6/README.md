# Member m6 (Flash 6) — Round-11 direction d5 artifacts

Swarm `smy7zdvbv`, attempt
`um-f70fa042aee60627e699037b7de4afe45374bad28528d0437dde78a48cb59941`.
Direction d5: restriction/transport falsification of the Round-11
Green-37 reduction and independent examination of the alternative SD route.

## Main files

* [`TRANSPORT_SD_ROUTE.md`](TRANSPORT_SD_ROUTE.md) — transport-layer audit:
  exact SD exclusion of the nonvacuous adverse range (Theorem A), Green-Ruzsa
  AP-cover transport and Green 37 equivalence (Theorem C), impossibility of a
  single finite slope set at exponent 1 (Theorem B), the Davis-lifting
  $1/30$ boundary, and the tensor/restriction interpolation guard.
* [`SMALL_SLOPE_COUNTERMODELS.md`](SMALL_SLOPE_COUNTERMODELS.md) — Theorem D:
  rational slope-count lower bound $\beta\ge m/(m-1)$ for $m=|R|\ge2$;
  two slopes have exact exponent 2, three slopes fail below $3/2$, so any
  $\beta<3/2$ SD certificate needs $|R|\ge4$; any $\beta_j\downarrow1$ route
  needs $|R_j|\to\infty$.  Includes the full probabilistic proof and exact
  finite controls.
* [`LEDGER.md`](LEDGER.md) — compact theorem/countermodel ledger with source
  populations, quantifiers, dependency leaves, executed checks and first
  missing implications.

## Executable checks (all in this directory, all exit 0 with empty stderr)

```bash
python3 transport_checks.py > transport_checks.out 2> transport_checks.err
python3 small_slope_controls.py > small_slope_controls.out 2> small_slope_controls.err
python3 verify_small_slope_instances.py > verify_small_slope_instances.out 2> verify_small_slope_instances.err
```

Artifacts:
* `transport_checks.{py,out,err}` — exact sympy/rational algebra and finite
  quantifier controls.
* `small_slope_controls.{py,out,err}`, `small_slope_instances.json`,
  `verify_small_slope_instances.{py,out,err}` — explicit finite rational
  graphs and separately labelled finite-field linear controls.

## Boundary

No uniform cap, no exact full-premise adverse sequence, and no Green-37
proof is claimed.  The first missing SD-route implication is a finite-rational
$SD(R,\beta)$ with $|R|\ge4$ and $\beta<3/2$ (or a $\beta_j\downarrow1$
sequence with growing $|R_j|$ for Green 37).  The direct local-cap route
remains the one in the Round-11 brief.

## Development corrections (no mathematical claim changed)

* An early draft of `transport_checks.py` mis-asserted
  $h-a/h=1/15$ at $h=5/3$; the target uses $a/h=4/5$ and $h+a/h=37/15$.
  The assertion was removed and replaced by the correct identity
  $h+a/h=37/15$; the symbolic checks then passed.
* SymPy in this environment lacks `nroot`; the root check uses `nsolve` with
  exact $F(3/2)=-5/8$, $F(2)=2$, $F'(x)=3x^2-4>0$ at $3/2$.
* The Davis conditional exponent identity had an incorrect constant factor
  in a draft assertion; the corrected exact identity is
  $5/3-g(s)=(5/3)(1/30-s)/(5/6-s)$.
* An early slope-count threshold assertion had the inequality reversed for
  $m=10$ at $\beta=1.1$; the correct statement is $10/9>1.1$ (so $m=10$ is
  insufficient), and the script now checks that direction.
* An initial finite-control implementation applied the shift for the first
  projection only for $m_{r_1}=0$; adding the negative-slope test
  $R=\{-1,0,1\}$ exposed it (a first run gave an oversized projection and
  failed the verifier).  The first factor is now shifted by $m_{r_1}k$ as in
  the proof; all five rational controls and the re-verifier pass.
* These were code/draft errors caught by the exact checks; no theorem,
  quantifier or final output was weakened.
