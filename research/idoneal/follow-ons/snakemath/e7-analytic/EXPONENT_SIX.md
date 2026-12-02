# Exponent six from three fixed explicit-formula tests

**Result.** Under ERH for the imaginary quadratic fields in question, a fundamental discriminant $D<0$ with class-group exponent six and $|D|>3.1\cdot10^{20}$ would have least split prime $q\le2731$. Consequently $|D|\le4\cdot2731^6=1\,659\,549\,428\,793\,044\,399\,524$. The three tests below independently evaluate the numerical part of Yu's Proposition 7.1 from the integer vectors. The analytic inputs are that fixed-test-function implication and EKN's published ERH bound in Table 2. [EKN, Theorems 1 and 3 and Table 2](https://arxiv.org/pdf/1803.02056#page=3) · [Yu v1.1, Proposition 7.1 and §7.3](https://zenodo.org/records/24658307)

## Ramified primes and the conductor bound

Write $L=\log|D|$. For an integer step function $f$ from the certificate, let $g$ be its autocorrelation and use its positive integer normalization $g(0)$. If no prime through $X$ splits, each prime $r\le X$ is inert or ramified. Its contribution to the prime-power term of the explicit formula in the inert case is

$$
U_r=-\sum_{k\ge1}\frac{(-1)^k\log r}{r^{k/2}}g(k\log r).
$$

Ramification replaces that entire contribution by zero. For a chosen rational $\lambda\ge0$, put $C_r=(-U_r-\lambda g(0)\log r)_+$. The increase $-U_r$ at each ramified prime is at most $\lambda g(0)\log r+C_r$. The product of the distinct ramified primes divides $|D|$, so summing the first terms costs at most $\lambda g(0)L$. The remaining charge is at most $\sum_{r\le X}C_r$. This yields Proposition 7.1's bound

$$
L\ \ge\ \frac{\omega_a-2(R+\sum_{r\le X} C_r)/g(0)}{1+2\lambda},
$$

where $R$ includes the archimedean term, the inert $U_r$ through $X$, and the absolute values of prime-power terms above $X$. Yu's explicit formula assumes RH for the primitive quadratic $L(s,\chi_D)$. EKN's upper bound assumes ERH. The proof covers several ramified primes and the prime two. [Yu, §§2–3, Proposition 7.1](https://zenodo.org/records/24658307)

## Three tests for negative discriminants

Every negative discriminant, including an even integer discriminant, gives an odd character $\chi_D$. Begin with the bound $|D|\le2.5\cdot10^{25}$ from EKN. In each row the lower endpoint for $\ell'_1(X)$ exceeds the current upper endpoint for $\log|D|$, forcing a split prime $q\le X$. For a prime ideal above $q$, its sixth power has a nonrational generator since its valuations at the two primes above $q$ differ. Taking its norm gives $|D|\le4q^6$. Supply $4X^6$ as the next discriminant upper bound. [EKN, Lemma 1 and Table 2](https://arxiv.org/pdf/1803.02056#page=2)

| $X$ | $1000\lambda$ | Recomputed interval for $\ell'_1(X)$ | Upper bound for previous $\log|D|$ | Strictly positive $C_r$ |
|---:|---:|---:|---:|---:|
| 4051 | 26 | [62.9849890, 62.9852290] | 58.4809181 | 0 |
| 3079 | 26 | [54.1997797, 54.2000197] | 51.2266087 | 20 |
| 2731 | 26 | [50.6845024, 50.6847423] | 49.5804553 | 29 |

The integer-norm lower cutoff is $4\cdot2063^6<3.1\cdot10^{20}$. The resulting interval contains 88 primes from 2069 through 2731. The retained full trace receipt includes each of those rows, which cover 1,879,135,720,335 nonnegative trace positions before sieving and report zero survivors. This row readback used the existing receipt. The separate arithmetic investigation documents its two executions. [Trace computation](../e6-arithmetic/README.md) · [Per-prime receipt](../e6-arithmetic/traces6.csv)

## Independent parity and numerical controls

For even characters the archimedean denominators are $2k+1/2$. For odd characters they are $2k+3/2$. The digamma reflection identity gives $\omega_0=\omega_1+\pi$. The following additional tests recomputed three even-character profiles from the same archive. Their conductor values concern positive discriminants. They serve here as controls for sign and parity. No norm reduction for real quadratic fields was used.

| $X$ | $1000\lambda$ | Recomputed interval for $\ell'_0(X)$ | Strictly positive $C_r$ |
|---:|---:|---:|---:|
| 4297 | 26 | [66.2247851, 66.2250346] | 0 |
| 3023 | 26 | [54.6842966, 54.6845461] | 24 |
| 2647 | 32 | [50.2139223, 50.2141689] | 0 |

The verifier uses 40-digit outward-rounded Decimal intervals. Each local sum retains all powers of one prime before applying the positive part once. Every interval for an unclipped charge lies strictly on one side of zero. At $X=4051$ the $\lambda\log r$ allowance already covers all increases. Assertions check the overlap with Yu's three-decimal printed enclosures and the strict conductor inequality at each required step. [Independent evaluator](verify_ramified.py)

The source is the 29 November 2026 version 1.1 archive, SHA-256 `06ac36cc69bc5fad479b10d90eabc1415138533e785fbf7502b84fa8997219d8`. The input member `small-quadratic-residues-grh/anc/cert_D.json` has SHA-256 `52073b21ee142c99cb40afcafff89f28ec6408e3090b1fd30d8120e061baffa1`. The evaluator reads the integer vectors and the rational multipliers. It imports the local interval kernels used for the exponent-seven review. The published checker, asymptotic families and direct discriminant census are unnecessary for these six evaluations. [Versioned source archive](https://zenodo.org/api/records/24658307/files/small-quadratic-residues-grh-v1.1.zip/content) · [Interval arithmetic implementation](verify_profiles.py)

From this directory run

```sh
python3 -B verify_ramified.py ../../../../../.scratch/idoneal-followons/yu.zip
```
