# m15 executable-check record

All commands below were run from `.ultramath/smy8hzmhr/m15/`. No canonical,
campaign, or other-member file was written.

## Clean acceptance pass

```bash
chmod +x run_checks.sh
./run_checks.sh
```

Output: `ALL M15 LOCAL CHECKS PASS`; exit status $0$. The script runs:

```bash
python3 -B countercontrol.py > countercontrol.out 2> countercontrol.err
python3 -B kernel_countercontrol.py > kernel_countercontrol.out 2> kernel_countercontrol.err
python3 -B review_m14.py > review_m14.out 2> review_m14.err
```

All three exited $0$ and all three current `.err` files are empty. The script
checks that condition explicitly.

A separate in-memory pass read every m15 `.py`, `.md`, `.sh`, `.out`, and
`.err` artifact as UTF-8 and compiled every Python source with `compile`;
output: `UTF-8 AND PYTHON SYNTAX CHECKS PASS`, exit status $0$.

## Preserved initial failure

The first `review_m14.py` run stopped before making any mathematical
comparison because Python's default 4,300-digit integer-string limit was
exceeded. Its traceback and empty stdout are preserved as:

- `review_m14.initial-failure.err`
- `review_m14.initial-failure.out`

The only repair was `sys.set_int_max_str_digits(0)`, required to print and
compare the exact large integers. No inequality, predicate, domain, or expected
value was weakened. The successful output is `review_m14.out`; current
`review_m14.err` is empty.

## Scope of checks

- `countercontrol.py`: bounded six-line genuine-chain max/min and full-$J$
  control; not asymptotic evidence.
- `kernel_countercontrol.py`: five finite genuine-rational cases plus exact
  symbolic formulas proved in `KERNEL_COUNTERCONTROL.md`; the asymptotic
  conclusion comes from those formulas, not from the finite table.
- `review_m14.py`: read-only recomputation of m14's exact type-class
  cardinalities and integer inequalities, plus the fixed-roster power scope;
  no $\mathrm{Sat}(h)$ or full-premise claim.

No Lean build, repository-wide test suite, canonical correspondence audit,
admission, release, or public submission was run.
