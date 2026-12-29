# m5 (Flash 5, exact slack/boundary) — report

Direction d3. Directory `.ultramath/smy7zdvbv/m5/`.

## Outcome

No uniform cap proof, no full-premise adverse sequence, no Green-37 closure. Two bounded exact
results plus executable controls:

1. **Exact entropy/conditional-independence identities and a first-cut stability theorem.**
   On every finite direction-unique graph and genuine sampled chain (no Sat assumption) we prove
   exactly, in addition to the m9/d14 ledger,
   \[
    I(X;D)=H(X)+H(V)-H(X,V),\qquad I(X;Y)-I(X;D)=H(Y)-H(D),
   \]
   i.e. normalized $I(X;D)/\log M=x_u+x_v-q$ and
   $I(X;Y)/\log M=x_u+x_v-q+y-h$. Under Davis's first cut with general $q=2-\rho$ and
   $x_v=1-\alpha_v$, the exact finite slack identity
   $T(h)-H(Z_r,W_r)/\log M=(1-x_r)+(z_0-z_r)+K_r-\delta(h)$ gives
   \[
    T(h)-\frac{H(Z_r,W_r)}{\log M}\ge -\delta(h)+\frac{h\rho+\alpha_v}{h-1}+o(1).
   \]
   Thus the target cap holds on the precisely covered regime
   $h(2-q)+(1-x_v)\ge\delta(h)(h-1)+o(1)$; at $h=5/3$ this is
   $q\le 2-1/75+o(1)$ or $x_v\le44/45+o(1)$. Conversely a fixed violation forces
   $q>2-\delta(h)(h-1)/h-o(1)$, $x_v>1-\delta(h)(h-1)-o(1)$; at $h=5/3$:
   $q>2-1/75$, $x_v>44/45$, together with the pointwise $x_r>29/30$, $z_r>22/15$, $K_r<1/30$.
   This is a quantitative stability theorem valid on $h\in(3/2,\alpha)$ (and at $h=5/3$). It does
   **not** supply the missing rate of $q\to2$ along exact Sat sequences; the covered regime is
   disjoint from the limiting Sat locus, so the asymptotic Sat(h) cap remains open.

2. **First-cut linear-interface rank budget (excludes a literal linear adverse regime).**
   For $d\times n$ matrices $U,D$ over a field with $\operatorname{rank}D=d$, and literal scalar
   sums $U+\lambda D$,
   \[
    \sum_{\lambda\in\mathbb F^\times}\big(d-\operatorname{rank}(U+\lambda D)\big)
    \le \dim(\operatorname{row}U\cap\operatorname{row}D)
    =\operatorname{rank}U+d-\operatorname{rank}(U,D).
   \]
   Proof: images $D^*\ker(U+\lambda D)$ lie in the intersection and are eigenspaces of a
   well-defined operator on their span, hence direct-sum. Sharp for every triple
   $0\le\rho\le u\le d$.
   At the Sat(h) rank profile this budget is $(x_s+x_v-h)\log M/\log|\mathbb F|$ (with $x_s=x_v=1$:
   $(2-h)\log M/\log|\mathbb F|$). The first-cut cap $H(U+\lambda D)\le z_0\log M$ is a rank drop
   precisely for $h>\varphi=(1+\sqrt5)/2$. At $h=5/3$ and the Round-10 6-bit scaling
   ($\log M=6k\log|\mathbb F|$), a literal characteristic-$\ne2$ linear lift of the old-cap
   boundary profile can satisfy the first-cut cap at no more than $2k$ distinct reduced scalars.
   The $\mathbb F_2$ two-base law (ranks $6,10,14$, intersection $2$) is at the exact budget and
   has only one nonzero scalar, so it is a characteristic-2 artifact in this sense. This is
   complementary to m1/d16 f18 (single-line projection coranks): here $U$ is outside
   $\operatorname{row}D$ and the budget is the intersection dimension. It does not touch rational
   scalar graphs or nonlinear finite-field chains.

## Executed checks (all exit 0, empty stderr)

- `controls_exact_identities.py` / `.out`: all seven exact identities (residuals $\le3.6\cdot10^{-15}$
  bits on exact distributions) on the 46,656-walk 216-line rational graph, the $p=3$ nonlinear
  finite-field legal chain (19,683 walks), and the abstract $\mathbb F_2^{18}$ two-base law in
  rank bits. On the $p=3$ chain: $h=5/3$, $x_s=x_u=x_v=1$, $q=1.962963$, $y=1.663039$, $x_r=z_r=4/3$,
  $K=0$, $w=1/3$.
- `verify_slack_symbols.py` / `.out`: SymPy verification of $\delta(h)=(4h-2-h^3)/(h(h-1))$,
  $R-w_{\rm old}=\delta$, $h=5/3$ constants ($\delta=1/30$, $\delta(h-1)=1/45$,
  $\delta(h-1)/h=1/75$, $z_0=3/2$, $z_0-\delta=22/15$, $1-\delta=29/30$), and expansion (2.2).
- `controls_rank_budget.py` / `.out`: 500 random exact rank tests over $\mathbb F_{101}$ (0
  violations of the sum-corank bound); sharp $10\times18$ profile example with ranks
  $(6,10,14)$, $\rho=2$, drop scalars $\{1,2\}$ sum coranks $2$.

## First missing implication

For every fixed $\varepsilon>0$ and uniformly over required available $r$, use the global
direction-unique rational geometry, moving rational heights and fresh global $q$-maximality to
exclude the narrowed adverse regime at $h=5/3$:
\[
 q>2-\frac1{75},\quad x_v>\frac{44}{45},\quad x_r>\frac{29}{30},\quad z_r>\frac{22}{15},\quad
 K_r<\frac1{30}
\]
(or prove a rate forcing $q\le2-1/75+o(1)$ / $x_v\le44/45+o(1)$); or construct the exact
full-premise sequence realizing it. Entropy-only, finite-field and literal linear-interface
shortcuts are not substituted for this step; no finite experiment or equivalent restatement is
claimed as a positive geometric gain.

## Files

`THEOREM.md` (full proofs and premise audit), `controls_exact_identities.py/.out/.err`,
`verify_slack_symbols.py/.out/.err`, `controls_rank_budget.py/.out/.err`.
