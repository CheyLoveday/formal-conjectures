# Completing the exponent-six and exponent-seven lists

**Under RH for the Riemann zeta function and the primitive quadratic Dirichlet $L$-functions used in Yu’s split-prime bounds, exactly 33 imaginary quadratic fields have ideal class group of exponent seven, and exactly 432 have exponent six.** Their largest absolute discriminants are 118,843 and 5,761,140 respectively. The fields themselves were already tabulated. The proof here excludes every possible further field above the published search. [Exponent-seven proof](e7-arithmetic/README.md) · [Exponent-six proof](e6-arithmetic/README.md) · [Published field census](https://doi.org/10.4064/aa180220-20-3) · [Yu’s split-prime bounds, v1.1](https://zenodo.org/records/24658307)

Under ERH this supplies the outstanding hypotheses in Theorem 1.3(5)–(6) of Aiken, Ross, Shvydkoy and Xue. There are exactly **40 quadratic orders of exact exponent seven** and **1,236 of exact exponent six**. Together with the other six exponents, their eight tables give **4,251 imaginary quadratic orders of exponent at most eight**, of which **1,555 are maximal**. Of the 33 exponent-seven fields, 31 have cyclic class group. The two with class group $C_7^2$ have discriminants $-63499$ and $-118843$. [Order theorem](https://arxiv.org/pdf/2605.26020v1#page=3) · [Full catalogue audit](replication/CATALOGUE.md)

For the ordinary mod-four prime race, the strict lead of $3\bmod 4$ over $1\bmod 4$ has **lower logarithmic density at least 0.95275568**, using Dirichlet GRH. The existence of its logarithmic density is still open in this work. [Fourth-moment proof and zero certificates](prime-race/README.md) · [Independent mathematical review](prime-race/INDEPENDENT.md)

## How a field gives a trace that can be excluded

1. **Start above the complete census.** Put $L=3.1\cdot10^{20}$. Elsenhans, Klüners and Nicolae enumerate every field with $|D|\le L$ and exponent at most eight. Suppose an additional field of exact exponent $e\in\{6,7\}$ exists, and let $q$ be its least split rational prime.
2. **Use a principal ideal.** If $P$ is one of the primes over $q$, then $P^e=(\alpha)$. Its valuations above $q$ are $e$ and zero, so $\alpha$ is nonrational. Write $2\alpha=x+v\sqrt D$. Taking norms and choosing the sign of the trace gives

   $$
   4q^e=x^2+|D|v^2,\qquad 0\le x\le\left\lfloor\sqrt{4q^e-L}\right\rfloor,\qquad
   1\le |v|\le\left\lfloor\sqrt{4q^e/L}\right\rfloor .
   $$

3. **Bound the prime.** For seven, odd class number and genus theory give $D=-p$ for a prime $p\equiv3\pmod4$ in the residual range. Yu gives $q<\log^2 p$. For six, Yu gives $q<(6/5)\log^2 |D|$. Substituting $|D|\le4q^e$ gives the finite prime intervals in the table below. Every exceptional discriminant in the analytic results lies inside the published census. Independent evaluations of three explicit-formula profiles per exponent give smaller upper bounds of 3,319 and 2,731 under the cited ERH inputs. [Exact endpoint inequalities](e7-arithmetic/check_receipt.py) · [Exponent-seven profile audit](e7-analytic/REVIEW.md) · [Exponent-six profile audit](e7-analytic/EXPONENT_SIX.md)
4. **Test each trace against primes below $q$.** For every odd prime $r\le691$, $x^2-4q^e=Dv^2$. When $r\nmid Dv$, this integer is a quadratic nonresidue modulo $r$. Otherwise its residue is zero. For exponent six the sieve allows zero at every $r$. For exponent seven $p>L$ precludes ramification at $r$, so a zero requires $r\mid v$ and $r\le\lfloor\sqrt{4q^7/L}\rfloor$. The computations cover every integer trace in each interval, including both endpoints. The known field of discriminant $-163$ supplies a positive control for both exponents. [Sieve controls](evidence/sieve-controls.json) · [Lean norm-to-residue implication](e7-arithmetic/LEAN.md)

| Exact exponent | Least split prime range | Prime branches | Trace positions before sieving | Survivors |
|---:|---:|---:|---:|---:|
| 7 | 701–3,391 | 353 | 429,810,068,955,587 | 0 |
| 6 | 2,069–2,909 | 110 | 2,792,824,812,301 | 0 |

Two separately written implementations agree for every prime on the upper trace endpoint and the survivor count. The exponent-seven primary implementation uses a wheel of distinct odd primes. Its independent replay uses prime-square moduli for 3 and 5 and different wheel and bit-mask partitions. The exponent-six primary implementation instead intersects two residue tables by the Chinese remainder theorem. These unconditional finite exclusions also apply independently of the analytic results to any missing field whose least split prime lies in the tested range. [Comparison receipt](evidence/comparison.json) · [Primary seven](e7-arithmetic/traces7.csv) · [Primary six](e6-arithmetic/traces6.csv) · [Independent enumerator](replication/verify.cpp)

## Why the prime race remains open

There are 3,130 positive beta-zero ordinates below height 3,000. The 1,399 below height 1,500 give 1,957,201 positive pair frequencies. Interval checks show that they are mutually distinct and avoid every beta zero. This gives an exact fourth moment for the finite Fourier sum of these low zeros and controls its mixed moment with the full race. A polynomial majorant of a losing or tied race gives nonpositive limiting mass at most $295277/6250000$. The complementary lower logarithmic density is $5954723/6250000$.

A proof that the limiting law gives no mass to zero would supply the missing passage from weak convergence to the sign density. Finite low-order correlations allow a positive atom in an explicit probability model satisfying those same moment identities. The proof records that obstruction and the precise global independence conditions from the literature which would suffice. [Analytic proof](prime-race/README.md) · [FLINT and rational certificate](evidence/race.json) · [Exact Formal Conjectures signature](source-lock.json)

## Reproduction and scope

The [SnakeMath runbook](PIPELINE.md) covers source identification, the two workflow graphs, independent reviews, local attempt history and packet verification. The [rank calculation](class-bands/README.md) independently excludes the earlier candidate ranks 14 and 15 and gives explicit windows for ranks 11–13. The trace proof applies across the whole original interval.

This is local research evidence dated 2 December 2026. The complete EKN census, Yu's explicit-formula argument, the cited Dirichlet RH results and the analytic prime-race theorems are external inputs. Six Lean declarations verify the local norm-to-sieve implication. Formalization of the global classification, external expert review and priority remain outstanding. [Pinned external RH statements](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab/src/Statements.lean) · [Lean scope](e7-arithmetic/LEAN.md)
