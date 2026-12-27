# Common-shift counting — exact target and audit gate

For available $r\notin F\cup\{s,u\}$ in Davis's original smaller-height range, put $Z_r=P_r(A)$, $D=d(C)$, $Y=X+cD$ with $X=P_u(A)$, and $W_r=P_s(B)+\lambda D$ where $\lambda=c(r-s)/(r-u)$. With $Z_r$ and $W_r$ fixed, write $a_y=H(A\mid Y)/\log M+o(1)$ and let $\mathcal L_{z,w,j}$ be legal reconstructed three-line walks with observation $(z,w)$ and dyadic endpoint-degree bin pair $j$.

The closure target is to prove, uniformly in that range,

$$\mathbb E\log L_{Z_r,W_r,J}\ge(1-1/h)a_y\log M+o(\log M),$$

or construct an exact full-premise counterexample. This is equivalent at exponent level to $H(A\mid Z_r,Y)\ge(1-1/h)a_y+o(1)$ and to $I(Z_r;D\mid Y)\le b_u-(1-1/h)a_y+o(1)$.

**Mandatory source audit.** The original round-07 campaign statement contained an erroneous attempted sign correction; the attached common-shift brief had the correct sign. Under Davis's pinned convention $P_\ell(a,d)=a+\ell d$, if $\xi=\xi_0+t=P_s(B_t)$ and $Z_r$ is fixed, then $P_\ell(A_t)=P_\ell(A)+(r-\ell)(r-s)^{-1}t$ and $d(A_t)=d(A)-(r-s)^{-1}t$. The other relation $d(C_t)=d(C)-t/\lambda$ is correct. Every subsequent argument must use these signs and verify $P_u(A_t)+c\,d(C_t)=Y$ exactly. The plus sign belongs only to the explicitly different convention $P_\ell(a,d)=a-\ell d$, not to the pinned source.

The three scoped obligations are:
- G37-S1: derive a common shift reservoir from near-saturation and Davis's popular-shift arguments, with exact quantifiers.
- G37-S2: prove middle-line incidence survives for sufficiently many of those same shifts; this is the central joint-compatibility problem.
- G37-S3: account for dyadic degree-bin loss in the weighted logarithmic count with a positive net margin.

A sufficient counting criterion may use a reservoir $K_\gamma$ with $|K_\gamma|\ge M^{\ell-o(1)}$, $\ell=(1-1/h)a_y$, and average failure fraction $\varepsilon=o(1)$ across $K_A,K_C,K_B,K_J$ evaluated on the same shift. A candidate theorem must construct the reservoir or prove a smaller exact replacement; citing the criterion alone is not closure.

Also audit the collision budget for distinct projection parameters and retain the relation between roster size and $M$. Local models that discard outer projection caps, moving-height uniformity, q-maximality, direction uniqueness, conditional independence or recovery maps are adverse controls only, never full-premise counterexamples.
