# Round-09 cross-fiber certificate: full-recovery two-page non-Shannon obstruction

## Outcome and exact scope

This is a **bounded multi-fiber entropy certificate**, not a proof of the uniform target and not a full-premise counterexample. At $h=5/3$ it does the following.

1. It reconstructs the actual DFZ copy-lemma inequality from the primary paper and checks the C3c two-page method against that source.
2. It corrects a missing genuine recovery in the inherited round-08 interface, namely $(W_r,Y)\mapsto Z_r$.
3. It gives two genuinely different output fibers on two pages sharing $U=P_s(A)=P_s(B)$, with every pair of page functions conditionally independent given $U$ at the level of the entropy assignment.
4. It satisfies every encoded recovery, scalar, Markov, outer-cap and first-cut premise, the complete Ingleton closure on the two-page recovery lattice, all ten selected original DFZ inequalities, and the full Matúš family. It also replays every one of the $2,822,086$ earlier round-08 checks.
5. Nevertheless, on each page it attains the **old** values
   $$H(Z_r,W_r)=\frac52,\qquad K_r=0,\qquad b_r=\frac56,\qquad w_r=\frac12.$$
   The requested values are respectively $37/15$, $1/30$, $4/5$, and $8/15$. Every residual is exactly $1/30$.

**Realization status:** this is only an exact polymatroid/entropy assignment. It is not a probability law, a graph, a linear-pencil realization, or a genuine sampled-walk posterior. Moving heights, the global moving-$q$ supremum, mixed cross-page scalar forms, legal support and $J$ are outside the encoded model. Thus the result rules out a precisely listed class of entropy deductions; it does not falsify Green 37.

## 1. Primary-source reconstruction and transfer audit

### 1.1 C3c is a method lead, not a positive Green-37 theorem

The actual manuscript used is Lluis Eriksson, *Sharp Shannon and Non-Shannon Barriers at 7/4 for the 4-Slope Katz-Tao Constant and an Exact All-Abelian-Group 185/106 Separation at Five Slopes*, v1, [AIRR record](https://airr.science/papers/ARR-2026-0A6RKD7CYT9H7REA/). The site labels it an unscreened working paper. The downloaded PDF has SHA-256 `70d21515fb381131e38b3499d435a3ae087fec93ed38fa92c83327ba98ac2eea`.

Its Theorem 3.1 proves, for $S=X+Y$, $A=X+2Y$, $D=X-Y$,
$$3H(X,Y)+H(D)\le2H(X)+2H(Y)+2H(S)+H(A),$$
and hence the unrestricted four-slope exponent $7/4$. Its Theorem 4.1 proves the five-slope exponent $185/106=1.745283\ldots$. Neither improves a Green-37 hypothesis $h<\alpha=1.675130\ldots$: the assumed finite-slope inequality at exponent $h$ is already stronger than either unrestricted theorem.

Its Theorems 5.2--5.3 are **obstructions** for within-page readings, not universal inequalities that can be transferred as positive Green-37 premises. The manuscript explicitly leaves mixed cross-page scalar forms open. This is exactly the boundary of the adverse certificate below.

### 1.2 Original DFZ-77 and its fresh conditional-copy law

The primary source is Dougherty--Freiling--Zeger, *Non-Shannon Information Inequalities in Four Random Variables*, [arXiv:1104.3602](https://arxiv.org/abs/1104.3602), Section VIII, entry 77. The downloaded PDF has SHA-256 `0e46a1700e59d99a6dafc6340d87ac85f9709ff91d1d539409f060ba39cd52b3`.

For four arbitrary finite random variables $(\mathcal A,\mathcal B,\mathcal C,\mathcal F)$, entry 77 is
$$4I(\mathcal A;\mathcal B)\le14I(\mathcal A;\mathcal B\mid\mathcal C)+9I(\mathcal A;\mathcal C\mid\mathcal B)+I(\mathcal B;\mathcal C\mid\mathcal A)+4I(\mathcal A;\mathcal B\mid\mathcal F)+4I(\mathcal C;\mathcal F).$$
Equivalently, with
$$J(\mathcal A,\mathcal B;\mathcal C,\mathcal F)=I(\mathcal A;\mathcal B\mid\mathcal C)+I(\mathcal A;\mathcal B\mid\mathcal F)+I(\mathcal C;\mathcal F)-I(\mathcal A;\mathcal B),$$
its residual is
$$4J+10I(\mathcal A;\mathcal B\mid\mathcal C)+9I(\mathcal A;\mathcal C\mid\mathcal B)+I(\mathcal B;\mathcal C\mid\mathcal A)\ge0.$$

The proof uses three **fresh conditional copies**, not a same-base tensor section: copy $(\mathcal A,\mathcal F)$ over $(\mathcal B,\mathcal C)$, then copy $(\mathcal A,R)$ over $(\mathcal B,\mathcal C)$, then copy $\mathcal C$ over $(\mathcal A,\mathcal B,R,T)$. The C3c manuscript expands this to 119 elementary rows. The original DFZ statement and coefficient row were checked directly here; the auxiliary variables are not asserted to be legal Green-37 walks.

There is a small erratum in the C3c PDF Table 3: it displays coefficient $2$ on $I(B;C\mid A)$ for DFZ-8. The original DFZ entry 8 and the C3c Lean file both use coefficient $1$. The controls use the original/Lean value. Increasing that nonnegative CMI coefficient would only weaken the inequality, but it would not be the claimed exact decomposition.

### 1.3 What DFZ-77 says on the Green variables

Take $(\mathcal A,\mathcal B,\mathcal C,\mathcal F)=(W_r,U,X,Y)$. In entropy coordinates its residual is
$$\begin{aligned}
0\le{}&-5H(W_r)-13H(U)-10H(X)+14H(W_rU)+15H(W_rX)+23H(UX)\\
&-24H(W_rUX)+4H(W_rY)+4H(UY)-4H(W_rUY)-4H(XY).
\end{aligned}$$
Under Sat($h$) and the exact recoveries, writing $p=H(X,W_r)$, $q=H(U,Y)$, $t=H(Z_r,W_r)$, and $z_r=H(W_r)$ gives
$$E_{77}=15p+4q+4t-5z_r-37h+15\ge0.$$
The target joint entropy has a **positive** coefficient. Thus this substitution does not give an upper cap on $t$. On the corrected old-cap assignment below, $E_{77}=5/6$, so it does not exclude the old profile either.

## 2. Complete one-page premises and the missing recovery

Use $P_\ell(a,d)=a+\ell d$ and the round-08 coordinates
$$X=P_u(A),\quad D=d(C),\quad Y=X+cD,\quad Z_r=P_r(A),\quad W_r=U+\lambda_rD,$$
where $U=P_s(A)=P_s(B)$ and $V=P_v(B)=P_v(C)$. Direction uniqueness makes $D$ recover $C$ and hence $V$.

The affine identity is
$$Y=\alpha_r Z_r+\beta_rW_r,\qquad \alpha_r=\frac{u-s}{r-s},\qquad \beta_r=\frac{r-u}{r-s}.$$
Since $r\notin\{s,u\}$ and $u\ne s$, both coefficients are nonzero. Consequently **all three** pair recoveries hold:
$$(Z_r,W_r)\mapsto Y,\qquad(Z_r,Y)\mapsto W_r,\qquad(W_r,Y)\mapsto Z_r.$$
The inherited round-08 closure omitted the last one. This matters numerically: its table had $6H(W_r,Y)=13$ but $6H(Z_r,W_r,Y)=15$, contradicting determinacy. Restoring the map changes exactly those two derived values:
$$6H(W_r,Y)=6H(Z_r,W_r,Y)=15,\qquad 6H(V,W_r,Y)=6H(V,Z_r,W_r,Y)=15.$$
No other rank value is changed.

The complete closure used here is generated by:

* $A\mapsto(U,X,Z_r)$ and $D\mapsto V$;
* any two of $U,X,Z_r$ recover $A$;
* all three pair recoveries among $X,D,Y$;
* all three pair recoveries among $U,D,W_r$;
* all three pair recoveries among $Z_r,W_r,Y$;
* $(A,Y)$ recovers $D$, then $C,V,B$ and the full chain by direction uniqueness and the two distinct meeting parameters.

The per-page scalar premises at $h=5/3$ are
$$H(A)=H(D)=H(UV)=H(Y)=\frac53,\qquad H(U)=H(V)=H(X)=H(Z_r)=1,$$
$$H(XV)=2,\qquad H(A,D)=3,\qquad H(W_r)=\frac32,\qquad H(Z_r,V)=\frac53\le2.$$
Thus the fixed outer cap and first-cut cap are saturated, and the encoded pair cap respects $Q_r\le2$. For every nonempty $S\subseteq\{A,U,X,Z_r\}$, the exact genuine-chain Markov properties
$$S\perp D\mid U,\qquad S\perp D\mid V$$
are imposed.

### Exact rank table

All entropies below are the tabulated integer divided by $6$. On every other subset, entropy is defined by taking the recovery closure above.

| Closed subset | $6H$ | Closed subset | $6H$ |
|---|---:|---|---:|
| $\emptyset$ | 0 | $U$ | 6 |
| $V$ | 6 | $UV$ | 10 |
| $VD$ | 10 | $X$ | 6 |
| $VX$ | 12 | $Z_r$ | 6 |
| $VZ_r$ | 10 | $VDZ_r$ | 14 |
| $AUXZ_r$ | 10 | $AUVXZ_r$ | 14 |
| $Y$ | 10 | $UY$ | 15 |
| $VY$ | 12 | $UVY$ | 15 |
| $VDXY$ | 16 | $W_r$ | 9 |
| $VW_r$ | 11 | $UVDW_r$ | 14 |
| $XW_r$ | 14 | $VXW_r$ | 16 |
| $Z_rYW_r$ | 15 | $VZ_rYW_r$ | 15 |
| full set | 18 | | |

## 3. Two distinct fibers: shared-$U$ amalgam, not tensoring

Make two copies of the eight page coordinates, with $U$ identified across the pages. There are therefore $15$ coordinates. Write $h$ for the one-page assignment above and $u=\{U\}$. For page-closed subsets $S,T$, define
$$\boxed{H_*(S,T)=\min\!\left\{h(S)+h(T),\;h(S\cup u)+h(T\cup u)-h(u)\right\}.}$$
For an arbitrary subset, first iterate within-page recoveries and transfer of the shared $U$ to a fixed point, then apply this formula. This is the C3c equation (12) used as an **entropy-assignment construction**, not assumed as a theorem about the genuine Green graph.

The two output observations are
$$O_1=(Z_{r,1},W_{r,1}),\qquad O_2=(Z_{r,2},W_{r,2}).$$
They are not additional same-base clones: $O_1$ does not recover the residual second page. Exactly,
$$H(O_2\mid O_1,U)=2,$$
whereas round-08 same-base clone degeneracy would give conditional section entropy $w_r=1/2$. All $65,536$ pairs of page functions satisfy conditional independence given $U$ in the assignment. The full pages have entropies $3,3,5$ respectively for page 1, page 2, and their join, with $H(U)=1$, consistent with the conditional-copy identity $5=3+3-1$.

This supplies the required two-base/global escape at the entropy-certificate level. It is not independent tensoring, and it is not a claim that a genuine graph chain has been constructed.

## 4. Exact finite coverage and proof of the non-Shannon closure

`controls.py` uses integer arithmetic throughout. The executed `controls.out` records the following.

1. **Source algebra:** the $J$/CMI decompositions expand to all ten original DFZ coefficient rows. The Matúš family used is
   $$M_s=sJ+\frac{s(s+1)}2\bigl(I(A;C\mid B)+I(A;B\mid C)\bigr)+I(B;C\mid A)\ge0,\qquad s\ge1.$$
2. **One page:** $1,024$ monotonicity checks, $1,792$ elemental Shannon-CMI checks, and all $30$ Markov identities pass. All $166,824$ ordered disjoint vector-group Ingleton quadruples are nonnegative.
3. **Two pages:** all $245,760$ monotonicity and $860,160$ elemental Shannon-CMI checks pass. All $65,536$ page-function conditional-independence identities given $U$ pass. As diagnostic redundancy, all $32,760$ ordered singleton quadruples satisfy every listed DFZ and Matúš check.
4. **Recovery lattice:** the fixed-point closure has exactly $353$ closed states. Every one of the $353^2=124,609$ intersections is closed; join is closure of union and meet is intersection. All monotonicity and submodularity matrix checks pass.
5. **Complete Ingleton certificate:** `ingleton_elimination.cpp` applies four exact conservative eliminations: diagonal/zero/common-meet elimination, conditional-MI dominance, order dominance on a minimally violating conditioning variable, and top/exact-join bounds. It returned **zero candidates**. This certifies
   $$J(A,B;C,F)\ge0$$
   on **all** $353^4=15,527,402,881$ ordered closed quadruples. These quadruples were certified by elimination, not individually enumerated.
6. **Consequence:** every encoded vector-group instance of DFZ entries $5,7,8,33,35,56,60,77,107,109$ and every $M_s$, $s\ge1$, is nonnegative, because each is a nonnegative integer combination of $J$ and conditional mutual informations.

Separately, `legacy_replay_corrected.py` is the original round-08 checker with only the missing recovery and the two derived table entries corrected. Its actual run passed all $2,822,086$ earlier monotonicity/CMI/Markov/grouped-ZY/grouped-MMRV/product-copy/conditional-Ingleton checks in $281.249$ seconds; see `legacy_corrected.out`. Thus the new feasibility result does not discard an earlier encoded check.

## 5. Signed exponent budget and exact remaining implication

At $h=5/3$,
$$\frac52-\frac{37}{15}=\frac16-\frac{2}{15}=\frac56-\frac45=\frac{8}{15}-\frac12=\frac1{30}-0=\frac1{30}.$$
The old information-loss allowance is $1/6$, the target allowance is $\Delta(5/3)=2/15$, and the required saving is $1/30$. The certificate uses **zero** of that required saving. DFZ-77 has slack $5/6$ on this profile but no negative coefficient on $H(Z_r,W_r)$, so that slack cannot be signed toward an upper joint cap.

The first remaining global implication is therefore precise:

> Add a genuinely defined mixed cross-page scalar/global graph observation, with exact recovery maps and valid moving-height/global-$q$ or legal-posterior transport, whose entropy closure excludes the corrected profile $K_r=0$, $x_r=1$, $z_r=3/2$ and yields uniformly
> $$K_r\ge x_r+z_r-h-\frac{2h-2}{h}+o(1),$$
> or an equivalent bound on $H(Z_r,W_r)$ or $w_r$.

Within the encoded two-page lattice, no Shannon, Ingleton, listed-DFZ or Matúš deduction supplies this implication. A proof using new information inequalities beyond those listed must still define its variables and recoveries; a probability or graph proof must additionally establish the genuine posterior/legal-support conversion.

### Premise audit

* **Outer caps:** $x_r=1$ and $z_r=3/2$ are imposed and saturated; $H(Z_r,V)=5/3\le2$ is checked.
* **Moving-height uniformity:** not modeled. Only fixed-page, fixed-$r$ exact arithmetic is certified; no uniform $o(1)$ statement is claimed.
* **Moving $q$-maximality:** scalar saturation and the displayed pair cap are imposed, but the global supremum over moving triples is not reconstructed.
* **Conditional independence:** all $30$ per-page genuine-chain Markov identities and all $65,536$ cross-page page-function CI identities given $U$ are imposed and checked.
* **Direction uniqueness and every recovery map:** encoded by the full fixed-point closure in Section 2, including the previously omitted $(W_r,Y)\mapsto Z_r$ and the full-chain recovery from $(A,Y)$.
* **Same-base escape:** two distinct output fibers share only $U$; $H(O_2\mid O_1,U)=2$, not the same-base residual $1/2$. This is not a tensor obstruction.
* **Mixed cross-page scalars:** not defined. This is the exact frontier also singled out by the C3c manuscript.
* **Genuine sampled-walk posterior:** absent. There are no $q_{z,y}(u)$ weights, legal middle-line supports, degree bins $J$, or $\mathbb E\log L_{Z_r,W_r,J}$ computation.
* **Uniform target:** unresolved. No asymptotic, graph, probability-law, or full-premise counterexample claim is made.

## 6. Reproduction

From this member directory:

```bash
bash run_controls.sh > controls.out 2>&1
python3 -B legacy_replay_corrected.py > legacy_corrected.out 2>&1
```

The first command compiles the exact-integer elimination library and runs the core checks (recorded runtime $16.571$ seconds). The second is the long legacy replay (recorded runtime $281.249$ seconds). `controls.out` and `legacy_corrected.out` contain the complete successful outputs and explicit scope warnings.
