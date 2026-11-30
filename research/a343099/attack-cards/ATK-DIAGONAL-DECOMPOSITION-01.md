# ATK-DIAGONAL-DECOMPOSITION-01 — repeated-coordinate diagonal and genus count

**State: PARTIAL-RETURN as the additional direction d8 of `smx2js8ff`,
registered when noticed on review (not in the original three cards). Accepted
only the compiled Pos-level counting and its explicitly bounded controls.** Bounded to the current
run's remaining 180-minute/180-model-call limits, one direction and one final
compiled artifact per distinct statement; no donor rebuild or other card's work.

## Objective

Prove an exact decomposition of signed ordered integer triples of odd norm
$n\equiv3\pmod8$, separating multisets of absolute coordinates of types
$(a,b,c)$ all distinct, $(a,a,b)$ with $a\ne b$, and $(a,a,a)$. If $N(n)$ counts
unordered positive strictly increasing odd triples (summands unordered in the
cardinal question), $P(n)$ counts positive integer solutions of $2a^2+b^2=n$,
and $\epsilon(n)$ records the existence of a solution of $3a^2=n$, establish

$$r_3(n) = 48N(n) + 24P(n) - 16\epsilon(n).$$

Then use the class-number arithmetic of $2x^2+z^2=n$ in $\mathbb Z[\sqrt{-2}]$
to derive the exact remaining genus/discriminant condition, with no circular
use of the registered A343099 solution. Only a genuinely new classification or
obstruction here counts toward the independent structural route.

## Success

A standard-axiom kernel proof of the full decomposition, and either a proof of
the stated genus/hilbert-class condition or a non-circular exact obstruction
with its class-number remaining premise. Track **unordered distinct
multisets** versus the signed/ordered integer representation count, diagonal
intersections and primitive versus all representations. Preserve the all-equal
overcount correction $-16\epsilon$, carefully document any change from an earlier
`Dset/Rset` predicate, and distinguish squarefree genus from nonfundamental
orders and unrestricted Gauss. A proof that assumes `r_3(n)=24h(-n)` still must
not claim that Gauss is newly proved.

## Partial return

Only the checked fibre/counting decomposition, exact finite orbit/stabilizer
facts, or the exact genus/class-number condition remaining after it. Numerical
tables at `11,27,35,51,59,99,123,627` are controls, not a proof of a universal
classification or of the quoted class-number arithmetic.

## Stop conditions

Stop if the count again reduces to `OneSidedGauss` with no new arithmetic, if
the class formula or `Z[sqrt(-2)]` assumptions do not identify the correct
orders/parity/sign factors, if the main ingredient is the old genus criterion
alone, or at the current run budget. Do not add new analytic L-one variants.
