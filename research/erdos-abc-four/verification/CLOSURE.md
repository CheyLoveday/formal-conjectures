# Proofs and stress tests · 16 December 2026

The commands in this historical record refer to the four-problem edition at `9ad40a68`. The 15-declaration handoff has its own intake instructions and evidence. [Historical edition](https://github.com/CheyLoveday/formal-conjectures/tree/9ad40a689d9ea1e6e24164f56f502dbb5fb2d4f9/research/erdos-abc-four) · [Formal abc verification](formal-abc/README.md)

The [paper](../paper/Factorials.pdf) gives ordinary proofs for all four selected problems from the classical abc inequality where used. The Pell lower bound in 935 and the examples at the critical exponent in §5 are elementary. The table records the scope of each conclusion and the computations that tested it. The [declaration crosswalk](../specification/CROSSWALK.md) identifies the 13 previously selected formal statements.

| Problem | Mathematical conclusion | Exact check |
| --- | --- | --- |
| 393 | The deficit from $n$ has eventual upper bound $(1+\delta)\log_2 n$ for each $\delta>0$. On $n=k!-1$ it is at least $k$. The exact limiting upper coefficient remains open here. | All 25 minimum spans for $2\le n\le26$, with a witness for each. A second enumeration agrees through 10. Each witness passes the omission valuation bound (5), five fixed-modulus counts and the binary digit identity. |
| 373 | Finitely many admissible factorial lists exist. The proof gives no numerical last solution. | Two exhaustive searches for $n\le10^6$ return $(9;7,3,3,2)$, $(10;7,5,3)$, $(10;7,6)$ and $(16;14,5,2)$, with the first number denoting $n$. Literal factorial divisions agree through 30. |
| 977 | The factorial variant has lower limit at least one after division by $n\log n$. For general centres $M$ with $\log\operatorname{rad}M=o(\log M)$, fixed exponents below $1-1/r$ exclude $r$-full neighbours under abc. At the endpoint there are distinct $r$th powers at distance $o(M^{1-1/r})$ unconditionally. Every $n!$ for $n\ge2$ has a square within $\sqrt{n!}$. | All 1,629 admissible signed shifts for $2\le n\le13$, $0<|A|\le n^2$, $n!+A\ge1$. The 11,403 full-part comparisons cover $2\le r\le8$. Integer root comparisons verify 665 Dirichlet witnesses and the nearest-square bound for $2\le n\le1000$. |
| 935 | All three principal statements hold for the stated fixed widths. At width one the quadratic ratio has limsup one. At fixed width at least two the ratio is unbounded and the logarithmic growth exponent has limsup two. The Pell sequence satisfies $v_5(n_t+2)=t$. | The top coefficients of both endpoint polynomials agree up to the first nonzero difference at each width from 1 to 32. Modular binary powering gives exactly the predicted valuation for each of the first 160 lifts. |

## Why the finite searches cover their stated ranges

**393.** Every factor divides $n!$. Start with the span of a known factorisation and visit every possible lower endpoint $a$ with $a^2<n!$. A better upper endpoint $b$ must lie strictly within the current width and $ab$ must divide $n!$. For each such pair, enumerate the reachable products of distinct interior divisors of $n!/(ab)$. At each divisor both choices are available, and the update reads only the states reached before that divisor. The target product is reachable exactly when the interval contains a legal factorisation with these endpoints. The second algorithm enumerates all increasing multiplicative partitions and allows an optional factor one.

**373.** Write $a$ for the largest list entry and $\Delta=(a+1)\cdots n$. A prime in $(a,n]$ could not occur in any remaining factorial. Every admissible interval therefore lies between successive primes, with its left endpoint allowed to equal the preceding prime. If $p=P^+(\Delta)$, some tail entry is at least $p$, so $p!\mid\Delta$. Also every tail entry $b$ satisfies $\lfloor b/2\rfloor\le v_2(\Delta)$.

The first search visited 9,097,742 prime-free intervals of length at least two. Six passed the factorial divisibility and head bounds. Recursing by exact factorial division with a nonincreasing upper bound enumerates the tails, including repetitions. The second search sieved the primes independently. For each whole prime gap it bounded every tail entry by twice the binary valuation of the gap product plus one. Integers with a prime outside the support of that bound's factorial split the gap into runs. It examined all 841 subintervals of length at least two in those runs, enumerating factorial multiplicities directly. Both methods include the truncated gap at the upper limit. Empty and singleton lists are excluded in §4.

**977 and 935.** For the approximation witnesses the program brackets a real $r$th root by raising integer endpoints to the $r$th power. For 935 it computes the first $\ell+1$ coefficients in descending order by truncated binomial multiplication, independently of the paper's difference recurrence. Binary powering in the Pell ring modulo $5^{t+1}$ distinguishes valuation exactly $t$ from valuation at least $t$. These finite ranges test the algebra. The asymptotic conclusions use the proofs in §§5–7.

## Reproduction

From the handoff root, the following commands reproduce both deterministic reports using Python 3.12 and its standard library.

```sh
python3 scripts/check.py
python3 -IB scripts/stress_math.py > /tmp/four-math.json
cmp /tmp/four-math.json verification/closure/mathematics.json
python3 -IB scripts/stress_handoff.py > /tmp/four-intake.json
cmp /tmp/four-intake.json verification/closure/intake-controls.json
```

The [arithmetic results](closure/mathematics.json) include each minimum-span witness. The [intake controls](closure/intake-controls.json) exercise the preparation command against one missing or duplicated target, omissions from both protected-definition lists, altered candidate, reference and witness bytes, and a missing abc dependency. The unmodified trees prepare successfully. Both odProof RC1 check-only previews reproduced their retained selection hashes and complete source inventories. The [focused plan](focused.preview.json) and [strict plan](strict.preview.json) record the selected inputs.

## Campaign and manuscript

The original campaign archive is a separate input pinned in the [source record](sources.json). With SnakeMath 0.1.0a5, the archive's `replay_saved_campaign.py --snakemath PATH --python PATH --arithmetic` reproduced all nine grounded packets and the four original arithmetic suites. The [new replay report](closure/snakemath.json) contains the individual packet hashes. The [adverse report](closure/snakemath-controls.json) records all 11 grounded claims with the selected admissions, only the unconditional 935 lower bound after withdrawing abc, and nine open packets when their derivations are withheld. Both a wrong outer digest and an altered inner member with a fresh outer digest were rejected. To reproduce those controls from the original archive, run

```sh
python3 -IB scripts/stress_packets.py /path/to/Erdos_393_373_977_935_Replay_Bundle_2026-12-14.zip \
  --snakemath /path/to/snakemath > /tmp/four-packets.json
cmp /tmp/four-packets.json verification/closure/snakemath-controls.json
```

The revised PDF regenerated byte for byte. The ten numbered equations, 14 distinct source URLs as PDF annotations, ten nonempty pages and embedded manuscript hash were checked. All ten rendered pages were visually inspected. The [render log](closure/pdf-regeneration.txt) gives the two digests and local font dependencies.

**Formal status.** This pass ran no Lean compiler. The prior candidate build and statement checks are documented in the [15 December record](README.md). The reference shares proof bodies with the candidate. Complete reference verification, measured axiom lists, independent kernel replay and independent mathematical review remain outstanding.
