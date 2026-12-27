# Degree-stratified legal-walk counting

## Status

The proposed degree stratification is correct as an exact finite entropy identity. It removes the need for a general degree-regularity theorem. Moreover, the normalized error is **$o(1)$**, stronger than the proposed $o(\log M)$ wording. No lower bound on legal-walk counts has been proved yet, so Green 37 and the below-cubic conditional defect remain open.

## Exact lemma

Let $\Xi$ range over the finite legal candidates with posterior weights $\pi_\xi>0$. Define the dyadic labels

$$J_\xi=\left(\lfloor\log_2\deg_s(\xi)\rfloor,
\lfloor\log_2\deg_v(V_\xi)\rfloor\right),$$

and let $L_j=\#\{\xi:J_\xi=j\}$. For zero-count strata use the convention $\log L_j=0$; those strata have probability zero and do not affect any expectation or conditional entropy.

Within one stratum, the unnormalized and normalized posterior weights differ by at most four. Indeed, if two degrees have the same floor-log label, their ratio is less than $2$, so the ratio of the degree products is less than $4$.

For every stratum with $L_j>0$,

$$\log L_j-\log4\le H(\Xi\mid J=j)\le\log L_j.$$

The lower bound follows because the largest conditional atom has probability at most $4/L_j$; the upper bound is the support-size bound. Taking expectations under the genuine sampled-walk distribution and applying the entropy chain rule gives

$$\boxed{
\mathbb E\log L_J-\log4
\le H(\Xi)\le
\mathbb E\log L_J+H(J).
}$$

Here $H(\Xi)$ is shorthand for $H(\Xi\mid Z,W)$ when everything is conditioned on $(Z,W)$. The variable $J$ is a function of $\Xi$, so $H(\Xi,J)=H(J)+H(\Xi\mid J)$ and $H(\Xi)=H(\Xi,J)-H(J)$.

Each degree is an integer in $\{1,\dots,|G|\}$, hence each dyadic label has at most $1+\lfloor\log_2|G|\rfloor$ possible values. Therefore

$$\boxed{
\mathbb E\log L_J-\log4
\le H(\Xi\mid Z,W)
\le \mathbb E\log L_J
+2\log\!\left(1+\lfloor\log_2|G|\rfloor\right).
}$$

These are exact finite inequalities, not asymptotic estimates.

## Normalized consequence

If $|G|=M^{h+o(1)}$, then $\log|G|=(h+o(1))\log M$, and both additive errors divided by $\log M$ tend to zero:

$$\frac{\log4}{\log M}=o(1),\qquad
\frac{2\log(1+\lfloor\log_2|G|\rfloor)}{\log M}=o(1).$$

Consequently,

$$\boxed{
\frac{H(\Xi\mid Z,W)}{\log M}
=\frac{\mathbb E\log L_{Z,W,J}}{\log M}+o(1).
}$$

In unnormalized form this also gives $H(\Xi\mid Z,W)=\mathbb E\log L_{Z,W,J}+o(\log M)$, but the displayed normalized statement is stronger and is the one needed for the Green 37 exponents.

## Remaining obligation

The target is now a counting statement under the actual source law, not a regularity theorem:

$$\mathbb E\log L_{Z,W,J}
\ge (1-1/h)a_y\log M+o(\log M),$$

where $a_y=H(A\mid Y)/\log M+o(1)$. No claim is made that every output fiber is large or that degree products are regular. Exceptionally small fibers can be tolerated when their posterior mass is negligible.

The remaining work is to bound the **expected log number of legal reconstructed walks** using global $q$-maximality and growing-height geometry. That is still unproved.

## Finite control

`controls.py` enumerates a graph with unique directions and repeated projection fibers, together with its complete three-line sampling law. It computes legal candidates, actual degree products, posterior weights, dyadic strata, conditional entropies and $\mathbb E\log L_J$, and verifies both exact inequalities on every realized output pair. It includes strata with two legal candidates, checks every within-stratum weight ratio is at most four, and records the stratum-size histogram. The computation is a control for the exact lemma, not a proof of the required asymptotic counting bound.
