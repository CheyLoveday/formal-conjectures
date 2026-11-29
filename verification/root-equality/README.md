# Reconstructed root/Jacobi equality and `RootLower`

`RhoBasic`, `RhoPrime`, `RhoPow`, `Count` and `Main` prove, for squarefree
$d \equiv 3 \pmod 8$ and every $X$,

$$
|\operatorname{roots}(d,X)|
  = \sum_{1\le n\le X} \sum_{m\mid n} \chi_d(m),
$$

where $\chi_d(m)$ is the native `jacobiSym m d`. The precise Lean theorem is
`A343099.Recover.roots_card_eq_partialCoeff (d X) (hsf) (hd)`, using the actual
native `RootDensity.roots`, `JacobiCharacter.chi`, and
`FiniteConvolution.partialCoeff`, not redefinitions.

Proof outline: native `roots_card_eq` gives the square-divisor sum. CRT makes
the local root count multiplicative; simple-root Hensel lifting computes the
unramified prime powers, while ramified squares have no roots. The finite
sum factorization compares the square-divisor transform with the Jacobi divisor
convolution prime power by prime power, and then folds the result back into
`partialCoeff`.

`RootLowerBridge.lean` applies this equality at $X=d^4$ to prove the existing
native `A343099.PintzCutoff.RootLower`, not a renamed new property. Its printed
axiom dependencies, as well as those of the equality, are only
`propext`, `Classical.choice`, and `Quot.sound`.

Coordinator replay: the five-file chain compiled in 13.18 s, and the additional
consumer bridge compiled with the same foundational axioms. The archived
`ConcreteDensity.lean` was not recovered; this is a new proof of the native
mathematical statement. It closes RootLower only, not SquarefreeGauss,
UpperCount, OddIntervalSign, GeneralPintzLower, or the analytic sign/bridge.
