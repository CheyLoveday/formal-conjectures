# Round 09 — cross-fiber attack

## Final status

The bounded round is complete. Six primary reports were accepted only within
their stated mathematical scopes. **No uniform below-cubic proof and no exact
full-premise counterexample was found. Green 37 remains open.** The primary
swarm's administrative `solved` state means only that its six scoped reports
were judged.

Attempt `um-0352a17aae63de2c6685654b4b11654216c8fd94541ce543841d068eb2735ec7`
used primary `smy69ddkf`, shadow `smy69dur7` and monitor `smy69e9ev`; see
[LAUNCH.md](LAUNCH.md) and [CLOSEOUT.json](CLOSEOUT.json). The shadow exhausted
140 model calls without submitting and received no administrative acceptance;
its complete non-author review is preserved. The monitor exhausted without
submitting and is likewise unaccepted. Neither was restarted.

The exact remaining target for $3/2\le h<\alpha$, under the separately imposed
$\mathrm{Sat}(h)$ hypothesis, is still

$$H(Z_r,W_r)\le h+\frac{2h-2}{h}+o(1),$$

or equivalently $w_r\ge R(h)+o(1)$ with $R(h)=2(h-1)^2/h$. At $h=5/3$, the
required values remain joint cap $37/15$ rather than $5/2$, reverse exponent
$8/15$ rather than $1/2$, and sharpest-profile $K_r\ge1/30$ rather than $0$.
The saturated endpoint $h=\alpha$ is not below-cubic closure.

No canonical file was edited. No SnakeMath normalization, dry-run, application,
journal write, admission, release or owner acceptance occurred.

## Primary results and actual verification

| Member | Accepted bounded result | Verification and exact boundary |
| --- | --- | --- |
| m1 | Exact two-walk cross-$U$ collision and same-$Y$ meeting law; sufficient output-weighted criterion; exact coordinate adverse law | Fresh lead replays passed byte-identically in 5.02 s and 57.30 s with empty stderr, covering 46,656 walks, 219,816 ordered same-$Y$ pairs and 262,144 coordinate rows. The global domination premise is unproved. Read [R9-M1-01](issues/03-m1-domain-and-necessity-wording/README.md). |
| m2 | Exact prime-field period/coset collapse under its global measurability and graph-entropy hypotheses; finite graph countercheck | Lead and shadow $p=5,7$ controls passed. The local graph is at $h=3/2$ and fails away-from-base outer caps; no rational/approximate transport or moving-$q$ conclusion follows. |
| m3 | Corrected shared-$U$ two-page entropy obstruction; both pages retain the old cap | The 353-state lattice and conservative eliminations certify the encoded inequality on all $353^4=15,527,402,881$ ordered closed quadruples, not by individual enumeration. Corrected legacy replay passed 2,822,086 checks. Entropy assignment only; see the C3c source-note erratum below. |
| m4 | Two-base entropy-polytope obstruction with seven cross-chain $q$-caps | **Only the full pair-reclosed artifact is accepted.** All 209,843 rows pass; the original table omitted two recovery maps and is invalid as written. No probability law or graph realization. |
| m5 | Exact feasible variational segment through the same old-cap face | **Only the full pair-reclosed artifact is accepted.** All 419,686 endpoint rows and maximal-step controls pass. This rules out local stationarity inside that polytope, not the global target. |
| m6 | Explicit 1024-line graph in $\mathbb F_5^6$ with genuine rational chain masses, 12 orientations and four nonzero coefficients | Artifact hashes and exact JSON endpoints passed. The retained full replay is byte-identical with empty stderr; a fresh separate maximizing/posterior replay passed in 1.08 s. Every encoded orientation fails saturation. Fixed finite certificate only, not a counterexample. |

Exact member bytes, corrections, hashes and scoped verdicts are indexed in
[candidates/manifest.json](candidates/manifest.json) and
[candidates/lead-verdicts.json](candidates/lead-verdicts.json).

## The new exact cross-fiber law

For two independent genuine walks, on the campaign domain $r\notin\{s,u\}$,
put $O_r=(Z_r,Y)$, let $\delta$ be the full-walk diagonal and let $\Gamma_r$
be output-collision mass with $U\ne U'$. Then

$$C_r=\Pr(O_r=O_r')=\delta+\Gamma_r.$$

On each occurring output $o$, with $p_o=\Pr(O_r=o)$ and $\delta_o$ the same-$U$
collision mass, the genuine full-walk posterior and induced $U$-posterior have
the same collision probability:

$$p_o^2=\delta_o+\Gamma_o,\qquad
\mathcal C_o=\frac{\delta_o}{p_o^2}=1-\frac{\Gamma_o}{p_o^2},
\qquad
\mathbb E\mathcal C_{O_r}=1-\sum_o\frac{\Gamma_o}{p_o}.$$

All same-$Y$ ordered pairs partition disjointly into the diagonal, same-$U$
meeting at $s$, no finite meeting, or one unique finite cross-$U$ meeting.
This keeps out-of-roster meetings explicit rather than losing them in a height
average.

A sufficient new input would be uniform output-weighted domination

$$\frac{\Gamma_o}{p_o^2}\ge1-M^{-R(h)+o(1)}
\quad\text{on genuine output mass }1-o(1).$$

It implies $w_r\ge R(h)+o(1)$, the joint cap and the weighted legal-walk count.
It is sufficient, not necessary. **Large** Shannon conditional entropy need not
imply small collision probability; old unweighted upper collision budgets have
the wrong polarity. Neither the domination inequality nor a direct Shannon
substitute was proved.

The separate $2^{18}$-row coordinate probability law satisfies its displayed
saturated scalar entropies and conditional independences but has

$$I(A;D\mid T)=1\ \text{bit}=\frac16$$

in campaign normalization. It exactly refutes the period-to-fresh-product
shortcut. It is not an algebraic pencil graph or a full-premise counterexample.

## The bounded nonlinear graph certificate

The m6 graph has three 64-value projections, unique directions, exact recovery
checks and genuine sampled-walk posterior laws. Rigorous outward rational
entropy intervals prove, over all 12 orientations and four coefficients,

$$q\le\frac{479702413947}{250000000000}
=1.918809655788<2,$$

and independently

$$y\ge\frac{1881181721243}{1000000000000}
=1.881181721243>\frac53.$$

Thus this candidate cannot meet $\mathrm{Sat}(5/3)$ anywhere in its encoded
domain. Its high joint entropy and low reverse exponent do not refute the target
because the saturation antecedent fails. Moving heights, the global moving-$q$
supremum and $J$-stratification are not modeled.

## Mandatory errata and preserved failures

- [R9-M1-01](issues/03-m1-domain-and-necessity-wording/README.md): $W_r$ is
  defined only for $r\notin\{s,u\}$; an extension to $\rho=u$ must use
  $O_u=(X,Y)$ directly. The necessity wording must say **large** Shannon
  conditional entropy need not imply small collision probability.
- [R9-M4/M5-01](issues/01-full-recovery-closure/README.md): the original tables
  omitted both $(W,Y)\to Z$ and $(S,Y)\to T$. The first partial repair was also
  incomplete. Use the 51-class `*_reclosed.py` artifacts, not the originals.
- [R9-M3-02](issues/02-c3c-dfz8-source-note/README.md): direct extraction shows
  the pinned C3c PDF already uses DFZ-8 coefficient 1. The claimed PDF typo does
  not exist; the mathematical certificate is unaffected.
- Inherited [R8-M2-02](../round-08-legal-support/issues/03-full-recovery-closure/README.md):
  the original round-08 m2 table omitted $(W,Y)\to Z$; use its reclosed replay.
- Inherited [R8-M3-01](../round-08-legal-support/issues/02-m3-sharp-ss-polarity/README.md):
  the reverse small-sum bound requires the explicitly stated sharp certificate.

Original artifacts and failed checks remain preserved beside the corrections.
An accepted repaired certificate does not retroactively validate the original.

## Exact remaining global obligation

The first missing implication is still

$$\text{outer caps + moving-height uniformity + moving }q\text{-maximality}
\Longrightarrow
\text{typical-output cross-}U\text{ domination},$$

or a direct uniform Shannon estimate replacing that conclusion. The finite
entropy closures still permit the old cap, the nonlinear graph fails saturation,
and exact period/product transport collapses under its global hypotheses. None
supplies the fixed $1/30$ improvement at $h=5/3$.

A further attack needs a genuinely defined mixed cross-page scalar or global
graph observation with valid moving-height/global-$q$ and genuine-posterior
transport. Another same-base tensor, scalar-LP, period-product or entropy-only
reformulation would repeat a checked obstruction rather than address this gap.

## Verification and custody boundaries

- Fresh closeout replays: m1 `controls.py` and `period_counterexample.py`, and
  m6 `shadow_check.py`, all exited 0 with byte-identical output and empty
  stderr. The m6 eight-artifact hash manifest also verifies.
- Earlier lead full replays for m2–m6 and the reclosed m4/m5 certificates are
  retained under this directory; they were not all rerun during closeout.
- The [unsubmitted shadow review](candidates/shadow-m1/review.md) is non-author
  evidence whose recovery and source corrections the lead independently checked;
  it has no administrative acceptance.
- The [monitor disposition](candidates/monitor-disposition.json) is
  `NO_SUBMISSION_NO_VERDICT`. Its narrative ledger ends before the final
  submissions, while its polling records extend later; both are partial custody,
  not mathematical review.
- No repository-wide test suite, asymptotic graph computation or Lean build was
  run during closeout. The canonical file remains SHA-256
  `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f`,
  and `Green37.green_37_lower_bound` still contains `sorry` at source level.
