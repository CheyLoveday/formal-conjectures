# Round-10 shadow review (m5, d5): non-author referee proof audit of attempt um-1d3f50c14e016013b66de4f99333421af4acb02d59d936190738379cbc8fa4f8

Reviewer: swarm smy7q9lom member m5 (z-ai/glm-5.4), direction d5. Status: FINAL at cutoff 2026-12-28T22:31:45Z, re-checked at 22:42:43Z with no new primary bytes (`cutoff.ts`). The primary swarm smy7q8r7q had been
inactive since 21:56Z (no new artifact or transcript write for 35 minutes; 7 of 10 members wrote
residuals, m7/m8/m9 wrote nothing). Exact bytes reviewed are in `primary_hashes_at_cutoff.sha256`.

## 1. Independence record

Pre-contact derivation: `precontact_derivation.md`, sha256
`c79d3085ed0671fdc5cc29eec35af8f189b2032e48ec843d620e8281b5d81dd0`, stamped 2026-12-28T20:57:25Z
(`precontact.ts`, `precontact.sha256`), posted on the board as finding f9 before any primary file was
opened. Inputs were only the brief, the campaign Mathfile/LAUNCH, the prior-round READMEs (round-05,
08, 09), round-09 m1 `cross_fiber_collision.md` and Davis's pinned `strict.md`
(sha256 b377f4fc…61a3f0c). The budget was derived from Davis's two cuts, not from any summary.

Independence limitations (stated plainly):
* I had read round-09 m1's chain definitions and collision law, so the recovery list in my derivation
  is not independent of that prior-round text; the budget arithmetic and the "every available $r$
  attains the max" consequence are my own derivations from `strict.md`.
* I read primary transcripts (untrusted JSONL) only to learn which member was writing what; no
  mathematical claim taken from a transcript is treated as evidence.
* I cannot replay an asymptotic Sat(h) sequence; nobody has exhibited one. All finite checks here
  are law/identity checks, not saturation tests.

## 2. Target, re-derived (exact fractions checked by `precontact_check.py`)

$$H(Z_r,W_r)=H(O_r)=(3h-2-w_r)\log M,\quad w_r=H(U\mid Z_r,Y)/\log M,\quad
\text{target}\iff w_r\ge R(h)=\frac{2(h-1)^2}{h}.$$
Old cut: $z_0=1/(h-1)$, $H(Z_r\mid Y)\le b=1+z_0-h=\frac{h(2-h)}{h-1}$, $w_r\ge a-b$ with $a=2h-2$.
At $h=5/3$: $R=8/15$, budget $37/15$ (old $5/2$), $b=5/6$ (target $a/h=4/5$), deficit
$\delta(h)=-\frac{h^3-4h+2}{h(h-1)}=1/30$ (zero at $h=\alpha=1.6751308705666$), $\Delta(h)=2/15$.
Structural consequence used below as a referee test: Davis's transport (2) applied to $A$ given $Y$
gives $\max_{r}H(Z_r\mid Y)\ge a/h$ for SOME available $r$; the target says every available
$r\notin F\cup\{s,u\}$ attains this. A proof that only re-derives the max at one $r$, or bounds
$H(P_r(A),W_r)$ by the sum of individual caps, cannot gain the $1/30$.

## 3. Referee table (per primary artifact; status of each step: PROVED / ASSUMED / GAP)

### m5 `source_transfer_residual.md` (sha256 58ff5595a8b533399380f6ae9dcf395a060715ad587a6c69baa1642797e2c5f2 at review time; first version da86ab38…c9047) — scoped residual, NOT closure

| Step | Claim | Referee status |
| --- | --- | --- |
| Thm 2.1 (Eriksson 3.1) $3H(\mathsf X,\mathsf Y)+H(\mathsf D)\le2H(\mathsf X)+2H(\mathsf Y)+2H(\mathsf S)+H(\mathsf A)$ | copy-lemma proof: two submodularity steps | PROVED. I re-derived both: $H(k)\le I(\mathsf Y,\mathsf t;\mathsf s,\mathsf u)$ by data processing since $k=f(\mathsf Y,\mathsf t)=g(\mathsf s,\mathsf u)$; recoveries are integral (no halving). Numerically true on 45 random laws over $\mathbb Z_n$ incl. torsion (`check_eriksson.py`, min slack $>0$). |
| Thm 3.1 transport $3H(A,D)+t_{\nu-\mu}\le2t_\nu+2H(D)+2t_{\nu+\mu}+t_{\nu+2\mu}$ | substitute $E=(Z,U+\nu D),F=(0,\mu D)$ | PROVED (finite, exact). Holds on my own genuine 48-line chain (649 walks) at 12 slope pairs, min slack 9.17 nats (`genuine_chain.py`); replay of their controls byte-identical. |
| (3.2) Sat normalisation $H(A,D)=3h-2$, $H(D)=h$ | needs unique directions ($D\leftrightarrow C$) | PROVED given the premise. |
| Direct substitution gives $31/6>5/2$ | arithmetic | PROVED ($6-5h+3\cdot5/2=31/6$, $+8/3$ over old cap, $+27/10$ over target). Honest: worse than old cap. |
| (6.1),(6.2), $1/18$, $8/5$, $1/15$ | Davis lifting needs $a=hb^*$ | PROVED (exact fractions reproduced). |
| Tao BSG shortfall $(h-1)/2=1/3$ | $H(X+D)=h\le(1+h)/2$ fails | PROVED. |
| "New mixed cross-page information?" | relation couples four slopes | YES it is a genuinely mixed finite relation, but it is an entropy inequality (copy-lemma type) and yields no gain. |
| Closure | — | NOT CLAIMED. First missing implication correctly stated. |

### m6 `posterior_bsg_obstruction.md` (sha256 101c092a5916e3d293ef9098795190e3047bf3c17eaf9fdf19b5b8613f5b547d) — bounded obstruction, NOT closure

| Step | Claim | Referee status |
| --- | --- | --- |
| Thm: on each $O$-fiber $U,A,X,D$ pairwise information-equivalent, $I(A;D\mid O)=H(U\mid O)=w_r$ | deterministic recoveries | PROVED (my re-derivation; confirmed on all 635 fibres of my chain, max deviation 0.0, `check_m6.py`). |
| Posterior copies lose weak dependence ($I(X;cD\mid O)=w_r$) | follows | PROVED. |
| $J_r=I(U;W\mid Z)\le2-h-H(Z)+(2h-2)/h$ | equivalent target form | PROVED: $J_r=h-x_r-w_r$, and $h-R(h)=4-h-2/h=2-h+(2h-2)/h$. |
| Development failures | preserved in failures.md | honest; final replay exit 0 (their report). |
| Closure | — | NOT CLAIMED. |

### m4 `linear_old_cap_realization.py` (sha256 e3f8ca464997743482f347a8fba57103da316fb0dc47432a2cc1a0a678d42d3f) — abstract linear law attaining the old cap

| Claim | Referee status |
| --- | --- |
| Uniform law on $\mathbb F_2^{18}$ with $H(A)=H(D)=H(Y)=10$, $H(U)=H(V)=H(X)=H(Z)=6$, $H(X,V)=12$, $H(A,D)=18$, $H(Z,W)=15$, $H(U\mid Z,W)=3$ bits: Sat(5/3) scalars with $w_r=1/2$, $K=0$ | PROVED by replay (stdout and JSON byte-identical to primary, exit 0). Not an independent reconstruction: I reran their rank code. |
| Scope | correctly stated: abstract linear law, no geometric graph / moving heights / global $q$. NOT a counterexample. |
| Referee use | HOSTILE CONTROL: any proof whose every step is an information inequality or linear recovery that this law also satisfies cannot conclude $w_r\ge8/15$. A valid proof must identify the premise this law violates. |

### m4 `residual.md` + `linear_two_base_realization.py` (sha256 153c18be…16ad7 / fd91956b…a3938; output ed705c3d…9ccd5) — two-base linear law, bounded adverse theorem, NOT closure

| Claim | Referee status |
| --- | --- |
| Explicit probability law on $\mathbb F_2^{18}$, linear images, with $A,U,V,D,X,Z,T,Y,W,S,E$; two distinct bases $O_r=(Z,W)$, $O_t=(T,S)$ both with $H=15$ bits, $I=0$ ($K=0$), $w=3$ bits $=1/2$; all scalar Sat(5/3) values, $H(X,V)=12$, 7 cross-$q$ caps, 62 Markov rows $I(G;D\mid U)=I(G;D\mid V)=0$, $(W,Y)\to Z$, $(S,Y)\to T$ | PROVED. Independently recomputed from the vector list in the report with my own rank routine: all 33 stated ranks match, all 62 Markov rows give $I=0$, $I(A;D\mid U,V)=0$, $2^{18-15}=8$ walks per output with $H(U,O)=18$ (so 8 distinct $U$ per output), $K=0$ on both bases, $W\subset(U+D)\cap(Z+Y)$ (`check_m4_twobase.py`). Replay byte-identical, exit 0, empty stderr. |
| Posterior: $p_o=2^{-15}$, $\delta_o=2^{-33}$, $\Gamma_o/p_o^2=7/8$, sufficient threshold $2^{-16/5}$ | PROVED by arithmetic. |
| "No pure Shannon/non-Shannon/copy-lemma deduction from this interface yields the $1/30$" | PROVED as a logical consequence (every information inequality holds on any probability law). Honest scope: abstract, no geometric graph, moving heights or global $q$. NOT a counterexample. |
| Referee use | STRONGEST hostile control so far. Any closure proof must use a premise false in this law and must say which (candidates: geometric legal support; rational-coefficient relations across ≥3 bases; moving roster). |

### m3 `conditioned_q_residual.md` (sha256 700b3606…71d6b; controls 45788cc1…8f91, replay byte-identical) — bounded theorem + obstruction, NOT closure

| Step | Claim | Referee status |
| --- | --- | --- |
| (1.1) $b_r+w_r=a_Y$, (1.2) $H(Z_t\mid O_r)=w_r$ for every $t\ne r$, (1.3) $H(Z_r,Z_t\mid Y)=a_Y$ | recoveries | PROVED (my re-derivation: two distinct projections recover $A$, then $Y$ the walk). |
| Conditioning on an output makes Davis's transport degenerate to $w_r\le\gamma w_r$ | consequence | PROVED. Matches my pre-contact observation in dual form: with $W=Y$ the transport only gives $\max_t b_t\ge a/h$ at SOME $t$. |
| (2.1)–(2.3) target $\iff b_r\le a/h$, $b_{\rm old}-a/h=-F(h)/(h(h-1))$ | algebra | PROVED (same as my $\delta(h)$). |
| Prop. 3.1 (output-only virtual line $\Leftrightarrow O_r$, residual $w_r$) | trivial recovery | PROVED. Wording defect (also noted by d4/f30): the section heading says such lines "cannot retain the reverse posterior", but the proposition itself shows $H(\Xi\mid L)=w_r$, i.e. the posterior is retained; what fails is that $L$ is no new observation. |
| Thm 4.1 (direction-injective linear pencil: $P_\tau(L_\xi)$ determines $\xi$ for all but $\le\dim\mathcal W$ rational $\tau$) | $\det(\mathsf L+\tau I)$ monic | PROVED (I checked the decomposition $\mathcal E=\operatorname{im}F\oplus K$ and that $\mathsf L+\tau I$ invertible recovers $F_0\xi$). Conclusion "no non-full moving roster for fixed linear enrichment" follows. |
| Closure | — | NOT CLAIMED. |

### m1 `residual.md` (sha256 eb7187c3…2136; controls replayed byte-identical after mirroring its relative source path) — necessary condition, NOT closure

| Step | Claim | Referee status |
| --- | --- | --- |
| Thm 1: with $T>w$, $\delta=T-w$, $\tau=T-\delta/2$: $\Pr(H_o\le\tau)\ge\frac{\delta}{2T-\delta}$; there $\mathcal C_o\ge2^{-\tau}$, $\Gamma_o/p_o^2\le1-2^{-\tau}$, $\max\pi_o\ge2^{-\tau}$ | $w\ge(1-\Pr\mathcal G)\tau$; Rényi-2 $\le$ Shannon | PROVED (hand check of each inequality; polarity is the legitimate small-entropy$\Rightarrow$large-collision direction). |
| Asymptotic constants $1/31$, $31/60$, $31/10$ | arithmetic | PROVED exactly. |
| §5 step 2, identity $I(Z_r;U\mid W_r)=H(Z_r,W_r)-h$ | — | **FALSE** (independently found here; also flagged by d3/f20 and verified by d4/f33). Correct: $I(Z_r;U\mid W_r)=H(U\mid W_r)-w_r=2h-x_v-z_r-w_r$ (needs $z_r=1$ to agree, but the old profile used in the same report has $z_r=3/2$). Counterexamples: my chain $0.296$ vs $2.34$ nats; m4's Sat(5/3) law $2$ bits vs $5$ bits (`check_m1_identity.py/.out`). Side remark only; Thm 1 and the "no closure" conclusion are unaffected. The companion $I(Z_r;U)=x_r+1-h$ is correct. |
| Closure | — | NOT CLAIMED. First missing implication restated as exclusion of fixed-mass diagonal-dominated reservoirs. |

### m2 `adversary_residual.md` (sha256 93bfc8c1…d710; control 5e3f16dd…; outputs p3 5f19f9c7…, p5 6355110c…) — finite-field adversary family, NOT a counterexample

| Claim | Referee status |
| --- | --- |
| Family in $\mathbb F_p^5$: $P_0=(0,0,l,m,n)$, $d=(a,b,-l/2+am+bn,-m,-n)$; direction unique; $H(P_0)=H(P_1)=3\log p$, $H(P_2)=4\log p$ | PROVED by hand re-derivation (decoders as stated). |
| Chain $s=0,u=v=1,r=2$: $p^9$ equally likely walks; $q=2-\frac1{3p^2}$; $H(Y)=5\log p+O(1/p)$; $p^8$ outputs each with exactly $p$ legal walks (free $l$); $H(Z,W)=8\log p$, $w_r=1/3$; violation $1/5$ | PROVED by hand re-derivation of each count (off-diagonal multiplicity $p$ at $p^{-6}$, diagonal $p^2$ at $p^{-5}$; output decoding leaves only $l$ free). Not replayed by me. |
| Scope | CORRECT and decisive: $H(P_2)/\log M=4/3$ violates the outer cap at the very slope $r=2$ where the violation is measured, so $r=2\notin F$ cannot hold in an extremal sequence; the $q$ value is for one triple, not the moving supremum; finite field, not rational growing-height. "Failed-saturation" in the outer-cap sense; NOT a counterexample. Referee addition: for $t\notin\{0,1,2\}$, $P_t=(ta,tb,l(1-t/2)+t(am+bn),(1-t)m,(1-t)n)$ recovers $(a,b,m,n,l)$, so $H(P_t)=5\log p$ (exponent $5/3$); the only exponent-$\le1$ projections are at $t=0=s$ and $t=1=u=v$. The family violates the extremal premise at every slope other than the two chain parameters. |

### m10 `residual.md` (sha256 2c11f0a3…fa664; checks daaeb4f2…/8f8bf722…) — adversary blueprint, NOT closure/counterexample

| Claim | Referee status |
| --- | --- |
| Thm 1: an extremal sequence at exponent $h$ refutes $SD(R,\beta)$ for every finite $R$ and $\beta<h$ | translate $R+c_*$ avoiding $F$; $M'\le M^{1+o(1)}$, $M'\ge\sqrt{|G|}$, $\log|G|\ge\frac{h+\beta}{2}\log M'$ | PROVED (hand check of each inequality). Consequence stands: a full-premise counterexample at $h\ge3/2$ requires an extremal sequence at exponent $\ge3/2$, i.e. refutes $SD(1)$; with Katz–Tao $SD(\alpha)$ the range is $[3/2,\alpha]$. |
| Prop. 3: Green–Ruzsa squares graph has effective height $1+O(1/\log r)$ | $\log M_r(T_r)\le\log Q-0.128r+O(\log r)$ | PROVED after one repair (also d4/f32): the text uses only the upper bound on $\log M_r$; a lower bound is needed, e.g. $M_r\ge|P_0(G_r)|=\sigma_Q-1\ge Q2^{-r}-1$ giving $\log M_r\ge\log Q-O(r)$, hence $\log|G|/\log M_r=1+O(r/\log Q)=1+O(1/\log r)$. Minor, repairable. Sweep is theirs, not rerun by me. |
| Thm 4 (ten identities) incl. $I(Z_r;Y)=K_r+H(Y)-H(W_r)$, $K_r=I(Z_r;U)-I(Z_r;U\mid W_r)$ | chain rule | PROVED (hand). Item 5 is consistent with my correction of m1's identity ($I(Z_r;U\mid W_r)=x_r+1-h-K_r$). |
| Prop. 5: a violation forces $x_r>1-\delta(h)$, $z_r>z_0-\delta(h)$, $0\le K_r<\delta(h)$ | algebra | PROVED; agrees with my $\delta(h)$ and with other lanes' windows. |
| Not checked by m10 | $(S,Y)\to T$ | honestly declared; not used there. |

### Other primary files seen (probes only, no mathematical claim audited)
m1 `necessary_diagonal_control.*`, `restrict_search*`; m2 `ap_difference_basis*`, `rational_probe*`; m6
`closure-notes.md` (sha256 f37add55…f1012, honest notes, "no positive closure"); m5 `recovery_reclosed.py`
(rerun of the round-09 reclosed two-base certificate, 209,843 rows).

## 3b. Referee checklist for any later closure proof (each item is backed by a check above)

A proof of $H(Z_r,W_r)\le h+(2h-2)/h+o(1)$ under Sat(h) must pass ALL of the following; each
failure mode below is witnessed by an object I verified.

| # | Requirement | Witness of failure if omitted |
| --- | --- | --- |
| C1 | Bound $H(Z_r\mid Y)\le a/h+o(1)$ (or $w_r\ge R(h)$) for EVERY available $r\notin F\cup\{s,u\}$, not a maximum over a roster. Davis's transport (2) with $W=Y$ already gives $\max_rb_r\ge a/h$ at SOME $r$; conditioning on an output makes it degenerate to $w_r\le\gamma w_r$ (m3 (1.2)). | Any argument ending in "$\max$" or in a one-base bound. |
| C2 | State which premise fails in m4's two-base linear law (sha256 153c18be…), which satisfies the Sat scalars, both recoveries, 62 Markov rows, cross-$q$ caps and an exact posterior with $w_r=1/2$. | Every pure Shannon/non-Shannon/copy-lemma step holds there, so such a proof is refuted. |
| C3 | Use the outer cap $x_r\le1+o(1)$ at the slope $r$ (or genuine moving-$q$ maximality) non-trivially. | m2's family (sha256 93bfc8c1…) has $q\to2$, $y\to5/3$, $x_s=x_u=x_v=1$ and $w_r=1/3$ at $r=2$ where $x_r=4/3$. |
| C4 | $o(1)$ uniform in $r$ over Davis's smaller-height roster ($\log T'=o(\log T)$); quantifiers: for every extremal sequence obeying Sat(h), for every such $r$. | All primary finite controls are single-graph; no uniformity has been shown by anyone. |
| C5 | No inference from LARGE Shannon conditional entropy to small collision probability; output-weighted (not unweighted) collision bounds only. | The sufficient criterion is one-directional (Rényi-2 $\le$ Shannon). |
| C6 | $D\ne D'$ off-diagonal only for $r\ne u$; $W_u$ undefined; use $O_u=(X,Y)$. | At $r=u$ the two-walk decomposition fails. |
| C7 | Both $(W,Y)\mapsto Z$ and $(S,Y)\mapsto T$ used/checked; genuine sampled-walk posterior (with legal middle line), not an outer-membership model. | Abstract laws (m4) have no geometric legal support; output-only virtual lines lose the posterior (m3 Prop. 3.1). |
| C8 | The step must be new mixed cross-page/global information: an inequality that also holds on m4's law is not new information. | m5's Eriksson transport is genuinely mixed but yields $31/6>5/2$. |

## 4. Findings so far

F1. All constants in the three written primary artifacts (37/15, 5/2, 8/15, 1/2, 1/30, 5/6, 4/5,
    3/2, 1/18, 8/5, 1/15, 31/6, 8/3, 27/10, 1/3, 2/15) reproduce exactly from my pre-contact
    derivation. No artifact confuses $37/15$ with $5/2$ or $8/15$ with $1/2$.
F2. Seven primary members (m1,m2,m3,m4,m5,m6,m10) have written residuals; none claims
    the uniform joint cap or a full-premise counterexample. The attempt is, as of these bytes, NOT a closure.
F5. Adversary-side structural fact (m10 Thm 1, verified): any full-premise counterexample at $h\ge3/2$ requires an extremal sequence at exponent $\ge3/2$, which refutes $SD(1)$; the known all-slope construction sits at height $1+O(1/\log r)$. So the exact-counterexample alternative is at least as hard as refuting Katz--Tao's $SD(1)$.
F4. m1 residual §5 step 2 contains a false identity (see table); it is not load-bearing.
F3. Watch item (from an in-progress transcript, untrusted): primary m9 is considering the identity
    $H(Z_r,W_r)=h-1+Q(s;r,v)$. It is FALSE in general: on my chain the two sides differ by 1.20 nats,
    and in m4's Sat(5/3) linear law it reads $4+10=14$ bits against $H(Z_r,W_r)=15$ bits. If a final
    primary report uses it, that step is a GAP unless a new premise is shown to force it.

## 5. Final register (sha256 prefixes; full hashes in `primary_hashes_at_cutoff.sha256`)

| Member | Artifact | sha256 (16) | Nature | Closure? | Counterexample? |
| --- | --- | --- | --- | --- | --- |
| m1 | residual.md | eb7187c3215c164f | necessary diagonal-domination theorem | no (not claimed) | no |
| m2 | adversary_residual.md | 93bfc8c11034f229 | finite-field saturated-chain family | no | no (outer cap fails at $r$) |
| m3 | conditioned_q_residual.md | 700b36068b664eb7 | exact degeneration + pencil obstruction | no | no |
| m4 | residual.md (+ two linear laws) | 153c18be076a5a6e / fd91956b…, e3f8ca46… | two-base linear old-cap law | no | no (abstract) |
| m5 | source_transfer_residual.md | 58ff5595a8b53339 | Eriksson transport, $31/6$ | no | no |
| m6 | posterior_bsg_obstruction.md (+closure-notes f37add55…) | 101c092a5916e3d2 | compatibility theorem | no | no |
| m10 | residual.md | 2c11f0a3f40f1886 | adversary blueprint | no | no |
| m7, m8, m9 | nothing written | — | — | — | — |

## 6. Checks actually run (all from my directory; outputs kept beside the scripts)

* `precontact_check.py` — exact fractions for every constant (PASS).
* `check_eriksson.py` — Eriksson (2.1) and m5 transport (3.1) on 45 random laws over $\mathbb Z_n$ incl. torsion: min slack $>0$.
* `genuine_chain.py` — my own 48-line direction-unique graph, 649 genuine walks: affine identities, $(U,O)$ and $(D,O)$ injectivity, per-output $p_o^2=\delta_o+\Gamma_o$ on all 635 outputs, $\mathbb E\mathcal C_O$ identity, $H(U|O)\ge-\log\mathbb E\mathcal C_O$; m5 transport holds (12 slope pairs).
* `check_m6.py` — m6 theorem on all 635 fibres: max deviation $0.0$.
* `check_m4_twobase.py` — independent rank recomputation of m4's two-base law (33 ranks, 62 Markov rows).
* `check_identity.py`, `check_m1_identity.py` — counterexamples to the m9-transcript identity and to m1's §5 identity.
* Replays (copied scripts, run in `replay_m*/`): m4 old-cap and two-base (stdout and JSON byte-identical), m5 controls (byte-identical), m3 controls (byte-identical), m1 necessary-diagonal and linear-diagonal (byte-identical; needed a mirrored relative path), m2 $p=3$ (byte-identical), m10 checks (identical except the timing line). All exit 0, empty stderr.

Not run: m2 $p=5$ (1.95M walks), m5's 209,843-row reclosed certificate, any asymptotic graph, Lean.

## 7. Failures in my own work (preserved in the scripts' history, corrected)

1. First harness labelled $\sum_{w_1,w_2\to o}p_1p_2$ as $p_o$ and compared $p_o^4$ with $p_o^2$; rewritten with $p_o=\sum_{w\to o}p$. The collision law then passed exactly.
2. Mutual-information sign slip in `check_m6.py` (computed $-I$); corrected.
3. Index slip ($D$ is column 3, not 4) in `check_m6.py`; corrected.
4. An initial 25-s timeout on the random-law test; sample reduced.
None of these affected any reported conclusion; each was caught by an internal assertion or an impossible value.

## 8. Independence limitations

* Prior-round round-09 m1 text was read before my derivation (recovery list); the budget arithmetic and the
  "every available $r$" consequence are derived from Davis's `strict.md` directly.
* My m4 rank check uses the vector list transcribed from m4's report (not a rediscovery of the law); the
  rank routine and all comparisons are my own code.
* No member has an asymptotic Sat(h) sequence, so no check here touches saturation asymptotics.
* Transcripts of the primary were read only to locate work in progress; nothing from them is used as evidence
  except as the flagged watch item F3.

## 9. Verdict (non-author review; not an admission)

As of the cutoff bytes, attempt um-1d3f50c… has produced neither a proof of
$H(Z_r,W_r)\le h+(2h-2)/h+o(1)$ under Sat(h) nor an exact full-premise counterexample. Every written
primary artifact says so itself. The exact first missing implication is unchanged and is now sharper:
a closure must (i) bound $H(Z_r\mid Y)$ at EVERY available $r$ (not a roster maximum), (ii) use the outer
cap at $r$ or genuine moving-$q$ maximality in a way that fails on m2's family, and (iii) introduce
information not satisfied by m4's two-base linear probability law; and its $o(1)$ must be uniform on the
smaller-height roster. A counterexample must additionally live inside an extremal sequence at exponent
$h\ge3/2$ (m10 Thm 1), which no known construction supplies. One non-load-bearing identity in m1's
residual is false (F4).
