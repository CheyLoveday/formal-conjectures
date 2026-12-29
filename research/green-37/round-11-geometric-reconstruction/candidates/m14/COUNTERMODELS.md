# m14 / G4 — hostile controls and what each one refutes or permits

All controls are **genuine rational chains** (direction-unique graphs over `Z`, exact walk
masses `1/(|G|deg_s(B)deg_v(B))`), except where marked finite-field. None is a Green-37
counterexample: every graph here has `P_t` injective outside `{0,1,2}` (a three-slope graph),
so the outer projection caps fail at every other slope and no extremal sequence is claimed.

## C1. Balanced box `B_L` (best rational lift of the Round-10 m2 nonlinear locus), `L=3,4,5`

`|G|=(L^2+1)(L+1)^4`, `M=|P_1|=(L+1)^2(2L^2+1)`, `h_eff -> 3/2` (P3). Exact numbers: THEOREMS.md.

| Observation (exact at `L=5`: 30,880,944 walks, 1,646,064 outputs) | What it shows |
|---|---|
| Posterior weights within one output differ by up to `(L+1)^2 = 36` | The legal count `L_{z,w}` is **not** the posterior: any lemma using unweighted counts must pass this. Here the damage is small: `E log L_o/logM = 0.3987` vs `w_r = 0.3925` (gap `0.0062·log M ≈ 0.047` nats), so the dyadic-`J` same-weight reduction (round 6) is tight on this instance. |
| `-log T_r/logM = 0.3240` vs `w_r = 0.3925` | `T_r = M^{-0.324}` is larger than `2^{-H(U|O_r)} = M^{-0.3925}` by a factor `M^{0.0685}≈1.63`. The sufficient max-atom bound `T_r <= M^{-R(h)+o(1)}` (Round-11 G1) is therefore a **strictly stronger** requirement than the entropy target on genuine chains; a proof cannot treat `T_r` as `2^{-w_r log M}`. It is not refuted here: `0.324 > R(h_eff)=0.216`. |
| `w_r = 0.3509, 0.3764, 0.3925` vs `R(h_eff) = 0.2021, 0.2100, 0.2162` | The target inequality holds with a growing margin on this family; it is a positive control, not an adverse one. |
| `z = H(W)/logM ≈ 1.72..1.73`, `K_r ≈ 0.77..0.80`, `x_r = x_2 ≈ 0.95..0.97` | The family sits far from the rigid old-cap profile (`K_r≈0`, `x_r≈1`, `z_r≈z_0`). Lemmas proved only "near the old cap" are not tested by it; it tests lemmas claimed for all genuine chains. |
| `q = 1.716, 1.730, 1.744` (`L=3,4,5`), `1.754` (`L=6`, pairs only); `y = 1.501, 1.483, 1.480` (`L=3,4,5`) | Finite values only: `q` increases over the computed range; `y > h_eff` at each computed `L`. Every limit (`q->2`, `y->h_eff` or `y->3/2`) is **undetermined**; realisation of the `Sat(3/2)` profile `y=h` on this family is neither proved nor refuted (THEOREMS.md P3). |

## C2. `p`-box (`l',m,n,a,b in [0,p)`), `p=3,5`

Height exactly `5/4` (`|P_2|=p^4`, `|G|=p^5`); `|P_1|=p^2(p^2-p+1)` so `x_1 = 0.906, 0.939` and
`x_0 = 3/4`: the natural lift loses the `P_1` cap (exponent `4/3`) in addition to the known `P_2`
defect. Chain (mass-weighted, `lift_p*.v2.out`): `q = 1.614, 1.671`; `y = 1.503, 1.499`;
`w_r = 0.185, 0.191`; `T_r` exponent `0.135, 0.150`. Refutes: "removing the modulus preserves the
finite-field saturation". Permits: nothing about Green 37.

## C3. Round-10 m4 `F_2^18` two-base law (finite, not a graph)

* No two of `U,X,Z,T` share a nonzero linear functional (`f2_common_info.py`): a constraint
  "projections have no common information" does not separate this law from genuine graphs.
* Davis (2) at `h=5/3` holds for every 1-dim linear side information (exhaustive `2^18-1`),
  all law variables and pairs, and 20 000 random subspaces of dim `2..12`
  (`f2_inequality_search.py`). Single-walk linear side information does not separate the law.
* Not tested: nonlinear side information, two-copy type-class conditionings, sumset structure.

## C4. Products (Lemma 2)

`G_1` any box lift of the nonlinear locus (`E(G_1) subset {0,1,2}`), `G_2` any graph whose
witness-interval maximum is attained off `{0,1,2}` up to `M^{o(1)}`: the product has height
`<= h_2(R')+o(1)` on `R'`. Refutes: "tensor the nonlinear family with an all-slope graph to repair
the outer caps". Open gap: a factor whose maximum is attained only on `{0,1,2}` with a power ratio.

## Guards respected

Collision polarity: only the measured exponent `-log T_r/log M` is reported; no statement of the
form "collision exponent at least e" is made anywhere (from `C_o >= M^{-e}` one gets exponent **at most** `e`).
`I(Z;U|W)=x+1-h-K` is not used in any computation here; `r=2 != u=1` on every chain, and the
engine asserts `U` distinct on every output (so `D != D'` off-diagonal); no shift is used, so
`d(A_t)=d(A)-t/(r-s)` does not enter; output `(Z,Y)` and `(Z,W)` are used interchangeably only via
the proved bijection `Y=alpha_r Z+beta_r W`.

## Review record

The first submission of this directory was rejected for presenting these finite controls as
asymptotic statements (`q->2`; "y does not approach h, hence Sat(3/2) is not realised"). The table
above now reports finite values and marks every limit undetermined. The preserved failures listed in
CHECKS.md are unchanged.
