# Scoped residual: an entropic two-base old-cap probability law

## Outcome

This is a **bounded adverse theorem, not Green-37 closure and not a
full-premise counterexample**.  The main new point is that the corrected
old-cap interface is not merely a polymatroid or a finite list of passed
non-Shannon checks.  It has an explicit linear probability realization, now
including two distinct bases, all displayed recoveries and cross-$q$ caps,
and an exact abstract sampled-chain posterior.  Consequently no arbitrary
Shannon or non-Shannon information inequality can deduce the required $1/30$
improvement from that interface alone.

The first missing input is therefore genuinely geometric/global: algebraic
direction-unique legal support, moving-height availability, and fresh global
moving-$q$ maximality must exclude this law and force the uniform joint cap.
Those premises are not modeled here.

## 1. Exact theorem at $h=5/3$

There is a probability law on $2^{18}$ equally likely latent assignments,
with variables
$$A,U,V,D,X,Z,T,Y,W,S,E$$
obtained as linear images over $\mathbb F_2$, having all of the following
properties.  Entropies below are in bits; the campaign normalization is
$6$ bits per unit.

1. **Scalar saturation and chain entropies.**
   $$H(A)=H(D)=H(U,V)=H(Y)=10,$$
   $$H(U)=H(V)=H(X)=H(Z)=H(T)=6,$$
   $$H(A,D)=18,\quad H(U,D)=14,\quad H(X,D)=H(X,Y)=16,
   \quad H(X,V)=12.$$
   Thus $h=5/3$, $y=h$, $x_s=x_u=x_v=1$, the displayed $q=2$ identities,
   $3h-2=3$, and $2h-1=7/3$ hold exactly.
2. **Two distinct old-cap bases.**  For $O_r=(Z,W)$ and $O_t=(T,S)$,
   $$H(O_r)=H(O_t)=15,\qquad I(Z;W)=I(T;S)=0,$$
   $$H(A,D\mid O_r)=H(A,D\mid O_t)=3.$$
   Hence the normalized joint entropy is $5/2$, not $37/15$; the reverse
   exponent is $1/2$, not $8/15$; and $K_r=K_t=0$, not $1/30$.
   The bases are not information-equivalent: $H(Z,T)=10$ and $H(W,S)=14$.
   Their join recovers the full $18$-bit chain.
3. **Every represented recovery.**  Any two of $U,X,Z,T$ recover $A$;
   $D$ recovers $V$; any two of $U,V,E$ recover $B=(U,V)$; any two of
   $X,D,Y$ recover the third; any two of $U,D,W,S$ recover all four;
   any two of $Z,W,Y$ recover the third; any two of $T,S,Y$ recover the
   third; and $(A,Y)$ recovers $D$.  In particular both mandatory maps
   $$(W,Y)\longmapsto Z,\qquad(S,Y)\longmapsto T$$
   are exact.
4. **Conditional independence.**  All $62$ exact Markov rows
   $$I(G;D\mid U)=I(G;D\mid V)=0$$
   hold for every nonempty represented collection $G$ of
   $A,U,X,Z,T$.  Moreover $A\perp D\mid(U,V)$.
5. **Outer, first-cut, and displayed moving-$q$ caps.**  In bits,
   $$H(Z)=H(T)=6,\quad H(W)=H(S)=9,\quad H(E)=4,$$
   $$H(Z,V)=10\le12,\quad H(T,V)=12\le12,$$
   $$H(X,E)=H(Z,E)=H(T,E)=10\le12,$$
   $$H(E,W)=H(E,S)=12\le12.$$
6. **Abstract genuine-chain product law.**  Put $B=(U,V)$ and identify
   $C$ with $D$.  Then $B$ is uniform on $2^{10}$ values, and given $B$,
   the residuals of $A$ and $C$ are independent and uniform on two
   $2^4$-point fibers.
7. **Exact abstract sampled-walk posterior.**  The pair $(A,D)$ is
   bijective to the $2^{18}$ latent walks.  On either output $O_r$ or
   $O_t$, every occurring output has exactly eight equally likely walks.
   Adding $U$ recovers the walk, so their eight $U$ values are distinct.
   Therefore
   $$H(U\mid O_r=o)=H(U\mid O_t=o')=3\ \text{bits},$$
   the same-$U$ posterior collision fraction is $1/8$, and the cross-$U$
   fraction is $7/8$ on every output.

The one-page marginal obtained by deleting $T,S,E$ agrees with **all 256**
subset entropies of the corrected round-09 m3 table.  The enlarged law is
not claimed to reproduce every entry of m4's particular adverse table;
instead, it realizes the complete displayed antecedent list above.  The
latter is the relevant fact for ruling out logical deductions from those
antecedents.

## 2. Construction and proof

The latent variable $L$ is uniform on $\mathbb F_2^{18}$.  A linear image
of rank $r$ has exactly $2^r$ outputs, each with multiplicity $2^{18-r}$,
so its entropy is exactly $r$ bits.  The same statement applied to stacked
linear maps gives every joint entropy.  This also makes uniformity and all
conditional-independence assertions exact finite linear algebra, without
floating-point entropy estimates.

Write $e_i$ for the coordinate functionals and use blocks
$$Q=(e_0,e_1),\ P=(e_2,e_3),\ R=(e_4,e_5),\
J=(e_6,e_7),\ N=(e_8,e_9),$$
$$K=(e_{10},\ldots,e_{13}),\qquad F=(e_{14},\ldots,e_{17}).$$
Addition below means span of the displayed row functionals.  Define
$$A=Q+P+R+J+N,\qquad U=Q+P+J,\qquad Z=Q+R+N,$$
$$X=P+R+(e_6+e_8,e_7+e_9),$$
$$D=Q+K+F,\qquad V=Q+K,$$
and
$$\begin{aligned}
Y=K+(&e_0+e_2,\ e_1+e_4,\ e_{14}+e_3,\\
      &e_{15}+e_5,\ e_{16}+e_6+e_8,\ e_{17}+e_7+e_9).
\end{aligned}$$
The remaining rows are recorded as integer bitmasks in the executable
certificate: $m=\sum_i m_i2^i$ denotes $\sum_{i:m_i=1}e_i$.
$$\begin{aligned}
W={}&[234693,92237,73794,11270,129100,88142,217290,2053,22537],\\
T={}&[23,857,59,908,994,647],\\
S={}&[81990,190595,188419,218115,126984,227524,196747,128136,222273],\\
E={}&[7176,1221,4173,15555].
\end{aligned}$$
Exact pivoting verifies the rank table in Section 1, every recovery, and
$W\subset(U+D)\cap(Z+Y)$ and $S\subset(U+D)\cap(T+Y)$.
These are identities on every latent assignment, not entropy-only closure
rules.

For the chain law, the rank identities
$$H(B)=10,\quad H(A,B)=H(D,B)=14,\quad H(A,D,B)=18$$
give four-bit residual fibers, and
$$I(A;D\mid B)=14+14-18-10=0.$$
Linear-image uniformity makes both residual laws uniform.

For the posterior, $H(O)=15$ and $H(A,D)=18$ give eight walks per output.
The rank identity $H(U,O)=18$ shows that $(U,O)$ determines the walk.
The same eight walks therefore carry distinct $U$ values.  For two
independent walks, fixed-output masses are
$$p_o=2^{-15},\qquad \delta_o=2^{-33},\qquad
\frac{\delta_o}{p_o^2}=\frac18,\qquad
\frac{\Gamma_o}{p_o^2}=\frac78.$$
No inference from **large** Shannon conditional entropy to small collision
probability is used.

If $r\ne u$ is the abstract nonbase qualifier for either represented base,
off-diagonal output collisions also have $D\ne D'$: equality of $D$ and
$Y$ recovers $X$, equality of $X$ and the corresponding $Z$ or $T$
recovers $A$, and the walk is then diagonal.  No extension to $\rho=u$ is
made and $W_u$ is not defined.  No shift is used, so no shift-sign premise
enters.

## 3. Weighted-count and signed-deficit check

The abstract legal posterior has $L=8$ on every output, so
$$\mathbb E\log_2 L=3.$$
At $h=5/3$, the required scale is
$$6R(h)=6\cdot\frac{8}{15}=\frac{16}{5}.$$
The deficit is $1/5$ bit, or $(1/5)/6=1/30$ in campaign normalization.
Likewise the sufficient cross-$U$ threshold would be
$$1-2^{-16/5},$$
whereas the actual fraction is $7/8$; indeed $2^{-16/5}<2^{-3}=1/8$.
These are adverse calculations for this abstract law, not a necessity
claim about the sufficient collision criterion.

## 4. Why this blocks every pure non-Shannon deduction on the interface

Every coordinate is a random variable on one explicitly defined finite
probability space.  Hence every universal information inequality—Shannon,
Zhang--Yeung, MMRV, DFZ, Matúš, Ingleton where applicable, and every
higher-depth conditional-copy inequality—holds for it.  Fresh auxiliary
variables produced by a copy lemma do not change this: the lemma extends
this actual probability law.

Therefore a valid deduction whose only antecedents are the scalar values,
recoveries, Markov laws, and caps in Section 1 cannot prove
$$H(O_r)\le37/15,\qquad w_r\ge8/15,\qquad K_r\ge1/30.$$
A positive argument must add a constraint that is valid on the genuine
Davis graphs but false in this abstract realization.  Adding another named
information inequality without such a constraint cannot close the gap.

## 5. Full premise boundary

| Obligation | Exact status here |
|---|---|
| Outer projection caps | Exact for every represented projection and pair listed in Section 1. |
| Moving-height uniformity | **Absent.** One finite law is constructed; no available smaller-height family or uniform $o(1)$ statement is claimed. |
| Moving $q$-maximality | Only the seven displayed cross-$q$ caps and $H(X,V)=12$ are exact. **No fresh-graph or global supremum transport is modeled.** |
| Conditional independence | Exact abstract product law and all $62$ represented Markov rows. |
| Direction uniqueness | Only the abstract identification $C\leftrightarrow D$ is represented. **No geometric direction-unique graph is constructed.** |
| Every represented recovery | Checked, including $(W,Y)\to Z$ and $(S,Y)\to T$, all $U,D,W,S$ pairs, and all $U,V,E$ pairs. |
| Legal middle-line support | **Absent in the geometric Davis sense.** The abstract $B$-conditioned product support and its posterior are exact. |
| Genuine sampled-walk posterior | Exact for this abstract chain: eight uniform walks and distinct $U$ values per output. Not a posterior on a realized Davis graph. |
| Off-diagonal qualifier | The recovery proof gives $D\ne D'$ off diagonal for either represented nonbase; no $\rho=u$ extension. |
| Full $\mathrm{Sat}(h)$ counterexample | **Not supplied.** Scalar saturation and finite caps do not supply global moving-$q$, moving heights, or legal geometry. |

The first missing global implication is consequently
$$\boxed{
\begin{gathered}
\text{geometric direction-unique legal support}
+\text{moving-height availability}
+\text{fresh global }q\text{-maximality}\\
\Longrightarrow\quad
H(Z_r,W_r)\le h+\frac{2h-2}{h}+o(1)
\end{gathered}}
$$
uniformly on the required available range, or an equivalent direct Shannon
bound.  The new observation used to prove it must fail in the present
abstract law; a cross-$U$/global legal-support transport is one possible
location, but no such implication is proved here.

## 6. Executed checks and preserved failures

Run from this member directory:

```bash
python3 linear_old_cap_realization.py
python3 linear_two_base_realization.py
```

Successful outputs are in `linear_old_cap_realization.out` and
`linear_two_base_realization.out`; stderr is empty.  The first run checks
all $256$ one-page subset entropies, exhausts all $2^{18}$ latent states for
the $U$-fiber and $(A,D)$ controls, and verifies the conditional-product
counts.  The second verifies all two-base scalars, recoveries, caps, $62$
Markov rows, and posterior exponents.  The second also enumerates both
posteriors exhaustively: each has $32{,}768$ outputs, $917{,}504$ unordered
off-diagonal pairs, and every such pair has $U\ne U'$ and $D\ne D'$.
Machine-readable results are in the corresponding `.json` files.

Development and negative-search records are retained separately:

* `nonshannon_search.json`: five million random grouped Zhang--Yeung
  instances, no positive violation; heuristic only.
* `zy_ascent.json`: 20,000 coordinate-ascent starts, no positive violation;
  not an exhaustive proof.
* `copy_lp_singletons.json` and `copy_lp_closed.json`: respectively 1,024
  singleton-copy and $210$ recovery-closed one-copy programs feasible after
  correcting two LP row-construction bugs.  The bugs and the independent
  control that exposed them are documented in `failures.md`.
* `linear_two_base_realization.failed-initial.err`: preserves an initial
  erroneous $D\to(U,V)$ assertion, which was removed rather than waived.
* `failures.md` also records the discarded over-strong $H(Y,E)\le12$ search
  condition; that inequality was not in the checked premise list.

No asymptotic graph computation, global moving-$q$ verification, or Lean
formalization was run or claimed.
