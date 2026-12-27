# Asymmetric dilution and the below-cubic lifting bottleneck

## Scope and evidence labels

This is a conditional architecture lemma and two local obstructions, **not** a proof of Green 37 and not a claimed improvement of Davis's exponent.

Sourced facts used from `strict.md` are the typical-word lifting interface (12), the prescribed-parameter structure statement (10), the lifting step, and the injective polynomial-evaluation map. As in the below-cubic audit, put

\[
a=2h-2,\qquad b=1+\frac1{h-1}-h,\qquad
\delta=hb-a=-\frac{F(h)}{h-1}>0\quad(1<h<\alpha),
\]
where $F(h)=h^3-4h+2$.

The following is an **added hypothesis**, not a sourced theorem below the cubic:

**(Sat)**: the saturated Section 2 conclusions, and hence the Section 3 structure mechanism, are available at the fixed value $h$ for every extremal sequence to which the source argument applies. In particular, the outer saturated fiber has exponents $(a,b)$ and special $P_u$-projection exponent $1$.

No assertion below proves (Sat). Its purpose is to isolate the second, independent fiber obstruction. Hypotheses (Stab) and (Rate) below are additional and are also left unproved.

## 1. Fixed asymmetric powers do not restore extremality

Normalize both the outer graph $G$ and a typical conditional graph $E$ to the same outer scale $B$. Thus, with all errors included in the displayed exponents,

\[
|G|=B^h,\qquad |E|=B^a,
\]
their ordinary available projections have respective caps $B$ and $B^b$, and their special $P_u$-fibers have respective exponents $h-1$ and $a-1$. The special projection has exponent $1$ in both families. These fiber bounds are after the usual typical-word restrictions.

For nonnegative integers $p,q$, not both zero, form $H_{p,q}=E^p\times G^q$. Put

\[
t=\frac p{p+q},\qquad \beta_t=(1-t)+tb=1-t(1-b),\qquad
\alpha_t=(1-t)h+ta.
\]
At scale $N=B^{(p+q)\beta_t}$, the graph $H_{p,q}$ has projection cap $N$ and size exponent

\[
\frac{\alpha_t}{\beta_t}=h-\frac{t\delta}{\beta_t},
\qquad\text{because}\qquad \alpha_t=h\beta_t-t\delta.
\]
Its size in outer $B$-units is $B^{(p+q)\alpha_t}$ and its special projection has outer exponent $1$. After typicality, its maximum special-fiber exponent is $\alpha_t-1$.

Consequently, for fixed $t>0$ and $\delta>0$, this product is strictly subextremal. It is extremal only at $t=0$ (or at the cubic, where $\delta=0$). More generally, asymmetric products of families with exponents $a_i\le hb_i$ give the mediant

\[
\frac{\sum_i p_i a_i}{\sum_i p_i b_i}
=h-\frac{\sum_i p_i(hb_i-a_i)}{\sum_i p_i b_i}.
\]
Thus unequal powers alone cannot improve the largest inner exponent ratio. A full-exponent restriction preserves this calculation; a restriction that improves it is already a new selection theorem.

If $t_n\downarrow0$, on the other hand, $H_{p_n,q_n}$ is an extremal sequence: its deficit $t_n\delta/\beta_{t_n}$ tends to zero. This is the only way in which dilution changes the qualitative extremality premise.

## 2. Exact output and interpolation margin

Define

\[
\Gamma=h(1-b)=h-a-\delta=(2-h)-\delta
       =\frac{h(h^2-h-1)}{h-1}.
\]
If the diluted product could be used in the source structure theorem, its output exponent in outer $B$-units would be

\[
h\beta_t=h-t\Gamma.
\]
This displays both sides of the tradeoff: the inner deficit is $t\delta/\beta_t$, while the possible output gain is $t\Gamma$.

To state a precise fixed-$t$ conditional lemma, use the following **added quantitative hypothesis**.

**(Stab)**: for the diluted products above, at prescribed $u$ and each fixed arity $k$, there are a common-height subsequence and Cartesian powers giving a full-exponent subgraph with a $k$-term prescribed-coefficient projection-sum bound. Measure the total retention loss after the subsequent $k+1$ lifting rounds by $\eta_{k,t}$ and the additive output-exponent loss by $\varepsilon_{k,t}$. These losses include all typicality, selection, interpolation-round and $o(1)$ costs. The parameters and coefficients remain available in the same smaller-height range.

Under (Stab), the source's special-fiber estimate gives the following. Starting with the full product size exponent $\alpha_t$, a retention loss $\eta$ leaves at least special-projection exponent $1-\eta$, because the maximum special-fiber exponent is $\alpha_t-1$. Lifting over all outer lines therefore restores graph exponent $h-\eta$, rather than merely $\alpha_t-\eta$.

After the $k+1$ rounds, rename the losses as $\eta_{k,t},\varepsilon_{k,t}$. The graph has exponent $h-\eta_{k,t}$ and each of the $k+1$ output sumsets has exponent at most $h-t\Gamma+\varepsilon_{k,t}$. The map on $k$ independent lines given by evaluation at $k+1$ distinct parameters is injective, by exactly the source's leading-coefficient recursion. Hence

\[
k(h-\eta_{k,t})
 \le (k+1)(h-t\Gamma+\varepsilon_{k,t}).
\]
The exact obstruction margin is therefore

\[
\boxed{M_{k,t}=(k+1)t\Gamma-h-k\eta_{k,t}
                              -(k+1)\varepsilon_{k,t}.}
\]
A positive $M_{k,t}$, with all previous output bounds retained and all height requirements satisfied, gives the required contradiction. With zero losses this reduces to $t\Gamma>h/(k+1)$; at $t=1$ this is the familiar condition $b<k/(k+1)$. This formula is a conditional lemma, not a proof of (Stab).

There is a stronger reserved-zero version. Use nodes $0,t_1,\ldots,t_k$. At zero the evaluation is just the intercept $a_0$, so its output has ordinary projection exponent at most $1$ and requires no generic structure lift. The same downward coefficient recovery gives

\[
k(h-\eta_{k,t})\le 1+k(h-t\Gamma+\varepsilon_{k,t}),
\qquad
\boxed{M^0_{k,t}=kt\Gamma-1-k\eta_{k,t}-k\varepsilon_{k,t}.}
\]
This reserved-zero margin is better in the small-dilution regime, where the generic output exponent is greater than $1$. The controls verify both rearrangements. (The general reserved-zero interpolation identity was also independently derived in direction d5; it is checked here rather than used as an unexamined premise.)

### Diagonal form, with the rate made explicit

**(Rate)**: there are $t_n\downarrow0$ and integers $k_n\to\infty$ such that

\[
k_nt_n\to\infty,\qquad
\eta_{k_n,t_n}+\varepsilon_{k_n,t_n}=o(t_n),
\]
and the same subsequences and powers satisfy all available-parameter conditions. A sufficient height condition for coefficients of height at most $H_n^{O(k_n)}$ is

\[
k_n\log H_n=o(\log T'_n),
\]
with the logarithmic size of the exceptional translate set also $o(\log T'_n)$.

If $\Gamma>0$ and (Sat)--(Rate) hold, then, already in the reserved-zero version,

\[
M^0_{k_n,t_n}=k_nt_n\Gamma-1+o(k_nt_n)\to+\infty,
\]
which is a contradiction. Thus the precise non-algebraic bridge for this dilution route is **structure loss $o(t)$ on the same diluted subsequence**, together with the displayed height control. A qualitative $o(1)$ statement for every fixed arity does not by itself imply (Rate); no such diagonal implication is claimed here. As a **scalar** countermodel to that formal inference, take $\eta_{k,t}=t^{1/k}$ and $\varepsilon_{k,t}=0$: for every fixed $k$ the loss tends to zero with $t$, but for every $k\ge1$ it is not $o(t)$. This is an error-model control, not a graph realization.

Finally,

\[
\Gamma>0\iff b<1\iff h(h-1)>1
\iff h>\varphi:=\frac{1+\sqrt5}{2}.
\]
Therefore even a proof of (Rate) would address only $h>\varphi$. The endpoint $h=\varphi$ has $\Gamma=0$ and needs a separate argument. Nothing here proves the required rate or a stronger finite exponent.

## 3. Linear stability model for the $h$-calibrated output

This section is a **scalar model**, not a new structure theorem. Suppose, in addition to the framework above, that for small fixed $t$ the losses have the form

\[
\eta_{k,t}\approx L_r\frac{t\delta}{\beta_t},
\qquad
\varepsilon_{k,t}\approx L_s\frac{t\delta}{\beta_t},
\]
with nonnegative constants $L_r,L_s$ independent of $k$, and with lower-order terms satisfying the same height uniformity. Then, for large $k$, a positive coefficient of $kt$ exists provided

\[
\Gamma>(L_r+L_s)\frac{\delta}{\beta_t}.
\]
In the small-dilution regime $\beta_t\to1$, writing $L=L_r+L_s$, this sufficient condition becomes

\[
\boxed{2-h>(L+1)\delta.}
\]
Equivalently, define

\[
Q_L(h)=(2-h)(h-1)+(L+1)F(h).
\]
The condition is $Q_L(h)>0$. Since $\delta>0$ below the cubic and $\Gamma=(2-h)-\delta$, one has $Q_L(\varphi)<0$ for every $L>0$, while $Q_L(\alpha)=(2-\alpha)(\alpha-1)>0$. Thus each fixed positive linear stability constant gives a threshold strictly between $\varphi$ and $\alpha$. For example, when $L=1$,

\[
Q_1(h)=2h^3-h^2-5h+2,
\]
whose root in this interval is $1.64853527218164\ldots$; the model gives a positive large-arity coefficient above that root. This is only an exact sensitivity calculation for a hypothetical stability theorem. It is not evidence that $L_r,L_s$ exist with these values.

## 4. The inherited restricted sums cannot directly launch source (9)

There is a direct way to obtain restricted sums on a $Y$-fiber without applying Section 3 to the fiber. For $\lambda\ne0$, put $r=u+1/\lambda$. For every line $A$,

\[
d(A)+\lambda P_u(A)=\lambda P_r(A).
\]
Consequently the saturated conditional projection bound in source (7) immediately gives, for all available such $r$,

\[
|\{d(A)+\lambda P_u(A):A\in E\}|\le B^{b+o(1)}.
\]
This is a valid graph-level deduction, not just a scalar test. It is uniform on the same available-parameter range as (7).

It does **not** make the inherited relation a drop-in replacement for the dense relation in Section 3. At inner scale $B^b$, write $g=a/b$ and $v=1/b$. The special projection has exponent $v$ and its preimage exponent is $g-v=(a-1)/b$, but the inherited relation has only that same degree $g-v$, whereas the dense-relation input DR(g) requires degree $g$. This is not merely a loss in a BSG constant: the relation uses $d(A)$ and $P_u(A)$ from the **same** line, so its degree cannot exceed the line-fiber size. Davis's dense relation instead uses the cross-line pair $(d(C),P_u(A))$.

Equivalently, in outer $B$-units, for $x=P_u(A)$ the number of witnesses has exponent only $a-1$, while the restricted image $S_\lambda$ has cap $b$. The Cauchy--Schwarz intersection lower bound used to create popular shifts therefore has exponent

\[
2(a-1)-b.
\]
In the saturated branch,

\[
2(a-1)-b
=5h-7-\frac1{h-1}
=\frac{5h^2-12h+6}{h-1}.
\]
The numerator has roots $(6\pm\sqrt6)/5$. Its smaller root is below $1$, and its larger root is above $\alpha$; the exact controls below verify $\alpha<1.68<(6+\sqrt6)/5$. Hence the displayed exponent is strictly negative throughout $1<h<\alpha$.

Thus the first average-intersection step in the source popular-shift argument gives no positive lower bound here. Cartesian powers multiply $a-1$ and $b$ by the same power and do not change this sign. At the cubic, even the maximum possible value $a=hb$ still gives $2(a-1)-b=-0.105539951258785\ldots$.

This falsifies only the proposed direct substitution of the inherited relation into source (9). It does not rule out a different BSG argument, a new relation, (A), or a general structure theorem (B).

## 5. Size-calibrated structure changes the gain

The calculations above used an $h$-calibrated structure theorem: output exponent $h$ on the inner scale $B^{\beta_t}$, hence outer output exponent $h\beta_t$. A stronger, size-calibrated theorem would instead give output exponent $g_t=\alpha_t/\beta_t$ on that scale, hence outer output exponent $\alpha_t$. Since

\[
h-\alpha_t=t(2-h),
\]
every occurrence of $\Gamma$ in the margin formulas is then replaced by $2-h$. For example, the reserved-zero margin becomes

\[
kt(2-h)-1-k\eta_{k,t}-k\varepsilon_{k,t}.
\]
This is the output that a hereditary exponent-$g$ dense-relation theorem of the form isolated in direction d2 would supply. It is **not** a conclusion proved here. In particular, rewriting $h=g_t+o(1)$ does not control the difference at the required order $t$.

If the same linear loss model holds with total constant $L=L_r+L_s$, the small-dilution large-arity condition for this size-calibrated version is

\[
2-h>L\delta.
\]
It is convenient to write $R_\lambda(h)=(2-h)(h-1)+\lambda F(h)$. Then the size-calibrated condition is $R_L(h)>0$, whereas the $h$-calibrated condition of Section 3 is $R_{L+1}(h)>0$. In particular,

\[
R_1(h)=h(h^2-h-1),\qquad
R_\lambda(\varphi)=(1-\lambda)(\sqrt5-2).
\]
Thus size-calibrated stability with $L<1$ would remain viable below $\varphi$, $L=1$ has its threshold exactly at $\varphi$, and the zero-loss condition formally covers every $h<2$. These are scalar sensitivity statements only. The missing premise is still the size-calibrated structure theorem with the stated losses and height uniformity.

## 6. First remaining obligation

For an $h$-calibrated repair, prove or falsify (Stab) with losses strong enough for $M_{k,t}>0$ or $M^0_{k,t}>0$, including the common available-height range and all generic lifting rounds. For a diagonal qualitative repair, the first obligation is exactly (Rate): losses $o(t)$, not merely $o(1)$ for each fixed arity. For the stronger size-calibrated route, the first obligation is a hereditary dense-relation or replacement structure theorem on the diluted products, with output exponent $g_t$ and the same loss control. If instead the inherited restricted sums are to be used directly, the first obligation is a replacement for the popular-intersection step that does not require $2(a-1)-b>0$.

No finite graph certificate with exponents tending to $1$ is claimed.
