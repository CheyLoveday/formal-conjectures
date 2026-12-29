# Corrections applied after the first judge review (m7 / d8)

## C1. Sign of the invertibility criterion (Theorem A remark)

The remark after Theorem A previously said "if one of $s,u,v$ is not an
eigenvalue of $P$, then $P_t$ is invertible".  Corrected statement now in
`THEOREM.md`: if any of **$-s,-u,-v$** is not an eigenvalue of $P$ (i.e.,
$P_t=P+tI$ is not singular at that slope), then $P_t$ is invertible on $V$,
so $|P_t(G)|=|G|$ and an outer cap forces $h\le1$.  The nontrivial case is
that all three numbers $-s,-u,-v$ are eigenvalues of $P$.  This is consistent
with $P=\operatorname{diag}(0,-1,-2)$: its eigenvalues are $0,-1,-2$, so
$-t\in\operatorname{spec}(P)$ exactly at $t\in\{0,1,2\}$.

## C2. Old-profile conclusion for $r\notin\{s,u,v\}$ (Theorem C.3)

The unqualified assertion that every coordinate is non-killed, $x_r=h$,
$H(Z_r,W_r)/d_M=5/2+o(1)$ and $w_r=o(1)$ is **not** valid when $-r$ is an
additional eigenvalue of $P$ outside $\{-s,-u,-v\}$: then $P_r$ kills the
nonempty block $E_r$.  Corrected statement in `THEOREM.md` restricts the
non-killing/old-profile conclusion to
$$-r\notin\operatorname{spec}(P)
\quad\left(\text{equivalently }r\notin\{-\mu:\mu\in\operatorname{spec}(P)\}\right).$$
When $-r\in\operatorname{spec}(P)$ is an additional eigenvalue, the
non-killing argument and old-profile formula are explicitly **not** claimed;
a separate killed-block analysis is required.  (The explicit box in
Theorem D has $\operatorname{spec}(P)=\{0,-1,-2\}$, so its $r=3$ test does
satisfy $-r=-3\notin\operatorname{spec}(P)$ and the old-profile calculation
there is unaffected.)

## Replay after corrections

Commands executed from this directory (all exit 0, stderr empty):

```bash
python3 rational_product_box.py > rational_product_box.out 2> rational_product_box.err
python3 shearer_subset_check.py > shearer_subset_check.out 2> shearer_subset_check.err
python3 three_slope_counterexample_M12.py > three_slope_counterexample_M12.out 2> three_slope_counterexample_M12.err
python3 three_slope_counterexample.py > three_slope_counterexample.out 2> three_slope_counterexample.err
python3 linear_torsion_check.py > linear_torsion_check.out 2> linear_torsion_check.err
python3 m2_locus_box_fast.py > m2_locus_box_fast.out 2> m2_locus_box_fast.err
```

The exact finite failure at $L=3$ is preserved
(`cap*logM - H(Z,W) = -0.058138682641 < 0`, `w=0.306873278571 < 1/3`), and the
non-closure scope is unchanged: the rational boxes fail outer caps outside the
three special slopes; the 62/12 three-slope counterexample fails outer caps
outside $\{0,1,2\}$; no full-premise adverse sequence or Green-37 proof is
claimed.
