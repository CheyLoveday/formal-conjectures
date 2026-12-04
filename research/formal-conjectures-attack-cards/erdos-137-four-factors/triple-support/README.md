# Four factors with three squarefree kernels dividing six

Any powerful product of four consecutive positive integers has at least two
distinct factors that each contain a prime $p\ge5$ to odd exponent. Each
such prime occurs in only one factor and has exponent at least three. This is
an all-height exclusion for the complementary class of starts. It leaves
the other starts and the four-factor conjecture open.

## Reduction and exact classification

The squarefree kernel of a positive integer is the product of the primes
that occur to odd exponent. If three factors have kernels dividing 6,
write those factors in increasing order as $m,m+j,m+k$. The triples of
offsets from the first factor $n$ and their bases $m$ are

| Offsets from $n$ | Base $m$ | $(j,k)$ | Positive starts $n$ |
|---|---:|---|---|
| $(0,1,2)$ | $n$ | $(1,2)$ | $1,2,48$ |
| $(1,2,3)$ | $n+1$ | $(1,2)$ | $1,47$ |
| $(0,1,3)$ | $n$ | $(1,3)$ | $1,3,24$ |
| $(0,2,3)$ | $n$ | $(2,3)$ | $1,6$ |

Their product has squarefree kernel $D\in\{1,2,3,6\}$ and equals
$D w^2$ for some positive integer $w$. Set $x=Dm$ and $y=D^2 w$.
Then $y^2=x(x+jD)(x+kD)$. The three roots are distinct. Thus the
complete integral-point lists on twelve fixed elliptic curves cover
every possible triple.

For the converse, require $D\mid x$, set $m=x/D>0$, and independently
check that all three terms have kernels dividing 6. If $(x,y)$ is a
curve point satisfying these checks, the three terms themselves
certify a triple in the specified class. Indeed their product has
squarefree kernel $D$, since its quotient by $D$ is the rational
square $(y/D^2)^2$. The actual block start is $m$ or $m-1$ as in the
table and must be positive. In particular, $m=1$ is excluded for
offsets $(1,2,3)$.

For each surviving start, one prime has exponent exactly one in the
original four-factor product.

| Start | 1 | 2 | 3 | 6 | 24 | 47 | 48 |
|---|---|---|---|---|---|---|---|
| Rejection prime | 3 | 3 | 5 | 7 | 13 | 47 | 17 |

Consequently, at least two distinct factors of any witness must each
have a prime $p\ge5$ to odd exponent. A prime $p\ge5$ cannot divide
two factors with distinct offsets in $\{0,1,2,3\}$. Powerfulness
forces at least the cube of each of these distinct primes to divide
its respective factor.

## Complete integral-point replay

[replay.py](replay.py) records each complete integral $x$ list in the
original model and each matching line in the [pinned Cremona
catalogue](https://github.com/JohnCremona/ecdata/blob/25cec5ecfec8b9f016eb1631ac633194c2bed39f/intpts/intpts.00000-09999).
Both signs of $y$ give the same base. The pure Python check
reconstructs a square at each reported $x$ and checks offsets, kernels,
all seven starts, and the original rejection primes. It also checks
that zero and a false exponent-one certificate are rejected. With the
catalogue input, it verifies the source hash and each integral model
translation $x=X+r$ before matching the complete lists.

```sh
scratch=$(mktemp -d)
catalog="$scratch/intpts.00000-09999"
curl -fLsS https://raw.githubusercontent.com/JohnCremona/ecdata/25cec5ecfec8b9f016eb1631ac633194c2bed39f/intpts/intpts.00000-09999 -o "$catalog"
python3 replay.py --catalog "$catalog"
sage -python replay.py --catalog "$catalog" --sage
```

The complete lists were computed locally with SageMath 10.9 and
matched the pinned catalogue on all twelve curves. [Retained replay](sage-catalogue-replay.txt) Sage was run with
`proof=True` and `use_database=False` both for the ranks and for the
Mordell–Weil bases. All twelve bases returned `gens_certain() = True`.
Curves 576h2, 192a2 and 288b1 had rank one. The other nine had rank
zero. Sage's integral-point algorithm takes a full Mordell–Weil
basis as input. The catalogue documents using SageMath and Magma
implementations for its integral-point data.
[Sage integral-points documentation](https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html#sage.schemes.elliptic_curves.ell_rational_field.EllipticCurve_rational_field.integral_points) ·
[Catalogue computation and reliability](https://www.lmfdb.org/EllipticCurve/Q/Reliability)

The proof of the reduction is ordinary mathematics. The complete
classification uses computer algebra and catalogue evidence. Lean
verification is outstanding.
