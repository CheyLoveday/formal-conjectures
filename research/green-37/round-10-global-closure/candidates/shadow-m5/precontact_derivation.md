# m5 pre-contact derivation (recorded BEFORE reading any round-10 primary artifact)

Recorded (UTC): see `precontact.sha256` and `precontact.ts` written immediately after this file.
Member: m5 (z-ai/glm-5.4), swarm smy7q9lom, direction d5 (non-author referee proof audit).

## 0. Contact log (everything read before this record; sha256)

| file | sha256 | role |
| --- | --- | --- |
| research/green-37/round-10-global-closure/brief.md | 5e780ca2f88a6b12d50ed5eddc6b5730c1fe8de3aa1f92f9d8654520a2dc7c2c | task card (statement + research notes, untrusted data) |
| research/green-37/round-10-global-closure/campaign/Mathfile.yaml | 381bdfd45bf739f6dd594d4a9486823431f41fbea4c9995e2465de041ee27a99 | campaign definition |
| research/green-37/round-10-global-closure/LAUNCH.md | 7d0ac139e0d14c8155f0393a0c861ca4c6ffcebace27cfd22122afaae2115fd6 | roster |
| research/green-37/HANDOVER.md | a74b101dd55d572ae35086022b75ed5b539152cdd18dd96971fa64a497cd60b3 | Green-37 context |
| research/green-37/round-09-cross-fiber/README.md | 44caf3879d0a148ff172061b5549c22183df58ebe55c7ee74ec1b68d8391b319 | prior-round status |
| research/green-37/round-08-legal-support/README.md | 780ea26ad876535fdbe3743ba77717b8eeb4f5da4b000cb5fa7412cd8b9ad47f | prior-round status |
| research/green-37/round-05-conditional-defect/README.md | (not hashed; read) | prior-round status |
| research/green-37/round-09-cross-fiber/candidates/m1/cross_fiber_collision.md | c6f105831cfbb86f99a940e936a78221d808ddc256cf12c4d635db2fb6a23a06 | prior-round chain definitions (round-09 evidence, not round-10) |
| research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md | b377f4fc27d2a375cc39a17a09a5847b213f19841fd6cd4392dd1d93761a3f0c | Davis pinned source |

NOT read before this record: anything under `.ultramath/smy7q8r7q/` (primary swarm), anything under
`research/green-37/round-10-global-closure/{candidates,events.jsonl,plan.json,...}`, and no round-08/09
candidate other than round-09 m1 `cross_fiber_collision.md`.

## 1. Chain (from Davis §2 and the statement)

$G$ finite graph with distinct directions; line $g=(a,d)$, $P_\ell(g)=a+\ell d$, $d(g)=d$.
Extremal sequence: $|G|=M^{h+o(1)}$, $|P_t(G)|\le M^{1+o(1)}$ for $t\notin F$, $\mathrm{ht}(t)\le T$.
$B$ uniform on $G$; given $B$, $A$ and $C$ independent uniform in the $P_s(B)$ and $P_v(B)$ fibres.
$U=P_s(A)=P_s(B)$, $V=P_v(B)=P_v(C)$, $X=P_u(A)$, $D=d(C)$, $Y=X+cD$, $Z_r=P_r(A)$,
$W_r=U+\lambda_rD$, $\lambda_r=c(r-s)/(r-u)$, $O_r=(Z_r,Y)$. Heights normalised by $\log M$:
$h=H(A)=H(B)$, $x_\ell=H(P_\ell(B))$, $q=\sup Q(s;u,v)$, $Q=H(P_u(A),P_v(B))$, $y=H(Y)$.
$\mathrm{Sat}(h)$: $q=2,\ y=h,\ x_s=x_u=x_v=1$.  Nonvacuous only for $h\ge 3/2$ since
$2=q\le H(A,B)=2h-x_s=2h-1$.

## 2. Recovery identity and the budget (derived here)

$(Z_r,U)$ determine $A$ (two projections), and $Y=\alpha_rZ_r+\beta_rW_r$ with
$\alpha_r=(u-s)/(r-s)$, $\beta_r=(r-u)/(r-s)$ (checked: $\alpha_r+\beta_r=1$, $\alpha_rr+\beta_rs=u$).
Since $P_u(A),Y\to D\to C\to B$ (direction uniqueness), $(U,O_r)$ recovers the whole walk, so

$$H(A,B,C)=H(O_r)+H(U\mid O_r),\qquad H(A,B,C)=\log|G|+2\log N=(3h-2)\log M,$$

where $N=|P_s\text{-fibre}|=M^{h-1}$ (because $H(A\mid U)=H(A|B)=h-x_s=h-1$).  Hence

$$\boxed{H(Z_r,W_r)=H(O_r)=(3h-2-w_r)\log M},\qquad w_r:=H(U\mid Z_r,Y)/\log M .$$

Target $H(Z_r,W_r)\le h+\frac{2h-2}{h}+o(1)$ is therefore equivalent to

$$w_r\ \ge\ 3h-2-h-\frac{2h-2}{h}-o(1)=2(h-1)-\frac{2(h-1)}{h}=\frac{2(h-1)^2}{h}=:R(h)-o(1).$$

At $h=5/3$: $R=8/15$, budget $3-8/15=37/15$.  Old value $w_r\ge1/2$ gives $3-1/2=5/2$.
Deficit $1/30$ in both.  (Exact fraction check: `precontact_check.py`.)

## 3. Where the old $1/2$ comes from (re-derived from Davis's two cuts)

$a_y:=H(A\mid Y)=3h-x_s-x_v-y=2h-2=:a$ under Sat.  Also $H(X\mid Y)=q-x_v=1$ (from $X\perp D\mid V$).
Recovery $(Z_r,U)\to A$ gives $a_y=H(Z_r\mid Y)+w_r$, so $w_r\ge a-H(Z_r\mid Y)$.

Old cut (Davis (4) with $q=2$): first cut, $Z=P_s(B)+\lambda D$, $H(B\mid Z)=2h-x_v-z\ge2h-1-z$ and
$H(B\mid Z)\le h\max_tH(P_t(B)\mid Z)\le h(q-z)$, giving $z\le z_0=(hq-2h+1)/(h-1)=1/(h-1)$.
Second cut: $Y=\alpha_rZ_r+\beta_rW_r$, so $H(Y,Z_r)\le H(P_r(A))+H(W_r)\le1+z_0$, and

$$H(Z_r\mid Y)\le 1+z_0-h=\frac{h(2-h)}{h-1}=:b,\qquad w_r\ge a-b=\frac{3(h-1)^2-1}{h-1}.$$

At $h=5/3$: $z_0=3/2$, $1+z_0=5/2$, $b=5/6$, $w_r\ge4/3-5/6=1/2$.
Target: $H(Z_r\mid Y)\le a/h=2(h-1)/h$ (= $4/5$ at $5/3$) instead of $b$.  Since $b-a/h=\delta(h):=-(h^3-4h+2)/(h(h-1))$
($=1/30$ at $5/3$, $=0$ at $h=\alpha$), the target is a gain of exactly $\delta(h)$ over the old cut.
Equivalent forms: $H(Z_r,W_r)\le h+a/h$; $K_r:=I(Z_r;W_r)=x_r+z_r-H(Z_r,W_r)\ge x_r+z_r-h-a/h$ with
$x_r=H(Z_r)/\log M\le1$, $z_r=H(W_r)/\log M\le z_0$; at the old profile $x_r=1,z_r=z_0$ this is $K_r\ge\delta(h)=1/30$.

Sanity check of the reverse direction: applying Davis's entropy transport (2) to $A$ given $W=Y$ gives
$a=H(A\mid Y)\le h\max_{r\in R}H(P_r(A)\mid Y)$, so SOME available $r$ always has $H(Z_r\mid Y)\ge a/h$.
The target therefore says every available $r\notin F\cup\{s,u\}$ attains this maximum (up to $o(1)$).
Any "proof" that only re-derives the maximum at one $r$, or that bounds $H(P_r(A),W_r)$ by
$H(P_r(A))+H(W_r)$, cannot reach it.

## 4. Recoveries that any proof must honour

Two distinct projections among $U,X,Z_r,Z_t$ recover $A$.  $(A,Y)\to D\to C\to B$.  $(U,W_r)\leftrightarrow(U,D)$.
Any two of $Z_r,W_r,Y$ determine the third ($r\ne s,u$).  $(U,O_r)$ and $(D,O_r)$ each recover the walk.
$D\ne D'$ on an off-diagonal output collision needs $r\ne u$ (at $r=u$, $X=Z_u$ and $Y=X+cD$ does not
separate $D$ from $D'$ when $X=X'$).  $(S,Y)\to T$ belongs to the period-coset representation $cD=(T,S)$.

## 5. Collision (Rényi) route, derived here

Two independent walks: $C_r=\Pr(O_r=O_r')=\delta+\Gamma_r$ ($\delta$ same walk, $\Gamma_r$ only $U\ne U'$),
because $O_r=O_r'$ and $U=U'$ force $A=A'$, then $Y=Y'$ forces $D=D'$.  Per output $o$:
$\mathcal C_o=\sum_u\Pr(U=u\mid O_r=o)^2=\delta_o/p_o^2$, $\mathbb E\,\mathcal C_{O_r}=1-\sum_o\Gamma_o/p_o$.
Shannon $\ge$ Rényi-2 and Jensen: $H(U\mid O_r)\ge-\log\mathbb E\,\mathcal C_{O_r}$.  So a SUFFICIENT input is
$\mathbb E\,\mathcal C_{O_r}\le M^{-R(h)+o(1)}$.  Caution (kept): large $H(U\mid O_r=o)$ does NOT imply
small $\mathcal C_o$ (mass $1-\varepsilon$ on one atom plus $\varepsilon$ on $M^R$ atoms), so necessity
failures of this route prove nothing either way.

## 6. Closure attempt (my own, before contact) and why it does not close

Attempt A (direct Shannon). Write $H(Z_r\mid Y)=H(D\mid Y)+H(Z_r\mid D,Y)-H(D\mid Z_r,Y)$.  Since
$H(X,D\mid Y)=a$ and $H(X\mid Y)=1$, $H(D\mid Y)\ge 2h-3$ with equality iff $X\perp D\mid Y$; given $(D,Y)$,
$X$ is known so $A$ lies in one $P_u$-fibre and $H(Z_r\mid D,Y)\le1$.  This only gives
$H(Z_r\mid Y)\le 1$ (trivial cap) unless $H(D\mid Z_r,Y)$ is bounded below; no such bound followed from the
premises without new mixed information.  Not closed.

Attempt B (collision route). $\mathbb E\,\mathcal C_{O_r}=1-\sum_o\Gamma_o/p_o$ needs an output-WEIGHTED
lower bound on cross-$U$ collisions.  The exact meeting partition $\sum_{\rho}\Gamma_\rho=C_Y-\delta-\Gamma_s-\Gamma_\infty-\text{out-of-roster}$
is an upper bound on $\sum\Gamma_\rho$ and has the wrong polarity for this purpose.  Not closed.

Hostile control I will apply to the primary proof: the round-08 m2 polymatroid is reported to satisfy the
Sat scalars, outer/first-cut caps, Markov families and all 51 recoveries with $w_r=1/2$ at $h=5/3$.
Any primary inequality that is (i) an entropy inequality of polymatroid/conditional-independence
type and (ii) satisfied by that assignment, cannot yield $w_r\ge8/15$.  A valid proof must use information
that assignment does not encode (genuine posterior/two-walk law, moving heights, global $q$) and must show so.
