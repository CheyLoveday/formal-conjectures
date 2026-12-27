# R8-M3-01 — sharp small-sum qualifier required

## Lead correction

The shadow's `primary-m3-audit.md` correctly identifies an unqualified polarity problem in m3's Section 4 and in the output label `direct f>=1/3`. My earlier preliminary note and m3 verdict incorrectly dismissed that concern. Those statements are withdrawn.

The original member artifact is preserved unchanged. Its fixed-$V$ ceiling, conditional positive lemma, mixing residual and legal-support obstruction remain valid within the corrected scope below. This is a prose/quantifier repair, not a new theorem and not a full-premise counterexample.

## Exact derivation

At $Q_r=2$, put $\ell=2h-3$, $E=3h-4$, $s=H(Y\mid Z_r,V)$ and $f=H(D\mid Z_r,V,Y)$. Independence of $X$ and $cD$ given $(Z_r,V)$ gives

$$s\ge\max(\ell,h-1)=h-1\qquad(1<h<2).$$

Since $E=s+f$,

$$\boxed{0\le f\le E-(h-1)=2h-3.}$$

At $h=5/3$, the chain-only conclusion is $0\le f\le1/3$.

Under the additional small-sum hypothesis $s\le E/2+\kappa$, one instead has

$$f\ge E/2-\kappa.$$

Feasibility gives $\kappa\ge(2-h)/2$, but that lower bound on $\kappa$ cannot be substituted into the reverse inequality to obtain a lower bound on $f$. Only if one explicitly assumes the **sharp** certificate $\kappa=(2-h)/2$ does one obtain $f\ge2h-3$, which combines with the ceiling to force $f=2h-3$.

Thus m3's `direct f>=1/3` wording is valid only after that sharp-certificate qualifier. It is not a consequence of the genuine chain or of feasibility alone. The necessary mixing bound

$$H(V\mid Z_r,Y)\ge R-f\ge R-(2h-3)=(2-h)/h,$$

which is $1/5$ at $h=5/3$, is correct and remains the residual.

## Corrected acceptance scope

Accepted mathematics:

- exact factorization and recovery identities;
- fixed-$V$ ceiling $f\le\min(2h-1-Q_r,h-1)$ and the mixing requirement for $Q_r>Q_0$;
- feasibility $\kappa\ge|Q_r-h|/2$ under the small-sum hypothesis;
- the conditional positive bound $w_r\ge R+\Delta-2\kappa$ when a certified small-sum loss $\kappa$ is actually assumed;
- the obstruction to treating BSG copies as legal same-$Y$/same-$J$ walks;
- the $h\ge3/2$ nonvacuity restriction.

Not accepted without an explicit sharp-SS premise: any unqualified $f\ge2h-3$ or `direct f>=1/3` statement. No small-sum premise, legal reservoir, below-cubic closure, full-premise counterexample or Green-37 admission is granted.

The lead's earlier preliminary text is retained with a superseded-in-part banner rather than rewritten. `candidates/lead-verdicts.json` and the candidate manifest carry this correction.
