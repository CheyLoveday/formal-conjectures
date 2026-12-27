# Issue register

The final register distinguishes defects in Davis's source from defects in review artifacts and from unaudited scope. No fatal or major source issue was found by the independent tracks.

| id | location | kind | severity | status | evidence / repair |
| --- | --- | --- | --- | --- | --- |
| I1 | `strict.md` §1, tensor constant removal | ambiguity raised during review | none; withdrawn | resolved, not a source defect | Tensor powers give $|G|\le C^{1/m}S(G)^\gamma$, and $m\to\infty$ for each fixed graph proves the exact constant-one statement. The previous coordinator report's doubt was unnecessary; its weaker $C_R$ formulation remains valid. |
| I2 | `strict.md` §4, conditional $P_u$-fiber estimate | omitted routine implication | minor | confirmed and repaired mathematically | The image-probability estimate alone does not bound a fiber. The independent Sections 4–5 audit supplies the per-word/image probability ratio and successful-mass partition, restoring (12) without a new premise. See `audit/m3-sections45/independent-audit.md`, R4.4–R4.5. |
| I3 | `gap.md` §4, six-step input condition | incorrect justification by citing the post-sixth deficit | minor | confirmed and repaired mathematically | The post-sixth $10^{-480}$ would fail another lift's input inequality. Only inputs $e_0,\dots,e_5$ are needed; $e_5=10^{-4400}$ satisfies $30\cdot200^{1699}\cdot10^6<10^{4400}$. The final margin remains $>0.010-5\cdot10^{-480}$. See `audit/m5-quantitative/REFEREE.md`, I1. |
| I4 | First global-review artifact, R-G7 | entropy-chain typo in the review, not the source | minor in review artifact | corrected and re-reviewed | Removed the extra $-H(P_v(B))$. The accepted formula is $H(D,X)=H(D)+H(X\mid D)=h+Q-x_v=h+1+o(1)$. The corrected artifact is `audit/m2-global/independent-global-audit.md`. |

## Residual boundaries, not counted as defects

- The whole qualitative theorem is not formalized in Lean. Thirteen local Lean theorems cover finite algebra, recovery, interpolation and counting only.
- The self-powers application R19 and Hu's transfer theorem were not independently audited; they are outside the qualitative and quantitative conclusions here.
- The mechanism does not extend below the cubic merely by iteration. The accepted below-cubic analysis identifies both loss of saturation and loss of inner extremality.
- Green 37 remains open: one $\beta<\alpha$ (even the explicit $\alpha-10^{-24000}$) is not a family of finite certificates with exponents tending to $1$.
