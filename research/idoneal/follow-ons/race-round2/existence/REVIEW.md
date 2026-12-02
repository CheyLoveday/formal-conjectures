# Independent checks of the lattice, variance and finite moments

The retained certificates support a strict-lead lower logarithmic density of **0.96561501** under the stated Dirichlet GRH, published zero-count and simplicity inputs. I independently reproduced the complete finite moment support, both rational moment bounds, all four lattice relation heights, and the high-zero variance estimate. The finite computations leave existence of the ordinary race density open. [Moment proof](../moments/README.md) · [Existence criteria](RESEARCH.md)

## Lattice and transport

For each of the four retained matrices $U$, I formed $B=[U\mid Uk]$ directly in PARI/GP 2.17.3 and computed $\det U$ and the determinant of **each** leading submatrix of $BB^t$ using PARI's integer determinant function. This differs from the Bareiss recurrence in the certificate. Every $\det U$ was $+1$. The smallest ratio of successive determinants gives the asserted bound because the final nonzero integral coefficient of a vector in this basis contributes at least its Gram–Schmidt length to the orthogonal projection. A zero relation of height $H$ gives a last coordinate of absolute value at most $nH$, including the endpoint equality. The squared length test therefore uses a strict inequality. [Lattice proof](../lattice/README.md) · [Retained bases](../lattice/bases.json)

| Dimension | Recomputed admissible coefficient height |
|---:|---:|
| 8 | 3849755628678243394708632431902040419474382 |
| 16 | 300364446556142048787 |
| 24 | 9696068458189 |
| 32 | 1453561151 |

As a numerical cross-check, PARI's conductor-four Hardy function gave opposite signs on all 32 pairs of endpoints at 420 decimal digits. The rigorous endpoint enclosures come from FLINT and the complete parent census. I read the nesting test, which includes both fine endpoints by adding one unit to the distance between centers. [High-precision bracket verifier](../lattice/bracket.c)

The Fourier support of the product of independent squared Fejér kernels lies in the coordinate box $[-2(M-1),2(M-1)]^{32}$ for $M=\lfloor H/2\rfloor+1$. At every nonzero character either the noise Fourier coefficient vanishes outside this box or Haar measure of the orbit has zero Fourier coefficient inside it. Hence the perturbed phases are jointly uniform on the full torus. On each circle splitting the integral at $\pi/M$ yields

$$
\int |t|K_M(t)^2\,\frac{dt}{2\pi}
\le\frac\pi2+\frac\pi2(1-M^{-2})\le\pi,\qquad
\int K_M(t)^2\,\frac{dt}{2\pi}=\frac{2M^2+1}{3M}.
$$

The Lipschitz constant for each conjugate pair is at most its amplitude. Applying the sum of these constants to the expected displacements gives the certified Wasserstein bound. Direct rational evaluation in PARI rounded up to **14,274 trillionths**. This concerns the finite low-zero sum and 1-Lipschitz tests. [Lattice receipt](../lattice/receipt.json)

## High-zero variance

The conductor-four character is real, so the jump in the *signed* zero count at $t>0$ is $2m$. Taking the difference of one-sided limits in the continuous main term plus the symmetric counting error gives $m\le B(t)$. Above $H=24{,}000{,}000$ the excess of quadratic over linear multiplicity is bounded by integrating $(9+0.3\log(t/H))/t^2$ against the signed count. Simplicity through $H$ follows from Platt's account of disjoint sign checks exhausting a Turing count with multiplicity. Integration by parts bounds the endpoint by $g(H)B(H)$ and the error integral by $\int B|g'|$. Both signs and the lower endpoint term are included once. [BMOR, Corollary 1.2](https://arxiv.org/pdf/2005.02989#page=2) · [Platt, §§3 and 7](https://arxiv.org/pdf/1305.3087) · [Variance proof](../variance/README.md)

My rational calculation of the main term and remainder gave exactly

$$
\frac{559}{251200000}+\frac{12193}{38400000000000000}
=\frac{13416001914301}{6028800000000000000}.
$$

There is an independent interval route to the linear-multiplicity sum. Using $\beta(s)=4^{-s}(\zeta(s,1/4)-\zeta(s,3/4))$ gives $\beta'(0)/\beta(0)=-\log4+2\log(\Gamma(1/4)/\Gamma(3/4))$. Logarithmically differentiating the completed beta functional equation at $s=0,1$ and inserting the two digamma values gives

$$
b=\gamma_E+\log(16\pi)-4\log(\Gamma(1/4)/\Gamma(3/4)).
$$

At 180-bit precision I evaluated this formula with FLINT's real gamma routine and ball arithmetic. It gives $0.155567979923585928<b<0.155567979923585929$. PARI independently gave the same digits; adding the rational excess gives $V<0.155570206$. This check does not call the Dirichlet $L$-function jet used by the production verifier. [Hurwitz zeta special derivative](https://dlmf.nist.gov/25.11.E18) · [Variance receipt](../variance/receipt.json)

## Final three-block moment proof

I independently enumerated the finite support using increasing **distinct** coordinate indices with explicit nonzero multiplicities, fixing the sign of the first occupied low coordinate. For the mixed terms I fixed the sign of the high coordinate and used all signed low vectors of length at most two. This differs from the repeated-index recursion in the production code. A separate C++17 implementation made the following complete comparisons using radius-enlarged integer intervals in units of $2^{-42}$.

| Check | Independent value |
|---|---:|
| Low nonconstant conjugate pairs of length at most four | 34,016,800 |
| Mixed conjugate pairs | 26,239,800 |
| High singletons and pairs | 1,688,700 |
| All nonconstant conjugate pairs | 61,945,300 |
| Singleton matches against all 3,130 ordinate enclosures | 1,399 |
| Smallest gap between distinct mode enclosures | 27 |
| Smallest gap after excluding the prescribed singleton matches | 16,506 |

The normalized shifted cosines give the stated variances, regardless of individual phase offsets. The support just tested contains the finite polynomial $K$. Distinct nonconstant modes avoid zero and each other up to sign, so its squared norm equals the product-torus value. Only selected singleton modes can meet a beta zero, and the residual $R$ omits every selected singleton. Consequently $\langle KR\rangle=0$ by finite pairing against the $B^2$ limit, with arbitrary dependencies allowed outside the tested support.

I expanded each polynomial with SymPy 1.14.0, obtaining 95 nonzero monomials in each square. For a separate calculation I used the additivity of cumulants within the product-torus model. The degree-two, four, six and eight cumulants of one shifted cosine with variance $v$ are $v,-3v^2/2,10v^3,-1155v^4/8$. Substitution at one coordinate reproduces its four binomial moments exactly. I converted the cumulants of each independent block back to moments at the interval endpoints, selected the appropriate endpoint by coefficient sign, and bounded the residual variance using the lower sum of coordinate variances. The independently rounded strict-lead results were $48194649/50000000$ and $96561501/100000000$. The larger value uses the sharper variance. The open-set step for $E<\varepsilon$ takes a lower limiting proportion and then the majorant bounds its upper limiting proportion. Passing $\varepsilon\downarrow0$ includes a possible atom at zero. [Moment receipt](../moments/receipt.json)

The retained lattice, variance and final moment receipts in that order have SHA-256 digests `99f79dfa676d30fa2aa585b52ae2bbf29336f322eeb46a08f25e6c4d7a9b34da`, `ab5e3a5409a42a5675f23c8386b60271b556da354e0ffed6caef814bd84416da` and `15b75334e2c49f501572978522fe8fc3d1b5b7b3258e65a4020d4d4e3531c17c`. The [local model-control return](models.json) records the separately executed synthetic examples used in the existence note. This review covers the three certificates and their mathematical transfers; the archived GRH input and the original published computations are dependencies.

## Strict reverse density using the degree-22 polynomial

I independently checked the scalar test against the strict reverse event and confirmed $\underline\delta_{\log}(D<0)>10^{-8}$. The opposite strict lead therefore has upper logarithmic density below $0.99999999$, allowing ties at either step. [Scalar proof](../reverse/SCALAR.md) · [Scalar receipt](../reverse/scalar-receipt.json)

1. **Range.** From the recorded Chebyshev coefficients I expanded the degree-22 integer numerator $N$ with SymPy. Exact Sturm counts give zero roots of both $N$ and $(10^{12}+2000)-N$ in $[-1,1]$, and the two values at zero are positive. This independently proves $0<P<1$ on the closed interval, using a different method from the recorded 58 Bernstein subintervals. The positive weights sum to the normalizing factor, so $X(y)$ always lies in that interval.
2. **Full frequency coverage.** A separate meet-in-the-middle program split the nine coordinates into blocks of three and six. For each first-block sum of exact length $j$, it searched the sorted second-block sums of every length at most $22-j$. The program used an inclusive width of 22 dyadic grid units at zero and 23 at each target ordinate. The cardinality calculation covered 2,300,409,629 vectors and 497 eligible targets including zero. It found exactly one zero hit, one hit at each of the first nine positive ordinates, and zero at the remaining targets. Negation covers negative ordinates. This reproduces the production program's conclusions without its direct nine-level traversal. [Recorded direct results](../reverse/spectra.txt)
3. **Mixed coefficients.** Write $Y_j=2\sin\theta_j$ and $T=\sum b_jY_j$ on the dummy product torus. Its moments are integers since the even moments of $Y_j$ are central binomial coefficients and its odd moments vanish. I independently propagated these integer moments and their derivatives in the free weights $b_j$ through degree 23. Keeping $2B$ fixed during differentiation gives $\mathbb E[Y_jT^k]=(k+1)^{-1}\partial_{b_j}\mathbb E[T^{k+1}]$. Division by $2(2B)^k$ supplies the actual inserted-sine moment. All nine $\mathbb E[\sin\theta_jP(X)]$ are negative. Pairing the conjugate coefficients of the race gives the **positive** multiplier $2\gamma_j/(1/4+\gamma_j^2)$ in front of each inserted sine average. The cosine average vanishes by reflection of that single angle. The spectral exclusions in step 2 justify replacing exactly these pairings by their product-torus values.
4. **Strict transfer.** Using both certified ordinate endpoints, the resulting rational interval lies strictly between $1.201648\cdot10^{-6}$ and $1.201649\cdot10^{-6}$ for $-\langle FW\rangle$. With the weaker recorded $\kappa=1.2\cdot10^{-6}$ and $d_0=10^{-8}$, the difference $\kappa-103d_0$ is positive and
   $$(\kappa-103d_0)^2-(7.5\cdot10^{-7})d_0=107/5000000000000000>0.$$
   The subsequence argument from the reverse-race truncation applies since $0\le W\le1$, so the strictly increasing upper expression $103d+\sqrt{7.5\cdot10^{-7}d}$ forces $d>d_0$. This comparison does not require a continuity premise on the limiting distribution.

The scalar receipt reviewed here has SHA-256 digest `0f40473b94f270099d6ef33097c4a543881562aaa8daf39f32c05344d0d93cb8`.
