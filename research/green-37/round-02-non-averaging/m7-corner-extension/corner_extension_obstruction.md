# Balanced corner extensions do not beat the Katz–Tao fixed point

## Status and scope

This is a **negative result for a specific projection-gadget iteration**, not a solution or refutation of Green 37. It improves neither `alpha` nor the transported exponent. Its purpose is to identify an exact cancellation that rules out a natural non-averaging generalization of Katz–Tao's corner argument.

Katz–Tao's advanced iteration (their Theorem 4.1) is the sourced input

\[
 SD(\beta)\Longrightarrow SD(f_3(\beta)),\qquad
 f_3(\beta)=\frac{3\beta^2+2\beta-2}{\beta^2+3\beta-2}.
\tag{KT}
\]

Iterating (KT) gives `SD(alpha)`, where `alpha^3-4*alpha+2=0` and `alpha=1.675130870566646...`. The new calculations below are my own deductions. They concern a balanced-fiber model of longer/branched projection gadgets. I do **not** claim that the model's uniformity hypotheses hold for arbitrary `G`; consequently this note does not assert a new universal `SD(R,beta)` inequality.

## 1. The exact fiber-balance model

Work asymptotically in `N`, suppressing only `N^{o(1)}` factors. Write `|G|=N^gamma`, and bound every selected projection of `G` by `N`. The basic vertical-segment argument uses a map `nu` on a fiber product `V` of two copies of `G`. If `N^v` is the balanced size of a `nu`-fiber, applying a hypothesis `SD(R_0,beta)` exactly as in Katz–Tao's Lemma 3.4 and Corollary 3.5 gives

\[
 v\ge B(\beta,\gamma):=\frac{\beta(2\gamma-3)}{\beta-1}.
\tag{1}
\]

For a longer gadget `C`, let `mu` be the same kind of output map as on the three-copy corner. Suppose the following **balanced-fiber hypotheses**:

* `C` contains `a` copies of `G`, with `b` independent projection constraints, and `|C|=N^{a gamma-b}`. Put `rho=a gamma-b`.
* The balanced range of `mu` has size `N^gamma`, and a `mu`-fiber in `C` has size `N^{rho-gamma}`.
* Projection to the first copy has balanced fiber size `N^t` within a `mu`-fiber. Thus the projected fiber `F` has size exponent
  \[
  u:=\log_N|F|=\rho-\gamma-t.
  \tag{2}
  \]
* For every required output slope `r_4`, Katz–Tao's corner identity identifies `(pi_{r_4}(g_1),mu)` with `(pi_{r_4}(g_1),nu(g_2,g_3))`. The `nu`-range has size exponent `(2 gamma-1)-v`.

These are explicit hypotheses, not facts proved here for all gadgets. Under them, the same counting as in the corner heuristic gives a projection of `F` of size at least `N^{gamma-v}`. Indeed, the pair `(pi_{r_4}(g_1),nu)` has at most `N^{2 gamma-v}` values, so a corresponding balanced class in `C` has size exponent `rho-2 gamma+v`. Dividing by the first-copy extension multiplicity and using (2) leaves

\[
 u-(\rho-2\gamma+v-t)=\gamma-v.
\tag{3}
\]

Applying `SD(R_0,beta)` to `F` therefore gives `u<=beta(gamma-v)`. Together with (1),

\[
 B(\beta,\gamma)\le \gamma-\frac{u}{\beta}.
\tag{4}
\]

Equation (4) is the sole exponent input to the obstruction below.

## 2. Pendant multiplicity is the missing cancellation

Build a gadget from the Katz–Tao three-copy corner. It initially has `a=3`, `b=2`. Add:

* `d>=0` **pendant copies**, each using one new projection constraint;
* `q>=0` **rigid copies**, each using two independent constraints and hence uniquely determined by its predecessors;
* `e>=0` additional closure constraints on copies already present.

Then

\[
 a=3+d+q,\qquad b=2+d+2q+e.
\tag{5}
\]

A pendant copy has balanced extension multiplicity `N^{gamma-1}`; a rigid copy has multiplicity `N^{o(1)}`. Thus

\[
 t=d(\gamma-1),\qquad n:=3+q=a-d\ge3.
\tag{6}
\]

Substitution into (2) yields the key identity

\[
 \boxed{u=(n-1)\gamma-2(n-2)-e.}
\tag{7}
\]

In particular, a pendant copy changes `a,b,rho,t` but leaves `n` and `u` unchanged. Its apparent improvement cancels exactly against its extension multiplicity. Extra closure constraints subtract `e` from `u`, which only weakens (4). No negative multiplicity is assigned to an overdetermined copy: its third and later constraints are included in `e`.

## 3. The resulting recurrence and a comparison theorem

Solving (4) with (7) for the critical `gamma` gives

\[
 \boxed{
 f_{n,e}(\beta)=f_n(\beta)+\frac{e(\beta-1)}{D_n(\beta)},\qquad
 f_n(\beta)=\frac{3\beta^2+2n\beta-4\beta-2n+4}{D_n(\beta)},
 }
\tag{8}
\]
where
\[
 D_n(\beta)=\beta^2+n\beta-n+1=(\beta-1)(\beta+1+n)+2>0
 \quad(\beta>1).
\]

Here `f_3` is exactly (KT). The new algebraic comparison is:

> **Lemma (all balanced sequential extensions are adverse).** For every integer `n>=3`, every real `e>=0`, and every `1<beta<2`,
> \[
> f_{n,e}(\beta)\ge f_n(\beta)\ge f_3(\beta).
> \tag{9}
> \]
> More precisely,
> \[
> f_n(\beta)-f_3(\beta)=
> -\frac{(\beta-1)(n-3)(\beta^2-4\beta+2)}
> {(\beta^2+3\beta-2)D_n(\beta)}.
> \tag{10}
> \]
> Both denominators are positive, and `beta^2-4 beta+2<0` on `(1,2)`, proving (9).

Thus no single balanced pendant/rigid/closure iteration improves on (KT), at any input exponent in `(1,2)`.

There is also a composition control. Differentiation gives

\[
 D_n(\beta)^2 f_n'(\beta)
 =n(\beta^2-2\beta+2)+4\beta^2-2\beta-4.
\tag{11}
\]
For `n>=3` and `beta>=1`, this is at least `7 beta^2-8 beta+2>0`, so `f_n` is increasing. Also

\[
 (2-f_n(\beta))D_n(\beta)=-\beta^2+4\beta-2>0
 \quad(1<\beta<2),
\tag{12}
\]
and `(f_n(\beta)-1)D_n(beta)=2 beta^2+(n-4)beta-n+3>0`. Hence `f_n` maps `(1,2)` into `(1,2)`.

Consequently, for any `beta_0` in `(1,2)` and any sequence `n_j>=3`, the iteration `beta_{j+1}=f_{n_j}(beta_j)` dominates the iteration `gamma_{j+1}=f_3(gamma_j)` started at the same `beta_0`. Induction uses (9) and monotonicity. Since the latter is Katz–Tao's iteration converging to `alpha`,

\[
 \liminf_{j\to\infty}\beta_j\ge\alpha.
\tag{13}
\]

Extra closures only increase the corresponding one-step exponent, so discarding them is always the stronger choice in this model. This is not the rejected weighted-average argument: (10) comes from the exact extension-multiplicity cancellation in (5)–(7).

## 4. Signed adverse controls

At `beta=alpha`, `f_3(alpha)=alpha`.

1. **One pendant copy.** Here `(a,b,d,n,e)=(4,3,1,3,0)`. If one forgets `t=gamma-1`, (2)–(4) instead predict
   \[
   \widehat f(\beta)=\frac{3\beta^2+3\beta-3}{\beta^2+4\beta-3},
   \qquad \widehat f(\alpha)=1.6050785223399876...
   \]
   an apparent gain of `-0.0700523482266584...`. Including `t` restores `f_3(alpha)-alpha=0` exactly.

2. **The first integral dense candidate.** A multiplicity-free screen suggests `(a,b)=(6,7)`. It gives
   \[
   \widehat f_{6,7}(\alpha)=1.6729489097332998...,
   \qquad \widehat f_{6,7}(\alpha)-\alpha=-0.00218196083334626... .
   \]
   But (5) forces `d=1,n=5`: one pendant degree of freedom is unavoidable. The corrected map is
   \[
   f_5(\beta)=\frac{3(\beta^2+2\beta-2)}{\beta^2+5\beta-4},
   \qquad f_5(\alpha)-\alpha=0.0610798654859917...>0.
   \]

The fixed-point polynomial for `f_n` is

\[
 P_n(\beta)=\beta^3+(n-3)\beta^2+(5-3n)\beta+2n-4.
\]
Using `P_3(alpha)=0`, one gets the exact signed residual

\[
 P_n(\alpha)=(n-3)(\alpha-1)(\alpha-2)<0\qquad(n>3),
\tag{14}
\]
consistent with the loss seen above.

## 5. Quantifiers, transport, and remaining obligation

No new finite slope certificate is proved here. If a future gadget argument did prove a universal `SD(R,beta)` bound for a finite rational `R`, the existing transport would apply only after choosing `Q,M` with all `t_r=Qr/(1+r)` integral and `|t_r|<MQ`, and then taking `k>=K(R)=2MQ`. No such `R,K` is advertised in this note, and no `eta=0` endpoint or limit interchange is used.

**Exact obstruction left for this direction:** a strict improvement must either

1. exhibit a projection gadget outside the balanced sequential model (1)–(7), with a new rigorous fiber inequality; or
2. exploit non-uniform correlations so that the first-copy multiplicity and the `nu`-range do not combine as in (3).

A finite computation cannot supply either universal input. In particular, simply adding pendant, rigid, or closure constraints to the Katz–Tao corner cannot yield `E_k<alpha` through this mechanism, let alone `E_k->1`. Green 37 remains open.

## Verification

`verify_corner_extension.py` checks (4)–(14) symbolically with SymPy and prints the signed numerical controls. Its output is in `verification.txt`. These checks concern the algebra of the stated model; they are not numerical evidence for arithmetic Kakeya and not a universal proof.
