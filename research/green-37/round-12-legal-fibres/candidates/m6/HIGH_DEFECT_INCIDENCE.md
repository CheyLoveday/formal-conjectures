# High-defect dual-pencil incidence capacity

Round 12, member m6, direction d13. Source: the original finite direction-unique rational graph. No canonical file or other member artifact is changed.

## Outcome and exact scope

I prove the following new finite geometric inequality on the exact source graph. If $m\ge2$ rational slopes satisfy $|P_t(G)|\le M$ and $N=|G|\ge2M$, then

$$\boxed{m\le 512\,\frac{M^2}{N}}.$$

Equivalently, in that regime the largest projection on the capped roster has size at least $\sqrt{mN/512}$. On the outer-extremal scale $N=\mathbf M^{h+o(1)}$ and $|P_t(G)|\le\mathbf M^{1+o(1)}$, this gives

$$\boxed{m\le \mathbf M^{2-h+o(1)}},\qquad 1<h<2,$$

improving the Round-11 pair-capacity exponent $1$ to $2-h$. For the standard rational-height roster $|\mathcal R_T|=T^{2+o(1)}$ with boundedly many exceptions, it gives

$$\boxed{T_n\le \mathbf M_n^{1-h/2+o(1)}}.$$

At $h=5/3$ the capped-roster and height exponents are respectively $1/3$ and $1/6$, instead of the previous $1$ and $1/2$. Thus any P1 sequence with $T_n\ge\mathbf M_n^{1-h/2+\varepsilon}$ infinitely often, for fixed $\varepsilon>0$, is excluded. This is a rigorous exclusion of a previously surviving moving-height regime.

A sheared-grid family shows that the finite bound is order-sharp before any legal-chain premise is added. The result does **not** prove $H(Z_r,W_r)/\log\mathbf M\le h+(2h-2)/h+o(1)$, the full-$J$ counting target, or Green 37. It makes no max-atom, posterior-collision, or reverse-entropy claim.

## 1. Source population and finite-roster scalarization

Let $V$ be a rational vector space and let $G\subset V\times V$ be finite, with pairwise distinct nonzero directions $d$. For $t\in\mathbb Q$, put

$$P_t(a,d)=a+td,\qquad N=|G|.$$

Only finitely many elements of $G$ occur, so no finite-dimensionality assumption on $V$ is needed. Let $\Lambda\subset\mathbb Q$ be finite, $m=|\Lambda|$, and suppose $n_t:=|P_t(G)|\le M$ for every $t\in\Lambda$.

For the graph-level proof we may reduce this finite statement to $V=\mathbb Q$ without changing any source projection size. Choose a rational linear functional $\phi:V\to\mathbb Q$ injective on the finite set

$$\{0\}\cup d(G)\cup\bigcup_{t\in\Lambda}P_t(G).$$

Such a functional exists: avoiding injectivity at one nonzero difference is one proper linear subspace of $V^*$, and a finite union of proper rational linear subspaces is not all of $V^*$. Equivalently, one may choose a rational point outside the zero locus of the product of the corresponding nonzero linear forms. Define

$$\overline G=\{(\phi(a),\phi(d)):(a,d)\in G\}.$$

Then $|\overline G|=N$, its directions are pairwise distinct and nonzero, and for every $t\in\Lambda$,

$$P_t(\overline G)=\phi(P_t(G)),\qquad |P_t(\overline G)|=|P_t(G)|.$$

This is only a finite-roster, projection-size-preserving proof device. It is not an output-only substitution for the sampled chain, and no chain law is transported through $\phi$.

For scalar $G$, dualize to the planar point set

$$S=\{(d,a):(a,d)\in G\}\subset\mathbb Q^2\subset\mathbb R^2.$$

Direction uniqueness makes these $N$ points distinct. For each $t\in\Lambda$ and $b\in P_t(G)$, define the dual line

$$\ell_{t,b}:\quad a+td=b.$$

For fixed $t$ these lines are parallel and cover $S$; exactly one contains each point of $S$. Different pairs $(t,b)$ give different lines: the slopes $-t$ distinguish different $t$, and the intercepts distinguish different $b$ at the same $t$. Hence, with

$$L=\sum_{t\in\Lambda}n_t\le mM,$$

there are exactly $L$ nonempty distinct dual lines and exactly

$$I=mN$$

point-line incidences. No collision probability is assigned to these incidences.

## 2. Two elementary capacity lemmas

### Lemma 1 (two-cut recovery)

If $m\ge2$, then $N\le M^2$.

**Proof.** Choose distinct $s,t\in\Lambda$. The map $g\mapsto(P_s(g),P_t(g))$ is injective: equality at two distinct slopes gives $(s-t)(d-d')=0$, hence equal directions and then equal lines. Therefore $N\le n_sn_t\le M^2$. $\square$

### Lemma 2 (pair capacity)

If $N>M$, then

$$m\le\frac{M(N-1)}{N-M}.$$

In particular, $N\ge2M$ implies $m\le2M$.

**Proof.** Write $n_{t,x}$ for the size of the $P_t$-fibre at $x$. Cauchy--Schwarz gives

$$E_t:=\sum_x\binom{n_{t,x}}2
=\frac12\Big(\sum_xn_{t,x}^2-N\Big)
\ge\frac12\Big(\frac{N^2}{n_t}-N\Big)
\ge\frac12\Big(\frac{N^2}{M}-N\Big).$$

Two distinct lines collide at at most one rational slope, again by direction uniqueness. Thus $\sum_{t\in\Lambda}E_t\le\binom N2$, which is the displayed inequality. If $N\ge2M$, then $N-1\le2(N-M)$, giving $m\le2M$. $\square$

This lemma is the Round-11 collision-budget mechanism. The improvement below comes from the global dual-line incidence bound, not from reversing or strengthening that collision identity into a posterior statement.

## 3. An explicit point-line incidence bound

We use the real Szemerédi--Trotter theorem in the explicit form

$$I\le4\big(N^{2/3}L^{2/3}+N+L\big) \tag{ST}$$

for $N$ points and $L$ nonempty lines. The classical theorem is [Szemerédi and Trotter, *Extremal problems in discrete geometry*](https://doi.org/10.1007/BF02579194). For completeness, here is a derivation of the explicit constant from the standard crossing lemma

$$\operatorname{cr}(H)\ge\frac{e^3}{64v^2}\qquad(e\ge4v).$$

On each line containing at least two of the points, join consecutive points by straight segments. This gives a simple graph with $v=N$ and $e=I-L$: two points determine only one line, so no edge is duplicated. Its drawing has at most $\binom L2$ crossings. If $e\ge4N$, the crossing lemma yields

$$I-L=e\le(32L^2N^2)^{1/3}\le4L^{2/3}N^{2/3}.$$

If $e<4N$, then $I=e+L<4N+L$. Combining the cases proves (ST). The crossing lemma itself follows from $\operatorname{cr}(H)\ge e-3v$ by sampling vertices independently with probability $p=4v/e$ and taking expectations.

## 4. Main finite theorem

**Theorem 1 (dual-pencil capacity).** Let $G$ be a finite direction-unique rational graph, let $\Lambda$ be a set of $m\ge2$ rational slopes, and suppose $|P_t(G)|\le M$ for all $t\in\Lambda$. If $N=|G|\ge2M$, then

$$\boxed{mN\le512M^2}. \tag{1}$$

The constant $512$ is explicit but not optimized.

**Proof.** Section 1 preserves all hypotheses under scalarization. Applying (ST) to the exact incidence count gives

$$mN\le4\Big(N^{2/3}(mM)^{2/3}+N+mM\Big). \tag{2}$$

There are three cases.

* **Small $m$.** If $m<16$, Lemma 1 gives $M^2/N\ge1$, so $m<16\le512M^2/N$.
* **Small $N/M$.** If $N<16M$, Lemma 2 gives $m\le2M$, while $512M^2/N>32M$.
* **Main case.** If $m\ge16$ and $N\ge16M$, then $4N\le mN/4$ and $4mM\le mN/4$. Substitution in (2) yields

$$\frac{mN}{2}\le4N^{2/3}(mM)^{2/3},$$

hence $m^{1/3}N^{1/3}\le8M^{2/3}$, and cubing gives $mN\le512M^2$. $\square$

The hypothesis $N\ge2M$ is the high-defect range; it is automatic on the eventual $h>1$ outer-extremal scale. This range restriction is retained explicitly; no nearly injective, low-defect configuration is claimed to satisfy the same bound.

## 5. Uniform moving-roster and height consequences

**Corollary 1 (capped-roster growth).** Fix $1<h<2$. Suppose $(G_n)$ satisfies $N_n=\mathbf M_n^{h+o(1)}$, and $\Lambda_n$ are slope sets on which

$$|P_t(G_n)|\le\mathbf M_n^{1+o(1)}$$

uniformly in $t\in\Lambda_n$. Then, whether or not $m_n=|\Lambda_n|$ is bounded,

$$\limsup_{n\to\infty}\frac{\log^+m_n}{\log\mathbf M_n}\le2-h.$$

Equivalently, $m_n\le\mathbf M_n^{2-h+\varepsilon}$ eventually for every fixed $\varepsilon>0$.

**Proof.** Bounded $m_n$ is immediate since $2-h>0$. Otherwise restrict to $m_n\ge2$. For sufficiently small $\eta>0$, eventually $N_n\ge\mathbf M_n^{h-\eta}$, all capped sizes are at most $\mathcal M_n=\mathbf M_n^{1+\eta}$, and $N_n\ge2\mathcal M_n$. Theorem 1 gives

$$m_n\le512\mathbf M_n^{2-h+3\eta}.$$

The constant $512$ is absorbed by another arbitrarily small positive power of $\mathbf M_n$. $\square$

**Corollary 2 (moving-height exclusion).** Assume in addition that

$$\Lambda_n=\mathcal R_{T_n}\setminus F_n,\qquad |F_n|\le J,\qquad T_n\to\infty,$$

with $J$ fixed and $|\mathcal R_T|=T^{2+o(1)}$ (in particular, this holds for the usual reduced-fraction height $\operatorname{ht}(p/q)=\max(|p|,q)$). Then

$$\limsup_{n\to\infty}\frac{\log T_n}{\log\mathbf M_n}\le\frac{2-h}{2}=1-\frac h2.$$

Consequently, no such sequence can have $T_n\ge\mathbf M_n^{1-h/2+\varepsilon}$ infinitely often for a fixed $\varepsilon>0$.

**Proof.** Since $T_n\to\infty$ and $J$ is fixed, $m_n=T_n^{2+o(1)}$. Substitute this into Corollary 1 and divide the logarithms by $2$. $\square$

For $h=5/3$ these are

$$m_n\le\mathbf M_n^{1/3+o(1)},\qquad T_n\le\mathbf M_n^{1/6+o(1)}.$$

Round 11 recorded only $m_n\le\mathbf M_n^{1+o(1)}$ and $T_n\le\mathbf M_n^{1/2+o(1)}$ from pair capacity. The new exclusions are strict and use the same uniform moving-roster errors; no growing roster is multiplied by an uncontrolled $o(1)$.

## 6. Order sharpness: a direction-unique sheared grid

The next construction shows that no better general exponent than $2-h$ follows from the capped graph hypotheses alone.

For integers $L\ge2$, $K\ge1$, and $E>L+K$, define

$$G_{L,K,E}=\{(a,d)=(y,x+y/E):1\le x,y\le L\}.$$

Then $N=L^2$, all directions are positive, and they are pairwise distinct. Indeed, $x+y/E=x'+y'/E$ implies $E(x-x')=y'-y$; the right side has absolute value less than $L<E$, forcing $x=x'$ and then $y=y'$.

Consider reduced nonnegative fractions

$$\lambda=p/q,\qquad p\ge0,\quad q\ge1,\quad\gcd(p,q)=1,\quad p+q\le K,$$

and assign

$$t_\lambda=\frac1{\lambda-1/E}.$$

The denominator is nonzero: $\lambda=1/E$ in lowest terms would require $p+q=E+1>K$. The map $\lambda\mapsto t_\lambda$ is injective. A direct calculation gives $1+t_\lambda/E=t_\lambda\lambda$, hence

$$P_{t_\lambda}(y,x+y/E)=t_\lambda(x+\lambda y)
=\frac{t_\lambda}{q}(qx+py).$$

Since $qx+py$ is an integer between $p+q$ and $(p+q)L$,

$$|P_{t_\lambda}(G_{L,K,E})|\le(p+q)(L-1)+1\le M:=K(L-1)+1. \tag{3}$$

Let $m_K$ be the number of these slopes. Trivially $m_K=O(K^2)$. Conversely, the coprime pairs $1\le p,q\le\lfloor K/2\rfloor$ all occur. Among $1\le p,q\le Q$, the noncoprime pairs have a prime common divisor, so their number is at most

$$\sum_{r\ge2}\left\lfloor\frac Qr\right\rfloor^2
\le Q^2\left(\frac14+\frac19+\sum_{r\ge4}\frac1{r(r-1)}\right)
=\frac{25}{36}Q^2.$$

Thus at least $(11/36)Q^2$ pairs are coprime and

$$m_K\ge\frac{11}{36}\left\lfloor\frac K2\right\rfloor^2=\Omega(K^2).$$

Finally,

$$K^2\frac{(L-1)^2}{L^2}\le\frac{M^2}{N}\le K^2.$$

Taking $K,L\to\infty$ with $K\le L/4$ also gives $N\ge2M$ eventually. Therefore

$$m_K=\Theta(K^2)=\Theta(M^2/N),$$

so Theorem 1 is order-sharp on the exact direction-unique rational graph population. This is a graph-theoretic sharpness control, **not** a full-P1, Sat($h$), genuine-chain, or Green-37 adverse construction.

## 7. Narrowed remaining obligation and guard audit

P1 at $h>1$ forces an unbounded available capped roster and, by the Round-11 theorem, $\mathcal B(G_n)/\log N_n\to\infty$. After the present theorem, every surviving sequence must also satisfy the slow-growth constraints

$$m_n\le\mathbf M_n^{2-h+o(1)},\qquad
T_n\le\mathbf M_n^{1-h/2+o(1)}$$

(with the second display for the standard quadratic rational-height roster). The remaining task is therefore to use the genuine legal three-line chain and fresh global $q$-maximality to prove the required joint/reverse bound in this narrowed high-defect regime, or to construct an exact full-premise sequence inside it. Sheared grids show that additional chain input is necessary for any further general improvement of the roster exponent.

* **Source identity.** Theorem 1 is stated directly for the original vector-valued $G$; scalarization preserves all capped projection sizes on the same finite roster. No conditional or output-only graph is introduced.
* **Chain and full-$J$ weights.** The proof does not use or alter them. In particular it does not assert $T_r^2\le\mathbb E\mathcal C\le T_r$, $T_r\le T_r^{(J)}$, or any entropy implication; those remain genuine-chain facts, checked separately in the companion script on a nonuniform full-$J$ control.
* **Collision polarity.** $I=mN$ is an unweighted dual point-line incidence count. It is not an output collision probability and is never used to bound $\mathbb E\mathcal C_{O_r}$ or $H(U\mid O_r)$.
* **Heights and exceptions.** Corollaries retain uniform cap errors, $T_n\to\infty$, and the bounded varying forbidden sets. No fixed-roster error is multiplied by the growing roster.
* **No asymptotic pencil inference.** Exact $K_r=0$ rigidity and the unproved $K_r\to0$ stability problem are untouched. No popular-pencil-sumset exponent is used.
* **Sharpness versus adverse sequence.** The sheared grid meets every hypothesis of Theorem 1 in its stated parameter range, but is not claimed to meet the moving P1/Sat/full-chain premises. It falsifies only stronger universal versions of the proved graph inequality.
* **Dependencies.** Direction uniqueness, two-projection recovery, real planar Szemerédi--Trotter (with the elementary proof of the explicit constant above), and elementary coprime-pair counting. Davis/Green--Ruzsa transport and fixed-$k$ lower exponents remain separate.

## 8. Executable verification

From `.ultramath/smy8hzmhr/m6/`:

```bash
python3 -B incidence_checks.py > incidence_checks.out 2> incidence_checks.err
```

The script uses exact integer/`Fraction` arithmetic. It checks the dual incidence identity, (ST), pair capacity, two-cut recovery and Theorem 1 on enumerated finite graphs and rosters; direct sheared-grid projection formulas and sharpness counts; a vector-valued scalarization control; and a genuine 14-walk, 13-output rational chain with a nonuniform same-$J$ posterior $(3/5,2/5)$. It also checks $T^2\le\mathbb E\mathcal C\le T$ and $T\le T^{(J)}$ on that control, plus two-height walk recovery. These finite checks support the stated algebra and guard boundaries; they are not asymptotic evidence or a cap proof.
