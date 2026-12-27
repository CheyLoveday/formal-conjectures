# R9-M1-01 — collision-law domain and necessity wording

## Status

Lead erratum to primary m1 (`smy69ddkf/m1`). The original report and artifacts
are preserved unchanged. The exact collision identities, meeting partition,
sufficient output-weighted criterion and finite controls remain valid within
the corrected scope below. This is not Green-37 closure.

## 1. Domain at $r=u$

The campaign construction defines $W_r=U+\lambda_rD$ with
$\lambda_r=c(r-s)/(r-u)$ only for $r\notin\{s,u\}$. The report's shortened
phrase “for $r\ne s$” must not silently import that $W_r$ definition to
$r=u$.

For the primary theorem on the campaign domain, read $r\notin\{s,u\}$
throughout. If one extends the output-collision decomposition to $\rho=u$,
define $O_u=(X,Y)$ directly and use $(U,X)\mapsto A$; the same-$Y$ meeting
partition then survives. The stronger assertion $D\ne D'$ on an off-diagonal
output pair requires $r\ne u$ and is false at $r=u$. The report itself retains
this qualifier in its detailed statement; it must not be dropped in summaries.
The unsubmitted shadow's `m1_domain_control.py` supplies a finite adverse
control at $r=u$.

## 2. Reversed necessity wording

The sentence in `cross_fiber_collision.md` §4 saying that “small Shannon
conditional entropy need not imply small collision probability” has the wrong
direction. It must read:

> **Large** Shannon conditional entropy need not imply small collision
> probability.

Indeed $H(U\mid O=o)\ge H_2(U\mid O=o)=-\log\mathcal C_o$. Thus a lower bound
on collision entropy gives a sufficient lower bound on Shannon entropy, but a
large Shannon entropy alone does not force a small $\mathcal C_o$. The report
does not use the reversed sentence in any derivation.

## 3. Lead checks actually performed

The original bytes were copied to `candidates/m1/`. Fresh lead replays from
that copy gave:

- `controls.py`: exit 0, 5.02 seconds; output byte-identical to `controls.out`,
  empty `verification-controls.err`. It covered all 46,656 genuine walks and
  219,816 ordered same-$Y$ pairs, including the two nonbase slopes and the
  exact posterior identities.
- `period_counterexample.py`: exit 0, 57.30 seconds; output byte-identical to
  `period_counterexample.out`, empty `verification-period.err`. It covered all
  262,144 coordinate-law rows and the residual $I(A;D\mid T)=1$ bit.

The separate coordinate law is not an algebraic pencil graph. Neither finite
control is an asymptotic $\mathrm{Sat}(h)$ realization or a full-premise
counterexample. The remaining sufficient input is still output-weighted
cross-$U$ domination, or a direct Shannon substitute.
