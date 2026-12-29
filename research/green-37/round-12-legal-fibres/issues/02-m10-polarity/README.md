# m10 correction — Round-05 polarity and accepted budget saturation

The first m10 submission was rejected because D3(i) claimed that D1 refuted
Round-05 (6.4). That strengthening is the **upper** bound
$z_r\le z_0-\delta(h)+o(1)$, while D1 supplies only the compatible lower bound
$z_{t_0}\ge z_0-\delta(h)-\varepsilon-o(1)$. A refutation would require a
lower bound above the strengthened cap by a fixed margin.

The accepted resubmission withdraws that claim and leaves margin-zero (6.4)
open. Its valid D3 statement is budget saturation at the witness slope: each
slack source is at most $\delta(h)+o(1)$, so a cap carried by one source forces
the other two to vanish there. The localized first-cut premium is pinned, not
shown to be a new gain. The corrected `verify.sh` replay is clean and every
manifest entry passes. No uniform cap or full-premise adverse sequence follows.
