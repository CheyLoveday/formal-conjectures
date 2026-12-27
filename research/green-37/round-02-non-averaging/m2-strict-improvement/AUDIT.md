# Audit notes for the sourced strict-improvement proof

These notes record what was actually checked in `sources/strict.md` (commit `77db719ac21bf1eb4dfcf9634c3c79864dc99934`). They are not a Lean formalization or external referee report.

## Source integrity and status

The local `strict.md`, `gap.md`, `audit.md`, and `gap_check.py` were byte-compared with the files at that commit. The source states that it is author-checked only and has no independent review. The repository PR had zero formal reviews when queried. I therefore call it an unrefereed sourced theorem, not an established peer-reviewed result.

## Section 1: extremal sequences and conditional entropy

The graph exponent is varied before taking extremal sequences. The existence argument uses failure at exponent $h-1/n$ against all slopes of height at most $n$ together, and a fixed witness at every $\gamma>h$ for the reverse logarithmic upper bound. Thus both sides of equation (3) have the stated $o(1)$ errors after powering. No single $\eta=0$ Katz–Tao certificate is assumed.

The conditional entropy inequality follows from joint types, exactly as in the more detailed graph-to-entropy proof in `REPORT.md`; any fixed graph multiplicative constant contributes only $O(1/n)$ after division by word length.

## Section 2: the two cuts

Let $B$ be uniform on a graph, and let $A,C$ be independent uniform lines in the fibers through $P_s(B)$ and $P_v(B)$. Direction uniqueness matters in the recovery steps.

Even with nonuniform projection fibers, averaging over fibers gives
$$H(A,B)=2h-x_s,\quad H(B,C)=2h-x_v,\quad H(A,B,C)=3h-x_s-x_v$$
in normalized logarithmic notation. For example, if $f_x$ is the $P_s$-fiber size and $p_x=f_x/|G|$, then $h-x_s=\mathbb E\log f_x$ and $H(A,B)=x_s+2\mathbb E\log f_x$.

For $Z=P_s(B)+\lambda d(C)$:

* $(B,Z)$ determines $d(C)$, hence $C$ by direction uniqueness;
* $(C,Z)$ determines $P_v(B)=P_v(C)$ and $P_s(B)=Z-\lambda d(C)$, hence $B$;
* the displayed fractional-linear identity expresses $Z$ using $P_t(B)$ and $P_{t'}(C)$.

Thus the first-cut entropy inequality is valid. For $Y=P_u(A)+c\,d(C)$:

* $(A,Y)$ determines $C$, and then $B$ from its intersections with $A$ at $s$ and $C$ at $v$;
* $(P_u(A),Y)$ determines $d(C)$ and therefore $P_v(B)$;
* the second displayed linear identity reduces the upper bound to the first cut.

Substitution gives equation (5) of the source. Since $h>1$, the coefficient of $\rho$ is negative on the right. For $h>\alpha$ the cubic term is positive, impossible; at $h=\alpha$ equality forces $\rho=0$. The remaining marginal entropies equal one by the same inequalities, without setting a separate $\eta$ to zero prematurely.

The deduction $H(D,X)=h+1$ uses $H(D)=h$ (the marginal $C$ is uniform and directions are unique) and conditional independence of $X$ and $D$ given $P_v(B)$. The word “small” in the source means small height, so taking $c=1/\lambda$ is legitimate even when the numerical value of $c$ is large.

## Section 3: popular shifts and ordinary sumsets

The typicality extraction has the correct side sizes: about $M^{h+1}$ retained pairs, about $M$ projection values, and hence about $M^h$ neighbors per retained projection value. Uniformity of $A$ supplies the claimed $M^{h-1}$ line preimages.

For popular shifts, Cauchy–Schwarz gives the displayed lower bound on pairwise fiber intersections. Edge differences remain popular. In the four-walk count:

* a retained neighborhood has size $\gtrsim\delta n$;
* each retained endpoint pair has $\gtrsim\delta^5n^3$ four-walks;
* walks from a fixed start have distinct ordered edge-difference lists;
* for a fixed endpoint difference, the fourth list entry is determined by the first three.

These counts give $|K-K|\le M^{\kappa+o(1)}$ after shrinking, not merely a bounded-degree relation.

In the translation lemma, one may fix a suitable $t_0$ by averaging; the argument does not require every $t_0$ to work. Differences $t-t_0$ are popular and maximality bounds their number. The representation identity
$$\ell-k_0=(\ell-k)+(k-k_0)$$
then controls $|L_i-K|$. Petridis growth converts the resulting $M^{o(1)}$ expansion factor into the claimed $m$-fold sumset bound. The two-projection interpolation identity used for equation (10) was recomputed directly.

## Section 4: conditional fibers and lifting

For $a=2h-2$ and $b=a/h$, the typical set $E$ has size $B_0^a$ and projection caps $B_0^b$, so it is extremal at inner scale $B_0^b$. At the retained parameter, conditional typicality bounds each $E$-fiber by $B_0^{a-1+o(1)}$, while uniformity of the outer graph gives at least $B_0^{h-1+o(1)}$ original lines per outer projection value.

Consequently the projected set $U$ has outer size $B_0^{1+o(1)}$. Taking **all** outer lines above $U$ restores an outer-extremal graph without changing the special sumset bound. Earlier special bounds persist under later restrictions and Cartesian powers.

## Section 5: interpolation and endpoint control

The polynomial $f(z)=\sum_{j=0}^4z^j(a_j+zd_j)$ has degree at most five, so six distinct evaluations determine it. Its top coefficient is $d_4$; direction uniqueness recovers the line $g_4$. Subtracting its contribution and repeating recovers all five lines. Hence $5h\le6(2h-2)$. This contradicts $h=\alpha<12/7$.

This is the decisive non-averaging step: no weighted average of scale exponents occurs. Powers are used only to make information variables typical and to lift fibers.

## Quantitative supplement

The script passed its polynomial, budget, 5,760 cut-identity, and 1,024 interpolation-code checks. Those checks do not formalize the combinatorial argument. The AP transport in `REPORT.md` intentionally uses only the qualitative conclusion $\exists\,\beta<\alpha$, so no error in the numerical $10^{-24000}$ budget could affect that transported statement.

## Remaining mathematical obstruction

The saturation deduction uses the vanishing cubic $h^3-4h+2$ at $h=\alpha$. Below $\alpha$ that term is negative and no longer forces $q=2$ or the conditional exponent $a=2h-2$. Thus the same argument cannot simply be iterated at a general $h$ to drive $h$ to one. A new mechanism must recover saturation without the cubic endpoint identity.

