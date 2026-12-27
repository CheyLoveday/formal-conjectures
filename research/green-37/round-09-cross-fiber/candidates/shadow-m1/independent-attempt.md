# Independent direct-cap attempt on genuine multiple base fibers

## Result

No uniform joint-cap proof and no full-premise counterexample was obtained.  The attempt isolates the same missing global estimate without mistaking a finite law for the asymptotic Green-37 premises.

## Direct two-base posterior route

Let `O=(Z_r,Y)`, equivalently `(Z_r,W_r)`, and let `U=P_s(A)=P_s(B)`.  Because `(U,Z_r)` recovers `A` and `(A,Y)` recovers the legal chain,

`w_r=H(U|O)`, and `H(O)=H(A,B,C)-w_r=3h-2-w_r+o(1)`.

For each occurring output `o`, write `Q_o=Pr(O=o)` and `q_o(u)=Pr(O=o,U=u)`.  On any output fiber containing at least two distinct `u` values, the genuine posterior is `p_o(u)=q_o(u)/Q_o`.  This is an actual cross-base mixture, not a same-output clone.  The exact identities are

`w_r = -sum_o Q_o sum_u p_o(u) log p_o(u)`,

`E C_O = sum_o (sum_u q_o(u)^2)/Q_o`,

`H(U|O) >= -log E C_O`.

For two bases `u_0,u_1`, the numerator separates into diagonal terms `q_o(u_0)^2+q_o(u_1)^2` and the positive cross term `2q_o(u_0)q_o(u_1)`.  Merely introducing the second base therefore gives no improvement: a collision upper bound must control the diagonal and cross terms jointly.  Independent same-base tensor bounds do not supply such an estimate.

The direct target remains exactly

`H(O) <= 37/15+o(1)` at `h=5/3`, equivalently `H(U|O)>=8/15+o(1)`,

and a sufficient posterior input remains `E C_O <= M^(-8/15+o(1))`.  I found no derivation of either bound from two-base Shannon algebra, the outer caps, or the listed moving-`q` pair caps.  In particular, no signed `1/30` gain is claimed.

## Genuine probability-law control (not an entropy assignment)

`two_base_control.py` constructs a nine-line graph with unique directions and the actual sampled-walk law: `B` is uniform, and conditional on `B`, `A,C` are independent uniform on their legal meeting fibers.  It uses `P_l(a,d)=a+l d`, `(s,u,v,r,t)=(0,1,2,3,4)`, `c=1`, `lambda_r=3/2`, `lambda_t=4/3`, and a distinct extra channel coefficient `mu=5/2`.

The exact finite control has:

* 19 occurring legal chains, six `U` base fibers, eight `V` fibers, and ten `Y` values;
* 18 output fibers, one of which genuinely mixes two distinct `U` bases;
* at `O=(Z,Y)=(10,2)`, `Q_O=5/54`, with unnormalized masses `q_O(-2)=1/27` and `q_O(-5)=1/18`, hence the exact posterior `(2/5,3/5)` on two different base fibers;
* exact global posterior collision expectation `43/45`;
* floating diagnostic `H(U|O)=0.06231589509344948` nats (not an asymptotic exponent and not used in an exact inequality).

Every occurring chain is checked for all pairwise inverse maps among `Z,W,Y` and among `T,S,Y` (including `(W,Y)->Z` and `(S,Y)->T`), `(A,Y)` chain recovery, `(Z,X),(U,Z)->A`, `(U,Z,D)` chain recovery, `(Z,D,Y)<->(Z,X,D)`, additional `Z_t` and `W_mu` recovery, and both exact conditional-independence families.  The false map `(Z,D)->A` is deliberately not asserted.

For three nonzero shifts `tau`, the script also verifies

`P_l(A_tau)=P_l(A)+(r-l)/(r-s) tau`,

`d(A_tau)=d(A)-tau/(r-s)`,

and that `d(C_tau)=d(C)-tau/lambda_r` preserves both `Y` and `W_r`.  These are coordinate checks only, not claims that shifted lines remain in a legal graph.

Run:

```bash
python3 two_base_control.py
```

The recorded output is `two_base_control.out`; it exits 0 and prints `PASS exact finite genuine-chain control`.

## Exact scope and remaining gap

This finite law does **not** realize Sat(5/3), an extremal graph sequence, growing-height uniformity, global moving-`q` maximality, the required entropy scales, or a legal `J`-weighted asymptotic count.  It is a unit test of posterior and recovery calculations, not a capped counterexample and not evidence that the target is false.

The unresolved cross-fiber implication is still to use the full growing-height/maximizing-chain geometry to prove a uniform upper bound for the genuine mixed posterior collision (or directly for `H(Z_r,W_r)`) with the signed `1/30` gain.  Multiple base fibers by themselves, and the exact formulas above, do not provide that implication.
