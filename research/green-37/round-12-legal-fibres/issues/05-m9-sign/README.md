# m9 correction — necessary-condition sign and admissible strength

The first m9 report was rejected because Theorem 4(2) replaced the correction
$\log|R_n|-\log(1+|R_n|)$ by $+\log|R_n|$ on the right, which does not follow
from the spread decomposition. The accepted revision uses the correct averaged
inequality
$$\mathbb E_w\log n_{Y_J}\ \text{minus}\ \log|R_n|+\log 2+
\Pr_w(n_{Y,J}<|R_n|)\log(1+|R_n|),$$
so the corresponding left correction is $\log|R_n|-\log 2-
\Pr_w(n_{Y,J}<|R_n|)\log(1+|R_n|)$ on the left. On admissible ranges this is
$o(\log M)$, and the necessary condition adds nothing beyond Proposition 2's
reservoir bound. The original overstatement is withdrawn. The exact $Y$-fibre
partition and YFSE($\eta$) are unchanged. The lead replay differs only by one
terminal newline; all six manifest entries verify.
