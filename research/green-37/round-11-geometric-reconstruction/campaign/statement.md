# Round-11 closure card — global geometric reconstruction

## Exact mathematical target

Use the original direction-unique rational graph and genuine sampled chain.
Retain every hypothesis of $\mathrm{Sat}(h)$, including outer projection caps
on the growing rational-height roster, fresh global $q$-maximality, and the
original chain probability law. Let

$$P_t(a,d)=a+td,\qquad U=P_s(A)=P_s(B),\qquad V=P_v(B)=P_v(C),$$
$$D=d(C),\quad X=P_u(A),\quad Y=X+cD,\quad Z_r=P_r(A),$$
$$W_r=U+\lambda_rD,\qquad \lambda_r=c(r-s)/(r-u),\qquad O_r=(Z_r,Y).$$

Keep $r\ne s,u$ and all original admissibility and height conditions on every
parameter. Prove, with entropy normalized by $\log M$ and errors uniform over
the required moving parameters,

$$H(Z_r,W_r)/\log M\le h+\frac{2h-2}{h}+o(1),$$

or construct an exact full-premise adverse sequence.

Equivalent or sufficient forms are:

- reverse entropy $w_r=H(U\mid O_r)/\log M\ge R(h)-o(1)$, where
  $R(h)=2(h-1)^2/h$;
- combined slack
  $$(1-x_r)+(1/(h-1)-z_r)+K_r\ge\delta(h)-o(1),$$
  where $\delta(h)=1+1/(h-1)-h-(2h-2)/h$;
- exclusion of every fixed-deficit low-entropy genuine posterior reservoir.

At $h=5/3$: current joint bound $5/2$, required $37/15$; current reverse
bound $1/2$, required $8/15$; missing combined slack $1/30$. The combined
saving may come from either marginal bound, mutual information, or all three;
$K_r$ alone is not required to supply it.

## G1 — legal transversal and weighted incidence (highest priority)

For the genuine posterior $\pi_o$ on legal walks including the middle line $B$,
define

$$T_r=\sum_o\Pr(O_r=o)\max_\xi\pi_o(\xi).$$

Because $(U,O_r)$ recovers the full walk, $T_r\ge2^{-H(U\mid O_r)}$ in base-2
entropy. A new geometric upper bound $T_r\le M^{-R(h)+o(1)}$ would suffice,
but is stronger than the original target and is not necessary.

Starting with $B$ uniform and independent conditional endpoint draws, retain
walk mass $1/(|G|\deg_s(B)\deg_v(B))$. Express legal middle completion through
$(U,V)$, derive the exact weighted incidence representation, and test the
original same-$J$ dyadic weights while charging all atypical/exceptional
strata. If maximum-atom control is too strong, return to entropy-weighted legal
fibre size without weakening the source.

Round 10 proves that deficit $\varepsilon$ forces genuine output mass at least
$\varepsilon/(2R-\varepsilon)-o(1)$ with posterior collision and maximum atom
at least $M^{-R+\varepsilon/2+o(1)}$. At the sharp old profile this is mass
$1/31$ and scale $M^{-31/60+o(1)}$ (conventional collision exponent at most
$31/60$, not at least). The task is an upper bound or geometric
incompatibility, not another existence proof for that reservoir.

## G2 — simultaneous rational projections and incidence rigidity

Derive the exact same-output collision equations on distinct genuine walks:
$\Delta P_r(A)=0$ and $\Delta D=(r-u)\Delta d(A)/c$ for nonzero $c$ and
$r\ne s,u$. Organize collisions by common direction, legal middle line, slope
and projection value. Seek a source-preserving incidence/rigidity/determinant
obstruction using several rational heights, with denominator growth,
exceptions and height loss explicit. Disjoint collision events at different
slopes alone are already insufficient.

A useful result is an explicit finite rational projection family and a proved
inequality yielding a positive uniform portion of the combined slack. Preserve
the smaller-height/outer-height relationship and full weighted conclusion.

## G3 — old-cap stability and global $q$-maximality

At $h=5/3$, a violation forces $x_r>29/30+o(1)$, $z_r>22/15+o(1)$ and
$K_r<1/30+o(1)$. Audit equality/near-equality in the original first and second
cuts. Seek structural rigidity or a genuinely legal modification/restriction/
reparametrization that either violates global $q$-maximality or pays one of the
three slack terms. Include source-cardinality, exceptional-slope, height and
chain-weight degradation. Do not apply a global graph inequality to an invented
conditional graph or confuse small normalized mutual information with small
total-variation distance. Aim at a quantitative stability theorem valid on more
than one $h$ regime.

## G4 — admissible adversaries and minimal missing constraint

Start with the exact $\mathbb F_2$ two-base probability law and the nonlinear
finite-field legal chain. Test rational products/restricted products,
cross-slope compatibility, bounded exceptions and growing-height constructions.
Keep the genuine law throughout: finite-field examples are not rational
examples, and the nonlinear family has $P_2$ exponent $4/3$ (indeed every
projection outside $\{0,1,2\}$ has exponent $5/3$).

A full adverse extremal sequence at $h\ge3/2$ would refute $SD(1)$, so do not
spend most of the round on that construction without a genuinely new
extremality mechanism. Otherwise identify the weakest additional geometric
constraint separating these countermodels from genuine extremal sources, and
return exact countermodels to every proposed insufficient lemma.

## Alternative SD route

Independently examine whether a finite rational slope set $R$ with a proof of
$SD(R,\beta)$ for some $\beta<3/2$ excludes the whole proposed adverse range.
This is a major result, not an assumed shortcut. Establish its exact implication
through the pinned source theorems. Excluding the adverse range is not itself a
proof of Green 37 and must not be presented as one.

## Mandatory correction and source guards

Use the corrected identities: $I(Z_r;Y)=I(Z_r;W_r)+H(Y)-H(W_r)$ and
$J_r+K_r=I(A;Y)-H(Y)+H(W_r)$, not the false Round-10 f10 forms. The correct
conditional formula is $I(Z_r;U\mid W_r)=x_r+1-h-K_r$, not $H(Z_r,W_r)-h$.
Output-only virtual lines retain the full conditional walk law; they merely
add no new observation or full-walk legal direction uniqueness. Use
“low-entropy/collision-lower-bounded” rather than “diagonal-dominated”.
Large Shannon entropy need not imply small collision probability. Preserve
unnormalized versus normalized entropy, $r\ne u$ for $D\ne D'$, $(W,Y)\to Z$,
$(S,Y)\to T$, legal middle support, and $d(A_t)=d(A)-t/(r-s)$ under
$P_\ell=a+\ell d$.

## Canonical transport and non-closure boundary

Before claiming Green-37 closure, independently check the full receiving chain:

1. A uniform Davis-local joint cap is only a candidate lemma. Its transport
   through Davis's lifting/interpolation argument must be established with all
   subextremal-fiber, height, recovery and moving-$q$ guards.
2. Green–Ruzsa's source chain must then be applied to the original AP-cover
   objects, not to a capped entropy model. The Lean target is a sequence
   $c_k\to0$ with $N^{1-c_k}=O(m(N,k))$ for every fixed $k>0$.
3. A fixed finite-slope improvement below $\alpha$ is **not** enough for that
   statement. Full Green 37 requires lower-bound exponents tending to $1$ (or
   an $SD(1)$ route), plus all fixed-$k$ and large-$N$ quantifiers and formal
   correspondence through the project's acceptance gates.

Thus no local cap, positive partial slack, or finite experiment may be relabeled
as a proof of the canonical conjecture. The canonical Lean file remains
unchanged unless full proof and correspondence are independently qualified.

## Bankable outcomes

Success means one of:

1. a uniform proof of the target cap with every original hypothesis and the
   receiving implication checked;
2. a new quantitative geometric inequality paying a strict positive portion of
   the missing slack on the full stated source or an exactly covered regime;
3. a rigorous exclusion of a previously surviving adverse regime;
4. an exact full-premise adverse construction with independently established
   implications; or
5. a sharp reconstruction/admissibility theorem separating the current
   countermodels and leaving a strictly narrower, non-redundant obligation.

Every result needs exact source-object identity and common witnesses, uniform
moving-height/slope treatment, correct normalization and collision polarity,
all exceptional weights, independent hostile controls, and no false Round-10
identities. Finite experiments and equivalent restatements are not sufficient
mathematical progress by themselves.

Stop after 14400 seconds, or after checked closure and independent referee
review. No member may edit canonical sources, SnakeMath journals, admissions,
reviews, or another member's files. No public release or upstream submission is
authorized.
