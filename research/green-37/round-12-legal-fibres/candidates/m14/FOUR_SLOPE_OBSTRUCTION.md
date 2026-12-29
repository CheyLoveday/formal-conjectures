# Round-12 m14: exact four-slope SD obstruction

## Outcome and precise scope

Let
\[
R_0=\left\{0,1,2,\frac43\right\},\qquad
M_R(G)=\max_{t\in R}|P_t(G)|,\qquad P_t(a,d)=a+td .
\]
This note proves that **`SD(R,\beta)` is false for every $\beta<167/100$**
for $R=R_0$ and for every affine image
$\{At+B:t\in R_0\}$ with $A,B\in\mathbb Q$ and $A\ne0$. Thus the infimal
exponent $\beta(R)$ satisfies
\[
\beta(R)\ge \frac{167}{100}=1.67>\frac53>\frac32 .
\]
No claim is made at $\beta=167/100$.

This is an exact asymptotic obstruction on direction-unique rational graphs,
not a finite trend and not an entropy-only countermodel. It excludes one
four-slope **SD proof regime**: no roster in this affine class can supply the
Round-12 primary diagnostic certificate $SD(R,\beta)$ with $\beta<5/3$, or the
whole-range certificate with $\beta<3/2$. A different affine class or a
different roster is now a nonredundant obligation for that route.

This is **not** a full-premise $\mathrm{Sat}(h)$ adverse sequence, not a proof
of the joint cap, and not a resolution of Green 37. In particular, outer caps,
moving heights, fresh global $q$-maximality, the genuine sampled three-line
chain, legal middle support, and full-$J$ posterior weights are not established
here. No priority claim is made over the public constructions cited in §9.

## 1. Explicit finite graph

The following 16 triples $(x,y;k)$ are the entire certificate data. All $k$ are
positive and sum to $K=20000$:

```text
(5,4;5), (7,2;240), (7,3;3227), (7,4;171),
(7,5;140), (9,1;4986), (9,2;898), (9,3;4908),
(11,0;265), (11,1;4058), (11,2;334), (13,-1;263),
(13,0;78), (13,1;413), (15,-1;13), (15,0;1).
```

The differences $x-y$ are respectively

```text
1, 5, 4, 3, 2, 8, 7, 6, 11, 10, 9, 14, 13, 12, 16, 15.
```

They are all nonzero and pairwise distinct. This explicitly avoids the
zero-direction ambiguity in the Round-11 62/12 control.

Let $T$ be the type class of sequences $g=(g_1,\ldots,g_K)$ in which the atom
$(x,y)$ occurs exactly $k$ times. Write
\[
X(g)=(x_{g_1},\ldots,x_{g_K})\in\mathbb Q^K,\qquad
Y(g)=(y_{g_1},\ldots,y_{g_K})\in\mathbb Q^K .
\]
Define the rational line graph
\[
G_*=\left\{\left(A(g),D(g)\right):g\in T\right\},\qquad
A(g)=X(g),\qquad D(g)=\frac{Y(g)-X(g)}2 .
\]
The map $g\mapsto(A(g),D(g))$ is injective because $X=A$ and $Y=X+2D$. Hence
\[
N:=|G_*|=|T|=\frac{K!}{\prod_{(x,y;k)}k!}.
\]

### Direction uniqueness

If $D(g)=D(g')$, then at every coordinate $j$,
$x_{g_j}-y_{g_j}=x_{g'_j}-y_{g'_j}$. Since $x-y$ is injective on the 16-atom
support, $g_j=g'_j$ for every $j$, so $g=g'$. Every coordinate difference is
also nonzero. Thus $G_*$ is direction-unique with nonzero directions.

## 2. The four frozen projections

Direct substitution gives, coordinatewise,
\[
\begin{aligned}
P_0(A,D)&=X,\\
P_1(A,D)&=\frac{X+Y}{2},\\
P_2(A,D)&=Y,\\
P_{4/3}(A,D)&=\frac{X+2Y}{3}.
\end{aligned}
\]
The factors $1/2$ and $1/3$ are injective scalings and do not change
cardinality. Therefore the four projection sizes are the type-class sizes for
the respective coordinate forms $X,X+Y,Y,X+2Y$.

For a coordinate form $F$, put
\[
k^F_v=\sum_{(x,y;k):F(x,y)=v}k .
\]
The image of $T$ under $F$ is exactly the type class with counts $k^F_v$.
Indeed, the symmetric group on $K$ coordinates acts transitively on both type
classes and commutes with $F$; the image is a nonempty invariant subset, hence
the whole target type class. Consequently
\[
N_F:=|F(T)|=\frac{K!}{\prod_v k^F_v!}.
\]
This proves the projection formula without enumerating the enormous graph.

## 3. Exact integer certificate

`certificate.py` recomputes every factorial and multinomial coefficient as an
integer. It verifies the roster identities with `Fraction`, validates all
counts and direction differences, and checks
\[
\boxed{N^{100}>N_t^{167}\quad\text{for every }t\in R_0.}
\]
It also checks the weaker primary-threshold form $N^3>N_t^5$. Let
$M=\max_tN_t$. The computation identifies $M=N_{4/3}>1$ and proves
\[
\boxed{N^{100}>M^{167}.}
\]
No floating-point value is used in either accepted inequality.

| quantity | bits | decimal digits | SHA-256 of decimal integer |
|---|---:|---:|---|
| $N$ | 53840 | 16208 | `d0597292efb126293e1ecde991bcfc50ca26c1ba289e75bcfe4383a6be1fa2de` |
| $N_0$ | 32227 | 9702 | `eea4300faa756092b9f554a0c08e1edec0f3778d4fced5178881412c672589bb` |
| $N_1$ | 32219 | 9699 | `ea066450f1e07802a8773220f552c7fb774853cf782d7a4b31e0b57c0817a6e4` |
| $N_2$ | 32209 | 9696 | `5a23213bb2906c1d22edea6ab9890e1a9d50882dc4e1ff601574664744a8089a` |
| $N_{4/3}=M$ | 32227 | 9702 | `4add5dec1aa9fa670abe30f20d4ead7f4a7b0ed02487c9ba4ba6c61becad0624` |

The complete decimal integers and all aggregate counts are in
`certificate.json`; they are not truncated hashes masquerading as the
certificate. Since $M>1$, the boxed inequality gives
$\log N/\log M>167/100$.

## 4. Cartesian powers refute every smaller SD exponent

For $n\ge1$, take the Cartesian power $G_*^n$ in the direct-sum rational
vector space, with $P_t$ acting coordinatewise. Direction uniqueness is
preserved coordinate by coordinate. Moreover
\[
|G_*^n|=N^n,\qquad P_t(G_*^n)=(P_t(G_*))^n,\qquad
M_{R_0}(G_*^n)=M^n .
\]
Thus $N^n$ and $M^n$ obey the same strict $100/167$ inequality for every $n$.

Suppose $SD(R_0,\beta)$ held with some finite constant $C$ and
$\beta<167/100$. Then for every $n$,
\[
N^n\le C\,(M^n)^\beta .
\]
Taking logarithms gives
\[
n(\log N-\beta\log M)\le\log C .
\]
But
\[
\log N-\beta\log M>
\left(\frac{167}{100}-\beta\right)\log M>0,
\]
so the left side is unbounded, a contradiction. Therefore $SD(R_0,\beta)$ is
false for every $\beta<167/100$. Successful exponents are upward closed,
because $M_R(G)\ge1$; hence the infimum $\beta(R_0)$ is at least $167/100$.
This is the asymptotic step; it does not
infer a limit from finitely many numerical trends.

The powers are used only for constant absorption in the frozen SD graph
problem, exactly as in Round 11's accepted 62/12 SD control. They are not
offered as an excluded full-premise product adversary.

## 5. Affine roster class

Let $\phi(t)=At+B$ with $A,B\in\mathbb Q$ and $A\ne0$. For any graph $G$, define
\[
\Phi(G)=\{(Aa-Bd,d):(a,d)\in G\}.
\]
This is a bijection on direction-unique rational graphs, with inverse
$(a',d')\mapsto((a'+Bd')/A,d')$. It preserves direction uniqueness and size,
and
\[
P_{\phi(t)}(Aa-Bd,d)=A(a+td).
\]
Hence every projection cardinality, and therefore $M_R(G)$, is preserved while
the roster changes from $R$ to $\phi(R)$. It follows that
$SD(R,\beta)\iff SD(\phi(R),\beta)$ with the same constant. Section 4 thus
covers the entire affine class stated at the start.

For an ordered quadruple $(r_0,r_1,r_2,r_3)$ to be the image of the ordered
quadruple $(0,1,2,4/3)$, the exact affine invariants are
\[
\frac{r_2-r_0}{r_1-r_0}=2,\qquad
\frac{r_3-r_0}{r_1-r_0}=\frac43 .
\]
Unordered rosters are covered after any permutation. No projective image that
moves the distinguished direction projection is claimed.

## 6. Guards and hostile controls

- **Source identity:** every object is an explicit direction-unique rational
  graph under the frozen $P_t(a,d)=a+td$; no output-only graph substitution is
  used.
- **No entropy shortcut:** the accepted proof uses exact set cardinalities and
  integer inequalities. Shannon entropy, collision entropy, and normalized
  posterior weights play no role.
- **Collision guards:** $T_r^2\le\mathbb E\mathcal C\le T_r$ and
  $T_r\le T_r^{(J)}$ are neither used nor reversed. Exact $K_r=0$ rigidity and
  asymptotic $K_r\to0$ are not invoked.
- **Rational-height/sign control:** all four slope identities, including
  $4/3$, are checked with exact `Fraction` arithmetic. The opposite direction
  sign fails the required $P_2=Y$ identity and is rejected.
- **Direction/count controls:** a planted duplicate direction and a planted bad
  count are both rejected. A six-line toy type class explicitly checks the
  projection-image formula and Cartesian-power multiplicativity.
- **Polarity control:** the accepted inequality is $N^{100}>M^{167}$, not its
  reverse; $M>1$ is checked before taking logarithms.
- **Full-premise boundary:** genuine-walk/posterior and full-$J$ degree-bin
  controls are not applicable to this graph-only SD theorem and were not run.
  This object must not be cited as meeting those Sat(h) premises.

## 7. Resulting obligation

Round 11's generic bound gave only $\beta(R)\ge4/3$ for a four-element roster.
The present certificate raises the threshold to $167/100$ on the exact affine
class of $R_0$. Consequently:

1. a four-slope proof of the primary $h=5/3$ diagnostic cannot use this affine
   class with $\beta<5/3$;
2. any proposed $SD(R_0,\beta)$ upper bound with $\beta<167/100$ has an explicit
   hostile graph-power family refuting it;
3. a successful SD route must identify a different affine class or additional
   slopes and prove its exponent there. This says nothing about other classes.

## 8. Files and executed checks

All paths are in `.ultramath/smy8hzmhr/m14/`:

- `FOUR_SLOPE_OBSTRUCTION.md`: this proof and scope record.
- `certificate.py`: self-contained stdlib construction and hostile controls.
- `certificate.json`: complete atoms, aggregate counts, decimal cardinalities,
  hashes, and exact power checks; SHA-256
  `54435129cedeada27fdc4de4c983d9cabad26ac8e8657c0ea921ea77803f2c97`.
- `independent_check.py`: separate iterative-binomial replay; it does not import
  `certificate.py`.
- `certificate-write.out/.err`, `certificate-verify.out/.err`,
  `certificate-isolated.out/.err`, `independent-check.out/.err`: preserved
  stdout and stderr.

Executed from that directory:

```bash
python3 certificate.py --write
python3 certificate.py --verify
python3 -I certificate.py --verify
python3 -I independent_check.py
```

All four commands exited $0$ with empty stderr. The isolated replay printed
`ALL EXACT FOUR-SLOPE CHECKS PASS`; the independent replay printed
`INDEPENDENT EXACT REPLAY PASS`. These are same-author algorithmic replays,
not independent shadow review, mathematical admission, or release evidence.

A preliminary big-integer replay stopped before evaluating the inequalities
because Python's default 4300-digit integer-to-string limit was exceeded. That
run was not accepted. The final scripts call `sys.set_int_max_str_digits(0)`.
During control hardening, one hostile fixture also replaced the only atom of
difference $5$, so it did not actually create a duplicate and the harness
correctly rejected the fixture. The final fixture uses distinct points $(6,2)$
and $(7,3)$ with the same retained difference $4$. Neither failure reached or
implicated the certificate inequality. All final replays completed
successfully. No Lean build was run, and no Sat(h), legal-chain, or full-$J$
verification is claimed.

## 9. Source lead and independence

The search was prompted by Marius Lemm's type-class method in
[New Counterexamples for Sums-Differences](https://arxiv.org/abs/1404.3745)
and a public
[26-point entropy certificate](https://github.com/teorth/optimizationproblems/pull/70).
The latter contains a zero-difference atom. It was used only as a lead: the
atom was removed, weights were reoptimized, and the final 16-atom integer
certificate above was derived and checked directly. The proof in §§1--5 is
self-contained and does not rely on the public ratio, its floating-point
verifier, or any external theorem.
