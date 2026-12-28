# Fixed-mass diagonal domination below the joint cap

## Outcome

I did **not** prove the uniform joint cap and did **not** construct an exact
full-premise counterexample. The closure attempt did produce a new necessary
structural condition for every below-target genuine chain, with explicit
mass, entropy, collision, and popular-witness constants. It is not the old
sufficient cross-$U$ criterion stated again. In particular, a full-premise
counterexample must have a fixed genuine-output mass of diagonal-dominated
posteriors and a corresponding transversal of popular **legal** walks. The
checked linear old-cap probability law shows that this condition is compatible
with every information inequality; hence the first missing step is genuinely
geometric/global.

At $h=5/3$, the required values remain joint cap $37/15$ versus old $5/2$,
reverse exponent $8/15$ versus old $1/2$, and $K_r\ge 1/30$ versus $K_r=0$.
For the sharpest old profile, the theorem below forces diagonal-dominated
outputs of genuine mass at least $1/31$, posterior collision exponent at
least $31/60$, and a popular-legal-walk transversal of mass at least
$(1/31)M^{-31/60+o(1)}$.

## 1. Exact finite domain and recoveries

Let $G$ be a finite direction-unique graph in a rational vector space and use
$P_\ell(a,d)=a+\ell d$. Sample the genuine walk $\Xi=(A,B,C)$ by choosing $B$
uniformly and then $A,C$ independently and uniformly in its $P_s(B)$- and
$P_v(B)$-fibers. Write

$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),$$
$$X=P_u(A),\quad Y=X+cD,\quad Z_r=P_r(A),$$
$$W_r=U+\lambda_rD,\qquad
\lambda_r=c\frac{r-s}{r-u},\qquad O_r=(Z_r,Y).$$

Here $c\ne0$ and $r\ne s,u$. Direction uniqueness gives $D\leftrightarrow C$.
The following exact recoveries are used or retained in the audit.

* Any two distinct projections among $U,X,Z_r,Z_t$ recover $A$.
* $(A,Y)$ recovers $D$, then $C$, then $B$ from $(U,V)$, hence the whole walk.
* $(U,W_r)\leftrightarrow(U,D)$ recovers $(B,C)$; likewise $(U,O_r)$ and
  $(D,O_r)$ recover the whole walk.
* With
  $$\alpha_r=\frac{u-s}{r-s},\qquad \beta_r=\frac{r-u}{r-s},$$
  one has $X=\alpha_rZ_r+\beta_rU$ and
  $Y=\alpha_rZ_r+\beta_rW_r$. Both coefficients are nonzero. Thus any two of
  $Z_r,W_r,Y$ determine the third, including **$(W_r,Y)\mapsto Z_r$**.
* For a second available $t$, write $T=Z_t$ and $S=W_t$. The same affine law
  gives **$(S,Y)\mapsto T$**. Also $(O_r,O_t)$ recovers the whole walk, and
  $(W_r,W_t)\leftrightarrow(U,D)$ when $\lambda_r\ne\lambda_t$.

At $\rho=u$, $W_u$ is undefined and one must use $O_u=(X,Y)$ directly. On an
off-diagonal output collision at $r$, $U\ne U'$ and $A\ne A'$; the assertion
$D\ne D'$ is used only with the required qualifier $r\ne u$.

For each occurring output $o$, let $p_o=\Pr(O_r=o)$ and let $\pi_o$ be the
**genuine sampled-walk posterior**, supported only on legal walks with
$O_r=o$. Define

$$H_o:=H(U\mid O_r=o),\qquad
\mathcal C_o:=\sum_\xi\pi_o(\xi)^2.$$

Since $(U,O_r)$ recovers the walk,

$$H_o=H(\Xi\mid O_r=o),\qquad
\mathcal C_o=\frac{\delta_o}{p_o^2}=1-\frac{\Gamma_o}{p_o^2},$$

where $\delta_o$ is the full-walk diagonal collision mass and $\Gamma_o$ is
the cross-$U$ collision mass at $o$. No outer-only support, capped entropy
assignment, or alternative posterior is used.

## 2. The finite necessary-domination theorem

**Theorem 1.** Use base-2 logarithms. Put $w=H(U\mid O_r)$ and choose any
$T>w$. Set $\delta=T-w$ and

$$\tau=T-\frac\delta2,\qquad
\mathcal G=\{o:H_o\le\tau\}.$$

Then

$$\boxed{\quad \Pr(O_r\in\mathcal G)\ge\frac{\delta}{2T-\delta}. \quad}$$

Moreover, for every $o\in\mathcal G$,

$$\boxed{\quad \mathcal C_o\ge2^{-\tau},\qquad
\frac{\Gamma_o}{p_o^2}\le1-2^{-\tau},\qquad
\max_\xi\pi_o(\xi)\ge2^{-\tau}. \quad}$$

**Proof.** Entropies are nonnegative, so on the complement of $\mathcal G$
the integrand exceeds $\tau$. Consequently

$$w\ge(1-\Pr(\mathcal G))\tau.$$

Substitution of $\delta=T-w$ and $\tau=T-\delta/2$ gives the displayed mass
bound. Conditional Rényi-2 entropy is at most conditional Shannon entropy,
so $-\log_2\mathcal C_o\le H_o$. On $\mathcal G$ this gives
$\mathcal C_o\ge2^{-H_o}\ge2^{-\tau}$. The collision decomposition converts
this to the stated upper bound for the cross-$U$ fraction. Finally collision
probability is at most the largest posterior atom. $\square$

The theorem is displayed in base 2 only for convenience; after multiplying
all entropies by one common factor it holds in any common logarithm base.

### Popular legal-walk transversal

For each $o\in\mathcal G$, choose a genuine legal walk $\xi_o$ attaining
$\max_\xi\pi_o(\xi)$. Different outputs choose different walks. The selected
set is therefore an $O_r$-transversal, and its genuine walk mass is

$$\sum_{o\in\mathcal G}p_o\max_\xi\pi_o(\xi)
\ge2^{-\tau}\Pr(\mathcal G)
\ge\frac{\delta}{2T-\delta}2^{-\tau}.$$

Every selected walk includes its legal middle line; this is not a statement
about outer $A$-membership alone.

### Sharpness of the mass calculation

Without additional chain constraints, the mass factor cannot be improved.
Take good outputs of conditional entropy zero and all other outputs of
conditional entropy exactly $\tau$. Choosing the good mass to be
$\delta/(2T-\delta)$ gives $w=T-\delta$ and equality in the proof. This is
only an entropy sharpness observation, not a graph realization.

## 3. Asymptotic consequence under Sat($h$)

Normalize by $\log M$ and write

$$w_r=\frac{H(U\mid O_r)}{\log M},\qquad
R(h)=\frac{2(h-1)^2}{h}.$$

Under Sat($h$), exact recovery gives

$$\frac{H(O_r)}{\log M}=3h-2-w_r+o(1).$$

Therefore a fixed joint-cap violation by $\varepsilon>0$ is equivalent to
$w_r\le R(h)-\varepsilon+o(1)$. Apply Theorem 1 with $T=R(h)\log M$. After
absorbing the vanishing errors, there is a genuine-output set of mass at
least

$$\frac{\varepsilon}{2R(h)-\varepsilon}-o(1)$$

on which

$$H_o\le(R(h)-\varepsilon/2+o(1))\log M,$$
$$\mathcal C_o\ge M^{-R(h)+\varepsilon/2+o(1)},$$
$$\frac{\Gamma_o}{p_o^2}\le1-M^{-R(h)+\varepsilon/2+o(1)},$$

and some genuine legal posterior atom has at least that collision scale.
The corresponding $O_r$-transversal has genuine walk mass at least

$$\left(\frac{\varepsilon}{2R(h)-\varepsilon}-o(1)\right)
M^{-R(h)+\varepsilon/2+o(1)}.$$

At the sharpest old profile at $h=5/3$,

$$R=\frac8{15},\qquad w_r=\frac12,\qquad
\varepsilon=\frac1{30},$$

so

$$\frac{\varepsilon}{2R-\varepsilon}=\frac1{31},\qquad
R-\frac\varepsilon2=\frac{31}{60}.$$

This is a **necessary** property of a counterexample. It uses small Shannon
conditional entropy to force large collision probability. It does not make
the false converse inference that large Shannon conditional entropy implies
small collision probability.

### Same-$J$ version

Let $J$ be the established dyadic endpoint-degree bin pair and apply Theorem
1 to $\widetilde O_r=(O_r,J)$. Since $J$ is a function of the walk,

$$H(\Xi\mid O_r,J)=H(\Xi\mid O_r)-H(J\mid O_r),$$

and $H(J)=o(\log M)$. Hence the same fixed-mass conclusion holds, with only
$o(1)$ changes, for the genuine $(O_r,J)$-posterior. The popular witnesses
can consequently be selected inside the observed same-$J$ legal stratum.
This preserves the legal support used in
$\mathbb E\log L_{Z_r,W_r,J}$; the established dyadic sandwich also means a
fixed deficit in that weighted target gives the same reverse-entropy premise.
No new degree-regularity assertion is made.

## 4. Two checked adverse realizations

### 4.1 Genuine finite graph and all output fibers

`work/necessary_diagonal_control.py` independently loads the checked round-09
46,656-walk graph law and evaluates the theorem directly on every output
fiber at both nontrivial bases. It checks support, exact output masses,
recoveries, the $U$-posterior collision identity, the entropy/mass bound,
popular atoms, and transversal mass. All $33,696$ outputs at $r$ and all
$41,472$ outputs at $t$ passed. The complete same-$Y$ replay also covered
$219,816$ ordered pairs. Standard error is empty.

This is a genuine finite legal-chain control, not an asymptotic Sat($h$)
realization. Its one dyadic bin also means the same-$J$ specialization is
unchanged there.

### 4.2 Explicit linear old-cap probability law

The directory also contains a copy of member m4's explicit
$\mathbb F_2^{18}$ row-space construction, used with attribution. I
independently replayed all $2^8=256$ subset entropies against the corrected
old-cap table and all $2^{18}$ latent assignments. It has

$$H(A,D)=18\text{ bits},\quad H(Z,W)=15\text{ bits},\quad
H(U\mid Z,W)=3\text{ bits},\quad K=0.$$

Because $(U,Z,W)$ has full rank $18$, every output has a uniform three-bit
reverse posterior. Hence every output has collision and maximum atom exactly
$1/8$. In campaign normalization this is $w=1/2$, $R=8/15$, and the required
threshold is $31/10$ bits. The actual diagonal-dominated mass is $1$, greater
than the required $1/31$, and $1/8\ge2^{-31/10}$.

This law is entropic, so **every** information inequality holds on the old
profile. It is nevertheless only an abstract linear probability law: it does
not supply a direction-unique geometric pencil, growing heights, global
moving-$q$ supremum, or legal middle-line support. It is not a full-premise
counterexample. Its role is to prove that the necessary diagonal condition
cannot be excluded by another scalar, Shannon, non-Shannon, or copy-lemma
inequality alone.

## 5. Closure attempt and the exact obstruction

The positive attempt went through the following steps.

1. **Conditional graph extremality has the opposite polarity.** Writing
   $a=2h-2$ and $b_r=H(Z_r\mid Y)$, recovery gives $a=b_r+w_r$ and the target
   is $b_r\le a/h$. The conditional graph inequality supplies only
   $\max_r b_r\ge a/h$ on a witness roster, while the old second cut gives
   $$b_r\le1+\frac1{h-1}-h=\frac ah-\frac{h^3-4h+2}{h(h-1)}.$$
   Thus it cannot be quoted as the requested upper bound.
2. **Moving-$q$ scalar caps do not add a signed term.** At $q=2$,
   $Q_r=H(Z_r,V)\le2$ is scalarly vacuous. The exact double-Markov identities
   include
   $$I(Z_r;U)=x_r+1-h,\qquad I(Z_r;U\mid W_r)=H(Z_r,W_r)-h,$$
   with $o(1)$ errors under Sat($h$), and reduce again to the same residual
   rather than proving $K_r>0$.
3. **The meeting partition does not contradict heavy diagonal posteriors.**
   The same-$Y$ events are disjoint, but their unweighted masses do not
   control the output-conditioned ratios $\delta_o/p_o^2$. Theorem 1 shows
   exactly what must be contradicted: fixed-mass diagonal domination with an
   explicit entropy/collision scale. No implication from outer caps,
   moving-height uniformity, or moving-$q$ maximality to that contradiction
   was found.
4. **Adversary restriction control failed.** The checked nonlinear 1024-line
   graph and two random full-exponent subgraphs were evaluated with their
   genuine chain weights. None approached simultaneous saturation: the full
   graph's best scalar score had $q\approx1.90518$ and
   $y\approx1.88118>h=5/3$; the two tested subgraphs also had $q<2$ and
   $y>h$. This floating-point exploratory control is preserved as
   `work/restrict_search_1.out` and is not evidence against other sequences.

The **first missing global implication** can now be stated more narrowly than
the old sufficient cross-$U$ criterion:

> For every fixed $\varepsilon>0$, uniformly for every required available
> $r$, use the outer caps, moving-height uniformity, moving-$q$ maximality,
> and legal global chain geometry to rule out diagonal-dominated output
> reservoirs of genuine mass $\varepsilon/(2R-\varepsilon)+o(1)$ with
> $H_o\le(R-\varepsilon/2+o(1))\log M$ and
> $\mathcal C_o\ge M^{-R+\varepsilon/2+o(1)}$;
> or construct a full-premise sequence having exactly such reservoirs.

Ruling them out contradicts Theorem 1 and proves the joint cap with the
stated signed margin. Realizing them is a necessary starting point for an
exact counterexample, but is not by itself sufficient to construct one.

## 6. Full premise audit

| Obligation | Status in this residual |
|---|---|
| Outer projection caps | Not strengthened or silently reused. They enter the comparison with the old cap and remain an input to the missing global implication. |
| Moving-height uniformity | Theorem 1 is exact for each fixed $r\ne s,u$. The asymptotic corollary preserves a fixed $\varepsilon$ and uniform $o(1)$ if the assumed violation is uniform. No worst-slope selection is used to claim closure. |
| Moving $q$-maximality | Only Sat($h$)'s scalar values are used to identify $R(h)$. No fresh-chain $q$ value is assumed; maximality remains an unused global premise in the missing implication. |
| Conditional independence | No independence is transferred after conditioning on $O_r$ or $Y$. The proof uses only recovery, nonnegative entropy, and $H_2\le H$. The genuine $A\perp D\mid U,V$ laws remain part of the chain domain. |
| Direction uniqueness | Used for $D\leftrightarrow C$ and the legal recoveries. Off-diagonal $D\ne D'$ is asserted only for $r\ne u$. |
| Every recovery map | Section 1 includes $(W_r,Y)\mapsto Z_r$, $(S,Y)\mapsto T$, all pair maps among $Z,W,Y$, full-walk recovery from $(A,Y)$, $(U,O)$, and $(D,O)$, and two-page recovery. |
| Legal support and genuine posterior | The theorem is stated directly on the genuine walk posterior. Popular witnesses include the legal middle line. The same-$J$ version is included; no outer-only support substitute is used. |
| Shift convention | No shift is needed. For reference, under $P_\ell=a+\ell d$, the fixed-$P_r$ shift has $P_\ell(A_t)=P_\ell(A)+(r-\ell)t/(r-s)$ and $d(A_t)=d(A)-t/(r-s)$. |
| Collision polarity | Small conditional Shannon entropy forces large posterior collision. No inference from large Shannon entropy to small collision is made, and no unweighted collision budget is substituted for output weights. |
| Full-premise realization | Not supplied. The finite graph is only a genuine-law control; the linear old-cap law is abstract and lacks geometry/global premises. |

## 7. Executed checks

From this member directory:

```bash
python3 -u work/necessary_diagonal_control.py \
  > work/necessary_diagonal_control.out \
  2> work/necessary_diagonal_control.err
python3 work/linear_old_cap_diagonal_control.py \
  > work/linear_old_cap_diagonal_control.out \
  2> work/linear_old_cap_diagonal_control.err
python3 work/restrict_search.py 1 2 \
  > work/restrict_search_1.out 2> work/restrict_search_1.err
```

All three exited zero. The first two end with their stated pass lines and
have empty stderr. The linear control first reruns the complete copied
row-space certificate. The third is an exploratory floating-point search,
not an exact certificate. `work/necessary_diagonal_control.out`,
`work/linear_old_cap_diagonal_control.out`, and
`work/restrict_search_1.out` preserve the actual outputs.

No repository-wide test suite, asymptotic graph computation, or Lean build
was run. No canonical or campaign file was edited.
