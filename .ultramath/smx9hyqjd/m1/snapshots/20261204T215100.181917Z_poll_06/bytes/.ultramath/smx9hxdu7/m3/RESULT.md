# Result: precise coupled residual, no witness

No valid witness was found. This run stopped at a new proved construction
bridge rather than enlarging an old search. There is no nonexistence,
finiteness, admission, release, or completeness claim.

## Construction

For positive coprime opposite-parity `f<g` with `f+g=S^2`, set
`T=g-f` and `H=f^2+6fg+g^2`. Then

```
16 f g S^4 + T^4 = H^2.
```

With `a=16fgS^4`, `b=T^4`, `c=H^2`, the summands are coprime and distinct,
and `b` is 4-full. Under these hypotheses, `a` is 4-full iff every odd prime
in `fg` has exponent at least 4, while `c` is 4-full iff `H` is powerful.
The exact coupled residual is therefore: `f+g` square, the odd-prime
valuation condition on `fg`, and `H` powerful.

The Jacobian model is `Z^2=X^3-4(fg)X`, with descended point
`(X,Z)=(S^2,ST)`. It transports exactly to
`H^2=(fg)(2S)^4+T^4` and to the affine quartic point
`(U,V)=(2S/T,H/T^2)` on `V^2=(fg)U^4+1`.

## Sharper square-cover bridge and exact blocker

Impose `H=F^2`. The second relation is `F^2+T^2=2S^4`. Its Pythagorean
reparametrization gives the following sufficient family. Let `m,n` be
positive, coprime and of opposite parity, with

```
m^2+n^2 = S^2,
T = m^2-2mn-n^2 > 0,
F = m^2+2mn-n^2,
A = mn(m^2-n^2).
```

Then the identity

```
16 A S^4 + T^4 = F^4
```

holds, with coprime distinct summands and automatic 4-full `T^4,F^4`.
Using `S^4=(m^2+n^2)^2` eliminates `S` completely. **The first unresolved
Diophantine condition in this branch is exactly**

```
m^2+n^2 square;  m,n coprime opposite parity, m^2-2mn-n^2>0;
every odd prime p dividing mn(m^2-n^2) has v_p >= 4.          (R)
```

Any solution of (R) gives the requested original positive distinct coprime
4-full triple `a=16AS^4`, `b=T^4`, `c=F^4`. The residual is unresolved; it
was not converted into a heuristic or a scoped null count.

## Executed discriminating controls

* `f=1,g=8,S=3`: `10368+2401=12769`, with
  `a=2^7*3^4`, `b=7^4`, `c=113^2`, gcd 1 and distinctness. Both summands
  pass; the sum is rejected immediately at valuation `(113,2)`.
* Dropping the required factor 16 gives `648+2401=3049 != 12769`.
* `f=1,g=3,S=2`: `768+16=784`, both summands even and gcd 16; this tests
  the parity/coprime rejection independently of polynomial correctness.
* Exact Jacobian round trip for the near miss:
  `(A,U,V)=(8,6/7,113/49) <-> (X,Z)=(9,21)`.
* `(m,n,S)=(35,12,37)` gives `T=241,F=1921` and an exact identity with
  `c=17^4*113^4`; the first leg remains defective because (R) fails.

`logs/check_bridge.stdout.txt` ends `ALL_CHECKS_PASSED; witness_count=0;
no search/completeness claim`. Independent SymPy factorization also passed.
`logs/lean.stdout.txt` records no `sorryAx`; `lean Bridge.lean` exited 0.
The initial sign-error Lean log is retained separately as
`logs/lean.initial.*`; it was corrected and rerun successfully.

## Reproduction

```
python3 src/check_bridge.py
python3 src/independent_factor_check.py
lean Bridge.lean
```

See `DERIVATION.md` for all coprimality/valuation steps. Since there is no
candidate, rad(abc), ABC quality and a target `Erdos939Sums 4` nonemptiness
proof are `NOT_RUN`, as allowed by the brief. Hashes are in `artifacts.sha256`.
