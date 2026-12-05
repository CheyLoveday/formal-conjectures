# Erdős #939, r=4 — D-Gaussian scoped report

## Outcome

**No witness found.** This is a rigorous negative result only for the explicitly
bounded Gaussian fourth-power norm subfamily below. It is **not** a claim about
all 4-full ABC identities, a nonexistence claim, or a finiteness claim. No ABC
conjecture is assumed.

Main completed scope: positive parameters in the family

\[
R+iI=(u+iv)^4,\qquad u>v>0,
\]
with `s=u+v <= 10^18`. This includes every positive `u,v <= 5*10^17` (extend
by symmetry to either ordering). There are no candidates even satisfying the
necessary preliminary 4-full conditions in this scope.

No `a,b,c`, factorizations, `rad(abc)`, or quality are reported because there is
no hit. Those witness-only computations were **NOT_EXERCISED**. A Lean proof was
**NOT_RUN**, since there is no witness to formalize.

## Exact algebra and filter equivalence

Start with the assigned identity

\[
(X+Y)^4=(X-Y)^4+8XY(X^2+Y^2).
\]

For `X>Y>0`, set

\[
a=(X-Y)^4,\quad b=8XY(X^2+Y^2),\quad c=(X+Y)^4,\quad S=X^2+Y^2.
\]

Assume `gcd(X,Y)=1` and that `X,Y` have opposite parity. Then `a,c` are positive
fourth powers, and are odd. Also `gcd(X,S)=gcd(Y,S)=1`. A prime dividing
`X-Y` cannot divide `XY`; if it divides `S`, then `S == 2Y^2 (mod p)`, so it is
2 because `p` cannot divide `Y`. But `X-Y` is odd. Hence `gcd(a,b)=1`; similarly
`gcd(c,b)=1`. Positivity is immediate. If `a=b`, coprimality forces `a=b=1`
and hence `c=2`, whereas `X>Y>0` gives `c=(X+Y)^4>=3^4=81`; thus a valid hit
also has distinct summands.

For odd primes, a prime divides at most one of `X,Y,S`. Therefore, under those
hypotheses, `b` is 4-full **iff** the odd parts of `X` and `Y` and the odd `S`
are all 4-full. The factor 8 makes the 2-adic exponent sufficient whenever the
even one of `X,Y` contributes at least one further factor 2.

### Gaussian fourth-power specialization

Take coprime `u>v>0` of opposite parity and define

\[
R=u^4-6u^2v^2+v^4,\qquad I=4uv(u^2-v^2).
\]

Then

\[
R^2+I^2=(u^2+v^2)^4.
\]

`R` is odd and nonzero, and `I` is even and nonzero. Nonzero `R` follows from
its two factors below: either factor being zero would imply
`(u-v)^2=2v^2` or `(u+v)^2=2v^2`, impossible for positive integers. No odd
prime can divide both `R,I`: an odd prime dividing `I` divides one of
`u,v,u-v,u+v`, and reducing `R` in those
four cases gives respectively `v^4,u^4,-4v^4,-4v^4`, all nonzero modulo that
prime. Thus `gcd(R,I)=1`. Absolute values are also unequal: equality would give
`2R^2=(u^2+v^2)^4`, forcing a rational square root of 2. Let `X,Y` be
`max(|R|,|I|),min(|R|,|I|)`. All assumptions above hold and

\[
S=(u^2+v^2)^4
\]

is automatically 4-full. Swapping `u,v` changes only signs/order, which is why
`u>v` loses nothing.

Now write `s=u+v,d=u-v>0`. Both are odd, and `gcd(s,d)=1`. Furthermore

\[
I=4uvsd.
\]

The odd parts of `u,v`, together with `s,d`, are pairwise coprime. Consequently
`I`'s odd part is 4-full exactly when all four of

\[
\operatorname{oddpart}(u),\quad \operatorname{oddpart}(v),\quad s,\quad d
\]

are 4-full. No lower bound on `v_2(u)` or `v_2(v)` is needed.

Finally,

\[
R=F_1F_2,\quad F_1=u^2-2uv-v^2,\quad F_2=u^2+2uv-v^2.
\]

Both factors are odd. They are coprime: a common odd prime cannot divide `u` or
`v` (reduce `F1`), while their sum is `2(u^2-v^2)`; reducing modulo `u == +v`
or `u == -v` gives `±2v^2`, a contradiction. Therefore `|R|` is 4-full exactly
when `|F1|` and `|F2|` are both 4-full.

Combining these observations, a member of this Gaussian specialization gives a
target witness exactly when the following six positive integers are 4-full:

\[
\operatorname{oddpart}(u),\ \operatorname{oddpart}(v),\ s,\ d,\ |F_1|,\ |F_2|.
\]

Conversely, any coprime odd `s>d>0` gives integral opposite-parity coprime
`u=(s+d)/2,v=(s-d)/2`. Thus enumeration over generated odd 4-full `s,d` loses
no parameters with `s` below the bound. The program tests the first four
conditions, and would test `F1,F2` for every survivor. Since there were zero
survivors, no unrequited factorization or unknown primality test remains.

## Complete odd 4-full generator

`gaussian_search.py:odd4full_upto` generates a set of values

\[
n=x^4y^5z^6w^7 \le B
\]

and retains odd values; set insertion removes duplicates. To prove coverage of
every exponent `e>=4`, write `e=4q+r`, `0<=r<4`. Then

- `r=0`: `e=4q`;
- `r=1`: `e=4(q-1)+5` (and `e>=5`);
- `r=2`: `e=4(q-1)+6` (and `e>=6`);
- `r=3`: `e=4(q-1)+7` (and `e>=7`).

Distribute all prime powers among `x,y,z,w` according to their residues. Hence
every 4-full `n` has the stated representation, and restricting the product to
be odd covers every odd 4-full `n`.

The generator was compared against independent `sympy.factorint` predicates for
every odd `n<=100`, `1000`, and `10000`, with exact set equality asserted each
time. Positive predicate controls `1,16,81,2^4*3^5` passed. Adverse controls
`2,4,8,2^4*3^3` and also `0,-16` were rejected. The triple control `(16,81,97)`
has its two predicate legs accepted and `97` rejected. Run logs contain
`CONTROLS_PASS`.

`gaussian_crosscheck.py 1000` independently compared direct enumeration of
`1<=v<u<=1000` against `(s,d)` enumeration using factor-based, rather than
set-membership, tests. The preliminary and six-condition result sets matched.
For every relevant pair with `u<=200`, it also checked the norm identity, factor
identity, coprime quadratic factors, equivalence of the two ways to test `R`,
the original ABC identity, and `gcd(a,b)=1`. See `crosscheck-1000.log`.

## Executed searches and exact counts

All acceptance decisions use integers. Python uses arbitrary precision. The
native preliminary screener uses `uint64_t`; at the completed bound its largest
addition is `s+d<2*10^18<2^64`, and all counters fit in 64 bits.

| implementation | bound on `s=u+v` | odd 4-full values | unordered `s>d` pairs | coprime pairs | preliminary survivors |
|---|---:|---:|---:|---:|---:|
| Python | 10^12 | 1,674 | 1,400,301 | 779,271 | 0 |
| Python | 10^14 | 5,682 | 16,139,721 | 8,700,106 | 0 |
| Python | 10^16 | 18,979 | 180,091,731 | 94,803,254 | 0 |
| native, 4 OpenMP threads | 10^16 | 18,979 | 180,091,731 | 94,803,254 | 0 |
| native, 4 OpenMP threads | 10^18 | 62,641 | 1,961,916,120 | 1,013,769,616 | 0 |

The native count agreement with Python at `10^16` is exact. The corresponding
native survivor files at both `10^16` and `10^18` are empty. The independent
arbitrary-precision postprocessor ran on both and printed `rows=0 full_hits=0`.
The `10^18` native run took 116.81 seconds wall time (200.98 user seconds), with
7,888 KiB reported maximum RSS. See the `.time`, `.log`, and empty `.txt` files.

The following are also valid scoped statements:

- No candidate in the completed Gaussian family has `s=u+v<=10^18`.
- In particular, no candidate in this family has positive `u,v<=5*10^17`.
- These are **parameter bounds**, not a bound on `c` or `max(a,b)`, and must not
  be merged into a general ABC exhaustion claim.

The first odd 4-full `s` above the searched range is exactly

\[
1000028258199628641=3^4\cdot83^4\cdot127^4.
\]

This is the first residual `s` value. It was obtained by generating through
`2*10^18` only for residual identification; **no pair search through `2*10^18`
was run**. See `first-residual.log` and
`generate-2000000000000000000.log`.

## Reproduction

Run from `.ultramath/smx9ff8n0/m4/`. The checked environment was Python 3.12.14,
SymPy 1.14.0, and g++ 16.2.0 (`environment.log`).

```bash
python3 gaussian_search.py --controls-only
python3 gaussian_crosscheck.py 1000

python3 gaussian_search.py 10000000000000000

g++ -O3 -std=c++17 -fopenmp -Wall -Wextra -pedantic \
  gaussian_native.cpp -o gaussian_native
python3 emit_odd4full.py 1000000000000000000 \
  odd4full-1000000000000000000.txt
OMP_NUM_THREADS=4 ./gaussian_native \
  odd4full-1000000000000000000.txt \
  native-survivors-1000000000000000000.txt
python3 gaussian_survivors.py \
  native-survivors-1000000000000000000.txt 1000000000000000000
python3 emit_odd4full.py 1000000000000000000 \
  odd4full-1000000000000000000.txt --check
```

Any nonempty survivor output is postprocessed with arbitrary-precision complete
factorization. `report_witness` additionally asserts the ABC identity,
positivity, distinctness, coprimality, all three 4-full predicates, and the norm
identity before printing a witness. Unlike the computational negative result,
that witness-only branch was not exercised.

## Sources, failures, and residual families

No ABC catalogue, external integer dataset, or web-derived theorem was used in
this computation. There were no downloads, catalogue row semantics, or external
coverage claims to validate for this route. The only task input read was the
frozen brief at `results/erdos939/round-01-abc-identities/brief.md`; no canonical
Lean, campaign, journal, review, or other member file was edited.

No access failure was encountered for this self-contained route. During
development, the first cross-check invocation exposed a `NameError` in its final
print statement; it was corrected and the complete command was rerun
successfully. That failed invocation never produced or supported a mathematical
result. Searches that completed successfully are the only ones counted above.

Untested, with no negative implication:

1. This same Gaussian fourth-power family for `s>10^18`, starting with the
   residual `s=1000028258199628641` above.
2. The assigned identity when `X^2+Y^2` is 4-full but not a fourth power,
   including mixed exponent signatures and all other Gaussian representations.
3. Any other parameters for the assigned binomial identity outside this norm
   specialization.
4. The general 4-full ABC problem. Nothing here resolves existence or
   finiteness.

`artifacts.sha256` records final SHA-256 hashes for scripts, inputs, logs,
survivor files, this report, and the native source/binary.
