# Deterministic replay record

Working directory: `.ultramath/smy7zdvbv/m9/`.

Executed twice:

```bash
python3 -B controls.py > controls.out 2> controls.err
python3 -B controls.py > controls.replay.out 2> controls.replay.err
cmp controls.out controls.replay.out
cmp controls.err controls.replay.err
python3 -B algebra_checks.py > algebra_checks.out 2> algebra_checks.err
python3 -B algebra_checks.py > algebra_checks.replay.out 2> algebra_checks.replay.err
cmp algebra_checks.out algebra_checks.replay.out
cmp algebra_checks.err algebra_checks.replay.err
```

Result: `BYTE_IDENTICAL_REPLAY_PASS`. Both standard-error files have zero
bytes. The retained `.replay.out` files equal the primary outputs.

`controls.py` checks all 14 genuine walks, 13 outputs and 13 output-J strata
of the six-line rational graph, exact posterior weights, recoveries,
conditional independence, output-only posterior retention, shift signs, and
all entropy identities as exact prime-log forms. Its scope is a finite
control, not Sat(h).

`algebra_checks.py` checks the four normalized residual identities and the
h=5/3 constants by symbolic simplification.

Final hashes:

```text
e43f847df81327ecfa44ca90dd6a5b8c99a38ddf7c0a48bab2e385defcb2c162  POSTERIOR_CALCULUS.md
6a26b326c9d35b2b6e5b84ffe930a1a1bc6577d9574c190eb4d9c05283f5584a  controls.py
852e988d3d7d90e91d2b51ef538e15c7edeed886529a47d3df9892a9032f086b  controls.out
b1440e0566dad9bfd50a6fde66c676169bb010209186a5aab01157bf36987b3a  algebra_checks.py
b12ed804e6938b9e45bd31104f9e8ba07b7abf36a9489e650b9ae4c928476069  algebra_checks.out
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  controls.err
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  algebra_checks.err
```

No Lean build, repository-wide test, asymptotic graph verification, Davis or
Green--Ruzsa transport, fixed-k implication, or full-premise adversary check
was run or claimed.
