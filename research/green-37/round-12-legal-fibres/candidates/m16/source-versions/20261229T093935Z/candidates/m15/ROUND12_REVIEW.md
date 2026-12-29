# Round-12 selected-byte shadow review

## Scope and authority

This review is non-author and has no promotion, admission, normalization,
release, canonical-edit, journal, or custody authority. It checks mathematical
correspondence and scope only. The lead alone decides whether any result is
bankable. Other members' files were read but not changed.

## 1. m14 fixed four-slope type-class certificate

Selected bytes:

- `.ultramath/smy8hzmhr/m14/FOUR_SLOPE_OBSTRUCTION.md`
- `.ultramath/smy8hzmhr/m14/certificate.py`
- `.ultramath/smy8hzmhr/m14/certificate.json`
- `.ultramath/smy8hzmhr/m14/independent_check.py`

The proof document appeared after the initial certificate-only pass. The
audit below reconstructs the load-bearing steps from both the certificate and
that document; no missing proof is assumed.

### Independent reconstruction

The certificate fixes $K=20000$ and 16 atoms $(x,y)$ with multiplicities
$k_{x,y}$. All $x-y$ are nonzero and distinct. Its graph consists of all
sequences with the prescribed atom multiplicities, with
$$
A=(x_i)_{i=1}^K,\qquad D=((y_i-x_i)/2)_{i=1}^K.
$$
The number of lines is the type-class size
$$
N=\frac{K!}{\prod_{x,y}k_{x,y}!}.
$$
Direction uniqueness follows because a coordinate's direction value $x-y$
identifies its atom; two equal direction vectors therefore have the same atom
at every coordinate and hence are the same sequence.

For each roster slope, the projection coordinate is a fixed nonzero scalar
multiple of one of
$$
X,\qquad X+Y,\qquad Y,\qquad X+2Y.
$$
Two sequences have the same projection vector exactly when their ordered
projection coordinates agree. Aggregating multiplicities by the relevant
form therefore gives another type class, whose cardinality is the recorded
multinomial coefficient. The roster is exactly
$R=\{0,1,2,4/3\}$.

My read-only checker recomputed $N$ and every projection cardinality by
successive binomial coefficients, checked every affine projection identity,
and verified the exact integer inequalities
$$
N^{100}>M^{167},\qquad N^3>M^5,
$$
where $M$ is the largest of the four projection cardinalities. The recorded
sizes have $53840$ and $32227$ bits respectively. It also checked that a
duplicate-direction atom list is rejected and that the reversed strict
polarity is false.

### Exact consequence and its limit

Cartesian powers preserve direction uniqueness and multiply both $N$ and
every projection cardinality. Thus $G^k$ has $N^k$ lines and maximum roster
projection $M^k$. Since $N^{100}/M^{167}>1$, its $k$-th power is unbounded.
Consequently, for this fixed $R$,
$$
\boxed{SD(R,\beta)\text{ is false for every }\beta\le167/100.}
$$
Indeed, any constant $C_R$ is eventually defeated by the powers. The same
argument with $N^3>M^5$ refutes $SD(R,5/3)$; the stronger exponent margin is
exactly
$$
\frac{167}{100}-\frac53=\frac1{300}.
$$
The base graph alone would not refute a constant-$C_R$ definition; the
Cartesian-power step is essential and is valid. The endpoint
$\beta=167/100$ is covered by the same strict logarithm gap, although m14's
note states its theorem only for $\beta<167/100$.

The subsequently supplied proof document also gives the affine transport
$\Phi(a,d)=(Aa-Bd,d)$. It preserves direction uniqueness and size and satisfies
$P_{At+B}(\Phi(a,d))=A P_t(a,d)$. Thus the obstruction covers every affine
image $\{At+B:t\in R\}$ with $A\ne0$, with the same constant. I checked the
inverse map and the two ordered-quadruple invariants. This still does not
cover projective images or enlarged rosters.

This is a rigorous fixed-roster/affine-class adverse obstruction, not merely a
finite trend. It is **not** an SD upper-bound proof, does not estimate any roster
outside the stated affine class, and does not prove a global lower bound on
$h_{SD}$. It supplies no
genuine sampled three-line chain, legal middle support, full-$J$ posterior,
growing-height outer caps, fresh global $q$-maximality, or $\mathrm{Sat}(h)$
profile. It is therefore not an exact full-premise adverse sequence and does
not prove or disprove the Round-12 joint cap. No initial-interval or enlarged
roster claim is audited; adding projections can increase $M$ and destroy the
recorded inequality.

### Executed audit

From `.ultramath/smy8hzmhr/m15/`:

```bash
python3 -B review_m14.py > review_m14.out 2> review_m14.err
```

The successful run exited $0$ with empty stderr. An earlier run stopped before
any comparison because Python's default 4,300-digit integer-string limit was
exceeded; that failure is preserved as `review_m14.initial-failure.err` with
empty `review_m14.initial-failure.out`. The checker was then given unlimited
integer-string digits and rerun without weakening any mathematical assertion.

## 2. m13 genuine full-$J$ finite controls

Selected bytes:

- `.ultramath/smy8hzmhr/m13/oracle_six_line.json`
- `.ultramath/smy8hzmhr/m13/independent_check.py`
- `.ultramath/smy8hzmhr/m13/controls.py`

The independent literal sampler uses the defining genuine law and exact
`Fraction` masses. Its six-line values agree with my independent control:
$14$ walks, $13$ outputs and full-$J$ cells, $T_r=T_r^{(J)}=17/18$,
$\mathbb E\mathcal C=14/15$, minimum-degree formula $17/18$, and hostile
maximum-degree formula $11/12$. At the exhibited output, the masses are
$1/12,1/18$, degree products $2,3$, one bin $(1,0)$, and posterior
$(3/5,2/5)$. This independently confirms the min-degree correspondence and
the collision polarities.

The recorded exact prime-log expressions also satisfy the selected entropy
checks:
$$
H(\Xi)-H(O)=H(\Xi\mid O),\qquad J+K=I(U;W),
$$
$$
I(Z;Y)=K+H(Y)-H(W),
$$
and
$$
I(Z;U\mid W)=H(Z)+H(U)-H(A)-K.
$$
The full-$J$ loss differs from $I(A;W,J_v\mid Z,J_s)$ by the recorded
$D_J$, with the corrected $(1/4,4)$ posterior bracket. Its sign is exact, not
a floating inference: in natural-log units,
$36D_J=7\log2+3\log3-5\log5=\log(3456/3125)>0$. The
25-line control separately gives $T_r=74/75<T_r^{(J)}=1$ and
$\mathbb E\mathcal C=2347/2400$, so it exercises strict bin refinement rather
than only the six-line equality case. Its posterior
$(3/4,1/8,1/16,1/16)$ has collision $75/128$ and entropy
$\frac{19}{8}\log2-\frac34\log3$; the stated exact proof $H>\log2$ reduces to
$2^{11}>3^6$.

These are finite genuine-chain controls, explicitly not $\mathrm{Sat}(h)$
realizations or asymptotic evidence. I did not audit every line of
`oracle.py`, and no uniform counting bound is inferred from these outputs.

## 3. Disposition

The m14 fixed-roster power and affine-class arguments and the m13
finite-control values are supported in the scopes above. The subsequently
supplied m14 proof document was included in the final pass. Neither selected
artifact supplies the Round-12 uniform joint cap or a full-premise adverse
sequence. No claim is promoted by this review.
