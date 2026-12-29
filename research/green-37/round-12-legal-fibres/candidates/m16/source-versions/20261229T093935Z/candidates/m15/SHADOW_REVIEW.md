# Independent shadow derivation and selected-byte review

## Authority and outcome

This is member m15's non-author shadow record. It has no promotion,
normalization, admission, release, canonical-edit, journal, or custody
authority. The lead alone judges any mathematical promotion.

The independent derivation is the genuine-rational sequence in
`KERNEL_COUNTERCONTROL.md`, checked by `kernel_countercontrol.py`. It proves
that $K_r\to0$ and a fixed positive normalized $z_r-a_r$ gap do not, by
themselves, force eventual pencil singularity: the sequence has
$\ker\mathcal N_r=0$ throughout. It explicitly fails outer extremality and
$\mathrm{Sat}(h)$, so it is a hostile control for a logical inference, not a
full-premise adverse sequence or a Round-12 cap result.

A second, bounded exact control in `countercontrol.py` independently
reconstructs the legal max-atom formula and tests the preserved Round-11 bytes
against a six-line genuine chain. Neither control is offered as one of the
five bankable Round-12 geometric outcomes by itself.

## 1. Independent max-atom reconstruction

For a finite direction-unique graph, let $w_\xi$ be the genuine walk mass and
let $o$ be an occurring output. Since $(U,O_r)$ recovers the full legal walk,
$$
p_o\max_{\xi\in o}\pi_o(\xi)
=\max_{\xi\in o}w_\xi
=\frac1N\max_{\xi\in o}\frac1{\deg_s(B_\xi)\deg_v(B_\xi)}
=\frac1N\frac1{\min_{\xi\in o}\deg_s(B_\xi)\deg_v(B_\xi)}.
$$
Thus the denominator contains the **minimum** degree product, because the
maximum reciprocal is being taken. The same argument applied separately to
every $(o,J)$ cell gives the full-$J$ formula with the minimum inside that
cell. This derivation uses legal middle lines and genuine masses; it does not
substitute outer support or unweighted collisions.

### Exact six-line countercontrol

Take
$$
G=\{(-3,0),(-3,4),(-2,1),(3,2),(3,3),(3,5)\},
$$
with $s=0$, $v=1$, $u=2$, $r=3$, $c=1$. There are $14$ genuine walks. At
$O_r=(Z_r,W_r)=(Z_r,Y)=(9,9)$ there are exactly two legal walks, both with
$A=B=C$:

| line | $\deg_s\deg_v$ | genuine mass | full-$J$ bin | posterior |
|---|---:|---:|---|---:|
| $(-3,4)$ | $2$ | $1/12$ | $(1,0)$ | $3/5$ |
| $(3,2)$ | $3$ | $1/18$ | $(1,0)$ | $2/5$ |

The correct max-atom contribution is therefore
$$
\max\{1/12,1/18\}=1/12
=\frac1{6\min\{2,3\}}.
$$
Using the maximum degree product instead gives $1/(6\cdot3)=1/18$, which is
the smaller walk mass and is false. Summed over all outputs, the correct
$T_r$ is $17/18$, while the erroneous max-degree sum is $11/12$. The same run
computes $\mathbb E\mathcal C=14/15$ and $T_r^{(J)}=17/18$, verifying
$$
T_r^2\le\mathbb E\mathcal C\le T_r,\qquad T_r\le T_r^{(J)}.
$$
Every occurring full-$J$ cell satisfies $|L_J|\pi_{o,J}\in(1/4,4)$. This is a
finite countercontrol only; no asymptotic or $\mathrm{Sat}(h)$ inference is
made.

Run:

```bash
python3 -B countercontrol.py > countercontrol.out 2> countercontrol.err
```

It exited $0$ with empty stderr.

## 2. Selected preserved bytes and their controlling reading

### A. Round-11 m11, Lemma 4: max/min denominator hazard

Selected bytes:
`research/green-37/round-11-geometric-reconstruction/candidates/m11/G1_legal_transversal.md`,
Lemma 4. Its last displayed denominator uses
$\max_{A\in L(o)}\deg_s(U_A)\deg_v(V_{D^A_y})$. As written, that expression is
false; the six-line fibre above is an exact counterexample. The accepted
Round-11 `THEOREMS.md` Section 1 and m8's weighted-incidence formula already
use the **minimum** degree product, and that accepted formula is the
controlling reading. No preserved source file was edited.

Review consequence for Round 12: any claim using m11's max-atom route must
reconstruct the minimum-degree formula from genuine walk masses, not copy the
max-degree denominator. This is a byte-level correction/control, not a new
geometric inequality.

### B. Round-11 m11, Corollary 9: exact rigidity versus asymptotic singularity

The final asymptotic sentence in the preserved m11 artifact is expressly
excluded by
`research/green-37/round-11-geometric-reconstruction/issues/01-lead-review-corrections/README.md`.
Exact $K_r=0$ with zero kernel forces balance; $K_r\to0$ alone does not prove
eventual singularity.

The new sequence in `KERNEL_COUNTERCONTROL.md` makes that logical gap
explicit on genuine rational chains: $K_r=\log k/n$, zero kernel throughout,
and normalized gap $1/6$ along $n=k^5$. It does not satisfy the outer or
$\mathrm{Sat}(h)$ premises, so it must not be cited against a separate
full-premise quantitative stability theorem. It also does not contradict
Pinsker-scale absolute near-balance.

### C. Round-11 m11, Proposition 13: full-$J$ posterior bracket

The preserved $[1/2,2]$ bracket is superseded by the mandatory notice's
$(1/4,4)$ bracket. Both executable controls use the corrected bracket and
retain both degree coordinates. The six-line example has
$|L_J|\pi=(6/5,4/5)$; it is not presented as a counterexample to the old
$[1/2,2]$ wording.

### D. Output-only recodings and entropy guards

The Round-10 correction notice controls the reading: an output-only virtual
line retains the conditional walk law but adds no new observation or
full-walk direction-unique legal graph. No output-only substitution is used
in either control. The derivations also preserve unnormalized versus
normalized entropy, $r\ne u$, $(W,Y)\mapsto Z$, $(S,Y)\mapsto T$, genuine
walk mass, and the rule that large Shannon entropy does not imply small
collision probability.

## 3. Review result and remaining obligation

No selected accepted Round-11 identity supplies the missing $1/30$, and this
review does not claim otherwise. The new content is (i) an explicit
genuine-rational asymptotic countercontrol to eventual kernel singularity and
(ii) an exact hostile control for the max/min legal-degree formula. The
Round-12 uniform joint cap and full-premise adverse alternative remain
untouched. Selected Round-12 m14 and m13 bytes were subsequently audited in
`ROUND12_REVIEW.md`; no claim is promoted here or there.
