# Cube/Pell primitive-Pythagorean transfer bridge

## 1. Transfer convention

The desired original witness has positive distinct coprime two summands, all
three legs 4-full.  I use the banked transfer in the following explicit form.
If a primitive Pythagorean triple

\[
D^2+E^2=C^2,\qquad D,C\text{ powerful},\qquad E^2\text{ 4-full},
\]

has positive odd `D,C` and positive even `E`, take

\[
(\mathcal a,\mathcal b,\mathcal c)=(E^2,D^2,C^2).
\]

Then `a+b=c`.  The summands are distinct by parity.  Pairwise primitivity of
the Pythagorean triple gives `gcd(a,b)=1`; `gcd(a,b)=1` then also makes `c`
coprime to both summands.  A positive integer `N` is powerful exactly when
`N^2` is 4-full, so the three original legs are 4-full exactly under the
stated powerful/4-full hypotheses.

The corresponding seed pair in the brief is
`a0=(C-D)/2, b0=(C+D)/2`, with `4*a0*b0=E^2`, `c0=C`, and `d0=D`.

## 2. The new cube sum/difference restriction

Start with square Pythagorean parameters `u=R^2`, `v=S^2`, where `R>S>0`.
The standard triple becomes

\[
D=R^4-S^4,\qquad E=2R^2S^2,\qquad C=R^4+S^4.
\]

Now impose a new sum/difference-of-cubes parametrization

\[
R=\frac{n^3+m^3}{2},\qquad S=\frac{n^3-m^3}{2},
\qquad 0<m<n,
\]

with `m,n` odd and `gcd(m,n)=1`.  These are structural restrictions, not a
bounded enumeration.  Positivity and integrality are immediate.  The guards
also imply the primitive-Pythagorean guards:

* `gcd(R,S)=1`, since a common divisor divides `R+S=n^3` and `R-S=m^3`;
* `R,S` have opposite parity, since `R+S=n^3` is odd;
* hence `u=R^2` and `v=S^2` are coprime and of opposite parity.

Define the two odd coprime factors

\[
A=R^2+S^2,\qquad W=R^2-S^2.
\]

Indeed `gcd(A,W)` divides both `2R^2` and `2S^2`, and is odd, so it is 1.
The new cube substitution makes `W` a cube automatically, while the other
factor has a short sextic form:

\[
\boxed{W=(mn)^3},\qquad
\boxed{A=\frac{m^6+n^6}{2}},\qquad
\boxed{D=A(mn)^3}.
\]

Because `A,W` are coprime, their product is powerful **if and only if both
are powerful**.  Since `W` is already a cube,

\[
\boxed{D\text{ powerful}\iff A\text{ powerful}.}
\]

In particular, discarding `A` and retaining only the automatic cube `W` is
mathematically invalid; the executable controls include an explicit failure
of that dropped-factor shortcut.

For the hypotenuse, expansion of `R,S` gives

\[
\boxed{C=R^4+S^4
 =\frac{m^{12}+6m^6n^6+n^{12}}8}.
\]

Equivalently, this is the real-quadratic generalized Pell/norm identity

\[
C=A^2-2B^2=\operatorname{N}_{\mathbb Q(\sqrt2)}(A+B\sqrt2),
\qquad B=RS=\frac{n^6-m^6}{4}.
\]

No norm theorem or heuristic is needed: this is just expansion in exact
integer arithmetic.

## 3. Valuations that are already closed

With the primitive and parity guards above,

\[
E^2=4R^4S^4
\]

is always 4-full.  More precisely:

* if an odd prime divides `R` or `S`, coprimality means it divides only one
  of them, and its exponent in `E^2` is a positive multiple of 4;
* exactly one of `R,S` is even.  Writing its positive 2-adic valuation as
  `t`, the exponent of 2 in `E^2` is `2+4t`, hence at least 6;
* no other prime divides `E^2`.

Thus the first original leg `a=E^2` needs no further condition.  The second
and third legs are exactly controlled by

\[
\mathcal b=D^2=[A(mn)^3]^2,\qquad \mathcal c=C^2.
\]

Consequently, **inside this cube/Pell family, all target requirements hold
if and only if `A` and `C` are powerful**.  There are no hidden additional
valuation, sum, gcd, or distinctness conditions.

The seed pair used by the banked transfer is simply

\[
a_0=S^4,\qquad b_0=R^4,\qquad c_0=C,\qquad d_0=D,
\]

so `4*a0*b0=E^2`.  Under the two residual conditions, `c0,d0` are powerful,
giving the exact original identity

\[
\boxed{4R^4S^4+(R^4-S^4)^2=(R^4+S^4)^2}.
\]

## 4. Exact first unresolved Diophantine system

Every powerful positive integer `N` has a cube-square representation
`N=f^3*x^2`: for each prime exponent `e`, use `(f-exponent,x-exponent)=(0,e/2)`
when `e` is even and `(1,(e-3)/2)` when `e` is odd (then `e>=3`).
Conversely every integer `f^3*x^2` is powerful: a prime occurs either in `f`
with exponent at least 3, or only in `x` with exponent at least 2.

Therefore the precise remaining problem is to find positive integers
`m,n,f,x,g,y` satisfying all of

\[
\boxed{
\begin{gathered}
0<m<n,\qquad m,n\text{ odd},\qquad \gcd(m,n)=1,\\
m^6+n^6=2f^3x^2,\\
m^{12}+6m^6n^6+n^{12}=8g^3y^2.
\end{gathered}}
\]

These two equations are respectively `A=f^3*x^2` and `C=g^3*y^2`.
Their odd parity and coprimality to `mn` are forced by the construction; they
are not extra independent loopholes.  In the real-quadratic variables above,
the second equation can equivalently be retained as the generalized Pell
condition `A^2-2B^2=g^3*y^2`.

This is the exact first unresolved condition.  Solving it gives the witness
above by direct substitution, and any successful member of this restricted
family yields such `f,x,g,y` by the representation lemma.  No exhaustion,
nonexistence, finiteness, or general original-problem claim follows from the
retained controls.

## 5. Exact executable controls

`check.py` uses Python exact integers and complete `sympy.factorint`
factorizations.  Run:

```bash
python3 check.py
sha256sum check.py derivation.md bridge.lean controls.log lean.log
```

Retained controls in `controls.log` include:

1. **Two-leg near miss whose sum fails:** `16=2^4`, `81=3^4`, but
   `16+81=97` with exponent 1.
2. **Positive fullness/sum control plus coprime defect:**
   `1296+2592=3888`, all three legs 4-full, but `gcd(1296,2592)=1296`, so it
   is correctly rejected as an original witness.
3. **Dropped required factor:** `(m,n)=(1,3)` gives `(R,S)=(14,13)`,
   `W=27` powerful, but `A=365=5*73` and
   `D=9855=3^3*5*73` are not powerful.
4. **Parity defect:** `(m,n)=(1,2)` is rejected; the unguarded formulas would
   give the nonintegral halves `R=9/2, S=7/2`.
5. **Coprime defect:** `(m,n)=(3,9)` is rejected; raw `(R,S)=(378,351)` has
   gcd 27 and the resulting final summands are not coprime.
6. **Positive partial-transfer control:** `(1,3)` satisfies the exact
   Pythagorean identity, primitive/parity guards, and
   `E^2=4388797504=2^6*7^4*13^4` is 4-full.  It is not a full witness because
   both residual gates fail: `A=5*73` and `C=66977` have exponent 1.

The checker prints `FULL VALID WITNESS: False` for that adverse control and
prints `rad/quality branch: NOT_RUN (no valid candidate)`.  If a valid
candidate is supplied later, its branch computes `rad(abc)`, exactly checks
`rad(abc)^4<=abc` and `4abc<c^3`, and prints quality only after all exact
predicates pass.

`bridge.lean` is a separate no-sorry algebra certificate for the polynomial
identities and the retained `(1,3)` numeric Pythagorean control.  It does not
assert a solution of the original problem.  Its actual compiler output is in
`lean.log`.
