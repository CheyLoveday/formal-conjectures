# Preserved development failures

The final replay is in `posterior_bsg_controls.out`. Two earlier executions
failed and were corrected; their diagnostics are preserved here rather than
being described as passing checks.

## Failure 1

The initial shift control accidentally treated the ambient shift as a scalar
and passed it to the vector scalar-multiplication helper. Python exited 1:

```
TypeError: 'Fraction' object is not subscriptable
  File "posterior_bsg_controls.py", line 43, in <module>
    At = (add(a0,mul(r/(r-s),shift)), ...)
```

Correction: the shift is now an explicit two-vector, and the formulas use
`d(A_t)=d(A)-shift/(r-s)` componentwise.

## Failure 2

The next execution reached the 46,656-walk construction but exited 1 on:

```
AssertionError
  File "posterior_bsg_controls.py", line 96, in <module>
    assert by_UV[(U,V)] == B
```

The index had intentionally stored one-element lists after checking their
lengths. Correction: compare `by_UV[(U,V)][0]` with `B`.

## Final replay

Command:

```
python3 -B posterior_bsg_controls.py > posterior_bsg_controls.out 2> posterior_bsg_controls.err
```

It exited 0. The standard-error file is empty. The final output checks every
recovery and posterior assertion used in the report. These are algebraic and
finite-chain controls, not an asymptotic Sat(h) test.
