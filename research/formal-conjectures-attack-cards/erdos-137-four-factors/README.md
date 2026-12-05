# Erdős #137 · Four consecutive factors

**Result.** For positive $n,v$ and a positive squarefree $D\mid6$,
$$
n(n+1)(n+2)(n+3)=Dv^2 \quad\Longleftrightarrow\quad (n,D,v)=(1,6,2).
$$
Since $6\nmid2$, this excludes powerful products in all four square classes.
SageMath 10.9 also computed all nine affine integral points on the $D=6$
curve. The pinned Cremona catalogue agrees and the elementary proof below
independently exhausts the positive-start lifts. The four-factor case for
unrestricted $D$ remains open.

A follow-up gives a stronger restriction. If three of the four factors
have squarefree parts dividing 6, twelve fixed curves give just seven
positive starts, each failing at a prime of exponent one. Hence any
powerful product needs **two distinct factors**, each divisible by the
cube of a distinct prime $p\ge5$ that occurs to odd exponent.
[Triple-support proof and replay](triple-support/README.md)

## Closure target

Find $n\ge1$ with $P=n(n+1)(n+2)(n+3)$ powerful, or prove no such $n$
exists. A positive witness answers the full existence question. A
four-factor exclusion leaves other lengths open. The Lean declaration
`Erdos137.erdos_137` uses `Finset.Ioc m (m + k)`, so supply `m = n - 1`
and `k = 4` with a literal witness. The selected Lean source at
`9eff2f0c9a99a20a3509096edee655025c1c44f1` has SHA-256
`aec701ac8a19a3959478c27efc22b135b5ba4d073f7cde4000973f1bb3d0576c`.
[Pinned Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/9eff2f0c9a99a20a3509096edee655025c1c44f1/FormalConjectures/ErdosProblems/137.lean#L29-L38)

## E365 transfer

Put $z=n(n+3)=2s$. The inner two factors have product $z+2$, so
$$
P=z(z+2)=4s(s+1), \qquad P+1=(z+1)^2=(2s+1)^2.
$$
The map $n\mapsto P$ is strictly increasing. A powerful $P$ gives a
distinct consecutive powerful pair $(P,P+1)$ counted by
`P0365Subquarter.PairCount`. For $n\le X$, $P\le(X+3)^4$, so the
`E365Global.real_count_unconditional` exponent becomes
$792193/993384+\varepsilon$ in the start bound. In the same start
variable, Plymesser's preprint reports the stronger $77/320+\varepsilon$
for fixed lengths $k\ge3$. Its reported formalization uses six literature
results as explicit hypotheses.
[E365 count definition](https://github.com/CheyLoveday/erdos-code/blob/de9b339396abd04fff832bfe8149146e0ec0e3c6/research/papers/p0365-counting/lean/PaperTargets/CanonicalSource.lean#L24-L28) ·
[E365 theorem](https://github.com/CheyLoveday/erdos-code/blob/de9b339396abd04fff832bfe8149146e0ec0e3c6/research/papers/p0365-counting/lean/E365Global/Unconditional.lean#L48-L55) ·
[Plymesser's preprint](https://hexagonmath.org/2611.00602v1)

There is a smaller-height reuse of E365 on four residue classes. An odd
prime divides at most one of $s,s+1$. The factor 4 supplies the prime 2,
so $P$ is powerful exactly when both odd parts are powerful. For
$s\equiv0,3\pmod4$ the even member is divisible by 4, so both full members
must be powerful. These are $n\equiv0,5,6,7\pmod8$. Here $s=O(X^2)$ is
strictly increasing and the E365 exponent $997/5000$ gives $O(X^{0.3988})$
for these classes. For $s\equiv2$, use $(s/2,s+1)$, where the second member
is twice the first plus one. For $s\equiv1$, use $(s,(s+1)/2)$, where twice
the second is the first plus one. Counting these pairs through E365 would
require a weighted version of its argument.

## Exact integral-curve lift

For a positive integer $P$, write $P=Dv^2$ with $D$ squarefree and $v>0$.
A prime in $D$ has valuation $1+2v_p(v)$ in $P$, and every other prime
divisor has a positive even valuation. Thus $P$ is powerful iff $D\mid v$.

Set $u=2n+3$. The identities $4z=u^2-9$ and $4(z+2)=u^2-1$ give
$$
16Dv^2=(u^2-1)(u^2-9).
$$
The coordinates $x=Du^2,\ y=\pm4D^2uv$ satisfy
$$
E_D:\quad y^2=x(x-D)(x-9D).
$$
Conversely, from an affine integral point require $x/D=u^2$ for an odd
integer $u\ge5$ and compute $v=|y|/(4D^2u)$. Dividing the curve equation
by $D^3u^2$ recovers the quartic and gives $P(n)=Dv^2$ with $n=(u-3)/2$.
Here $v$ is a positive integer. If $v=r/t$ in lowest terms, then
$t^2\mid D$ and squarefreeness forces $t=1$. Check this division explicitly
and require $D\mid v$ for a powerful lift. Both signs give the same start.
The three roots $0,D,9D$ are distinct. Siegel's theorem and injectivity in
$x$ give finiteness of starts for each fixed $D$.
[Siegel, as stated in Silverman, Chapter IX](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf#page=290)

## Exhaustive $D=6$ calculation

| Integral points on $E_6$ | Lift |
| --- | --- |
| $(0,0),(6,0),(54,0)$ | $u=0,1,3$ respectively, below the $u\ge5$ boundary |
| $(4,\pm20),(81,\pm405)$ | $6\nmid x$ |
| $(150,\pm1440)$ | $u=5,\ n=1,\ v=2,\ P=24$. Prime $3$ divides $24$ and $9$ does not |

The model in [Sage output](sage-points.json) is $y^2=x^3-60x^2+324x$.
Sage computed rank 1 and certified the free generator $(4,20)$ with the
curve database disabled for both tasks. The torsion has order 4. Its
integral-point routine used that basis and returned both signs. The
catalogue uses $X=x-20$ with model $y^2=X^3-876X-9520$. The checker
reconstructs both signs from the catalogue $X$-values, compares the
entire roster after translation, and reconstructs the original product
for every lift.
[Sage 10.9 integral-point source](https://github.com/sagemath/sage/blob/10.9/src/sage/schemes/elliptic_curves/ell_rational_field.py#L5329-L5353) ·
[LMFDB 576.b3 / Cremona 576i3](https://www.lmfdb.org/EllipticCurve/Q/576i3/) ·
[Catalogue reliability](https://www.lmfdb.org/knowledge/show/rcs.rigor.ec.q) ·
[Pinned integral coordinates](https://github.com/JohnCremona/ecdata/blob/25cec5ecfec8b9f016eb1631ac633194c2bed39f/intpts/intpts.00000-09999#L2653) ·
[Pinned rank and torsion](https://github.com/JohnCremona/ecdata/blob/25cec5ecfec8b9f016eb1631ac633194c2bed39f/allcurves/allcurves.00000-09999#L2653)

## Elementary proof for all $D\mid6$

Suppose $P=Dv^2$ with squarefree $D\mid6$. A prime $p\ge5$ divides at
most one factor because the largest gap is 3. Its even valuation in
$P$ is therefore even in the factor it divides. Every factor has
squarefree part in $\{1,2,3,6\}$.

Let $a,a+2$ be the odd factors. Each is an odd square or three times an
odd square, with residues 1 and 3 modulo 8 respectively. The difference
2 forces $a=A^2$ and $a+2=3B^2$. The even middle term $a+1$ has
2-adic valuation 1 and $(a+1)/2\equiv1\pmod4$. With the same
squarefree-part restriction, $a+1=2C^2$. Hence the remaining factor $F$
satisfies $P=6F(ABC)^2$.

- $D=1$ is impossible because $P$ and $P+1$ would be distinct
  consecutive positive squares.
- For $D=2,3,6$ the squarefree part of $F$ is $3,2,1$ respectively.
  If $n$ is even, $F=a-1>0$. For $D=2$, $F/3$ and $(a+2)/3$ would be
  consecutive positive squares. For $D=3$ use $F/2$ and $(a+1)/2$.
  For $D=6$ use $F$ and $a$.
- If $n$ is odd, $F=a+3$. For $D=2$, $3\mid F$ is impossible since
  $3\mid a+2$. For $D=3$, $F\equiv4\pmod8$ is impossible for twice
  a square. For $D=6$, $F=H^2$ and $(H-A)(H+A)=3$, so $H=2$,
  $A=1$, and $a=n=1$. Substitution gives $P=24=6\cdot2^2$.

Thus a powerful four-factor witness needs some prime $p\ge5$ to an odd
exponent of at least three in a single factor. In particular
$p^3\le n+3$ and $n\ge122$.

## Run directive and evidence

**Producer.** For $D=6$, run `produce.py` in SageMath, with a 120-second
local stop for production and checking in a reserved attempt. Require the
model, proven rank and basis, torsion order, software version and entire
signed affine roster. Retain an uncertified basis or timeout as unresolved.

**Checker.** Use `check.py` in ordinary Python with the frozen
[catalogue rows](catalog.txt). Require agreement of all nine points, original
product reconstruction from both signed lifts, and an empty powerful lift
set. Use $(54,0)$ for the excluded start $n=0$ and $216=6\cdot6^2$ as a
positive control for the divisibility filter. Reject a changed ordinate
and a missing non-lifting point. [Checker result](checks.json)

```sh
cd research/formal-conjectures-attack-cards/erdos-137-four-factors
trial=$(mktemp -d)
sage -python produce.py > "$trial/sage-points.json"
python3 check.py "$trial/sage-points.json" > "$trial/checks.json"
cmp checks.json "$trial/checks.json"
```

On this macOS SageMath 10.9 installation the launcher failed in the sandbox.
The replay used the app's bundled Python against the same installed libraries.

```sh
app="$HOME/Applications/SageMath-10-9.app/Contents/Frameworks/Sage.framework/Versions/10.9"
env DOT_SAGE="$trial" SAGE_ROOT="$app" SAGE_LOCAL="$app/local" SAGE_VENV="$app/local" \
  "$app/local/bin/python3" produce.py > "$trial/sage-points.json"
python3 check.py "$trial/sage-points.json" | cmp checks.json -
```

**ODskills.** Use `derive-structural-invariants` to check the square-class
map, inverse lift and factor restrictions. Use `audit-computational-evidence`
to inspect basis certainty, the model translation, full signed roster and
adverse cases. Use `audit-lean-correspondence` for the catalogue predecessor,
square endpoint and domains of both directions. The [Lean draft](FourFactorsTransfer.lean)
contains the algebraic transfers and the $D=6,\ n=1$ control. It has
not been compiled against the pinned Lean 4.33.1 and Mathlib lock.
[Pinned verification profile](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/bootstrap/W0.md#L41-L43)

**SnakeMath.** Use `$run-snakemath` in this consumer repository. For a
fresh $D$, pin the claim, model, $D$, sign rule, producer, checker and
time limit in the attempt Mathfile. Use `snakemath plan` to obtain the
campaign and revision digests and `snakemath ingest --event reserve.json`
before production. Run the mathematical workers separately from the
packaging graph. Bind checked outputs in an evidence Mathfile, run
`snakemath run --directory results`, and verify the returned
`research.zip` using that evidence Mathfile. Reuse the attempt identity
for the terminal event. Retain the journal, packet and checker decisions.
[SnakeMath attempt and packet protocol](https://github.com/CheyLoveday/SnakeMath/blob/f22c028d799f33a0cfe940fc2c06a26a3ef2faaa/docs/campaigns.md)

The retained `d6-r1` attempt reserved 120 seconds and ended `reported`.
Its local policy covers the nine-point reconciliation and lift check.
The elementary proof and Lean draft have their own evidence.
[Attempt status](evidence/attempt-status.json) · [SQLite journal](evidence/attempts.sqlite) ·
[Verified research packet](evidence/research.zip) · [Verification receipt](evidence/packet-verification.json)

```sh
snakemath -m Attempt.Mathfile.yaml status --journal evidence/attempts.sqlite
snakemath -m Mathfile.yaml packet verify evidence/research.zip --admissions admissions.json
```

## Next discriminating experiment

Assign each prime $p\ge5$ in $D$ to the unique factor it divides. Keep
assignments covering at least two distinct factors. The corresponding
start must make each assigned factor divisible by its prime's cube. At prime 3, if $3\nmid n$, exactly one factor is divisible by 3
and it must be divisible by 9. The allowed starts modulo 9 are
$\{0,3,6,7,8\}$. Freeze a finite population of squarefree $D$ containing
a prime $p\ge5$, and keep joint assignments that pass these guards and
the square-class conditions on the same block. Run complete enumeration
on the retained models with certified bases. The uniform problem in $D$
still needs an argument.

- Use erdos-code for the exact pair count and the two weighted equations.
  [E365 proof](https://github.com/CheyLoveday/erdos-code/pull/354)
- Reuse the Ledger's literal ordered pairs for an exploratory join on
  $(P,P+1)$. Recover $n$ and verify the original four factors for each row.
  The coverage of this route is the retained corpus. [Ledger roster](https://github.com/CheyLoveday/E364_RESULTS_LEDGER/blob/61a9540b2b05b92c6775342f6ce58cf8ce3108a6/docs/research/p0364-word-atlas-w13/ordered-spectrum/multiplier-pair-check.md)
- Use ASA's prime-spacing rule on the original indices and SPRoUT's
  shared-witness rule to join the congruences on one literal start.
  [ASA localisation](https://github.com/CheyLoveday/ASA/blob/d284ad05e3aacb02edc15540ff305f98ba263fd3/docs/FEDERATION.md#5-lab-application-example-e364) ·
  [SPRoUT source joins](https://github.com/CheyLoveday/sprout/blob/9586b2759c872fe6549219b192b74fa389328f94/maths/composition/source-joins.md#exact-shared-witness)
