# Analytic continuation: source-checked status

## Exact source

The cited paper is [Elsenhans–Klüners–Nicolae, *Imaginary quadratic number
fields with class groups of small exponent*, arXiv:1803.02056v1](https://arxiv.org/abs/1803.02056).

Page 3 states the class-number formula, for fundamental $D<-4$,
$$h(D)=\frac{\sqrt{|D|}}{\pi}L(1,\chi_D).$$
Its Lemma 3 says that if $|D|>e^{11.2}$ and
$L(s,\chi_D)\ne0$ for real $s$ with
$1-\frac1{4\log|D|}\le s<1$, then
$$h(D)>\frac{0.655}{\pi e}\frac{\sqrt{|D|}}{\log|D|}.$$

For the intended application, $D=-d$ with $d$ squarefree and $d\equiv3\pmod4$,
so $D$ is fundamental and $D<-4$. At $d\ge10^8$ the bound $|D|>e^{11.2}$ is
immediate. These source conditions, particularly the real near-one
nonvanishing condition, must not be removed when applying the estimate.

## New Lean-checked arithmetic

`A343099/Lemma3Arithmetic.lean` proves

* `one_div_fourteen_lt_lemma3_multiplier`: $1/14<0.655/(\pi e)$;
* `sqrt_fourteen_log_le_of_lemma3_lower`: for $d>1$, a hypothetical lower bound
  with coefficient $0.655/(\pi e)$ gives
  $\sqrt d/(14\log d)\le H$ whenever that coefficient times
  $\sqrt d/\log d$ is at most $H$.

The numerical value of the reciprocal multiplier is approximately
$13.037762172<14$. The earlier conclusion based only on weaker Hoffstein
bounds—that constant $14$ was unavailable from the source estimates checked
there—was therefore too broad for this exact conditional lemma. This does not
establish an unconditional estimate, and no larger computational cutoff is
needed solely to improve the constant $0.655/(\pi e)$ to $1/14$.

The helper file is neither a proof of the L-value estimate nor a class-number
formula bridge. Its axiom checks contain only the standard foundational axioms.

## Remaining mathematical inputs

The following remain unproved in this Lean environment:

1. identification of the concrete `hPrim` finite reduced-form count with
   $h(D)$, including the fundamental-discriminant correspondence;
2. the class-number formula for $L(1,\chi_D)$;
3. the near-one zero-free statement required by the source lemma, or an
   alternative effective argument at the needed strength.

The paper's unconditional Siegel–Tatuzawa theorem permits one exceptional
fundamental discriminant in the appropriate range. That alone does not show
that the exception is absent in an unbounded range. The separately flagged
class-group/exponent route must be checked before claiming that this
exception can be eliminated.

A GP numerical window supplied by the earlier analytic submission is evidence
only and was not accepted as a substitute for these declarations. OMA
admission remains unattempted, and the final A343099 equivalence remains
conditional on `OneSidedGauss` and the arithmetic comparison (or an
alternative effective form-count bound).

## Verified conditional Lemma-3 application

`A343099/Tatuzawa.lean` now includes the full formal deduction from three
explicit inputs about one family `Lchi`:

* `Tatuzawa.Lemma2Pointwise`: the pointwise half of Lemma 2 for the intended
  quadratic-character functions;
* `Tatuzawa.ClassNumberFormula`: $(hPrim d:\mathbb R)=\sqrt d\,Lchi_d(1)/\pi$;
* `Tatuzawa.NearOneZeroFree`: nonvanishing on the precise near-one interval.

Together these prove the reduced-form lower bound with constant
$\pi e/0.655<14$, and `Tatuzawa.a343099_of_tatuzawa` provides the registered
conclusion from those analytic inputs plus `OneSidedGauss`. They are not proved
merely by quoting the paper: the indexed family still must be identified with
$\chi_{-d}$ and all three facts supplied. The threshold and coefficient
arithmetic are kernel-checked independently.

The numerical comparison of Lemma 4 at $A=e^{11.2}$ is only a comparison at
that particular choice of $A$; it should not be represented as proving that no
choice of $A$ could work. The at-most-one exception and its exponent-$2$
restrictions remain a separate open issue.

## Threshold and orthogonal-lattice components

`A343099/Threshold.lean` proves $\log x<\sqrt{x}/540$ for $x\ge10^8$, and
strengthens the small-$\omega$ cutoff branch to any $0<C\le16.8$ (with
$2^k<32$-bounding exponent $k\le5$). It also shows failure of the $C\ge17.1$
test at $d=10^8$. These results do not by themselves reparameterize every
large-$\omega$ or final assembly theorem.

`A343099/GaussThreeSquare.lean` proves the norm/cross-product algebra and the
parity argument: if $u\times w=v$ is a normalized orthogonal basis, the halved
form $(|u|^2/2,u\cdot w,|w|^2/2)$ has discriminant $-n$, with the appropriate
positivity facts. This resolves the formal $-n$ versus $-4n$ normalization.
The normalized basis/index construction has since been completed in
`A343099/GaussComplementBasis.lean`. The induced equivalence, primitivity,
reduced uniqueness and global correspondence remain open; see `GAUSS_STATUS.md`.
