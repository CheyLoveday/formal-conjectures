# R10-M10-01 — corrected $I(Z;Y)$ identities

Primary m10's early board finding f10 incorrectly asserted
$K_r=I(Z_r;W_r)=I(Z_r;Y)$ and $J_r+K_r=I(A;Y)$. Finding f12 and the
submitted `residual.md` correct these statements. Do not cite f10.

For every finite direction-unique genuine chain, with
$Y=\alpha_rZ_r+\beta_rW_r$ and $K_r=I(Z_r;W_r)$,

$$I(Z_r;Y)=K_r+H(Y)-H(W_r),$$

because $H(Y\mid Z_r)=H(W_r\mid Z_r)$. With
$J_r=I(U;Y\mid Z_r)=I(U;W_r\mid Z_r)$, the chain rule therefore gives

$$J_r+K_r=I(A;Y)-H(Y)+H(W_r).$$

Under $\mathrm{Sat}(h)$ this is $J_r+K_r=z_r+2-2h+o(1)$, matching the
round-08 identity. The submitted Proposition 5 budget uses the corrected
formula. The earlier sign slips and the final successful control are both
preserved in the member record.

The lead independently reconstructed these identities and replayed
`checks.py`: all ten identities passed on 1,970 genuine walks, with empty
stderr and all substantive output byte-identical to the submitted output.
This correction does not provide closure or a counterexample.
