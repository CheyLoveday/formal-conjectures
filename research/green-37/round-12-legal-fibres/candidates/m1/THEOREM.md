# m1 (Round 12, direction d9): exact degree concentration under Sat(h), exclusion of the degree-dispersed adverse regime, and the central-window legal-fibre obligation

Member **m1**, swarm `smy8hzmhr`, Round-12 attempt `um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde`, direction `d9`.

**Status.** Scoped exact theorem, regime exclusion and sharp reconstruction. Not the uniform joint cap, not an exact full-premise adverse sequence, not Green-37 closure, not a Lean statement, not a canonical edit. Finite controls below are diagnostic; no asymptotic conclusion is inferred from finite data.

## 0. Exact source object and premises

Let $G$ be a finite graph of lines $g=(a,d)$ in a rational vector space with pairwise distinct directions $d$ (direction uniqueness), $N=|G|$, $P_t(g)=a+td$. Fix available rational parameters $s\ne v$, $u\ne s$, and $r\notin\{s,u\}$, and $c\ne0$. Sample the genuine three-line chain: $B$ uniform on $G$; conditionally on $B$, $A$ and $C$ independent and uniform in the $P_s(B)$- and $P_v(B)$-fibres. Then
$$\Pr(\xi)=\frac{1}{N\deg_s(P_s(B))\deg_v(P_v(B))},\qquad \xi=(A,B,C),$$
and $A,B,C$ are each marginally uniform on $G$. Define
$$U=P_s(A)=P_s(B),\quad V=P_v(B)=P_v(C),\quad D=d(C),\quad X=P_u(A),$$
$$Y=X+cD,\quad Z_r=P_r(A),\quad W_r=U+\lambda_rD,\quad \lambda_r=c\frac{r-s}{r-u}\ne0,\quad O_r=(Z_r,Y).$$
The recoveries of Round 11 are retained: $(U,O_r)$, $(X,O_r)$ and $(D,O_r)$ recover $\xi$; $(U,Z_r)$ recovers $A$; $(U,V)$ recovers $B$; $(U,W_r)\leftrightarrow(U,D)$; $(W_r,Y)\hookrightarrow Z_r$; and $(Z_r,W_r)\leftrightarrow(Z_r,Y)$.

For a parameter $t$ put
$$d_t(g):=\#\{h\in G:P_t(h)=P_t(g)\},\qquad \mu_t:=\frac{N}{|P_t(G)|}.$$
Because $B$ is uniform on $G$, $d_s(B)$ is the number of lines in the $P_s(B)$-fibre. Also $d_s(A)=d_s(B)$ since $P_s(A)=P_s(B)$, and $d_v(C)=d_v(B)$ since $P_v(C)=P_v(B)$. Under the genuine walk law,
$$d_s(\xi):=\deg_s(B)=d_s(B)=d_s(A),\qquad d_v(\xi):=\deg_v(B)=d_v(B)=d_v(C).$$

All logarithms in this document are base $2$ unless explicitly written $\log$. Entropies are in bits. The saturation hypothesis $\mathrm{Sat}(h)$ is used only through its exact listed consequences: $|G|=M^{h+o(1)}$, $|P_t(G)|\le M^{1+o(1)}$ on the available roster, and $x_s=x_u=x_v=1$, $q=2$, $y=h$ with the genuine chain, in the sense of Davis `strict.md` Sections 1–2 and the Round-11/12 cards. The below-cubic range is $3/2\le h<\alpha$; nothing below uses $h\ge3/2$ except where explicitly noted.

## 1. Exact finite degree–KL identity

**Lemma 1 (KL gap of a projection).** For every finite direction-unique graph $G$ and every rational parameter $t$ with $P_t(G)\ne\emptyset$,
$$\Phi_t:=\frac1N\sum_{g\in G}\log_2\frac{d_t(g)}{\mu_t}
      =\log_2|P_t(G)|-H(P_t(B))\ \ge 0.$$
Moreover $\Phi_t=0$ if and only if every line $g\in G$ has $d_t(g)=\mu_t$ (the projection distribution is uniform on its support).

*Proof.* With $d_x:=|\{g:P_t(g)=x\}|$, the marginal law of $P_t(B)$ is $d_x/N$. Hence
$$H(P_t(B))=-\sum_x\frac{d_x}{N}\log_2\frac{d_x}{N}
=\log_2N-\frac1N\sum_{g}\log_2 d_t(g).$$
Therefore $\log_2|P_t(G)|-H(P_t(B))=\frac1N\sum_g\log_2(d_t(g)|P_t(G)|/N)=\frac1N\sum_g\log_2(d_t(g)/\mu_t)$. Nonnegativity is Jensen (or $D(\cdot\|\mathrm{unif})\ge0$); equality holds exactly when $d_t(g)=\mu_t$ for every $g$ occurring (equivalently every $x$ with $d_x>0$ has $d_x=\mu_t$). $\square$

Note $\Phi_t$ is exactly the KL divergence of the pushforward distribution of $P_t(B)$ from the uniform distribution on its support; it is the Jensen gap in $H(P_t(B))\le\log_2|P_t(G)|$.

## 2. Exact tail and $L^1$ degree-deviation bounds

**Lemma 2 (finite tail bounds).** Let $G,t,\mu=\mu_t$ be as above and let $g$ be uniform on $G$. Then:
1. (exact inverse-mean identity)
   $$\mathbb E_g\!\left[\frac1{d_t(g)}\right]=\frac1\mu .$$
2. For every real $s>0$,
   $$\Pr\nolimits_g\bigl(d_t(g)<\mu\,2^{-s}\bigr)\le 2^{-s},\qquad
     \Pr\nolimits_g\bigl(d_t(g)>\mu\,2^{s}\bigr)\le\frac{\Phi_t+2}{s}.$$
3. Writing $X_g:=\log_2(d_t(g)/\mu)$, one has $\mathbb E_g[X_g]=\Phi_t$ and
   $$\mathbb E_g\bigl|X_g\bigr|\le \Phi_t+4 .$$
4. If $\Phi_t=0$ then $d_t(g)=\mu$ for every $g\in G$.

*Proof.*
(1) Sum over lines: $\sum_{g\in G}1/d_t(g)=\sum_{x:d_x>0} d_x\cdot(1/d_x)=|P_t(G)|$; divide by $N$.
(2) On $\{d_t<\mu 2^{-s}\}$ we have $1/d_t>2^s/\mu$, so Markov with (1) gives $2^s\mu^{-1}\Pr(\cdots)\le\mu^{-1}$, proving the lower-tail bound. For the upper tail put $X_-:=(-X)_+\ge0$. For each integer $k\ge1$,
$$\Pr(X_-\ge k)=\Pr(d_t\le\mu 2^{-k})\le 2^{-k}.$$
Since $X_-<\lfloor X_-\rfloor+1$,
$$\mathbb E X_- \le \mathbb E\lfloor X_-\rfloor+1
=\sum_{k\ge1}\Pr(X_-\ge k)+1\le \sum_{k\ge1}2^{-k}+1=2.$$
Then $X_+=X+X_-$, so $\mathbb E X_+=\Phi_t+\mathbb E X_-\le\Phi_t+2$; Markov gives $\Pr(X>s)\le\Pr(X_+>s)\le(\Phi_t+2)/s$.
(3) $\mathbb E X=\Phi_t$ by Lemma 1, and $\mathbb E|X|=\mathbb E X_++\mathbb E X_-=\Phi_t+2\mathbb E X_-\le\Phi_t+4$.
(4) follows from Lemma 1. $\square$

No independence, saturation, cap or asymptotic assumption enters Lemmas 1–2.

## 3. Degree concentration on the exact saturated source

**Theorem 3 (Sat(h) degree concentration).** Let $(G_n)$ be a sequence satisfying $\mathrm{Sat}(h)$ with scale $M=M_n$, and let $t\in\{s,u,v\}$. Then:
1. $\log_2|P_t(G_n)|=\log_2M+o(\log_2M)$, $\log_2\mu_t=(h-1)\log_2M+o(\log_2M)$, and
   $$\Phi_t=\log_2|P_t(G_n)|-H(P_t(B)) = o(\log_2M)\ \text{bits},\qquad \Phi_t\ge0.$$
2. Under $g$ uniform on $G_n$,
   $$\mathbb E_g\left|\log_2\frac{d_t(g)}{\mu_t}\right|\le o(\log_2M),$$
   and for every fixed $\varepsilon>0$,
   $$\Pr\nolimits_g\Bigl(\bigl|\log_2 d_t(g)-(h-1)\log_2M\bigr|>\varepsilon\log_2M\Bigr)\longrightarrow0.$$
3. Consequently, for every fixed $\varepsilon>0$, under the genuine walk law,
   $$\Pr_{\xi}\Bigl(\bigl|\log_2 d_s(\xi)-(h-1)\log_2M\bigr|>\varepsilon\log_2M
   \ \text{or}\ 
   \bigl|\log_2 d_v(\xi)-(h-1)\log_2M\bigr|>\varepsilon\log_2M\Bigr)\longrightarrow0.$$
   Equivalently the dyadic bin pair $J(\xi)=(\lfloor\log_2d_s(\xi)\rfloor,\lfloor\log_2d_v(\xi)\rfloor)$ converges in probability to $((h-1)\log_2M,(h-1)\log_2M)$ at additive scale $o(\log_2M)$.

*Proof.* For $t=s,u,v$ the parameter is available, so the outer cap gives $\log_2|P_t(G_n)|\le(1+o(1))\log_2M$. On the other hand $H(P_t(B))=x_t\log_2M+o(\log_2M)=(1+o(1))\log_2M$ because $x_s=x_u=x_v=1$, and $H(P_t(B))\le\log_2|P_t(G_n)|$. Thus $\log_2|P_t(G_n)|=(1+o(1))\log_2M$, so $\log_2\mu_t=\log_2N-\log_2|P_t(G_n)|=(h-1+o(1))\log_2M$ and $\Phi_t=\log_2|P_t(G_n)|-H(P_t(B))=o(\log_2M)$. Item 2 is Lemma 2(3) and Lemma 2(2): with $s=\varepsilon\log_2M$ the lower tail is $\le M^{-\varepsilon}\to0$, and the upper tail is $\le(\Phi_t+2)/(\varepsilon\log_2M)=o(1)$ (absorbing $2$ into $o(\log_2M)$). Item 3 follows because $A,B,C$ are marginally uniform on $G_n$ and $d_s(\xi)=d_s(B)=d_s(A)$, $d_v(\xi)=d_v(B)=d_v(C)$; take a union bound over the two events. $\square$

**Quantitative partial form.** The proof of Theorem 3 only uses $x_t=1+o(1)$. More generally, if $x_t=H(P_t(B))/\log_2M$ and the outer cap $\log_2|P_t(G)|\le(1+o(1))\log_2M$ hold at an available $t$, then $\Phi_t\le(1-x_t+o(1))\log_2M$ and $|\log_2\mu_t-(h-1)\log_2M|\le(1-x_t+o(1))\log_2M$. Consequently, for every fixed $\varepsilon>0$, along any subsequence with $1-x_t\le\varepsilon/2$ and the $o(1)$ errors at most $\varepsilon/4$,
$$\Pr\nolimits_g\bigl(|\log_2d_t(g)-(h-1)\log_2M|>\varepsilon\log_2M\bigr)
\le \frac{2(1-x_t)}{\varepsilon}+M^{-\varepsilon/2}+O\!\left(\frac{1}{\varepsilon\log_2M}\right).$$
Thus any sequence with $x_t\to1$ satisfies the same concentration conclusion as Theorem 3; this makes explicit that the concentration is driven by the saturation value $x_t=1$ and the outer cap, not by an unproved finite-slope hypothesis.

**Corollary 3.1 (posterior mass on noncentral bins).** For every fixed $\varepsilon>0$ define the central degree-bin window
$$\mathcal W_\varepsilon(M):=\Bigl\{(j_s,j_v)\in\mathbb Z^2:
 |j_s-(h-1)\log_2M|\le\varepsilon\log_2M,\quad
 |j_v-(h-1)\log_2M|\le\varepsilon\log_2M\Bigr\}.$$
Then
$$\mathbb E_{O_r}\bigl[\pi_{O_r}(J\notin\mathcal W_\varepsilon(M))\bigr]
=\Pr_{\xi}\bigl(J(\xi)\notin\mathcal W_\varepsilon(M)\bigr)\longrightarrow0.$$
Moreover the contribution of noncentral bins to the log-fibre expectation is negligible:
$$\mathbb E_\xi\bigl[\log_2L_{O_r,J(\xi)}\bigr]
=\mathbb E_\xi\bigl[\mathbf 1_{\{J(\xi)\in\mathcal W_\varepsilon(M)\}}\log_2L_{O_r,J(\xi)}\bigr]+o(\log_2M).$$
Here $L_{o,j}$ is the number of legal reconstructed walks with output $O_r=o$ and dyadic bin pair $j$.

*Proof.* The first display is the identity $\sum_o p_o\sum_{j\in o}\pi_o(j)f(j)=\mathbb E_\xi[f(J(\xi))]$. For the second, use $0\le\log_2L_{o,j}\le\log_2|P_s(G)|\le(1+o(1))\log_2M$ (a legal walk in a fibre is determined by its distinct $U=P_s(A)$-value; two distinct projections recover the walk) and multiply by the vanishing probability from Theorem 3(3). $\square$

## 4. Rigorous exclusion of the degree-dispersed adverse regime

**Theorem 4 (exclusion).** No sequence satisfying $\mathrm{Sat}(h)$ can have, for any fixed $\varepsilon>0$ and any $t\in\{s,u,v\}$,
$$\limsup_n\ \Pr\nolimits_{g\sim \mathrm{unif}\,G_n}
\Bigl(\bigl|\log_2d_t(g)-(h-1)\log_2M_n\bigr|>\varepsilon\log_2M_n\Bigr)>0.$$
In particular the following previously unfrozen dispersion mechanisms cannot survive as part of a full-premise $\mathrm{Sat}(h)$ adverse sequence:
- a positive limiting fraction of lines whose $s$-, $u$- or $v$-fibre degree differs from $M^{h-1}$ by a fixed power $M^{\pm\varepsilon}$;
- a positive limiting genuine-walk mass on lines whose dyadic degree bin lies an additive $\varepsilon\log_2M$ away from the central bin.

The exclusion is rigorous for every fixed power deviation $\varepsilon>0$; it does not assert a quantitative rate for $\Phi_t\to0$, and it does not exclude rare subpower deviations or same-output fibre dispersion arising from a small number of atypical walks inside a typical output.

*Proof.* Immediate from Theorem 3(2)-(3). $\square$

**What is newly excluded relative to Round 11.** Round-11 m2 (`candidates/m2/artifacts/THEOREM.md` Sections 6.3–6.4) exhibited genuine rational chains with arbitrarily large dispersion factor $D_r=T_r2^{w_r}$ and with nonuniform-degree dyadic bins; those controls all have $x_s<1$ or deficient outer cap, so they are not saturated. Theorem 4 proves that in any actual $\mathrm{Sat}(h)$ sequence the degree logs $d_s,d_v,d_u$ concentrate at exponent $h-1$ in probability and in $L^1$, so the finite nonuniform-degree dispersion mechanism cannot be transported into a full-premise adversary. It also shows that the dyadic bin of the sampled walk is asymptotically deterministic at additive scale $o(\log M)$, so no escape from the exact target can come from the sampled walk landing in an exceptional dyadic bin.

## 5. Sharp reconstruction: central-window legal-fibre obligation and reservoir

### 5.1 The central-window obligation (CW)

Under $\mathrm{Sat}(h)$ and the genuine chain, Corollary 3.1 shows that the full target
$$\mathbb E_\xi\bigl[\log_2 L_{O_r,J(\xi)}\bigr]\ge R(h)\log_2M+o(\log_2M),\qquad R(h)=\frac{2(h-1)^2}{h},$$
is equivalent to the conjunction over every fixed $\varepsilon>0$ of
$$\textbf{(CW}_\varepsilon\textbf{)}\qquad
\mathbb E_\xi\bigl[\mathbf 1_{\{J(\xi)\in\mathcal W_\varepsilon(M)\}}\log_2L_{O_r,J(\xi)}\bigr]
\ge R(h)\log_2M-o(\log_2M).$$
This is the exact target localized to the asymptotically typical degree stratum. It retains both endpoint degree bins, the legal middle support, the genuine walk weights and all exceptions.

### 5.2 The degree-minimal-bin obligation is strictly stronger and not the right target

Round-11 m2 defined (MB) with $L_o^{\min}:=L_{o,j^*(o)}$, $j^*(o)=\min\{j(\xi):O_r(\xi)=o\}$ (here $j=j_s+j_v$), and proved that (MB) implies the target. It is strictly stronger. In fact, on the genuine rational square graph $Q=105$ at $r=4$ with the Round-11 m2 roster $M=71$, we certify exactly (see Section 6):
$$\mathbb E_{O_r}\bigl[\log_2L^{\min}_{O_r}\bigr]\le \frac{310421}{4368000}=0.071067\ldots
\ <\ R(h)\log_2M_{\rm low}\ge 0.090520\ldots,$$
while $w_r/\log_2M=H(U\mid O_r)/\log_2M$ satisfies $w_r/\log_2M\ge 0.018535\ldots>R(h)=0.014722\ldots$, so the reverse-entropy target holds at exponent scale. Thus (MB) can fail on a genuine rational chain where the target reverse exponent holds; (CW) rather than (MB) is the appropriate narrowed sufficient form. This is a finite exact control, not an asymptotic counterexample.

A pointwise witness from the same graph at $r=3$ makes the mechanism explicit: output $O_r=(130,130)$ has exactly three legal walks in two dyadic bins:
- bin $(2,1)$: one walk with degree product $4\cdot2=8$, weight $1/8$, posterior $1/2$, so $L^{\min}_o=1$;
- bin $(3,1)$: two walks with degree product $8\cdot2=16$, total weight $1/8$, posterior $1/2$, bin fibre count $2$.
Hence $\log_2L^{\min}_o=0$ while the sampled-walk posterior average is $\tfrac12\log_2 2=\tfrac12$ bit. Minimum-degree-bin counting loses the sampled-bin information even in a single fibre.

### 5.3 Central-window adverse reservoir (sharper necessary condition)

The following sharpened reservoir is a genuine consequence of the exact dyadic bracket and the Round-11 m2 left-tail theorem, with the degree-concentration theorem removing all noncentral bins.

**Theorem 5 (central-window adverse reservoir).** Suppose at a fixed available $r\notin\{s,u\}$ the target fails by a fixed $\varepsilon>0$,
$$w_r:=H(U\mid O_r)\le \bigl(R(h)-\varepsilon+o(1)\bigr)\log_2M .$$
Then for every $\varepsilon'\in(0,\varepsilon)$ and every fixed $\eta>0$, for all sufficiently large $n$ there is a set $\mathcal G_{\varepsilon'}\subset\{O_r\}$ with
$$\Pr(O_r\in\mathcal G_{\varepsilon'})\ge \frac{\varepsilon'}{2R(h)-\varepsilon'}-o(1)$$
such that for every $o\in\mathcal G_{\varepsilon'}$:
1. $\pi_o(\mathcal W_\eta(M))\ge 1-\eta$;
2. $H(U\mid O_r=o)\le (R(h)-\varepsilon'/2)\log_2M$;
3. there exists an occurring dyadic bin pair $j\in\mathcal W_\eta(M)$ with
   $$L_{o,j}\le \exp_2\!\left(\frac{(R(h)-\varepsilon'/2)\log_2M+2}{1-\eta}+o(\log_2M)\right).$$
In particular, letting $\varepsilon'\uparrow\varepsilon$ and then $\eta\downarrow0$ serves as a witness, any fixed-deficit adverse sequence must produce, on positive genuine-output mass at least $\varepsilon/(2R(h)-\varepsilon)-o(1)$, an occurring **central-window** legal-fibre bin with count exponent at most $(R(h)-\varepsilon/2)/(1-\eta)+o(1)$, at every small $\eta>0$.

*Proof.* Apply Round-11 m2 Theorem 1 (`candidates/m2/artifacts/THEOREM.md`, Section 2) in bits with $T=R(h)\log_2M$, $w=w_r$, $\delta=T-w_r\ge(\varepsilon'+o)\log_2M$ eventually, $\tau=T-\delta/2$. The theorem gives a set $\mathcal G=\{o:H_o\le\tau\}$ with $\Pr(O_r\in\mathcal G)\ge \delta/(2T-\delta)\ge \varepsilon'/(2R-\varepsilon')-o(1)$ and $\tau\le(R-\varepsilon'/2+o(1))\log_2M$; replacing $\mathcal G$ by $\mathcal G\cap\{\pi_o(\mathcal W_\eta)\ge1-\eta\}$ loses only $o(1)$ mass because $\mathbb E_{O_r}[1-\pi_{O_r}(\mathcal W_\eta)]=\Pr_\xi(J\notin\mathcal W_\eta)\to0$ by Corollary 3.1 and Markov. For $o$ in this intersection, use the exact within-bin posterior bracket. For an occurring $(o,j)$ we have $\pi_{o,j}(\xi)\le4/L_{o,j}$ (weights within one dyadic bin differ by at most a factor $4$), hence
$$H(\pi_o\mid J=j)\in[\log_2L_{o,j}-2,\ \log_2L_{o,j}].$$
Therefore
$$H_o=H(\pi_o\text{ on bins})+\sum_j\pi_o(j)H(\pi_o\mid J=j)
\ge \sum_j\pi_o(j)\bigl(\log_2L_{o,j}-2\bigr).$$
Since $H_o\le\tau$ and $\pi_o(j)\log_2L_{o,j}\ge0$,
$$\sum_{j\in\mathcal W_\eta}\pi_o(j)\log_2L_{o,j}\le\sum_j\pi_o(j)\log_2L_{o,j}\le \tau+2.$$
Since $\pi_o(\mathcal W_\eta)\ge1-\eta$, the minimum nonnegative $\log_2L_{o,j}$ over occurring $j\in\mathcal W_\eta$ is at most $(\tau+2)/(1-\eta)$. Exponentiating gives (3). $\square$

**Specialization to $h=5/3$.** Here $R(h)=8/15$. If the target fails by the old gap $\varepsilon=1/30$, then for every $\varepsilon'<1/30$ and every $\eta>0$ eventually there is a set of outputs of genuine mass at least $\varepsilon'/(16/15-\varepsilon')-o(1)$ (which tends to $1/31$ as $\varepsilon'\uparrow1/30$) whose posterior puts mass at least $1-\eta$ on $\mathcal W_\eta(M)$ and has an occurring central-window dyadic bin with
$$L_{o,j}\le M^{(8/15-\varepsilon'/2)/(1-\eta)+o(1)}.$$
In particular, taking $\varepsilon'\uparrow1/30$ and then $\eta\downarrow0$ localizes the Round-11 m2 threshold $L^{\min}_o\le4M^{31/60+o(1)}$ (respectively $N_o\le M^{31/60+o(1)}$) to an **occurring bin inside the central degree window**; no exceptional dyadic bin can carry the fixed deficit.

**Consequence.** Any surviving full-premise adverse sequence must have a positive-mass reservoir of outputs whose **central-window**, same-$J$ legal fibre count is small. It cannot hide the deficit in an exceptional degree bin, in a noncentral degree stratum, or in a single minimum-degree-bin spike outside the posterior's typical window. This is a strictly narrower, nonredundant geometric obligation than the bare assertion that "some minimum-bin count or some exceptional bin is small".

### 5.4 Exactly covered degree-regular regime

If for an actual finite graph $\Phi_s=\Phi_u=\Phi_v=0$ exactly, then by Lemma 1 every $s$-, $u$-, and $v$-fibre has constant size $\mu_t$; hence every legal walk has the same dyadic bin pair $J$, $L^{\min}_o=L_{o,J}=L_o$, and (MB) and the full-J target coincide. The 216-line rational graph of Round 09/11 is an exact example ($\Phi_s=\Phi_u=\Phi_v=0$: all $P_s$-fibres have size $72$, all $P_u$-fibres size $1$, all $P_v$-fibres size $3$), with $E\log_2L_{O,J}=E\log_2L^{\min}=5/9$ bits at $r=1$. Under Sat(h) the same collapse holds asymptotically in probability by Theorem 3; no full-premise target proof in this regime is claimed.

## 6. Executed controls and exact certificates

All checks are in `verify.py`; output is `out/verify.out`, error file `out/verify.err` (empty). Command:
```
python3 verify.py > out/verify.out 2> out/verify.err
```
Exit status `0`; last line `ALL EXACT CHECKS PASSED`. All graph, degree, mass and probability checks use exact `Fraction`/integers; every logarithm is certified by a rational interval via exact integer-power comparison (`log2_iv` in `verify.py`).

Controlled graphs (all direction-unique, rational, genuine chain, legal middle support preserved by construction and recoveries rechecked on every walk):

1. **216-line rational graph** (`graph_216`, $s=0,v=1,u=2,r=1,c=2$, $N=216$, 46,656 walks, 33,696 outputs). Degree histograms: $d_s\equiv72$ ($|P_s|=3$), $d_u\equiv1$ ($|P_u|=216$), $d_v\equiv3$ ($|P_v|=72$); $\Phi_s=\Phi_u=\Phi_v=0$ within certified interval width. Exact chain statistics: $E_{\rm walk}\log_2L_{O,J}=5/9$, $E_{O}\log_2L^{\min}=5/9$, $H(U\mid O_r)=5/9$ bits.
2. **$Q=105$ squares graph** ($s=0,v=1,u=2$, $N=104$, 1,970 walks). Nonregular degree histograms:
   - $t=s$: $|P_s|=23$, $\mu_s=104/23$, degrees $\{2:12,4:44,8:48\}$, certified $0.168\le\Phi_s\le0.170$ bits;
   - $t=u$: $|P_u|=57$, $\mu_u=104/57$, degrees $\{1:29,2:28,3:30,4:12,5:5\}$, $0.2005\le\Phi_u\le0.2026$ bits;
   - $t=v$: $|P_v|=42$, $\mu_v=52/21$, degrees $\{1:17,2:12,3:36,4:4,5:15,6:6,7:14\}$, $0.2934\le\Phi_v\le0.2954$ bits.
   All exact inverse-mean identities, lower/upper tail bounds for $k=1,\ldots,12$, and $E|\log_2(d_t/\mu_t)|\le\Phi_t+4$ pass.
   At $r=4$, certified rational intervals give
   $E_{O_r}\log_2L^{\min}_{O_r}\in[2387849/33600000,\ 310421/4368000]$ (both $\approx0.071067$), strictly below
   $R(h)\log_2M\ge 0.090520$ ($M=71$, $h\in[134008/122995,134009/122994]$, $R(h)\ge121286169/8241156980$), while
   $H(U\mid O_r)/\log_2M\ge0.018535>R(h)$; this certifies the (MB)/target separation.
   At $r=3$, the explicit output $(130,130)$ has bin $(2,1)$ count $1$ (weight $1/8$, posterior $1/2$) and bin $(3,1)$ count $2$ (weights $1/16+1/16$, posterior $1/2$), giving $\log_2L^{\min}=0$ while the posterior sampled-bin average is $\tfrac12$ bit.
3. **48-line `graph_bush` extreme nonuniform-degree rational control** ($s=0,v=1,u=2$, 600 walks): $P_s$ has one 24-line fibre and 24 singleton fibres, so $\mu_s=48/25$, degrees $\{1:24,24:24\}$, certified $1.35\le\Phi_s\le1.352$ bits; $u,v$ injective ($\Phi_u=\Phi_v=0$). The exact tail and $L^1$ bounds pass, while degree concentration plainly fails because $x_s\ne1$ and outer caps fail; this is the hostile control showing the role of $x_s=1$ and the cap in Theorem 3.

## 7. Premise and guard audit

| Obligation | Status |
|---|---|
| Original direction-unique rational graph | Yes: all finite lemmas stated for every such graph; controls are rational with distinct directions and checked. |
| Genuine sampled three-line chain | Yes: $B$ uniform, $A,C$ conditional uniform in fibres; mass $1/(N d_s d_v)$ checked exactly. |
| Legal middle support | Yes: every enumerated walk is a legal triple in $G$; middle line reconstructed through $(U,V)$ and membership verified on every walk. |
| All recoveries | Yes: $(U,Z)\to A$, $(U,V)\to B$, $(X,O_r)\leftrightarrow\xi$, $(D,O_r)\leftrightarrow\xi$, $(W_r,Y)\to Z_r$ checked on every walk in `verify.py`. |
| Both endpoint degree bins / full-$J$ | Yes: $J=(j_s,j_v)=(\lfloor\log_2d_s\rfloor,\lfloor\log_2d_v\rfloor)$; no averaged or $J$-dropped surrogate. |
| Moving heights / outer caps / fresh global $q$ | Used exactly as $|P_t(G)|\le M^{1+o(1)}$ at available $t=s,u,v$ and $x_t=1$; no uniformity in $r$ is claimed beyond fixed available $r$; no invented conditional graph. |
| Sat(h) scalar values | Only $x_s=x_u=x_v=1$ (for Theorem 3) and the target $w_r$ for Theorem 5; no false Round-10 identities. |
| Normalized vs unnormalized | Entropies in bits; normalized statements divided explicitly by $\log_2M$; finite inequalities are unnormalized exact bits. |
| $\log$ bases | All logarithms in proofs are base 2; $h$ and $R(h)$ are base-free because defined through ratios of logs/same base. |
| Collision polarity | No collision-to-entropy inference; $L_{o,j}$, $H_o$, $w_r$ only; no $T_r$ or $\mathcal C_o$ inequality reversed. |
| Lean / canonical / journal / release | Not done, not claimed; no changes outside this directory. |

## 8. Remaining obligation and relation to bankable outcomes

Under $\mathrm{Sat}(h)$, the degree-dispersed adverse regime is excluded by Theorem 4, and by Theorem 5 / Corollary 3.1 any fixed violation must be carried by a central-window same-$J$ legal-fibre deficit on positive output mass. The exact remaining geometric obligation is therefore:

> **Central-window legal-middle count obligation (CW).** For every fixed $\varepsilon>0$ and available $r\notin\{s,u\}$ in the smaller-height range, on the exact source, with central degree window $\mathcal W_\varepsilon(M)$,
> $$\mathbb E_\xi\Bigl[\mathbf 1_{\{J(\xi)\in\mathcal W_\varepsilon(M)\}}\log_2 L_{O_r,J(\xi)}\Bigr]
> \ge R(h)\log_2M-o(\log_2M).$$
> Equivalently, by Theorem 5, no positive-mass reservoir of central-window outputs can have a central-window occurring bin with legal-middle fibre count at most $M^{R(h)-\delta}$ for fixed $\delta>0$.

This is strictly narrower than the minimum-degree-bin obligation (MB) (which can fail on genuine rational chains where the reverse exponent holds, as certified in Section 6) and strictly narrower than the unrestricted dispersion formulation because Theorem 4 removes all noncentral degree strata from the walk mass. It is not proved here: doing so requires a new legal middle-completion/incidence lower bound on the central stratum, which is the genuine geometric gap.

**Bankable mapping (scoped).** The rigorous exclusion of the degree-dispersed adverse regime (Theorem 4) and the sharpened central-window reservoir/obligation (Theorem 5 and Section 5) are offered under outcomes (3) "rigorous exclusion of a surviving adverse regime" and (5) "sharp reconstruction with a genuinely new nonredundant geometric obligation"; this is **not** the uniform joint cap, **not** an exact full-premise adverse construction, and **not** Green-37 closure.
