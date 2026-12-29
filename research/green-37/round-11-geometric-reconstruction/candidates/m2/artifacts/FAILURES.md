# Preserved failures and corrections (m2 / d6)

Recorded so that no failed check is silently converted into a pass.

1. **Tool-direction registration duplicate (procedural).** Two earlier
   direction drafts for m2 were refused by the board as duplicates of d1 and
   d4.  The finally registered direction is d6 (dyadic/adverse-fibre controls
   via scale-by-scale entropy increments).  No mathematical artifact was
   produced under the refused drafts.
2. **Search script import / dimension errors.** The exploratory
   `work/compute_stats.py` first failed on the one-dimensional Q=105 lines
   because its vector helpers assumed coordinate pairs (`IndexError`); it was
   made coordinate-generic.  A trial at $r=2$ on the Q=105 graph raised
   `ZeroDivisionError` because $r=u=2$ is excluded by the source hypothesis;
   $r=2$ is not an available base and was replaced by $r=3,4,-1$.  These were
   development diagnostics, not theorem checks.
3. **First main-control run failed one assertion.** The 216-line graph was
   asserted to have $T_r=13/18$ at both $r=1$ and $r=-2$.  The actual exact
   values are $13/18$ at $r=1$ and $8/9$ at $r=-2$ (the latter matches the
   round-09 cross-fibre control).  The assertion was corrected to the two
   exact values; no inequality or mathematical condition was weakened.
4. **Same-J polarity in another member's finding.** Board d1/f1 as first
   posted claimed $T_r^{(J)}\le T_r$.  The correct direction is
   $T_r\le T_r^{(J)}$ (summing per-bin maxima over several bins exceeds the
   maximum over the union); an exact rational countermodel (Q=105, $r=3$:
   $T_r=104603/116480<T_r^{(J)}=4307/4480$) is in
   `work/dyadic_controls.out`.  This was reported on the board (finding f3);
   d1's later f8 acknowledged and corrected the direction.  The valid chain
   $T_r^2\le\mathbb E C\le T_r$ was unaffected.
5. **Theoretical-document typo.** An earlier draft of Lemma 2.1(4) contained a
   placeholder $\Theta_{o,j}/N_L?$ and an imprecise same-J atom display.
   It was replaced by the exact formula
   $\max_{\xi\in(o,j)}\pi_o(\xi)
   =2^{-(j-j^*(o))}\Theta_{o,j}/N_o$ and the matching brackets; the control
   script verifies the final formula's brackets on every output.
6. **Rigorous-log interval reminders.** All asymptotic/exponent comparisons
   in the final artifact are certified by outward rational intervals from the
   atanh series.  Float displays in the output are diagnostics only.  The
   finite-field $p=3$ chain is explicitly labelled finite-field and is not
   offered as a rational or full-premise counterexample.  The Q=105
   strictness certificate is a fixed-roster finite control, not a
   $\mathrm{Sat}(h)$ realization and not a Green-37 counterexample.

7. **Judge-flagged normalization error in Lemma 4.3 (corrected).** An earlier
   version of Lemma 4.3 stated the left-tail consequence with normalized
   $R,\delta,t$ but displayed bit-scale thresholds $2^{R-t}$ and
   $2^{-t+\delta}$.  This mixed the normalized target exponent with base-2
   bit counts.  The lemma is now rewritten in one convention: for normalized
   $R,\delta\ge0$ and $T_r\le M^{-R+\delta}$,
   $\Pr(a_{O_r}\ge M^{-R+t})\le M^{-t+\delta}$,
   $\Pr(N_{O_r}\le M^{R-t})\le4M^{-t+\delta}$ and
   $\Pr(L_{O_r}\le M^{R-t})\le4M^{-t+\delta}$ for every real $t\ge0$; the
   bit-scale translation $\mathsf R=R\log_2M$, $\mathsf t=t\log_2M$ is
   stated separately.  Corollary 5.1's sharp-profile paragraph was likewise
   made explicit in bit-scale thresholds $T,w_r,\delta,\tau$ while retaining
   $R=8/15$ as the normalized exponent.  The deterministic control script and
   output were re-run unchanged after the correction (exit 0, empty stderr,
   identical SHA-256); the summary/report tail references were updated to
   $M^{R-t}$, $M^{-t+\delta}$.  No theorem, bracket, or (MB) conclusion
   changed; the scoped non-closure boundary is unchanged.
