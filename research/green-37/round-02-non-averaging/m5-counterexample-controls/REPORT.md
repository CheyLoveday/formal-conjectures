# Green 37 / arithmetic Kakeya — m5 counterexample-direction report

## Outcome

No proof or refutation of `Green37.green_37_lower_bound` was obtained. The work gives two self-contained sharp obstructions to natural explicit counterexample families and an explicit rational tensor construction whose exponent tends only to $1$. It **does not improve Katz–Tao's $\alpha$**, **does not supply $E_k\to1$**, and **does not change any canonical file or status**.

The full proofs are in:

- `linear_model_lemma.md`: sharp $q/(q-1)$ bound for linear finite-field models, with a nonlinear countercontrol.
- `gadget_tensor_control.md`: support-complexity bound for arbitrary rational distributions, a sharp fixed-gadget tensor control, and a construction for every finite rational slope set.

These are my deductions from the entropy/projection definitions in the supplied round note and its primary sources. Literature novelty is not asserted. The verification scripts are controls, not universal proofs.

## 1. Sharp linear finite-field obstruction

Let $(X,Y)$ be uniform on an $\mathbb F$-linear subspace $L\subset V^2$, where $V$ is a finite-dimensional vector space over a finite field $\mathbb F$. For $q=|R|\ge2$ and $s\notin R$, define
$$\rho_L=\frac{H(\pi_s(X,Y))}{\max_{r\in R}H(\pi_r(X,Y))}.$$
Then
$$\boxed{\rho_L\le q/(q-1)}.$$
The bound is sharp whenever $|\mathbb F|\ge q$.

The non-averaging algebraic step is a direct-sum lemma. Normalize $s=\infty$ and restrict to a complement of $\ker(Y|_L)$. If $Y$ is injective and $K_r=\ker(X+rY)$, then the $K_r$ are independent. Indeed, for a minimal relation $\sum_{r\in I}h_r=0$, injectivity gives
$$\dim\operatorname{span}\{Yh_r:r\in I\}=|I|-1.$$
But $Xh_r=-rYh_r$ implies
$$\sum_{r\in I}Yh_r=0,\qquad \sum_{r\in I}rYh_r=0,$$
two independent relations, forcing the same span to have dimension at most $|I|-2$. Thus $\sum_r\dim K_r\le\dim L$, so the smallest selected corank is at most $d/q$ and the largest selected rank is at least $d(q-1)/q$.

For sharpness, with distinct finite slopes $r_1,\ldots,r_q$, take
$$L=\{(Uv,v):v\in\mathbb F^q\},\qquad U=\operatorname{diag}(-r_1,\ldots,-r_q).$$
The normalized output $Y$ has rank $q$, while $X+r_iY=(U+r_iI)v$ has rank $q-1$ for every $i$. Projective invariance gives any output normalization.

Consequently, for output $\infty$ and all $p$ finite slopes over $\mathbb F_p$, the best linear ratio is exactly $p/(p-1)$. Full finite-field slope families therefore cannot keep a counterexample exponent bounded away from $1$.

**Signed nonlinear residual.** The linear hypothesis is essential. The uniform integer/$\mathbb F_3$ support
$$G=\{(0,1),(1,0),(1,1)\},\qquad R=\{0,1,\infty\},\quad s=-1$$
has $H(X-Y)=\log3$ and all three selected entropies equal to $h_0=\log3-(2/3)\log2$. Hence
$$\rho-3/2=\frac{\log3}{h_0}-\frac32
 =0.225982457878719\ldots>0,$$
so the linear bound cannot be extended unchanged to nonlinear supports.

## 2. General rational support-complexity obstruction

For any finitely supported rational $(X,Y)$, if some selected $\pi_r$ is injective on the joint support, then
$$H(\pi_r)=H(X,Y)\ge H(\pi_s),$$
so its ratio is at most $1$. Therefore every ratio strictly above $1$ requires every selected projection to be noninjective. Two support points determine only one projective slope. If the support has $m$ points and $q=|R|$, this proves
$$\boxed{q\le\binom m2,\qquad m\ge\frac{1+\sqrt{1+8q}}2}.$$
Thus any counterexample family with ratio $>1$ must have support size growing at least like $\sqrt q$. Fixed-support gadgets cannot work as $q$ grows.

## 3. Fixed-gadget tensor obstruction over $\mathbb Q$

Consider a finite gadget with output injective on its support, $S=H(\pi_s)=H(X,Y)>0$, exactly $P$ noninjective (“bad”) slopes, and maximum bad-slope entropy drop $\delta$. Take any product of $n$ independent output-preserving projective images of this gadget. For $R$ with $q\ge2$ and $q>P\delta/S$, its ratio satisfies
$$\boxed{\rho\le\left(1-\frac{P\delta}{qS}\right)^{-1}}.$$
The proof is an exact incidence budget, not a proposed transport improvement. If $Z_r$ counts coordinates bad at $r$, then $H_r\ge nS-Z_r\delta$ and $\sum_{r\in R}Z_r\le nP$. Some $r$ has $Z_r\le nP/q$, giving the bound. Hence fixed-gadget products have $\rho\le1+O(1/q)$ and cannot refute arithmetic Kakeya with a uniform positive deficit.

For the triangle above, $P=3$, $S=\log3$, and $\delta=(2/3)\log2$. The bound becomes
$$\rho\le\left(1-\frac{2\log2}{q\log3}\right)^{-1},$$
and is sharp at $q=3$, where it equals $1.725982457878719\ldots$.

This incidence calculation is included only as an **adverse control for a counterexample mechanism**. It is not the rejected averaging of lower-bound certificates repackaged as a solution.

## 4. Explicit rational construction for every finite $R$

The tensor control is not caused by an inability to cover arbitrary slopes. Pairing slopes and applying explicit rational shears to the normalized triangle gives, for every finite $R$ with $q=|R|\ge2$ and $-1\notin R$,
$$\boxed{SD(R;-1)\ge
 \left(1-\frac{2\log2}{3\lceil q/2\rceil\log3}\right)^{-1}}.$$
After $\phi(r)=2r/(r+1)$, the output is $\infty$, the normalized triangle is $(X_1,Y_1)=(-2X,X-Y)$, and its bad slopes include $0,1$. For distinct target slopes $r,r'$, use
$$X_2=(r'-r)X_1-rY_1,\qquad Y_2=Y_1.$$
Then the projections at $r$ and $r'$ are nonzero multiples of $X_1$ and $X_1+Y_1$, each with entropy drop $\delta$. Pairing all selected slopes and taking $t$ independent copies per pair yields output entropy $utS$ and every selected entropy at most $utS-t\delta$, where $u=\lceil q/2\rceil$. Clearing denominators puts every support in $\mathbb Z^2$ without changing entropy.

This bound tends only to $1$ as $q\to\infty$. It is a counterexample-side lower bound on finite-slope constants, not an AP-cover bound and not an improvement of the known upper transport constant $\alpha$.

## 5. Exact remaining obligation and quantifiers

The first unresolved mathematical obligation for this direction is:

> Construct rational distributions with complexity growing with $R$ and a uniform $\varepsilon>0$ such that $H(X-Y)/\max_{r\in R}H(X+rY)\ge1+\varepsilon$, or prove that no such family exists as $R$ exhausts finite rational slope sets.

Growing support is necessary but not sufficient. The missing property is a uniform entropy deficit per unit output entropy, not merely many projection collisions. Fixed linear models have ratio at most $1+1/(q-1)$; fixed nonlinear gadget orbits have ratio at most $1+O(1/q)$. Non-product dependencies and growing/non-degenerate gadget families remain unrestricted.

No modular-to-integer transport is claimed: modular collisions need not hold for integer representatives. Even for rational examples, the AP-cover threshold $K(R)=2MQ$ depends on all rational slope heights, so any successful growing family would still require the fixed-$k$, $N\to\infty$ transport analysis. No $\eta=0$ Katz–Tao endpoint and no interchange of $q,k,N$ limits is used.

## Verification

Run `python3 verify_all.py`; output is stored in `verification_all.txt`.

- Exact modular-rank checks of the sharp diagonal construction passed for $p=2,3,5,7,11,13$.
- 1,000 random linear models for each output normalization passed for each of $p=2,3,5,7$; these are tests of, not substitutes for, the proof.
- Exact rational-support checks passed for the triangle shears and products with $q=2,3,4,6$.
- The nonlinear residual and tensor constants were recomputed numerically from their exact formulas.
- `python3 -m py_compile` passed for all scripts.

The separate `cyclic_support_search.py` and `cyclic_support_small.txt` contain only small finite MILP controls; the $p=11$ run had time-limited statuses and is not used in any claim. No Lean formalization was performed, and no repository-wide tests were run.
