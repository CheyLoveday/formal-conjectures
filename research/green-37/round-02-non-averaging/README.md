# Green 37 — Round 02: non-averaging attack

## Status

**Green 37 remains open.** Ultramath swarm `smxzumgo8` finished with seven accepted, explicitly scoped reports. Its administrative `solved` state means those reports were accepted within their scopes; it does **not** mean the conjecture was solved. One conditional-entropy member ended without a submission.

No canonical Lean file, acceptance status, commit, push, PR, or release was changed.

## Main advance: a strict improvement below Katz–Tao's alpha, conditional on an unrefereed source

The accepted literature/transport report is [`m2-strict-improvement/REPORT.md`](m2-strict-improvement/REPORT.md).

Cinna Davis's pinned, author-checked but **unrefereed** proof (commit `77db719ac21bf1eb4dfcf9634c3c79864dc99934`, source preserved in `m2-strict-improvement/sources/strict.md`) asserts that the unrestricted finite-slope infimum is strictly below

$$\alpha=1.675130870566646\ldots,\qquad \alpha^3-4\alpha+2=0.$$

The report's joint-type conversion correctly removes a fixed graph multiplicative constant only in the type limit. Combining that entropy bound with the explicit $K=2MQ$ AP transport gives, **if Davis's source theorem is correct**, a fixed $\beta<\alpha$ and finite slope set $R$ such that

$$m(N,k)\ge N^{1/\beta}\qquad(N\ge1,\ k\ge K(R)).$$

Thus $1/\beta>1/\alpha=0.596968283237315\ldots$ for sufficiently large fixed $k$. This is a genuinely non-averaging mechanism: conditional saturation, popular shifts, fiber lifting, and six-point interpolation. The transport and the main source steps were checked by the coordinator, and the source files were byte-matched to the pinned commit.

**Boundaries:** Davis's proof has no external refereeing or Lean verification. The numerical $10^{-24000}$ supplement was not relied on. The result supplies no effective $K$, no sequence $\beta_j\to1$, and no $c_k\to0$. Below $\alpha$, the cubic term is negative and the source's saturation step no longer forces $q=2$ or $a=2h-2$, so the argument cannot simply be iterated to $1$.

## Other accepted results

| Member/report | Exact supported outcome | Boundary |
| --- | --- | --- |
| [`m1-fixed-start/report.md`](m1-fixed-start/report.md) | For every fixed $k\ge2$ and $0<\beta<1$, constructs $D_N,B_N\subset[N]$ with $|D_N|=N^{\beta+o(1)}$ and $|\bigcup_{j<k}jD_N|=(1+o(1))|D_N|$, including the anchored APs. | Rules out fixed positive start-by-start dilation overhead; says nothing about cross-start overlap or all $N$ differences. |
| [`m3-difference-graph/proof.md`](m3-difference-graph/proof.md) | Fiber sections prove graph-restricted and unrestricted sum–difference exponents are equal. | One-scale AP identity $H(X,Y)=H(X-Y)$ alone cannot improve $\alpha$. |
| [`m4-finite-field/finite-field-polynomial.md`](m4-finite-field/finite-field-polynomial.md) | For $km\le p$, proves $|A|\ge\binom{n+km-1}{n}/\binom{n+m-1}{n}$ using Hasse multiplicity and the top homogeneous component. | Optimization gives only $(1-o(1))k^n$ at fixed $k,n$, hence zero logarithmic $p$-exponent; a diagonal $p\asymp k$ limit does not apply. |
| [`m5-counterexample-controls/REPORT.md`](m5-counterexample-controls/REPORT.md) | Sharp linear ratio $q/(q-1)$; support bound $|R|\le\binom m2$ for ratio $>1$; fixed-gadget product ratio $1+O(1/q)$; explicit rational shears. | Growing non-product rational gadgets remain open; no improvement to $\alpha$ or $E_k\to1$. |
| [`m7-corner-extension/corner_extension_obstruction.md`](m7-corner-extension/corner_extension_obstruction.md) | In the explicit balanced model, pendant multiplicity cancels the apparent gain and $f_{n,e}(\beta)\ge f_n(\beta)\ge f_3(\beta)$. | A no-go for that model only; no universal projection inequality is asserted. |
| [`m8-cross-gap/fourier-ap-cover.md`](m8-cross-gap/fourier-ap-cover.md) | Cross-gap injections give $\binom{m(N,k)}2\ge(\rho_{k-1}+o(1))k(k-1)N/2$, with $\rho_K=\prod_{p\le K}(1-1/p)$, plus stronger exact divisor-priority forms. | Coefficient improves to order $k^2/\log k$, but the lower exponent remains $1/2$. |

## Unjudged conditional-entropy work

Member m6 ended without a submission or proof. Its exploratory scripts are preserved in `m6-unjudged/` for continuation, **not as accepted mathematics**. The lightweight coordinator-run controls returned the baseline objective $2$ for the tested Shannon, one-copy, two-copy Zhang–Yeung, and full $\mathbb F_3^4$ lattice LPs. The exact subspace certificate checks also passed their encoded inequalities. These are computational controls, not a universal no-go theorem. The larger copy-search/separation programs were not run by the coordinator.

## Verification actually run

All preserved primary verification scripts exited 0:

- m1: finite template, unique-factorization amplification and anchored AP checks.
- m2: 273 transport cases, 546 coordinate identities; source polynomial/budget checks, 5,760 cut tests and 1,024 interpolation codes.
- m3: exact adverse residual and 2,044 fiber-section checks.
- m4: dimension, root/top-homogeneous countermodels, difference bases, asymptotic and carry controls.
- m5: exact modular constructions, 1,000 random linear models per normalization for $p=2,3,5,7$, and rational shear/product controls.
- m7: all symbolic corner-extension identities and signed adverse controls.
- m8: 3,740 selected-AP pair-injection instances.

See `verification.txt` for the closeout rerun and `MANIFEST.sha256` for preserved-file hashes. No Lean build or repository-wide test suite was run.

## First remaining obligation

The sharpest next task is to **independently referee Davis's qualitative proof** and determine whether its saturation/interpolation mechanism can be rebuilt away from the cubic endpoint. A solution of Green 37 still requires finite certificates with exponents tending to $1$ (or an equivalent AP-cover theorem). The unfinished conditional/copy-entropy direction is a separate, unjudged avenue.
