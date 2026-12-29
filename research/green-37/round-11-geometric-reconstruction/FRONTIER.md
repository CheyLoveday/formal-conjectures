# Round 11 — mathematical frontier

## Status

Green 37 is **open**. Round 11 did not prove the uniform joint cap and did not
construct an exact full-premise counterexample. The canonical declaration
`Green37.green_37_lower_bound` is unchanged and still contains `sorry`.

The local target on the original direction-unique rational graph and genuine
sampled chain is
$$H(Z_r,W_r)/\log M\le h+\frac{2h-2}{h}+o(1),$$
uniformly on Davis's available smaller-height roster under all
$\mathrm{Sat}(h)$ premises. At $h=5/3$ the target is $37/15$, the old cap is
$5/2$, the required reverse exponent is $8/15$ against the old $1/2$, and the
combined slack is $1/30$. A local cap would still require Davis and
Green–Ruzsa transport and fixed-$k$ lower exponents tending to $1$.

## What changed in Round 11

The accepted work narrows the admissible geometry and makes the remaining
counting obligation exact:

1. The legal output posterior is completely reconstructed through the middle
   line. With $N=|G|$ and genuine walk mass
   $w_\xi=1/(N\deg_s(B_\xi)\deg_v(B_\xi))$,
   $$T_r=\sum_o\max_{\xi\in o}w_\xi
   =\frac1N\sum_o\frac1{\min_{\xi\in o}(\deg_s(B_\xi)\deg_v(B_\xi))}.$$
   Splitting by the dyadic label $J$ gives $T_r\le T_r^{(J)}$, not the reverse.
   The useful entropy target is weaker than this max-atom bound.
2. The exact dyadic sandwich reduces the target to
   $$\mathbb E\log L_{O_r,J}\ge R(h)\log M+o(\log M),
   \qquad R(h)=\frac{2(h-1)^2}{h}.$$
   A still stronger minimum-stratum sufficient obligation (MB) is stated in
   `candidates/m2/artifacts/THEOREM.md` Section 9.
3. Exact $K_r=0$ independence is equivalent to pencil balance through the
   incidence matrix $\mathcal N_r$, and the full-$J$ legal fibre loss splits
   into direction-membership, legal-middle and middle-degree-bin losses.
   This supplies no quantitative $K_r\to0$ stability theorem.
4. The exact residual can be written
   $$\Omega=w-R+o(1)
   =(1-x)+(z_0-z)+K-\delta+o(1)
   =(1-x)+\Delta-J+o(1)
   =1+\frac ah-z-L+o(1).$$
   The abstract old-cap law attains $\Omega=-1/30$, so entropy algebra alone
   cannot supply the missing gain.
5. Several formerly available adversary classes are now excluded:
   bounded-degree finite-field algebraic families; affine-linear
   diagonalizable parameterizations above $h=3/2$; bounded-defect and bounded-
   factor full-product geometries; rational lifts inside the Round-10 m2
   locus; and products covered by the exact bounded-exceptional-factor lemma.
6. The transport route is exact about its size requirement: a finite $R$ at
   exponent $1$ is impossible; $SD(R,\beta)$ needs a sequence
   $\beta_j\downarrow1$ for Green 37; and $|R|=m\ge2$ forces
   $\beta\ge m/(m-1)$. Thus $\beta<3/2$ needs at least four slopes and
   $\beta_j\downarrow1$ needs $|R_j|\to\infty$.

These are exclusions, identities and sharp reconstructions, not a positive
uniform entropy gain.

## First remaining obligations

Any one of the following would be a genuine next advance; none was achieved.

### A. Prove the geometric fibre bound

On the exact source, prove uniformly
$$\mathbb E\log L_{O_r,J}\ge R(h)\log M+o(\log M),$$
or the stronger minimum-bin form (MB). The proof must use moving heights,
outer caps and fresh global $q$-maximality. A bound on $T_r$,
$T_r^{(J)}$ or $\mathbb E\mathcal C_{O_r}$ would suffice but is strictly
stronger than necessary.

### B. Construct the adverse sequence

Construct a non-algebraic rational growing-height extremal sequence satisfying
all of $\mathrm{Sat(h)}$ and the rigid old-cap profile. At $h=5/3$, a fixed
violation forces, up to $o(1)$,
$$q>2-\frac1{75},\quad x_v>\frac{44}{45},\quad x_r>\frac{29}{30},
\quad z_r>\frac{22}{15},\quad K_r<\frac1{30}.$$
It must also have divergent normalized total projection defect
$\mathcal B(G_n)/\log|G_n|\to\infty$. Finite-field, three-slope, bounded-product
and m2-locus examples do not meet these premises.

### C. Improve the finite-slope SD route

Produce a finite roster $R$ with $|R|\ge4$ and $\beta<3/2$, or $\beta<5/3$
for the primary $h=5/3$ diagnostic, and then a sequence $\beta_j\downarrow1$
with growing rosters. The exact 62-line/12-projection rational three-slope
example reaches only $\log62/\log12=1.660881057804\ldots$, still below $5/3$
by $0.005785608862\ldots$, and fails every tested outside cap.

## Imported and unverified layers

- Davis's value $\beta_D=\alpha-10^{-24000}$ is an imported paper-level
  statement, not re-proved in this round. The remaining SD gap to $5/3$ is
  approximately $0.00846420389998$.
- No Lean build, canonical statement edit, SnakeMath journal write,
  normalization, dry-run, application, admission, release or owner acceptance
  occurred.
- m14's $q,x_1,y$ limits on its balanced rational box are undetermined.
  Finite values are not a $\mathrm{Sat}(3/2)$ realization or a refutation of
  one.
