# Below-cubic legal-support counting — exact target and stop gate

## Target

Let $1<h<\alpha$, where $\alpha^3-4\alpha+2=0$, and take an extremal graph sequence and maximizing three-line chain as in Davis's `strict.md` Sections 1--2. Impose the **separate below-cubic saturation hypothesis**

$$\mathrm{Sat}(h):\qquad q=2,\quad y=h,\quad x_s=x_u=x_v=1.$$

For available $r\notin F\cup\{s,u\}$ in Davis's original smaller-height range, prove uniformly

$$\mathbb E\log L_{Z_r,W_r,J}\ge R(h)\log M+o(\log M),
\qquad R(h):=\frac{2(h-1)^2}{h},$$

under the genuine sampled-walk distribution, or construct an exact full-premise counterexample. Here $L_{z,w,j}$ counts legal reconstructed three-line walks with observation $(Z_r,W_r)=(z,w)$ and dyadic endpoint-degree bin pair $j$.

This is the below-cubic continuation, **not** the already checked $h\ge\alpha$ endpoint. A submission that uses $F(h)=h^3-4h+2\ge0$, forces $h=\alpha$, or reproves only the saturated endpoint does not answer this card. At $h=5/3$, the required exponent is $R=8/15$, whereas the old cuts give only $1/2$.

## Exact interfaces already established

Write $X=P_u(A)$, $D=d(C)$, $Y=X+cD$, $Z_r=P_r(A)$, $W_r=P_s(B)+\lambda_rD$, and $\lambda_r=c(r-s)/(r-u)$. Under $\mathrm{Sat}(h)$,

$$a_y=2h-2+o(1),\qquad b_u=1+o(1),$$

and the target is exactly equivalent at exponent level to each of

$$H(A\mid Z_r,Y)\ge R(h)+o(1),$$

$$H(Z_r,W_r)\le h+\frac{2h-2}{h}+o(1),$$

$$K_r:=I(Z_r;W_r)\ge x_r+z_r-h-\frac{2h-2}{h}+o(1).$$

The old cap leaves the positive deficit

$$\delta(h)=-\frac{h^3-4h+2}{h(h-1)}>0.$$

Degree stratification is already proved: its genuine-posterior error is $o(\log M)$. Do not spend the round merely rederiving it.

For legal first-line support $S_y=\{a:\Pr(A=a,Y=y)>0\}$,

$$\{t:A_t\in S_y\}=K_A\cap K_C\cap K_B.$$

Thus legal-support membership makes middle completion automatic. Outer membership $A_t\in G$ and direction occurrence $d(C_t)\in d(G)$ do not suffice: round-07 m3 gives arbitrarily large finite families with all prescribed outer shifts viable but no middle survivor.

The exact outer $P_r$-fiber reservoir has exponent $h-1$ on genuine mass $1-o(1)$, leaving

$$\Delta(h):=(h-1)-R(h)=\frac{(h-1)(2-h)}h>0.$$

A sufficient counting route is therefore to construct, on genuine output mass $1-o(1)$, a same-shift $K_{z,w,j}$ inside that outer fiber with

$$|K_{z,w,j}|\ge M^{h-1-o(1)},\qquad
|K_{z,w,j}\cap K_C\cap K_B\cap K_J|
 \ge M^{-\eta-o(1)}|K_{z,w,j}|$$

for one fixed $\eta<\Delta(h)$. This criterion is only a target: no such common surviving subreservoir has been constructed.

## Required shift convention and full-premise boundary

Davis uses $P_\ell(a,d)=a+\ell d$. Fixing $P_r$ and shifting the meeting value at $s$ by $t$ gives

$$P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t,
\qquad d(A_t)=d(A)-\frac{t}{r-s},$$

while $d(C_t)=d(C)-t/\lambda_r$ preserves $Y$ and $W_r$ exactly. The plus direction sign belongs only to the explicitly different $P_\ell=a-\ell d$ convention and must not be substituted here.

Every claimed proof or counterexample must address outer projection caps, moving-height uniformity, moving $q$-maximality, conditional independence, direction uniqueness and all recovery maps. XOR, finite-field, capped, or other premise-dropping models are adverse controls only.

Do not repeat the established failures: tensor-scale averaging, uniform Katz--Tao endpoint $\eta=0$, one-scale graph restrictions, below-cubic saturation/lifting without a new fiber inequality, old Katz--Tao iteration, one-witness entropy LPs, height averaging alone, extremal-piece selection, virtual lines with direction collisions, fixed-arity dilution, or outer-only middle composition. A collision upper bound or an $M^{o(1)}$ slope roster is not a reverse-fiber lower bound.

## Source-method guard

Tao's entropy Balog--Szemeredi--Gowers theorem (arXiv:0906.4387v5, Theorem 3.1) may be used only with its weak-dependence and small-sum hypotheses proved for the exact conditioned variables. Direct application to $Y=X+cD$ is invalid: at saturation $H(Y)=h$, while $(H(X)+H(D))/2=(h+1)/2<h$ for $h>1$. A useful application must first transform the population and account for every conditioning and power loss.

## Positive check, adverse check, and stop condition

A positive answer must supply a new uniform below-cubic inequality with a signed margin reaching $R(h)$, or an exact full-premise counterexample with executable premise checks. The $h=5/3$ arithmetic must distinguish $R=8/15$ from the old $1/2$ bound. An adverse answer must not silently discard any global premise.

Stop after 9000 seconds, or after a checked positive/counterexample and independent shadow review. A bounded obstruction is useful only if it names the first unproved implication and its exact residual. No administrative accepted report, finite control, local Lean algebra file, or monitor pass is Green-37 closure.
