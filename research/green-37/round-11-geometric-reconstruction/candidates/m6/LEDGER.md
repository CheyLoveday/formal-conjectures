# m6 Round-11 theorem and countermodel ledger

Member: m6 (Flash 6), swarm `smy7zdvbv`, direction d5
(restriction/transport falsification).
All claims below are proved in the named markdown files.  No canonical edit,
no Green-37 closure, no full-premise adverse sequence is claimed.

## Theorems

### A. SD exclusion of the adverse range (`TRANSPORT_SD_ROUTE.md` §2)
* **Source population:** finite direction-unique rational graphs in the sense
  of Davis `strict.md` §1; sequences of `strict.md` (3) with scales
  $M_i\to\infty$, height bounds $T_i\to\infty$, exceptional sets
  $|F_i|\le J$ fixed.
* **Quantifiers:** for every real $h$, every finite $R\subset\mathbb Q$ with
  $|R|\ge2$, every $\beta<h$, if $SD(R,\beta)$ holds then no sequence
  satisfying (3) of exponent $h$ exists.
* **Corollary:** if $SD(R,\beta)$ holds for some finite $R$ with $|R|\ge2$
  and $\beta<3/2$, then no full-premise $\mathrm{Sat}(h)$ adverse sequence
  exists for any $h\in[3/2,\alpha)$ (hence none at $h=5/3$); the Round-11 cap
  is vacuously true there.
* **Dependency leaves:** (P1)/(3) (`strict.md` §1), translate-height bound
  $\operatorname{ht}(t+c)\le(1+c)\operatorname{ht}(t)$, injectivity of two
  distinct projections, definition of $SD(R,\beta)$.
* **Executed check:** `transport_checks.py` verifies the exponent absorption
  arithmetic and translate-height bound on 200 rational instances.

### B. No single finite $R$ at $\beta=1$ (`TRANSPORT_SD_ROUTE.md` §4)
* **Statement:** for every finite $R\subset\mathbb Q$, $SD(R,1)$ is false.
* **Proof leaves:** constant absorption Lemma C.1 (Cartesian powers), Green-
  Ruzsa transport Theorem C, Green-Ruzsa upper construction Theorem 1.2/§5
  with exact $\alpha_k<1$ for every fixed $k\ge2$.
* **Executed check:** `transport_checks.py` verifies $R_k<1$ and
  $\alpha_k<1$ for all $k=2,\dots,60$ and the asymptotic bound
  $k^2(2/3)^r<1$.
* **Scope:** the "SD(1) route" must be read as $\inf_R\beta(R)=1$; if the
  direction projection $P_\infty$ were admitted as a slope, the statement
  would be trivial, and finite rational slopes exclude it (it is Green-Ruzsa
  $\pi_{-1}$, the left side of Conjecture 3).

### C. Exact transport and Green-37 equivalence (`TRANSPORT_SD_ROUTE.md` §3)
* **Statement:** if $SD(R,\beta)$ holds with finite $R\subset\mathbb Q$,
  $|R|\ge2$, any constant $C$, and $\beta\ge1$, then for every $\tau>0$,
  $$m(N,k)\ge N^{1/(\beta+\tau)}\quad\text{for all }k\ge K(R),\ N\ge1,$$
  where $K(R)$ depends only on $R$ (not on $\tau$).
* **Equivalence:** Green 37 (canonical Lean target) $\iff$ for every
  $\varepsilon>0$ there are finite $R_\varepsilon\subset\mathbb Q$ and
  $C_\varepsilon<\infty$ with $SD(R_\varepsilon,1+\varepsilon)$ $\iff$
  $\exists\beta_j\downarrow1,\ R_j$ with $SD(R_j,\beta_j)$ $\iff$
  $\inf_R\beta(R)=1$.
* **Dependency leaves:** Green-Ruzsa arXiv:1712.02108 Theorem 1.1
  (Conjectures 1/1'/2/3), §2 cardinality-to-entropy and entropy-to-AP-cover
  transport, round-01 reconstruction of $Q,M,K(R)$; constant absorption
  Lemma C.1.
* **Consequence:** a fixed $\beta<3/2$ certificate gives only a fixed lower
  exponent $>2/3$, never $c_k\to0$; it does not prove Green 37.

### D. Rational slope-count lower bound (`SMALL_SLOPE_COUNTERMODELS.md` §2)
* **Source population:** finite direction-unique rational graphs with
  $a,d\in\mathbb Z$ (valid integer reduction of `strict.md` §1);
  no chain/height/$q$ premises.
* **Quantifiers:** for every finite $R\subset\mathbb Q$ with $m=|R|\ge2$,
  and every $\beta<m/(m-1)$, $SD(R,\beta)$ is false (no constant $C_R$
  works).
* **Corollaries:** $m=1$ no finite $\beta$; $m=2$ exact exponent $2$;
  $m=3$ fails below $3/2$; any $\beta<3/2$ certificate requires $|R|\ge4$;
  any $SD(R,1+\varepsilon)$ certificate requires $m\ge1+1/\varepsilon$;
  any $\beta_j\downarrow1$ route needs $|R_j|\to\infty$.
* **Proof leaf:** probabilistic construction (Paley-Zygmund + Chebyshev)
  in §2; no unproved source lemma.
* **Executed checks:** `small_slope_controls.py`,
  `small_slope_instances.json`, `verify_small_slope_instances.py` verify
  explicit finite rational graphs and (separately labelled, non-rational)
  finite-field controls at $p=3,5,7$; all pass, empty stderr.

## Boundary results and first missing implications

* **Davis lifting boundary** (`TRANSPORT_SD_ROUTE.md` §6): at $h=5/3$ the old
  conditional exponent is $b_{\rm old}=5/6$, target $b=a/h=4/5$.  A partial
  saving $s<1/30$ gives inner exponent $g=a/(b_{\rm old}-s)<5/3$; inner
  extremality $a=bh$ holds only at the full $1/30$.  Otherwise one needs a
  subextremal dense-relation transport $DR(g)$ at actual exponent $g$ with a
  signed loss budget (Round-03 m5; not proved here).
* **First missing implication (SD route):** exhibit finite rational slopes
  $|R|\ge4$ with a proof of $SD(R,\beta)$ for some $\beta<3/2$ (to exclude
  the whole range), or $\beta<5/3$ (enough to make the primary $h=5/3$
  target vacuous; the known Davis bound $\alpha-10^{-24000}$ misses $5/3$ by
  $\approx0.008464$), or a sequence $\beta_j\downarrow1$ with
  $|R_j|\ge1+1/(\beta_j-1)\to\infty$ for Green 37.  No pinned theorem or
  survey supplies these.
* **First missing implication (direct route):** the Round-11 local cap on the
  exact $\mathrm{Sat}(h)$ source at $h=5/3$ (G1/G2/G3) remains unproved by
  this work.
* **Tensor/restriction boundary** (`TRANSPORT_SD_ROUTE.md` §9): direct-sum
  product of genuine chains has multiplicative projections and additive
  entropies, so the scalar chain package is log-convex in $h$; Cartesian
  powers preserve $h$.  Fresh global $q$-maximality is NOT automatic
  ($Q_G=Q_1+Q_2$ only gives $\sup Q_G\le\sup Q_1+\sup Q_2$) and restriction
  to a full-exponent subgraph changes the chain law, so a cap at $h=5/3$ does
  not automatically cover other $h\in[3/2,\alpha)$.  Executed exact finite
  control: `tensor_control.py`/`.out`.

## Guard status

No false Round-10 f10 identity is used; no large-Shannon-to-small-collision
inference; no unweighted collision shortcut; no invented conditional graph
fed to a global graph inequality; no finite-field model presented as a
rational or Green-37 counterexample.  Legal middle support, $r\ne u$ for
$D\ne D'$, $(W,Y)\to Z$, $(S,Y)\to T$, and $d(A_t)=d(A)-t/(r-s)$ are retained
in the displayed entropy reductions; Theorems A/C/D are graph/transport
statements and make no chain posterior claim beyond citing exact recoveries.
