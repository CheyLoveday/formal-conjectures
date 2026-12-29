# Round-11 lead review corrections and reading boundaries

This notice is part of the accepted evidence. It distinguishes repairs made by
members before resubmission from limitations that remain in the cited source
artifacts. It does not alter member bytes and grants no admission.

## Repairs resubmitted and accepted

- **m1/d16:** the value-set proof originally passed from an open fibre to a
  degree-bounded closed fibre without justification. The accepted revision
  counts only closed-fibre components meeting the nonzero-minor locus. The
  normalized limit display was also corrected.
- **m2/d6:** the left-tail lemma mixed normalized $M$-exponents with bit-scale
  thresholds. The accepted revision uses $M^{R-t}$ and $M^{-t+\delta}$
  consistently and retains the factor $4$ from $a_o>1/(4N_o)$.
- **m7/d8:** invertibility of $P+tI$ is governed by $-t\notin\operatorname{spec}(P)$,
  not $t\notin\operatorname{spec}(P)$. The general old-profile claim for a new
  slope $r$ is restricted to $-r\notin\operatorname{spec}(P)$; additional killed
  eigenspaces are not analyzed.
- **m11/d2:** the first submission reversed the collision/max-atom inequality,
  omitted constant fibre entropy from a Jensen equality condition, and mixed a
  $J_s$-only legal fibre with the full $(J_s,J_v)$ fibre. The resubmission uses
  $T_r^2\le\mathbb E\mathcal C\le T_r$, the correct equality conditions, and the
  full-$J$ nested-set identity.
- **m14/d13:** the first submission inferred $q\to2$ and non-realization of
  $\mathrm{Sat}(3/2)$ from finite values and omitted scale/bounded-height
  hypotheses in a product corollary. The resubmission marks all such limits
  undetermined and adds $|R'|\ge2$ and $\log(m_2/m_2^\circ)=o(\log m)$.

## Mandatory exclusions when reading m11

1. Corollary 9 is exact at **$K_r=0$**. It does not prove eventual singularity
   of $\mathcal N_r$ from asymptotic $K_r\to0$. Quantitative stability is open.
2. In Proposition 13, the within-$J$ posterior satisfies
   $|L_J|\pi_{o,J}\in(1/4,4)$, not $[1/2,2]$. The used divergence bound
   $D_J<2$ follows from $\max\pi_{o,J}<4/|L_J|$ and remains valid.
3. The popular-pencil-sumset exponent paragraph is heuristic, not a certified
   consequence. The accepted G1 statement is the exact nested-set identity and
   its $O(\log\log N)$ equivalence.

## Mandatory exclusions and corrections when reading m14

1. One revised P3 sentence says $|P_1|=p^2(p^2+p-1)$ for the $p$-box. That is a
   typo and is **not accepted**. The proof, exact enumeration and outputs give
   $$|P_1|=p^2(p^2-p+1),$$
   hence $63$ at $p=3$ and $525$ at $p=5$.
2. The engine's $x_r$ uses an unweighted-walk histogram while $H(W)$ and
   $H(Z,W)$ use genuine walk masses. Consequently the displayed $K_r$ mixes
   incompatible weights and is excluded. `verification_marginal_weight_control.py`
   independently gives genuine $H(Z)=4.394449154672438$ versus unweighted-walk
   $H(Z)=4.3900139714558355$ at $p=3$.
3. `E log L_o` is explicitly unweighted and is not accepted as the genuine
   entropy-weighted fibre statistic. The accepted numerical quantities are the
   mass-weighted $H(U\mid O)$, $H(O)$, $w_r$ and $T_r$ diagnostics.
4. Finite values through $L=5$ (and pairs-only $q$ through $L=6$) determine no
   asymptotic $q,x_1,y$ limit and neither prove nor refute a balanced-box
   $\mathrm{Sat}(3/2)$ realization.

## Review independence

The lead wrote none of the primary member artifacts and reviewed them as a
non-author. The attempted separate referee/monitor cohorts returned incorrect
limits, were stopped and excluded, and supplied no evidence. Therefore this is
lead-led non-author review and deterministic custody, not independent
fresh-context model review, mathematical admission or release certification.
